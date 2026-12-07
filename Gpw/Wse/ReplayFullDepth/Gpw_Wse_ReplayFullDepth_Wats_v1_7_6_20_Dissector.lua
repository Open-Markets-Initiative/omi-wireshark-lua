-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Gpw Wse ReplayFullDepth Wats 1.7.6.20 Protocol
local omi_gpw_wse_replayfulldepth_wats_v1_7_6_20 = Proto("Omi.Gpw.Wse.ReplayFullDepth.Wats.v1.7.6.20", "Gpw Wse ReplayFullDepth Wats 1.7.6.20")

-- Protocol table
local gpw_wse_replayfulldepth_wats_v1_7_6_20 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Gpw Wse ReplayFullDepth Wats 1.7.6.20 Fields
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.accrued_interest_table_entry_date = ProtoField.new("Accrued Interest Table Entry Date", "gpw.wse.replayfulldepth.wats.v1.7.6.20.accruedinteresttableentrydate", ftypes.UINT32)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.accrued_interest_table_entry_value = ProtoField.new("Accrued Interest Table Entry Value", "gpw.wse.replayfulldepth.wats.v1.7.6.20.accruedinteresttableentryvalue", ftypes.DOUBLE)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.accrued_interest_value = ProtoField.new("Accrued Interest Value", "gpw.wse.replayfulldepth.wats.v1.7.6.20.accruedinterestvalue", ftypes.DOUBLE, nil, nil, nil, "Accrued iterest value of the instrument")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.accumulated_interest = ProtoField.new("Accumulated Interest", "gpw.wse.replayfulldepth.wats.v1.7.6.20.accumulatedinterest", ftypes.DOUBLE, nil, nil, nil, "Accumulated interest on the bonds or for mortgage-backed bonds on the day of settling the transaction")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.adjusted_closing_price = ProtoField.new("Adjusted Closing Price", "gpw.wse.replayfulldepth.wats.v1.7.6.20.adjustedclosingprice", ftypes.DOUBLE, nil, nil, nil, "Adjusted Closing Price (ACP)")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.adjusted_closing_price_reason = ProtoField.new("Adjusted Closing Price Reason", "gpw.wse.replayfulldepth.wats.v1.7.6.20.adjustedclosingpricereason", ftypes.UINT8, nil, nil, nil, "Reason for adjusting the Closing Price")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.auction_type = ProtoField.new("Auction Type", "gpw.wse.replayfulldepth.wats.v1.7.6.20.auctiontype", ftypes.UINT8, nil, nil, nil, "Type of auction")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.best_buy_level = ProtoField.new("Best Buy Level", "gpw.wse.replayfulldepth.wats.v1.7.6.20.bestbuylevel", ftypes.DOUBLE, nil, nil, nil, "Best buy price level (1st BBO level)")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.best_buy_level_quantity = ProtoField.new("Best Buy Level Quantity", "gpw.wse.replayfulldepth.wats.v1.7.6.20.bestbuylevelquantity", ftypes.UINT64, nil, nil, nil, "Quantity at the best buy price level")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.best_sell_level = ProtoField.new("Best Sell Level", "gpw.wse.replayfulldepth.wats.v1.7.6.20.bestselllevel", ftypes.DOUBLE, nil, nil, nil, "Best sell price level (1st BBO level)")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.best_sell_level_quantity = ProtoField.new("Best Sell Level Quantity", "gpw.wse.replayfulldepth.wats.v1.7.6.20.bestselllevelquantity", ftypes.UINT64, nil, nil, nil, "Quantity at the best sell price level")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.block_instrument = ProtoField.new("Block Instrument", "gpw.wse.replayfulldepth.wats.v1.7.6.20.blockinstrument", ftypes.STRING, nil, nil, nil, "SingleInstrumentSummary")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.bond_coupon_type = ProtoField.new("Bond Coupon Type", "gpw.wse.replayfulldepth.wats.v1.7.6.20.bondcoupontype", ftypes.UINT8, nil, nil, nil, "Coupon type for a bond")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.buy = ProtoField.new("Buy", "gpw.wse.replayfulldepth.wats.v1.7.6.20.buy", ftypes.STRING, nil, nil, nil, "PriceLevel table")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.calendar_exception_date = ProtoField.new("Calendar Exception Date", "gpw.wse.replayfulldepth.wats.v1.7.6.20.calendarexceptiondate", ftypes.UINT32)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.calendar_exception_type = ProtoField.new("Calendar Exception Type", "gpw.wse.replayfulldepth.wats.v1.7.6.20.calendarexceptiontype", ftypes.UINT8)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.calendar_id = ProtoField.new("Calendar Id", "gpw.wse.replayfulldepth.wats.v1.7.6.20.calendarid", ftypes.UINT32)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.cfi = ProtoField.new("Cfi", "gpw.wse.replayfulldepth.wats.v1.7.6.20.cfi", ftypes.STRING, nil, nil, nil, "CFI (Classification of Financial Instrument) code")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.clat_id = ProtoField.new("Clat Id", "gpw.wse.replayfulldepth.wats.v1.7.6.20.clatid", ftypes.UINT32, nil, nil, nil, "ID of last auction phase")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.clob_instrument = ProtoField.new("Clob Instrument", "gpw.wse.replayfulldepth.wats.v1.7.6.20.clobinstrument", ftypes.STRING, nil, nil, nil, "SingleInstrumentSummary")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.closing_capitalisation_portfolio = ProtoField.new("Closing Capitalisation Portfolio", "gpw.wse.replayfulldepth.wats.v1.7.6.20.closingcapitalisationportfolio", ftypes.DOUBLE, nil, nil, nil, "Capitalisation of the portfolio for the closing index expressed in the currency of the index, on basis of which the closing index is calculated")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.closing_index_value = ProtoField.new("Closing Index Value", "gpw.wse.replayfulldepth.wats.v1.7.6.20.closingindexvalue", ftypes.DOUBLE)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.closing_price = ProtoField.new("Closing Price", "gpw.wse.replayfulldepth.wats.v1.7.6.20.closingprice", ftypes.DOUBLE, nil, nil, nil, "Closing Price (CP)")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.closing_price_type = ProtoField.new("Closing Price Type", "gpw.wse.replayfulldepth.wats.v1.7.6.20.closingpricetype", ftypes.UINT8)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.collar_expression = ProtoField.new("Collar Expression", "gpw.wse.replayfulldepth.wats.v1.7.6.20.collarexpression", ftypes.UINT8, nil, nil, nil, "Collar expression (percentage or absolute value in reference price)")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.collar_group_id = ProtoField.new("Collar Group Id", "gpw.wse.replayfulldepth.wats.v1.7.6.20.collargroupid", ftypes.UINT32)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.collar_lower_ask = ProtoField.new("Collar Lower Ask", "gpw.wse.replayfulldepth.wats.v1.7.6.20.collarlowerask", ftypes.DOUBLE, nil, nil, nil, "Lower ask collar")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.collar_lower_bid = ProtoField.new("Collar Lower Bid", "gpw.wse.replayfulldepth.wats.v1.7.6.20.collarlowerbid", ftypes.DOUBLE, nil, nil, nil, "Lower bid collar")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.collar_lower_bound = ProtoField.new("Collar Lower Bound", "gpw.wse.replayfulldepth.wats.v1.7.6.20.collarlowerbound", ftypes.DOUBLE)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.collar_mode = ProtoField.new("Collar Mode", "gpw.wse.replayfulldepth.wats.v1.7.6.20.collarmode", ftypes.UINT8, nil, nil, nil, "Collar mode (trade price collar or order price collar)")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.collar_table_id = ProtoField.new("Collar Table Id", "gpw.wse.replayfulldepth.wats.v1.7.6.20.collartableid", ftypes.UINT32)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.collar_type = ProtoField.new("Collar Type", "gpw.wse.replayfulldepth.wats.v1.7.6.20.collartype", ftypes.UINT8, nil, nil, nil, "Collars type")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.collar_upper_ask = ProtoField.new("Collar Upper Ask", "gpw.wse.replayfulldepth.wats.v1.7.6.20.collarupperask", ftypes.DOUBLE, nil, nil, nil, "Upper ask collar")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.collar_upper_bid = ProtoField.new("Collar Upper Bid", "gpw.wse.replayfulldepth.wats.v1.7.6.20.collarupperbid", ftypes.DOUBLE, nil, nil, nil, "Upper bid collar")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.collar_value = ProtoField.new("Collar Value", "gpw.wse.replayfulldepth.wats.v1.7.6.20.collarvalue", ftypes.DOUBLE)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.correction_coefficient = ProtoField.new("Correction Coefficient", "gpw.wse.replayfulldepth.wats.v1.7.6.20.correctioncoefficient", ftypes.DOUBLE, nil, nil, nil, "Index adjustment coefficient K(t)")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.count = ProtoField.new("Count", "gpw.wse.replayfulldepth.wats.v1.7.6.20.count", ftypes.UINT8, nil, nil, nil, "How many elements does IndexUnderlyings contain")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.cross_instrument = ProtoField.new("Cross Instrument", "gpw.wse.replayfulldepth.wats.v1.7.6.20.crossinstrument", ftypes.STRING, nil, nil, nil, "SingleInstrumentSummary")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.currency = ProtoField.new("Currency", "gpw.wse.replayfulldepth.wats.v1.7.6.20.currency", ftypes.UINT16, nil, nil, nil, "Trading currency (e.g")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.date = ProtoField.new("Date", "gpw.wse.replayfulldepth.wats.v1.7.6.20.date", ftypes.UINT32, nil, nil, nil, "Date of the business session when provided and 0 for StartOfTechnicalSession and EndOfTechnicalSession events")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.date_validity = ProtoField.new("Date Validity", "gpw.wse.replayfulldepth.wats.v1.7.6.20.datevalidity", ftypes.UINT32, nil, nil, nil, "Date of validity of index portfolio")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.days_since_last_publication = ProtoField.new("Days Since Last Publication", "gpw.wse.replayfulldepth.wats.v1.7.6.20.dayssincelastpublication", ftypes.UINT8, nil, nil, nil, "Number of calendar days between current session and the previous session day")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.delta = ProtoField.new("Delta", "gpw.wse.replayfulldepth.wats.v1.7.6.20.delta", ftypes.DOUBLE, nil, nil, nil, "Value of Delta indicator from the current session")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.description = ProtoField.new("Description", "gpw.wse.replayfulldepth.wats.v1.7.6.20.description", ftypes.STRING, nil, nil, nil, "Financial instrument code")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.difference_central_spread = ProtoField.new("Difference Central Spread", "gpw.wse.replayfulldepth.wats.v1.7.6.20.differencecentralspread", ftypes.DOUBLE, nil, nil, nil, "The point difference between midSpreadIndex and indexValue")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.dividend = ProtoField.new("Dividend", "gpw.wse.replayfulldepth.wats.v1.7.6.20.dividend", ftypes.UINT8, nil, nil, nil, "The positive field value (true) informs that the instruments are traded the first time after determining the right to dividend")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.dividend_rate = ProtoField.new("Dividend Rate", "gpw.wse.replayfulldepth.wats.v1.7.6.20.dividendrate", ftypes.DOUBLE, nil, nil, nil, "Dividend rate for the company is given on the basis of dividends paid by companies being the base instrument for futures and options")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.dynamic_collar_volatility_auction_id = ProtoField.new("Dynamic Collar Volatility Auction Id", "gpw.wse.replayfulldepth.wats.v1.7.6.20.dynamiccollarvolatilityauctionid", ftypes.UINT32)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.encryption_key_id = ProtoField.new("Encryption Key Id", "gpw.wse.replayfulldepth.wats.v1.7.6.20.encryptionkeyid", ftypes.UINT32, nil, nil, nil, "Encryption Key ID - reference to a EncryptionKey message")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.encryption_offset = ProtoField.new("Encryption Offset", "gpw.wse.replayfulldepth.wats.v1.7.6.20.encryptionoffset", ftypes.UINT64, nil, nil, nil, "Encryption byte offset")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.end_seq_num = ProtoField.new("End Seq Num", "gpw.wse.replayfulldepth.wats.v1.7.6.20.endseqnum", ftypes.UINT32, nil, nil, nil, "Final sequence number for the requested range")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.end_trading_date = ProtoField.new("End Trading Date", "gpw.wse.replayfulldepth.wats.v1.7.6.20.endtradingdate", ftypes.UINT32, nil, nil, nil, "End of trading date")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.entry_number = ProtoField.new("Entry Number", "gpw.wse.replayfulldepth.wats.v1.7.6.20.entrynumber", ftypes.UINT8, nil, nil, nil, "News entry number")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.event_type = ProtoField.new("Event Type", "gpw.wse.replayfulldepth.wats.v1.7.6.20.eventtype", ftypes.UINT8, nil, nil, nil, "Test event type")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.execution_price = ProtoField.new("Execution Price", "gpw.wse.replayfulldepth.wats.v1.7.6.20.executionprice", ftypes.DOUBLE, nil, nil, nil, "Price at which the order was executed")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.execution_quantity = ProtoField.new("Execution Quantity", "gpw.wse.replayfulldepth.wats.v1.7.6.20.executionquantity", ftypes.UINT64, nil, nil, nil, "The order’s executed quantity")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.exercise_type = ProtoField.new("Exercise Type", "gpw.wse.replayfulldepth.wats.v1.7.6.20.exercisetype", ftypes.UINT8, nil, nil, nil, "Identifier of exercise style")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.expiry_date = ProtoField.new("Expiry Date", "gpw.wse.replayfulldepth.wats.v1.7.6.20.expirydate", ftypes.UINT32, nil, nil, nil, "Expiration date")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.ext_dynamic_collar_volatility_auction_id = ProtoField.new("Ext Dynamic Collar Volatility Auction Id", "gpw.wse.replayfulldepth.wats.v1.7.6.20.extdynamiccollarvolatilityauctionid", ftypes.UINT32, nil, nil, nil, "ID of Dynamic Collar Volatility Auction")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.ext_static_collar_volatility_auction_id = ProtoField.new("Ext Static Collar Volatility Auction Id", "gpw.wse.replayfulldepth.wats.v1.7.6.20.extstaticcollarvolatilityauctionid", ftypes.UINT32, nil, nil, nil, "ID of Static Collar Volatility Auction")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.external_underlying_id = ProtoField.new("External Underlying Id", "gpw.wse.replayfulldepth.wats.v1.7.6.20.externalunderlyingid", ftypes.UINT32)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.first_trading_date = ProtoField.new("First Trading Date", "gpw.wse.replayfulldepth.wats.v1.7.6.20.firsttradingdate", ftypes.UINT32, nil, nil, nil, "First trading day of the financial instrument")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.fisn = ProtoField.new("Fisn", "gpw.wse.replayfulldepth.wats.v1.7.6.20.fisn", ftypes.STRING, nil, nil, nil, "Product FISN (Financial Instrument Short Name) code")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.gamma = ProtoField.new("Gamma", "gpw.wse.replayfulldepth.wats.v1.7.6.20.gamma", ftypes.DOUBLE, nil, nil, nil, "Value of Gamma indicator from the current session")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.has_days_since_last_publication = ProtoField.new("Has Days Since Last Publication", "gpw.wse.replayfulldepth.wats.v1.7.6.20.hasdayssincelastpublication", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.has_difference_central_spread = ProtoField.new("Has Difference Central Spread", "gpw.wse.replayfulldepth.wats.v1.7.6.20.hasdifferencecentralspread", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.has_index_value_ask = ProtoField.new("Has Index Value Ask", "gpw.wse.replayfulldepth.wats.v1.7.6.20.hasindexvalueask", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.has_index_value_bid = ProtoField.new("Has Index Value Bid", "gpw.wse.replayfulldepth.wats.v1.7.6.20.hasindexvaluebid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.has_instrument_id = ProtoField.new("Has Instrument Id", "gpw.wse.replayfulldepth.wats.v1.7.6.20.hasinstrumentid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.has_mid_spread_index = ProtoField.new("Has Mid Spread Index", "gpw.wse.replayfulldepth.wats.v1.7.6.20.hasmidspreadindex", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.has_number_of_dividends = ProtoField.new("Has Number Of Dividends", "gpw.wse.replayfulldepth.wats.v1.7.6.20.hasnumberofdividends", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.has_session_avg = ProtoField.new("Has Session Avg", "gpw.wse.replayfulldepth.wats.v1.7.6.20.hassessionavg", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.has_trading_value = ProtoField.new("Has Trading Value", "gpw.wse.replayfulldepth.wats.v1.7.6.20.hastradingvalue", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.hybrid_instrument = ProtoField.new("Hybrid Instrument", "gpw.wse.replayfulldepth.wats.v1.7.6.20.hybridinstrument", ftypes.STRING, nil, nil, nil, "SingleInstrumentSummary")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.iceberg_min_value = ProtoField.new("Iceberg Min Value", "gpw.wse.replayfulldepth.wats.v1.7.6.20.icebergminvalue", ftypes.DOUBLE, nil, nil, nil, "Minimum iceberg order value")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.id = ProtoField.new("Id", "gpw.wse.replayfulldepth.wats.v1.7.6.20.id", ftypes.UINT32, nil, nil, nil, "ID of the market structure")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.ind_index_opening_portfolio = ProtoField.new("Ind Index Opening Portfolio", "gpw.wse.replayfulldepth.wats.v1.7.6.20.indindexopeningportfolio", ftypes.DOUBLE, nil, nil, nil, "Indicator of the index opening portfolio W(t)")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.index_base_capitalisation = ProtoField.new("Index Base Capitalisation", "gpw.wse.replayfulldepth.wats.v1.7.6.20.indexbasecapitalisation", ftypes.DOUBLE)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.index_base_date = ProtoField.new("Index Base Date", "gpw.wse.replayfulldepth.wats.v1.7.6.20.indexbasedate", ftypes.UINT32)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.index_base_value = ProtoField.new("Index Base Value", "gpw.wse.replayfulldepth.wats.v1.7.6.20.indexbasevalue", ftypes.DOUBLE)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.index_id = ProtoField.new("Index Id", "gpw.wse.replayfulldepth.wats.v1.7.6.20.indexid", ftypes.UINT32, nil, nil, nil, "ID of index")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.index_level_code = ProtoField.new("Index Level Code", "gpw.wse.replayfulldepth.wats.v1.7.6.20.indexlevelcode", ftypes.UINT8, nil, nil, nil, "Level of the index")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.index_publication_schedule = ProtoField.new("Index Publication Schedule", "gpw.wse.replayfulldepth.wats.v1.7.6.20.indexpublicationschedule", ftypes.UINT8, nil, nil, nil, "Mode of index dissemination")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.index_type = ProtoField.new("Index Type", "gpw.wse.replayfulldepth.wats.v1.7.6.20.indextype", ftypes.UINT8, nil, nil, nil, "Index product classification")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.index_underlying = ProtoField.new("Index Underlying", "gpw.wse.replayfulldepth.wats.v1.7.6.20.indexunderlying", ftypes.STRING, nil, nil, nil, "IndexUnderlying")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.index_underlying_type = ProtoField.new("Index Underlying Type", "gpw.wse.replayfulldepth.wats.v1.7.6.20.indexunderlyingtype", ftypes.UINT8, nil, nil, nil, "Underlying type of index")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.index_underlyings = ProtoField.new("Index Underlyings", "gpw.wse.replayfulldepth.wats.v1.7.6.20.indexunderlyings", ftypes.STRING, nil, nil, nil, "IndexUnderlyings")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.index_value = ProtoField.new("Index Value", "gpw.wse.replayfulldepth.wats.v1.7.6.20.indexvalue", ftypes.DOUBLE, nil, nil, nil, "The value of the last level for the index according to the definition provided in the indexLevelCode")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.index_value_ask = ProtoField.new("Index Value Ask", "gpw.wse.replayfulldepth.wats.v1.7.6.20.indexvalueask", ftypes.DOUBLE, nil, nil, nil, "Value of the sell index based on the best sell offers of instruments")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.index_value_bid = ProtoField.new("Index Value Bid", "gpw.wse.replayfulldepth.wats.v1.7.6.20.indexvaluebid", ftypes.DOUBLE, nil, nil, nil, "Value of the buy index based on the best sell offers of instruments")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.indexation_table_entry_date = ProtoField.new("Indexation Table Entry Date", "gpw.wse.replayfulldepth.wats.v1.7.6.20.indexationtableentrydate", ftypes.UINT32)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.indexation_table_entry_value = ProtoField.new("Indexation Table Entry Value", "gpw.wse.replayfulldepth.wats.v1.7.6.20.indexationtableentryvalue", ftypes.DOUBLE)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.indicative_matching_price = ProtoField.new("Indicative Matching Price", "gpw.wse.replayfulldepth.wats.v1.7.6.20.indicativematchingprice", ftypes.DOUBLE, nil, nil, nil, "Indicative Matching Price (IMP)")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.indicative_matching_volume = ProtoField.new("Indicative Matching Volume", "gpw.wse.replayfulldepth.wats.v1.7.6.20.indicativematchingvolume", ftypes.UINT64, nil, nil, nil, "Indicative Matching Volume (IMV)")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.initial_phase_id = ProtoField.new("Initial Phase Id", "gpw.wse.replayfulldepth.wats.v1.7.6.20.initialphaseid", ftypes.UINT32, nil, nil, nil, "Id of starting phase for the instrument")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.instrument_id = ProtoField.new("Instrument Id", "gpw.wse.replayfulldepth.wats.v1.7.6.20.instrumentid", ftypes.UINT32, nil, nil, nil, "ID of financial instrument")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.instrument_packet = ProtoField.new("Instrument Packet", "gpw.wse.replayfulldepth.wats.v1.7.6.20.instrumentpacket", ftypes.UINT64, nil, nil, nil, "Instrument packet in index portfolio / of information product")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.interest_rate = ProtoField.new("Interest Rate", "gpw.wse.replayfulldepth.wats.v1.7.6.20.interestrate", ftypes.DOUBLE, nil, nil, nil, "Interest rate is determined on the basis of WIBOR/WIBID/WIRON rates for each expiration date of options and futures")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.interim_dividend_right = ProtoField.new("Interim Dividend Right", "gpw.wse.replayfulldepth.wats.v1.7.6.20.interimdividendright", ftypes.UINT8, nil, nil, nil, "The positive field value (true) informs that the instruments are traded the first time after determining the interim dividend right")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.is_correction = ProtoField.new("Is Correction", "gpw.wse.replayfulldepth.wats.v1.7.6.20.iscorrection", ftypes.UINT8, nil, nil, nil, "Previous message correction flag")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.is_encrypted = ProtoField.new("Is Encrypted", "gpw.wse.replayfulldepth.wats.v1.7.6.20.isencrypted", ftypes.UINT8, nil, nil, nil, "A boolean value specifying whether the level is encrypted")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.is_leverage = ProtoField.new("Is Leverage", "gpw.wse.replayfulldepth.wats.v1.7.6.20.isleverage", ftypes.UINT8, nil, nil, nil, "Identifier of leverage instruments")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.issue_size = ProtoField.new("Issue Size", "gpw.wse.replayfulldepth.wats.v1.7.6.20.issuesize", ftypes.UINT64, nil, nil, nil, "Size of the issue (depends on the issue size type)")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.issuer = ProtoField.new("Issuer", "gpw.wse.replayfulldepth.wats.v1.7.6.20.issuer", ftypes.STRING, nil, nil, nil, "Name of the issuer")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.issuer_reg_country = ProtoField.new("Issuer Reg Country", "gpw.wse.replayfulldepth.wats.v1.7.6.20.issuerregcountry", ftypes.UINT16, nil, nil, nil, "Identifier of the country of the registration")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.items = ProtoField.new("Items", "gpw.wse.replayfulldepth.wats.v1.7.6.20.items", ftypes.STRING, nil, nil, nil, "IndexUnderlying Array")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.kid = ProtoField.new("Kid", "gpw.wse.replayfulldepth.wats.v1.7.6.20.kid", ftypes.STRING)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.kid_issue_date = ProtoField.new("Kid Issue Date", "gpw.wse.replayfulldepth.wats.v1.7.6.20.kidissuedate", ftypes.UINT32)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.last_trade_date = ProtoField.new("Last Trade Date", "gpw.wse.replayfulldepth.wats.v1.7.6.20.lasttradedate", ftypes.UINT32, nil, nil, nil, "The date of execution of the last trade for the given instrument")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.last_traded_price = ProtoField.new("Last Traded Price", "gpw.wse.replayfulldepth.wats.v1.7.6.20.lasttradedprice", ftypes.DOUBLE, nil, nil, nil, "Last Traded Price (LTP)")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.last_trading_date = ProtoField.new("Last Trading Date", "gpw.wse.replayfulldepth.wats.v1.7.6.20.lasttradingdate", ftypes.UINT32, nil, nil, nil, "Last trading day of the financial instrument")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.liquidity = ProtoField.new("Liquidity", "gpw.wse.replayfulldepth.wats.v1.7.6.20.liquidity", ftypes.UINT8, nil, nil, nil, "Liquidity flag, true - liquid, false - Illiquid")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.liquidity_support_pge = ProtoField.new("Liquidity Support Pge", "gpw.wse.replayfulldepth.wats.v1.7.6.20.liquiditysupportpge", ftypes.UINT8, nil, nil, nil, "The field informs if the company entered to Liquidity Support Programme")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.lot_size = ProtoField.new("Lot Size", "gpw.wse.replayfulldepth.wats.v1.7.6.20.lotsize", ftypes.UINT32, nil, nil, nil, "Lot size for the instrument")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.lower = ProtoField.new("Lower", "gpw.wse.replayfulldepth.wats.v1.7.6.20.lower", ftypes.DOUBLE, nil, nil, nil, "Value of the lower Price collar")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.lower_ask = ProtoField.new("Lower Ask", "gpw.wse.replayfulldepth.wats.v1.7.6.20.lowerask", ftypes.DOUBLE, nil, nil, nil, "Value of the lower ask Price collar")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.lower_bid = ProtoField.new("Lower Bid", "gpw.wse.replayfulldepth.wats.v1.7.6.20.lowerbid", ftypes.DOUBLE, nil, nil, nil, "Value of the lower bid Price collar")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.lower_bound = ProtoField.new("Lower Bound", "gpw.wse.replayfulldepth.wats.v1.7.6.20.lowerbound", ftypes.DOUBLE, nil, nil, nil, "Tick size lower bound")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.lower_liquidity = ProtoField.new("Lower Liquidity", "gpw.wse.replayfulldepth.wats.v1.7.6.20.lowerliquidity", ftypes.UINT8, nil, nil, nil, "The positive field value (true) informs if the company was qualified to Lower Liquidity Space")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.marker_price_change = ProtoField.new("Marker Price Change", "gpw.wse.replayfulldepth.wats.v1.7.6.20.markerpricechange", ftypes.UINT8, nil, nil, nil, "The field contains the direction of the percentage change in the instrument closing price from the current session in relation to the reference price")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.market = ProtoField.new("Market", "gpw.wse.replayfulldepth.wats.v1.7.6.20.market", ftypes.UINT8, nil, nil, nil, "Defines the market the instrument belongs to")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.market_id = ProtoField.new("Market Id", "gpw.wse.replayfulldepth.wats.v1.7.6.20.marketid", ftypes.STRING, nil, nil, nil, "Market structure's Market Identifier Code (MIC) as specified in ISO 10383")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.market_model_type = ProtoField.new("Market Model Type", "gpw.wse.replayfulldepth.wats.v1.7.6.20.marketmodeltype", ftypes.UINT8)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.market_structure_id = ProtoField.new("Market Structure Id", "gpw.wse.replayfulldepth.wats.v1.7.6.20.marketstructureid", ftypes.UINT32, nil, nil, nil, "ID of the financial instrument’s market segment")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.max_depth = ProtoField.new("Max Depth", "gpw.wse.replayfulldepth.wats.v1.7.6.20.maxdepth", ftypes.UINT8, nil, nil, nil, "The number of BBO levels contained in the message")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.max_price = ProtoField.new("Max Price", "gpw.wse.replayfulldepth.wats.v1.7.6.20.maxprice", ftypes.DOUBLE, nil, nil, nil, "Highest price of the instrument on the current trading day")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.message_length = ProtoField.new("Message Length", "gpw.wse.replayfulldepth.wats.v1.7.6.20.messagelength", ftypes.UINT16, nil, nil, nil, "Length of the message, which the worked example of section 6.1.4.2 shows includes the 42 byte header: an Instrument message states length 741 and occupies 741 bytes")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.message_type = ProtoField.new("Message Type", "gpw.wse.replayfulldepth.wats.v1.7.6.20.messagetype", ftypes.UINT16, nil, nil, nil, "Type of the message")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.message_version = ProtoField.new("Message Version", "gpw.wse.replayfulldepth.wats.v1.7.6.20.messageversion", ftypes.UINT16, nil, nil, nil, "Message version, used to differentiate between messages sent using different versions of the protocol")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.mic = ProtoField.new("Mic", "gpw.wse.replayfulldepth.wats.v1.7.6.20.mic", ftypes.STRING, nil, nil, nil, "Market structure's Market Identifier Code (MIC) as specified in ISO 10383")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.mid_spread_index = ProtoField.new("Mid Spread Index", "gpw.wse.replayfulldepth.wats.v1.7.6.20.midspreadindex", ftypes.DOUBLE, nil, nil, nil, "Mean of indexValueBid and indexValueAsk")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.min_price = ProtoField.new("Min Price", "gpw.wse.replayfulldepth.wats.v1.7.6.20.minprice", ftypes.DOUBLE, nil, nil, nil, "Lowest price of the instrument on the current trading day")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.mm_buy_quote_level = ProtoField.new("Mm Buy Quote Level", "gpw.wse.replayfulldepth.wats.v1.7.6.20.mmbuyquotelevel", ftypes.UINT8, nil, nil, nil, "Id of an level on which mm quote rests (0 means no mm)")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.mm_quote = ProtoField.new("Mm Quote", "gpw.wse.replayfulldepth.wats.v1.7.6.20.mmquote", ftypes.UINT8, nil, nil, nil, "Market maker quote flag")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.mm_sell_quote_level = ProtoField.new("Mm Sell Quote Level", "gpw.wse.replayfulldepth.wats.v1.7.6.20.mmsellquotelevel", ftypes.UINT8, nil, nil, nil, "Id of an level on which mm quote rests (0 means no mm)")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.mmt_agency_cross_trade_indicator = ProtoField.new("Mmt Agency Cross Trade Indicator", "gpw.wse.replayfulldepth.wats.v1.7.6.20.mmtagencycrosstradeindicator", ftypes.UINT8)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.mmt_algorithmic_indicator = ProtoField.new("Mmt Algorithmic Indicator", "gpw.wse.replayfulldepth.wats.v1.7.6.20.mmtalgorithmicindicator", ftypes.UINT8)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.mmt_benchmark_reference_price_indicator = ProtoField.new("Mmt Benchmark Reference Price Indicator", "gpw.wse.replayfulldepth.wats.v1.7.6.20.mmtbenchmarkreferencepriceindicator", ftypes.UINT8, nil, nil, nil, "MMT Benchmark / Reference Price Indicator")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.mmt_market_mechanism = ProtoField.new("Mmt Market Mechanism", "gpw.wse.replayfulldepth.wats.v1.7.6.20.mmtmarketmechanism", ftypes.UINT8)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.mmt_modification_indicator = ProtoField.new("Mmt Modification Indicator", "gpw.wse.replayfulldepth.wats.v1.7.6.20.mmtmodificationindicator", ftypes.UINT8)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.mmt_negotiation_indicator = ProtoField.new("Mmt Negotiation Indicator", "gpw.wse.replayfulldepth.wats.v1.7.6.20.mmtnegotiationindicator", ftypes.UINT8)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.mmt_off_book_automated_indicator = ProtoField.new("Mmt Off Book Automated Indicator", "gpw.wse.replayfulldepth.wats.v1.7.6.20.mmtoffbookautomatedindicator", ftypes.UINT8)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.mmt_ordinary_trade_indicator = ProtoField.new("Mmt Ordinary Trade Indicator", "gpw.wse.replayfulldepth.wats.v1.7.6.20.mmtordinarytradeindicator", ftypes.UINT8)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.mmt_post_trade_deferral_reason = ProtoField.new("Mmt Post Trade Deferral Reason", "gpw.wse.replayfulldepth.wats.v1.7.6.20.mmtposttradedeferralreason", ftypes.UINT8, nil, nil, nil, "MMT Post-Trade Deferral Reason")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.mmt_post_trade_deferral_type = ProtoField.new("Mmt Post Trade Deferral Type", "gpw.wse.replayfulldepth.wats.v1.7.6.20.mmtposttradedeferraltype", ftypes.UINT8, nil, nil, nil, "MMT Post-Trade Deferral Type")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.mmt_special_dividend_indicator = ProtoField.new("Mmt Special Dividend Indicator", "gpw.wse.replayfulldepth.wats.v1.7.6.20.mmtspecialdividendindicator", ftypes.UINT8)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.mmt_trading_mode = ProtoField.new("Mmt Trading Mode", "gpw.wse.replayfulldepth.wats.v1.7.6.20.mmttradingmode", ftypes.UINT8)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.mmt_transaction_category = ProtoField.new("Mmt Transaction Category", "gpw.wse.replayfulldepth.wats.v1.7.6.20.mmttransactioncategory", ftypes.UINT8)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.multiplier = ProtoField.new("Multiplier", "gpw.wse.replayfulldepth.wats.v1.7.6.20.multiplier", ftypes.DOUBLE, nil, nil, nil, "Product value multiplier")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.name = ProtoField.new("Name", "gpw.wse.replayfulldepth.wats.v1.7.6.20.name", ftypes.STRING, nil, nil, nil, "Market structure name assigned by market operator")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.news_id = ProtoField.new("News Id", "gpw.wse.replayfulldepth.wats.v1.7.6.20.newsid", ftypes.UINT32, nil, nil, nil, "News id - The news id serves as a unique reference for tracking purposes within the WATS system")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.no_trades = ProtoField.new("No Trades", "gpw.wse.replayfulldepth.wats.v1.7.6.20.notrades", ftypes.UINT64, nil, nil, nil, "Total number of transactions")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.nominal_currency = ProtoField.new("Nominal Currency", "gpw.wse.replayfulldepth.wats.v1.7.6.20.nominalcurrency", ftypes.UINT16)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.nominal_value = ProtoField.new("Nominal Value", "gpw.wse.replayfulldepth.wats.v1.7.6.20.nominalvalue", ftypes.DOUBLE, nil, nil, nil, "Nominal value of the financial instrument")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.nominal_value_type = ProtoField.new("Nominal Value Type", "gpw.wse.replayfulldepth.wats.v1.7.6.20.nominalvaluetype", ftypes.UINT8, nil, nil, nil, "Type of the product's nominal value (no nominal, constant or unknown)")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.num_of_active_instruments = ProtoField.new("Num Of Active Instruments", "gpw.wse.replayfulldepth.wats.v1.7.6.20.numofactiveinstruments", ftypes.UINT16, nil, nil, nil, "Number of instruments – participants of the index, for which the quotation was set during the session")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.num_of_components = ProtoField.new("Num Of Components", "gpw.wse.replayfulldepth.wats.v1.7.6.20.numofcomponents", ftypes.UINT16, nil, nil, nil, "Total number of instruments in the portfolio")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.number_of_dividends = ProtoField.new("Number Of Dividends", "gpw.wse.replayfulldepth.wats.v1.7.6.20.numberofdividends", ftypes.UINT16, nil, nil, nil, "Number of dividends included in the index calculation")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.open_positions = ProtoField.new("Open Positions", "gpw.wse.replayfulldepth.wats.v1.7.6.20.openpositions", ftypes.UINT32, nil, nil, nil, "Number of open positions")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.opening_index_value = ProtoField.new("Opening Index Value", "gpw.wse.replayfulldepth.wats.v1.7.6.20.openingindexvalue", ftypes.DOUBLE)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.opening_price = ProtoField.new("Opening Price", "gpw.wse.replayfulldepth.wats.v1.7.6.20.openingprice", ftypes.DOUBLE, nil, nil, nil, "The price of the first trade on the current trading day")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.option_type = ProtoField.new("Option Type", "gpw.wse.replayfulldepth.wats.v1.7.6.20.optiontype", ftypes.UINT8, nil, nil, nil, "Identifier of option type")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.options_strike_price = ProtoField.new("Options Strike Price", "gpw.wse.replayfulldepth.wats.v1.7.6.20.optionsstrikeprice", ftypes.DOUBLE, nil, nil, nil, "Option product strike price")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.order_book_event_type = ProtoField.new("Order Book Event Type", "gpw.wse.replayfulldepth.wats.v1.7.6.20.orderbookeventtype", ftypes.UINT8, nil, nil, nil, "Type/Kind of book event")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.order_count = ProtoField.new("Order Count", "gpw.wse.replayfulldepth.wats.v1.7.6.20.ordercount", ftypes.UINT16, nil, nil, nil, "Number of open orders at BBO level 1")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.order_dynamic_collar_table_id = ProtoField.new("Order Dynamic Collar Table Id", "gpw.wse.replayfulldepth.wats.v1.7.6.20.orderdynamiccollartableid", ftypes.UINT32, nil, nil, nil, "Collar table ID")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.order_static_collar_table_id = ProtoField.new("Order Static Collar Table Id", "gpw.wse.replayfulldepth.wats.v1.7.6.20.orderstaticcollartableid", ftypes.UINT32, nil, nil, nil, "Collar table ID")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.parent_id = ProtoField.new("Parent Id", "gpw.wse.replayfulldepth.wats.v1.7.6.20.parentid", ftypes.UINT32, nil, nil, nil, "ID of the market structure's parent market structure if the market structure is a sub-structure")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.pct_change = ProtoField.new("Pct Change", "gpw.wse.replayfulldepth.wats.v1.7.6.20.pctchange", ftypes.DOUBLE, nil, nil, nil, "Percentage change")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.pct_change_index_val_prev_session = ProtoField.new("Pct Change Index Val Prev Session", "gpw.wse.replayfulldepth.wats.v1.7.6.20.pctchangeindexvalprevsession", ftypes.DOUBLE, nil, nil, nil, "Percentage change of the index value in relation to the value of the closing index from the previous session")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.pct_change_index_val_prev_year = ProtoField.new("Pct Change Index Val Prev Year", "gpw.wse.replayfulldepth.wats.v1.7.6.20.pctchangeindexvalprevyear", ftypes.DOUBLE, nil, nil, nil, "Percentage change of the index value in relation to its value at the end of the previous year")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.pos_type = ProtoField.new("Pos Type", "gpw.wse.replayfulldepth.wats.v1.7.6.20.postype", ftypes.UINT8, nil, nil, nil, "Type of quantity returned")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.pre_trade_check_max_price = ProtoField.new("Pre Trade Check Max Price", "gpw.wse.replayfulldepth.wats.v1.7.6.20.pretradecheckmaxprice", ftypes.DOUBLE, nil, nil, nil, "Maximum order price for pre-trade check")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.pre_trade_check_max_quantity = ProtoField.new("Pre Trade Check Max Quantity", "gpw.wse.replayfulldepth.wats.v1.7.6.20.pretradecheckmaxquantity", ftypes.UINT64, nil, nil, nil, "Maximum volume for pre-trade check")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.pre_trade_check_max_value = ProtoField.new("Pre Trade Check Max Value", "gpw.wse.replayfulldepth.wats.v1.7.6.20.pretradecheckmaxvalue", ftypes.DOUBLE, nil, nil, nil, "Maximum value for pre-trade check")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.pre_trade_check_min_price = ProtoField.new("Pre Trade Check Min Price", "gpw.wse.replayfulldepth.wats.v1.7.6.20.pretradecheckminprice", ftypes.DOUBLE, nil, nil, nil, "Minimum order price for pre-trade check")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.pre_trade_check_min_quantity = ProtoField.new("Pre Trade Check Min Quantity", "gpw.wse.replayfulldepth.wats.v1.7.6.20.pretradecheckminquantity", ftypes.UINT64, nil, nil, nil, "Minimum volume for pre-trade check")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.pre_trade_check_min_value = ProtoField.new("Pre Trade Check Min Value", "gpw.wse.replayfulldepth.wats.v1.7.6.20.pretradecheckminvalue", ftypes.DOUBLE, nil, nil, nil, "Minimum value for pre-trade check")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.presence_flags_index_params_presence_flags = ProtoField.new("Presence Flags Index Params Presence Flags", "gpw.wse.replayfulldepth.wats.v1.7.6.20.presenceflagsindexparamspresenceflags", ftypes.STRING, nil, nil, nil, "Indicates presence of values within IndexParams fields")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.presence_flags_index_portfolio_entry_presence_flags = ProtoField.new("Presence Flags Index Portfolio Entry Presence Flags", "gpw.wse.replayfulldepth.wats.v1.7.6.20.presenceflagsindexportfolioentrypresenceflags", ftypes.STRING, nil, nil, nil, "Indicates presence of values within IndexPortfolioEntry fields")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.presence_flags_index_summary_presence_flags = ProtoField.new("Presence Flags Index Summary Presence Flags", "gpw.wse.replayfulldepth.wats.v1.7.6.20.presenceflagsindexsummarypresenceflags", ftypes.STRING, nil, nil, nil, "Indicates presence of values within IndexSummary fields")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.presence_flags_real_time_index_presence_flags = ProtoField.new("Presence Flags Real Time Index Presence Flags", "gpw.wse.replayfulldepth.wats.v1.7.6.20.presenceflagsrealtimeindexpresenceflags", ftypes.STRING, nil, nil, nil, "Indicates presence of values within RealTimeIndex fields")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.price = ProtoField.new("Price", "gpw.wse.replayfulldepth.wats.v1.7.6.20.price", ftypes.DOUBLE, nil, nil, nil, "Auction price (final auction price)")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.price_currency = ProtoField.new("Price Currency", "gpw.wse.replayfulldepth.wats.v1.7.6.20.pricecurrency", ftypes.UINT16, nil, nil, nil, "Currency in which the price is expressed (applicable if the price is expressed as monetary value)")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.price_expression_type = ProtoField.new("Price Expression Type", "gpw.wse.replayfulldepth.wats.v1.7.6.20.priceexpressiontype", ftypes.UINT8, nil, nil, nil, "Price expression type for the financial instrument")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.price_level = ProtoField.new("Price Level", "gpw.wse.replayfulldepth.wats.v1.7.6.20.pricelevel", ftypes.STRING, nil, nil, nil, "PriceLevel")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.price_notation = ProtoField.new("Price Notation", "gpw.wse.replayfulldepth.wats.v1.7.6.20.pricenotation", ftypes.UINT8, nil, nil, nil, "Indication as to whether the price is expressed in monetary value, in percentage or in yield")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.price_update_type = ProtoField.new("Price Update Type", "gpw.wse.replayfulldepth.wats.v1.7.6.20.priceupdatetype", ftypes.UINT8, nil, nil, nil, "Indicates price update message variant")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.price_ytm_presence = ProtoField.new("Price Ytm Presence", "gpw.wse.replayfulldepth.wats.v1.7.6.20.priceytmpresence", ftypes.STRING, nil, nil, nil, "Bit flags indicating the filling of 'value', 'valueAsk', 'valueBid' attributes in the price update message")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.priority_flag = ProtoField.new("Priority Flag", "gpw.wse.replayfulldepth.wats.v1.7.6.20.priorityflag", ftypes.UINT8, nil, nil, nil, "Priority loss flag")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.product_code = ProtoField.new("Product Code", "gpw.wse.replayfulldepth.wats.v1.7.6.20.productcode", ftypes.STRING)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.product_id = ProtoField.new("Product Id", "gpw.wse.replayfulldepth.wats.v1.7.6.20.productid", ftypes.UINT32, nil, nil, nil, "Reference to financial product definition")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.product_identification = ProtoField.new("Product Identification", "gpw.wse.replayfulldepth.wats.v1.7.6.20.productidentification", ftypes.STRING)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.product_identification_public_product_identification = ProtoField.new("Product Identification Public Product Identification", "gpw.wse.replayfulldepth.wats.v1.7.6.20.productidentificationpublicproductidentification", ftypes.STRING, nil, nil, nil, "PublicProductIdentification")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.product_identification_type = ProtoField.new("Product Identification Type", "gpw.wse.replayfulldepth.wats.v1.7.6.20.productidentificationtype", ftypes.UINT8)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.product_name = ProtoField.new("Product Name", "gpw.wse.replayfulldepth.wats.v1.7.6.20.productname", ftypes.STRING)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.product_subtype = ProtoField.new("Product Subtype", "gpw.wse.replayfulldepth.wats.v1.7.6.20.productsubtype", ftypes.UINT8, nil, nil, nil, "Subtype of the product")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.product_summary_multiplier = ProtoField.new("Product Summary Multiplier", "gpw.wse.replayfulldepth.wats.v1.7.6.20.productsummarymultiplier", ftypes.DOUBLE, nil, nil, nil, "Instrument multiplier")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.product_type = ProtoField.new("Product Type", "gpw.wse.replayfulldepth.wats.v1.7.6.20.producttype", ftypes.UINT8, nil, nil, nil, "Type of the product")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.public_order_id = ProtoField.new("Public Order Id", "gpw.wse.replayfulldepth.wats.v1.7.6.20.publicorderid", ftypes.UINT64, nil, nil, nil, "Order identifier (ID)")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.public_product_identification = ProtoField.new("Public Product Identification", "gpw.wse.replayfulldepth.wats.v1.7.6.20.publicproductidentification", ftypes.STRING, nil, nil, nil, "PublicProductIdentification")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.publication_order = ProtoField.new("Publication Order", "gpw.wse.replayfulldepth.wats.v1.7.6.20.publicationorder", ftypes.UINT16, nil, nil, nil, "Index publication presentation order")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.publication_timestamp_utc = ProtoField.new("Publication Timestamp", "gpw.wse.replayfulldepth.wats.v1.7.6.20.publicationtimestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date and time when the transaction was published by a trading venue")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.publication_timestamp = ProtoField.new("Publication Timestamp", "gpw.wse.replayfulldepth.wats.v1.7.6.20.publicationtimestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date and time when the transaction was published by a trading venue")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.quantity = ProtoField.new("Quantity", "gpw.wse.replayfulldepth.wats.v1.7.6.20.quantity", ftypes.UINT64, nil, nil, nil, "Auction quantity (final auction volume)")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.quotation_system = ProtoField.new("Quotation System", "gpw.wse.replayfulldepth.wats.v1.7.6.20.quotationsystem", ftypes.UINT8, nil, nil, nil, "The field informing about the system of listing the instrument")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.reference_instrument_id = ProtoField.new("Reference Instrument Id", "gpw.wse.replayfulldepth.wats.v1.7.6.20.referenceinstrumentid", ftypes.UINT32, nil, nil, nil, "Identifier of reference instrument")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.reference_price = ProtoField.new("Reference Price", "gpw.wse.replayfulldepth.wats.v1.7.6.20.referenceprice", ftypes.DOUBLE)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.replay_message_length = ProtoField.new("Replay Message Length", "gpw.wse.replayfulldepth.wats.v1.7.6.20.replaymessagelength", ftypes.UINT16, nil, nil, nil, "Length of the replay request message")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.replay_message_type = ProtoField.new("Replay Message Type", "gpw.wse.replayfulldepth.wats.v1.7.6.20.replaymessagetype", ftypes.UINT16, nil, nil, nil, "Type of the replay request message")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.reserved_17_index_portfolio_entry_presence_flags = ProtoField.new("Reserved 17 Index Portfolio Entry Presence Flags", "gpw.wse.replayfulldepth.wats.v1.7.6.20.reserved17indexportfolioentrypresenceflags", ftypes.UINT8, nil, base.DEC, 0xFE)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.reserved_17_index_summary_presence_flags = ProtoField.new("Reserved 17 Index Summary Presence Flags", "gpw.wse.replayfulldepth.wats.v1.7.6.20.reserved17indexsummarypresenceflags", ftypes.UINT8, nil, base.DEC, 0xFE)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.reserved_27_index_params_presence_flags = ProtoField.new("Reserved 27 Index Params Presence Flags", "gpw.wse.replayfulldepth.wats.v1.7.6.20.reserved27indexparamspresenceflags", ftypes.UINT8, nil, base.DEC, 0xFC)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.reserved_57 = ProtoField.new("Reserved 57", "gpw.wse.replayfulldepth.wats.v1.7.6.20.reserved57", ftypes.UINT8, nil, base.DEC, 0xE0)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.reserved_615 = ProtoField.new("Reserved 615", "gpw.wse.replayfulldepth.wats.v1.7.6.20.reserved615", ftypes.UINT16, nil, base.DEC, 0xFFC0)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.rho = ProtoField.new("Rho", "gpw.wse.replayfulldepth.wats.v1.7.6.20.rho", ftypes.DOUBLE, nil, nil, nil, "Value of Rho indicator from the current session")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.scenario_name = ProtoField.new("Scenario Name", "gpw.wse.replayfulldepth.wats.v1.7.6.20.scenarioname", ftypes.STRING, nil, nil, nil, "Test scenario name")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.sector = ProtoField.new("Sector", "gpw.wse.replayfulldepth.wats.v1.7.6.20.sector", ftypes.UINT16, nil, nil, nil, "Defines the sector of the economy that the company belongs to")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.sell = ProtoField.new("Sell", "gpw.wse.replayfulldepth.wats.v1.7.6.20.sell", ftypes.STRING, nil, nil, nil, "PriceLevel table")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.seq_num = ProtoField.new("Seq Num", "gpw.wse.replayfulldepth.wats.v1.7.6.20.seqnum", ftypes.UINT32, nil, nil, nil, "Initial sequence number for the requested range")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.sequence_number = ProtoField.new("Sequence Number", "gpw.wse.replayfulldepth.wats.v1.7.6.20.sequencenumber", ftypes.UINT32, nil, nil, nil, "Sequence number of the message, used for gap detection and, for orders at one price level, for priority")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.session_avg = ProtoField.new("Session Avg", "gpw.wse.replayfulldepth.wats.v1.7.6.20.sessionavg", ftypes.DOUBLE, nil, nil, nil, "Average value of the day")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.session_date = ProtoField.new("Session Date", "gpw.wse.replayfulldepth.wats.v1.7.6.20.sessiondate", ftypes.UINT32, nil, nil, nil, "Stock Exchange session date")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.session_high = ProtoField.new("Session High", "gpw.wse.replayfulldepth.wats.v1.7.6.20.sessionhigh", ftypes.DOUBLE, nil, nil, nil, "Highest value of the day")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.session_id = ProtoField.new("Session Id", "gpw.wse.replayfulldepth.wats.v1.7.6.20.sessionid", ftypes.UINT16, nil, nil, nil, "ID of the session")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.session_low = ProtoField.new("Session Low", "gpw.wse.replayfulldepth.wats.v1.7.6.20.sessionlow", ftypes.DOUBLE, nil, nil, nil, "Lowest value of the day")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.settlement_calendar_id = ProtoField.new("Settlement Calendar Id", "gpw.wse.replayfulldepth.wats.v1.7.6.20.settlementcalendarid", ftypes.UINT32)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.settlement_date = ProtoField.new("Settlement Date", "gpw.wse.replayfulldepth.wats.v1.7.6.20.settlementdate", ftypes.UINT32)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.settlement_price = ProtoField.new("Settlement Price", "gpw.wse.replayfulldepth.wats.v1.7.6.20.settlementprice", ftypes.DOUBLE)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.settlement_type = ProtoField.new("Settlement Type", "gpw.wse.replayfulldepth.wats.v1.7.6.20.settlementtype", ftypes.UINT8, nil, nil, nil, "Identifier of settlement type")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.settlement_value = ProtoField.new("Settlement Value", "gpw.wse.replayfulldepth.wats.v1.7.6.20.settlementvalue", ftypes.DOUBLE)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.side = ProtoField.new("Side", "gpw.wse.replayfulldepth.wats.v1.7.6.20.side", ftypes.UINT8, nil, nil, nil, "Side (buy or sell)")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.source_timestamp_utc = ProtoField.new("Source Timestamp", "gpw.wse.replayfulldepth.wats.v1.7.6.20.sourcetimestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date and time the source system generated the event, in nanoseconds since the Unix epoch")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.source_timestamp = ProtoField.new("Source Timestamp", "gpw.wse.replayfulldepth.wats.v1.7.6.20.sourcetimestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date and time the source system generated the event, in nanoseconds since the Unix epoch")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.split = ProtoField.new("Split", "gpw.wse.replayfulldepth.wats.v1.7.6.20.split", ftypes.UINT8, nil, nil, nil, "The positive field value (true) informs that the instruments are traded the first time after the change of the nominal value of shares")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.static_collar_volatility_auction_id = ProtoField.new("Static Collar Volatility Auction Id", "gpw.wse.replayfulldepth.wats.v1.7.6.20.staticcollarvolatilityauctionid", ftypes.UINT32)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.status = ProtoField.new("Status", "gpw.wse.replayfulldepth.wats.v1.7.6.20.status", ftypes.UINT8, nil, nil, nil, "Instrument status")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.stream_id = ProtoField.new("Stream Id", "gpw.wse.replayfulldepth.wats.v1.7.6.20.streamid", ftypes.UINT8, nil, nil, nil, "ID of the md stream")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.stressed_market = ProtoField.new("Stressed Market", "gpw.wse.replayfulldepth.wats.v1.7.6.20.stressedmarket", ftypes.UINT8, nil, nil, nil, "Stressed market conditions is called for when instrument experience high and short term intraday volatility")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.strike_price = ProtoField.new("Strike Price", "gpw.wse.replayfulldepth.wats.v1.7.6.20.strikeprice", ftypes.DOUBLE, nil, nil, nil, "Product strike price")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.strike_price_currency = ProtoField.new("Strike Price Currency", "gpw.wse.replayfulldepth.wats.v1.7.6.20.strikepricecurrency", ftypes.UINT16)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.subscription_right = ProtoField.new("Subscription Right", "gpw.wse.replayfulldepth.wats.v1.7.6.20.subscriptionright", ftypes.UINT8, nil, nil, nil, "The positive field value (true) informs that the instruments are traded the first time after determining the subscription right")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.suspended = ProtoField.new("Suspended", "gpw.wse.replayfulldepth.wats.v1.7.6.20.suspended", ftypes.UINT8, nil, nil, nil, "Is instrument suspended")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.text = ProtoField.new("Text", "gpw.wse.replayfulldepth.wats.v1.7.6.20.text", ftypes.STRING, nil, nil, nil, "News text")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.theta = ProtoField.new("Theta", "gpw.wse.replayfulldepth.wats.v1.7.6.20.theta", ftypes.DOUBLE, nil, nil, nil, "Value of Theta indicator from the current session")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.threshold_max = ProtoField.new("Threshold Max", "gpw.wse.replayfulldepth.wats.v1.7.6.20.thresholdmax", ftypes.DOUBLE, nil, nil, nil, "upper threshold for leveraged instruments")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.threshold_min = ProtoField.new("Threshold Min", "gpw.wse.replayfulldepth.wats.v1.7.6.20.thresholdmin", ftypes.DOUBLE, nil, nil, nil, "lower threshold for leveraged instruments")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.tick_size = ProtoField.new("Tick Size", "gpw.wse.replayfulldepth.wats.v1.7.6.20.ticksize", ftypes.DOUBLE, nil, nil, nil, "Size of the tick")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.tick_table_id = ProtoField.new("Tick Table Id", "gpw.wse.replayfulldepth.wats.v1.7.6.20.ticktableid", ftypes.UINT32)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.timestamp_utc = ProtoField.new("Timestamp", "gpw.wse.replayfulldepth.wats.v1.7.6.20.timestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Exact date and time of the event, in nanoseconds since the Unix epoch. Section 12.1 states the zone, that GPW WATS runs on UTC time, and the worked example of section 6.1.4.2 states the unit, 1717902001730705137 being 9 June 2024")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.timestamp = ProtoField.new("Timestamp", "gpw.wse.replayfulldepth.wats.v1.7.6.20.timestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Exact date and time of the event, in nanoseconds since the Unix epoch. Section 12.1 states the zone, that GPW WATS runs on UTC time, and the worked example of section 6.1.4.2 states the unit, 1717902001730705137 being 9 June 2024")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.title = ProtoField.new("Title", "gpw.wse.replayfulldepth.wats.v1.7.6.20.title", ftypes.STRING, nil, nil, nil, "News title, unique per message")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.total = ProtoField.new("Total", "gpw.wse.replayfulldepth.wats.v1.7.6.20.total", ftypes.UINT8, nil, nil, nil, "Total number of news entries")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.total_buy_quantity_at_imp = ProtoField.new("Total Buy Quantity At Imp", "gpw.wse.replayfulldepth.wats.v1.7.6.20.totalbuyquantityatimp", ftypes.UINT64)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.total_sell_quantity_at_imp = ProtoField.new("Total Sell Quantity At Imp", "gpw.wse.replayfulldepth.wats.v1.7.6.20.totalsellquantityatimp", ftypes.UINT64)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.total_value = ProtoField.new("Total Value", "gpw.wse.replayfulldepth.wats.v1.7.6.20.totalvalue", ftypes.DOUBLE, nil, nil, nil, "Total transaction value")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.total_volume = ProtoField.new("Total Volume", "gpw.wse.replayfulldepth.wats.v1.7.6.20.totalvolume", ftypes.UINT64, nil, nil, nil, "Total transaction volume")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.trade_dynamic_collar_table_id = ProtoField.new("Trade Dynamic Collar Table Id", "gpw.wse.replayfulldepth.wats.v1.7.6.20.tradedynamiccollartableid", ftypes.UINT32, nil, nil, nil, "Collar table ID")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.trade_id = ProtoField.new("Trade Id", "gpw.wse.replayfulldepth.wats.v1.7.6.20.tradeid", ftypes.UINT32, nil, nil, nil, "ID of the trade")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.trade_nominal_value = ProtoField.new("Trade Nominal Value", "gpw.wse.replayfulldepth.wats.v1.7.6.20.tradenominalvalue", ftypes.DOUBLE, nil, nil, nil, "Nominal value")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.trade_settlement_value = ProtoField.new("Trade Settlement Value", "gpw.wse.replayfulldepth.wats.v1.7.6.20.tradesettlementvalue", ftypes.DOUBLE, nil, nil, nil, "Settlement value")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.trade_static_collar_table_id = ProtoField.new("Trade Static Collar Table Id", "gpw.wse.replayfulldepth.wats.v1.7.6.20.tradestaticcollartableid", ftypes.UINT32, nil, nil, nil, "Collar table ID")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.trade_to_be_cleared = ProtoField.new("Trade To Be Cleared", "gpw.wse.replayfulldepth.wats.v1.7.6.20.tradetobecleared", ftypes.UINT8, nil, nil, nil, "Code to identify whether the transaction will be cleared")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.trading_currency = ProtoField.new("Trading Currency", "gpw.wse.replayfulldepth.wats.v1.7.6.20.tradingcurrency", ftypes.UINT16)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.trading_phase_id = ProtoField.new("Trading Phase Id", "gpw.wse.replayfulldepth.wats.v1.7.6.20.tradingphaseid", ftypes.UINT32)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.trading_phase_max_block_settlement_cycle = ProtoField.new("Trading Phase Max Block Settlement Cycle", "gpw.wse.replayfulldepth.wats.v1.7.6.20.tradingphasemaxblocksettlementcycle", ftypes.UINT8, nil, nil, nil, "Max settlement cycle for block transactions")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.trading_phase_settlement_cycle = ProtoField.new("Trading Phase Settlement Cycle", "gpw.wse.replayfulldepth.wats.v1.7.6.20.tradingphasesettlementcycle", ftypes.UINT8, nil, nil, nil, "Settlement cycle for transactions made during a continuous phase")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.trading_phase_start_time_utc = ProtoField.new("Trading Phase Start Time", "gpw.wse.replayfulldepth.wats.v1.7.6.20.tradingphasestarttime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.trading_phase_start_time = ProtoField.new("Trading Phase Start Time", "gpw.wse.replayfulldepth.wats.v1.7.6.20.tradingphasestarttime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.trading_phase_type = ProtoField.new("Trading Phase Type", "gpw.wse.replayfulldepth.wats.v1.7.6.20.tradingphasetype", ftypes.UINT8, nil, nil, nil, "Type of matching algorithm")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.trading_schedule_id = ProtoField.new("Trading Schedule Id", "gpw.wse.replayfulldepth.wats.v1.7.6.20.tradingscheduleid", ftypes.UINT32)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.trading_session_event = ProtoField.new("Trading Session Event", "gpw.wse.replayfulldepth.wats.v1.7.6.20.tradingsessionevent", ftypes.UINT8, nil, nil, nil, "Identifies an event related to the trading status of a trading session")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.trading_timestamp_utc = ProtoField.new("Trading Timestamp", "gpw.wse.replayfulldepth.wats.v1.7.6.20.tradingtimestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date and time when the transaction was executed")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.trading_timestamp = ProtoField.new("Trading Timestamp", "gpw.wse.replayfulldepth.wats.v1.7.6.20.tradingtimestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date and time when the transaction was executed")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.trading_value = ProtoField.new("Trading Value", "gpw.wse.replayfulldepth.wats.v1.7.6.20.tradingvalue", ftypes.DOUBLE, nil, nil, nil, "Value of trading in the instruments from the given index")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.trading_value_currency = ProtoField.new("Trading Value Currency", "gpw.wse.replayfulldepth.wats.v1.7.6.20.tradingvaluecurrency", ftypes.DOUBLE, nil, nil, nil, "The field comprises the trading value expressed in trading currency")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.uncrossing = ProtoField.new("Uncrossing", "gpw.wse.replayfulldepth.wats.v1.7.6.20.uncrossing", ftypes.UINT8, nil, nil, nil, "True if the phase includes an uncrossing")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.underlying_instrument_id = ProtoField.new("Underlying Instrument Id", "gpw.wse.replayfulldepth.wats.v1.7.6.20.underlyinginstrumentid", ftypes.UINT32, nil, nil, nil, "Identifier of the underlying instrument")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.upper = ProtoField.new("Upper", "gpw.wse.replayfulldepth.wats.v1.7.6.20.upper", ftypes.DOUBLE, nil, nil, nil, "Value of the upper Price collar")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.upper_ask = ProtoField.new("Upper Ask", "gpw.wse.replayfulldepth.wats.v1.7.6.20.upperask", ftypes.DOUBLE, nil, nil, nil, "Value of the upper ask Price collar")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.upper_bid = ProtoField.new("Upper Bid", "gpw.wse.replayfulldepth.wats.v1.7.6.20.upperbid", ftypes.DOUBLE, nil, nil, nil, "Value of the upper bid Price collar")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.us_indicator = ProtoField.new("Us Indicator", "gpw.wse.replayfulldepth.wats.v1.7.6.20.usindicator", ftypes.UINT8, nil, nil, nil, "Identifier of the us indicator")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.value = ProtoField.new("Value", "gpw.wse.replayfulldepth.wats.v1.7.6.20.value", ftypes.DOUBLE, nil, nil, nil, "Indicates the updated price or YTM")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.value_ask = ProtoField.new("Value Ask", "gpw.wse.replayfulldepth.wats.v1.7.6.20.valueask", ftypes.DOUBLE, nil, nil, nil, "Indicates the updated ask price or ask YTM")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.value_ask_price_ytm_presence = ProtoField.new("Value Ask Price Ytm Presence", "gpw.wse.replayfulldepth.wats.v1.7.6.20.valueaskpriceytmpresence", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0004, "An ask price was provided")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.value_at_risk = ProtoField.new("Value At Risk", "gpw.wse.replayfulldepth.wats.v1.7.6.20.valueatrisk", ftypes.UINT8)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.value_bid = ProtoField.new("Value Bid", "gpw.wse.replayfulldepth.wats.v1.7.6.20.valuebid", ftypes.DOUBLE, nil, nil, nil, "Indicates the updated bid price or bid YTM")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.value_bid_price_ytm_presence = ProtoField.new("Value Bid Price Ytm Presence", "gpw.wse.replayfulldepth.wats.v1.7.6.20.valuebidpriceytmpresence", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0002, "A bid price was provided")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.value_price_ytm_presence = ProtoField.new("Value Price Ytm Presence", "gpw.wse.replayfulldepth.wats.v1.7.6.20.valuepriceytmpresence", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0001, "A price was provided")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.vega = ProtoField.new("Vega", "gpw.wse.replayfulldepth.wats.v1.7.6.20.vega", ftypes.DOUBLE, nil, nil, nil, "Value of Vega indicator from the current session")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.version_number = ProtoField.new("Version Number", "gpw.wse.replayfulldepth.wats.v1.7.6.20.versionnumber", ftypes.UINT8, nil, nil, nil, "Version of the derivative")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.volatility = ProtoField.new("Volatility", "gpw.wse.replayfulldepth.wats.v1.7.6.20.volatility", ftypes.DOUBLE, nil, nil, nil, "Volatility is calculated according to algorithm worked out by the WSE")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.vwap = ProtoField.new("Vwap", "gpw.wse.replayfulldepth.wats.v1.7.6.20.vwap", ftypes.DOUBLE, nil, nil, nil, "Volume-weighted average price")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.weekdays = ProtoField.new("Weekdays", "gpw.wse.replayfulldepth.wats.v1.7.6.20.weekdays", ftypes.UINT8, nil, nil, nil, "Boolean array of weekdays (Monday to Sunday) open or closed for trading; true – weekday open for trading, false – weekday closed for trading")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.ytm_ask_no_calc = ProtoField.new("Ytm Ask No Calc", "gpw.wse.replayfulldepth.wats.v1.7.6.20.ytmasknocalc", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0020, "Ask YTM was not provided due to the absence of its calculation")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.ytm_bid_no_calc = ProtoField.new("Ytm Bid No Calc", "gpw.wse.replayfulldepth.wats.v1.7.6.20.ytmbidnocalc", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0010, "Bid YTM was not provided due to the absence of its calculation")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.ytm_no_calc = ProtoField.new("Ytm No Calc", "gpw.wse.replayfulldepth.wats.v1.7.6.20.ytmnocalc", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0008, "YTM was not provided due to the absence of its calculation")

-- Gpw Wse ReplayFullDepth Wats 1.7.6.20 Framing
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.message = ProtoField.new("Message", "gpw.wse.replayfulldepth.wats.v1.7.6.20.message", ftypes.STRING)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.message_header = ProtoField.new("Message Header", "gpw.wse.replayfulldepth.wats.v1.7.6.20.messageheader", ftypes.STRING, nil, nil, nil, "Every market data message opens with the same 42 byte header")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.packet = ProtoField.new("Packet", "gpw.wse.replayfulldepth.wats.v1.7.6.20.packet", ftypes.STRING, nil, nil, nil, "Gpw Wats Snapshot and Replay Packet")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.replay_request_header = ProtoField.new("Replay Request Header", "gpw.wse.replayfulldepth.wats.v1.7.6.20.replayrequestheader", ftypes.STRING, nil, nil, nil, "The replay request carries a four byte header of its own, not the 42 byte market data header")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.replay_request_message = ProtoField.new("Replay Request Message", "gpw.wse.replayfulldepth.wats.v1.7.6.20.replayrequestmessage", ftypes.STRING)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.replay_request_packet = ProtoField.new("Replay Request Packet", "gpw.wse.replayfulldepth.wats.v1.7.6.20.replayrequestpacket", ftypes.STRING, nil, nil, nil, "Gpw Wats Replay Request Packet")

-- Gpw Wse ReplayFullDepth 1.7.6.20 Application Messages
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.accrued_interest_table_entry = ProtoField.new("Accrued Interest Table Entry", "gpw.wse.replayfulldepth.wats.v1.7.6.20.accruedinteresttableentry", ftypes.STRING, nil, nil, nil, "Message describing an accrued interest table entry")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.auction_summary = ProtoField.new("Auction Summary", "gpw.wse.replayfulldepth.wats.v1.7.6.20.auctionsummary", ftypes.STRING, nil, nil, nil, "Auction summary, including auction price and quantity")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.auction_update = ProtoField.new("Auction Update", "gpw.wse.replayfulldepth.wats.v1.7.6.20.auctionupdate", ftypes.STRING, nil, nil, nil, "Updates IMP/IMV and BBO during an auction")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.calendar_exception = ProtoField.new("Calendar Exception", "gpw.wse.replayfulldepth.wats.v1.7.6.20.calendarexception", ftypes.STRING, nil, nil, nil, "Upcoming calendar day exception")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.collar_group = ProtoField.new("Collar Group", "gpw.wse.replayfulldepth.wats.v1.7.6.20.collargroup", ftypes.STRING, nil, nil, nil, "Message defining a collar group")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.collar_table_entry = ProtoField.new("Collar Table Entry", "gpw.wse.replayfulldepth.wats.v1.7.6.20.collartableentry", ftypes.STRING, nil, nil, nil, "Collar table definition")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.external_underlying = ProtoField.new("External Underlying", "gpw.wse.replayfulldepth.wats.v1.7.6.20.externalunderlying", ftypes.STRING, nil, nil, nil, "The message contains a list of underlyings not traded in WATS. It concerns underlyings for derivatives and structured products")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.heartbeat = ProtoField.new("Heartbeat", "gpw.wse.replayfulldepth.wats.v1.7.6.20.heartbeat", ftypes.BYTES, nil, nil, nil, "A message type used to check connectivity")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.index_params = ProtoField.new("Index Params", "gpw.wse.replayfulldepth.wats.v1.7.6.20.indexparams", ftypes.STRING, nil, nil, nil, "The metadata message for the given index")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.index_portfolio_entry = ProtoField.new("Index Portfolio Entry", "gpw.wse.replayfulldepth.wats.v1.7.6.20.indexportfolioentry", ftypes.STRING, nil, nil, nil, "The message contains information about a product providing the index portfolio")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.index_summary = ProtoField.new("Index Summary", "gpw.wse.replayfulldepth.wats.v1.7.6.20.indexsummary", ftypes.STRING, nil, nil, nil, "The index summary message provides a summary of the data calculated in a stock index for a given day")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.indexation_table_entry = ProtoField.new("Indexation Table Entry", "gpw.wse.replayfulldepth.wats.v1.7.6.20.indexationtableentry", ftypes.STRING, nil, nil, nil, "Message describing an indexation table entry")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.instrument = ProtoField.new("Instrument", "gpw.wse.replayfulldepth.wats.v1.7.6.20.instrument", ftypes.STRING, nil, nil, nil, "Definition of a financial instrument")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.instrument_status_change = ProtoField.new("Instrument Status Change", "gpw.wse.replayfulldepth.wats.v1.7.6.20.instrumentstatuschange", ftypes.STRING, nil, nil, nil, "Start of a new trading phase")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.instrument_summary = ProtoField.new("Instrument Summary", "gpw.wse.replayfulldepth.wats.v1.7.6.20.instrumentsummary", ftypes.STRING, nil, nil, nil, "Provides brief instrument summary")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.market_structure = ProtoField.new("Market Structure", "gpw.wse.replayfulldepth.wats.v1.7.6.20.marketstructure", ftypes.STRING, nil, nil, nil, "Messages defining the Trading Venue’s market structure")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.news = ProtoField.new("News", "gpw.wse.replayfulldepth.wats.v1.7.6.20.news", ftypes.STRING, nil, nil, nil, "News message")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.order_add = ProtoField.new("Order Add", "gpw.wse.replayfulldepth.wats.v1.7.6.20.orderadd", ftypes.STRING, nil, nil, nil, "New (limit) order added to order book")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.order_book_event = ProtoField.new("Order Book Event", "gpw.wse.replayfulldepth.wats.v1.7.6.20.orderbookevent", ftypes.STRING, nil, nil, nil, "Order book event for given instrument")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.order_cancel = ProtoField.new("Order Cancel", "gpw.wse.replayfulldepth.wats.v1.7.6.20.ordercancel", ftypes.STRING, nil, nil, nil, "Order deleted")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.order_collars = ProtoField.new("Order Collars", "gpw.wse.replayfulldepth.wats.v1.7.6.20.ordercollars", ftypes.STRING, nil, nil, nil, "New order price collars")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.order_execute = ProtoField.new("Order Execute", "gpw.wse.replayfulldepth.wats.v1.7.6.20.orderexecute", ftypes.STRING, nil, nil, nil, "Execution report")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.order_modify = ProtoField.new("Order Modify", "gpw.wse.replayfulldepth.wats.v1.7.6.20.ordermodify", ftypes.STRING, nil, nil, nil, "Order modified")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.position_report = ProtoField.new("Position Report", "gpw.wse.replayfulldepth.wats.v1.7.6.20.positionreport", ftypes.STRING, nil, nil, nil, "Report of open positions")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.price_level_snapshot = ProtoField.new("Price Level Snapshot", "gpw.wse.replayfulldepth.wats.v1.7.6.20.pricelevelsnapshot", ftypes.STRING, nil, nil, nil, "BBO price levels and volumes")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.price_update = ProtoField.new("Price Update", "gpw.wse.replayfulldepth.wats.v1.7.6.20.priceupdate", ftypes.STRING, nil, nil, nil, "Message indicating a price or YTM update")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.product_summary = ProtoField.new("Product Summary", "gpw.wse.replayfulldepth.wats.v1.7.6.20.productsummary", ftypes.STRING, nil, nil, nil, "Session day product summary")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.real_time_index = ProtoField.new("Real Time Index", "gpw.wse.replayfulldepth.wats.v1.7.6.20.realtimeindex", ftypes.STRING, nil, nil, nil, "Message providing real-time index values for instruments")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.replay_request = ProtoField.new("Replay Request", "gpw.wse.replayfulldepth.wats.v1.7.6.20.replayrequest", ftypes.STRING, nil, nil, nil, "Message replay request")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.test_event = ProtoField.new("Test Event", "gpw.wse.replayfulldepth.wats.v1.7.6.20.testevent", ftypes.STRING)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.tick_table_entry = ProtoField.new("Tick Table Entry", "gpw.wse.replayfulldepth.wats.v1.7.6.20.ticktableentry", ftypes.STRING, nil, nil, nil, "Tick size definition")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.top_price_level_update = ProtoField.new("Top Price Level Update", "gpw.wse.replayfulldepth.wats.v1.7.6.20.toppricelevelupdate", ftypes.STRING, nil, nil, nil, "BBO Level 1")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.trade = ProtoField.new("Trade", "gpw.wse.replayfulldepth.wats.v1.7.6.20.trade", ftypes.STRING, nil, nil, nil, "Enriched trade report")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.trade_collars = ProtoField.new("Trade Collars", "gpw.wse.replayfulldepth.wats.v1.7.6.20.tradecollars", ftypes.STRING, nil, nil, nil, "New trade price collars")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.trading_phase_schedule_entry = ProtoField.new("Trading Phase Schedule Entry", "gpw.wse.replayfulldepth.wats.v1.7.6.20.tradingphasescheduleentry", ftypes.STRING, nil, nil, nil, "Trading phase definition")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.trading_session_status = ProtoField.new("Trading Session Status", "gpw.wse.replayfulldepth.wats.v1.7.6.20.tradingsessionstatus", ftypes.STRING, nil, nil, nil, "The Trading Session Status provides information on the status of a market and on a trading day events")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.week_plan = ProtoField.new("Week Plan", "gpw.wse.replayfulldepth.wats.v1.7.6.20.weekplan", ftypes.STRING, nil, nil, nil, "Trading week plan")

-- Gpw Wse ReplayFullDepth Wats 1.7.6.20 Generated Fields
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.buy_index = ProtoField.new("Buy Index", "gpw.wse.replayfulldepth.wats.v1.7.6.20.buyindex", ftypes.UINT16)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.items_index = ProtoField.new("Items Index", "gpw.wse.replayfulldepth.wats.v1.7.6.20.itemsindex", ftypes.UINT16)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.sell_index = ProtoField.new("Sell Index", "gpw.wse.replayfulldepth.wats.v1.7.6.20.sellindex", ftypes.UINT16)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.weekdays_index = ProtoField.new("Weekdays Index", "gpw.wse.replayfulldepth.wats.v1.7.6.20.weekdaysindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Gpw Wse ReplayFullDepth Wats 1.7.6.20 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
gpw_wse_replayfulldepth_wats_v1_7_6_20.timestamp_format = 3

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

-- Gpw Wse ReplayFullDepth Wats 1.7.6.20 Element Dissection Options
show.application_messages = true
show.structs = true
show.repeating_groups = true
show.headers = true
show.indexes = true

-- Register Gpw Wse ReplayFullDepth Wats 1.7.6.20 Show Options
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.prefs.acceptor_port = Pref.uint("Acceptor Port", 0, "Port the acceptor listens on; 0 resolves each frame's role from its conversation")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.prefs.assume_role = Pref.enum("Assume Role", 0, "Connection role assumed for every frame, for captures that start mid conversation", role_enum, false)
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.prefs.swap_sides = Pref.bool("Swap Sides", false, "The first frame seen of each conversation was the acceptor's, not the initiator's; for captures that start mid conversation")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.prefs.show_application_messages then
    show.application_messages = omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.prefs.show_application_messages
  end
  if show.headers ~= omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.prefs.show_headers then
    show.headers = omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.prefs.show_headers
  end
  if show.repeating_groups ~= omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.prefs.show_repeating_groups then
    show.repeating_groups = omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.prefs.show_repeating_groups
  end
  if show.structs ~= omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.prefs.show_structs then
    show.structs = omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.prefs.show_structs
  end
  if show.indexes ~= omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.prefs.show_indexes then
    show.indexes = omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.prefs.show_indexes
  end
  if gpw_wse_replayfulldepth_wats_v1_7_6_20.timestamp_format ~= omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.prefs.timestamp_format then
    gpw_wse_replayfulldepth_wats_v1_7_6_20.timestamp_format = omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.prefs.timestamp_format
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
-- Gpw Wse ReplayFullDepth Wats 1.7.6.20 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Accrued Interest Table Entry Date

gpw_wse_replayfulldepth_wats_v1_7_6_20.accrued_interest_table_entry_date = {}

-- Size: Accrued Interest Table Entry Date
gpw_wse_replayfulldepth_wats_v1_7_6_20.accrued_interest_table_entry_date.size = 4

-- Parse: Accrued Interest Table Entry Date
gpw_wse_replayfulldepth_wats_v1_7_6_20.accrued_interest_table_entry_date.parse = TvbRange.le_uint

-- Display: Accrued Interest Table Entry Date
gpw_wse_replayfulldepth_wats_v1_7_6_20.accrued_interest_table_entry_date.display = function(value)
  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Accrued Interest Table Entry Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Accrued Interest Table Entry Date
gpw_wse_replayfulldepth_wats_v1_7_6_20.accrued_interest_table_entry_date.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.accrued_interest_table_entry_date.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.accrued_interest_table_entry_date.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.accrued_interest_table_entry_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.accrued_interest_table_entry_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Accrued Interest Table Entry Value

gpw_wse_replayfulldepth_wats_v1_7_6_20.accrued_interest_table_entry_value = {}

-- Size: Accrued Interest Table Entry Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.accrued_interest_table_entry_value.size = 8

-- Parse: Accrued Interest Table Entry Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.accrued_interest_table_entry_value.parse = TvbRange.le_int64

-- Display: Accrued Interest Table Entry Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.accrued_interest_table_entry_value.display = function(value)
  return "Accrued Interest Table Entry Value: "..value
end

-- Translate: Accrued Interest Table Entry Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.accrued_interest_table_entry_value.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Accrued Interest Table Entry Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.accrued_interest_table_entry_value.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.accrued_interest_table_entry_value.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.accrued_interest_table_entry_value.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.accrued_interest_table_entry_value.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.accrued_interest_table_entry_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.accrued_interest_table_entry_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Accrued Interest Value: Accrued iterest value of the instrument

gpw_wse_replayfulldepth_wats_v1_7_6_20.accrued_interest_value = {}

-- Size: Accrued Interest Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.accrued_interest_value.size = 8

-- Parse: Accrued Interest Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.accrued_interest_value.parse = TvbRange.le_int64

-- Display: Accrued Interest Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.accrued_interest_value.display = function(value)
  return "Accrued Interest Value: "..value
end

-- Translate: Accrued Interest Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.accrued_interest_value.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Accrued Interest Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.accrued_interest_value.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.accrued_interest_value.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.accrued_interest_value.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.accrued_interest_value.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.accrued_interest_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.accrued_interest_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Accumulated Interest: Accumulated interest on the bonds or for mortgage-backed bonds on the day
-- of settling the transaction

gpw_wse_replayfulldepth_wats_v1_7_6_20.accumulated_interest = {}

-- Size: Accumulated Interest
gpw_wse_replayfulldepth_wats_v1_7_6_20.accumulated_interest.size = 8

-- Parse: Accumulated Interest
gpw_wse_replayfulldepth_wats_v1_7_6_20.accumulated_interest.parse = TvbRange.le_int64

-- Display: Accumulated Interest
gpw_wse_replayfulldepth_wats_v1_7_6_20.accumulated_interest.display = function(value)
  return "Accumulated Interest: "..value
end

-- Translate: Accumulated Interest
gpw_wse_replayfulldepth_wats_v1_7_6_20.accumulated_interest.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Accumulated Interest
gpw_wse_replayfulldepth_wats_v1_7_6_20.accumulated_interest.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.accumulated_interest.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.accumulated_interest.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.accumulated_interest.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.accumulated_interest.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.accumulated_interest, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Adjusted Closing Price: Adjusted Closing Price (ACP)

gpw_wse_replayfulldepth_wats_v1_7_6_20.adjusted_closing_price = {}

-- Size: Adjusted Closing Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.adjusted_closing_price.size = 8

-- Parse: Adjusted Closing Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.adjusted_closing_price.parse = TvbRange.le_int64

-- Display: Adjusted Closing Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.adjusted_closing_price.display = function(value)
  return "Adjusted Closing Price: "..value
end

-- Translate: Adjusted Closing Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.adjusted_closing_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Adjusted Closing Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.adjusted_closing_price.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.adjusted_closing_price.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.adjusted_closing_price.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.adjusted_closing_price.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.adjusted_closing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.adjusted_closing_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Adjusted Closing Price Reason: Reason for adjusting the Closing Price

gpw_wse_replayfulldepth_wats_v1_7_6_20.adjusted_closing_price_reason = {}

-- Size: Adjusted Closing Price Reason
gpw_wse_replayfulldepth_wats_v1_7_6_20.adjusted_closing_price_reason.size = 1

-- Parse: Adjusted Closing Price Reason
gpw_wse_replayfulldepth_wats_v1_7_6_20.adjusted_closing_price_reason.parse = TvbRange.uint

-- Display: Adjusted Closing Price Reason
gpw_wse_replayfulldepth_wats_v1_7_6_20.adjusted_closing_price_reason.labels = {
  [1] = "Adjusted Closing Price Reason: Not Applicable (1)",
  [2] = "Adjusted Closing Price Reason: Dividend (2)",
  [3] = "Adjusted Closing Price Reason: Issue Right (3)",
  [4] = "Adjusted Closing Price Reason: Split (4)",
  [5] = "Adjusted Closing Price Reason: Reverse Split (5)",
  [6] = "Adjusted Closing Price Reason: Bonus (6)",
  [7] = "Adjusted Closing Price Reason: Spin Off (7)",
  [8] = "Adjusted Closing Price Reason: Tick Size Change (8)",
  [9] = "Adjusted Closing Price Reason: Order Purge (9)",
  [10] = "Adjusted Closing Price Reason: Other Reason (10)",
}

gpw_wse_replayfulldepth_wats_v1_7_6_20.adjusted_closing_price_reason.display = function(value)
  return gpw_wse_replayfulldepth_wats_v1_7_6_20.adjusted_closing_price_reason.labels[value] or "Adjusted Closing Price Reason: Unknown("..value..")"
end

-- Dissect: Adjusted Closing Price Reason
gpw_wse_replayfulldepth_wats_v1_7_6_20.adjusted_closing_price_reason.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.adjusted_closing_price_reason.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.adjusted_closing_price_reason.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.adjusted_closing_price_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.adjusted_closing_price_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Type: Type of auction

gpw_wse_replayfulldepth_wats_v1_7_6_20.auction_type = {}

-- Size: Auction Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.auction_type.size = 1

-- Parse: Auction Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.auction_type.parse = TvbRange.uint

-- Display: Auction Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.auction_type.labels = {
  [1] = "Auction Type: Not Applicable (1)",
  [2] = "Auction Type: Auction Opening (2)",
  [3] = "Auction Type: Auction Closing (3)",
  [4] = "Auction Type: Auction Intraday (4)",
  [5] = "Auction Type: Auction Volatility Static (5)",
  [6] = "Auction Type: Auction Volatility Dynamic (6)",
  [7] = "Auction Type: Auction Extended Volatility Static (7)",
  [8] = "Auction Type: Auction Extended Volatility Dynamic (8)",
  [9] = "Auction Type: Unsuspension Auction (9)",
}

gpw_wse_replayfulldepth_wats_v1_7_6_20.auction_type.display = function(value)
  return gpw_wse_replayfulldepth_wats_v1_7_6_20.auction_type.labels[value] or "Auction Type: Unknown("..value..")"
end

-- Dissect: Auction Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.auction_type.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.auction_type.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.auction_type.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.auction_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.auction_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Buy Level: Best buy price level (1st BBO level)

gpw_wse_replayfulldepth_wats_v1_7_6_20.best_buy_level = {}

-- Size: Best Buy Level
gpw_wse_replayfulldepth_wats_v1_7_6_20.best_buy_level.size = 8

-- Parse: Best Buy Level
gpw_wse_replayfulldepth_wats_v1_7_6_20.best_buy_level.parse = TvbRange.le_int64

-- Display: Best Buy Level
gpw_wse_replayfulldepth_wats_v1_7_6_20.best_buy_level.display = function(value)
  return "Best Buy Level: "..value
end

-- Translate: Best Buy Level
gpw_wse_replayfulldepth_wats_v1_7_6_20.best_buy_level.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Best Buy Level
gpw_wse_replayfulldepth_wats_v1_7_6_20.best_buy_level.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.best_buy_level.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.best_buy_level.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.best_buy_level.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.best_buy_level.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.best_buy_level, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Buy Level Quantity: Quantity at the best buy price level

gpw_wse_replayfulldepth_wats_v1_7_6_20.best_buy_level_quantity = {}

-- Size: Best Buy Level Quantity
gpw_wse_replayfulldepth_wats_v1_7_6_20.best_buy_level_quantity.size = 8

-- Parse: Best Buy Level Quantity
gpw_wse_replayfulldepth_wats_v1_7_6_20.best_buy_level_quantity.parse = TvbRange.le_uint64

-- Display: Best Buy Level Quantity
gpw_wse_replayfulldepth_wats_v1_7_6_20.best_buy_level_quantity.display = function(value)
  return "Best Buy Level Quantity: "..value
end

-- Dissect: Best Buy Level Quantity
gpw_wse_replayfulldepth_wats_v1_7_6_20.best_buy_level_quantity.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.best_buy_level_quantity.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.best_buy_level_quantity.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.best_buy_level_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.best_buy_level_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Sell Level: Best sell price level (1st BBO level)

gpw_wse_replayfulldepth_wats_v1_7_6_20.best_sell_level = {}

-- Size: Best Sell Level
gpw_wse_replayfulldepth_wats_v1_7_6_20.best_sell_level.size = 8

-- Parse: Best Sell Level
gpw_wse_replayfulldepth_wats_v1_7_6_20.best_sell_level.parse = TvbRange.le_int64

-- Display: Best Sell Level
gpw_wse_replayfulldepth_wats_v1_7_6_20.best_sell_level.display = function(value)
  return "Best Sell Level: "..value
end

-- Translate: Best Sell Level
gpw_wse_replayfulldepth_wats_v1_7_6_20.best_sell_level.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Best Sell Level
gpw_wse_replayfulldepth_wats_v1_7_6_20.best_sell_level.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.best_sell_level.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.best_sell_level.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.best_sell_level.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.best_sell_level.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.best_sell_level, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Sell Level Quantity: Quantity at the best sell price level

gpw_wse_replayfulldepth_wats_v1_7_6_20.best_sell_level_quantity = {}

-- Size: Best Sell Level Quantity
gpw_wse_replayfulldepth_wats_v1_7_6_20.best_sell_level_quantity.size = 8

-- Parse: Best Sell Level Quantity
gpw_wse_replayfulldepth_wats_v1_7_6_20.best_sell_level_quantity.parse = TvbRange.le_uint64

-- Display: Best Sell Level Quantity
gpw_wse_replayfulldepth_wats_v1_7_6_20.best_sell_level_quantity.display = function(value)
  return "Best Sell Level Quantity: "..value
end

-- Dissect: Best Sell Level Quantity
gpw_wse_replayfulldepth_wats_v1_7_6_20.best_sell_level_quantity.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.best_sell_level_quantity.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.best_sell_level_quantity.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.best_sell_level_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.best_sell_level_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bond Coupon Type: Coupon type for a bond

gpw_wse_replayfulldepth_wats_v1_7_6_20.bond_coupon_type = {}

-- Size: Bond Coupon Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.bond_coupon_type.size = 1

-- Parse: Bond Coupon Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.bond_coupon_type.parse = TvbRange.uint

-- Display: Bond Coupon Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.bond_coupon_type.labels = {
  [1] = "Bond Coupon Type: Not Applicable (1)",
  [2] = "Bond Coupon Type: Zero (2)",
  [3] = "Bond Coupon Type: Fixed (3)",
  [4] = "Bond Coupon Type: Floating (4)",
  [5] = "Bond Coupon Type: Indexed (5)",
}

gpw_wse_replayfulldepth_wats_v1_7_6_20.bond_coupon_type.display = function(value)
  return gpw_wse_replayfulldepth_wats_v1_7_6_20.bond_coupon_type.labels[value] or "Bond Coupon Type: Unknown("..value..")"
end

-- Dissect: Bond Coupon Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.bond_coupon_type.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.bond_coupon_type.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.bond_coupon_type.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.bond_coupon_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.bond_coupon_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Calendar Exception Date

gpw_wse_replayfulldepth_wats_v1_7_6_20.calendar_exception_date = {}

-- Size: Calendar Exception Date
gpw_wse_replayfulldepth_wats_v1_7_6_20.calendar_exception_date.size = 4

-- Parse: Calendar Exception Date
gpw_wse_replayfulldepth_wats_v1_7_6_20.calendar_exception_date.parse = TvbRange.le_uint

-- Display: Calendar Exception Date
gpw_wse_replayfulldepth_wats_v1_7_6_20.calendar_exception_date.display = function(value)
  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Calendar Exception Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Calendar Exception Date
gpw_wse_replayfulldepth_wats_v1_7_6_20.calendar_exception_date.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.calendar_exception_date.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.calendar_exception_date.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.calendar_exception_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.calendar_exception_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Calendar Exception Type

gpw_wse_replayfulldepth_wats_v1_7_6_20.calendar_exception_type = {}

-- Size: Calendar Exception Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.calendar_exception_type.size = 1

-- Parse: Calendar Exception Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.calendar_exception_type.parse = TvbRange.uint

-- Display: Calendar Exception Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.calendar_exception_type.labels = {
  [1] = "Calendar Exception Type: Closed (1)",
  [2] = "Calendar Exception Type: Open (2)",
}

gpw_wse_replayfulldepth_wats_v1_7_6_20.calendar_exception_type.display = function(value)
  return gpw_wse_replayfulldepth_wats_v1_7_6_20.calendar_exception_type.labels[value] or "Calendar Exception Type: Unknown("..value..")"
end

-- Dissect: Calendar Exception Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.calendar_exception_type.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.calendar_exception_type.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.calendar_exception_type.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.calendar_exception_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.calendar_exception_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Calendar Id

gpw_wse_replayfulldepth_wats_v1_7_6_20.calendar_id = {}

-- Size: Calendar Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.calendar_id.size = 4

-- Parse: Calendar Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.calendar_id.parse = TvbRange.le_uint

-- Display: Calendar Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.calendar_id.display = function(value)
  return "Calendar Id: "..value
end

-- Dissect: Calendar Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.calendar_id.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.calendar_id.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.calendar_id.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.calendar_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.calendar_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cfi: CFI (Classification of Financial Instrument) code

gpw_wse_replayfulldepth_wats_v1_7_6_20.cfi = {}

-- Size: Cfi
gpw_wse_replayfulldepth_wats_v1_7_6_20.cfi.size = 6

-- Parse: Cfi
gpw_wse_replayfulldepth_wats_v1_7_6_20.cfi.parse = TvbRange.string

-- Display: Cfi
gpw_wse_replayfulldepth_wats_v1_7_6_20.cfi.display = function(value)
  return "Cfi: "..value
end

-- Dissect: Cfi
gpw_wse_replayfulldepth_wats_v1_7_6_20.cfi.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.cfi.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.cfi.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.cfi.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.cfi, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Clat Id: ID of last auction phase

gpw_wse_replayfulldepth_wats_v1_7_6_20.clat_id = {}

-- Size: Clat Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.clat_id.size = 4

-- Parse: Clat Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.clat_id.parse = TvbRange.le_uint

-- Display: Clat Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.clat_id.display = function(value)
  return "Clat Id: "..value
end

-- Dissect: Clat Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.clat_id.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.clat_id.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.clat_id.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.clat_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.clat_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Closing Capitalisation Portfolio: Capitalisation of the portfolio for the closing index expressed
-- in the currency of the index, on basis of which the closing index is calculated

gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_capitalisation_portfolio = {}

-- Size: Closing Capitalisation Portfolio
gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_capitalisation_portfolio.size = 8

-- Parse: Closing Capitalisation Portfolio
gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_capitalisation_portfolio.parse = TvbRange.le_int64

-- Display: Closing Capitalisation Portfolio
gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_capitalisation_portfolio.display = function(value)
  return "Closing Capitalisation Portfolio: "..value
end

-- Translate: Closing Capitalisation Portfolio
gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_capitalisation_portfolio.translate = function(raw)
  return raw:tonumber()/100
end

-- Dissect: Closing Capitalisation Portfolio
gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_capitalisation_portfolio.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_capitalisation_portfolio.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_capitalisation_portfolio.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_capitalisation_portfolio.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_capitalisation_portfolio.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.closing_capitalisation_portfolio, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Closing Index Value

gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_index_value = {}

-- Size: Closing Index Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_index_value.size = 8

-- Parse: Closing Index Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_index_value.parse = TvbRange.le_int64

-- Display: Closing Index Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_index_value.display = function(value)
  return "Closing Index Value: "..value
end

-- Translate: Closing Index Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_index_value.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Closing Index Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_index_value.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_index_value.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_index_value.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_index_value.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_index_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.closing_index_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Closing Price: Closing Price (CP)

gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_price = {}

-- Size: Closing Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_price.size = 8

-- Parse: Closing Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_price.parse = TvbRange.le_int64

-- Display: Closing Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_price.display = function(value)
  return "Closing Price: "..value
end

-- Translate: Closing Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Closing Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_price.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_price.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_price.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_price.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.closing_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Closing Price Type

gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_price_type = {}

-- Size: Closing Price Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_price_type.size = 1

-- Parse: Closing Price Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_price_type.parse = TvbRange.uint

-- Display: Closing Price Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_price_type.labels = {
  [1] = "Closing Price Type: Initial Price (1)",
  [2] = "Closing Price Type: Ltp (2)",
  [3] = "Closing Price Type: Last Acp (3)",
  [4] = "Closing Price Type: Fair Value (4)",
  [5] = "Closing Price Type: Daily Settlement Price (5)",
  [6] = "Closing Price Type: Final Settlement Price (6)",
}

gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_price_type.display = function(value)
  return gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_price_type.labels[value] or "Closing Price Type: Unknown("..value..")"
end

-- Dissect: Closing Price Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_price_type.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_price_type.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_price_type.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_price_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.closing_price_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Collar Expression: Collar expression (percentage or absolute value in reference price)

gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_expression = {}

-- Size: Collar Expression
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_expression.size = 1

-- Parse: Collar Expression
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_expression.parse = TvbRange.uint

-- Display: Collar Expression
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_expression.labels = {
  [1] = "Collar Expression: Percentage (1)",
  [2] = "Collar Expression: Absolute Value (2)",
}

gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_expression.display = function(value)
  return gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_expression.labels[value] or "Collar Expression: Unknown("..value..")"
end

-- Dissect: Collar Expression
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_expression.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_expression.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_expression.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_expression.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.collar_expression, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Collar Group Id

gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_group_id = {}

-- Size: Collar Group Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_group_id.size = 4

-- Parse: Collar Group Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_group_id.parse = TvbRange.le_uint

-- Display: Collar Group Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_group_id.display = function(value)
  return "Collar Group Id: "..value
end

-- Dissect: Collar Group Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_group_id.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_group_id.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_group_id.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_group_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.collar_group_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Collar Lower Ask: Lower ask collar

gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_lower_ask = {}

-- Size: Collar Lower Ask
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_lower_ask.size = 8

-- Parse: Collar Lower Ask
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_lower_ask.parse = TvbRange.le_int64

-- Display: Collar Lower Ask
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_lower_ask.display = function(value)
  return "Collar Lower Ask: "..value
end

-- Translate: Collar Lower Ask
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_lower_ask.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Collar Lower Ask
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_lower_ask.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_lower_ask.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_lower_ask.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_lower_ask.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_lower_ask.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.collar_lower_ask, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Collar Lower Bid: Lower bid collar

gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_lower_bid = {}

-- Size: Collar Lower Bid
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_lower_bid.size = 8

-- Parse: Collar Lower Bid
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_lower_bid.parse = TvbRange.le_int64

-- Display: Collar Lower Bid
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_lower_bid.display = function(value)
  return "Collar Lower Bid: "..value
end

-- Translate: Collar Lower Bid
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_lower_bid.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Collar Lower Bid
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_lower_bid.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_lower_bid.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_lower_bid.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_lower_bid.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_lower_bid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.collar_lower_bid, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Collar Lower Bound

gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_lower_bound = {}

-- Size: Collar Lower Bound
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_lower_bound.size = 8

-- Parse: Collar Lower Bound
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_lower_bound.parse = TvbRange.le_int64

-- Display: Collar Lower Bound
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_lower_bound.display = function(value)
  return "Collar Lower Bound: "..value
end

-- Translate: Collar Lower Bound
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_lower_bound.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Collar Lower Bound
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_lower_bound.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_lower_bound.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_lower_bound.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_lower_bound.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_lower_bound.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.collar_lower_bound, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Collar Mode: Collar mode (trade price collar or order price collar)

gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_mode = {}

-- Size: Collar Mode
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_mode.size = 1

-- Parse: Collar Mode
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_mode.parse = TvbRange.uint

-- Display: Collar Mode
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_mode.labels = {
  [1] = "Collar Mode: Trade Price Collar (1)",
  [2] = "Collar Mode: Order Price Collar (2)",
}

gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_mode.display = function(value)
  return gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_mode.labels[value] or "Collar Mode: Unknown("..value..")"
end

-- Dissect: Collar Mode
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_mode.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_mode.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_mode.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_mode.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.collar_mode, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Collar Table Id

gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_table_id = {}

-- Size: Collar Table Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_table_id.size = 4

-- Parse: Collar Table Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_table_id.parse = TvbRange.le_uint

-- Display: Collar Table Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_table_id.display = function(value)
  return "Collar Table Id: "..value
end

-- Dissect: Collar Table Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_table_id.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_table_id.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_table_id.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_table_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.collar_table_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Collar Type: Collars type

gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_type = {}

-- Size: Collar Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_type.size = 1

-- Parse: Collar Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_type.parse = TvbRange.uint

-- Display: Collar Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_type.labels = {
  [1] = "Collar Type: Static (1)",
  [2] = "Collar Type: Dynamic (2)",
}

gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_type.display = function(value)
  return gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_type.labels[value] or "Collar Type: Unknown("..value..")"
end

-- Dissect: Collar Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_type.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_type.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_type.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.collar_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Collar Upper Ask: Upper ask collar

gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_upper_ask = {}

-- Size: Collar Upper Ask
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_upper_ask.size = 8

-- Parse: Collar Upper Ask
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_upper_ask.parse = TvbRange.le_int64

-- Display: Collar Upper Ask
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_upper_ask.display = function(value)
  return "Collar Upper Ask: "..value
end

-- Translate: Collar Upper Ask
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_upper_ask.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Collar Upper Ask
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_upper_ask.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_upper_ask.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_upper_ask.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_upper_ask.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_upper_ask.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.collar_upper_ask, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Collar Upper Bid: Upper bid collar

gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_upper_bid = {}

-- Size: Collar Upper Bid
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_upper_bid.size = 8

-- Parse: Collar Upper Bid
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_upper_bid.parse = TvbRange.le_int64

-- Display: Collar Upper Bid
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_upper_bid.display = function(value)
  return "Collar Upper Bid: "..value
end

-- Translate: Collar Upper Bid
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_upper_bid.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Collar Upper Bid
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_upper_bid.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_upper_bid.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_upper_bid.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_upper_bid.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_upper_bid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.collar_upper_bid, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Collar Value

gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_value = {}

-- Size: Collar Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_value.size = 8

-- Parse: Collar Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_value.parse = TvbRange.le_int64

-- Display: Collar Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_value.display = function(value)
  return "Collar Value: "..value
end

-- Translate: Collar Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_value.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Collar Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_value.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_value.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_value.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_value.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.collar_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Correction Coefficient: Index adjustment coefficient K(t)

gpw_wse_replayfulldepth_wats_v1_7_6_20.correction_coefficient = {}

-- Size: Correction Coefficient
gpw_wse_replayfulldepth_wats_v1_7_6_20.correction_coefficient.size = 8

-- Parse: Correction Coefficient
gpw_wse_replayfulldepth_wats_v1_7_6_20.correction_coefficient.parse = TvbRange.le_int64

-- Display: Correction Coefficient
gpw_wse_replayfulldepth_wats_v1_7_6_20.correction_coefficient.display = function(value)
  return "Correction Coefficient: "..value
end

-- Translate: Correction Coefficient
gpw_wse_replayfulldepth_wats_v1_7_6_20.correction_coefficient.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Correction Coefficient
gpw_wse_replayfulldepth_wats_v1_7_6_20.correction_coefficient.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.correction_coefficient.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.correction_coefficient.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.correction_coefficient.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.correction_coefficient.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.correction_coefficient, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Count: How many elements does IndexUnderlyings contain

gpw_wse_replayfulldepth_wats_v1_7_6_20.count = {}

-- Size: Count
gpw_wse_replayfulldepth_wats_v1_7_6_20.count.size = 1

-- Parse: Count
gpw_wse_replayfulldepth_wats_v1_7_6_20.count.parse = TvbRange.uint

-- Display: Count
gpw_wse_replayfulldepth_wats_v1_7_6_20.count.display = function(value)
  return "Count: "..value
end

-- Dissect: Count
gpw_wse_replayfulldepth_wats_v1_7_6_20.count.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.count.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.count.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Currency: Trading currency (e.g

gpw_wse_replayfulldepth_wats_v1_7_6_20.currency = {}

-- Size: Currency
gpw_wse_replayfulldepth_wats_v1_7_6_20.currency.size = 2

-- Parse: Currency
gpw_wse_replayfulldepth_wats_v1_7_6_20.currency.parse = TvbRange.le_uint

-- Display: Currency
gpw_wse_replayfulldepth_wats_v1_7_6_20.currency.labels = {
  [8] = "Currency: All (8)",
  [12] = "Currency: Dzd (12)",
  [32] = "Currency: Ars (32)",
  [36] = "Currency: Aud (36)",
  [44] = "Currency: Bsd (44)",
  [48] = "Currency: Bhd (48)",
  [50] = "Currency: Bdt (50)",
  [51] = "Currency: Amd (51)",
  [52] = "Currency: Bbd (52)",
  [60] = "Currency: Bmd (60)",
  [64] = "Currency: Btn (64)",
  [68] = "Currency: Bob (68)",
  [72] = "Currency: Bwp (72)",
  [84] = "Currency: Bzd (84)",
  [90] = "Currency: Sbd (90)",
  [96] = "Currency: Bnd (96)",
  [104] = "Currency: Mmk (104)",
  [108] = "Currency: Bif (108)",
  [116] = "Currency: Khr (116)",
  [124] = "Currency: Cad (124)",
  [132] = "Currency: Cve (132)",
  [136] = "Currency: Kyd (136)",
  [144] = "Currency: Lkr (144)",
  [152] = "Currency: Clp (152)",
  [156] = "Currency: Cny (156)",
  [170] = "Currency: Cop (170)",
  [174] = "Currency: Kmf (174)",
  [188] = "Currency: Crc (188)",
  [191] = "Currency: Hrk (191)",
  [192] = "Currency: Cup (192)",
  [203] = "Currency: Czk (203)",
  [208] = "Currency: Dkk (208)",
  [214] = "Currency: Dop (214)",
  [222] = "Currency: Svc (222)",
  [230] = "Currency: Etb (230)",
  [232] = "Currency: Ern (232)",
  [238] = "Currency: Fkp (238)",
  [242] = "Currency: Fjd (242)",
  [262] = "Currency: Djf (262)",
  [270] = "Currency: Gmd (270)",
  [292] = "Currency: Gip (292)",
  [320] = "Currency: Gtq (320)",
  [324] = "Currency: Gnf (324)",
  [328] = "Currency: Gyd (328)",
  [332] = "Currency: Htg (332)",
  [340] = "Currency: Hnl (340)",
  [344] = "Currency: Hkd (344)",
  [348] = "Currency: Huf (348)",
  [352] = "Currency: Isk (352)",
  [356] = "Currency: Inr (356)",
  [360] = "Currency: Idr (360)",
  [364] = "Currency: Irr (364)",
  [368] = "Currency: Iqd (368)",
  [376] = "Currency: Ils (376)",
  [388] = "Currency: Jmd (388)",
  [392] = "Currency: Jpy (392)",
  [398] = "Currency: Kzt (398)",
  [400] = "Currency: Jod (400)",
  [404] = "Currency: Kes (404)",
  [408] = "Currency: Kpw (408)",
  [410] = "Currency: Krw (410)",
  [414] = "Currency: Kwd (414)",
  [417] = "Currency: Kgs (417)",
  [418] = "Currency: Lak (418)",
  [422] = "Currency: Lbp (422)",
  [426] = "Currency: Lsl (426)",
  [430] = "Currency: Lrd (430)",
  [434] = "Currency: Lyd (434)",
  [446] = "Currency: Mop (446)",
  [454] = "Currency: Mwk (454)",
  [458] = "Currency: Myr (458)",
  [462] = "Currency: Mvr (462)",
  [480] = "Currency: Mur (480)",
  [484] = "Currency: Mxn (484)",
  [496] = "Currency: Mnt (496)",
  [498] = "Currency: Mdl (498)",
  [504] = "Currency: Mad (504)",
  [512] = "Currency: Omr (512)",
  [516] = "Currency: Nad (516)",
  [524] = "Currency: Npr (524)",
  [532] = "Currency: Ang (532)",
  [533] = "Currency: Awg (533)",
  [548] = "Currency: Vuv (548)",
  [554] = "Currency: Nzd (554)",
  [558] = "Currency: Nio (558)",
  [566] = "Currency: Ngn (566)",
  [578] = "Currency: Nok (578)",
  [586] = "Currency: Pkr (586)",
  [590] = "Currency: Pab (590)",
  [598] = "Currency: Pgk (598)",
  [600] = "Currency: Pyg (600)",
  [604] = "Currency: Pen (604)",
  [608] = "Currency: Php (608)",
  [634] = "Currency: Qar (634)",
  [643] = "Currency: Rub (643)",
  [646] = "Currency: Rwf (646)",
  [654] = "Currency: Shp (654)",
  [682] = "Currency: Sar (682)",
  [690] = "Currency: Scr (690)",
  [702] = "Currency: Sgd (702)",
  [704] = "Currency: Vnd (704)",
  [706] = "Currency: Sos (706)",
  [710] = "Currency: Zar (710)",
  [728] = "Currency: Ssp (728)",
  [748] = "Currency: Szl (748)",
  [752] = "Currency: Sek (752)",
  [756] = "Currency: Chf (756)",
  [760] = "Currency: Syp (760)",
  [764] = "Currency: Thb (764)",
  [776] = "Currency: Top (776)",
  [780] = "Currency: Ttd (780)",
  [784] = "Currency: Aed (784)",
  [788] = "Currency: Tnd (788)",
  [800] = "Currency: Ugx (800)",
  [807] = "Currency: Mkd (807)",
  [818] = "Currency: Egp (818)",
  [826] = "Currency: Gbp (826)",
  [834] = "Currency: Tzs (834)",
  [840] = "Currency: Usd (840)",
  [858] = "Currency: Uyu (858)",
  [860] = "Currency: Uzs (860)",
  [882] = "Currency: Wst (882)",
  [886] = "Currency: Yer (886)",
  [901] = "Currency: Twd (901)",
  [925] = "Currency: Sle (925)",
  [926] = "Currency: Ved (926)",
  [927] = "Currency: Uyw (927)",
  [928] = "Currency: Ves (928)",
  [929] = "Currency: Mru (929)",
  [930] = "Currency: Stn (930)",
  [931] = "Currency: Cuc (931)",
  [932] = "Currency: Zwl (932)",
  [933] = "Currency: Byn (933)",
  [934] = "Currency: Tmt (934)",
  [936] = "Currency: Ghs (936)",
  [938] = "Currency: Sdg (938)",
  [940] = "Currency: Uyi (940)",
  [941] = "Currency: Rsd (941)",
  [943] = "Currency: Mzn (943)",
  [944] = "Currency: Azn (944)",
  [946] = "Currency: Ron (946)",
  [947] = "Currency: Che (947)",
  [948] = "Currency: Chw (948)",
  [949] = "Currency: Try (949)",
  [950] = "Currency: Xaf (950)",
  [951] = "Currency: Xcd (951)",
  [952] = "Currency: Xof (952)",
  [953] = "Currency: Xpf (953)",
  [955] = "Currency: Xba (955)",
  [956] = "Currency: Xbb (956)",
  [957] = "Currency: Xbc (957)",
  [958] = "Currency: Xbd (958)",
  [959] = "Currency: Xau (959)",
  [960] = "Currency: Xdr (960)",
  [961] = "Currency: Xag (961)",
  [962] = "Currency: Xpt (962)",
  [963] = "Currency: Xts (963)",
  [964] = "Currency: Xpd (964)",
  [965] = "Currency: Xua (965)",
  [967] = "Currency: Zmw (967)",
  [968] = "Currency: Srd (968)",
  [969] = "Currency: Mga (969)",
  [970] = "Currency: Cou (970)",
  [971] = "Currency: Afn (971)",
  [972] = "Currency: Tjs (972)",
  [973] = "Currency: Aoa (973)",
  [975] = "Currency: Bgn (975)",
  [976] = "Currency: Cdf (976)",
  [977] = "Currency: Bam (977)",
  [978] = "Currency: Eur (978)",
  [979] = "Currency: Mxv (979)",
  [980] = "Currency: Uah (980)",
  [981] = "Currency: Gel (981)",
  [984] = "Currency: Bov (984)",
  [985] = "Currency: Pln (985)",
  [986] = "Currency: Brl (986)",
  [990] = "Currency: Clf (990)",
  [994] = "Currency: Xsu (994)",
  [997] = "Currency: Usn (997)",
  [999] = "Currency: Xxx (999)",
}

gpw_wse_replayfulldepth_wats_v1_7_6_20.currency.display = function(value)
  return gpw_wse_replayfulldepth_wats_v1_7_6_20.currency.labels[value] or "Currency: Unknown("..value..")"
end

-- Dissect: Currency
gpw_wse_replayfulldepth_wats_v1_7_6_20.currency.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.currency.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.currency.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Date: Date of the business session when provided and 0 for StartOfTechnicalSession and
-- EndOfTechnicalSession events

gpw_wse_replayfulldepth_wats_v1_7_6_20.date = {}

-- Size: Date
gpw_wse_replayfulldepth_wats_v1_7_6_20.date.size = 4

-- Parse: Date
gpw_wse_replayfulldepth_wats_v1_7_6_20.date.parse = TvbRange.le_uint

-- Display: Date
gpw_wse_replayfulldepth_wats_v1_7_6_20.date.display = function(value)
  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Date
gpw_wse_replayfulldepth_wats_v1_7_6_20.date.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.date.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.date.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Date Validity: Date of validity of index portfolio

gpw_wse_replayfulldepth_wats_v1_7_6_20.date_validity = {}

-- Size: Date Validity
gpw_wse_replayfulldepth_wats_v1_7_6_20.date_validity.size = 4

-- Parse: Date Validity
gpw_wse_replayfulldepth_wats_v1_7_6_20.date_validity.parse = TvbRange.le_uint

-- Display: Date Validity
gpw_wse_replayfulldepth_wats_v1_7_6_20.date_validity.display = function(value)
  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Date Validity: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Date Validity
gpw_wse_replayfulldepth_wats_v1_7_6_20.date_validity.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.date_validity.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.date_validity.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.date_validity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.date_validity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Days Since Last Publication: Number of calendar days between current session and the previous
-- session day

gpw_wse_replayfulldepth_wats_v1_7_6_20.days_since_last_publication = {}

-- Size: Days Since Last Publication
gpw_wse_replayfulldepth_wats_v1_7_6_20.days_since_last_publication.size = 1

-- Parse: Days Since Last Publication
gpw_wse_replayfulldepth_wats_v1_7_6_20.days_since_last_publication.parse = TvbRange.uint

-- Display: Days Since Last Publication
gpw_wse_replayfulldepth_wats_v1_7_6_20.days_since_last_publication.display = function(value)
  return "Days Since Last Publication: "..value
end

-- Dissect: Days Since Last Publication
gpw_wse_replayfulldepth_wats_v1_7_6_20.days_since_last_publication.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.days_since_last_publication.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.days_since_last_publication.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.days_since_last_publication.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.days_since_last_publication, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Delta: Value of Delta indicator from the current session

gpw_wse_replayfulldepth_wats_v1_7_6_20.delta = {}

-- Size: Delta
gpw_wse_replayfulldepth_wats_v1_7_6_20.delta.size = 8

-- Parse: Delta
gpw_wse_replayfulldepth_wats_v1_7_6_20.delta.parse = TvbRange.le_int64

-- Display: Delta
gpw_wse_replayfulldepth_wats_v1_7_6_20.delta.display = function(value)
  return "Delta: "..value
end

-- Translate: Delta
gpw_wse_replayfulldepth_wats_v1_7_6_20.delta.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Delta
gpw_wse_replayfulldepth_wats_v1_7_6_20.delta.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.delta.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.delta.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.delta.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.delta.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.delta, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Description: Financial instrument code

gpw_wse_replayfulldepth_wats_v1_7_6_20.description = {}

-- Size: Description
gpw_wse_replayfulldepth_wats_v1_7_6_20.description.size = 64

-- Parse: Description
gpw_wse_replayfulldepth_wats_v1_7_6_20.description.parse = TvbRange.string

-- Display: Description
gpw_wse_replayfulldepth_wats_v1_7_6_20.description.display = function(value)
  return "Description: "..value
end

-- Dissect: Description
gpw_wse_replayfulldepth_wats_v1_7_6_20.description.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.description.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.description.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.description.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.description, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Difference Central Spread: The point difference between midSpreadIndex and indexValue

gpw_wse_replayfulldepth_wats_v1_7_6_20.difference_central_spread = {}

-- Size: Difference Central Spread
gpw_wse_replayfulldepth_wats_v1_7_6_20.difference_central_spread.size = 8

-- Parse: Difference Central Spread
gpw_wse_replayfulldepth_wats_v1_7_6_20.difference_central_spread.parse = TvbRange.le_int64

-- Display: Difference Central Spread
gpw_wse_replayfulldepth_wats_v1_7_6_20.difference_central_spread.display = function(value)
  return "Difference Central Spread: "..value
end

-- Translate: Difference Central Spread
gpw_wse_replayfulldepth_wats_v1_7_6_20.difference_central_spread.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Difference Central Spread
gpw_wse_replayfulldepth_wats_v1_7_6_20.difference_central_spread.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.difference_central_spread.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.difference_central_spread.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.difference_central_spread.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.difference_central_spread.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.difference_central_spread, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Dividend: The positive field value (true) informs that the instruments are traded the first time
-- after determining the right to dividend

gpw_wse_replayfulldepth_wats_v1_7_6_20.dividend = {}

-- Size: Dividend
gpw_wse_replayfulldepth_wats_v1_7_6_20.dividend.size = 1

-- Parse: Dividend
gpw_wse_replayfulldepth_wats_v1_7_6_20.dividend.parse = TvbRange.uint

-- Display: Dividend
gpw_wse_replayfulldepth_wats_v1_7_6_20.dividend.display = function(value)
  return "Dividend: "..value
end

-- Dissect: Dividend
gpw_wse_replayfulldepth_wats_v1_7_6_20.dividend.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.dividend.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.dividend.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.dividend.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.dividend, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Dividend Rate: Dividend rate for the company is given on the basis of dividends paid by companies
-- being the base instrument for futures and options

gpw_wse_replayfulldepth_wats_v1_7_6_20.dividend_rate = {}

-- Size: Dividend Rate
gpw_wse_replayfulldepth_wats_v1_7_6_20.dividend_rate.size = 8

-- Parse: Dividend Rate
gpw_wse_replayfulldepth_wats_v1_7_6_20.dividend_rate.parse = TvbRange.le_int64

-- Display: Dividend Rate
gpw_wse_replayfulldepth_wats_v1_7_6_20.dividend_rate.display = function(value)
  return "Dividend Rate: "..value
end

-- Translate: Dividend Rate
gpw_wse_replayfulldepth_wats_v1_7_6_20.dividend_rate.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Dividend Rate
gpw_wse_replayfulldepth_wats_v1_7_6_20.dividend_rate.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.dividend_rate.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.dividend_rate.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.dividend_rate.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.dividend_rate.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.dividend_rate, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Dynamic Collar Volatility Auction Id

gpw_wse_replayfulldepth_wats_v1_7_6_20.dynamic_collar_volatility_auction_id = {}

-- Size: Dynamic Collar Volatility Auction Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.dynamic_collar_volatility_auction_id.size = 4

-- Parse: Dynamic Collar Volatility Auction Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.dynamic_collar_volatility_auction_id.parse = TvbRange.le_uint

-- Display: Dynamic Collar Volatility Auction Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.dynamic_collar_volatility_auction_id.display = function(value)
  return "Dynamic Collar Volatility Auction Id: "..value
end

-- Dissect: Dynamic Collar Volatility Auction Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.dynamic_collar_volatility_auction_id.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.dynamic_collar_volatility_auction_id.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.dynamic_collar_volatility_auction_id.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.dynamic_collar_volatility_auction_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.dynamic_collar_volatility_auction_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Encryption Key Id: Encryption Key ID - reference to a EncryptionKey message

gpw_wse_replayfulldepth_wats_v1_7_6_20.encryption_key_id = {}

-- Size: Encryption Key Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.encryption_key_id.size = 4

-- Parse: Encryption Key Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.encryption_key_id.parse = TvbRange.le_uint

-- Display: Encryption Key Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.encryption_key_id.display = function(value)
  return "Encryption Key Id: "..value
end

-- Dissect: Encryption Key Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.encryption_key_id.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.encryption_key_id.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.encryption_key_id.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.encryption_key_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.encryption_key_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Encryption Offset: Encryption byte offset

gpw_wse_replayfulldepth_wats_v1_7_6_20.encryption_offset = {}

-- Size: Encryption Offset
gpw_wse_replayfulldepth_wats_v1_7_6_20.encryption_offset.size = 8

-- Parse: Encryption Offset
gpw_wse_replayfulldepth_wats_v1_7_6_20.encryption_offset.parse = TvbRange.le_uint64

-- Display: Encryption Offset
gpw_wse_replayfulldepth_wats_v1_7_6_20.encryption_offset.display = function(value)
  return "Encryption Offset: "..value
end

-- Dissect: Encryption Offset
gpw_wse_replayfulldepth_wats_v1_7_6_20.encryption_offset.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.encryption_offset.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.encryption_offset.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.encryption_offset.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.encryption_offset, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- End Seq Num: Final sequence number for the requested range

gpw_wse_replayfulldepth_wats_v1_7_6_20.end_seq_num = {}

-- Size: End Seq Num
gpw_wse_replayfulldepth_wats_v1_7_6_20.end_seq_num.size = 4

-- Parse: End Seq Num
gpw_wse_replayfulldepth_wats_v1_7_6_20.end_seq_num.parse = TvbRange.le_uint

-- Display: End Seq Num
gpw_wse_replayfulldepth_wats_v1_7_6_20.end_seq_num.display = function(value)
  return "End Seq Num: "..value
end

-- Dissect: End Seq Num
gpw_wse_replayfulldepth_wats_v1_7_6_20.end_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.end_seq_num.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.end_seq_num.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.end_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.end_seq_num, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- End Trading Date: End of trading date

gpw_wse_replayfulldepth_wats_v1_7_6_20.end_trading_date = {}

-- Size: End Trading Date
gpw_wse_replayfulldepth_wats_v1_7_6_20.end_trading_date.size = 4

-- Parse: End Trading Date
gpw_wse_replayfulldepth_wats_v1_7_6_20.end_trading_date.parse = TvbRange.le_uint

-- Display: End Trading Date
gpw_wse_replayfulldepth_wats_v1_7_6_20.end_trading_date.display = function(value)
  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("End Trading Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: End Trading Date
gpw_wse_replayfulldepth_wats_v1_7_6_20.end_trading_date.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.end_trading_date.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.end_trading_date.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.end_trading_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.end_trading_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Entry Number: News entry number

gpw_wse_replayfulldepth_wats_v1_7_6_20.entry_number = {}

-- Size: Entry Number
gpw_wse_replayfulldepth_wats_v1_7_6_20.entry_number.size = 1

-- Parse: Entry Number
gpw_wse_replayfulldepth_wats_v1_7_6_20.entry_number.parse = TvbRange.uint

-- Display: Entry Number
gpw_wse_replayfulldepth_wats_v1_7_6_20.entry_number.display = function(value)
  return "Entry Number: "..value
end

-- Dissect: Entry Number
gpw_wse_replayfulldepth_wats_v1_7_6_20.entry_number.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.entry_number.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.entry_number.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.entry_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.entry_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Type: Test event type

gpw_wse_replayfulldepth_wats_v1_7_6_20.event_type = {}

-- Size: Event Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.event_type.size = 1

-- Parse: Event Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.event_type.parse = TvbRange.uint

-- Display: Event Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.event_type.labels = {
  [1] = "Event Type: Flush (1)",
  [2] = "Event Type: Scenario Start (2)",
  [3] = "Event Type: Scenario End (3)",
}

gpw_wse_replayfulldepth_wats_v1_7_6_20.event_type.display = function(value)
  return gpw_wse_replayfulldepth_wats_v1_7_6_20.event_type.labels[value] or "Event Type: Unknown("..value..")"
end

-- Dissect: Event Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.event_type.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.event_type.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.event_type.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.event_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.event_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Execution Price: Price at which the order was executed

gpw_wse_replayfulldepth_wats_v1_7_6_20.execution_price = {}

-- Size: Execution Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.execution_price.size = 8

-- Parse: Execution Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.execution_price.parse = TvbRange.le_int64

-- Display: Execution Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.execution_price.display = function(value)
  return "Execution Price: "..value
end

-- Translate: Execution Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.execution_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Execution Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.execution_price.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.execution_price.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.execution_price.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.execution_price.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.execution_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.execution_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Execution Quantity: The order’s executed quantity

gpw_wse_replayfulldepth_wats_v1_7_6_20.execution_quantity = {}

-- Size: Execution Quantity
gpw_wse_replayfulldepth_wats_v1_7_6_20.execution_quantity.size = 8

-- Parse: Execution Quantity
gpw_wse_replayfulldepth_wats_v1_7_6_20.execution_quantity.parse = TvbRange.le_uint64

-- Display: Execution Quantity
gpw_wse_replayfulldepth_wats_v1_7_6_20.execution_quantity.display = function(value)
  return "Execution Quantity: "..value
end

-- Dissect: Execution Quantity
gpw_wse_replayfulldepth_wats_v1_7_6_20.execution_quantity.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.execution_quantity.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.execution_quantity.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.execution_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.execution_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exercise Type: Identifier of exercise style

gpw_wse_replayfulldepth_wats_v1_7_6_20.exercise_type = {}

-- Size: Exercise Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.exercise_type.size = 1

-- Parse: Exercise Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.exercise_type.parse = TvbRange.uint

-- Display: Exercise Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.exercise_type.labels = {
  [1] = "Exercise Type: Amer (1)",
  [2] = "Exercise Type: Euro (2)",
  [3] = "Exercise Type: Na (3)",
}

gpw_wse_replayfulldepth_wats_v1_7_6_20.exercise_type.display = function(value)
  return gpw_wse_replayfulldepth_wats_v1_7_6_20.exercise_type.labels[value] or "Exercise Type: Unknown("..value..")"
end

-- Dissect: Exercise Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.exercise_type.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.exercise_type.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.exercise_type.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.exercise_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.exercise_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expiry Date: Expiration date

gpw_wse_replayfulldepth_wats_v1_7_6_20.expiry_date = {}

-- Size: Expiry Date
gpw_wse_replayfulldepth_wats_v1_7_6_20.expiry_date.size = 4

-- Parse: Expiry Date
gpw_wse_replayfulldepth_wats_v1_7_6_20.expiry_date.parse = TvbRange.le_uint

-- Display: Expiry Date
gpw_wse_replayfulldepth_wats_v1_7_6_20.expiry_date.display = function(value)
  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Expiry Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Expiry Date
gpw_wse_replayfulldepth_wats_v1_7_6_20.expiry_date.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.expiry_date.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.expiry_date.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.expiry_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.expiry_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ext Dynamic Collar Volatility Auction Id: ID of Dynamic Collar Volatility Auction

gpw_wse_replayfulldepth_wats_v1_7_6_20.ext_dynamic_collar_volatility_auction_id = {}

-- Size: Ext Dynamic Collar Volatility Auction Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.ext_dynamic_collar_volatility_auction_id.size = 4

-- Parse: Ext Dynamic Collar Volatility Auction Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.ext_dynamic_collar_volatility_auction_id.parse = TvbRange.le_uint

-- Display: Ext Dynamic Collar Volatility Auction Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.ext_dynamic_collar_volatility_auction_id.display = function(value)
  return "Ext Dynamic Collar Volatility Auction Id: "..value
end

-- Dissect: Ext Dynamic Collar Volatility Auction Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.ext_dynamic_collar_volatility_auction_id.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.ext_dynamic_collar_volatility_auction_id.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.ext_dynamic_collar_volatility_auction_id.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.ext_dynamic_collar_volatility_auction_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.ext_dynamic_collar_volatility_auction_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ext Static Collar Volatility Auction Id: ID of Static Collar Volatility Auction

gpw_wse_replayfulldepth_wats_v1_7_6_20.ext_static_collar_volatility_auction_id = {}

-- Size: Ext Static Collar Volatility Auction Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.ext_static_collar_volatility_auction_id.size = 4

-- Parse: Ext Static Collar Volatility Auction Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.ext_static_collar_volatility_auction_id.parse = TvbRange.le_uint

-- Display: Ext Static Collar Volatility Auction Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.ext_static_collar_volatility_auction_id.display = function(value)
  return "Ext Static Collar Volatility Auction Id: "..value
end

-- Dissect: Ext Static Collar Volatility Auction Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.ext_static_collar_volatility_auction_id.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.ext_static_collar_volatility_auction_id.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.ext_static_collar_volatility_auction_id.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.ext_static_collar_volatility_auction_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.ext_static_collar_volatility_auction_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- External Underlying Id

gpw_wse_replayfulldepth_wats_v1_7_6_20.external_underlying_id = {}

-- Size: External Underlying Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.external_underlying_id.size = 4

-- Parse: External Underlying Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.external_underlying_id.parse = TvbRange.le_uint

-- Display: External Underlying Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.external_underlying_id.display = function(value)
  return "External Underlying Id: "..value
end

-- Dissect: External Underlying Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.external_underlying_id.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.external_underlying_id.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.external_underlying_id.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.external_underlying_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.external_underlying_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- First Trading Date: First trading day of the financial instrument

gpw_wse_replayfulldepth_wats_v1_7_6_20.first_trading_date = {}

-- Size: First Trading Date
gpw_wse_replayfulldepth_wats_v1_7_6_20.first_trading_date.size = 4

-- Parse: First Trading Date
gpw_wse_replayfulldepth_wats_v1_7_6_20.first_trading_date.parse = TvbRange.le_uint

-- Display: First Trading Date
gpw_wse_replayfulldepth_wats_v1_7_6_20.first_trading_date.display = function(value)
  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("First Trading Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: First Trading Date
gpw_wse_replayfulldepth_wats_v1_7_6_20.first_trading_date.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.first_trading_date.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.first_trading_date.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.first_trading_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.first_trading_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Fisn: Product FISN (Financial Instrument Short Name) code

gpw_wse_replayfulldepth_wats_v1_7_6_20.fisn = {}

-- Size: Fisn
gpw_wse_replayfulldepth_wats_v1_7_6_20.fisn.size = 35

-- Parse: Fisn
gpw_wse_replayfulldepth_wats_v1_7_6_20.fisn.parse = TvbRange.string

-- Display: Fisn
gpw_wse_replayfulldepth_wats_v1_7_6_20.fisn.display = function(value)
  return "Fisn: "..value
end

-- Dissect: Fisn
gpw_wse_replayfulldepth_wats_v1_7_6_20.fisn.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.fisn.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.fisn.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.fisn.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.fisn, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Gamma: Value of Gamma indicator from the current session

gpw_wse_replayfulldepth_wats_v1_7_6_20.gamma = {}

-- Size: Gamma
gpw_wse_replayfulldepth_wats_v1_7_6_20.gamma.size = 8

-- Parse: Gamma
gpw_wse_replayfulldepth_wats_v1_7_6_20.gamma.parse = TvbRange.le_int64

-- Display: Gamma
gpw_wse_replayfulldepth_wats_v1_7_6_20.gamma.display = function(value)
  return "Gamma: "..value
end

-- Translate: Gamma
gpw_wse_replayfulldepth_wats_v1_7_6_20.gamma.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Gamma
gpw_wse_replayfulldepth_wats_v1_7_6_20.gamma.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.gamma.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.gamma.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.gamma.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.gamma.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.gamma, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Iceberg Min Value: Minimum iceberg order value

gpw_wse_replayfulldepth_wats_v1_7_6_20.iceberg_min_value = {}

-- Size: Iceberg Min Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.iceberg_min_value.size = 8

-- Parse: Iceberg Min Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.iceberg_min_value.parse = TvbRange.le_int64

-- Display: Iceberg Min Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.iceberg_min_value.display = function(value)
  return "Iceberg Min Value: "..value
end

-- Translate: Iceberg Min Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.iceberg_min_value.translate = function(raw)
  return raw:tonumber()/100
end

-- Dissect: Iceberg Min Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.iceberg_min_value.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.iceberg_min_value.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.iceberg_min_value.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.iceberg_min_value.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.iceberg_min_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.iceberg_min_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Id: ID of the market structure

gpw_wse_replayfulldepth_wats_v1_7_6_20.id = {}

-- Size: Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.id.size = 4

-- Parse: Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.id.parse = TvbRange.le_uint

-- Display: Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.id.display = function(value)
  return "Id: "..value
end

-- Dissect: Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.id.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.id.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.id.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ind Index Opening Portfolio: Indicator of the index opening portfolio W(t)

gpw_wse_replayfulldepth_wats_v1_7_6_20.ind_index_opening_portfolio = {}

-- Size: Ind Index Opening Portfolio
gpw_wse_replayfulldepth_wats_v1_7_6_20.ind_index_opening_portfolio.size = 8

-- Parse: Ind Index Opening Portfolio
gpw_wse_replayfulldepth_wats_v1_7_6_20.ind_index_opening_portfolio.parse = TvbRange.le_int64

-- Display: Ind Index Opening Portfolio
gpw_wse_replayfulldepth_wats_v1_7_6_20.ind_index_opening_portfolio.display = function(value)
  return "Ind Index Opening Portfolio: "..value
end

-- Translate: Ind Index Opening Portfolio
gpw_wse_replayfulldepth_wats_v1_7_6_20.ind_index_opening_portfolio.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Ind Index Opening Portfolio
gpw_wse_replayfulldepth_wats_v1_7_6_20.ind_index_opening_portfolio.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.ind_index_opening_portfolio.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.ind_index_opening_portfolio.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.ind_index_opening_portfolio.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.ind_index_opening_portfolio.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.ind_index_opening_portfolio, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Index Base Capitalisation

gpw_wse_replayfulldepth_wats_v1_7_6_20.index_base_capitalisation = {}

-- Size: Index Base Capitalisation
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_base_capitalisation.size = 8

-- Parse: Index Base Capitalisation
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_base_capitalisation.parse = TvbRange.le_int64

-- Display: Index Base Capitalisation
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_base_capitalisation.display = function(value)
  return "Index Base Capitalisation: "..value
end

-- Translate: Index Base Capitalisation
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_base_capitalisation.translate = function(raw)
  return raw:tonumber()/100
end

-- Dissect: Index Base Capitalisation
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_base_capitalisation.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_base_capitalisation.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_base_capitalisation.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_base_capitalisation.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_base_capitalisation.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.index_base_capitalisation, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Index Base Date

gpw_wse_replayfulldepth_wats_v1_7_6_20.index_base_date = {}

-- Size: Index Base Date
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_base_date.size = 4

-- Parse: Index Base Date
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_base_date.parse = TvbRange.le_uint

-- Display: Index Base Date
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_base_date.display = function(value)
  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Index Base Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Index Base Date
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_base_date.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_base_date.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_base_date.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_base_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.index_base_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Index Base Value

gpw_wse_replayfulldepth_wats_v1_7_6_20.index_base_value = {}

-- Size: Index Base Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_base_value.size = 8

-- Parse: Index Base Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_base_value.parse = TvbRange.le_int64

-- Display: Index Base Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_base_value.display = function(value)
  return "Index Base Value: "..value
end

-- Translate: Index Base Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_base_value.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Index Base Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_base_value.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_base_value.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_base_value.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_base_value.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_base_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.index_base_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Index Id: ID of index

gpw_wse_replayfulldepth_wats_v1_7_6_20.index_id = {}

-- Size: Index Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_id.size = 4

-- Parse: Index Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_id.parse = TvbRange.le_uint

-- Display: Index Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_id.display = function(value)
  return "Index Id: "..value
end

-- Dissect: Index Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_id.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_id.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_id.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.index_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Index Level Code: Level of the index

gpw_wse_replayfulldepth_wats_v1_7_6_20.index_level_code = {}

-- Size: Index Level Code
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_level_code.size = 1

-- Parse: Index Level Code
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_level_code.parse = TvbRange.uint

-- Display: Index Level Code
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_level_code.labels = {
  [1] = "Index Level Code: Previous Closing Value (1)",
  [2] = "Index Level Code: Theoretical Value Before Opening (2)",
  [3] = "Index Level Code: Value Before Opening (3)",
  [4] = "Index Level Code: Opening Value (4)",
  [5] = "Index Level Code: Current Value (5)",
  [6] = "Index Level Code: Pre Closing Value (6)",
  [7] = "Index Level Code: Closing Value (7)",
  [8] = "Index Level Code: Value Without Opening (8)",
}

gpw_wse_replayfulldepth_wats_v1_7_6_20.index_level_code.display = function(value)
  return gpw_wse_replayfulldepth_wats_v1_7_6_20.index_level_code.labels[value] or "Index Level Code: Unknown("..value..")"
end

-- Dissect: Index Level Code
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_level_code.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_level_code.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_level_code.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_level_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.index_level_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Index Publication Schedule: Mode of index dissemination

gpw_wse_replayfulldepth_wats_v1_7_6_20.index_publication_schedule = {}

-- Size: Index Publication Schedule
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_publication_schedule.size = 1

-- Parse: Index Publication Schedule
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_publication_schedule.parse = TvbRange.uint

-- Display: Index Publication Schedule
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_publication_schedule.labels = {
  [1] = "Index Publication Schedule: Continuous (1)",
  [2] = "Index Publication Schedule: Fixing (2)",
  [3] = "Index Publication Schedule: Closing (3)",
}

gpw_wse_replayfulldepth_wats_v1_7_6_20.index_publication_schedule.display = function(value)
  return gpw_wse_replayfulldepth_wats_v1_7_6_20.index_publication_schedule.labels[value] or "Index Publication Schedule: Unknown("..value..")"
end

-- Dissect: Index Publication Schedule
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_publication_schedule.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_publication_schedule.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_publication_schedule.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_publication_schedule.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.index_publication_schedule, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Index Type: Index product classification

gpw_wse_replayfulldepth_wats_v1_7_6_20.index_type = {}

-- Size: Index Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_type.size = 1

-- Parse: Index Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_type.parse = TvbRange.uint

-- Display: Index Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_type.labels = {
  [1] = "Index Type: W (1)",
  [2] = "Index Type: Z (2)",
  [3] = "Index Type: V (3)",
  [4] = "Index Type: M (4)",
  [5] = "Index Type: S (5)",
  [6] = "Index Type: L (6)",
}

gpw_wse_replayfulldepth_wats_v1_7_6_20.index_type.display = function(value)
  return gpw_wse_replayfulldepth_wats_v1_7_6_20.index_type.labels[value] or "Index Type: Unknown("..value..")"
end

-- Dissect: Index Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_type.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_type.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_type.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.index_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Index Underlying Type: Underlying type of index

gpw_wse_replayfulldepth_wats_v1_7_6_20.index_underlying_type = {}

-- Size: Index Underlying Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_underlying_type.size = 1

-- Parse: Index Underlying Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_underlying_type.parse = TvbRange.uint

-- Display: Index Underlying Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_underlying_type.labels = {
  [1] = "Index Underlying Type: Not Applicable (1)",
  [2] = "Index Underlying Type: Index (2)",
  [3] = "Index Underlying Type: Reference Rate (3)",
}

gpw_wse_replayfulldepth_wats_v1_7_6_20.index_underlying_type.display = function(value)
  return gpw_wse_replayfulldepth_wats_v1_7_6_20.index_underlying_type.labels[value] or "Index Underlying Type: Unknown("..value..")"
end

-- Dissect: Index Underlying Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_underlying_type.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_underlying_type.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_underlying_type.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_underlying_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.index_underlying_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Index Value: The value of the last level for the index according to the definition provided in
-- the indexLevelCode

gpw_wse_replayfulldepth_wats_v1_7_6_20.index_value = {}

-- Size: Index Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_value.size = 8

-- Parse: Index Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_value.parse = TvbRange.le_int64

-- Display: Index Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_value.display = function(value)
  return "Index Value: "..value
end

-- Translate: Index Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_value.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Index Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_value.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_value.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_value.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_value.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.index_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Index Value Ask: Value of the sell index based on the best sell offers of instruments

gpw_wse_replayfulldepth_wats_v1_7_6_20.index_value_ask = {}

-- Size: Index Value Ask
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_value_ask.size = 8

-- Parse: Index Value Ask
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_value_ask.parse = TvbRange.le_int64

-- Display: Index Value Ask
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_value_ask.display = function(value)
  return "Index Value Ask: "..value
end

-- Translate: Index Value Ask
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_value_ask.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Index Value Ask
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_value_ask.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_value_ask.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_value_ask.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_value_ask.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_value_ask.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.index_value_ask, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Index Value Bid: Value of the buy index based on the best sell offers of instruments

gpw_wse_replayfulldepth_wats_v1_7_6_20.index_value_bid = {}

-- Size: Index Value Bid
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_value_bid.size = 8

-- Parse: Index Value Bid
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_value_bid.parse = TvbRange.le_int64

-- Display: Index Value Bid
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_value_bid.display = function(value)
  return "Index Value Bid: "..value
end

-- Translate: Index Value Bid
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_value_bid.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Index Value Bid
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_value_bid.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_value_bid.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_value_bid.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_value_bid.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_value_bid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.index_value_bid, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Indexation Table Entry Date

gpw_wse_replayfulldepth_wats_v1_7_6_20.indexation_table_entry_date = {}

-- Size: Indexation Table Entry Date
gpw_wse_replayfulldepth_wats_v1_7_6_20.indexation_table_entry_date.size = 4

-- Parse: Indexation Table Entry Date
gpw_wse_replayfulldepth_wats_v1_7_6_20.indexation_table_entry_date.parse = TvbRange.le_uint

-- Display: Indexation Table Entry Date
gpw_wse_replayfulldepth_wats_v1_7_6_20.indexation_table_entry_date.display = function(value)
  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Indexation Table Entry Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Indexation Table Entry Date
gpw_wse_replayfulldepth_wats_v1_7_6_20.indexation_table_entry_date.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.indexation_table_entry_date.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.indexation_table_entry_date.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.indexation_table_entry_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.indexation_table_entry_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Indexation Table Entry Value

gpw_wse_replayfulldepth_wats_v1_7_6_20.indexation_table_entry_value = {}

-- Size: Indexation Table Entry Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.indexation_table_entry_value.size = 8

-- Parse: Indexation Table Entry Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.indexation_table_entry_value.parse = TvbRange.le_int64

-- Display: Indexation Table Entry Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.indexation_table_entry_value.display = function(value)
  return "Indexation Table Entry Value: "..value
end

-- Translate: Indexation Table Entry Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.indexation_table_entry_value.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Indexation Table Entry Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.indexation_table_entry_value.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.indexation_table_entry_value.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.indexation_table_entry_value.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.indexation_table_entry_value.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.indexation_table_entry_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.indexation_table_entry_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Indicative Matching Price: Indicative Matching Price (IMP)

gpw_wse_replayfulldepth_wats_v1_7_6_20.indicative_matching_price = {}

-- Size: Indicative Matching Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.indicative_matching_price.size = 8

-- Parse: Indicative Matching Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.indicative_matching_price.parse = TvbRange.le_int64

-- Display: Indicative Matching Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.indicative_matching_price.display = function(value)
  return "Indicative Matching Price: "..value
end

-- Translate: Indicative Matching Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.indicative_matching_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Indicative Matching Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.indicative_matching_price.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.indicative_matching_price.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.indicative_matching_price.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.indicative_matching_price.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.indicative_matching_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.indicative_matching_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Indicative Matching Volume: Indicative Matching Volume (IMV)

gpw_wse_replayfulldepth_wats_v1_7_6_20.indicative_matching_volume = {}

-- Size: Indicative Matching Volume
gpw_wse_replayfulldepth_wats_v1_7_6_20.indicative_matching_volume.size = 8

-- Parse: Indicative Matching Volume
gpw_wse_replayfulldepth_wats_v1_7_6_20.indicative_matching_volume.parse = TvbRange.le_uint64

-- Display: Indicative Matching Volume
gpw_wse_replayfulldepth_wats_v1_7_6_20.indicative_matching_volume.display = function(value)
  return "Indicative Matching Volume: "..value
end

-- Dissect: Indicative Matching Volume
gpw_wse_replayfulldepth_wats_v1_7_6_20.indicative_matching_volume.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.indicative_matching_volume.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.indicative_matching_volume.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.indicative_matching_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.indicative_matching_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Initial Phase Id: Id of starting phase for the instrument

gpw_wse_replayfulldepth_wats_v1_7_6_20.initial_phase_id = {}

-- Size: Initial Phase Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.initial_phase_id.size = 4

-- Parse: Initial Phase Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.initial_phase_id.parse = TvbRange.le_uint

-- Display: Initial Phase Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.initial_phase_id.display = function(value)
  return "Initial Phase Id: "..value
end

-- Dissect: Initial Phase Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.initial_phase_id.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.initial_phase_id.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.initial_phase_id.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.initial_phase_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.initial_phase_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Id: ID of financial instrument

gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_id = {}

-- Size: Instrument Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_id.size = 4

-- Parse: Instrument Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_id.parse = TvbRange.le_uint

-- Display: Instrument Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_id.display = function(value)
  return "Instrument Id: "..value
end

-- Dissect: Instrument Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_id.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_id.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_id.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.instrument_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Packet: Instrument packet in index portfolio / of information product

gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_packet = {}

-- Size: Instrument Packet
gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_packet.size = 8

-- Parse: Instrument Packet
gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_packet.parse = TvbRange.le_uint64

-- Display: Instrument Packet
gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_packet.display = function(value)
  return "Instrument Packet: "..value
end

-- Dissect: Instrument Packet
gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_packet.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_packet.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_packet.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_packet.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.instrument_packet, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Interest Rate: Interest rate is determined on the basis of WIBOR/WIBID/WIRON rates for each
-- expiration date of options and futures

gpw_wse_replayfulldepth_wats_v1_7_6_20.interest_rate = {}

-- Size: Interest Rate
gpw_wse_replayfulldepth_wats_v1_7_6_20.interest_rate.size = 8

-- Parse: Interest Rate
gpw_wse_replayfulldepth_wats_v1_7_6_20.interest_rate.parse = TvbRange.le_int64

-- Display: Interest Rate
gpw_wse_replayfulldepth_wats_v1_7_6_20.interest_rate.display = function(value)
  return "Interest Rate: "..value
end

-- Translate: Interest Rate
gpw_wse_replayfulldepth_wats_v1_7_6_20.interest_rate.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Interest Rate
gpw_wse_replayfulldepth_wats_v1_7_6_20.interest_rate.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.interest_rate.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.interest_rate.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.interest_rate.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.interest_rate.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.interest_rate, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Interim Dividend Right: The positive field value (true) informs that the instruments are traded
-- the first time after determining the interim dividend right

gpw_wse_replayfulldepth_wats_v1_7_6_20.interim_dividend_right = {}

-- Size: Interim Dividend Right
gpw_wse_replayfulldepth_wats_v1_7_6_20.interim_dividend_right.size = 1

-- Parse: Interim Dividend Right
gpw_wse_replayfulldepth_wats_v1_7_6_20.interim_dividend_right.parse = TvbRange.uint

-- Display: Interim Dividend Right
gpw_wse_replayfulldepth_wats_v1_7_6_20.interim_dividend_right.display = function(value)
  return "Interim Dividend Right: "..value
end

-- Dissect: Interim Dividend Right
gpw_wse_replayfulldepth_wats_v1_7_6_20.interim_dividend_right.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.interim_dividend_right.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.interim_dividend_right.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.interim_dividend_right.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.interim_dividend_right, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Is Correction: Previous message correction flag

gpw_wse_replayfulldepth_wats_v1_7_6_20.is_correction = {}

-- Size: Is Correction
gpw_wse_replayfulldepth_wats_v1_7_6_20.is_correction.size = 1

-- Parse: Is Correction
gpw_wse_replayfulldepth_wats_v1_7_6_20.is_correction.parse = TvbRange.uint

-- Display: Is Correction
gpw_wse_replayfulldepth_wats_v1_7_6_20.is_correction.display = function(value)
  return "Is Correction: "..value
end

-- Dissect: Is Correction
gpw_wse_replayfulldepth_wats_v1_7_6_20.is_correction.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.is_correction.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.is_correction.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.is_correction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.is_correction, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Is Encrypted: A boolean value specifying whether the level is encrypted

gpw_wse_replayfulldepth_wats_v1_7_6_20.is_encrypted = {}

-- Size: Is Encrypted
gpw_wse_replayfulldepth_wats_v1_7_6_20.is_encrypted.size = 1

-- Parse: Is Encrypted
gpw_wse_replayfulldepth_wats_v1_7_6_20.is_encrypted.parse = TvbRange.uint

-- Display: Is Encrypted
gpw_wse_replayfulldepth_wats_v1_7_6_20.is_encrypted.display = function(value)
  return "Is Encrypted: "..value
end

-- Dissect: Is Encrypted
gpw_wse_replayfulldepth_wats_v1_7_6_20.is_encrypted.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.is_encrypted.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.is_encrypted.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.is_encrypted.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.is_encrypted, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Is Leverage: Identifier of leverage instruments

gpw_wse_replayfulldepth_wats_v1_7_6_20.is_leverage = {}

-- Size: Is Leverage
gpw_wse_replayfulldepth_wats_v1_7_6_20.is_leverage.size = 1

-- Parse: Is Leverage
gpw_wse_replayfulldepth_wats_v1_7_6_20.is_leverage.parse = TvbRange.uint

-- Display: Is Leverage
gpw_wse_replayfulldepth_wats_v1_7_6_20.is_leverage.labels = {
  [1] = "Is Leverage: Not Applicable (1)",
  [2] = "Is Leverage: Yes (2)",
  [3] = "Is Leverage: No (3)",
}

gpw_wse_replayfulldepth_wats_v1_7_6_20.is_leverage.display = function(value)
  return gpw_wse_replayfulldepth_wats_v1_7_6_20.is_leverage.labels[value] or "Is Leverage: Unknown("..value..")"
end

-- Dissect: Is Leverage
gpw_wse_replayfulldepth_wats_v1_7_6_20.is_leverage.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.is_leverage.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.is_leverage.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.is_leverage.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.is_leverage, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Issue Size: Size of the issue (depends on the issue size type)

gpw_wse_replayfulldepth_wats_v1_7_6_20.issue_size = {}

-- Size: Issue Size
gpw_wse_replayfulldepth_wats_v1_7_6_20.issue_size.size = 8

-- Parse: Issue Size
gpw_wse_replayfulldepth_wats_v1_7_6_20.issue_size.parse = TvbRange.le_uint64

-- Display: Issue Size
gpw_wse_replayfulldepth_wats_v1_7_6_20.issue_size.display = function(value)
  return "Issue Size: "..value
end

-- Dissect: Issue Size
gpw_wse_replayfulldepth_wats_v1_7_6_20.issue_size.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.issue_size.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.issue_size.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.issue_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.issue_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Issuer: Name of the issuer

gpw_wse_replayfulldepth_wats_v1_7_6_20.issuer = {}

-- Size: Issuer
gpw_wse_replayfulldepth_wats_v1_7_6_20.issuer.size = 150

-- Parse: Issuer
gpw_wse_replayfulldepth_wats_v1_7_6_20.issuer.parse = TvbRange.string

-- Display: Issuer
gpw_wse_replayfulldepth_wats_v1_7_6_20.issuer.display = function(value)
  return "Issuer: "..value
end

-- Dissect: Issuer
gpw_wse_replayfulldepth_wats_v1_7_6_20.issuer.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.issuer.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.issuer.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.issuer.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.issuer, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Issuer Reg Country: Identifier of the country of the registration

gpw_wse_replayfulldepth_wats_v1_7_6_20.issuer_reg_country = {}

-- Size: Issuer Reg Country
gpw_wse_replayfulldepth_wats_v1_7_6_20.issuer_reg_country.size = 2

-- Parse: Issuer Reg Country
gpw_wse_replayfulldepth_wats_v1_7_6_20.issuer_reg_country.parse = TvbRange.le_uint

-- Display: Issuer Reg Country
gpw_wse_replayfulldepth_wats_v1_7_6_20.issuer_reg_country.labels = {
  [4] = "Issuer Reg Country: Afg (4)",
  [8] = "Issuer Reg Country: Alb (8)",
  [10] = "Issuer Reg Country: Ata (10)",
  [12] = "Issuer Reg Country: Dza (12)",
  [16] = "Issuer Reg Country: Asm (16)",
  [20] = "Issuer Reg Country: And (20)",
  [24] = "Issuer Reg Country: Ago (24)",
  [28] = "Issuer Reg Country: Atg (28)",
  [31] = "Issuer Reg Country: Aze (31)",
  [32] = "Issuer Reg Country: Arg (32)",
  [36] = "Issuer Reg Country: Aus (36)",
  [40] = "Issuer Reg Country: Aut (40)",
  [44] = "Issuer Reg Country: Bhs (44)",
  [48] = "Issuer Reg Country: Bhr (48)",
  [50] = "Issuer Reg Country: Bgd (50)",
  [51] = "Issuer Reg Country: Arm (51)",
  [52] = "Issuer Reg Country: Brb (52)",
  [56] = "Issuer Reg Country: Bel (56)",
  [60] = "Issuer Reg Country: Bmu (60)",
  [64] = "Issuer Reg Country: Btn (64)",
  [68] = "Issuer Reg Country: Bol (68)",
  [70] = "Issuer Reg Country: Bih (70)",
  [72] = "Issuer Reg Country: Bwa (72)",
  [74] = "Issuer Reg Country: Bvt (74)",
  [76] = "Issuer Reg Country: Bra (76)",
  [84] = "Issuer Reg Country: Blz (84)",
  [86] = "Issuer Reg Country: Iot (86)",
  [90] = "Issuer Reg Country: Slb (90)",
  [92] = "Issuer Reg Country: Vgb (92)",
  [96] = "Issuer Reg Country: Brn (96)",
  [100] = "Issuer Reg Country: Bgr (100)",
  [104] = "Issuer Reg Country: Mmr (104)",
  [108] = "Issuer Reg Country: Bdi (108)",
  [112] = "Issuer Reg Country: Blr (112)",
  [116] = "Issuer Reg Country: Khm (116)",
  [120] = "Issuer Reg Country: Cmr (120)",
  [124] = "Issuer Reg Country: Can (124)",
  [132] = "Issuer Reg Country: Cpv (132)",
  [136] = "Issuer Reg Country: Cym (136)",
  [140] = "Issuer Reg Country: Caf (140)",
  [144] = "Issuer Reg Country: Lka (144)",
  [148] = "Issuer Reg Country: Tcd (148)",
  [152] = "Issuer Reg Country: Chl (152)",
  [156] = "Issuer Reg Country: Chn (156)",
  [158] = "Issuer Reg Country: Twn (158)",
  [162] = "Issuer Reg Country: Cxr (162)",
  [166] = "Issuer Reg Country: Cck (166)",
  [170] = "Issuer Reg Country: Col (170)",
  [174] = "Issuer Reg Country: Com (174)",
  [175] = "Issuer Reg Country: Myt (175)",
  [178] = "Issuer Reg Country: Cog (178)",
  [180] = "Issuer Reg Country: Cod (180)",
  [184] = "Issuer Reg Country: Cok (184)",
  [188] = "Issuer Reg Country: Cri (188)",
  [191] = "Issuer Reg Country: Hrv (191)",
  [192] = "Issuer Reg Country: Cub (192)",
  [196] = "Issuer Reg Country: Cyp (196)",
  [203] = "Issuer Reg Country: Cze (203)",
  [204] = "Issuer Reg Country: Ben (204)",
  [208] = "Issuer Reg Country: Dnk (208)",
  [212] = "Issuer Reg Country: Dma (212)",
  [214] = "Issuer Reg Country: Dom (214)",
  [218] = "Issuer Reg Country: Ecu (218)",
  [222] = "Issuer Reg Country: Slv (222)",
  [226] = "Issuer Reg Country: Gnq (226)",
  [231] = "Issuer Reg Country: Eth (231)",
  [232] = "Issuer Reg Country: Eri (232)",
  [233] = "Issuer Reg Country: Est (233)",
  [234] = "Issuer Reg Country: Fro (234)",
  [238] = "Issuer Reg Country: Flk (238)",
  [239] = "Issuer Reg Country: Sgs (239)",
  [242] = "Issuer Reg Country: Fji (242)",
  [246] = "Issuer Reg Country: Fin (246)",
  [248] = "Issuer Reg Country: Ala (248)",
  [250] = "Issuer Reg Country: Fra (250)",
  [254] = "Issuer Reg Country: Guf (254)",
  [258] = "Issuer Reg Country: Pyf (258)",
  [260] = "Issuer Reg Country: Atf (260)",
  [262] = "Issuer Reg Country: Dji (262)",
  [266] = "Issuer Reg Country: Gab (266)",
  [268] = "Issuer Reg Country: Geo (268)",
  [270] = "Issuer Reg Country: Gmb (270)",
  [275] = "Issuer Reg Country: Pse (275)",
  [276] = "Issuer Reg Country: Deu (276)",
  [288] = "Issuer Reg Country: Gha (288)",
  [292] = "Issuer Reg Country: Gib (292)",
  [296] = "Issuer Reg Country: Kir (296)",
  [300] = "Issuer Reg Country: Grc (300)",
  [304] = "Issuer Reg Country: Grl (304)",
  [308] = "Issuer Reg Country: Grd (308)",
  [312] = "Issuer Reg Country: Glp (312)",
  [316] = "Issuer Reg Country: Gum (316)",
  [320] = "Issuer Reg Country: Gtm (320)",
  [324] = "Issuer Reg Country: Gin (324)",
  [328] = "Issuer Reg Country: Guy (328)",
  [332] = "Issuer Reg Country: Hti (332)",
  [334] = "Issuer Reg Country: Hmd (334)",
  [336] = "Issuer Reg Country: Vat (336)",
  [340] = "Issuer Reg Country: Hnd (340)",
  [344] = "Issuer Reg Country: Hkg (344)",
  [348] = "Issuer Reg Country: Hun (348)",
  [352] = "Issuer Reg Country: Isl (352)",
  [356] = "Issuer Reg Country: Ind (356)",
  [360] = "Issuer Reg Country: Idn (360)",
  [364] = "Issuer Reg Country: Irn (364)",
  [368] = "Issuer Reg Country: Irq (368)",
  [372] = "Issuer Reg Country: Irl (372)",
  [376] = "Issuer Reg Country: Isr (376)",
  [380] = "Issuer Reg Country: Ita (380)",
  [384] = "Issuer Reg Country: Civ (384)",
  [388] = "Issuer Reg Country: Jam (388)",
  [392] = "Issuer Reg Country: Jpn (392)",
  [398] = "Issuer Reg Country: Kaz (398)",
  [400] = "Issuer Reg Country: Jor (400)",
  [404] = "Issuer Reg Country: Ken (404)",
  [408] = "Issuer Reg Country: Prk (408)",
  [410] = "Issuer Reg Country: Kor (410)",
  [414] = "Issuer Reg Country: Kwt (414)",
  [417] = "Issuer Reg Country: Kgz (417)",
  [418] = "Issuer Reg Country: Lao (418)",
  [422] = "Issuer Reg Country: Lbn (422)",
  [426] = "Issuer Reg Country: Lso (426)",
  [428] = "Issuer Reg Country: Lva (428)",
  [430] = "Issuer Reg Country: Lbr (430)",
  [434] = "Issuer Reg Country: Lby (434)",
  [438] = "Issuer Reg Country: Lie (438)",
  [440] = "Issuer Reg Country: Ltu (440)",
  [442] = "Issuer Reg Country: Lux (442)",
  [446] = "Issuer Reg Country: Mac (446)",
  [450] = "Issuer Reg Country: Mdg (450)",
  [454] = "Issuer Reg Country: Mwi (454)",
  [458] = "Issuer Reg Country: Mys (458)",
  [462] = "Issuer Reg Country: Mdv (462)",
  [466] = "Issuer Reg Country: Mli (466)",
  [470] = "Issuer Reg Country: Mlt (470)",
  [474] = "Issuer Reg Country: Mtq (474)",
  [478] = "Issuer Reg Country: Mrt (478)",
  [480] = "Issuer Reg Country: Mus (480)",
  [484] = "Issuer Reg Country: Mex (484)",
  [492] = "Issuer Reg Country: Mco (492)",
  [496] = "Issuer Reg Country: Mng (496)",
  [498] = "Issuer Reg Country: Mda (498)",
  [499] = "Issuer Reg Country: Mne (499)",
  [500] = "Issuer Reg Country: Msr (500)",
  [504] = "Issuer Reg Country: Mar (504)",
  [508] = "Issuer Reg Country: Moz (508)",
  [512] = "Issuer Reg Country: Omn (512)",
  [516] = "Issuer Reg Country: Nam (516)",
  [520] = "Issuer Reg Country: Nru (520)",
  [524] = "Issuer Reg Country: Npl (524)",
  [528] = "Issuer Reg Country: Nld (528)",
  [531] = "Issuer Reg Country: Cuw (531)",
  [533] = "Issuer Reg Country: Abw (533)",
  [534] = "Issuer Reg Country: Sxm (534)",
  [535] = "Issuer Reg Country: Bes (535)",
  [540] = "Issuer Reg Country: Ncl (540)",
  [548] = "Issuer Reg Country: Vut (548)",
  [554] = "Issuer Reg Country: Nzl (554)",
  [558] = "Issuer Reg Country: Nic (558)",
  [562] = "Issuer Reg Country: Ner (562)",
  [566] = "Issuer Reg Country: Nga (566)",
  [570] = "Issuer Reg Country: Niu (570)",
  [574] = "Issuer Reg Country: Nfk (574)",
  [578] = "Issuer Reg Country: Nor (578)",
  [580] = "Issuer Reg Country: Mnp (580)",
  [581] = "Issuer Reg Country: Umi (581)",
  [583] = "Issuer Reg Country: Fsm (583)",
  [584] = "Issuer Reg Country: Mhl (584)",
  [585] = "Issuer Reg Country: Plw (585)",
  [586] = "Issuer Reg Country: Pak (586)",
  [591] = "Issuer Reg Country: Pan (591)",
  [598] = "Issuer Reg Country: Png (598)",
  [600] = "Issuer Reg Country: Pry (600)",
  [604] = "Issuer Reg Country: Per (604)",
  [608] = "Issuer Reg Country: Phl (608)",
  [612] = "Issuer Reg Country: Pcn (612)",
  [616] = "Issuer Reg Country: Pol (616)",
  [620] = "Issuer Reg Country: Prt (620)",
  [624] = "Issuer Reg Country: Gnb (624)",
  [626] = "Issuer Reg Country: Tls (626)",
  [630] = "Issuer Reg Country: Pri (630)",
  [634] = "Issuer Reg Country: Qat (634)",
  [638] = "Issuer Reg Country: Reu (638)",
  [642] = "Issuer Reg Country: Rou (642)",
  [643] = "Issuer Reg Country: Rus (643)",
  [646] = "Issuer Reg Country: Rwa (646)",
  [652] = "Issuer Reg Country: Blm (652)",
  [654] = "Issuer Reg Country: Shn (654)",
  [659] = "Issuer Reg Country: Kna (659)",
  [660] = "Issuer Reg Country: Aia (660)",
  [662] = "Issuer Reg Country: Lca (662)",
  [663] = "Issuer Reg Country: Maf (663)",
  [666] = "Issuer Reg Country: Spm (666)",
  [670] = "Issuer Reg Country: Vct (670)",
  [674] = "Issuer Reg Country: Smr (674)",
  [678] = "Issuer Reg Country: Stp (678)",
  [682] = "Issuer Reg Country: Sau (682)",
  [686] = "Issuer Reg Country: Sen (686)",
  [688] = "Issuer Reg Country: Srb (688)",
  [690] = "Issuer Reg Country: Syc (690)",
  [694] = "Issuer Reg Country: Sle (694)",
  [702] = "Issuer Reg Country: Sgp (702)",
  [703] = "Issuer Reg Country: Svk (703)",
  [704] = "Issuer Reg Country: Vnm (704)",
  [705] = "Issuer Reg Country: Svn (705)",
  [706] = "Issuer Reg Country: Som (706)",
  [710] = "Issuer Reg Country: Zaf (710)",
  [716] = "Issuer Reg Country: Zwe (716)",
  [724] = "Issuer Reg Country: Esp (724)",
  [728] = "Issuer Reg Country: Ssd (728)",
  [729] = "Issuer Reg Country: Sdn (729)",
  [732] = "Issuer Reg Country: Esh (732)",
  [740] = "Issuer Reg Country: Sur (740)",
  [744] = "Issuer Reg Country: Sjm (744)",
  [748] = "Issuer Reg Country: Swz (748)",
  [752] = "Issuer Reg Country: Swe (752)",
  [756] = "Issuer Reg Country: Che (756)",
  [760] = "Issuer Reg Country: Syr (760)",
  [762] = "Issuer Reg Country: Tjk (762)",
  [764] = "Issuer Reg Country: Tha (764)",
  [768] = "Issuer Reg Country: Tgo (768)",
  [772] = "Issuer Reg Country: Tkl (772)",
  [776] = "Issuer Reg Country: Ton (776)",
  [780] = "Issuer Reg Country: Tto (780)",
  [784] = "Issuer Reg Country: Are (784)",
  [788] = "Issuer Reg Country: Tun (788)",
  [792] = "Issuer Reg Country: Tur (792)",
  [795] = "Issuer Reg Country: Tkm (795)",
  [796] = "Issuer Reg Country: Tca (796)",
  [798] = "Issuer Reg Country: Tuv (798)",
  [800] = "Issuer Reg Country: Uga (800)",
  [804] = "Issuer Reg Country: Ukr (804)",
  [807] = "Issuer Reg Country: Mkd (807)",
  [818] = "Issuer Reg Country: Egy (818)",
  [826] = "Issuer Reg Country: Gbr (826)",
  [831] = "Issuer Reg Country: Ggy (831)",
  [832] = "Issuer Reg Country: Jey (832)",
  [833] = "Issuer Reg Country: Imn (833)",
  [834] = "Issuer Reg Country: Tza (834)",
  [840] = "Issuer Reg Country: Usa (840)",
  [850] = "Issuer Reg Country: Vir (850)",
  [854] = "Issuer Reg Country: Bfa (854)",
  [858] = "Issuer Reg Country: Ury (858)",
  [860] = "Issuer Reg Country: Uzb (860)",
  [862] = "Issuer Reg Country: Ven (862)",
  [876] = "Issuer Reg Country: Wlf (876)",
  [882] = "Issuer Reg Country: Wsm (882)",
  [887] = "Issuer Reg Country: Yem (887)",
  [894] = "Issuer Reg Country: Zmb (894)",
}

gpw_wse_replayfulldepth_wats_v1_7_6_20.issuer_reg_country.display = function(value)
  return gpw_wse_replayfulldepth_wats_v1_7_6_20.issuer_reg_country.labels[value] or "Issuer Reg Country: Unknown("..value..")"
end

-- Dissect: Issuer Reg Country
gpw_wse_replayfulldepth_wats_v1_7_6_20.issuer_reg_country.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.issuer_reg_country.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.issuer_reg_country.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.issuer_reg_country.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.issuer_reg_country, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Kid

gpw_wse_replayfulldepth_wats_v1_7_6_20.kid = {}

-- Size: Kid
gpw_wse_replayfulldepth_wats_v1_7_6_20.kid.size = 128

-- Parse: Kid
gpw_wse_replayfulldepth_wats_v1_7_6_20.kid.parse = TvbRange.string

-- Display: Kid
gpw_wse_replayfulldepth_wats_v1_7_6_20.kid.display = function(value)
  return "Kid: "..value
end

-- Dissect: Kid
gpw_wse_replayfulldepth_wats_v1_7_6_20.kid.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.kid.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.kid.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.kid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.kid, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Kid Issue Date

gpw_wse_replayfulldepth_wats_v1_7_6_20.kid_issue_date = {}

-- Size: Kid Issue Date
gpw_wse_replayfulldepth_wats_v1_7_6_20.kid_issue_date.size = 4

-- Parse: Kid Issue Date
gpw_wse_replayfulldepth_wats_v1_7_6_20.kid_issue_date.parse = TvbRange.le_uint

-- Display: Kid Issue Date
gpw_wse_replayfulldepth_wats_v1_7_6_20.kid_issue_date.display = function(value)
  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Kid Issue Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Kid Issue Date
gpw_wse_replayfulldepth_wats_v1_7_6_20.kid_issue_date.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.kid_issue_date.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.kid_issue_date.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.kid_issue_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.kid_issue_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Trade Date: The date of execution of the last trade for the given instrument

gpw_wse_replayfulldepth_wats_v1_7_6_20.last_trade_date = {}

-- Size: Last Trade Date
gpw_wse_replayfulldepth_wats_v1_7_6_20.last_trade_date.size = 4

-- Parse: Last Trade Date
gpw_wse_replayfulldepth_wats_v1_7_6_20.last_trade_date.parse = TvbRange.le_uint

-- Display: Last Trade Date
gpw_wse_replayfulldepth_wats_v1_7_6_20.last_trade_date.display = function(value)
  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Last Trade Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Last Trade Date
gpw_wse_replayfulldepth_wats_v1_7_6_20.last_trade_date.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.last_trade_date.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.last_trade_date.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.last_trade_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.last_trade_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Traded Price: Last Traded Price (LTP)

gpw_wse_replayfulldepth_wats_v1_7_6_20.last_traded_price = {}

-- Size: Last Traded Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.last_traded_price.size = 8

-- Parse: Last Traded Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.last_traded_price.parse = TvbRange.le_int64

-- Display: Last Traded Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.last_traded_price.display = function(value)
  return "Last Traded Price: "..value
end

-- Translate: Last Traded Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.last_traded_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Last Traded Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.last_traded_price.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.last_traded_price.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.last_traded_price.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.last_traded_price.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.last_traded_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.last_traded_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Trading Date: Last trading day of the financial instrument

gpw_wse_replayfulldepth_wats_v1_7_6_20.last_trading_date = {}

-- Size: Last Trading Date
gpw_wse_replayfulldepth_wats_v1_7_6_20.last_trading_date.size = 4

-- Parse: Last Trading Date
gpw_wse_replayfulldepth_wats_v1_7_6_20.last_trading_date.parse = TvbRange.le_uint

-- Display: Last Trading Date
gpw_wse_replayfulldepth_wats_v1_7_6_20.last_trading_date.display = function(value)
  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Last Trading Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Last Trading Date
gpw_wse_replayfulldepth_wats_v1_7_6_20.last_trading_date.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.last_trading_date.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.last_trading_date.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.last_trading_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.last_trading_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Liquidity: Liquidity flag, true - liquid, false - Illiquid

gpw_wse_replayfulldepth_wats_v1_7_6_20.liquidity = {}

-- Size: Liquidity
gpw_wse_replayfulldepth_wats_v1_7_6_20.liquidity.size = 1

-- Parse: Liquidity
gpw_wse_replayfulldepth_wats_v1_7_6_20.liquidity.parse = TvbRange.uint

-- Display: Liquidity
gpw_wse_replayfulldepth_wats_v1_7_6_20.liquidity.display = function(value)
  return "Liquidity: "..value
end

-- Dissect: Liquidity
gpw_wse_replayfulldepth_wats_v1_7_6_20.liquidity.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.liquidity.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.liquidity.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.liquidity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.liquidity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Liquidity Support Pge: The field informs if the company entered to Liquidity Support Programme

gpw_wse_replayfulldepth_wats_v1_7_6_20.liquidity_support_pge = {}

-- Size: Liquidity Support Pge
gpw_wse_replayfulldepth_wats_v1_7_6_20.liquidity_support_pge.size = 1

-- Parse: Liquidity Support Pge
gpw_wse_replayfulldepth_wats_v1_7_6_20.liquidity_support_pge.parse = TvbRange.uint

-- Display: Liquidity Support Pge
gpw_wse_replayfulldepth_wats_v1_7_6_20.liquidity_support_pge.display = function(value)
  return "Liquidity Support Pge: "..value
end

-- Dissect: Liquidity Support Pge
gpw_wse_replayfulldepth_wats_v1_7_6_20.liquidity_support_pge.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.liquidity_support_pge.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.liquidity_support_pge.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.liquidity_support_pge.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.liquidity_support_pge, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lot Size: Lot size for the instrument

gpw_wse_replayfulldepth_wats_v1_7_6_20.lot_size = {}

-- Size: Lot Size
gpw_wse_replayfulldepth_wats_v1_7_6_20.lot_size.size = 4

-- Parse: Lot Size
gpw_wse_replayfulldepth_wats_v1_7_6_20.lot_size.parse = TvbRange.le_uint

-- Display: Lot Size
gpw_wse_replayfulldepth_wats_v1_7_6_20.lot_size.display = function(value)
  return "Lot Size: "..value
end

-- Dissect: Lot Size
gpw_wse_replayfulldepth_wats_v1_7_6_20.lot_size.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.lot_size.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.lot_size.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lower: Value of the lower Price collar

gpw_wse_replayfulldepth_wats_v1_7_6_20.lower = {}

-- Size: Lower
gpw_wse_replayfulldepth_wats_v1_7_6_20.lower.size = 8

-- Parse: Lower
gpw_wse_replayfulldepth_wats_v1_7_6_20.lower.parse = TvbRange.le_int64

-- Display: Lower
gpw_wse_replayfulldepth_wats_v1_7_6_20.lower.display = function(value)
  return "Lower: "..value
end

-- Translate: Lower
gpw_wse_replayfulldepth_wats_v1_7_6_20.lower.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Lower
gpw_wse_replayfulldepth_wats_v1_7_6_20.lower.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.lower.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.lower.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.lower.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.lower.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.lower, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lower Ask: Value of the lower ask Price collar

gpw_wse_replayfulldepth_wats_v1_7_6_20.lower_ask = {}

-- Size: Lower Ask
gpw_wse_replayfulldepth_wats_v1_7_6_20.lower_ask.size = 8

-- Parse: Lower Ask
gpw_wse_replayfulldepth_wats_v1_7_6_20.lower_ask.parse = TvbRange.le_int64

-- Display: Lower Ask
gpw_wse_replayfulldepth_wats_v1_7_6_20.lower_ask.display = function(value)
  return "Lower Ask: "..value
end

-- Translate: Lower Ask
gpw_wse_replayfulldepth_wats_v1_7_6_20.lower_ask.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Lower Ask
gpw_wse_replayfulldepth_wats_v1_7_6_20.lower_ask.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.lower_ask.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.lower_ask.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.lower_ask.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.lower_ask.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.lower_ask, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lower Bid: Value of the lower bid Price collar

gpw_wse_replayfulldepth_wats_v1_7_6_20.lower_bid = {}

-- Size: Lower Bid
gpw_wse_replayfulldepth_wats_v1_7_6_20.lower_bid.size = 8

-- Parse: Lower Bid
gpw_wse_replayfulldepth_wats_v1_7_6_20.lower_bid.parse = TvbRange.le_int64

-- Display: Lower Bid
gpw_wse_replayfulldepth_wats_v1_7_6_20.lower_bid.display = function(value)
  return "Lower Bid: "..value
end

-- Translate: Lower Bid
gpw_wse_replayfulldepth_wats_v1_7_6_20.lower_bid.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Lower Bid
gpw_wse_replayfulldepth_wats_v1_7_6_20.lower_bid.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.lower_bid.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.lower_bid.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.lower_bid.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.lower_bid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.lower_bid, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lower Bound: Tick size lower bound

gpw_wse_replayfulldepth_wats_v1_7_6_20.lower_bound = {}

-- Size: Lower Bound
gpw_wse_replayfulldepth_wats_v1_7_6_20.lower_bound.size = 8

-- Parse: Lower Bound
gpw_wse_replayfulldepth_wats_v1_7_6_20.lower_bound.parse = TvbRange.le_int64

-- Display: Lower Bound
gpw_wse_replayfulldepth_wats_v1_7_6_20.lower_bound.display = function(value)
  return "Lower Bound: "..value
end

-- Translate: Lower Bound
gpw_wse_replayfulldepth_wats_v1_7_6_20.lower_bound.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Lower Bound
gpw_wse_replayfulldepth_wats_v1_7_6_20.lower_bound.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.lower_bound.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.lower_bound.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.lower_bound.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.lower_bound.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.lower_bound, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lower Liquidity: The positive field value (true) informs if the company was qualified to Lower
-- Liquidity Space

gpw_wse_replayfulldepth_wats_v1_7_6_20.lower_liquidity = {}

-- Size: Lower Liquidity
gpw_wse_replayfulldepth_wats_v1_7_6_20.lower_liquidity.size = 1

-- Parse: Lower Liquidity
gpw_wse_replayfulldepth_wats_v1_7_6_20.lower_liquidity.parse = TvbRange.uint

-- Display: Lower Liquidity
gpw_wse_replayfulldepth_wats_v1_7_6_20.lower_liquidity.display = function(value)
  return "Lower Liquidity: "..value
end

-- Dissect: Lower Liquidity
gpw_wse_replayfulldepth_wats_v1_7_6_20.lower_liquidity.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.lower_liquidity.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.lower_liquidity.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.lower_liquidity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.lower_liquidity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Marker Price Change: The field contains the direction of the percentage change in the instrument
-- closing price from the current session in relation to the reference price

gpw_wse_replayfulldepth_wats_v1_7_6_20.marker_price_change = {}

-- Size: Marker Price Change
gpw_wse_replayfulldepth_wats_v1_7_6_20.marker_price_change.size = 1

-- Parse: Marker Price Change
gpw_wse_replayfulldepth_wats_v1_7_6_20.marker_price_change.parse = TvbRange.uint

-- Display: Marker Price Change
gpw_wse_replayfulldepth_wats_v1_7_6_20.marker_price_change.labels = {
  [1] = "Marker Price Change: Increase (1)",
  [2] = "Marker Price Change: Decrease (2)",
  [3] = "Marker Price Change: No Change (3)",
  [4] = "Marker Price Change: Not Applicable (4)",
}

gpw_wse_replayfulldepth_wats_v1_7_6_20.marker_price_change.display = function(value)
  return gpw_wse_replayfulldepth_wats_v1_7_6_20.marker_price_change.labels[value] or "Marker Price Change: Unknown("..value..")"
end

-- Dissect: Marker Price Change
gpw_wse_replayfulldepth_wats_v1_7_6_20.marker_price_change.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.marker_price_change.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.marker_price_change.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.marker_price_change.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.marker_price_change, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market: Defines the market the instrument belongs to

gpw_wse_replayfulldepth_wats_v1_7_6_20.market = {}

-- Size: Market
gpw_wse_replayfulldepth_wats_v1_7_6_20.market.size = 1

-- Parse: Market
gpw_wse_replayfulldepth_wats_v1_7_6_20.market.parse = TvbRange.uint

-- Display: Market
gpw_wse_replayfulldepth_wats_v1_7_6_20.market.display = function(value)
  return "Market: "..value
end

-- Dissect: Market
gpw_wse_replayfulldepth_wats_v1_7_6_20.market.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.market.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.market.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.market.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.market, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Id: Market structure's Market Identifier Code (MIC) as specified in ISO 10383

gpw_wse_replayfulldepth_wats_v1_7_6_20.market_id = {}

-- Size: Market Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.market_id.size = 4

-- Parse: Market Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.market_id.parse = TvbRange.string

-- Display: Market Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.market_id.display = function(value)
  return "Market Id: "..value
end

-- Dissect: Market Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.market_id.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.market_id.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.market_id.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.market_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.market_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Model Type

gpw_wse_replayfulldepth_wats_v1_7_6_20.market_model_type = {}

-- Size: Market Model Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.market_model_type.size = 1

-- Parse: Market Model Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.market_model_type.parse = TvbRange.uint

-- Display: Market Model Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.market_model_type.labels = {
  [1] = "Market Model Type: Not Applicable (1)",
  [2] = "Market Model Type: Clob (2)",
  [3] = "Market Model Type: Block (3)",
  [4] = "Market Model Type: Hybrid (4)",
  [5] = "Market Model Type: Cross (5)",
  [6] = "Market Model Type: Ipo (6)",
  [7] = "Market Model Type: Tender Offer (7)",
  [8] = "Market Model Type: Redistribution (8)",
}

gpw_wse_replayfulldepth_wats_v1_7_6_20.market_model_type.display = function(value)
  return gpw_wse_replayfulldepth_wats_v1_7_6_20.market_model_type.labels[value] or "Market Model Type: Unknown("..value..")"
end

-- Dissect: Market Model Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.market_model_type.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.market_model_type.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.market_model_type.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.market_model_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.market_model_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Structure Id: ID of the financial instrument’s market segment

gpw_wse_replayfulldepth_wats_v1_7_6_20.market_structure_id = {}

-- Size: Market Structure Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.market_structure_id.size = 4

-- Parse: Market Structure Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.market_structure_id.parse = TvbRange.le_uint

-- Display: Market Structure Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.market_structure_id.display = function(value)
  return "Market Structure Id: "..value
end

-- Dissect: Market Structure Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.market_structure_id.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.market_structure_id.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.market_structure_id.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.market_structure_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.market_structure_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Max Depth: The number of BBO levels contained in the message

gpw_wse_replayfulldepth_wats_v1_7_6_20.max_depth = {}

-- Size: Max Depth
gpw_wse_replayfulldepth_wats_v1_7_6_20.max_depth.size = 1

-- Parse: Max Depth
gpw_wse_replayfulldepth_wats_v1_7_6_20.max_depth.parse = TvbRange.uint

-- Display: Max Depth
gpw_wse_replayfulldepth_wats_v1_7_6_20.max_depth.display = function(value)
  return "Max Depth: "..value
end

-- Dissect: Max Depth
gpw_wse_replayfulldepth_wats_v1_7_6_20.max_depth.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.max_depth.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.max_depth.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.max_depth.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.max_depth, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Max Price: Highest price of the instrument on the current trading day

gpw_wse_replayfulldepth_wats_v1_7_6_20.max_price = {}

-- Size: Max Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.max_price.size = 8

-- Parse: Max Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.max_price.parse = TvbRange.le_int64

-- Display: Max Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.max_price.display = function(value)
  return "Max Price: "..value
end

-- Translate: Max Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.max_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Max Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.max_price.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.max_price.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.max_price.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.max_price.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.max_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.max_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Length of the message, which the worked example of section 6.1.4.2 shows includes
-- the 42 byte header: an Instrument message states length 741 and occupies 741 bytes

gpw_wse_replayfulldepth_wats_v1_7_6_20.message_length = {}

-- Size: Message Length
gpw_wse_replayfulldepth_wats_v1_7_6_20.message_length.size = 2

-- Parse: Message Length
gpw_wse_replayfulldepth_wats_v1_7_6_20.message_length.parse = TvbRange.le_uint

-- Display: Message Length
gpw_wse_replayfulldepth_wats_v1_7_6_20.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
gpw_wse_replayfulldepth_wats_v1_7_6_20.message_length.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.message_length.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.message_length.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Type of the message

gpw_wse_replayfulldepth_wats_v1_7_6_20.message_type = {}

-- Size: Message Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.message_type.size = 2

-- Parse: Message Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.message_type.parse = TvbRange.le_uint

-- Display: Message Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.message_type.labels = {
  [33] = "Message Type: Week Plan (33)",
  [35] = "Message Type: Calendar Exception (35)",
  [32] = "Message Type: Tick Table Entry (32)",
  [108] = "Message Type: Collar Table Entry (108)",
  [27] = "Message Type: Trading Phase Schedule Entry (27)",
  [275] = "Message Type: Market Structure (275)",
  [299] = "Message Type: Collar Group (299)",
  [806] = "Message Type: External Underlying (806)",
  [279] = "Message Type: Instrument (279)",
  [36] = "Message Type: Accrued Interest Table Entry (36)",
  [37] = "Message Type: Indexation Table Entry (37)",
  [503] = "Message Type: Index Params (503)",
  [502] = "Message Type: Index Portfolio Entry (502)",
  [270] = "Message Type: Auction Summary (270)",
  [268] = "Message Type: Auction Update (268)",
  [257] = "Message Type: Price Level Snapshot (257)",
  [256] = "Message Type: Top Price Level Update (256)",
  [38] = "Message Type: Trade (38)",
  [801] = "Message Type: Position Report (801)",
  [26] = "Message Type: Instrument Status Change (26)",
  [272] = "Message Type: Order Collars (272)",
  [273] = "Message Type: Trade Collars (273)",
  [671] = "Message Type: Instrument Summary (671)",
  [672] = "Message Type: Product Summary (672)",
  [271] = "Message Type: Price Update (271)",
  [517] = "Message Type: News (517)",
  [500] = "Message Type: Real Time Index (500)",
  [501] = "Message Type: Index Summary (501)",
  [23] = "Message Type: Trading Session Status (23)",
  [1] = "Message Type: Heartbeat (1)",
  [8192] = "Message Type: Test Event (8192)",
  [9] = "Message Type: Order Add (9)",
  [10] = "Message Type: Order Modify (10)",
  [11] = "Message Type: Order Cancel (11)",
  [12] = "Message Type: Order Execute (12)",
  [410] = "Message Type: Order Book Event (410)",
}

gpw_wse_replayfulldepth_wats_v1_7_6_20.message_type.display = function(value)
  return gpw_wse_replayfulldepth_wats_v1_7_6_20.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.message_type.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.message_type.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.message_type.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Version: Message version, used to differentiate between messages sent using different
-- versions of the protocol

gpw_wse_replayfulldepth_wats_v1_7_6_20.message_version = {}

-- Size: Message Version
gpw_wse_replayfulldepth_wats_v1_7_6_20.message_version.size = 2

-- Parse: Message Version
gpw_wse_replayfulldepth_wats_v1_7_6_20.message_version.parse = TvbRange.le_uint

-- Display: Message Version
gpw_wse_replayfulldepth_wats_v1_7_6_20.message_version.display = function(value)
  return "Message Version: "..value
end

-- Dissect: Message Version
gpw_wse_replayfulldepth_wats_v1_7_6_20.message_version.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.message_version.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.message_version.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.message_version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.message_version, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mic: Market structure's Market Identifier Code (MIC) as specified in ISO 10383

gpw_wse_replayfulldepth_wats_v1_7_6_20.mic = {}

-- Size: Mic
gpw_wse_replayfulldepth_wats_v1_7_6_20.mic.size = 4

-- Parse: Mic
gpw_wse_replayfulldepth_wats_v1_7_6_20.mic.parse = TvbRange.string

-- Display: Mic
gpw_wse_replayfulldepth_wats_v1_7_6_20.mic.display = function(value)
  return "Mic: "..value
end

-- Dissect: Mic
gpw_wse_replayfulldepth_wats_v1_7_6_20.mic.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.mic.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.mic.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.mic.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.mic, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mid Spread Index: Mean of indexValueBid and indexValueAsk

gpw_wse_replayfulldepth_wats_v1_7_6_20.mid_spread_index = {}

-- Size: Mid Spread Index
gpw_wse_replayfulldepth_wats_v1_7_6_20.mid_spread_index.size = 8

-- Parse: Mid Spread Index
gpw_wse_replayfulldepth_wats_v1_7_6_20.mid_spread_index.parse = TvbRange.le_int64

-- Display: Mid Spread Index
gpw_wse_replayfulldepth_wats_v1_7_6_20.mid_spread_index.display = function(value)
  return "Mid Spread Index: "..value
end

-- Translate: Mid Spread Index
gpw_wse_replayfulldepth_wats_v1_7_6_20.mid_spread_index.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Mid Spread Index
gpw_wse_replayfulldepth_wats_v1_7_6_20.mid_spread_index.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.mid_spread_index.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.mid_spread_index.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.mid_spread_index.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.mid_spread_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.mid_spread_index, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Min Price: Lowest price of the instrument on the current trading day

gpw_wse_replayfulldepth_wats_v1_7_6_20.min_price = {}

-- Size: Min Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.min_price.size = 8

-- Parse: Min Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.min_price.parse = TvbRange.le_int64

-- Display: Min Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.min_price.display = function(value)
  return "Min Price: "..value
end

-- Translate: Min Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.min_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Min Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.min_price.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.min_price.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.min_price.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.min_price.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.min_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.min_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mm Buy Quote Level: Id of an level on which mm quote rests (0 means no mm)

gpw_wse_replayfulldepth_wats_v1_7_6_20.mm_buy_quote_level = {}

-- Size: Mm Buy Quote Level
gpw_wse_replayfulldepth_wats_v1_7_6_20.mm_buy_quote_level.size = 1

-- Parse: Mm Buy Quote Level
gpw_wse_replayfulldepth_wats_v1_7_6_20.mm_buy_quote_level.parse = TvbRange.uint

-- Display: Mm Buy Quote Level
gpw_wse_replayfulldepth_wats_v1_7_6_20.mm_buy_quote_level.display = function(value)
  return "Mm Buy Quote Level: "..value
end

-- Dissect: Mm Buy Quote Level
gpw_wse_replayfulldepth_wats_v1_7_6_20.mm_buy_quote_level.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.mm_buy_quote_level.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.mm_buy_quote_level.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.mm_buy_quote_level.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.mm_buy_quote_level, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mm Quote: Market maker quote flag

gpw_wse_replayfulldepth_wats_v1_7_6_20.mm_quote = {}

-- Size: Mm Quote
gpw_wse_replayfulldepth_wats_v1_7_6_20.mm_quote.size = 1

-- Parse: Mm Quote
gpw_wse_replayfulldepth_wats_v1_7_6_20.mm_quote.parse = TvbRange.uint

-- Display: Mm Quote
gpw_wse_replayfulldepth_wats_v1_7_6_20.mm_quote.display = function(value)
  return "Mm Quote: "..value
end

-- Dissect: Mm Quote
gpw_wse_replayfulldepth_wats_v1_7_6_20.mm_quote.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.mm_quote.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.mm_quote.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.mm_quote.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.mm_quote, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mm Sell Quote Level: Id of an level on which mm quote rests (0 means no mm)

gpw_wse_replayfulldepth_wats_v1_7_6_20.mm_sell_quote_level = {}

-- Size: Mm Sell Quote Level
gpw_wse_replayfulldepth_wats_v1_7_6_20.mm_sell_quote_level.size = 1

-- Parse: Mm Sell Quote Level
gpw_wse_replayfulldepth_wats_v1_7_6_20.mm_sell_quote_level.parse = TvbRange.uint

-- Display: Mm Sell Quote Level
gpw_wse_replayfulldepth_wats_v1_7_6_20.mm_sell_quote_level.display = function(value)
  return "Mm Sell Quote Level: "..value
end

-- Dissect: Mm Sell Quote Level
gpw_wse_replayfulldepth_wats_v1_7_6_20.mm_sell_quote_level.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.mm_sell_quote_level.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.mm_sell_quote_level.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.mm_sell_quote_level.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.mm_sell_quote_level, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mmt Agency Cross Trade Indicator

gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_agency_cross_trade_indicator = {}

-- Size: Mmt Agency Cross Trade Indicator
gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_agency_cross_trade_indicator.size = 1

-- Parse: Mmt Agency Cross Trade Indicator
gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_agency_cross_trade_indicator.parse = TvbRange.uint

-- Display: Mmt Agency Cross Trade Indicator
gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_agency_cross_trade_indicator.labels = {
  [1] = "Mmt Agency Cross Trade Indicator: Agency Cross Trade (1)",
  [2] = "Mmt Agency Cross Trade Indicator: No Agency Cross Trade (2)",
}

gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_agency_cross_trade_indicator.display = function(value)
  return gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_agency_cross_trade_indicator.labels[value] or "Mmt Agency Cross Trade Indicator: Unknown("..value..")"
end

-- Dissect: Mmt Agency Cross Trade Indicator
gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_agency_cross_trade_indicator.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_agency_cross_trade_indicator.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_agency_cross_trade_indicator.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_agency_cross_trade_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.mmt_agency_cross_trade_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mmt Algorithmic Indicator

gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_algorithmic_indicator = {}

-- Size: Mmt Algorithmic Indicator
gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_algorithmic_indicator.size = 1

-- Parse: Mmt Algorithmic Indicator
gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_algorithmic_indicator.parse = TvbRange.uint

-- Display: Mmt Algorithmic Indicator
gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_algorithmic_indicator.labels = {
  [1] = "Mmt Algorithmic Indicator: Algorithmic Trade (1)",
  [2] = "Mmt Algorithmic Indicator: No Algorithmic Trade (2)",
}

gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_algorithmic_indicator.display = function(value)
  return gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_algorithmic_indicator.labels[value] or "Mmt Algorithmic Indicator: Unknown("..value..")"
end

-- Dissect: Mmt Algorithmic Indicator
gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_algorithmic_indicator.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_algorithmic_indicator.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_algorithmic_indicator.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_algorithmic_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.mmt_algorithmic_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mmt Benchmark Reference Price Indicator: MMT Benchmark / Reference Price Indicator

gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_benchmark_reference_price_indicator = {}

-- Size: Mmt Benchmark Reference Price Indicator
gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_benchmark_reference_price_indicator.size = 1

-- Parse: Mmt Benchmark Reference Price Indicator
gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_benchmark_reference_price_indicator.parse = TvbRange.uint

-- Display: Mmt Benchmark Reference Price Indicator
gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_benchmark_reference_price_indicator.labels = {
  [1] = "Mmt Benchmark Reference Price Indicator: Benchmark Trade (1)",
  [2] = "Mmt Benchmark Reference Price Indicator: Reference Price Trade (2)",
  [3] = "Mmt Benchmark Reference Price Indicator: No Benchmarkor Reference Price Trade (3)",
}

gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_benchmark_reference_price_indicator.display = function(value)
  return gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_benchmark_reference_price_indicator.labels[value] or "Mmt Benchmark Reference Price Indicator: Unknown("..value..")"
end

-- Dissect: Mmt Benchmark Reference Price Indicator
gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_benchmark_reference_price_indicator.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_benchmark_reference_price_indicator.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_benchmark_reference_price_indicator.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_benchmark_reference_price_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.mmt_benchmark_reference_price_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mmt Market Mechanism

gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_market_mechanism = {}

-- Size: Mmt Market Mechanism
gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_market_mechanism.size = 1

-- Parse: Mmt Market Mechanism
gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_market_mechanism.parse = TvbRange.uint

-- Display: Mmt Market Mechanism
gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_market_mechanism.labels = {
  [1] = "Mmt Market Mechanism: Central Limit Order Book (1)",
  [2] = "Mmt Market Mechanism: Quote Driven Market (2)",
  [3] = "Mmt Market Mechanism: Dark Order Book (3)",
  [4] = "Mmt Market Mechanism: Off Book (4)",
  [5] = "Mmt Market Mechanism: Periodic Auction (5)",
  [6] = "Mmt Market Mechanism: Request For Quotes (6)",
  [7] = "Mmt Market Mechanism: Other (7)",
}

gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_market_mechanism.display = function(value)
  return gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_market_mechanism.labels[value] or "Mmt Market Mechanism: Unknown("..value..")"
end

-- Dissect: Mmt Market Mechanism
gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_market_mechanism.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_market_mechanism.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_market_mechanism.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_market_mechanism.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.mmt_market_mechanism, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mmt Modification Indicator

gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_modification_indicator = {}

-- Size: Mmt Modification Indicator
gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_modification_indicator.size = 1

-- Parse: Mmt Modification Indicator
gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_modification_indicator.parse = TvbRange.uint

-- Display: Mmt Modification Indicator
gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_modification_indicator.labels = {
  [1] = "Mmt Modification Indicator: Trade Cancellation (1)",
  [2] = "Mmt Modification Indicator: Trade Amendment (2)",
  [3] = "Mmt Modification Indicator: New Trade (3)",
}

gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_modification_indicator.display = function(value)
  return gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_modification_indicator.labels[value] or "Mmt Modification Indicator: Unknown("..value..")"
end

-- Dissect: Mmt Modification Indicator
gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_modification_indicator.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_modification_indicator.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_modification_indicator.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_modification_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.mmt_modification_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mmt Negotiation Indicator

gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_negotiation_indicator = {}

-- Size: Mmt Negotiation Indicator
gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_negotiation_indicator.size = 1

-- Parse: Mmt Negotiation Indicator
gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_negotiation_indicator.parse = TvbRange.uint

-- Display: Mmt Negotiation Indicator
gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_negotiation_indicator.labels = {
  [1] = "Mmt Negotiation Indicator: Negotiated Trade (1)",
  [2] = "Mmt Negotiation Indicator: Negotiated Trade Liquid Financial Instruments (2)",
  [3] = "Mmt Negotiation Indicator: Negotiated Trade Illiquid Financial Instruments (3)",
  [4] = "Mmt Negotiation Indicator: Negotiated Trade Other (4)",
  [5] = "Mmt Negotiation Indicator: No Negotiated Trade (5)",
  [6] = "Mmt Negotiation Indicator: Pre Trade Transparency Waiver Illiquid Instrument (6)",
  [7] = "Mmt Negotiation Indicator: Pre Trade Transparency Waiver Standard Market Size (7)",
  [8] = "Mmt Negotiation Indicator: Pre Trade Transparency Waivers Ilqd And Size (8)",
}

gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_negotiation_indicator.display = function(value)
  return gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_negotiation_indicator.labels[value] or "Mmt Negotiation Indicator: Unknown("..value..")"
end

-- Dissect: Mmt Negotiation Indicator
gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_negotiation_indicator.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_negotiation_indicator.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_negotiation_indicator.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_negotiation_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.mmt_negotiation_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mmt Off Book Automated Indicator

gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_off_book_automated_indicator = {}

-- Size: Mmt Off Book Automated Indicator
gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_off_book_automated_indicator.size = 1

-- Parse: Mmt Off Book Automated Indicator
gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_off_book_automated_indicator.parse = TvbRange.uint

-- Display: Mmt Off Book Automated Indicator
gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_off_book_automated_indicator.labels = {
  [1] = "Mmt Off Book Automated Indicator: Unspecified Or Not Apply (1)",
  [2] = "Mmt Off Book Automated Indicator: Off Book Non Automated (2)",
  [3] = "Mmt Off Book Automated Indicator: Off Book Automated (3)",
}

gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_off_book_automated_indicator.display = function(value)
  return gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_off_book_automated_indicator.labels[value] or "Mmt Off Book Automated Indicator: Unknown("..value..")"
end

-- Dissect: Mmt Off Book Automated Indicator
gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_off_book_automated_indicator.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_off_book_automated_indicator.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_off_book_automated_indicator.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_off_book_automated_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.mmt_off_book_automated_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mmt Ordinary Trade Indicator

gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_ordinary_trade_indicator = {}

-- Size: Mmt Ordinary Trade Indicator
gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_ordinary_trade_indicator.size = 1

-- Parse: Mmt Ordinary Trade Indicator
gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_ordinary_trade_indicator.parse = TvbRange.uint

-- Display: Mmt Ordinary Trade Indicator
gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_ordinary_trade_indicator.labels = {
  [1] = "Mmt Ordinary Trade Indicator: Plain Vanilla Trade (1)",
  [2] = "Mmt Ordinary Trade Indicator: Non Price Forming Trade (2)",
  [3] = "Mmt Ordinary Trade Indicator: Trade Not Contributing To Price Discovery (3)",
  [4] = "Mmt Ordinary Trade Indicator: Price Pending (4)",
}

gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_ordinary_trade_indicator.display = function(value)
  return gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_ordinary_trade_indicator.labels[value] or "Mmt Ordinary Trade Indicator: Unknown("..value..")"
end

-- Dissect: Mmt Ordinary Trade Indicator
gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_ordinary_trade_indicator.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_ordinary_trade_indicator.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_ordinary_trade_indicator.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_ordinary_trade_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.mmt_ordinary_trade_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mmt Post Trade Deferral Reason: MMT Post-Trade Deferral Reason

gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_post_trade_deferral_reason = {}

-- Size: Mmt Post Trade Deferral Reason
gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_post_trade_deferral_reason.size = 1

-- Parse: Mmt Post Trade Deferral Reason
gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_post_trade_deferral_reason.parse = TvbRange.uint

-- Display: Mmt Post Trade Deferral Reason
gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_post_trade_deferral_reason.labels = {
  [1] = "Mmt Post Trade Deferral Reason: Immediate Publication (1)",
  [2] = "Mmt Post Trade Deferral Reason: Non Immediate Publication (2)",
  [3] = "Mmt Post Trade Deferral Reason: Non Immediate Publication Large In Scale (3)",
  [4] = "Mmt Post Trade Deferral Reason: Non Immediate Publication Illiquid Instrument (4)",
  [5] = "Mmt Post Trade Deferral Reason: Non Immediate Publication Size Specific (5)",
  [6] = "Mmt Post Trade Deferral Reason: Non Immediate Publication Ilqd And Size (6)",
  [7] = "Mmt Post Trade Deferral Reason: Non Immediate Publication Ilqd And Lrgs (7)",
}

gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_post_trade_deferral_reason.display = function(value)
  return gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_post_trade_deferral_reason.labels[value] or "Mmt Post Trade Deferral Reason: Unknown("..value..")"
end

-- Dissect: Mmt Post Trade Deferral Reason
gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_post_trade_deferral_reason.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_post_trade_deferral_reason.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_post_trade_deferral_reason.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_post_trade_deferral_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.mmt_post_trade_deferral_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mmt Post Trade Deferral Type: MMT Post-Trade Deferral Type

gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_post_trade_deferral_type = {}

-- Size: Mmt Post Trade Deferral Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_post_trade_deferral_type.size = 1

-- Parse: Mmt Post Trade Deferral Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_post_trade_deferral_type.parse = TvbRange.uint

-- Display: Mmt Post Trade Deferral Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_post_trade_deferral_type.labels = {
  [1] = "Mmt Post Trade Deferral Type: Limited Details Trade (1)",
  [2] = "Mmt Post Trade Deferral Type: Daily Aggregated Trade (2)",
  [3] = "Mmt Post Trade Deferral Type: Volume Omission Trade (3)",
  [4] = "Mmt Post Trade Deferral Type: Four Weeks Aggregation Trade (4)",
  [5] = "Mmt Post Trade Deferral Type: Indefinite Aggregation Trade (5)",
  [6] = "Mmt Post Trade Deferral Type: Volume Omission Trade Aggregated (6)",
  [7] = "Mmt Post Trade Deferral Type: Not Applicable (7)",
}

gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_post_trade_deferral_type.display = function(value)
  return gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_post_trade_deferral_type.labels[value] or "Mmt Post Trade Deferral Type: Unknown("..value..")"
end

-- Dissect: Mmt Post Trade Deferral Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_post_trade_deferral_type.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_post_trade_deferral_type.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_post_trade_deferral_type.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_post_trade_deferral_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.mmt_post_trade_deferral_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mmt Special Dividend Indicator

gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_special_dividend_indicator = {}

-- Size: Mmt Special Dividend Indicator
gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_special_dividend_indicator.size = 1

-- Parse: Mmt Special Dividend Indicator
gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_special_dividend_indicator.parse = TvbRange.uint

-- Display: Mmt Special Dividend Indicator
gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_special_dividend_indicator.labels = {
  [1] = "Mmt Special Dividend Indicator: Special Dividend Trade (1)",
  [2] = "Mmt Special Dividend Indicator: No Special Dividend Trade (2)",
}

gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_special_dividend_indicator.display = function(value)
  return gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_special_dividend_indicator.labels[value] or "Mmt Special Dividend Indicator: Unknown("..value..")"
end

-- Dissect: Mmt Special Dividend Indicator
gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_special_dividend_indicator.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_special_dividend_indicator.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_special_dividend_indicator.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_special_dividend_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.mmt_special_dividend_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mmt Trading Mode

gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_trading_mode = {}

-- Size: Mmt Trading Mode
gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_trading_mode.size = 1

-- Parse: Mmt Trading Mode
gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_trading_mode.parse = TvbRange.uint

-- Display: Mmt Trading Mode
gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_trading_mode.labels = {
  [1] = "Mmt Trading Mode: Undefined Auction (1)",
  [2] = "Mmt Trading Mode: Scheduled Opening Auction (2)",
  [3] = "Mmt Trading Mode: Scheduled Closing Auction (3)",
  [4] = "Mmt Trading Mode: Scheduled Intraday Auction (4)",
  [5] = "Mmt Trading Mode: Unscheduled Auction (5)",
  [6] = "Mmt Trading Mode: Continuous Trading (6)",
  [7] = "Mmt Trading Mode: At Market Close Trading (7)",
  [8] = "Mmt Trading Mode: Out Of Main Session Trading (8)",
  [9] = "Mmt Trading Mode: Trade Reporting On Exchange (9)",
  [10] = "Mmt Trading Mode: Trade Reporting Off Exchange (10)",
  [11] = "Mmt Trading Mode: Trade Reporting Systematic Internaliser (11)",
}

gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_trading_mode.display = function(value)
  return gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_trading_mode.labels[value] or "Mmt Trading Mode: Unknown("..value..")"
end

-- Dissect: Mmt Trading Mode
gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_trading_mode.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_trading_mode.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_trading_mode.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_trading_mode.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.mmt_trading_mode, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mmt Transaction Category

gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_transaction_category = {}

-- Size: Mmt Transaction Category
gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_transaction_category.size = 1

-- Parse: Mmt Transaction Category
gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_transaction_category.parse = TvbRange.uint

-- Display: Mmt Transaction Category
gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_transaction_category.labels = {
  [1] = "Mmt Transaction Category: Dark Trade (1)",
  [2] = "Mmt Transaction Category: Trade Price Improvement (2)",
  [3] = "Mmt Transaction Category: Package Trade (3)",
  [4] = "Mmt Transaction Category: Exchange For Physicals Trade (4)",
  [5] = "Mmt Transaction Category: None (5)",
}

gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_transaction_category.display = function(value)
  return gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_transaction_category.labels[value] or "Mmt Transaction Category: Unknown("..value..")"
end

-- Dissect: Mmt Transaction Category
gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_transaction_category.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_transaction_category.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_transaction_category.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_transaction_category.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.mmt_transaction_category, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Multiplier: Product value multiplier

gpw_wse_replayfulldepth_wats_v1_7_6_20.multiplier = {}

-- Size: Multiplier
gpw_wse_replayfulldepth_wats_v1_7_6_20.multiplier.size = 8

-- Parse: Multiplier
gpw_wse_replayfulldepth_wats_v1_7_6_20.multiplier.parse = TvbRange.le_int64

-- Display: Multiplier
gpw_wse_replayfulldepth_wats_v1_7_6_20.multiplier.display = function(value)
  return "Multiplier: "..value
end

-- Translate: Multiplier
gpw_wse_replayfulldepth_wats_v1_7_6_20.multiplier.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Multiplier
gpw_wse_replayfulldepth_wats_v1_7_6_20.multiplier.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.multiplier.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.multiplier.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.multiplier.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.multiplier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.multiplier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Name: Market structure name assigned by market operator

gpw_wse_replayfulldepth_wats_v1_7_6_20.name = {}

-- Size: Name
gpw_wse_replayfulldepth_wats_v1_7_6_20.name.size = 50

-- Parse: Name
gpw_wse_replayfulldepth_wats_v1_7_6_20.name.parse = TvbRange.string

-- Display: Name
gpw_wse_replayfulldepth_wats_v1_7_6_20.name.display = function(value)
  return "Name: "..value
end

-- Dissect: Name
gpw_wse_replayfulldepth_wats_v1_7_6_20.name.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.name.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.name.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.name, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- News Id: News id - The news id serves as a unique reference for tracking purposes within the WATS
-- system

gpw_wse_replayfulldepth_wats_v1_7_6_20.news_id = {}

-- Size: News Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.news_id.size = 4

-- Parse: News Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.news_id.parse = TvbRange.le_uint

-- Display: News Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.news_id.display = function(value)
  return "News Id: "..value
end

-- Dissect: News Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.news_id.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.news_id.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.news_id.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.news_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.news_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- No Trades: Total number of transactions

gpw_wse_replayfulldepth_wats_v1_7_6_20.no_trades = {}

-- Size: No Trades
gpw_wse_replayfulldepth_wats_v1_7_6_20.no_trades.size = 8

-- Parse: No Trades
gpw_wse_replayfulldepth_wats_v1_7_6_20.no_trades.parse = TvbRange.le_uint64

-- Display: No Trades
gpw_wse_replayfulldepth_wats_v1_7_6_20.no_trades.display = function(value)
  return "No Trades: "..value
end

-- Dissect: No Trades
gpw_wse_replayfulldepth_wats_v1_7_6_20.no_trades.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.no_trades.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.no_trades.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.no_trades.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.no_trades, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nominal Currency

gpw_wse_replayfulldepth_wats_v1_7_6_20.nominal_currency = {}

-- Size: Nominal Currency
gpw_wse_replayfulldepth_wats_v1_7_6_20.nominal_currency.size = 2

-- Parse: Nominal Currency
gpw_wse_replayfulldepth_wats_v1_7_6_20.nominal_currency.parse = TvbRange.le_uint

-- Display: Nominal Currency
gpw_wse_replayfulldepth_wats_v1_7_6_20.nominal_currency.labels = {
  [8] = "Nominal Currency: All (8)",
  [12] = "Nominal Currency: Dzd (12)",
  [32] = "Nominal Currency: Ars (32)",
  [36] = "Nominal Currency: Aud (36)",
  [44] = "Nominal Currency: Bsd (44)",
  [48] = "Nominal Currency: Bhd (48)",
  [50] = "Nominal Currency: Bdt (50)",
  [51] = "Nominal Currency: Amd (51)",
  [52] = "Nominal Currency: Bbd (52)",
  [60] = "Nominal Currency: Bmd (60)",
  [64] = "Nominal Currency: Btn (64)",
  [68] = "Nominal Currency: Bob (68)",
  [72] = "Nominal Currency: Bwp (72)",
  [84] = "Nominal Currency: Bzd (84)",
  [90] = "Nominal Currency: Sbd (90)",
  [96] = "Nominal Currency: Bnd (96)",
  [104] = "Nominal Currency: Mmk (104)",
  [108] = "Nominal Currency: Bif (108)",
  [116] = "Nominal Currency: Khr (116)",
  [124] = "Nominal Currency: Cad (124)",
  [132] = "Nominal Currency: Cve (132)",
  [136] = "Nominal Currency: Kyd (136)",
  [144] = "Nominal Currency: Lkr (144)",
  [152] = "Nominal Currency: Clp (152)",
  [156] = "Nominal Currency: Cny (156)",
  [170] = "Nominal Currency: Cop (170)",
  [174] = "Nominal Currency: Kmf (174)",
  [188] = "Nominal Currency: Crc (188)",
  [191] = "Nominal Currency: Hrk (191)",
  [192] = "Nominal Currency: Cup (192)",
  [203] = "Nominal Currency: Czk (203)",
  [208] = "Nominal Currency: Dkk (208)",
  [214] = "Nominal Currency: Dop (214)",
  [222] = "Nominal Currency: Svc (222)",
  [230] = "Nominal Currency: Etb (230)",
  [232] = "Nominal Currency: Ern (232)",
  [238] = "Nominal Currency: Fkp (238)",
  [242] = "Nominal Currency: Fjd (242)",
  [262] = "Nominal Currency: Djf (262)",
  [270] = "Nominal Currency: Gmd (270)",
  [292] = "Nominal Currency: Gip (292)",
  [320] = "Nominal Currency: Gtq (320)",
  [324] = "Nominal Currency: Gnf (324)",
  [328] = "Nominal Currency: Gyd (328)",
  [332] = "Nominal Currency: Htg (332)",
  [340] = "Nominal Currency: Hnl (340)",
  [344] = "Nominal Currency: Hkd (344)",
  [348] = "Nominal Currency: Huf (348)",
  [352] = "Nominal Currency: Isk (352)",
  [356] = "Nominal Currency: Inr (356)",
  [360] = "Nominal Currency: Idr (360)",
  [364] = "Nominal Currency: Irr (364)",
  [368] = "Nominal Currency: Iqd (368)",
  [376] = "Nominal Currency: Ils (376)",
  [388] = "Nominal Currency: Jmd (388)",
  [392] = "Nominal Currency: Jpy (392)",
  [398] = "Nominal Currency: Kzt (398)",
  [400] = "Nominal Currency: Jod (400)",
  [404] = "Nominal Currency: Kes (404)",
  [408] = "Nominal Currency: Kpw (408)",
  [410] = "Nominal Currency: Krw (410)",
  [414] = "Nominal Currency: Kwd (414)",
  [417] = "Nominal Currency: Kgs (417)",
  [418] = "Nominal Currency: Lak (418)",
  [422] = "Nominal Currency: Lbp (422)",
  [426] = "Nominal Currency: Lsl (426)",
  [430] = "Nominal Currency: Lrd (430)",
  [434] = "Nominal Currency: Lyd (434)",
  [446] = "Nominal Currency: Mop (446)",
  [454] = "Nominal Currency: Mwk (454)",
  [458] = "Nominal Currency: Myr (458)",
  [462] = "Nominal Currency: Mvr (462)",
  [480] = "Nominal Currency: Mur (480)",
  [484] = "Nominal Currency: Mxn (484)",
  [496] = "Nominal Currency: Mnt (496)",
  [498] = "Nominal Currency: Mdl (498)",
  [504] = "Nominal Currency: Mad (504)",
  [512] = "Nominal Currency: Omr (512)",
  [516] = "Nominal Currency: Nad (516)",
  [524] = "Nominal Currency: Npr (524)",
  [532] = "Nominal Currency: Ang (532)",
  [533] = "Nominal Currency: Awg (533)",
  [548] = "Nominal Currency: Vuv (548)",
  [554] = "Nominal Currency: Nzd (554)",
  [558] = "Nominal Currency: Nio (558)",
  [566] = "Nominal Currency: Ngn (566)",
  [578] = "Nominal Currency: Nok (578)",
  [586] = "Nominal Currency: Pkr (586)",
  [590] = "Nominal Currency: Pab (590)",
  [598] = "Nominal Currency: Pgk (598)",
  [600] = "Nominal Currency: Pyg (600)",
  [604] = "Nominal Currency: Pen (604)",
  [608] = "Nominal Currency: Php (608)",
  [634] = "Nominal Currency: Qar (634)",
  [643] = "Nominal Currency: Rub (643)",
  [646] = "Nominal Currency: Rwf (646)",
  [654] = "Nominal Currency: Shp (654)",
  [682] = "Nominal Currency: Sar (682)",
  [690] = "Nominal Currency: Scr (690)",
  [702] = "Nominal Currency: Sgd (702)",
  [704] = "Nominal Currency: Vnd (704)",
  [706] = "Nominal Currency: Sos (706)",
  [710] = "Nominal Currency: Zar (710)",
  [728] = "Nominal Currency: Ssp (728)",
  [748] = "Nominal Currency: Szl (748)",
  [752] = "Nominal Currency: Sek (752)",
  [756] = "Nominal Currency: Chf (756)",
  [760] = "Nominal Currency: Syp (760)",
  [764] = "Nominal Currency: Thb (764)",
  [776] = "Nominal Currency: Top (776)",
  [780] = "Nominal Currency: Ttd (780)",
  [784] = "Nominal Currency: Aed (784)",
  [788] = "Nominal Currency: Tnd (788)",
  [800] = "Nominal Currency: Ugx (800)",
  [807] = "Nominal Currency: Mkd (807)",
  [818] = "Nominal Currency: Egp (818)",
  [826] = "Nominal Currency: Gbp (826)",
  [834] = "Nominal Currency: Tzs (834)",
  [840] = "Nominal Currency: Usd (840)",
  [858] = "Nominal Currency: Uyu (858)",
  [860] = "Nominal Currency: Uzs (860)",
  [882] = "Nominal Currency: Wst (882)",
  [886] = "Nominal Currency: Yer (886)",
  [901] = "Nominal Currency: Twd (901)",
  [925] = "Nominal Currency: Sle (925)",
  [926] = "Nominal Currency: Ved (926)",
  [927] = "Nominal Currency: Uyw (927)",
  [928] = "Nominal Currency: Ves (928)",
  [929] = "Nominal Currency: Mru (929)",
  [930] = "Nominal Currency: Stn (930)",
  [931] = "Nominal Currency: Cuc (931)",
  [932] = "Nominal Currency: Zwl (932)",
  [933] = "Nominal Currency: Byn (933)",
  [934] = "Nominal Currency: Tmt (934)",
  [936] = "Nominal Currency: Ghs (936)",
  [938] = "Nominal Currency: Sdg (938)",
  [940] = "Nominal Currency: Uyi (940)",
  [941] = "Nominal Currency: Rsd (941)",
  [943] = "Nominal Currency: Mzn (943)",
  [944] = "Nominal Currency: Azn (944)",
  [946] = "Nominal Currency: Ron (946)",
  [947] = "Nominal Currency: Che (947)",
  [948] = "Nominal Currency: Chw (948)",
  [949] = "Nominal Currency: Try (949)",
  [950] = "Nominal Currency: Xaf (950)",
  [951] = "Nominal Currency: Xcd (951)",
  [952] = "Nominal Currency: Xof (952)",
  [953] = "Nominal Currency: Xpf (953)",
  [955] = "Nominal Currency: Xba (955)",
  [956] = "Nominal Currency: Xbb (956)",
  [957] = "Nominal Currency: Xbc (957)",
  [958] = "Nominal Currency: Xbd (958)",
  [959] = "Nominal Currency: Xau (959)",
  [960] = "Nominal Currency: Xdr (960)",
  [961] = "Nominal Currency: Xag (961)",
  [962] = "Nominal Currency: Xpt (962)",
  [963] = "Nominal Currency: Xts (963)",
  [964] = "Nominal Currency: Xpd (964)",
  [965] = "Nominal Currency: Xua (965)",
  [967] = "Nominal Currency: Zmw (967)",
  [968] = "Nominal Currency: Srd (968)",
  [969] = "Nominal Currency: Mga (969)",
  [970] = "Nominal Currency: Cou (970)",
  [971] = "Nominal Currency: Afn (971)",
  [972] = "Nominal Currency: Tjs (972)",
  [973] = "Nominal Currency: Aoa (973)",
  [975] = "Nominal Currency: Bgn (975)",
  [976] = "Nominal Currency: Cdf (976)",
  [977] = "Nominal Currency: Bam (977)",
  [978] = "Nominal Currency: Eur (978)",
  [979] = "Nominal Currency: Mxv (979)",
  [980] = "Nominal Currency: Uah (980)",
  [981] = "Nominal Currency: Gel (981)",
  [984] = "Nominal Currency: Bov (984)",
  [985] = "Nominal Currency: Pln (985)",
  [986] = "Nominal Currency: Brl (986)",
  [990] = "Nominal Currency: Clf (990)",
  [994] = "Nominal Currency: Xsu (994)",
  [997] = "Nominal Currency: Usn (997)",
  [999] = "Nominal Currency: Xxx (999)",
}

gpw_wse_replayfulldepth_wats_v1_7_6_20.nominal_currency.display = function(value)
  return gpw_wse_replayfulldepth_wats_v1_7_6_20.nominal_currency.labels[value] or "Nominal Currency: Unknown("..value..")"
end

-- Dissect: Nominal Currency
gpw_wse_replayfulldepth_wats_v1_7_6_20.nominal_currency.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.nominal_currency.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.nominal_currency.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.nominal_currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.nominal_currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nominal Value: Nominal value of the financial instrument

gpw_wse_replayfulldepth_wats_v1_7_6_20.nominal_value = {}

-- Size: Nominal Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.nominal_value.size = 8

-- Parse: Nominal Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.nominal_value.parse = TvbRange.le_int64

-- Display: Nominal Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.nominal_value.display = function(value)
  return "Nominal Value: "..value
end

-- Translate: Nominal Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.nominal_value.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Nominal Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.nominal_value.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.nominal_value.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.nominal_value.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.nominal_value.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.nominal_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.nominal_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nominal Value Type: Type of the product's nominal value (no nominal, constant or unknown)

gpw_wse_replayfulldepth_wats_v1_7_6_20.nominal_value_type = {}

-- Size: Nominal Value Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.nominal_value_type.size = 1

-- Parse: Nominal Value Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.nominal_value_type.parse = TvbRange.uint

-- Display: Nominal Value Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.nominal_value_type.labels = {
  [1] = "Nominal Value Type: Not Applicable (1)",
  [2] = "Nominal Value Type: Constant (2)",
}

gpw_wse_replayfulldepth_wats_v1_7_6_20.nominal_value_type.display = function(value)
  return gpw_wse_replayfulldepth_wats_v1_7_6_20.nominal_value_type.labels[value] or "Nominal Value Type: Unknown("..value..")"
end

-- Dissect: Nominal Value Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.nominal_value_type.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.nominal_value_type.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.nominal_value_type.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.nominal_value_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.nominal_value_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Num Of Active Instruments: Number of instruments – participants of the index, for which the
-- quotation was set during the session

gpw_wse_replayfulldepth_wats_v1_7_6_20.num_of_active_instruments = {}

-- Size: Num Of Active Instruments
gpw_wse_replayfulldepth_wats_v1_7_6_20.num_of_active_instruments.size = 2

-- Parse: Num Of Active Instruments
gpw_wse_replayfulldepth_wats_v1_7_6_20.num_of_active_instruments.parse = TvbRange.le_uint

-- Display: Num Of Active Instruments
gpw_wse_replayfulldepth_wats_v1_7_6_20.num_of_active_instruments.display = function(value)
  return "Num Of Active Instruments: "..value
end

-- Dissect: Num Of Active Instruments
gpw_wse_replayfulldepth_wats_v1_7_6_20.num_of_active_instruments.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.num_of_active_instruments.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.num_of_active_instruments.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.num_of_active_instruments.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.num_of_active_instruments, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Num Of Components: Total number of instruments in the portfolio

gpw_wse_replayfulldepth_wats_v1_7_6_20.num_of_components = {}

-- Size: Num Of Components
gpw_wse_replayfulldepth_wats_v1_7_6_20.num_of_components.size = 2

-- Parse: Num Of Components
gpw_wse_replayfulldepth_wats_v1_7_6_20.num_of_components.parse = TvbRange.le_uint

-- Display: Num Of Components
gpw_wse_replayfulldepth_wats_v1_7_6_20.num_of_components.display = function(value)
  return "Num Of Components: "..value
end

-- Dissect: Num Of Components
gpw_wse_replayfulldepth_wats_v1_7_6_20.num_of_components.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.num_of_components.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.num_of_components.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.num_of_components.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.num_of_components, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Dividends: Number of dividends included in the index calculation

gpw_wse_replayfulldepth_wats_v1_7_6_20.number_of_dividends = {}

-- Size: Number Of Dividends
gpw_wse_replayfulldepth_wats_v1_7_6_20.number_of_dividends.size = 2

-- Parse: Number Of Dividends
gpw_wse_replayfulldepth_wats_v1_7_6_20.number_of_dividends.parse = TvbRange.le_uint

-- Display: Number Of Dividends
gpw_wse_replayfulldepth_wats_v1_7_6_20.number_of_dividends.display = function(value)
  return "Number Of Dividends: "..value
end

-- Dissect: Number Of Dividends
gpw_wse_replayfulldepth_wats_v1_7_6_20.number_of_dividends.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.number_of_dividends.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.number_of_dividends.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.number_of_dividends.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.number_of_dividends, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Open Positions: Number of open positions

gpw_wse_replayfulldepth_wats_v1_7_6_20.open_positions = {}

-- Size: Open Positions
gpw_wse_replayfulldepth_wats_v1_7_6_20.open_positions.size = 4

-- Parse: Open Positions
gpw_wse_replayfulldepth_wats_v1_7_6_20.open_positions.parse = TvbRange.le_uint

-- Display: Open Positions
gpw_wse_replayfulldepth_wats_v1_7_6_20.open_positions.display = function(value)
  return "Open Positions: "..value
end

-- Dissect: Open Positions
gpw_wse_replayfulldepth_wats_v1_7_6_20.open_positions.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.open_positions.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.open_positions.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.open_positions.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.open_positions, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Opening Index Value

gpw_wse_replayfulldepth_wats_v1_7_6_20.opening_index_value = {}

-- Size: Opening Index Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.opening_index_value.size = 8

-- Parse: Opening Index Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.opening_index_value.parse = TvbRange.le_int64

-- Display: Opening Index Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.opening_index_value.display = function(value)
  return "Opening Index Value: "..value
end

-- Translate: Opening Index Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.opening_index_value.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Opening Index Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.opening_index_value.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.opening_index_value.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.opening_index_value.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.opening_index_value.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.opening_index_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.opening_index_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Opening Price: The price of the first trade on the current trading day

gpw_wse_replayfulldepth_wats_v1_7_6_20.opening_price = {}

-- Size: Opening Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.opening_price.size = 8

-- Parse: Opening Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.opening_price.parse = TvbRange.le_int64

-- Display: Opening Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.opening_price.display = function(value)
  return "Opening Price: "..value
end

-- Translate: Opening Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.opening_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Opening Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.opening_price.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.opening_price.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.opening_price.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.opening_price.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.opening_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.opening_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Option Type: Identifier of option type

gpw_wse_replayfulldepth_wats_v1_7_6_20.option_type = {}

-- Size: Option Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.option_type.size = 1

-- Parse: Option Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.option_type.parse = TvbRange.uint

-- Display: Option Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.option_type.labels = {
  [1] = "Option Type: Not Applicable (1)",
  [2] = "Option Type: Call (2)",
  [3] = "Option Type: Put (3)",
}

gpw_wse_replayfulldepth_wats_v1_7_6_20.option_type.display = function(value)
  return gpw_wse_replayfulldepth_wats_v1_7_6_20.option_type.labels[value] or "Option Type: Unknown("..value..")"
end

-- Dissect: Option Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.option_type.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.option_type.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.option_type.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.option_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.option_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Options Strike Price: Option product strike price

gpw_wse_replayfulldepth_wats_v1_7_6_20.options_strike_price = {}

-- Size: Options Strike Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.options_strike_price.size = 8

-- Parse: Options Strike Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.options_strike_price.parse = TvbRange.le_int64

-- Display: Options Strike Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.options_strike_price.display = function(value)
  return "Options Strike Price: "..value
end

-- Translate: Options Strike Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.options_strike_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Options Strike Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.options_strike_price.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.options_strike_price.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.options_strike_price.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.options_strike_price.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.options_strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.options_strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Book Event Type: Type/Kind of book event

gpw_wse_replayfulldepth_wats_v1_7_6_20.order_book_event_type = {}

-- Size: Order Book Event Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.order_book_event_type.size = 1

-- Parse: Order Book Event Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.order_book_event_type.parse = TvbRange.uint

-- Display: Order Book Event Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.order_book_event_type.labels = {
  [1] = "Order Book Event Type: Clear (1)",
  [2] = "Order Book Event Type: Resend Start (2)",
  [3] = "Order Book Event Type: Resend End (3)",
}

gpw_wse_replayfulldepth_wats_v1_7_6_20.order_book_event_type.display = function(value)
  return gpw_wse_replayfulldepth_wats_v1_7_6_20.order_book_event_type.labels[value] or "Order Book Event Type: Unknown("..value..")"
end

-- Dissect: Order Book Event Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.order_book_event_type.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.order_book_event_type.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.order_book_event_type.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.order_book_event_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.order_book_event_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Count: Number of open orders at BBO level 1

gpw_wse_replayfulldepth_wats_v1_7_6_20.order_count = {}

-- Size: Order Count
gpw_wse_replayfulldepth_wats_v1_7_6_20.order_count.size = 2

-- Parse: Order Count
gpw_wse_replayfulldepth_wats_v1_7_6_20.order_count.parse = TvbRange.le_uint

-- Display: Order Count
gpw_wse_replayfulldepth_wats_v1_7_6_20.order_count.display = function(value)
  return "Order Count: "..value
end

-- Dissect: Order Count
gpw_wse_replayfulldepth_wats_v1_7_6_20.order_count.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.order_count.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.order_count.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.order_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.order_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Dynamic Collar Table Id: Collar table ID

gpw_wse_replayfulldepth_wats_v1_7_6_20.order_dynamic_collar_table_id = {}

-- Size: Order Dynamic Collar Table Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.order_dynamic_collar_table_id.size = 4

-- Parse: Order Dynamic Collar Table Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.order_dynamic_collar_table_id.parse = TvbRange.le_uint

-- Display: Order Dynamic Collar Table Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.order_dynamic_collar_table_id.display = function(value)
  return "Order Dynamic Collar Table Id: "..value
end

-- Dissect: Order Dynamic Collar Table Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.order_dynamic_collar_table_id.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.order_dynamic_collar_table_id.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.order_dynamic_collar_table_id.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.order_dynamic_collar_table_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.order_dynamic_collar_table_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Static Collar Table Id: Collar table ID

gpw_wse_replayfulldepth_wats_v1_7_6_20.order_static_collar_table_id = {}

-- Size: Order Static Collar Table Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.order_static_collar_table_id.size = 4

-- Parse: Order Static Collar Table Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.order_static_collar_table_id.parse = TvbRange.le_uint

-- Display: Order Static Collar Table Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.order_static_collar_table_id.display = function(value)
  return "Order Static Collar Table Id: "..value
end

-- Dissect: Order Static Collar Table Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.order_static_collar_table_id.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.order_static_collar_table_id.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.order_static_collar_table_id.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.order_static_collar_table_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.order_static_collar_table_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Parent Id: ID of the market structure's parent market structure if the market structure is a
-- sub-structure

gpw_wse_replayfulldepth_wats_v1_7_6_20.parent_id = {}

-- Size: Parent Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.parent_id.size = 4

-- Parse: Parent Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.parent_id.parse = TvbRange.le_uint

-- Display: Parent Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.parent_id.display = function(value)
  return "Parent Id: "..value
end

-- Dissect: Parent Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.parent_id.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.parent_id.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.parent_id.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.parent_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.parent_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Pct Change: Percentage change

gpw_wse_replayfulldepth_wats_v1_7_6_20.pct_change = {}

-- Size: Pct Change
gpw_wse_replayfulldepth_wats_v1_7_6_20.pct_change.size = 8

-- Parse: Pct Change
gpw_wse_replayfulldepth_wats_v1_7_6_20.pct_change.parse = TvbRange.le_int64

-- Display: Pct Change
gpw_wse_replayfulldepth_wats_v1_7_6_20.pct_change.display = function(value)
  return "Pct Change: "..value
end

-- Translate: Pct Change
gpw_wse_replayfulldepth_wats_v1_7_6_20.pct_change.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Pct Change
gpw_wse_replayfulldepth_wats_v1_7_6_20.pct_change.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.pct_change.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.pct_change.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.pct_change.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.pct_change.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.pct_change, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Pct Change Index Val Prev Session: Percentage change of the index value in relation to the value
-- of the closing index from the previous session

gpw_wse_replayfulldepth_wats_v1_7_6_20.pct_change_index_val_prev_session = {}

-- Size: Pct Change Index Val Prev Session
gpw_wse_replayfulldepth_wats_v1_7_6_20.pct_change_index_val_prev_session.size = 8

-- Parse: Pct Change Index Val Prev Session
gpw_wse_replayfulldepth_wats_v1_7_6_20.pct_change_index_val_prev_session.parse = TvbRange.le_int64

-- Display: Pct Change Index Val Prev Session
gpw_wse_replayfulldepth_wats_v1_7_6_20.pct_change_index_val_prev_session.display = function(value)
  return "Pct Change Index Val Prev Session: "..value
end

-- Translate: Pct Change Index Val Prev Session
gpw_wse_replayfulldepth_wats_v1_7_6_20.pct_change_index_val_prev_session.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Pct Change Index Val Prev Session
gpw_wse_replayfulldepth_wats_v1_7_6_20.pct_change_index_val_prev_session.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.pct_change_index_val_prev_session.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.pct_change_index_val_prev_session.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.pct_change_index_val_prev_session.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.pct_change_index_val_prev_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.pct_change_index_val_prev_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Pct Change Index Val Prev Year: Percentage change of the index value in relation to its value at
-- the end of the previous year

gpw_wse_replayfulldepth_wats_v1_7_6_20.pct_change_index_val_prev_year = {}

-- Size: Pct Change Index Val Prev Year
gpw_wse_replayfulldepth_wats_v1_7_6_20.pct_change_index_val_prev_year.size = 8

-- Parse: Pct Change Index Val Prev Year
gpw_wse_replayfulldepth_wats_v1_7_6_20.pct_change_index_val_prev_year.parse = TvbRange.le_int64

-- Display: Pct Change Index Val Prev Year
gpw_wse_replayfulldepth_wats_v1_7_6_20.pct_change_index_val_prev_year.display = function(value)
  return "Pct Change Index Val Prev Year: "..value
end

-- Translate: Pct Change Index Val Prev Year
gpw_wse_replayfulldepth_wats_v1_7_6_20.pct_change_index_val_prev_year.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Pct Change Index Val Prev Year
gpw_wse_replayfulldepth_wats_v1_7_6_20.pct_change_index_val_prev_year.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.pct_change_index_val_prev_year.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.pct_change_index_val_prev_year.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.pct_change_index_val_prev_year.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.pct_change_index_val_prev_year.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.pct_change_index_val_prev_year, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Pos Type: Type of quantity returned

gpw_wse_replayfulldepth_wats_v1_7_6_20.pos_type = {}

-- Size: Pos Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.pos_type.size = 1

-- Parse: Pos Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.pos_type.parse = TvbRange.uint

-- Display: Pos Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.pos_type.labels = {
  [1] = "Pos Type: Sod (1)",
  [2] = "Pos Type: Itd (2)",
  [3] = "Pos Type: Fin (3)",
}

gpw_wse_replayfulldepth_wats_v1_7_6_20.pos_type.display = function(value)
  return gpw_wse_replayfulldepth_wats_v1_7_6_20.pos_type.labels[value] or "Pos Type: Unknown("..value..")"
end

-- Dissect: Pos Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.pos_type.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.pos_type.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.pos_type.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.pos_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.pos_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Pre Trade Check Max Price: Maximum order price for pre-trade check

gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_max_price = {}

-- Size: Pre Trade Check Max Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_max_price.size = 8

-- Parse: Pre Trade Check Max Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_max_price.parse = TvbRange.le_int64

-- Display: Pre Trade Check Max Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_max_price.display = function(value)
  return "Pre Trade Check Max Price: "..value
end

-- Translate: Pre Trade Check Max Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_max_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Pre Trade Check Max Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_max_price.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_max_price.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_max_price.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_max_price.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_max_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.pre_trade_check_max_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Pre Trade Check Max Quantity: Maximum volume for pre-trade check

gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_max_quantity = {}

-- Size: Pre Trade Check Max Quantity
gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_max_quantity.size = 8

-- Parse: Pre Trade Check Max Quantity
gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_max_quantity.parse = TvbRange.le_uint64

-- Display: Pre Trade Check Max Quantity
gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_max_quantity.display = function(value)
  return "Pre Trade Check Max Quantity: "..value
end

-- Dissect: Pre Trade Check Max Quantity
gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_max_quantity.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_max_quantity.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_max_quantity.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_max_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.pre_trade_check_max_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Pre Trade Check Max Value: Maximum value for pre-trade check

gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_max_value = {}

-- Size: Pre Trade Check Max Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_max_value.size = 8

-- Parse: Pre Trade Check Max Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_max_value.parse = TvbRange.le_int64

-- Display: Pre Trade Check Max Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_max_value.display = function(value)
  return "Pre Trade Check Max Value: "..value
end

-- Translate: Pre Trade Check Max Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_max_value.translate = function(raw)
  return raw:tonumber()/100
end

-- Dissect: Pre Trade Check Max Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_max_value.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_max_value.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_max_value.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_max_value.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_max_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.pre_trade_check_max_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Pre Trade Check Min Price: Minimum order price for pre-trade check

gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_min_price = {}

-- Size: Pre Trade Check Min Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_min_price.size = 8

-- Parse: Pre Trade Check Min Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_min_price.parse = TvbRange.le_int64

-- Display: Pre Trade Check Min Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_min_price.display = function(value)
  return "Pre Trade Check Min Price: "..value
end

-- Translate: Pre Trade Check Min Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_min_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Pre Trade Check Min Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_min_price.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_min_price.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_min_price.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_min_price.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_min_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.pre_trade_check_min_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Pre Trade Check Min Quantity: Minimum volume for pre-trade check

gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_min_quantity = {}

-- Size: Pre Trade Check Min Quantity
gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_min_quantity.size = 8

-- Parse: Pre Trade Check Min Quantity
gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_min_quantity.parse = TvbRange.le_uint64

-- Display: Pre Trade Check Min Quantity
gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_min_quantity.display = function(value)
  return "Pre Trade Check Min Quantity: "..value
end

-- Dissect: Pre Trade Check Min Quantity
gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_min_quantity.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_min_quantity.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_min_quantity.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_min_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.pre_trade_check_min_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Pre Trade Check Min Value: Minimum value for pre-trade check

gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_min_value = {}

-- Size: Pre Trade Check Min Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_min_value.size = 8

-- Parse: Pre Trade Check Min Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_min_value.parse = TvbRange.le_int64

-- Display: Pre Trade Check Min Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_min_value.display = function(value)
  return "Pre Trade Check Min Value: "..value
end

-- Translate: Pre Trade Check Min Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_min_value.translate = function(raw)
  return raw:tonumber()/100
end

-- Dissect: Pre Trade Check Min Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_min_value.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_min_value.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_min_value.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_min_value.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_min_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.pre_trade_check_min_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: Auction price (final auction price)

gpw_wse_replayfulldepth_wats_v1_7_6_20.price = {}

-- Size: Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.price.size = 8

-- Parse: Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.price.parse = TvbRange.le_int64

-- Display: Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.price.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.price.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.price.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.price.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Currency: Currency in which the price is expressed (applicable if the price is expressed as
-- monetary value)

gpw_wse_replayfulldepth_wats_v1_7_6_20.price_currency = {}

-- Size: Price Currency
gpw_wse_replayfulldepth_wats_v1_7_6_20.price_currency.size = 2

-- Parse: Price Currency
gpw_wse_replayfulldepth_wats_v1_7_6_20.price_currency.parse = TvbRange.le_uint

-- Display: Price Currency
gpw_wse_replayfulldepth_wats_v1_7_6_20.price_currency.labels = {
  [8] = "Price Currency: All (8)",
  [12] = "Price Currency: Dzd (12)",
  [32] = "Price Currency: Ars (32)",
  [36] = "Price Currency: Aud (36)",
  [44] = "Price Currency: Bsd (44)",
  [48] = "Price Currency: Bhd (48)",
  [50] = "Price Currency: Bdt (50)",
  [51] = "Price Currency: Amd (51)",
  [52] = "Price Currency: Bbd (52)",
  [60] = "Price Currency: Bmd (60)",
  [64] = "Price Currency: Btn (64)",
  [68] = "Price Currency: Bob (68)",
  [72] = "Price Currency: Bwp (72)",
  [84] = "Price Currency: Bzd (84)",
  [90] = "Price Currency: Sbd (90)",
  [96] = "Price Currency: Bnd (96)",
  [104] = "Price Currency: Mmk (104)",
  [108] = "Price Currency: Bif (108)",
  [116] = "Price Currency: Khr (116)",
  [124] = "Price Currency: Cad (124)",
  [132] = "Price Currency: Cve (132)",
  [136] = "Price Currency: Kyd (136)",
  [144] = "Price Currency: Lkr (144)",
  [152] = "Price Currency: Clp (152)",
  [156] = "Price Currency: Cny (156)",
  [170] = "Price Currency: Cop (170)",
  [174] = "Price Currency: Kmf (174)",
  [188] = "Price Currency: Crc (188)",
  [191] = "Price Currency: Hrk (191)",
  [192] = "Price Currency: Cup (192)",
  [203] = "Price Currency: Czk (203)",
  [208] = "Price Currency: Dkk (208)",
  [214] = "Price Currency: Dop (214)",
  [222] = "Price Currency: Svc (222)",
  [230] = "Price Currency: Etb (230)",
  [232] = "Price Currency: Ern (232)",
  [238] = "Price Currency: Fkp (238)",
  [242] = "Price Currency: Fjd (242)",
  [262] = "Price Currency: Djf (262)",
  [270] = "Price Currency: Gmd (270)",
  [292] = "Price Currency: Gip (292)",
  [320] = "Price Currency: Gtq (320)",
  [324] = "Price Currency: Gnf (324)",
  [328] = "Price Currency: Gyd (328)",
  [332] = "Price Currency: Htg (332)",
  [340] = "Price Currency: Hnl (340)",
  [344] = "Price Currency: Hkd (344)",
  [348] = "Price Currency: Huf (348)",
  [352] = "Price Currency: Isk (352)",
  [356] = "Price Currency: Inr (356)",
  [360] = "Price Currency: Idr (360)",
  [364] = "Price Currency: Irr (364)",
  [368] = "Price Currency: Iqd (368)",
  [376] = "Price Currency: Ils (376)",
  [388] = "Price Currency: Jmd (388)",
  [392] = "Price Currency: Jpy (392)",
  [398] = "Price Currency: Kzt (398)",
  [400] = "Price Currency: Jod (400)",
  [404] = "Price Currency: Kes (404)",
  [408] = "Price Currency: Kpw (408)",
  [410] = "Price Currency: Krw (410)",
  [414] = "Price Currency: Kwd (414)",
  [417] = "Price Currency: Kgs (417)",
  [418] = "Price Currency: Lak (418)",
  [422] = "Price Currency: Lbp (422)",
  [426] = "Price Currency: Lsl (426)",
  [430] = "Price Currency: Lrd (430)",
  [434] = "Price Currency: Lyd (434)",
  [446] = "Price Currency: Mop (446)",
  [454] = "Price Currency: Mwk (454)",
  [458] = "Price Currency: Myr (458)",
  [462] = "Price Currency: Mvr (462)",
  [480] = "Price Currency: Mur (480)",
  [484] = "Price Currency: Mxn (484)",
  [496] = "Price Currency: Mnt (496)",
  [498] = "Price Currency: Mdl (498)",
  [504] = "Price Currency: Mad (504)",
  [512] = "Price Currency: Omr (512)",
  [516] = "Price Currency: Nad (516)",
  [524] = "Price Currency: Npr (524)",
  [532] = "Price Currency: Ang (532)",
  [533] = "Price Currency: Awg (533)",
  [548] = "Price Currency: Vuv (548)",
  [554] = "Price Currency: Nzd (554)",
  [558] = "Price Currency: Nio (558)",
  [566] = "Price Currency: Ngn (566)",
  [578] = "Price Currency: Nok (578)",
  [586] = "Price Currency: Pkr (586)",
  [590] = "Price Currency: Pab (590)",
  [598] = "Price Currency: Pgk (598)",
  [600] = "Price Currency: Pyg (600)",
  [604] = "Price Currency: Pen (604)",
  [608] = "Price Currency: Php (608)",
  [634] = "Price Currency: Qar (634)",
  [643] = "Price Currency: Rub (643)",
  [646] = "Price Currency: Rwf (646)",
  [654] = "Price Currency: Shp (654)",
  [682] = "Price Currency: Sar (682)",
  [690] = "Price Currency: Scr (690)",
  [702] = "Price Currency: Sgd (702)",
  [704] = "Price Currency: Vnd (704)",
  [706] = "Price Currency: Sos (706)",
  [710] = "Price Currency: Zar (710)",
  [728] = "Price Currency: Ssp (728)",
  [748] = "Price Currency: Szl (748)",
  [752] = "Price Currency: Sek (752)",
  [756] = "Price Currency: Chf (756)",
  [760] = "Price Currency: Syp (760)",
  [764] = "Price Currency: Thb (764)",
  [776] = "Price Currency: Top (776)",
  [780] = "Price Currency: Ttd (780)",
  [784] = "Price Currency: Aed (784)",
  [788] = "Price Currency: Tnd (788)",
  [800] = "Price Currency: Ugx (800)",
  [807] = "Price Currency: Mkd (807)",
  [818] = "Price Currency: Egp (818)",
  [826] = "Price Currency: Gbp (826)",
  [834] = "Price Currency: Tzs (834)",
  [840] = "Price Currency: Usd (840)",
  [858] = "Price Currency: Uyu (858)",
  [860] = "Price Currency: Uzs (860)",
  [882] = "Price Currency: Wst (882)",
  [886] = "Price Currency: Yer (886)",
  [901] = "Price Currency: Twd (901)",
  [925] = "Price Currency: Sle (925)",
  [926] = "Price Currency: Ved (926)",
  [927] = "Price Currency: Uyw (927)",
  [928] = "Price Currency: Ves (928)",
  [929] = "Price Currency: Mru (929)",
  [930] = "Price Currency: Stn (930)",
  [931] = "Price Currency: Cuc (931)",
  [932] = "Price Currency: Zwl (932)",
  [933] = "Price Currency: Byn (933)",
  [934] = "Price Currency: Tmt (934)",
  [936] = "Price Currency: Ghs (936)",
  [938] = "Price Currency: Sdg (938)",
  [940] = "Price Currency: Uyi (940)",
  [941] = "Price Currency: Rsd (941)",
  [943] = "Price Currency: Mzn (943)",
  [944] = "Price Currency: Azn (944)",
  [946] = "Price Currency: Ron (946)",
  [947] = "Price Currency: Che (947)",
  [948] = "Price Currency: Chw (948)",
  [949] = "Price Currency: Try (949)",
  [950] = "Price Currency: Xaf (950)",
  [951] = "Price Currency: Xcd (951)",
  [952] = "Price Currency: Xof (952)",
  [953] = "Price Currency: Xpf (953)",
  [955] = "Price Currency: Xba (955)",
  [956] = "Price Currency: Xbb (956)",
  [957] = "Price Currency: Xbc (957)",
  [958] = "Price Currency: Xbd (958)",
  [959] = "Price Currency: Xau (959)",
  [960] = "Price Currency: Xdr (960)",
  [961] = "Price Currency: Xag (961)",
  [962] = "Price Currency: Xpt (962)",
  [963] = "Price Currency: Xts (963)",
  [964] = "Price Currency: Xpd (964)",
  [965] = "Price Currency: Xua (965)",
  [967] = "Price Currency: Zmw (967)",
  [968] = "Price Currency: Srd (968)",
  [969] = "Price Currency: Mga (969)",
  [970] = "Price Currency: Cou (970)",
  [971] = "Price Currency: Afn (971)",
  [972] = "Price Currency: Tjs (972)",
  [973] = "Price Currency: Aoa (973)",
  [975] = "Price Currency: Bgn (975)",
  [976] = "Price Currency: Cdf (976)",
  [977] = "Price Currency: Bam (977)",
  [978] = "Price Currency: Eur (978)",
  [979] = "Price Currency: Mxv (979)",
  [980] = "Price Currency: Uah (980)",
  [981] = "Price Currency: Gel (981)",
  [984] = "Price Currency: Bov (984)",
  [985] = "Price Currency: Pln (985)",
  [986] = "Price Currency: Brl (986)",
  [990] = "Price Currency: Clf (990)",
  [994] = "Price Currency: Xsu (994)",
  [997] = "Price Currency: Usn (997)",
  [999] = "Price Currency: Xxx (999)",
}

gpw_wse_replayfulldepth_wats_v1_7_6_20.price_currency.display = function(value)
  return gpw_wse_replayfulldepth_wats_v1_7_6_20.price_currency.labels[value] or "Price Currency: Unknown("..value..")"
end

-- Dissect: Price Currency
gpw_wse_replayfulldepth_wats_v1_7_6_20.price_currency.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.price_currency.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.price_currency.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.price_currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.price_currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Expression Type: Price expression type for the financial instrument

gpw_wse_replayfulldepth_wats_v1_7_6_20.price_expression_type = {}

-- Size: Price Expression Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.price_expression_type.size = 1

-- Parse: Price Expression Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.price_expression_type.parse = TvbRange.uint

-- Display: Price Expression Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.price_expression_type.labels = {
  [3] = "Price Expression Type: Not Applicable (3)",
  [1] = "Price Expression Type: Price (1)",
  [2] = "Price Expression Type: Percentage (2)",
}

gpw_wse_replayfulldepth_wats_v1_7_6_20.price_expression_type.display = function(value)
  return gpw_wse_replayfulldepth_wats_v1_7_6_20.price_expression_type.labels[value] or "Price Expression Type: Unknown("..value..")"
end

-- Dissect: Price Expression Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.price_expression_type.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.price_expression_type.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.price_expression_type.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.price_expression_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.price_expression_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Notation: Indication as to whether the price is expressed in monetary value, in percentage
-- or in yield

gpw_wse_replayfulldepth_wats_v1_7_6_20.price_notation = {}

-- Size: Price Notation
gpw_wse_replayfulldepth_wats_v1_7_6_20.price_notation.size = 1

-- Parse: Price Notation
gpw_wse_replayfulldepth_wats_v1_7_6_20.price_notation.parse = TvbRange.uint

-- Display: Price Notation
gpw_wse_replayfulldepth_wats_v1_7_6_20.price_notation.labels = {
  [3] = "Price Notation: Not Applicable (3)",
  [1] = "Price Notation: Price (1)",
  [2] = "Price Notation: Percentage (2)",
}

gpw_wse_replayfulldepth_wats_v1_7_6_20.price_notation.display = function(value)
  return gpw_wse_replayfulldepth_wats_v1_7_6_20.price_notation.labels[value] or "Price Notation: Unknown("..value..")"
end

-- Dissect: Price Notation
gpw_wse_replayfulldepth_wats_v1_7_6_20.price_notation.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.price_notation.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.price_notation.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.price_notation.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.price_notation, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Update Type: Indicates price update message variant

gpw_wse_replayfulldepth_wats_v1_7_6_20.price_update_type = {}

-- Size: Price Update Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.price_update_type.size = 1

-- Parse: Price Update Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.price_update_type.parse = TvbRange.uint

-- Display: Price Update Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.price_update_type.labels = {
  [1] = "Price Update Type: Reference Price (1)",
  [2] = "Price Update Type: Reference Index Price (2)",
  [3] = "Price Update Type: Reference Fixing Index Price (3)",
  [4] = "Price Update Type: Mid Price (4)",
  [5] = "Price Update Type: Fixing Price (5)",
  [6] = "Price Update Type: Fixing Ytm (6)",
}

gpw_wse_replayfulldepth_wats_v1_7_6_20.price_update_type.display = function(value)
  return gpw_wse_replayfulldepth_wats_v1_7_6_20.price_update_type.labels[value] or "Price Update Type: Unknown("..value..")"
end

-- Dissect: Price Update Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.price_update_type.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.price_update_type.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.price_update_type.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.price_update_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.price_update_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Priority Flag: Priority loss flag

gpw_wse_replayfulldepth_wats_v1_7_6_20.priority_flag = {}

-- Size: Priority Flag
gpw_wse_replayfulldepth_wats_v1_7_6_20.priority_flag.size = 1

-- Parse: Priority Flag
gpw_wse_replayfulldepth_wats_v1_7_6_20.priority_flag.parse = TvbRange.uint

-- Display: Priority Flag
gpw_wse_replayfulldepth_wats_v1_7_6_20.priority_flag.labels = {
  [1] = "Priority Flag: Lost (1)",
  [2] = "Priority Flag: Retained (2)",
}

gpw_wse_replayfulldepth_wats_v1_7_6_20.priority_flag.display = function(value)
  return gpw_wse_replayfulldepth_wats_v1_7_6_20.priority_flag.labels[value] or "Priority Flag: Unknown("..value..")"
end

-- Dissect: Priority Flag
gpw_wse_replayfulldepth_wats_v1_7_6_20.priority_flag.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.priority_flag.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.priority_flag.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.priority_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.priority_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Product Code

gpw_wse_replayfulldepth_wats_v1_7_6_20.product_code = {}

-- Size: Product Code
gpw_wse_replayfulldepth_wats_v1_7_6_20.product_code.size = 20

-- Parse: Product Code
gpw_wse_replayfulldepth_wats_v1_7_6_20.product_code.parse = TvbRange.string

-- Display: Product Code
gpw_wse_replayfulldepth_wats_v1_7_6_20.product_code.display = function(value)
  return "Product Code: "..value
end

-- Dissect: Product Code
gpw_wse_replayfulldepth_wats_v1_7_6_20.product_code.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.product_code.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.product_code.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.product_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.product_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Product Id: Reference to financial product definition

gpw_wse_replayfulldepth_wats_v1_7_6_20.product_id = {}

-- Size: Product Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.product_id.size = 4

-- Parse: Product Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.product_id.parse = TvbRange.le_uint

-- Display: Product Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.product_id.display = function(value)
  return "Product Id: "..value
end

-- Dissect: Product Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.product_id.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.product_id.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.product_id.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.product_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.product_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Product Identification

gpw_wse_replayfulldepth_wats_v1_7_6_20.product_identification = {}

-- Size: Product Identification
gpw_wse_replayfulldepth_wats_v1_7_6_20.product_identification.size = 30

-- Parse: Product Identification
gpw_wse_replayfulldepth_wats_v1_7_6_20.product_identification.parse = TvbRange.string

-- Display: Product Identification
gpw_wse_replayfulldepth_wats_v1_7_6_20.product_identification.display = function(value)
  return "Product Identification: "..value
end

-- Dissect: Product Identification
gpw_wse_replayfulldepth_wats_v1_7_6_20.product_identification.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.product_identification.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.product_identification.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.product_identification.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.product_identification, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Product Identification Type

gpw_wse_replayfulldepth_wats_v1_7_6_20.product_identification_type = {}

-- Size: Product Identification Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.product_identification_type.size = 1

-- Parse: Product Identification Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.product_identification_type.parse = TvbRange.uint

-- Display: Product Identification Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.product_identification_type.labels = {
  [1] = "Product Identification Type: Not Applicable (1)",
  [2] = "Product Identification Type: Isin (2)",
}

gpw_wse_replayfulldepth_wats_v1_7_6_20.product_identification_type.display = function(value)
  return gpw_wse_replayfulldepth_wats_v1_7_6_20.product_identification_type.labels[value] or "Product Identification Type: Unknown("..value..")"
end

-- Dissect: Product Identification Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.product_identification_type.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.product_identification_type.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.product_identification_type.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.product_identification_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.product_identification_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Product Name

gpw_wse_replayfulldepth_wats_v1_7_6_20.product_name = {}

-- Size: Product Name
gpw_wse_replayfulldepth_wats_v1_7_6_20.product_name.size = 50

-- Parse: Product Name
gpw_wse_replayfulldepth_wats_v1_7_6_20.product_name.parse = TvbRange.string

-- Display: Product Name
gpw_wse_replayfulldepth_wats_v1_7_6_20.product_name.display = function(value)
  return "Product Name: "..value
end

-- Dissect: Product Name
gpw_wse_replayfulldepth_wats_v1_7_6_20.product_name.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.product_name.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.product_name.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.product_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.product_name, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Product Subtype: Subtype of the product

gpw_wse_replayfulldepth_wats_v1_7_6_20.product_subtype = {}

-- Size: Product Subtype
gpw_wse_replayfulldepth_wats_v1_7_6_20.product_subtype.size = 1

-- Parse: Product Subtype
gpw_wse_replayfulldepth_wats_v1_7_6_20.product_subtype.parse = TvbRange.uint

-- Display: Product Subtype
gpw_wse_replayfulldepth_wats_v1_7_6_20.product_subtype.labels = {
  [1] = "Product Subtype: Share (1)",
  [2] = "Product Subtype: Allotment Right (2)",
  [3] = "Product Subtype: Subscription Right (3)",
  [4] = "Product Subtype: Tender Offer (4)",
  [5] = "Product Subtype: Issue Right (5)",
  [6] = "Product Subtype: Subscription Warrant (6)",
  [7] = "Product Subtype: Bank Securities (7)",
  [8] = "Product Subtype: Bond (8)",
  [9] = "Product Subtype: Treasury Bond (9)",
  [10] = "Product Subtype: Agency Bond (10)",
  [11] = "Product Subtype: Municipal Bond (11)",
  [12] = "Product Subtype: Corporate Bank Bond (12)",
  [13] = "Product Subtype: Corporate Firm Bond (13)",
  [14] = "Product Subtype: Convertible Bond (14)",
  [15] = "Product Subtype: Mortgage Bond (15)",
  [16] = "Product Subtype: Mortgage Backed Bond (16)",
  [17] = "Product Subtype: Public Mortgage Bond (17)",
  [18] = "Product Subtype: Bill (18)",
  [19] = "Product Subtype: Treasury Bill (19)",
  [20] = "Product Subtype: Commercial Bill (20)",
  [21] = "Product Subtype: Exchange Traded Fund (21)",
  [22] = "Product Subtype: Exchange Traded Note (22)",
  [23] = "Product Subtype: Exchange Traded Commodity (23)",
  [24] = "Product Subtype: Investment Certificate (24)",
  [25] = "Product Subtype: Index Futures (25)",
  [26] = "Product Subtype: Stock Futures (26)",
  [27] = "Product Subtype: Currency Futures (27)",
  [28] = "Product Subtype: Bond Futures (28)",
  [29] = "Product Subtype: Interest Rate Futures (29)",
  [30] = "Product Subtype: Index Options (30)",
  [31] = "Product Subtype: Stock Options (31)",
  [32] = "Product Subtype: Option Warrants (32)",
  [33] = "Product Subtype: Factor Certificates (33)",
  [34] = "Product Subtype: Turbo Certificates (34)",
  [35] = "Product Subtype: Capital Protection Certificates (35)",
  [36] = "Product Subtype: Bonus Certificates (36)",
  [37] = "Product Subtype: Reverse Convertible Certificates (37)",
  [38] = "Product Subtype: Express Certificates (38)",
  [39] = "Product Subtype: Discount Certificates (39)",
  [40] = "Product Subtype: Index Tracker Certificates (40)",
  [41] = "Product Subtype: Other Investment Certificates (41)",
  [42] = "Product Subtype: Structured Notes (42)",
  [43] = "Product Subtype: Reference Rate (43)",
  [44] = "Product Subtype: Interest Rate (44)",
  [45] = "Product Subtype: Exchange Rate (45)",
  [46] = "Product Subtype: Price Index (46)",
  [47] = "Product Subtype: Total Return Index (47)",
  [48] = "Product Subtype: Sector Price Index (48)",
  [49] = "Product Subtype: Sector Total Return Index (49)",
  [50] = "Product Subtype: Dividend Index (50)",
  [51] = "Product Subtype: Strategy Price Index (51)",
  [52] = "Product Subtype: Strategy Total Return Index (52)",
  [53] = "Product Subtype: Commodity Index (53)",
  [54] = "Product Subtype: Bond Total Return Index (54)",
  [55] = "Product Subtype: Supranational Bond (55)",
  [56] = "Product Subtype: Warrant With Knock Out (56)",
}

gpw_wse_replayfulldepth_wats_v1_7_6_20.product_subtype.display = function(value)
  return gpw_wse_replayfulldepth_wats_v1_7_6_20.product_subtype.labels[value] or "Product Subtype: Unknown("..value..")"
end

-- Dissect: Product Subtype
gpw_wse_replayfulldepth_wats_v1_7_6_20.product_subtype.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.product_subtype.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.product_subtype.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.product_subtype.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.product_subtype, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Product Summary Multiplier: Instrument multiplier

gpw_wse_replayfulldepth_wats_v1_7_6_20.product_summary_multiplier = {}

-- Size: Product Summary Multiplier
gpw_wse_replayfulldepth_wats_v1_7_6_20.product_summary_multiplier.size = 8

-- Parse: Product Summary Multiplier
gpw_wse_replayfulldepth_wats_v1_7_6_20.product_summary_multiplier.parse = TvbRange.le_int64

-- Display: Product Summary Multiplier
gpw_wse_replayfulldepth_wats_v1_7_6_20.product_summary_multiplier.display = function(value)
  return "Product Summary Multiplier: "..value
end

-- Translate: Product Summary Multiplier
gpw_wse_replayfulldepth_wats_v1_7_6_20.product_summary_multiplier.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Product Summary Multiplier
gpw_wse_replayfulldepth_wats_v1_7_6_20.product_summary_multiplier.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.product_summary_multiplier.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.product_summary_multiplier.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.product_summary_multiplier.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.product_summary_multiplier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.product_summary_multiplier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Product Type: Type of the product

gpw_wse_replayfulldepth_wats_v1_7_6_20.product_type = {}

-- Size: Product Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.product_type.size = 1

-- Parse: Product Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.product_type.parse = TvbRange.uint

-- Display: Product Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.product_type.labels = {
  [1] = "Product Type: Equity (1)",
  [2] = "Product Type: Fixed Income (2)",
  [3] = "Product Type: Derivative Futures (3)",
  [4] = "Product Type: Derivative Options (4)",
  [5] = "Product Type: Index (5)",
  [6] = "Product Type: Currency (6)",
  [7] = "Product Type: Structured Product (7)",
  [9] = "Product Type: Tracker (9)",
}

gpw_wse_replayfulldepth_wats_v1_7_6_20.product_type.display = function(value)
  return gpw_wse_replayfulldepth_wats_v1_7_6_20.product_type.labels[value] or "Product Type: Unknown("..value..")"
end

-- Dissect: Product Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.product_type.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.product_type.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.product_type.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.product_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.product_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Public Order Id: Order identifier (ID)

gpw_wse_replayfulldepth_wats_v1_7_6_20.public_order_id = {}

-- Size: Public Order Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.public_order_id.size = 8

-- Parse: Public Order Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.public_order_id.parse = TvbRange.le_uint64

-- Display: Public Order Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.public_order_id.display = function(value)
  return "Public Order Id: "..value
end

-- Dissect: Public Order Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.public_order_id.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.public_order_id.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.public_order_id.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.public_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.public_order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Publication Order: Index publication presentation order

gpw_wse_replayfulldepth_wats_v1_7_6_20.publication_order = {}

-- Size: Publication Order
gpw_wse_replayfulldepth_wats_v1_7_6_20.publication_order.size = 2

-- Parse: Publication Order
gpw_wse_replayfulldepth_wats_v1_7_6_20.publication_order.parse = TvbRange.le_uint

-- Display: Publication Order
gpw_wse_replayfulldepth_wats_v1_7_6_20.publication_order.display = function(value)
  return "Publication Order: "..value
end

-- Dissect: Publication Order
gpw_wse_replayfulldepth_wats_v1_7_6_20.publication_order.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.publication_order.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.publication_order.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.publication_order.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.publication_order, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Publication Timestamp: Date and time when the transaction was published by a trading venue

gpw_wse_replayfulldepth_wats_v1_7_6_20.publication_timestamp = {}

-- Size: Publication Timestamp
gpw_wse_replayfulldepth_wats_v1_7_6_20.publication_timestamp.size = 8

-- Parse: Publication Timestamp
gpw_wse_replayfulldepth_wats_v1_7_6_20.publication_timestamp.parse = TvbRange.le_uint64

-- Dissect: Publication Timestamp
gpw_wse_replayfulldepth_wats_v1_7_6_20.publication_timestamp.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.publication_timestamp.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.publication_timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.publication_timestamp
  if gpw_wse_replayfulldepth_wats_v1_7_6_20.timestamp_format == 3 then field = omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.publication_timestamp_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Quantity: Auction quantity (final auction volume)

gpw_wse_replayfulldepth_wats_v1_7_6_20.quantity = {}

-- Size: Quantity
gpw_wse_replayfulldepth_wats_v1_7_6_20.quantity.size = 8

-- Parse: Quantity
gpw_wse_replayfulldepth_wats_v1_7_6_20.quantity.parse = TvbRange.le_uint64

-- Display: Quantity
gpw_wse_replayfulldepth_wats_v1_7_6_20.quantity.display = function(value)
  return "Quantity: "..value
end

-- Dissect: Quantity
gpw_wse_replayfulldepth_wats_v1_7_6_20.quantity.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.quantity.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.quantity.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quotation System: The field informing about the system of listing the instrument

gpw_wse_replayfulldepth_wats_v1_7_6_20.quotation_system = {}

-- Size: Quotation System
gpw_wse_replayfulldepth_wats_v1_7_6_20.quotation_system.size = 1

-- Parse: Quotation System
gpw_wse_replayfulldepth_wats_v1_7_6_20.quotation_system.parse = TvbRange.uint

-- Display: Quotation System
gpw_wse_replayfulldepth_wats_v1_7_6_20.quotation_system.labels = {
  [1] = "Quotation System: Na (1)",
  [2] = "Quotation System: Single Price Single Fixing (2)",
  [3] = "Quotation System: Continuous Trading (3)",
  [4] = "Quotation System: Single Price Two Fixings (4)",
}

gpw_wse_replayfulldepth_wats_v1_7_6_20.quotation_system.display = function(value)
  return gpw_wse_replayfulldepth_wats_v1_7_6_20.quotation_system.labels[value] or "Quotation System: Unknown("..value..")"
end

-- Dissect: Quotation System
gpw_wse_replayfulldepth_wats_v1_7_6_20.quotation_system.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.quotation_system.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.quotation_system.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.quotation_system.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.quotation_system, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reference Instrument Id: Identifier of reference instrument

gpw_wse_replayfulldepth_wats_v1_7_6_20.reference_instrument_id = {}

-- Size: Reference Instrument Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.reference_instrument_id.size = 4

-- Parse: Reference Instrument Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.reference_instrument_id.parse = TvbRange.le_uint

-- Display: Reference Instrument Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.reference_instrument_id.display = function(value)
  return "Reference Instrument Id: "..value
end

-- Dissect: Reference Instrument Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.reference_instrument_id.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.reference_instrument_id.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.reference_instrument_id.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.reference_instrument_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.reference_instrument_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reference Price

gpw_wse_replayfulldepth_wats_v1_7_6_20.reference_price = {}

-- Size: Reference Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.reference_price.size = 8

-- Parse: Reference Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.reference_price.parse = TvbRange.le_int64

-- Display: Reference Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.reference_price.display = function(value)
  return "Reference Price: "..value
end

-- Translate: Reference Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.reference_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Reference Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.reference_price.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.reference_price.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.reference_price.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.reference_price.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.reference_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.reference_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Replay Message Length: Length of the replay request message

gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_message_length = {}

-- Size: Replay Message Length
gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_message_length.size = 2

-- Parse: Replay Message Length
gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_message_length.parse = TvbRange.le_uint

-- Display: Replay Message Length
gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_message_length.display = function(value)
  return "Replay Message Length: "..value
end

-- Dissect: Replay Message Length
gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_message_length.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_message_length.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_message_length.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.replay_message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Replay Message Type: Type of the replay request message

gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_message_type = {}

-- Size: Replay Message Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_message_type.size = 2

-- Parse: Replay Message Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_message_type.parse = TvbRange.le_uint

-- Display: Replay Message Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_message_type.labels = {
  [1] = "Replay Message Type: Replay Request (1)",
}

gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_message_type.display = function(value)
  return gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_message_type.labels[value] or "Replay Message Type: Unknown("..value..")"
end

-- Dissect: Replay Message Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_message_type.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_message_type.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_message_type.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.replay_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Rho: Value of Rho indicator from the current session

gpw_wse_replayfulldepth_wats_v1_7_6_20.rho = {}

-- Size: Rho
gpw_wse_replayfulldepth_wats_v1_7_6_20.rho.size = 8

-- Parse: Rho
gpw_wse_replayfulldepth_wats_v1_7_6_20.rho.parse = TvbRange.le_int64

-- Display: Rho
gpw_wse_replayfulldepth_wats_v1_7_6_20.rho.display = function(value)
  return "Rho: "..value
end

-- Translate: Rho
gpw_wse_replayfulldepth_wats_v1_7_6_20.rho.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Rho
gpw_wse_replayfulldepth_wats_v1_7_6_20.rho.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.rho.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.rho.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.rho.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.rho.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.rho, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Scenario Name: Test scenario name

gpw_wse_replayfulldepth_wats_v1_7_6_20.scenario_name = {}

-- Size: Scenario Name
gpw_wse_replayfulldepth_wats_v1_7_6_20.scenario_name.size = 200

-- Parse: Scenario Name
gpw_wse_replayfulldepth_wats_v1_7_6_20.scenario_name.parse = TvbRange.string

-- Display: Scenario Name
gpw_wse_replayfulldepth_wats_v1_7_6_20.scenario_name.display = function(value)
  return "Scenario Name: "..value
end

-- Dissect: Scenario Name
gpw_wse_replayfulldepth_wats_v1_7_6_20.scenario_name.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.scenario_name.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.scenario_name.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.scenario_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.scenario_name, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sector: Defines the sector of the economy that the company belongs to

gpw_wse_replayfulldepth_wats_v1_7_6_20.sector = {}

-- Size: Sector
gpw_wse_replayfulldepth_wats_v1_7_6_20.sector.size = 2

-- Parse: Sector
gpw_wse_replayfulldepth_wats_v1_7_6_20.sector.parse = TvbRange.le_uint

-- Display: Sector
gpw_wse_replayfulldepth_wats_v1_7_6_20.sector.display = function(value)
  return "Sector: "..value
end

-- Dissect: Sector
gpw_wse_replayfulldepth_wats_v1_7_6_20.sector.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.sector.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.sector.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.sector.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.sector, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Seq Num: Initial sequence number for the requested range

gpw_wse_replayfulldepth_wats_v1_7_6_20.seq_num = {}

-- Size: Seq Num
gpw_wse_replayfulldepth_wats_v1_7_6_20.seq_num.size = 4

-- Parse: Seq Num
gpw_wse_replayfulldepth_wats_v1_7_6_20.seq_num.parse = TvbRange.le_uint

-- Display: Seq Num
gpw_wse_replayfulldepth_wats_v1_7_6_20.seq_num.display = function(value)
  return "Seq Num: "..value
end

-- Dissect: Seq Num
gpw_wse_replayfulldepth_wats_v1_7_6_20.seq_num.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.seq_num.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.seq_num.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.seq_num, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Sequence number of the message, used for gap detection and, for orders at one
-- price level, for priority

gpw_wse_replayfulldepth_wats_v1_7_6_20.sequence_number = {}

-- Size: Sequence Number
gpw_wse_replayfulldepth_wats_v1_7_6_20.sequence_number.size = 4

-- Parse: Sequence Number
gpw_wse_replayfulldepth_wats_v1_7_6_20.sequence_number.parse = TvbRange.le_uint

-- Display: Sequence Number
gpw_wse_replayfulldepth_wats_v1_7_6_20.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
gpw_wse_replayfulldepth_wats_v1_7_6_20.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.sequence_number.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.sequence_number.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Avg: Average value of the day

gpw_wse_replayfulldepth_wats_v1_7_6_20.session_avg = {}

-- Size: Session Avg
gpw_wse_replayfulldepth_wats_v1_7_6_20.session_avg.size = 8

-- Parse: Session Avg
gpw_wse_replayfulldepth_wats_v1_7_6_20.session_avg.parse = TvbRange.le_int64

-- Display: Session Avg
gpw_wse_replayfulldepth_wats_v1_7_6_20.session_avg.display = function(value)
  return "Session Avg: "..value
end

-- Translate: Session Avg
gpw_wse_replayfulldepth_wats_v1_7_6_20.session_avg.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Session Avg
gpw_wse_replayfulldepth_wats_v1_7_6_20.session_avg.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.session_avg.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.session_avg.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.session_avg.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.session_avg.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.session_avg, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Date: Stock Exchange session date

gpw_wse_replayfulldepth_wats_v1_7_6_20.session_date = {}

-- Size: Session Date
gpw_wse_replayfulldepth_wats_v1_7_6_20.session_date.size = 4

-- Parse: Session Date
gpw_wse_replayfulldepth_wats_v1_7_6_20.session_date.parse = TvbRange.le_uint

-- Display: Session Date
gpw_wse_replayfulldepth_wats_v1_7_6_20.session_date.display = function(value)
  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Session Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Session Date
gpw_wse_replayfulldepth_wats_v1_7_6_20.session_date.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.session_date.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.session_date.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.session_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.session_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session High: Highest value of the day

gpw_wse_replayfulldepth_wats_v1_7_6_20.session_high = {}

-- Size: Session High
gpw_wse_replayfulldepth_wats_v1_7_6_20.session_high.size = 8

-- Parse: Session High
gpw_wse_replayfulldepth_wats_v1_7_6_20.session_high.parse = TvbRange.le_int64

-- Display: Session High
gpw_wse_replayfulldepth_wats_v1_7_6_20.session_high.display = function(value)
  return "Session High: "..value
end

-- Translate: Session High
gpw_wse_replayfulldepth_wats_v1_7_6_20.session_high.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Session High
gpw_wse_replayfulldepth_wats_v1_7_6_20.session_high.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.session_high.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.session_high.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.session_high.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.session_high.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.session_high, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Id: ID of the session

gpw_wse_replayfulldepth_wats_v1_7_6_20.session_id = {}

-- Size: Session Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.session_id.size = 2

-- Parse: Session Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.session_id.parse = TvbRange.le_uint

-- Display: Session Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.session_id.display = function(value)
  return "Session Id: "..value
end

-- Dissect: Session Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.session_id.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.session_id.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.session_id.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.session_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Low: Lowest value of the day

gpw_wse_replayfulldepth_wats_v1_7_6_20.session_low = {}

-- Size: Session Low
gpw_wse_replayfulldepth_wats_v1_7_6_20.session_low.size = 8

-- Parse: Session Low
gpw_wse_replayfulldepth_wats_v1_7_6_20.session_low.parse = TvbRange.le_int64

-- Display: Session Low
gpw_wse_replayfulldepth_wats_v1_7_6_20.session_low.display = function(value)
  return "Session Low: "..value
end

-- Translate: Session Low
gpw_wse_replayfulldepth_wats_v1_7_6_20.session_low.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Session Low
gpw_wse_replayfulldepth_wats_v1_7_6_20.session_low.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.session_low.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.session_low.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.session_low.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.session_low.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.session_low, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settlement Calendar Id

gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_calendar_id = {}

-- Size: Settlement Calendar Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_calendar_id.size = 4

-- Parse: Settlement Calendar Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_calendar_id.parse = TvbRange.le_uint

-- Display: Settlement Calendar Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_calendar_id.display = function(value)
  return "Settlement Calendar Id: "..value
end

-- Dissect: Settlement Calendar Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_calendar_id.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_calendar_id.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_calendar_id.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_calendar_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.settlement_calendar_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settlement Date

gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_date = {}

-- Size: Settlement Date
gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_date.size = 4

-- Parse: Settlement Date
gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_date.parse = TvbRange.le_uint

-- Display: Settlement Date
gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_date.display = function(value)
  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Settlement Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Settlement Date
gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_date.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_date.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_date.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.settlement_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settlement Price

gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_price = {}

-- Size: Settlement Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_price.size = 8

-- Parse: Settlement Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_price.parse = TvbRange.le_int64

-- Display: Settlement Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_price.display = function(value)
  return "Settlement Price: "..value
end

-- Translate: Settlement Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Settlement Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_price.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_price.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_price.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_price.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.settlement_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settlement Type: Identifier of settlement type

gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_type = {}

-- Size: Settlement Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_type.size = 1

-- Parse: Settlement Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_type.parse = TvbRange.uint

-- Display: Settlement Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_type.labels = {
  [1] = "Settlement Type: Not Applicable (1)",
  [2] = "Settlement Type: Cash Settlement (2)",
  [3] = "Settlement Type: Physical Delivery (3)",
}

gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_type.display = function(value)
  return gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_type.labels[value] or "Settlement Type: Unknown("..value..")"
end

-- Dissect: Settlement Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_type.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_type.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_type.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.settlement_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settlement Value

gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_value = {}

-- Size: Settlement Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_value.size = 8

-- Parse: Settlement Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_value.parse = TvbRange.le_int64

-- Display: Settlement Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_value.display = function(value)
  return "Settlement Value: "..value
end

-- Translate: Settlement Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_value.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Settlement Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_value.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_value.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_value.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_value.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.settlement_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side: Side (buy or sell)

gpw_wse_replayfulldepth_wats_v1_7_6_20.side = {}

-- Size: Side
gpw_wse_replayfulldepth_wats_v1_7_6_20.side.size = 1

-- Parse: Side
gpw_wse_replayfulldepth_wats_v1_7_6_20.side.parse = TvbRange.uint

-- Display: Side
gpw_wse_replayfulldepth_wats_v1_7_6_20.side.labels = {
  [1] = "Side: Buy (1)",
  [2] = "Side: Sell (2)",
}

gpw_wse_replayfulldepth_wats_v1_7_6_20.side.display = function(value)
  return gpw_wse_replayfulldepth_wats_v1_7_6_20.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
gpw_wse_replayfulldepth_wats_v1_7_6_20.side.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.side.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.side.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Source Timestamp: Date and time the source system generated the event, in nanoseconds since the
-- Unix epoch

gpw_wse_replayfulldepth_wats_v1_7_6_20.source_timestamp = {}

-- Size: Source Timestamp
gpw_wse_replayfulldepth_wats_v1_7_6_20.source_timestamp.size = 8

-- Parse: Source Timestamp
gpw_wse_replayfulldepth_wats_v1_7_6_20.source_timestamp.parse = TvbRange.le_uint64

-- Dissect: Source Timestamp
gpw_wse_replayfulldepth_wats_v1_7_6_20.source_timestamp.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.source_timestamp.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.source_timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.source_timestamp
  if gpw_wse_replayfulldepth_wats_v1_7_6_20.timestamp_format == 3 then field = omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.source_timestamp_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Split: The positive field value (true) informs that the instruments are traded the first time
-- after the change of the nominal value of shares

gpw_wse_replayfulldepth_wats_v1_7_6_20.split = {}

-- Size: Split
gpw_wse_replayfulldepth_wats_v1_7_6_20.split.size = 1

-- Parse: Split
gpw_wse_replayfulldepth_wats_v1_7_6_20.split.parse = TvbRange.uint

-- Display: Split
gpw_wse_replayfulldepth_wats_v1_7_6_20.split.display = function(value)
  return "Split: "..value
end

-- Dissect: Split
gpw_wse_replayfulldepth_wats_v1_7_6_20.split.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.split.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.split.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.split.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.split, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Static Collar Volatility Auction Id

gpw_wse_replayfulldepth_wats_v1_7_6_20.static_collar_volatility_auction_id = {}

-- Size: Static Collar Volatility Auction Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.static_collar_volatility_auction_id.size = 4

-- Parse: Static Collar Volatility Auction Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.static_collar_volatility_auction_id.parse = TvbRange.le_uint

-- Display: Static Collar Volatility Auction Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.static_collar_volatility_auction_id.display = function(value)
  return "Static Collar Volatility Auction Id: "..value
end

-- Dissect: Static Collar Volatility Auction Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.static_collar_volatility_auction_id.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.static_collar_volatility_auction_id.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.static_collar_volatility_auction_id.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.static_collar_volatility_auction_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.static_collar_volatility_auction_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Status: Instrument status

gpw_wse_replayfulldepth_wats_v1_7_6_20.status = {}

-- Size: Status
gpw_wse_replayfulldepth_wats_v1_7_6_20.status.size = 1

-- Parse: Status
gpw_wse_replayfulldepth_wats_v1_7_6_20.status.parse = TvbRange.uint

-- Display: Status
gpw_wse_replayfulldepth_wats_v1_7_6_20.status.labels = {
  [1] = "Status: Active (1)",
  [2] = "Status: Inactive (2)",
  [3] = "Status: Market Operations Suspension (3)",
  [4] = "Status: Outside Collars Static (4)",
  [5] = "Status: Outside Collars Dynamic (5)",
  [6] = "Status: Regulatory Suspension (6)",
  [8] = "Status: Hybrid No Quotes (8)",
  [9] = "Status: Hybrid Knockout (9)",
  [10] = "Status: Hybrid Knockout By Issuer (10)",
}

gpw_wse_replayfulldepth_wats_v1_7_6_20.status.display = function(value)
  return gpw_wse_replayfulldepth_wats_v1_7_6_20.status.labels[value] or "Status: Unknown("..value..")"
end

-- Dissect: Status
gpw_wse_replayfulldepth_wats_v1_7_6_20.status.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.status.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.status.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Stream Id: ID of the md stream

gpw_wse_replayfulldepth_wats_v1_7_6_20.stream_id = {}

-- Size: Stream Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.stream_id.size = 1

-- Parse: Stream Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.stream_id.parse = TvbRange.uint

-- Display: Stream Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.stream_id.display = function(value)
  return "Stream Id: "..value
end

-- Dissect: Stream Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.stream_id.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.stream_id.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.stream_id.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.stream_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.stream_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Stressed Market: Stressed market conditions is called for when instrument experience high and
-- short term intraday volatility

gpw_wse_replayfulldepth_wats_v1_7_6_20.stressed_market = {}

-- Size: Stressed Market
gpw_wse_replayfulldepth_wats_v1_7_6_20.stressed_market.size = 1

-- Parse: Stressed Market
gpw_wse_replayfulldepth_wats_v1_7_6_20.stressed_market.parse = TvbRange.uint

-- Display: Stressed Market
gpw_wse_replayfulldepth_wats_v1_7_6_20.stressed_market.display = function(value)
  return "Stressed Market: "..value
end

-- Dissect: Stressed Market
gpw_wse_replayfulldepth_wats_v1_7_6_20.stressed_market.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.stressed_market.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.stressed_market.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.stressed_market.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.stressed_market, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strike Price: Product strike price

gpw_wse_replayfulldepth_wats_v1_7_6_20.strike_price = {}

-- Size: Strike Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.strike_price.size = 8

-- Parse: Strike Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.strike_price.parse = TvbRange.le_int64

-- Display: Strike Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.strike_price.display = function(value)
  return "Strike Price: "..value
end

-- Translate: Strike Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.strike_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Strike Price
gpw_wse_replayfulldepth_wats_v1_7_6_20.strike_price.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.strike_price.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.strike_price.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.strike_price.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strike Price Currency

gpw_wse_replayfulldepth_wats_v1_7_6_20.strike_price_currency = {}

-- Size: Strike Price Currency
gpw_wse_replayfulldepth_wats_v1_7_6_20.strike_price_currency.size = 2

-- Parse: Strike Price Currency
gpw_wse_replayfulldepth_wats_v1_7_6_20.strike_price_currency.parse = TvbRange.le_uint

-- Display: Strike Price Currency
gpw_wse_replayfulldepth_wats_v1_7_6_20.strike_price_currency.labels = {
  [8] = "Strike Price Currency: All (8)",
  [12] = "Strike Price Currency: Dzd (12)",
  [32] = "Strike Price Currency: Ars (32)",
  [36] = "Strike Price Currency: Aud (36)",
  [44] = "Strike Price Currency: Bsd (44)",
  [48] = "Strike Price Currency: Bhd (48)",
  [50] = "Strike Price Currency: Bdt (50)",
  [51] = "Strike Price Currency: Amd (51)",
  [52] = "Strike Price Currency: Bbd (52)",
  [60] = "Strike Price Currency: Bmd (60)",
  [64] = "Strike Price Currency: Btn (64)",
  [68] = "Strike Price Currency: Bob (68)",
  [72] = "Strike Price Currency: Bwp (72)",
  [84] = "Strike Price Currency: Bzd (84)",
  [90] = "Strike Price Currency: Sbd (90)",
  [96] = "Strike Price Currency: Bnd (96)",
  [104] = "Strike Price Currency: Mmk (104)",
  [108] = "Strike Price Currency: Bif (108)",
  [116] = "Strike Price Currency: Khr (116)",
  [124] = "Strike Price Currency: Cad (124)",
  [132] = "Strike Price Currency: Cve (132)",
  [136] = "Strike Price Currency: Kyd (136)",
  [144] = "Strike Price Currency: Lkr (144)",
  [152] = "Strike Price Currency: Clp (152)",
  [156] = "Strike Price Currency: Cny (156)",
  [170] = "Strike Price Currency: Cop (170)",
  [174] = "Strike Price Currency: Kmf (174)",
  [188] = "Strike Price Currency: Crc (188)",
  [191] = "Strike Price Currency: Hrk (191)",
  [192] = "Strike Price Currency: Cup (192)",
  [203] = "Strike Price Currency: Czk (203)",
  [208] = "Strike Price Currency: Dkk (208)",
  [214] = "Strike Price Currency: Dop (214)",
  [222] = "Strike Price Currency: Svc (222)",
  [230] = "Strike Price Currency: Etb (230)",
  [232] = "Strike Price Currency: Ern (232)",
  [238] = "Strike Price Currency: Fkp (238)",
  [242] = "Strike Price Currency: Fjd (242)",
  [262] = "Strike Price Currency: Djf (262)",
  [270] = "Strike Price Currency: Gmd (270)",
  [292] = "Strike Price Currency: Gip (292)",
  [320] = "Strike Price Currency: Gtq (320)",
  [324] = "Strike Price Currency: Gnf (324)",
  [328] = "Strike Price Currency: Gyd (328)",
  [332] = "Strike Price Currency: Htg (332)",
  [340] = "Strike Price Currency: Hnl (340)",
  [344] = "Strike Price Currency: Hkd (344)",
  [348] = "Strike Price Currency: Huf (348)",
  [352] = "Strike Price Currency: Isk (352)",
  [356] = "Strike Price Currency: Inr (356)",
  [360] = "Strike Price Currency: Idr (360)",
  [364] = "Strike Price Currency: Irr (364)",
  [368] = "Strike Price Currency: Iqd (368)",
  [376] = "Strike Price Currency: Ils (376)",
  [388] = "Strike Price Currency: Jmd (388)",
  [392] = "Strike Price Currency: Jpy (392)",
  [398] = "Strike Price Currency: Kzt (398)",
  [400] = "Strike Price Currency: Jod (400)",
  [404] = "Strike Price Currency: Kes (404)",
  [408] = "Strike Price Currency: Kpw (408)",
  [410] = "Strike Price Currency: Krw (410)",
  [414] = "Strike Price Currency: Kwd (414)",
  [417] = "Strike Price Currency: Kgs (417)",
  [418] = "Strike Price Currency: Lak (418)",
  [422] = "Strike Price Currency: Lbp (422)",
  [426] = "Strike Price Currency: Lsl (426)",
  [430] = "Strike Price Currency: Lrd (430)",
  [434] = "Strike Price Currency: Lyd (434)",
  [446] = "Strike Price Currency: Mop (446)",
  [454] = "Strike Price Currency: Mwk (454)",
  [458] = "Strike Price Currency: Myr (458)",
  [462] = "Strike Price Currency: Mvr (462)",
  [480] = "Strike Price Currency: Mur (480)",
  [484] = "Strike Price Currency: Mxn (484)",
  [496] = "Strike Price Currency: Mnt (496)",
  [498] = "Strike Price Currency: Mdl (498)",
  [504] = "Strike Price Currency: Mad (504)",
  [512] = "Strike Price Currency: Omr (512)",
  [516] = "Strike Price Currency: Nad (516)",
  [524] = "Strike Price Currency: Npr (524)",
  [532] = "Strike Price Currency: Ang (532)",
  [533] = "Strike Price Currency: Awg (533)",
  [548] = "Strike Price Currency: Vuv (548)",
  [554] = "Strike Price Currency: Nzd (554)",
  [558] = "Strike Price Currency: Nio (558)",
  [566] = "Strike Price Currency: Ngn (566)",
  [578] = "Strike Price Currency: Nok (578)",
  [586] = "Strike Price Currency: Pkr (586)",
  [590] = "Strike Price Currency: Pab (590)",
  [598] = "Strike Price Currency: Pgk (598)",
  [600] = "Strike Price Currency: Pyg (600)",
  [604] = "Strike Price Currency: Pen (604)",
  [608] = "Strike Price Currency: Php (608)",
  [634] = "Strike Price Currency: Qar (634)",
  [643] = "Strike Price Currency: Rub (643)",
  [646] = "Strike Price Currency: Rwf (646)",
  [654] = "Strike Price Currency: Shp (654)",
  [682] = "Strike Price Currency: Sar (682)",
  [690] = "Strike Price Currency: Scr (690)",
  [702] = "Strike Price Currency: Sgd (702)",
  [704] = "Strike Price Currency: Vnd (704)",
  [706] = "Strike Price Currency: Sos (706)",
  [710] = "Strike Price Currency: Zar (710)",
  [728] = "Strike Price Currency: Ssp (728)",
  [748] = "Strike Price Currency: Szl (748)",
  [752] = "Strike Price Currency: Sek (752)",
  [756] = "Strike Price Currency: Chf (756)",
  [760] = "Strike Price Currency: Syp (760)",
  [764] = "Strike Price Currency: Thb (764)",
  [776] = "Strike Price Currency: Top (776)",
  [780] = "Strike Price Currency: Ttd (780)",
  [784] = "Strike Price Currency: Aed (784)",
  [788] = "Strike Price Currency: Tnd (788)",
  [800] = "Strike Price Currency: Ugx (800)",
  [807] = "Strike Price Currency: Mkd (807)",
  [818] = "Strike Price Currency: Egp (818)",
  [826] = "Strike Price Currency: Gbp (826)",
  [834] = "Strike Price Currency: Tzs (834)",
  [840] = "Strike Price Currency: Usd (840)",
  [858] = "Strike Price Currency: Uyu (858)",
  [860] = "Strike Price Currency: Uzs (860)",
  [882] = "Strike Price Currency: Wst (882)",
  [886] = "Strike Price Currency: Yer (886)",
  [901] = "Strike Price Currency: Twd (901)",
  [925] = "Strike Price Currency: Sle (925)",
  [926] = "Strike Price Currency: Ved (926)",
  [927] = "Strike Price Currency: Uyw (927)",
  [928] = "Strike Price Currency: Ves (928)",
  [929] = "Strike Price Currency: Mru (929)",
  [930] = "Strike Price Currency: Stn (930)",
  [931] = "Strike Price Currency: Cuc (931)",
  [932] = "Strike Price Currency: Zwl (932)",
  [933] = "Strike Price Currency: Byn (933)",
  [934] = "Strike Price Currency: Tmt (934)",
  [936] = "Strike Price Currency: Ghs (936)",
  [938] = "Strike Price Currency: Sdg (938)",
  [940] = "Strike Price Currency: Uyi (940)",
  [941] = "Strike Price Currency: Rsd (941)",
  [943] = "Strike Price Currency: Mzn (943)",
  [944] = "Strike Price Currency: Azn (944)",
  [946] = "Strike Price Currency: Ron (946)",
  [947] = "Strike Price Currency: Che (947)",
  [948] = "Strike Price Currency: Chw (948)",
  [949] = "Strike Price Currency: Try (949)",
  [950] = "Strike Price Currency: Xaf (950)",
  [951] = "Strike Price Currency: Xcd (951)",
  [952] = "Strike Price Currency: Xof (952)",
  [953] = "Strike Price Currency: Xpf (953)",
  [955] = "Strike Price Currency: Xba (955)",
  [956] = "Strike Price Currency: Xbb (956)",
  [957] = "Strike Price Currency: Xbc (957)",
  [958] = "Strike Price Currency: Xbd (958)",
  [959] = "Strike Price Currency: Xau (959)",
  [960] = "Strike Price Currency: Xdr (960)",
  [961] = "Strike Price Currency: Xag (961)",
  [962] = "Strike Price Currency: Xpt (962)",
  [963] = "Strike Price Currency: Xts (963)",
  [964] = "Strike Price Currency: Xpd (964)",
  [965] = "Strike Price Currency: Xua (965)",
  [967] = "Strike Price Currency: Zmw (967)",
  [968] = "Strike Price Currency: Srd (968)",
  [969] = "Strike Price Currency: Mga (969)",
  [970] = "Strike Price Currency: Cou (970)",
  [971] = "Strike Price Currency: Afn (971)",
  [972] = "Strike Price Currency: Tjs (972)",
  [973] = "Strike Price Currency: Aoa (973)",
  [975] = "Strike Price Currency: Bgn (975)",
  [976] = "Strike Price Currency: Cdf (976)",
  [977] = "Strike Price Currency: Bam (977)",
  [978] = "Strike Price Currency: Eur (978)",
  [979] = "Strike Price Currency: Mxv (979)",
  [980] = "Strike Price Currency: Uah (980)",
  [981] = "Strike Price Currency: Gel (981)",
  [984] = "Strike Price Currency: Bov (984)",
  [985] = "Strike Price Currency: Pln (985)",
  [986] = "Strike Price Currency: Brl (986)",
  [990] = "Strike Price Currency: Clf (990)",
  [994] = "Strike Price Currency: Xsu (994)",
  [997] = "Strike Price Currency: Usn (997)",
  [999] = "Strike Price Currency: Xxx (999)",
}

gpw_wse_replayfulldepth_wats_v1_7_6_20.strike_price_currency.display = function(value)
  return gpw_wse_replayfulldepth_wats_v1_7_6_20.strike_price_currency.labels[value] or "Strike Price Currency: Unknown("..value..")"
end

-- Dissect: Strike Price Currency
gpw_wse_replayfulldepth_wats_v1_7_6_20.strike_price_currency.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.strike_price_currency.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.strike_price_currency.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.strike_price_currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.strike_price_currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Subscription Right: The positive field value (true) informs that the instruments are traded the
-- first time after determining the subscription right

gpw_wse_replayfulldepth_wats_v1_7_6_20.subscription_right = {}

-- Size: Subscription Right
gpw_wse_replayfulldepth_wats_v1_7_6_20.subscription_right.size = 1

-- Parse: Subscription Right
gpw_wse_replayfulldepth_wats_v1_7_6_20.subscription_right.parse = TvbRange.uint

-- Display: Subscription Right
gpw_wse_replayfulldepth_wats_v1_7_6_20.subscription_right.display = function(value)
  return "Subscription Right: "..value
end

-- Dissect: Subscription Right
gpw_wse_replayfulldepth_wats_v1_7_6_20.subscription_right.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.subscription_right.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.subscription_right.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.subscription_right.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.subscription_right, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Suspended: Is instrument suspended

gpw_wse_replayfulldepth_wats_v1_7_6_20.suspended = {}

-- Size: Suspended
gpw_wse_replayfulldepth_wats_v1_7_6_20.suspended.size = 1

-- Parse: Suspended
gpw_wse_replayfulldepth_wats_v1_7_6_20.suspended.parse = TvbRange.uint

-- Display: Suspended
gpw_wse_replayfulldepth_wats_v1_7_6_20.suspended.display = function(value)
  return "Suspended: "..value
end

-- Dissect: Suspended
gpw_wse_replayfulldepth_wats_v1_7_6_20.suspended.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.suspended.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.suspended.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.suspended.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.suspended, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Text: News text

gpw_wse_replayfulldepth_wats_v1_7_6_20.text = {}

-- Size: Text
gpw_wse_replayfulldepth_wats_v1_7_6_20.text.size = 800

-- Parse: Text
gpw_wse_replayfulldepth_wats_v1_7_6_20.text.parse = TvbRange.string

-- Display: Text
gpw_wse_replayfulldepth_wats_v1_7_6_20.text.display = function(value)
  return "Text: "..value
end

-- Dissect: Text
gpw_wse_replayfulldepth_wats_v1_7_6_20.text.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.text.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.text.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.text.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.text, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Theta: Value of Theta indicator from the current session

gpw_wse_replayfulldepth_wats_v1_7_6_20.theta = {}

-- Size: Theta
gpw_wse_replayfulldepth_wats_v1_7_6_20.theta.size = 8

-- Parse: Theta
gpw_wse_replayfulldepth_wats_v1_7_6_20.theta.parse = TvbRange.le_int64

-- Display: Theta
gpw_wse_replayfulldepth_wats_v1_7_6_20.theta.display = function(value)
  return "Theta: "..value
end

-- Translate: Theta
gpw_wse_replayfulldepth_wats_v1_7_6_20.theta.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Theta
gpw_wse_replayfulldepth_wats_v1_7_6_20.theta.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.theta.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.theta.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.theta.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.theta.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.theta, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Threshold Max: upper threshold for leveraged instruments

gpw_wse_replayfulldepth_wats_v1_7_6_20.threshold_max = {}

-- Size: Threshold Max
gpw_wse_replayfulldepth_wats_v1_7_6_20.threshold_max.size = 8

-- Parse: Threshold Max
gpw_wse_replayfulldepth_wats_v1_7_6_20.threshold_max.parse = TvbRange.le_int64

-- Display: Threshold Max
gpw_wse_replayfulldepth_wats_v1_7_6_20.threshold_max.display = function(value)
  return "Threshold Max: "..value
end

-- Translate: Threshold Max
gpw_wse_replayfulldepth_wats_v1_7_6_20.threshold_max.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Threshold Max
gpw_wse_replayfulldepth_wats_v1_7_6_20.threshold_max.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.threshold_max.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.threshold_max.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.threshold_max.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.threshold_max.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.threshold_max, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Threshold Min: lower threshold for leveraged instruments

gpw_wse_replayfulldepth_wats_v1_7_6_20.threshold_min = {}

-- Size: Threshold Min
gpw_wse_replayfulldepth_wats_v1_7_6_20.threshold_min.size = 8

-- Parse: Threshold Min
gpw_wse_replayfulldepth_wats_v1_7_6_20.threshold_min.parse = TvbRange.le_int64

-- Display: Threshold Min
gpw_wse_replayfulldepth_wats_v1_7_6_20.threshold_min.display = function(value)
  return "Threshold Min: "..value
end

-- Translate: Threshold Min
gpw_wse_replayfulldepth_wats_v1_7_6_20.threshold_min.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Threshold Min
gpw_wse_replayfulldepth_wats_v1_7_6_20.threshold_min.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.threshold_min.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.threshold_min.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.threshold_min.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.threshold_min.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.threshold_min, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tick Size: Size of the tick

gpw_wse_replayfulldepth_wats_v1_7_6_20.tick_size = {}

-- Size: Tick Size
gpw_wse_replayfulldepth_wats_v1_7_6_20.tick_size.size = 8

-- Parse: Tick Size
gpw_wse_replayfulldepth_wats_v1_7_6_20.tick_size.parse = TvbRange.le_int64

-- Display: Tick Size
gpw_wse_replayfulldepth_wats_v1_7_6_20.tick_size.display = function(value)
  return "Tick Size: "..value
end

-- Translate: Tick Size
gpw_wse_replayfulldepth_wats_v1_7_6_20.tick_size.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Tick Size
gpw_wse_replayfulldepth_wats_v1_7_6_20.tick_size.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.tick_size.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.tick_size.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.tick_size.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.tick_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.tick_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tick Table Id

gpw_wse_replayfulldepth_wats_v1_7_6_20.tick_table_id = {}

-- Size: Tick Table Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.tick_table_id.size = 4

-- Parse: Tick Table Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.tick_table_id.parse = TvbRange.le_uint

-- Display: Tick Table Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.tick_table_id.display = function(value)
  return "Tick Table Id: "..value
end

-- Dissect: Tick Table Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.tick_table_id.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.tick_table_id.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.tick_table_id.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.tick_table_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.tick_table_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp: Exact date and time of the event, in nanoseconds since the Unix epoch. Section 12.1
-- states the zone, that GPW WATS runs on UTC time, and the worked example of section 6.1.4.2 states
-- the unit, 1717902001730705137 being 9 June 2024

gpw_wse_replayfulldepth_wats_v1_7_6_20.timestamp = {}

-- Size: Timestamp
gpw_wse_replayfulldepth_wats_v1_7_6_20.timestamp.size = 8

-- Parse: Timestamp
gpw_wse_replayfulldepth_wats_v1_7_6_20.timestamp.parse = TvbRange.le_uint64

-- Dissect: Timestamp
gpw_wse_replayfulldepth_wats_v1_7_6_20.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.timestamp.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.timestamp
  if gpw_wse_replayfulldepth_wats_v1_7_6_20.timestamp_format == 3 then field = omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.timestamp_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Title: News title, unique per message

gpw_wse_replayfulldepth_wats_v1_7_6_20.title = {}

-- Size: Title
gpw_wse_replayfulldepth_wats_v1_7_6_20.title.size = 80

-- Parse: Title
gpw_wse_replayfulldepth_wats_v1_7_6_20.title.parse = TvbRange.string

-- Display: Title
gpw_wse_replayfulldepth_wats_v1_7_6_20.title.display = function(value)
  return "Title: "..value
end

-- Dissect: Title
gpw_wse_replayfulldepth_wats_v1_7_6_20.title.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.title.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.title.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.title.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.title, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Total: Total number of news entries

gpw_wse_replayfulldepth_wats_v1_7_6_20.total = {}

-- Size: Total
gpw_wse_replayfulldepth_wats_v1_7_6_20.total.size = 1

-- Parse: Total
gpw_wse_replayfulldepth_wats_v1_7_6_20.total.parse = TvbRange.uint

-- Display: Total
gpw_wse_replayfulldepth_wats_v1_7_6_20.total.display = function(value)
  return "Total: "..value
end

-- Dissect: Total
gpw_wse_replayfulldepth_wats_v1_7_6_20.total.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.total.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.total.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.total.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.total, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Total Buy Quantity At Imp

gpw_wse_replayfulldepth_wats_v1_7_6_20.total_buy_quantity_at_imp = {}

-- Size: Total Buy Quantity At Imp
gpw_wse_replayfulldepth_wats_v1_7_6_20.total_buy_quantity_at_imp.size = 8

-- Parse: Total Buy Quantity At Imp
gpw_wse_replayfulldepth_wats_v1_7_6_20.total_buy_quantity_at_imp.parse = TvbRange.le_uint64

-- Display: Total Buy Quantity At Imp
gpw_wse_replayfulldepth_wats_v1_7_6_20.total_buy_quantity_at_imp.display = function(value)
  return "Total Buy Quantity At Imp: "..value
end

-- Dissect: Total Buy Quantity At Imp
gpw_wse_replayfulldepth_wats_v1_7_6_20.total_buy_quantity_at_imp.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.total_buy_quantity_at_imp.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.total_buy_quantity_at_imp.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.total_buy_quantity_at_imp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.total_buy_quantity_at_imp, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Total Sell Quantity At Imp

gpw_wse_replayfulldepth_wats_v1_7_6_20.total_sell_quantity_at_imp = {}

-- Size: Total Sell Quantity At Imp
gpw_wse_replayfulldepth_wats_v1_7_6_20.total_sell_quantity_at_imp.size = 8

-- Parse: Total Sell Quantity At Imp
gpw_wse_replayfulldepth_wats_v1_7_6_20.total_sell_quantity_at_imp.parse = TvbRange.le_uint64

-- Display: Total Sell Quantity At Imp
gpw_wse_replayfulldepth_wats_v1_7_6_20.total_sell_quantity_at_imp.display = function(value)
  return "Total Sell Quantity At Imp: "..value
end

-- Dissect: Total Sell Quantity At Imp
gpw_wse_replayfulldepth_wats_v1_7_6_20.total_sell_quantity_at_imp.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.total_sell_quantity_at_imp.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.total_sell_quantity_at_imp.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.total_sell_quantity_at_imp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.total_sell_quantity_at_imp, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Total Value: Total transaction value

gpw_wse_replayfulldepth_wats_v1_7_6_20.total_value = {}

-- Size: Total Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.total_value.size = 8

-- Parse: Total Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.total_value.parse = TvbRange.le_int64

-- Display: Total Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.total_value.display = function(value)
  return "Total Value: "..value
end

-- Translate: Total Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.total_value.translate = function(raw)
  return raw:tonumber()/100
end

-- Dissect: Total Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.total_value.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.total_value.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.total_value.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.total_value.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.total_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.total_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Total Volume: Total transaction volume

gpw_wse_replayfulldepth_wats_v1_7_6_20.total_volume = {}

-- Size: Total Volume
gpw_wse_replayfulldepth_wats_v1_7_6_20.total_volume.size = 8

-- Parse: Total Volume
gpw_wse_replayfulldepth_wats_v1_7_6_20.total_volume.parse = TvbRange.le_uint64

-- Display: Total Volume
gpw_wse_replayfulldepth_wats_v1_7_6_20.total_volume.display = function(value)
  return "Total Volume: "..value
end

-- Dissect: Total Volume
gpw_wse_replayfulldepth_wats_v1_7_6_20.total_volume.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.total_volume.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.total_volume.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.total_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.total_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Dynamic Collar Table Id: Collar table ID

gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_dynamic_collar_table_id = {}

-- Size: Trade Dynamic Collar Table Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_dynamic_collar_table_id.size = 4

-- Parse: Trade Dynamic Collar Table Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_dynamic_collar_table_id.parse = TvbRange.le_uint

-- Display: Trade Dynamic Collar Table Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_dynamic_collar_table_id.display = function(value)
  return "Trade Dynamic Collar Table Id: "..value
end

-- Dissect: Trade Dynamic Collar Table Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_dynamic_collar_table_id.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_dynamic_collar_table_id.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_dynamic_collar_table_id.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_dynamic_collar_table_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.trade_dynamic_collar_table_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Id: ID of the trade

gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_id = {}

-- Size: Trade Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_id.size = 4

-- Parse: Trade Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_id.parse = TvbRange.le_uint

-- Display: Trade Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_id.display = function(value)
  return "Trade Id: "..value
end

-- Dissect: Trade Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_id.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_id.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_id.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.trade_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Nominal Value: Nominal value

gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_nominal_value = {}

-- Size: Trade Nominal Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_nominal_value.size = 8

-- Parse: Trade Nominal Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_nominal_value.parse = TvbRange.le_int64

-- Display: Trade Nominal Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_nominal_value.display = function(value)
  return "Trade Nominal Value: "..value
end

-- Translate: Trade Nominal Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_nominal_value.translate = function(raw)
  return raw:tonumber()/100
end

-- Dissect: Trade Nominal Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_nominal_value.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_nominal_value.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_nominal_value.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_nominal_value.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_nominal_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.trade_nominal_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Settlement Value: Settlement value

gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_settlement_value = {}

-- Size: Trade Settlement Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_settlement_value.size = 8

-- Parse: Trade Settlement Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_settlement_value.parse = TvbRange.le_int64

-- Display: Trade Settlement Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_settlement_value.display = function(value)
  return "Trade Settlement Value: "..value
end

-- Translate: Trade Settlement Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_settlement_value.translate = function(raw)
  return raw:tonumber()/100
end

-- Dissect: Trade Settlement Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_settlement_value.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_settlement_value.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_settlement_value.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_settlement_value.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_settlement_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.trade_settlement_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Static Collar Table Id: Collar table ID

gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_static_collar_table_id = {}

-- Size: Trade Static Collar Table Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_static_collar_table_id.size = 4

-- Parse: Trade Static Collar Table Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_static_collar_table_id.parse = TvbRange.le_uint

-- Display: Trade Static Collar Table Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_static_collar_table_id.display = function(value)
  return "Trade Static Collar Table Id: "..value
end

-- Dissect: Trade Static Collar Table Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_static_collar_table_id.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_static_collar_table_id.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_static_collar_table_id.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_static_collar_table_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.trade_static_collar_table_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade To Be Cleared: Code to identify whether the transaction will be cleared

gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_to_be_cleared = {}

-- Size: Trade To Be Cleared
gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_to_be_cleared.size = 1

-- Parse: Trade To Be Cleared
gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_to_be_cleared.parse = TvbRange.uint

-- Display: Trade To Be Cleared
gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_to_be_cleared.display = function(value)
  return "Trade To Be Cleared: "..value
end

-- Dissect: Trade To Be Cleared
gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_to_be_cleared.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_to_be_cleared.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_to_be_cleared.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_to_be_cleared.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.trade_to_be_cleared, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Currency

gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_currency = {}

-- Size: Trading Currency
gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_currency.size = 2

-- Parse: Trading Currency
gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_currency.parse = TvbRange.le_uint

-- Display: Trading Currency
gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_currency.labels = {
  [8] = "Trading Currency: All (8)",
  [12] = "Trading Currency: Dzd (12)",
  [32] = "Trading Currency: Ars (32)",
  [36] = "Trading Currency: Aud (36)",
  [44] = "Trading Currency: Bsd (44)",
  [48] = "Trading Currency: Bhd (48)",
  [50] = "Trading Currency: Bdt (50)",
  [51] = "Trading Currency: Amd (51)",
  [52] = "Trading Currency: Bbd (52)",
  [60] = "Trading Currency: Bmd (60)",
  [64] = "Trading Currency: Btn (64)",
  [68] = "Trading Currency: Bob (68)",
  [72] = "Trading Currency: Bwp (72)",
  [84] = "Trading Currency: Bzd (84)",
  [90] = "Trading Currency: Sbd (90)",
  [96] = "Trading Currency: Bnd (96)",
  [104] = "Trading Currency: Mmk (104)",
  [108] = "Trading Currency: Bif (108)",
  [116] = "Trading Currency: Khr (116)",
  [124] = "Trading Currency: Cad (124)",
  [132] = "Trading Currency: Cve (132)",
  [136] = "Trading Currency: Kyd (136)",
  [144] = "Trading Currency: Lkr (144)",
  [152] = "Trading Currency: Clp (152)",
  [156] = "Trading Currency: Cny (156)",
  [170] = "Trading Currency: Cop (170)",
  [174] = "Trading Currency: Kmf (174)",
  [188] = "Trading Currency: Crc (188)",
  [191] = "Trading Currency: Hrk (191)",
  [192] = "Trading Currency: Cup (192)",
  [203] = "Trading Currency: Czk (203)",
  [208] = "Trading Currency: Dkk (208)",
  [214] = "Trading Currency: Dop (214)",
  [222] = "Trading Currency: Svc (222)",
  [230] = "Trading Currency: Etb (230)",
  [232] = "Trading Currency: Ern (232)",
  [238] = "Trading Currency: Fkp (238)",
  [242] = "Trading Currency: Fjd (242)",
  [262] = "Trading Currency: Djf (262)",
  [270] = "Trading Currency: Gmd (270)",
  [292] = "Trading Currency: Gip (292)",
  [320] = "Trading Currency: Gtq (320)",
  [324] = "Trading Currency: Gnf (324)",
  [328] = "Trading Currency: Gyd (328)",
  [332] = "Trading Currency: Htg (332)",
  [340] = "Trading Currency: Hnl (340)",
  [344] = "Trading Currency: Hkd (344)",
  [348] = "Trading Currency: Huf (348)",
  [352] = "Trading Currency: Isk (352)",
  [356] = "Trading Currency: Inr (356)",
  [360] = "Trading Currency: Idr (360)",
  [364] = "Trading Currency: Irr (364)",
  [368] = "Trading Currency: Iqd (368)",
  [376] = "Trading Currency: Ils (376)",
  [388] = "Trading Currency: Jmd (388)",
  [392] = "Trading Currency: Jpy (392)",
  [398] = "Trading Currency: Kzt (398)",
  [400] = "Trading Currency: Jod (400)",
  [404] = "Trading Currency: Kes (404)",
  [408] = "Trading Currency: Kpw (408)",
  [410] = "Trading Currency: Krw (410)",
  [414] = "Trading Currency: Kwd (414)",
  [417] = "Trading Currency: Kgs (417)",
  [418] = "Trading Currency: Lak (418)",
  [422] = "Trading Currency: Lbp (422)",
  [426] = "Trading Currency: Lsl (426)",
  [430] = "Trading Currency: Lrd (430)",
  [434] = "Trading Currency: Lyd (434)",
  [446] = "Trading Currency: Mop (446)",
  [454] = "Trading Currency: Mwk (454)",
  [458] = "Trading Currency: Myr (458)",
  [462] = "Trading Currency: Mvr (462)",
  [480] = "Trading Currency: Mur (480)",
  [484] = "Trading Currency: Mxn (484)",
  [496] = "Trading Currency: Mnt (496)",
  [498] = "Trading Currency: Mdl (498)",
  [504] = "Trading Currency: Mad (504)",
  [512] = "Trading Currency: Omr (512)",
  [516] = "Trading Currency: Nad (516)",
  [524] = "Trading Currency: Npr (524)",
  [532] = "Trading Currency: Ang (532)",
  [533] = "Trading Currency: Awg (533)",
  [548] = "Trading Currency: Vuv (548)",
  [554] = "Trading Currency: Nzd (554)",
  [558] = "Trading Currency: Nio (558)",
  [566] = "Trading Currency: Ngn (566)",
  [578] = "Trading Currency: Nok (578)",
  [586] = "Trading Currency: Pkr (586)",
  [590] = "Trading Currency: Pab (590)",
  [598] = "Trading Currency: Pgk (598)",
  [600] = "Trading Currency: Pyg (600)",
  [604] = "Trading Currency: Pen (604)",
  [608] = "Trading Currency: Php (608)",
  [634] = "Trading Currency: Qar (634)",
  [643] = "Trading Currency: Rub (643)",
  [646] = "Trading Currency: Rwf (646)",
  [654] = "Trading Currency: Shp (654)",
  [682] = "Trading Currency: Sar (682)",
  [690] = "Trading Currency: Scr (690)",
  [702] = "Trading Currency: Sgd (702)",
  [704] = "Trading Currency: Vnd (704)",
  [706] = "Trading Currency: Sos (706)",
  [710] = "Trading Currency: Zar (710)",
  [728] = "Trading Currency: Ssp (728)",
  [748] = "Trading Currency: Szl (748)",
  [752] = "Trading Currency: Sek (752)",
  [756] = "Trading Currency: Chf (756)",
  [760] = "Trading Currency: Syp (760)",
  [764] = "Trading Currency: Thb (764)",
  [776] = "Trading Currency: Top (776)",
  [780] = "Trading Currency: Ttd (780)",
  [784] = "Trading Currency: Aed (784)",
  [788] = "Trading Currency: Tnd (788)",
  [800] = "Trading Currency: Ugx (800)",
  [807] = "Trading Currency: Mkd (807)",
  [818] = "Trading Currency: Egp (818)",
  [826] = "Trading Currency: Gbp (826)",
  [834] = "Trading Currency: Tzs (834)",
  [840] = "Trading Currency: Usd (840)",
  [858] = "Trading Currency: Uyu (858)",
  [860] = "Trading Currency: Uzs (860)",
  [882] = "Trading Currency: Wst (882)",
  [886] = "Trading Currency: Yer (886)",
  [901] = "Trading Currency: Twd (901)",
  [925] = "Trading Currency: Sle (925)",
  [926] = "Trading Currency: Ved (926)",
  [927] = "Trading Currency: Uyw (927)",
  [928] = "Trading Currency: Ves (928)",
  [929] = "Trading Currency: Mru (929)",
  [930] = "Trading Currency: Stn (930)",
  [931] = "Trading Currency: Cuc (931)",
  [932] = "Trading Currency: Zwl (932)",
  [933] = "Trading Currency: Byn (933)",
  [934] = "Trading Currency: Tmt (934)",
  [936] = "Trading Currency: Ghs (936)",
  [938] = "Trading Currency: Sdg (938)",
  [940] = "Trading Currency: Uyi (940)",
  [941] = "Trading Currency: Rsd (941)",
  [943] = "Trading Currency: Mzn (943)",
  [944] = "Trading Currency: Azn (944)",
  [946] = "Trading Currency: Ron (946)",
  [947] = "Trading Currency: Che (947)",
  [948] = "Trading Currency: Chw (948)",
  [949] = "Trading Currency: Try (949)",
  [950] = "Trading Currency: Xaf (950)",
  [951] = "Trading Currency: Xcd (951)",
  [952] = "Trading Currency: Xof (952)",
  [953] = "Trading Currency: Xpf (953)",
  [955] = "Trading Currency: Xba (955)",
  [956] = "Trading Currency: Xbb (956)",
  [957] = "Trading Currency: Xbc (957)",
  [958] = "Trading Currency: Xbd (958)",
  [959] = "Trading Currency: Xau (959)",
  [960] = "Trading Currency: Xdr (960)",
  [961] = "Trading Currency: Xag (961)",
  [962] = "Trading Currency: Xpt (962)",
  [963] = "Trading Currency: Xts (963)",
  [964] = "Trading Currency: Xpd (964)",
  [965] = "Trading Currency: Xua (965)",
  [967] = "Trading Currency: Zmw (967)",
  [968] = "Trading Currency: Srd (968)",
  [969] = "Trading Currency: Mga (969)",
  [970] = "Trading Currency: Cou (970)",
  [971] = "Trading Currency: Afn (971)",
  [972] = "Trading Currency: Tjs (972)",
  [973] = "Trading Currency: Aoa (973)",
  [975] = "Trading Currency: Bgn (975)",
  [976] = "Trading Currency: Cdf (976)",
  [977] = "Trading Currency: Bam (977)",
  [978] = "Trading Currency: Eur (978)",
  [979] = "Trading Currency: Mxv (979)",
  [980] = "Trading Currency: Uah (980)",
  [981] = "Trading Currency: Gel (981)",
  [984] = "Trading Currency: Bov (984)",
  [985] = "Trading Currency: Pln (985)",
  [986] = "Trading Currency: Brl (986)",
  [990] = "Trading Currency: Clf (990)",
  [994] = "Trading Currency: Xsu (994)",
  [997] = "Trading Currency: Usn (997)",
  [999] = "Trading Currency: Xxx (999)",
}

gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_currency.display = function(value)
  return gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_currency.labels[value] or "Trading Currency: Unknown("..value..")"
end

-- Dissect: Trading Currency
gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_currency.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_currency.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_currency.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.trading_currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Phase Id

gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_id = {}

-- Size: Trading Phase Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_id.size = 4

-- Parse: Trading Phase Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_id.parse = TvbRange.le_uint

-- Display: Trading Phase Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_id.display = function(value)
  return "Trading Phase Id: "..value
end

-- Dissect: Trading Phase Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_id.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_id.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_id.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.trading_phase_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Phase Max Block Settlement Cycle: Max settlement cycle for block transactions

gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_max_block_settlement_cycle = {}

-- Size: Trading Phase Max Block Settlement Cycle
gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_max_block_settlement_cycle.size = 1

-- Parse: Trading Phase Max Block Settlement Cycle
gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_max_block_settlement_cycle.parse = TvbRange.uint

-- Display: Trading Phase Max Block Settlement Cycle
gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_max_block_settlement_cycle.display = function(value)
  return "Trading Phase Max Block Settlement Cycle: "..value
end

-- Dissect: Trading Phase Max Block Settlement Cycle
gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_max_block_settlement_cycle.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_max_block_settlement_cycle.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_max_block_settlement_cycle.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_max_block_settlement_cycle.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.trading_phase_max_block_settlement_cycle, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Phase Settlement Cycle: Settlement cycle for transactions made during a continuous phase

gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_settlement_cycle = {}

-- Size: Trading Phase Settlement Cycle
gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_settlement_cycle.size = 1

-- Parse: Trading Phase Settlement Cycle
gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_settlement_cycle.parse = TvbRange.uint

-- Display: Trading Phase Settlement Cycle
gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_settlement_cycle.display = function(value)
  return "Trading Phase Settlement Cycle: "..value
end

-- Dissect: Trading Phase Settlement Cycle
gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_settlement_cycle.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_settlement_cycle.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_settlement_cycle.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_settlement_cycle.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.trading_phase_settlement_cycle, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Phase Start Time

gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_start_time = {}

-- Size: Trading Phase Start Time
gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_start_time.size = 8

-- Parse: Trading Phase Start Time
gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_start_time.parse = TvbRange.le_uint64

-- Dissect: Trading Phase Start Time
gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_start_time.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_start_time.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_start_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.trading_phase_start_time
  if gpw_wse_replayfulldepth_wats_v1_7_6_20.timestamp_format == 3 then field = omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.trading_phase_start_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Trading Phase Type: Type of matching algorithm

gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_type = {}

-- Size: Trading Phase Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_type.size = 1

-- Parse: Trading Phase Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_type.parse = TvbRange.uint

-- Display: Trading Phase Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_type.labels = {
  [1] = "Trading Phase Type: Continuous Price Time (1)",
  [2] = "Trading Phase Type: Continuous Ref Price Time (2)",
  [3] = "Trading Phase Type: Continuous Last Auction Time (3)",
  [4] = "Trading Phase Type: Auction Opening (4)",
  [5] = "Trading Phase Type: Block Exact Matching (5)",
  [6] = "Trading Phase Type: No Trading Closed (6)",
  [7] = "Trading Phase Type: Uncrossing (7)",
  [8] = "Trading Phase Type: Auction Closing (8)",
  [9] = "Trading Phase Type: Auction Intraday (9)",
  [10] = "Trading Phase Type: Auction Volatility Static (10)",
  [11] = "Trading Phase Type: Auction Volatility Dynamic (11)",
  [12] = "Trading Phase Type: Auction Extended Volatility Static (12)",
  [13] = "Trading Phase Type: Auction Extended Volatility Dynamic (13)",
  [14] = "Trading Phase Type: No Trading Early Monitoring (14)",
  [15] = "Trading Phase Type: No Trading Late Monitoring (15)",
  [16] = "Trading Phase Type: Hybrid (16)",
  [17] = "Trading Phase Type: Hybrid Buy Only (17)",
  [18] = "Trading Phase Type: Hybrid Pre Trade (18)",
  [19] = "Trading Phase Type: Unsuspension Auction (19)",
  [20] = "Trading Phase Type: Ipo (20)",
  [21] = "Trading Phase Type: Tender Offer (21)",
  [22] = "Trading Phase Type: Hybrid Pre Trade Buy Only (22)",
  [23] = "Trading Phase Type: Distribution (23)",
}

gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_type.display = function(value)
  return gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_type.labels[value] or "Trading Phase Type: Unknown("..value..")"
end

-- Dissect: Trading Phase Type
gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_type.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_type.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_type.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.trading_phase_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Schedule Id

gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_schedule_id = {}

-- Size: Trading Schedule Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_schedule_id.size = 4

-- Parse: Trading Schedule Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_schedule_id.parse = TvbRange.le_uint

-- Display: Trading Schedule Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_schedule_id.display = function(value)
  return "Trading Schedule Id: "..value
end

-- Dissect: Trading Schedule Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_schedule_id.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_schedule_id.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_schedule_id.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_schedule_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.trading_schedule_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Session Event: Identifies an event related to the trading status of a trading session

gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_session_event = {}

-- Size: Trading Session Event
gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_session_event.size = 1

-- Parse: Trading Session Event
gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_session_event.parse = TvbRange.uint

-- Display: Trading Session Event
gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_session_event.labels = {
  [1] = "Trading Session Event: Na (1)",
  [2] = "Trading Session Event: Start Of Technical Session (2)",
  [3] = "Trading Session Event: End Of Technical Session (3)",
  [4] = "Trading Session Event: Initial Reference Data Start (4)",
  [5] = "Trading Session Event: Initial Reference Data End (5)",
  [6] = "Trading Session Event: Previous Day Restate Start (6)",
  [7] = "Trading Session Event: Previous Day Restate End (7)",
  [8] = "Trading Session Event: Next Session Reference Data Start (8)",
  [9] = "Trading Session Event: Next Session Reference Data End (9)",
  [12] = "Trading Session Event: Start Of Trading Session Mic (12)",
  [13] = "Trading Session Event: End Of Trading Session Mic (13)",
}

gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_session_event.display = function(value)
  return gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_session_event.labels[value] or "Trading Session Event: Unknown("..value..")"
end

-- Dissect: Trading Session Event
gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_session_event.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_session_event.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_session_event.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_session_event.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.trading_session_event, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Timestamp: Date and time when the transaction was executed

gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_timestamp = {}

-- Size: Trading Timestamp
gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_timestamp.size = 8

-- Parse: Trading Timestamp
gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_timestamp.parse = TvbRange.le_uint64

-- Dissect: Trading Timestamp
gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_timestamp.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_timestamp.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.trading_timestamp
  if gpw_wse_replayfulldepth_wats_v1_7_6_20.timestamp_format == 3 then field = omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.trading_timestamp_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Trading Value: Value of trading in the instruments from the given index

gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_value = {}

-- Size: Trading Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_value.size = 8

-- Parse: Trading Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_value.parse = TvbRange.le_int64

-- Display: Trading Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_value.display = function(value)
  return "Trading Value: "..value
end

-- Translate: Trading Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_value.translate = function(raw)
  return raw:tonumber()/100
end

-- Dissect: Trading Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_value.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_value.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_value.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_value.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.trading_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Value Currency: The field comprises the trading value expressed in trading currency

gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_value_currency = {}

-- Size: Trading Value Currency
gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_value_currency.size = 8

-- Parse: Trading Value Currency
gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_value_currency.parse = TvbRange.le_int64

-- Display: Trading Value Currency
gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_value_currency.display = function(value)
  return "Trading Value Currency: "..value
end

-- Translate: Trading Value Currency
gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_value_currency.translate = function(raw)
  return raw:tonumber()/100
end

-- Dissect: Trading Value Currency
gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_value_currency.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_value_currency.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_value_currency.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_value_currency.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_value_currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.trading_value_currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Uncrossing: True if the phase includes an uncrossing

gpw_wse_replayfulldepth_wats_v1_7_6_20.uncrossing = {}

-- Size: Uncrossing
gpw_wse_replayfulldepth_wats_v1_7_6_20.uncrossing.size = 1

-- Parse: Uncrossing
gpw_wse_replayfulldepth_wats_v1_7_6_20.uncrossing.parse = TvbRange.uint

-- Display: Uncrossing
gpw_wse_replayfulldepth_wats_v1_7_6_20.uncrossing.display = function(value)
  return "Uncrossing: "..value
end

-- Dissect: Uncrossing
gpw_wse_replayfulldepth_wats_v1_7_6_20.uncrossing.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.uncrossing.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.uncrossing.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.uncrossing.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.uncrossing, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Instrument Id: Identifier of the underlying instrument

gpw_wse_replayfulldepth_wats_v1_7_6_20.underlying_instrument_id = {}

-- Size: Underlying Instrument Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.underlying_instrument_id.size = 4

-- Parse: Underlying Instrument Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.underlying_instrument_id.parse = TvbRange.le_uint

-- Display: Underlying Instrument Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.underlying_instrument_id.display = function(value)
  return "Underlying Instrument Id: "..value
end

-- Dissect: Underlying Instrument Id
gpw_wse_replayfulldepth_wats_v1_7_6_20.underlying_instrument_id.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.underlying_instrument_id.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.underlying_instrument_id.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.underlying_instrument_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.underlying_instrument_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Upper: Value of the upper Price collar

gpw_wse_replayfulldepth_wats_v1_7_6_20.upper = {}

-- Size: Upper
gpw_wse_replayfulldepth_wats_v1_7_6_20.upper.size = 8

-- Parse: Upper
gpw_wse_replayfulldepth_wats_v1_7_6_20.upper.parse = TvbRange.le_int64

-- Display: Upper
gpw_wse_replayfulldepth_wats_v1_7_6_20.upper.display = function(value)
  return "Upper: "..value
end

-- Translate: Upper
gpw_wse_replayfulldepth_wats_v1_7_6_20.upper.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Upper
gpw_wse_replayfulldepth_wats_v1_7_6_20.upper.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.upper.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.upper.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.upper.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.upper.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.upper, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Upper Ask: Value of the upper ask Price collar

gpw_wse_replayfulldepth_wats_v1_7_6_20.upper_ask = {}

-- Size: Upper Ask
gpw_wse_replayfulldepth_wats_v1_7_6_20.upper_ask.size = 8

-- Parse: Upper Ask
gpw_wse_replayfulldepth_wats_v1_7_6_20.upper_ask.parse = TvbRange.le_int64

-- Display: Upper Ask
gpw_wse_replayfulldepth_wats_v1_7_6_20.upper_ask.display = function(value)
  return "Upper Ask: "..value
end

-- Translate: Upper Ask
gpw_wse_replayfulldepth_wats_v1_7_6_20.upper_ask.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Upper Ask
gpw_wse_replayfulldepth_wats_v1_7_6_20.upper_ask.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.upper_ask.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.upper_ask.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.upper_ask.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.upper_ask.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.upper_ask, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Upper Bid: Value of the upper bid Price collar

gpw_wse_replayfulldepth_wats_v1_7_6_20.upper_bid = {}

-- Size: Upper Bid
gpw_wse_replayfulldepth_wats_v1_7_6_20.upper_bid.size = 8

-- Parse: Upper Bid
gpw_wse_replayfulldepth_wats_v1_7_6_20.upper_bid.parse = TvbRange.le_int64

-- Display: Upper Bid
gpw_wse_replayfulldepth_wats_v1_7_6_20.upper_bid.display = function(value)
  return "Upper Bid: "..value
end

-- Translate: Upper Bid
gpw_wse_replayfulldepth_wats_v1_7_6_20.upper_bid.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Upper Bid
gpw_wse_replayfulldepth_wats_v1_7_6_20.upper_bid.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.upper_bid.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.upper_bid.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.upper_bid.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.upper_bid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.upper_bid, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Us Indicator: Identifier of the us indicator

gpw_wse_replayfulldepth_wats_v1_7_6_20.us_indicator = {}

-- Size: Us Indicator
gpw_wse_replayfulldepth_wats_v1_7_6_20.us_indicator.size = 1

-- Parse: Us Indicator
gpw_wse_replayfulldepth_wats_v1_7_6_20.us_indicator.parse = TvbRange.uint

-- Display: Us Indicator
gpw_wse_replayfulldepth_wats_v1_7_6_20.us_indicator.labels = {
  [1] = "Us Indicator: Not Applicable (1)",
  [2] = "Us Indicator: Regulation S (2)",
  [3] = "Us Indicator: Regulation S Plus Rule 144a (3)",
}

gpw_wse_replayfulldepth_wats_v1_7_6_20.us_indicator.display = function(value)
  return gpw_wse_replayfulldepth_wats_v1_7_6_20.us_indicator.labels[value] or "Us Indicator: Unknown("..value..")"
end

-- Dissect: Us Indicator
gpw_wse_replayfulldepth_wats_v1_7_6_20.us_indicator.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.us_indicator.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.us_indicator.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.us_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.us_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Value: Indicates the updated price or YTM

gpw_wse_replayfulldepth_wats_v1_7_6_20.value = {}

-- Size: Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.value.size = 8

-- Parse: Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.value.parse = TvbRange.le_int64

-- Display: Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.value.display = function(value)
  return "Value: "..value
end

-- Translate: Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.value.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Value
gpw_wse_replayfulldepth_wats_v1_7_6_20.value.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.value.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.value.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.value.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Value Ask: Indicates the updated ask price or ask YTM

gpw_wse_replayfulldepth_wats_v1_7_6_20.value_ask = {}

-- Size: Value Ask
gpw_wse_replayfulldepth_wats_v1_7_6_20.value_ask.size = 8

-- Parse: Value Ask
gpw_wse_replayfulldepth_wats_v1_7_6_20.value_ask.parse = TvbRange.le_int64

-- Display: Value Ask
gpw_wse_replayfulldepth_wats_v1_7_6_20.value_ask.display = function(value)
  return "Value Ask: "..value
end

-- Translate: Value Ask
gpw_wse_replayfulldepth_wats_v1_7_6_20.value_ask.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Value Ask
gpw_wse_replayfulldepth_wats_v1_7_6_20.value_ask.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.value_ask.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.value_ask.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.value_ask.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.value_ask.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.value_ask, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Value At Risk

gpw_wse_replayfulldepth_wats_v1_7_6_20.value_at_risk = {}

-- Size: Value At Risk
gpw_wse_replayfulldepth_wats_v1_7_6_20.value_at_risk.size = 1

-- Parse: Value At Risk
gpw_wse_replayfulldepth_wats_v1_7_6_20.value_at_risk.parse = TvbRange.uint

-- Display: Value At Risk
gpw_wse_replayfulldepth_wats_v1_7_6_20.value_at_risk.display = function(value)
  return "Value At Risk: "..value
end

-- Dissect: Value At Risk
gpw_wse_replayfulldepth_wats_v1_7_6_20.value_at_risk.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.value_at_risk.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.value_at_risk.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.value_at_risk.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.value_at_risk, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Value Bid: Indicates the updated bid price or bid YTM

gpw_wse_replayfulldepth_wats_v1_7_6_20.value_bid = {}

-- Size: Value Bid
gpw_wse_replayfulldepth_wats_v1_7_6_20.value_bid.size = 8

-- Parse: Value Bid
gpw_wse_replayfulldepth_wats_v1_7_6_20.value_bid.parse = TvbRange.le_int64

-- Display: Value Bid
gpw_wse_replayfulldepth_wats_v1_7_6_20.value_bid.display = function(value)
  return "Value Bid: "..value
end

-- Translate: Value Bid
gpw_wse_replayfulldepth_wats_v1_7_6_20.value_bid.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Value Bid
gpw_wse_replayfulldepth_wats_v1_7_6_20.value_bid.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.value_bid.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.value_bid.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.value_bid.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.value_bid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.value_bid, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Vega: Value of Vega indicator from the current session

gpw_wse_replayfulldepth_wats_v1_7_6_20.vega = {}

-- Size: Vega
gpw_wse_replayfulldepth_wats_v1_7_6_20.vega.size = 8

-- Parse: Vega
gpw_wse_replayfulldepth_wats_v1_7_6_20.vega.parse = TvbRange.le_int64

-- Display: Vega
gpw_wse_replayfulldepth_wats_v1_7_6_20.vega.display = function(value)
  return "Vega: "..value
end

-- Translate: Vega
gpw_wse_replayfulldepth_wats_v1_7_6_20.vega.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Vega
gpw_wse_replayfulldepth_wats_v1_7_6_20.vega.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.vega.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.vega.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.vega.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.vega.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.vega, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Version Number: Version of the derivative

gpw_wse_replayfulldepth_wats_v1_7_6_20.version_number = {}

-- Size: Version Number
gpw_wse_replayfulldepth_wats_v1_7_6_20.version_number.size = 1

-- Parse: Version Number
gpw_wse_replayfulldepth_wats_v1_7_6_20.version_number.parse = TvbRange.uint

-- Display: Version Number
gpw_wse_replayfulldepth_wats_v1_7_6_20.version_number.display = function(value)
  return "Version Number: "..value
end

-- Dissect: Version Number
gpw_wse_replayfulldepth_wats_v1_7_6_20.version_number.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.version_number.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.version_number.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.version_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.version_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Volatility: Volatility is calculated according to algorithm worked out by the WSE

gpw_wse_replayfulldepth_wats_v1_7_6_20.volatility = {}

-- Size: Volatility
gpw_wse_replayfulldepth_wats_v1_7_6_20.volatility.size = 8

-- Parse: Volatility
gpw_wse_replayfulldepth_wats_v1_7_6_20.volatility.parse = TvbRange.le_int64

-- Display: Volatility
gpw_wse_replayfulldepth_wats_v1_7_6_20.volatility.display = function(value)
  return "Volatility: "..value
end

-- Translate: Volatility
gpw_wse_replayfulldepth_wats_v1_7_6_20.volatility.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Volatility
gpw_wse_replayfulldepth_wats_v1_7_6_20.volatility.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.volatility.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.volatility.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.volatility.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.volatility.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.volatility, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Vwap: Volume-weighted average price

gpw_wse_replayfulldepth_wats_v1_7_6_20.vwap = {}

-- Size: Vwap
gpw_wse_replayfulldepth_wats_v1_7_6_20.vwap.size = 8

-- Parse: Vwap
gpw_wse_replayfulldepth_wats_v1_7_6_20.vwap.parse = TvbRange.le_int64

-- Display: Vwap
gpw_wse_replayfulldepth_wats_v1_7_6_20.vwap.display = function(value)
  return "Vwap: "..value
end

-- Translate: Vwap
gpw_wse_replayfulldepth_wats_v1_7_6_20.vwap.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Vwap
gpw_wse_replayfulldepth_wats_v1_7_6_20.vwap.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.vwap.size
  local range = buffer(offset, length)
  local raw = gpw_wse_replayfulldepth_wats_v1_7_6_20.vwap.parse(range)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.vwap.translate(raw)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.vwap.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.vwap, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Weekdays: Boolean array of weekdays (Monday to Sunday) open or closed for trading; true – weekday
-- open for trading, false – weekday closed for trading

gpw_wse_replayfulldepth_wats_v1_7_6_20.weekdays = {}

-- Size: Weekdays
gpw_wse_replayfulldepth_wats_v1_7_6_20.weekdays.size = 1

-- Parse: Weekdays
gpw_wse_replayfulldepth_wats_v1_7_6_20.weekdays.parse = TvbRange.uint

-- Display: Weekdays
gpw_wse_replayfulldepth_wats_v1_7_6_20.weekdays.display = function(value)
  return "Weekdays: "..value
end

-- Dissect: Weekdays
gpw_wse_replayfulldepth_wats_v1_7_6_20.weekdays.dissect = function(buffer, offset, packet, parent)
  local length = gpw_wse_replayfulldepth_wats_v1_7_6_20.weekdays.size
  local range = buffer(offset, length)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.weekdays.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.weekdays.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.weekdays, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Gpw Wse ReplayFullDepth Wats 1.7.6.20
-----------------------------------------------------------------------

-- ***********************************************************************
-- Replay Request: Message replay request

gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_request = {}

-- Size: Replay Request
gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_request.size =
  gpw_wse_replayfulldepth_wats_v1_7_6_20.seq_num.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.end_seq_num.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.stream_id.size

-- Display: Replay Request
gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Replay Request
gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seq Num: SeqNum
  index, seq_num = gpw_wse_replayfulldepth_wats_v1_7_6_20.seq_num.dissect(buffer, index, packet, parent)

  -- End Seq Num: SeqNum
  index, end_seq_num = gpw_wse_replayfulldepth_wats_v1_7_6_20.end_seq_num.dissect(buffer, index, packet, parent)

  -- Stream Id: StreamId
  index, stream_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.stream_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Replay Request
gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_request.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.replay_request, buffer(offset, 0))
    local index = gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_request.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Replay Request Payload: Branch

gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_request_payload = {}

-- Dispatch: Replay Request Payload
gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_request_payload.dispatch = {
  [1] = gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_request.dissect,
}

-- Dissect: Replay Request Payload
gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_request_payload.dissect = function(buffer, offset, packet, parent, replay_message_type)
  local dissect = gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_request_payload.dispatch[replay_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Replay Request Header: The replay request carries a four byte header of its own, not the 42 byte
-- market data header

gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_request_header = {}

-- Size: Replay Request Header
gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_request_header.size =
  gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_message_length.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_message_type.size

-- Display: Replay Request Header
gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_request_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Replay Request Header
gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_request_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Replay Message Length: MsgLength
  index, replay_message_length = gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_message_length.dissect(buffer, index, packet, parent)

  -- Replay Message Type: ReplayMsgType
  index, replay_message_type = gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Replay Request Header
gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_request_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.replay_request_header, buffer(offset, 0))
    local index = gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_request_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_request_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_request_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Replay Request Message

gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_request_message = {}

-- Calculate size of: Replay Request Message
gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_request_message.size = function(buffer, offset)
  local index = 0

  index = index + gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_request_header.size

  -- Parse runtime size of: Replay Request Payload
  local replay_message_length = buffer(offset + index - 4, 2):le_uint()
  index = index + replay_message_length - 4

  return index
end

-- Display: Replay Request Message
gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Replay Request Message
gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Replay Request Header: Struct of 2 fields
  index, replay_request_header = gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_request_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Replay Message Type
  local replay_message_type = buffer(index - 2, 2):le_uint()

  -- Replay Request Payload: Runtime Type with 1 branches
  index = gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_request_payload.dissect(buffer, index, packet, parent, replay_message_type)

  return index
end

-- Dissect: Replay Request Message
gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_request_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.replay_request_message, buffer(offset, 0))
    local index = gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Replay Request Packet: Gpw Wats Replay Request Packet

gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_request_packet = {}

-- Verify required size of Tcp packet
gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_request_packet.requiredsize = function(buffer)
  return buffer:len() >= gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_request_header.size
end

-- Dissect Replay Request Packet
gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_request_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Replay Request Message
  local end_of_payload = buffer:len()

  -- Replay Request Message: Struct of 2 fields
  local message_index = 0
  while index < end_of_payload do
    message_index = message_index + 1
    local start_of_entry = index
    index, replay_request_message = gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_request_message.dissect(buffer, index, packet, parent)

    -- Stop where the entry read nothing, which would never reach the end
    if index <= start_of_entry then
      break
    end
  end

  return index
end

-- ***********************************************************************
-- Order Book Event: Order book event for given instrument

gpw_wse_replayfulldepth_wats_v1_7_6_20.order_book_event = {}

-- Size: Order Book Event
gpw_wse_replayfulldepth_wats_v1_7_6_20.order_book_event.size =
  gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.order_book_event_type.size

-- Display: Order Book Event
gpw_wse_replayfulldepth_wats_v1_7_6_20.order_book_event.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Book Event
gpw_wse_replayfulldepth_wats_v1_7_6_20.order_book_event.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Id: ElementId
  index, instrument_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_id.dissect(buffer, index, packet, parent)

  -- Order Book Event Type: OrderBookEventType
  index, order_book_event_type = gpw_wse_replayfulldepth_wats_v1_7_6_20.order_book_event_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Book Event
gpw_wse_replayfulldepth_wats_v1_7_6_20.order_book_event.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.order_book_event, buffer(offset, 0))
    local index = gpw_wse_replayfulldepth_wats_v1_7_6_20.order_book_event.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.order_book_event.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_wse_replayfulldepth_wats_v1_7_6_20.order_book_event.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Execute: Execution report

gpw_wse_replayfulldepth_wats_v1_7_6_20.order_execute = {}

-- Size: Order Execute
gpw_wse_replayfulldepth_wats_v1_7_6_20.order_execute.size =
  gpw_wse_replayfulldepth_wats_v1_7_6_20.quantity.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.public_order_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.execution_price.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.execution_quantity.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.side.size

-- Display: Order Execute
gpw_wse_replayfulldepth_wats_v1_7_6_20.order_execute.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Execute
gpw_wse_replayfulldepth_wats_v1_7_6_20.order_execute.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Quantity: Quantity
  index, quantity = gpw_wse_replayfulldepth_wats_v1_7_6_20.quantity.dissect(buffer, index, packet, parent)

  -- Instrument Id: ElementId
  index, instrument_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_id.dissect(buffer, index, packet, parent)

  -- Public Order Id: PublicOrderId
  index, public_order_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.public_order_id.dissect(buffer, index, packet, parent)

  -- Trade Id: TradeId
  index, trade_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_id.dissect(buffer, index, packet, parent)

  -- Execution Price: Price
  index, execution_price = gpw_wse_replayfulldepth_wats_v1_7_6_20.execution_price.dissect(buffer, index, packet, parent)

  -- Execution Quantity: Quantity
  index, execution_quantity = gpw_wse_replayfulldepth_wats_v1_7_6_20.execution_quantity.dissect(buffer, index, packet, parent)

  -- Side: OrderSide
  index, side = gpw_wse_replayfulldepth_wats_v1_7_6_20.side.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Execute
gpw_wse_replayfulldepth_wats_v1_7_6_20.order_execute.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.order_execute, buffer(offset, 0))
    local index = gpw_wse_replayfulldepth_wats_v1_7_6_20.order_execute.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.order_execute.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_wse_replayfulldepth_wats_v1_7_6_20.order_execute.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Cancel: Order deleted

gpw_wse_replayfulldepth_wats_v1_7_6_20.order_cancel = {}

-- Size: Order Cancel
gpw_wse_replayfulldepth_wats_v1_7_6_20.order_cancel.size =
  gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.public_order_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.side.size

-- Display: Order Cancel
gpw_wse_replayfulldepth_wats_v1_7_6_20.order_cancel.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Cancel
gpw_wse_replayfulldepth_wats_v1_7_6_20.order_cancel.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Id: ElementId
  index, instrument_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_id.dissect(buffer, index, packet, parent)

  -- Public Order Id: PublicOrderId
  index, public_order_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.public_order_id.dissect(buffer, index, packet, parent)

  -- Side: OrderSide
  index, side = gpw_wse_replayfulldepth_wats_v1_7_6_20.side.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Cancel
gpw_wse_replayfulldepth_wats_v1_7_6_20.order_cancel.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.order_cancel, buffer(offset, 0))
    local index = gpw_wse_replayfulldepth_wats_v1_7_6_20.order_cancel.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.order_cancel.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_wse_replayfulldepth_wats_v1_7_6_20.order_cancel.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Modify: Order modified

gpw_wse_replayfulldepth_wats_v1_7_6_20.order_modify = {}

-- Size: Order Modify
gpw_wse_replayfulldepth_wats_v1_7_6_20.order_modify.size =
  gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.public_order_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.price.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.quantity.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.priority_flag.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.side.size

-- Display: Order Modify
gpw_wse_replayfulldepth_wats_v1_7_6_20.order_modify.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Modify
gpw_wse_replayfulldepth_wats_v1_7_6_20.order_modify.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Id: ElementId
  index, instrument_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_id.dissect(buffer, index, packet, parent)

  -- Public Order Id: PublicOrderId
  index, public_order_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.public_order_id.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = gpw_wse_replayfulldepth_wats_v1_7_6_20.price.dissect(buffer, index, packet, parent)

  -- Quantity: Quantity
  index, quantity = gpw_wse_replayfulldepth_wats_v1_7_6_20.quantity.dissect(buffer, index, packet, parent)

  -- Priority Flag: PriorityFlag
  index, priority_flag = gpw_wse_replayfulldepth_wats_v1_7_6_20.priority_flag.dissect(buffer, index, packet, parent)

  -- Side: OrderSide
  index, side = gpw_wse_replayfulldepth_wats_v1_7_6_20.side.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Modify
gpw_wse_replayfulldepth_wats_v1_7_6_20.order_modify.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.order_modify, buffer(offset, 0))
    local index = gpw_wse_replayfulldepth_wats_v1_7_6_20.order_modify.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.order_modify.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_wse_replayfulldepth_wats_v1_7_6_20.order_modify.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Add: New (limit) order added to order book

gpw_wse_replayfulldepth_wats_v1_7_6_20.order_add = {}

-- Size: Order Add
gpw_wse_replayfulldepth_wats_v1_7_6_20.order_add.size =
  gpw_wse_replayfulldepth_wats_v1_7_6_20.public_order_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.side.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.price.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.quantity.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.mm_quote.size

-- Display: Order Add
gpw_wse_replayfulldepth_wats_v1_7_6_20.order_add.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Add
gpw_wse_replayfulldepth_wats_v1_7_6_20.order_add.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Public Order Id: PublicOrderId
  index, public_order_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.public_order_id.dissect(buffer, index, packet, parent)

  -- Instrument Id: ElementId
  index, instrument_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_id.dissect(buffer, index, packet, parent)

  -- Side: OrderSide
  index, side = gpw_wse_replayfulldepth_wats_v1_7_6_20.side.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = gpw_wse_replayfulldepth_wats_v1_7_6_20.price.dissect(buffer, index, packet, parent)

  -- Quantity: Quantity
  index, quantity = gpw_wse_replayfulldepth_wats_v1_7_6_20.quantity.dissect(buffer, index, packet, parent)

  -- Mm Quote: bool
  index, mm_quote = gpw_wse_replayfulldepth_wats_v1_7_6_20.mm_quote.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Add
gpw_wse_replayfulldepth_wats_v1_7_6_20.order_add.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.order_add, buffer(offset, 0))
    local index = gpw_wse_replayfulldepth_wats_v1_7_6_20.order_add.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.order_add.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_wse_replayfulldepth_wats_v1_7_6_20.order_add.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Test Event

gpw_wse_replayfulldepth_wats_v1_7_6_20.test_event = {}

-- Size: Test Event
gpw_wse_replayfulldepth_wats_v1_7_6_20.test_event.size =
  gpw_wse_replayfulldepth_wats_v1_7_6_20.scenario_name.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.event_type.size

-- Display: Test Event
gpw_wse_replayfulldepth_wats_v1_7_6_20.test_event.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Test Event
gpw_wse_replayfulldepth_wats_v1_7_6_20.test_event.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Scenario Name: ScenarioName
  index, scenario_name = gpw_wse_replayfulldepth_wats_v1_7_6_20.scenario_name.dissect(buffer, index, packet, parent)

  -- Event Type: EventType
  index, event_type = gpw_wse_replayfulldepth_wats_v1_7_6_20.event_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Test Event
gpw_wse_replayfulldepth_wats_v1_7_6_20.test_event.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.test_event, buffer(offset, 0))
    local index = gpw_wse_replayfulldepth_wats_v1_7_6_20.test_event.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.test_event.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_wse_replayfulldepth_wats_v1_7_6_20.test_event.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Heartbeat: A message type used to check connectivity

gpw_wse_replayfulldepth_wats_v1_7_6_20.heartbeat = {}

-- Display: Heartbeat
gpw_wse_replayfulldepth_wats_v1_7_6_20.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
gpw_wse_replayfulldepth_wats_v1_7_6_20.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Trading Session Status: The Trading Session Status provides information on the status of a market
-- and on a trading day events

gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_session_status = {}

-- Size: Trading Session Status
gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_session_status.size =
  gpw_wse_replayfulldepth_wats_v1_7_6_20.market_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.market_structure_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_session_event.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.date.size

-- Display: Trading Session Status
gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_session_status.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading Session Status
gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_session_status.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Market Id: MicCode
  index, market_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.market_id.dissect(buffer, index, packet, parent)

  -- Market Structure Id: ElementId
  index, market_structure_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.market_structure_id.dissect(buffer, index, packet, parent)

  -- Trading Session Event: TradingSessionEvent
  index, trading_session_event = gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_session_event.dissect(buffer, index, packet, parent)

  -- Date: Date
  index, date = gpw_wse_replayfulldepth_wats_v1_7_6_20.date.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trading Session Status
gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_session_status.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.trading_session_status, buffer(offset, 0))
    local index = gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_session_status.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_session_status.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_session_status.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Presence Flags Index Summary Presence Flags: Indicates presence of values within IndexSummary
-- fields

gpw_wse_replayfulldepth_wats_v1_7_6_20.presence_flags_index_summary_presence_flags = {}

-- Size: Presence Flags Index Summary Presence Flags
gpw_wse_replayfulldepth_wats_v1_7_6_20.presence_flags_index_summary_presence_flags.size = 1

-- Parse: Presence Flags Index Summary Presence Flags
gpw_wse_replayfulldepth_wats_v1_7_6_20.presence_flags_index_summary_presence_flags.parse = TvbRange.le_uint

-- Display: Presence Flags Index Summary Presence Flags
gpw_wse_replayfulldepth_wats_v1_7_6_20.presence_flags_index_summary_presence_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Has Session Avg flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Has Session Avg"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Presence Flags Index Summary Presence Flags
gpw_wse_replayfulldepth_wats_v1_7_6_20.presence_flags_index_summary_presence_flags.bits = function(range, value, packet, parent)

  -- Has Session Avg: 1 Bit
  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.has_session_avg, range, value)

  -- Reserved 17 Index Summary Presence Flags: 7 Bit
  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.reserved_17_index_summary_presence_flags, range, value)
end

-- Dissect: Presence Flags Index Summary Presence Flags
gpw_wse_replayfulldepth_wats_v1_7_6_20.presence_flags_index_summary_presence_flags.dissect = function(buffer, offset, packet, parent)
  local size = gpw_wse_replayfulldepth_wats_v1_7_6_20.presence_flags_index_summary_presence_flags.size
  local range = buffer(offset, size)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.presence_flags_index_summary_presence_flags.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.presence_flags_index_summary_presence_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.presence_flags_index_summary_presence_flags, range, display)

  if show.structs then
    gpw_wse_replayfulldepth_wats_v1_7_6_20.presence_flags_index_summary_presence_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Index Summary: The index summary message provides a summary of the data calculated in a stock
-- index for a given day

gpw_wse_replayfulldepth_wats_v1_7_6_20.index_summary = {}

-- Size: Index Summary
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_summary.size =
  gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.opening_index_value.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.session_low.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.session_high.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_index_value.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.presence_flags_index_summary_presence_flags.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.session_avg.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.pct_change_index_val_prev_session.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.pct_change_index_val_prev_year.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_capitalisation_portfolio.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.ind_index_opening_portfolio.size

-- Display: Index Summary
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_summary.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Index Summary
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_summary.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Id: ElementId
  index, instrument_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_id.dissect(buffer, index, packet, parent)

  -- Opening Index Value: IndexValue
  index, opening_index_value = gpw_wse_replayfulldepth_wats_v1_7_6_20.opening_index_value.dissect(buffer, index, packet, parent)

  -- Session Low: IndexValue
  index, session_low = gpw_wse_replayfulldepth_wats_v1_7_6_20.session_low.dissect(buffer, index, packet, parent)

  -- Session High: IndexValue
  index, session_high = gpw_wse_replayfulldepth_wats_v1_7_6_20.session_high.dissect(buffer, index, packet, parent)

  -- Closing Index Value: IndexValue
  index, closing_index_value = gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_index_value.dissect(buffer, index, packet, parent)

  -- Presence Flags Index Summary Presence Flags: Struct of 2 fields
  index, presence_flags_index_summary_presence_flags = gpw_wse_replayfulldepth_wats_v1_7_6_20.presence_flags_index_summary_presence_flags.dissect(buffer, index, packet, parent)

  -- Session Avg: IndexValue
  index, session_avg = gpw_wse_replayfulldepth_wats_v1_7_6_20.session_avg.dissect(buffer, index, packet, parent)

  -- Pct Change Index Val Prev Session: PercentageChange
  index, pct_change_index_val_prev_session = gpw_wse_replayfulldepth_wats_v1_7_6_20.pct_change_index_val_prev_session.dissect(buffer, index, packet, parent)

  -- Pct Change Index Val Prev Year: PercentageChange
  index, pct_change_index_val_prev_year = gpw_wse_replayfulldepth_wats_v1_7_6_20.pct_change_index_val_prev_year.dissect(buffer, index, packet, parent)

  -- Closing Capitalisation Portfolio: Value
  index, closing_capitalisation_portfolio = gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_capitalisation_portfolio.dissect(buffer, index, packet, parent)

  -- Ind Index Opening Portfolio: PercentageChange
  index, ind_index_opening_portfolio = gpw_wse_replayfulldepth_wats_v1_7_6_20.ind_index_opening_portfolio.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Index Summary
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_summary.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.index_summary, buffer(offset, 0))
    local index = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_summary.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_summary.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_wse_replayfulldepth_wats_v1_7_6_20.index_summary.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Presence Flags Real Time Index Presence Flags: Indicates presence of values within RealTimeIndex
-- fields

gpw_wse_replayfulldepth_wats_v1_7_6_20.presence_flags_real_time_index_presence_flags = {}

-- Size: Presence Flags Real Time Index Presence Flags
gpw_wse_replayfulldepth_wats_v1_7_6_20.presence_flags_real_time_index_presence_flags.size = 1

-- Parse: Presence Flags Real Time Index Presence Flags
gpw_wse_replayfulldepth_wats_v1_7_6_20.presence_flags_real_time_index_presence_flags.parse = TvbRange.le_uint

-- Display: Presence Flags Real Time Index Presence Flags
gpw_wse_replayfulldepth_wats_v1_7_6_20.presence_flags_real_time_index_presence_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Has Trading Value flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Has Trading Value"
  end
  -- Is Has Index Value Bid flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Has Index Value Bid"
  end
  -- Is Has Index Value Ask flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Has Index Value Ask"
  end
  -- Is Has Mid Spread Index flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Has Mid Spread Index"
  end
  -- Is Has Difference Central Spread flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Has Difference Central Spread"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Presence Flags Real Time Index Presence Flags
gpw_wse_replayfulldepth_wats_v1_7_6_20.presence_flags_real_time_index_presence_flags.bits = function(range, value, packet, parent)

  -- Has Trading Value: 1 Bit
  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.has_trading_value, range, value)

  -- Has Index Value Bid: 1 Bit
  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.has_index_value_bid, range, value)

  -- Has Index Value Ask: 1 Bit
  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.has_index_value_ask, range, value)

  -- Has Mid Spread Index: 1 Bit
  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.has_mid_spread_index, range, value)

  -- Has Difference Central Spread: 1 Bit
  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.has_difference_central_spread, range, value)

  -- Reserved 57: 3 Bit
  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.reserved_57, range, value)
end

-- Dissect: Presence Flags Real Time Index Presence Flags
gpw_wse_replayfulldepth_wats_v1_7_6_20.presence_flags_real_time_index_presence_flags.dissect = function(buffer, offset, packet, parent)
  local size = gpw_wse_replayfulldepth_wats_v1_7_6_20.presence_flags_real_time_index_presence_flags.size
  local range = buffer(offset, size)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.presence_flags_real_time_index_presence_flags.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.presence_flags_real_time_index_presence_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.presence_flags_real_time_index_presence_flags, range, display)

  if show.structs then
    gpw_wse_replayfulldepth_wats_v1_7_6_20.presence_flags_real_time_index_presence_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Real Time Index: Message providing real-time index values for instruments

gpw_wse_replayfulldepth_wats_v1_7_6_20.real_time_index = {}

-- Size: Real Time Index
gpw_wse_replayfulldepth_wats_v1_7_6_20.real_time_index.size =
  gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.index_level_code.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.num_of_active_instruments.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.ind_index_opening_portfolio.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.index_value.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.pct_change_index_val_prev_session.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.session_low.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.session_high.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.presence_flags_real_time_index_presence_flags.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_value.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.index_value_bid.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.index_value_ask.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.mid_spread_index.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.difference_central_spread.size

-- Display: Real Time Index
gpw_wse_replayfulldepth_wats_v1_7_6_20.real_time_index.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Real Time Index
gpw_wse_replayfulldepth_wats_v1_7_6_20.real_time_index.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Id: ElementId
  index, instrument_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_id.dissect(buffer, index, packet, parent)

  -- Index Level Code: IndexLevelCode
  index, index_level_code = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_level_code.dissect(buffer, index, packet, parent)

  -- Num Of Active Instruments: u16
  index, num_of_active_instruments = gpw_wse_replayfulldepth_wats_v1_7_6_20.num_of_active_instruments.dissect(buffer, index, packet, parent)

  -- Ind Index Opening Portfolio: PercentageChange
  index, ind_index_opening_portfolio = gpw_wse_replayfulldepth_wats_v1_7_6_20.ind_index_opening_portfolio.dissect(buffer, index, packet, parent)

  -- Index Value: IndexValue
  index, index_value = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_value.dissect(buffer, index, packet, parent)

  -- Pct Change Index Val Prev Session: PercentageChange
  index, pct_change_index_val_prev_session = gpw_wse_replayfulldepth_wats_v1_7_6_20.pct_change_index_val_prev_session.dissect(buffer, index, packet, parent)

  -- Session Low: IndexValue
  index, session_low = gpw_wse_replayfulldepth_wats_v1_7_6_20.session_low.dissect(buffer, index, packet, parent)

  -- Session High: IndexValue
  index, session_high = gpw_wse_replayfulldepth_wats_v1_7_6_20.session_high.dissect(buffer, index, packet, parent)

  -- Presence Flags Real Time Index Presence Flags: Struct of 6 fields
  index, presence_flags_real_time_index_presence_flags = gpw_wse_replayfulldepth_wats_v1_7_6_20.presence_flags_real_time_index_presence_flags.dissect(buffer, index, packet, parent)

  -- Trading Value: Value
  index, trading_value = gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_value.dissect(buffer, index, packet, parent)

  -- Index Value Bid: IndexValue
  index, index_value_bid = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_value_bid.dissect(buffer, index, packet, parent)

  -- Index Value Ask: IndexValue
  index, index_value_ask = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_value_ask.dissect(buffer, index, packet, parent)

  -- Mid Spread Index: IndexValue
  index, mid_spread_index = gpw_wse_replayfulldepth_wats_v1_7_6_20.mid_spread_index.dissect(buffer, index, packet, parent)

  -- Difference Central Spread: IndexValue
  index, difference_central_spread = gpw_wse_replayfulldepth_wats_v1_7_6_20.difference_central_spread.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Real Time Index
gpw_wse_replayfulldepth_wats_v1_7_6_20.real_time_index.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.real_time_index, buffer(offset, 0))
    local index = gpw_wse_replayfulldepth_wats_v1_7_6_20.real_time_index.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.real_time_index.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_wse_replayfulldepth_wats_v1_7_6_20.real_time_index.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- News: News message

gpw_wse_replayfulldepth_wats_v1_7_6_20.news = {}

-- Size: News
gpw_wse_replayfulldepth_wats_v1_7_6_20.news.size =
  gpw_wse_replayfulldepth_wats_v1_7_6_20.market_structure_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.news_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.title.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.entry_number.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.total.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.text.size

-- Display: News
gpw_wse_replayfulldepth_wats_v1_7_6_20.news.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: News
gpw_wse_replayfulldepth_wats_v1_7_6_20.news.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Market Structure Id: ElementId
  index, market_structure_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.market_structure_id.dissect(buffer, index, packet, parent)

  -- News Id: ElementId
  index, news_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.news_id.dissect(buffer, index, packet, parent)

  -- Title: NewsTitle
  index, title = gpw_wse_replayfulldepth_wats_v1_7_6_20.title.dissect(buffer, index, packet, parent)

  -- Entry Number: u8
  index, entry_number = gpw_wse_replayfulldepth_wats_v1_7_6_20.entry_number.dissect(buffer, index, packet, parent)

  -- Total: u8
  index, total = gpw_wse_replayfulldepth_wats_v1_7_6_20.total.dissect(buffer, index, packet, parent)

  -- Text: NewsText
  index, text = gpw_wse_replayfulldepth_wats_v1_7_6_20.text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: News
gpw_wse_replayfulldepth_wats_v1_7_6_20.news.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.news, buffer(offset, 0))
    local index = gpw_wse_replayfulldepth_wats_v1_7_6_20.news.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.news.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_wse_replayfulldepth_wats_v1_7_6_20.news.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Price Ytm Presence: Bit flags indicating the filling of 'value', 'valueAsk', 'valueBid'
-- attributes in the price update message

gpw_wse_replayfulldepth_wats_v1_7_6_20.price_ytm_presence = {}

-- Size: Price Ytm Presence
gpw_wse_replayfulldepth_wats_v1_7_6_20.price_ytm_presence.size = 2

-- Parse: Price Ytm Presence
gpw_wse_replayfulldepth_wats_v1_7_6_20.price_ytm_presence.parse = TvbRange.le_uint

-- Display: Price Ytm Presence
gpw_wse_replayfulldepth_wats_v1_7_6_20.price_ytm_presence.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Value Price Ytm Presence flag set?
  if bit.band(value, 0x0001) ~= 0 then
    flags[#flags + 1] = "Value Price Ytm Presence"
  end
  -- Is Value Bid Price Ytm Presence flag set?
  if bit.band(value, 0x0002) ~= 0 then
    flags[#flags + 1] = "Value Bid Price Ytm Presence"
  end
  -- Is Value Ask Price Ytm Presence flag set?
  if bit.band(value, 0x0004) ~= 0 then
    flags[#flags + 1] = "Value Ask Price Ytm Presence"
  end
  -- Is Ytm No Calc flag set?
  if bit.band(value, 0x0008) ~= 0 then
    flags[#flags + 1] = "Ytm No Calc"
  end
  -- Is Ytm Bid No Calc flag set?
  if bit.band(value, 0x0010) ~= 0 then
    flags[#flags + 1] = "Ytm Bid No Calc"
  end
  -- Is Ytm Ask No Calc flag set?
  if bit.band(value, 0x0020) ~= 0 then
    flags[#flags + 1] = "Ytm Ask No Calc"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Price Ytm Presence
gpw_wse_replayfulldepth_wats_v1_7_6_20.price_ytm_presence.bits = function(range, value, packet, parent)

  -- Value Price Ytm Presence: 1 Bit
  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.value_price_ytm_presence, range, value)

  -- Value Bid Price Ytm Presence: 1 Bit
  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.value_bid_price_ytm_presence, range, value)

  -- Value Ask Price Ytm Presence: 1 Bit
  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.value_ask_price_ytm_presence, range, value)

  -- Ytm No Calc: 1 Bit
  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.ytm_no_calc, range, value)

  -- Ytm Bid No Calc: 1 Bit
  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.ytm_bid_no_calc, range, value)

  -- Ytm Ask No Calc: 1 Bit
  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.ytm_ask_no_calc, range, value)

  -- Reserved 615: 10 Bit
  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.reserved_615, range, value)
end

-- Dissect: Price Ytm Presence
gpw_wse_replayfulldepth_wats_v1_7_6_20.price_ytm_presence.dissect = function(buffer, offset, packet, parent)
  local size = gpw_wse_replayfulldepth_wats_v1_7_6_20.price_ytm_presence.size
  local range = buffer(offset, size)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.price_ytm_presence.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.price_ytm_presence.display(range, value, packet, parent)
  local element = tree.add_le(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.price_ytm_presence, range, display)

  if show.structs then
    gpw_wse_replayfulldepth_wats_v1_7_6_20.price_ytm_presence.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Price Update: Message indicating a price or YTM update

gpw_wse_replayfulldepth_wats_v1_7_6_20.price_update = {}

-- Size: Price Update
gpw_wse_replayfulldepth_wats_v1_7_6_20.price_update.size =
  gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.price_update_type.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.price_ytm_presence.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.value.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.value_bid.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.value_ask.size

-- Display: Price Update
gpw_wse_replayfulldepth_wats_v1_7_6_20.price_update.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Price Update
gpw_wse_replayfulldepth_wats_v1_7_6_20.price_update.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Id: ElementId
  index, instrument_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_id.dissect(buffer, index, packet, parent)

  -- Price Update Type: PriceUpdateType
  index, price_update_type = gpw_wse_replayfulldepth_wats_v1_7_6_20.price_update_type.dissect(buffer, index, packet, parent)

  -- Price Ytm Presence: Struct of 7 fields
  index, price_ytm_presence = gpw_wse_replayfulldepth_wats_v1_7_6_20.price_ytm_presence.dissect(buffer, index, packet, parent)

  -- Value: Price
  index, value = gpw_wse_replayfulldepth_wats_v1_7_6_20.value.dissect(buffer, index, packet, parent)

  -- Value Bid: Price
  index, value_bid = gpw_wse_replayfulldepth_wats_v1_7_6_20.value_bid.dissect(buffer, index, packet, parent)

  -- Value Ask: Price
  index, value_ask = gpw_wse_replayfulldepth_wats_v1_7_6_20.value_ask.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Price Update
gpw_wse_replayfulldepth_wats_v1_7_6_20.price_update.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.price_update, buffer(offset, 0))
    local index = gpw_wse_replayfulldepth_wats_v1_7_6_20.price_update.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.price_update.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_wse_replayfulldepth_wats_v1_7_6_20.price_update.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Hybrid Instrument: SingleInstrumentSummary

gpw_wse_replayfulldepth_wats_v1_7_6_20.hybrid_instrument = {}

-- Size: Hybrid Instrument
gpw_wse_replayfulldepth_wats_v1_7_6_20.hybrid_instrument.size =
  gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.market_model_type.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.last_traded_price.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_price.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_price_type.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.adjusted_closing_price.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.adjusted_closing_price_reason.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.pct_change.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.vwap.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.no_trades.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.total_volume.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.total_value.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.opening_price.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.max_price.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.min_price.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_price.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_value.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.end_trading_date.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.last_trade_date.size

-- Display: Hybrid Instrument
gpw_wse_replayfulldepth_wats_v1_7_6_20.hybrid_instrument.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Hybrid Instrument
gpw_wse_replayfulldepth_wats_v1_7_6_20.hybrid_instrument.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Id: ElementId
  index, instrument_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_id.dissect(buffer, index, packet, parent)

  -- Market Model Type: MarketModelType
  index, market_model_type = gpw_wse_replayfulldepth_wats_v1_7_6_20.market_model_type.dissect(buffer, index, packet, parent)

  -- Last Traded Price: Price
  index, last_traded_price = gpw_wse_replayfulldepth_wats_v1_7_6_20.last_traded_price.dissect(buffer, index, packet, parent)

  -- Closing Price: Price
  index, closing_price = gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_price.dissect(buffer, index, packet, parent)

  -- Closing Price Type: ClosingPriceType
  index, closing_price_type = gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_price_type.dissect(buffer, index, packet, parent)

  -- Adjusted Closing Price: Price
  index, adjusted_closing_price = gpw_wse_replayfulldepth_wats_v1_7_6_20.adjusted_closing_price.dissect(buffer, index, packet, parent)

  -- Adjusted Closing Price Reason: AdjustedClosingPriceReason
  index, adjusted_closing_price_reason = gpw_wse_replayfulldepth_wats_v1_7_6_20.adjusted_closing_price_reason.dissect(buffer, index, packet, parent)

  -- Pct Change: PercentageChange
  index, pct_change = gpw_wse_replayfulldepth_wats_v1_7_6_20.pct_change.dissect(buffer, index, packet, parent)

  -- Vwap: Price
  index, vwap = gpw_wse_replayfulldepth_wats_v1_7_6_20.vwap.dissect(buffer, index, packet, parent)

  -- No Trades: u64
  index, no_trades = gpw_wse_replayfulldepth_wats_v1_7_6_20.no_trades.dissect(buffer, index, packet, parent)

  -- Total Volume: Quantity
  index, total_volume = gpw_wse_replayfulldepth_wats_v1_7_6_20.total_volume.dissect(buffer, index, packet, parent)

  -- Total Value: Value
  index, total_value = gpw_wse_replayfulldepth_wats_v1_7_6_20.total_value.dissect(buffer, index, packet, parent)

  -- Opening Price: Price
  index, opening_price = gpw_wse_replayfulldepth_wats_v1_7_6_20.opening_price.dissect(buffer, index, packet, parent)

  -- Max Price: Price
  index, max_price = gpw_wse_replayfulldepth_wats_v1_7_6_20.max_price.dissect(buffer, index, packet, parent)

  -- Min Price: Price
  index, min_price = gpw_wse_replayfulldepth_wats_v1_7_6_20.min_price.dissect(buffer, index, packet, parent)

  -- Settlement Price: Price
  index, settlement_price = gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_price.dissect(buffer, index, packet, parent)

  -- Settlement Value: Price
  index, settlement_value = gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_value.dissect(buffer, index, packet, parent)

  -- End Trading Date: Date
  index, end_trading_date = gpw_wse_replayfulldepth_wats_v1_7_6_20.end_trading_date.dissect(buffer, index, packet, parent)

  -- Last Trade Date: Date
  index, last_trade_date = gpw_wse_replayfulldepth_wats_v1_7_6_20.last_trade_date.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Hybrid Instrument
gpw_wse_replayfulldepth_wats_v1_7_6_20.hybrid_instrument.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.hybrid_instrument, buffer(offset, 0))
    local index = gpw_wse_replayfulldepth_wats_v1_7_6_20.hybrid_instrument.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.hybrid_instrument.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_wse_replayfulldepth_wats_v1_7_6_20.hybrid_instrument.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Block Instrument: SingleInstrumentSummary

gpw_wse_replayfulldepth_wats_v1_7_6_20.block_instrument = {}

-- Size: Block Instrument
gpw_wse_replayfulldepth_wats_v1_7_6_20.block_instrument.size =
  gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.market_model_type.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.last_traded_price.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_price.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_price_type.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.adjusted_closing_price.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.adjusted_closing_price_reason.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.pct_change.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.vwap.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.no_trades.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.total_volume.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.total_value.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.opening_price.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.max_price.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.min_price.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_price.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_value.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.end_trading_date.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.last_trade_date.size

-- Display: Block Instrument
gpw_wse_replayfulldepth_wats_v1_7_6_20.block_instrument.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Block Instrument
gpw_wse_replayfulldepth_wats_v1_7_6_20.block_instrument.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Id: ElementId
  index, instrument_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_id.dissect(buffer, index, packet, parent)

  -- Market Model Type: MarketModelType
  index, market_model_type = gpw_wse_replayfulldepth_wats_v1_7_6_20.market_model_type.dissect(buffer, index, packet, parent)

  -- Last Traded Price: Price
  index, last_traded_price = gpw_wse_replayfulldepth_wats_v1_7_6_20.last_traded_price.dissect(buffer, index, packet, parent)

  -- Closing Price: Price
  index, closing_price = gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_price.dissect(buffer, index, packet, parent)

  -- Closing Price Type: ClosingPriceType
  index, closing_price_type = gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_price_type.dissect(buffer, index, packet, parent)

  -- Adjusted Closing Price: Price
  index, adjusted_closing_price = gpw_wse_replayfulldepth_wats_v1_7_6_20.adjusted_closing_price.dissect(buffer, index, packet, parent)

  -- Adjusted Closing Price Reason: AdjustedClosingPriceReason
  index, adjusted_closing_price_reason = gpw_wse_replayfulldepth_wats_v1_7_6_20.adjusted_closing_price_reason.dissect(buffer, index, packet, parent)

  -- Pct Change: PercentageChange
  index, pct_change = gpw_wse_replayfulldepth_wats_v1_7_6_20.pct_change.dissect(buffer, index, packet, parent)

  -- Vwap: Price
  index, vwap = gpw_wse_replayfulldepth_wats_v1_7_6_20.vwap.dissect(buffer, index, packet, parent)

  -- No Trades: u64
  index, no_trades = gpw_wse_replayfulldepth_wats_v1_7_6_20.no_trades.dissect(buffer, index, packet, parent)

  -- Total Volume: Quantity
  index, total_volume = gpw_wse_replayfulldepth_wats_v1_7_6_20.total_volume.dissect(buffer, index, packet, parent)

  -- Total Value: Value
  index, total_value = gpw_wse_replayfulldepth_wats_v1_7_6_20.total_value.dissect(buffer, index, packet, parent)

  -- Opening Price: Price
  index, opening_price = gpw_wse_replayfulldepth_wats_v1_7_6_20.opening_price.dissect(buffer, index, packet, parent)

  -- Max Price: Price
  index, max_price = gpw_wse_replayfulldepth_wats_v1_7_6_20.max_price.dissect(buffer, index, packet, parent)

  -- Min Price: Price
  index, min_price = gpw_wse_replayfulldepth_wats_v1_7_6_20.min_price.dissect(buffer, index, packet, parent)

  -- Settlement Price: Price
  index, settlement_price = gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_price.dissect(buffer, index, packet, parent)

  -- Settlement Value: Price
  index, settlement_value = gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_value.dissect(buffer, index, packet, parent)

  -- End Trading Date: Date
  index, end_trading_date = gpw_wse_replayfulldepth_wats_v1_7_6_20.end_trading_date.dissect(buffer, index, packet, parent)

  -- Last Trade Date: Date
  index, last_trade_date = gpw_wse_replayfulldepth_wats_v1_7_6_20.last_trade_date.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Block Instrument
gpw_wse_replayfulldepth_wats_v1_7_6_20.block_instrument.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.block_instrument, buffer(offset, 0))
    local index = gpw_wse_replayfulldepth_wats_v1_7_6_20.block_instrument.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.block_instrument.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_wse_replayfulldepth_wats_v1_7_6_20.block_instrument.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Cross Instrument: SingleInstrumentSummary

gpw_wse_replayfulldepth_wats_v1_7_6_20.cross_instrument = {}

-- Size: Cross Instrument
gpw_wse_replayfulldepth_wats_v1_7_6_20.cross_instrument.size =
  gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.market_model_type.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.last_traded_price.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_price.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_price_type.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.adjusted_closing_price.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.adjusted_closing_price_reason.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.pct_change.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.vwap.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.no_trades.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.total_volume.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.total_value.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.opening_price.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.max_price.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.min_price.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_price.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_value.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.end_trading_date.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.last_trade_date.size

-- Display: Cross Instrument
gpw_wse_replayfulldepth_wats_v1_7_6_20.cross_instrument.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cross Instrument
gpw_wse_replayfulldepth_wats_v1_7_6_20.cross_instrument.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Id: ElementId
  index, instrument_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_id.dissect(buffer, index, packet, parent)

  -- Market Model Type: MarketModelType
  index, market_model_type = gpw_wse_replayfulldepth_wats_v1_7_6_20.market_model_type.dissect(buffer, index, packet, parent)

  -- Last Traded Price: Price
  index, last_traded_price = gpw_wse_replayfulldepth_wats_v1_7_6_20.last_traded_price.dissect(buffer, index, packet, parent)

  -- Closing Price: Price
  index, closing_price = gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_price.dissect(buffer, index, packet, parent)

  -- Closing Price Type: ClosingPriceType
  index, closing_price_type = gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_price_type.dissect(buffer, index, packet, parent)

  -- Adjusted Closing Price: Price
  index, adjusted_closing_price = gpw_wse_replayfulldepth_wats_v1_7_6_20.adjusted_closing_price.dissect(buffer, index, packet, parent)

  -- Adjusted Closing Price Reason: AdjustedClosingPriceReason
  index, adjusted_closing_price_reason = gpw_wse_replayfulldepth_wats_v1_7_6_20.adjusted_closing_price_reason.dissect(buffer, index, packet, parent)

  -- Pct Change: PercentageChange
  index, pct_change = gpw_wse_replayfulldepth_wats_v1_7_6_20.pct_change.dissect(buffer, index, packet, parent)

  -- Vwap: Price
  index, vwap = gpw_wse_replayfulldepth_wats_v1_7_6_20.vwap.dissect(buffer, index, packet, parent)

  -- No Trades: u64
  index, no_trades = gpw_wse_replayfulldepth_wats_v1_7_6_20.no_trades.dissect(buffer, index, packet, parent)

  -- Total Volume: Quantity
  index, total_volume = gpw_wse_replayfulldepth_wats_v1_7_6_20.total_volume.dissect(buffer, index, packet, parent)

  -- Total Value: Value
  index, total_value = gpw_wse_replayfulldepth_wats_v1_7_6_20.total_value.dissect(buffer, index, packet, parent)

  -- Opening Price: Price
  index, opening_price = gpw_wse_replayfulldepth_wats_v1_7_6_20.opening_price.dissect(buffer, index, packet, parent)

  -- Max Price: Price
  index, max_price = gpw_wse_replayfulldepth_wats_v1_7_6_20.max_price.dissect(buffer, index, packet, parent)

  -- Min Price: Price
  index, min_price = gpw_wse_replayfulldepth_wats_v1_7_6_20.min_price.dissect(buffer, index, packet, parent)

  -- Settlement Price: Price
  index, settlement_price = gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_price.dissect(buffer, index, packet, parent)

  -- Settlement Value: Price
  index, settlement_value = gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_value.dissect(buffer, index, packet, parent)

  -- End Trading Date: Date
  index, end_trading_date = gpw_wse_replayfulldepth_wats_v1_7_6_20.end_trading_date.dissect(buffer, index, packet, parent)

  -- Last Trade Date: Date
  index, last_trade_date = gpw_wse_replayfulldepth_wats_v1_7_6_20.last_trade_date.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Cross Instrument
gpw_wse_replayfulldepth_wats_v1_7_6_20.cross_instrument.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.cross_instrument, buffer(offset, 0))
    local index = gpw_wse_replayfulldepth_wats_v1_7_6_20.cross_instrument.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.cross_instrument.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_wse_replayfulldepth_wats_v1_7_6_20.cross_instrument.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Clob Instrument: SingleInstrumentSummary

gpw_wse_replayfulldepth_wats_v1_7_6_20.clob_instrument = {}

-- Size: Clob Instrument
gpw_wse_replayfulldepth_wats_v1_7_6_20.clob_instrument.size =
  gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.market_model_type.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.last_traded_price.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_price.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_price_type.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.adjusted_closing_price.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.adjusted_closing_price_reason.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.pct_change.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.vwap.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.no_trades.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.total_volume.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.total_value.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.opening_price.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.max_price.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.min_price.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_price.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_value.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.end_trading_date.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.last_trade_date.size

-- Display: Clob Instrument
gpw_wse_replayfulldepth_wats_v1_7_6_20.clob_instrument.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Clob Instrument
gpw_wse_replayfulldepth_wats_v1_7_6_20.clob_instrument.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Id: ElementId
  index, instrument_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_id.dissect(buffer, index, packet, parent)

  -- Market Model Type: MarketModelType
  index, market_model_type = gpw_wse_replayfulldepth_wats_v1_7_6_20.market_model_type.dissect(buffer, index, packet, parent)

  -- Last Traded Price: Price
  index, last_traded_price = gpw_wse_replayfulldepth_wats_v1_7_6_20.last_traded_price.dissect(buffer, index, packet, parent)

  -- Closing Price: Price
  index, closing_price = gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_price.dissect(buffer, index, packet, parent)

  -- Closing Price Type: ClosingPriceType
  index, closing_price_type = gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_price_type.dissect(buffer, index, packet, parent)

  -- Adjusted Closing Price: Price
  index, adjusted_closing_price = gpw_wse_replayfulldepth_wats_v1_7_6_20.adjusted_closing_price.dissect(buffer, index, packet, parent)

  -- Adjusted Closing Price Reason: AdjustedClosingPriceReason
  index, adjusted_closing_price_reason = gpw_wse_replayfulldepth_wats_v1_7_6_20.adjusted_closing_price_reason.dissect(buffer, index, packet, parent)

  -- Pct Change: PercentageChange
  index, pct_change = gpw_wse_replayfulldepth_wats_v1_7_6_20.pct_change.dissect(buffer, index, packet, parent)

  -- Vwap: Price
  index, vwap = gpw_wse_replayfulldepth_wats_v1_7_6_20.vwap.dissect(buffer, index, packet, parent)

  -- No Trades: u64
  index, no_trades = gpw_wse_replayfulldepth_wats_v1_7_6_20.no_trades.dissect(buffer, index, packet, parent)

  -- Total Volume: Quantity
  index, total_volume = gpw_wse_replayfulldepth_wats_v1_7_6_20.total_volume.dissect(buffer, index, packet, parent)

  -- Total Value: Value
  index, total_value = gpw_wse_replayfulldepth_wats_v1_7_6_20.total_value.dissect(buffer, index, packet, parent)

  -- Opening Price: Price
  index, opening_price = gpw_wse_replayfulldepth_wats_v1_7_6_20.opening_price.dissect(buffer, index, packet, parent)

  -- Max Price: Price
  index, max_price = gpw_wse_replayfulldepth_wats_v1_7_6_20.max_price.dissect(buffer, index, packet, parent)

  -- Min Price: Price
  index, min_price = gpw_wse_replayfulldepth_wats_v1_7_6_20.min_price.dissect(buffer, index, packet, parent)

  -- Settlement Price: Price
  index, settlement_price = gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_price.dissect(buffer, index, packet, parent)

  -- Settlement Value: Price
  index, settlement_value = gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_value.dissect(buffer, index, packet, parent)

  -- End Trading Date: Date
  index, end_trading_date = gpw_wse_replayfulldepth_wats_v1_7_6_20.end_trading_date.dissect(buffer, index, packet, parent)

  -- Last Trade Date: Date
  index, last_trade_date = gpw_wse_replayfulldepth_wats_v1_7_6_20.last_trade_date.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Clob Instrument
gpw_wse_replayfulldepth_wats_v1_7_6_20.clob_instrument.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.clob_instrument, buffer(offset, 0))
    local index = gpw_wse_replayfulldepth_wats_v1_7_6_20.clob_instrument.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.clob_instrument.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_wse_replayfulldepth_wats_v1_7_6_20.clob_instrument.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Product Summary: Session day product summary

gpw_wse_replayfulldepth_wats_v1_7_6_20.product_summary = {}

-- Size: Product Summary
gpw_wse_replayfulldepth_wats_v1_7_6_20.product_summary.size =
  gpw_wse_replayfulldepth_wats_v1_7_6_20.clob_instrument.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.cross_instrument.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.block_instrument.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.hybrid_instrument.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.product_identification_type.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.product_identification.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.product_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.mic.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.accumulated_interest.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.interest_rate.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.currency.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.session_date.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_value_currency.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.status.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.sector.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.market.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.marker_price_change.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.lower_liquidity.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.product_summary_multiplier.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.dividend_rate.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.delta.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.gamma.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.rho.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.theta.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.vega.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.volatility.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.options_strike_price.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.dividend.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.subscription_right.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.interim_dividend_right.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.split.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.quotation_system.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.liquidity_support_pge.size

-- Display: Product Summary
gpw_wse_replayfulldepth_wats_v1_7_6_20.product_summary.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Product Summary
gpw_wse_replayfulldepth_wats_v1_7_6_20.product_summary.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Clob Instrument: Struct of 19 fields
  index, clob_instrument = gpw_wse_replayfulldepth_wats_v1_7_6_20.clob_instrument.dissect(buffer, index, packet, parent)

  -- Cross Instrument: Struct of 19 fields
  index, cross_instrument = gpw_wse_replayfulldepth_wats_v1_7_6_20.cross_instrument.dissect(buffer, index, packet, parent)

  -- Block Instrument: Struct of 19 fields
  index, block_instrument = gpw_wse_replayfulldepth_wats_v1_7_6_20.block_instrument.dissect(buffer, index, packet, parent)

  -- Hybrid Instrument: Struct of 19 fields
  index, hybrid_instrument = gpw_wse_replayfulldepth_wats_v1_7_6_20.hybrid_instrument.dissect(buffer, index, packet, parent)

  -- Product Identification Type: ProductIdentificationType
  index, product_identification_type = gpw_wse_replayfulldepth_wats_v1_7_6_20.product_identification_type.dissect(buffer, index, packet, parent)

  -- Product Identification: ProductIdentification
  index, product_identification = gpw_wse_replayfulldepth_wats_v1_7_6_20.product_identification.dissect(buffer, index, packet, parent)

  -- Product Id: ElementId
  index, product_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.product_id.dissect(buffer, index, packet, parent)

  -- Mic: MicCode
  index, mic = gpw_wse_replayfulldepth_wats_v1_7_6_20.mic.dissect(buffer, index, packet, parent)

  -- Accumulated Interest: Number
  index, accumulated_interest = gpw_wse_replayfulldepth_wats_v1_7_6_20.accumulated_interest.dissect(buffer, index, packet, parent)

  -- Interest Rate: Number
  index, interest_rate = gpw_wse_replayfulldepth_wats_v1_7_6_20.interest_rate.dissect(buffer, index, packet, parent)

  -- Currency: Currency
  index, currency = gpw_wse_replayfulldepth_wats_v1_7_6_20.currency.dissect(buffer, index, packet, parent)

  -- Session Date: Date
  index, session_date = gpw_wse_replayfulldepth_wats_v1_7_6_20.session_date.dissect(buffer, index, packet, parent)

  -- Trading Value Currency: Value
  index, trading_value_currency = gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_value_currency.dissect(buffer, index, packet, parent)

  -- Status: InstrumentStatus
  index, status = gpw_wse_replayfulldepth_wats_v1_7_6_20.status.dissect(buffer, index, packet, parent)

  -- Sector: u16
  index, sector = gpw_wse_replayfulldepth_wats_v1_7_6_20.sector.dissect(buffer, index, packet, parent)

  -- Market: u8
  index, market = gpw_wse_replayfulldepth_wats_v1_7_6_20.market.dissect(buffer, index, packet, parent)

  -- Marker Price Change: ChangeIndicator
  index, marker_price_change = gpw_wse_replayfulldepth_wats_v1_7_6_20.marker_price_change.dissect(buffer, index, packet, parent)

  -- Lower Liquidity: bool
  index, lower_liquidity = gpw_wse_replayfulldepth_wats_v1_7_6_20.lower_liquidity.dissect(buffer, index, packet, parent)

  -- Product Summary Multiplier: Number
  index, product_summary_multiplier = gpw_wse_replayfulldepth_wats_v1_7_6_20.product_summary_multiplier.dissect(buffer, index, packet, parent)

  -- Dividend Rate: Number
  index, dividend_rate = gpw_wse_replayfulldepth_wats_v1_7_6_20.dividend_rate.dissect(buffer, index, packet, parent)

  -- Delta: Number
  index, delta = gpw_wse_replayfulldepth_wats_v1_7_6_20.delta.dissect(buffer, index, packet, parent)

  -- Gamma: Number
  index, gamma = gpw_wse_replayfulldepth_wats_v1_7_6_20.gamma.dissect(buffer, index, packet, parent)

  -- Rho: Number
  index, rho = gpw_wse_replayfulldepth_wats_v1_7_6_20.rho.dissect(buffer, index, packet, parent)

  -- Theta: Number
  index, theta = gpw_wse_replayfulldepth_wats_v1_7_6_20.theta.dissect(buffer, index, packet, parent)

  -- Vega: Number
  index, vega = gpw_wse_replayfulldepth_wats_v1_7_6_20.vega.dissect(buffer, index, packet, parent)

  -- Volatility: Number
  index, volatility = gpw_wse_replayfulldepth_wats_v1_7_6_20.volatility.dissect(buffer, index, packet, parent)

  -- Options Strike Price: Price
  index, options_strike_price = gpw_wse_replayfulldepth_wats_v1_7_6_20.options_strike_price.dissect(buffer, index, packet, parent)

  -- Dividend: bool
  index, dividend = gpw_wse_replayfulldepth_wats_v1_7_6_20.dividend.dissect(buffer, index, packet, parent)

  -- Subscription Right: bool
  index, subscription_right = gpw_wse_replayfulldepth_wats_v1_7_6_20.subscription_right.dissect(buffer, index, packet, parent)

  -- Interim Dividend Right: bool
  index, interim_dividend_right = gpw_wse_replayfulldepth_wats_v1_7_6_20.interim_dividend_right.dissect(buffer, index, packet, parent)

  -- Split: bool
  index, split = gpw_wse_replayfulldepth_wats_v1_7_6_20.split.dissect(buffer, index, packet, parent)

  -- Quotation System: QuotationSystem
  index, quotation_system = gpw_wse_replayfulldepth_wats_v1_7_6_20.quotation_system.dissect(buffer, index, packet, parent)

  -- Liquidity Support Pge: bool
  index, liquidity_support_pge = gpw_wse_replayfulldepth_wats_v1_7_6_20.liquidity_support_pge.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Product Summary
gpw_wse_replayfulldepth_wats_v1_7_6_20.product_summary.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.product_summary, buffer(offset, 0))
    local index = gpw_wse_replayfulldepth_wats_v1_7_6_20.product_summary.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.product_summary.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_wse_replayfulldepth_wats_v1_7_6_20.product_summary.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Instrument Summary: Provides brief instrument summary

gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_summary = {}

-- Size: Instrument Summary
gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_summary.size =
  gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.last_traded_price.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_price.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_price_type.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.adjusted_closing_price.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.adjusted_closing_price_reason.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.pct_change.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.vwap.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.no_trades.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.total_volume.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.total_value.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.opening_price.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.max_price.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.min_price.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.is_correction.size

-- Display: Instrument Summary
gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_summary.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument Summary
gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_summary.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Id: ElementId
  index, instrument_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_id.dissect(buffer, index, packet, parent)

  -- Last Traded Price: Price
  index, last_traded_price = gpw_wse_replayfulldepth_wats_v1_7_6_20.last_traded_price.dissect(buffer, index, packet, parent)

  -- Closing Price: Price
  index, closing_price = gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_price.dissect(buffer, index, packet, parent)

  -- Closing Price Type: ClosingPriceType
  index, closing_price_type = gpw_wse_replayfulldepth_wats_v1_7_6_20.closing_price_type.dissect(buffer, index, packet, parent)

  -- Adjusted Closing Price: Price
  index, adjusted_closing_price = gpw_wse_replayfulldepth_wats_v1_7_6_20.adjusted_closing_price.dissect(buffer, index, packet, parent)

  -- Adjusted Closing Price Reason: AdjustedClosingPriceReason
  index, adjusted_closing_price_reason = gpw_wse_replayfulldepth_wats_v1_7_6_20.adjusted_closing_price_reason.dissect(buffer, index, packet, parent)

  -- Pct Change: PercentageChange
  index, pct_change = gpw_wse_replayfulldepth_wats_v1_7_6_20.pct_change.dissect(buffer, index, packet, parent)

  -- Vwap: Price
  index, vwap = gpw_wse_replayfulldepth_wats_v1_7_6_20.vwap.dissect(buffer, index, packet, parent)

  -- No Trades: u64
  index, no_trades = gpw_wse_replayfulldepth_wats_v1_7_6_20.no_trades.dissect(buffer, index, packet, parent)

  -- Total Volume: Quantity
  index, total_volume = gpw_wse_replayfulldepth_wats_v1_7_6_20.total_volume.dissect(buffer, index, packet, parent)

  -- Total Value: Value
  index, total_value = gpw_wse_replayfulldepth_wats_v1_7_6_20.total_value.dissect(buffer, index, packet, parent)

  -- Opening Price: Price
  index, opening_price = gpw_wse_replayfulldepth_wats_v1_7_6_20.opening_price.dissect(buffer, index, packet, parent)

  -- Max Price: Price
  index, max_price = gpw_wse_replayfulldepth_wats_v1_7_6_20.max_price.dissect(buffer, index, packet, parent)

  -- Min Price: Price
  index, min_price = gpw_wse_replayfulldepth_wats_v1_7_6_20.min_price.dissect(buffer, index, packet, parent)

  -- Is Correction: bool
  index, is_correction = gpw_wse_replayfulldepth_wats_v1_7_6_20.is_correction.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Instrument Summary
gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_summary.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.instrument_summary, buffer(offset, 0))
    local index = gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_summary.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_summary.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_summary.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Collars: New trade price collars

gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_collars = {}

-- Size: Trade Collars
gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_collars.size =
  gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_type.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.price.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.lower.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.upper.size

-- Display: Trade Collars
gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_collars.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Collars
gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_collars.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Id: ElementId
  index, instrument_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_id.dissect(buffer, index, packet, parent)

  -- Collar Type: CollarType
  index, collar_type = gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_type.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = gpw_wse_replayfulldepth_wats_v1_7_6_20.price.dissect(buffer, index, packet, parent)

  -- Lower: Bound
  index, lower = gpw_wse_replayfulldepth_wats_v1_7_6_20.lower.dissect(buffer, index, packet, parent)

  -- Upper: Bound
  index, upper = gpw_wse_replayfulldepth_wats_v1_7_6_20.upper.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Collars
gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_collars.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.trade_collars, buffer(offset, 0))
    local index = gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_collars.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_collars.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_collars.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Collars: New order price collars

gpw_wse_replayfulldepth_wats_v1_7_6_20.order_collars = {}

-- Size: Order Collars
gpw_wse_replayfulldepth_wats_v1_7_6_20.order_collars.size =
  gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_type.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.price.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.lower_bid.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.upper_bid.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.lower_ask.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.upper_ask.size

-- Display: Order Collars
gpw_wse_replayfulldepth_wats_v1_7_6_20.order_collars.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Collars
gpw_wse_replayfulldepth_wats_v1_7_6_20.order_collars.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Id: ElementId
  index, instrument_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_id.dissect(buffer, index, packet, parent)

  -- Collar Type: CollarType
  index, collar_type = gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_type.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = gpw_wse_replayfulldepth_wats_v1_7_6_20.price.dissect(buffer, index, packet, parent)

  -- Lower Bid: Bound
  index, lower_bid = gpw_wse_replayfulldepth_wats_v1_7_6_20.lower_bid.dissect(buffer, index, packet, parent)

  -- Upper Bid: Bound
  index, upper_bid = gpw_wse_replayfulldepth_wats_v1_7_6_20.upper_bid.dissect(buffer, index, packet, parent)

  -- Lower Ask: Bound
  index, lower_ask = gpw_wse_replayfulldepth_wats_v1_7_6_20.lower_ask.dissect(buffer, index, packet, parent)

  -- Upper Ask: Bound
  index, upper_ask = gpw_wse_replayfulldepth_wats_v1_7_6_20.upper_ask.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Collars
gpw_wse_replayfulldepth_wats_v1_7_6_20.order_collars.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.order_collars, buffer(offset, 0))
    local index = gpw_wse_replayfulldepth_wats_v1_7_6_20.order_collars.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.order_collars.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_wse_replayfulldepth_wats_v1_7_6_20.order_collars.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Instrument Status Change: Start of a new trading phase

gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_status_change = {}

-- Size: Instrument Status Change
gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_status_change.size =
  gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_type.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.status.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.stressed_market.size

-- Display: Instrument Status Change
gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_status_change.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument Status Change
gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_status_change.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Id: ElementId
  index, instrument_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_id.dissect(buffer, index, packet, parent)

  -- Trading Phase Id: ElementId
  index, trading_phase_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_id.dissect(buffer, index, packet, parent)

  -- Trading Phase Type: TradingPhaseType
  index, trading_phase_type = gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_type.dissect(buffer, index, packet, parent)

  -- Status: InstrumentStatus
  index, status = gpw_wse_replayfulldepth_wats_v1_7_6_20.status.dissect(buffer, index, packet, parent)

  -- Stressed Market: bool
  index, stressed_market = gpw_wse_replayfulldepth_wats_v1_7_6_20.stressed_market.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Instrument Status Change
gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_status_change.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.instrument_status_change, buffer(offset, 0))
    local index = gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_status_change.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_status_change.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_status_change.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Public Product Identification

gpw_wse_replayfulldepth_wats_v1_7_6_20.public_product_identification = {}

-- Size: Public Product Identification
gpw_wse_replayfulldepth_wats_v1_7_6_20.public_product_identification.size =
  gpw_wse_replayfulldepth_wats_v1_7_6_20.product_identification.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.product_identification_type.size

-- Display: Public Product Identification
gpw_wse_replayfulldepth_wats_v1_7_6_20.public_product_identification.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Public Product Identification
gpw_wse_replayfulldepth_wats_v1_7_6_20.public_product_identification.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Product Identification: ProductIdentification
  index, product_identification = gpw_wse_replayfulldepth_wats_v1_7_6_20.product_identification.dissect(buffer, index, packet, parent)

  -- Product Identification Type: ProductIdentificationType
  index, product_identification_type = gpw_wse_replayfulldepth_wats_v1_7_6_20.product_identification_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Public Product Identification
gpw_wse_replayfulldepth_wats_v1_7_6_20.public_product_identification.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.public_product_identification, buffer(offset, 0))
    local index = gpw_wse_replayfulldepth_wats_v1_7_6_20.public_product_identification.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.public_product_identification.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_wse_replayfulldepth_wats_v1_7_6_20.public_product_identification.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Position Report: Report of open positions

gpw_wse_replayfulldepth_wats_v1_7_6_20.position_report = {}

-- Size: Position Report
gpw_wse_replayfulldepth_wats_v1_7_6_20.position_report.size =
  gpw_wse_replayfulldepth_wats_v1_7_6_20.public_product_identification.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.pos_type.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.open_positions.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_id.size

-- Display: Position Report
gpw_wse_replayfulldepth_wats_v1_7_6_20.position_report.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Position Report
gpw_wse_replayfulldepth_wats_v1_7_6_20.position_report.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Public Product Identification: Struct of 2 fields
  index, public_product_identification = gpw_wse_replayfulldepth_wats_v1_7_6_20.public_product_identification.dissect(buffer, index, packet, parent)

  -- Pos Type: PosType
  index, pos_type = gpw_wse_replayfulldepth_wats_v1_7_6_20.pos_type.dissect(buffer, index, packet, parent)

  -- Open Positions: u32
  index, open_positions = gpw_wse_replayfulldepth_wats_v1_7_6_20.open_positions.dissect(buffer, index, packet, parent)

  -- Trade Id: TradeId
  index, trade_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Position Report
gpw_wse_replayfulldepth_wats_v1_7_6_20.position_report.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.position_report, buffer(offset, 0))
    local index = gpw_wse_replayfulldepth_wats_v1_7_6_20.position_report.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.position_report.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_wse_replayfulldepth_wats_v1_7_6_20.position_report.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade: Enriched trade report

gpw_wse_replayfulldepth_wats_v1_7_6_20.trade = {}

-- Size: Trade
gpw_wse_replayfulldepth_wats_v1_7_6_20.trade.size =
  gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_settlement_value.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_date.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_timestamp.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.public_product_identification.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.price.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.price_currency.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.price_notation.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.quantity.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_nominal_value.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.nominal_currency.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.mic.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.publication_timestamp.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_to_be_cleared.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.pct_change.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.vwap.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.no_trades.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.total_volume.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.total_value.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.opening_price.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.max_price.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.min_price.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_market_mechanism.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_trading_mode.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_transaction_category.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_negotiation_indicator.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_agency_cross_trade_indicator.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_modification_indicator.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_benchmark_reference_price_indicator.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_special_dividend_indicator.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_off_book_automated_indicator.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_ordinary_trade_indicator.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_algorithmic_indicator.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_post_trade_deferral_reason.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_post_trade_deferral_type.size

-- Display: Trade
gpw_wse_replayfulldepth_wats_v1_7_6_20.trade.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade
gpw_wse_replayfulldepth_wats_v1_7_6_20.trade.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Id: ElementId
  index, instrument_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_id.dissect(buffer, index, packet, parent)

  -- Trade Settlement Value: Value
  index, trade_settlement_value = gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_settlement_value.dissect(buffer, index, packet, parent)

  -- Settlement Date: Date
  index, settlement_date = gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_date.dissect(buffer, index, packet, parent)

  -- Trading Timestamp: Timestamp
  index, trading_timestamp = gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_timestamp.dissect(buffer, index, packet, parent)

  -- Public Product Identification: Struct of 2 fields
  index, public_product_identification = gpw_wse_replayfulldepth_wats_v1_7_6_20.public_product_identification.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = gpw_wse_replayfulldepth_wats_v1_7_6_20.price.dissect(buffer, index, packet, parent)

  -- Price Currency: Currency
  index, price_currency = gpw_wse_replayfulldepth_wats_v1_7_6_20.price_currency.dissect(buffer, index, packet, parent)

  -- Price Notation: PriceExpressionType
  index, price_notation = gpw_wse_replayfulldepth_wats_v1_7_6_20.price_notation.dissect(buffer, index, packet, parent)

  -- Quantity: Quantity
  index, quantity = gpw_wse_replayfulldepth_wats_v1_7_6_20.quantity.dissect(buffer, index, packet, parent)

  -- Trade Nominal Value: Value
  index, trade_nominal_value = gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_nominal_value.dissect(buffer, index, packet, parent)

  -- Nominal Currency: Currency
  index, nominal_currency = gpw_wse_replayfulldepth_wats_v1_7_6_20.nominal_currency.dissect(buffer, index, packet, parent)

  -- Mic: MicCode
  index, mic = gpw_wse_replayfulldepth_wats_v1_7_6_20.mic.dissect(buffer, index, packet, parent)

  -- Publication Timestamp: Timestamp
  index, publication_timestamp = gpw_wse_replayfulldepth_wats_v1_7_6_20.publication_timestamp.dissect(buffer, index, packet, parent)

  -- Trade Id: TradeId
  index, trade_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_id.dissect(buffer, index, packet, parent)

  -- Trade To Be Cleared: bool
  index, trade_to_be_cleared = gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_to_be_cleared.dissect(buffer, index, packet, parent)

  -- Pct Change: PercentageChange
  index, pct_change = gpw_wse_replayfulldepth_wats_v1_7_6_20.pct_change.dissect(buffer, index, packet, parent)

  -- Vwap: Price
  index, vwap = gpw_wse_replayfulldepth_wats_v1_7_6_20.vwap.dissect(buffer, index, packet, parent)

  -- No Trades: u64
  index, no_trades = gpw_wse_replayfulldepth_wats_v1_7_6_20.no_trades.dissect(buffer, index, packet, parent)

  -- Total Volume: Quantity
  index, total_volume = gpw_wse_replayfulldepth_wats_v1_7_6_20.total_volume.dissect(buffer, index, packet, parent)

  -- Total Value: Value
  index, total_value = gpw_wse_replayfulldepth_wats_v1_7_6_20.total_value.dissect(buffer, index, packet, parent)

  -- Opening Price: Price
  index, opening_price = gpw_wse_replayfulldepth_wats_v1_7_6_20.opening_price.dissect(buffer, index, packet, parent)

  -- Max Price: Price
  index, max_price = gpw_wse_replayfulldepth_wats_v1_7_6_20.max_price.dissect(buffer, index, packet, parent)

  -- Min Price: Price
  index, min_price = gpw_wse_replayfulldepth_wats_v1_7_6_20.min_price.dissect(buffer, index, packet, parent)

  -- Mmt Market Mechanism: MmtMarketMechanism
  index, mmt_market_mechanism = gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_market_mechanism.dissect(buffer, index, packet, parent)

  -- Mmt Trading Mode: MmtTradingMode
  index, mmt_trading_mode = gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_trading_mode.dissect(buffer, index, packet, parent)

  -- Mmt Transaction Category: MmtTransactionCategory
  index, mmt_transaction_category = gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_transaction_category.dissect(buffer, index, packet, parent)

  -- Mmt Negotiation Indicator: MmtNegotiationIndicator
  index, mmt_negotiation_indicator = gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_negotiation_indicator.dissect(buffer, index, packet, parent)

  -- Mmt Agency Cross Trade Indicator: MmtAgencyCrossTradeIndicator
  index, mmt_agency_cross_trade_indicator = gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_agency_cross_trade_indicator.dissect(buffer, index, packet, parent)

  -- Mmt Modification Indicator: MmtModificationIndicator
  index, mmt_modification_indicator = gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_modification_indicator.dissect(buffer, index, packet, parent)

  -- Mmt Benchmark Reference Price Indicator: MmtBenchmarkReferencePriceIndicator
  index, mmt_benchmark_reference_price_indicator = gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_benchmark_reference_price_indicator.dissect(buffer, index, packet, parent)

  -- Mmt Special Dividend Indicator: MmtSpecialDividendIndicator
  index, mmt_special_dividend_indicator = gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_special_dividend_indicator.dissect(buffer, index, packet, parent)

  -- Mmt Off Book Automated Indicator: MmtOffBookAutomatedIndicator
  index, mmt_off_book_automated_indicator = gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_off_book_automated_indicator.dissect(buffer, index, packet, parent)

  -- Mmt Ordinary Trade Indicator: MmtOrdinaryTradeIndicator
  index, mmt_ordinary_trade_indicator = gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_ordinary_trade_indicator.dissect(buffer, index, packet, parent)

  -- Mmt Algorithmic Indicator: MmtAlgorithmicIndicator
  index, mmt_algorithmic_indicator = gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_algorithmic_indicator.dissect(buffer, index, packet, parent)

  -- Mmt Post Trade Deferral Reason: MmtPostTradeDeferralReason
  index, mmt_post_trade_deferral_reason = gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_post_trade_deferral_reason.dissect(buffer, index, packet, parent)

  -- Mmt Post Trade Deferral Type: MmtPostTradeDeferralType
  index, mmt_post_trade_deferral_type = gpw_wse_replayfulldepth_wats_v1_7_6_20.mmt_post_trade_deferral_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade
gpw_wse_replayfulldepth_wats_v1_7_6_20.trade.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.trade, buffer(offset, 0))
    local index = gpw_wse_replayfulldepth_wats_v1_7_6_20.trade.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.trade.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_wse_replayfulldepth_wats_v1_7_6_20.trade.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Top Price Level Update: BBO Level 1

gpw_wse_replayfulldepth_wats_v1_7_6_20.top_price_level_update = {}

-- Size: Top Price Level Update
gpw_wse_replayfulldepth_wats_v1_7_6_20.top_price_level_update.size =
  gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.price.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.quantity.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.side.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.order_count.size

-- Display: Top Price Level Update
gpw_wse_replayfulldepth_wats_v1_7_6_20.top_price_level_update.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Top Price Level Update
gpw_wse_replayfulldepth_wats_v1_7_6_20.top_price_level_update.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Id: ElementId
  index, instrument_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_id.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = gpw_wse_replayfulldepth_wats_v1_7_6_20.price.dissect(buffer, index, packet, parent)

  -- Quantity: Quantity
  index, quantity = gpw_wse_replayfulldepth_wats_v1_7_6_20.quantity.dissect(buffer, index, packet, parent)

  -- Side: OrderSide
  index, side = gpw_wse_replayfulldepth_wats_v1_7_6_20.side.dissect(buffer, index, packet, parent)

  -- Order Count: OrderCount
  index, order_count = gpw_wse_replayfulldepth_wats_v1_7_6_20.order_count.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Top Price Level Update
gpw_wse_replayfulldepth_wats_v1_7_6_20.top_price_level_update.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.top_price_level_update, buffer(offset, 0))
    local index = gpw_wse_replayfulldepth_wats_v1_7_6_20.top_price_level_update.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.top_price_level_update.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_wse_replayfulldepth_wats_v1_7_6_20.top_price_level_update.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Price Level

gpw_wse_replayfulldepth_wats_v1_7_6_20.price_level = {}

-- Size: Price Level
gpw_wse_replayfulldepth_wats_v1_7_6_20.price_level.size =
  gpw_wse_replayfulldepth_wats_v1_7_6_20.is_encrypted.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.encryption_offset.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.encryption_key_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.price.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.quantity.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.order_count.size

-- Display: Price Level
gpw_wse_replayfulldepth_wats_v1_7_6_20.price_level.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Price Level
gpw_wse_replayfulldepth_wats_v1_7_6_20.price_level.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Is Encrypted: bool
  index, is_encrypted = gpw_wse_replayfulldepth_wats_v1_7_6_20.is_encrypted.dissect(buffer, index, packet, parent)

  -- Encryption Offset: u64
  index, encryption_offset = gpw_wse_replayfulldepth_wats_v1_7_6_20.encryption_offset.dissect(buffer, index, packet, parent)

  -- Encryption Key Id: ElementId
  index, encryption_key_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.encryption_key_id.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = gpw_wse_replayfulldepth_wats_v1_7_6_20.price.dissect(buffer, index, packet, parent)

  -- Quantity: Quantity
  index, quantity = gpw_wse_replayfulldepth_wats_v1_7_6_20.quantity.dissect(buffer, index, packet, parent)

  -- Order Count: OrderCount
  index, order_count = gpw_wse_replayfulldepth_wats_v1_7_6_20.order_count.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Price Level
gpw_wse_replayfulldepth_wats_v1_7_6_20.price_level.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.price_level, buffer(offset, 0))
    local index = gpw_wse_replayfulldepth_wats_v1_7_6_20.price_level.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.price_level.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_wse_replayfulldepth_wats_v1_7_6_20.price_level.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sell: PriceLevel table

gpw_wse_replayfulldepth_wats_v1_7_6_20.sell = {}

-- Size: Sell
gpw_wse_replayfulldepth_wats_v1_7_6_20.sell.size =
  gpw_wse_replayfulldepth_wats_v1_7_6_20.price_level.size

-- Display: Sell
gpw_wse_replayfulldepth_wats_v1_7_6_20.sell.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sell
gpw_wse_replayfulldepth_wats_v1_7_6_20.sell.fields = function(buffer, offset, packet, parent, sell_index)
  local index = offset

  -- Implicit Sell Index
  if sell_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.sell_index, sell_index)
    tree.set_generated(iteration)
  end

  -- Price Level: Struct of 6 fields
  index, price_level = gpw_wse_replayfulldepth_wats_v1_7_6_20.price_level.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sell
gpw_wse_replayfulldepth_wats_v1_7_6_20.sell.dissect = function(buffer, offset, packet, parent, sell_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.sell, buffer(offset, 0))
    local index = gpw_wse_replayfulldepth_wats_v1_7_6_20.sell.fields(buffer, offset, packet, parent, sell_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.sell.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_wse_replayfulldepth_wats_v1_7_6_20.sell.fields(buffer, offset, packet, parent, sell_index)
  end
end

-- ***********************************************************************
-- Buy: PriceLevel table

gpw_wse_replayfulldepth_wats_v1_7_6_20.buy = {}

-- Size: Buy
gpw_wse_replayfulldepth_wats_v1_7_6_20.buy.size =
  gpw_wse_replayfulldepth_wats_v1_7_6_20.price_level.size

-- Display: Buy
gpw_wse_replayfulldepth_wats_v1_7_6_20.buy.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Buy
gpw_wse_replayfulldepth_wats_v1_7_6_20.buy.fields = function(buffer, offset, packet, parent, buy_index)
  local index = offset

  -- Implicit Buy Index
  if buy_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.buy_index, buy_index)
    tree.set_generated(iteration)
  end

  -- Price Level: Struct of 6 fields
  index, price_level = gpw_wse_replayfulldepth_wats_v1_7_6_20.price_level.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Buy
gpw_wse_replayfulldepth_wats_v1_7_6_20.buy.dissect = function(buffer, offset, packet, parent, buy_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.buy, buffer(offset, 0))
    local index = gpw_wse_replayfulldepth_wats_v1_7_6_20.buy.fields(buffer, offset, packet, parent, buy_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.buy.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_wse_replayfulldepth_wats_v1_7_6_20.buy.fields(buffer, offset, packet, parent, buy_index)
  end
end

-- ***********************************************************************
-- Price Level Snapshot: BBO price levels and volumes

gpw_wse_replayfulldepth_wats_v1_7_6_20.price_level_snapshot = {}

-- Size: Price Level Snapshot
gpw_wse_replayfulldepth_wats_v1_7_6_20.price_level_snapshot.size =
  gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.max_depth.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.mm_buy_quote_level.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.mm_sell_quote_level.size + 
  5 * gpw_wse_replayfulldepth_wats_v1_7_6_20.buy.size + 
  5 * gpw_wse_replayfulldepth_wats_v1_7_6_20.sell.size

-- Display: Price Level Snapshot
gpw_wse_replayfulldepth_wats_v1_7_6_20.price_level_snapshot.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Price Level Snapshot
gpw_wse_replayfulldepth_wats_v1_7_6_20.price_level_snapshot.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Id: ElementId
  index, instrument_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_id.dissect(buffer, index, packet, parent)

  -- Max Depth: u8
  index, max_depth = gpw_wse_replayfulldepth_wats_v1_7_6_20.max_depth.dissect(buffer, index, packet, parent)

  -- Mm Buy Quote Level: u8
  index, mm_buy_quote_level = gpw_wse_replayfulldepth_wats_v1_7_6_20.mm_buy_quote_level.dissect(buffer, index, packet, parent)

  -- Mm Sell Quote Level: u8
  index, mm_sell_quote_level = gpw_wse_replayfulldepth_wats_v1_7_6_20.mm_sell_quote_level.dissect(buffer, index, packet, parent)

  -- Array Of: Buy
  for buy_index = 1, 5 do
    index, buy = gpw_wse_replayfulldepth_wats_v1_7_6_20.buy.dissect(buffer, index, packet, parent, buy_index)
  end

  -- Array Of: Sell
  for sell_index = 1, 5 do
    index, sell = gpw_wse_replayfulldepth_wats_v1_7_6_20.sell.dissect(buffer, index, packet, parent, sell_index)
  end

  return index
end

-- Dissect: Price Level Snapshot
gpw_wse_replayfulldepth_wats_v1_7_6_20.price_level_snapshot.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.price_level_snapshot, buffer(offset, 0))
    local index = gpw_wse_replayfulldepth_wats_v1_7_6_20.price_level_snapshot.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.price_level_snapshot.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_wse_replayfulldepth_wats_v1_7_6_20.price_level_snapshot.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Update: Updates IMP/IMV and BBO during an auction

gpw_wse_replayfulldepth_wats_v1_7_6_20.auction_update = {}

-- Size: Auction Update
gpw_wse_replayfulldepth_wats_v1_7_6_20.auction_update.size =
  gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.indicative_matching_price.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.indicative_matching_volume.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.total_sell_quantity_at_imp.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.total_buy_quantity_at_imp.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.best_sell_level.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.best_sell_level_quantity.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.best_buy_level.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.best_buy_level_quantity.size

-- Display: Auction Update
gpw_wse_replayfulldepth_wats_v1_7_6_20.auction_update.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Update
gpw_wse_replayfulldepth_wats_v1_7_6_20.auction_update.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Id: ElementId
  index, instrument_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_id.dissect(buffer, index, packet, parent)

  -- Indicative Matching Price: Price
  index, indicative_matching_price = gpw_wse_replayfulldepth_wats_v1_7_6_20.indicative_matching_price.dissect(buffer, index, packet, parent)

  -- Indicative Matching Volume: Quantity
  index, indicative_matching_volume = gpw_wse_replayfulldepth_wats_v1_7_6_20.indicative_matching_volume.dissect(buffer, index, packet, parent)

  -- Total Sell Quantity At Imp: Quantity
  index, total_sell_quantity_at_imp = gpw_wse_replayfulldepth_wats_v1_7_6_20.total_sell_quantity_at_imp.dissect(buffer, index, packet, parent)

  -- Total Buy Quantity At Imp: Quantity
  index, total_buy_quantity_at_imp = gpw_wse_replayfulldepth_wats_v1_7_6_20.total_buy_quantity_at_imp.dissect(buffer, index, packet, parent)

  -- Best Sell Level: Price
  index, best_sell_level = gpw_wse_replayfulldepth_wats_v1_7_6_20.best_sell_level.dissect(buffer, index, packet, parent)

  -- Best Sell Level Quantity: Quantity
  index, best_sell_level_quantity = gpw_wse_replayfulldepth_wats_v1_7_6_20.best_sell_level_quantity.dissect(buffer, index, packet, parent)

  -- Best Buy Level: Price
  index, best_buy_level = gpw_wse_replayfulldepth_wats_v1_7_6_20.best_buy_level.dissect(buffer, index, packet, parent)

  -- Best Buy Level Quantity: Quantity
  index, best_buy_level_quantity = gpw_wse_replayfulldepth_wats_v1_7_6_20.best_buy_level_quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Update
gpw_wse_replayfulldepth_wats_v1_7_6_20.auction_update.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.auction_update, buffer(offset, 0))
    local index = gpw_wse_replayfulldepth_wats_v1_7_6_20.auction_update.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.auction_update.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_wse_replayfulldepth_wats_v1_7_6_20.auction_update.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Summary: Auction summary, including auction price and quantity

gpw_wse_replayfulldepth_wats_v1_7_6_20.auction_summary = {}

-- Size: Auction Summary
gpw_wse_replayfulldepth_wats_v1_7_6_20.auction_summary.size =
  gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.price.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.quantity.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.auction_type.size

-- Display: Auction Summary
gpw_wse_replayfulldepth_wats_v1_7_6_20.auction_summary.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Summary
gpw_wse_replayfulldepth_wats_v1_7_6_20.auction_summary.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Id: ElementId
  index, instrument_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_id.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = gpw_wse_replayfulldepth_wats_v1_7_6_20.price.dissect(buffer, index, packet, parent)

  -- Quantity: Quantity
  index, quantity = gpw_wse_replayfulldepth_wats_v1_7_6_20.quantity.dissect(buffer, index, packet, parent)

  -- Auction Type: AuctionType
  index, auction_type = gpw_wse_replayfulldepth_wats_v1_7_6_20.auction_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Summary
gpw_wse_replayfulldepth_wats_v1_7_6_20.auction_summary.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.auction_summary, buffer(offset, 0))
    local index = gpw_wse_replayfulldepth_wats_v1_7_6_20.auction_summary.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.auction_summary.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_wse_replayfulldepth_wats_v1_7_6_20.auction_summary.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Presence Flags Index Portfolio Entry Presence Flags: Indicates presence of values within
-- IndexPortfolioEntry fields

gpw_wse_replayfulldepth_wats_v1_7_6_20.presence_flags_index_portfolio_entry_presence_flags = {}

-- Size: Presence Flags Index Portfolio Entry Presence Flags
gpw_wse_replayfulldepth_wats_v1_7_6_20.presence_flags_index_portfolio_entry_presence_flags.size = 1

-- Parse: Presence Flags Index Portfolio Entry Presence Flags
gpw_wse_replayfulldepth_wats_v1_7_6_20.presence_flags_index_portfolio_entry_presence_flags.parse = TvbRange.le_uint

-- Display: Presence Flags Index Portfolio Entry Presence Flags
gpw_wse_replayfulldepth_wats_v1_7_6_20.presence_flags_index_portfolio_entry_presence_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Has Instrument Id flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Has Instrument Id"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Presence Flags Index Portfolio Entry Presence Flags
gpw_wse_replayfulldepth_wats_v1_7_6_20.presence_flags_index_portfolio_entry_presence_flags.bits = function(range, value, packet, parent)

  -- Has Instrument Id: 1 Bit
  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.has_instrument_id, range, value)

  -- Reserved 17 Index Portfolio Entry Presence Flags: 7 Bit
  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.reserved_17_index_portfolio_entry_presence_flags, range, value)
end

-- Dissect: Presence Flags Index Portfolio Entry Presence Flags
gpw_wse_replayfulldepth_wats_v1_7_6_20.presence_flags_index_portfolio_entry_presence_flags.dissect = function(buffer, offset, packet, parent)
  local size = gpw_wse_replayfulldepth_wats_v1_7_6_20.presence_flags_index_portfolio_entry_presence_flags.size
  local range = buffer(offset, size)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.presence_flags_index_portfolio_entry_presence_flags.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.presence_flags_index_portfolio_entry_presence_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.presence_flags_index_portfolio_entry_presence_flags, range, display)

  if show.structs then
    gpw_wse_replayfulldepth_wats_v1_7_6_20.presence_flags_index_portfolio_entry_presence_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Index Portfolio Entry: The message contains information about a product providing the index
-- portfolio

gpw_wse_replayfulldepth_wats_v1_7_6_20.index_portfolio_entry = {}

-- Size: Index Portfolio Entry
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_portfolio_entry.size =
  gpw_wse_replayfulldepth_wats_v1_7_6_20.id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.index_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.presence_flags_index_portfolio_entry_presence_flags.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.public_product_identification.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.mic.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.currency.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_packet.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.suspended.size

-- Display: Index Portfolio Entry
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_portfolio_entry.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Index Portfolio Entry
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_portfolio_entry.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Id: ElementId
  index, id = gpw_wse_replayfulldepth_wats_v1_7_6_20.id.dissect(buffer, index, packet, parent)

  -- Index Id: ElementId
  index, index_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_id.dissect(buffer, index, packet, parent)

  -- Presence Flags Index Portfolio Entry Presence Flags: Struct of 2 fields
  index, presence_flags_index_portfolio_entry_presence_flags = gpw_wse_replayfulldepth_wats_v1_7_6_20.presence_flags_index_portfolio_entry_presence_flags.dissect(buffer, index, packet, parent)

  -- Instrument Id: ElementId
  index, instrument_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_id.dissect(buffer, index, packet, parent)

  -- Public Product Identification: Struct of 2 fields
  index, public_product_identification = gpw_wse_replayfulldepth_wats_v1_7_6_20.public_product_identification.dissect(buffer, index, packet, parent)

  -- Mic: MicCode
  index, mic = gpw_wse_replayfulldepth_wats_v1_7_6_20.mic.dissect(buffer, index, packet, parent)

  -- Currency: Currency
  index, currency = gpw_wse_replayfulldepth_wats_v1_7_6_20.currency.dissect(buffer, index, packet, parent)

  -- Instrument Packet: u64
  index, instrument_packet = gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_packet.dissect(buffer, index, packet, parent)

  -- Suspended: bool
  index, suspended = gpw_wse_replayfulldepth_wats_v1_7_6_20.suspended.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Index Portfolio Entry
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_portfolio_entry.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.index_portfolio_entry, buffer(offset, 0))
    local index = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_portfolio_entry.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_portfolio_entry.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_wse_replayfulldepth_wats_v1_7_6_20.index_portfolio_entry.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Product Identification Public Product Identification: PublicProductIdentification

gpw_wse_replayfulldepth_wats_v1_7_6_20.product_identification_public_product_identification = {}

-- Size: Product Identification Public Product Identification
gpw_wse_replayfulldepth_wats_v1_7_6_20.product_identification_public_product_identification.size =
  gpw_wse_replayfulldepth_wats_v1_7_6_20.product_identification.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.product_identification_type.size

-- Display: Product Identification Public Product Identification
gpw_wse_replayfulldepth_wats_v1_7_6_20.product_identification_public_product_identification.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Product Identification Public Product Identification
gpw_wse_replayfulldepth_wats_v1_7_6_20.product_identification_public_product_identification.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Product Identification: ProductIdentification
  index, product_identification = gpw_wse_replayfulldepth_wats_v1_7_6_20.product_identification.dissect(buffer, index, packet, parent)

  -- Product Identification Type: ProductIdentificationType
  index, product_identification_type = gpw_wse_replayfulldepth_wats_v1_7_6_20.product_identification_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Product Identification Public Product Identification
gpw_wse_replayfulldepth_wats_v1_7_6_20.product_identification_public_product_identification.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.product_identification_public_product_identification, buffer(offset, 0))
    local index = gpw_wse_replayfulldepth_wats_v1_7_6_20.product_identification_public_product_identification.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.product_identification_public_product_identification.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_wse_replayfulldepth_wats_v1_7_6_20.product_identification_public_product_identification.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Index Underlying

gpw_wse_replayfulldepth_wats_v1_7_6_20.index_underlying = {}

-- Size: Index Underlying
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_underlying.size =
  gpw_wse_replayfulldepth_wats_v1_7_6_20.product_identification_public_product_identification.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.index_underlying_type.size

-- Display: Index Underlying
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_underlying.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Index Underlying
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_underlying.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Product Identification Public Product Identification: Struct of 2 fields
  index, product_identification_public_product_identification = gpw_wse_replayfulldepth_wats_v1_7_6_20.product_identification_public_product_identification.dissect(buffer, index, packet, parent)

  -- Index Underlying Type: IndexUnderlyingType
  index, index_underlying_type = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_underlying_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Index Underlying
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_underlying.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.index_underlying, buffer(offset, 0))
    local index = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_underlying.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_underlying.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_wse_replayfulldepth_wats_v1_7_6_20.index_underlying.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Items: IndexUnderlying Array

gpw_wse_replayfulldepth_wats_v1_7_6_20.items = {}

-- Size: Items
gpw_wse_replayfulldepth_wats_v1_7_6_20.items.size =
  gpw_wse_replayfulldepth_wats_v1_7_6_20.index_underlying.size

-- Display: Items
gpw_wse_replayfulldepth_wats_v1_7_6_20.items.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Items
gpw_wse_replayfulldepth_wats_v1_7_6_20.items.fields = function(buffer, offset, packet, parent, items_index)
  local index = offset

  -- Implicit Items Index
  if items_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.items_index, items_index)
    tree.set_generated(iteration)
  end

  -- Index Underlying: Struct of 2 fields
  index, index_underlying = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_underlying.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Items
gpw_wse_replayfulldepth_wats_v1_7_6_20.items.dissect = function(buffer, offset, packet, parent, items_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.items, buffer(offset, 0))
    local index = gpw_wse_replayfulldepth_wats_v1_7_6_20.items.fields(buffer, offset, packet, parent, items_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.items.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_wse_replayfulldepth_wats_v1_7_6_20.items.fields(buffer, offset, packet, parent, items_index)
  end
end

-- ***********************************************************************
-- Index Underlyings

gpw_wse_replayfulldepth_wats_v1_7_6_20.index_underlyings = {}

-- Size: Index Underlyings
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_underlyings.size =
  gpw_wse_replayfulldepth_wats_v1_7_6_20.count.size + 
  3 * gpw_wse_replayfulldepth_wats_v1_7_6_20.items.size

-- Display: Index Underlyings
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_underlyings.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Index Underlyings
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_underlyings.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Count: u8
  index, count = gpw_wse_replayfulldepth_wats_v1_7_6_20.count.dissect(buffer, index, packet, parent)

  -- Array Of: Items
  for items_index = 1, 3 do
    index, items = gpw_wse_replayfulldepth_wats_v1_7_6_20.items.dissect(buffer, index, packet, parent, items_index)
  end

  return index
end

-- Dissect: Index Underlyings
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_underlyings.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.index_underlyings, buffer(offset, 0))
    local index = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_underlyings.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_underlyings.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_wse_replayfulldepth_wats_v1_7_6_20.index_underlyings.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Presence Flags Index Params Presence Flags: Indicates presence of values within IndexParams
-- fields

gpw_wse_replayfulldepth_wats_v1_7_6_20.presence_flags_index_params_presence_flags = {}

-- Size: Presence Flags Index Params Presence Flags
gpw_wse_replayfulldepth_wats_v1_7_6_20.presence_flags_index_params_presence_flags.size = 1

-- Parse: Presence Flags Index Params Presence Flags
gpw_wse_replayfulldepth_wats_v1_7_6_20.presence_flags_index_params_presence_flags.parse = TvbRange.le_uint

-- Display: Presence Flags Index Params Presence Flags
gpw_wse_replayfulldepth_wats_v1_7_6_20.presence_flags_index_params_presence_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Has Days Since Last Publication flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Has Days Since Last Publication"
  end
  -- Is Has Number Of Dividends flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Has Number Of Dividends"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Presence Flags Index Params Presence Flags
gpw_wse_replayfulldepth_wats_v1_7_6_20.presence_flags_index_params_presence_flags.bits = function(range, value, packet, parent)

  -- Has Days Since Last Publication: 1 Bit
  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.has_days_since_last_publication, range, value)

  -- Has Number Of Dividends: 1 Bit
  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.has_number_of_dividends, range, value)

  -- Reserved 27 Index Params Presence Flags: 6 Bit
  tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.reserved_27_index_params_presence_flags, range, value)
end

-- Dissect: Presence Flags Index Params Presence Flags
gpw_wse_replayfulldepth_wats_v1_7_6_20.presence_flags_index_params_presence_flags.dissect = function(buffer, offset, packet, parent)
  local size = gpw_wse_replayfulldepth_wats_v1_7_6_20.presence_flags_index_params_presence_flags.size
  local range = buffer(offset, size)
  local value = gpw_wse_replayfulldepth_wats_v1_7_6_20.presence_flags_index_params_presence_flags.parse(range)
  local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.presence_flags_index_params_presence_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.presence_flags_index_params_presence_flags, range, display)

  if show.structs then
    gpw_wse_replayfulldepth_wats_v1_7_6_20.presence_flags_index_params_presence_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Index Params: The metadata message for the given index

gpw_wse_replayfulldepth_wats_v1_7_6_20.index_params = {}

-- Size: Index Params
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_params.size =
  gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.index_base_value.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.index_base_capitalisation.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.index_base_date.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.correction_coefficient.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.num_of_components.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.index_publication_schedule.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.index_type.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.presence_flags_index_params_presence_flags.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.days_since_last_publication.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.number_of_dividends.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.index_underlyings.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.publication_order.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.currency.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.date_validity.size

-- Display: Index Params
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_params.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Index Params
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_params.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Id: ElementId
  index, instrument_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_id.dissect(buffer, index, packet, parent)

  -- Index Base Value: IndexValue
  index, index_base_value = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_base_value.dissect(buffer, index, packet, parent)

  -- Index Base Capitalisation: Value
  index, index_base_capitalisation = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_base_capitalisation.dissect(buffer, index, packet, parent)

  -- Index Base Date: Date
  index, index_base_date = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_base_date.dissect(buffer, index, packet, parent)

  -- Correction Coefficient: Number
  index, correction_coefficient = gpw_wse_replayfulldepth_wats_v1_7_6_20.correction_coefficient.dissect(buffer, index, packet, parent)

  -- Num Of Components: u16
  index, num_of_components = gpw_wse_replayfulldepth_wats_v1_7_6_20.num_of_components.dissect(buffer, index, packet, parent)

  -- Index Publication Schedule: IndexPublicationSchedule
  index, index_publication_schedule = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_publication_schedule.dissect(buffer, index, packet, parent)

  -- Index Type: IndexType
  index, index_type = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_type.dissect(buffer, index, packet, parent)

  -- Presence Flags Index Params Presence Flags: Struct of 3 fields
  index, presence_flags_index_params_presence_flags = gpw_wse_replayfulldepth_wats_v1_7_6_20.presence_flags_index_params_presence_flags.dissect(buffer, index, packet, parent)

  -- Days Since Last Publication: u8
  index, days_since_last_publication = gpw_wse_replayfulldepth_wats_v1_7_6_20.days_since_last_publication.dissect(buffer, index, packet, parent)

  -- Number Of Dividends: u16
  index, number_of_dividends = gpw_wse_replayfulldepth_wats_v1_7_6_20.number_of_dividends.dissect(buffer, index, packet, parent)

  -- Index Underlyings: Struct of 2 fields
  index, index_underlyings = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_underlyings.dissect(buffer, index, packet, parent)

  -- Publication Order: u16
  index, publication_order = gpw_wse_replayfulldepth_wats_v1_7_6_20.publication_order.dissect(buffer, index, packet, parent)

  -- Currency: Currency
  index, currency = gpw_wse_replayfulldepth_wats_v1_7_6_20.currency.dissect(buffer, index, packet, parent)

  -- Date Validity: Date
  index, date_validity = gpw_wse_replayfulldepth_wats_v1_7_6_20.date_validity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Index Params
gpw_wse_replayfulldepth_wats_v1_7_6_20.index_params.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.index_params, buffer(offset, 0))
    local index = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_params.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_params.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_wse_replayfulldepth_wats_v1_7_6_20.index_params.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Indexation Table Entry: Message describing an indexation table entry

gpw_wse_replayfulldepth_wats_v1_7_6_20.indexation_table_entry = {}

-- Size: Indexation Table Entry
gpw_wse_replayfulldepth_wats_v1_7_6_20.indexation_table_entry.size =
  gpw_wse_replayfulldepth_wats_v1_7_6_20.product_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.indexation_table_entry_date.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.indexation_table_entry_value.size

-- Display: Indexation Table Entry
gpw_wse_replayfulldepth_wats_v1_7_6_20.indexation_table_entry.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Indexation Table Entry
gpw_wse_replayfulldepth_wats_v1_7_6_20.indexation_table_entry.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Product Id: ElementId
  index, product_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.product_id.dissect(buffer, index, packet, parent)

  -- Indexation Table Entry Date: Date
  index, indexation_table_entry_date = gpw_wse_replayfulldepth_wats_v1_7_6_20.indexation_table_entry_date.dissect(buffer, index, packet, parent)

  -- Indexation Table Entry Value: Number
  index, indexation_table_entry_value = gpw_wse_replayfulldepth_wats_v1_7_6_20.indexation_table_entry_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Indexation Table Entry
gpw_wse_replayfulldepth_wats_v1_7_6_20.indexation_table_entry.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.indexation_table_entry, buffer(offset, 0))
    local index = gpw_wse_replayfulldepth_wats_v1_7_6_20.indexation_table_entry.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.indexation_table_entry.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_wse_replayfulldepth_wats_v1_7_6_20.indexation_table_entry.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Accrued Interest Table Entry: Message describing an accrued interest table entry

gpw_wse_replayfulldepth_wats_v1_7_6_20.accrued_interest_table_entry = {}

-- Size: Accrued Interest Table Entry
gpw_wse_replayfulldepth_wats_v1_7_6_20.accrued_interest_table_entry.size =
  gpw_wse_replayfulldepth_wats_v1_7_6_20.product_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.accrued_interest_table_entry_date.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.accrued_interest_table_entry_value.size

-- Display: Accrued Interest Table Entry
gpw_wse_replayfulldepth_wats_v1_7_6_20.accrued_interest_table_entry.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Accrued Interest Table Entry
gpw_wse_replayfulldepth_wats_v1_7_6_20.accrued_interest_table_entry.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Product Id: ElementId
  index, product_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.product_id.dissect(buffer, index, packet, parent)

  -- Accrued Interest Table Entry Date: Date
  index, accrued_interest_table_entry_date = gpw_wse_replayfulldepth_wats_v1_7_6_20.accrued_interest_table_entry_date.dissect(buffer, index, packet, parent)

  -- Accrued Interest Table Entry Value: Number
  index, accrued_interest_table_entry_value = gpw_wse_replayfulldepth_wats_v1_7_6_20.accrued_interest_table_entry_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Accrued Interest Table Entry
gpw_wse_replayfulldepth_wats_v1_7_6_20.accrued_interest_table_entry.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.accrued_interest_table_entry, buffer(offset, 0))
    local index = gpw_wse_replayfulldepth_wats_v1_7_6_20.accrued_interest_table_entry.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.accrued_interest_table_entry.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_wse_replayfulldepth_wats_v1_7_6_20.accrued_interest_table_entry.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Instrument: Definition of a financial instrument

gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument = {}

-- Size: Instrument
gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument.size =
  gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.product_type.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.product_subtype.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.first_trading_date.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.last_trading_date.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.product_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.currency.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.iceberg_min_value.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.lot_size.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.price_expression_type.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.calendar_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.market_structure_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.tick_table_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.reference_instrument_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_group_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_schedule_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.description.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.mic.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.nominal_value.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.nominal_value_type.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.multiplier.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.strike_price.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.strike_price_currency.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.product_identification.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.product_identification_type.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_calendar_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.bond_coupon_type.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_min_price.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_max_price.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_min_quantity.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_max_quantity.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_max_value.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_min_value.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.liquidity.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.market_model_type.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.issuer.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.issuer_reg_country.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.underlying_instrument_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.product_code.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.cfi.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.fisn.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.issue_size.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.nominal_currency.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.us_indicator.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.expiry_date.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.version_number.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_type.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.option_type.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.exercise_type.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.product_name.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.reference_price.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.status.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.initial_phase_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.threshold_max.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.threshold_min.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.is_leverage.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.accrued_interest_value.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.kid.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.kid_issue_date.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.value_at_risk.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.external_underlying_id.size

-- Display: Instrument
gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument
gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Id: ElementId
  index, instrument_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_id.dissect(buffer, index, packet, parent)

  -- Product Type: ProductType
  index, product_type = gpw_wse_replayfulldepth_wats_v1_7_6_20.product_type.dissect(buffer, index, packet, parent)

  -- Product Subtype: ProductSubtype
  index, product_subtype = gpw_wse_replayfulldepth_wats_v1_7_6_20.product_subtype.dissect(buffer, index, packet, parent)

  -- First Trading Date: Date
  index, first_trading_date = gpw_wse_replayfulldepth_wats_v1_7_6_20.first_trading_date.dissect(buffer, index, packet, parent)

  -- Last Trading Date: Date
  index, last_trading_date = gpw_wse_replayfulldepth_wats_v1_7_6_20.last_trading_date.dissect(buffer, index, packet, parent)

  -- Product Id: ElementId
  index, product_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.product_id.dissect(buffer, index, packet, parent)

  -- Currency: Currency
  index, currency = gpw_wse_replayfulldepth_wats_v1_7_6_20.currency.dissect(buffer, index, packet, parent)

  -- Iceberg Min Value: Value
  index, iceberg_min_value = gpw_wse_replayfulldepth_wats_v1_7_6_20.iceberg_min_value.dissect(buffer, index, packet, parent)

  -- Lot Size: LotSize
  index, lot_size = gpw_wse_replayfulldepth_wats_v1_7_6_20.lot_size.dissect(buffer, index, packet, parent)

  -- Price Expression Type: PriceExpressionType
  index, price_expression_type = gpw_wse_replayfulldepth_wats_v1_7_6_20.price_expression_type.dissect(buffer, index, packet, parent)

  -- Calendar Id: ElementId
  index, calendar_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.calendar_id.dissect(buffer, index, packet, parent)

  -- Market Structure Id: ElementId
  index, market_structure_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.market_structure_id.dissect(buffer, index, packet, parent)

  -- Tick Table Id: ElementId
  index, tick_table_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.tick_table_id.dissect(buffer, index, packet, parent)

  -- Reference Instrument Id: ElementId
  index, reference_instrument_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.reference_instrument_id.dissect(buffer, index, packet, parent)

  -- Collar Group Id: ElementId
  index, collar_group_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_group_id.dissect(buffer, index, packet, parent)

  -- Trading Schedule Id: ElementId
  index, trading_schedule_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_schedule_id.dissect(buffer, index, packet, parent)

  -- Description: InstrumentDescription
  index, description = gpw_wse_replayfulldepth_wats_v1_7_6_20.description.dissect(buffer, index, packet, parent)

  -- Mic: MicCode
  index, mic = gpw_wse_replayfulldepth_wats_v1_7_6_20.mic.dissect(buffer, index, packet, parent)

  -- Nominal Value: Price
  index, nominal_value = gpw_wse_replayfulldepth_wats_v1_7_6_20.nominal_value.dissect(buffer, index, packet, parent)

  -- Nominal Value Type: NominalValueType
  index, nominal_value_type = gpw_wse_replayfulldepth_wats_v1_7_6_20.nominal_value_type.dissect(buffer, index, packet, parent)

  -- Multiplier: Multiplier
  index, multiplier = gpw_wse_replayfulldepth_wats_v1_7_6_20.multiplier.dissect(buffer, index, packet, parent)

  -- Strike Price: Price
  index, strike_price = gpw_wse_replayfulldepth_wats_v1_7_6_20.strike_price.dissect(buffer, index, packet, parent)

  -- Strike Price Currency: Currency
  index, strike_price_currency = gpw_wse_replayfulldepth_wats_v1_7_6_20.strike_price_currency.dissect(buffer, index, packet, parent)

  -- Product Identification: ProductIdentification
  index, product_identification = gpw_wse_replayfulldepth_wats_v1_7_6_20.product_identification.dissect(buffer, index, packet, parent)

  -- Product Identification Type: ProductIdentificationType
  index, product_identification_type = gpw_wse_replayfulldepth_wats_v1_7_6_20.product_identification_type.dissect(buffer, index, packet, parent)

  -- Settlement Calendar Id: ElementId
  index, settlement_calendar_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_calendar_id.dissect(buffer, index, packet, parent)

  -- Bond Coupon Type: CouponType
  index, bond_coupon_type = gpw_wse_replayfulldepth_wats_v1_7_6_20.bond_coupon_type.dissect(buffer, index, packet, parent)

  -- Pre Trade Check Min Price: Price
  index, pre_trade_check_min_price = gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_min_price.dissect(buffer, index, packet, parent)

  -- Pre Trade Check Max Price: Price
  index, pre_trade_check_max_price = gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_max_price.dissect(buffer, index, packet, parent)

  -- Pre Trade Check Min Quantity: Quantity
  index, pre_trade_check_min_quantity = gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_min_quantity.dissect(buffer, index, packet, parent)

  -- Pre Trade Check Max Quantity: Quantity
  index, pre_trade_check_max_quantity = gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_max_quantity.dissect(buffer, index, packet, parent)

  -- Pre Trade Check Max Value: Value
  index, pre_trade_check_max_value = gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_max_value.dissect(buffer, index, packet, parent)

  -- Pre Trade Check Min Value: Value
  index, pre_trade_check_min_value = gpw_wse_replayfulldepth_wats_v1_7_6_20.pre_trade_check_min_value.dissect(buffer, index, packet, parent)

  -- Liquidity: bool
  index, liquidity = gpw_wse_replayfulldepth_wats_v1_7_6_20.liquidity.dissect(buffer, index, packet, parent)

  -- Market Model Type: MarketModelType
  index, market_model_type = gpw_wse_replayfulldepth_wats_v1_7_6_20.market_model_type.dissect(buffer, index, packet, parent)

  -- Issuer: Issuer
  index, issuer = gpw_wse_replayfulldepth_wats_v1_7_6_20.issuer.dissect(buffer, index, packet, parent)

  -- Issuer Reg Country: Country
  index, issuer_reg_country = gpw_wse_replayfulldepth_wats_v1_7_6_20.issuer_reg_country.dissect(buffer, index, packet, parent)

  -- Underlying Instrument Id: ElementId
  index, underlying_instrument_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.underlying_instrument_id.dissect(buffer, index, packet, parent)

  -- Product Code: Code
  index, product_code = gpw_wse_replayfulldepth_wats_v1_7_6_20.product_code.dissect(buffer, index, packet, parent)

  -- Cfi: CfiCode
  index, cfi = gpw_wse_replayfulldepth_wats_v1_7_6_20.cfi.dissect(buffer, index, packet, parent)

  -- Fisn: FisnCode
  index, fisn = gpw_wse_replayfulldepth_wats_v1_7_6_20.fisn.dissect(buffer, index, packet, parent)

  -- Issue Size: u64
  index, issue_size = gpw_wse_replayfulldepth_wats_v1_7_6_20.issue_size.dissect(buffer, index, packet, parent)

  -- Nominal Currency: Currency
  index, nominal_currency = gpw_wse_replayfulldepth_wats_v1_7_6_20.nominal_currency.dissect(buffer, index, packet, parent)

  -- Us Indicator: UsIndicator
  index, us_indicator = gpw_wse_replayfulldepth_wats_v1_7_6_20.us_indicator.dissect(buffer, index, packet, parent)

  -- Expiry Date: Date
  index, expiry_date = gpw_wse_replayfulldepth_wats_v1_7_6_20.expiry_date.dissect(buffer, index, packet, parent)

  -- Version Number: u8
  index, version_number = gpw_wse_replayfulldepth_wats_v1_7_6_20.version_number.dissect(buffer, index, packet, parent)

  -- Settlement Type: SettlementType
  index, settlement_type = gpw_wse_replayfulldepth_wats_v1_7_6_20.settlement_type.dissect(buffer, index, packet, parent)

  -- Option Type: OptionType
  index, option_type = gpw_wse_replayfulldepth_wats_v1_7_6_20.option_type.dissect(buffer, index, packet, parent)

  -- Exercise Type: ExerciseType
  index, exercise_type = gpw_wse_replayfulldepth_wats_v1_7_6_20.exercise_type.dissect(buffer, index, packet, parent)

  -- Product Name: Name
  index, product_name = gpw_wse_replayfulldepth_wats_v1_7_6_20.product_name.dissect(buffer, index, packet, parent)

  -- Reference Price: Price
  index, reference_price = gpw_wse_replayfulldepth_wats_v1_7_6_20.reference_price.dissect(buffer, index, packet, parent)

  -- Status: InstrumentStatus
  index, status = gpw_wse_replayfulldepth_wats_v1_7_6_20.status.dissect(buffer, index, packet, parent)

  -- Initial Phase Id: ElementId
  index, initial_phase_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.initial_phase_id.dissect(buffer, index, packet, parent)

  -- Threshold Max: Price
  index, threshold_max = gpw_wse_replayfulldepth_wats_v1_7_6_20.threshold_max.dissect(buffer, index, packet, parent)

  -- Threshold Min: Price
  index, threshold_min = gpw_wse_replayfulldepth_wats_v1_7_6_20.threshold_min.dissect(buffer, index, packet, parent)

  -- Is Leverage: LeverageFlag
  index, is_leverage = gpw_wse_replayfulldepth_wats_v1_7_6_20.is_leverage.dissect(buffer, index, packet, parent)

  -- Accrued Interest Value: Number
  index, accrued_interest_value = gpw_wse_replayfulldepth_wats_v1_7_6_20.accrued_interest_value.dissect(buffer, index, packet, parent)

  -- Kid: Kid
  index, kid = gpw_wse_replayfulldepth_wats_v1_7_6_20.kid.dissect(buffer, index, packet, parent)

  -- Kid Issue Date: Date
  index, kid_issue_date = gpw_wse_replayfulldepth_wats_v1_7_6_20.kid_issue_date.dissect(buffer, index, packet, parent)

  -- Value At Risk: u8
  index, value_at_risk = gpw_wse_replayfulldepth_wats_v1_7_6_20.value_at_risk.dissect(buffer, index, packet, parent)

  -- External Underlying Id: ElementId
  index, external_underlying_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.external_underlying_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Instrument
gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.instrument, buffer(offset, 0))
    local index = gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- External Underlying: The message contains a list of underlyings not traded in WATS. It concerns
-- underlyings for derivatives and structured products

gpw_wse_replayfulldepth_wats_v1_7_6_20.external_underlying = {}

-- Size: External Underlying
gpw_wse_replayfulldepth_wats_v1_7_6_20.external_underlying.size =
  gpw_wse_replayfulldepth_wats_v1_7_6_20.external_underlying_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.product_identification.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.product_identification_type.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.product_code.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.product_name.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.mic.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.nominal_currency.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_currency.size

-- Display: External Underlying
gpw_wse_replayfulldepth_wats_v1_7_6_20.external_underlying.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: External Underlying
gpw_wse_replayfulldepth_wats_v1_7_6_20.external_underlying.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- External Underlying Id: ElementId
  index, external_underlying_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.external_underlying_id.dissect(buffer, index, packet, parent)

  -- Product Identification: ProductIdentification
  index, product_identification = gpw_wse_replayfulldepth_wats_v1_7_6_20.product_identification.dissect(buffer, index, packet, parent)

  -- Product Identification Type: ProductIdentificationType
  index, product_identification_type = gpw_wse_replayfulldepth_wats_v1_7_6_20.product_identification_type.dissect(buffer, index, packet, parent)

  -- Product Code: Code
  index, product_code = gpw_wse_replayfulldepth_wats_v1_7_6_20.product_code.dissect(buffer, index, packet, parent)

  -- Product Name: Name
  index, product_name = gpw_wse_replayfulldepth_wats_v1_7_6_20.product_name.dissect(buffer, index, packet, parent)

  -- Mic: MicCode
  index, mic = gpw_wse_replayfulldepth_wats_v1_7_6_20.mic.dissect(buffer, index, packet, parent)

  -- Nominal Currency: Currency
  index, nominal_currency = gpw_wse_replayfulldepth_wats_v1_7_6_20.nominal_currency.dissect(buffer, index, packet, parent)

  -- Trading Currency: Currency
  index, trading_currency = gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_currency.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: External Underlying
gpw_wse_replayfulldepth_wats_v1_7_6_20.external_underlying.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.external_underlying, buffer(offset, 0))
    local index = gpw_wse_replayfulldepth_wats_v1_7_6_20.external_underlying.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.external_underlying.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_wse_replayfulldepth_wats_v1_7_6_20.external_underlying.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Collar Group: Message defining a collar group

gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_group = {}

-- Size: Collar Group
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_group.size =
  gpw_wse_replayfulldepth_wats_v1_7_6_20.id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.order_static_collar_table_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.order_dynamic_collar_table_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_static_collar_table_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_dynamic_collar_table_id.size

-- Display: Collar Group
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Collar Group
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_group.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Id: ElementId
  index, id = gpw_wse_replayfulldepth_wats_v1_7_6_20.id.dissect(buffer, index, packet, parent)

  -- Order Static Collar Table Id: ElementId
  index, order_static_collar_table_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.order_static_collar_table_id.dissect(buffer, index, packet, parent)

  -- Order Dynamic Collar Table Id: ElementId
  index, order_dynamic_collar_table_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.order_dynamic_collar_table_id.dissect(buffer, index, packet, parent)

  -- Trade Static Collar Table Id: ElementId
  index, trade_static_collar_table_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_static_collar_table_id.dissect(buffer, index, packet, parent)

  -- Trade Dynamic Collar Table Id: ElementId
  index, trade_dynamic_collar_table_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_dynamic_collar_table_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Collar Group
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_group.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.collar_group, buffer(offset, 0))
    local index = gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_group.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_group.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Structure: Messages defining the Trading Venue’s market structure

gpw_wse_replayfulldepth_wats_v1_7_6_20.market_structure = {}

-- Size: Market Structure
gpw_wse_replayfulldepth_wats_v1_7_6_20.market_structure.size =
  gpw_wse_replayfulldepth_wats_v1_7_6_20.id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.parent_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.mic.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.name.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.market_model_type.size

-- Display: Market Structure
gpw_wse_replayfulldepth_wats_v1_7_6_20.market_structure.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Structure
gpw_wse_replayfulldepth_wats_v1_7_6_20.market_structure.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Id: ElementId
  index, id = gpw_wse_replayfulldepth_wats_v1_7_6_20.id.dissect(buffer, index, packet, parent)

  -- Parent Id: ElementId
  index, parent_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.parent_id.dissect(buffer, index, packet, parent)

  -- Mic: MicCode
  index, mic = gpw_wse_replayfulldepth_wats_v1_7_6_20.mic.dissect(buffer, index, packet, parent)

  -- Name: Name
  index, name = gpw_wse_replayfulldepth_wats_v1_7_6_20.name.dissect(buffer, index, packet, parent)

  -- Market Model Type: MarketModelType
  index, market_model_type = gpw_wse_replayfulldepth_wats_v1_7_6_20.market_model_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Structure
gpw_wse_replayfulldepth_wats_v1_7_6_20.market_structure.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.market_structure, buffer(offset, 0))
    local index = gpw_wse_replayfulldepth_wats_v1_7_6_20.market_structure.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.market_structure.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_wse_replayfulldepth_wats_v1_7_6_20.market_structure.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trading Phase Schedule Entry: Trading phase definition

gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_schedule_entry = {}

-- Size: Trading Phase Schedule Entry
gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_schedule_entry.size =
  gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_schedule_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_settlement_cycle.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_max_block_settlement_cycle.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.static_collar_volatility_auction_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.dynamic_collar_volatility_auction_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_start_time.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_type.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.uncrossing.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.ext_static_collar_volatility_auction_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.ext_dynamic_collar_volatility_auction_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.clat_id.size

-- Display: Trading Phase Schedule Entry
gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_schedule_entry.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading Phase Schedule Entry
gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_schedule_entry.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Trading Schedule Id: ElementId
  index, trading_schedule_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_schedule_id.dissect(buffer, index, packet, parent)

  -- Trading Phase Id: ElementId
  index, trading_phase_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_id.dissect(buffer, index, packet, parent)

  -- Trading Phase Settlement Cycle: u8
  index, trading_phase_settlement_cycle = gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_settlement_cycle.dissect(buffer, index, packet, parent)

  -- Trading Phase Max Block Settlement Cycle: u8
  index, trading_phase_max_block_settlement_cycle = gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_max_block_settlement_cycle.dissect(buffer, index, packet, parent)

  -- Static Collar Volatility Auction Id: ElementId
  index, static_collar_volatility_auction_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.static_collar_volatility_auction_id.dissect(buffer, index, packet, parent)

  -- Dynamic Collar Volatility Auction Id: ElementId
  index, dynamic_collar_volatility_auction_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.dynamic_collar_volatility_auction_id.dissect(buffer, index, packet, parent)

  -- Trading Phase Start Time: Timestamp
  index, trading_phase_start_time = gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_start_time.dissect(buffer, index, packet, parent)

  -- Trading Phase Type: TradingPhaseType
  index, trading_phase_type = gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_type.dissect(buffer, index, packet, parent)

  -- Uncrossing: bool
  index, uncrossing = gpw_wse_replayfulldepth_wats_v1_7_6_20.uncrossing.dissect(buffer, index, packet, parent)

  -- Ext Static Collar Volatility Auction Id: ElementId
  index, ext_static_collar_volatility_auction_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.ext_static_collar_volatility_auction_id.dissect(buffer, index, packet, parent)

  -- Ext Dynamic Collar Volatility Auction Id: ElementId
  index, ext_dynamic_collar_volatility_auction_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.ext_dynamic_collar_volatility_auction_id.dissect(buffer, index, packet, parent)

  -- Clat Id: ElementId
  index, clat_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.clat_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trading Phase Schedule Entry
gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_schedule_entry.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.trading_phase_schedule_entry, buffer(offset, 0))
    local index = gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_schedule_entry.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_schedule_entry.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_schedule_entry.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Collar Table Entry: Collar table definition

gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_table_entry = {}

-- Size: Collar Table Entry
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_table_entry.size =
  gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_table_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_mode.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_expression.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_lower_bound.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_value.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_lower_bid.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_upper_bid.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_upper_ask.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_lower_ask.size

-- Display: Collar Table Entry
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_table_entry.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Collar Table Entry
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_table_entry.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Collar Table Id: ElementId
  index, collar_table_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_table_id.dissect(buffer, index, packet, parent)

  -- Collar Mode: CollarMode
  index, collar_mode = gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_mode.dissect(buffer, index, packet, parent)

  -- Collar Expression: ExpressionType
  index, collar_expression = gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_expression.dissect(buffer, index, packet, parent)

  -- Collar Lower Bound: Bound
  index, collar_lower_bound = gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_lower_bound.dissect(buffer, index, packet, parent)

  -- Collar Value: CollarValue
  index, collar_value = gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_value.dissect(buffer, index, packet, parent)

  -- Collar Lower Bid: Bound
  index, collar_lower_bid = gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_lower_bid.dissect(buffer, index, packet, parent)

  -- Collar Upper Bid: Bound
  index, collar_upper_bid = gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_upper_bid.dissect(buffer, index, packet, parent)

  -- Collar Upper Ask: Bound
  index, collar_upper_ask = gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_upper_ask.dissect(buffer, index, packet, parent)

  -- Collar Lower Ask: Bound
  index, collar_lower_ask = gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_lower_ask.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Collar Table Entry
gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_table_entry.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.collar_table_entry, buffer(offset, 0))
    local index = gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_table_entry.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_table_entry.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_table_entry.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Tick Table Entry: Tick size definition

gpw_wse_replayfulldepth_wats_v1_7_6_20.tick_table_entry = {}

-- Size: Tick Table Entry
gpw_wse_replayfulldepth_wats_v1_7_6_20.tick_table_entry.size =
  gpw_wse_replayfulldepth_wats_v1_7_6_20.tick_size.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.lower_bound.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.tick_table_id.size

-- Display: Tick Table Entry
gpw_wse_replayfulldepth_wats_v1_7_6_20.tick_table_entry.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Tick Table Entry
gpw_wse_replayfulldepth_wats_v1_7_6_20.tick_table_entry.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tick Size: TickSize
  index, tick_size = gpw_wse_replayfulldepth_wats_v1_7_6_20.tick_size.dissect(buffer, index, packet, parent)

  -- Lower Bound: Bound
  index, lower_bound = gpw_wse_replayfulldepth_wats_v1_7_6_20.lower_bound.dissect(buffer, index, packet, parent)

  -- Tick Table Id: ElementId
  index, tick_table_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.tick_table_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Tick Table Entry
gpw_wse_replayfulldepth_wats_v1_7_6_20.tick_table_entry.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.tick_table_entry, buffer(offset, 0))
    local index = gpw_wse_replayfulldepth_wats_v1_7_6_20.tick_table_entry.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.tick_table_entry.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_wse_replayfulldepth_wats_v1_7_6_20.tick_table_entry.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Calendar Exception: Upcoming calendar day exception

gpw_wse_replayfulldepth_wats_v1_7_6_20.calendar_exception = {}

-- Size: Calendar Exception
gpw_wse_replayfulldepth_wats_v1_7_6_20.calendar_exception.size =
  gpw_wse_replayfulldepth_wats_v1_7_6_20.calendar_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.calendar_exception_date.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.calendar_exception_type.size

-- Display: Calendar Exception
gpw_wse_replayfulldepth_wats_v1_7_6_20.calendar_exception.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Calendar Exception
gpw_wse_replayfulldepth_wats_v1_7_6_20.calendar_exception.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Calendar Id: ElementId
  index, calendar_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.calendar_id.dissect(buffer, index, packet, parent)

  -- Calendar Exception Date: Date
  index, calendar_exception_date = gpw_wse_replayfulldepth_wats_v1_7_6_20.calendar_exception_date.dissect(buffer, index, packet, parent)

  -- Calendar Exception Type: CalendarExceptionType
  index, calendar_exception_type = gpw_wse_replayfulldepth_wats_v1_7_6_20.calendar_exception_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Calendar Exception
gpw_wse_replayfulldepth_wats_v1_7_6_20.calendar_exception.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.calendar_exception, buffer(offset, 0))
    local index = gpw_wse_replayfulldepth_wats_v1_7_6_20.calendar_exception.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.calendar_exception.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_wse_replayfulldepth_wats_v1_7_6_20.calendar_exception.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Week Plan: Trading week plan

gpw_wse_replayfulldepth_wats_v1_7_6_20.week_plan = {}

-- Size: Week Plan
gpw_wse_replayfulldepth_wats_v1_7_6_20.week_plan.size =
  gpw_wse_replayfulldepth_wats_v1_7_6_20.calendar_id.size + 
  7 * gpw_wse_replayfulldepth_wats_v1_7_6_20.weekdays.size

-- Display: Week Plan
gpw_wse_replayfulldepth_wats_v1_7_6_20.week_plan.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Week Plan
gpw_wse_replayfulldepth_wats_v1_7_6_20.week_plan.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Calendar Id: ElementId
  index, calendar_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.calendar_id.dissect(buffer, index, packet, parent)

  -- Array Of: Weekdays
  for weekdays_index = 1, 7 do
    index, weekdays = gpw_wse_replayfulldepth_wats_v1_7_6_20.weekdays.dissect(buffer, index, packet, parent, weekdays_index)
  end

  return index
end

-- Dissect: Week Plan
gpw_wse_replayfulldepth_wats_v1_7_6_20.week_plan.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.week_plan, buffer(offset, 0))
    local index = gpw_wse_replayfulldepth_wats_v1_7_6_20.week_plan.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.week_plan.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_wse_replayfulldepth_wats_v1_7_6_20.week_plan.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

gpw_wse_replayfulldepth_wats_v1_7_6_20.payload = {}

-- Dispatch: Payload
gpw_wse_replayfulldepth_wats_v1_7_6_20.payload.dispatch = {
  [33] = gpw_wse_replayfulldepth_wats_v1_7_6_20.week_plan.dissect,
  [35] = gpw_wse_replayfulldepth_wats_v1_7_6_20.calendar_exception.dissect,
  [32] = gpw_wse_replayfulldepth_wats_v1_7_6_20.tick_table_entry.dissect,
  [108] = gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_table_entry.dissect,
  [27] = gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_phase_schedule_entry.dissect,
  [275] = gpw_wse_replayfulldepth_wats_v1_7_6_20.market_structure.dissect,
  [299] = gpw_wse_replayfulldepth_wats_v1_7_6_20.collar_group.dissect,
  [806] = gpw_wse_replayfulldepth_wats_v1_7_6_20.external_underlying.dissect,
  [279] = gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument.dissect,
  [36] = gpw_wse_replayfulldepth_wats_v1_7_6_20.accrued_interest_table_entry.dissect,
  [37] = gpw_wse_replayfulldepth_wats_v1_7_6_20.indexation_table_entry.dissect,
  [503] = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_params.dissect,
  [502] = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_portfolio_entry.dissect,
  [270] = gpw_wse_replayfulldepth_wats_v1_7_6_20.auction_summary.dissect,
  [268] = gpw_wse_replayfulldepth_wats_v1_7_6_20.auction_update.dissect,
  [257] = gpw_wse_replayfulldepth_wats_v1_7_6_20.price_level_snapshot.dissect,
  [256] = gpw_wse_replayfulldepth_wats_v1_7_6_20.top_price_level_update.dissect,
  [38] = gpw_wse_replayfulldepth_wats_v1_7_6_20.trade.dissect,
  [801] = gpw_wse_replayfulldepth_wats_v1_7_6_20.position_report.dissect,
  [26] = gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_status_change.dissect,
  [272] = gpw_wse_replayfulldepth_wats_v1_7_6_20.order_collars.dissect,
  [273] = gpw_wse_replayfulldepth_wats_v1_7_6_20.trade_collars.dissect,
  [671] = gpw_wse_replayfulldepth_wats_v1_7_6_20.instrument_summary.dissect,
  [672] = gpw_wse_replayfulldepth_wats_v1_7_6_20.product_summary.dissect,
  [271] = gpw_wse_replayfulldepth_wats_v1_7_6_20.price_update.dissect,
  [517] = gpw_wse_replayfulldepth_wats_v1_7_6_20.news.dissect,
  [500] = gpw_wse_replayfulldepth_wats_v1_7_6_20.real_time_index.dissect,
  [501] = gpw_wse_replayfulldepth_wats_v1_7_6_20.index_summary.dissect,
  [23] = gpw_wse_replayfulldepth_wats_v1_7_6_20.trading_session_status.dissect,
  [1] = gpw_wse_replayfulldepth_wats_v1_7_6_20.heartbeat.dissect,
  [8192] = gpw_wse_replayfulldepth_wats_v1_7_6_20.test_event.dissect,
  [9] = gpw_wse_replayfulldepth_wats_v1_7_6_20.order_add.dissect,
  [10] = gpw_wse_replayfulldepth_wats_v1_7_6_20.order_modify.dissect,
  [11] = gpw_wse_replayfulldepth_wats_v1_7_6_20.order_cancel.dissect,
  [12] = gpw_wse_replayfulldepth_wats_v1_7_6_20.order_execute.dissect,
  [410] = gpw_wse_replayfulldepth_wats_v1_7_6_20.order_book_event.dissect,
}

-- Dissect: Payload
gpw_wse_replayfulldepth_wats_v1_7_6_20.payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = gpw_wse_replayfulldepth_wats_v1_7_6_20.payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Every market data message opens with the same 42 byte header

gpw_wse_replayfulldepth_wats_v1_7_6_20.message_header = {}

-- Size: Message Header
gpw_wse_replayfulldepth_wats_v1_7_6_20.message_header.size =
  gpw_wse_replayfulldepth_wats_v1_7_6_20.message_length.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.message_type.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.message_version.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.sequence_number.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.timestamp.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.source_timestamp.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.is_encrypted.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.encryption_offset.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.encryption_key_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.session_id.size + 
  gpw_wse_replayfulldepth_wats_v1_7_6_20.stream_id.size

-- Display: Message Header
gpw_wse_replayfulldepth_wats_v1_7_6_20.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
gpw_wse_replayfulldepth_wats_v1_7_6_20.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: MsgLength
  index, message_length = gpw_wse_replayfulldepth_wats_v1_7_6_20.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: MsgType
  index, message_type = gpw_wse_replayfulldepth_wats_v1_7_6_20.message_type.dissect(buffer, index, packet, parent)

  -- Message Version: MsgVersion
  index, message_version = gpw_wse_replayfulldepth_wats_v1_7_6_20.message_version.dissect(buffer, index, packet, parent)

  -- Sequence Number: SeqNum
  index, sequence_number = gpw_wse_replayfulldepth_wats_v1_7_6_20.sequence_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = gpw_wse_replayfulldepth_wats_v1_7_6_20.timestamp.dissect(buffer, index, packet, parent)

  -- Source Timestamp: Timestamp
  index, source_timestamp = gpw_wse_replayfulldepth_wats_v1_7_6_20.source_timestamp.dissect(buffer, index, packet, parent)

  -- Is Encrypted: bool
  index, is_encrypted = gpw_wse_replayfulldepth_wats_v1_7_6_20.is_encrypted.dissect(buffer, index, packet, parent)

  -- Encryption Offset: u64
  index, encryption_offset = gpw_wse_replayfulldepth_wats_v1_7_6_20.encryption_offset.dissect(buffer, index, packet, parent)

  -- Encryption Key Id: ElementId
  index, encryption_key_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.encryption_key_id.dissect(buffer, index, packet, parent)

  -- Session Id: SessionId
  index, session_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.session_id.dissect(buffer, index, packet, parent)

  -- Stream Id: StreamId
  index, stream_id = gpw_wse_replayfulldepth_wats_v1_7_6_20.stream_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
gpw_wse_replayfulldepth_wats_v1_7_6_20.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.message_header, buffer(offset, 0))
    local index = gpw_wse_replayfulldepth_wats_v1_7_6_20.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_wse_replayfulldepth_wats_v1_7_6_20.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message

gpw_wse_replayfulldepth_wats_v1_7_6_20.message = {}

-- Calculate size of: Message
gpw_wse_replayfulldepth_wats_v1_7_6_20.message.size = function(buffer, offset)
  local index = 0

  index = index + gpw_wse_replayfulldepth_wats_v1_7_6_20.message_header.size

  -- Parse runtime size of: Payload
  local message_length = buffer(offset + index - 42, 2):le_uint()
  index = index + message_length - 42

  return index
end

-- Display: Message
gpw_wse_replayfulldepth_wats_v1_7_6_20.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
gpw_wse_replayfulldepth_wats_v1_7_6_20.message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Header: Struct of 11 fields
  index, message_header = gpw_wse_replayfulldepth_wats_v1_7_6_20.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 40, 2):le_uint()

  -- Payload: Runtime Type with 36 branches
  index = gpw_wse_replayfulldepth_wats_v1_7_6_20.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
gpw_wse_replayfulldepth_wats_v1_7_6_20.message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.fields.message, buffer(offset, 0))
    local index = gpw_wse_replayfulldepth_wats_v1_7_6_20.message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_wse_replayfulldepth_wats_v1_7_6_20.message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_wse_replayfulldepth_wats_v1_7_6_20.message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Gpw Wats Snapshot and Replay Packet

gpw_wse_replayfulldepth_wats_v1_7_6_20.packet = {}

-- Verify required size of Tcp packet
gpw_wse_replayfulldepth_wats_v1_7_6_20.packet.requiredsize = function(buffer)
  return buffer:len() >= gpw_wse_replayfulldepth_wats_v1_7_6_20.message_header.size
end

-- Dissect Packet
gpw_wse_replayfulldepth_wats_v1_7_6_20.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Message
  local end_of_payload = buffer:len()

  -- Message: Struct of 2 fields
  local message_index = 0
  while index < end_of_payload do
    message_index = message_index + 1
    local start_of_entry = index
    index, message = gpw_wse_replayfulldepth_wats_v1_7_6_20.message.dissect(buffer, index, packet, parent)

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
function omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.init()
end

-- Connection roles for Gpw Wse ReplayFullDepth Wats 1.7.6.20: Client is the initiator, Server is the acceptor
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
gpw_wse_replayfulldepth_wats_v1_7_6_20.role = function(packet, buffer)
  if omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.prefs.assume_role == 1 then
    return "initiator"
  end

  if omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.prefs.assume_role == 2 then
    return "acceptor"
  end

  local acceptor_port = omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.prefs.acceptor_port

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
    if buffer ~= nil and not gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_request_packet.fingerprint(buffer) and gpw_wse_replayfulldepth_wats_v1_7_6_20.packet.fingerprint(buffer) then
      swapped[key] = true
    end
  end

  local sender_initiated = initiators[key] == sender

  if omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.prefs.swap_sides then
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
gpw_wse_replayfulldepth_wats_v1_7_6_20.swap = function(packet)
  local key = conversation(packet)
  swapped[key] = not swapped[key]
end


-- Dissector for Gpw Wse ReplayFullDepth Wats 1.7.6.20
function omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.name

  local role = gpw_wse_replayfulldepth_wats_v1_7_6_20.role(packet, buffer)

  if role == "initiator" then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20, buffer(), omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.description, "("..buffer:len().." Bytes)")
    return gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_request_packet.dissect(buffer, packet, protocol)
  end

  -- Dissect protocol
  local protocol = tree.add(parent, omi_gpw_wse_replayfulldepth_wats_v1_7_6_20, buffer(), omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.description, "("..buffer:len().." Bytes)")
  return gpw_wse_replayfulldepth_wats_v1_7_6_20.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
gpw_wse_replayfulldepth_wats_v1_7_6_20.packet.fingerprint = function(buffer)
  if buffer:len() < 4 then
    return false
  end

  local message_type = buffer(2, 2):le_uint()

  -- Week Plan
  if message_type == 33 then
    return true
  end

  -- Calendar Exception
  if message_type == 35 then
    return true
  end

  -- Tick Table Entry
  if message_type == 32 then
    return true
  end

  -- Collar Table Entry
  if message_type == 108 then
    return true
  end

  -- Trading Phase Schedule Entry
  if message_type == 27 then
    return true
  end

  -- Market Structure
  if message_type == 275 then
    return true
  end

  -- Collar Group
  if message_type == 299 then
    return true
  end

  -- External Underlying
  if message_type == 806 then
    return true
  end

  -- Instrument
  if message_type == 279 then
    return true
  end

  -- Accrued Interest Table Entry
  if message_type == 36 then
    return true
  end

  -- Indexation Table Entry
  if message_type == 37 then
    return true
  end

  -- Index Params
  if message_type == 503 then
    return true
  end

  -- Index Portfolio Entry
  if message_type == 502 then
    return true
  end

  -- Auction Summary
  if message_type == 270 then
    return true
  end

  -- Auction Update
  if message_type == 268 then
    return true
  end

  -- Price Level Snapshot
  if message_type == 257 then
    return true
  end

  -- Top Price Level Update
  if message_type == 256 then
    return true
  end

  -- Trade
  if message_type == 38 then
    return true
  end

  -- Position Report
  if message_type == 801 then
    return true
  end

  -- Instrument Status Change
  if message_type == 26 then
    return true
  end

  -- Order Collars
  if message_type == 272 then
    return true
  end

  -- Trade Collars
  if message_type == 273 then
    return true
  end

  -- Instrument Summary
  if message_type == 671 then
    return true
  end

  -- Product Summary
  if message_type == 672 then
    return true
  end

  -- Price Update
  if message_type == 271 then
    return true
  end

  -- News
  if message_type == 517 then
    return true
  end

  -- Real Time Index
  if message_type == 500 then
    return true
  end

  -- Index Summary
  if message_type == 501 then
    return true
  end

  -- Trading Session Status
  if message_type == 23 then
    return true
  end

  -- Heartbeat
  if message_type == 1 then
    return true
  end

  -- Test Event
  if message_type == 8192 then
    return true
  end

  -- Order Add
  if message_type == 9 then
    return true
  end

  -- Order Modify
  if message_type == 10 then
    return true
  end

  -- Order Cancel
  if message_type == 11 then
    return true
  end

  -- Order Execute
  if message_type == 12 then
    return true
  end

  -- Order Book Event
  if message_type == 410 then
    return true
  end

  return false
end

-- Fingerprint of Replay Request Packet: would its message dispatch accept this frame?
gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_request_packet.fingerprint = function(buffer)
  if buffer:len() < 4 then
    return false
  end

  local replay_message_type = buffer(2, 2):le_uint()

  -- Replay Request
  if replay_message_type == 1 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Gpw Wse ReplayFullDepth Wats 1.7.6.20 (Tcp)
local function omi_gpw_wse_replayfulldepth_wats_v1_7_6_20_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not gpw_wse_replayfulldepth_wats_v1_7_6_20.packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp packet message dispatch
  if not gpw_wse_replayfulldepth_wats_v1_7_6_20.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_gpw_wse_replayfulldepth_wats_v1_7_6_20
  omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Gpw Wse ReplayFullDepth Wats 1.7.6.20 (Tcp)
local function omi_gpw_wse_replayfulldepth_wats_v1_7_6_20_tcp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_request_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp replay request packet message dispatch
  if not gpw_wse_replayfulldepth_wats_v1_7_6_20.replay_request_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_gpw_wse_replayfulldepth_wats_v1_7_6_20
  omi_gpw_wse_replayfulldepth_wats_v1_7_6_20.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Gpw Wse ReplayFullDepth Wats 1.7.6.20 (Tcp): apply the heuristic of the sender's connection role
local function omi_gpw_wse_replayfulldepth_wats_v1_7_6_20_tcp_heuristic(buffer, packet, parent)
  local role = gpw_wse_replayfulldepth_wats_v1_7_6_20.role(packet)
  local initiator = omi_gpw_wse_replayfulldepth_wats_v1_7_6_20_tcp_initiator_heuristic
  local acceptor = omi_gpw_wse_replayfulldepth_wats_v1_7_6_20_tcp_acceptor_heuristic

  local first, second = initiator, acceptor

  if role == "acceptor" then
    first, second = acceptor, initiator
  end

  if first(buffer, packet, parent) then
    return true
  end

  -- The other side may have sent this conversation's first frame: swap, and swap back if it cannot claim either
  gpw_wse_replayfulldepth_wats_v1_7_6_20.swap(packet)

  if second(buffer, packet, parent) then
    return true
  end

  gpw_wse_replayfulldepth_wats_v1_7_6_20.swap(packet)

  return false
end

-- Register Heuristics for Gpw Wse ReplayFullDepth Wats 1.7.6.20
omi_gpw_wse_replayfulldepth_wats_v1_7_6_20:register_heuristic("tcp", omi_gpw_wse_replayfulldepth_wats_v1_7_6_20_tcp_heuristic)

-- Register Gpw Wse ReplayFullDepth Wats 1.7.6.20 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_gpw_wse_replayfulldepth_wats_v1_7_6_20)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Giełda Papierów Wartościowych w Warszawie
--   Version: 1.7.6.20
--   Date: Monday, October 5, 2026
--   Specification: GPW_WATS_3.01_Market_Data_Protocol_v1.7.6.20.pdf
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
