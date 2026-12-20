-----------------------------------------------------------------------
-- Euronext Optiq MarketDataGateway Sbe v6.70 Lua Wireshark Dissector
--
-- Protocol:
--   Organization: Euronext
--   Version: 6.70
--   Publication: Monday, September 28, 2026
--   Model: Euronext.Optiq.MarketDataGateway.Sbe.v6.70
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

-- Euronext Optiq MarketDataGateway Sbe 6.70 Protocol
local omi_euronext_optiq_marketdatagateway_sbe_v6_70 = Proto("Omi.Euronext.Optiq.MarketDataGateway.Sbe.v6.70", "Euronext Optiq MarketDataGateway Sbe 6.70")

-- Protocol table
local euronext_optiq_marketdatagateway_sbe_v6_70 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Euronext Optiq MarketDataGateway Sbe 6.70 Fields
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.account_type = ProtoField.new("Account Type", "euronext.optiq.marketdatagateway.sbe.v6.70.accounttype", ftypes.UINT8, nil, nil, nil, "accountType")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.action_type = ProtoField.new("Action Type", "euronext.optiq.marketdatagateway.sbe.v6.70.actiontype", ftypes.UINT8, nil, nil, nil, "actionType")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.aggressive_order = ProtoField.new("Aggressive Order", "euronext.optiq.marketdatagateway.sbe.v6.70.aggressiveorder", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08, "AggressiveOrder")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.amount_decimals = ProtoField.new("Amount Decimals", "euronext.optiq.marketdatagateway.sbe.v6.70.amountdecimals", ftypes.UINT8, nil, nil, nil, "amountDecimals")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.anonymous = ProtoField.new("Anonymous", "euronext.optiq.marketdatagateway.sbe.v6.70.anonymous", ftypes.UINT8)
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.apa_origin = ProtoField.new("Apa Origin", "euronext.optiq.marketdatagateway.sbe.v6.70.apaorigin", ftypes.STRING, nil, nil, nil, "aPAOrigin")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.bid_offer_date_time_utc = ProtoField.new("Bid Offer Date Time", "euronext.optiq.marketdatagateway.sbe.v6.70.bidofferdatetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "bidOfferDateTime")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.bid_offer_date_time = ProtoField.new("Bid Offer Date Time", "euronext.optiq.marketdatagateway.sbe.v6.70.bidofferdatetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "bidOfferDateTime")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.bid_price = ProtoField.new("Bid Price", "euronext.optiq.marketdatagateway.sbe.v6.70.bidprice", ftypes.INT64, nil, nil, nil, "bidPrice")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.block_length = ProtoField.new("Block Length", "euronext.optiq.marketdatagateway.sbe.v6.70.blocklength", ftypes.UINT16, nil, nil, nil, "Length of the root of the message contained before repeating groups or variable-length fields")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.block_length_short = ProtoField.new("Block Length Short", "euronext.optiq.marketdatagateway.sbe.v6.70.blocklengthshort", ftypes.UINT8, nil, nil, nil, "blockLength")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.block_trade_code = ProtoField.new("Block Trade Code", "euronext.optiq.marketdatagateway.sbe.v6.70.blocktradecode", ftypes.STRING, nil, nil, nil, "blockTradeCode")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.book_state = ProtoField.new("Book State", "euronext.optiq.marketdatagateway.sbe.v6.70.bookstate", ftypes.UINT8, nil, nil, nil, "bookState")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.box = ProtoField.new("Box", "euronext.optiq.marketdatagateway.sbe.v6.70.box", ftypes.UINT64, {[0]="No", [1]="Yes"}, base.DEC, 0x0000000000200000)
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.bundle = ProtoField.new("Bundle", "euronext.optiq.marketdatagateway.sbe.v6.70.bundle", ftypes.UINT64, {[0]="No", [1]="Yes"}, base.DEC, 0x0000000000400000)
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.butterfly = ProtoField.new("Butterfly", "euronext.optiq.marketdatagateway.sbe.v6.70.butterfly", ftypes.UINT64, {[0]="No", [1]="Yes"}, base.DEC, 0x0000000000000002)
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.butterfly_versus_underlying = ProtoField.new("Butterfly Versus Underlying", "euronext.optiq.marketdatagateway.sbe.v6.70.butterflyversusunderlying", ftypes.UINT64, {[0]="No", [1]="Yes"}, base.DEC, 0x0000000002000000, "ButterflyVersusUnderlying")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.buy_write = ProtoField.new("Buy Write", "euronext.optiq.marketdatagateway.sbe.v6.70.buywrite", ftypes.UINT64, {[0]="No", [1]="Yes"}, base.DEC, 0x0000040000000000, "BuyWrite")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.calendar_spread = ProtoField.new("Calendar Spread", "euronext.optiq.marketdatagateway.sbe.v6.70.calendarspread", ftypes.UINT64, {[0]="No", [1]="Yes"}, base.DEC, 0x0000000000000010, "CalendarSpread")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.call_bbo_only = ProtoField.new("Call Bbo Only", "euronext.optiq.marketdatagateway.sbe.v6.70.callbboonly", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0002, "CallBBOOnly")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.call_or_put_cabinet = ProtoField.new("Call Or Put Cabinet", "euronext.optiq.marketdatagateway.sbe.v6.70.callorputcabinet", ftypes.UINT64, {[0]="No", [1]="Yes"}, base.DEC, 0x0000000000000004, "CallOrPutCabinet")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.call_or_put_calendar_spread_versus_underlying = ProtoField.new("Call Or Put Calendar Spread Versus Underlying", "euronext.optiq.marketdatagateway.sbe.v6.70.callorputcalendarspreadversusunderlying", ftypes.UINT64, {[0]="No", [1]="Yes"}, base.DEC, 0x0000000010000000, "CallOrPutCalendarSpreadVersusUnderlying")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.call_or_put_spread_versus_underlying = ProtoField.new("Call Or Put Spread Versus Underlying", "euronext.optiq.marketdatagateway.sbe.v6.70.callorputspreadversusunderlying", ftypes.UINT64, {[0]="No", [1]="Yes"}, base.DEC, 0x0000000008000000, "CallOrPutSpreadVersusUnderlying")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.call_put_diagonal_calendar_spread_versus_underlying = ProtoField.new("Call Put Diagonal Calendar Spread Versus Underlying", "euronext.optiq.marketdatagateway.sbe.v6.70.callputdiagonalcalendarspreadversusunderlying", ftypes.UINT64, {[0]="No", [1]="Yes"}, base.DEC, 0x0000000020000000, "CallPutDiagonalCalendarSpreadVersusUnderlying")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.call_spread_versus_put_or_put_spread_versus_call = ProtoField.new("Call Spread Versus Put Or Put Spread Versus Call", "euronext.optiq.marketdatagateway.sbe.v6.70.callspreadversusputorputspreadversuscall", ftypes.UINT64, {[0]="No", [1]="Yes"}, base.DEC, 0x0008000000000000, "CallSpreadVersusPutOrPutSpreadVersusCall")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.call_spread_versus_put_versus_underlying = ProtoField.new("Call Spread Versus Put Versus Underlying", "euronext.optiq.marketdatagateway.sbe.v6.70.callspreadversusputversusunderlying", ftypes.UINT64, {[0]="No", [1]="Yes"}, base.DEC, 0x0000000004000000, "CallSpreadVersusPutVersusUnderlying")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.call_spread_versus_sell_a_put = ProtoField.new("Call Spread Versus Sell A Put", "euronext.optiq.marketdatagateway.sbe.v6.70.callspreadversussellaput", ftypes.UINT64, {[0]="No", [1]="Yes"}, base.DEC, 0x0000200000000000, "CallSpreadVersusSellAPut")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.cfi = ProtoField.new("Cfi", "euronext.optiq.marketdatagateway.sbe.v6.70.cfi", ftypes.STRING)
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.cfi_optional = ProtoField.new("Cfi Optional", "euronext.optiq.marketdatagateway.sbe.v6.70.cfioptional", ftypes.STRING, nil, nil, nil, "cFI")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.change_type = ProtoField.new("Change Type", "euronext.optiq.marketdatagateway.sbe.v6.70.changetype", ftypes.UINT8, nil, nil, nil, "changeType")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.channel_id = ProtoField.new("Channel Id", "euronext.optiq.marketdatagateway.sbe.v6.70.channelid", ftypes.UINT16, nil, nil, nil, "Identifies the channel")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.closing_price = ProtoField.new("Closing Price", "euronext.optiq.marketdatagateway.sbe.v6.70.closingprice", ftypes.INT64, nil, nil, nil, "closingPrice")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.closing_reference_level = ProtoField.new("Closing Reference Level", "euronext.optiq.marketdatagateway.sbe.v6.70.closingreferencelevel", ftypes.INT64, nil, nil, nil, "closingReferenceLevel")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.closing_reference_time_utc = ProtoField.new("Closing Reference Time", "euronext.optiq.marketdatagateway.sbe.v6.70.closingreferencetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "closingReferenceTime")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.closing_reference_time = ProtoField.new("Closing Reference Time", "euronext.optiq.marketdatagateway.sbe.v6.70.closingreferencetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "closingReferenceTime")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.collar_expansion_factor = ProtoField.new("Collar Expansion Factor", "euronext.optiq.marketdatagateway.sbe.v6.70.collarexpansionfactor", ftypes.UINT8, nil, nil, nil, "collarExpansionFactor")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.collar_max_unhalt_nb = ProtoField.new("Collar Max Unhalt Nb", "euronext.optiq.marketdatagateway.sbe.v6.70.collarmaxunhaltnb", ftypes.UINT8, nil, nil, nil, "collarMaxUnhaltNb")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.collar_unhalt_delay = ProtoField.new("Collar Unhalt Delay", "euronext.optiq.marketdatagateway.sbe.v6.70.collarunhaltdelay", ftypes.UINT32, nil, nil, nil, "collarUnhaltDelay")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.combo = ProtoField.new("Combo", "euronext.optiq.marketdatagateway.sbe.v6.70.combo", ftypes.UINT64, {[0]="No", [1]="Yes"}, base.DEC, 0x0000000000000200)
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.combo_versus_underlying = ProtoField.new("Combo Versus Underlying", "euronext.optiq.marketdatagateway.sbe.v6.70.comboversusunderlying", ftypes.UINT64, {[0]="No", [1]="Yes"}, base.DEC, 0x0000000200000000, "ComboVersusUnderlying")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.compression = ProtoField.new("Compression", "euronext.optiq.marketdatagateway.sbe.v6.70.compression", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0001, "body of the packet is compressed")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.condor = ProtoField.new("Condor", "euronext.optiq.marketdatagateway.sbe.v6.70.condor", ftypes.UINT64, {[0]="No", [1]="Yes"}, base.DEC, 0x0000000000100000)
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.condor_versus_underlying = ProtoField.new("Condor Versus Underlying", "euronext.optiq.marketdatagateway.sbe.v6.70.condorversusunderlying", ftypes.UINT64, {[0]="No", [1]="Yes"}, base.DEC, 0x0000020000000000, "CondorVersusUnderlying")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.confirmed_reference_level = ProtoField.new("Confirmed Reference Level", "euronext.optiq.marketdatagateway.sbe.v6.70.confirmedreferencelevel", ftypes.INT64, nil, nil, nil, "confirmedReferenceLevel")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.confirmed_reference_time_utc = ProtoField.new("Confirmed Reference Time", "euronext.optiq.marketdatagateway.sbe.v6.70.confirmedreferencetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "confirmedReferenceTime")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.confirmed_reference_time = ProtoField.new("Confirmed Reference Time", "euronext.optiq.marketdatagateway.sbe.v6.70.confirmedreferencetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "confirmedReferenceTime")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.contract_emm_properties_group = ProtoField.new("Contract Emm Properties Group", "euronext.optiq.marketdatagateway.sbe.v6.70.contractemmpropertiesgroup", ftypes.STRING, nil, nil, nil, "ContractEMMProperties")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.contract_emm_properties_groups = ProtoField.new("Contract Emm Properties Groups", "euronext.optiq.marketdatagateway.sbe.v6.70.contractemmpropertiesgroups", ftypes.STRING, nil, nil, nil, "ContractEMMProperties Block")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.contract_event_date = ProtoField.new("Contract Event Date", "euronext.optiq.marketdatagateway.sbe.v6.70.contracteventdate", ftypes.UINT16, nil, nil, nil, "contractEventDate")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.contract_name = ProtoField.new("Contract Name", "euronext.optiq.marketdatagateway.sbe.v6.70.contractname", ftypes.STRING, nil, nil, nil, "contractName")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.contract_symbol_index = ProtoField.new("Contract Symbol Index", "euronext.optiq.marketdatagateway.sbe.v6.70.contractsymbolindex", ftypes.UINT32, nil, nil, nil, "contractSymbolIndex")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.contract_trading_type = ProtoField.new("Contract Trading Type", "euronext.optiq.marketdatagateway.sbe.v6.70.contracttradingtype", ftypes.UINT8, nil, nil, nil, "contractTradingType")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.contract_type = ProtoField.new("Contract Type", "euronext.optiq.marketdatagateway.sbe.v6.70.contracttype", ftypes.STRING, nil, nil, nil, "contractType")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.conversion_reversal = ProtoField.new("Conversion Reversal", "euronext.optiq.marketdatagateway.sbe.v6.70.conversionreversal", ftypes.UINT64, {[0]="No", [1]="Yes"}, base.DEC, 0x0000000000020000, "ConversionReversal")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.country_of_exchange = ProtoField.new("Country Of Exchange", "euronext.optiq.marketdatagateway.sbe.v6.70.countryofexchange", ftypes.STRING, nil, nil, nil, "countryOfExchange")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.country_of_exchange_optional = ProtoField.new("Country Of Exchange Optional", "euronext.optiq.marketdatagateway.sbe.v6.70.countryofexchangeoptional", ftypes.STRING, nil, nil, nil, "countryOfExchange")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.coupon = ProtoField.new("Coupon", "euronext.optiq.marketdatagateway.sbe.v6.70.coupon", ftypes.INT64)
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.currency = ProtoField.new("Currency", "euronext.optiq.marketdatagateway.sbe.v6.70.currency", ftypes.STRING)
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.currency_coefficient = ProtoField.new("Currency Coefficient", "euronext.optiq.marketdatagateway.sbe.v6.70.currencycoefficient", ftypes.UINT32, nil, nil, nil, "currencyCoefficient")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.currency_optional = ProtoField.new("Currency Optional", "euronext.optiq.marketdatagateway.sbe.v6.70.currencyoptional", ftypes.STRING, nil, nil, nil, "currency")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.dark_eligibility = ProtoField.new("Dark Eligibility", "euronext.optiq.marketdatagateway.sbe.v6.70.darkeligibility", ftypes.UINT8, nil, nil, nil, "darkEligibility")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.dark_lis_threshold = ProtoField.new("Dark Lis Threshold", "euronext.optiq.marketdatagateway.sbe.v6.70.darklisthreshold", ftypes.UINT64, nil, nil, nil, "darkLISThreshold")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.dark_min_quantity = ProtoField.new("Dark Min Quantity", "euronext.optiq.marketdatagateway.sbe.v6.70.darkminquantity", ftypes.UINT32, nil, nil, nil, "darkMinQuantity")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.date_of_initial_listing = ProtoField.new("Date Of Initial Listing", "euronext.optiq.marketdatagateway.sbe.v6.70.dateofinitiallisting", ftypes.UINT16, nil, nil, nil, "dateOfInitialListing")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.date_of_last_trade = ProtoField.new("Date Of Last Trade", "euronext.optiq.marketdatagateway.sbe.v6.70.dateoflasttrade", ftypes.UINT16, nil, nil, nil, "dateOfLastTrade")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.days_to_expiry = ProtoField.new("Days To Expiry", "euronext.optiq.marketdatagateway.sbe.v6.70.daystoexpiry", ftypes.UINT16, nil, nil, nil, "daysToExpiry")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.deferred_publication = ProtoField.new("Deferred Publication", "euronext.optiq.marketdatagateway.sbe.v6.70.deferredpublication", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80, "DeferredPublication")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.delta = ProtoField.new("Delta", "euronext.optiq.marketdatagateway.sbe.v6.70.delta", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.depositary_list = ProtoField.new("Depositary List", "euronext.optiq.marketdatagateway.sbe.v6.70.depositarylist", ftypes.STRING, nil, nil, nil, "depositaryList")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.derivatives_instrument_trading_code = ProtoField.new("Derivatives Instrument Trading Code", "euronext.optiq.marketdatagateway.sbe.v6.70.derivativesinstrumenttradingcode", ftypes.STRING, nil, nil, nil, "derivativesInstrumentTradingCode")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.derivatives_instrument_trading_code_optional = ProtoField.new("Derivatives Instrument Trading Code Optional", "euronext.optiq.marketdatagateway.sbe.v6.70.derivativesinstrumenttradingcodeoptional", ftypes.STRING, nil, nil, nil, "derivativesInstrumentTradingCode")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.derivatives_instrument_type = ProtoField.new("Derivatives Instrument Type", "euronext.optiq.marketdatagateway.sbe.v6.70.derivativesinstrumenttype", ftypes.UINT8, nil, nil, nil, "derivativesInstrumentType")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.derivatives_market_model = ProtoField.new("Derivatives Market Model", "euronext.optiq.marketdatagateway.sbe.v6.70.derivativesmarketmodel", ftypes.UINT8, nil, nil, nil, "derivativesMarketModel")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.diagonal_calendar_spread = ProtoField.new("Diagonal Calendar Spread", "euronext.optiq.marketdatagateway.sbe.v6.70.diagonalcalendarspread", ftypes.UINT64, {[0]="No", [1]="Yes"}, base.DEC, 0x0000000000000020, "DiagonalCalendarSpread")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.diagonal_straddle_calendar_spread = ProtoField.new("Diagonal Straddle Calendar Spread", "euronext.optiq.marketdatagateway.sbe.v6.70.diagonalstraddlecalendarspread", ftypes.UINT64, {[0]="No", [1]="Yes"}, base.DEC, 0x0000000000008000, "DiagonalStraddleCalendarSpread")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.diagonal_straddle_calendar_spread_versus_underlying = ProtoField.new("Diagonal Straddle Calendar Spread Versus Underlying", "euronext.optiq.marketdatagateway.sbe.v6.70.diagonalstraddlecalendarspreadversusunderlying", ftypes.UINT64, {[0]="No", [1]="Yes"}, base.DEC, 0x0000004000000000, "DiagonalStraddleCalendarSpreadVersusUnderlying")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.dividend_currency = ProtoField.new("Dividend Currency", "euronext.optiq.marketdatagateway.sbe.v6.70.dividendcurrency", ftypes.STRING, nil, nil, nil, "dividendCurrency")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.dividend_payment_date = ProtoField.new("Dividend Payment Date", "euronext.optiq.marketdatagateway.sbe.v6.70.dividendpaymentdate", ftypes.UINT16, nil, nil, nil, "dividendPaymentDate")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.dividend_rate = ProtoField.new("Dividend Rate", "euronext.optiq.marketdatagateway.sbe.v6.70.dividendrate", ftypes.UINT64, nil, nil, nil, "dividendRate")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.dividend_record_date = ProtoField.new("Dividend Record Date", "euronext.optiq.marketdatagateway.sbe.v6.70.dividendrecorddate", ftypes.UINT16, nil, nil, nil, "dividendRecordDate")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.dynamic_collar_logic = ProtoField.new("Dynamic Collar Logic", "euronext.optiq.marketdatagateway.sbe.v6.70.dynamiccollarlogic", ftypes.UINT8, nil, nil, nil, "dynamicCollarLogic")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.edsp_tick_size = ProtoField.new("Edsp Tick Size", "euronext.optiq.marketdatagateway.sbe.v6.70.edspticksize", ftypes.UINT64, nil, nil, nil, "eDSPTickSize")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.effective_date_indicator = ProtoField.new("Effective Date Indicator", "euronext.optiq.marketdatagateway.sbe.v6.70.effectivedateindicator", ftypes.UINT8, nil, nil, nil, "effectiveDateIndicator")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.efficient_mmt_agency_cross_trade_indicator = ProtoField.new("Efficient Mmt Agency Cross Trade Indicator", "euronext.optiq.marketdatagateway.sbe.v6.70.efficientmmtagencycrosstradeindicator", ftypes.STRING, nil, nil, nil, "efficientMMTAgencyCrossTradeIndicator")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.efficient_mmt_algorithmic_indicator = ProtoField.new("Efficient Mmt Algorithmic Indicator", "euronext.optiq.marketdatagateway.sbe.v6.70.efficientmmtalgorithmicindicator", ftypes.STRING, nil, nil, nil, "efficientMMTAlgorithmicIndicator")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.efficient_mmt_benchmark_indicator = ProtoField.new("Efficient Mmt Benchmark Indicator", "euronext.optiq.marketdatagateway.sbe.v6.70.efficientmmtbenchmarkindicator", ftypes.STRING, nil, nil, nil, "efficientMMTBenchmarkIndicator")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.efficient_mmt_contributionto_price = ProtoField.new("Efficient Mmt Contributionto Price", "euronext.optiq.marketdatagateway.sbe.v6.70.efficientmmtcontributiontoprice", ftypes.STRING, nil, nil, nil, "efficientMMTContributiontoPrice")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.efficient_mmt_duplicative_indicator = ProtoField.new("Efficient Mmt Duplicative Indicator", "euronext.optiq.marketdatagateway.sbe.v6.70.efficientmmtduplicativeindicator", ftypes.STRING, nil, nil, nil, "efficientMMTDuplicativeIndicator")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.efficient_mmt_market_mechanism = ProtoField.new("Efficient Mmt Market Mechanism", "euronext.optiq.marketdatagateway.sbe.v6.70.efficientmmtmarketmechanism", ftypes.UINT8, nil, nil, nil, "efficientMMTMarketMechanism")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.efficient_mmt_modification_indicator = ProtoField.new("Efficient Mmt Modification Indicator", "euronext.optiq.marketdatagateway.sbe.v6.70.efficientmmtmodificationindicator", ftypes.STRING, nil, nil, nil, "efficientMMTModificationIndicator")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.efficient_mmt_negotiation_indicator = ProtoField.new("Efficient Mmt Negotiation Indicator", "euronext.optiq.marketdatagateway.sbe.v6.70.efficientmmtnegotiationindicator", ftypes.STRING, nil, nil, nil, "efficientMMTNegotiationIndicator")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.efficient_mmt_off_book_automated_indicator = ProtoField.new("Efficient Mmt Off Book Automated Indicator", "euronext.optiq.marketdatagateway.sbe.v6.70.efficientmmtoffbookautomatedindicator", ftypes.STRING, nil, nil, nil, "efficientMMTOffBookAutomatedIndicator")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.efficient_mmt_post_trade_deferral = ProtoField.new("Efficient Mmt Post Trade Deferral", "euronext.optiq.marketdatagateway.sbe.v6.70.efficientmmtposttradedeferral", ftypes.STRING, nil, nil, nil, "efficientMMTPostTradeDeferral")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.efficient_mmt_publication_mode = ProtoField.new("Efficient Mmt Publication Mode", "euronext.optiq.marketdatagateway.sbe.v6.70.efficientmmtpublicationmode", ftypes.STRING, nil, nil, nil, "efficientMMTPublicationMode")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.efficient_mmt_special_dividend_indicator = ProtoField.new("Efficient Mmt Special Dividend Indicator", "euronext.optiq.marketdatagateway.sbe.v6.70.efficientmmtspecialdividendindicator", ftypes.STRING, nil, nil, nil, "efficientMMTSpecialDividendIndicator")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.efficient_mmt_trading_mode = ProtoField.new("Efficient Mmt Trading Mode", "euronext.optiq.marketdatagateway.sbe.v6.70.efficientmmttradingmode", ftypes.STRING, nil, nil, nil, "efficientMMTTradingMode")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.efficient_mmt_transaction_category = ProtoField.new("Efficient Mmt Transaction Category", "euronext.optiq.marketdatagateway.sbe.v6.70.efficientmmttransactioncategory", ftypes.STRING, nil, nil, nil, "efficientMMTTransactionCategory")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.emm = ProtoField.new("Emm", "euronext.optiq.marketdatagateway.sbe.v6.70.emm", ftypes.UINT8)
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.emm_optional = ProtoField.new("Emm Optional", "euronext.optiq.marketdatagateway.sbe.v6.70.emmoptional", ftypes.UINT8, nil, nil, nil, "eMM")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.emm_pattern_rep_group = ProtoField.new("Emm Pattern Rep Group", "euronext.optiq.marketdatagateway.sbe.v6.70.emmpatternrepgroup", ftypes.STRING, nil, nil, nil, "EMMPatternRep")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.emm_pattern_rep_groups = ProtoField.new("Emm Pattern Rep Groups", "euronext.optiq.marketdatagateway.sbe.v6.70.emmpatternrepgroups", ftypes.STRING, nil, nil, nil, "EMMPatternRep Block")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.end_time_vwap = ProtoField.new("End Time Vwap", "euronext.optiq.marketdatagateway.sbe.v6.70.endtimevwap", ftypes.UINT32, nil, nil, nil, "endTimeVwap")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.evaluated_price = ProtoField.new("Evaluated Price", "euronext.optiq.marketdatagateway.sbe.v6.70.evaluatedprice", ftypes.INT64, nil, nil, nil, "evaluatedPrice")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.event_time_utc = ProtoField.new("Event Time", "euronext.optiq.marketdatagateway.sbe.v6.70.eventtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "eventTime")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.event_time = ProtoField.new("Event Time", "euronext.optiq.marketdatagateway.sbe.v6.70.eventtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "eventTime")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.event_time_optional = ProtoField.new("Event Time Optional", "euronext.optiq.marketdatagateway.sbe.v6.70.eventtimeoptional", ftypes.UINT64, nil, nil, nil, "eventTime")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.ex_dividend_date = ProtoField.new("Ex Dividend Date", "euronext.optiq.marketdatagateway.sbe.v6.70.exdividenddate", ftypes.UINT16, nil, nil, nil, "exDividendDate")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.exceptional_market_conditions = ProtoField.new("Exceptional Market Conditions", "euronext.optiq.marketdatagateway.sbe.v6.70.exceptionalmarketconditions", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0080, "ExceptionalMarketConditions")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.exchange_code = ProtoField.new("Exchange Code", "euronext.optiq.marketdatagateway.sbe.v6.70.exchangecode", ftypes.STRING, nil, nil, nil, "exchangeCode")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.exchange_for_physical = ProtoField.new("Exchange For Physical", "euronext.optiq.marketdatagateway.sbe.v6.70.exchangeforphysical", ftypes.UINT64, {[0]="No", [1]="Yes"}, base.DEC, 0x0000000800000000, "ExchangeForPhysical")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.execution_prevention_across_all_firms = ProtoField.new("Execution Prevention Across All Firms", "euronext.optiq.marketdatagateway.sbe.v6.70.executionpreventionacrossallfirms", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0400, "ExecutionPreventionAcrossAllFirms")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.exer_style = ProtoField.new("Exer Style", "euronext.optiq.marketdatagateway.sbe.v6.70.exerstyle", ftypes.UINT8, nil, nil, nil, "exerStyle")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.expiration_date = ProtoField.new("Expiration Date", "euronext.optiq.marketdatagateway.sbe.v6.70.expirationdate", ftypes.UINT16, nil, nil, nil, "expirationDate")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.expiry_cycle_type = ProtoField.new("Expiry Cycle Type", "euronext.optiq.marketdatagateway.sbe.v6.70.expirycycletype", ftypes.UINT8, nil, nil, nil, "expiryCycleType")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.expiry_date = ProtoField.new("Expiry Date", "euronext.optiq.marketdatagateway.sbe.v6.70.expirydate", ftypes.STRING, nil, nil, nil, "expiryDate")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.firm_id = ProtoField.new("Firm Id", "euronext.optiq.marketdatagateway.sbe.v6.70.firmid", ftypes.STRING, nil, nil, nil, "firmID")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.first_settlement_date = ProtoField.new("First Settlement Date", "euronext.optiq.marketdatagateway.sbe.v6.70.firstsettlementdate", ftypes.UINT16, nil, nil, nil, "firstSettlementDate")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.first_trade_price = ProtoField.new("First Trade Price", "euronext.optiq.marketdatagateway.sbe.v6.70.firsttradeprice", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "FirstTradePrice")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.frame = ProtoField.new("Frame", "euronext.optiq.marketdatagateway.sbe.v6.70.frame", ftypes.UINT16, nil, nil, nil, "Total bytes of packet including this header")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.full_instrument_name = ProtoField.new("Full Instrument Name", "euronext.optiq.marketdatagateway.sbe.v6.70.fullinstrumentname", ftypes.STRING, nil, nil, nil, "fullInstrumentName")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.gross_dividend_in_euros = ProtoField.new("Gross Dividend In Euros", "euronext.optiq.marketdatagateway.sbe.v6.70.grossdividendineuros", ftypes.INT64, nil, nil, nil, "grossDividendInEuros")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.gross_dividend_payable_per_unit = ProtoField.new("Gross Dividend Payable Per Unit", "euronext.optiq.marketdatagateway.sbe.v6.70.grossdividendpayableperunit", ftypes.INT64, nil, nil, nil, "grossDividendPayablePerUnit")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.gross_of_cdsc_indicator = ProtoField.new("Gross Of Cdsc Indicator", "euronext.optiq.marketdatagateway.sbe.v6.70.grossofcdscindicator", ftypes.STRING, nil, nil, nil, "grossOfCDSCIndicator")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.group_size_encoding = ProtoField.new("Group Size Encoding", "euronext.optiq.marketdatagateway.sbe.v6.70.groupsizeencoding", ftypes.STRING, nil, nil, nil, "groupSizeEncoding")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.guarantee_indicator = ProtoField.new("Guarantee Indicator", "euronext.optiq.marketdatagateway.sbe.v6.70.guaranteeindicator", ftypes.UINT8, nil, nil, nil, "guaranteeIndicator")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.guts = ProtoField.new("Guts", "euronext.optiq.marketdatagateway.sbe.v6.70.guts", ftypes.UINT64, {[0]="No", [1]="Yes"}, base.DEC, 0x0000000000000040)
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.guts_versus_underlying = ProtoField.new("Guts Versus Underlying", "euronext.optiq.marketdatagateway.sbe.v6.70.gutsversusunderlying", ftypes.UINT64, {[0]="No", [1]="Yes"}, base.DEC, 0x0000000040000000, "GutsVersusUnderlying")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.has_end_of_day_snapshot = ProtoField.new("Has End Of Day Snapshot", "euronext.optiq.marketdatagateway.sbe.v6.70.hasendofdaysnapshot", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0100, "Packet contains End Of Day Snapshot")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.has_start_of_day_snapshot = ProtoField.new("Has Start Of Day Snapshot", "euronext.optiq.marketdatagateway.sbe.v6.70.hasstartofdaysnapshot", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0080, "Packet contains Start Of Day Snapshot")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.has_status_message = ProtoField.new("Has Status Message", "euronext.optiq.marketdatagateway.sbe.v6.70.hasstatusmessage", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0200, "Packet contains a Health Status (1103) message, Start Of Day (1101) message or End Of Day (1102) message")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.high_level = ProtoField.new("High Level", "euronext.optiq.marketdatagateway.sbe.v6.70.highlevel", ftypes.INT64, nil, nil, nil, "highLevel")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.high_time_utc = ProtoField.new("High Time", "euronext.optiq.marketdatagateway.sbe.v6.70.hightime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "highTime")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.high_time = ProtoField.new("High Time", "euronext.optiq.marketdatagateway.sbe.v6.70.hightime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "highTime")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.icb = ProtoField.new("Icb", "euronext.optiq.marketdatagateway.sbe.v6.70.icb", ftypes.STRING)
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.icb_code = ProtoField.new("Icb Code", "euronext.optiq.marketdatagateway.sbe.v6.70.icbcode", ftypes.STRING, nil, nil, nil, "iCBCode")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.ics_one_sided_combination_same_expiry = ProtoField.new("Ics One Sided Combination Same Expiry", "euronext.optiq.marketdatagateway.sbe.v6.70.icsonesidedcombinationsameexpiry", ftypes.UINT64, {[0]="No", [1]="Yes"}, base.DEC, 0x0001000000000000, "ICSOneSidedCombinationSameExpiry")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.ics_two_sided_combination_same_expiry = ProtoField.new("Ics Two Sided Combination Same Expiry", "euronext.optiq.marketdatagateway.sbe.v6.70.icstwosidedcombinationsameexpiry", ftypes.UINT64, {[0]="No", [1]="Yes"}, base.DEC, 0x0002000000000000, "ICSTwoSidedCombinationSameExpiry")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.imbalance_qty = ProtoField.new("Imbalance Qty", "euronext.optiq.marketdatagateway.sbe.v6.70.imbalanceqty", ftypes.UINT64, nil, nil, nil, "imbalanceQty")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.imbalance_qty_side = ProtoField.new("Imbalance Qty Side", "euronext.optiq.marketdatagateway.sbe.v6.70.imbalanceqtyside", ftypes.UINT8, nil, nil, nil, "imbalanceQtySide")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.index_level = ProtoField.new("Index Level", "euronext.optiq.marketdatagateway.sbe.v6.70.indexlevel", ftypes.INT64, nil, nil, nil, "indexLevel")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.index_level_type = ProtoField.new("Index Level Type", "euronext.optiq.marketdatagateway.sbe.v6.70.indexleveltype", ftypes.UINT8, nil, nil, nil, "indexLevelType")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.index_price_code = ProtoField.new("Index Price Code", "euronext.optiq.marketdatagateway.sbe.v6.70.indexpricecode", ftypes.UINT8, nil, nil, nil, "indexPriceCode")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.inst_unit_exp = ProtoField.new("Inst Unit Exp", "euronext.optiq.marketdatagateway.sbe.v6.70.instunitexp", ftypes.UINT8, nil, nil, nil, "instUnitExp")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.instrument_category = ProtoField.new("Instrument Category", "euronext.optiq.marketdatagateway.sbe.v6.70.instrumentcategory", ftypes.UINT8, nil, nil, nil, "instrumentCategory")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.instrument_event_date = ProtoField.new("Instrument Event Date", "euronext.optiq.marketdatagateway.sbe.v6.70.instrumenteventdate", ftypes.UINT16, nil, nil, nil, "instrumentEventDate")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.instrument_group_code = ProtoField.new("Instrument Group Code", "euronext.optiq.marketdatagateway.sbe.v6.70.instrumentgroupcode", ftypes.STRING, nil, nil, nil, "instrumentGroupCode")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.instrument_name = ProtoField.new("Instrument Name", "euronext.optiq.marketdatagateway.sbe.v6.70.instrumentname", ftypes.STRING, nil, nil, nil, "instrumentName")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.instrument_state = ProtoField.new("Instrument State", "euronext.optiq.marketdatagateway.sbe.v6.70.instrumentstate", ftypes.UINT8, nil, nil, nil, "instrumentState")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.instrument_trading_code = ProtoField.new("Instrument Trading Code", "euronext.optiq.marketdatagateway.sbe.v6.70.instrumenttradingcode", ftypes.STRING, nil, nil, nil, "instrumentTradingCode")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.interest_payment_date = ProtoField.new("Interest Payment Date", "euronext.optiq.marketdatagateway.sbe.v6.70.interestpaymentdate", ftypes.UINT16, nil, nil, nil, "interestPaymentDate")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.interest_payment_date_rep_group = ProtoField.new("Interest Payment Date Rep Group", "euronext.optiq.marketdatagateway.sbe.v6.70.interestpaymentdaterepgroup", ftypes.STRING, nil, nil, nil, "InterestPaymentDateRep")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.interest_payment_date_rep_groups = ProtoField.new("Interest Payment Date Rep Groups", "euronext.optiq.marketdatagateway.sbe.v6.70.interestpaymentdaterepgroups", ftypes.STRING, nil, nil, nil, "InterestPaymentDateRep Block")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.iron_butterfly = ProtoField.new("Iron Butterfly", "euronext.optiq.marketdatagateway.sbe.v6.70.ironbutterfly", ftypes.UINT64, {[0]="No", [1]="Yes"}, base.DEC, 0x0000000000000100, "IronButterfly")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.iron_butterfly_versus_underlying = ProtoField.new("Iron Butterfly Versus Underlying", "euronext.optiq.marketdatagateway.sbe.v6.70.ironbutterflyversusunderlying", ftypes.UINT64, {[0]="No", [1]="Yes"}, base.DEC, 0x0000000100000000, "IronButterflyVersusUnderlying")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.iron_condor = ProtoField.new("Iron Condor", "euronext.optiq.marketdatagateway.sbe.v6.70.ironcondor", ftypes.UINT64, {[0]="No", [1]="Yes"}, base.DEC, 0x0000100000000000, "IronCondor")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.iron_condor_versus_underlying = ProtoField.new("Iron Condor Versus Underlying", "euronext.optiq.marketdatagateway.sbe.v6.70.ironcondorversusunderlying", ftypes.UINT64, {[0]="No", [1]="Yes"}, base.DEC, 0x0000080000000000, "IronCondorVersusUnderlying")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.isin_code = ProtoField.new("Isin Code", "euronext.optiq.marketdatagateway.sbe.v6.70.isincode", ftypes.STRING, nil, nil, nil, "iSINCode")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.isin_code_optional = ProtoField.new("Isin Code Optional", "euronext.optiq.marketdatagateway.sbe.v6.70.isincodeoptional", ftypes.STRING, nil, nil, nil, "iSINCode")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.issue_date = ProtoField.new("Issue Date", "euronext.optiq.marketdatagateway.sbe.v6.70.issuedate", ftypes.UINT16, nil, nil, nil, "issueDate")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.issue_price = ProtoField.new("Issue Price", "euronext.optiq.marketdatagateway.sbe.v6.70.issueprice", ftypes.INT64, nil, nil, nil, "issuePrice")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.issue_price_decimals = ProtoField.new("Issue Price Decimals", "euronext.optiq.marketdatagateway.sbe.v6.70.issuepricedecimals", ftypes.UINT8, nil, nil, nil, "issuePriceDecimals")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.issuing_country = ProtoField.new("Issuing Country", "euronext.optiq.marketdatagateway.sbe.v6.70.issuingcountry", ftypes.STRING, nil, nil, nil, "issuingCountry")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.jelly_roll = ProtoField.new("Jelly Roll", "euronext.optiq.marketdatagateway.sbe.v6.70.jellyroll", ftypes.UINT64, {[0]="No", [1]="Yes"}, base.DEC, 0x0000000000000001, "JellyRoll")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.ladder = ProtoField.new("Ladder", "euronext.optiq.marketdatagateway.sbe.v6.70.ladder", ftypes.UINT64, {[0]="No", [1]="Yes"}, base.DEC, 0x0000000000000800)
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.ladder_versus_underlying = ProtoField.new("Ladder Versus Underlying", "euronext.optiq.marketdatagateway.sbe.v6.70.ladderversusunderlying", ftypes.UINT64, {[0]="No", [1]="Yes"}, base.DEC, 0x0000000001000000, "LadderVersusUnderlying")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.last_adjusted_closing_price = ProtoField.new("Last Adjusted Closing Price", "euronext.optiq.marketdatagateway.sbe.v6.70.lastadjustedclosingprice", ftypes.INT64, nil, nil, nil, "lastAdjustedClosingPrice")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.last_md_seq_num = ProtoField.new("Last Md Seq Num", "euronext.optiq.marketdatagateway.sbe.v6.70.lastmdseqnum", ftypes.UINT64, nil, nil, nil, "lastMDSeqNum")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.last_nav_price = ProtoField.new("Last Nav Price", "euronext.optiq.marketdatagateway.sbe.v6.70.lastnavprice", ftypes.INT64, nil, nil, nil, "lastNAVPrice")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.last_trading_date = ProtoField.new("Last Trading Date", "euronext.optiq.marketdatagateway.sbe.v6.70.lasttradingdate", ftypes.UINT16, nil, nil, nil, "lastTradingDate")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.leg_buy_sell = ProtoField.new("Leg Buy Sell", "euronext.optiq.marketdatagateway.sbe.v6.70.legbuysell", ftypes.STRING, nil, nil, nil, "legBuySell")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.leg_last_px = ProtoField.new("Leg Last Px", "euronext.optiq.marketdatagateway.sbe.v6.70.leglastpx", ftypes.INT64, nil, nil, nil, "legLastPx")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.leg_last_qty = ProtoField.new("Leg Last Qty", "euronext.optiq.marketdatagateway.sbe.v6.70.leglastqty", ftypes.UINT64, nil, nil, nil, "legLastQty")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.leg_price = ProtoField.new("Leg Price", "euronext.optiq.marketdatagateway.sbe.v6.70.legprice", ftypes.INT64, nil, nil, nil, "legPrice")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.leg_ratio = ProtoField.new("Leg Ratio", "euronext.optiq.marketdatagateway.sbe.v6.70.legratio", ftypes.UINT32, nil, nil, nil, "legRatio")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.leg_symbol_index = ProtoField.new("Leg Symbol Index", "euronext.optiq.marketdatagateway.sbe.v6.70.legsymbolindex", ftypes.UINT32, nil, nil, nil, "legSymbolIndex")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.lei_code = ProtoField.new("Lei Code", "euronext.optiq.marketdatagateway.sbe.v6.70.leicode", ftypes.STRING, nil, nil, nil, "lEICode")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.limit = ProtoField.new("Limit", "euronext.optiq.marketdatagateway.sbe.v6.70.limit", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0002)
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.liquid_instrument_indicator = ProtoField.new("Liquid Instrument Indicator", "euronext.optiq.marketdatagateway.sbe.v6.70.liquidinstrumentindicator", ftypes.UINT8, nil, nil, nil, "liquidInstrumentIndicator")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.liquidation_level = ProtoField.new("Liquidation Level", "euronext.optiq.marketdatagateway.sbe.v6.70.liquidationlevel", ftypes.INT64, nil, nil, nil, "liquidationLevel")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.liquidation_time_utc = ProtoField.new("Liquidation Time", "euronext.optiq.marketdatagateway.sbe.v6.70.liquidationtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "liquidationTime")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.liquidation_time = ProtoField.new("Liquidation Time", "euronext.optiq.marketdatagateway.sbe.v6.70.liquidationtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "liquidationTime")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.long_instrument_name = ProtoField.new("Long Instrument Name", "euronext.optiq.marketdatagateway.sbe.v6.70.longinstrumentname", ftypes.STRING, nil, nil, nil, "longInstrumentName")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.long_issuer_name = ProtoField.new("Long Issuer Name", "euronext.optiq.marketdatagateway.sbe.v6.70.longissuername", ftypes.STRING, nil, nil, nil, "longIssuerName")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.long_mnemonic = ProtoField.new("Long Mnemonic", "euronext.optiq.marketdatagateway.sbe.v6.70.longmnemonic", ftypes.STRING, nil, nil, nil, "longMnemonic")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.long_order_updates_group = ProtoField.new("Long Order Updates Group", "euronext.optiq.marketdatagateway.sbe.v6.70.longorderupdatesgroup", ftypes.STRING, nil, nil, nil, "Orders")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.long_order_updates_groups = ProtoField.new("Long Order Updates Groups", "euronext.optiq.marketdatagateway.sbe.v6.70.longorderupdatesgroups", ftypes.STRING, nil, nil, nil, "Orders Block")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.long_trade_reference = ProtoField.new("Long Trade Reference", "euronext.optiq.marketdatagateway.sbe.v6.70.longtradereference", ftypes.STRING, nil, nil, nil, "longTradeReference")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.lot_multiplier = ProtoField.new("Lot Multiplier", "euronext.optiq.marketdatagateway.sbe.v6.70.lotmultiplier", ftypes.UINT64, nil, nil, nil, "lotMultiplier")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.lot_size = ProtoField.new("Lot Size", "euronext.optiq.marketdatagateway.sbe.v6.70.lotsize", ftypes.UINT64, nil, nil, nil, "lotSize")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.lot_size_optional = ProtoField.new("Lot Size Optional", "euronext.optiq.marketdatagateway.sbe.v6.70.lotsizeoptional", ftypes.UINT64, nil, nil, nil, "lotSize")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.low_level = ProtoField.new("Low Level", "euronext.optiq.marketdatagateway.sbe.v6.70.lowlevel", ftypes.INT64, nil, nil, nil, "lowLevel")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.low_time_utc = ProtoField.new("Low Time", "euronext.optiq.marketdatagateway.sbe.v6.70.lowtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "lowTime")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.low_time = ProtoField.new("Low Time", "euronext.optiq.marketdatagateway.sbe.v6.70.lowtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "lowTime")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.main_depositary = ProtoField.new("Main Depositary", "euronext.optiq.marketdatagateway.sbe.v6.70.maindepositary", ftypes.STRING, nil, nil, nil, "mainDepositary")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.market = ProtoField.new("Market", "euronext.optiq.marketdatagateway.sbe.v6.70.market", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0001)
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.market_model = ProtoField.new("Market Model", "euronext.optiq.marketdatagateway.sbe.v6.70.marketmodel", ftypes.UINT8, nil, nil, nil, "marketModel")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.market_of_reference_mic = ProtoField.new("Market Of Reference Mic", "euronext.optiq.marketdatagateway.sbe.v6.70.marketofreferencemic", ftypes.STRING, nil, nil, nil, "marketOfReferenceMIC")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.market_on_open_moo = ProtoField.new("Market On Open Moo", "euronext.optiq.marketdatagateway.sbe.v6.70.marketonopenmoo", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0010, "MarketOnOpenMOO")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.market_states_group = ProtoField.new("Market States Group", "euronext.optiq.marketdatagateway.sbe.v6.70.marketstatesgroup", ftypes.STRING, nil, nil, nil, "MarketStates")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.market_states_groups = ProtoField.new("Market States Groups", "euronext.optiq.marketdatagateway.sbe.v6.70.marketstatesgroups", ftypes.STRING, nil, nil, nil, "MarketStates Block")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.market_updates_group = ProtoField.new("Market Updates Group", "euronext.optiq.marketdatagateway.sbe.v6.70.marketupdatesgroup", ftypes.STRING, nil, nil, nil, "Updates")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.market_updates_groups = ProtoField.new("Market Updates Groups", "euronext.optiq.marketdatagateway.sbe.v6.70.marketupdatesgroups", ftypes.STRING, nil, nil, nil, "Updates Block")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.maturity_date = ProtoField.new("Maturity Date", "euronext.optiq.marketdatagateway.sbe.v6.70.maturitydate", ftypes.STRING, nil, nil, nil, "maturityDate")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.maturity_date_optional = ProtoField.new("Maturity Date Optional", "euronext.optiq.marketdatagateway.sbe.v6.70.maturitydateoptional", ftypes.STRING, nil, nil, nil, "maturityDate")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.max_order_amount_call = ProtoField.new("Max Order Amount Call", "euronext.optiq.marketdatagateway.sbe.v6.70.maxorderamountcall", ftypes.UINT64, nil, nil, nil, "maxOrderAmountCall")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.max_order_amount_continuous = ProtoField.new("Max Order Amount Continuous", "euronext.optiq.marketdatagateway.sbe.v6.70.maxorderamountcontinuous", ftypes.UINT64, nil, nil, nil, "maxOrderAmountContinuous")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.max_order_quantity_call = ProtoField.new("Max Order Quantity Call", "euronext.optiq.marketdatagateway.sbe.v6.70.maxorderquantitycall", ftypes.UINT64, nil, nil, nil, "maxOrderQuantityCall")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.max_order_quantity_continuous = ProtoField.new("Max Order Quantity Continuous", "euronext.optiq.marketdatagateway.sbe.v6.70.maxorderquantitycontinuous", ftypes.UINT64, nil, nil, nil, "maxOrderQuantityContinuous")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.maximum_decimals_in_quantity = ProtoField.new("Maximum Decimals In Quantity", "euronext.optiq.marketdatagateway.sbe.v6.70.maximumdecimalsinquantity", ftypes.UINT8, nil, nil, nil, "maximumDecimalsInQuantity")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.md_seq_num = ProtoField.new("Md Seq Num", "euronext.optiq.marketdatagateway.sbe.v6.70.mdseqnum", ftypes.UINT64, nil, nil, nil, "mDSeqNum")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.md_seq_num_optional = ProtoField.new("Md Seq Num Optional", "euronext.optiq.marketdatagateway.sbe.v6.70.mdseqnumoptional", ftypes.UINT64, nil, nil, nil, "mDSeqNum")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mdg_restart_count = ProtoField.new("Mdg Restart Count", "euronext.optiq.marketdatagateway.sbe.v6.70.mdgrestartcount", ftypes.UINT16, nil, base.DEC, 0x000E, "Will be set to 0 every morning and incremented for each restart of MDG in the same day")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.message_price_notation = ProtoField.new("Message Price Notation", "euronext.optiq.marketdatagateway.sbe.v6.70.messagepricenotation", ftypes.UINT8, nil, nil, nil, "messagePriceNotation")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mic = ProtoField.new("Mic", "euronext.optiq.marketdatagateway.sbe.v6.70.mic", ftypes.STRING)
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mic_list = ProtoField.new("Mic List", "euronext.optiq.marketdatagateway.sbe.v6.70.miclist", ftypes.STRING, nil, nil, nil, "mICList")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mic_optional = ProtoField.new("Mic Optional", "euronext.optiq.marketdatagateway.sbe.v6.70.micoptional", ftypes.STRING, nil, nil, nil, "mIC")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mifid_clearing_flag = ProtoField.new("Mifid Clearing Flag", "euronext.optiq.marketdatagateway.sbe.v6.70.mifidclearingflag", ftypes.STRING, nil, nil, nil, "miFIDClearingFlag")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mifid_currency = ProtoField.new("Mifid Currency", "euronext.optiq.marketdatagateway.sbe.v6.70.mifidcurrency", ftypes.STRING, nil, nil, nil, "mifidCurrency")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mifid_emission_allowance_type = ProtoField.new("Mifid Emission Allowance Type", "euronext.optiq.marketdatagateway.sbe.v6.70.mifidemissionallowancetype", ftypes.STRING, nil, nil, nil, "miFIDEmissionAllowanceType")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mifid_execution_id = ProtoField.new("Mifid Execution Id", "euronext.optiq.marketdatagateway.sbe.v6.70.mifidexecutionid", ftypes.STRING, nil, nil, nil, "mifidExecutionID")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mifid_instrument_id = ProtoField.new("Mifid Instrument Id", "euronext.optiq.marketdatagateway.sbe.v6.70.mifidinstrumentid", ftypes.STRING, nil, nil, nil, "mifidInstrumentID")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mifid_instrument_id_optional = ProtoField.new("Mifid Instrument Id Optional", "euronext.optiq.marketdatagateway.sbe.v6.70.mifidinstrumentidoptional", ftypes.STRING, nil, nil, nil, "mifidInstrumentID")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mifid_instrument_id_type = ProtoField.new("Mifid Instrument Id Type", "euronext.optiq.marketdatagateway.sbe.v6.70.mifidinstrumentidtype", ftypes.STRING, nil, nil, nil, "mifidInstrumentIdType")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mifid_instrument_id_type_optional = ProtoField.new("Mifid Instrument Id Type Optional", "euronext.optiq.marketdatagateway.sbe.v6.70.mifidinstrumentidtypeoptional", ftypes.STRING, nil, nil, nil, "mifidInstrumentIdType")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mifid_notional_amount = ProtoField.new("Mifid Notional Amount", "euronext.optiq.marketdatagateway.sbe.v6.70.mifidnotionalamount", ftypes.STRING, nil, nil, nil, "miFIDNotionalAmount")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mifid_price = ProtoField.new("Mifid Price", "euronext.optiq.marketdatagateway.sbe.v6.70.mifidprice", ftypes.STRING, nil, nil, nil, "mifidPrice")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mifid_price_notation = ProtoField.new("Mifid Price Notation", "euronext.optiq.marketdatagateway.sbe.v6.70.mifidpricenotation", ftypes.STRING, nil, nil, nil, "mifidPriceNotation")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mifid_price_optional = ProtoField.new("Mifid Price Optional", "euronext.optiq.marketdatagateway.sbe.v6.70.mifidpriceoptional", ftypes.STRING, nil, nil, nil, "mifidPrice")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mifid_qty_in_msrmt_unit_notation = ProtoField.new("Mifid Qty In Msrmt Unit Notation", "euronext.optiq.marketdatagateway.sbe.v6.70.mifidqtyinmsrmtunitnotation", ftypes.STRING, nil, nil, nil, "miFIDQtyinMsrmtUnitNotation")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mifid_quantity = ProtoField.new("Mifid Quantity", "euronext.optiq.marketdatagateway.sbe.v6.70.mifidquantity", ftypes.STRING, nil, nil, nil, "mifidQuantity")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mifid_quantity_measurement_unit = ProtoField.new("Mifid Quantity Measurement Unit", "euronext.optiq.marketdatagateway.sbe.v6.70.mifidquantitymeasurementunit", ftypes.STRING, nil, nil, nil, "mifidQuantityMeasurementUnit")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mifid_transaction_id = ProtoField.new("Mifid Transaction Id", "euronext.optiq.marketdatagateway.sbe.v6.70.mifidtransactionid", ftypes.STRING, nil, nil, nil, "miFIDTransactionID")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mifidii_liquid_flag = ProtoField.new("Mifidii Liquid Flag", "euronext.optiq.marketdatagateway.sbe.v6.70.mifidiiliquidflag", ftypes.UINT8, nil, nil, nil, "mIFIDIILiquidFlag")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.minimum_amount = ProtoField.new("Minimum Amount", "euronext.optiq.marketdatagateway.sbe.v6.70.minimumamount", ftypes.INT64, nil, nil, nil, "minimumAmount")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.missing_price = ProtoField.new("Missing Price", "euronext.optiq.marketdatagateway.sbe.v6.70.missingprice", ftypes.STRING, nil, nil, nil, "missingPrice")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mm_protections = ProtoField.new("Mm Protections", "euronext.optiq.marketdatagateway.sbe.v6.70.mmprotections", ftypes.STRING, nil, nil, nil, "MMProtections_set bit set")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mmt_agency_cross_trade_indicator = ProtoField.new("Mmt Agency Cross Trade Indicator", "euronext.optiq.marketdatagateway.sbe.v6.70.mmtagencycrosstradeindicator", ftypes.STRING, nil, nil, nil, "mMTAgencyCrossTradeIndicator")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mmt_algorithmic_indicator = ProtoField.new("Mmt Algorithmic Indicator", "euronext.optiq.marketdatagateway.sbe.v6.70.mmtalgorithmicindicator", ftypes.STRING, nil, nil, nil, "mMTAlgorithmicIndicator")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mmt_benchmark_indicator = ProtoField.new("Mmt Benchmark Indicator", "euronext.optiq.marketdatagateway.sbe.v6.70.mmtbenchmarkindicator", ftypes.STRING, nil, nil, nil, "mMTBenchmarkIndicator")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mmt_contingent_transaction_indicator = ProtoField.new("Mmt Contingent Transaction Indicator", "euronext.optiq.marketdatagateway.sbe.v6.70.mmtcontingenttransactionindicator", ftypes.STRING, nil, nil, nil, "mMTContingentTransactionIndicator")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mmt_contributionto_price = ProtoField.new("Mmt Contributionto Price", "euronext.optiq.marketdatagateway.sbe.v6.70.mmtcontributiontoprice", ftypes.STRING, nil, nil, nil, "mMTContributiontoPrice")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mmt_duplicative_indicator = ProtoField.new("Mmt Duplicative Indicator", "euronext.optiq.marketdatagateway.sbe.v6.70.mmtduplicativeindicator", ftypes.STRING, nil, nil, nil, "mMTDuplicativeIndicator")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mmt_market_mechanism = ProtoField.new("Mmt Market Mechanism", "euronext.optiq.marketdatagateway.sbe.v6.70.mmtmarketmechanism", ftypes.UINT8, nil, nil, nil, "mMTMarketMechanism")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mmt_modification_indicator = ProtoField.new("Mmt Modification Indicator", "euronext.optiq.marketdatagateway.sbe.v6.70.mmtmodificationindicator", ftypes.STRING, nil, nil, nil, "mMTModificationIndicator")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mmt_modification_indicator_optional = ProtoField.new("Mmt Modification Indicator Optional", "euronext.optiq.marketdatagateway.sbe.v6.70.mmtmodificationindicatoroptional", ftypes.STRING, nil, nil, nil, "mMTModificationIndicator")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mmt_negotiation_indicator = ProtoField.new("Mmt Negotiation Indicator", "euronext.optiq.marketdatagateway.sbe.v6.70.mmtnegotiationindicator", ftypes.STRING, nil, nil, nil, "mMTNegotiationIndicator")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mmt_off_book_automated_indicator = ProtoField.new("Mmt Off Book Automated Indicator", "euronext.optiq.marketdatagateway.sbe.v6.70.mmtoffbookautomatedindicator", ftypes.STRING, nil, nil, nil, "mMTOffBookAutomatedIndicator")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mmt_portfolio_transaction_indicator = ProtoField.new("Mmt Portfolio Transaction Indicator", "euronext.optiq.marketdatagateway.sbe.v6.70.mmtportfoliotransactionindicator", ftypes.STRING, nil, nil, nil, "mMTPortfolioTransactionIndicator")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mmt_post_trade_deferral = ProtoField.new("Mmt Post Trade Deferral", "euronext.optiq.marketdatagateway.sbe.v6.70.mmtposttradedeferral", ftypes.STRING, nil, nil, nil, "mMTPostTradeDeferral")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mmt_pre_trade_transparency_waiver_relatedto_sizeand_scale = ProtoField.new("Mmt Pre Trade Transparency Waiver Relatedto Sizeand Scale", "euronext.optiq.marketdatagateway.sbe.v6.70.mmtpretradetransparencywaiverrelatedtosizeandscale", ftypes.STRING, nil, nil, nil, "mMTPreTradeTransparencyWaiverRelatedtoSizeandScale")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mmt_publication_mode = ProtoField.new("Mmt Publication Mode", "euronext.optiq.marketdatagateway.sbe.v6.70.mmtpublicationmode", ftypes.STRING, nil, nil, nil, "mMTPublicationMode")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mmt_publication_mode_illiquid = ProtoField.new("Mmt Publication Mode Illiquid", "euronext.optiq.marketdatagateway.sbe.v6.70.mmtpublicationmodeilliquid", ftypes.STRING, nil, nil, nil, "mMTPublicationModeIlliquid")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mmt_publication_mode_size_specific = ProtoField.new("Mmt Publication Mode Size Specific", "euronext.optiq.marketdatagateway.sbe.v6.70.mmtpublicationmodesizespecific", ftypes.STRING, nil, nil, nil, "mMTPublicationModeSizeSpecific")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mmt_special_dividend_indicator = ProtoField.new("Mmt Special Dividend Indicator", "euronext.optiq.marketdatagateway.sbe.v6.70.mmtspecialdividendindicator", ftypes.STRING, nil, nil, nil, "mMTSpecialDividendIndicator")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mmt_trading_mode = ProtoField.new("Mmt Trading Mode", "euronext.optiq.marketdatagateway.sbe.v6.70.mmttradingmode", ftypes.STRING, nil, nil, nil, "mMTTradingMode")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mmt_transaction_category = ProtoField.new("Mmt Transaction Category", "euronext.optiq.marketdatagateway.sbe.v6.70.mmttransactioncategory", ftypes.STRING, nil, nil, nil, "mMTTransactionCategory")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mnemonic = ProtoField.new("Mnemonic", "euronext.optiq.marketdatagateway.sbe.v6.70.mnemonic", ftypes.STRING)
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mother_stock_isin = ProtoField.new("Mother Stock Isin", "euronext.optiq.marketdatagateway.sbe.v6.70.motherstockisin", ftypes.STRING, nil, nil, nil, "motherStockISIN")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.nav_bid_price = ProtoField.new("Nav Bid Price", "euronext.optiq.marketdatagateway.sbe.v6.70.navbidprice", ftypes.INT64, nil, nil, nil, "nAVBidPrice")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.nav_offer_price = ProtoField.new("Nav Offer Price", "euronext.optiq.marketdatagateway.sbe.v6.70.navofferprice", ftypes.INT64, nil, nil, nil, "nAVOfferPrice")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.nav_price = ProtoField.new("Nav Price", "euronext.optiq.marketdatagateway.sbe.v6.70.navprice", ftypes.INT64, nil, nil, nil, "nAVPrice")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.nav_trade_expressed_in_bps = ProtoField.new("Nav Trade Expressed In Bps", "euronext.optiq.marketdatagateway.sbe.v6.70.navtradeexpressedinbps", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20, "NAVTradeExpressedInBps")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.nav_trade_expressed_in_price_currency = ProtoField.new("Nav Trade Expressed In Price Currency", "euronext.optiq.marketdatagateway.sbe.v6.70.navtradeexpressedinpricecurrency", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40, "NAVTradeExpressedInPriceCurrency")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.new_stats_group = ProtoField.new("New Stats Group", "euronext.optiq.marketdatagateway.sbe.v6.70.newstatsgroup", ftypes.STRING, nil, nil, nil, "NewStats")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.new_stats_groups = ProtoField.new("New Stats Groups", "euronext.optiq.marketdatagateway.sbe.v6.70.newstatsgroups", ftypes.STRING, nil, nil, nil, "NewStats Block")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.next_meeting = ProtoField.new("Next Meeting", "euronext.optiq.marketdatagateway.sbe.v6.70.nextmeeting", ftypes.STRING, nil, nil, nil, "nextMeeting")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.no_qualifier = ProtoField.new("No Qualifier", "euronext.optiq.marketdatagateway.sbe.v6.70.noqualifier", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0001, "NoQualifier")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.nominal_currency = ProtoField.new("Nominal Currency", "euronext.optiq.marketdatagateway.sbe.v6.70.nominalcurrency", ftypes.STRING, nil, nil, nil, "nominalCurrency")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.not_used_groups = ProtoField.new("Not Used Groups", "euronext.optiq.marketdatagateway.sbe.v6.70.notusedgroups", ftypes.STRING, nil, nil, nil, "NotUsedGroup1 Block")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.notional_amount_traded = ProtoField.new("Notional Amount Traded", "euronext.optiq.marketdatagateway.sbe.v6.70.notionalamounttraded", ftypes.INT64, nil, nil, nil, "notionalAmountTraded")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.notional_currency = ProtoField.new("Notional Currency", "euronext.optiq.marketdatagateway.sbe.v6.70.notionalcurrency", ftypes.STRING, nil, nil, nil, "notionalCurrency")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.num_in_group = ProtoField.new("Num In Group", "euronext.optiq.marketdatagateway.sbe.v6.70.numingroup", ftypes.UINT8, nil, nil, nil, "numInGroup")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.num_traded_instruments = ProtoField.new("Num Traded Instruments", "euronext.optiq.marketdatagateway.sbe.v6.70.numtradedinstruments", ftypes.UINT16, nil, nil, nil, "numTradedInstruments")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.number_instrument_circulating = ProtoField.new("Number Instrument Circulating", "euronext.optiq.marketdatagateway.sbe.v6.70.numberinstrumentcirculating", ftypes.UINT64, nil, nil, nil, "numberInstrumentCirculating")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.number_of_orders = ProtoField.new("Number Of Orders", "euronext.optiq.marketdatagateway.sbe.v6.70.numberoforders", ftypes.UINT16, nil, nil, nil, "numberOfOrders")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.offer_price = ProtoField.new("Offer Price", "euronext.optiq.marketdatagateway.sbe.v6.70.offerprice", ftypes.INT64, nil, nil, nil, "offerPrice")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.opened_closed_fund = ProtoField.new("Opened Closed Fund", "euronext.optiq.marketdatagateway.sbe.v6.70.openedclosedfund", ftypes.STRING, nil, nil, nil, "openedClosedFund")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.opening_level = ProtoField.new("Opening Level", "euronext.optiq.marketdatagateway.sbe.v6.70.openinglevel", ftypes.INT64, nil, nil, nil, "openingLevel")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.opening_time_utc = ProtoField.new("Opening Time", "euronext.optiq.marketdatagateway.sbe.v6.70.openingtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "openingTime")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.opening_time = ProtoField.new("Opening Time", "euronext.optiq.marketdatagateway.sbe.v6.70.openingtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "openingTime")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.option_type = ProtoField.new("Option Type", "euronext.optiq.marketdatagateway.sbe.v6.70.optiontype", ftypes.UINT8, nil, nil, nil, "optionType")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.optiq_segment = ProtoField.new("Optiq Segment", "euronext.optiq.marketdatagateway.sbe.v6.70.optiqsegment", ftypes.UINT8, nil, nil, nil, "optiqSegment")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.order_entry_qualifier = ProtoField.new("Order Entry Qualifier", "euronext.optiq.marketdatagateway.sbe.v6.70.orderentryqualifier", ftypes.UINT8, nil, nil, nil, "orderEntryQualifier")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.order_priority = ProtoField.new("Order Priority", "euronext.optiq.marketdatagateway.sbe.v6.70.orderpriority", ftypes.UINT64, nil, nil, nil, "orderPriority")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.order_px = ProtoField.new("Order Px", "euronext.optiq.marketdatagateway.sbe.v6.70.orderpx", ftypes.INT64, nil, nil, nil, "orderPx")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.order_quantity = ProtoField.new("Order Quantity", "euronext.optiq.marketdatagateway.sbe.v6.70.orderquantity", ftypes.UINT64, nil, nil, nil, "orderQuantity")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.order_side = ProtoField.new("Order Side", "euronext.optiq.marketdatagateway.sbe.v6.70.orderside", ftypes.UINT8, nil, nil, nil, "orderSide")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.order_type = ProtoField.new("Order Type", "euronext.optiq.marketdatagateway.sbe.v6.70.ordertype", ftypes.UINT8, nil, nil, nil, "orderType")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.order_type_rules = ProtoField.new("Order Type Rules", "euronext.optiq.marketdatagateway.sbe.v6.70.ordertyperules", ftypes.STRING, nil, nil, nil, "OrderTypeRules_set bit set")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.order_updates_group = ProtoField.new("Order Updates Group", "euronext.optiq.marketdatagateway.sbe.v6.70.orderupdatesgroup", ftypes.STRING, nil, nil, nil, "Orders")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.order_updates_groups = ProtoField.new("Order Updates Groups", "euronext.optiq.marketdatagateway.sbe.v6.70.orderupdatesgroups", ftypes.STRING, nil, nil, nil, "Orders Block")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.original_report_timestamp_utc = ProtoField.new("Original Report Timestamp", "euronext.optiq.marketdatagateway.sbe.v6.70.originalreporttimestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "originalReportTimestamp")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.original_report_timestamp = ProtoField.new("Original Report Timestamp", "euronext.optiq.marketdatagateway.sbe.v6.70.originalreporttimestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "originalReportTimestamp")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.outright_rep_group = ProtoField.new("Outright Rep Group", "euronext.optiq.marketdatagateway.sbe.v6.70.outrightrepgroup", ftypes.STRING, nil, nil, nil, "OutrightRep")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.outright_rep_groups = ProtoField.new("Outright Rep Groups", "euronext.optiq.marketdatagateway.sbe.v6.70.outrightrepgroups", ftypes.STRING, nil, nil, nil, "OutrightRep Block")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.pack = ProtoField.new("Pack", "euronext.optiq.marketdatagateway.sbe.v6.70.pack", ftypes.UINT64, {[0]="No", [1]="Yes"}, base.DEC, 0x0000000000004000)
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.package_components_group = ProtoField.new("Package Components Group", "euronext.optiq.marketdatagateway.sbe.v6.70.packagecomponentsgroup", ftypes.STRING, nil, nil, nil, "PackageComponents")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.package_components_groups = ProtoField.new("Package Components Groups", "euronext.optiq.marketdatagateway.sbe.v6.70.packagecomponentsgroups", ftypes.STRING, nil, nil, nil, "PackageComponents Block")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.packet_flags = ProtoField.new("Packet Flags", "euronext.optiq.marketdatagateway.sbe.v6.70.packetflags", ftypes.STRING)
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.packet_sequence_number = ProtoField.new("Packet Sequence Number", "euronext.optiq.marketdatagateway.sbe.v6.70.packetsequencenumber", ftypes.UINT32, nil, nil, nil, "Each channel has its own PSN sequence")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.packet_time_utc = ProtoField.new("Packet Time", "euronext.optiq.marketdatagateway.sbe.v6.70.packettime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time when the packet is pushed to the clients")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.packet_time = ProtoField.new("Packet Time", "euronext.optiq.marketdatagateway.sbe.v6.70.packettime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time when the packet is pushed to the clients")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.par_value = ProtoField.new("Par Value", "euronext.optiq.marketdatagateway.sbe.v6.70.parvalue", ftypes.UINT64, nil, nil, nil, "parValue")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.partition_id = ProtoField.new("Partition Id", "euronext.optiq.marketdatagateway.sbe.v6.70.partitionid", ftypes.UINT16, nil, nil, nil, "partitionID")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.passive_order = ProtoField.new("Passive Order", "euronext.optiq.marketdatagateway.sbe.v6.70.passiveorder", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04, "PassiveOrder")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.pattern_id = ProtoField.new("Pattern Id", "euronext.optiq.marketdatagateway.sbe.v6.70.patternid", ftypes.UINT16, nil, nil, nil, "patternID")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.payment_frequency = ProtoField.new("Payment Frequency", "euronext.optiq.marketdatagateway.sbe.v6.70.paymentfrequency", ftypes.UINT8, nil, nil, nil, "paymentFrequency")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.pctg_of_capitalization = ProtoField.new("Pctg Of Capitalization", "euronext.optiq.marketdatagateway.sbe.v6.70.pctgofcapitalization", ftypes.UINT64, nil, nil, nil, "pctgOfCapitalization")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.peg_offset = ProtoField.new("Peg Offset", "euronext.optiq.marketdatagateway.sbe.v6.70.pegoffset", ftypes.INT8, nil, nil, nil, "pegOffset")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.phase_id = ProtoField.new("Phase Id", "euronext.optiq.marketdatagateway.sbe.v6.70.phaseid", ftypes.UINT8, nil, nil, nil, "phaseId")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.phase_qualifier = ProtoField.new("Phase Qualifier", "euronext.optiq.marketdatagateway.sbe.v6.70.phasequalifier", ftypes.STRING, nil, nil, nil, "PhaseQualifier_set bit set")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.phase_time = ProtoField.new("Phase Time", "euronext.optiq.marketdatagateway.sbe.v6.70.phasetime", ftypes.UINT64, nil, nil, nil, "phaseTime")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.pool_factor = ProtoField.new("Pool Factor", "euronext.optiq.marketdatagateway.sbe.v6.70.poolfactor", ftypes.UINT32, nil, nil, nil, "poolFactor")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.post_trade_deferral_flags = ProtoField.new("Post Trade Deferral Flags", "euronext.optiq.marketdatagateway.sbe.v6.70.posttradedeferralflags", ftypes.STRING, nil, nil, nil, "postTradeDeferralFlags")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.prct_varfrom_prev_close = ProtoField.new("Prct Varfrom Prev Close", "euronext.optiq.marketdatagateway.sbe.v6.70.prctvarfromprevclose", ftypes.INT64, nil, nil, nil, "prctVarfromPrevClose")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.previous_priority = ProtoField.new("Previous Priority", "euronext.optiq.marketdatagateway.sbe.v6.70.previouspriority", ftypes.UINT64, nil, nil, nil, "previousPriority")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.price = ProtoField.new("Price", "euronext.optiq.marketdatagateway.sbe.v6.70.price", ftypes.INT64)
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.price_decimals = ProtoField.new("Price Decimals", "euronext.optiq.marketdatagateway.sbe.v6.70.pricedecimals", ftypes.UINT8, nil, nil, nil, "priceDecimals")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.price_decimals_optional = ProtoField.new("Price Decimals Optional", "euronext.optiq.marketdatagateway.sbe.v6.70.pricedecimalsoptional", ftypes.UINT8, nil, nil, nil, "priceDecimals")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.price_index_level_decimals = ProtoField.new("Price Index Level Decimals", "euronext.optiq.marketdatagateway.sbe.v6.70.priceindexleveldecimals", ftypes.UINT8, nil, nil, nil, "priceIndexLevelDecimals")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.price_limits = ProtoField.new("Price Limits", "euronext.optiq.marketdatagateway.sbe.v6.70.pricelimits", ftypes.UINT8, nil, nil, nil, "priceLimits")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.price_multiplier = ProtoField.new("Price Multiplier", "euronext.optiq.marketdatagateway.sbe.v6.70.pricemultiplier", ftypes.UINT32, nil, nil, nil, "priceMultiplier")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.price_multiplier_decimals = ProtoField.new("Price Multiplier Decimals", "euronext.optiq.marketdatagateway.sbe.v6.70.pricemultiplierdecimals", ftypes.UINT8, nil, nil, nil, "priceMultiplierDecimals")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.price_qualifier = ProtoField.new("Price Qualifier", "euronext.optiq.marketdatagateway.sbe.v6.70.pricequalifier", ftypes.UINT8, nil, nil, nil, "priceQualifier")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.price_type = ProtoField.new("Price Type", "euronext.optiq.marketdatagateway.sbe.v6.70.pricetype", ftypes.UINT8, nil, nil, nil, "priceType")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.price_updates_group = ProtoField.new("Price Updates Group", "euronext.optiq.marketdatagateway.sbe.v6.70.priceupdatesgroup", ftypes.STRING, nil, nil, nil, "Prices")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.price_updates_groups = ProtoField.new("Price Updates Groups", "euronext.optiq.marketdatagateway.sbe.v6.70.priceupdatesgroups", ftypes.STRING, nil, nil, nil, "Prices Block")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.pricing_algorithm = ProtoField.new("Pricing Algorithm", "euronext.optiq.marketdatagateway.sbe.v6.70.pricingalgorithm", ftypes.UINT8, nil, nil, nil, "pricingAlgorithm")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.product_code = ProtoField.new("Product Code", "euronext.optiq.marketdatagateway.sbe.v6.70.productcode", ftypes.STRING, nil, nil, nil, "productCode")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.psn_high_weight = ProtoField.new("Psn High Weight", "euronext.optiq.marketdatagateway.sbe.v6.70.psnhighweight", ftypes.UINT16, nil, base.DEC, 0x0070, "Packet Sequence Number goes over (2^32)-1. They are PSN high weight bits")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.publication_date_time = ProtoField.new("Publication Date Time", "euronext.optiq.marketdatagateway.sbe.v6.70.publicationdatetime", ftypes.STRING, nil, nil, nil, "publicationDateTime")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.put_spread_versus_call_versus_underlying = ProtoField.new("Put Spread Versus Call Versus Underlying", "euronext.optiq.marketdatagateway.sbe.v6.70.putspreadversuscallversusunderlying", ftypes.UINT64, {[0]="No", [1]="Yes"}, base.DEC, 0x0000002000000000, "PutSpreadVersusCallVersusUnderlying")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.put_spread_versus_sell_a_call = ProtoField.new("Put Spread Versus Sell A Call", "euronext.optiq.marketdatagateway.sbe.v6.70.putspreadversussellacall", ftypes.UINT64, {[0]="No", [1]="Yes"}, base.DEC, 0x0000400000000000, "PutSpreadVersusSellACall")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.put_straddle_versus_sell_a_call_or_a_put = ProtoField.new("Put Straddle Versus Sell A Call Or A Put", "euronext.optiq.marketdatagateway.sbe.v6.70.putstraddleversussellacalloraput", ftypes.UINT64, {[0]="No", [1]="Yes"}, base.DEC, 0x0000800000000000, "PutStraddleVersusSellACallOrAPut")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.quantity = ProtoField.new("Quantity", "euronext.optiq.marketdatagateway.sbe.v6.70.quantity", ftypes.UINT64)
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.quantity_decimals = ProtoField.new("Quantity Decimals", "euronext.optiq.marketdatagateway.sbe.v6.70.quantitydecimals", ftypes.UINT8, nil, nil, nil, "quantityDecimals")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.quantity_notation = ProtoField.new("Quantity Notation", "euronext.optiq.marketdatagateway.sbe.v6.70.quantitynotation", ftypes.STRING, nil, nil, nil, "quantityNotation")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.quantity_optional = ProtoField.new("Quantity Optional", "euronext.optiq.marketdatagateway.sbe.v6.70.quantityoptional", ftypes.UINT64, nil, nil, nil, "quantity")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.quote_spread_multiplier = ProtoField.new("Quote Spread Multiplier", "euronext.optiq.marketdatagateway.sbe.v6.70.quotespreadmultiplier", ftypes.UINT8, nil, nil, nil, "quoteSpreadMultiplier")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.quote_update_type = ProtoField.new("Quote Update Type", "euronext.optiq.marketdatagateway.sbe.v6.70.quoteupdatetype", ftypes.UINT8, nil, nil, nil, "quoteUpdateType")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.quoting_period = ProtoField.new("Quoting Period", "euronext.optiq.marketdatagateway.sbe.v6.70.quotingperiod", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0200, "QuotingPeriod")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.random_uncrossing = ProtoField.new("Random Uncrossing", "euronext.optiq.marketdatagateway.sbe.v6.70.randomuncrossing", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0008, "RandomUncrossing")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.ratio_decimals = ProtoField.new("Ratio Decimals", "euronext.optiq.marketdatagateway.sbe.v6.70.ratiodecimals", ftypes.UINT8, nil, nil, nil, "ratioDecimals")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.ratio_decimals_optional = ProtoField.new("Ratio Decimals Optional", "euronext.optiq.marketdatagateway.sbe.v6.70.ratiodecimalsoptional", ftypes.UINT8, nil, nil, nil, "ratioDecimals")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.ratio_inter_contract_spread = ProtoField.new("Ratio Inter Contract Spread", "euronext.optiq.marketdatagateway.sbe.v6.70.ratiointercontractspread", ftypes.UINT64, {[0]="No", [1]="Yes"}, base.DEC, 0x0004000000000000, "RatioInterContractSpread")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.ratio_multiplier_decimals = ProtoField.new("Ratio Multiplier Decimals", "euronext.optiq.marketdatagateway.sbe.v6.70.ratiomultiplierdecimals", ftypes.UINT8, nil, nil, nil, "ratioMultiplierDecimals")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.ratio_spread_option = ProtoField.new("Ratio Spread Option", "euronext.optiq.marketdatagateway.sbe.v6.70.ratiospreadoption", ftypes.UINT64, {[0]="No", [1]="Yes"}, base.DEC, 0x0010000000000000, "RatioSpreadOption")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.rebroadcast_indicator = ProtoField.new("Rebroadcast Indicator", "euronext.optiq.marketdatagateway.sbe.v6.70.rebroadcastindicator", ftypes.UINT8, nil, nil, nil, "rebroadcastIndicator")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.reduced_tick_spread = ProtoField.new("Reduced Tick Spread", "euronext.optiq.marketdatagateway.sbe.v6.70.reducedtickspread", ftypes.UINT64, {[0]="No", [1]="Yes"}, base.DEC, 0x0000000000800000, "ReducedTickSpread")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.reference_price_origin_in_continuous = ProtoField.new("Reference Price Origin In Continuous", "euronext.optiq.marketdatagateway.sbe.v6.70.referencepriceoriginincontinuous", ftypes.UINT8, nil, nil, nil, "referencePriceOriginInContinuous")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.reference_price_origin_in_opening_call = ProtoField.new("Reference Price Origin In Opening Call", "euronext.optiq.marketdatagateway.sbe.v6.70.referencepriceorigininopeningcall", ftypes.UINT8, nil, nil, nil, "referencePriceOriginInOpeningCall")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.reference_price_origin_in_trading_interruption = ProtoField.new("Reference Price Origin In Trading Interruption", "euronext.optiq.marketdatagateway.sbe.v6.70.referencepriceoriginintradinginterruption", ftypes.UINT8, nil, nil, nil, "referencePriceOriginInTradingInterruption")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.reference_spread_table_id = ProtoField.new("Reference Spread Table Id", "euronext.optiq.marketdatagateway.sbe.v6.70.referencespreadtableid", ftypes.UINT16, nil, nil, nil, "referenceSpreadTableID")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.repo_indicator = ProtoField.new("Repo Indicator", "euronext.optiq.marketdatagateway.sbe.v6.70.repoindicator", ftypes.UINT8, nil, nil, nil, "repoIndicator")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.repo_settlement_date = ProtoField.new("Repo Settlement Date", "euronext.optiq.marketdatagateway.sbe.v6.70.reposettlementdate", ftypes.UINT16, nil, nil, nil, "repoSettlementDate")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.reserved_12_to_16 = ProtoField.new("Reserved 12 To 16", "euronext.optiq.marketdatagateway.sbe.v6.70.reserved12to16", ftypes.UINT16, nil, base.DEC, 0xF800, "5 reserved bits")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.reserved_3_to_8 = ProtoField.new("Reserved 3 To 8", "euronext.optiq.marketdatagateway.sbe.v6.70.reserved3to8", ftypes.UINT8, nil, base.DEC, 0xFC, "6 reserved bits")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.reserved_54_to_64 = ProtoField.new("Reserved 54 To 64", "euronext.optiq.marketdatagateway.sbe.v6.70.reserved54to64", ftypes.UINT64, nil, base.DEC, UInt64(0x00000000, 0xFFE00000), "11 reserved bits")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.reserved_7_to_16 = ProtoField.new("Reserved 7 To 16", "euronext.optiq.marketdatagateway.sbe.v6.70.reserved7to16", ftypes.UINT16, nil, base.DEC, 0xFFC0, "10 reserved bits")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.reserved_bits = ProtoField.new("Reserved Bits", "euronext.optiq.marketdatagateway.sbe.v6.70.reservedbits", ftypes.UINT16, nil, base.DEC, 0xFC00, "Bits Reserved for future use")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.retransmission_end_time_utc = ProtoField.new("Retransmission End Time", "euronext.optiq.marketdatagateway.sbe.v6.70.retransmissionendtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "retransmissionEndTime")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.retransmission_end_time = ProtoField.new("Retransmission End Time", "euronext.optiq.marketdatagateway.sbe.v6.70.retransmissionendtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "retransmissionEndTime")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.retransmission_start_time_utc = ProtoField.new("Retransmission Start Time", "euronext.optiq.marketdatagateway.sbe.v6.70.retransmissionstarttime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "retransmissionStartTime")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.retransmission_start_time = ProtoField.new("Retransmission Start Time", "euronext.optiq.marketdatagateway.sbe.v6.70.retransmissionstarttime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "retransmissionStartTime")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.scheduled_event = ProtoField.new("Scheduled Event", "euronext.optiq.marketdatagateway.sbe.v6.70.scheduledevent", ftypes.UINT8, nil, nil, nil, "scheduledEvent")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.scheduled_event_time_utc = ProtoField.new("Scheduled Event Time", "euronext.optiq.marketdatagateway.sbe.v6.70.scheduledeventtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "scheduledEventTime")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.scheduled_event_time = ProtoField.new("Scheduled Event Time", "euronext.optiq.marketdatagateway.sbe.v6.70.scheduledeventtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "scheduledEventTime")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.schema_id = ProtoField.new("Schema Id", "euronext.optiq.marketdatagateway.sbe.v6.70.schemaid", ftypes.UINT16, nil, nil, nil, "Identifier of the schema publishing the message")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.second_notional_currency = ProtoField.new("Second Notional Currency", "euronext.optiq.marketdatagateway.sbe.v6.70.secondnotionalcurrency", ftypes.STRING, nil, nil, nil, "secondNotionalCurrency")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.security_condition = ProtoField.new("Security Condition", "euronext.optiq.marketdatagateway.sbe.v6.70.securitycondition", ftypes.STRING, nil, nil, nil, "securityCondition")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.sedol_code = ProtoField.new("Sedol Code", "euronext.optiq.marketdatagateway.sbe.v6.70.sedolcode", ftypes.STRING, nil, nil, nil, "sEDOLCode")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.session = ProtoField.new("Session", "euronext.optiq.marketdatagateway.sbe.v6.70.session", ftypes.UINT8)
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.session_trading_day = ProtoField.new("Session Trading Day", "euronext.optiq.marketdatagateway.sbe.v6.70.sessiontradingday", ftypes.UINT16, nil, nil, nil, "sessionTradingDay")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.settlement_date = ProtoField.new("Settlement Date", "euronext.optiq.marketdatagateway.sbe.v6.70.settlementdate", ftypes.UINT16, nil, nil, nil, "settlementDate")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.settlement_delay = ProtoField.new("Settlement Delay", "euronext.optiq.marketdatagateway.sbe.v6.70.settlementdelay", ftypes.STRING, nil, nil, nil, "settlementDelay")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.settlement_method = ProtoField.new("Settlement Method", "euronext.optiq.marketdatagateway.sbe.v6.70.settlementmethod", ftypes.STRING, nil, nil, nil, "settlementMethod")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.settlement_tick_size = ProtoField.new("Settlement Tick Size", "euronext.optiq.marketdatagateway.sbe.v6.70.settlementticksize", ftypes.UINT64, nil, nil, nil, "settlementTickSize")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.share_amount_in_issue = ProtoField.new("Share Amount In Issue", "euronext.optiq.marketdatagateway.sbe.v6.70.shareamountinissue", ftypes.INT64, nil, nil, nil, "shareAmountInIssue")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.simple_inter_commodity_spread = ProtoField.new("Simple Inter Commodity Spread", "euronext.optiq.marketdatagateway.sbe.v6.70.simpleintercommodityspread", ftypes.UINT64, {[0]="No", [1]="Yes"}, base.DEC, 0x0000000000010000, "SimpleInterCommoditySpread")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.snapshot_time_utc = ProtoField.new("Snapshot Time", "euronext.optiq.marketdatagateway.sbe.v6.70.snapshottime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "snapshotTime")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.snapshot_time = ProtoField.new("Snapshot Time", "euronext.optiq.marketdatagateway.sbe.v6.70.snapshottime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "snapshotTime")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.spread = ProtoField.new("Spread", "euronext.optiq.marketdatagateway.sbe.v6.70.spread", ftypes.UINT64, {[0]="No", [1]="Yes"}, base.DEC, 0x0000000000000008)
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.start_time_vwap = ProtoField.new("Start Time Vwap", "euronext.optiq.marketdatagateway.sbe.v6.70.starttimevwap", ftypes.UINT32, nil, nil, nil, "startTimeVwap")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.stats_update_type = ProtoField.new("Stats Update Type", "euronext.optiq.marketdatagateway.sbe.v6.70.statsupdatetype", ftypes.UINT8, nil, nil, nil, "statsUpdateType")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.stats_update_value = ProtoField.new("Stats Update Value", "euronext.optiq.marketdatagateway.sbe.v6.70.statsupdatevalue", ftypes.INT64, nil, nil, nil, "statsUpdateValue")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.status_reason = ProtoField.new("Status Reason", "euronext.optiq.marketdatagateway.sbe.v6.70.statusreason", ftypes.UINT8, nil, nil, nil, "statusReason")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.stop_limit = ProtoField.new("Stop Limit", "euronext.optiq.marketdatagateway.sbe.v6.70.stoplimit", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0008, "StopLimit")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.stop_stop_loss = ProtoField.new("Stop Stop Loss", "euronext.optiq.marketdatagateway.sbe.v6.70.stopstoploss", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0004, "StopStopLoss")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.straddle = ProtoField.new("Straddle", "euronext.optiq.marketdatagateway.sbe.v6.70.straddle", ftypes.UINT64, {[0]="No", [1]="Yes"}, base.DEC, 0x0000000000040000)
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.straddle_calendar_spread = ProtoField.new("Straddle Calendar Spread", "euronext.optiq.marketdatagateway.sbe.v6.70.straddlecalendarspread", ftypes.UINT64, {[0]="No", [1]="Yes"}, base.DEC, 0x0000000000002000, "StraddleCalendarSpread")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.straddle_calendar_spread_versus_underlying = ProtoField.new("Straddle Calendar Spread Versus Underlying", "euronext.optiq.marketdatagateway.sbe.v6.70.straddlecalendarspreadversusunderlying", ftypes.UINT64, {[0]="No", [1]="Yes"}, base.DEC, 0x0000001000000000, "StraddleCalendarSpreadVersusUnderlying")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.straddle_versus_underlying = ProtoField.new("Straddle Versus Underlying", "euronext.optiq.marketdatagateway.sbe.v6.70.straddleversusunderlying", ftypes.UINT64, {[0]="No", [1]="Yes"}, base.DEC, 0x0000010000000000, "StraddleVersusUnderlying")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.strangle = ProtoField.new("Strangle", "euronext.optiq.marketdatagateway.sbe.v6.70.strangle", ftypes.UINT64, {[0]="No", [1]="Yes"}, base.DEC, 0x0000000000000400)
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.strangle_versus_underlying = ProtoField.new("Strangle Versus Underlying", "euronext.optiq.marketdatagateway.sbe.v6.70.strangleversusunderlying", ftypes.UINT64, {[0]="No", [1]="Yes"}, base.DEC, 0x0000000400000000, "StrangleVersusUnderlying")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.strategy_authorized = ProtoField.new("Strategy Authorized", "euronext.optiq.marketdatagateway.sbe.v6.70.strategyauthorized", ftypes.STRING, nil, nil, nil, "StrategyAuthorized_set bit set")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.strategy_code = ProtoField.new("Strategy Code", "euronext.optiq.marketdatagateway.sbe.v6.70.strategycode", ftypes.STRING, nil, nil, nil, "strategyCode")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.strategy_standing_data_group = ProtoField.new("Strategy Standing Data Group", "euronext.optiq.marketdatagateway.sbe.v6.70.strategystandingdatagroup", ftypes.STRING, nil, nil, nil, "StrategyStandingDatarep1")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.strategy_standing_data_groups = ProtoField.new("Strategy Standing Data Groups", "euronext.optiq.marketdatagateway.sbe.v6.70.strategystandingdatagroups", ftypes.STRING, nil, nil, nil, "StrategyStandingDatarep1 Block")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.stressed_market_conditions = ProtoField.new("Stressed Market Conditions", "euronext.optiq.marketdatagateway.sbe.v6.70.stressedmarketconditions", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0040, "StressedMarketConditions")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.strike_currency = ProtoField.new("Strike Currency", "euronext.optiq.marketdatagateway.sbe.v6.70.strikecurrency", ftypes.STRING, nil, nil, nil, "strikeCurrency")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.strike_currency_indicator = ProtoField.new("Strike Currency Indicator", "euronext.optiq.marketdatagateway.sbe.v6.70.strikecurrencyindicator", ftypes.UINT8, nil, nil, nil, "strikeCurrencyIndicator")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.strike_price = ProtoField.new("Strike Price", "euronext.optiq.marketdatagateway.sbe.v6.70.strikeprice", ftypes.INT64, nil, nil, nil, "strikePrice")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.strike_price_decimals = ProtoField.new("Strike Price Decimals", "euronext.optiq.marketdatagateway.sbe.v6.70.strikepricedecimals", ftypes.UINT8, nil, nil, nil, "strikePriceDecimals")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.strike_price_decimals_ratio = ProtoField.new("Strike Price Decimals Ratio", "euronext.optiq.marketdatagateway.sbe.v6.70.strikepricedecimalsratio", ftypes.UINT8, nil, nil, nil, "strikePriceDecimalsRatio")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.strip = ProtoField.new("Strip", "euronext.optiq.marketdatagateway.sbe.v6.70.strip", ftypes.UINT64, {[0]="No", [1]="Yes"}, base.DEC, 0x0000000000001000)
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.suspended = ProtoField.new("Suspended", "euronext.optiq.marketdatagateway.sbe.v6.70.suspended", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0010)
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.symbol_index = ProtoField.new("Symbol Index", "euronext.optiq.marketdatagateway.sbe.v6.70.symbolindex", ftypes.UINT32, nil, nil, nil, "symbolIndex")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.symbol_index_optional = ProtoField.new("Symbol Index Optional", "euronext.optiq.marketdatagateway.sbe.v6.70.symbolindexoptional", ftypes.UINT32, nil, nil, nil, "symbolIndex")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.synthetic = ProtoField.new("Synthetic", "euronext.optiq.marketdatagateway.sbe.v6.70.synthetic", ftypes.UINT64, {[0]="No", [1]="Yes"}, base.DEC, 0x0000008000000000)
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.tax_code = ProtoField.new("Tax Code", "euronext.optiq.marketdatagateway.sbe.v6.70.taxcode", ftypes.UINT8, nil, nil, nil, "taxCode")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.tax_description_attaching_to_a_dividend = ProtoField.new("Tax Description Attaching To A Dividend", "euronext.optiq.marketdatagateway.sbe.v6.70.taxdescriptionattachingtoadividend", ftypes.STRING, nil, nil, nil, "taxDescriptionAttachingToADividend")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.technical_notification_type = ProtoField.new("Technical Notification Type", "euronext.optiq.marketdatagateway.sbe.v6.70.technicalnotificationtype", ftypes.UINT8, nil, nil, nil, "technicalNotificationType")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.template_id = ProtoField.new("Template Id", "euronext.optiq.marketdatagateway.sbe.v6.70.templateid", ftypes.UINT16, nil, nil, nil, "Template ID used to encode the message")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.threshold_lis_post_trade_120mn = ProtoField.new("Threshold Lis Post Trade 120mn", "euronext.optiq.marketdatagateway.sbe.v6.70.thresholdlisposttrade120mn", ftypes.UINT64, nil, nil, nil, "thresholdLISPostTrade120mn")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.threshold_lis_post_trade_60mn = ProtoField.new("Threshold Lis Post Trade 60mn", "euronext.optiq.marketdatagateway.sbe.v6.70.thresholdlisposttrade60mn", ftypes.UINT64, nil, nil, nil, "thresholdLISPostTrade60mn")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.threshold_lis_post_trade_eod = ProtoField.new("Threshold Lis Post Trade Eod", "euronext.optiq.marketdatagateway.sbe.v6.70.thresholdlisposttradeeod", ftypes.UINT64, nil, nil, nil, "thresholdLISPostTradeEOD")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.tick_size_index_id = ProtoField.new("Tick Size Index Id", "euronext.optiq.marketdatagateway.sbe.v6.70.ticksizeindexid", ftypes.UINT16, nil, nil, nil, "tickSizeIndexID")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.timetables_group = ProtoField.new("Timetables Group", "euronext.optiq.marketdatagateway.sbe.v6.70.timetablesgroup", ftypes.STRING, nil, nil, nil, "Timetables")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.timetables_groups = ProtoField.new("Timetables Groups", "euronext.optiq.marketdatagateway.sbe.v6.70.timetablesgroups", ftypes.STRING, nil, nil, nil, "Timetables Block")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.trade_at_settlement = ProtoField.new("Trade At Settlement", "euronext.optiq.marketdatagateway.sbe.v6.70.tradeatsettlement", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0020, "TradeAtSettlement")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.trade_creation_by_market_operations = ProtoField.new("Trade Creation By Market Operations", "euronext.optiq.marketdatagateway.sbe.v6.70.tradecreationbymarketoperations", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10, "TradeCreationByMarketOperations")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.trade_qualifier = ProtoField.new("Trade Qualifier", "euronext.optiq.marketdatagateway.sbe.v6.70.tradequalifier", ftypes.STRING, nil, nil, nil, "TradeQualifier_set bit set")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.trade_reference = ProtoField.new("Trade Reference", "euronext.optiq.marketdatagateway.sbe.v6.70.tradereference", ftypes.STRING, nil, nil, nil, "tradeReference")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.trade_type = ProtoField.new("Trade Type", "euronext.optiq.marketdatagateway.sbe.v6.70.tradetype", ftypes.UINT8, nil, nil, nil, "tradeType")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.trade_unique_identifier = ProtoField.new("Trade Unique Identifier", "euronext.optiq.marketdatagateway.sbe.v6.70.tradeuniqueidentifier", ftypes.STRING, nil, nil, nil, "tradeUniqueIdentifier")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.trading_at_last = ProtoField.new("Trading At Last", "euronext.optiq.marketdatagateway.sbe.v6.70.tradingatlast", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0004, "TradingAtLast")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.trading_currency = ProtoField.new("Trading Currency", "euronext.optiq.marketdatagateway.sbe.v6.70.tradingcurrency", ftypes.STRING, nil, nil, nil, "tradingCurrency")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.trading_currency_indicator = ProtoField.new("Trading Currency Indicator", "euronext.optiq.marketdatagateway.sbe.v6.70.tradingcurrencyindicator", ftypes.UINT8, nil, nil, nil, "tradingCurrencyIndicator")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.trading_currency_optional = ProtoField.new("Trading Currency Optional", "euronext.optiq.marketdatagateway.sbe.v6.70.tradingcurrencyoptional", ftypes.STRING, nil, nil, nil, "tradingCurrency")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.trading_date_time = ProtoField.new("Trading Date Time", "euronext.optiq.marketdatagateway.sbe.v6.70.tradingdatetime", ftypes.STRING, nil, nil, nil, "tradingDateTime")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.trading_period = ProtoField.new("Trading Period", "euronext.optiq.marketdatagateway.sbe.v6.70.tradingperiod", ftypes.UINT8, nil, nil, nil, "tradingPeriod")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.trading_period_optional = ProtoField.new("Trading Period Optional", "euronext.optiq.marketdatagateway.sbe.v6.70.tradingperiodoptional", ftypes.UINT8, nil, nil, nil, "tradingPeriod")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.trading_phase = ProtoField.new("Trading Phase", "euronext.optiq.marketdatagateway.sbe.v6.70.tradingphase", ftypes.UINT8, nil, nil, nil, "tradingPhase")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.trading_policy = ProtoField.new("Trading Policy", "euronext.optiq.marketdatagateway.sbe.v6.70.tradingpolicy", ftypes.UINT8, nil, nil, nil, "tradingPolicy")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.trading_side = ProtoField.new("Trading Side", "euronext.optiq.marketdatagateway.sbe.v6.70.tradingside", ftypes.UINT8, nil, nil, nil, "tradingSide")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.trading_unit = ProtoField.new("Trading Unit", "euronext.optiq.marketdatagateway.sbe.v6.70.tradingunit", ftypes.UINT64, nil, nil, nil, "tradingUnit")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.transaction_type = ProtoField.new("Transaction Type", "euronext.optiq.marketdatagateway.sbe.v6.70.transactiontype", ftypes.UINT8, nil, nil, nil, "transactionType")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.transparency_indicator = ProtoField.new("Transparency Indicator", "euronext.optiq.marketdatagateway.sbe.v6.70.transparencyindicator", ftypes.UINT8, nil, nil, nil, "transparencyIndicator")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.two_by_one_call_or_put_ratio_spread_versus_underlying = ProtoField.new("Two By One Call Or Put Ratio Spread Versus Underlying", "euronext.optiq.marketdatagateway.sbe.v6.70.twobyonecallorputratiospreadversusunderlying", ftypes.UINT64, {[0]="No", [1]="Yes"}, base.DEC, 0x0000000080000000, "TwoByOneCallOrPutRatioSpreadVersusUnderlying")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.two_by_one_ratio_spread = ProtoField.new("Two By One Ratio Spread", "euronext.optiq.marketdatagateway.sbe.v6.70.twobyoneratiospread", ftypes.UINT64, {[0]="No", [1]="Yes"}, base.DEC, 0x0000000000000080, "TwoByOneRatioSpread")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.type_of_corporate_event = ProtoField.new("Type Of Corporate Event", "euronext.optiq.marketdatagateway.sbe.v6.70.typeofcorporateevent", ftypes.STRING, nil, nil, nil, "typeOfCorporateEvent")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.type_of_market_admission = ProtoField.new("Type Of Market Admission", "euronext.optiq.marketdatagateway.sbe.v6.70.typeofmarketadmission", ftypes.STRING, nil, nil, nil, "typeOfMarketAdmission")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.uncrossing_trade = ProtoField.new("Uncrossing Trade", "euronext.optiq.marketdatagateway.sbe.v6.70.uncrossingtrade", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "UncrossingTrade")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.underlying_derivatives_instrument_trading_code = ProtoField.new("Underlying Derivatives Instrument Trading Code", "euronext.optiq.marketdatagateway.sbe.v6.70.underlyingderivativesinstrumenttradingcode", ftypes.STRING, nil, nil, nil, "underlyingDerivativesInstrumentTradingCode")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.underlying_expiry = ProtoField.new("Underlying Expiry", "euronext.optiq.marketdatagateway.sbe.v6.70.underlyingexpiry", ftypes.UINT32, nil, nil, nil, "underlyingExpiry")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.underlying_index_name = ProtoField.new("Underlying Index Name", "euronext.optiq.marketdatagateway.sbe.v6.70.underlyingindexname", ftypes.STRING, nil, nil, nil, "underlyingIndexName")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.underlying_index_term = ProtoField.new("Underlying Index Term", "euronext.optiq.marketdatagateway.sbe.v6.70.underlyingindexterm", ftypes.STRING, nil, nil, nil, "underlyingIndexTerm")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.underlying_isin_code = ProtoField.new("Underlying Isin Code", "euronext.optiq.marketdatagateway.sbe.v6.70.underlyingisincode", ftypes.STRING, nil, nil, nil, "underlyingISINCode")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.underlying_mic = ProtoField.new("Underlying Mic", "euronext.optiq.marketdatagateway.sbe.v6.70.underlyingmic", ftypes.STRING, nil, nil, nil, "underlyingMIC")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.underlying_subtype = ProtoField.new("Underlying Subtype", "euronext.optiq.marketdatagateway.sbe.v6.70.underlyingsubtype", ftypes.UINT8, nil, nil, nil, "underlyingSubtype")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.underlying_symbol_index = ProtoField.new("Underlying Symbol Index", "euronext.optiq.marketdatagateway.sbe.v6.70.underlyingsymbolindex", ftypes.UINT32, nil, nil, nil, "underlyingSymbolIndex")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.underlying_type = ProtoField.new("Underlying Type", "euronext.optiq.marketdatagateway.sbe.v6.70.underlyingtype", ftypes.STRING, nil, nil, nil, "underlyingType")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.unused_bit_9 = ProtoField.new("Unused Bit 9", "euronext.optiq.marketdatagateway.sbe.v6.70.unusedbit9", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0100, "1 unused bit")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.update_type = ProtoField.new("Update Type", "euronext.optiq.marketdatagateway.sbe.v6.70.updatetype", ftypes.UINT8, nil, nil, nil, "updateType")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.venue = ProtoField.new("Venue", "euronext.optiq.marketdatagateway.sbe.v6.70.venue", ftypes.STRING)
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.venueof_publication = ProtoField.new("Venueof Publication", "euronext.optiq.marketdatagateway.sbe.v6.70.venueofpublication", ftypes.STRING, nil, nil, nil, "venueofPublication")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.version = ProtoField.new("Version", "euronext.optiq.marketdatagateway.sbe.v6.70.version", ftypes.UINT16, nil, nil, nil, "Schema version")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.volatility_trade = ProtoField.new("Volatility Trade", "euronext.optiq.marketdatagateway.sbe.v6.70.volatilitytrade", ftypes.UINT64, {[0]="No", [1]="Yes"}, base.DEC, 0x0000000000080000, "VolatilityTrade")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.volume = ProtoField.new("Volume", "euronext.optiq.marketdatagateway.sbe.v6.70.volume", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02)
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.wholesale_allowed = ProtoField.new("Wholesale Allowed", "euronext.optiq.marketdatagateway.sbe.v6.70.wholesaleallowed", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0020, "WholesaleAllowed")

-- Euronext Optiq MarketDataGateway Sbe 6.70 Framing
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.market_data_packet_header = ProtoField.new("Market Data Packet Header", "euronext.optiq.marketdatagateway.sbe.v6.70.marketdatapacketheader", ftypes.STRING, nil, nil, nil, "Optiq Udp Market Data Packet Header")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.message_header = ProtoField.new("Message Header", "euronext.optiq.marketdatagateway.sbe.v6.70.messageheader", ftypes.STRING, nil, nil, nil, "Optiq Sbe message header — message identifiers and length of message root")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.optiq_message = ProtoField.new("Optiq Message", "euronext.optiq.marketdatagateway.sbe.v6.70.optiqmessage", ftypes.STRING, nil, nil, nil, "Optiq Udp Message")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.packet = ProtoField.new("Packet", "euronext.optiq.marketdatagateway.sbe.v6.70.packet", ftypes.STRING, nil, nil, nil, "Optiq Udp Packet")

-- Euronext Optiq MarketDataGateway 6.70 Application Messages
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.apa_full_trade_information_message = ProtoField.new("Apa Full Trade Information Message", "euronext.optiq.marketdatagateway.sbe.v6.70.apafulltradeinformationmessage", ftypes.STRING, nil, nil, nil, "APAFullTradeInformationMessage")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.apa_quotes_message = ProtoField.new("Apa Quotes Message", "euronext.optiq.marketdatagateway.sbe.v6.70.apaquotesmessage", ftypes.STRING, nil, nil, nil, "APAQuotesMessage")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.apa_standing_data_message = ProtoField.new("Apa Standing Data Message", "euronext.optiq.marketdatagateway.sbe.v6.70.apastandingdatamessage", ftypes.STRING, nil, nil, nil, "APAStandingDataMessage")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.bf_instrument_reference_message = ProtoField.new("Bf Instrument Reference Message", "euronext.optiq.marketdatagateway.sbe.v6.70.bfinstrumentreferencemessage", ftypes.STRING, nil, nil, nil, "BFInstrumentReferenceMessage")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.bf_instrument_suspension_message = ProtoField.new("Bf Instrument Suspension Message", "euronext.optiq.marketdatagateway.sbe.v6.70.bfinstrumentsuspensionmessage", ftypes.STRING, nil, nil, nil, "BFInstrumentSuspensionMessage")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.bf_trade_message = ProtoField.new("Bf Trade Message", "euronext.optiq.marketdatagateway.sbe.v6.70.bftrademessage", ftypes.STRING, nil, nil, nil, "BFTradeMessage")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.bfnav_message = ProtoField.new("Bfnav Message", "euronext.optiq.marketdatagateway.sbe.v6.70.bfnavmessage", ftypes.STRING, nil, nil, nil, "BFNAVMessage")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.contract_standing_data_message = ProtoField.new("Contract Standing Data Message", "euronext.optiq.marketdatagateway.sbe.v6.70.contractstandingdatamessage", ftypes.STRING, nil, nil, nil, "ContractStandingDataMessage")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.end_of_day_message = ProtoField.new("End Of Day Message", "euronext.optiq.marketdatagateway.sbe.v6.70.endofdaymessage", ftypes.STRING, nil, nil, nil, "EndOfDayMessage")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.end_of_snapshot_message = ProtoField.new("End Of Snapshot Message", "euronext.optiq.marketdatagateway.sbe.v6.70.endofsnapshotmessage", ftypes.STRING, nil, nil, nil, "EndOfSnapshotMessage")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.full_trade_information_message = ProtoField.new("Full Trade Information Message", "euronext.optiq.marketdatagateway.sbe.v6.70.fulltradeinformationmessage", ftypes.STRING, nil, nil, nil, "FullTradeInformationMessage")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.health_status_message = ProtoField.new("Health Status Message", "euronext.optiq.marketdatagateway.sbe.v6.70.healthstatusmessage", ftypes.STRING, nil, nil, nil, "HealthStatusMessage")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.index_summary_message = ProtoField.new("Index Summary Message", "euronext.optiq.marketdatagateway.sbe.v6.70.indexsummarymessage", ftypes.STRING, nil, nil, nil, "IndexSummaryMessage")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.lis_package_structure_message = ProtoField.new("Lis Package Structure Message", "euronext.optiq.marketdatagateway.sbe.v6.70.lispackagestructuremessage", ftypes.STRING, nil, nil, nil, "LISPackageStructureMessage")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.long_order_update_message = ProtoField.new("Long Order Update Message", "euronext.optiq.marketdatagateway.sbe.v6.70.longorderupdatemessage", ftypes.STRING, nil, nil, nil, "LongOrderUpdateMessage")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.market_status_change_message = ProtoField.new("Market Status Change Message", "euronext.optiq.marketdatagateway.sbe.v6.70.marketstatuschangemessage", ftypes.STRING, nil, nil, nil, "MarketStatusChangeMessage")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.market_update_message = ProtoField.new("Market Update Message", "euronext.optiq.marketdatagateway.sbe.v6.70.marketupdatemessage", ftypes.STRING, nil, nil, nil, "MarketUpdateMessage")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.order_update_message = ProtoField.new("Order Update Message", "euronext.optiq.marketdatagateway.sbe.v6.70.orderupdatemessage", ftypes.STRING, nil, nil, nil, "OrderUpdateMessage")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.outright_standing_data_message = ProtoField.new("Outright Standing Data Message", "euronext.optiq.marketdatagateway.sbe.v6.70.outrightstandingdatamessage", ftypes.STRING, nil, nil, nil, "OutrightStandingDataMessage")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.price_update_message = ProtoField.new("Price Update Message", "euronext.optiq.marketdatagateway.sbe.v6.70.priceupdatemessage", ftypes.STRING, nil, nil, nil, "PriceUpdateMessage")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.real_time_index_message = ProtoField.new("Real Time Index Message", "euronext.optiq.marketdatagateway.sbe.v6.70.realtimeindexmessage", ftypes.STRING, nil, nil, nil, "RealTimeIndexMessage")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.standing_data_message = ProtoField.new("Standing Data Message", "euronext.optiq.marketdatagateway.sbe.v6.70.standingdatamessage", ftypes.STRING, nil, nil, nil, "StandingDataMessage")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.start_of_day_message = ProtoField.new("Start Of Day Message", "euronext.optiq.marketdatagateway.sbe.v6.70.startofdaymessage", ftypes.STRING, nil, nil, nil, "StartOfDayMessage")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.start_of_snapshot_message = ProtoField.new("Start Of Snapshot Message", "euronext.optiq.marketdatagateway.sbe.v6.70.startofsnapshotmessage", ftypes.STRING, nil, nil, nil, "StartOfSnapshotMessage")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.statistics_message = ProtoField.new("Statistics Message", "euronext.optiq.marketdatagateway.sbe.v6.70.statisticsmessage", ftypes.STRING, nil, nil, nil, "StatisticsMessage")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.strategy_standing_data_message = ProtoField.new("Strategy Standing Data Message", "euronext.optiq.marketdatagateway.sbe.v6.70.strategystandingdatamessage", ftypes.STRING, nil, nil, nil, "StrategyStandingDataMessage")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.technical_notification_message = ProtoField.new("Technical Notification Message", "euronext.optiq.marketdatagateway.sbe.v6.70.technicalnotificationmessage", ftypes.STRING, nil, nil, nil, "TechnicalNotificationMessage")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.timetable_message = ProtoField.new("Timetable Message", "euronext.optiq.marketdatagateway.sbe.v6.70.timetablemessage", ftypes.STRING, nil, nil, nil, "TimetableMessage")

-- Euronext Optiq MarketDataGateway Sbe 6.70 Generated Fields
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.contract_emm_properties_group_index = ProtoField.new("Contract Emm Properties Group Index", "euronext.optiq.marketdatagateway.sbe.v6.70.contractemmpropertiesgroupindex", ftypes.UINT16)
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.emm_pattern_rep_group_index = ProtoField.new("Emm Pattern Rep Group Index", "euronext.optiq.marketdatagateway.sbe.v6.70.emmpatternrepgroupindex", ftypes.UINT16)
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.interest_payment_date_rep_group_index = ProtoField.new("Interest Payment Date Rep Group Index", "euronext.optiq.marketdatagateway.sbe.v6.70.interestpaymentdaterepgroupindex", ftypes.UINT16)
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.long_order_updates_group_index = ProtoField.new("Long Order Updates Group Index", "euronext.optiq.marketdatagateway.sbe.v6.70.longorderupdatesgroupindex", ftypes.UINT16)
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.market_states_group_index = ProtoField.new("Market States Group Index", "euronext.optiq.marketdatagateway.sbe.v6.70.marketstatesgroupindex", ftypes.UINT16)
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.market_updates_group_index = ProtoField.new("Market Updates Group Index", "euronext.optiq.marketdatagateway.sbe.v6.70.marketupdatesgroupindex", ftypes.UINT16)
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.new_stats_group_index = ProtoField.new("New Stats Group Index", "euronext.optiq.marketdatagateway.sbe.v6.70.newstatsgroupindex", ftypes.UINT16)
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.not_used_group_index = ProtoField.new("Not Used Group Index", "euronext.optiq.marketdatagateway.sbe.v6.70.notusedgroupindex", ftypes.UINT16)
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.order_updates_group_index = ProtoField.new("Order Updates Group Index", "euronext.optiq.marketdatagateway.sbe.v6.70.orderupdatesgroupindex", ftypes.UINT16)
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.outright_rep_group_index = ProtoField.new("Outright Rep Group Index", "euronext.optiq.marketdatagateway.sbe.v6.70.outrightrepgroupindex", ftypes.UINT16)
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.package_components_group_index = ProtoField.new("Package Components Group Index", "euronext.optiq.marketdatagateway.sbe.v6.70.packagecomponentsgroupindex", ftypes.UINT16)
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.price_updates_group_index = ProtoField.new("Price Updates Group Index", "euronext.optiq.marketdatagateway.sbe.v6.70.priceupdatesgroupindex", ftypes.UINT16)
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.strategy_standing_data_group_index = ProtoField.new("Strategy Standing Data Group Index", "euronext.optiq.marketdatagateway.sbe.v6.70.strategystandingdatagroupindex", ftypes.UINT16)
omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.timetables_group_index = ProtoField.new("Timetables Group Index", "euronext.optiq.marketdatagateway.sbe.v6.70.timetablesgroupindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_euronext_optiq_marketdatagateway_sbe_v6_70.experts.undecoded = ProtoExpert.new("euronext.optiq.marketdatagateway.sbe.v6.70.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_euronext_optiq_marketdatagateway_sbe_v6_70.experts.trailing_bytes = ProtoExpert.new("euronext.optiq.marketdatagateway.sbe.v6.70.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_euronext_optiq_marketdatagateway_sbe_v6_70.experts.frame_too_small = ProtoExpert.new("euronext.optiq.marketdatagateway.sbe.v6.70.frametoosmall", "Frame too small to cover itself", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Euronext Optiq MarketDataGateway Sbe 6.70 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
euronext_optiq_marketdatagateway_sbe_v6_70.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Euronext Optiq MarketDataGateway Sbe 6.70 Element Dissection Options
show.application_messages = true
show.repeating_groups = true
show.headers = true
show.structs = true
show.indexes = true

-- Register Euronext Optiq MarketDataGateway Sbe 6.70 Show Options
omi_euronext_optiq_marketdatagateway_sbe_v6_70.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_euronext_optiq_marketdatagateway_sbe_v6_70.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_euronext_optiq_marketdatagateway_sbe_v6_70.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_euronext_optiq_marketdatagateway_sbe_v6_70.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_euronext_optiq_marketdatagateway_sbe_v6_70.prefs.show_application_messages then
    show.application_messages = omi_euronext_optiq_marketdatagateway_sbe_v6_70.prefs.show_application_messages
  end
  if show.headers ~= omi_euronext_optiq_marketdatagateway_sbe_v6_70.prefs.show_headers then
    show.headers = omi_euronext_optiq_marketdatagateway_sbe_v6_70.prefs.show_headers
  end
  if show.repeating_groups ~= omi_euronext_optiq_marketdatagateway_sbe_v6_70.prefs.show_repeating_groups then
    show.repeating_groups = omi_euronext_optiq_marketdatagateway_sbe_v6_70.prefs.show_repeating_groups
  end
  if show.structs ~= omi_euronext_optiq_marketdatagateway_sbe_v6_70.prefs.show_structs then
    show.structs = omi_euronext_optiq_marketdatagateway_sbe_v6_70.prefs.show_structs
  end
  if show.indexes ~= omi_euronext_optiq_marketdatagateway_sbe_v6_70.prefs.show_indexes then
    show.indexes = omi_euronext_optiq_marketdatagateway_sbe_v6_70.prefs.show_indexes
  end
  if euronext_optiq_marketdatagateway_sbe_v6_70.timestamp_format ~= omi_euronext_optiq_marketdatagateway_sbe_v6_70.prefs.timestamp_format then
    euronext_optiq_marketdatagateway_sbe_v6_70.timestamp_format = omi_euronext_optiq_marketdatagateway_sbe_v6_70.prefs.timestamp_format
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


-- LZ4 decompression
local function lz4_decompress(input, decompressed_size)
  local compressed_size = input:len()

  local compressed_position = 0
  local decompressed_position = 0

  local output = ByteArray.new()
  output:set_size(decompressed_size)

  while compressed_position < compressed_size do
    -- Read token
    local token = input:get_index(compressed_position)
    compressed_position = compressed_position + 1

    -- Literal length (high nibble)
    local literal_length = bit.rshift(token, 4)
    if literal_length == 15 then
      local extra
      repeat
        if compressed_position >= compressed_size then break end
        extra = input:get_index(compressed_position)
        compressed_position = compressed_position + 1
        literal_length = literal_length + extra
      until extra ~= 255
    end

    -- Cdecompressed_positiony literals
    for i = 0, literal_length - 1 do
      if compressed_position >= compressed_size then break end
      output:set_index(decompressed_position, input:get_index(compressed_position))
      decompressed_position = decompressed_position + 1
      compressed_position = compressed_position + 1
    end

    -- Check if we reached the end of input
    if compressed_position + 1 >= compressed_size then
      break
    end

    -- Match offset (2 bytes, little-endian)
    local match_offset = input:get_index(compressed_position) + input:get_index(compressed_position + 1) * 256
    compressed_position = compressed_position + 2

    -- Match length (low nibble + 4 minimum match)
    local match_length = bit.band(token, 0x0F) + 4
    if bit.band(token, 0x0F) == 15 then
      local extra
      repeat
        if compressed_position >= compressed_size then break end
        extra = input:get_index(compressed_position)
        compressed_position = compressed_position + 1
        match_length = match_length + extra
      until extra ~= 255
    end

    -- Cdecompressed_positiony match (byte-by-byte to handle overlapping cdecompressed_positionies)
    local match_pos = decompressed_position - match_offset
    for i = 0, match_length - 1 do
      output:set_index(decompressed_position, output:get_index(match_pos))
      decompressed_position = decompressed_position + 1
      match_pos = match_pos + 1
    end
  end

  output:set_size(decompressed_position)
  return output
end
-- Mark a sized group whose fields read past its end; raise any other failure as it was
local function undecoded(failure, parent, expert, text)
  if not string.find(tostring(failure), "Range is out of bounds", 1, true) then
    error(failure, 0)
  end

  parent:add_proto_expert_info(expert, text)
end
-----------------------------------------------------------------------
-- Euronext Optiq MarketDataGateway Sbe 6.70 Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Account Type

euronext_optiq_marketdatagateway_sbe_v6_70.account_type = {}

-- Size: Account Type
euronext_optiq_marketdatagateway_sbe_v6_70.account_type.size = 1

-- Parse: Account Type
euronext_optiq_marketdatagateway_sbe_v6_70.account_type.parse = TvbRange.uint

-- Display: Account Type
euronext_optiq_marketdatagateway_sbe_v6_70.account_type.labels = {
  [1] = "Account Type: Client (1)",
  [2] = "Account Type: House (2)",
  [4] = "Account Type: Ro (4)",
  [5] = "Account Type: Assigned Broker (5)",
  [6] = "Account Type: Liquidity Provider (6)",
  [7] = "Account Type: Related Party (7)",
  [8] = "Account Type: Structured Product Market Maker (8)",
  [14] = "Account Type: Omega Client (14)",
  [15] = "Account Type: Ceres Client (15)",
}

euronext_optiq_marketdatagateway_sbe_v6_70.account_type.display = function(value)
  return euronext_optiq_marketdatagateway_sbe_v6_70.account_type.labels[value] or "Account Type: Unknown("..value..")"
end

-- Dissect: Account Type
euronext_optiq_marketdatagateway_sbe_v6_70.account_type.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.account_type.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.account_type.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.account_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.account_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Action Type

euronext_optiq_marketdatagateway_sbe_v6_70.action_type = {}

-- Size: Action Type
euronext_optiq_marketdatagateway_sbe_v6_70.action_type.size = 1

-- Parse: Action Type
euronext_optiq_marketdatagateway_sbe_v6_70.action_type.parse = TvbRange.uint

-- Display: Action Type
euronext_optiq_marketdatagateway_sbe_v6_70.action_type.labels = {
  [1] = "Action Type: New Order (1)",
  [2] = "Action Type: Deletion Of Identified Order (2)",
  [3] = "Action Type: Deletion Of All Orders By Side (3)",
  [4] = "Action Type: Modification Of Existing Order Without Loss Of Priority (4)",
  [5] = "Action Type: Retransmission Of All Orders (5)",
  [6] = "Action Type: Modification Of Existing Order With Loss Of Priority (6)",
  [7] = "Action Type: Rfq Answer Creation (7)",
  [8] = "Action Type: Rfq Answer Deletion (8)",
}

euronext_optiq_marketdatagateway_sbe_v6_70.action_type.display = function(value)
  return euronext_optiq_marketdatagateway_sbe_v6_70.action_type.labels[value] or "Action Type: Unknown("..value..")"
end

-- Dissect: Action Type
euronext_optiq_marketdatagateway_sbe_v6_70.action_type.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.action_type.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.action_type.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.action_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.action_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Amount Decimals

euronext_optiq_marketdatagateway_sbe_v6_70.amount_decimals = {}

-- Size: Amount Decimals
euronext_optiq_marketdatagateway_sbe_v6_70.amount_decimals.size = 1

-- Parse: Amount Decimals
euronext_optiq_marketdatagateway_sbe_v6_70.amount_decimals.parse = TvbRange.uint

-- Display: Amount Decimals
euronext_optiq_marketdatagateway_sbe_v6_70.amount_decimals.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Amount Decimals: No Value"
  end

  return "Amount Decimals: "..value
end

-- Dissect: Amount Decimals
euronext_optiq_marketdatagateway_sbe_v6_70.amount_decimals.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.amount_decimals.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.amount_decimals.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.amount_decimals.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.amount_decimals, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Anonymous

euronext_optiq_marketdatagateway_sbe_v6_70.anonymous = {}

-- Size: Anonymous
euronext_optiq_marketdatagateway_sbe_v6_70.anonymous.size = 1

-- Parse: Anonymous
euronext_optiq_marketdatagateway_sbe_v6_70.anonymous.parse = TvbRange.uint

-- Display: Anonymous
euronext_optiq_marketdatagateway_sbe_v6_70.anonymous.display = function(value)
  if value == 0 then
    return "Anonymous: No (0)"
  end
  if value == 1 then
    return "Anonymous: Yes (1)"
  end
  if value == 255 then
    return "Anonymous: No Value"
  end

  return "Anonymous: Unknown("..value..")"
end

-- Dissect: Anonymous
euronext_optiq_marketdatagateway_sbe_v6_70.anonymous.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.anonymous.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.anonymous.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.anonymous.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.anonymous, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Apa Origin

euronext_optiq_marketdatagateway_sbe_v6_70.apa_origin = {}

-- Size: Apa Origin
euronext_optiq_marketdatagateway_sbe_v6_70.apa_origin.size = 4

-- Display: Apa Origin
euronext_optiq_marketdatagateway_sbe_v6_70.apa_origin.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Apa Origin: No Value"
  end

  return "Apa Origin: "..value
end

-- Dissect: Apa Origin
euronext_optiq_marketdatagateway_sbe_v6_70.apa_origin.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.apa_origin.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.apa_origin.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Apa Origin: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.apa_origin, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Offer Date Time

euronext_optiq_marketdatagateway_sbe_v6_70.bid_offer_date_time = {}

-- Size: Bid Offer Date Time
euronext_optiq_marketdatagateway_sbe_v6_70.bid_offer_date_time.size = 8

-- Parse: Bid Offer Date Time
euronext_optiq_marketdatagateway_sbe_v6_70.bid_offer_date_time.parse = TvbRange.le_uint64

-- Dissect: Bid Offer Date Time
euronext_optiq_marketdatagateway_sbe_v6_70.bid_offer_date_time.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.bid_offer_date_time.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.bid_offer_date_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.bid_offer_date_time
  if euronext_optiq_marketdatagateway_sbe_v6_70.timestamp_format == 3 then field = omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.bid_offer_date_time_utc end

  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Bid Offer Date Time: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Price

euronext_optiq_marketdatagateway_sbe_v6_70.bid_price = {}

-- Size: Bid Price
euronext_optiq_marketdatagateway_sbe_v6_70.bid_price.size = 8

-- Parse: Bid Price
euronext_optiq_marketdatagateway_sbe_v6_70.bid_price.parse = TvbRange.le_int64

-- Display: Bid Price
euronext_optiq_marketdatagateway_sbe_v6_70.bid_price.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Bid Price: No Value"
  end

  return "Bid Price: "..value
end

-- Dissect: Bid Price
euronext_optiq_marketdatagateway_sbe_v6_70.bid_price.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.bid_price.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.bid_price.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.bid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.bid_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Block Length: Length of the root of the message contained before repeating groups or
-- variable-length fields

euronext_optiq_marketdatagateway_sbe_v6_70.block_length = {}

-- Size: Block Length
euronext_optiq_marketdatagateway_sbe_v6_70.block_length.size = 2

-- Parse: Block Length
euronext_optiq_marketdatagateway_sbe_v6_70.block_length.parse = TvbRange.le_uint

-- Display: Block Length
euronext_optiq_marketdatagateway_sbe_v6_70.block_length.display = function(value)
  return "Block Length: "..value
end

-- Dissect: Block Length
euronext_optiq_marketdatagateway_sbe_v6_70.block_length.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.block_length.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.block_length.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.block_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.block_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Block Length Short: blockLength

euronext_optiq_marketdatagateway_sbe_v6_70.block_length_short = {}

-- Size: Block Length Short
euronext_optiq_marketdatagateway_sbe_v6_70.block_length_short.size = 1

-- Parse: Block Length Short
euronext_optiq_marketdatagateway_sbe_v6_70.block_length_short.parse = TvbRange.uint

-- Display: Block Length Short
euronext_optiq_marketdatagateway_sbe_v6_70.block_length_short.display = function(value)
  return "Block Length Short: "..value
end

-- Dissect: Block Length Short
euronext_optiq_marketdatagateway_sbe_v6_70.block_length_short.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.block_length_short.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.block_length_short.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.block_length_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.block_length_short, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Block Trade Code

euronext_optiq_marketdatagateway_sbe_v6_70.block_trade_code = {}

-- Size: Block Trade Code
euronext_optiq_marketdatagateway_sbe_v6_70.block_trade_code.size = 1

-- Display: Block Trade Code
euronext_optiq_marketdatagateway_sbe_v6_70.block_trade_code.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Block Trade Code: No Value"
  end

  if value == "B" then
    return "Block Trade Code: Block Trade (B)"
  end
  if value == "N" then
    return "Block Trade Code: Regular Trade Or Negotiated Deal (N)"
  end
  if value == "-" then
    return "Block Trade Code: Undefined (-)"
  end
  if value == 0 then
    return "Block Trade Code: No Value"
  end

  return "Block Trade Code: Unknown("..value..")"
end

-- Dissect: Block Trade Code
euronext_optiq_marketdatagateway_sbe_v6_70.block_trade_code.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.block_trade_code.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.block_trade_code.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Block Trade Code: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.block_trade_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Book State

euronext_optiq_marketdatagateway_sbe_v6_70.book_state = {}

-- Size: Book State
euronext_optiq_marketdatagateway_sbe_v6_70.book_state.size = 1

-- Parse: Book State
euronext_optiq_marketdatagateway_sbe_v6_70.book_state.parse = TvbRange.uint

-- Display: Book State
euronext_optiq_marketdatagateway_sbe_v6_70.book_state.display = function(value)
  if value == 1 then
    return "Book State: Inaccessible (1)"
  end
  if value == 2 then
    return "Book State: Closed (2)"
  end
  if value == 3 then
    return "Book State: Call (3)"
  end
  if value == 4 then
    return "Book State: Uncrossing (4)"
  end
  if value == 5 then
    return "Book State: Continuous (5)"
  end
  if value == 6 then
    return "Book State: Halted (6)"
  end
  if value == 7 then
    return "Book State: Continuous Uncrossing (7)"
  end
  if value == 8 then
    return "Book State: Suspended (8)"
  end
  if value == 9 then
    return "Book State: Reserved (9)"
  end
  if value == 255 then
    return "Book State: No Value"
  end

  return "Book State: Unknown("..value..")"
end

-- Dissect: Book State
euronext_optiq_marketdatagateway_sbe_v6_70.book_state.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.book_state.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.book_state.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.book_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.book_state, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cfi

euronext_optiq_marketdatagateway_sbe_v6_70.cfi = {}

-- Size: Cfi
euronext_optiq_marketdatagateway_sbe_v6_70.cfi.size = 6

-- Display: Cfi
euronext_optiq_marketdatagateway_sbe_v6_70.cfi.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Cfi: No Value"
  end

  return "Cfi: "..value
end

-- Dissect: Cfi
euronext_optiq_marketdatagateway_sbe_v6_70.cfi.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.cfi.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.cfi.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.cfi, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cfi Optional: cFI

euronext_optiq_marketdatagateway_sbe_v6_70.cfi_optional = {}

-- Size: Cfi Optional
euronext_optiq_marketdatagateway_sbe_v6_70.cfi_optional.size = 6

-- Display: Cfi Optional
euronext_optiq_marketdatagateway_sbe_v6_70.cfi_optional.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Cfi Optional: No Value"
  end

  return "Cfi Optional: "..value
end

-- Dissect: Cfi Optional
euronext_optiq_marketdatagateway_sbe_v6_70.cfi_optional.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.cfi_optional.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.cfi_optional.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Cfi Optional: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.cfi_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Change Type

euronext_optiq_marketdatagateway_sbe_v6_70.change_type = {}

-- Size: Change Type
euronext_optiq_marketdatagateway_sbe_v6_70.change_type.size = 1

-- Parse: Change Type
euronext_optiq_marketdatagateway_sbe_v6_70.change_type.parse = TvbRange.uint

-- Display: Change Type
euronext_optiq_marketdatagateway_sbe_v6_70.change_type.labels = {
  [0] = "Change Type: Status Changes (0)",
  [1] = "Change Type: Scheduled Event Notification (1)",
  [2] = "Change Type: Status Change And Scheduled Event Notification (2)",
}

euronext_optiq_marketdatagateway_sbe_v6_70.change_type.display = function(value)
  return euronext_optiq_marketdatagateway_sbe_v6_70.change_type.labels[value] or "Change Type: Unknown("..value..")"
end

-- Dissect: Change Type
euronext_optiq_marketdatagateway_sbe_v6_70.change_type.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.change_type.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.change_type.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.change_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.change_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Channel Id: Identifies the channel

euronext_optiq_marketdatagateway_sbe_v6_70.channel_id = {}

-- Size: Channel Id
euronext_optiq_marketdatagateway_sbe_v6_70.channel_id.size = 2

-- Parse: Channel Id
euronext_optiq_marketdatagateway_sbe_v6_70.channel_id.parse = TvbRange.le_uint

-- Display: Channel Id
euronext_optiq_marketdatagateway_sbe_v6_70.channel_id.display = function(value)
  return "Channel Id: "..value
end

-- Dissect: Channel Id
euronext_optiq_marketdatagateway_sbe_v6_70.channel_id.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.channel_id.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.channel_id.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.channel_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.channel_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Closing Price

euronext_optiq_marketdatagateway_sbe_v6_70.closing_price = {}

-- Size: Closing Price
euronext_optiq_marketdatagateway_sbe_v6_70.closing_price.size = 8

-- Parse: Closing Price
euronext_optiq_marketdatagateway_sbe_v6_70.closing_price.parse = TvbRange.le_int64

-- Display: Closing Price
euronext_optiq_marketdatagateway_sbe_v6_70.closing_price.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Closing Price: No Value"
  end

  return "Closing Price: "..value
end

-- Dissect: Closing Price
euronext_optiq_marketdatagateway_sbe_v6_70.closing_price.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.closing_price.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.closing_price.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.closing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.closing_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Closing Reference Level

euronext_optiq_marketdatagateway_sbe_v6_70.closing_reference_level = {}

-- Size: Closing Reference Level
euronext_optiq_marketdatagateway_sbe_v6_70.closing_reference_level.size = 8

-- Parse: Closing Reference Level
euronext_optiq_marketdatagateway_sbe_v6_70.closing_reference_level.parse = TvbRange.le_int64

-- Display: Closing Reference Level
euronext_optiq_marketdatagateway_sbe_v6_70.closing_reference_level.display = function(value)
  return "Closing Reference Level: "..value
end

-- Dissect: Closing Reference Level
euronext_optiq_marketdatagateway_sbe_v6_70.closing_reference_level.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.closing_reference_level.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.closing_reference_level.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.closing_reference_level.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.closing_reference_level, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Closing Reference Time

euronext_optiq_marketdatagateway_sbe_v6_70.closing_reference_time = {}

-- Size: Closing Reference Time
euronext_optiq_marketdatagateway_sbe_v6_70.closing_reference_time.size = 8

-- Parse: Closing Reference Time
euronext_optiq_marketdatagateway_sbe_v6_70.closing_reference_time.parse = TvbRange.le_uint64

-- Dissect: Closing Reference Time
euronext_optiq_marketdatagateway_sbe_v6_70.closing_reference_time.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.closing_reference_time.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.closing_reference_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.closing_reference_time
  if euronext_optiq_marketdatagateway_sbe_v6_70.timestamp_format == 3 then field = omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.closing_reference_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Collar Expansion Factor

euronext_optiq_marketdatagateway_sbe_v6_70.collar_expansion_factor = {}

-- Size: Collar Expansion Factor
euronext_optiq_marketdatagateway_sbe_v6_70.collar_expansion_factor.size = 1

-- Parse: Collar Expansion Factor
euronext_optiq_marketdatagateway_sbe_v6_70.collar_expansion_factor.parse = TvbRange.uint

-- Display: Collar Expansion Factor
euronext_optiq_marketdatagateway_sbe_v6_70.collar_expansion_factor.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Collar Expansion Factor: No Value"
  end

  return "Collar Expansion Factor: "..value
end

-- Dissect: Collar Expansion Factor
euronext_optiq_marketdatagateway_sbe_v6_70.collar_expansion_factor.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.collar_expansion_factor.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.collar_expansion_factor.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.collar_expansion_factor.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.collar_expansion_factor, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Collar Max Unhalt Nb

euronext_optiq_marketdatagateway_sbe_v6_70.collar_max_unhalt_nb = {}

-- Size: Collar Max Unhalt Nb
euronext_optiq_marketdatagateway_sbe_v6_70.collar_max_unhalt_nb.size = 1

-- Parse: Collar Max Unhalt Nb
euronext_optiq_marketdatagateway_sbe_v6_70.collar_max_unhalt_nb.parse = TvbRange.uint

-- Display: Collar Max Unhalt Nb
euronext_optiq_marketdatagateway_sbe_v6_70.collar_max_unhalt_nb.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Collar Max Unhalt Nb: No Value"
  end

  return "Collar Max Unhalt Nb: "..value
end

-- Dissect: Collar Max Unhalt Nb
euronext_optiq_marketdatagateway_sbe_v6_70.collar_max_unhalt_nb.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.collar_max_unhalt_nb.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.collar_max_unhalt_nb.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.collar_max_unhalt_nb.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.collar_max_unhalt_nb, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Collar Unhalt Delay

euronext_optiq_marketdatagateway_sbe_v6_70.collar_unhalt_delay = {}

-- Size: Collar Unhalt Delay
euronext_optiq_marketdatagateway_sbe_v6_70.collar_unhalt_delay.size = 4

-- Parse: Collar Unhalt Delay
euronext_optiq_marketdatagateway_sbe_v6_70.collar_unhalt_delay.parse = TvbRange.le_uint

-- Display: Collar Unhalt Delay
euronext_optiq_marketdatagateway_sbe_v6_70.collar_unhalt_delay.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Collar Unhalt Delay: No Value"
  end

  return "Collar Unhalt Delay: "..value
end

-- Dissect: Collar Unhalt Delay
euronext_optiq_marketdatagateway_sbe_v6_70.collar_unhalt_delay.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.collar_unhalt_delay.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.collar_unhalt_delay.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.collar_unhalt_delay.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.collar_unhalt_delay, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Confirmed Reference Level

euronext_optiq_marketdatagateway_sbe_v6_70.confirmed_reference_level = {}

-- Size: Confirmed Reference Level
euronext_optiq_marketdatagateway_sbe_v6_70.confirmed_reference_level.size = 8

-- Parse: Confirmed Reference Level
euronext_optiq_marketdatagateway_sbe_v6_70.confirmed_reference_level.parse = TvbRange.le_int64

-- Display: Confirmed Reference Level
euronext_optiq_marketdatagateway_sbe_v6_70.confirmed_reference_level.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Confirmed Reference Level: No Value"
  end

  return "Confirmed Reference Level: "..value
end

-- Dissect: Confirmed Reference Level
euronext_optiq_marketdatagateway_sbe_v6_70.confirmed_reference_level.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.confirmed_reference_level.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.confirmed_reference_level.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.confirmed_reference_level.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.confirmed_reference_level, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Confirmed Reference Time

euronext_optiq_marketdatagateway_sbe_v6_70.confirmed_reference_time = {}

-- Size: Confirmed Reference Time
euronext_optiq_marketdatagateway_sbe_v6_70.confirmed_reference_time.size = 8

-- Parse: Confirmed Reference Time
euronext_optiq_marketdatagateway_sbe_v6_70.confirmed_reference_time.parse = TvbRange.le_uint64

-- Dissect: Confirmed Reference Time
euronext_optiq_marketdatagateway_sbe_v6_70.confirmed_reference_time.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.confirmed_reference_time.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.confirmed_reference_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.confirmed_reference_time
  if euronext_optiq_marketdatagateway_sbe_v6_70.timestamp_format == 3 then field = omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.confirmed_reference_time_utc end

  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Confirmed Reference Time: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Contract Event Date

euronext_optiq_marketdatagateway_sbe_v6_70.contract_event_date = {}

-- Size: Contract Event Date
euronext_optiq_marketdatagateway_sbe_v6_70.contract_event_date.size = 2

-- Parse: Contract Event Date
euronext_optiq_marketdatagateway_sbe_v6_70.contract_event_date.parse = TvbRange.le_uint

-- Display: Contract Event Date
euronext_optiq_marketdatagateway_sbe_v6_70.contract_event_date.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Contract Event Date: No Value"
  end

  return string.format("Contract Event Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Contract Event Date
euronext_optiq_marketdatagateway_sbe_v6_70.contract_event_date.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.contract_event_date.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.contract_event_date.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.contract_event_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.contract_event_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Contract Name

euronext_optiq_marketdatagateway_sbe_v6_70.contract_name = {}

-- Size: Contract Name
euronext_optiq_marketdatagateway_sbe_v6_70.contract_name.size = 60

-- Display: Contract Name
euronext_optiq_marketdatagateway_sbe_v6_70.contract_name.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Contract Name: No Value"
  end

  return "Contract Name: "..value
end

-- Dissect: Contract Name
euronext_optiq_marketdatagateway_sbe_v6_70.contract_name.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.contract_name.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.contract_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.contract_name, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Contract Symbol Index

euronext_optiq_marketdatagateway_sbe_v6_70.contract_symbol_index = {}

-- Size: Contract Symbol Index
euronext_optiq_marketdatagateway_sbe_v6_70.contract_symbol_index.size = 4

-- Parse: Contract Symbol Index
euronext_optiq_marketdatagateway_sbe_v6_70.contract_symbol_index.parse = TvbRange.le_uint

-- Display: Contract Symbol Index
euronext_optiq_marketdatagateway_sbe_v6_70.contract_symbol_index.display = function(value)
  return "Contract Symbol Index: "..value
end

-- Dissect: Contract Symbol Index
euronext_optiq_marketdatagateway_sbe_v6_70.contract_symbol_index.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.contract_symbol_index.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.contract_symbol_index.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.contract_symbol_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.contract_symbol_index, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Contract Trading Type

euronext_optiq_marketdatagateway_sbe_v6_70.contract_trading_type = {}

-- Size: Contract Trading Type
euronext_optiq_marketdatagateway_sbe_v6_70.contract_trading_type.size = 1

-- Parse: Contract Trading Type
euronext_optiq_marketdatagateway_sbe_v6_70.contract_trading_type.parse = TvbRange.uint

-- Display: Contract Trading Type
euronext_optiq_marketdatagateway_sbe_v6_70.contract_trading_type.labels = {
  [0] = "Contract Trading Type: Not Applicable (0)",
  [1] = "Contract Trading Type: Traded As An Outright (1)",
  [2] = "Contract Trading Type: Not Traded But Listed In Contract Data Traders May Subscribe To (2)",
  [3] = "Contract Trading Type: Traded As A Simple Intercommodity Spread (3)",
  [4] = "Contract Trading Type: Traded As An Intercommodity Spread (4)",
}

euronext_optiq_marketdatagateway_sbe_v6_70.contract_trading_type.display = function(value)
  return euronext_optiq_marketdatagateway_sbe_v6_70.contract_trading_type.labels[value] or "Contract Trading Type: Unknown("..value..")"
end

-- Dissect: Contract Trading Type
euronext_optiq_marketdatagateway_sbe_v6_70.contract_trading_type.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.contract_trading_type.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.contract_trading_type.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.contract_trading_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.contract_trading_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Contract Type

euronext_optiq_marketdatagateway_sbe_v6_70.contract_type = {}

-- Size: Contract Type
euronext_optiq_marketdatagateway_sbe_v6_70.contract_type.size = 1

-- Display: Contract Type
euronext_optiq_marketdatagateway_sbe_v6_70.contract_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Contract Type: No Value"
  end

  if value == "F" then
    return "Contract Type: Future (F)"
  end
  if value == "O" then
    return "Contract Type: Option (O)"
  end
  if value == "U" then
    return "Contract Type: Underlying (U)"
  end
  if value == 0 then
    return "Contract Type: No Value"
  end

  return "Contract Type: Unknown("..value..")"
end

-- Dissect: Contract Type
euronext_optiq_marketdatagateway_sbe_v6_70.contract_type.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.contract_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.contract_type.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Contract Type: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.contract_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Country Of Exchange

euronext_optiq_marketdatagateway_sbe_v6_70.country_of_exchange = {}

-- Size: Country Of Exchange
euronext_optiq_marketdatagateway_sbe_v6_70.country_of_exchange.size = 3

-- Display: Country Of Exchange
euronext_optiq_marketdatagateway_sbe_v6_70.country_of_exchange.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Country Of Exchange: No Value"
  end

  return "Country Of Exchange: "..value
end

-- Dissect: Country Of Exchange
euronext_optiq_marketdatagateway_sbe_v6_70.country_of_exchange.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.country_of_exchange.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.country_of_exchange.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.country_of_exchange, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Country Of Exchange Optional: countryOfExchange

euronext_optiq_marketdatagateway_sbe_v6_70.country_of_exchange_optional = {}

-- Size: Country Of Exchange Optional
euronext_optiq_marketdatagateway_sbe_v6_70.country_of_exchange_optional.size = 3

-- Display: Country Of Exchange Optional
euronext_optiq_marketdatagateway_sbe_v6_70.country_of_exchange_optional.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Country Of Exchange Optional: No Value"
  end

  return "Country Of Exchange Optional: "..value
end

-- Dissect: Country Of Exchange Optional
euronext_optiq_marketdatagateway_sbe_v6_70.country_of_exchange_optional.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.country_of_exchange_optional.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.country_of_exchange_optional.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Country Of Exchange Optional: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.country_of_exchange_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Coupon

euronext_optiq_marketdatagateway_sbe_v6_70.coupon = {}

-- Size: Coupon
euronext_optiq_marketdatagateway_sbe_v6_70.coupon.size = 8

-- Parse: Coupon
euronext_optiq_marketdatagateway_sbe_v6_70.coupon.parse = TvbRange.le_int64

-- Display: Coupon
euronext_optiq_marketdatagateway_sbe_v6_70.coupon.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Coupon: No Value"
  end

  return "Coupon: "..value
end

-- Dissect: Coupon
euronext_optiq_marketdatagateway_sbe_v6_70.coupon.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.coupon.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.coupon.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.coupon.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.coupon, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Currency

euronext_optiq_marketdatagateway_sbe_v6_70.currency = {}

-- Size: Currency
euronext_optiq_marketdatagateway_sbe_v6_70.currency.size = 3

-- Display: Currency
euronext_optiq_marketdatagateway_sbe_v6_70.currency.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Currency: No Value"
  end

  return "Currency: "..value
end

-- Dissect: Currency
euronext_optiq_marketdatagateway_sbe_v6_70.currency.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.currency.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.currency, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Currency Coefficient

euronext_optiq_marketdatagateway_sbe_v6_70.currency_coefficient = {}

-- Size: Currency Coefficient
euronext_optiq_marketdatagateway_sbe_v6_70.currency_coefficient.size = 4

-- Parse: Currency Coefficient
euronext_optiq_marketdatagateway_sbe_v6_70.currency_coefficient.parse = TvbRange.le_uint

-- Display: Currency Coefficient
euronext_optiq_marketdatagateway_sbe_v6_70.currency_coefficient.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Currency Coefficient: No Value"
  end

  return "Currency Coefficient: "..value
end

-- Dissect: Currency Coefficient
euronext_optiq_marketdatagateway_sbe_v6_70.currency_coefficient.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.currency_coefficient.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.currency_coefficient.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.currency_coefficient.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.currency_coefficient, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Currency Optional: currency

euronext_optiq_marketdatagateway_sbe_v6_70.currency_optional = {}

-- Size: Currency Optional
euronext_optiq_marketdatagateway_sbe_v6_70.currency_optional.size = 3

-- Display: Currency Optional
euronext_optiq_marketdatagateway_sbe_v6_70.currency_optional.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Currency Optional: No Value"
  end

  return "Currency Optional: "..value
end

-- Dissect: Currency Optional
euronext_optiq_marketdatagateway_sbe_v6_70.currency_optional.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.currency_optional.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.currency_optional.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Currency Optional: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.currency_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Dark Eligibility

euronext_optiq_marketdatagateway_sbe_v6_70.dark_eligibility = {}

-- Size: Dark Eligibility
euronext_optiq_marketdatagateway_sbe_v6_70.dark_eligibility.size = 1

-- Parse: Dark Eligibility
euronext_optiq_marketdatagateway_sbe_v6_70.dark_eligibility.parse = TvbRange.uint

-- Display: Dark Eligibility
euronext_optiq_marketdatagateway_sbe_v6_70.dark_eligibility.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Dark Eligibility: No Value"
  end

  return "Dark Eligibility: "..value
end

-- Dissect: Dark Eligibility
euronext_optiq_marketdatagateway_sbe_v6_70.dark_eligibility.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.dark_eligibility.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.dark_eligibility.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.dark_eligibility.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.dark_eligibility, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Dark Lis Threshold

euronext_optiq_marketdatagateway_sbe_v6_70.dark_lis_threshold = {}

-- Size: Dark Lis Threshold
euronext_optiq_marketdatagateway_sbe_v6_70.dark_lis_threshold.size = 8

-- Parse: Dark Lis Threshold
euronext_optiq_marketdatagateway_sbe_v6_70.dark_lis_threshold.parse = TvbRange.le_uint64

-- Display: Dark Lis Threshold
euronext_optiq_marketdatagateway_sbe_v6_70.dark_lis_threshold.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Dark Lis Threshold: No Value"
  end

  return "Dark Lis Threshold: "..value
end

-- Dissect: Dark Lis Threshold
euronext_optiq_marketdatagateway_sbe_v6_70.dark_lis_threshold.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.dark_lis_threshold.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.dark_lis_threshold.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.dark_lis_threshold.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.dark_lis_threshold, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Dark Min Quantity

euronext_optiq_marketdatagateway_sbe_v6_70.dark_min_quantity = {}

-- Size: Dark Min Quantity
euronext_optiq_marketdatagateway_sbe_v6_70.dark_min_quantity.size = 4

-- Parse: Dark Min Quantity
euronext_optiq_marketdatagateway_sbe_v6_70.dark_min_quantity.parse = TvbRange.le_uint

-- Display: Dark Min Quantity
euronext_optiq_marketdatagateway_sbe_v6_70.dark_min_quantity.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Dark Min Quantity: No Value"
  end

  return "Dark Min Quantity: "..value
end

-- Dissect: Dark Min Quantity
euronext_optiq_marketdatagateway_sbe_v6_70.dark_min_quantity.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.dark_min_quantity.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.dark_min_quantity.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.dark_min_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.dark_min_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Date Of Initial Listing

euronext_optiq_marketdatagateway_sbe_v6_70.date_of_initial_listing = {}

-- Size: Date Of Initial Listing
euronext_optiq_marketdatagateway_sbe_v6_70.date_of_initial_listing.size = 2

-- Parse: Date Of Initial Listing
euronext_optiq_marketdatagateway_sbe_v6_70.date_of_initial_listing.parse = TvbRange.le_uint

-- Display: Date Of Initial Listing
euronext_optiq_marketdatagateway_sbe_v6_70.date_of_initial_listing.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Date Of Initial Listing: No Value"
  end

  return string.format("Date Of Initial Listing: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Date Of Initial Listing
euronext_optiq_marketdatagateway_sbe_v6_70.date_of_initial_listing.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.date_of_initial_listing.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.date_of_initial_listing.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.date_of_initial_listing.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.date_of_initial_listing, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Date Of Last Trade

euronext_optiq_marketdatagateway_sbe_v6_70.date_of_last_trade = {}

-- Size: Date Of Last Trade
euronext_optiq_marketdatagateway_sbe_v6_70.date_of_last_trade.size = 2

-- Parse: Date Of Last Trade
euronext_optiq_marketdatagateway_sbe_v6_70.date_of_last_trade.parse = TvbRange.le_uint

-- Display: Date Of Last Trade
euronext_optiq_marketdatagateway_sbe_v6_70.date_of_last_trade.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Date Of Last Trade: No Value"
  end

  return string.format("Date Of Last Trade: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Date Of Last Trade
euronext_optiq_marketdatagateway_sbe_v6_70.date_of_last_trade.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.date_of_last_trade.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.date_of_last_trade.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.date_of_last_trade.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.date_of_last_trade, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Days To Expiry

euronext_optiq_marketdatagateway_sbe_v6_70.days_to_expiry = {}

-- Size: Days To Expiry
euronext_optiq_marketdatagateway_sbe_v6_70.days_to_expiry.size = 2

-- Parse: Days To Expiry
euronext_optiq_marketdatagateway_sbe_v6_70.days_to_expiry.parse = TvbRange.le_uint

-- Display: Days To Expiry
euronext_optiq_marketdatagateway_sbe_v6_70.days_to_expiry.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Days To Expiry: No Value"
  end

  return "Days To Expiry: "..value
end

-- Dissect: Days To Expiry
euronext_optiq_marketdatagateway_sbe_v6_70.days_to_expiry.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.days_to_expiry.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.days_to_expiry.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.days_to_expiry.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.days_to_expiry, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Depositary List

euronext_optiq_marketdatagateway_sbe_v6_70.depositary_list = {}

-- Size: Depositary List
euronext_optiq_marketdatagateway_sbe_v6_70.depositary_list.size = 20

-- Display: Depositary List
euronext_optiq_marketdatagateway_sbe_v6_70.depositary_list.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Depositary List: No Value"
  end

  return "Depositary List: "..value
end

-- Dissect: Depositary List
euronext_optiq_marketdatagateway_sbe_v6_70.depositary_list.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.depositary_list.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.depositary_list.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Depositary List: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.depositary_list, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Derivatives Instrument Trading Code

euronext_optiq_marketdatagateway_sbe_v6_70.derivatives_instrument_trading_code = {}

-- Size: Derivatives Instrument Trading Code
euronext_optiq_marketdatagateway_sbe_v6_70.derivatives_instrument_trading_code.size = 18

-- Display: Derivatives Instrument Trading Code
euronext_optiq_marketdatagateway_sbe_v6_70.derivatives_instrument_trading_code.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Derivatives Instrument Trading Code: No Value"
  end

  return "Derivatives Instrument Trading Code: "..value
end

-- Dissect: Derivatives Instrument Trading Code
euronext_optiq_marketdatagateway_sbe_v6_70.derivatives_instrument_trading_code.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.derivatives_instrument_trading_code.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.derivatives_instrument_trading_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.derivatives_instrument_trading_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Derivatives Instrument Trading Code Optional: derivativesInstrumentTradingCode

euronext_optiq_marketdatagateway_sbe_v6_70.derivatives_instrument_trading_code_optional = {}

-- Size: Derivatives Instrument Trading Code Optional
euronext_optiq_marketdatagateway_sbe_v6_70.derivatives_instrument_trading_code_optional.size = 18

-- Display: Derivatives Instrument Trading Code Optional
euronext_optiq_marketdatagateway_sbe_v6_70.derivatives_instrument_trading_code_optional.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Derivatives Instrument Trading Code Optional: No Value"
  end

  return "Derivatives Instrument Trading Code Optional: "..value
end

-- Dissect: Derivatives Instrument Trading Code Optional
euronext_optiq_marketdatagateway_sbe_v6_70.derivatives_instrument_trading_code_optional.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.derivatives_instrument_trading_code_optional.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.derivatives_instrument_trading_code_optional.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Derivatives Instrument Trading Code Optional: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.derivatives_instrument_trading_code_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Derivatives Instrument Type

euronext_optiq_marketdatagateway_sbe_v6_70.derivatives_instrument_type = {}

-- Size: Derivatives Instrument Type
euronext_optiq_marketdatagateway_sbe_v6_70.derivatives_instrument_type.size = 1

-- Parse: Derivatives Instrument Type
euronext_optiq_marketdatagateway_sbe_v6_70.derivatives_instrument_type.parse = TvbRange.uint

-- Display: Derivatives Instrument Type
euronext_optiq_marketdatagateway_sbe_v6_70.derivatives_instrument_type.display = function(value)
  if value == 0 then
    return "Derivatives Instrument Type: Call Option (0)"
  end
  if value == 1 then
    return "Derivatives Instrument Type: Put Option (1)"
  end
  if value == 2 then
    return "Derivatives Instrument Type: Strategy (2)"
  end
  if value == 3 then
    return "Derivatives Instrument Type: Individual Future (3)"
  end
  if value == 4 then
    return "Derivatives Instrument Type: Underlying (4)"
  end
  if value == 255 then
    return "Derivatives Instrument Type: No Value"
  end

  return "Derivatives Instrument Type: Unknown("..value..")"
end

-- Dissect: Derivatives Instrument Type
euronext_optiq_marketdatagateway_sbe_v6_70.derivatives_instrument_type.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.derivatives_instrument_type.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.derivatives_instrument_type.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.derivatives_instrument_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.derivatives_instrument_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Derivatives Market Model

euronext_optiq_marketdatagateway_sbe_v6_70.derivatives_market_model = {}

-- Size: Derivatives Market Model
euronext_optiq_marketdatagateway_sbe_v6_70.derivatives_market_model.size = 1

-- Parse: Derivatives Market Model
euronext_optiq_marketdatagateway_sbe_v6_70.derivatives_market_model.parse = TvbRange.uint

-- Display: Derivatives Market Model
euronext_optiq_marketdatagateway_sbe_v6_70.derivatives_market_model.display = function(value)
  if value == 0 then
    return "Derivatives Market Model: No Synthetic Quote (0)"
  end
  if value == 1 then
    return "Derivatives Market Model: Spontaneous Implied Matching (1)"
  end
  if value == 2 then
    return "Derivatives Market Model: Event Driven Implied Matching (2)"
  end
  if value == 255 then
    return "Derivatives Market Model: No Value"
  end

  return "Derivatives Market Model: Unknown("..value..")"
end

-- Dissect: Derivatives Market Model
euronext_optiq_marketdatagateway_sbe_v6_70.derivatives_market_model.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.derivatives_market_model.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.derivatives_market_model.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.derivatives_market_model.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.derivatives_market_model, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Dividend Currency

euronext_optiq_marketdatagateway_sbe_v6_70.dividend_currency = {}

-- Size: Dividend Currency
euronext_optiq_marketdatagateway_sbe_v6_70.dividend_currency.size = 3

-- Display: Dividend Currency
euronext_optiq_marketdatagateway_sbe_v6_70.dividend_currency.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Dividend Currency: No Value"
  end

  return "Dividend Currency: "..value
end

-- Dissect: Dividend Currency
euronext_optiq_marketdatagateway_sbe_v6_70.dividend_currency.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.dividend_currency.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.dividend_currency.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Dividend Currency: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.dividend_currency, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Dividend Payment Date

euronext_optiq_marketdatagateway_sbe_v6_70.dividend_payment_date = {}

-- Size: Dividend Payment Date
euronext_optiq_marketdatagateway_sbe_v6_70.dividend_payment_date.size = 2

-- Parse: Dividend Payment Date
euronext_optiq_marketdatagateway_sbe_v6_70.dividend_payment_date.parse = TvbRange.le_uint

-- Display: Dividend Payment Date
euronext_optiq_marketdatagateway_sbe_v6_70.dividend_payment_date.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Dividend Payment Date: No Value"
  end

  return string.format("Dividend Payment Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Dividend Payment Date
euronext_optiq_marketdatagateway_sbe_v6_70.dividend_payment_date.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.dividend_payment_date.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.dividend_payment_date.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.dividend_payment_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.dividend_payment_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Dividend Rate

euronext_optiq_marketdatagateway_sbe_v6_70.dividend_rate = {}

-- Size: Dividend Rate
euronext_optiq_marketdatagateway_sbe_v6_70.dividend_rate.size = 8

-- Parse: Dividend Rate
euronext_optiq_marketdatagateway_sbe_v6_70.dividend_rate.parse = TvbRange.le_uint64

-- Display: Dividend Rate
euronext_optiq_marketdatagateway_sbe_v6_70.dividend_rate.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Dividend Rate: No Value"
  end

  return "Dividend Rate: "..value
end

-- Dissect: Dividend Rate
euronext_optiq_marketdatagateway_sbe_v6_70.dividend_rate.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.dividend_rate.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.dividend_rate.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.dividend_rate.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.dividend_rate, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Dividend Record Date

euronext_optiq_marketdatagateway_sbe_v6_70.dividend_record_date = {}

-- Size: Dividend Record Date
euronext_optiq_marketdatagateway_sbe_v6_70.dividend_record_date.size = 2

-- Parse: Dividend Record Date
euronext_optiq_marketdatagateway_sbe_v6_70.dividend_record_date.parse = TvbRange.le_uint

-- Display: Dividend Record Date
euronext_optiq_marketdatagateway_sbe_v6_70.dividend_record_date.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Dividend Record Date: No Value"
  end

  return string.format("Dividend Record Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Dividend Record Date
euronext_optiq_marketdatagateway_sbe_v6_70.dividend_record_date.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.dividend_record_date.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.dividend_record_date.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.dividend_record_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.dividend_record_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Dynamic Collar Logic

euronext_optiq_marketdatagateway_sbe_v6_70.dynamic_collar_logic = {}

-- Size: Dynamic Collar Logic
euronext_optiq_marketdatagateway_sbe_v6_70.dynamic_collar_logic.size = 1

-- Parse: Dynamic Collar Logic
euronext_optiq_marketdatagateway_sbe_v6_70.dynamic_collar_logic.parse = TvbRange.uint

-- Display: Dynamic Collar Logic
euronext_optiq_marketdatagateway_sbe_v6_70.dynamic_collar_logic.display = function(value)
  if value == 0 then
    return "Dynamic Collar Logic: Not Active (0)"
  end
  if value == 2 then
    return "Dynamic Collar Logic: No Halt With Reject (2)"
  end
  if value == 3 then
    return "Dynamic Collar Logic: Halt With Acceptation (3)"
  end
  if value == 255 then
    return "Dynamic Collar Logic: No Value"
  end

  return "Dynamic Collar Logic: Unknown("..value..")"
end

-- Dissect: Dynamic Collar Logic
euronext_optiq_marketdatagateway_sbe_v6_70.dynamic_collar_logic.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.dynamic_collar_logic.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.dynamic_collar_logic.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.dynamic_collar_logic.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.dynamic_collar_logic, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Edsp Tick Size

euronext_optiq_marketdatagateway_sbe_v6_70.edsp_tick_size = {}

-- Size: Edsp Tick Size
euronext_optiq_marketdatagateway_sbe_v6_70.edsp_tick_size.size = 8

-- Parse: Edsp Tick Size
euronext_optiq_marketdatagateway_sbe_v6_70.edsp_tick_size.parse = TvbRange.le_uint64

-- Display: Edsp Tick Size
euronext_optiq_marketdatagateway_sbe_v6_70.edsp_tick_size.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Edsp Tick Size: No Value"
  end

  return "Edsp Tick Size: "..value
end

-- Dissect: Edsp Tick Size
euronext_optiq_marketdatagateway_sbe_v6_70.edsp_tick_size.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.edsp_tick_size.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.edsp_tick_size.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.edsp_tick_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.edsp_tick_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Effective Date Indicator

euronext_optiq_marketdatagateway_sbe_v6_70.effective_date_indicator = {}

-- Size: Effective Date Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.effective_date_indicator.size = 1

-- Parse: Effective Date Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.effective_date_indicator.parse = TvbRange.uint

-- Display: Effective Date Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.effective_date_indicator.display = function(value)
  if value == 0 then
    return "Effective Date Indicator: Seller Declaration Is Received On The Cur Trading Session Day (0)"
  end
  if value == 1 then
    return "Effective Date Indicator: Seller Declaration Received Before The Cur Trading Session Day (1)"
  end
  if value == 255 then
    return "Effective Date Indicator: No Value"
  end

  return "Effective Date Indicator: Unknown("..value..")"
end

-- Dissect: Effective Date Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.effective_date_indicator.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.effective_date_indicator.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.effective_date_indicator.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.effective_date_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.effective_date_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Efficient Mmt Agency Cross Trade Indicator

euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_agency_cross_trade_indicator = {}

-- Size: Efficient Mmt Agency Cross Trade Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_agency_cross_trade_indicator.size = 1

-- Display: Efficient Mmt Agency Cross Trade Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_agency_cross_trade_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Efficient Mmt Agency Cross Trade Indicator: No Value"
  end

  if value == "X" then
    return "Efficient Mmt Agency Cross Trade Indicator: Actx (X)"
  end
  if value == "-" then
    return "Efficient Mmt Agency Cross Trade Indicator: No Agency Cross Trade (-)"
  end
  if value == 0 then
    return "Efficient Mmt Agency Cross Trade Indicator: No Value"
  end

  return "Efficient Mmt Agency Cross Trade Indicator: Unknown("..value..")"
end

-- Dissect: Efficient Mmt Agency Cross Trade Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_agency_cross_trade_indicator.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_agency_cross_trade_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_agency_cross_trade_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Efficient Mmt Agency Cross Trade Indicator: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.efficient_mmt_agency_cross_trade_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Efficient Mmt Algorithmic Indicator

euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_algorithmic_indicator = {}

-- Size: Efficient Mmt Algorithmic Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_algorithmic_indicator.size = 1

-- Display: Efficient Mmt Algorithmic Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_algorithmic_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Efficient Mmt Algorithmic Indicator: No Value"
  end

  if value == "H" then
    return "Efficient Mmt Algorithmic Indicator: Algo (H)"
  end
  if value == "-" then
    return "Efficient Mmt Algorithmic Indicator: No Algorithmic Trade (-)"
  end
  if value == 0 then
    return "Efficient Mmt Algorithmic Indicator: No Value"
  end

  return "Efficient Mmt Algorithmic Indicator: Unknown("..value..")"
end

-- Dissect: Efficient Mmt Algorithmic Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_algorithmic_indicator.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_algorithmic_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_algorithmic_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Efficient Mmt Algorithmic Indicator: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.efficient_mmt_algorithmic_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Efficient Mmt Benchmark Indicator

euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_benchmark_indicator = {}

-- Size: Efficient Mmt Benchmark Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_benchmark_indicator.size = 1

-- Display: Efficient Mmt Benchmark Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_benchmark_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Efficient Mmt Benchmark Indicator: No Value"
  end

  if value == "B" then
    return "Efficient Mmt Benchmark Indicator: Benc (B)"
  end
  if value == "S" then
    return "Efficient Mmt Benchmark Indicator: Rfpt (S)"
  end
  if value == "-" then
    return "Efficient Mmt Benchmark Indicator: No Benchmark Or Reference Price Trade (-)"
  end
  if value == 0 then
    return "Efficient Mmt Benchmark Indicator: No Value"
  end

  return "Efficient Mmt Benchmark Indicator: Unknown("..value..")"
end

-- Dissect: Efficient Mmt Benchmark Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_benchmark_indicator.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_benchmark_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_benchmark_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Efficient Mmt Benchmark Indicator: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.efficient_mmt_benchmark_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Efficient Mmt Contributionto Price

euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_contributionto_price = {}

-- Size: Efficient Mmt Contributionto Price
euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_contributionto_price.size = 1

-- Display: Efficient Mmt Contributionto Price
euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_contributionto_price.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Efficient Mmt Contributionto Price: No Value"
  end

  if value == "J" then
    return "Efficient Mmt Contributionto Price: Tncp (J)"
  end
  if value == "N" then
    return "Efficient Mmt Contributionto Price: Pndg (N)"
  end
  if value == "P" then
    return "Efficient Mmt Contributionto Price: Plain Vanilla Trade (P)"
  end
  if value == "T" then
    return "Efficient Mmt Contributionto Price: Npft (T)"
  end
  if value == 0 then
    return "Efficient Mmt Contributionto Price: No Value"
  end

  return "Efficient Mmt Contributionto Price: Unknown("..value..")"
end

-- Dissect: Efficient Mmt Contributionto Price
euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_contributionto_price.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_contributionto_price.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_contributionto_price.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Efficient Mmt Contributionto Price: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.efficient_mmt_contributionto_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Efficient Mmt Duplicative Indicator

euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_duplicative_indicator = {}

-- Size: Efficient Mmt Duplicative Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_duplicative_indicator.size = 1

-- Display: Efficient Mmt Duplicative Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_duplicative_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Efficient Mmt Duplicative Indicator: No Value"
  end

  if value == "1" then
    return "Efficient Mmt Duplicative Indicator: Dupl (1)"
  end
  if value == "-" then
    return "Efficient Mmt Duplicative Indicator: Unique Trade Report (-)"
  end
  if value == 0 then
    return "Efficient Mmt Duplicative Indicator: No Value"
  end

  return "Efficient Mmt Duplicative Indicator: Unknown("..value..")"
end

-- Dissect: Efficient Mmt Duplicative Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_duplicative_indicator.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_duplicative_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_duplicative_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Efficient Mmt Duplicative Indicator: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.efficient_mmt_duplicative_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Efficient Mmt Market Mechanism

euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_market_mechanism = {}

-- Size: Efficient Mmt Market Mechanism
euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_market_mechanism.size = 1

-- Parse: Efficient Mmt Market Mechanism
euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_market_mechanism.parse = TvbRange.uint

-- Display: Efficient Mmt Market Mechanism
euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_market_mechanism.display = function(value)
  if value == 1 then
    return "Efficient Mmt Market Mechanism: Central Limit Order Book (1)"
  end
  if value == 2 then
    return "Efficient Mmt Market Mechanism: Quote Driven Market (2)"
  end
  if value == 3 then
    return "Efficient Mmt Market Mechanism: Dark Order Book (3)"
  end
  if value == 4 then
    return "Efficient Mmt Market Mechanism: Off Book Including Voice Or Messaging Trading (4)"
  end
  if value == 5 then
    return "Efficient Mmt Market Mechanism: Periodic Auction Equal Uncrossing (5)"
  end
  if value == 6 then
    return "Efficient Mmt Market Mechanism: Request For Quotes (6)"
  end
  if value == 7 then
    return "Efficient Mmt Market Mechanism: Other (7)"
  end
  if value == 255 then
    return "Efficient Mmt Market Mechanism: No Value"
  end

  return "Efficient Mmt Market Mechanism: Unknown("..value..")"
end

-- Dissect: Efficient Mmt Market Mechanism
euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_market_mechanism.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_market_mechanism.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_market_mechanism.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_market_mechanism.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.efficient_mmt_market_mechanism, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Efficient Mmt Modification Indicator

euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_modification_indicator = {}

-- Size: Efficient Mmt Modification Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_modification_indicator.size = 1

-- Display: Efficient Mmt Modification Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_modification_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Efficient Mmt Modification Indicator: No Value"
  end

  if value == "A" then
    return "Efficient Mmt Modification Indicator: Amnd (A)"
  end
  if value == "C" then
    return "Efficient Mmt Modification Indicator: Canc (C)"
  end
  if value == "-" then
    return "Efficient Mmt Modification Indicator: New Trade (-)"
  end
  if value == 0 then
    return "Efficient Mmt Modification Indicator: No Value"
  end

  return "Efficient Mmt Modification Indicator: Unknown("..value..")"
end

-- Dissect: Efficient Mmt Modification Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_modification_indicator.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_modification_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_modification_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Efficient Mmt Modification Indicator: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.efficient_mmt_modification_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Efficient Mmt Negotiation Indicator

euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_negotiation_indicator = {}

-- Size: Efficient Mmt Negotiation Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_negotiation_indicator.size = 1

-- Display: Efficient Mmt Negotiation Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_negotiation_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Efficient Mmt Negotiation Indicator: No Value"
  end

  if value == "1" then
    return "Efficient Mmt Negotiation Indicator: Nliq (1)"
  end
  if value == "2" then
    return "Efficient Mmt Negotiation Indicator: Oilq (2)"
  end
  if value == "3" then
    return "Efficient Mmt Negotiation Indicator: Pric (3)"
  end
  if value == "4" then
    return "Efficient Mmt Negotiation Indicator: Ilqd (4)"
  end
  if value == "5" then
    return "Efficient Mmt Negotiation Indicator: Size (5)"
  end
  if value == "6" then
    return "Efficient Mmt Negotiation Indicator: Ilqd Size (6)"
  end
  if value == "N" then
    return "Efficient Mmt Negotiation Indicator: Negotiated Trade (N)"
  end
  if value == "-" then
    return "Efficient Mmt Negotiation Indicator: No Negotiated Trade (-)"
  end
  if value == 0 then
    return "Efficient Mmt Negotiation Indicator: No Value"
  end

  return "Efficient Mmt Negotiation Indicator: Unknown("..value..")"
end

-- Dissect: Efficient Mmt Negotiation Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_negotiation_indicator.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_negotiation_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_negotiation_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Efficient Mmt Negotiation Indicator: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.efficient_mmt_negotiation_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Efficient Mmt Off Book Automated Indicator

euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_off_book_automated_indicator = {}

-- Size: Efficient Mmt Off Book Automated Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_off_book_automated_indicator.size = 1

-- Display: Efficient Mmt Off Book Automated Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_off_book_automated_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Efficient Mmt Off Book Automated Indicator: No Value"
  end

  if value == "M" then
    return "Efficient Mmt Off Book Automated Indicator: Off Book Non Automated (M)"
  end
  if value == "Q" then
    return "Efficient Mmt Off Book Automated Indicator: Off Book Automated (Q)"
  end
  if value == "-" then
    return "Efficient Mmt Off Book Automated Indicator: Unspecified Or Does Not Apply (-)"
  end
  if value == 0 then
    return "Efficient Mmt Off Book Automated Indicator: No Value"
  end

  return "Efficient Mmt Off Book Automated Indicator: Unknown("..value..")"
end

-- Dissect: Efficient Mmt Off Book Automated Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_off_book_automated_indicator.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_off_book_automated_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_off_book_automated_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Efficient Mmt Off Book Automated Indicator: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.efficient_mmt_off_book_automated_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Efficient Mmt Post Trade Deferral

euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_post_trade_deferral = {}

-- Size: Efficient Mmt Post Trade Deferral
euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_post_trade_deferral.size = 1

-- Display: Efficient Mmt Post Trade Deferral
euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_post_trade_deferral.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Efficient Mmt Post Trade Deferral: No Value"
  end

  if value == "1" then
    return "Efficient Mmt Post Trade Deferral: Lmtf (1)"
  end
  if value == "2" then
    return "Efficient Mmt Post Trade Deferral: Datf (2)"
  end
  if value == "3" then
    return "Efficient Mmt Post Trade Deferral: Volo (3)"
  end
  if value == "4" then
    return "Efficient Mmt Post Trade Deferral: Fwaf (4)"
  end
  if value == "5" then
    return "Efficient Mmt Post Trade Deferral: Idaf (5)"
  end
  if value == "6" then
    return "Efficient Mmt Post Trade Deferral: Volw (6)"
  end
  if value == "7" then
    return "Efficient Mmt Post Trade Deferral: Fulf (7)"
  end
  if value == "8" then
    return "Efficient Mmt Post Trade Deferral: Fula (8)"
  end
  if value == "9" then
    return "Efficient Mmt Post Trade Deferral: Fulv (9)"
  end
  if value == "V" then
    return "Efficient Mmt Post Trade Deferral: Fulj (V)"
  end
  if value == "W" then
    return "Efficient Mmt Post Trade Deferral: Coaf (W)"
  end
  if value == "-" then
    return "Efficient Mmt Post Trade Deferral: Not Applicable (-)"
  end
  if value == 0 then
    return "Efficient Mmt Post Trade Deferral: No Value"
  end

  return "Efficient Mmt Post Trade Deferral: Unknown("..value..")"
end

-- Dissect: Efficient Mmt Post Trade Deferral
euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_post_trade_deferral.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_post_trade_deferral.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_post_trade_deferral.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Efficient Mmt Post Trade Deferral: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.efficient_mmt_post_trade_deferral, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Efficient Mmt Publication Mode

euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_publication_mode = {}

-- Size: Efficient Mmt Publication Mode
euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_publication_mode.size = 1

-- Display: Efficient Mmt Publication Mode
euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_publication_mode.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Efficient Mmt Publication Mode: No Value"
  end

  if value == "1" then
    return "Efficient Mmt Publication Mode: Non Immediate Publication (1)"
  end
  if value == "2" then
    return "Efficient Mmt Publication Mode: Lrgs (2)"
  end
  if value == "3" then
    return "Efficient Mmt Publication Mode: Ilqd (3)"
  end
  if value == "4" then
    return "Efficient Mmt Publication Mode: Size (4)"
  end
  if value == "5" then
    return "Efficient Mmt Publication Mode: Ilqd Size (5)"
  end
  if value == "6" then
    return "Efficient Mmt Publication Mode: Ilqd Lrgs (6)"
  end
  if value == "-" then
    return "Efficient Mmt Publication Mode: Immediate Publication (-)"
  end
  if value == 0 then
    return "Efficient Mmt Publication Mode: No Value"
  end

  return "Efficient Mmt Publication Mode: Unknown("..value..")"
end

-- Dissect: Efficient Mmt Publication Mode
euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_publication_mode.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_publication_mode.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_publication_mode.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Efficient Mmt Publication Mode: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.efficient_mmt_publication_mode, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Efficient Mmt Special Dividend Indicator

euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_special_dividend_indicator = {}

-- Size: Efficient Mmt Special Dividend Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_special_dividend_indicator.size = 1

-- Display: Efficient Mmt Special Dividend Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_special_dividend_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Efficient Mmt Special Dividend Indicator: No Value"
  end

  if value == "E" then
    return "Efficient Mmt Special Dividend Indicator: Sdiv (E)"
  end
  if value == "-" then
    return "Efficient Mmt Special Dividend Indicator: No Special Dividend Trade (-)"
  end
  if value == 0 then
    return "Efficient Mmt Special Dividend Indicator: No Value"
  end

  return "Efficient Mmt Special Dividend Indicator: Unknown("..value..")"
end

-- Dissect: Efficient Mmt Special Dividend Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_special_dividend_indicator.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_special_dividend_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_special_dividend_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Efficient Mmt Special Dividend Indicator: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.efficient_mmt_special_dividend_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Efficient Mmt Trading Mode

euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_trading_mode = {}

-- Size: Efficient Mmt Trading Mode
euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_trading_mode.size = 1

-- Display: Efficient Mmt Trading Mode
euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_trading_mode.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Efficient Mmt Trading Mode: No Value"
  end

  if value == "1" then
    return "Efficient Mmt Trading Mode: Undefined Auction Equal Uncrossing (1)"
  end
  if value == "2" then
    return "Efficient Mmt Trading Mode: Continuous Trading (2)"
  end
  if value == "3" then
    return "Efficient Mmt Trading Mode: At Market Close Trading (3)"
  end
  if value == "4" then
    return "Efficient Mmt Trading Mode: Out Of Main Session Trading (4)"
  end
  if value == "5" then
    return "Efficient Mmt Trading Mode: Trade Reporting On Exchange (5)"
  end
  if value == "6" then
    return "Efficient Mmt Trading Mode: Trade Reporting Off Exchange (6)"
  end
  if value == "7" then
    return "Efficient Mmt Trading Mode: Trade Reporting Systematic Internaliser (7)"
  end
  if value == "I" then
    return "Efficient Mmt Trading Mode: Scheduled Intraday Auction Equal Uncrossing (I)"
  end
  if value == "K" then
    return "Efficient Mmt Trading Mode: Scheduled Closing Auction Equal Uncrossing (K)"
  end
  if value == "O" then
    return "Efficient Mmt Trading Mode: Scheduled Opening Auction Equal Uncrossing (O)"
  end
  if value == "U" then
    return "Efficient Mmt Trading Mode: Unscheduled Auction Equal Uncrossing (U)"
  end
  if value == "P" then
    return "Efficient Mmt Trading Mode: On Demand Auction Equal Frequent Batched Auction (P)"
  end
  if value == 0 then
    return "Efficient Mmt Trading Mode: No Value"
  end

  return "Efficient Mmt Trading Mode: Unknown("..value..")"
end

-- Dissect: Efficient Mmt Trading Mode
euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_trading_mode.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_trading_mode.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_trading_mode.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Efficient Mmt Trading Mode: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.efficient_mmt_trading_mode, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Efficient Mmt Transaction Category

euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_transaction_category = {}

-- Size: Efficient Mmt Transaction Category
euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_transaction_category.size = 1

-- Display: Efficient Mmt Transaction Category
euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_transaction_category.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Efficient Mmt Transaction Category: No Value"
  end

  if value == "D" then
    return "Efficient Mmt Transaction Category: Dark Trade (D)"
  end
  if value == "R" then
    return "Efficient Mmt Transaction Category: Rpri (R)"
  end
  if value == "Y" then
    return "Efficient Mmt Transaction Category: Xfph (Y)"
  end
  if value == "Z" then
    return "Efficient Mmt Transaction Category: Tpac (Z)"
  end
  if value == "-" then
    return "Efficient Mmt Transaction Category: None Apply (-)"
  end
  if value == 0 then
    return "Efficient Mmt Transaction Category: No Value"
  end

  return "Efficient Mmt Transaction Category: Unknown("..value..")"
end

-- Dissect: Efficient Mmt Transaction Category
euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_transaction_category.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_transaction_category.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_transaction_category.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Efficient Mmt Transaction Category: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.efficient_mmt_transaction_category, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Emm

euronext_optiq_marketdatagateway_sbe_v6_70.emm = {}

-- Size: Emm
euronext_optiq_marketdatagateway_sbe_v6_70.emm.size = 1

-- Parse: Emm
euronext_optiq_marketdatagateway_sbe_v6_70.emm.parse = TvbRange.uint

-- Display: Emm
euronext_optiq_marketdatagateway_sbe_v6_70.emm.labels = {
  [1] = "Emm: Cash And Derivative Central Order Book (1)",
  [2] = "Emm: Nav Trading Facility (2)",
  [4] = "Emm: Derivatives Wholesales (4)",
  [5] = "Emm: Cash On Exchange Off Book (5)",
  [6] = "Emm: Euronext Off Exchange Trade Reports (6)",
  [7] = "Emm: Derivatives On Exchange Off Book (7)",
  [8] = "Emm: Etf Mtf Nav Central Order Book (8)",
  [9] = "Emm: Listed Not Traded (9)",
  [15] = "Emm: Delta Neutral Contingency Leg (15)",
  [99] = "Emm: Not Applicable (99)",
}

euronext_optiq_marketdatagateway_sbe_v6_70.emm.display = function(value)
  return euronext_optiq_marketdatagateway_sbe_v6_70.emm.labels[value] or "Emm: Unknown("..value..")"
end

-- Dissect: Emm
euronext_optiq_marketdatagateway_sbe_v6_70.emm.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.emm.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.emm.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.emm.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.emm, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Emm Optional: eMM

euronext_optiq_marketdatagateway_sbe_v6_70.emm_optional = {}

-- Size: Emm Optional
euronext_optiq_marketdatagateway_sbe_v6_70.emm_optional.size = 1

-- Parse: Emm Optional
euronext_optiq_marketdatagateway_sbe_v6_70.emm_optional.parse = TvbRange.uint

-- Display: Emm Optional
euronext_optiq_marketdatagateway_sbe_v6_70.emm_optional.display = function(value)
  if value == 1 then
    return "Emm Optional: Cash And Derivative Central Order Book (1)"
  end
  if value == 2 then
    return "Emm Optional: Nav Trading Facility (2)"
  end
  if value == 4 then
    return "Emm Optional: Derivatives Wholesales (4)"
  end
  if value == 5 then
    return "Emm Optional: Cash On Exchange Off Book (5)"
  end
  if value == 6 then
    return "Emm Optional: Euronext Off Exchange Trade Reports (6)"
  end
  if value == 7 then
    return "Emm Optional: Derivatives On Exchange Off Book (7)"
  end
  if value == 8 then
    return "Emm Optional: Etf Mtf Nav Central Order Book (8)"
  end
  if value == 9 then
    return "Emm Optional: Listed Not Traded (9)"
  end
  if value == 15 then
    return "Emm Optional: Delta Neutral Contingency Leg (15)"
  end
  if value == 99 then
    return "Emm Optional: Not Applicable (99)"
  end
  if value == 255 then
    return "Emm Optional: No Value"
  end

  return "Emm Optional: Unknown("..value..")"
end

-- Dissect: Emm Optional
euronext_optiq_marketdatagateway_sbe_v6_70.emm_optional.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.emm_optional.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.emm_optional.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.emm_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.emm_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- End Time Vwap

euronext_optiq_marketdatagateway_sbe_v6_70.end_time_vwap = {}

-- Size: End Time Vwap
euronext_optiq_marketdatagateway_sbe_v6_70.end_time_vwap.size = 4

-- Parse: End Time Vwap
euronext_optiq_marketdatagateway_sbe_v6_70.end_time_vwap.parse = TvbRange.le_uint

-- Display: End Time Vwap
euronext_optiq_marketdatagateway_sbe_v6_70.end_time_vwap.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "End Time Vwap: No Value"
  end

  return "End Time Vwap: "..value
end

-- Dissect: End Time Vwap
euronext_optiq_marketdatagateway_sbe_v6_70.end_time_vwap.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.end_time_vwap.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.end_time_vwap.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.end_time_vwap.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.end_time_vwap, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Evaluated Price

euronext_optiq_marketdatagateway_sbe_v6_70.evaluated_price = {}

-- Size: Evaluated Price
euronext_optiq_marketdatagateway_sbe_v6_70.evaluated_price.size = 8

-- Parse: Evaluated Price
euronext_optiq_marketdatagateway_sbe_v6_70.evaluated_price.parse = TvbRange.le_int64

-- Display: Evaluated Price
euronext_optiq_marketdatagateway_sbe_v6_70.evaluated_price.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Evaluated Price: No Value"
  end

  return "Evaluated Price: "..value
end

-- Dissect: Evaluated Price
euronext_optiq_marketdatagateway_sbe_v6_70.evaluated_price.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.evaluated_price.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.evaluated_price.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.evaluated_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.evaluated_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Event Time

euronext_optiq_marketdatagateway_sbe_v6_70.event_time = {}

-- Size: Event Time
euronext_optiq_marketdatagateway_sbe_v6_70.event_time.size = 8

-- Parse: Event Time
euronext_optiq_marketdatagateway_sbe_v6_70.event_time.parse = TvbRange.le_uint64

-- Dissect: Event Time
euronext_optiq_marketdatagateway_sbe_v6_70.event_time.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.event_time.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.event_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.event_time
  if euronext_optiq_marketdatagateway_sbe_v6_70.timestamp_format == 3 then field = omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.event_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Event Time Optional: eventTime

euronext_optiq_marketdatagateway_sbe_v6_70.event_time_optional = {}

-- Size: Event Time Optional
euronext_optiq_marketdatagateway_sbe_v6_70.event_time_optional.size = 8

-- Parse: Event Time Optional
euronext_optiq_marketdatagateway_sbe_v6_70.event_time_optional.parse = TvbRange.le_uint64

-- Display: Event Time Optional
euronext_optiq_marketdatagateway_sbe_v6_70.event_time_optional.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Event Time Optional: No Value"
  end

  return "Event Time Optional: "..value
end

-- Dissect: Event Time Optional
euronext_optiq_marketdatagateway_sbe_v6_70.event_time_optional.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.event_time_optional.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.event_time_optional.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.event_time_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.event_time_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ex Dividend Date

euronext_optiq_marketdatagateway_sbe_v6_70.ex_dividend_date = {}

-- Size: Ex Dividend Date
euronext_optiq_marketdatagateway_sbe_v6_70.ex_dividend_date.size = 2

-- Parse: Ex Dividend Date
euronext_optiq_marketdatagateway_sbe_v6_70.ex_dividend_date.parse = TvbRange.le_uint

-- Display: Ex Dividend Date
euronext_optiq_marketdatagateway_sbe_v6_70.ex_dividend_date.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Ex Dividend Date: No Value"
  end

  return string.format("Ex Dividend Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Ex Dividend Date
euronext_optiq_marketdatagateway_sbe_v6_70.ex_dividend_date.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.ex_dividend_date.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.ex_dividend_date.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.ex_dividend_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.ex_dividend_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exchange Code

euronext_optiq_marketdatagateway_sbe_v6_70.exchange_code = {}

-- Size: Exchange Code
euronext_optiq_marketdatagateway_sbe_v6_70.exchange_code.size = 1

-- Display: Exchange Code
euronext_optiq_marketdatagateway_sbe_v6_70.exchange_code.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Exchange Code: No Value"
  end

  if value == "A" then
    return "Exchange Code: Amsterdam Equity Derivatives (A)"
  end
  if value == "B" then
    return "Exchange Code: Brussels Equity Derivatives (B)"
  end
  if value == "C" then
    return "Exchange Code: Paris Equity Underlyings (C)"
  end
  if value == "D" then
    return "Exchange Code: Brussels Cash Underlyings (D)"
  end
  if value == "F" then
    return "Exchange Code: Brussels Index Derivatives (F)"
  end
  if value == "G" then
    return "Exchange Code: Amsterdam Cash Underlyings (G)"
  end
  if value == "H" then
    return "Exchange Code: Lisbon Cash Underlyings (H)"
  end
  if value == "J" then
    return "Exchange Code: Paris Index Derivatives (J)"
  end
  if value == "K" then
    return "Exchange Code: Amsterdam Index Derivatives (K)"
  end
  if value == "M" then
    return "Exchange Code: Lisbon Index Derivatives (M)"
  end
  if value == "P" then
    return "Exchange Code: Paris Equity Derivatives (P)"
  end
  if value == "R" then
    return "Exchange Code: Amsterdam Commodities Derivatives (R)"
  end
  if value == "S" then
    return "Exchange Code: Lisbon Equity Derivatives (S)"
  end
  if value == "Y" then
    return "Exchange Code: Paris Commodities Derivatives (Y)"
  end
  if value == "Z" then
    return "Exchange Code: Amsterdam Currency Derivatives (Z)"
  end
  if value == "N" then
    return "Exchange Code: Oslo Index Derivatives (N)"
  end
  if value == "O" then
    return "Exchange Code: Oslo Equity Derivatives (O)"
  end
  if value == "L" then
    return "Exchange Code: Oslo Cash Underlying (L)"
  end
  if value == "U" then
    return "Exchange Code: Milan Cash Underlying (U)"
  end
  if value == "I" then
    return "Exchange Code: Milan Index Derivatives (I)"
  end
  if value == "E" then
    return "Exchange Code: Milan Equity Derivatives (E)"
  end
  if value == "T" then
    return "Exchange Code: Milan Interest Rate Derivatives (T)"
  end
  if value == "V" then
    return "Exchange Code: Euronext Amsterdam Other Commodities (V)"
  end
  if value == "X" then
    return "Exchange Code: Athens Equity Derivatives (X)"
  end
  if value == "Q" then
    return "Exchange Code: Athens Index Derivatives (Q)"
  end
  if value == "W" then
    return "Exchange Code: Athens Cash Underlying (W)"
  end

  return "Exchange Code: Unknown("..value..")"
end

-- Dissect: Exchange Code
euronext_optiq_marketdatagateway_sbe_v6_70.exchange_code.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.exchange_code.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.exchange_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.exchange_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exer Style

euronext_optiq_marketdatagateway_sbe_v6_70.exer_style = {}

-- Size: Exer Style
euronext_optiq_marketdatagateway_sbe_v6_70.exer_style.size = 1

-- Parse: Exer Style
euronext_optiq_marketdatagateway_sbe_v6_70.exer_style.parse = TvbRange.uint

-- Display: Exer Style
euronext_optiq_marketdatagateway_sbe_v6_70.exer_style.display = function(value)
  if value == 0 then
    return "Exer Style: European (0)"
  end
  if value == 1 then
    return "Exer Style: American (1)"
  end
  if value == 2 then
    return "Exer Style: Asian (2)"
  end
  if value == 3 then
    return "Exer Style: Bermudan (3)"
  end
  if value == 4 then
    return "Exer Style: Other (4)"
  end
  if value == 5 then
    return "Exer Style: Periodic (5)"
  end
  if value == 255 then
    return "Exer Style: No Value"
  end

  return "Exer Style: Unknown("..value..")"
end

-- Dissect: Exer Style
euronext_optiq_marketdatagateway_sbe_v6_70.exer_style.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.exer_style.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.exer_style.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.exer_style.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.exer_style, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Expiration Date

euronext_optiq_marketdatagateway_sbe_v6_70.expiration_date = {}

-- Size: Expiration Date
euronext_optiq_marketdatagateway_sbe_v6_70.expiration_date.size = 2

-- Parse: Expiration Date
euronext_optiq_marketdatagateway_sbe_v6_70.expiration_date.parse = TvbRange.le_uint

-- Display: Expiration Date
euronext_optiq_marketdatagateway_sbe_v6_70.expiration_date.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Expiration Date: No Value"
  end

  return string.format("Expiration Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Expiration Date
euronext_optiq_marketdatagateway_sbe_v6_70.expiration_date.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.expiration_date.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.expiration_date.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.expiration_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.expiration_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Expiry Cycle Type

euronext_optiq_marketdatagateway_sbe_v6_70.expiry_cycle_type = {}

-- Size: Expiry Cycle Type
euronext_optiq_marketdatagateway_sbe_v6_70.expiry_cycle_type.size = 1

-- Parse: Expiry Cycle Type
euronext_optiq_marketdatagateway_sbe_v6_70.expiry_cycle_type.parse = TvbRange.uint

-- Display: Expiry Cycle Type
euronext_optiq_marketdatagateway_sbe_v6_70.expiry_cycle_type.display = function(value)
  if value == 1 then
    return "Expiry Cycle Type: Daily (1)"
  end
  if value == 2 then
    return "Expiry Cycle Type: Weekly (2)"
  end
  if value == 3 then
    return "Expiry Cycle Type: Monthly (3)"
  end
  if value == 4 then
    return "Expiry Cycle Type: Quarterly (4)"
  end
  if value == 5 then
    return "Expiry Cycle Type: Half Yearly (5)"
  end
  if value == 6 then
    return "Expiry Cycle Type: Yearly (6)"
  end
  if value == 255 then
    return "Expiry Cycle Type: No Value"
  end

  return "Expiry Cycle Type: Unknown("..value..")"
end

-- Dissect: Expiry Cycle Type
euronext_optiq_marketdatagateway_sbe_v6_70.expiry_cycle_type.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.expiry_cycle_type.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.expiry_cycle_type.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.expiry_cycle_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.expiry_cycle_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Expiry Date

euronext_optiq_marketdatagateway_sbe_v6_70.expiry_date = {}

-- Size: Expiry Date
euronext_optiq_marketdatagateway_sbe_v6_70.expiry_date.size = 8

-- Display: Expiry Date
euronext_optiq_marketdatagateway_sbe_v6_70.expiry_date.display = function(value)
  -- Check if field has value
  if value == '' then
    return "Expiry Date: No Value"
  end

  if #value < 8 then
    return "Expiry Date: "..value
  end

  return "Expiry Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Expiry Date
euronext_optiq_marketdatagateway_sbe_v6_70.expiry_date.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.expiry_date.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.expiry_date.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Expiry Date: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.expiry_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Firm Id

euronext_optiq_marketdatagateway_sbe_v6_70.firm_id = {}

-- Size: Firm Id
euronext_optiq_marketdatagateway_sbe_v6_70.firm_id.size = 8

-- Display: Firm Id
euronext_optiq_marketdatagateway_sbe_v6_70.firm_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Firm Id: No Value"
  end

  return "Firm Id: "..value
end

-- Dissect: Firm Id
euronext_optiq_marketdatagateway_sbe_v6_70.firm_id.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.firm_id.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.firm_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.firm_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- First Settlement Date

euronext_optiq_marketdatagateway_sbe_v6_70.first_settlement_date = {}

-- Size: First Settlement Date
euronext_optiq_marketdatagateway_sbe_v6_70.first_settlement_date.size = 2

-- Parse: First Settlement Date
euronext_optiq_marketdatagateway_sbe_v6_70.first_settlement_date.parse = TvbRange.le_uint

-- Display: First Settlement Date
euronext_optiq_marketdatagateway_sbe_v6_70.first_settlement_date.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "First Settlement Date: No Value"
  end

  return string.format("First Settlement Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: First Settlement Date
euronext_optiq_marketdatagateway_sbe_v6_70.first_settlement_date.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.first_settlement_date.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.first_settlement_date.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.first_settlement_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.first_settlement_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Frame: Total bytes of packet including this header

euronext_optiq_marketdatagateway_sbe_v6_70.frame = {}

-- Size: Frame
euronext_optiq_marketdatagateway_sbe_v6_70.frame.size = 2

-- Parse: Frame
euronext_optiq_marketdatagateway_sbe_v6_70.frame.parse = TvbRange.le_uint

-- Display: Frame
euronext_optiq_marketdatagateway_sbe_v6_70.frame.display = function(value)
  return "Frame: "..value
end

-- Dissect: Frame
euronext_optiq_marketdatagateway_sbe_v6_70.frame.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.frame.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.frame.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.frame.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.frame, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Full Instrument Name

euronext_optiq_marketdatagateway_sbe_v6_70.full_instrument_name = {}

-- Size: Full Instrument Name
euronext_optiq_marketdatagateway_sbe_v6_70.full_instrument_name.size = 102

-- Display: Full Instrument Name
euronext_optiq_marketdatagateway_sbe_v6_70.full_instrument_name.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Full Instrument Name: No Value"
  end

  return "Full Instrument Name: "..value
end

-- Dissect: Full Instrument Name
euronext_optiq_marketdatagateway_sbe_v6_70.full_instrument_name.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.full_instrument_name.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.full_instrument_name.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Full Instrument Name: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.full_instrument_name, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Gross Dividend In Euros

euronext_optiq_marketdatagateway_sbe_v6_70.gross_dividend_in_euros = {}

-- Size: Gross Dividend In Euros
euronext_optiq_marketdatagateway_sbe_v6_70.gross_dividend_in_euros.size = 8

-- Parse: Gross Dividend In Euros
euronext_optiq_marketdatagateway_sbe_v6_70.gross_dividend_in_euros.parse = TvbRange.le_int64

-- Display: Gross Dividend In Euros
euronext_optiq_marketdatagateway_sbe_v6_70.gross_dividend_in_euros.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Gross Dividend In Euros: No Value"
  end

  return "Gross Dividend In Euros: "..value
end

-- Dissect: Gross Dividend In Euros
euronext_optiq_marketdatagateway_sbe_v6_70.gross_dividend_in_euros.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.gross_dividend_in_euros.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.gross_dividend_in_euros.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.gross_dividend_in_euros.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.gross_dividend_in_euros, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Gross Dividend Payable Per Unit

euronext_optiq_marketdatagateway_sbe_v6_70.gross_dividend_payable_per_unit = {}

-- Size: Gross Dividend Payable Per Unit
euronext_optiq_marketdatagateway_sbe_v6_70.gross_dividend_payable_per_unit.size = 8

-- Parse: Gross Dividend Payable Per Unit
euronext_optiq_marketdatagateway_sbe_v6_70.gross_dividend_payable_per_unit.parse = TvbRange.le_int64

-- Display: Gross Dividend Payable Per Unit
euronext_optiq_marketdatagateway_sbe_v6_70.gross_dividend_payable_per_unit.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Gross Dividend Payable Per Unit: No Value"
  end

  return "Gross Dividend Payable Per Unit: "..value
end

-- Dissect: Gross Dividend Payable Per Unit
euronext_optiq_marketdatagateway_sbe_v6_70.gross_dividend_payable_per_unit.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.gross_dividend_payable_per_unit.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.gross_dividend_payable_per_unit.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.gross_dividend_payable_per_unit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.gross_dividend_payable_per_unit, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Gross Of Cdsc Indicator

euronext_optiq_marketdatagateway_sbe_v6_70.gross_of_cdsc_indicator = {}

-- Size: Gross Of Cdsc Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.gross_of_cdsc_indicator.size = 1

-- Display: Gross Of Cdsc Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.gross_of_cdsc_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Gross Of Cdsc Indicator: No Value"
  end

  if value == "N" then
    return "Gross Of Cdsc Indicator: No (N)"
  end
  if value == "Y" then
    return "Gross Of Cdsc Indicator: Yes (Y)"
  end
  if value == 0 then
    return "Gross Of Cdsc Indicator: No Value"
  end

  return "Gross Of Cdsc Indicator: Unknown("..value..")"
end

-- Dissect: Gross Of Cdsc Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.gross_of_cdsc_indicator.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.gross_of_cdsc_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.gross_of_cdsc_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Gross Of Cdsc Indicator: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.gross_of_cdsc_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Guarantee Indicator

euronext_optiq_marketdatagateway_sbe_v6_70.guarantee_indicator = {}

-- Size: Guarantee Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.guarantee_indicator.size = 1

-- Parse: Guarantee Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.guarantee_indicator.parse = TvbRange.uint

-- Display: Guarantee Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.guarantee_indicator.display = function(value)
  if value == 0 then
    return "Guarantee Indicator: This Instrument Is Not Guaranteed (0)"
  end
  if value == 1 then
    return "Guarantee Indicator: This Instrument Is Guaranteed (1)"
  end
  if value == 2 then
    return "Guarantee Indicator: This Instrument Is Not Clearable (2)"
  end
  if value == 8 then
    return "Guarantee Indicator: Guaranteed Cleared Borrowing Lending Service (8)"
  end
  if value == 255 then
    return "Guarantee Indicator: No Value"
  end

  return "Guarantee Indicator: Unknown("..value..")"
end

-- Dissect: Guarantee Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.guarantee_indicator.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.guarantee_indicator.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.guarantee_indicator.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.guarantee_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.guarantee_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- High Level

euronext_optiq_marketdatagateway_sbe_v6_70.high_level = {}

-- Size: High Level
euronext_optiq_marketdatagateway_sbe_v6_70.high_level.size = 8

-- Parse: High Level
euronext_optiq_marketdatagateway_sbe_v6_70.high_level.parse = TvbRange.le_int64

-- Display: High Level
euronext_optiq_marketdatagateway_sbe_v6_70.high_level.display = function(value)
  return "High Level: "..value
end

-- Dissect: High Level
euronext_optiq_marketdatagateway_sbe_v6_70.high_level.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.high_level.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.high_level.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.high_level.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.high_level, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- High Time

euronext_optiq_marketdatagateway_sbe_v6_70.high_time = {}

-- Size: High Time
euronext_optiq_marketdatagateway_sbe_v6_70.high_time.size = 8

-- Parse: High Time
euronext_optiq_marketdatagateway_sbe_v6_70.high_time.parse = TvbRange.le_uint64

-- Dissect: High Time
euronext_optiq_marketdatagateway_sbe_v6_70.high_time.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.high_time.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.high_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.high_time
  if euronext_optiq_marketdatagateway_sbe_v6_70.timestamp_format == 3 then field = omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.high_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Icb

euronext_optiq_marketdatagateway_sbe_v6_70.icb = {}

-- Size: Icb
euronext_optiq_marketdatagateway_sbe_v6_70.icb.size = 16

-- Display: Icb
euronext_optiq_marketdatagateway_sbe_v6_70.icb.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Icb: No Value"
  end

  return "Icb: "..value
end

-- Dissect: Icb
euronext_optiq_marketdatagateway_sbe_v6_70.icb.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.icb.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.icb.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Icb: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.icb, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Icb Code

euronext_optiq_marketdatagateway_sbe_v6_70.icb_code = {}

-- Size: Icb Code
euronext_optiq_marketdatagateway_sbe_v6_70.icb_code.size = 8

-- Display: Icb Code
euronext_optiq_marketdatagateway_sbe_v6_70.icb_code.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Icb Code: No Value"
  end

  return "Icb Code: "..value
end

-- Dissect: Icb Code
euronext_optiq_marketdatagateway_sbe_v6_70.icb_code.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.icb_code.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.icb_code.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Icb Code: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.icb_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Imbalance Qty

euronext_optiq_marketdatagateway_sbe_v6_70.imbalance_qty = {}

-- Size: Imbalance Qty
euronext_optiq_marketdatagateway_sbe_v6_70.imbalance_qty.size = 8

-- Parse: Imbalance Qty
euronext_optiq_marketdatagateway_sbe_v6_70.imbalance_qty.parse = TvbRange.le_uint64

-- Display: Imbalance Qty
euronext_optiq_marketdatagateway_sbe_v6_70.imbalance_qty.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Imbalance Qty: No Value"
  end

  return "Imbalance Qty: "..value
end

-- Dissect: Imbalance Qty
euronext_optiq_marketdatagateway_sbe_v6_70.imbalance_qty.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.imbalance_qty.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.imbalance_qty.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.imbalance_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.imbalance_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Imbalance Qty Side

euronext_optiq_marketdatagateway_sbe_v6_70.imbalance_qty_side = {}

-- Size: Imbalance Qty Side
euronext_optiq_marketdatagateway_sbe_v6_70.imbalance_qty_side.size = 1

-- Parse: Imbalance Qty Side
euronext_optiq_marketdatagateway_sbe_v6_70.imbalance_qty_side.parse = TvbRange.uint

-- Display: Imbalance Qty Side
euronext_optiq_marketdatagateway_sbe_v6_70.imbalance_qty_side.display = function(value)
  if value == 0 then
    return "Imbalance Qty Side: No Imbalance (0)"
  end
  if value == 1 then
    return "Imbalance Qty Side: Buy (1)"
  end
  if value == 2 then
    return "Imbalance Qty Side: Sell (2)"
  end
  if value == 255 then
    return "Imbalance Qty Side: No Value"
  end

  return "Imbalance Qty Side: Unknown("..value..")"
end

-- Dissect: Imbalance Qty Side
euronext_optiq_marketdatagateway_sbe_v6_70.imbalance_qty_side.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.imbalance_qty_side.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.imbalance_qty_side.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.imbalance_qty_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.imbalance_qty_side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Index Level

euronext_optiq_marketdatagateway_sbe_v6_70.index_level = {}

-- Size: Index Level
euronext_optiq_marketdatagateway_sbe_v6_70.index_level.size = 8

-- Parse: Index Level
euronext_optiq_marketdatagateway_sbe_v6_70.index_level.parse = TvbRange.le_int64

-- Display: Index Level
euronext_optiq_marketdatagateway_sbe_v6_70.index_level.display = function(value)
  return "Index Level: "..value
end

-- Dissect: Index Level
euronext_optiq_marketdatagateway_sbe_v6_70.index_level.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.index_level.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.index_level.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.index_level.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.index_level, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Index Level Type

euronext_optiq_marketdatagateway_sbe_v6_70.index_level_type = {}

-- Size: Index Level Type
euronext_optiq_marketdatagateway_sbe_v6_70.index_level_type.size = 1

-- Parse: Index Level Type
euronext_optiq_marketdatagateway_sbe_v6_70.index_level_type.parse = TvbRange.uint

-- Display: Index Level Type
euronext_optiq_marketdatagateway_sbe_v6_70.index_level_type.labels = {
  [0] = "Index Level Type: Indicative Index (0)",
  [1] = "Index Level Type: Official Opening Index (1)",
  [2] = "Index Level Type: Real Time Index (2)",
  [3] = "Index Level Type: Automatic Indicative Index (3)",
  [4] = "Index Level Type: Preliminary Reference Index (4)",
  [5] = "Index Level Type: Closing Reference Index (5)",
  [6] = "Index Level Type: Confirmed Reference Index (6)",
  [7] = "Index Level Type: Options Liquidation Index (7)",
}

euronext_optiq_marketdatagateway_sbe_v6_70.index_level_type.display = function(value)
  return euronext_optiq_marketdatagateway_sbe_v6_70.index_level_type.labels[value] or "Index Level Type: Unknown("..value..")"
end

-- Dissect: Index Level Type
euronext_optiq_marketdatagateway_sbe_v6_70.index_level_type.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.index_level_type.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.index_level_type.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.index_level_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.index_level_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Index Price Code

euronext_optiq_marketdatagateway_sbe_v6_70.index_price_code = {}

-- Size: Index Price Code
euronext_optiq_marketdatagateway_sbe_v6_70.index_price_code.size = 1

-- Parse: Index Price Code
euronext_optiq_marketdatagateway_sbe_v6_70.index_price_code.parse = TvbRange.uint

-- Display: Index Price Code
euronext_optiq_marketdatagateway_sbe_v6_70.index_price_code.labels = {
  [0] = "Index Price Code: Only Index (0)",
  [1] = "Index Price Code: Index And Session High (1)",
  [2] = "Index Price Code: Index And Session Low (2)",
  [3] = "Index Price Code: Index And Session High And Low Typically First Price (3)",
  [4] = "Index Price Code: Only Session High (4)",
  [5] = "Index Price Code: Only Session Low (5)",
  [6] = "Index Price Code: Previous Day Close (6)",
}

euronext_optiq_marketdatagateway_sbe_v6_70.index_price_code.display = function(value)
  return euronext_optiq_marketdatagateway_sbe_v6_70.index_price_code.labels[value] or "Index Price Code: Unknown("..value..")"
end

-- Dissect: Index Price Code
euronext_optiq_marketdatagateway_sbe_v6_70.index_price_code.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.index_price_code.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.index_price_code.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.index_price_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.index_price_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Inst Unit Exp

euronext_optiq_marketdatagateway_sbe_v6_70.inst_unit_exp = {}

-- Size: Inst Unit Exp
euronext_optiq_marketdatagateway_sbe_v6_70.inst_unit_exp.size = 1

-- Parse: Inst Unit Exp
euronext_optiq_marketdatagateway_sbe_v6_70.inst_unit_exp.parse = TvbRange.uint

-- Display: Inst Unit Exp
euronext_optiq_marketdatagateway_sbe_v6_70.inst_unit_exp.display = function(value)
  if value == 1 then
    return "Inst Unit Exp: Units (1)"
  end
  if value == 2 then
    return "Inst Unit Exp: Percentage Of Nominal Excluding Accrued Interest Clean (2)"
  end
  if value == 3 then
    return "Inst Unit Exp: Basis Points (3)"
  end
  if value == 4 then
    return "Inst Unit Exp: Percentage Mixed (4)"
  end
  if value == 5 then
    return "Inst Unit Exp: Percentage Of Nominal Including Accrued Interest Dirty (5)"
  end
  if value == 6 then
    return "Inst Unit Exp: Percentage Of Par Value (6)"
  end
  if value == 7 then
    return "Inst Unit Exp: Yield (7)"
  end
  if value == 8 then
    return "Inst Unit Exp: Kilograms (8)"
  end
  if value == 9 then
    return "Inst Unit Exp: Ounces (9)"
  end
  if value == 255 then
    return "Inst Unit Exp: No Value"
  end

  return "Inst Unit Exp: Unknown("..value..")"
end

-- Dissect: Inst Unit Exp
euronext_optiq_marketdatagateway_sbe_v6_70.inst_unit_exp.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.inst_unit_exp.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.inst_unit_exp.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.inst_unit_exp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.inst_unit_exp, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instrument Category

euronext_optiq_marketdatagateway_sbe_v6_70.instrument_category = {}

-- Size: Instrument Category
euronext_optiq_marketdatagateway_sbe_v6_70.instrument_category.size = 1

-- Parse: Instrument Category
euronext_optiq_marketdatagateway_sbe_v6_70.instrument_category.parse = TvbRange.uint

-- Display: Instrument Category
euronext_optiq_marketdatagateway_sbe_v6_70.instrument_category.labels = {
  [1] = "Instrument Category: Equities (1)",
  [2] = "Instrument Category: Fixed Income (2)",
  [3] = "Instrument Category: Warrants And Certificates (3)",
  [6] = "Instrument Category: Trackers (6)",
  [7] = "Instrument Category: Futures (7)",
  [10] = "Instrument Category: Options (10)",
  [11] = "Instrument Category: Indices (11)",
  [12] = "Instrument Category: Euronext Funds Services (12)",
  [14] = "Instrument Category: Inav Indicative Net Asset Value (14)",
  [15] = "Instrument Category: Fund (15)",
  [16] = "Instrument Category: Forex (16)",
  [254] = "Instrument Category: Miscellaneous (254)",
}

euronext_optiq_marketdatagateway_sbe_v6_70.instrument_category.display = function(value)
  return euronext_optiq_marketdatagateway_sbe_v6_70.instrument_category.labels[value] or "Instrument Category: Unknown("..value..")"
end

-- Dissect: Instrument Category
euronext_optiq_marketdatagateway_sbe_v6_70.instrument_category.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.instrument_category.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.instrument_category.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.instrument_category.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.instrument_category, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instrument Event Date

euronext_optiq_marketdatagateway_sbe_v6_70.instrument_event_date = {}

-- Size: Instrument Event Date
euronext_optiq_marketdatagateway_sbe_v6_70.instrument_event_date.size = 2

-- Parse: Instrument Event Date
euronext_optiq_marketdatagateway_sbe_v6_70.instrument_event_date.parse = TvbRange.le_uint

-- Display: Instrument Event Date
euronext_optiq_marketdatagateway_sbe_v6_70.instrument_event_date.display = function(value)
  return string.format("Instrument Event Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Instrument Event Date
euronext_optiq_marketdatagateway_sbe_v6_70.instrument_event_date.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.instrument_event_date.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.instrument_event_date.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.instrument_event_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.instrument_event_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instrument Group Code

euronext_optiq_marketdatagateway_sbe_v6_70.instrument_group_code = {}

-- Size: Instrument Group Code
euronext_optiq_marketdatagateway_sbe_v6_70.instrument_group_code.size = 2

-- Display: Instrument Group Code
euronext_optiq_marketdatagateway_sbe_v6_70.instrument_group_code.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Instrument Group Code: No Value"
  end

  return "Instrument Group Code: "..value
end

-- Dissect: Instrument Group Code
euronext_optiq_marketdatagateway_sbe_v6_70.instrument_group_code.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.instrument_group_code.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.instrument_group_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.instrument_group_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instrument Name

euronext_optiq_marketdatagateway_sbe_v6_70.instrument_name = {}

-- Size: Instrument Name
euronext_optiq_marketdatagateway_sbe_v6_70.instrument_name.size = 18

-- Display: Instrument Name
euronext_optiq_marketdatagateway_sbe_v6_70.instrument_name.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Instrument Name: No Value"
  end

  return "Instrument Name: "..value
end

-- Dissect: Instrument Name
euronext_optiq_marketdatagateway_sbe_v6_70.instrument_name.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.instrument_name.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.instrument_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.instrument_name, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instrument State

euronext_optiq_marketdatagateway_sbe_v6_70.instrument_state = {}

-- Size: Instrument State
euronext_optiq_marketdatagateway_sbe_v6_70.instrument_state.size = 1

-- Parse: Instrument State
euronext_optiq_marketdatagateway_sbe_v6_70.instrument_state.parse = TvbRange.uint

-- Display: Instrument State
euronext_optiq_marketdatagateway_sbe_v6_70.instrument_state.display = function(value)
  if value == 1 then
    return "Instrument State: Scheduled (1)"
  end
  if value == 2 then
    return "Instrument State: Suspended Due To Underlying (2)"
  end
  if value == 3 then
    return "Instrument State: Suspended Kobi (3)"
  end
  if value == 4 then
    return "Instrument State: Suspended Kobe (4)"
  end
  if value == 5 then
    return "Instrument State: Suspended New Listing (5)"
  end
  if value == 6 then
    return "Instrument State: Suspended By Mo (6)"
  end
  if value == 7 then
    return "Instrument State: Suspended Technical (7)"
  end
  if value == 8 then
    return "Instrument State: Reserved Dynamic Collars (8)"
  end
  if value == 9 then
    return "Instrument State: Reserved Static Collars (9)"
  end
  if value == 10 then
    return "Instrument State: Reserved Waiting For Lp (10)"
  end
  if value == 11 then
    return "Instrument State: Reserved Lp Limit (11)"
  end
  if value == 12 then
    return "Instrument State: Instrument Deletion (12)"
  end
  if value == 13 then
    return "Instrument State: Suspended Waiting For Bbo (13)"
  end
  if value == 14 then
    return "Instrument State: Suspended Waiting For Tradable State (14)"
  end
  if value == 15 then
    return "Instrument State: Random Uncrossing Period (15)"
  end
  if value == 16 then
    return "Instrument State: Expired (16)"
  end
  if value == 17 then
    return "Instrument State: Uncrossing (17)"
  end
  if value == 18 then
    return "Instrument State: Reserved Due To Leg (18)"
  end
  if value == 19 then
    return "Instrument State: Suspended Due To Leg (19)"
  end
  if value == 20 then
    return "Instrument State: Reserved Waiting For Valid Assigned Broker Price (20)"
  end
  if value == 21 then
    return "Instrument State: Reserved Future Limit Interruption Protection (21)"
  end
  if value == 22 then
    return "Instrument State: Suspended Waiting For Market Operations (22)"
  end
  if value == 23 then
    return "Instrument State: Trading Ended (23)"
  end
  if value == 24 then
    return "Instrument State: Reserved Waiting For Assigned Broker (24)"
  end
  if value == 25 then
    return "Instrument State: Reserved Waiting Number Of Securities Is Fulfilled (25)"
  end
  if value == 26 then
    return "Instrument State: Suspended Due To Failover (26)"
  end
  if value == 27 then
    return "Instrument State: Closed Due To Restricted Session (27)"
  end
  if value == 255 then
    return "Instrument State: No Value"
  end

  return "Instrument State: Unknown("..value..")"
end

-- Dissect: Instrument State
euronext_optiq_marketdatagateway_sbe_v6_70.instrument_state.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.instrument_state.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.instrument_state.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.instrument_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.instrument_state, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instrument Trading Code

euronext_optiq_marketdatagateway_sbe_v6_70.instrument_trading_code = {}

-- Size: Instrument Trading Code
euronext_optiq_marketdatagateway_sbe_v6_70.instrument_trading_code.size = 15

-- Display: Instrument Trading Code
euronext_optiq_marketdatagateway_sbe_v6_70.instrument_trading_code.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Instrument Trading Code: No Value"
  end

  return "Instrument Trading Code: "..value
end

-- Dissect: Instrument Trading Code
euronext_optiq_marketdatagateway_sbe_v6_70.instrument_trading_code.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.instrument_trading_code.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.instrument_trading_code.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Instrument Trading Code: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.instrument_trading_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Interest Payment Date

euronext_optiq_marketdatagateway_sbe_v6_70.interest_payment_date = {}

-- Size: Interest Payment Date
euronext_optiq_marketdatagateway_sbe_v6_70.interest_payment_date.size = 2

-- Parse: Interest Payment Date
euronext_optiq_marketdatagateway_sbe_v6_70.interest_payment_date.parse = TvbRange.le_uint

-- Display: Interest Payment Date
euronext_optiq_marketdatagateway_sbe_v6_70.interest_payment_date.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Interest Payment Date: No Value"
  end

  return string.format("Interest Payment Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Interest Payment Date
euronext_optiq_marketdatagateway_sbe_v6_70.interest_payment_date.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.interest_payment_date.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.interest_payment_date.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.interest_payment_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.interest_payment_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Isin Code

euronext_optiq_marketdatagateway_sbe_v6_70.isin_code = {}

-- Size: Isin Code
euronext_optiq_marketdatagateway_sbe_v6_70.isin_code.size = 12

-- Display: Isin Code
euronext_optiq_marketdatagateway_sbe_v6_70.isin_code.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Isin Code: No Value"
  end

  return "Isin Code: "..value
end

-- Dissect: Isin Code
euronext_optiq_marketdatagateway_sbe_v6_70.isin_code.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.isin_code.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.isin_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.isin_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Isin Code Optional: iSINCode

euronext_optiq_marketdatagateway_sbe_v6_70.isin_code_optional = {}

-- Size: Isin Code Optional
euronext_optiq_marketdatagateway_sbe_v6_70.isin_code_optional.size = 12

-- Display: Isin Code Optional
euronext_optiq_marketdatagateway_sbe_v6_70.isin_code_optional.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Isin Code Optional: No Value"
  end

  return "Isin Code Optional: "..value
end

-- Dissect: Isin Code Optional
euronext_optiq_marketdatagateway_sbe_v6_70.isin_code_optional.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.isin_code_optional.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.isin_code_optional.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Isin Code Optional: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.isin_code_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Issue Date

euronext_optiq_marketdatagateway_sbe_v6_70.issue_date = {}

-- Size: Issue Date
euronext_optiq_marketdatagateway_sbe_v6_70.issue_date.size = 2

-- Parse: Issue Date
euronext_optiq_marketdatagateway_sbe_v6_70.issue_date.parse = TvbRange.le_uint

-- Display: Issue Date
euronext_optiq_marketdatagateway_sbe_v6_70.issue_date.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Issue Date: No Value"
  end

  return string.format("Issue Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Issue Date
euronext_optiq_marketdatagateway_sbe_v6_70.issue_date.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.issue_date.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.issue_date.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.issue_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.issue_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Issue Price

euronext_optiq_marketdatagateway_sbe_v6_70.issue_price = {}

-- Size: Issue Price
euronext_optiq_marketdatagateway_sbe_v6_70.issue_price.size = 8

-- Parse: Issue Price
euronext_optiq_marketdatagateway_sbe_v6_70.issue_price.parse = TvbRange.le_int64

-- Display: Issue Price
euronext_optiq_marketdatagateway_sbe_v6_70.issue_price.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Issue Price: No Value"
  end

  return "Issue Price: "..value
end

-- Dissect: Issue Price
euronext_optiq_marketdatagateway_sbe_v6_70.issue_price.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.issue_price.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.issue_price.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.issue_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.issue_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Issue Price Decimals

euronext_optiq_marketdatagateway_sbe_v6_70.issue_price_decimals = {}

-- Size: Issue Price Decimals
euronext_optiq_marketdatagateway_sbe_v6_70.issue_price_decimals.size = 1

-- Parse: Issue Price Decimals
euronext_optiq_marketdatagateway_sbe_v6_70.issue_price_decimals.parse = TvbRange.uint

-- Display: Issue Price Decimals
euronext_optiq_marketdatagateway_sbe_v6_70.issue_price_decimals.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Issue Price Decimals: No Value"
  end

  return "Issue Price Decimals: "..value
end

-- Dissect: Issue Price Decimals
euronext_optiq_marketdatagateway_sbe_v6_70.issue_price_decimals.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.issue_price_decimals.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.issue_price_decimals.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.issue_price_decimals.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.issue_price_decimals, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Issuing Country

euronext_optiq_marketdatagateway_sbe_v6_70.issuing_country = {}

-- Size: Issuing Country
euronext_optiq_marketdatagateway_sbe_v6_70.issuing_country.size = 3

-- Display: Issuing Country
euronext_optiq_marketdatagateway_sbe_v6_70.issuing_country.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Issuing Country: No Value"
  end

  return "Issuing Country: "..value
end

-- Dissect: Issuing Country
euronext_optiq_marketdatagateway_sbe_v6_70.issuing_country.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.issuing_country.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.issuing_country.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Issuing Country: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.issuing_country, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Adjusted Closing Price

euronext_optiq_marketdatagateway_sbe_v6_70.last_adjusted_closing_price = {}

-- Size: Last Adjusted Closing Price
euronext_optiq_marketdatagateway_sbe_v6_70.last_adjusted_closing_price.size = 8

-- Parse: Last Adjusted Closing Price
euronext_optiq_marketdatagateway_sbe_v6_70.last_adjusted_closing_price.parse = TvbRange.le_int64

-- Display: Last Adjusted Closing Price
euronext_optiq_marketdatagateway_sbe_v6_70.last_adjusted_closing_price.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Last Adjusted Closing Price: No Value"
  end

  return "Last Adjusted Closing Price: "..value
end

-- Dissect: Last Adjusted Closing Price
euronext_optiq_marketdatagateway_sbe_v6_70.last_adjusted_closing_price.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.last_adjusted_closing_price.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.last_adjusted_closing_price.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.last_adjusted_closing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.last_adjusted_closing_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Md Seq Num

euronext_optiq_marketdatagateway_sbe_v6_70.last_md_seq_num = {}

-- Size: Last Md Seq Num
euronext_optiq_marketdatagateway_sbe_v6_70.last_md_seq_num.size = 8

-- Parse: Last Md Seq Num
euronext_optiq_marketdatagateway_sbe_v6_70.last_md_seq_num.parse = TvbRange.le_uint64

-- Display: Last Md Seq Num
euronext_optiq_marketdatagateway_sbe_v6_70.last_md_seq_num.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Last Md Seq Num: No Value"
  end

  return "Last Md Seq Num: "..value
end

-- Dissect: Last Md Seq Num
euronext_optiq_marketdatagateway_sbe_v6_70.last_md_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.last_md_seq_num.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.last_md_seq_num.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.last_md_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.last_md_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Nav Price

euronext_optiq_marketdatagateway_sbe_v6_70.last_nav_price = {}

-- Size: Last Nav Price
euronext_optiq_marketdatagateway_sbe_v6_70.last_nav_price.size = 8

-- Parse: Last Nav Price
euronext_optiq_marketdatagateway_sbe_v6_70.last_nav_price.parse = TvbRange.le_int64

-- Display: Last Nav Price
euronext_optiq_marketdatagateway_sbe_v6_70.last_nav_price.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Last Nav Price: No Value"
  end

  return "Last Nav Price: "..value
end

-- Dissect: Last Nav Price
euronext_optiq_marketdatagateway_sbe_v6_70.last_nav_price.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.last_nav_price.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.last_nav_price.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.last_nav_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.last_nav_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Trading Date

euronext_optiq_marketdatagateway_sbe_v6_70.last_trading_date = {}

-- Size: Last Trading Date
euronext_optiq_marketdatagateway_sbe_v6_70.last_trading_date.size = 2

-- Parse: Last Trading Date
euronext_optiq_marketdatagateway_sbe_v6_70.last_trading_date.parse = TvbRange.le_uint

-- Display: Last Trading Date
euronext_optiq_marketdatagateway_sbe_v6_70.last_trading_date.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Last Trading Date: No Value"
  end

  return string.format("Last Trading Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Last Trading Date
euronext_optiq_marketdatagateway_sbe_v6_70.last_trading_date.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.last_trading_date.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.last_trading_date.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.last_trading_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.last_trading_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Buy Sell

euronext_optiq_marketdatagateway_sbe_v6_70.leg_buy_sell = {}

-- Size: Leg Buy Sell
euronext_optiq_marketdatagateway_sbe_v6_70.leg_buy_sell.size = 1

-- Display: Leg Buy Sell
euronext_optiq_marketdatagateway_sbe_v6_70.leg_buy_sell.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Leg Buy Sell: No Value"
  end

  if value == "B" then
    return "Leg Buy Sell: Buy (B)"
  end
  if value == "S" then
    return "Leg Buy Sell: Sell (S)"
  end

  return "Leg Buy Sell: Unknown("..value..")"
end

-- Dissect: Leg Buy Sell
euronext_optiq_marketdatagateway_sbe_v6_70.leg_buy_sell.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.leg_buy_sell.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.leg_buy_sell.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.leg_buy_sell, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Last Px

euronext_optiq_marketdatagateway_sbe_v6_70.leg_last_px = {}

-- Size: Leg Last Px
euronext_optiq_marketdatagateway_sbe_v6_70.leg_last_px.size = 8

-- Parse: Leg Last Px
euronext_optiq_marketdatagateway_sbe_v6_70.leg_last_px.parse = TvbRange.le_int64

-- Display: Leg Last Px
euronext_optiq_marketdatagateway_sbe_v6_70.leg_last_px.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Leg Last Px: No Value"
  end

  return "Leg Last Px: "..value
end

-- Dissect: Leg Last Px
euronext_optiq_marketdatagateway_sbe_v6_70.leg_last_px.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.leg_last_px.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.leg_last_px.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.leg_last_px.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.leg_last_px, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Last Qty

euronext_optiq_marketdatagateway_sbe_v6_70.leg_last_qty = {}

-- Size: Leg Last Qty
euronext_optiq_marketdatagateway_sbe_v6_70.leg_last_qty.size = 8

-- Parse: Leg Last Qty
euronext_optiq_marketdatagateway_sbe_v6_70.leg_last_qty.parse = TvbRange.le_uint64

-- Display: Leg Last Qty
euronext_optiq_marketdatagateway_sbe_v6_70.leg_last_qty.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Leg Last Qty: No Value"
  end

  return "Leg Last Qty: "..value
end

-- Dissect: Leg Last Qty
euronext_optiq_marketdatagateway_sbe_v6_70.leg_last_qty.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.leg_last_qty.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.leg_last_qty.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.leg_last_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.leg_last_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Price

euronext_optiq_marketdatagateway_sbe_v6_70.leg_price = {}

-- Size: Leg Price
euronext_optiq_marketdatagateway_sbe_v6_70.leg_price.size = 8

-- Parse: Leg Price
euronext_optiq_marketdatagateway_sbe_v6_70.leg_price.parse = TvbRange.le_int64

-- Display: Leg Price
euronext_optiq_marketdatagateway_sbe_v6_70.leg_price.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Leg Price: No Value"
  end

  return "Leg Price: "..value
end

-- Dissect: Leg Price
euronext_optiq_marketdatagateway_sbe_v6_70.leg_price.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.leg_price.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.leg_price.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.leg_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.leg_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Ratio

euronext_optiq_marketdatagateway_sbe_v6_70.leg_ratio = {}

-- Size: Leg Ratio
euronext_optiq_marketdatagateway_sbe_v6_70.leg_ratio.size = 4

-- Parse: Leg Ratio
euronext_optiq_marketdatagateway_sbe_v6_70.leg_ratio.parse = TvbRange.le_uint

-- Display: Leg Ratio
euronext_optiq_marketdatagateway_sbe_v6_70.leg_ratio.display = function(value)
  return "Leg Ratio: "..value
end

-- Dissect: Leg Ratio
euronext_optiq_marketdatagateway_sbe_v6_70.leg_ratio.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.leg_ratio.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.leg_ratio.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.leg_ratio.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.leg_ratio, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Symbol Index

euronext_optiq_marketdatagateway_sbe_v6_70.leg_symbol_index = {}

-- Size: Leg Symbol Index
euronext_optiq_marketdatagateway_sbe_v6_70.leg_symbol_index.size = 4

-- Parse: Leg Symbol Index
euronext_optiq_marketdatagateway_sbe_v6_70.leg_symbol_index.parse = TvbRange.le_uint

-- Display: Leg Symbol Index
euronext_optiq_marketdatagateway_sbe_v6_70.leg_symbol_index.display = function(value)
  return "Leg Symbol Index: "..value
end

-- Dissect: Leg Symbol Index
euronext_optiq_marketdatagateway_sbe_v6_70.leg_symbol_index.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.leg_symbol_index.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.leg_symbol_index.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.leg_symbol_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.leg_symbol_index, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lei Code

euronext_optiq_marketdatagateway_sbe_v6_70.lei_code = {}

-- Size: Lei Code
euronext_optiq_marketdatagateway_sbe_v6_70.lei_code.size = 20

-- Display: Lei Code
euronext_optiq_marketdatagateway_sbe_v6_70.lei_code.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Lei Code: No Value"
  end

  return "Lei Code: "..value
end

-- Dissect: Lei Code
euronext_optiq_marketdatagateway_sbe_v6_70.lei_code.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.lei_code.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.lei_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.lei_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Liquid Instrument Indicator

euronext_optiq_marketdatagateway_sbe_v6_70.liquid_instrument_indicator = {}

-- Size: Liquid Instrument Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.liquid_instrument_indicator.size = 1

-- Parse: Liquid Instrument Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.liquid_instrument_indicator.parse = TvbRange.uint

-- Display: Liquid Instrument Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.liquid_instrument_indicator.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Liquid Instrument Indicator: No Value"
  end

  return "Liquid Instrument Indicator: "..value
end

-- Dissect: Liquid Instrument Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.liquid_instrument_indicator.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.liquid_instrument_indicator.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.liquid_instrument_indicator.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.liquid_instrument_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.liquid_instrument_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Liquidation Level

euronext_optiq_marketdatagateway_sbe_v6_70.liquidation_level = {}

-- Size: Liquidation Level
euronext_optiq_marketdatagateway_sbe_v6_70.liquidation_level.size = 8

-- Parse: Liquidation Level
euronext_optiq_marketdatagateway_sbe_v6_70.liquidation_level.parse = TvbRange.le_int64

-- Display: Liquidation Level
euronext_optiq_marketdatagateway_sbe_v6_70.liquidation_level.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Liquidation Level: No Value"
  end

  return "Liquidation Level: "..value
end

-- Dissect: Liquidation Level
euronext_optiq_marketdatagateway_sbe_v6_70.liquidation_level.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.liquidation_level.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.liquidation_level.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.liquidation_level.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.liquidation_level, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Liquidation Time

euronext_optiq_marketdatagateway_sbe_v6_70.liquidation_time = {}

-- Size: Liquidation Time
euronext_optiq_marketdatagateway_sbe_v6_70.liquidation_time.size = 8

-- Parse: Liquidation Time
euronext_optiq_marketdatagateway_sbe_v6_70.liquidation_time.parse = TvbRange.le_uint64

-- Dissect: Liquidation Time
euronext_optiq_marketdatagateway_sbe_v6_70.liquidation_time.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.liquidation_time.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.liquidation_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.liquidation_time
  if euronext_optiq_marketdatagateway_sbe_v6_70.timestamp_format == 3 then field = omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.liquidation_time_utc end

  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Liquidation Time: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Long Instrument Name

euronext_optiq_marketdatagateway_sbe_v6_70.long_instrument_name = {}

-- Size: Long Instrument Name
euronext_optiq_marketdatagateway_sbe_v6_70.long_instrument_name.size = 250

-- Display: Long Instrument Name
euronext_optiq_marketdatagateway_sbe_v6_70.long_instrument_name.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Long Instrument Name: No Value"
  end

  return "Long Instrument Name: "..value
end

-- Dissect: Long Instrument Name
euronext_optiq_marketdatagateway_sbe_v6_70.long_instrument_name.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.long_instrument_name.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.long_instrument_name.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Long Instrument Name: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.long_instrument_name, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Long Issuer Name

euronext_optiq_marketdatagateway_sbe_v6_70.long_issuer_name = {}

-- Size: Long Issuer Name
euronext_optiq_marketdatagateway_sbe_v6_70.long_issuer_name.size = 250

-- Display: Long Issuer Name
euronext_optiq_marketdatagateway_sbe_v6_70.long_issuer_name.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Long Issuer Name: No Value"
  end

  return "Long Issuer Name: "..value
end

-- Dissect: Long Issuer Name
euronext_optiq_marketdatagateway_sbe_v6_70.long_issuer_name.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.long_issuer_name.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.long_issuer_name.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Long Issuer Name: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.long_issuer_name, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Long Mnemonic

euronext_optiq_marketdatagateway_sbe_v6_70.long_mnemonic = {}

-- Size: Long Mnemonic
euronext_optiq_marketdatagateway_sbe_v6_70.long_mnemonic.size = 6

-- Display: Long Mnemonic
euronext_optiq_marketdatagateway_sbe_v6_70.long_mnemonic.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Long Mnemonic: No Value"
  end

  return "Long Mnemonic: "..value
end

-- Dissect: Long Mnemonic
euronext_optiq_marketdatagateway_sbe_v6_70.long_mnemonic.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.long_mnemonic.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.long_mnemonic.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Long Mnemonic: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.long_mnemonic, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Long Trade Reference

euronext_optiq_marketdatagateway_sbe_v6_70.long_trade_reference = {}

-- Size: Long Trade Reference
euronext_optiq_marketdatagateway_sbe_v6_70.long_trade_reference.size = 52

-- Display: Long Trade Reference
euronext_optiq_marketdatagateway_sbe_v6_70.long_trade_reference.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Long Trade Reference: No Value"
  end

  return "Long Trade Reference: "..value
end

-- Dissect: Long Trade Reference
euronext_optiq_marketdatagateway_sbe_v6_70.long_trade_reference.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.long_trade_reference.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.long_trade_reference.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Long Trade Reference: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.long_trade_reference, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lot Multiplier

euronext_optiq_marketdatagateway_sbe_v6_70.lot_multiplier = {}

-- Size: Lot Multiplier
euronext_optiq_marketdatagateway_sbe_v6_70.lot_multiplier.size = 8

-- Parse: Lot Multiplier
euronext_optiq_marketdatagateway_sbe_v6_70.lot_multiplier.parse = TvbRange.le_uint64

-- Display: Lot Multiplier
euronext_optiq_marketdatagateway_sbe_v6_70.lot_multiplier.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Lot Multiplier: No Value"
  end

  return "Lot Multiplier: "..value
end

-- Dissect: Lot Multiplier
euronext_optiq_marketdatagateway_sbe_v6_70.lot_multiplier.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.lot_multiplier.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.lot_multiplier.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.lot_multiplier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.lot_multiplier, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lot Size

euronext_optiq_marketdatagateway_sbe_v6_70.lot_size = {}

-- Size: Lot Size
euronext_optiq_marketdatagateway_sbe_v6_70.lot_size.size = 8

-- Parse: Lot Size
euronext_optiq_marketdatagateway_sbe_v6_70.lot_size.parse = TvbRange.le_uint64

-- Display: Lot Size
euronext_optiq_marketdatagateway_sbe_v6_70.lot_size.display = function(value)
  return "Lot Size: "..value
end

-- Dissect: Lot Size
euronext_optiq_marketdatagateway_sbe_v6_70.lot_size.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.lot_size.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.lot_size.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.lot_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lot Size Optional: lotSize

euronext_optiq_marketdatagateway_sbe_v6_70.lot_size_optional = {}

-- Size: Lot Size Optional
euronext_optiq_marketdatagateway_sbe_v6_70.lot_size_optional.size = 8

-- Parse: Lot Size Optional
euronext_optiq_marketdatagateway_sbe_v6_70.lot_size_optional.parse = TvbRange.le_uint64

-- Display: Lot Size Optional
euronext_optiq_marketdatagateway_sbe_v6_70.lot_size_optional.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Lot Size Optional: No Value"
  end

  return "Lot Size Optional: "..value
end

-- Dissect: Lot Size Optional
euronext_optiq_marketdatagateway_sbe_v6_70.lot_size_optional.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.lot_size_optional.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.lot_size_optional.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.lot_size_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.lot_size_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Low Level

euronext_optiq_marketdatagateway_sbe_v6_70.low_level = {}

-- Size: Low Level
euronext_optiq_marketdatagateway_sbe_v6_70.low_level.size = 8

-- Parse: Low Level
euronext_optiq_marketdatagateway_sbe_v6_70.low_level.parse = TvbRange.le_int64

-- Display: Low Level
euronext_optiq_marketdatagateway_sbe_v6_70.low_level.display = function(value)
  return "Low Level: "..value
end

-- Dissect: Low Level
euronext_optiq_marketdatagateway_sbe_v6_70.low_level.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.low_level.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.low_level.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.low_level.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.low_level, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Low Time

euronext_optiq_marketdatagateway_sbe_v6_70.low_time = {}

-- Size: Low Time
euronext_optiq_marketdatagateway_sbe_v6_70.low_time.size = 8

-- Parse: Low Time
euronext_optiq_marketdatagateway_sbe_v6_70.low_time.parse = TvbRange.le_uint64

-- Dissect: Low Time
euronext_optiq_marketdatagateway_sbe_v6_70.low_time.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.low_time.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.low_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.low_time
  if euronext_optiq_marketdatagateway_sbe_v6_70.timestamp_format == 3 then field = omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.low_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Main Depositary

euronext_optiq_marketdatagateway_sbe_v6_70.main_depositary = {}

-- Size: Main Depositary
euronext_optiq_marketdatagateway_sbe_v6_70.main_depositary.size = 5

-- Display: Main Depositary
euronext_optiq_marketdatagateway_sbe_v6_70.main_depositary.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Main Depositary: No Value"
  end

  return "Main Depositary: "..value
end

-- Dissect: Main Depositary
euronext_optiq_marketdatagateway_sbe_v6_70.main_depositary.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.main_depositary.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.main_depositary.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Main Depositary: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.main_depositary, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Model

euronext_optiq_marketdatagateway_sbe_v6_70.market_model = {}

-- Size: Market Model
euronext_optiq_marketdatagateway_sbe_v6_70.market_model.size = 1

-- Parse: Market Model
euronext_optiq_marketdatagateway_sbe_v6_70.market_model.parse = TvbRange.uint

-- Display: Market Model
euronext_optiq_marketdatagateway_sbe_v6_70.market_model.display = function(value)
  if value == 1 then
    return "Market Model: Order Driven (1)"
  end
  if value == 2 then
    return "Market Model: Quote Driven (2)"
  end
  if value == 3 then
    return "Market Model: Ipo (3)"
  end
  if value == 4 then
    return "Market Model: Primary Market (4)"
  end
  if value == 5 then
    return "Market Model: Rfq (5)"
  end
  if value == 6 then
    return "Market Model: Conditional Uncrossing (6)"
  end
  if value == 255 then
    return "Market Model: No Value"
  end

  return "Market Model: Unknown("..value..")"
end

-- Dissect: Market Model
euronext_optiq_marketdatagateway_sbe_v6_70.market_model.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.market_model.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.market_model.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.market_model.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.market_model, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Of Reference Mic

euronext_optiq_marketdatagateway_sbe_v6_70.market_of_reference_mic = {}

-- Size: Market Of Reference Mic
euronext_optiq_marketdatagateway_sbe_v6_70.market_of_reference_mic.size = 4

-- Display: Market Of Reference Mic
euronext_optiq_marketdatagateway_sbe_v6_70.market_of_reference_mic.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Market Of Reference Mic: No Value"
  end

  return "Market Of Reference Mic: "..value
end

-- Dissect: Market Of Reference Mic
euronext_optiq_marketdatagateway_sbe_v6_70.market_of_reference_mic.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.market_of_reference_mic.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.market_of_reference_mic.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Market Of Reference Mic: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.market_of_reference_mic, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Maturity Date

euronext_optiq_marketdatagateway_sbe_v6_70.maturity_date = {}

-- Size: Maturity Date
euronext_optiq_marketdatagateway_sbe_v6_70.maturity_date.size = 8

-- Display: Maturity Date
euronext_optiq_marketdatagateway_sbe_v6_70.maturity_date.display = function(value)
  if #value < 8 then
    return "Maturity Date: "..value
  end

  return "Maturity Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Maturity Date
euronext_optiq_marketdatagateway_sbe_v6_70.maturity_date.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.maturity_date.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.maturity_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.maturity_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Maturity Date Optional: maturityDate

euronext_optiq_marketdatagateway_sbe_v6_70.maturity_date_optional = {}

-- Size: Maturity Date Optional
euronext_optiq_marketdatagateway_sbe_v6_70.maturity_date_optional.size = 8

-- Display: Maturity Date Optional
euronext_optiq_marketdatagateway_sbe_v6_70.maturity_date_optional.display = function(value)
  -- Check if field has value
  if value == '' then
    return "Maturity Date Optional: No Value"
  end

  if #value < 8 then
    return "Maturity Date Optional: "..value
  end

  return "Maturity Date Optional: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Maturity Date Optional
euronext_optiq_marketdatagateway_sbe_v6_70.maturity_date_optional.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.maturity_date_optional.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.maturity_date_optional.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Maturity Date Optional: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.maturity_date_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Max Order Amount Call

euronext_optiq_marketdatagateway_sbe_v6_70.max_order_amount_call = {}

-- Size: Max Order Amount Call
euronext_optiq_marketdatagateway_sbe_v6_70.max_order_amount_call.size = 8

-- Parse: Max Order Amount Call
euronext_optiq_marketdatagateway_sbe_v6_70.max_order_amount_call.parse = TvbRange.le_uint64

-- Display: Max Order Amount Call
euronext_optiq_marketdatagateway_sbe_v6_70.max_order_amount_call.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Max Order Amount Call: No Value"
  end

  return "Max Order Amount Call: "..value
end

-- Dissect: Max Order Amount Call
euronext_optiq_marketdatagateway_sbe_v6_70.max_order_amount_call.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.max_order_amount_call.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.max_order_amount_call.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.max_order_amount_call.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.max_order_amount_call, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Max Order Amount Continuous

euronext_optiq_marketdatagateway_sbe_v6_70.max_order_amount_continuous = {}

-- Size: Max Order Amount Continuous
euronext_optiq_marketdatagateway_sbe_v6_70.max_order_amount_continuous.size = 8

-- Parse: Max Order Amount Continuous
euronext_optiq_marketdatagateway_sbe_v6_70.max_order_amount_continuous.parse = TvbRange.le_uint64

-- Display: Max Order Amount Continuous
euronext_optiq_marketdatagateway_sbe_v6_70.max_order_amount_continuous.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Max Order Amount Continuous: No Value"
  end

  return "Max Order Amount Continuous: "..value
end

-- Dissect: Max Order Amount Continuous
euronext_optiq_marketdatagateway_sbe_v6_70.max_order_amount_continuous.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.max_order_amount_continuous.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.max_order_amount_continuous.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.max_order_amount_continuous.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.max_order_amount_continuous, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Max Order Quantity Call

euronext_optiq_marketdatagateway_sbe_v6_70.max_order_quantity_call = {}

-- Size: Max Order Quantity Call
euronext_optiq_marketdatagateway_sbe_v6_70.max_order_quantity_call.size = 8

-- Parse: Max Order Quantity Call
euronext_optiq_marketdatagateway_sbe_v6_70.max_order_quantity_call.parse = TvbRange.le_uint64

-- Display: Max Order Quantity Call
euronext_optiq_marketdatagateway_sbe_v6_70.max_order_quantity_call.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Max Order Quantity Call: No Value"
  end

  return "Max Order Quantity Call: "..value
end

-- Dissect: Max Order Quantity Call
euronext_optiq_marketdatagateway_sbe_v6_70.max_order_quantity_call.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.max_order_quantity_call.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.max_order_quantity_call.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.max_order_quantity_call.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.max_order_quantity_call, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Max Order Quantity Continuous

euronext_optiq_marketdatagateway_sbe_v6_70.max_order_quantity_continuous = {}

-- Size: Max Order Quantity Continuous
euronext_optiq_marketdatagateway_sbe_v6_70.max_order_quantity_continuous.size = 8

-- Parse: Max Order Quantity Continuous
euronext_optiq_marketdatagateway_sbe_v6_70.max_order_quantity_continuous.parse = TvbRange.le_uint64

-- Display: Max Order Quantity Continuous
euronext_optiq_marketdatagateway_sbe_v6_70.max_order_quantity_continuous.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Max Order Quantity Continuous: No Value"
  end

  return "Max Order Quantity Continuous: "..value
end

-- Dissect: Max Order Quantity Continuous
euronext_optiq_marketdatagateway_sbe_v6_70.max_order_quantity_continuous.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.max_order_quantity_continuous.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.max_order_quantity_continuous.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.max_order_quantity_continuous.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.max_order_quantity_continuous, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Maximum Decimals In Quantity

euronext_optiq_marketdatagateway_sbe_v6_70.maximum_decimals_in_quantity = {}

-- Size: Maximum Decimals In Quantity
euronext_optiq_marketdatagateway_sbe_v6_70.maximum_decimals_in_quantity.size = 1

-- Parse: Maximum Decimals In Quantity
euronext_optiq_marketdatagateway_sbe_v6_70.maximum_decimals_in_quantity.parse = TvbRange.uint

-- Display: Maximum Decimals In Quantity
euronext_optiq_marketdatagateway_sbe_v6_70.maximum_decimals_in_quantity.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Maximum Decimals In Quantity: No Value"
  end

  return "Maximum Decimals In Quantity: "..value
end

-- Dissect: Maximum Decimals In Quantity
euronext_optiq_marketdatagateway_sbe_v6_70.maximum_decimals_in_quantity.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.maximum_decimals_in_quantity.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.maximum_decimals_in_quantity.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.maximum_decimals_in_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.maximum_decimals_in_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Md Seq Num

euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num = {}

-- Size: Md Seq Num
euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num.size = 8

-- Parse: Md Seq Num
euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num.parse = TvbRange.le_uint64

-- Display: Md Seq Num
euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num.display = function(value)
  return "Md Seq Num: "..value
end

-- Dissect: Md Seq Num
euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.md_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Md Seq Num Optional: mDSeqNum

euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num_optional = {}

-- Size: Md Seq Num Optional
euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num_optional.size = 8

-- Parse: Md Seq Num Optional
euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num_optional.parse = TvbRange.le_uint64

-- Display: Md Seq Num Optional
euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num_optional.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Md Seq Num Optional: No Value"
  end

  return "Md Seq Num Optional: "..value
end

-- Dissect: Md Seq Num Optional
euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num_optional.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num_optional.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num_optional.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.md_seq_num_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Price Notation

euronext_optiq_marketdatagateway_sbe_v6_70.message_price_notation = {}

-- Size: Message Price Notation
euronext_optiq_marketdatagateway_sbe_v6_70.message_price_notation.size = 1

-- Parse: Message Price Notation
euronext_optiq_marketdatagateway_sbe_v6_70.message_price_notation.parse = TvbRange.uint

-- Display: Message Price Notation
euronext_optiq_marketdatagateway_sbe_v6_70.message_price_notation.display = function(value)
  if value == 1 then
    return "Message Price Notation: Price (1)"
  end
  if value == 2 then
    return "Message Price Notation: Spread In Basis Points (2)"
  end
  if value == 3 then
    return "Message Price Notation: Spread (3)"
  end
  if value == 255 then
    return "Message Price Notation: No Value"
  end

  return "Message Price Notation: Unknown("..value..")"
end

-- Dissect: Message Price Notation
euronext_optiq_marketdatagateway_sbe_v6_70.message_price_notation.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.message_price_notation.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.message_price_notation.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.message_price_notation.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.message_price_notation, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mic

euronext_optiq_marketdatagateway_sbe_v6_70.mic = {}

-- Size: Mic
euronext_optiq_marketdatagateway_sbe_v6_70.mic.size = 4

-- Display: Mic
euronext_optiq_marketdatagateway_sbe_v6_70.mic.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Mic: No Value"
  end

  return "Mic: "..value
end

-- Dissect: Mic
euronext_optiq_marketdatagateway_sbe_v6_70.mic.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.mic.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.mic.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mic, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mic List

euronext_optiq_marketdatagateway_sbe_v6_70.mic_list = {}

-- Size: Mic List
euronext_optiq_marketdatagateway_sbe_v6_70.mic_list.size = 20

-- Display: Mic List
euronext_optiq_marketdatagateway_sbe_v6_70.mic_list.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Mic List: No Value"
  end

  return "Mic List: "..value
end

-- Dissect: Mic List
euronext_optiq_marketdatagateway_sbe_v6_70.mic_list.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.mic_list.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.mic_list.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Mic List: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mic_list, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mic Optional: mIC

euronext_optiq_marketdatagateway_sbe_v6_70.mic_optional = {}

-- Size: Mic Optional
euronext_optiq_marketdatagateway_sbe_v6_70.mic_optional.size = 4

-- Display: Mic Optional
euronext_optiq_marketdatagateway_sbe_v6_70.mic_optional.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Mic Optional: No Value"
  end

  return "Mic Optional: "..value
end

-- Dissect: Mic Optional
euronext_optiq_marketdatagateway_sbe_v6_70.mic_optional.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.mic_optional.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.mic_optional.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Mic Optional: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mic_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mifid Clearing Flag

euronext_optiq_marketdatagateway_sbe_v6_70.mifid_clearing_flag = {}

-- Size: Mifid Clearing Flag
euronext_optiq_marketdatagateway_sbe_v6_70.mifid_clearing_flag.size = 5

-- Display: Mifid Clearing Flag
euronext_optiq_marketdatagateway_sbe_v6_70.mifid_clearing_flag.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Mifid Clearing Flag: No Value"
  end

  return "Mifid Clearing Flag: "..value
end

-- Dissect: Mifid Clearing Flag
euronext_optiq_marketdatagateway_sbe_v6_70.mifid_clearing_flag.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_clearing_flag.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_clearing_flag.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Mifid Clearing Flag: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mifid_clearing_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mifid Currency

euronext_optiq_marketdatagateway_sbe_v6_70.mifid_currency = {}

-- Size: Mifid Currency
euronext_optiq_marketdatagateway_sbe_v6_70.mifid_currency.size = 3

-- Display: Mifid Currency
euronext_optiq_marketdatagateway_sbe_v6_70.mifid_currency.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Mifid Currency: No Value"
  end

  return "Mifid Currency: "..value
end

-- Dissect: Mifid Currency
euronext_optiq_marketdatagateway_sbe_v6_70.mifid_currency.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_currency.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_currency.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Mifid Currency: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mifid_currency, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mifid Emission Allowance Type

euronext_optiq_marketdatagateway_sbe_v6_70.mifid_emission_allowance_type = {}

-- Size: Mifid Emission Allowance Type
euronext_optiq_marketdatagateway_sbe_v6_70.mifid_emission_allowance_type.size = 4

-- Display: Mifid Emission Allowance Type
euronext_optiq_marketdatagateway_sbe_v6_70.mifid_emission_allowance_type.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Mifid Emission Allowance Type: No Value"
  end

  return "Mifid Emission Allowance Type: "..value
end

-- Dissect: Mifid Emission Allowance Type
euronext_optiq_marketdatagateway_sbe_v6_70.mifid_emission_allowance_type.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_emission_allowance_type.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_emission_allowance_type.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Mifid Emission Allowance Type: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mifid_emission_allowance_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mifid Execution Id

euronext_optiq_marketdatagateway_sbe_v6_70.mifid_execution_id = {}

-- Size: Mifid Execution Id
euronext_optiq_marketdatagateway_sbe_v6_70.mifid_execution_id.size = 52

-- Display: Mifid Execution Id
euronext_optiq_marketdatagateway_sbe_v6_70.mifid_execution_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Mifid Execution Id: No Value"
  end

  return "Mifid Execution Id: "..value
end

-- Dissect: Mifid Execution Id
euronext_optiq_marketdatagateway_sbe_v6_70.mifid_execution_id.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_execution_id.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_execution_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mifid_execution_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mifid Instrument Id

euronext_optiq_marketdatagateway_sbe_v6_70.mifid_instrument_id = {}

-- Size: Mifid Instrument Id
euronext_optiq_marketdatagateway_sbe_v6_70.mifid_instrument_id.size = 12

-- Display: Mifid Instrument Id
euronext_optiq_marketdatagateway_sbe_v6_70.mifid_instrument_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Mifid Instrument Id: No Value"
  end

  return "Mifid Instrument Id: "..value
end

-- Dissect: Mifid Instrument Id
euronext_optiq_marketdatagateway_sbe_v6_70.mifid_instrument_id.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_instrument_id.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_instrument_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mifid_instrument_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mifid Instrument Id Optional: mifidInstrumentID

euronext_optiq_marketdatagateway_sbe_v6_70.mifid_instrument_id_optional = {}

-- Size: Mifid Instrument Id Optional
euronext_optiq_marketdatagateway_sbe_v6_70.mifid_instrument_id_optional.size = 12

-- Display: Mifid Instrument Id Optional
euronext_optiq_marketdatagateway_sbe_v6_70.mifid_instrument_id_optional.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Mifid Instrument Id Optional: No Value"
  end

  return "Mifid Instrument Id Optional: "..value
end

-- Dissect: Mifid Instrument Id Optional
euronext_optiq_marketdatagateway_sbe_v6_70.mifid_instrument_id_optional.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_instrument_id_optional.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_instrument_id_optional.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Mifid Instrument Id Optional: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mifid_instrument_id_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mifid Instrument Id Type

euronext_optiq_marketdatagateway_sbe_v6_70.mifid_instrument_id_type = {}

-- Size: Mifid Instrument Id Type
euronext_optiq_marketdatagateway_sbe_v6_70.mifid_instrument_id_type.size = 4

-- Display: Mifid Instrument Id Type
euronext_optiq_marketdatagateway_sbe_v6_70.mifid_instrument_id_type.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Mifid Instrument Id Type: No Value"
  end

  return "Mifid Instrument Id Type: "..value
end

-- Dissect: Mifid Instrument Id Type
euronext_optiq_marketdatagateway_sbe_v6_70.mifid_instrument_id_type.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_instrument_id_type.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_instrument_id_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mifid_instrument_id_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mifid Instrument Id Type Optional: mifidInstrumentIdType

euronext_optiq_marketdatagateway_sbe_v6_70.mifid_instrument_id_type_optional = {}

-- Size: Mifid Instrument Id Type Optional
euronext_optiq_marketdatagateway_sbe_v6_70.mifid_instrument_id_type_optional.size = 4

-- Display: Mifid Instrument Id Type Optional
euronext_optiq_marketdatagateway_sbe_v6_70.mifid_instrument_id_type_optional.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Mifid Instrument Id Type Optional: No Value"
  end

  return "Mifid Instrument Id Type Optional: "..value
end

-- Dissect: Mifid Instrument Id Type Optional
euronext_optiq_marketdatagateway_sbe_v6_70.mifid_instrument_id_type_optional.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_instrument_id_type_optional.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_instrument_id_type_optional.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Mifid Instrument Id Type Optional: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mifid_instrument_id_type_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mifid Notional Amount

euronext_optiq_marketdatagateway_sbe_v6_70.mifid_notional_amount = {}

-- Size: Mifid Notional Amount
euronext_optiq_marketdatagateway_sbe_v6_70.mifid_notional_amount.size = 20

-- Display: Mifid Notional Amount
euronext_optiq_marketdatagateway_sbe_v6_70.mifid_notional_amount.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Mifid Notional Amount: No Value"
  end

  return "Mifid Notional Amount: "..value
end

-- Dissect: Mifid Notional Amount
euronext_optiq_marketdatagateway_sbe_v6_70.mifid_notional_amount.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_notional_amount.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_notional_amount.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Mifid Notional Amount: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mifid_notional_amount, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mifid Price

euronext_optiq_marketdatagateway_sbe_v6_70.mifid_price = {}

-- Size: Mifid Price
euronext_optiq_marketdatagateway_sbe_v6_70.mifid_price.size = 20

-- Display: Mifid Price
euronext_optiq_marketdatagateway_sbe_v6_70.mifid_price.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Mifid Price: No Value"
  end

  return "Mifid Price: "..value
end

-- Dissect: Mifid Price
euronext_optiq_marketdatagateway_sbe_v6_70.mifid_price.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_price.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mifid_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mifid Price Notation

euronext_optiq_marketdatagateway_sbe_v6_70.mifid_price_notation = {}

-- Size: Mifid Price Notation
euronext_optiq_marketdatagateway_sbe_v6_70.mifid_price_notation.size = 4

-- Display: Mifid Price Notation
euronext_optiq_marketdatagateway_sbe_v6_70.mifid_price_notation.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Mifid Price Notation: No Value"
  end

  return "Mifid Price Notation: "..value
end

-- Dissect: Mifid Price Notation
euronext_optiq_marketdatagateway_sbe_v6_70.mifid_price_notation.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_price_notation.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_price_notation.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Mifid Price Notation: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mifid_price_notation, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mifid Price Optional: mifidPrice

euronext_optiq_marketdatagateway_sbe_v6_70.mifid_price_optional = {}

-- Size: Mifid Price Optional
euronext_optiq_marketdatagateway_sbe_v6_70.mifid_price_optional.size = 20

-- Display: Mifid Price Optional
euronext_optiq_marketdatagateway_sbe_v6_70.mifid_price_optional.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Mifid Price Optional: No Value"
  end

  return "Mifid Price Optional: "..value
end

-- Dissect: Mifid Price Optional
euronext_optiq_marketdatagateway_sbe_v6_70.mifid_price_optional.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_price_optional.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_price_optional.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Mifid Price Optional: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mifid_price_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mifid Qty In Msrmt Unit Notation

euronext_optiq_marketdatagateway_sbe_v6_70.mifid_qty_in_msrmt_unit_notation = {}

-- Size: Mifid Qty In Msrmt Unit Notation
euronext_optiq_marketdatagateway_sbe_v6_70.mifid_qty_in_msrmt_unit_notation.size = 25

-- Display: Mifid Qty In Msrmt Unit Notation
euronext_optiq_marketdatagateway_sbe_v6_70.mifid_qty_in_msrmt_unit_notation.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Mifid Qty In Msrmt Unit Notation: No Value"
  end

  return "Mifid Qty In Msrmt Unit Notation: "..value
end

-- Dissect: Mifid Qty In Msrmt Unit Notation
euronext_optiq_marketdatagateway_sbe_v6_70.mifid_qty_in_msrmt_unit_notation.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_qty_in_msrmt_unit_notation.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_qty_in_msrmt_unit_notation.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Mifid Qty In Msrmt Unit Notation: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mifid_qty_in_msrmt_unit_notation, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mifid Quantity

euronext_optiq_marketdatagateway_sbe_v6_70.mifid_quantity = {}

-- Size: Mifid Quantity
euronext_optiq_marketdatagateway_sbe_v6_70.mifid_quantity.size = 20

-- Display: Mifid Quantity
euronext_optiq_marketdatagateway_sbe_v6_70.mifid_quantity.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Mifid Quantity: No Value"
  end

  return "Mifid Quantity: "..value
end

-- Dissect: Mifid Quantity
euronext_optiq_marketdatagateway_sbe_v6_70.mifid_quantity.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_quantity.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mifid_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mifid Quantity Measurement Unit

euronext_optiq_marketdatagateway_sbe_v6_70.mifid_quantity_measurement_unit = {}

-- Size: Mifid Quantity Measurement Unit
euronext_optiq_marketdatagateway_sbe_v6_70.mifid_quantity_measurement_unit.size = 20

-- Display: Mifid Quantity Measurement Unit
euronext_optiq_marketdatagateway_sbe_v6_70.mifid_quantity_measurement_unit.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Mifid Quantity Measurement Unit: No Value"
  end

  return "Mifid Quantity Measurement Unit: "..value
end

-- Dissect: Mifid Quantity Measurement Unit
euronext_optiq_marketdatagateway_sbe_v6_70.mifid_quantity_measurement_unit.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_quantity_measurement_unit.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_quantity_measurement_unit.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Mifid Quantity Measurement Unit: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mifid_quantity_measurement_unit, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mifid Transaction Id

euronext_optiq_marketdatagateway_sbe_v6_70.mifid_transaction_id = {}

-- Size: Mifid Transaction Id
euronext_optiq_marketdatagateway_sbe_v6_70.mifid_transaction_id.size = 52

-- Display: Mifid Transaction Id
euronext_optiq_marketdatagateway_sbe_v6_70.mifid_transaction_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Mifid Transaction Id: No Value"
  end

  return "Mifid Transaction Id: "..value
end

-- Dissect: Mifid Transaction Id
euronext_optiq_marketdatagateway_sbe_v6_70.mifid_transaction_id.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_transaction_id.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_transaction_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mifid_transaction_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mifidii Liquid Flag

euronext_optiq_marketdatagateway_sbe_v6_70.mifidii_liquid_flag = {}

-- Size: Mifidii Liquid Flag
euronext_optiq_marketdatagateway_sbe_v6_70.mifidii_liquid_flag.size = 1

-- Parse: Mifidii Liquid Flag
euronext_optiq_marketdatagateway_sbe_v6_70.mifidii_liquid_flag.parse = TvbRange.uint

-- Display: Mifidii Liquid Flag
euronext_optiq_marketdatagateway_sbe_v6_70.mifidii_liquid_flag.display = function(value)
  return "Mifidii Liquid Flag: "..value
end

-- Dissect: Mifidii Liquid Flag
euronext_optiq_marketdatagateway_sbe_v6_70.mifidii_liquid_flag.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.mifidii_liquid_flag.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.mifidii_liquid_flag.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.mifidii_liquid_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mifidii_liquid_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Minimum Amount

euronext_optiq_marketdatagateway_sbe_v6_70.minimum_amount = {}

-- Size: Minimum Amount
euronext_optiq_marketdatagateway_sbe_v6_70.minimum_amount.size = 8

-- Parse: Minimum Amount
euronext_optiq_marketdatagateway_sbe_v6_70.minimum_amount.parse = TvbRange.le_int64

-- Display: Minimum Amount
euronext_optiq_marketdatagateway_sbe_v6_70.minimum_amount.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Minimum Amount: No Value"
  end

  return "Minimum Amount: "..value
end

-- Dissect: Minimum Amount
euronext_optiq_marketdatagateway_sbe_v6_70.minimum_amount.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.minimum_amount.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.minimum_amount.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.minimum_amount.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.minimum_amount, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Missing Price

euronext_optiq_marketdatagateway_sbe_v6_70.missing_price = {}

-- Size: Missing Price
euronext_optiq_marketdatagateway_sbe_v6_70.missing_price.size = 4

-- Display: Missing Price
euronext_optiq_marketdatagateway_sbe_v6_70.missing_price.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Missing Price: No Value"
  end

  return "Missing Price: "..value
end

-- Dissect: Missing Price
euronext_optiq_marketdatagateway_sbe_v6_70.missing_price.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.missing_price.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.missing_price.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Missing Price: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.missing_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mmt Agency Cross Trade Indicator

euronext_optiq_marketdatagateway_sbe_v6_70.mmt_agency_cross_trade_indicator = {}

-- Size: Mmt Agency Cross Trade Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_agency_cross_trade_indicator.size = 4

-- Display: Mmt Agency Cross Trade Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_agency_cross_trade_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Mmt Agency Cross Trade Indicator: No Value"
  end

  return "Mmt Agency Cross Trade Indicator: "..value
end

-- Dissect: Mmt Agency Cross Trade Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_agency_cross_trade_indicator.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_agency_cross_trade_indicator.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_agency_cross_trade_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Mmt Agency Cross Trade Indicator: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mmt_agency_cross_trade_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mmt Algorithmic Indicator

euronext_optiq_marketdatagateway_sbe_v6_70.mmt_algorithmic_indicator = {}

-- Size: Mmt Algorithmic Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_algorithmic_indicator.size = 4

-- Display: Mmt Algorithmic Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_algorithmic_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Mmt Algorithmic Indicator: No Value"
  end

  return "Mmt Algorithmic Indicator: "..value
end

-- Dissect: Mmt Algorithmic Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_algorithmic_indicator.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_algorithmic_indicator.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_algorithmic_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Mmt Algorithmic Indicator: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mmt_algorithmic_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mmt Benchmark Indicator

euronext_optiq_marketdatagateway_sbe_v6_70.mmt_benchmark_indicator = {}

-- Size: Mmt Benchmark Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_benchmark_indicator.size = 4

-- Display: Mmt Benchmark Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_benchmark_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Mmt Benchmark Indicator: No Value"
  end

  return "Mmt Benchmark Indicator: "..value
end

-- Dissect: Mmt Benchmark Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_benchmark_indicator.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_benchmark_indicator.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_benchmark_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Mmt Benchmark Indicator: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mmt_benchmark_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mmt Contingent Transaction Indicator

euronext_optiq_marketdatagateway_sbe_v6_70.mmt_contingent_transaction_indicator = {}

-- Size: Mmt Contingent Transaction Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_contingent_transaction_indicator.size = 4

-- Display: Mmt Contingent Transaction Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_contingent_transaction_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Mmt Contingent Transaction Indicator: No Value"
  end

  return "Mmt Contingent Transaction Indicator: "..value
end

-- Dissect: Mmt Contingent Transaction Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_contingent_transaction_indicator.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_contingent_transaction_indicator.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_contingent_transaction_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Mmt Contingent Transaction Indicator: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mmt_contingent_transaction_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mmt Contributionto Price

euronext_optiq_marketdatagateway_sbe_v6_70.mmt_contributionto_price = {}

-- Size: Mmt Contributionto Price
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_contributionto_price.size = 4

-- Display: Mmt Contributionto Price
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_contributionto_price.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Mmt Contributionto Price: No Value"
  end

  return "Mmt Contributionto Price: "..value
end

-- Dissect: Mmt Contributionto Price
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_contributionto_price.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_contributionto_price.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_contributionto_price.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Mmt Contributionto Price: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mmt_contributionto_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mmt Duplicative Indicator

euronext_optiq_marketdatagateway_sbe_v6_70.mmt_duplicative_indicator = {}

-- Size: Mmt Duplicative Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_duplicative_indicator.size = 4

-- Display: Mmt Duplicative Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_duplicative_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Mmt Duplicative Indicator: No Value"
  end

  return "Mmt Duplicative Indicator: "..value
end

-- Dissect: Mmt Duplicative Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_duplicative_indicator.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_duplicative_indicator.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_duplicative_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Mmt Duplicative Indicator: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mmt_duplicative_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mmt Market Mechanism

euronext_optiq_marketdatagateway_sbe_v6_70.mmt_market_mechanism = {}

-- Size: Mmt Market Mechanism
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_market_mechanism.size = 1

-- Parse: Mmt Market Mechanism
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_market_mechanism.parse = TvbRange.uint

-- Display: Mmt Market Mechanism
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_market_mechanism.display = function(value)
  if value == 1 then
    return "Mmt Market Mechanism: Central Limit Order Book (1)"
  end
  if value == 2 then
    return "Mmt Market Mechanism: Quote Driven Market (2)"
  end
  if value == 3 then
    return "Mmt Market Mechanism: Dark Order Book (3)"
  end
  if value == 4 then
    return "Mmt Market Mechanism: Off Book Including Voice Or Messaging Trading (4)"
  end
  if value == 5 then
    return "Mmt Market Mechanism: Periodic Auction Equal Uncrossing (5)"
  end
  if value == 6 then
    return "Mmt Market Mechanism: Request For Quotes (6)"
  end
  if value == 8 then
    return "Mmt Market Mechanism: Hybrid System (8)"
  end
  if value == 9 then
    return "Mmt Market Mechanism: Any Other Excluding Hybrid (9)"
  end
  if value == 255 then
    return "Mmt Market Mechanism: No Value"
  end

  return "Mmt Market Mechanism: Unknown("..value..")"
end

-- Dissect: Mmt Market Mechanism
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_market_mechanism.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_market_mechanism.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_market_mechanism.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_market_mechanism.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mmt_market_mechanism, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mmt Modification Indicator

euronext_optiq_marketdatagateway_sbe_v6_70.mmt_modification_indicator = {}

-- Size: Mmt Modification Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_modification_indicator.size = 4

-- Display: Mmt Modification Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_modification_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Mmt Modification Indicator: No Value"
  end

  return "Mmt Modification Indicator: "..value
end

-- Dissect: Mmt Modification Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_modification_indicator.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_modification_indicator.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_modification_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mmt_modification_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mmt Modification Indicator Optional: mMTModificationIndicator

euronext_optiq_marketdatagateway_sbe_v6_70.mmt_modification_indicator_optional = {}

-- Size: Mmt Modification Indicator Optional
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_modification_indicator_optional.size = 4

-- Display: Mmt Modification Indicator Optional
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_modification_indicator_optional.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Mmt Modification Indicator Optional: No Value"
  end

  return "Mmt Modification Indicator Optional: "..value
end

-- Dissect: Mmt Modification Indicator Optional
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_modification_indicator_optional.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_modification_indicator_optional.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_modification_indicator_optional.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Mmt Modification Indicator Optional: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mmt_modification_indicator_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mmt Negotiation Indicator

euronext_optiq_marketdatagateway_sbe_v6_70.mmt_negotiation_indicator = {}

-- Size: Mmt Negotiation Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_negotiation_indicator.size = 4

-- Display: Mmt Negotiation Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_negotiation_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Mmt Negotiation Indicator: No Value"
  end

  return "Mmt Negotiation Indicator: "..value
end

-- Dissect: Mmt Negotiation Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_negotiation_indicator.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_negotiation_indicator.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_negotiation_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Mmt Negotiation Indicator: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mmt_negotiation_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mmt Off Book Automated Indicator

euronext_optiq_marketdatagateway_sbe_v6_70.mmt_off_book_automated_indicator = {}

-- Size: Mmt Off Book Automated Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_off_book_automated_indicator.size = 1

-- Display: Mmt Off Book Automated Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_off_book_automated_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Mmt Off Book Automated Indicator: No Value"
  end

  if value == "M" then
    return "Mmt Off Book Automated Indicator: Off Book Non Automated (M)"
  end
  if value == "Q" then
    return "Mmt Off Book Automated Indicator: Off Book Automated (Q)"
  end
  if value == "-" then
    return "Mmt Off Book Automated Indicator: Unspecified Or Does Not Apply (-)"
  end
  if value == 0 then
    return "Mmt Off Book Automated Indicator: No Value"
  end

  return "Mmt Off Book Automated Indicator: Unknown("..value..")"
end

-- Dissect: Mmt Off Book Automated Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_off_book_automated_indicator.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_off_book_automated_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_off_book_automated_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Mmt Off Book Automated Indicator: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mmt_off_book_automated_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mmt Portfolio Transaction Indicator

euronext_optiq_marketdatagateway_sbe_v6_70.mmt_portfolio_transaction_indicator = {}

-- Size: Mmt Portfolio Transaction Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_portfolio_transaction_indicator.size = 4

-- Display: Mmt Portfolio Transaction Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_portfolio_transaction_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Mmt Portfolio Transaction Indicator: No Value"
  end

  return "Mmt Portfolio Transaction Indicator: "..value
end

-- Dissect: Mmt Portfolio Transaction Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_portfolio_transaction_indicator.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_portfolio_transaction_indicator.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_portfolio_transaction_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Mmt Portfolio Transaction Indicator: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mmt_portfolio_transaction_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mmt Post Trade Deferral

euronext_optiq_marketdatagateway_sbe_v6_70.mmt_post_trade_deferral = {}

-- Size: Mmt Post Trade Deferral
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_post_trade_deferral.size = 4

-- Display: Mmt Post Trade Deferral
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_post_trade_deferral.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Mmt Post Trade Deferral: No Value"
  end

  return "Mmt Post Trade Deferral: "..value
end

-- Dissect: Mmt Post Trade Deferral
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_post_trade_deferral.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_post_trade_deferral.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_post_trade_deferral.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Mmt Post Trade Deferral: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mmt_post_trade_deferral, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mmt Pre Trade Transparency Waiver Relatedto Sizeand Scale

euronext_optiq_marketdatagateway_sbe_v6_70.mmt_pre_trade_transparency_waiver_relatedto_sizeand_scale = {}

-- Size: Mmt Pre Trade Transparency Waiver Relatedto Sizeand Scale
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_pre_trade_transparency_waiver_relatedto_sizeand_scale.size = 4

-- Display: Mmt Pre Trade Transparency Waiver Relatedto Sizeand Scale
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_pre_trade_transparency_waiver_relatedto_sizeand_scale.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Mmt Pre Trade Transparency Waiver Relatedto Sizeand Scale: No Value"
  end

  return "Mmt Pre Trade Transparency Waiver Relatedto Sizeand Scale: "..value
end

-- Dissect: Mmt Pre Trade Transparency Waiver Relatedto Sizeand Scale
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_pre_trade_transparency_waiver_relatedto_sizeand_scale.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_pre_trade_transparency_waiver_relatedto_sizeand_scale.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_pre_trade_transparency_waiver_relatedto_sizeand_scale.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Mmt Pre Trade Transparency Waiver Relatedto Sizeand Scale: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mmt_pre_trade_transparency_waiver_relatedto_sizeand_scale, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mmt Publication Mode

euronext_optiq_marketdatagateway_sbe_v6_70.mmt_publication_mode = {}

-- Size: Mmt Publication Mode
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_publication_mode.size = 4

-- Display: Mmt Publication Mode
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_publication_mode.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Mmt Publication Mode: No Value"
  end

  return "Mmt Publication Mode: "..value
end

-- Dissect: Mmt Publication Mode
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_publication_mode.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_publication_mode.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_publication_mode.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Mmt Publication Mode: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mmt_publication_mode, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mmt Publication Mode Illiquid

euronext_optiq_marketdatagateway_sbe_v6_70.mmt_publication_mode_illiquid = {}

-- Size: Mmt Publication Mode Illiquid
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_publication_mode_illiquid.size = 4

-- Display: Mmt Publication Mode Illiquid
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_publication_mode_illiquid.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Mmt Publication Mode Illiquid: No Value"
  end

  return "Mmt Publication Mode Illiquid: "..value
end

-- Dissect: Mmt Publication Mode Illiquid
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_publication_mode_illiquid.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_publication_mode_illiquid.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_publication_mode_illiquid.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Mmt Publication Mode Illiquid: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mmt_publication_mode_illiquid, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mmt Publication Mode Size Specific

euronext_optiq_marketdatagateway_sbe_v6_70.mmt_publication_mode_size_specific = {}

-- Size: Mmt Publication Mode Size Specific
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_publication_mode_size_specific.size = 4

-- Display: Mmt Publication Mode Size Specific
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_publication_mode_size_specific.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Mmt Publication Mode Size Specific: No Value"
  end

  return "Mmt Publication Mode Size Specific: "..value
end

-- Dissect: Mmt Publication Mode Size Specific
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_publication_mode_size_specific.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_publication_mode_size_specific.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_publication_mode_size_specific.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Mmt Publication Mode Size Specific: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mmt_publication_mode_size_specific, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mmt Special Dividend Indicator

euronext_optiq_marketdatagateway_sbe_v6_70.mmt_special_dividend_indicator = {}

-- Size: Mmt Special Dividend Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_special_dividend_indicator.size = 4

-- Display: Mmt Special Dividend Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_special_dividend_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Mmt Special Dividend Indicator: No Value"
  end

  return "Mmt Special Dividend Indicator: "..value
end

-- Dissect: Mmt Special Dividend Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_special_dividend_indicator.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_special_dividend_indicator.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_special_dividend_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Mmt Special Dividend Indicator: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mmt_special_dividend_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mmt Trading Mode

euronext_optiq_marketdatagateway_sbe_v6_70.mmt_trading_mode = {}

-- Size: Mmt Trading Mode
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_trading_mode.size = 1

-- Display: Mmt Trading Mode
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_trading_mode.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Mmt Trading Mode: No Value"
  end

  if value == "1" then
    return "Mmt Trading Mode: Undefined Auction Equal Uncrossing (1)"
  end
  if value == "2" then
    return "Mmt Trading Mode: Continuous Trading (2)"
  end
  if value == "3" then
    return "Mmt Trading Mode: At Market Close Trading (3)"
  end
  if value == "4" then
    return "Mmt Trading Mode: Out Of Main Session Trading (4)"
  end
  if value == "5" then
    return "Mmt Trading Mode: Trade Reporting On Exchange (5)"
  end
  if value == "6" then
    return "Mmt Trading Mode: Trade Reporting Off Exchange (6)"
  end
  if value == "7" then
    return "Mmt Trading Mode: Trade Reporting Systematic Internaliser (7)"
  end
  if value == "I" then
    return "Mmt Trading Mode: Scheduled Intraday Auction Equal Uncrossing (I)"
  end
  if value == "K" then
    return "Mmt Trading Mode: Scheduled Closing Auction Equal Uncrossing (K)"
  end
  if value == "O" then
    return "Mmt Trading Mode: Scheduled Opening Auction Equal Uncrossing (O)"
  end
  if value == "U" then
    return "Mmt Trading Mode: Unscheduled Auction Equal Uncrossing (U)"
  end
  if value == "P" then
    return "Mmt Trading Mode: On Demand Auction Equal Frequent Batched Auction (P)"
  end
  if value == 0 then
    return "Mmt Trading Mode: No Value"
  end

  return "Mmt Trading Mode: Unknown("..value..")"
end

-- Dissect: Mmt Trading Mode
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_trading_mode.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_trading_mode.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_trading_mode.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Mmt Trading Mode: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mmt_trading_mode, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mmt Transaction Category

euronext_optiq_marketdatagateway_sbe_v6_70.mmt_transaction_category = {}

-- Size: Mmt Transaction Category
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_transaction_category.size = 4

-- Display: Mmt Transaction Category
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_transaction_category.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Mmt Transaction Category: No Value"
  end

  return "Mmt Transaction Category: "..value
end

-- Dissect: Mmt Transaction Category
euronext_optiq_marketdatagateway_sbe_v6_70.mmt_transaction_category.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_transaction_category.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_transaction_category.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Mmt Transaction Category: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mmt_transaction_category, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mnemonic

euronext_optiq_marketdatagateway_sbe_v6_70.mnemonic = {}

-- Size: Mnemonic
euronext_optiq_marketdatagateway_sbe_v6_70.mnemonic.size = 5

-- Display: Mnemonic
euronext_optiq_marketdatagateway_sbe_v6_70.mnemonic.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Mnemonic: No Value"
  end

  return "Mnemonic: "..value
end

-- Dissect: Mnemonic
euronext_optiq_marketdatagateway_sbe_v6_70.mnemonic.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.mnemonic.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.mnemonic.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Mnemonic: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mnemonic, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mother Stock Isin

euronext_optiq_marketdatagateway_sbe_v6_70.mother_stock_isin = {}

-- Size: Mother Stock Isin
euronext_optiq_marketdatagateway_sbe_v6_70.mother_stock_isin.size = 12

-- Display: Mother Stock Isin
euronext_optiq_marketdatagateway_sbe_v6_70.mother_stock_isin.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Mother Stock Isin: No Value"
  end

  return "Mother Stock Isin: "..value
end

-- Dissect: Mother Stock Isin
euronext_optiq_marketdatagateway_sbe_v6_70.mother_stock_isin.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.mother_stock_isin.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.mother_stock_isin.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Mother Stock Isin: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mother_stock_isin, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Nav Bid Price

euronext_optiq_marketdatagateway_sbe_v6_70.nav_bid_price = {}

-- Size: Nav Bid Price
euronext_optiq_marketdatagateway_sbe_v6_70.nav_bid_price.size = 8

-- Parse: Nav Bid Price
euronext_optiq_marketdatagateway_sbe_v6_70.nav_bid_price.parse = TvbRange.le_int64

-- Display: Nav Bid Price
euronext_optiq_marketdatagateway_sbe_v6_70.nav_bid_price.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Nav Bid Price: No Value"
  end

  return "Nav Bid Price: "..value
end

-- Dissect: Nav Bid Price
euronext_optiq_marketdatagateway_sbe_v6_70.nav_bid_price.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.nav_bid_price.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.nav_bid_price.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.nav_bid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.nav_bid_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Nav Offer Price

euronext_optiq_marketdatagateway_sbe_v6_70.nav_offer_price = {}

-- Size: Nav Offer Price
euronext_optiq_marketdatagateway_sbe_v6_70.nav_offer_price.size = 8

-- Parse: Nav Offer Price
euronext_optiq_marketdatagateway_sbe_v6_70.nav_offer_price.parse = TvbRange.le_int64

-- Display: Nav Offer Price
euronext_optiq_marketdatagateway_sbe_v6_70.nav_offer_price.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Nav Offer Price: No Value"
  end

  return "Nav Offer Price: "..value
end

-- Dissect: Nav Offer Price
euronext_optiq_marketdatagateway_sbe_v6_70.nav_offer_price.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.nav_offer_price.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.nav_offer_price.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.nav_offer_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.nav_offer_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Nav Price

euronext_optiq_marketdatagateway_sbe_v6_70.nav_price = {}

-- Size: Nav Price
euronext_optiq_marketdatagateway_sbe_v6_70.nav_price.size = 8

-- Parse: Nav Price
euronext_optiq_marketdatagateway_sbe_v6_70.nav_price.parse = TvbRange.le_int64

-- Display: Nav Price
euronext_optiq_marketdatagateway_sbe_v6_70.nav_price.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Nav Price: No Value"
  end

  return "Nav Price: "..value
end

-- Dissect: Nav Price
euronext_optiq_marketdatagateway_sbe_v6_70.nav_price.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.nav_price.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.nav_price.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.nav_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.nav_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Next Meeting

euronext_optiq_marketdatagateway_sbe_v6_70.next_meeting = {}

-- Size: Next Meeting
euronext_optiq_marketdatagateway_sbe_v6_70.next_meeting.size = 8

-- Display: Next Meeting
euronext_optiq_marketdatagateway_sbe_v6_70.next_meeting.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Next Meeting: No Value"
  end

  return "Next Meeting: "..value
end

-- Dissect: Next Meeting
euronext_optiq_marketdatagateway_sbe_v6_70.next_meeting.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.next_meeting.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.next_meeting.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Next Meeting: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.next_meeting, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Nominal Currency

euronext_optiq_marketdatagateway_sbe_v6_70.nominal_currency = {}

-- Size: Nominal Currency
euronext_optiq_marketdatagateway_sbe_v6_70.nominal_currency.size = 3

-- Display: Nominal Currency
euronext_optiq_marketdatagateway_sbe_v6_70.nominal_currency.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Nominal Currency: No Value"
  end

  return "Nominal Currency: "..value
end

-- Dissect: Nominal Currency
euronext_optiq_marketdatagateway_sbe_v6_70.nominal_currency.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.nominal_currency.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.nominal_currency.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Nominal Currency: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.nominal_currency, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Notional Amount Traded

euronext_optiq_marketdatagateway_sbe_v6_70.notional_amount_traded = {}

-- Size: Notional Amount Traded
euronext_optiq_marketdatagateway_sbe_v6_70.notional_amount_traded.size = 8

-- Parse: Notional Amount Traded
euronext_optiq_marketdatagateway_sbe_v6_70.notional_amount_traded.parse = TvbRange.le_int64

-- Display: Notional Amount Traded
euronext_optiq_marketdatagateway_sbe_v6_70.notional_amount_traded.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Notional Amount Traded: No Value"
  end

  return "Notional Amount Traded: "..value
end

-- Dissect: Notional Amount Traded
euronext_optiq_marketdatagateway_sbe_v6_70.notional_amount_traded.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.notional_amount_traded.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.notional_amount_traded.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.notional_amount_traded.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.notional_amount_traded, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Notional Currency

euronext_optiq_marketdatagateway_sbe_v6_70.notional_currency = {}

-- Size: Notional Currency
euronext_optiq_marketdatagateway_sbe_v6_70.notional_currency.size = 3

-- Display: Notional Currency
euronext_optiq_marketdatagateway_sbe_v6_70.notional_currency.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Notional Currency: No Value"
  end

  return "Notional Currency: "..value
end

-- Dissect: Notional Currency
euronext_optiq_marketdatagateway_sbe_v6_70.notional_currency.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.notional_currency.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.notional_currency.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Notional Currency: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.notional_currency, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Num In Group

euronext_optiq_marketdatagateway_sbe_v6_70.num_in_group = {}

-- Size: Num In Group
euronext_optiq_marketdatagateway_sbe_v6_70.num_in_group.size = 1

-- Parse: Num In Group
euronext_optiq_marketdatagateway_sbe_v6_70.num_in_group.parse = TvbRange.uint

-- Display: Num In Group
euronext_optiq_marketdatagateway_sbe_v6_70.num_in_group.display = function(value)
  return "Num In Group: "..value
end

-- Dissect: Num In Group
euronext_optiq_marketdatagateway_sbe_v6_70.num_in_group.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.num_in_group.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.num_in_group.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.num_in_group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.num_in_group, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Num Traded Instruments

euronext_optiq_marketdatagateway_sbe_v6_70.num_traded_instruments = {}

-- Size: Num Traded Instruments
euronext_optiq_marketdatagateway_sbe_v6_70.num_traded_instruments.size = 2

-- Parse: Num Traded Instruments
euronext_optiq_marketdatagateway_sbe_v6_70.num_traded_instruments.parse = TvbRange.le_uint

-- Display: Num Traded Instruments
euronext_optiq_marketdatagateway_sbe_v6_70.num_traded_instruments.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Num Traded Instruments: No Value"
  end

  return "Num Traded Instruments: "..value
end

-- Dissect: Num Traded Instruments
euronext_optiq_marketdatagateway_sbe_v6_70.num_traded_instruments.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.num_traded_instruments.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.num_traded_instruments.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.num_traded_instruments.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.num_traded_instruments, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Number Instrument Circulating

euronext_optiq_marketdatagateway_sbe_v6_70.number_instrument_circulating = {}

-- Size: Number Instrument Circulating
euronext_optiq_marketdatagateway_sbe_v6_70.number_instrument_circulating.size = 8

-- Parse: Number Instrument Circulating
euronext_optiq_marketdatagateway_sbe_v6_70.number_instrument_circulating.parse = TvbRange.le_uint64

-- Display: Number Instrument Circulating
euronext_optiq_marketdatagateway_sbe_v6_70.number_instrument_circulating.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Number Instrument Circulating: No Value"
  end

  return "Number Instrument Circulating: "..value
end

-- Dissect: Number Instrument Circulating
euronext_optiq_marketdatagateway_sbe_v6_70.number_instrument_circulating.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.number_instrument_circulating.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.number_instrument_circulating.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.number_instrument_circulating.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.number_instrument_circulating, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Number Of Orders

euronext_optiq_marketdatagateway_sbe_v6_70.number_of_orders = {}

-- Size: Number Of Orders
euronext_optiq_marketdatagateway_sbe_v6_70.number_of_orders.size = 2

-- Parse: Number Of Orders
euronext_optiq_marketdatagateway_sbe_v6_70.number_of_orders.parse = TvbRange.le_uint

-- Display: Number Of Orders
euronext_optiq_marketdatagateway_sbe_v6_70.number_of_orders.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Number Of Orders: No Value"
  end

  return "Number Of Orders: "..value
end

-- Dissect: Number Of Orders
euronext_optiq_marketdatagateway_sbe_v6_70.number_of_orders.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.number_of_orders.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.number_of_orders.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.number_of_orders.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.number_of_orders, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Offer Price

euronext_optiq_marketdatagateway_sbe_v6_70.offer_price = {}

-- Size: Offer Price
euronext_optiq_marketdatagateway_sbe_v6_70.offer_price.size = 8

-- Parse: Offer Price
euronext_optiq_marketdatagateway_sbe_v6_70.offer_price.parse = TvbRange.le_int64

-- Display: Offer Price
euronext_optiq_marketdatagateway_sbe_v6_70.offer_price.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Offer Price: No Value"
  end

  return "Offer Price: "..value
end

-- Dissect: Offer Price
euronext_optiq_marketdatagateway_sbe_v6_70.offer_price.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.offer_price.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.offer_price.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.offer_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.offer_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Opened Closed Fund

euronext_optiq_marketdatagateway_sbe_v6_70.opened_closed_fund = {}

-- Size: Opened Closed Fund
euronext_optiq_marketdatagateway_sbe_v6_70.opened_closed_fund.size = 1

-- Display: Opened Closed Fund
euronext_optiq_marketdatagateway_sbe_v6_70.opened_closed_fund.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Opened Closed Fund: No Value"
  end

  if value == "O" then
    return "Opened Closed Fund: Open (O)"
  end
  if value == "C" then
    return "Opened Closed Fund: Closed (C)"
  end
  if value == 0 then
    return "Opened Closed Fund: No Value"
  end

  return "Opened Closed Fund: Unknown("..value..")"
end

-- Dissect: Opened Closed Fund
euronext_optiq_marketdatagateway_sbe_v6_70.opened_closed_fund.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.opened_closed_fund.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.opened_closed_fund.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Opened Closed Fund: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.opened_closed_fund, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Opening Level

euronext_optiq_marketdatagateway_sbe_v6_70.opening_level = {}

-- Size: Opening Level
euronext_optiq_marketdatagateway_sbe_v6_70.opening_level.size = 8

-- Parse: Opening Level
euronext_optiq_marketdatagateway_sbe_v6_70.opening_level.parse = TvbRange.le_int64

-- Display: Opening Level
euronext_optiq_marketdatagateway_sbe_v6_70.opening_level.display = function(value)
  return "Opening Level: "..value
end

-- Dissect: Opening Level
euronext_optiq_marketdatagateway_sbe_v6_70.opening_level.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.opening_level.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.opening_level.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.opening_level.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.opening_level, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Opening Time

euronext_optiq_marketdatagateway_sbe_v6_70.opening_time = {}

-- Size: Opening Time
euronext_optiq_marketdatagateway_sbe_v6_70.opening_time.size = 8

-- Parse: Opening Time
euronext_optiq_marketdatagateway_sbe_v6_70.opening_time.parse = TvbRange.le_uint64

-- Dissect: Opening Time
euronext_optiq_marketdatagateway_sbe_v6_70.opening_time.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.opening_time.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.opening_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.opening_time
  if euronext_optiq_marketdatagateway_sbe_v6_70.timestamp_format == 3 then field = omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.opening_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Option Type

euronext_optiq_marketdatagateway_sbe_v6_70.option_type = {}

-- Size: Option Type
euronext_optiq_marketdatagateway_sbe_v6_70.option_type.size = 1

-- Parse: Option Type
euronext_optiq_marketdatagateway_sbe_v6_70.option_type.parse = TvbRange.uint

-- Display: Option Type
euronext_optiq_marketdatagateway_sbe_v6_70.option_type.display = function(value)
  if value == 1 then
    return "Option Type: Call (1)"
  end
  if value == 2 then
    return "Option Type: Put (2)"
  end
  if value == 3 then
    return "Option Type: Other (3)"
  end
  if value == 255 then
    return "Option Type: No Value"
  end

  return "Option Type: Unknown("..value..")"
end

-- Dissect: Option Type
euronext_optiq_marketdatagateway_sbe_v6_70.option_type.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.option_type.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.option_type.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.option_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.option_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Optiq Segment

euronext_optiq_marketdatagateway_sbe_v6_70.optiq_segment = {}

-- Size: Optiq Segment
euronext_optiq_marketdatagateway_sbe_v6_70.optiq_segment.size = 1

-- Parse: Optiq Segment
euronext_optiq_marketdatagateway_sbe_v6_70.optiq_segment.parse = TvbRange.uint

-- Display: Optiq Segment
euronext_optiq_marketdatagateway_sbe_v6_70.optiq_segment.labels = {
  [1] = "Optiq Segment: Equities (1)",
  [2] = "Optiq Segment: Funds (2)",
  [3] = "Optiq Segment: Fixed Income (3)",
  [4] = "Optiq Segment: Warrants And Certificates (4)",
  [5] = "Optiq Segment: Bourse De Luxembourg (5)",
  [6] = "Optiq Segment: Options (6)",
  [7] = "Optiq Segment: Futures (7)",
  [8] = "Optiq Segment: Commodities (8)",
  [9] = "Optiq Segment: Indices (9)",
  [10] = "Optiq Segment: Trade Reporting And Publication (10)",
  [14] = "Optiq Segment: Block (14)",
  [11] = "Optiq Segment: Index Derivatives (11)",
  [12] = "Optiq Segment: Equity Derivatives (12)",
  [13] = "Optiq Segment: Financial Derivatives (13)",
  [15] = "Optiq Segment: Forex (15)",
  [16] = "Optiq Segment: Ibf (16)",
}

euronext_optiq_marketdatagateway_sbe_v6_70.optiq_segment.display = function(value)
  return euronext_optiq_marketdatagateway_sbe_v6_70.optiq_segment.labels[value] or "Optiq Segment: Unknown("..value..")"
end

-- Dissect: Optiq Segment
euronext_optiq_marketdatagateway_sbe_v6_70.optiq_segment.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.optiq_segment.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.optiq_segment.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.optiq_segment.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.optiq_segment, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Entry Qualifier

euronext_optiq_marketdatagateway_sbe_v6_70.order_entry_qualifier = {}

-- Size: Order Entry Qualifier
euronext_optiq_marketdatagateway_sbe_v6_70.order_entry_qualifier.size = 1

-- Parse: Order Entry Qualifier
euronext_optiq_marketdatagateway_sbe_v6_70.order_entry_qualifier.parse = TvbRange.uint

-- Display: Order Entry Qualifier
euronext_optiq_marketdatagateway_sbe_v6_70.order_entry_qualifier.display = function(value)
  if value == 0 then
    return "Order Entry Qualifier: Order Entry Cancel Modify Disabled (0)"
  end
  if value == 1 then
    return "Order Entry Qualifier: Order Entry Cancel Modify Enabled (1)"
  end
  if value == 2 then
    return "Order Entry Qualifier: Cancel And Modify Only (2)"
  end
  if value == 3 then
    return "Order Entry Qualifier: Cancel Only (3)"
  end
  if value == 255 then
    return "Order Entry Qualifier: No Value"
  end

  return "Order Entry Qualifier: Unknown("..value..")"
end

-- Dissect: Order Entry Qualifier
euronext_optiq_marketdatagateway_sbe_v6_70.order_entry_qualifier.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.order_entry_qualifier.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.order_entry_qualifier.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.order_entry_qualifier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.order_entry_qualifier, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Priority

euronext_optiq_marketdatagateway_sbe_v6_70.order_priority = {}

-- Size: Order Priority
euronext_optiq_marketdatagateway_sbe_v6_70.order_priority.size = 8

-- Parse: Order Priority
euronext_optiq_marketdatagateway_sbe_v6_70.order_priority.parse = TvbRange.le_uint64

-- Display: Order Priority
euronext_optiq_marketdatagateway_sbe_v6_70.order_priority.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Order Priority: No Value"
  end

  return "Order Priority: "..value
end

-- Dissect: Order Priority
euronext_optiq_marketdatagateway_sbe_v6_70.order_priority.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.order_priority.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.order_priority.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.order_priority.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.order_priority, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Px

euronext_optiq_marketdatagateway_sbe_v6_70.order_px = {}

-- Size: Order Px
euronext_optiq_marketdatagateway_sbe_v6_70.order_px.size = 8

-- Parse: Order Px
euronext_optiq_marketdatagateway_sbe_v6_70.order_px.parse = TvbRange.le_int64

-- Display: Order Px
euronext_optiq_marketdatagateway_sbe_v6_70.order_px.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Order Px: No Value"
  end

  return "Order Px: "..value
end

-- Dissect: Order Px
euronext_optiq_marketdatagateway_sbe_v6_70.order_px.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.order_px.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.order_px.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.order_px.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.order_px, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Quantity

euronext_optiq_marketdatagateway_sbe_v6_70.order_quantity = {}

-- Size: Order Quantity
euronext_optiq_marketdatagateway_sbe_v6_70.order_quantity.size = 8

-- Parse: Order Quantity
euronext_optiq_marketdatagateway_sbe_v6_70.order_quantity.parse = TvbRange.le_uint64

-- Display: Order Quantity
euronext_optiq_marketdatagateway_sbe_v6_70.order_quantity.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Order Quantity: No Value"
  end

  return "Order Quantity: "..value
end

-- Dissect: Order Quantity
euronext_optiq_marketdatagateway_sbe_v6_70.order_quantity.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.order_quantity.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.order_quantity.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.order_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.order_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Side

euronext_optiq_marketdatagateway_sbe_v6_70.order_side = {}

-- Size: Order Side
euronext_optiq_marketdatagateway_sbe_v6_70.order_side.size = 1

-- Parse: Order Side
euronext_optiq_marketdatagateway_sbe_v6_70.order_side.parse = TvbRange.uint

-- Display: Order Side
euronext_optiq_marketdatagateway_sbe_v6_70.order_side.display = function(value)
  if value == 1 then
    return "Order Side: Buy (1)"
  end
  if value == 2 then
    return "Order Side: Sell (2)"
  end
  if value == 3 then
    return "Order Side: Cross (3)"
  end
  if value == 255 then
    return "Order Side: No Value"
  end

  return "Order Side: Unknown("..value..")"
end

-- Dissect: Order Side
euronext_optiq_marketdatagateway_sbe_v6_70.order_side.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.order_side.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.order_side.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.order_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.order_side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Type

euronext_optiq_marketdatagateway_sbe_v6_70.order_type = {}

-- Size: Order Type
euronext_optiq_marketdatagateway_sbe_v6_70.order_type.size = 1

-- Parse: Order Type
euronext_optiq_marketdatagateway_sbe_v6_70.order_type.parse = TvbRange.uint

-- Display: Order Type
euronext_optiq_marketdatagateway_sbe_v6_70.order_type.display = function(value)
  if value == 1 then
    return "Order Type: Market (1)"
  end
  if value == 2 then
    return "Order Type: Limit (2)"
  end
  if value == 3 then
    return "Order Type: Stop Market Or Stop Market On Quote (3)"
  end
  if value == 4 then
    return "Order Type: Stop Limit Or Stop Limit On Quote (4)"
  end
  if value == 5 then
    return "Order Type: Primary Peg (5)"
  end
  if value == 6 then
    return "Order Type: Market To Limit (6)"
  end
  if value == 7 then
    return "Order Type: Market Peg (7)"
  end
  if value == 8 then
    return "Order Type: Mid Point Peg (8)"
  end
  if value == 9 then
    return "Order Type: Average Price (9)"
  end
  if value == 10 then
    return "Order Type: Iceberg (10)"
  end
  if value == 14 then
    return "Order Type: Auction Volume Discovery (14)"
  end
  if value == 255 then
    return "Order Type: No Value"
  end

  return "Order Type: Unknown("..value..")"
end

-- Dissect: Order Type
euronext_optiq_marketdatagateway_sbe_v6_70.order_type.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.order_type.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.order_type.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.order_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.order_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Original Report Timestamp

euronext_optiq_marketdatagateway_sbe_v6_70.original_report_timestamp = {}

-- Size: Original Report Timestamp
euronext_optiq_marketdatagateway_sbe_v6_70.original_report_timestamp.size = 8

-- Parse: Original Report Timestamp
euronext_optiq_marketdatagateway_sbe_v6_70.original_report_timestamp.parse = TvbRange.le_uint64

-- Dissect: Original Report Timestamp
euronext_optiq_marketdatagateway_sbe_v6_70.original_report_timestamp.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.original_report_timestamp.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.original_report_timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.original_report_timestamp
  if euronext_optiq_marketdatagateway_sbe_v6_70.timestamp_format == 3 then field = omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.original_report_timestamp_utc end

  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Original Report Timestamp: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Packet Sequence Number: Each channel has its own PSN sequence

euronext_optiq_marketdatagateway_sbe_v6_70.packet_sequence_number = {}

-- Size: Packet Sequence Number
euronext_optiq_marketdatagateway_sbe_v6_70.packet_sequence_number.size = 4

-- Parse: Packet Sequence Number
euronext_optiq_marketdatagateway_sbe_v6_70.packet_sequence_number.parse = TvbRange.le_uint

-- Display: Packet Sequence Number
euronext_optiq_marketdatagateway_sbe_v6_70.packet_sequence_number.display = function(value)
  return "Packet Sequence Number: "..value
end

-- Dissect: Packet Sequence Number
euronext_optiq_marketdatagateway_sbe_v6_70.packet_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.packet_sequence_number.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.packet_sequence_number.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.packet_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.packet_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Packet Time: Time when the packet is pushed to the clients

euronext_optiq_marketdatagateway_sbe_v6_70.packet_time = {}

-- Size: Packet Time
euronext_optiq_marketdatagateway_sbe_v6_70.packet_time.size = 8

-- Parse: Packet Time
euronext_optiq_marketdatagateway_sbe_v6_70.packet_time.parse = TvbRange.le_uint64

-- Dissect: Packet Time
euronext_optiq_marketdatagateway_sbe_v6_70.packet_time.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.packet_time.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.packet_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.packet_time
  if euronext_optiq_marketdatagateway_sbe_v6_70.timestamp_format == 3 then field = omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.packet_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Par Value

euronext_optiq_marketdatagateway_sbe_v6_70.par_value = {}

-- Size: Par Value
euronext_optiq_marketdatagateway_sbe_v6_70.par_value.size = 8

-- Parse: Par Value
euronext_optiq_marketdatagateway_sbe_v6_70.par_value.parse = TvbRange.le_uint64

-- Display: Par Value
euronext_optiq_marketdatagateway_sbe_v6_70.par_value.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Par Value: No Value"
  end

  return "Par Value: "..value
end

-- Dissect: Par Value
euronext_optiq_marketdatagateway_sbe_v6_70.par_value.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.par_value.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.par_value.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.par_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.par_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Partition Id

euronext_optiq_marketdatagateway_sbe_v6_70.partition_id = {}

-- Size: Partition Id
euronext_optiq_marketdatagateway_sbe_v6_70.partition_id.size = 2

-- Parse: Partition Id
euronext_optiq_marketdatagateway_sbe_v6_70.partition_id.parse = TvbRange.le_uint

-- Display: Partition Id
euronext_optiq_marketdatagateway_sbe_v6_70.partition_id.display = function(value)
  return "Partition Id: "..value
end

-- Dissect: Partition Id
euronext_optiq_marketdatagateway_sbe_v6_70.partition_id.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.partition_id.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.partition_id.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.partition_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.partition_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Pattern Id

euronext_optiq_marketdatagateway_sbe_v6_70.pattern_id = {}

-- Size: Pattern Id
euronext_optiq_marketdatagateway_sbe_v6_70.pattern_id.size = 2

-- Parse: Pattern Id
euronext_optiq_marketdatagateway_sbe_v6_70.pattern_id.parse = TvbRange.le_uint

-- Display: Pattern Id
euronext_optiq_marketdatagateway_sbe_v6_70.pattern_id.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Pattern Id: No Value"
  end

  return "Pattern Id: "..value
end

-- Dissect: Pattern Id
euronext_optiq_marketdatagateway_sbe_v6_70.pattern_id.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.pattern_id.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.pattern_id.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.pattern_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.pattern_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Payment Frequency

euronext_optiq_marketdatagateway_sbe_v6_70.payment_frequency = {}

-- Size: Payment Frequency
euronext_optiq_marketdatagateway_sbe_v6_70.payment_frequency.size = 1

-- Parse: Payment Frequency
euronext_optiq_marketdatagateway_sbe_v6_70.payment_frequency.parse = TvbRange.uint

-- Display: Payment Frequency
euronext_optiq_marketdatagateway_sbe_v6_70.payment_frequency.display = function(value)
  if value == 1 then
    return "Payment Frequency: Annual (1)"
  end
  if value == 2 then
    return "Payment Frequency: Semi Annual (2)"
  end
  if value == 3 then
    return "Payment Frequency: Quarterly (3)"
  end
  if value == 4 then
    return "Payment Frequency: Monthly (4)"
  end
  if value == 5 then
    return "Payment Frequency: Bi Monthly (5)"
  end
  if value == 6 then
    return "Payment Frequency: Daily (6)"
  end
  if value == 7 then
    return "Payment Frequency: Migration Na (7)"
  end
  if value == 8 then
    return "Payment Frequency: Other (8)"
  end
  if value == 9 then
    return "Payment Frequency: No Coupon (9)"
  end
  if value == 10 then
    return "Payment Frequency: At Maturity (10)"
  end
  if value == 11 then
    return "Payment Frequency: Triannual (11)"
  end
  if value == 12 then
    return "Payment Frequency: Capitalization (12)"
  end
  if value == 13 then
    return "Payment Frequency: Imm Dates (13)"
  end
  if value == 14 then
    return "Payment Frequency: Bimestrial (14)"
  end
  if value == 15 then
    return "Payment Frequency: Weekly (15)"
  end
  if value == 255 then
    return "Payment Frequency: No Value"
  end

  return "Payment Frequency: Unknown("..value..")"
end

-- Dissect: Payment Frequency
euronext_optiq_marketdatagateway_sbe_v6_70.payment_frequency.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.payment_frequency.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.payment_frequency.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.payment_frequency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.payment_frequency, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Pctg Of Capitalization

euronext_optiq_marketdatagateway_sbe_v6_70.pctg_of_capitalization = {}

-- Size: Pctg Of Capitalization
euronext_optiq_marketdatagateway_sbe_v6_70.pctg_of_capitalization.size = 8

-- Parse: Pctg Of Capitalization
euronext_optiq_marketdatagateway_sbe_v6_70.pctg_of_capitalization.parse = TvbRange.le_uint64

-- Display: Pctg Of Capitalization
euronext_optiq_marketdatagateway_sbe_v6_70.pctg_of_capitalization.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Pctg Of Capitalization: No Value"
  end

  return "Pctg Of Capitalization: "..value
end

-- Dissect: Pctg Of Capitalization
euronext_optiq_marketdatagateway_sbe_v6_70.pctg_of_capitalization.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.pctg_of_capitalization.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.pctg_of_capitalization.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.pctg_of_capitalization.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.pctg_of_capitalization, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Peg Offset

euronext_optiq_marketdatagateway_sbe_v6_70.peg_offset = {}

-- Size: Peg Offset
euronext_optiq_marketdatagateway_sbe_v6_70.peg_offset.size = 1

-- Parse: Peg Offset
euronext_optiq_marketdatagateway_sbe_v6_70.peg_offset.parse = TvbRange.int

-- Display: Peg Offset
euronext_optiq_marketdatagateway_sbe_v6_70.peg_offset.display = function(value)
  -- Check if field has value
  if value == -128 then
    return "Peg Offset: No Value"
  end

  return "Peg Offset: "..value
end

-- Dissect: Peg Offset
euronext_optiq_marketdatagateway_sbe_v6_70.peg_offset.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.peg_offset.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.peg_offset.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.peg_offset.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.peg_offset, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Phase Id

euronext_optiq_marketdatagateway_sbe_v6_70.phase_id = {}

-- Size: Phase Id
euronext_optiq_marketdatagateway_sbe_v6_70.phase_id.size = 1

-- Parse: Phase Id
euronext_optiq_marketdatagateway_sbe_v6_70.phase_id.parse = TvbRange.uint

-- Display: Phase Id
euronext_optiq_marketdatagateway_sbe_v6_70.phase_id.labels = {
  [1] = "Phase Id: Inaccessible (1)",
  [2] = "Phase Id: Closed (2)",
  [3] = "Phase Id: Call (3)",
  [4] = "Phase Id: Uncrossing (4)",
  [5] = "Phase Id: Continuous (5)",
  [7] = "Phase Id: Continuous Uncrossing (7)",
}

euronext_optiq_marketdatagateway_sbe_v6_70.phase_id.display = function(value)
  return euronext_optiq_marketdatagateway_sbe_v6_70.phase_id.labels[value] or "Phase Id: Unknown("..value..")"
end

-- Dissect: Phase Id
euronext_optiq_marketdatagateway_sbe_v6_70.phase_id.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.phase_id.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.phase_id.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.phase_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.phase_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Phase Time

euronext_optiq_marketdatagateway_sbe_v6_70.phase_time = {}

-- Size: Phase Time
euronext_optiq_marketdatagateway_sbe_v6_70.phase_time.size = 8

-- Parse: Phase Time
euronext_optiq_marketdatagateway_sbe_v6_70.phase_time.parse = TvbRange.le_uint64

-- Display: Phase Time
euronext_optiq_marketdatagateway_sbe_v6_70.phase_time.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Phase Time: No Value"
  end

  value = value:tonumber()
  local hour = math.floor(value / 10000)
  local minute = math.floor(value / 100) % 100
  local second = value % 100

  return string.format("Phase Time: %02d:%02d:%02d", hour, minute, second)
end

-- Dissect: Phase Time
euronext_optiq_marketdatagateway_sbe_v6_70.phase_time.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.phase_time.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.phase_time.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.phase_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.phase_time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Pool Factor

euronext_optiq_marketdatagateway_sbe_v6_70.pool_factor = {}

-- Size: Pool Factor
euronext_optiq_marketdatagateway_sbe_v6_70.pool_factor.size = 4

-- Parse: Pool Factor
euronext_optiq_marketdatagateway_sbe_v6_70.pool_factor.parse = TvbRange.le_uint

-- Display: Pool Factor
euronext_optiq_marketdatagateway_sbe_v6_70.pool_factor.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Pool Factor: No Value"
  end

  return "Pool Factor: "..value
end

-- Dissect: Pool Factor
euronext_optiq_marketdatagateway_sbe_v6_70.pool_factor.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.pool_factor.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.pool_factor.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.pool_factor.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.pool_factor, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Post Trade Deferral Flags

euronext_optiq_marketdatagateway_sbe_v6_70.post_trade_deferral_flags = {}

-- Size: Post Trade Deferral Flags
euronext_optiq_marketdatagateway_sbe_v6_70.post_trade_deferral_flags.size = 4

-- Display: Post Trade Deferral Flags
euronext_optiq_marketdatagateway_sbe_v6_70.post_trade_deferral_flags.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Post Trade Deferral Flags: No Value"
  end

  return "Post Trade Deferral Flags: "..value
end

-- Dissect: Post Trade Deferral Flags
euronext_optiq_marketdatagateway_sbe_v6_70.post_trade_deferral_flags.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.post_trade_deferral_flags.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.post_trade_deferral_flags.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Post Trade Deferral Flags: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.post_trade_deferral_flags, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Prct Varfrom Prev Close

euronext_optiq_marketdatagateway_sbe_v6_70.prct_varfrom_prev_close = {}

-- Size: Prct Varfrom Prev Close
euronext_optiq_marketdatagateway_sbe_v6_70.prct_varfrom_prev_close.size = 8

-- Parse: Prct Varfrom Prev Close
euronext_optiq_marketdatagateway_sbe_v6_70.prct_varfrom_prev_close.parse = TvbRange.le_int64

-- Display: Prct Varfrom Prev Close
euronext_optiq_marketdatagateway_sbe_v6_70.prct_varfrom_prev_close.display = function(value)
  return "Prct Varfrom Prev Close: "..value
end

-- Dissect: Prct Varfrom Prev Close
euronext_optiq_marketdatagateway_sbe_v6_70.prct_varfrom_prev_close.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.prct_varfrom_prev_close.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.prct_varfrom_prev_close.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.prct_varfrom_prev_close.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.prct_varfrom_prev_close, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Previous Priority

euronext_optiq_marketdatagateway_sbe_v6_70.previous_priority = {}

-- Size: Previous Priority
euronext_optiq_marketdatagateway_sbe_v6_70.previous_priority.size = 8

-- Parse: Previous Priority
euronext_optiq_marketdatagateway_sbe_v6_70.previous_priority.parse = TvbRange.le_uint64

-- Display: Previous Priority
euronext_optiq_marketdatagateway_sbe_v6_70.previous_priority.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Previous Priority: No Value"
  end

  return "Previous Priority: "..value
end

-- Dissect: Previous Priority
euronext_optiq_marketdatagateway_sbe_v6_70.previous_priority.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.previous_priority.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.previous_priority.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.previous_priority.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.previous_priority, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price

euronext_optiq_marketdatagateway_sbe_v6_70.price = {}

-- Size: Price
euronext_optiq_marketdatagateway_sbe_v6_70.price.size = 8

-- Parse: Price
euronext_optiq_marketdatagateway_sbe_v6_70.price.parse = TvbRange.le_int64

-- Display: Price
euronext_optiq_marketdatagateway_sbe_v6_70.price.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Price: No Value"
  end

  return "Price: "..value
end

-- Dissect: Price
euronext_optiq_marketdatagateway_sbe_v6_70.price.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.price.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.price.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Decimals

euronext_optiq_marketdatagateway_sbe_v6_70.price_decimals = {}

-- Size: Price Decimals
euronext_optiq_marketdatagateway_sbe_v6_70.price_decimals.size = 1

-- Parse: Price Decimals
euronext_optiq_marketdatagateway_sbe_v6_70.price_decimals.parse = TvbRange.uint

-- Display: Price Decimals
euronext_optiq_marketdatagateway_sbe_v6_70.price_decimals.display = function(value)
  return "Price Decimals: "..value
end

-- Dissect: Price Decimals
euronext_optiq_marketdatagateway_sbe_v6_70.price_decimals.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.price_decimals.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.price_decimals.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.price_decimals.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.price_decimals, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Decimals Optional: priceDecimals

euronext_optiq_marketdatagateway_sbe_v6_70.price_decimals_optional = {}

-- Size: Price Decimals Optional
euronext_optiq_marketdatagateway_sbe_v6_70.price_decimals_optional.size = 1

-- Parse: Price Decimals Optional
euronext_optiq_marketdatagateway_sbe_v6_70.price_decimals_optional.parse = TvbRange.uint

-- Display: Price Decimals Optional
euronext_optiq_marketdatagateway_sbe_v6_70.price_decimals_optional.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Price Decimals Optional: No Value"
  end

  return "Price Decimals Optional: "..value
end

-- Dissect: Price Decimals Optional
euronext_optiq_marketdatagateway_sbe_v6_70.price_decimals_optional.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.price_decimals_optional.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.price_decimals_optional.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.price_decimals_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.price_decimals_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Index Level Decimals

euronext_optiq_marketdatagateway_sbe_v6_70.price_index_level_decimals = {}

-- Size: Price Index Level Decimals
euronext_optiq_marketdatagateway_sbe_v6_70.price_index_level_decimals.size = 1

-- Parse: Price Index Level Decimals
euronext_optiq_marketdatagateway_sbe_v6_70.price_index_level_decimals.parse = TvbRange.uint

-- Display: Price Index Level Decimals
euronext_optiq_marketdatagateway_sbe_v6_70.price_index_level_decimals.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Price Index Level Decimals: No Value"
  end

  return "Price Index Level Decimals: "..value
end

-- Dissect: Price Index Level Decimals
euronext_optiq_marketdatagateway_sbe_v6_70.price_index_level_decimals.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.price_index_level_decimals.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.price_index_level_decimals.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.price_index_level_decimals.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.price_index_level_decimals, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Limits

euronext_optiq_marketdatagateway_sbe_v6_70.price_limits = {}

-- Size: Price Limits
euronext_optiq_marketdatagateway_sbe_v6_70.price_limits.size = 1

-- Parse: Price Limits
euronext_optiq_marketdatagateway_sbe_v6_70.price_limits.parse = TvbRange.uint

-- Display: Price Limits
euronext_optiq_marketdatagateway_sbe_v6_70.price_limits.display = function(value)
  if value == 1 then
    return "Price Limits: Price Limits Enabled Normal (1)"
  end
  if value == 2 then
    return "Price Limits: Price Limits Enabled Wide (2)"
  end
  if value == 3 then
    return "Price Limits: Price Limits Enabled Widest (3)"
  end
  if value == 4 then
    return "Price Limits: Price Limits Disabled (4)"
  end
  if value == 255 then
    return "Price Limits: No Value"
  end

  return "Price Limits: Unknown("..value..")"
end

-- Dissect: Price Limits
euronext_optiq_marketdatagateway_sbe_v6_70.price_limits.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.price_limits.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.price_limits.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.price_limits.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.price_limits, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Multiplier

euronext_optiq_marketdatagateway_sbe_v6_70.price_multiplier = {}

-- Size: Price Multiplier
euronext_optiq_marketdatagateway_sbe_v6_70.price_multiplier.size = 4

-- Parse: Price Multiplier
euronext_optiq_marketdatagateway_sbe_v6_70.price_multiplier.parse = TvbRange.le_uint

-- Display: Price Multiplier
euronext_optiq_marketdatagateway_sbe_v6_70.price_multiplier.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Price Multiplier: No Value"
  end

  return "Price Multiplier: "..value
end

-- Dissect: Price Multiplier
euronext_optiq_marketdatagateway_sbe_v6_70.price_multiplier.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.price_multiplier.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.price_multiplier.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.price_multiplier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.price_multiplier, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Multiplier Decimals

euronext_optiq_marketdatagateway_sbe_v6_70.price_multiplier_decimals = {}

-- Size: Price Multiplier Decimals
euronext_optiq_marketdatagateway_sbe_v6_70.price_multiplier_decimals.size = 1

-- Parse: Price Multiplier Decimals
euronext_optiq_marketdatagateway_sbe_v6_70.price_multiplier_decimals.parse = TvbRange.uint

-- Display: Price Multiplier Decimals
euronext_optiq_marketdatagateway_sbe_v6_70.price_multiplier_decimals.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Price Multiplier Decimals: No Value"
  end

  return "Price Multiplier Decimals: "..value
end

-- Dissect: Price Multiplier Decimals
euronext_optiq_marketdatagateway_sbe_v6_70.price_multiplier_decimals.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.price_multiplier_decimals.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.price_multiplier_decimals.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.price_multiplier_decimals.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.price_multiplier_decimals, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Qualifier

euronext_optiq_marketdatagateway_sbe_v6_70.price_qualifier = {}

-- Size: Price Qualifier
euronext_optiq_marketdatagateway_sbe_v6_70.price_qualifier.size = 1

-- Parse: Price Qualifier
euronext_optiq_marketdatagateway_sbe_v6_70.price_qualifier.parse = TvbRange.uint

-- Display: Price Qualifier
euronext_optiq_marketdatagateway_sbe_v6_70.price_qualifier.display = function(value)
  if value == 1 then
    return "Price Qualifier: Last Adjusted Closing Price (1)"
  end
  if value == 2 then
    return "Price Qualifier: Last Traded Price (2)"
  end
  if value == 3 then
    return "Price Qualifier: Volume Weighted Average Price (3)"
  end
  if value == 4 then
    return "Price Qualifier: Closing Uncrossing Price (4)"
  end
  if value == 5 then
    return "Price Qualifier: Valuation Price (5)"
  end
  if value == 6 then
    return "Price Qualifier: Average Of Bbo (6)"
  end
  if value == 7 then
    return "Price Qualifier: Average Of Best Bid (7)"
  end
  if value == 8 then
    return "Price Qualifier: Updated By Market Operations (8)"
  end
  if value == 9 then
    return "Price Qualifier: Closing Price Of Reference Market (9)"
  end
  if value == 255 then
    return "Price Qualifier: No Value"
  end

  return "Price Qualifier: Unknown("..value..")"
end

-- Dissect: Price Qualifier
euronext_optiq_marketdatagateway_sbe_v6_70.price_qualifier.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.price_qualifier.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.price_qualifier.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.price_qualifier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.price_qualifier, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Type

euronext_optiq_marketdatagateway_sbe_v6_70.price_type = {}

-- Size: Price Type
euronext_optiq_marketdatagateway_sbe_v6_70.price_type.size = 1

-- Parse: Price Type
euronext_optiq_marketdatagateway_sbe_v6_70.price_type.parse = TvbRange.uint

-- Display: Price Type
euronext_optiq_marketdatagateway_sbe_v6_70.price_type.labels = {
  [2] = "Price Type: Official Daily (2)",
  [4] = "Price Type: Official Market Close (4)",
  [6] = "Price Type: Official Expiry (6)",
  [7] = "Price Type: Provisional Intraday (7)",
  [8] = "Price Type: Official Intraday (8)",
  [9] = "Price Type: Official Ydsp (9)",
  [10] = "Price Type: Nav For The Instruments Eligible To The Nav Trading Facility (10)",
  [12] = "Price Type: Adjusted Closing Price (12)",
  [13] = "Price Type: Subscription Price (13)",
  [14] = "Price Type: Indicative Matching Price (14)",
  [19] = "Price Type: Min Price Out Of Session Trades (19)",
  [20] = "Price Type: Max Price Out Of Session Trades (20)",
  [21] = "Price Type: Min Price Out Of Session Block Trades (21)",
  [22] = "Price Type: Max Price Out Of Session Block Trades (22)",
  [23] = "Price Type: Valuation Price (23)",
  [24] = "Price Type: Fund Subscription (24)",
  [25] = "Price Type: Fund Redemption (25)",
  [26] = "Price Type: Uncrossing Price (26)",
  [27] = "Price Type: Last Traded Price (27)",
  [28] = "Price Type: Aip (28)",
  [30] = "Price Type: Net Asset Value (30)",
  [31] = "Price Type: External Reference Price (31)",
  [33] = "Price Type: Closing Price (33)",
  [41] = "Price Type: Life Time Contract Highest Price (41)",
  [42] = "Price Type: Life Time Contract Lowest Price (42)",
}

euronext_optiq_marketdatagateway_sbe_v6_70.price_type.display = function(value)
  return euronext_optiq_marketdatagateway_sbe_v6_70.price_type.labels[value] or "Price Type: Unknown("..value..")"
end

-- Dissect: Price Type
euronext_optiq_marketdatagateway_sbe_v6_70.price_type.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.price_type.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.price_type.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.price_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.price_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Pricing Algorithm

euronext_optiq_marketdatagateway_sbe_v6_70.pricing_algorithm = {}

-- Size: Pricing Algorithm
euronext_optiq_marketdatagateway_sbe_v6_70.pricing_algorithm.size = 1

-- Parse: Pricing Algorithm
euronext_optiq_marketdatagateway_sbe_v6_70.pricing_algorithm.parse = TvbRange.uint

-- Display: Pricing Algorithm
euronext_optiq_marketdatagateway_sbe_v6_70.pricing_algorithm.labels = {
  [0] = "Pricing Algorithm: Standard (0)",
  [1] = "Pricing Algorithm: Total Return Future (1)",
  [2] = "Pricing Algorithm: Market On Close (2)",
  [3] = "Pricing Algorithm: Standard With Negative Prices (3)",
  [4] = "Pricing Algorithm: Trading At Settlement (4)",
}

euronext_optiq_marketdatagateway_sbe_v6_70.pricing_algorithm.display = function(value)
  return euronext_optiq_marketdatagateway_sbe_v6_70.pricing_algorithm.labels[value] or "Pricing Algorithm: Unknown("..value..")"
end

-- Dissect: Pricing Algorithm
euronext_optiq_marketdatagateway_sbe_v6_70.pricing_algorithm.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.pricing_algorithm.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.pricing_algorithm.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.pricing_algorithm.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.pricing_algorithm, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Product Code

euronext_optiq_marketdatagateway_sbe_v6_70.product_code = {}

-- Size: Product Code
euronext_optiq_marketdatagateway_sbe_v6_70.product_code.size = 4

-- Display: Product Code
euronext_optiq_marketdatagateway_sbe_v6_70.product_code.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Product Code: No Value"
  end

  return "Product Code: "..value
end

-- Dissect: Product Code
euronext_optiq_marketdatagateway_sbe_v6_70.product_code.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.product_code.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.product_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.product_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Publication Date Time

euronext_optiq_marketdatagateway_sbe_v6_70.publication_date_time = {}

-- Size: Publication Date Time
euronext_optiq_marketdatagateway_sbe_v6_70.publication_date_time.size = 27

-- Display: Publication Date Time
euronext_optiq_marketdatagateway_sbe_v6_70.publication_date_time.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Publication Date Time: No Value"
  end

  return "Publication Date Time: "..value
end

-- Dissect: Publication Date Time
euronext_optiq_marketdatagateway_sbe_v6_70.publication_date_time.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.publication_date_time.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.publication_date_time.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Publication Date Time: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.publication_date_time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quantity

euronext_optiq_marketdatagateway_sbe_v6_70.quantity = {}

-- Size: Quantity
euronext_optiq_marketdatagateway_sbe_v6_70.quantity.size = 8

-- Parse: Quantity
euronext_optiq_marketdatagateway_sbe_v6_70.quantity.parse = TvbRange.le_uint64

-- Display: Quantity
euronext_optiq_marketdatagateway_sbe_v6_70.quantity.display = function(value)
  return "Quantity: "..value
end

-- Dissect: Quantity
euronext_optiq_marketdatagateway_sbe_v6_70.quantity.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.quantity.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.quantity.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quantity Decimals

euronext_optiq_marketdatagateway_sbe_v6_70.quantity_decimals = {}

-- Size: Quantity Decimals
euronext_optiq_marketdatagateway_sbe_v6_70.quantity_decimals.size = 1

-- Parse: Quantity Decimals
euronext_optiq_marketdatagateway_sbe_v6_70.quantity_decimals.parse = TvbRange.uint

-- Display: Quantity Decimals
euronext_optiq_marketdatagateway_sbe_v6_70.quantity_decimals.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Quantity Decimals: No Value"
  end

  return "Quantity Decimals: "..value
end

-- Dissect: Quantity Decimals
euronext_optiq_marketdatagateway_sbe_v6_70.quantity_decimals.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.quantity_decimals.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.quantity_decimals.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.quantity_decimals.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.quantity_decimals, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quantity Notation

euronext_optiq_marketdatagateway_sbe_v6_70.quantity_notation = {}

-- Size: Quantity Notation
euronext_optiq_marketdatagateway_sbe_v6_70.quantity_notation.size = 3

-- Display: Quantity Notation
euronext_optiq_marketdatagateway_sbe_v6_70.quantity_notation.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Quantity Notation: No Value"
  end

  return "Quantity Notation: "..value
end

-- Dissect: Quantity Notation
euronext_optiq_marketdatagateway_sbe_v6_70.quantity_notation.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.quantity_notation.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.quantity_notation.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Quantity Notation: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.quantity_notation, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quantity Optional: quantity

euronext_optiq_marketdatagateway_sbe_v6_70.quantity_optional = {}

-- Size: Quantity Optional
euronext_optiq_marketdatagateway_sbe_v6_70.quantity_optional.size = 8

-- Parse: Quantity Optional
euronext_optiq_marketdatagateway_sbe_v6_70.quantity_optional.parse = TvbRange.le_uint64

-- Display: Quantity Optional
euronext_optiq_marketdatagateway_sbe_v6_70.quantity_optional.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Quantity Optional: No Value"
  end

  return "Quantity Optional: "..value
end

-- Dissect: Quantity Optional
euronext_optiq_marketdatagateway_sbe_v6_70.quantity_optional.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.quantity_optional.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.quantity_optional.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.quantity_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.quantity_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quote Spread Multiplier

euronext_optiq_marketdatagateway_sbe_v6_70.quote_spread_multiplier = {}

-- Size: Quote Spread Multiplier
euronext_optiq_marketdatagateway_sbe_v6_70.quote_spread_multiplier.size = 1

-- Parse: Quote Spread Multiplier
euronext_optiq_marketdatagateway_sbe_v6_70.quote_spread_multiplier.parse = TvbRange.uint

-- Display: Quote Spread Multiplier
euronext_optiq_marketdatagateway_sbe_v6_70.quote_spread_multiplier.display = function(value)
  if value == 1 then
    return "Quote Spread Multiplier: Quote Spread Multiplier 1 (1)"
  end
  if value == 2 then
    return "Quote Spread Multiplier: Quote Spread Multiplier 2 (2)"
  end
  if value == 3 then
    return "Quote Spread Multiplier: Quote Spread Multiplier 3 (3)"
  end
  if value == 255 then
    return "Quote Spread Multiplier: No Value"
  end

  return "Quote Spread Multiplier: Unknown("..value..")"
end

-- Dissect: Quote Spread Multiplier
euronext_optiq_marketdatagateway_sbe_v6_70.quote_spread_multiplier.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.quote_spread_multiplier.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.quote_spread_multiplier.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.quote_spread_multiplier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.quote_spread_multiplier, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quote Update Type

euronext_optiq_marketdatagateway_sbe_v6_70.quote_update_type = {}

-- Size: Quote Update Type
euronext_optiq_marketdatagateway_sbe_v6_70.quote_update_type.size = 1

-- Parse: Quote Update Type
euronext_optiq_marketdatagateway_sbe_v6_70.quote_update_type.parse = TvbRange.uint

-- Display: Quote Update Type
euronext_optiq_marketdatagateway_sbe_v6_70.quote_update_type.labels = {
  [1] = "Quote Update Type: Best Bid (1)",
  [2] = "Quote Update Type: Best Offer (2)",
  [5] = "Quote Update Type: Cancel Bid (5)",
  [6] = "Quote Update Type: Cancel Offer (6)",
}

euronext_optiq_marketdatagateway_sbe_v6_70.quote_update_type.display = function(value)
  return euronext_optiq_marketdatagateway_sbe_v6_70.quote_update_type.labels[value] or "Quote Update Type: Unknown("..value..")"
end

-- Dissect: Quote Update Type
euronext_optiq_marketdatagateway_sbe_v6_70.quote_update_type.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.quote_update_type.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.quote_update_type.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.quote_update_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.quote_update_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ratio Decimals

euronext_optiq_marketdatagateway_sbe_v6_70.ratio_decimals = {}

-- Size: Ratio Decimals
euronext_optiq_marketdatagateway_sbe_v6_70.ratio_decimals.size = 1

-- Parse: Ratio Decimals
euronext_optiq_marketdatagateway_sbe_v6_70.ratio_decimals.parse = TvbRange.uint

-- Display: Ratio Decimals
euronext_optiq_marketdatagateway_sbe_v6_70.ratio_decimals.display = function(value)
  return "Ratio Decimals: "..value
end

-- Dissect: Ratio Decimals
euronext_optiq_marketdatagateway_sbe_v6_70.ratio_decimals.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.ratio_decimals.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.ratio_decimals.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.ratio_decimals.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.ratio_decimals, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ratio Decimals Optional: ratioDecimals

euronext_optiq_marketdatagateway_sbe_v6_70.ratio_decimals_optional = {}

-- Size: Ratio Decimals Optional
euronext_optiq_marketdatagateway_sbe_v6_70.ratio_decimals_optional.size = 1

-- Parse: Ratio Decimals Optional
euronext_optiq_marketdatagateway_sbe_v6_70.ratio_decimals_optional.parse = TvbRange.uint

-- Display: Ratio Decimals Optional
euronext_optiq_marketdatagateway_sbe_v6_70.ratio_decimals_optional.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Ratio Decimals Optional: No Value"
  end

  return "Ratio Decimals Optional: "..value
end

-- Dissect: Ratio Decimals Optional
euronext_optiq_marketdatagateway_sbe_v6_70.ratio_decimals_optional.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.ratio_decimals_optional.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.ratio_decimals_optional.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.ratio_decimals_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.ratio_decimals_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ratio Multiplier Decimals

euronext_optiq_marketdatagateway_sbe_v6_70.ratio_multiplier_decimals = {}

-- Size: Ratio Multiplier Decimals
euronext_optiq_marketdatagateway_sbe_v6_70.ratio_multiplier_decimals.size = 1

-- Parse: Ratio Multiplier Decimals
euronext_optiq_marketdatagateway_sbe_v6_70.ratio_multiplier_decimals.parse = TvbRange.uint

-- Display: Ratio Multiplier Decimals
euronext_optiq_marketdatagateway_sbe_v6_70.ratio_multiplier_decimals.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Ratio Multiplier Decimals: No Value"
  end

  return "Ratio Multiplier Decimals: "..value
end

-- Dissect: Ratio Multiplier Decimals
euronext_optiq_marketdatagateway_sbe_v6_70.ratio_multiplier_decimals.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.ratio_multiplier_decimals.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.ratio_multiplier_decimals.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.ratio_multiplier_decimals.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.ratio_multiplier_decimals, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Rebroadcast Indicator

euronext_optiq_marketdatagateway_sbe_v6_70.rebroadcast_indicator = {}

-- Size: Rebroadcast Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.rebroadcast_indicator.size = 1

-- Parse: Rebroadcast Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.rebroadcast_indicator.parse = TvbRange.uint

-- Display: Rebroadcast Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.rebroadcast_indicator.display = function(value)
  return "Rebroadcast Indicator: "..value
end

-- Dissect: Rebroadcast Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.rebroadcast_indicator.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.rebroadcast_indicator.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.rebroadcast_indicator.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.rebroadcast_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.rebroadcast_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reference Price Origin In Continuous

euronext_optiq_marketdatagateway_sbe_v6_70.reference_price_origin_in_continuous = {}

-- Size: Reference Price Origin In Continuous
euronext_optiq_marketdatagateway_sbe_v6_70.reference_price_origin_in_continuous.size = 1

-- Parse: Reference Price Origin In Continuous
euronext_optiq_marketdatagateway_sbe_v6_70.reference_price_origin_in_continuous.parse = TvbRange.uint

-- Display: Reference Price Origin In Continuous
euronext_optiq_marketdatagateway_sbe_v6_70.reference_price_origin_in_continuous.display = function(value)
  if value == 1 then
    return "Reference Price Origin In Continuous: Internal (1)"
  end
  if value == 2 then
    return "Reference Price Origin In Continuous: External (2)"
  end
  if value == 3 then
    return "Reference Price Origin In Continuous: External Bbo (3)"
  end
  if value == 4 then
    return "Reference Price Origin In Continuous: Opening Call Price (4)"
  end
  if value == 5 then
    return "Reference Price Origin In Continuous: Mid Bbo Or Fair Value (5)"
  end
  if value == 6 then
    return "Reference Price Origin In Continuous: Fair Value (6)"
  end
  if value == 7 then
    return "Reference Price Origin In Continuous: Future Market Price (7)"
  end
  if value == 255 then
    return "Reference Price Origin In Continuous: No Value"
  end

  return "Reference Price Origin In Continuous: Unknown("..value..")"
end

-- Dissect: Reference Price Origin In Continuous
euronext_optiq_marketdatagateway_sbe_v6_70.reference_price_origin_in_continuous.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.reference_price_origin_in_continuous.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.reference_price_origin_in_continuous.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.reference_price_origin_in_continuous.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.reference_price_origin_in_continuous, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reference Price Origin In Opening Call

euronext_optiq_marketdatagateway_sbe_v6_70.reference_price_origin_in_opening_call = {}

-- Size: Reference Price Origin In Opening Call
euronext_optiq_marketdatagateway_sbe_v6_70.reference_price_origin_in_opening_call.size = 1

-- Parse: Reference Price Origin In Opening Call
euronext_optiq_marketdatagateway_sbe_v6_70.reference_price_origin_in_opening_call.parse = TvbRange.uint

-- Display: Reference Price Origin In Opening Call
euronext_optiq_marketdatagateway_sbe_v6_70.reference_price_origin_in_opening_call.display = function(value)
  if value == 1 then
    return "Reference Price Origin In Opening Call: Internal (1)"
  end
  if value == 2 then
    return "Reference Price Origin In Opening Call: External (2)"
  end
  if value == 3 then
    return "Reference Price Origin In Opening Call: External Bbo (3)"
  end
  if value == 4 then
    return "Reference Price Origin In Opening Call: Opening Call Price (4)"
  end
  if value == 5 then
    return "Reference Price Origin In Opening Call: Mid Bbo Or Fair Value (5)"
  end
  if value == 6 then
    return "Reference Price Origin In Opening Call: Fair Value (6)"
  end
  if value == 7 then
    return "Reference Price Origin In Opening Call: Future Market Price (7)"
  end
  if value == 255 then
    return "Reference Price Origin In Opening Call: No Value"
  end

  return "Reference Price Origin In Opening Call: Unknown("..value..")"
end

-- Dissect: Reference Price Origin In Opening Call
euronext_optiq_marketdatagateway_sbe_v6_70.reference_price_origin_in_opening_call.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.reference_price_origin_in_opening_call.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.reference_price_origin_in_opening_call.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.reference_price_origin_in_opening_call.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.reference_price_origin_in_opening_call, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reference Price Origin In Trading Interruption

euronext_optiq_marketdatagateway_sbe_v6_70.reference_price_origin_in_trading_interruption = {}

-- Size: Reference Price Origin In Trading Interruption
euronext_optiq_marketdatagateway_sbe_v6_70.reference_price_origin_in_trading_interruption.size = 1

-- Parse: Reference Price Origin In Trading Interruption
euronext_optiq_marketdatagateway_sbe_v6_70.reference_price_origin_in_trading_interruption.parse = TvbRange.uint

-- Display: Reference Price Origin In Trading Interruption
euronext_optiq_marketdatagateway_sbe_v6_70.reference_price_origin_in_trading_interruption.display = function(value)
  if value == 1 then
    return "Reference Price Origin In Trading Interruption: Internal (1)"
  end
  if value == 2 then
    return "Reference Price Origin In Trading Interruption: External (2)"
  end
  if value == 3 then
    return "Reference Price Origin In Trading Interruption: External Bbo (3)"
  end
  if value == 4 then
    return "Reference Price Origin In Trading Interruption: Opening Call Price (4)"
  end
  if value == 5 then
    return "Reference Price Origin In Trading Interruption: Mid Bbo Or Fair Value (5)"
  end
  if value == 6 then
    return "Reference Price Origin In Trading Interruption: Fair Value (6)"
  end
  if value == 7 then
    return "Reference Price Origin In Trading Interruption: Future Market Price (7)"
  end
  if value == 255 then
    return "Reference Price Origin In Trading Interruption: No Value"
  end

  return "Reference Price Origin In Trading Interruption: Unknown("..value..")"
end

-- Dissect: Reference Price Origin In Trading Interruption
euronext_optiq_marketdatagateway_sbe_v6_70.reference_price_origin_in_trading_interruption.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.reference_price_origin_in_trading_interruption.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.reference_price_origin_in_trading_interruption.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.reference_price_origin_in_trading_interruption.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.reference_price_origin_in_trading_interruption, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reference Spread Table Id

euronext_optiq_marketdatagateway_sbe_v6_70.reference_spread_table_id = {}

-- Size: Reference Spread Table Id
euronext_optiq_marketdatagateway_sbe_v6_70.reference_spread_table_id.size = 2

-- Parse: Reference Spread Table Id
euronext_optiq_marketdatagateway_sbe_v6_70.reference_spread_table_id.parse = TvbRange.le_uint

-- Display: Reference Spread Table Id
euronext_optiq_marketdatagateway_sbe_v6_70.reference_spread_table_id.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Reference Spread Table Id: No Value"
  end

  return "Reference Spread Table Id: "..value
end

-- Dissect: Reference Spread Table Id
euronext_optiq_marketdatagateway_sbe_v6_70.reference_spread_table_id.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.reference_spread_table_id.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.reference_spread_table_id.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.reference_spread_table_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.reference_spread_table_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Repo Indicator

euronext_optiq_marketdatagateway_sbe_v6_70.repo_indicator = {}

-- Size: Repo Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.repo_indicator.size = 1

-- Parse: Repo Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.repo_indicator.parse = TvbRange.uint

-- Display: Repo Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.repo_indicator.display = function(value)
  if value == 0 then
    return "Repo Indicator: Instr Neither Eligible For Srd Or Loan And Lending Mkt (0)"
  end
  if value == 1 then
    return "Repo Indicator: Instr Eligible For Srd And For Loan And Lending Market (1)"
  end
  if value == 2 then
    return "Repo Indicator: Instr Eligible For The Srd Long Only (2)"
  end
  if value == 3 then
    return "Repo Indicator: Instr Eligible For Loan And Lending Mkt And For Srd Long Only (3)"
  end
  if value == 4 then
    return "Repo Indicator: Easy To Borrow Instr Eligible For Srd And For Loan And Lending Mkt (4)"
  end
  if value == 5 then
    return "Repo Indicator: Instr Eligible For The Loan And Lending Market (5)"
  end
  if value == 8 then
    return "Repo Indicator: Non Significant (8)"
  end
  if value == 255 then
    return "Repo Indicator: No Value"
  end

  return "Repo Indicator: Unknown("..value..")"
end

-- Dissect: Repo Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.repo_indicator.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.repo_indicator.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.repo_indicator.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.repo_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.repo_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Repo Settlement Date

euronext_optiq_marketdatagateway_sbe_v6_70.repo_settlement_date = {}

-- Size: Repo Settlement Date
euronext_optiq_marketdatagateway_sbe_v6_70.repo_settlement_date.size = 2

-- Parse: Repo Settlement Date
euronext_optiq_marketdatagateway_sbe_v6_70.repo_settlement_date.parse = TvbRange.le_uint

-- Display: Repo Settlement Date
euronext_optiq_marketdatagateway_sbe_v6_70.repo_settlement_date.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Repo Settlement Date: No Value"
  end

  return string.format("Repo Settlement Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Repo Settlement Date
euronext_optiq_marketdatagateway_sbe_v6_70.repo_settlement_date.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.repo_settlement_date.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.repo_settlement_date.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.repo_settlement_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.repo_settlement_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Retransmission End Time

euronext_optiq_marketdatagateway_sbe_v6_70.retransmission_end_time = {}

-- Size: Retransmission End Time
euronext_optiq_marketdatagateway_sbe_v6_70.retransmission_end_time.size = 8

-- Parse: Retransmission End Time
euronext_optiq_marketdatagateway_sbe_v6_70.retransmission_end_time.parse = TvbRange.le_uint64

-- Dissect: Retransmission End Time
euronext_optiq_marketdatagateway_sbe_v6_70.retransmission_end_time.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.retransmission_end_time.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.retransmission_end_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.retransmission_end_time
  if euronext_optiq_marketdatagateway_sbe_v6_70.timestamp_format == 3 then field = omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.retransmission_end_time_utc end

  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Retransmission End Time: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Retransmission Start Time

euronext_optiq_marketdatagateway_sbe_v6_70.retransmission_start_time = {}

-- Size: Retransmission Start Time
euronext_optiq_marketdatagateway_sbe_v6_70.retransmission_start_time.size = 8

-- Parse: Retransmission Start Time
euronext_optiq_marketdatagateway_sbe_v6_70.retransmission_start_time.parse = TvbRange.le_uint64

-- Dissect: Retransmission Start Time
euronext_optiq_marketdatagateway_sbe_v6_70.retransmission_start_time.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.retransmission_start_time.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.retransmission_start_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.retransmission_start_time
  if euronext_optiq_marketdatagateway_sbe_v6_70.timestamp_format == 3 then field = omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.retransmission_start_time_utc end

  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Retransmission Start Time: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Scheduled Event

euronext_optiq_marketdatagateway_sbe_v6_70.scheduled_event = {}

-- Size: Scheduled Event
euronext_optiq_marketdatagateway_sbe_v6_70.scheduled_event.size = 1

-- Parse: Scheduled Event
euronext_optiq_marketdatagateway_sbe_v6_70.scheduled_event.parse = TvbRange.uint

-- Display: Scheduled Event
euronext_optiq_marketdatagateway_sbe_v6_70.scheduled_event.display = function(value)
  if value == 0 then
    return "Scheduled Event: Cancel Previously Scheduled Event (0)"
  end
  if value == 1 then
    return "Scheduled Event: Reopening (1)"
  end
  if value == 3 then
    return "Scheduled Event: Resumption Of Trading (3)"
  end
  if value == 4 then
    return "Scheduled Event: Closed (4)"
  end
  if value == 5 then
    return "Scheduled Event: Expiry (5)"
  end
  if value == 6 then
    return "Scheduled Event: Wholesale Large In Scale Lis Trades Open Extension (6)"
  end
  if value == 7 then
    return "Scheduled Event: Wholesale Basis Trades Open Extension (7)"
  end
  if value == 8 then
    return "Scheduled Event: Wholesale Against Actuals Trades Open Extension (8)"
  end
  if value == 9 then
    return "Scheduled Event: Wholesale Large In Scale Lis Package Trades Open Extension (9)"
  end
  if value == 10 then
    return "Scheduled Event: Wholesale Exchange For Swaps Trades Open Extension (10)"
  end
  if value == 11 then
    return "Scheduled Event: Wholesale Trades Open Extension (11)"
  end
  if value == 12 then
    return "Scheduled Event: Suspension (12)"
  end
  if value == 13 then
    return "Scheduled Event: Collars Normal (13)"
  end
  if value == 14 then
    return "Scheduled Event: Collars Wide (14)"
  end
  if value == 15 then
    return "Scheduled Event: Pre Expiry (15)"
  end
  if value == 16 then
    return "Scheduled Event: Closing Price (16)"
  end
  if value == 17 then
    return "Scheduled Event: End Of Trading (17)"
  end
  if value == 18 then
    return "Scheduled Event: Order Entry Cancel Modify Enabled (18)"
  end
  if value == 19 then
    return "Scheduled Event: Order Entry Cancel Modify Disabled (19)"
  end
  if value == 20 then
    return "Scheduled Event: Order Cancel Only (20)"
  end
  if value == 21 then
    return "Scheduled Event: Restricted Trading (21)"
  end
  if value == 255 then
    return "Scheduled Event: No Value"
  end

  return "Scheduled Event: Unknown("..value..")"
end

-- Dissect: Scheduled Event
euronext_optiq_marketdatagateway_sbe_v6_70.scheduled_event.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.scheduled_event.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.scheduled_event.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.scheduled_event.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.scheduled_event, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Scheduled Event Time

euronext_optiq_marketdatagateway_sbe_v6_70.scheduled_event_time = {}

-- Size: Scheduled Event Time
euronext_optiq_marketdatagateway_sbe_v6_70.scheduled_event_time.size = 8

-- Parse: Scheduled Event Time
euronext_optiq_marketdatagateway_sbe_v6_70.scheduled_event_time.parse = TvbRange.le_uint64

-- Dissect: Scheduled Event Time
euronext_optiq_marketdatagateway_sbe_v6_70.scheduled_event_time.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.scheduled_event_time.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.scheduled_event_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.scheduled_event_time
  if euronext_optiq_marketdatagateway_sbe_v6_70.timestamp_format == 3 then field = omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.scheduled_event_time_utc end

  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Scheduled Event Time: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Schema Id: Identifier of the schema publishing the message

euronext_optiq_marketdatagateway_sbe_v6_70.schema_id = {}

-- Size: Schema Id
euronext_optiq_marketdatagateway_sbe_v6_70.schema_id.size = 2

-- Parse: Schema Id
euronext_optiq_marketdatagateway_sbe_v6_70.schema_id.parse = TvbRange.le_uint

-- Display: Schema Id
euronext_optiq_marketdatagateway_sbe_v6_70.schema_id.display = function(value)
  if value == 0 then
    return "Schema Id: Com Euronext Optiq Dd (0)"
  end

  return "Schema Id: Unknown("..value..")"
end

-- Dissect: Schema Id
euronext_optiq_marketdatagateway_sbe_v6_70.schema_id.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.schema_id.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.schema_id.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.schema_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.schema_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Second Notional Currency

euronext_optiq_marketdatagateway_sbe_v6_70.second_notional_currency = {}

-- Size: Second Notional Currency
euronext_optiq_marketdatagateway_sbe_v6_70.second_notional_currency.size = 3

-- Display: Second Notional Currency
euronext_optiq_marketdatagateway_sbe_v6_70.second_notional_currency.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Second Notional Currency: No Value"
  end

  return "Second Notional Currency: "..value
end

-- Dissect: Second Notional Currency
euronext_optiq_marketdatagateway_sbe_v6_70.second_notional_currency.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.second_notional_currency.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.second_notional_currency.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Second Notional Currency: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.second_notional_currency, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Security Condition

euronext_optiq_marketdatagateway_sbe_v6_70.security_condition = {}

-- Size: Security Condition
euronext_optiq_marketdatagateway_sbe_v6_70.security_condition.size = 1

-- Display: Security Condition
euronext_optiq_marketdatagateway_sbe_v6_70.security_condition.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Security Condition: No Value"
  end

  if value == "O" then
    return "Security Condition: Normal (O)"
  end
  if value == "D" then
    return "Security Condition: Ex Dividend (D)"
  end
  if value == "C" then
    return "Security Condition: Ex Cap (C)"
  end
  if value == "R" then
    return "Security Condition: Ex Rights (R)"
  end
  if value == "E" then
    return "Security Condition: Ex Entitlement (E)"
  end
  if value == "S" then
    return "Security Condition: Dealings Temporarily Suspended (S)"
  end
  if value == "N" then
    return "Security Condition: Not Listed (N)"
  end
  if value == 0 then
    return "Security Condition: No Value"
  end

  return "Security Condition: Unknown("..value..")"
end

-- Dissect: Security Condition
euronext_optiq_marketdatagateway_sbe_v6_70.security_condition.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.security_condition.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.security_condition.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Security Condition: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.security_condition, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sedol Code

euronext_optiq_marketdatagateway_sbe_v6_70.sedol_code = {}

-- Size: Sedol Code
euronext_optiq_marketdatagateway_sbe_v6_70.sedol_code.size = 7

-- Display: Sedol Code
euronext_optiq_marketdatagateway_sbe_v6_70.sedol_code.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Sedol Code: No Value"
  end

  return "Sedol Code: "..value
end

-- Dissect: Sedol Code
euronext_optiq_marketdatagateway_sbe_v6_70.sedol_code.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.sedol_code.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.sedol_code.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Sedol Code: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.sedol_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Session

euronext_optiq_marketdatagateway_sbe_v6_70.session = {}

-- Size: Session
euronext_optiq_marketdatagateway_sbe_v6_70.session.size = 1

-- Parse: Session
euronext_optiq_marketdatagateway_sbe_v6_70.session.parse = TvbRange.uint

-- Display: Session
euronext_optiq_marketdatagateway_sbe_v6_70.session.labels = {
  [0] = "Session: Session 0 (0)",
  [1] = "Session: Session 1 (1)",
  [2] = "Session: Session 2 (2)",
  [3] = "Session: Session 3 (3)",
  [4] = "Session: Session 4 (4)",
  [5] = "Session: Session 5 (5)",
  [6] = "Session: Session 6 (6)",
  [7] = "Session: Session 7 (7)",
  [8] = "Session: Session 8 (8)",
  [9] = "Session: Session 9 (9)",
}

euronext_optiq_marketdatagateway_sbe_v6_70.session.display = function(value)
  return euronext_optiq_marketdatagateway_sbe_v6_70.session.labels[value] or "Session: Unknown("..value..")"
end

-- Dissect: Session
euronext_optiq_marketdatagateway_sbe_v6_70.session.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.session.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.session.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.session, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Session Trading Day

euronext_optiq_marketdatagateway_sbe_v6_70.session_trading_day = {}

-- Size: Session Trading Day
euronext_optiq_marketdatagateway_sbe_v6_70.session_trading_day.size = 2

-- Parse: Session Trading Day
euronext_optiq_marketdatagateway_sbe_v6_70.session_trading_day.parse = TvbRange.le_uint

-- Display: Session Trading Day
euronext_optiq_marketdatagateway_sbe_v6_70.session_trading_day.display = function(value)
  return string.format("Session Trading Day: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Session Trading Day
euronext_optiq_marketdatagateway_sbe_v6_70.session_trading_day.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.session_trading_day.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.session_trading_day.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.session_trading_day.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.session_trading_day, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Settlement Date

euronext_optiq_marketdatagateway_sbe_v6_70.settlement_date = {}

-- Size: Settlement Date
euronext_optiq_marketdatagateway_sbe_v6_70.settlement_date.size = 2

-- Parse: Settlement Date
euronext_optiq_marketdatagateway_sbe_v6_70.settlement_date.parse = TvbRange.le_uint

-- Display: Settlement Date
euronext_optiq_marketdatagateway_sbe_v6_70.settlement_date.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Settlement Date: No Value"
  end

  return string.format("Settlement Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Settlement Date
euronext_optiq_marketdatagateway_sbe_v6_70.settlement_date.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.settlement_date.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.settlement_date.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.settlement_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.settlement_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Settlement Delay

euronext_optiq_marketdatagateway_sbe_v6_70.settlement_delay = {}

-- Size: Settlement Delay
euronext_optiq_marketdatagateway_sbe_v6_70.settlement_delay.size = 2

-- Display: Settlement Delay
euronext_optiq_marketdatagateway_sbe_v6_70.settlement_delay.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Settlement Delay: No Value"
  end

  return "Settlement Delay: "..value
end

-- Dissect: Settlement Delay
euronext_optiq_marketdatagateway_sbe_v6_70.settlement_delay.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.settlement_delay.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.settlement_delay.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Settlement Delay: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.settlement_delay, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Settlement Method

euronext_optiq_marketdatagateway_sbe_v6_70.settlement_method = {}

-- Size: Settlement Method
euronext_optiq_marketdatagateway_sbe_v6_70.settlement_method.size = 1

-- Display: Settlement Method
euronext_optiq_marketdatagateway_sbe_v6_70.settlement_method.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Settlement Method: No Value"
  end

  return "Settlement Method: "..value
end

-- Dissect: Settlement Method
euronext_optiq_marketdatagateway_sbe_v6_70.settlement_method.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.settlement_method.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.settlement_method.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Settlement Method: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.settlement_method, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Settlement Tick Size

euronext_optiq_marketdatagateway_sbe_v6_70.settlement_tick_size = {}

-- Size: Settlement Tick Size
euronext_optiq_marketdatagateway_sbe_v6_70.settlement_tick_size.size = 8

-- Parse: Settlement Tick Size
euronext_optiq_marketdatagateway_sbe_v6_70.settlement_tick_size.parse = TvbRange.le_uint64

-- Display: Settlement Tick Size
euronext_optiq_marketdatagateway_sbe_v6_70.settlement_tick_size.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Settlement Tick Size: No Value"
  end

  return "Settlement Tick Size: "..value
end

-- Dissect: Settlement Tick Size
euronext_optiq_marketdatagateway_sbe_v6_70.settlement_tick_size.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.settlement_tick_size.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.settlement_tick_size.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.settlement_tick_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.settlement_tick_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Share Amount In Issue

euronext_optiq_marketdatagateway_sbe_v6_70.share_amount_in_issue = {}

-- Size: Share Amount In Issue
euronext_optiq_marketdatagateway_sbe_v6_70.share_amount_in_issue.size = 8

-- Parse: Share Amount In Issue
euronext_optiq_marketdatagateway_sbe_v6_70.share_amount_in_issue.parse = TvbRange.le_int64

-- Display: Share Amount In Issue
euronext_optiq_marketdatagateway_sbe_v6_70.share_amount_in_issue.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Share Amount In Issue: No Value"
  end

  return "Share Amount In Issue: "..value
end

-- Dissect: Share Amount In Issue
euronext_optiq_marketdatagateway_sbe_v6_70.share_amount_in_issue.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.share_amount_in_issue.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.share_amount_in_issue.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.share_amount_in_issue.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.share_amount_in_issue, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Snapshot Time

euronext_optiq_marketdatagateway_sbe_v6_70.snapshot_time = {}

-- Size: Snapshot Time
euronext_optiq_marketdatagateway_sbe_v6_70.snapshot_time.size = 8

-- Parse: Snapshot Time
euronext_optiq_marketdatagateway_sbe_v6_70.snapshot_time.parse = TvbRange.le_uint64

-- Dissect: Snapshot Time
euronext_optiq_marketdatagateway_sbe_v6_70.snapshot_time.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.snapshot_time.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.snapshot_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.snapshot_time
  if euronext_optiq_marketdatagateway_sbe_v6_70.timestamp_format == 3 then field = omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.snapshot_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Start Time Vwap

euronext_optiq_marketdatagateway_sbe_v6_70.start_time_vwap = {}

-- Size: Start Time Vwap
euronext_optiq_marketdatagateway_sbe_v6_70.start_time_vwap.size = 4

-- Parse: Start Time Vwap
euronext_optiq_marketdatagateway_sbe_v6_70.start_time_vwap.parse = TvbRange.le_uint

-- Display: Start Time Vwap
euronext_optiq_marketdatagateway_sbe_v6_70.start_time_vwap.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Start Time Vwap: No Value"
  end

  return "Start Time Vwap: "..value
end

-- Dissect: Start Time Vwap
euronext_optiq_marketdatagateway_sbe_v6_70.start_time_vwap.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.start_time_vwap.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.start_time_vwap.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.start_time_vwap.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.start_time_vwap, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Stats Update Type

euronext_optiq_marketdatagateway_sbe_v6_70.stats_update_type = {}

-- Size: Stats Update Type
euronext_optiq_marketdatagateway_sbe_v6_70.stats_update_type.size = 1

-- Parse: Stats Update Type
euronext_optiq_marketdatagateway_sbe_v6_70.stats_update_type.parse = TvbRange.uint

-- Display: Stats Update Type
euronext_optiq_marketdatagateway_sbe_v6_70.stats_update_type.labels = {
  [5] = "Stats Update Type: Daily High (5)",
  [6] = "Stats Update Type: Daily Low (6)",
  [7] = "Stats Update Type: Yearly High (7)",
  [8] = "Stats Update Type: Yearly Low (8)",
  [9] = "Stats Update Type: Lifetime High (9)",
  [10] = "Stats Update Type: Lifetime Low (10)",
  [14] = "Stats Update Type: Variation Last Price (14)",
  [15] = "Stats Update Type: Open Price (15)",
  [16] = "Stats Update Type: Trade Count (16)",
  [17] = "Stats Update Type: Last Traded Price (17)",
  [18] = "Stats Update Type: Percent Variation Previous Close (18)",
  [19] = "Stats Update Type: Off Book Cumul Qty (19)",
  [21] = "Stats Update Type: On Book Auction Cumul Qty (21)",
  [22] = "Stats Update Type: On Book Continuous Cumul Qty (22)",
  [23] = "Stats Update Type: On And Off Book Cumul Qty (23)",
  [24] = "Stats Update Type: Lifetime Contract High (24)",
  [25] = "Stats Update Type: Lifetime Contract Low (25)",
}

euronext_optiq_marketdatagateway_sbe_v6_70.stats_update_type.display = function(value)
  return euronext_optiq_marketdatagateway_sbe_v6_70.stats_update_type.labels[value] or "Stats Update Type: Unknown("..value..")"
end

-- Dissect: Stats Update Type
euronext_optiq_marketdatagateway_sbe_v6_70.stats_update_type.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.stats_update_type.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.stats_update_type.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.stats_update_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.stats_update_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Stats Update Value

euronext_optiq_marketdatagateway_sbe_v6_70.stats_update_value = {}

-- Size: Stats Update Value
euronext_optiq_marketdatagateway_sbe_v6_70.stats_update_value.size = 8

-- Parse: Stats Update Value
euronext_optiq_marketdatagateway_sbe_v6_70.stats_update_value.parse = TvbRange.le_int64

-- Display: Stats Update Value
euronext_optiq_marketdatagateway_sbe_v6_70.stats_update_value.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Stats Update Value: No Value"
  end

  return "Stats Update Value: "..value
end

-- Dissect: Stats Update Value
euronext_optiq_marketdatagateway_sbe_v6_70.stats_update_value.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.stats_update_value.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.stats_update_value.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.stats_update_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.stats_update_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Status Reason

euronext_optiq_marketdatagateway_sbe_v6_70.status_reason = {}

-- Size: Status Reason
euronext_optiq_marketdatagateway_sbe_v6_70.status_reason.size = 1

-- Parse: Status Reason
euronext_optiq_marketdatagateway_sbe_v6_70.status_reason.parse = TvbRange.uint

-- Display: Status Reason
euronext_optiq_marketdatagateway_sbe_v6_70.status_reason.display = function(value)
  if value == 0 then
    return "Status Reason: Scheduled (0)"
  end
  if value == 4 then
    return "Status Reason: Collars Breach (4)"
  end
  if value == 7 then
    return "Status Reason: Automatic Reopening (7)"
  end
  if value == 8 then
    return "Status Reason: No Liquidity Provider (8)"
  end
  if value == 11 then
    return "Status Reason: Knock In By Issuer (11)"
  end
  if value == 12 then
    return "Status Reason: Knock Out By Exchange (12)"
  end
  if value == 13 then
    return "Status Reason: Knock Out By Issuer (13)"
  end
  if value == 15 then
    return "Status Reason: Action By Market Operations (15)"
  end
  if value == 16 then
    return "Status Reason: Waiting For Tradable State (16)"
  end
  if value == 20 then
    return "Status Reason: New Listing (20)"
  end
  if value == 21 then
    return "Status Reason: Due To Underlying (21)"
  end
  if value == 22 then
    return "Status Reason: Outside Of Lp Quotes (22)"
  end
  if value == 23 then
    return "Status Reason: Technical (23)"
  end
  if value == 24 then
    return "Status Reason: Due To Leg (24)"
  end
  if value == 25 then
    return "Status Reason: Due To Main Market (25)"
  end
  if value == 255 then
    return "Status Reason: No Value"
  end

  return "Status Reason: Unknown("..value..")"
end

-- Dissect: Status Reason
euronext_optiq_marketdatagateway_sbe_v6_70.status_reason.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.status_reason.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.status_reason.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.status_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.status_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Strategy Code

euronext_optiq_marketdatagateway_sbe_v6_70.strategy_code = {}

-- Size: Strategy Code
euronext_optiq_marketdatagateway_sbe_v6_70.strategy_code.size = 1

-- Display: Strategy Code
euronext_optiq_marketdatagateway_sbe_v6_70.strategy_code.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Strategy Code: No Value"
  end

  if value == "A" then
    return "Strategy Code: Jelly Roll (A)"
  end
  if value == "B" then
    return "Strategy Code: Butterfly (B)"
  end
  if value == "C" then
    return "Strategy Code: Call Or Put Cabinet (C)"
  end
  if value == "D" then
    return "Strategy Code: Spread (D)"
  end
  if value == "E" then
    return "Strategy Code: Calendar Spread (E)"
  end
  if value == "F" then
    return "Strategy Code: Diagonal Calendar Spread (F)"
  end
  if value == "G" then
    return "Strategy Code: Guts (G)"
  end
  if value == "H" then
    return "Strategy Code: Two By One Ratio Spread (H)"
  end
  if value == "I" then
    return "Strategy Code: Iron Butterfly (I)"
  end
  if value == "J" then
    return "Strategy Code: Combo (J)"
  end
  if value == "K" then
    return "Strategy Code: Strangle (K)"
  end
  if value == "L" then
    return "Strategy Code: Ladder (L)"
  end
  if value == "M" then
    return "Strategy Code: Strip (M)"
  end
  if value == "N" then
    return "Strategy Code: Straddle Calendar Spread (N)"
  end
  if value == "O" then
    return "Strategy Code: Pack (O)"
  end
  if value == "P" then
    return "Strategy Code: Diagonal Straddle Calendar Spread (P)"
  end
  if value == "Q" then
    return "Strategy Code: Simple Inter Commodity Spread (Q)"
  end
  if value == "R" then
    return "Strategy Code: Conversion Reversal (R)"
  end
  if value == "S" then
    return "Strategy Code: Straddle (S)"
  end
  if value == "V" then
    return "Strategy Code: Volatility Trade (V)"
  end
  if value == "W" then
    return "Strategy Code: Condor (W)"
  end
  if value == "X" then
    return "Strategy Code: Box (X)"
  end
  if value == "Y" then
    return "Strategy Code: Bundle (Y)"
  end
  if value == "Z" then
    return "Strategy Code: Reduced Tick Spread (Z)"
  end
  if value == "a" then
    return "Strategy Code: Ladder Versus Underlying (a)"
  end
  if value == "b" then
    return "Strategy Code: Butterfly Versus Underlying (b)"
  end
  if value == "c" then
    return "Strategy Code: Call Spread Versus Put Versus Underlying (c)"
  end
  if value == "d" then
    return "Strategy Code: Call Or Put Spread Versus Underlying (d)"
  end
  if value == "e" then
    return "Strategy Code: Call Or Put Calendar Spread Versus Underlying (e)"
  end
  if value == "f" then
    return "Strategy Code: Call Put Diagonal Calendar Spread Versus Underlying (f)"
  end
  if value == "g" then
    return "Strategy Code: Guts Versus Underlying (g)"
  end
  if value == "h" then
    return "Strategy Code: Two By One Call Or Put Ratio Spread Versus Underlying (h)"
  end
  if value == "i" then
    return "Strategy Code: Iron Butterfly Versus Underlying (i)"
  end
  if value == "j" then
    return "Strategy Code: Combo Versus Underlying (j)"
  end
  if value == "k" then
    return "Strategy Code: Strangle Versus Underlying (k)"
  end
  if value == "m" then
    return "Strategy Code: Exchange For Physical (m)"
  end
  if value == "n" then
    return "Strategy Code: Straddle Calendar Spread Versus Underlying (n)"
  end
  if value == "p" then
    return "Strategy Code: Put Spread Versus Call Versus Underlying (p)"
  end
  if value == "q" then
    return "Strategy Code: Diagonal Straddle Calendar Spread Versus Underlying (q)"
  end
  if value == "r" then
    return "Strategy Code: Synthetic (r)"
  end
  if value == "s" then
    return "Strategy Code: Straddle Versus Underlying (s)"
  end
  if value == "t" then
    return "Strategy Code: Condor Versus Underlying (t)"
  end
  if value == "u" then
    return "Strategy Code: Buy Write (u)"
  end
  if value == "v" then
    return "Strategy Code: Iron Condor Versus Underlying (v)"
  end
  if value == "w" then
    return "Strategy Code: Iron Condor (w)"
  end
  if value == "x" then
    return "Strategy Code: Call Spread Versus Sell A Put (x)"
  end
  if value == "y" then
    return "Strategy Code: Put Spread Versus Sell A Call (y)"
  end
  if value == "z" then
    return "Strategy Code: Put Straddle Versus Sell A Call Or A Put (z)"
  end
  if value == "T" then
    return "Strategy Code: Ics One Sided Combination Same Expiry (T)"
  end
  if value == "U" then
    return "Strategy Code: Ics Two Sided Combination Same Expiry (U)"
  end
  if value == "l" then
    return "Strategy Code: Ratio Inter Contract Spread (l)"
  end
  if value == "1" then
    return "Strategy Code: Call Spread Versus Put Or Put Spread Versus Call (1)"
  end
  if value == "2" then
    return "Strategy Code: Ratio Spread Option (2)"
  end

  return "Strategy Code: Unknown("..value..")"
end

-- Dissect: Strategy Code
euronext_optiq_marketdatagateway_sbe_v6_70.strategy_code.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.strategy_code.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.strategy_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.strategy_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Strike Currency

euronext_optiq_marketdatagateway_sbe_v6_70.strike_currency = {}

-- Size: Strike Currency
euronext_optiq_marketdatagateway_sbe_v6_70.strike_currency.size = 3

-- Display: Strike Currency
euronext_optiq_marketdatagateway_sbe_v6_70.strike_currency.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Strike Currency: No Value"
  end

  return "Strike Currency: "..value
end

-- Dissect: Strike Currency
euronext_optiq_marketdatagateway_sbe_v6_70.strike_currency.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.strike_currency.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.strike_currency.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Strike Currency: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.strike_currency, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Strike Currency Indicator

euronext_optiq_marketdatagateway_sbe_v6_70.strike_currency_indicator = {}

-- Size: Strike Currency Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.strike_currency_indicator.size = 1

-- Parse: Strike Currency Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.strike_currency_indicator.parse = TvbRange.uint

-- Display: Strike Currency Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.strike_currency_indicator.display = function(value)
  if value == 0 then
    return "Strike Currency Indicator: Change Rate Not Applied To The Strike Price (0)"
  end
  if value == 1 then
    return "Strike Currency Indicator: Change Rate Applied To The Strike Price (1)"
  end
  if value == 255 then
    return "Strike Currency Indicator: No Value"
  end

  return "Strike Currency Indicator: Unknown("..value..")"
end

-- Dissect: Strike Currency Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.strike_currency_indicator.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.strike_currency_indicator.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.strike_currency_indicator.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.strike_currency_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.strike_currency_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Strike Price

euronext_optiq_marketdatagateway_sbe_v6_70.strike_price = {}

-- Size: Strike Price
euronext_optiq_marketdatagateway_sbe_v6_70.strike_price.size = 8

-- Parse: Strike Price
euronext_optiq_marketdatagateway_sbe_v6_70.strike_price.parse = TvbRange.le_int64

-- Display: Strike Price
euronext_optiq_marketdatagateway_sbe_v6_70.strike_price.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Strike Price: No Value"
  end

  return "Strike Price: "..value
end

-- Dissect: Strike Price
euronext_optiq_marketdatagateway_sbe_v6_70.strike_price.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.strike_price.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.strike_price.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.strike_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Strike Price Decimals

euronext_optiq_marketdatagateway_sbe_v6_70.strike_price_decimals = {}

-- Size: Strike Price Decimals
euronext_optiq_marketdatagateway_sbe_v6_70.strike_price_decimals.size = 1

-- Parse: Strike Price Decimals
euronext_optiq_marketdatagateway_sbe_v6_70.strike_price_decimals.parse = TvbRange.uint

-- Display: Strike Price Decimals
euronext_optiq_marketdatagateway_sbe_v6_70.strike_price_decimals.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Strike Price Decimals: No Value"
  end

  return "Strike Price Decimals: "..value
end

-- Dissect: Strike Price Decimals
euronext_optiq_marketdatagateway_sbe_v6_70.strike_price_decimals.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.strike_price_decimals.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.strike_price_decimals.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.strike_price_decimals.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.strike_price_decimals, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Strike Price Decimals Ratio

euronext_optiq_marketdatagateway_sbe_v6_70.strike_price_decimals_ratio = {}

-- Size: Strike Price Decimals Ratio
euronext_optiq_marketdatagateway_sbe_v6_70.strike_price_decimals_ratio.size = 1

-- Parse: Strike Price Decimals Ratio
euronext_optiq_marketdatagateway_sbe_v6_70.strike_price_decimals_ratio.parse = TvbRange.uint

-- Display: Strike Price Decimals Ratio
euronext_optiq_marketdatagateway_sbe_v6_70.strike_price_decimals_ratio.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Strike Price Decimals Ratio: No Value"
  end

  return "Strike Price Decimals Ratio: "..value
end

-- Dissect: Strike Price Decimals Ratio
euronext_optiq_marketdatagateway_sbe_v6_70.strike_price_decimals_ratio.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.strike_price_decimals_ratio.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.strike_price_decimals_ratio.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.strike_price_decimals_ratio.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.strike_price_decimals_ratio, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol Index

euronext_optiq_marketdatagateway_sbe_v6_70.symbol_index = {}

-- Size: Symbol Index
euronext_optiq_marketdatagateway_sbe_v6_70.symbol_index.size = 4

-- Parse: Symbol Index
euronext_optiq_marketdatagateway_sbe_v6_70.symbol_index.parse = TvbRange.le_uint

-- Display: Symbol Index
euronext_optiq_marketdatagateway_sbe_v6_70.symbol_index.display = function(value)
  return "Symbol Index: "..value
end

-- Dissect: Symbol Index
euronext_optiq_marketdatagateway_sbe_v6_70.symbol_index.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.symbol_index.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.symbol_index.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.symbol_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.symbol_index, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol Index Optional: symbolIndex

euronext_optiq_marketdatagateway_sbe_v6_70.symbol_index_optional = {}

-- Size: Symbol Index Optional
euronext_optiq_marketdatagateway_sbe_v6_70.symbol_index_optional.size = 4

-- Parse: Symbol Index Optional
euronext_optiq_marketdatagateway_sbe_v6_70.symbol_index_optional.parse = TvbRange.le_uint

-- Display: Symbol Index Optional
euronext_optiq_marketdatagateway_sbe_v6_70.symbol_index_optional.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Symbol Index Optional: No Value"
  end

  return "Symbol Index Optional: "..value
end

-- Dissect: Symbol Index Optional
euronext_optiq_marketdatagateway_sbe_v6_70.symbol_index_optional.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.symbol_index_optional.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.symbol_index_optional.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.symbol_index_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.symbol_index_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Tax Code

euronext_optiq_marketdatagateway_sbe_v6_70.tax_code = {}

-- Size: Tax Code
euronext_optiq_marketdatagateway_sbe_v6_70.tax_code.size = 1

-- Parse: Tax Code
euronext_optiq_marketdatagateway_sbe_v6_70.tax_code.parse = TvbRange.uint

-- Display: Tax Code
euronext_optiq_marketdatagateway_sbe_v6_70.tax_code.display = function(value)
  if value == 0 then
    return "Tax Code: Not Eligible To Pea The Stock Has Never Been A Monory Stock (0)"
  end
  if value == 3 then
    return "Tax Code: Eligible To Pea (3)"
  end
  if value == 9 then
    return "Tax Code: Not Provided (9)"
  end
  if value == 255 then
    return "Tax Code: No Value"
  end

  return "Tax Code: Unknown("..value..")"
end

-- Dissect: Tax Code
euronext_optiq_marketdatagateway_sbe_v6_70.tax_code.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.tax_code.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.tax_code.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.tax_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.tax_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Tax Description Attaching To A Dividend

euronext_optiq_marketdatagateway_sbe_v6_70.tax_description_attaching_to_a_dividend = {}

-- Size: Tax Description Attaching To A Dividend
euronext_optiq_marketdatagateway_sbe_v6_70.tax_description_attaching_to_a_dividend.size = 1

-- Display: Tax Description Attaching To A Dividend
euronext_optiq_marketdatagateway_sbe_v6_70.tax_description_attaching_to_a_dividend.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Tax Description Attaching To A Dividend: No Value"
  end

  if value == "D" then
    return "Tax Description Attaching To A Dividend: Deduced At Source (D)"
  end
  if value == 0 then
    return "Tax Description Attaching To A Dividend: No Value"
  end

  return "Tax Description Attaching To A Dividend: Unknown("..value..")"
end

-- Dissect: Tax Description Attaching To A Dividend
euronext_optiq_marketdatagateway_sbe_v6_70.tax_description_attaching_to_a_dividend.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.tax_description_attaching_to_a_dividend.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.tax_description_attaching_to_a_dividend.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Tax Description Attaching To A Dividend: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.tax_description_attaching_to_a_dividend, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Technical Notification Type

euronext_optiq_marketdatagateway_sbe_v6_70.technical_notification_type = {}

-- Size: Technical Notification Type
euronext_optiq_marketdatagateway_sbe_v6_70.technical_notification_type.size = 1

-- Parse: Technical Notification Type
euronext_optiq_marketdatagateway_sbe_v6_70.technical_notification_type.parse = TvbRange.uint

-- Display: Technical Notification Type
euronext_optiq_marketdatagateway_sbe_v6_70.technical_notification_type.labels = {
  [1] = "Technical Notification Type: Instrument Book Retransmission End (1)",
  [10] = "Technical Notification Type: Trade Retransmission Start (10)",
  [11] = "Technical Notification Type: Trade Retransmission End (11)",
}

euronext_optiq_marketdatagateway_sbe_v6_70.technical_notification_type.display = function(value)
  return euronext_optiq_marketdatagateway_sbe_v6_70.technical_notification_type.labels[value] or "Technical Notification Type: Unknown("..value..")"
end

-- Dissect: Technical Notification Type
euronext_optiq_marketdatagateway_sbe_v6_70.technical_notification_type.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.technical_notification_type.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.technical_notification_type.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.technical_notification_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.technical_notification_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Template Id: Template ID used to encode the message

euronext_optiq_marketdatagateway_sbe_v6_70.template_id = {}

-- Size: Template Id
euronext_optiq_marketdatagateway_sbe_v6_70.template_id.size = 2

-- Parse: Template Id
euronext_optiq_marketdatagateway_sbe_v6_70.template_id.parse = TvbRange.le_uint

-- Display: Template Id
euronext_optiq_marketdatagateway_sbe_v6_70.template_id.labels = {
  [1103] = "Template Id: Health Status Message (1103)",
  [1101] = "Template Id: Start Of Day Message (1101)",
  [1102] = "Template Id: End Of Day Message (1102)",
  [1106] = "Template Id: Technical Notification Message (1106)",
  [1001] = "Template Id: Market Update Message (1001)",
  [1002] = "Template Id: Order Update Message (1002)",
  [1003] = "Template Id: Price Update Message (1003)",
  [1004] = "Template Id: Full Trade Information Message (1004)",
  [1005] = "Template Id: Market Status Change Message (1005)",
  [1006] = "Template Id: Timetable Message (1006)",
  [1007] = "Template Id: Standing Data Message (1007)",
  [1008] = "Template Id: Real Time Index Message (1008)",
  [1009] = "Template Id: Statistics Message (1009)",
  [1011] = "Template Id: Index Summary Message (1011)",
  [1012] = "Template Id: Strategy Standing Data Message (1012)",
  [1013] = "Template Id: Contract Standing Data Message (1013)",
  [1014] = "Template Id: Outright Standing Data Message (1014)",
  [1015] = "Template Id: Long Order Update Message (1015)",
  [1016] = "Template Id: Lis Package Structure Message (1016)",
  [1026] = "Template Id: Apa Quotes Message (1026)",
  [1027] = "Template Id: Apa Standing Data Message (1027)",
  [1028] = "Template Id: Apa Full Trade Information Message (1028)",
  [1201] = "Template Id: Bf Instrument Reference Message (1201)",
  [1202] = "Template Id: Bf Trade Message (1202)",
  [1203] = "Template Id: Bfnav Message (1203)",
  [1204] = "Template Id: Bf Instrument Suspension Message (1204)",
  [2101] = "Template Id: Start Of Snapshot Message (2101)",
  [2102] = "Template Id: End Of Snapshot Message (2102)",
}

euronext_optiq_marketdatagateway_sbe_v6_70.template_id.display = function(value)
  return euronext_optiq_marketdatagateway_sbe_v6_70.template_id.labels[value] or "Template Id: Unknown("..value..")"
end

-- Dissect: Template Id
euronext_optiq_marketdatagateway_sbe_v6_70.template_id.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.template_id.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.template_id.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.template_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.template_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Threshold Lis Post Trade 120mn

euronext_optiq_marketdatagateway_sbe_v6_70.threshold_lis_post_trade_120mn = {}

-- Size: Threshold Lis Post Trade 120mn
euronext_optiq_marketdatagateway_sbe_v6_70.threshold_lis_post_trade_120mn.size = 8

-- Parse: Threshold Lis Post Trade 120mn
euronext_optiq_marketdatagateway_sbe_v6_70.threshold_lis_post_trade_120mn.parse = TvbRange.le_uint64

-- Display: Threshold Lis Post Trade 120mn
euronext_optiq_marketdatagateway_sbe_v6_70.threshold_lis_post_trade_120mn.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Threshold Lis Post Trade 120mn: No Value"
  end

  return "Threshold Lis Post Trade 120mn: "..value
end

-- Dissect: Threshold Lis Post Trade 120mn
euronext_optiq_marketdatagateway_sbe_v6_70.threshold_lis_post_trade_120mn.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.threshold_lis_post_trade_120mn.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.threshold_lis_post_trade_120mn.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.threshold_lis_post_trade_120mn.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.threshold_lis_post_trade_120mn, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Threshold Lis Post Trade 60mn

euronext_optiq_marketdatagateway_sbe_v6_70.threshold_lis_post_trade_60mn = {}

-- Size: Threshold Lis Post Trade 60mn
euronext_optiq_marketdatagateway_sbe_v6_70.threshold_lis_post_trade_60mn.size = 8

-- Parse: Threshold Lis Post Trade 60mn
euronext_optiq_marketdatagateway_sbe_v6_70.threshold_lis_post_trade_60mn.parse = TvbRange.le_uint64

-- Display: Threshold Lis Post Trade 60mn
euronext_optiq_marketdatagateway_sbe_v6_70.threshold_lis_post_trade_60mn.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Threshold Lis Post Trade 60mn: No Value"
  end

  return "Threshold Lis Post Trade 60mn: "..value
end

-- Dissect: Threshold Lis Post Trade 60mn
euronext_optiq_marketdatagateway_sbe_v6_70.threshold_lis_post_trade_60mn.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.threshold_lis_post_trade_60mn.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.threshold_lis_post_trade_60mn.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.threshold_lis_post_trade_60mn.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.threshold_lis_post_trade_60mn, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Threshold Lis Post Trade Eod

euronext_optiq_marketdatagateway_sbe_v6_70.threshold_lis_post_trade_eod = {}

-- Size: Threshold Lis Post Trade Eod
euronext_optiq_marketdatagateway_sbe_v6_70.threshold_lis_post_trade_eod.size = 8

-- Parse: Threshold Lis Post Trade Eod
euronext_optiq_marketdatagateway_sbe_v6_70.threshold_lis_post_trade_eod.parse = TvbRange.le_uint64

-- Display: Threshold Lis Post Trade Eod
euronext_optiq_marketdatagateway_sbe_v6_70.threshold_lis_post_trade_eod.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Threshold Lis Post Trade Eod: No Value"
  end

  return "Threshold Lis Post Trade Eod: "..value
end

-- Dissect: Threshold Lis Post Trade Eod
euronext_optiq_marketdatagateway_sbe_v6_70.threshold_lis_post_trade_eod.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.threshold_lis_post_trade_eod.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.threshold_lis_post_trade_eod.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.threshold_lis_post_trade_eod.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.threshold_lis_post_trade_eod, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Tick Size Index Id

euronext_optiq_marketdatagateway_sbe_v6_70.tick_size_index_id = {}

-- Size: Tick Size Index Id
euronext_optiq_marketdatagateway_sbe_v6_70.tick_size_index_id.size = 2

-- Parse: Tick Size Index Id
euronext_optiq_marketdatagateway_sbe_v6_70.tick_size_index_id.parse = TvbRange.le_uint

-- Display: Tick Size Index Id
euronext_optiq_marketdatagateway_sbe_v6_70.tick_size_index_id.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Tick Size Index Id: No Value"
  end

  return "Tick Size Index Id: "..value
end

-- Dissect: Tick Size Index Id
euronext_optiq_marketdatagateway_sbe_v6_70.tick_size_index_id.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.tick_size_index_id.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.tick_size_index_id.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.tick_size_index_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.tick_size_index_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Reference

euronext_optiq_marketdatagateway_sbe_v6_70.trade_reference = {}

-- Size: Trade Reference
euronext_optiq_marketdatagateway_sbe_v6_70.trade_reference.size = 30

-- Display: Trade Reference
euronext_optiq_marketdatagateway_sbe_v6_70.trade_reference.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Trade Reference: No Value"
  end

  return "Trade Reference: "..value
end

-- Dissect: Trade Reference
euronext_optiq_marketdatagateway_sbe_v6_70.trade_reference.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.trade_reference.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.trade_reference.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Trade Reference: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.trade_reference, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Type

euronext_optiq_marketdatagateway_sbe_v6_70.trade_type = {}

-- Size: Trade Type
euronext_optiq_marketdatagateway_sbe_v6_70.trade_type.size = 1

-- Parse: Trade Type
euronext_optiq_marketdatagateway_sbe_v6_70.trade_type.parse = TvbRange.uint

-- Display: Trade Type
euronext_optiq_marketdatagateway_sbe_v6_70.trade_type.labels = {
  [1] = "Trade Type: Conventional Trade (1)",
  [2] = "Trade Type: Large In Scale Lis Trade (2)",
  [3] = "Trade Type: Basis Trade (3)",
  [4] = "Trade Type: Large In Scale Lis Package Trade (4)",
  [5] = "Trade Type: Guaranteed Cross Trade (5)",
  [6] = "Trade Type: Against Actual Trade (6)",
  [7] = "Trade Type: Asset Allocation Trade (7)",
  [9] = "Trade Type: Exchange For Swap Trade (9)",
  [10] = "Trade Type: Exchange For Physical Trade Cash Leg (10)",
  [11] = "Trade Type: Strategy Leg Conventional Trade (11)",
  [12] = "Trade Type: Strategy Leg Large In Scale Lis Trade (12)",
  [13] = "Trade Type: Strategy Leg Basis Trade (13)",
  [14] = "Trade Type: Strategy Leg Guaranteed Cross Trade (14)",
  [15] = "Trade Type: Strategy Leg Against Actual Trade (15)",
  [16] = "Trade Type: Strategy Leg Asset Allocation Trade (16)",
  [18] = "Trade Type: Strategy Leg Exchange For Swap Trade (18)",
  [19] = "Trade Type: Strategy Leg Exchange For Physical Trade (19)",
  [20] = "Trade Type: Bo B Trade (20)",
  [22] = "Trade Type: Atom X Trade (22)",
  [24] = "Trade Type: Trade Cancellation (24)",
  [25] = "Trade Type: Out Of Market Trade (25)",
  [26] = "Trade Type: Delta Neutral Trade Underlying Cash Leg (26)",
  [27] = "Trade Type: Market Vwap Operation Trade (27)",
  [28] = "Trade Type: Euronext Fund Service Trade (28)",
  [29] = "Trade Type: Secondary Listing Trade (29)",
  [30] = "Trade Type: Request For Cross Trade (30)",
  [31] = "Trade Type: Request For Cross Strategy Leg Trade (31)",
  [32] = "Trade Type: Trade Publication (32)",
  [33] = "Trade Type: Dark Trade (33)",
  [34] = "Trade Type: Delta Neutral Trade Underlying Future Leg (34)",
  [36] = "Trade Type: Total Traded Volume (36)",
  [37] = "Trade Type: Etf Mtf Nav Trade Price In Bp (37)",
  [38] = "Trade Type: Etf Mtf Nav Dark Trade Price In Bp (38)",
  [39] = "Trade Type: Guaranteed Cross Negotiated Deal Nliq (39)",
  [40] = "Trade Type: Guaranteed Cross Negotiated Deal Oilq (40)",
  [41] = "Trade Type: Large In Scale Trade (41)",
  [42] = "Trade Type: Large In Scale Trade In Basis Points (42)",
  [43] = "Trade Type: Large In Scale Package Trade In Basis Points (43)",
  [44] = "Trade Type: Strategy Leg Large In Scale Trade In Basis Points (44)",
  [45] = "Trade Type: Trade Reversal (45)",
  [46] = "Trade Type: Non Standard Settlement (46)",
  [47] = "Trade Type: Repurchase Agreement Repo (47)",
  [48] = "Trade Type: Exchange Granted Trade (48)",
  [49] = "Trade Type: Other (49)",
  [50] = "Trade Type: Odd Lot (50)",
  [100] = "Trade Type: Conventional Trade Provisional Price (100)",
  [101] = "Trade Type: Large In Scale Lis Trade Provisional Price (101)",
  [102] = "Trade Type: Large In Scale Lis Package Trade Provisional Price (102)",
  [103] = "Trade Type: Issuing Or Tender Offer Trade (103)",
  [104] = "Trade Type: Rfq Trade (104)",
  [105] = "Trade Type: Avd Trade (105)",
  [106] = "Trade Type: Strategy Leg Conventional Trade Provisional Price (106)",
  [107] = "Trade Type: Block Standard Trade (107)",
  [108] = "Trade Type: Block Nfc Auction Trade (108)",
  [109] = "Trade Type: Block Historical Trade (109)",
}

euronext_optiq_marketdatagateway_sbe_v6_70.trade_type.display = function(value)
  return euronext_optiq_marketdatagateway_sbe_v6_70.trade_type.labels[value] or "Trade Type: Unknown("..value..")"
end

-- Dissect: Trade Type
euronext_optiq_marketdatagateway_sbe_v6_70.trade_type.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.trade_type.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.trade_type.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.trade_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.trade_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Unique Identifier

euronext_optiq_marketdatagateway_sbe_v6_70.trade_unique_identifier = {}

-- Size: Trade Unique Identifier
euronext_optiq_marketdatagateway_sbe_v6_70.trade_unique_identifier.size = 16

-- Display: Trade Unique Identifier
euronext_optiq_marketdatagateway_sbe_v6_70.trade_unique_identifier.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Trade Unique Identifier: No Value"
  end

  return "Trade Unique Identifier: "..value
end

-- Dissect: Trade Unique Identifier
euronext_optiq_marketdatagateway_sbe_v6_70.trade_unique_identifier.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.trade_unique_identifier.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.trade_unique_identifier.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Trade Unique Identifier: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.trade_unique_identifier, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Currency

euronext_optiq_marketdatagateway_sbe_v6_70.trading_currency = {}

-- Size: Trading Currency
euronext_optiq_marketdatagateway_sbe_v6_70.trading_currency.size = 3

-- Display: Trading Currency
euronext_optiq_marketdatagateway_sbe_v6_70.trading_currency.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Trading Currency: No Value"
  end

  return "Trading Currency: "..value
end

-- Dissect: Trading Currency
euronext_optiq_marketdatagateway_sbe_v6_70.trading_currency.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.trading_currency.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.trading_currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.trading_currency, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Currency Indicator

euronext_optiq_marketdatagateway_sbe_v6_70.trading_currency_indicator = {}

-- Size: Trading Currency Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.trading_currency_indicator.size = 1

-- Parse: Trading Currency Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.trading_currency_indicator.parse = TvbRange.uint

-- Display: Trading Currency Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.trading_currency_indicator.display = function(value)
  if value == 0 then
    return "Trading Currency Indicator: Change Rate Not Applied To The Traded Price (0)"
  end
  if value == 1 then
    return "Trading Currency Indicator: Change Rate Applied To The Traded Price (1)"
  end
  if value == 255 then
    return "Trading Currency Indicator: No Value"
  end

  return "Trading Currency Indicator: Unknown("..value..")"
end

-- Dissect: Trading Currency Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.trading_currency_indicator.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.trading_currency_indicator.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.trading_currency_indicator.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.trading_currency_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.trading_currency_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Currency Optional: tradingCurrency

euronext_optiq_marketdatagateway_sbe_v6_70.trading_currency_optional = {}

-- Size: Trading Currency Optional
euronext_optiq_marketdatagateway_sbe_v6_70.trading_currency_optional.size = 3

-- Display: Trading Currency Optional
euronext_optiq_marketdatagateway_sbe_v6_70.trading_currency_optional.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Trading Currency Optional: No Value"
  end

  return "Trading Currency Optional: "..value
end

-- Dissect: Trading Currency Optional
euronext_optiq_marketdatagateway_sbe_v6_70.trading_currency_optional.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.trading_currency_optional.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.trading_currency_optional.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Trading Currency Optional: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.trading_currency_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Date Time

euronext_optiq_marketdatagateway_sbe_v6_70.trading_date_time = {}

-- Size: Trading Date Time
euronext_optiq_marketdatagateway_sbe_v6_70.trading_date_time.size = 27

-- Display: Trading Date Time
euronext_optiq_marketdatagateway_sbe_v6_70.trading_date_time.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Trading Date Time: No Value"
  end

  return "Trading Date Time: "..value
end

-- Dissect: Trading Date Time
euronext_optiq_marketdatagateway_sbe_v6_70.trading_date_time.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.trading_date_time.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.trading_date_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.trading_date_time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Period

euronext_optiq_marketdatagateway_sbe_v6_70.trading_period = {}

-- Size: Trading Period
euronext_optiq_marketdatagateway_sbe_v6_70.trading_period.size = 1

-- Parse: Trading Period
euronext_optiq_marketdatagateway_sbe_v6_70.trading_period.parse = TvbRange.uint

-- Display: Trading Period
euronext_optiq_marketdatagateway_sbe_v6_70.trading_period.labels = {
  [1] = "Trading Period: Opening (1)",
  [2] = "Trading Period: Standard (2)",
  [3] = "Trading Period: Closing (3)",
}

euronext_optiq_marketdatagateway_sbe_v6_70.trading_period.display = function(value)
  return euronext_optiq_marketdatagateway_sbe_v6_70.trading_period.labels[value] or "Trading Period: Unknown("..value..")"
end

-- Dissect: Trading Period
euronext_optiq_marketdatagateway_sbe_v6_70.trading_period.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.trading_period.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.trading_period.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.trading_period.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.trading_period, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Period Optional: tradingPeriod

euronext_optiq_marketdatagateway_sbe_v6_70.trading_period_optional = {}

-- Size: Trading Period Optional
euronext_optiq_marketdatagateway_sbe_v6_70.trading_period_optional.size = 1

-- Parse: Trading Period Optional
euronext_optiq_marketdatagateway_sbe_v6_70.trading_period_optional.parse = TvbRange.uint

-- Display: Trading Period Optional
euronext_optiq_marketdatagateway_sbe_v6_70.trading_period_optional.display = function(value)
  if value == 1 then
    return "Trading Period Optional: Opening (1)"
  end
  if value == 2 then
    return "Trading Period Optional: Standard (2)"
  end
  if value == 3 then
    return "Trading Period Optional: Closing (3)"
  end
  if value == 255 then
    return "Trading Period Optional: No Value"
  end

  return "Trading Period Optional: Unknown("..value..")"
end

-- Dissect: Trading Period Optional
euronext_optiq_marketdatagateway_sbe_v6_70.trading_period_optional.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.trading_period_optional.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.trading_period_optional.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.trading_period_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.trading_period_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Phase

euronext_optiq_marketdatagateway_sbe_v6_70.trading_phase = {}

-- Size: Trading Phase
euronext_optiq_marketdatagateway_sbe_v6_70.trading_phase.size = 1

-- Parse: Trading Phase
euronext_optiq_marketdatagateway_sbe_v6_70.trading_phase.parse = TvbRange.uint

-- Display: Trading Phase
euronext_optiq_marketdatagateway_sbe_v6_70.trading_phase.display = function(value)
  if value == 1 then
    return "Trading Phase: Uduc (1)"
  end
  if value == 2 then
    return "Trading Phase: Soau (2)"
  end
  if value == 3 then
    return "Trading Phase: Scau (3)"
  end
  if value == 4 then
    return "Trading Phase: Siau (4)"
  end
  if value == 5 then
    return "Trading Phase: Uauc (5)"
  end
  if value == 6 then
    return "Trading Phase: Odau (6)"
  end
  if value == 7 then
    return "Trading Phase: Cont (7)"
  end
  if value == 8 then
    return "Trading Phase: Mact (8)"
  end
  if value == 9 then
    return "Trading Phase: Omst (9)"
  end
  if value == 10 then
    return "Trading Phase: Othr (10)"
  end
  if value == 11 then
    return "Trading Phase: Cotr (11)"
  end
  if value == 12 then
    return "Trading Phase: Otsp (12)"
  end
  if value == 13 then
    return "Trading Phase: Clsd (13)"
  end
  if value == 255 then
    return "Trading Phase: No Value"
  end

  return "Trading Phase: Unknown("..value..")"
end

-- Dissect: Trading Phase
euronext_optiq_marketdatagateway_sbe_v6_70.trading_phase.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.trading_phase.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.trading_phase.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.trading_phase.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.trading_phase, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Policy

euronext_optiq_marketdatagateway_sbe_v6_70.trading_policy = {}

-- Size: Trading Policy
euronext_optiq_marketdatagateway_sbe_v6_70.trading_policy.size = 1

-- Parse: Trading Policy
euronext_optiq_marketdatagateway_sbe_v6_70.trading_policy.parse = TvbRange.uint

-- Display: Trading Policy
euronext_optiq_marketdatagateway_sbe_v6_70.trading_policy.display = function(value)
  if value == 1 then
    return "Trading Policy: Price Explicit Time (1)"
  end
  if value == 2 then
    return "Trading Policy: Price Pro Rata (2)"
  end
  if value == 255 then
    return "Trading Policy: No Value"
  end

  return "Trading Policy: Unknown("..value..")"
end

-- Dissect: Trading Policy
euronext_optiq_marketdatagateway_sbe_v6_70.trading_policy.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.trading_policy.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.trading_policy.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.trading_policy.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.trading_policy, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Side

euronext_optiq_marketdatagateway_sbe_v6_70.trading_side = {}

-- Size: Trading Side
euronext_optiq_marketdatagateway_sbe_v6_70.trading_side.size = 1

-- Parse: Trading Side
euronext_optiq_marketdatagateway_sbe_v6_70.trading_side.parse = TvbRange.uint

-- Display: Trading Side
euronext_optiq_marketdatagateway_sbe_v6_70.trading_side.display = function(value)
  if value == 1 then
    return "Trading Side: Bid Only (1)"
  end
  if value == 2 then
    return "Trading Side: Offer Only (2)"
  end
  if value == 3 then
    return "Trading Side: Pako (3)"
  end
  if value == 4 then
    return "Trading Side: Both Sides (4)"
  end
  if value == 255 then
    return "Trading Side: No Value"
  end

  return "Trading Side: Unknown("..value..")"
end

-- Dissect: Trading Side
euronext_optiq_marketdatagateway_sbe_v6_70.trading_side.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.trading_side.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.trading_side.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.trading_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.trading_side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Unit

euronext_optiq_marketdatagateway_sbe_v6_70.trading_unit = {}

-- Size: Trading Unit
euronext_optiq_marketdatagateway_sbe_v6_70.trading_unit.size = 8

-- Parse: Trading Unit
euronext_optiq_marketdatagateway_sbe_v6_70.trading_unit.parse = TvbRange.le_uint64

-- Display: Trading Unit
euronext_optiq_marketdatagateway_sbe_v6_70.trading_unit.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Trading Unit: No Value"
  end

  return "Trading Unit: "..value
end

-- Dissect: Trading Unit
euronext_optiq_marketdatagateway_sbe_v6_70.trading_unit.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.trading_unit.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.trading_unit.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.trading_unit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.trading_unit, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Transaction Type

euronext_optiq_marketdatagateway_sbe_v6_70.transaction_type = {}

-- Size: Transaction Type
euronext_optiq_marketdatagateway_sbe_v6_70.transaction_type.size = 1

-- Parse: Transaction Type
euronext_optiq_marketdatagateway_sbe_v6_70.transaction_type.parse = TvbRange.uint

-- Display: Transaction Type
euronext_optiq_marketdatagateway_sbe_v6_70.transaction_type.display = function(value)
  if value == 1 then
    return "Transaction Type: Plain Vanilla Trade (1)"
  end
  if value == 2 then
    return "Transaction Type: Dark Trade (2)"
  end
  if value == 3 then
    return "Transaction Type: Benchmark Trade (3)"
  end
  if value == 4 then
    return "Transaction Type: Technical Trade (4)"
  end
  if value == 5 then
    return "Transaction Type: Giveup Givein Trade (5)"
  end
  if value == 6 then
    return "Transaction Type: Ex Cum Dividend Trade (6)"
  end
  if value == 7 then
    return "Transaction Type: Trade With Condition (7)"
  end
  if value == 15 then
    return "Transaction Type: Summary Report (15)"
  end
  if value == 255 then
    return "Transaction Type: No Value"
  end

  return "Transaction Type: Unknown("..value..")"
end

-- Dissect: Transaction Type
euronext_optiq_marketdatagateway_sbe_v6_70.transaction_type.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.transaction_type.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.transaction_type.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.transaction_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.transaction_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Transparency Indicator

euronext_optiq_marketdatagateway_sbe_v6_70.transparency_indicator = {}

-- Size: Transparency Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.transparency_indicator.size = 1

-- Parse: Transparency Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.transparency_indicator.parse = TvbRange.uint

-- Display: Transparency Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.transparency_indicator.display = function(value)
  if value == 0 then
    return "Transparency Indicator: Lit Regular Trade (0)"
  end
  if value == 1 then
    return "Transparency Indicator: Dark Trade And Immediate Publication (1)"
  end
  if value == 2 then
    return "Transparency Indicator: Dark Trade And Deferred Publication (2)"
  end
  if value == 255 then
    return "Transparency Indicator: No Value"
  end

  return "Transparency Indicator: Unknown("..value..")"
end

-- Dissect: Transparency Indicator
euronext_optiq_marketdatagateway_sbe_v6_70.transparency_indicator.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.transparency_indicator.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.transparency_indicator.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.transparency_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.transparency_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Type Of Corporate Event

euronext_optiq_marketdatagateway_sbe_v6_70.type_of_corporate_event = {}

-- Size: Type Of Corporate Event
euronext_optiq_marketdatagateway_sbe_v6_70.type_of_corporate_event.size = 2

-- Display: Type Of Corporate Event
euronext_optiq_marketdatagateway_sbe_v6_70.type_of_corporate_event.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Type Of Corporate Event: No Value"
  end

  return "Type Of Corporate Event: "..value
end

-- Dissect: Type Of Corporate Event
euronext_optiq_marketdatagateway_sbe_v6_70.type_of_corporate_event.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.type_of_corporate_event.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.type_of_corporate_event.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Type Of Corporate Event: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.type_of_corporate_event, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Type Of Market Admission

euronext_optiq_marketdatagateway_sbe_v6_70.type_of_market_admission = {}

-- Size: Type Of Market Admission
euronext_optiq_marketdatagateway_sbe_v6_70.type_of_market_admission.size = 1

-- Display: Type Of Market Admission
euronext_optiq_marketdatagateway_sbe_v6_70.type_of_market_admission.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Type Of Market Admission: No Value"
  end

  if value == "A" then
    return "Type Of Market Admission: Instruments Traded On The Primary Market (A)"
  end
  if value == "B" then
    return "Type Of Market Admission: Instruments Traded On The Secondary Market (B)"
  end
  if value == "C" then
    return "Type Of Market Admission: Instruments Traded On The New Market (C)"
  end
  if value == "D" then
    return "Type Of Market Admission: Non Regulated Market Instruments Traded On The Free Market (D)"
  end
  if value == "E" then
    return "Type Of Market Admission: Non Regulated Market Alternext (E)"
  end
  if value == "F" then
    return "Type Of Market Admission: Non Listed (F)"
  end
  if value == "G" then
    return "Type Of Market Admission: Regulated Market Non Equities (G)"
  end
  if value == "H" then
    return "Type Of Market Admission: Regulated Market Equities Segment A (H)"
  end
  if value == "I" then
    return "Type Of Market Admission: Regulated Market Equities Segment B (I)"
  end
  if value == "J" then
    return "Type Of Market Admission: Regulated Market Equities Segment C (J)"
  end
  if value == "K" then
    return "Type Of Market Admission: Regulated Market All Securities Special Segment (K)"
  end
  if value == "L" then
    return "Type Of Market Admission: Regulated Market Equities Other Instruments (L)"
  end
  if value == "S" then
    return "Type Of Market Admission: Opcvm Sicomi Non Listed French Investment Funds (S)"
  end
  if value == "6" then
    return "Type Of Market Admission: Off Market (6)"
  end
  if value == "7" then
    return "Type Of Market Admission: Gold Currencies And Indices (7)"
  end
  if value == "9" then
    return "Type Of Market Admission: Foreign (9)"
  end
  if value == 0 then
    return "Type Of Market Admission: No Value"
  end

  return "Type Of Market Admission: Unknown("..value..")"
end

-- Dissect: Type Of Market Admission
euronext_optiq_marketdatagateway_sbe_v6_70.type_of_market_admission.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.type_of_market_admission.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.type_of_market_admission.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Type Of Market Admission: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.type_of_market_admission, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Underlying Derivatives Instrument Trading Code

euronext_optiq_marketdatagateway_sbe_v6_70.underlying_derivatives_instrument_trading_code = {}

-- Size: Underlying Derivatives Instrument Trading Code
euronext_optiq_marketdatagateway_sbe_v6_70.underlying_derivatives_instrument_trading_code.size = 18

-- Display: Underlying Derivatives Instrument Trading Code
euronext_optiq_marketdatagateway_sbe_v6_70.underlying_derivatives_instrument_trading_code.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Underlying Derivatives Instrument Trading Code: No Value"
  end

  return "Underlying Derivatives Instrument Trading Code: "..value
end

-- Dissect: Underlying Derivatives Instrument Trading Code
euronext_optiq_marketdatagateway_sbe_v6_70.underlying_derivatives_instrument_trading_code.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.underlying_derivatives_instrument_trading_code.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.underlying_derivatives_instrument_trading_code.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Underlying Derivatives Instrument Trading Code: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.underlying_derivatives_instrument_trading_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Underlying Expiry

euronext_optiq_marketdatagateway_sbe_v6_70.underlying_expiry = {}

-- Size: Underlying Expiry
euronext_optiq_marketdatagateway_sbe_v6_70.underlying_expiry.size = 4

-- Parse: Underlying Expiry
euronext_optiq_marketdatagateway_sbe_v6_70.underlying_expiry.parse = TvbRange.le_uint

-- Display: Underlying Expiry
euronext_optiq_marketdatagateway_sbe_v6_70.underlying_expiry.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Underlying Expiry: No Value"
  end

  return string.format("Underlying Expiry: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Underlying Expiry
euronext_optiq_marketdatagateway_sbe_v6_70.underlying_expiry.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.underlying_expiry.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.underlying_expiry.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.underlying_expiry.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.underlying_expiry, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Underlying Index Name

euronext_optiq_marketdatagateway_sbe_v6_70.underlying_index_name = {}

-- Size: Underlying Index Name
euronext_optiq_marketdatagateway_sbe_v6_70.underlying_index_name.size = 25

-- Display: Underlying Index Name
euronext_optiq_marketdatagateway_sbe_v6_70.underlying_index_name.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Underlying Index Name: No Value"
  end

  return "Underlying Index Name: "..value
end

-- Dissect: Underlying Index Name
euronext_optiq_marketdatagateway_sbe_v6_70.underlying_index_name.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.underlying_index_name.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.underlying_index_name.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Underlying Index Name: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.underlying_index_name, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Underlying Index Term

euronext_optiq_marketdatagateway_sbe_v6_70.underlying_index_term = {}

-- Size: Underlying Index Term
euronext_optiq_marketdatagateway_sbe_v6_70.underlying_index_term.size = 8

-- Display: Underlying Index Term
euronext_optiq_marketdatagateway_sbe_v6_70.underlying_index_term.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Underlying Index Term: No Value"
  end

  return "Underlying Index Term: "..value
end

-- Dissect: Underlying Index Term
euronext_optiq_marketdatagateway_sbe_v6_70.underlying_index_term.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.underlying_index_term.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.underlying_index_term.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Underlying Index Term: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.underlying_index_term, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Underlying Isin Code

euronext_optiq_marketdatagateway_sbe_v6_70.underlying_isin_code = {}

-- Size: Underlying Isin Code
euronext_optiq_marketdatagateway_sbe_v6_70.underlying_isin_code.size = 12

-- Display: Underlying Isin Code
euronext_optiq_marketdatagateway_sbe_v6_70.underlying_isin_code.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Underlying Isin Code: No Value"
  end

  return "Underlying Isin Code: "..value
end

-- Dissect: Underlying Isin Code
euronext_optiq_marketdatagateway_sbe_v6_70.underlying_isin_code.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.underlying_isin_code.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.underlying_isin_code.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Underlying Isin Code: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.underlying_isin_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Underlying Mic

euronext_optiq_marketdatagateway_sbe_v6_70.underlying_mic = {}

-- Size: Underlying Mic
euronext_optiq_marketdatagateway_sbe_v6_70.underlying_mic.size = 4

-- Display: Underlying Mic
euronext_optiq_marketdatagateway_sbe_v6_70.underlying_mic.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Underlying Mic: No Value"
  end

  return "Underlying Mic: "..value
end

-- Dissect: Underlying Mic
euronext_optiq_marketdatagateway_sbe_v6_70.underlying_mic.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.underlying_mic.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.underlying_mic.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Underlying Mic: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.underlying_mic, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Underlying Subtype

euronext_optiq_marketdatagateway_sbe_v6_70.underlying_subtype = {}

-- Size: Underlying Subtype
euronext_optiq_marketdatagateway_sbe_v6_70.underlying_subtype.size = 1

-- Parse: Underlying Subtype
euronext_optiq_marketdatagateway_sbe_v6_70.underlying_subtype.parse = TvbRange.uint

-- Display: Underlying Subtype
euronext_optiq_marketdatagateway_sbe_v6_70.underlying_subtype.display = function(value)
  if value == 0 then
    return "Underlying Subtype: Basket (0)"
  end
  if value == 1 then
    return "Underlying Subtype: Dividend (1)"
  end
  if value == 2 then
    return "Underlying Subtype: Etf (2)"
  end
  if value == 3 then
    return "Underlying Subtype: Share (3)"
  end
  if value == 4 then
    return "Underlying Subtype: Dividend Index (4)"
  end
  if value == 5 then
    return "Underlying Subtype: Equity Index (5)"
  end
  if value == 6 then
    return "Underlying Subtype: Trf Index (6)"
  end
  if value == 7 then
    return "Underlying Subtype: Volatility Index (7)"
  end
  if value == 8 then
    return "Underlying Subtype: Future On Commodities (8)"
  end
  if value == 9 then
    return "Underlying Subtype: Fx Cross Rates (9)"
  end
  if value == 10 then
    return "Underlying Subtype: Fx Emerging Markets (10)"
  end
  if value == 11 then
    return "Underlying Subtype: Fx Majors (11)"
  end
  if value == 12 then
    return "Underlying Subtype: Agricultural (12)"
  end
  if value == 13 then
    return "Underlying Subtype: Environmental (13)"
  end
  if value == 14 then
    return "Underlying Subtype: Freight (14)"
  end
  if value == 15 then
    return "Underlying Subtype: Fertilizer (15)"
  end
  if value == 16 then
    return "Underlying Subtype: Industrial Products (16)"
  end
  if value == 17 then
    return "Underlying Subtype: Inflation (17)"
  end
  if value == 18 then
    return "Underlying Subtype: Multi Commodity Exotic (18)"
  end
  if value == 19 then
    return "Underlying Subtype: Metals (19)"
  end
  if value == 20 then
    return "Underlying Subtype: Energy (20)"
  end
  if value == 21 then
    return "Underlying Subtype: Official Economic Statistics (21)"
  end
  if value == 22 then
    return "Underlying Subtype: Other C 10 (22)"
  end
  if value == 23 then
    return "Underlying Subtype: Other (23)"
  end
  if value == 24 then
    return "Underlying Subtype: Paper (24)"
  end
  if value == 25 then
    return "Underlying Subtype: Polypropylene (25)"
  end
  if value == 26 then
    return "Underlying Subtype: Bonds Basket (26)"
  end
  if value == 255 then
    return "Underlying Subtype: No Value"
  end

  return "Underlying Subtype: Unknown("..value..")"
end

-- Dissect: Underlying Subtype
euronext_optiq_marketdatagateway_sbe_v6_70.underlying_subtype.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.underlying_subtype.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.underlying_subtype.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.underlying_subtype.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.underlying_subtype, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Underlying Symbol Index

euronext_optiq_marketdatagateway_sbe_v6_70.underlying_symbol_index = {}

-- Size: Underlying Symbol Index
euronext_optiq_marketdatagateway_sbe_v6_70.underlying_symbol_index.size = 4

-- Parse: Underlying Symbol Index
euronext_optiq_marketdatagateway_sbe_v6_70.underlying_symbol_index.parse = TvbRange.le_uint

-- Display: Underlying Symbol Index
euronext_optiq_marketdatagateway_sbe_v6_70.underlying_symbol_index.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Underlying Symbol Index: No Value"
  end

  return "Underlying Symbol Index: "..value
end

-- Dissect: Underlying Symbol Index
euronext_optiq_marketdatagateway_sbe_v6_70.underlying_symbol_index.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.underlying_symbol_index.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.underlying_symbol_index.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.underlying_symbol_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.underlying_symbol_index, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Underlying Type

euronext_optiq_marketdatagateway_sbe_v6_70.underlying_type = {}

-- Size: Underlying Type
euronext_optiq_marketdatagateway_sbe_v6_70.underlying_type.size = 1

-- Display: Underlying Type
euronext_optiq_marketdatagateway_sbe_v6_70.underlying_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Underlying Type: No Value"
  end

  if value == "A" then
    return "Underlying Type: Basket With Commodity (A)"
  end
  if value == "B" then
    return "Underlying Type: Basket (B)"
  end
  if value == "C" then
    return "Underlying Type: Commodity (C)"
  end
  if value == "D" then
    return "Underlying Type: Depositary Receipt (D)"
  end
  if value == "F" then
    return "Underlying Type: Future (F)"
  end
  if value == "G" then
    return "Underlying Type: Currency Leveraged Index (G)"
  end
  if value == "H" then
    return "Underlying Type: Other (H)"
  end
  if value == "I" then
    return "Underlying Type: Index (I)"
  end
  if value == "J" then
    return "Underlying Type: Bonds (J)"
  end
  if value == "K" then
    return "Underlying Type: Stock Dividend (K)"
  end
  if value == "L" then
    return "Underlying Type: Leveraged Index (L)"
  end
  if value == "N" then
    return "Underlying Type: Interest Rate (N)"
  end
  if value == "O" then
    return "Underlying Type: Other Derivative (O)"
  end
  if value == "P" then
    return "Underlying Type: Commodity Index (P)"
  end
  if value == "Q" then
    return "Underlying Type: Commodity Leveraged Index (Q)"
  end
  if value == "R" then
    return "Underlying Type: Right (R)"
  end
  if value == "S" then
    return "Underlying Type: Stock (S)"
  end
  if value == "T" then
    return "Underlying Type: Credit (T)"
  end
  if value == "U" then
    return "Underlying Type: Fund (U)"
  end
  if value == "V" then
    return "Underlying Type: Currency (V)"
  end
  if value == "W" then
    return "Underlying Type: Stock Warrant (W)"
  end
  if value == "X" then
    return "Underlying Type: Exchange Rate (X)"
  end
  if value == "Z" then
    return "Underlying Type: Security Leveraged Index (Z)"
  end

  return "Underlying Type: Unknown("..value..")"
end

-- Dissect: Underlying Type
euronext_optiq_marketdatagateway_sbe_v6_70.underlying_type.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.underlying_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.underlying_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.underlying_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Update Type

euronext_optiq_marketdatagateway_sbe_v6_70.update_type = {}

-- Size: Update Type
euronext_optiq_marketdatagateway_sbe_v6_70.update_type.size = 1

-- Parse: Update Type
euronext_optiq_marketdatagateway_sbe_v6_70.update_type.parse = TvbRange.uint

-- Display: Update Type
euronext_optiq_marketdatagateway_sbe_v6_70.update_type.labels = {
  [1] = "Update Type: Best Bid (1)",
  [2] = "Update Type: Best Offer (2)",
  [3] = "Update Type: New Bid (3)",
  [4] = "Update Type: New Offer (4)",
  [5] = "Update Type: Updated Bid (5)",
  [6] = "Update Type: Updated Offer (6)",
  [7] = "Update Type: Total Traded Volume (7)",
  [8] = "Update Type: Implied Bid (8)",
  [9] = "Update Type: Implied Offer (9)",
  [10] = "Update Type: Request For Quote (10)",
  [11] = "Update Type: Request For Quote Bid (11)",
  [12] = "Update Type: Request For Size (12)",
  [13] = "Update Type: Request For Quote Offer (13)",
  [14] = "Update Type: High Dynamic Collar (14)",
  [15] = "Update Type: Low Dynamic Collar (15)",
  [16] = "Update Type: New Bid Rlp (16)",
  [17] = "Update Type: New Offer Rlp (17)",
  [18] = "Update Type: Updated Bid Rlp (18)",
  [19] = "Update Type: Updated Offer Rlp (19)",
  [20] = "Update Type: Avd Trade (20)",
  [24] = "Update Type: Conventional Trade (24)",
  [25] = "Update Type: Request For Cross Rfc Queued (25)",
  [26] = "Update Type: Request For Cross Rfc (26)",
  [27] = "Update Type: Large In Scale Lis Trade (27)",
  [28] = "Update Type: Basis Trade (28)",
  [29] = "Update Type: Large In Scale Lis Package Trade (29)",
  [30] = "Update Type: Guaranteed Cross Trade (30)",
  [31] = "Update Type: Against Actual Trade (31)",
  [32] = "Update Type: Asset Allocation Trade (32)",
  [34] = "Update Type: Exchange For Swap Trade (34)",
  [35] = "Update Type: Dark Trade (35)",
  [36] = "Update Type: Exchange For Physical Trade Cash Leg (36)",
  [37] = "Update Type: Strategy Leg Conventional Trade (37)",
  [38] = "Update Type: Strategy Leg Large In Scale Lis Trade (38)",
  [39] = "Update Type: Strategy Leg Basis Trade (39)",
  [40] = "Update Type: Strategy Leg Guaranteed Cross Trade (40)",
  [41] = "Update Type: Strategy Leg Against Actual Trade (41)",
  [42] = "Update Type: Strategy Leg Asset Allocation Trade (42)",
  [44] = "Update Type: Strategy Leg Exchange For Swap Trade (44)",
  [45] = "Update Type: Strategy Leg Exchange For Physical Trade (45)",
  [46] = "Update Type: Bo B Trade (46)",
  [48] = "Update Type: Atom X Trade (48)",
  [50] = "Update Type: Trade Cancellation (50)",
  [51] = "Update Type: Out Of Market Trade (51)",
  [52] = "Update Type: Delta Neutral Trade Underlying Cash Leg (52)",
  [53] = "Update Type: Delta Neutral Trade Underlying Future Leg (53)",
  [54] = "Update Type: Euronext Fund Service Trade (54)",
  [55] = "Update Type: Secondary Listing Trade (55)",
  [56] = "Update Type: Request For Cross Trade (56)",
  [57] = "Update Type: Request For Cross Strategy Leg Trade (57)",
  [58] = "Update Type: New Bid With Liquidity Provider (58)",
  [59] = "Update Type: New Offer With Liquidity Provider (59)",
  [60] = "Update Type: Updated Bid With Liquidity Provider (60)",
  [61] = "Update Type: Updated Offer With Liquidity Provider (61)",
  [63] = "Update Type: Low Static Collar (63)",
  [64] = "Update Type: High Static Collar (64)",
  [65] = "Update Type: Market Vwap Operation Trade (65)",
  [66] = "Update Type: Request For Size Bid (66)",
  [67] = "Update Type: Request For Size Offer (67)",
  [70] = "Update Type: Low Lp Collar (70)",
  [71] = "Update Type: High Lp Collar (71)",
  [72] = "Update Type: Etf Mtf Nav Trade Price In Bp (72)",
  [73] = "Update Type: Etf Mtf Nav Dark Trade Price In Bp (73)",
  [74] = "Update Type: New Bid On Wholesale Rfc (74)",
  [75] = "Update Type: New Offer On Wholesale Rfc (75)",
  [76] = "Update Type: Updated Bid On Wholesale Rfc (76)",
  [77] = "Update Type: Updated Offer On Wholesale Rfc (77)",
  [78] = "Update Type: Clear Wholesale Rfc (78)",
  [79] = "Update Type: Guaranteed Cross Negotiated Deal Nliq (79)",
  [80] = "Update Type: Guaranteed Cross Negotiated Deal Oilq (80)",
  [81] = "Update Type: Large In Scale Trade (81)",
  [82] = "Update Type: Large In Scale Trade In Basis Points (82)",
  [83] = "Update Type: Large In Scale Package Trade In Basis Points (83)",
  [84] = "Update Type: Strategy Leg Large In Scale Trade In Basis Points (84)",
  [86] = "Update Type: New Bid Rfq Answer (86)",
  [87] = "Update Type: New Offer Rfq Answer (87)",
  [88] = "Update Type: Updated Bid Rfq Answer (88)",
  [89] = "Update Type: Updated Offer Rfq Answer (89)",
  [90] = "Update Type: Bid Execution Summary (90)",
  [91] = "Update Type: Aqs Expansion Factor (91)",
  [92] = "Update Type: Collars Expansion Factor (92)",
  [93] = "Update Type: Collars Enabled (93)",
  [94] = "Update Type: Collars Disabled (94)",
  [95] = "Update Type: Dcrp Inter Month Spread (95)",
  [96] = "Update Type: Fsp Reference Price (96)",
  [97] = "Update Type: Offer Execution Summary (97)",
  [98] = "Update Type: Fsp Triggered (98)",
  [99] = "Update Type: Mid Point Bbo (99)",
  [100] = "Update Type: Conventional Trade Provisional Price (100)",
  [101] = "Update Type: High Order Price Control Collar (101)",
  [102] = "Update Type: Low Order Price Control Collar (102)",
  [103] = "Update Type: Order Price Control Collar Reference Price (103)",
  [104] = "Update Type: Issuing Or Tender Offer Trade (104)",
  [105] = "Update Type: Rfq Trade (105)",
  [106] = "Update Type: Flip Spread (106)",
  [107] = "Update Type: Flip Reference Price (107)",
  [108] = "Update Type: Strategy Leg Conventional Trade Provisional Price (108)",
  [109] = "Update Type: Block Standard Trade (109)",
  [110] = "Update Type: Block Nfc Auction Trade (110)",
  [111] = "Update Type: Block Historical Trade (111)",
  [112] = "Update Type: Large In Scale Package Trade (112)",
  [254] = "Update Type: Clear Book (254)",
}

euronext_optiq_marketdatagateway_sbe_v6_70.update_type.display = function(value)
  return euronext_optiq_marketdatagateway_sbe_v6_70.update_type.labels[value] or "Update Type: Unknown("..value..")"
end

-- Dissect: Update Type
euronext_optiq_marketdatagateway_sbe_v6_70.update_type.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.update_type.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.update_type.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.update_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.update_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Venue

euronext_optiq_marketdatagateway_sbe_v6_70.venue = {}

-- Size: Venue
euronext_optiq_marketdatagateway_sbe_v6_70.venue.size = 11

-- Display: Venue
euronext_optiq_marketdatagateway_sbe_v6_70.venue.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Venue: No Value"
  end

  return "Venue: "..value
end

-- Dissect: Venue
euronext_optiq_marketdatagateway_sbe_v6_70.venue.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.venue.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.venue.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.venue, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Venueof Publication

euronext_optiq_marketdatagateway_sbe_v6_70.venueof_publication = {}

-- Size: Venueof Publication
euronext_optiq_marketdatagateway_sbe_v6_70.venueof_publication.size = 4

-- Display: Venueof Publication
euronext_optiq_marketdatagateway_sbe_v6_70.venueof_publication.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Venueof Publication: No Value"
  end

  return "Venueof Publication: "..value
end

-- Dissect: Venueof Publication
euronext_optiq_marketdatagateway_sbe_v6_70.venueof_publication.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.venueof_publication.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz(ENC_UTF_8)
  else
    value = range:string(ENC_UTF_8)
  end

  local display = euronext_optiq_marketdatagateway_sbe_v6_70.venueof_publication.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Venueof Publication: No Value"
  end

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.venueof_publication, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Version: Schema version

euronext_optiq_marketdatagateway_sbe_v6_70.version = {}

-- Size: Version
euronext_optiq_marketdatagateway_sbe_v6_70.version.size = 2

-- Parse: Version
euronext_optiq_marketdatagateway_sbe_v6_70.version.parse = TvbRange.le_uint

-- Display: Version
euronext_optiq_marketdatagateway_sbe_v6_70.version.display = function(value)
  if value == 370 then
    return "Version: 370"
  end

  return "Version: Unknown("..value..")"
end

-- Dissect: Version
euronext_optiq_marketdatagateway_sbe_v6_70.version.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatagateway_sbe_v6_70.version.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.version.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.version, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Euronext Optiq MarketDataGateway Sbe 6.70
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- End Of Snapshot Message

euronext_optiq_marketdatagateway_sbe_v6_70.end_of_snapshot_message = {}

-- Size: End Of Snapshot Message
euronext_optiq_marketdatagateway_sbe_v6_70.end_of_snapshot_message.size =
  euronext_optiq_marketdatagateway_sbe_v6_70.last_md_seq_num.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.snapshot_time.size

-- Display: End Of Snapshot Message
euronext_optiq_marketdatagateway_sbe_v6_70.end_of_snapshot_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Snapshot Message
euronext_optiq_marketdatagateway_sbe_v6_70.end_of_snapshot_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Last Md Seq Num: uint64_t
  index, last_md_seq_num = euronext_optiq_marketdatagateway_sbe_v6_70.last_md_seq_num.dissect(buffer, index, packet, parent)

  -- Snapshot Time: uint64_t
  index, snapshot_time = euronext_optiq_marketdatagateway_sbe_v6_70.snapshot_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Snapshot Message
euronext_optiq_marketdatagateway_sbe_v6_70.end_of_snapshot_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.end_of_snapshot_message, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.end_of_snapshot_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.end_of_snapshot_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.end_of_snapshot_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Start Of Snapshot Message

euronext_optiq_marketdatagateway_sbe_v6_70.start_of_snapshot_message = {}

-- Size: Start Of Snapshot Message
euronext_optiq_marketdatagateway_sbe_v6_70.start_of_snapshot_message.size =
  euronext_optiq_marketdatagateway_sbe_v6_70.last_md_seq_num.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.snapshot_time.size

-- Display: Start Of Snapshot Message
euronext_optiq_marketdatagateway_sbe_v6_70.start_of_snapshot_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Start Of Snapshot Message
euronext_optiq_marketdatagateway_sbe_v6_70.start_of_snapshot_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Last Md Seq Num: uint64_t
  index, last_md_seq_num = euronext_optiq_marketdatagateway_sbe_v6_70.last_md_seq_num.dissect(buffer, index, packet, parent)

  -- Snapshot Time: uint64_t
  index, snapshot_time = euronext_optiq_marketdatagateway_sbe_v6_70.snapshot_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Start Of Snapshot Message
euronext_optiq_marketdatagateway_sbe_v6_70.start_of_snapshot_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.start_of_snapshot_message, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.start_of_snapshot_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.start_of_snapshot_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.start_of_snapshot_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Bf Instrument Suspension Message

euronext_optiq_marketdatagateway_sbe_v6_70.bf_instrument_suspension_message = {}

-- Size: Bf Instrument Suspension Message
euronext_optiq_marketdatagateway_sbe_v6_70.bf_instrument_suspension_message.size =
  euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num_optional.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.rebroadcast_indicator.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.symbol_index.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.event_time.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.security_condition.size

-- Display: Bf Instrument Suspension Message
euronext_optiq_marketdatagateway_sbe_v6_70.bf_instrument_suspension_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Bf Instrument Suspension Message
euronext_optiq_marketdatagateway_sbe_v6_70.bf_instrument_suspension_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Md Seq Num Optional: uint64_t
  index, md_seq_num_optional = euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num_optional.dissect(buffer, index, packet, parent)

  -- Rebroadcast Indicator: unsigned_char
  index, rebroadcast_indicator = euronext_optiq_marketdatagateway_sbe_v6_70.rebroadcast_indicator.dissect(buffer, index, packet, parent)

  -- Symbol Index: uint32_t
  index, symbol_index = euronext_optiq_marketdatagateway_sbe_v6_70.symbol_index.dissect(buffer, index, packet, parent)

  -- Event Time: uint64_t
  index, event_time = euronext_optiq_marketdatagateway_sbe_v6_70.event_time.dissect(buffer, index, packet, parent)

  -- Security Condition: SecurityCondition_enum
  index, security_condition = euronext_optiq_marketdatagateway_sbe_v6_70.security_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Bf Instrument Suspension Message
euronext_optiq_marketdatagateway_sbe_v6_70.bf_instrument_suspension_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.bf_instrument_suspension_message, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.bf_instrument_suspension_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.bf_instrument_suspension_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.bf_instrument_suspension_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Bfnav Message

euronext_optiq_marketdatagateway_sbe_v6_70.bfnav_message = {}

-- Size: Bfnav Message
euronext_optiq_marketdatagateway_sbe_v6_70.bfnav_message.size =
  euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num_optional.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.rebroadcast_indicator.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.symbol_index.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.bid_offer_date_time.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.mifid_transaction_id.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.mmt_modification_indicator.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.nav_price.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.event_time_optional.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.nav_bid_price.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.nav_offer_price.size

-- Display: Bfnav Message
euronext_optiq_marketdatagateway_sbe_v6_70.bfnav_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Bfnav Message
euronext_optiq_marketdatagateway_sbe_v6_70.bfnav_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Md Seq Num Optional: uint64_t
  index, md_seq_num_optional = euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num_optional.dissect(buffer, index, packet, parent)

  -- Rebroadcast Indicator: unsigned_char
  index, rebroadcast_indicator = euronext_optiq_marketdatagateway_sbe_v6_70.rebroadcast_indicator.dissect(buffer, index, packet, parent)

  -- Symbol Index: uint32_t
  index, symbol_index = euronext_optiq_marketdatagateway_sbe_v6_70.symbol_index.dissect(buffer, index, packet, parent)

  -- Bid Offer Date Time: uint64_t
  index, bid_offer_date_time = euronext_optiq_marketdatagateway_sbe_v6_70.bid_offer_date_time.dissect(buffer, index, packet, parent)

  -- Mifid Transaction Id: char52
  index, mifid_transaction_id = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_transaction_id.dissect(buffer, index, packet, parent)

  -- Mmt Modification Indicator: char4
  index, mmt_modification_indicator = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_modification_indicator.dissect(buffer, index, packet, parent)

  -- Nav Price: int64_t
  index, nav_price = euronext_optiq_marketdatagateway_sbe_v6_70.nav_price.dissect(buffer, index, packet, parent)

  -- Event Time Optional: uint64_t
  index, event_time_optional = euronext_optiq_marketdatagateway_sbe_v6_70.event_time_optional.dissect(buffer, index, packet, parent)

  -- Nav Bid Price: int64_t
  index, nav_bid_price = euronext_optiq_marketdatagateway_sbe_v6_70.nav_bid_price.dissect(buffer, index, packet, parent)

  -- Nav Offer Price: int64_t
  index, nav_offer_price = euronext_optiq_marketdatagateway_sbe_v6_70.nav_offer_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Bfnav Message
euronext_optiq_marketdatagateway_sbe_v6_70.bfnav_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.bfnav_message, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.bfnav_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.bfnav_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.bfnav_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Bf Trade Message

euronext_optiq_marketdatagateway_sbe_v6_70.bf_trade_message = {}

-- Size: Bf Trade Message
euronext_optiq_marketdatagateway_sbe_v6_70.bf_trade_message.size =
  euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num_optional.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.rebroadcast_indicator.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.symbol_index.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.mifid_transaction_id.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.event_time.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.bid_offer_date_time.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.mmt_modification_indicator.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.price.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.bid_price.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.offer_price.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.quantity.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.mmt_agency_cross_trade_indicator.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.mmt_benchmark_indicator.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.mmt_special_dividend_indicator.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.mmt_trading_mode.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.mifid_price_notation.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.quantity_notation.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.notional_amount_traded.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.trading_currency_optional.size

-- Display: Bf Trade Message
euronext_optiq_marketdatagateway_sbe_v6_70.bf_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Bf Trade Message
euronext_optiq_marketdatagateway_sbe_v6_70.bf_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Md Seq Num Optional: uint64_t
  index, md_seq_num_optional = euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num_optional.dissect(buffer, index, packet, parent)

  -- Rebroadcast Indicator: unsigned_char
  index, rebroadcast_indicator = euronext_optiq_marketdatagateway_sbe_v6_70.rebroadcast_indicator.dissect(buffer, index, packet, parent)

  -- Symbol Index: uint32_t
  index, symbol_index = euronext_optiq_marketdatagateway_sbe_v6_70.symbol_index.dissect(buffer, index, packet, parent)

  -- Mifid Transaction Id: char52
  index, mifid_transaction_id = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_transaction_id.dissect(buffer, index, packet, parent)

  -- Event Time: uint64_t
  index, event_time = euronext_optiq_marketdatagateway_sbe_v6_70.event_time.dissect(buffer, index, packet, parent)

  -- Bid Offer Date Time: uint64_t
  index, bid_offer_date_time = euronext_optiq_marketdatagateway_sbe_v6_70.bid_offer_date_time.dissect(buffer, index, packet, parent)

  -- Mmt Modification Indicator: char4
  index, mmt_modification_indicator = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_modification_indicator.dissect(buffer, index, packet, parent)

  -- Price: int64_t
  index, price = euronext_optiq_marketdatagateway_sbe_v6_70.price.dissect(buffer, index, packet, parent)

  -- Bid Price: int64_t
  index, bid_price = euronext_optiq_marketdatagateway_sbe_v6_70.bid_price.dissect(buffer, index, packet, parent)

  -- Offer Price: int64_t
  index, offer_price = euronext_optiq_marketdatagateway_sbe_v6_70.offer_price.dissect(buffer, index, packet, parent)

  -- Quantity: uint64_t
  index, quantity = euronext_optiq_marketdatagateway_sbe_v6_70.quantity.dissect(buffer, index, packet, parent)

  -- Mmt Agency Cross Trade Indicator: char4
  index, mmt_agency_cross_trade_indicator = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_agency_cross_trade_indicator.dissect(buffer, index, packet, parent)

  -- Mmt Benchmark Indicator: char4
  index, mmt_benchmark_indicator = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_benchmark_indicator.dissect(buffer, index, packet, parent)

  -- Mmt Special Dividend Indicator: char4
  index, mmt_special_dividend_indicator = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_special_dividend_indicator.dissect(buffer, index, packet, parent)

  -- Mmt Trading Mode: MMTTradingMode_enum
  index, mmt_trading_mode = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_trading_mode.dissect(buffer, index, packet, parent)

  -- Mifid Price Notation: char4
  index, mifid_price_notation = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_price_notation.dissect(buffer, index, packet, parent)

  -- Quantity Notation: char3
  index, quantity_notation = euronext_optiq_marketdatagateway_sbe_v6_70.quantity_notation.dissect(buffer, index, packet, parent)

  -- Notional Amount Traded: int64_t
  index, notional_amount_traded = euronext_optiq_marketdatagateway_sbe_v6_70.notional_amount_traded.dissect(buffer, index, packet, parent)

  -- Trading Currency Optional: char3
  index, trading_currency_optional = euronext_optiq_marketdatagateway_sbe_v6_70.trading_currency_optional.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Bf Trade Message
euronext_optiq_marketdatagateway_sbe_v6_70.bf_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.bf_trade_message, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.bf_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.bf_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.bf_trade_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Interest Payment Date Rep Group: InterestPaymentDateRep

euronext_optiq_marketdatagateway_sbe_v6_70.interest_payment_date_rep_group = {}

-- Size: Interest Payment Date Rep Group
euronext_optiq_marketdatagateway_sbe_v6_70.interest_payment_date_rep_group.size =
  euronext_optiq_marketdatagateway_sbe_v6_70.interest_payment_date.size

-- Display: Interest Payment Date Rep Group
euronext_optiq_marketdatagateway_sbe_v6_70.interest_payment_date_rep_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Interest Payment Date Rep Group
euronext_optiq_marketdatagateway_sbe_v6_70.interest_payment_date_rep_group.fields = function(buffer, offset, packet, parent, interest_payment_date_rep_group_index)
  local index = offset

  -- Implicit Interest Payment Date Rep Group Index
  if interest_payment_date_rep_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.interest_payment_date_rep_group_index, interest_payment_date_rep_group_index)
    tree.set_generated(iteration)
  end

  -- Interest Payment Date: uint16_t
  index, interest_payment_date = euronext_optiq_marketdatagateway_sbe_v6_70.interest_payment_date.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Interest Payment Date Rep Group
euronext_optiq_marketdatagateway_sbe_v6_70.interest_payment_date_rep_group.dissect = function(buffer, offset, packet, parent, interest_payment_date_rep_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.interest_payment_date_rep_group, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.interest_payment_date_rep_group.fields(buffer, offset, packet, parent, interest_payment_date_rep_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.interest_payment_date_rep_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.interest_payment_date_rep_group.fields(buffer, offset, packet, parent, interest_payment_date_rep_group_index)
  end
end

-----------------------------------------------------------------------
-- Group Size Encoding

euronext_optiq_marketdatagateway_sbe_v6_70.group_size_encoding = {}

-- Size: Group Size Encoding
euronext_optiq_marketdatagateway_sbe_v6_70.group_size_encoding.size =
  euronext_optiq_marketdatagateway_sbe_v6_70.block_length_short.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.num_in_group.size

-- Display: Group Size Encoding
euronext_optiq_marketdatagateway_sbe_v6_70.group_size_encoding.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Group Size Encoding
euronext_optiq_marketdatagateway_sbe_v6_70.group_size_encoding.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Block Length Short: uint8
  index, block_length_short = euronext_optiq_marketdatagateway_sbe_v6_70.block_length_short.dissect(buffer, index, packet, parent)

  -- Num In Group: uint8
  index, num_in_group = euronext_optiq_marketdatagateway_sbe_v6_70.num_in_group.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Group Size Encoding
euronext_optiq_marketdatagateway_sbe_v6_70.group_size_encoding.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.group_size_encoding, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.group_size_encoding.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.group_size_encoding.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.group_size_encoding.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Interest Payment Date Rep Groups: InterestPaymentDateRep Block

euronext_optiq_marketdatagateway_sbe_v6_70.interest_payment_date_rep_groups = {}

-- Calculate size of: Interest Payment Date Rep Groups
euronext_optiq_marketdatagateway_sbe_v6_70.interest_payment_date_rep_groups.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.group_size_encoding.size

  -- Calculate field size from count
  local interest_payment_date_rep_group_count = buffer(offset + index - 1, 1):uint()
  index = index + interest_payment_date_rep_group_count * 2

  return index
end

-- Display: Interest Payment Date Rep Groups
euronext_optiq_marketdatagateway_sbe_v6_70.interest_payment_date_rep_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Interest Payment Date Rep Groups
euronext_optiq_marketdatagateway_sbe_v6_70.interest_payment_date_rep_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = euronext_optiq_marketdatagateway_sbe_v6_70.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Interest Payment Date Rep Group
  for interest_payment_date_rep_group_index = 1, num_in_group do
    index, interest_payment_date_rep_group = euronext_optiq_marketdatagateway_sbe_v6_70.interest_payment_date_rep_group.dissect(buffer, index, packet, parent, interest_payment_date_rep_group_index)
  end

  return index
end

-- Dissect: Interest Payment Date Rep Groups
euronext_optiq_marketdatagateway_sbe_v6_70.interest_payment_date_rep_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.interest_payment_date_rep_groups, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.interest_payment_date_rep_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.interest_payment_date_rep_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.interest_payment_date_rep_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Bf Instrument Reference Message

euronext_optiq_marketdatagateway_sbe_v6_70.bf_instrument_reference_message = {}

-- Calculate size of: Bf Instrument Reference Message
euronext_optiq_marketdatagateway_sbe_v6_70.bf_instrument_reference_message.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num_optional.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.rebroadcast_indicator.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.symbol_index.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.optiq_segment.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.isin_code_optional.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.sedol_code.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.long_issuer_name.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.long_instrument_name.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.currency_optional.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.date_of_initial_listing.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.share_amount_in_issue.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.opened_closed_fund.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.last_nav_price.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.gross_of_cdsc_indicator.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.coupon.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.maturity_date_optional.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.closing_price.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.mic_optional.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.gross_dividend_payable_per_unit.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.dividend_currency.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.dividend_record_date.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.dividend_rate.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.ex_dividend_date.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.dividend_payment_date.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.tax_description_attaching_to_a_dividend.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.next_meeting.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.gross_dividend_in_euros.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.issue_date.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.issuing_country.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.cfi_optional.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.payment_frequency.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.minimum_amount.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.instrument_category.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.security_condition.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.mifid_price_notation.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.price_index_level_decimals.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.quantity_decimals.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.amount_decimals.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.ratio_multiplier_decimals.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.interest_payment_date_rep_groups.size(buffer, offset + index)

  return index
end

-- Display: Bf Instrument Reference Message
euronext_optiq_marketdatagateway_sbe_v6_70.bf_instrument_reference_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Bf Instrument Reference Message
euronext_optiq_marketdatagateway_sbe_v6_70.bf_instrument_reference_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Md Seq Num Optional: uint64_t
  index, md_seq_num_optional = euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num_optional.dissect(buffer, index, packet, parent)

  -- Rebroadcast Indicator: unsigned_char
  index, rebroadcast_indicator = euronext_optiq_marketdatagateway_sbe_v6_70.rebroadcast_indicator.dissect(buffer, index, packet, parent)

  -- Symbol Index: uint32_t
  index, symbol_index = euronext_optiq_marketdatagateway_sbe_v6_70.symbol_index.dissect(buffer, index, packet, parent)

  -- Optiq Segment: OptiqSegment_enum
  index, optiq_segment = euronext_optiq_marketdatagateway_sbe_v6_70.optiq_segment.dissect(buffer, index, packet, parent)

  -- Isin Code Optional: char12
  index, isin_code_optional = euronext_optiq_marketdatagateway_sbe_v6_70.isin_code_optional.dissect(buffer, index, packet, parent)

  -- Sedol Code: char7
  index, sedol_code = euronext_optiq_marketdatagateway_sbe_v6_70.sedol_code.dissect(buffer, index, packet, parent)

  -- Long Issuer Name: char250
  index, long_issuer_name = euronext_optiq_marketdatagateway_sbe_v6_70.long_issuer_name.dissect(buffer, index, packet, parent)

  -- Long Instrument Name: char250
  index, long_instrument_name = euronext_optiq_marketdatagateway_sbe_v6_70.long_instrument_name.dissect(buffer, index, packet, parent)

  -- Currency Optional: char3
  index, currency_optional = euronext_optiq_marketdatagateway_sbe_v6_70.currency_optional.dissect(buffer, index, packet, parent)

  -- Date Of Initial Listing: uint16_t
  index, date_of_initial_listing = euronext_optiq_marketdatagateway_sbe_v6_70.date_of_initial_listing.dissect(buffer, index, packet, parent)

  -- Share Amount In Issue: int64_t
  index, share_amount_in_issue = euronext_optiq_marketdatagateway_sbe_v6_70.share_amount_in_issue.dissect(buffer, index, packet, parent)

  -- Opened Closed Fund: OpenedClosedFund_enum
  index, opened_closed_fund = euronext_optiq_marketdatagateway_sbe_v6_70.opened_closed_fund.dissect(buffer, index, packet, parent)

  -- Last Nav Price: int64_t
  index, last_nav_price = euronext_optiq_marketdatagateway_sbe_v6_70.last_nav_price.dissect(buffer, index, packet, parent)

  -- Gross Of Cdsc Indicator: GrossofCDSCIndicator_enum
  index, gross_of_cdsc_indicator = euronext_optiq_marketdatagateway_sbe_v6_70.gross_of_cdsc_indicator.dissect(buffer, index, packet, parent)

  -- Coupon: int64_t
  index, coupon = euronext_optiq_marketdatagateway_sbe_v6_70.coupon.dissect(buffer, index, packet, parent)

  -- Maturity Date Optional: char8
  index, maturity_date_optional = euronext_optiq_marketdatagateway_sbe_v6_70.maturity_date_optional.dissect(buffer, index, packet, parent)

  -- Closing Price: int64_t
  index, closing_price = euronext_optiq_marketdatagateway_sbe_v6_70.closing_price.dissect(buffer, index, packet, parent)

  -- Mic Optional: char4
  index, mic_optional = euronext_optiq_marketdatagateway_sbe_v6_70.mic_optional.dissect(buffer, index, packet, parent)

  -- Gross Dividend Payable Per Unit: int64_t
  index, gross_dividend_payable_per_unit = euronext_optiq_marketdatagateway_sbe_v6_70.gross_dividend_payable_per_unit.dissect(buffer, index, packet, parent)

  -- Dividend Currency: char3
  index, dividend_currency = euronext_optiq_marketdatagateway_sbe_v6_70.dividend_currency.dissect(buffer, index, packet, parent)

  -- Dividend Record Date: uint16_t
  index, dividend_record_date = euronext_optiq_marketdatagateway_sbe_v6_70.dividend_record_date.dissect(buffer, index, packet, parent)

  -- Dividend Rate: uint64_t
  index, dividend_rate = euronext_optiq_marketdatagateway_sbe_v6_70.dividend_rate.dissect(buffer, index, packet, parent)

  -- Ex Dividend Date: uint16_t
  index, ex_dividend_date = euronext_optiq_marketdatagateway_sbe_v6_70.ex_dividend_date.dissect(buffer, index, packet, parent)

  -- Dividend Payment Date: uint16_t
  index, dividend_payment_date = euronext_optiq_marketdatagateway_sbe_v6_70.dividend_payment_date.dissect(buffer, index, packet, parent)

  -- Tax Description Attaching To A Dividend: TaxDescriptionAttachingtoaDividend_enum
  index, tax_description_attaching_to_a_dividend = euronext_optiq_marketdatagateway_sbe_v6_70.tax_description_attaching_to_a_dividend.dissect(buffer, index, packet, parent)

  -- Next Meeting: char8
  index, next_meeting = euronext_optiq_marketdatagateway_sbe_v6_70.next_meeting.dissect(buffer, index, packet, parent)

  -- Gross Dividend In Euros: int64_t
  index, gross_dividend_in_euros = euronext_optiq_marketdatagateway_sbe_v6_70.gross_dividend_in_euros.dissect(buffer, index, packet, parent)

  -- Issue Date: uint16_t
  index, issue_date = euronext_optiq_marketdatagateway_sbe_v6_70.issue_date.dissect(buffer, index, packet, parent)

  -- Issuing Country: char3
  index, issuing_country = euronext_optiq_marketdatagateway_sbe_v6_70.issuing_country.dissect(buffer, index, packet, parent)

  -- Cfi Optional: char6
  index, cfi_optional = euronext_optiq_marketdatagateway_sbe_v6_70.cfi_optional.dissect(buffer, index, packet, parent)

  -- Payment Frequency: PaymentFrequency_enum
  index, payment_frequency = euronext_optiq_marketdatagateway_sbe_v6_70.payment_frequency.dissect(buffer, index, packet, parent)

  -- Minimum Amount: int64_t
  index, minimum_amount = euronext_optiq_marketdatagateway_sbe_v6_70.minimum_amount.dissect(buffer, index, packet, parent)

  -- Instrument Category: InstrumentCategory_enum
  index, instrument_category = euronext_optiq_marketdatagateway_sbe_v6_70.instrument_category.dissect(buffer, index, packet, parent)

  -- Security Condition: SecurityCondition_enum
  index, security_condition = euronext_optiq_marketdatagateway_sbe_v6_70.security_condition.dissect(buffer, index, packet, parent)

  -- Mifid Price Notation: char4
  index, mifid_price_notation = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_price_notation.dissect(buffer, index, packet, parent)

  -- Price Index Level Decimals: unsigned_char
  index, price_index_level_decimals = euronext_optiq_marketdatagateway_sbe_v6_70.price_index_level_decimals.dissect(buffer, index, packet, parent)

  -- Quantity Decimals: unsigned_char
  index, quantity_decimals = euronext_optiq_marketdatagateway_sbe_v6_70.quantity_decimals.dissect(buffer, index, packet, parent)

  -- Amount Decimals: unsigned_char
  index, amount_decimals = euronext_optiq_marketdatagateway_sbe_v6_70.amount_decimals.dissect(buffer, index, packet, parent)

  -- Ratio Multiplier Decimals: unsigned_char
  index, ratio_multiplier_decimals = euronext_optiq_marketdatagateway_sbe_v6_70.ratio_multiplier_decimals.dissect(buffer, index, packet, parent)

  -- Interest Payment Date Rep Groups: Struct of 2 fields
  index, interest_payment_date_rep_groups = euronext_optiq_marketdatagateway_sbe_v6_70.interest_payment_date_rep_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Bf Instrument Reference Message
euronext_optiq_marketdatagateway_sbe_v6_70.bf_instrument_reference_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.bf_instrument_reference_message, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.bf_instrument_reference_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.bf_instrument_reference_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.bf_instrument_reference_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Apa Full Trade Information Message

euronext_optiq_marketdatagateway_sbe_v6_70.apa_full_trade_information_message = {}

-- Size: Apa Full Trade Information Message
euronext_optiq_marketdatagateway_sbe_v6_70.apa_full_trade_information_message.size =
  euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.rebroadcast_indicator.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.emm.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.event_time.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.trading_date_time.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.publication_date_time.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.trade_type.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.mifid_instrument_id_type_optional.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.mifid_instrument_id_optional.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.mifid_transaction_id.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.mifid_price_optional.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.mifid_quantity.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.mifid_price_notation.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.mifid_currency.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.mifid_qty_in_msrmt_unit_notation.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.mifid_quantity_measurement_unit.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.mifid_notional_amount.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.notional_currency.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.mifid_clearing_flag.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_market_mechanism.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_trading_mode.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_transaction_category.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_negotiation_indicator.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_agency_cross_trade_indicator.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_modification_indicator.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_benchmark_indicator.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_special_dividend_indicator.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_off_book_automated_indicator.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_contributionto_price.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_algorithmic_indicator.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_publication_mode.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_post_trade_deferral.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_duplicative_indicator.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.trade_reference.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.original_report_timestamp.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.price_multiplier.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.price_multiplier_decimals.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.venue.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.mifid_emission_allowance_type.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.long_trade_reference.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.apa_origin.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.trade_unique_identifier.size

-- Display: Apa Full Trade Information Message
euronext_optiq_marketdatagateway_sbe_v6_70.apa_full_trade_information_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Apa Full Trade Information Message
euronext_optiq_marketdatagateway_sbe_v6_70.apa_full_trade_information_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Md Seq Num: uint64_t
  index, md_seq_num = euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num.dissect(buffer, index, packet, parent)

  -- Rebroadcast Indicator: unsigned_char
  index, rebroadcast_indicator = euronext_optiq_marketdatagateway_sbe_v6_70.rebroadcast_indicator.dissect(buffer, index, packet, parent)

  -- Emm: EMM_enum
  index, emm = euronext_optiq_marketdatagateway_sbe_v6_70.emm.dissect(buffer, index, packet, parent)

  -- Event Time: uint64_t
  index, event_time = euronext_optiq_marketdatagateway_sbe_v6_70.event_time.dissect(buffer, index, packet, parent)

  -- Trading Date Time: char27
  index, trading_date_time = euronext_optiq_marketdatagateway_sbe_v6_70.trading_date_time.dissect(buffer, index, packet, parent)

  -- Publication Date Time: char27
  index, publication_date_time = euronext_optiq_marketdatagateway_sbe_v6_70.publication_date_time.dissect(buffer, index, packet, parent)

  -- Trade Type: TradeType_enum
  index, trade_type = euronext_optiq_marketdatagateway_sbe_v6_70.trade_type.dissect(buffer, index, packet, parent)

  -- Mifid Instrument Id Type Optional: char4
  index, mifid_instrument_id_type_optional = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_instrument_id_type_optional.dissect(buffer, index, packet, parent)

  -- Mifid Instrument Id Optional: char12
  index, mifid_instrument_id_optional = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_instrument_id_optional.dissect(buffer, index, packet, parent)

  -- Mifid Transaction Id: char52
  index, mifid_transaction_id = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_transaction_id.dissect(buffer, index, packet, parent)

  -- Mifid Price Optional: char20
  index, mifid_price_optional = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_price_optional.dissect(buffer, index, packet, parent)

  -- Mifid Quantity: char20
  index, mifid_quantity = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_quantity.dissect(buffer, index, packet, parent)

  -- Mifid Price Notation: char4
  index, mifid_price_notation = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_price_notation.dissect(buffer, index, packet, parent)

  -- Mifid Currency: char3
  index, mifid_currency = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_currency.dissect(buffer, index, packet, parent)

  -- Mifid Qty In Msrmt Unit Notation: char25
  index, mifid_qty_in_msrmt_unit_notation = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_qty_in_msrmt_unit_notation.dissect(buffer, index, packet, parent)

  -- Mifid Quantity Measurement Unit: char20
  index, mifid_quantity_measurement_unit = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_quantity_measurement_unit.dissect(buffer, index, packet, parent)

  -- Mifid Notional Amount: char20
  index, mifid_notional_amount = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_notional_amount.dissect(buffer, index, packet, parent)

  -- Notional Currency: char3
  index, notional_currency = euronext_optiq_marketdatagateway_sbe_v6_70.notional_currency.dissect(buffer, index, packet, parent)

  -- Mifid Clearing Flag: char5
  index, mifid_clearing_flag = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_clearing_flag.dissect(buffer, index, packet, parent)

  -- Efficient Mmt Market Mechanism: EfficientMMTMarketMechanism_enum
  index, efficient_mmt_market_mechanism = euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_market_mechanism.dissect(buffer, index, packet, parent)

  -- Efficient Mmt Trading Mode: EfficientMMTTradingMode_enum
  index, efficient_mmt_trading_mode = euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_trading_mode.dissect(buffer, index, packet, parent)

  -- Efficient Mmt Transaction Category: EfficientMMTTransactionCategory_enum
  index, efficient_mmt_transaction_category = euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_transaction_category.dissect(buffer, index, packet, parent)

  -- Efficient Mmt Negotiation Indicator: EfficientMMTNegotiationIndicator_enum
  index, efficient_mmt_negotiation_indicator = euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_negotiation_indicator.dissect(buffer, index, packet, parent)

  -- Efficient Mmt Agency Cross Trade Indicator: EfficientMMTAgencyCrossTradeIndicator_enum
  index, efficient_mmt_agency_cross_trade_indicator = euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_agency_cross_trade_indicator.dissect(buffer, index, packet, parent)

  -- Efficient Mmt Modification Indicator: EfficientMMTModificationIndicator_enum
  index, efficient_mmt_modification_indicator = euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_modification_indicator.dissect(buffer, index, packet, parent)

  -- Efficient Mmt Benchmark Indicator: EfficientMMTBenchmarkIndicator_enum
  index, efficient_mmt_benchmark_indicator = euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_benchmark_indicator.dissect(buffer, index, packet, parent)

  -- Efficient Mmt Special Dividend Indicator: EfficientMMTSpecialDividendIndicator_enum
  index, efficient_mmt_special_dividend_indicator = euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_special_dividend_indicator.dissect(buffer, index, packet, parent)

  -- Efficient Mmt Off Book Automated Indicator: EfficientMMTOffBookAutomatedIndicator_enum
  index, efficient_mmt_off_book_automated_indicator = euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_off_book_automated_indicator.dissect(buffer, index, packet, parent)

  -- Efficient Mmt Contributionto Price: EfficientMMTContributiontoPrice_enum
  index, efficient_mmt_contributionto_price = euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_contributionto_price.dissect(buffer, index, packet, parent)

  -- Efficient Mmt Algorithmic Indicator: EfficientMMTAlgorithmicIndicator_enum
  index, efficient_mmt_algorithmic_indicator = euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_algorithmic_indicator.dissect(buffer, index, packet, parent)

  -- Efficient Mmt Publication Mode: EfficientMMTPublicationMode_enum
  index, efficient_mmt_publication_mode = euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_publication_mode.dissect(buffer, index, packet, parent)

  -- Efficient Mmt Post Trade Deferral: EfficientMMTPostTradeDeferral_enum
  index, efficient_mmt_post_trade_deferral = euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_post_trade_deferral.dissect(buffer, index, packet, parent)

  -- Efficient Mmt Duplicative Indicator: EfficientMMTDuplicativeIndicator_enum
  index, efficient_mmt_duplicative_indicator = euronext_optiq_marketdatagateway_sbe_v6_70.efficient_mmt_duplicative_indicator.dissect(buffer, index, packet, parent)

  -- Trade Reference: char30
  index, trade_reference = euronext_optiq_marketdatagateway_sbe_v6_70.trade_reference.dissect(buffer, index, packet, parent)

  -- Original Report Timestamp: uint64_t
  index, original_report_timestamp = euronext_optiq_marketdatagateway_sbe_v6_70.original_report_timestamp.dissect(buffer, index, packet, parent)

  -- Price Multiplier: uint32_t
  index, price_multiplier = euronext_optiq_marketdatagateway_sbe_v6_70.price_multiplier.dissect(buffer, index, packet, parent)

  -- Price Multiplier Decimals: unsigned_char
  index, price_multiplier_decimals = euronext_optiq_marketdatagateway_sbe_v6_70.price_multiplier_decimals.dissect(buffer, index, packet, parent)

  -- Venue: char11
  index, venue = euronext_optiq_marketdatagateway_sbe_v6_70.venue.dissect(buffer, index, packet, parent)

  -- Mifid Emission Allowance Type: char4
  index, mifid_emission_allowance_type = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_emission_allowance_type.dissect(buffer, index, packet, parent)

  -- Long Trade Reference: char52
  index, long_trade_reference = euronext_optiq_marketdatagateway_sbe_v6_70.long_trade_reference.dissect(buffer, index, packet, parent)

  -- Apa Origin: char4
  index, apa_origin = euronext_optiq_marketdatagateway_sbe_v6_70.apa_origin.dissect(buffer, index, packet, parent)

  -- Trade Unique Identifier: char16
  index, trade_unique_identifier = euronext_optiq_marketdatagateway_sbe_v6_70.trade_unique_identifier.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Apa Full Trade Information Message
euronext_optiq_marketdatagateway_sbe_v6_70.apa_full_trade_information_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.apa_full_trade_information_message, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.apa_full_trade_information_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.apa_full_trade_information_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.apa_full_trade_information_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Apa Standing Data Message

euronext_optiq_marketdatagateway_sbe_v6_70.apa_standing_data_message = {}

-- Size: Apa Standing Data Message
euronext_optiq_marketdatagateway_sbe_v6_70.apa_standing_data_message.size =
  euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num_optional.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.rebroadcast_indicator.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.mifid_instrument_id_type.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.mifid_instrument_id.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.full_instrument_name.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.cfi_optional.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.notional_currency.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.second_notional_currency.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.price_multiplier.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.price_multiplier_decimals.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.underlying_isin_code.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.underlying_index_name.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.underlying_index_term.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.option_type.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.strike_price.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.strike_price_decimals.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.exer_style.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.maturity_date_optional.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.expiry_date.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.settlement_method.size

-- Display: Apa Standing Data Message
euronext_optiq_marketdatagateway_sbe_v6_70.apa_standing_data_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Apa Standing Data Message
euronext_optiq_marketdatagateway_sbe_v6_70.apa_standing_data_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Md Seq Num Optional: uint64_t
  index, md_seq_num_optional = euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num_optional.dissect(buffer, index, packet, parent)

  -- Rebroadcast Indicator: unsigned_char
  index, rebroadcast_indicator = euronext_optiq_marketdatagateway_sbe_v6_70.rebroadcast_indicator.dissect(buffer, index, packet, parent)

  -- Mifid Instrument Id Type: char4
  index, mifid_instrument_id_type = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_instrument_id_type.dissect(buffer, index, packet, parent)

  -- Mifid Instrument Id: char12
  index, mifid_instrument_id = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_instrument_id.dissect(buffer, index, packet, parent)

  -- Full Instrument Name: char102
  index, full_instrument_name = euronext_optiq_marketdatagateway_sbe_v6_70.full_instrument_name.dissect(buffer, index, packet, parent)

  -- Cfi Optional: char6
  index, cfi_optional = euronext_optiq_marketdatagateway_sbe_v6_70.cfi_optional.dissect(buffer, index, packet, parent)

  -- Notional Currency: char3
  index, notional_currency = euronext_optiq_marketdatagateway_sbe_v6_70.notional_currency.dissect(buffer, index, packet, parent)

  -- Second Notional Currency: char3
  index, second_notional_currency = euronext_optiq_marketdatagateway_sbe_v6_70.second_notional_currency.dissect(buffer, index, packet, parent)

  -- Price Multiplier: uint32_t
  index, price_multiplier = euronext_optiq_marketdatagateway_sbe_v6_70.price_multiplier.dissect(buffer, index, packet, parent)

  -- Price Multiplier Decimals: unsigned_char
  index, price_multiplier_decimals = euronext_optiq_marketdatagateway_sbe_v6_70.price_multiplier_decimals.dissect(buffer, index, packet, parent)

  -- Underlying Isin Code: char12
  index, underlying_isin_code = euronext_optiq_marketdatagateway_sbe_v6_70.underlying_isin_code.dissect(buffer, index, packet, parent)

  -- Underlying Index Name: char25
  index, underlying_index_name = euronext_optiq_marketdatagateway_sbe_v6_70.underlying_index_name.dissect(buffer, index, packet, parent)

  -- Underlying Index Term: char8
  index, underlying_index_term = euronext_optiq_marketdatagateway_sbe_v6_70.underlying_index_term.dissect(buffer, index, packet, parent)

  -- Option Type: OptionType_enum
  index, option_type = euronext_optiq_marketdatagateway_sbe_v6_70.option_type.dissect(buffer, index, packet, parent)

  -- Strike Price: int64_t
  index, strike_price = euronext_optiq_marketdatagateway_sbe_v6_70.strike_price.dissect(buffer, index, packet, parent)

  -- Strike Price Decimals: unsigned_char
  index, strike_price_decimals = euronext_optiq_marketdatagateway_sbe_v6_70.strike_price_decimals.dissect(buffer, index, packet, parent)

  -- Exer Style: ExerciseStyle_enum
  index, exer_style = euronext_optiq_marketdatagateway_sbe_v6_70.exer_style.dissect(buffer, index, packet, parent)

  -- Maturity Date Optional: char8
  index, maturity_date_optional = euronext_optiq_marketdatagateway_sbe_v6_70.maturity_date_optional.dissect(buffer, index, packet, parent)

  -- Expiry Date: char8
  index, expiry_date = euronext_optiq_marketdatagateway_sbe_v6_70.expiry_date.dissect(buffer, index, packet, parent)

  -- Settlement Method: char
  index, settlement_method = euronext_optiq_marketdatagateway_sbe_v6_70.settlement_method.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Apa Standing Data Message
euronext_optiq_marketdatagateway_sbe_v6_70.apa_standing_data_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.apa_standing_data_message, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.apa_standing_data_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.apa_standing_data_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.apa_standing_data_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Apa Quotes Message

euronext_optiq_marketdatagateway_sbe_v6_70.apa_quotes_message = {}

-- Size: Apa Quotes Message
euronext_optiq_marketdatagateway_sbe_v6_70.apa_quotes_message.size =
  euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num_optional.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.rebroadcast_indicator.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.mifid_instrument_id_type.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.mifid_instrument_id.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.mic.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.currency.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.lei_code.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.event_time.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.quote_update_type.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.mifid_price.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.mifid_quantity.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.apa_origin.size

-- Display: Apa Quotes Message
euronext_optiq_marketdatagateway_sbe_v6_70.apa_quotes_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Apa Quotes Message
euronext_optiq_marketdatagateway_sbe_v6_70.apa_quotes_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Md Seq Num Optional: uint64_t
  index, md_seq_num_optional = euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num_optional.dissect(buffer, index, packet, parent)

  -- Rebroadcast Indicator: unsigned_char
  index, rebroadcast_indicator = euronext_optiq_marketdatagateway_sbe_v6_70.rebroadcast_indicator.dissect(buffer, index, packet, parent)

  -- Mifid Instrument Id Type: char4
  index, mifid_instrument_id_type = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_instrument_id_type.dissect(buffer, index, packet, parent)

  -- Mifid Instrument Id: char12
  index, mifid_instrument_id = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_instrument_id.dissect(buffer, index, packet, parent)

  -- Mic: char4
  index, mic = euronext_optiq_marketdatagateway_sbe_v6_70.mic.dissect(buffer, index, packet, parent)

  -- Currency: char3
  index, currency = euronext_optiq_marketdatagateway_sbe_v6_70.currency.dissect(buffer, index, packet, parent)

  -- Lei Code: char20
  index, lei_code = euronext_optiq_marketdatagateway_sbe_v6_70.lei_code.dissect(buffer, index, packet, parent)

  -- Event Time: uint64_t
  index, event_time = euronext_optiq_marketdatagateway_sbe_v6_70.event_time.dissect(buffer, index, packet, parent)

  -- Quote Update Type: QuoteUpdateType_enum
  index, quote_update_type = euronext_optiq_marketdatagateway_sbe_v6_70.quote_update_type.dissect(buffer, index, packet, parent)

  -- Mifid Price: char20
  index, mifid_price = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_price.dissect(buffer, index, packet, parent)

  -- Mifid Quantity: char20
  index, mifid_quantity = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_quantity.dissect(buffer, index, packet, parent)

  -- Apa Origin: char4
  index, apa_origin = euronext_optiq_marketdatagateway_sbe_v6_70.apa_origin.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Apa Quotes Message
euronext_optiq_marketdatagateway_sbe_v6_70.apa_quotes_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.apa_quotes_message, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.apa_quotes_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.apa_quotes_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.apa_quotes_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Package Components Group: PackageComponents

euronext_optiq_marketdatagateway_sbe_v6_70.package_components_group = {}

-- Size: Package Components Group
euronext_optiq_marketdatagateway_sbe_v6_70.package_components_group.size =
  euronext_optiq_marketdatagateway_sbe_v6_70.leg_symbol_index.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.leg_ratio.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.leg_last_px.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.leg_last_qty.size

-- Display: Package Components Group
euronext_optiq_marketdatagateway_sbe_v6_70.package_components_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Package Components Group
euronext_optiq_marketdatagateway_sbe_v6_70.package_components_group.fields = function(buffer, offset, packet, parent, package_components_group_index)
  local index = offset

  -- Implicit Package Components Group Index
  if package_components_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.package_components_group_index, package_components_group_index)
    tree.set_generated(iteration)
  end

  -- Leg Symbol Index: uint32_t
  index, leg_symbol_index = euronext_optiq_marketdatagateway_sbe_v6_70.leg_symbol_index.dissect(buffer, index, packet, parent)

  -- Leg Ratio: uint32_t
  index, leg_ratio = euronext_optiq_marketdatagateway_sbe_v6_70.leg_ratio.dissect(buffer, index, packet, parent)

  -- Leg Last Px: int64_t
  index, leg_last_px = euronext_optiq_marketdatagateway_sbe_v6_70.leg_last_px.dissect(buffer, index, packet, parent)

  -- Leg Last Qty: uint64_t
  index, leg_last_qty = euronext_optiq_marketdatagateway_sbe_v6_70.leg_last_qty.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Package Components Group
euronext_optiq_marketdatagateway_sbe_v6_70.package_components_group.dissect = function(buffer, offset, packet, parent, package_components_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.package_components_group, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.package_components_group.fields(buffer, offset, packet, parent, package_components_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.package_components_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.package_components_group.fields(buffer, offset, packet, parent, package_components_group_index)
  end
end

-----------------------------------------------------------------------
-- Package Components Groups: PackageComponents Block

euronext_optiq_marketdatagateway_sbe_v6_70.package_components_groups = {}

-- Calculate size of: Package Components Groups
euronext_optiq_marketdatagateway_sbe_v6_70.package_components_groups.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.group_size_encoding.size

  -- Calculate field size from count
  local package_components_group_count = buffer(offset + index - 1, 1):uint()
  index = index + package_components_group_count * 24

  return index
end

-- Display: Package Components Groups
euronext_optiq_marketdatagateway_sbe_v6_70.package_components_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Package Components Groups
euronext_optiq_marketdatagateway_sbe_v6_70.package_components_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = euronext_optiq_marketdatagateway_sbe_v6_70.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Package Components Group
  for package_components_group_index = 1, num_in_group do
    index, package_components_group = euronext_optiq_marketdatagateway_sbe_v6_70.package_components_group.dissect(buffer, index, packet, parent, package_components_group_index)
  end

  return index
end

-- Dissect: Package Components Groups
euronext_optiq_marketdatagateway_sbe_v6_70.package_components_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.package_components_groups, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.package_components_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.package_components_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.package_components_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Lis Package Structure Message

euronext_optiq_marketdatagateway_sbe_v6_70.lis_package_structure_message = {}

-- Calculate size of: Lis Package Structure Message
euronext_optiq_marketdatagateway_sbe_v6_70.lis_package_structure_message.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.rebroadcast_indicator.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.emm.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.event_time.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.contract_symbol_index.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.mifid_execution_id.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.strategy_code.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.package_components_groups.size(buffer, offset + index)

  return index
end

-- Display: Lis Package Structure Message
euronext_optiq_marketdatagateway_sbe_v6_70.lis_package_structure_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Lis Package Structure Message
euronext_optiq_marketdatagateway_sbe_v6_70.lis_package_structure_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Md Seq Num: uint64_t
  index, md_seq_num = euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num.dissect(buffer, index, packet, parent)

  -- Rebroadcast Indicator: unsigned_char
  index, rebroadcast_indicator = euronext_optiq_marketdatagateway_sbe_v6_70.rebroadcast_indicator.dissect(buffer, index, packet, parent)

  -- Emm: EMM_enum
  index, emm = euronext_optiq_marketdatagateway_sbe_v6_70.emm.dissect(buffer, index, packet, parent)

  -- Event Time: uint64_t
  index, event_time = euronext_optiq_marketdatagateway_sbe_v6_70.event_time.dissect(buffer, index, packet, parent)

  -- Contract Symbol Index: uint32_t
  index, contract_symbol_index = euronext_optiq_marketdatagateway_sbe_v6_70.contract_symbol_index.dissect(buffer, index, packet, parent)

  -- Mifid Execution Id: char52
  index, mifid_execution_id = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_execution_id.dissect(buffer, index, packet, parent)

  -- Strategy Code: StrategyCode_enum
  index, strategy_code = euronext_optiq_marketdatagateway_sbe_v6_70.strategy_code.dissect(buffer, index, packet, parent)

  -- Package Components Groups: Struct of 2 fields
  index, package_components_groups = euronext_optiq_marketdatagateway_sbe_v6_70.package_components_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Lis Package Structure Message
euronext_optiq_marketdatagateway_sbe_v6_70.lis_package_structure_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.lis_package_structure_message, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.lis_package_structure_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.lis_package_structure_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.lis_package_structure_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Long Order Updates Group: Orders

euronext_optiq_marketdatagateway_sbe_v6_70.long_order_updates_group = {}

-- Size: Long Order Updates Group
euronext_optiq_marketdatagateway_sbe_v6_70.long_order_updates_group.size =
  euronext_optiq_marketdatagateway_sbe_v6_70.symbol_index.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.action_type.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.order_priority.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.previous_priority.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.order_type.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.order_px.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.order_side.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.order_quantity.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.peg_offset.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.firm_id.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.account_type.size

-- Display: Long Order Updates Group
euronext_optiq_marketdatagateway_sbe_v6_70.long_order_updates_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Order Updates Group
euronext_optiq_marketdatagateway_sbe_v6_70.long_order_updates_group.fields = function(buffer, offset, packet, parent, long_order_updates_group_index)
  local index = offset

  -- Implicit Long Order Updates Group Index
  if long_order_updates_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.long_order_updates_group_index, long_order_updates_group_index)
    tree.set_generated(iteration)
  end

  -- Symbol Index: uint32_t
  index, symbol_index = euronext_optiq_marketdatagateway_sbe_v6_70.symbol_index.dissect(buffer, index, packet, parent)

  -- Action Type: MarketDataActionType_enum
  index, action_type = euronext_optiq_marketdatagateway_sbe_v6_70.action_type.dissect(buffer, index, packet, parent)

  -- Order Priority: uint64_t
  index, order_priority = euronext_optiq_marketdatagateway_sbe_v6_70.order_priority.dissect(buffer, index, packet, parent)

  -- Previous Priority: uint64_t
  index, previous_priority = euronext_optiq_marketdatagateway_sbe_v6_70.previous_priority.dissect(buffer, index, packet, parent)

  -- Order Type: OrderType_enum
  index, order_type = euronext_optiq_marketdatagateway_sbe_v6_70.order_type.dissect(buffer, index, packet, parent)

  -- Order Px: int64_t
  index, order_px = euronext_optiq_marketdatagateway_sbe_v6_70.order_px.dissect(buffer, index, packet, parent)

  -- Order Side: OrderSide_enum
  index, order_side = euronext_optiq_marketdatagateway_sbe_v6_70.order_side.dissect(buffer, index, packet, parent)

  -- Order Quantity: uint64_t
  index, order_quantity = euronext_optiq_marketdatagateway_sbe_v6_70.order_quantity.dissect(buffer, index, packet, parent)

  -- Peg Offset: int8_t
  index, peg_offset = euronext_optiq_marketdatagateway_sbe_v6_70.peg_offset.dissect(buffer, index, packet, parent)

  -- Firm Id: char8
  index, firm_id = euronext_optiq_marketdatagateway_sbe_v6_70.firm_id.dissect(buffer, index, packet, parent)

  -- Account Type: AccountType_enum
  index, account_type = euronext_optiq_marketdatagateway_sbe_v6_70.account_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Long Order Updates Group
euronext_optiq_marketdatagateway_sbe_v6_70.long_order_updates_group.dissect = function(buffer, offset, packet, parent, long_order_updates_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.long_order_updates_group, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.long_order_updates_group.fields(buffer, offset, packet, parent, long_order_updates_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.long_order_updates_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.long_order_updates_group.fields(buffer, offset, packet, parent, long_order_updates_group_index)
  end
end

-----------------------------------------------------------------------
-- Long Order Updates Groups: Orders Block

euronext_optiq_marketdatagateway_sbe_v6_70.long_order_updates_groups = {}

-- Calculate size of: Long Order Updates Groups
euronext_optiq_marketdatagateway_sbe_v6_70.long_order_updates_groups.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.group_size_encoding.size

  -- Calculate field size from count
  local long_order_updates_group_count = buffer(offset + index - 1, 1):uint()
  index = index + long_order_updates_group_count * 49

  return index
end

-- Display: Long Order Updates Groups
euronext_optiq_marketdatagateway_sbe_v6_70.long_order_updates_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Order Updates Groups
euronext_optiq_marketdatagateway_sbe_v6_70.long_order_updates_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = euronext_optiq_marketdatagateway_sbe_v6_70.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Long Order Updates Group
  for long_order_updates_group_index = 1, num_in_group do
    index, long_order_updates_group = euronext_optiq_marketdatagateway_sbe_v6_70.long_order_updates_group.dissect(buffer, index, packet, parent, long_order_updates_group_index)
  end

  return index
end

-- Dissect: Long Order Updates Groups
euronext_optiq_marketdatagateway_sbe_v6_70.long_order_updates_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.long_order_updates_groups, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.long_order_updates_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.long_order_updates_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.long_order_updates_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Long Order Update Message

euronext_optiq_marketdatagateway_sbe_v6_70.long_order_update_message = {}

-- Calculate size of: Long Order Update Message
euronext_optiq_marketdatagateway_sbe_v6_70.long_order_update_message.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.rebroadcast_indicator.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.emm.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.event_time.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.long_order_updates_groups.size(buffer, offset + index)

  return index
end

-- Display: Long Order Update Message
euronext_optiq_marketdatagateway_sbe_v6_70.long_order_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Order Update Message
euronext_optiq_marketdatagateway_sbe_v6_70.long_order_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Md Seq Num: uint64_t
  index, md_seq_num = euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num.dissect(buffer, index, packet, parent)

  -- Rebroadcast Indicator: unsigned_char
  index, rebroadcast_indicator = euronext_optiq_marketdatagateway_sbe_v6_70.rebroadcast_indicator.dissect(buffer, index, packet, parent)

  -- Emm: EMM_enum
  index, emm = euronext_optiq_marketdatagateway_sbe_v6_70.emm.dissect(buffer, index, packet, parent)

  -- Event Time: uint64_t
  index, event_time = euronext_optiq_marketdatagateway_sbe_v6_70.event_time.dissect(buffer, index, packet, parent)

  -- Long Order Updates Groups: Struct of 2 fields
  index, long_order_updates_groups = euronext_optiq_marketdatagateway_sbe_v6_70.long_order_updates_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Long Order Update Message
euronext_optiq_marketdatagateway_sbe_v6_70.long_order_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.long_order_update_message, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.long_order_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.long_order_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.long_order_update_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Outright Rep Group: OutrightRep

euronext_optiq_marketdatagateway_sbe_v6_70.outright_rep_group = {}

-- Size: Outright Rep Group
euronext_optiq_marketdatagateway_sbe_v6_70.outright_rep_group.size =
  euronext_optiq_marketdatagateway_sbe_v6_70.emm.size

-- Display: Outright Rep Group
euronext_optiq_marketdatagateway_sbe_v6_70.outright_rep_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Outright Rep Group
euronext_optiq_marketdatagateway_sbe_v6_70.outright_rep_group.fields = function(buffer, offset, packet, parent, outright_rep_group_index)
  local index = offset

  -- Implicit Outright Rep Group Index
  if outright_rep_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.outright_rep_group_index, outright_rep_group_index)
    tree.set_generated(iteration)
  end

  -- Emm: EMM_enum
  index, emm = euronext_optiq_marketdatagateway_sbe_v6_70.emm.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Outright Rep Group
euronext_optiq_marketdatagateway_sbe_v6_70.outright_rep_group.dissect = function(buffer, offset, packet, parent, outright_rep_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.outright_rep_group, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.outright_rep_group.fields(buffer, offset, packet, parent, outright_rep_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.outright_rep_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.outright_rep_group.fields(buffer, offset, packet, parent, outright_rep_group_index)
  end
end

-----------------------------------------------------------------------
-- Outright Rep Groups: OutrightRep Block

euronext_optiq_marketdatagateway_sbe_v6_70.outright_rep_groups = {}

-- Calculate size of: Outright Rep Groups
euronext_optiq_marketdatagateway_sbe_v6_70.outright_rep_groups.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.group_size_encoding.size

  -- Calculate field size from count
  local outright_rep_group_count = buffer(offset + index - 1, 1):uint()
  index = index + outright_rep_group_count * 1

  return index
end

-- Display: Outright Rep Groups
euronext_optiq_marketdatagateway_sbe_v6_70.outright_rep_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Outright Rep Groups
euronext_optiq_marketdatagateway_sbe_v6_70.outright_rep_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = euronext_optiq_marketdatagateway_sbe_v6_70.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Outright Rep Group
  for outright_rep_group_index = 1, num_in_group do
    index, outright_rep_group = euronext_optiq_marketdatagateway_sbe_v6_70.outright_rep_group.dissect(buffer, index, packet, parent, outright_rep_group_index)
  end

  return index
end

-- Dissect: Outright Rep Groups
euronext_optiq_marketdatagateway_sbe_v6_70.outright_rep_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.outright_rep_groups, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.outright_rep_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.outright_rep_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.outright_rep_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Outright Standing Data Message

euronext_optiq_marketdatagateway_sbe_v6_70.outright_standing_data_message = {}

-- Calculate size of: Outright Standing Data Message
euronext_optiq_marketdatagateway_sbe_v6_70.outright_standing_data_message.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.rebroadcast_indicator.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.symbol_index.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.contract_symbol_index.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.instrument_event_date.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.isin_code.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.cfi_optional.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.maturity_date.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.lot_size.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.strike_price.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.last_trading_date.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.days_to_expiry.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.derivatives_instrument_trading_code_optional.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.derivatives_instrument_type.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.expiry_cycle_type.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.underlying_derivatives_instrument_trading_code.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.underlying_symbol_index.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.trading_unit.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.lot_multiplier.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.expiration_date.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.outright_rep_groups.size(buffer, offset + index)

  return index
end

-- Display: Outright Standing Data Message
euronext_optiq_marketdatagateway_sbe_v6_70.outright_standing_data_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Outright Standing Data Message
euronext_optiq_marketdatagateway_sbe_v6_70.outright_standing_data_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Md Seq Num: uint64_t
  index, md_seq_num = euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num.dissect(buffer, index, packet, parent)

  -- Rebroadcast Indicator: unsigned_char
  index, rebroadcast_indicator = euronext_optiq_marketdatagateway_sbe_v6_70.rebroadcast_indicator.dissect(buffer, index, packet, parent)

  -- Symbol Index: uint32_t
  index, symbol_index = euronext_optiq_marketdatagateway_sbe_v6_70.symbol_index.dissect(buffer, index, packet, parent)

  -- Contract Symbol Index: uint32_t
  index, contract_symbol_index = euronext_optiq_marketdatagateway_sbe_v6_70.contract_symbol_index.dissect(buffer, index, packet, parent)

  -- Instrument Event Date: uint16_t
  index, instrument_event_date = euronext_optiq_marketdatagateway_sbe_v6_70.instrument_event_date.dissect(buffer, index, packet, parent)

  -- Isin Code: char12
  index, isin_code = euronext_optiq_marketdatagateway_sbe_v6_70.isin_code.dissect(buffer, index, packet, parent)

  -- Cfi Optional: char6
  index, cfi_optional = euronext_optiq_marketdatagateway_sbe_v6_70.cfi_optional.dissect(buffer, index, packet, parent)

  -- Maturity Date: char8
  index, maturity_date = euronext_optiq_marketdatagateway_sbe_v6_70.maturity_date.dissect(buffer, index, packet, parent)

  -- Lot Size: uint64_t
  index, lot_size = euronext_optiq_marketdatagateway_sbe_v6_70.lot_size.dissect(buffer, index, packet, parent)

  -- Strike Price: int64_t
  index, strike_price = euronext_optiq_marketdatagateway_sbe_v6_70.strike_price.dissect(buffer, index, packet, parent)

  -- Last Trading Date: uint16_t
  index, last_trading_date = euronext_optiq_marketdatagateway_sbe_v6_70.last_trading_date.dissect(buffer, index, packet, parent)

  -- Days To Expiry: uint16_t
  index, days_to_expiry = euronext_optiq_marketdatagateway_sbe_v6_70.days_to_expiry.dissect(buffer, index, packet, parent)

  -- Derivatives Instrument Trading Code Optional: char18
  index, derivatives_instrument_trading_code_optional = euronext_optiq_marketdatagateway_sbe_v6_70.derivatives_instrument_trading_code_optional.dissect(buffer, index, packet, parent)

  -- Derivatives Instrument Type: DerivativesInstrumentType_enum
  index, derivatives_instrument_type = euronext_optiq_marketdatagateway_sbe_v6_70.derivatives_instrument_type.dissect(buffer, index, packet, parent)

  -- Expiry Cycle Type: ExpiryCycleType_enum
  index, expiry_cycle_type = euronext_optiq_marketdatagateway_sbe_v6_70.expiry_cycle_type.dissect(buffer, index, packet, parent)

  -- Underlying Derivatives Instrument Trading Code: char18
  index, underlying_derivatives_instrument_trading_code = euronext_optiq_marketdatagateway_sbe_v6_70.underlying_derivatives_instrument_trading_code.dissect(buffer, index, packet, parent)

  -- Underlying Symbol Index: uint32_t
  index, underlying_symbol_index = euronext_optiq_marketdatagateway_sbe_v6_70.underlying_symbol_index.dissect(buffer, index, packet, parent)

  -- Trading Unit: uint64_t
  index, trading_unit = euronext_optiq_marketdatagateway_sbe_v6_70.trading_unit.dissect(buffer, index, packet, parent)

  -- Lot Multiplier: uint64_t
  index, lot_multiplier = euronext_optiq_marketdatagateway_sbe_v6_70.lot_multiplier.dissect(buffer, index, packet, parent)

  -- Expiration Date: uint16_t
  index, expiration_date = euronext_optiq_marketdatagateway_sbe_v6_70.expiration_date.dissect(buffer, index, packet, parent)

  -- Outright Rep Groups: Struct of 2 fields
  index, outright_rep_groups = euronext_optiq_marketdatagateway_sbe_v6_70.outright_rep_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Outright Standing Data Message
euronext_optiq_marketdatagateway_sbe_v6_70.outright_standing_data_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.outright_standing_data_message, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.outright_standing_data_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.outright_standing_data_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.outright_standing_data_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Strategy Authorized: StrategyAuthorized_set bit set

euronext_optiq_marketdatagateway_sbe_v6_70.strategy_authorized = {}

-- Size: Strategy Authorized
euronext_optiq_marketdatagateway_sbe_v6_70.strategy_authorized.size = 8

-- Parse: Strategy Authorized
euronext_optiq_marketdatagateway_sbe_v6_70.strategy_authorized.parse = TvbRange.le_uint64

-- Display: Strategy Authorized
euronext_optiq_marketdatagateway_sbe_v6_70.strategy_authorized.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Jelly Roll flag set?
  if value:band(0x0000000000000001) ~= UInt64(0) then
    flags[#flags + 1] = "Jelly Roll"
  end
  -- Is Butterfly flag set?
  if value:band(0x0000000000000002) ~= UInt64(0) then
    flags[#flags + 1] = "Butterfly"
  end
  -- Is Call Or Put Cabinet flag set?
  if value:band(0x0000000000000004) ~= UInt64(0) then
    flags[#flags + 1] = "Call Or Put Cabinet"
  end
  -- Is Spread flag set?
  if value:band(0x0000000000000008) ~= UInt64(0) then
    flags[#flags + 1] = "Spread"
  end
  -- Is Calendar Spread flag set?
  if value:band(0x0000000000000010) ~= UInt64(0) then
    flags[#flags + 1] = "Calendar Spread"
  end
  -- Is Diagonal Calendar Spread flag set?
  if value:band(0x0000000000000020) ~= UInt64(0) then
    flags[#flags + 1] = "Diagonal Calendar Spread"
  end
  -- Is Guts flag set?
  if value:band(0x0000000000000040) ~= UInt64(0) then
    flags[#flags + 1] = "Guts"
  end
  -- Is Two By One Ratio Spread flag set?
  if value:band(0x0000000000000080) ~= UInt64(0) then
    flags[#flags + 1] = "Two By One Ratio Spread"
  end
  -- Is Iron Butterfly flag set?
  if value:band(0x0000000000000100) ~= UInt64(0) then
    flags[#flags + 1] = "Iron Butterfly"
  end
  -- Is Combo flag set?
  if value:band(0x0000000000000200) ~= UInt64(0) then
    flags[#flags + 1] = "Combo"
  end
  -- Is Strangle flag set?
  if value:band(0x0000000000000400) ~= UInt64(0) then
    flags[#flags + 1] = "Strangle"
  end
  -- Is Ladder flag set?
  if value:band(0x0000000000000800) ~= UInt64(0) then
    flags[#flags + 1] = "Ladder"
  end
  -- Is Strip flag set?
  if value:band(0x0000000000001000) ~= UInt64(0) then
    flags[#flags + 1] = "Strip"
  end
  -- Is Straddle Calendar Spread flag set?
  if value:band(0x0000000000002000) ~= UInt64(0) then
    flags[#flags + 1] = "Straddle Calendar Spread"
  end
  -- Is Pack flag set?
  if value:band(0x0000000000004000) ~= UInt64(0) then
    flags[#flags + 1] = "Pack"
  end
  -- Is Diagonal Straddle Calendar Spread flag set?
  if value:band(0x0000000000008000) ~= UInt64(0) then
    flags[#flags + 1] = "Diagonal Straddle Calendar Spread"
  end
  -- Is Simple Inter Commodity Spread flag set?
  if value:band(0x0000000000010000) ~= UInt64(0) then
    flags[#flags + 1] = "Simple Inter Commodity Spread"
  end
  -- Is Conversion Reversal flag set?
  if value:band(0x0000000000020000) ~= UInt64(0) then
    flags[#flags + 1] = "Conversion Reversal"
  end
  -- Is Straddle flag set?
  if value:band(0x0000000000040000) ~= UInt64(0) then
    flags[#flags + 1] = "Straddle"
  end
  -- Is Volatility Trade flag set?
  if value:band(0x0000000000080000) ~= UInt64(0) then
    flags[#flags + 1] = "Volatility Trade"
  end
  -- Is Condor flag set?
  if value:band(0x0000000000100000) ~= UInt64(0) then
    flags[#flags + 1] = "Condor"
  end
  -- Is Box flag set?
  if value:band(0x0000000000200000) ~= UInt64(0) then
    flags[#flags + 1] = "Box"
  end
  -- Is Bundle flag set?
  if value:band(0x0000000000400000) ~= UInt64(0) then
    flags[#flags + 1] = "Bundle"
  end
  -- Is Reduced Tick Spread flag set?
  if value:band(0x0000000000800000) ~= UInt64(0) then
    flags[#flags + 1] = "Reduced Tick Spread"
  end
  -- Is Ladder Versus Underlying flag set?
  if value:band(0x0000000001000000) ~= UInt64(0) then
    flags[#flags + 1] = "Ladder Versus Underlying"
  end
  -- Is Butterfly Versus Underlying flag set?
  if value:band(0x0000000002000000) ~= UInt64(0) then
    flags[#flags + 1] = "Butterfly Versus Underlying"
  end
  -- Is Call Spread Versus Put Versus Underlying flag set?
  if value:band(0x0000000004000000) ~= UInt64(0) then
    flags[#flags + 1] = "Call Spread Versus Put Versus Underlying"
  end
  -- Is Call Or Put Spread Versus Underlying flag set?
  if value:band(0x0000000008000000) ~= UInt64(0) then
    flags[#flags + 1] = "Call Or Put Spread Versus Underlying"
  end
  -- Is Call Or Put Calendar Spread Versus Underlying flag set?
  if value:band(0x0000000010000000) ~= UInt64(0) then
    flags[#flags + 1] = "Call Or Put Calendar Spread Versus Underlying"
  end
  -- Is Call Put Diagonal Calendar Spread Versus Underlying flag set?
  if value:band(0x0000000020000000) ~= UInt64(0) then
    flags[#flags + 1] = "Call Put Diagonal Calendar Spread Versus Underlying"
  end
  -- Is Guts Versus Underlying flag set?
  if value:band(0x0000000040000000) ~= UInt64(0) then
    flags[#flags + 1] = "Guts Versus Underlying"
  end
  -- Is Two By One Call Or Put Ratio Spread Versus Underlying flag set?
  if value:band(0x0000000080000000) ~= UInt64(0) then
    flags[#flags + 1] = "Two By One Call Or Put Ratio Spread Versus Underlying"
  end
  -- Is Iron Butterfly Versus Underlying flag set?
  if value:band(0x0000000100000000) ~= UInt64(0) then
    flags[#flags + 1] = "Iron Butterfly Versus Underlying"
  end
  -- Is Combo Versus Underlying flag set?
  if value:band(0x0000000200000000) ~= UInt64(0) then
    flags[#flags + 1] = "Combo Versus Underlying"
  end
  -- Is Strangle Versus Underlying flag set?
  if value:band(0x0000000400000000) ~= UInt64(0) then
    flags[#flags + 1] = "Strangle Versus Underlying"
  end
  -- Is Exchange For Physical flag set?
  if value:band(0x0000000800000000) ~= UInt64(0) then
    flags[#flags + 1] = "Exchange For Physical"
  end
  -- Is Straddle Calendar Spread Versus Underlying flag set?
  if value:band(0x0000001000000000) ~= UInt64(0) then
    flags[#flags + 1] = "Straddle Calendar Spread Versus Underlying"
  end
  -- Is Put Spread Versus Call Versus Underlying flag set?
  if value:band(0x0000002000000000) ~= UInt64(0) then
    flags[#flags + 1] = "Put Spread Versus Call Versus Underlying"
  end
  -- Is Diagonal Straddle Calendar Spread Versus Underlying flag set?
  if value:band(0x0000004000000000) ~= UInt64(0) then
    flags[#flags + 1] = "Diagonal Straddle Calendar Spread Versus Underlying"
  end
  -- Is Synthetic flag set?
  if value:band(0x0000008000000000) ~= UInt64(0) then
    flags[#flags + 1] = "Synthetic"
  end
  -- Is Straddle Versus Underlying flag set?
  if value:band(0x0000010000000000) ~= UInt64(0) then
    flags[#flags + 1] = "Straddle Versus Underlying"
  end
  -- Is Condor Versus Underlying flag set?
  if value:band(0x0000020000000000) ~= UInt64(0) then
    flags[#flags + 1] = "Condor Versus Underlying"
  end
  -- Is Buy Write flag set?
  if value:band(0x0000040000000000) ~= UInt64(0) then
    flags[#flags + 1] = "Buy Write"
  end
  -- Is Iron Condor Versus Underlying flag set?
  if value:band(0x0000080000000000) ~= UInt64(0) then
    flags[#flags + 1] = "Iron Condor Versus Underlying"
  end
  -- Is Iron Condor flag set?
  if value:band(0x0000100000000000) ~= UInt64(0) then
    flags[#flags + 1] = "Iron Condor"
  end
  -- Is Call Spread Versus Sell A Put flag set?
  if value:band(0x0000200000000000) ~= UInt64(0) then
    flags[#flags + 1] = "Call Spread Versus Sell A Put"
  end
  -- Is Put Spread Versus Sell A Call flag set?
  if value:band(0x0000400000000000) ~= UInt64(0) then
    flags[#flags + 1] = "Put Spread Versus Sell A Call"
  end
  -- Is Put Straddle Versus Sell A Call Or A Put flag set?
  if value:band(0x0000800000000000) ~= UInt64(0) then
    flags[#flags + 1] = "Put Straddle Versus Sell A Call Or A Put"
  end
  -- Is Ics One Sided Combination Same Expiry flag set?
  if value:band(0x0001000000000000) ~= UInt64(0) then
    flags[#flags + 1] = "Ics One Sided Combination Same Expiry"
  end
  -- Is Ics Two Sided Combination Same Expiry flag set?
  if value:band(0x0002000000000000) ~= UInt64(0) then
    flags[#flags + 1] = "Ics Two Sided Combination Same Expiry"
  end
  -- Is Ratio Inter Contract Spread flag set?
  if value:band(0x0004000000000000) ~= UInt64(0) then
    flags[#flags + 1] = "Ratio Inter Contract Spread"
  end
  -- Is Call Spread Versus Put Or Put Spread Versus Call flag set?
  if value:band(0x0008000000000000) ~= UInt64(0) then
    flags[#flags + 1] = "Call Spread Versus Put Or Put Spread Versus Call"
  end
  -- Is Ratio Spread Option flag set?
  if value:band(0x0010000000000000) ~= UInt64(0) then
    flags[#flags + 1] = "Ratio Spread Option"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Strategy Authorized
euronext_optiq_marketdatagateway_sbe_v6_70.strategy_authorized.bits = function(range, value, packet, parent)

  -- Jelly Roll: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.jelly_roll, range, value)

  -- Butterfly: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.butterfly, range, value)

  -- Call Or Put Cabinet: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.call_or_put_cabinet, range, value)

  -- Spread: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.spread, range, value)

  -- Calendar Spread: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.calendar_spread, range, value)

  -- Diagonal Calendar Spread: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.diagonal_calendar_spread, range, value)

  -- Guts: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.guts, range, value)

  -- Two By One Ratio Spread: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.two_by_one_ratio_spread, range, value)

  -- Iron Butterfly: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.iron_butterfly, range, value)

  -- Combo: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.combo, range, value)

  -- Strangle: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.strangle, range, value)

  -- Ladder: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.ladder, range, value)

  -- Strip: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.strip, range, value)

  -- Straddle Calendar Spread: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.straddle_calendar_spread, range, value)

  -- Pack: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.pack, range, value)

  -- Diagonal Straddle Calendar Spread: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.diagonal_straddle_calendar_spread, range, value)

  -- Simple Inter Commodity Spread: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.simple_inter_commodity_spread, range, value)

  -- Conversion Reversal: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.conversion_reversal, range, value)

  -- Straddle: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.straddle, range, value)

  -- Volatility Trade: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.volatility_trade, range, value)

  -- Condor: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.condor, range, value)

  -- Box: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.box, range, value)

  -- Bundle: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.bundle, range, value)

  -- Reduced Tick Spread: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.reduced_tick_spread, range, value)

  -- Ladder Versus Underlying: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.ladder_versus_underlying, range, value)

  -- Butterfly Versus Underlying: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.butterfly_versus_underlying, range, value)

  -- Call Spread Versus Put Versus Underlying: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.call_spread_versus_put_versus_underlying, range, value)

  -- Call Or Put Spread Versus Underlying: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.call_or_put_spread_versus_underlying, range, value)

  -- Call Or Put Calendar Spread Versus Underlying: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.call_or_put_calendar_spread_versus_underlying, range, value)

  -- Call Put Diagonal Calendar Spread Versus Underlying: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.call_put_diagonal_calendar_spread_versus_underlying, range, value)

  -- Guts Versus Underlying: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.guts_versus_underlying, range, value)

  -- Two By One Call Or Put Ratio Spread Versus Underlying: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.two_by_one_call_or_put_ratio_spread_versus_underlying, range, value)

  -- Iron Butterfly Versus Underlying: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.iron_butterfly_versus_underlying, range, value)

  -- Combo Versus Underlying: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.combo_versus_underlying, range, value)

  -- Strangle Versus Underlying: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.strangle_versus_underlying, range, value)

  -- Exchange For Physical: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.exchange_for_physical, range, value)

  -- Straddle Calendar Spread Versus Underlying: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.straddle_calendar_spread_versus_underlying, range, value)

  -- Put Spread Versus Call Versus Underlying: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.put_spread_versus_call_versus_underlying, range, value)

  -- Diagonal Straddle Calendar Spread Versus Underlying: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.diagonal_straddle_calendar_spread_versus_underlying, range, value)

  -- Synthetic: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.synthetic, range, value)

  -- Straddle Versus Underlying: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.straddle_versus_underlying, range, value)

  -- Condor Versus Underlying: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.condor_versus_underlying, range, value)

  -- Buy Write: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.buy_write, range, value)

  -- Iron Condor Versus Underlying: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.iron_condor_versus_underlying, range, value)

  -- Iron Condor: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.iron_condor, range, value)

  -- Call Spread Versus Sell A Put: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.call_spread_versus_sell_a_put, range, value)

  -- Put Spread Versus Sell A Call: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.put_spread_versus_sell_a_call, range, value)

  -- Put Straddle Versus Sell A Call Or A Put: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.put_straddle_versus_sell_a_call_or_a_put, range, value)

  -- Ics One Sided Combination Same Expiry: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.ics_one_sided_combination_same_expiry, range, value)

  -- Ics Two Sided Combination Same Expiry: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.ics_two_sided_combination_same_expiry, range, value)

  -- Ratio Inter Contract Spread: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.ratio_inter_contract_spread, range, value)

  -- Call Spread Versus Put Or Put Spread Versus Call: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.call_spread_versus_put_or_put_spread_versus_call, range, value)

  -- Ratio Spread Option: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.ratio_spread_option, range, value)

  -- Reserved 54 To 64: 11 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.reserved_54_to_64, range, value)
end

-- Dissect: Strategy Authorized
euronext_optiq_marketdatagateway_sbe_v6_70.strategy_authorized.dissect = function(buffer, offset, packet, parent)
  local size = euronext_optiq_marketdatagateway_sbe_v6_70.strategy_authorized.size
  local range = buffer(offset, size)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.strategy_authorized.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.strategy_authorized.display(range, value, packet, parent)
  local element = tree.add_le(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.strategy_authorized, range, display)

  if show.structs then
    euronext_optiq_marketdatagateway_sbe_v6_70.strategy_authorized.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Contract Emm Properties Group: ContractEMMProperties

euronext_optiq_marketdatagateway_sbe_v6_70.contract_emm_properties_group = {}

-- Size: Contract Emm Properties Group
euronext_optiq_marketdatagateway_sbe_v6_70.contract_emm_properties_group.size =
  euronext_optiq_marketdatagateway_sbe_v6_70.emm_optional.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.tick_size_index_id.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.pattern_id.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.lot_size_optional.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.strategy_authorized.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.dynamic_collar_logic.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.collar_max_unhalt_nb.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.collar_unhalt_delay.size

-- Display: Contract Emm Properties Group
euronext_optiq_marketdatagateway_sbe_v6_70.contract_emm_properties_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Contract Emm Properties Group
euronext_optiq_marketdatagateway_sbe_v6_70.contract_emm_properties_group.fields = function(buffer, offset, packet, parent, contract_emm_properties_group_index)
  local index = offset

  -- Implicit Contract Emm Properties Group Index
  if contract_emm_properties_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.contract_emm_properties_group_index, contract_emm_properties_group_index)
    tree.set_generated(iteration)
  end

  -- Emm Optional: EMM_enum
  index, emm_optional = euronext_optiq_marketdatagateway_sbe_v6_70.emm_optional.dissect(buffer, index, packet, parent)

  -- Tick Size Index Id: uint16_t
  index, tick_size_index_id = euronext_optiq_marketdatagateway_sbe_v6_70.tick_size_index_id.dissect(buffer, index, packet, parent)

  -- Pattern Id: uint16_t
  index, pattern_id = euronext_optiq_marketdatagateway_sbe_v6_70.pattern_id.dissect(buffer, index, packet, parent)

  -- Lot Size Optional: uint64_t
  index, lot_size_optional = euronext_optiq_marketdatagateway_sbe_v6_70.lot_size_optional.dissect(buffer, index, packet, parent)

  -- Strategy Authorized: Struct of 54 fields
  index, strategy_authorized = euronext_optiq_marketdatagateway_sbe_v6_70.strategy_authorized.dissect(buffer, index, packet, parent)

  -- Dynamic Collar Logic: DynamicCollarLogic_enum
  index, dynamic_collar_logic = euronext_optiq_marketdatagateway_sbe_v6_70.dynamic_collar_logic.dissect(buffer, index, packet, parent)

  -- Collar Max Unhalt Nb: unsigned_char
  index, collar_max_unhalt_nb = euronext_optiq_marketdatagateway_sbe_v6_70.collar_max_unhalt_nb.dissect(buffer, index, packet, parent)

  -- Collar Unhalt Delay: uint32_t
  index, collar_unhalt_delay = euronext_optiq_marketdatagateway_sbe_v6_70.collar_unhalt_delay.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Contract Emm Properties Group
euronext_optiq_marketdatagateway_sbe_v6_70.contract_emm_properties_group.dissect = function(buffer, offset, packet, parent, contract_emm_properties_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.contract_emm_properties_group, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.contract_emm_properties_group.fields(buffer, offset, packet, parent, contract_emm_properties_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.contract_emm_properties_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.contract_emm_properties_group.fields(buffer, offset, packet, parent, contract_emm_properties_group_index)
  end
end

-----------------------------------------------------------------------
-- Contract Emm Properties Groups: ContractEMMProperties Block

euronext_optiq_marketdatagateway_sbe_v6_70.contract_emm_properties_groups = {}

-- Calculate size of: Contract Emm Properties Groups
euronext_optiq_marketdatagateway_sbe_v6_70.contract_emm_properties_groups.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.group_size_encoding.size

  -- Calculate field size from count
  local contract_emm_properties_group_count = buffer(offset + index - 1, 1):uint()
  index = index + contract_emm_properties_group_count * 27

  return index
end

-- Display: Contract Emm Properties Groups
euronext_optiq_marketdatagateway_sbe_v6_70.contract_emm_properties_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Contract Emm Properties Groups
euronext_optiq_marketdatagateway_sbe_v6_70.contract_emm_properties_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = euronext_optiq_marketdatagateway_sbe_v6_70.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Contract Emm Properties Group
  for contract_emm_properties_group_index = 1, num_in_group do
    index, contract_emm_properties_group = euronext_optiq_marketdatagateway_sbe_v6_70.contract_emm_properties_group.dissect(buffer, index, packet, parent, contract_emm_properties_group_index)
  end

  return index
end

-- Dissect: Contract Emm Properties Groups
euronext_optiq_marketdatagateway_sbe_v6_70.contract_emm_properties_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.contract_emm_properties_groups, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.contract_emm_properties_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.contract_emm_properties_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.contract_emm_properties_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mm Protections: MMProtections_set bit set

euronext_optiq_marketdatagateway_sbe_v6_70.mm_protections = {}

-- Size: Mm Protections
euronext_optiq_marketdatagateway_sbe_v6_70.mm_protections.size = 1

-- Parse: Mm Protections
euronext_optiq_marketdatagateway_sbe_v6_70.mm_protections.parse = TvbRange.le_uint

-- Display: Mm Protections
euronext_optiq_marketdatagateway_sbe_v6_70.mm_protections.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Delta flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Delta"
  end
  -- Is Volume flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Volume"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Mm Protections
euronext_optiq_marketdatagateway_sbe_v6_70.mm_protections.bits = function(range, value, packet, parent)

  -- Delta: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.delta, range, value)

  -- Volume: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.volume, range, value)

  -- Reserved 3 To 8: 6 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.reserved_3_to_8, range, value)
end

-- Dissect: Mm Protections
euronext_optiq_marketdatagateway_sbe_v6_70.mm_protections.dissect = function(buffer, offset, packet, parent)
  local size = euronext_optiq_marketdatagateway_sbe_v6_70.mm_protections.size
  local range = buffer(offset, size)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.mm_protections.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.mm_protections.display(range, value, packet, parent)
  local element = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mm_protections, range, display)

  if show.structs then
    euronext_optiq_marketdatagateway_sbe_v6_70.mm_protections.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Order Type Rules: OrderTypeRules_set bit set

euronext_optiq_marketdatagateway_sbe_v6_70.order_type_rules = {}

-- Size: Order Type Rules
euronext_optiq_marketdatagateway_sbe_v6_70.order_type_rules.size = 2

-- Parse: Order Type Rules
euronext_optiq_marketdatagateway_sbe_v6_70.order_type_rules.parse = TvbRange.le_uint

-- Display: Order Type Rules
euronext_optiq_marketdatagateway_sbe_v6_70.order_type_rules.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Market flag set?
  if bit.band(value, 0x0001) ~= 0 then
    flags[#flags + 1] = "Market"
  end
  -- Is Limit flag set?
  if bit.band(value, 0x0002) ~= 0 then
    flags[#flags + 1] = "Limit"
  end
  -- Is Stop Stop Loss flag set?
  if bit.band(value, 0x0004) ~= 0 then
    flags[#flags + 1] = "Stop Stop Loss"
  end
  -- Is Stop Limit flag set?
  if bit.band(value, 0x0008) ~= 0 then
    flags[#flags + 1] = "Stop Limit"
  end
  -- Is Market On Open Moo flag set?
  if bit.band(value, 0x0010) ~= 0 then
    flags[#flags + 1] = "Market On Open Moo"
  end
  -- Is Trade At Settlement flag set?
  if bit.band(value, 0x0020) ~= 0 then
    flags[#flags + 1] = "Trade At Settlement"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Order Type Rules
euronext_optiq_marketdatagateway_sbe_v6_70.order_type_rules.bits = function(range, value, packet, parent)

  -- Market: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.market, range, value)

  -- Limit: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.limit, range, value)

  -- Stop Stop Loss: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.stop_stop_loss, range, value)

  -- Stop Limit: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.stop_limit, range, value)

  -- Market On Open Moo: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.market_on_open_moo, range, value)

  -- Trade At Settlement: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.trade_at_settlement, range, value)

  -- Reserved 7 To 16: 10 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.reserved_7_to_16, range, value)
end

-- Dissect: Order Type Rules
euronext_optiq_marketdatagateway_sbe_v6_70.order_type_rules.dissect = function(buffer, offset, packet, parent)
  local size = euronext_optiq_marketdatagateway_sbe_v6_70.order_type_rules.size
  local range = buffer(offset, size)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.order_type_rules.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.order_type_rules.display(range, value, packet, parent)
  local element = tree.add_le(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.order_type_rules, range, display)

  if show.structs then
    euronext_optiq_marketdatagateway_sbe_v6_70.order_type_rules.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Contract Standing Data Message

euronext_optiq_marketdatagateway_sbe_v6_70.contract_standing_data_message = {}

-- Calculate size of: Contract Standing Data Message
euronext_optiq_marketdatagateway_sbe_v6_70.contract_standing_data_message.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.rebroadcast_indicator.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.symbol_index.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.optiq_segment.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.partition_id.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.contract_event_date.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.exchange_code.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.exer_style.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.contract_name.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.contract_type.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.underlying_type.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.price_decimals_optional.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.quantity_decimals.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.amount_decimals.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.ratio_decimals_optional.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.main_depositary.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.mic.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.country_of_exchange.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.product_code.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.underlying_mic.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.underlying_isin_code.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.underlying_expiry.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.order_type_rules.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.settlement_method.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.trading_currency.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.strike_price_decimals_ratio.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.mm_protections.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.contract_trading_type.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.inst_unit_exp.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.underlying_subtype.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.mother_stock_isin.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.settlement_tick_size.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.edsp_tick_size.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.underlying_symbol_index.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.trading_policy.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.reference_spread_table_id.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.derivatives_market_model.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.trading_unit.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.reference_price_origin_in_opening_call.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.reference_price_origin_in_continuous.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.reference_price_origin_in_trading_interruption.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.collar_expansion_factor.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.mifidii_liquid_flag.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.pricing_algorithm.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.lot_multiplier.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.contract_emm_properties_groups.size(buffer, offset + index)

  return index
end

-- Display: Contract Standing Data Message
euronext_optiq_marketdatagateway_sbe_v6_70.contract_standing_data_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Contract Standing Data Message
euronext_optiq_marketdatagateway_sbe_v6_70.contract_standing_data_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Md Seq Num: uint64_t
  index, md_seq_num = euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num.dissect(buffer, index, packet, parent)

  -- Rebroadcast Indicator: unsigned_char
  index, rebroadcast_indicator = euronext_optiq_marketdatagateway_sbe_v6_70.rebroadcast_indicator.dissect(buffer, index, packet, parent)

  -- Symbol Index: uint32_t
  index, symbol_index = euronext_optiq_marketdatagateway_sbe_v6_70.symbol_index.dissect(buffer, index, packet, parent)

  -- Optiq Segment: OptiqSegment_enum
  index, optiq_segment = euronext_optiq_marketdatagateway_sbe_v6_70.optiq_segment.dissect(buffer, index, packet, parent)

  -- Partition Id: uint16_t
  index, partition_id = euronext_optiq_marketdatagateway_sbe_v6_70.partition_id.dissect(buffer, index, packet, parent)

  -- Contract Event Date: uint16_t
  index, contract_event_date = euronext_optiq_marketdatagateway_sbe_v6_70.contract_event_date.dissect(buffer, index, packet, parent)

  -- Exchange Code: ExchangeCode_enum
  index, exchange_code = euronext_optiq_marketdatagateway_sbe_v6_70.exchange_code.dissect(buffer, index, packet, parent)

  -- Exer Style: ExerciseStyle_enum
  index, exer_style = euronext_optiq_marketdatagateway_sbe_v6_70.exer_style.dissect(buffer, index, packet, parent)

  -- Contract Name: char60
  index, contract_name = euronext_optiq_marketdatagateway_sbe_v6_70.contract_name.dissect(buffer, index, packet, parent)

  -- Contract Type: ContractType_enum
  index, contract_type = euronext_optiq_marketdatagateway_sbe_v6_70.contract_type.dissect(buffer, index, packet, parent)

  -- Underlying Type: UnderlyingType_enum
  index, underlying_type = euronext_optiq_marketdatagateway_sbe_v6_70.underlying_type.dissect(buffer, index, packet, parent)

  -- Price Decimals Optional: unsigned_char
  index, price_decimals_optional = euronext_optiq_marketdatagateway_sbe_v6_70.price_decimals_optional.dissect(buffer, index, packet, parent)

  -- Quantity Decimals: unsigned_char
  index, quantity_decimals = euronext_optiq_marketdatagateway_sbe_v6_70.quantity_decimals.dissect(buffer, index, packet, parent)

  -- Amount Decimals: unsigned_char
  index, amount_decimals = euronext_optiq_marketdatagateway_sbe_v6_70.amount_decimals.dissect(buffer, index, packet, parent)

  -- Ratio Decimals Optional: unsigned_char
  index, ratio_decimals_optional = euronext_optiq_marketdatagateway_sbe_v6_70.ratio_decimals_optional.dissect(buffer, index, packet, parent)

  -- Main Depositary: char5
  index, main_depositary = euronext_optiq_marketdatagateway_sbe_v6_70.main_depositary.dissect(buffer, index, packet, parent)

  -- Mic: char4
  index, mic = euronext_optiq_marketdatagateway_sbe_v6_70.mic.dissect(buffer, index, packet, parent)

  -- Country Of Exchange: char3
  index, country_of_exchange = euronext_optiq_marketdatagateway_sbe_v6_70.country_of_exchange.dissect(buffer, index, packet, parent)

  -- Product Code: char4
  index, product_code = euronext_optiq_marketdatagateway_sbe_v6_70.product_code.dissect(buffer, index, packet, parent)

  -- Underlying Mic: char4
  index, underlying_mic = euronext_optiq_marketdatagateway_sbe_v6_70.underlying_mic.dissect(buffer, index, packet, parent)

  -- Underlying Isin Code: char12
  index, underlying_isin_code = euronext_optiq_marketdatagateway_sbe_v6_70.underlying_isin_code.dissect(buffer, index, packet, parent)

  -- Underlying Expiry: uint32_t
  index, underlying_expiry = euronext_optiq_marketdatagateway_sbe_v6_70.underlying_expiry.dissect(buffer, index, packet, parent)

  -- Order Type Rules: Struct of 7 fields
  index, order_type_rules = euronext_optiq_marketdatagateway_sbe_v6_70.order_type_rules.dissect(buffer, index, packet, parent)

  -- Settlement Method: char
  index, settlement_method = euronext_optiq_marketdatagateway_sbe_v6_70.settlement_method.dissect(buffer, index, packet, parent)

  -- Trading Currency: char3
  index, trading_currency = euronext_optiq_marketdatagateway_sbe_v6_70.trading_currency.dissect(buffer, index, packet, parent)

  -- Strike Price Decimals Ratio: unsigned_char
  index, strike_price_decimals_ratio = euronext_optiq_marketdatagateway_sbe_v6_70.strike_price_decimals_ratio.dissect(buffer, index, packet, parent)

  -- Mm Protections: Struct of 3 fields
  index, mm_protections = euronext_optiq_marketdatagateway_sbe_v6_70.mm_protections.dissect(buffer, index, packet, parent)

  -- Contract Trading Type: ContractTradingType_enum
  index, contract_trading_type = euronext_optiq_marketdatagateway_sbe_v6_70.contract_trading_type.dissect(buffer, index, packet, parent)

  -- Inst Unit Exp: InstrumentUnitExpression_enum
  index, inst_unit_exp = euronext_optiq_marketdatagateway_sbe_v6_70.inst_unit_exp.dissect(buffer, index, packet, parent)

  -- Underlying Subtype: UnderlyingSubtype_enum
  index, underlying_subtype = euronext_optiq_marketdatagateway_sbe_v6_70.underlying_subtype.dissect(buffer, index, packet, parent)

  -- Mother Stock Isin: char12
  index, mother_stock_isin = euronext_optiq_marketdatagateway_sbe_v6_70.mother_stock_isin.dissect(buffer, index, packet, parent)

  -- Settlement Tick Size: uint64_t
  index, settlement_tick_size = euronext_optiq_marketdatagateway_sbe_v6_70.settlement_tick_size.dissect(buffer, index, packet, parent)

  -- Edsp Tick Size: uint64_t
  index, edsp_tick_size = euronext_optiq_marketdatagateway_sbe_v6_70.edsp_tick_size.dissect(buffer, index, packet, parent)

  -- Underlying Symbol Index: uint32_t
  index, underlying_symbol_index = euronext_optiq_marketdatagateway_sbe_v6_70.underlying_symbol_index.dissect(buffer, index, packet, parent)

  -- Trading Policy: TradingPolicy_enum
  index, trading_policy = euronext_optiq_marketdatagateway_sbe_v6_70.trading_policy.dissect(buffer, index, packet, parent)

  -- Reference Spread Table Id: uint16_t
  index, reference_spread_table_id = euronext_optiq_marketdatagateway_sbe_v6_70.reference_spread_table_id.dissect(buffer, index, packet, parent)

  -- Derivatives Market Model: DerivativesMarketModel_enum
  index, derivatives_market_model = euronext_optiq_marketdatagateway_sbe_v6_70.derivatives_market_model.dissect(buffer, index, packet, parent)

  -- Trading Unit: uint64_t
  index, trading_unit = euronext_optiq_marketdatagateway_sbe_v6_70.trading_unit.dissect(buffer, index, packet, parent)

  -- Reference Price Origin In Opening Call: ReferencePriceOrigin_enum
  index, reference_price_origin_in_opening_call = euronext_optiq_marketdatagateway_sbe_v6_70.reference_price_origin_in_opening_call.dissect(buffer, index, packet, parent)

  -- Reference Price Origin In Continuous: ReferencePriceOrigin_enum
  index, reference_price_origin_in_continuous = euronext_optiq_marketdatagateway_sbe_v6_70.reference_price_origin_in_continuous.dissect(buffer, index, packet, parent)

  -- Reference Price Origin In Trading Interruption: ReferencePriceOrigin_enum
  index, reference_price_origin_in_trading_interruption = euronext_optiq_marketdatagateway_sbe_v6_70.reference_price_origin_in_trading_interruption.dissect(buffer, index, packet, parent)

  -- Collar Expansion Factor: unsigned_char
  index, collar_expansion_factor = euronext_optiq_marketdatagateway_sbe_v6_70.collar_expansion_factor.dissect(buffer, index, packet, parent)

  -- Mifidii Liquid Flag: unsigned_char
  index, mifidii_liquid_flag = euronext_optiq_marketdatagateway_sbe_v6_70.mifidii_liquid_flag.dissect(buffer, index, packet, parent)

  -- Pricing Algorithm: PricingAlgorithm_enum
  index, pricing_algorithm = euronext_optiq_marketdatagateway_sbe_v6_70.pricing_algorithm.dissect(buffer, index, packet, parent)

  -- Lot Multiplier: uint64_t
  index, lot_multiplier = euronext_optiq_marketdatagateway_sbe_v6_70.lot_multiplier.dissect(buffer, index, packet, parent)

  -- Contract Emm Properties Groups: Struct of 2 fields
  index, contract_emm_properties_groups = euronext_optiq_marketdatagateway_sbe_v6_70.contract_emm_properties_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Contract Standing Data Message
euronext_optiq_marketdatagateway_sbe_v6_70.contract_standing_data_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.contract_standing_data_message, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.contract_standing_data_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.contract_standing_data_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.contract_standing_data_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Strategy Standing Data Group: StrategyStandingDatarep1

euronext_optiq_marketdatagateway_sbe_v6_70.strategy_standing_data_group = {}

-- Size: Strategy Standing Data Group
euronext_optiq_marketdatagateway_sbe_v6_70.strategy_standing_data_group.size =
  euronext_optiq_marketdatagateway_sbe_v6_70.leg_symbol_index.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.leg_price.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.leg_ratio.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.leg_buy_sell.size

-- Display: Strategy Standing Data Group
euronext_optiq_marketdatagateway_sbe_v6_70.strategy_standing_data_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Strategy Standing Data Group
euronext_optiq_marketdatagateway_sbe_v6_70.strategy_standing_data_group.fields = function(buffer, offset, packet, parent, strategy_standing_data_group_index)
  local index = offset

  -- Implicit Strategy Standing Data Group Index
  if strategy_standing_data_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.strategy_standing_data_group_index, strategy_standing_data_group_index)
    tree.set_generated(iteration)
  end

  -- Leg Symbol Index: uint32_t
  index, leg_symbol_index = euronext_optiq_marketdatagateway_sbe_v6_70.leg_symbol_index.dissect(buffer, index, packet, parent)

  -- Leg Price: int64_t
  index, leg_price = euronext_optiq_marketdatagateway_sbe_v6_70.leg_price.dissect(buffer, index, packet, parent)

  -- Leg Ratio: uint32_t
  index, leg_ratio = euronext_optiq_marketdatagateway_sbe_v6_70.leg_ratio.dissect(buffer, index, packet, parent)

  -- Leg Buy Sell: LegBuyorSell_enum
  index, leg_buy_sell = euronext_optiq_marketdatagateway_sbe_v6_70.leg_buy_sell.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Strategy Standing Data Group
euronext_optiq_marketdatagateway_sbe_v6_70.strategy_standing_data_group.dissect = function(buffer, offset, packet, parent, strategy_standing_data_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.strategy_standing_data_group, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.strategy_standing_data_group.fields(buffer, offset, packet, parent, strategy_standing_data_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.strategy_standing_data_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.strategy_standing_data_group.fields(buffer, offset, packet, parent, strategy_standing_data_group_index)
  end
end

-----------------------------------------------------------------------
-- Strategy Standing Data Groups: StrategyStandingDatarep1 Block

euronext_optiq_marketdatagateway_sbe_v6_70.strategy_standing_data_groups = {}

-- Calculate size of: Strategy Standing Data Groups
euronext_optiq_marketdatagateway_sbe_v6_70.strategy_standing_data_groups.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.group_size_encoding.size

  -- Calculate field size from count
  local strategy_standing_data_group_count = buffer(offset + index - 1, 1):uint()
  index = index + strategy_standing_data_group_count * 17

  return index
end

-- Display: Strategy Standing Data Groups
euronext_optiq_marketdatagateway_sbe_v6_70.strategy_standing_data_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Strategy Standing Data Groups
euronext_optiq_marketdatagateway_sbe_v6_70.strategy_standing_data_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = euronext_optiq_marketdatagateway_sbe_v6_70.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Strategy Standing Data Group
  for strategy_standing_data_group_index = 1, num_in_group do
    index, strategy_standing_data_group = euronext_optiq_marketdatagateway_sbe_v6_70.strategy_standing_data_group.dissect(buffer, index, packet, parent, strategy_standing_data_group_index)
  end

  return index
end

-- Dissect: Strategy Standing Data Groups
euronext_optiq_marketdatagateway_sbe_v6_70.strategy_standing_data_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.strategy_standing_data_groups, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.strategy_standing_data_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.strategy_standing_data_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.strategy_standing_data_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Strategy Standing Data Message

euronext_optiq_marketdatagateway_sbe_v6_70.strategy_standing_data_message = {}

-- Calculate size of: Strategy Standing Data Message
euronext_optiq_marketdatagateway_sbe_v6_70.strategy_standing_data_message.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.rebroadcast_indicator.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.emm.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.symbol_index.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.derivatives_instrument_trading_code.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.exchange_code.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.maturity_date.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.strategy_code.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.contract_symbol_index.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.cfi_optional.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.strategy_standing_data_groups.size(buffer, offset + index)

  return index
end

-- Display: Strategy Standing Data Message
euronext_optiq_marketdatagateway_sbe_v6_70.strategy_standing_data_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Strategy Standing Data Message
euronext_optiq_marketdatagateway_sbe_v6_70.strategy_standing_data_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Md Seq Num: uint64_t
  index, md_seq_num = euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num.dissect(buffer, index, packet, parent)

  -- Rebroadcast Indicator: unsigned_char
  index, rebroadcast_indicator = euronext_optiq_marketdatagateway_sbe_v6_70.rebroadcast_indicator.dissect(buffer, index, packet, parent)

  -- Emm: EMM_enum
  index, emm = euronext_optiq_marketdatagateway_sbe_v6_70.emm.dissect(buffer, index, packet, parent)

  -- Symbol Index: uint32_t
  index, symbol_index = euronext_optiq_marketdatagateway_sbe_v6_70.symbol_index.dissect(buffer, index, packet, parent)

  -- Derivatives Instrument Trading Code: char18
  index, derivatives_instrument_trading_code = euronext_optiq_marketdatagateway_sbe_v6_70.derivatives_instrument_trading_code.dissect(buffer, index, packet, parent)

  -- Exchange Code: ExchangeCode_enum
  index, exchange_code = euronext_optiq_marketdatagateway_sbe_v6_70.exchange_code.dissect(buffer, index, packet, parent)

  -- Maturity Date: char8
  index, maturity_date = euronext_optiq_marketdatagateway_sbe_v6_70.maturity_date.dissect(buffer, index, packet, parent)

  -- Strategy Code: StrategyCode_enum
  index, strategy_code = euronext_optiq_marketdatagateway_sbe_v6_70.strategy_code.dissect(buffer, index, packet, parent)

  -- Contract Symbol Index: uint32_t
  index, contract_symbol_index = euronext_optiq_marketdatagateway_sbe_v6_70.contract_symbol_index.dissect(buffer, index, packet, parent)

  -- Cfi Optional: char6
  index, cfi_optional = euronext_optiq_marketdatagateway_sbe_v6_70.cfi_optional.dissect(buffer, index, packet, parent)

  -- Strategy Standing Data Groups: Struct of 2 fields
  index, strategy_standing_data_groups = euronext_optiq_marketdatagateway_sbe_v6_70.strategy_standing_data_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Strategy Standing Data Message
euronext_optiq_marketdatagateway_sbe_v6_70.strategy_standing_data_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.strategy_standing_data_message, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.strategy_standing_data_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.strategy_standing_data_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.strategy_standing_data_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Index Summary Message

euronext_optiq_marketdatagateway_sbe_v6_70.index_summary_message = {}

-- Size: Index Summary Message
euronext_optiq_marketdatagateway_sbe_v6_70.index_summary_message.size =
  euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.rebroadcast_indicator.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.emm.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.event_time.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.symbol_index.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.opening_level.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.opening_time.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.confirmed_reference_level.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.confirmed_reference_time.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.closing_reference_level.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.closing_reference_time.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.prct_varfrom_prev_close.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.high_level.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.high_time.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.low_level.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.low_time.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.liquidation_level.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.liquidation_time.size

-- Display: Index Summary Message
euronext_optiq_marketdatagateway_sbe_v6_70.index_summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Index Summary Message
euronext_optiq_marketdatagateway_sbe_v6_70.index_summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Md Seq Num: uint64_t
  index, md_seq_num = euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num.dissect(buffer, index, packet, parent)

  -- Rebroadcast Indicator: unsigned_char
  index, rebroadcast_indicator = euronext_optiq_marketdatagateway_sbe_v6_70.rebroadcast_indicator.dissect(buffer, index, packet, parent)

  -- Emm: EMM_enum
  index, emm = euronext_optiq_marketdatagateway_sbe_v6_70.emm.dissect(buffer, index, packet, parent)

  -- Event Time: uint64_t
  index, event_time = euronext_optiq_marketdatagateway_sbe_v6_70.event_time.dissect(buffer, index, packet, parent)

  -- Symbol Index: uint32_t
  index, symbol_index = euronext_optiq_marketdatagateway_sbe_v6_70.symbol_index.dissect(buffer, index, packet, parent)

  -- Opening Level: int64_t
  index, opening_level = euronext_optiq_marketdatagateway_sbe_v6_70.opening_level.dissect(buffer, index, packet, parent)

  -- Opening Time: uint64_t
  index, opening_time = euronext_optiq_marketdatagateway_sbe_v6_70.opening_time.dissect(buffer, index, packet, parent)

  -- Confirmed Reference Level: int64_t
  index, confirmed_reference_level = euronext_optiq_marketdatagateway_sbe_v6_70.confirmed_reference_level.dissect(buffer, index, packet, parent)

  -- Confirmed Reference Time: uint64_t
  index, confirmed_reference_time = euronext_optiq_marketdatagateway_sbe_v6_70.confirmed_reference_time.dissect(buffer, index, packet, parent)

  -- Closing Reference Level: int64_t
  index, closing_reference_level = euronext_optiq_marketdatagateway_sbe_v6_70.closing_reference_level.dissect(buffer, index, packet, parent)

  -- Closing Reference Time: uint64_t
  index, closing_reference_time = euronext_optiq_marketdatagateway_sbe_v6_70.closing_reference_time.dissect(buffer, index, packet, parent)

  -- Prct Varfrom Prev Close: int64_t
  index, prct_varfrom_prev_close = euronext_optiq_marketdatagateway_sbe_v6_70.prct_varfrom_prev_close.dissect(buffer, index, packet, parent)

  -- High Level: int64_t
  index, high_level = euronext_optiq_marketdatagateway_sbe_v6_70.high_level.dissect(buffer, index, packet, parent)

  -- High Time: uint64_t
  index, high_time = euronext_optiq_marketdatagateway_sbe_v6_70.high_time.dissect(buffer, index, packet, parent)

  -- Low Level: int64_t
  index, low_level = euronext_optiq_marketdatagateway_sbe_v6_70.low_level.dissect(buffer, index, packet, parent)

  -- Low Time: uint64_t
  index, low_time = euronext_optiq_marketdatagateway_sbe_v6_70.low_time.dissect(buffer, index, packet, parent)

  -- Liquidation Level: int64_t
  index, liquidation_level = euronext_optiq_marketdatagateway_sbe_v6_70.liquidation_level.dissect(buffer, index, packet, parent)

  -- Liquidation Time: uint64_t
  index, liquidation_time = euronext_optiq_marketdatagateway_sbe_v6_70.liquidation_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Index Summary Message
euronext_optiq_marketdatagateway_sbe_v6_70.index_summary_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.index_summary_message, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.index_summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.index_summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.index_summary_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- New Stats Group: NewStats

euronext_optiq_marketdatagateway_sbe_v6_70.new_stats_group = {}

-- Size: New Stats Group
euronext_optiq_marketdatagateway_sbe_v6_70.new_stats_group.size =
  euronext_optiq_marketdatagateway_sbe_v6_70.stats_update_type.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.stats_update_value.size

-- Display: New Stats Group
euronext_optiq_marketdatagateway_sbe_v6_70.new_stats_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Stats Group
euronext_optiq_marketdatagateway_sbe_v6_70.new_stats_group.fields = function(buffer, offset, packet, parent, new_stats_group_index)
  local index = offset

  -- Implicit New Stats Group Index
  if new_stats_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.new_stats_group_index, new_stats_group_index)
    tree.set_generated(iteration)
  end

  -- Stats Update Type: StatsUpdateType_enum
  index, stats_update_type = euronext_optiq_marketdatagateway_sbe_v6_70.stats_update_type.dissect(buffer, index, packet, parent)

  -- Stats Update Value: int64_t
  index, stats_update_value = euronext_optiq_marketdatagateway_sbe_v6_70.stats_update_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: New Stats Group
euronext_optiq_marketdatagateway_sbe_v6_70.new_stats_group.dissect = function(buffer, offset, packet, parent, new_stats_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.new_stats_group, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.new_stats_group.fields(buffer, offset, packet, parent, new_stats_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.new_stats_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.new_stats_group.fields(buffer, offset, packet, parent, new_stats_group_index)
  end
end

-----------------------------------------------------------------------
-- New Stats Groups: NewStats Block

euronext_optiq_marketdatagateway_sbe_v6_70.new_stats_groups = {}

-- Calculate size of: New Stats Groups
euronext_optiq_marketdatagateway_sbe_v6_70.new_stats_groups.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.group_size_encoding.size

  -- Calculate field size from count
  local new_stats_group_count = buffer(offset + index - 1, 1):uint()
  index = index + new_stats_group_count * 9

  return index
end

-- Display: New Stats Groups
euronext_optiq_marketdatagateway_sbe_v6_70.new_stats_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Stats Groups
euronext_optiq_marketdatagateway_sbe_v6_70.new_stats_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = euronext_optiq_marketdatagateway_sbe_v6_70.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: New Stats Group
  for new_stats_group_index = 1, num_in_group do
    index, new_stats_group = euronext_optiq_marketdatagateway_sbe_v6_70.new_stats_group.dissect(buffer, index, packet, parent, new_stats_group_index)
  end

  return index
end

-- Dissect: New Stats Groups
euronext_optiq_marketdatagateway_sbe_v6_70.new_stats_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.new_stats_groups, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.new_stats_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.new_stats_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.new_stats_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Statistics Message

euronext_optiq_marketdatagateway_sbe_v6_70.statistics_message = {}

-- Calculate size of: Statistics Message
euronext_optiq_marketdatagateway_sbe_v6_70.statistics_message.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.rebroadcast_indicator.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.symbol_index.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.new_stats_groups.size(buffer, offset + index)

  return index
end

-- Display: Statistics Message
euronext_optiq_marketdatagateway_sbe_v6_70.statistics_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Statistics Message
euronext_optiq_marketdatagateway_sbe_v6_70.statistics_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Md Seq Num: uint64_t
  index, md_seq_num = euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num.dissect(buffer, index, packet, parent)

  -- Rebroadcast Indicator: unsigned_char
  index, rebroadcast_indicator = euronext_optiq_marketdatagateway_sbe_v6_70.rebroadcast_indicator.dissect(buffer, index, packet, parent)

  -- Symbol Index: uint32_t
  index, symbol_index = euronext_optiq_marketdatagateway_sbe_v6_70.symbol_index.dissect(buffer, index, packet, parent)

  -- New Stats Groups: Struct of 2 fields
  index, new_stats_groups = euronext_optiq_marketdatagateway_sbe_v6_70.new_stats_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Statistics Message
euronext_optiq_marketdatagateway_sbe_v6_70.statistics_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.statistics_message, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.statistics_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.statistics_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.statistics_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Real Time Index Message

euronext_optiq_marketdatagateway_sbe_v6_70.real_time_index_message = {}

-- Size: Real Time Index Message
euronext_optiq_marketdatagateway_sbe_v6_70.real_time_index_message.size =
  euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.rebroadcast_indicator.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.emm.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.event_time.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.symbol_index.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.index_level.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.pctg_of_capitalization.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.prct_varfrom_prev_close.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.num_traded_instruments.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.index_level_type.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.index_price_code.size

-- Display: Real Time Index Message
euronext_optiq_marketdatagateway_sbe_v6_70.real_time_index_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Real Time Index Message
euronext_optiq_marketdatagateway_sbe_v6_70.real_time_index_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Md Seq Num: uint64_t
  index, md_seq_num = euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num.dissect(buffer, index, packet, parent)

  -- Rebroadcast Indicator: unsigned_char
  index, rebroadcast_indicator = euronext_optiq_marketdatagateway_sbe_v6_70.rebroadcast_indicator.dissect(buffer, index, packet, parent)

  -- Emm: EMM_enum
  index, emm = euronext_optiq_marketdatagateway_sbe_v6_70.emm.dissect(buffer, index, packet, parent)

  -- Event Time: uint64_t
  index, event_time = euronext_optiq_marketdatagateway_sbe_v6_70.event_time.dissect(buffer, index, packet, parent)

  -- Symbol Index: uint32_t
  index, symbol_index = euronext_optiq_marketdatagateway_sbe_v6_70.symbol_index.dissect(buffer, index, packet, parent)

  -- Index Level: int64_t
  index, index_level = euronext_optiq_marketdatagateway_sbe_v6_70.index_level.dissect(buffer, index, packet, parent)

  -- Pctg Of Capitalization: uint64_t
  index, pctg_of_capitalization = euronext_optiq_marketdatagateway_sbe_v6_70.pctg_of_capitalization.dissect(buffer, index, packet, parent)

  -- Prct Varfrom Prev Close: int64_t
  index, prct_varfrom_prev_close = euronext_optiq_marketdatagateway_sbe_v6_70.prct_varfrom_prev_close.dissect(buffer, index, packet, parent)

  -- Num Traded Instruments: uint16_t
  index, num_traded_instruments = euronext_optiq_marketdatagateway_sbe_v6_70.num_traded_instruments.dissect(buffer, index, packet, parent)

  -- Index Level Type: IndexLevelType_enum
  index, index_level_type = euronext_optiq_marketdatagateway_sbe_v6_70.index_level_type.dissect(buffer, index, packet, parent)

  -- Index Price Code: IndexPriceCode_enum
  index, index_price_code = euronext_optiq_marketdatagateway_sbe_v6_70.index_price_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Real Time Index Message
euronext_optiq_marketdatagateway_sbe_v6_70.real_time_index_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.real_time_index_message, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.real_time_index_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.real_time_index_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.real_time_index_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Emm Pattern Rep Group: EMMPatternRep

euronext_optiq_marketdatagateway_sbe_v6_70.emm_pattern_rep_group = {}

-- Size: Emm Pattern Rep Group
euronext_optiq_marketdatagateway_sbe_v6_70.emm_pattern_rep_group.size =
  euronext_optiq_marketdatagateway_sbe_v6_70.emm.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.pattern_id.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.tick_size_index_id.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.market_model.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.lot_size_optional.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.inst_unit_exp.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.anonymous.size

-- Display: Emm Pattern Rep Group
euronext_optiq_marketdatagateway_sbe_v6_70.emm_pattern_rep_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Emm Pattern Rep Group
euronext_optiq_marketdatagateway_sbe_v6_70.emm_pattern_rep_group.fields = function(buffer, offset, packet, parent, emm_pattern_rep_group_index)
  local index = offset

  -- Implicit Emm Pattern Rep Group Index
  if emm_pattern_rep_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.emm_pattern_rep_group_index, emm_pattern_rep_group_index)
    tree.set_generated(iteration)
  end

  -- Emm: EMM_enum
  index, emm = euronext_optiq_marketdatagateway_sbe_v6_70.emm.dissect(buffer, index, packet, parent)

  -- Pattern Id: uint16_t
  index, pattern_id = euronext_optiq_marketdatagateway_sbe_v6_70.pattern_id.dissect(buffer, index, packet, parent)

  -- Tick Size Index Id: uint16_t
  index, tick_size_index_id = euronext_optiq_marketdatagateway_sbe_v6_70.tick_size_index_id.dissect(buffer, index, packet, parent)

  -- Market Model: MarketModel_enum
  index, market_model = euronext_optiq_marketdatagateway_sbe_v6_70.market_model.dissect(buffer, index, packet, parent)

  -- Lot Size Optional: uint64_t
  index, lot_size_optional = euronext_optiq_marketdatagateway_sbe_v6_70.lot_size_optional.dissect(buffer, index, packet, parent)

  -- Inst Unit Exp: InstrumentUnitExpression_enum
  index, inst_unit_exp = euronext_optiq_marketdatagateway_sbe_v6_70.inst_unit_exp.dissect(buffer, index, packet, parent)

  -- Anonymous: Anonymous_enum
  index, anonymous = euronext_optiq_marketdatagateway_sbe_v6_70.anonymous.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Emm Pattern Rep Group
euronext_optiq_marketdatagateway_sbe_v6_70.emm_pattern_rep_group.dissect = function(buffer, offset, packet, parent, emm_pattern_rep_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.emm_pattern_rep_group, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.emm_pattern_rep_group.fields(buffer, offset, packet, parent, emm_pattern_rep_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.emm_pattern_rep_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.emm_pattern_rep_group.fields(buffer, offset, packet, parent, emm_pattern_rep_group_index)
  end
end

-----------------------------------------------------------------------
-- Emm Pattern Rep Groups: EMMPatternRep Block

euronext_optiq_marketdatagateway_sbe_v6_70.emm_pattern_rep_groups = {}

-- Calculate size of: Emm Pattern Rep Groups
euronext_optiq_marketdatagateway_sbe_v6_70.emm_pattern_rep_groups.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.group_size_encoding.size

  -- Calculate field size from count
  local emm_pattern_rep_group_count = buffer(offset + index - 1, 1):uint()
  index = index + emm_pattern_rep_group_count * 16

  return index
end

-- Display: Emm Pattern Rep Groups
euronext_optiq_marketdatagateway_sbe_v6_70.emm_pattern_rep_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Emm Pattern Rep Groups
euronext_optiq_marketdatagateway_sbe_v6_70.emm_pattern_rep_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = euronext_optiq_marketdatagateway_sbe_v6_70.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Emm Pattern Rep Group
  for emm_pattern_rep_group_index = 1, num_in_group do
    index, emm_pattern_rep_group = euronext_optiq_marketdatagateway_sbe_v6_70.emm_pattern_rep_group.dissect(buffer, index, packet, parent, emm_pattern_rep_group_index)
  end

  return index
end

-- Dissect: Emm Pattern Rep Groups
euronext_optiq_marketdatagateway_sbe_v6_70.emm_pattern_rep_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.emm_pattern_rep_groups, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.emm_pattern_rep_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.emm_pattern_rep_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.emm_pattern_rep_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Standing Data Message

euronext_optiq_marketdatagateway_sbe_v6_70.standing_data_message = {}

-- Calculate size of: Standing Data Message
euronext_optiq_marketdatagateway_sbe_v6_70.standing_data_message.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.rebroadcast_indicator.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.symbol_index.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.optiq_segment.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.partition_id.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.full_instrument_name.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.instrument_name.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.instrument_trading_code.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.instrument_group_code.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.isin_code.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.price_decimals.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.quantity_decimals.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.amount_decimals.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.ratio_decimals.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.cfi.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.instrument_event_date.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.strike_price.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.dark_eligibility.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.dark_lis_threshold.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.dark_min_quantity.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.date_of_last_trade.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.depositary_list.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.main_depositary.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.first_settlement_date.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.guarantee_indicator.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.icb.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.issuing_country.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.last_adjusted_closing_price.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.lot_size_optional.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.maturity_date_optional.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.maximum_decimals_in_quantity.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.mic.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.mic_list.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.country_of_exchange_optional.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.mnemonic.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.underlying_mic.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.underlying_isin_code.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.trading_currency_optional.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.currency_coefficient.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.trading_currency_indicator.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.strike_currency_indicator.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.number_instrument_circulating.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.par_value.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.quantity_notation.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.inst_unit_exp.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.settlement_delay.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.strike_currency.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.tax_code.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.type_of_corporate_event.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.type_of_market_admission.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.repo_indicator.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.issue_price.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.nominal_currency.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.issue_price_decimals.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.strike_price_decimals.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.liquid_instrument_indicator.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.market_of_reference_mic.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.icb_code.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.threshold_lis_post_trade_60mn.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.threshold_lis_post_trade_120mn.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.threshold_lis_post_trade_eod.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.long_mnemonic.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.max_order_amount_call.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.max_order_amount_continuous.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.max_order_quantity_call.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.max_order_quantity_continuous.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.pool_factor.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.emm_pattern_rep_groups.size(buffer, offset + index)

  return index
end

-- Display: Standing Data Message
euronext_optiq_marketdatagateway_sbe_v6_70.standing_data_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Standing Data Message
euronext_optiq_marketdatagateway_sbe_v6_70.standing_data_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Md Seq Num: uint64_t
  index, md_seq_num = euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num.dissect(buffer, index, packet, parent)

  -- Rebroadcast Indicator: unsigned_char
  index, rebroadcast_indicator = euronext_optiq_marketdatagateway_sbe_v6_70.rebroadcast_indicator.dissect(buffer, index, packet, parent)

  -- Symbol Index: uint32_t
  index, symbol_index = euronext_optiq_marketdatagateway_sbe_v6_70.symbol_index.dissect(buffer, index, packet, parent)

  -- Optiq Segment: OptiqSegment_enum
  index, optiq_segment = euronext_optiq_marketdatagateway_sbe_v6_70.optiq_segment.dissect(buffer, index, packet, parent)

  -- Partition Id: uint16_t
  index, partition_id = euronext_optiq_marketdatagateway_sbe_v6_70.partition_id.dissect(buffer, index, packet, parent)

  -- Full Instrument Name: char102
  index, full_instrument_name = euronext_optiq_marketdatagateway_sbe_v6_70.full_instrument_name.dissect(buffer, index, packet, parent)

  -- Instrument Name: char18
  index, instrument_name = euronext_optiq_marketdatagateway_sbe_v6_70.instrument_name.dissect(buffer, index, packet, parent)

  -- Instrument Trading Code: char15
  index, instrument_trading_code = euronext_optiq_marketdatagateway_sbe_v6_70.instrument_trading_code.dissect(buffer, index, packet, parent)

  -- Instrument Group Code: char2
  index, instrument_group_code = euronext_optiq_marketdatagateway_sbe_v6_70.instrument_group_code.dissect(buffer, index, packet, parent)

  -- Isin Code: char12
  index, isin_code = euronext_optiq_marketdatagateway_sbe_v6_70.isin_code.dissect(buffer, index, packet, parent)

  -- Price Decimals: unsigned_char
  index, price_decimals = euronext_optiq_marketdatagateway_sbe_v6_70.price_decimals.dissect(buffer, index, packet, parent)

  -- Quantity Decimals: unsigned_char
  index, quantity_decimals = euronext_optiq_marketdatagateway_sbe_v6_70.quantity_decimals.dissect(buffer, index, packet, parent)

  -- Amount Decimals: unsigned_char
  index, amount_decimals = euronext_optiq_marketdatagateway_sbe_v6_70.amount_decimals.dissect(buffer, index, packet, parent)

  -- Ratio Decimals: unsigned_char
  index, ratio_decimals = euronext_optiq_marketdatagateway_sbe_v6_70.ratio_decimals.dissect(buffer, index, packet, parent)

  -- Cfi: char6
  index, cfi = euronext_optiq_marketdatagateway_sbe_v6_70.cfi.dissect(buffer, index, packet, parent)

  -- Instrument Event Date: uint16_t
  index, instrument_event_date = euronext_optiq_marketdatagateway_sbe_v6_70.instrument_event_date.dissect(buffer, index, packet, parent)

  -- Strike Price: int64_t
  index, strike_price = euronext_optiq_marketdatagateway_sbe_v6_70.strike_price.dissect(buffer, index, packet, parent)

  -- Dark Eligibility: unsigned_char
  index, dark_eligibility = euronext_optiq_marketdatagateway_sbe_v6_70.dark_eligibility.dissect(buffer, index, packet, parent)

  -- Dark Lis Threshold: uint64_t
  index, dark_lis_threshold = euronext_optiq_marketdatagateway_sbe_v6_70.dark_lis_threshold.dissect(buffer, index, packet, parent)

  -- Dark Min Quantity: uint32_t
  index, dark_min_quantity = euronext_optiq_marketdatagateway_sbe_v6_70.dark_min_quantity.dissect(buffer, index, packet, parent)

  -- Date Of Last Trade: uint16_t
  index, date_of_last_trade = euronext_optiq_marketdatagateway_sbe_v6_70.date_of_last_trade.dissect(buffer, index, packet, parent)

  -- Depositary List: char20
  index, depositary_list = euronext_optiq_marketdatagateway_sbe_v6_70.depositary_list.dissect(buffer, index, packet, parent)

  -- Main Depositary: char5
  index, main_depositary = euronext_optiq_marketdatagateway_sbe_v6_70.main_depositary.dissect(buffer, index, packet, parent)

  -- First Settlement Date: uint16_t
  index, first_settlement_date = euronext_optiq_marketdatagateway_sbe_v6_70.first_settlement_date.dissect(buffer, index, packet, parent)

  -- Guarantee Indicator: GuaranteeIndicator_enum
  index, guarantee_indicator = euronext_optiq_marketdatagateway_sbe_v6_70.guarantee_indicator.dissect(buffer, index, packet, parent)

  -- Icb: char16
  index, icb = euronext_optiq_marketdatagateway_sbe_v6_70.icb.dissect(buffer, index, packet, parent)

  -- Issuing Country: char3
  index, issuing_country = euronext_optiq_marketdatagateway_sbe_v6_70.issuing_country.dissect(buffer, index, packet, parent)

  -- Last Adjusted Closing Price: int64_t
  index, last_adjusted_closing_price = euronext_optiq_marketdatagateway_sbe_v6_70.last_adjusted_closing_price.dissect(buffer, index, packet, parent)

  -- Lot Size Optional: uint64_t
  index, lot_size_optional = euronext_optiq_marketdatagateway_sbe_v6_70.lot_size_optional.dissect(buffer, index, packet, parent)

  -- Maturity Date Optional: char8
  index, maturity_date_optional = euronext_optiq_marketdatagateway_sbe_v6_70.maturity_date_optional.dissect(buffer, index, packet, parent)

  -- Maximum Decimals In Quantity: unsigned_char
  index, maximum_decimals_in_quantity = euronext_optiq_marketdatagateway_sbe_v6_70.maximum_decimals_in_quantity.dissect(buffer, index, packet, parent)

  -- Mic: char4
  index, mic = euronext_optiq_marketdatagateway_sbe_v6_70.mic.dissect(buffer, index, packet, parent)

  -- Mic List: char20
  index, mic_list = euronext_optiq_marketdatagateway_sbe_v6_70.mic_list.dissect(buffer, index, packet, parent)

  -- Country Of Exchange Optional: char3
  index, country_of_exchange_optional = euronext_optiq_marketdatagateway_sbe_v6_70.country_of_exchange_optional.dissect(buffer, index, packet, parent)

  -- Mnemonic: char5
  index, mnemonic = euronext_optiq_marketdatagateway_sbe_v6_70.mnemonic.dissect(buffer, index, packet, parent)

  -- Underlying Mic: char4
  index, underlying_mic = euronext_optiq_marketdatagateway_sbe_v6_70.underlying_mic.dissect(buffer, index, packet, parent)

  -- Underlying Isin Code: char12
  index, underlying_isin_code = euronext_optiq_marketdatagateway_sbe_v6_70.underlying_isin_code.dissect(buffer, index, packet, parent)

  -- Trading Currency Optional: char3
  index, trading_currency_optional = euronext_optiq_marketdatagateway_sbe_v6_70.trading_currency_optional.dissect(buffer, index, packet, parent)

  -- Currency Coefficient: uint32_t
  index, currency_coefficient = euronext_optiq_marketdatagateway_sbe_v6_70.currency_coefficient.dissect(buffer, index, packet, parent)

  -- Trading Currency Indicator: TradingCurrencyIndicator_enum
  index, trading_currency_indicator = euronext_optiq_marketdatagateway_sbe_v6_70.trading_currency_indicator.dissect(buffer, index, packet, parent)

  -- Strike Currency Indicator: StrikeCurrencyIndicator_enum
  index, strike_currency_indicator = euronext_optiq_marketdatagateway_sbe_v6_70.strike_currency_indicator.dissect(buffer, index, packet, parent)

  -- Number Instrument Circulating: uint64_t
  index, number_instrument_circulating = euronext_optiq_marketdatagateway_sbe_v6_70.number_instrument_circulating.dissect(buffer, index, packet, parent)

  -- Par Value: uint64_t
  index, par_value = euronext_optiq_marketdatagateway_sbe_v6_70.par_value.dissect(buffer, index, packet, parent)

  -- Quantity Notation: char3
  index, quantity_notation = euronext_optiq_marketdatagateway_sbe_v6_70.quantity_notation.dissect(buffer, index, packet, parent)

  -- Inst Unit Exp: InstrumentUnitExpression_enum
  index, inst_unit_exp = euronext_optiq_marketdatagateway_sbe_v6_70.inst_unit_exp.dissect(buffer, index, packet, parent)

  -- Settlement Delay: char2
  index, settlement_delay = euronext_optiq_marketdatagateway_sbe_v6_70.settlement_delay.dissect(buffer, index, packet, parent)

  -- Strike Currency: char3
  index, strike_currency = euronext_optiq_marketdatagateway_sbe_v6_70.strike_currency.dissect(buffer, index, packet, parent)

  -- Tax Code: TaxCode_enum
  index, tax_code = euronext_optiq_marketdatagateway_sbe_v6_70.tax_code.dissect(buffer, index, packet, parent)

  -- Type Of Corporate Event: char2
  index, type_of_corporate_event = euronext_optiq_marketdatagateway_sbe_v6_70.type_of_corporate_event.dissect(buffer, index, packet, parent)

  -- Type Of Market Admission: TypeOfMarketAdmission_enum
  index, type_of_market_admission = euronext_optiq_marketdatagateway_sbe_v6_70.type_of_market_admission.dissect(buffer, index, packet, parent)

  -- Repo Indicator: RepoIndicator_enum
  index, repo_indicator = euronext_optiq_marketdatagateway_sbe_v6_70.repo_indicator.dissect(buffer, index, packet, parent)

  -- Issue Price: int64_t
  index, issue_price = euronext_optiq_marketdatagateway_sbe_v6_70.issue_price.dissect(buffer, index, packet, parent)

  -- Nominal Currency: char3
  index, nominal_currency = euronext_optiq_marketdatagateway_sbe_v6_70.nominal_currency.dissect(buffer, index, packet, parent)

  -- Issue Price Decimals: unsigned_char
  index, issue_price_decimals = euronext_optiq_marketdatagateway_sbe_v6_70.issue_price_decimals.dissect(buffer, index, packet, parent)

  -- Strike Price Decimals: unsigned_char
  index, strike_price_decimals = euronext_optiq_marketdatagateway_sbe_v6_70.strike_price_decimals.dissect(buffer, index, packet, parent)

  -- Liquid Instrument Indicator: unsigned_char
  index, liquid_instrument_indicator = euronext_optiq_marketdatagateway_sbe_v6_70.liquid_instrument_indicator.dissect(buffer, index, packet, parent)

  -- Market Of Reference Mic: char4
  index, market_of_reference_mic = euronext_optiq_marketdatagateway_sbe_v6_70.market_of_reference_mic.dissect(buffer, index, packet, parent)

  -- Icb Code: char8
  index, icb_code = euronext_optiq_marketdatagateway_sbe_v6_70.icb_code.dissect(buffer, index, packet, parent)

  -- Threshold Lis Post Trade 60mn: uint64_t
  index, threshold_lis_post_trade_60mn = euronext_optiq_marketdatagateway_sbe_v6_70.threshold_lis_post_trade_60mn.dissect(buffer, index, packet, parent)

  -- Threshold Lis Post Trade 120mn: uint64_t
  index, threshold_lis_post_trade_120mn = euronext_optiq_marketdatagateway_sbe_v6_70.threshold_lis_post_trade_120mn.dissect(buffer, index, packet, parent)

  -- Threshold Lis Post Trade Eod: uint64_t
  index, threshold_lis_post_trade_eod = euronext_optiq_marketdatagateway_sbe_v6_70.threshold_lis_post_trade_eod.dissect(buffer, index, packet, parent)

  -- Long Mnemonic: char6
  index, long_mnemonic = euronext_optiq_marketdatagateway_sbe_v6_70.long_mnemonic.dissect(buffer, index, packet, parent)

  -- Max Order Amount Call: uint64_t
  index, max_order_amount_call = euronext_optiq_marketdatagateway_sbe_v6_70.max_order_amount_call.dissect(buffer, index, packet, parent)

  -- Max Order Amount Continuous: uint64_t
  index, max_order_amount_continuous = euronext_optiq_marketdatagateway_sbe_v6_70.max_order_amount_continuous.dissect(buffer, index, packet, parent)

  -- Max Order Quantity Call: uint64_t
  index, max_order_quantity_call = euronext_optiq_marketdatagateway_sbe_v6_70.max_order_quantity_call.dissect(buffer, index, packet, parent)

  -- Max Order Quantity Continuous: uint64_t
  index, max_order_quantity_continuous = euronext_optiq_marketdatagateway_sbe_v6_70.max_order_quantity_continuous.dissect(buffer, index, packet, parent)

  -- Pool Factor: uint32_t
  index, pool_factor = euronext_optiq_marketdatagateway_sbe_v6_70.pool_factor.dissect(buffer, index, packet, parent)

  -- Emm Pattern Rep Groups: Struct of 2 fields
  index, emm_pattern_rep_groups = euronext_optiq_marketdatagateway_sbe_v6_70.emm_pattern_rep_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Standing Data Message
euronext_optiq_marketdatagateway_sbe_v6_70.standing_data_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.standing_data_message, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.standing_data_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.standing_data_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.standing_data_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Phase Qualifier: PhaseQualifier_set bit set

euronext_optiq_marketdatagateway_sbe_v6_70.phase_qualifier = {}

-- Size: Phase Qualifier
euronext_optiq_marketdatagateway_sbe_v6_70.phase_qualifier.size = 2

-- Parse: Phase Qualifier
euronext_optiq_marketdatagateway_sbe_v6_70.phase_qualifier.parse = TvbRange.le_uint

-- Display: Phase Qualifier
euronext_optiq_marketdatagateway_sbe_v6_70.phase_qualifier.display = function(range, value, packet, parent)
  local flags = {}

  -- Is No Qualifier flag set?
  if bit.band(value, 0x0001) ~= 0 then
    flags[#flags + 1] = "No Qualifier"
  end
  -- Is Call Bbo Only flag set?
  if bit.band(value, 0x0002) ~= 0 then
    flags[#flags + 1] = "Call Bbo Only"
  end
  -- Is Trading At Last flag set?
  if bit.band(value, 0x0004) ~= 0 then
    flags[#flags + 1] = "Trading At Last"
  end
  -- Is Random Uncrossing flag set?
  if bit.band(value, 0x0008) ~= 0 then
    flags[#flags + 1] = "Random Uncrossing"
  end
  -- Is Suspended flag set?
  if bit.band(value, 0x0010) ~= 0 then
    flags[#flags + 1] = "Suspended"
  end
  -- Is Wholesale Allowed flag set?
  if bit.band(value, 0x0020) ~= 0 then
    flags[#flags + 1] = "Wholesale Allowed"
  end
  -- Is Stressed Market Conditions flag set?
  if bit.band(value, 0x0040) ~= 0 then
    flags[#flags + 1] = "Stressed Market Conditions"
  end
  -- Is Exceptional Market Conditions flag set?
  if bit.band(value, 0x0080) ~= 0 then
    flags[#flags + 1] = "Exceptional Market Conditions"
  end
  -- Is Quoting Period flag set?
  if bit.band(value, 0x0200) ~= 0 then
    flags[#flags + 1] = "Quoting Period"
  end
  -- Is Execution Prevention Across All Firms flag set?
  if bit.band(value, 0x0400) ~= 0 then
    flags[#flags + 1] = "Execution Prevention Across All Firms"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Phase Qualifier
euronext_optiq_marketdatagateway_sbe_v6_70.phase_qualifier.bits = function(range, value, packet, parent)

  -- No Qualifier: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.no_qualifier, range, value)

  -- Call Bbo Only: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.call_bbo_only, range, value)

  -- Trading At Last: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.trading_at_last, range, value)

  -- Random Uncrossing: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.random_uncrossing, range, value)

  -- Suspended: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.suspended, range, value)

  -- Wholesale Allowed: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.wholesale_allowed, range, value)

  -- Stressed Market Conditions: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.stressed_market_conditions, range, value)

  -- Exceptional Market Conditions: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.exceptional_market_conditions, range, value)

  -- Unused Bit 9: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.unused_bit_9, range, value)

  -- Quoting Period: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.quoting_period, range, value)

  -- Execution Prevention Across All Firms: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.execution_prevention_across_all_firms, range, value)

  -- Reserved 12 To 16: 5 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.reserved_12_to_16, range, value)
end

-- Dissect: Phase Qualifier
euronext_optiq_marketdatagateway_sbe_v6_70.phase_qualifier.dissect = function(buffer, offset, packet, parent)
  local size = euronext_optiq_marketdatagateway_sbe_v6_70.phase_qualifier.size
  local range = buffer(offset, size)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.phase_qualifier.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.phase_qualifier.display(range, value, packet, parent)
  local element = tree.add_le(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.phase_qualifier, range, display)

  if show.structs then
    euronext_optiq_marketdatagateway_sbe_v6_70.phase_qualifier.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Timetables Group: Timetables

euronext_optiq_marketdatagateway_sbe_v6_70.timetables_group = {}

-- Size: Timetables Group
euronext_optiq_marketdatagateway_sbe_v6_70.timetables_group.size =
  euronext_optiq_marketdatagateway_sbe_v6_70.phase_time.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.phase_id.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.phase_qualifier.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.trading_period.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.order_entry_qualifier.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.session.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.scheduled_event.size

-- Display: Timetables Group
euronext_optiq_marketdatagateway_sbe_v6_70.timetables_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Timetables Group
euronext_optiq_marketdatagateway_sbe_v6_70.timetables_group.fields = function(buffer, offset, packet, parent, timetables_group_index)
  local index = offset

  -- Implicit Timetables Group Index
  if timetables_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.timetables_group_index, timetables_group_index)
    tree.set_generated(iteration)
  end

  -- Phase Time: uint64_t
  index, phase_time = euronext_optiq_marketdatagateway_sbe_v6_70.phase_time.dissect(buffer, index, packet, parent)

  -- Phase Id: PhaseId_enum
  index, phase_id = euronext_optiq_marketdatagateway_sbe_v6_70.phase_id.dissect(buffer, index, packet, parent)

  -- Phase Qualifier: Struct of 12 fields
  index, phase_qualifier = euronext_optiq_marketdatagateway_sbe_v6_70.phase_qualifier.dissect(buffer, index, packet, parent)

  -- Trading Period: TradingPeriod_enum
  index, trading_period = euronext_optiq_marketdatagateway_sbe_v6_70.trading_period.dissect(buffer, index, packet, parent)

  -- Order Entry Qualifier: OrderEntryQualifier_enum
  index, order_entry_qualifier = euronext_optiq_marketdatagateway_sbe_v6_70.order_entry_qualifier.dissect(buffer, index, packet, parent)

  -- Session: Session_enum
  index, session = euronext_optiq_marketdatagateway_sbe_v6_70.session.dissect(buffer, index, packet, parent)

  -- Scheduled Event: ScheduledEvent_enum
  index, scheduled_event = euronext_optiq_marketdatagateway_sbe_v6_70.scheduled_event.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Timetables Group
euronext_optiq_marketdatagateway_sbe_v6_70.timetables_group.dissect = function(buffer, offset, packet, parent, timetables_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.timetables_group, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.timetables_group.fields(buffer, offset, packet, parent, timetables_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.timetables_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.timetables_group.fields(buffer, offset, packet, parent, timetables_group_index)
  end
end

-----------------------------------------------------------------------
-- Timetables Groups: Timetables Block

euronext_optiq_marketdatagateway_sbe_v6_70.timetables_groups = {}

-- Calculate size of: Timetables Groups
euronext_optiq_marketdatagateway_sbe_v6_70.timetables_groups.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.group_size_encoding.size

  -- Calculate field size from count
  local timetables_group_count = buffer(offset + index - 1, 1):uint()
  index = index + timetables_group_count * 15

  return index
end

-- Display: Timetables Groups
euronext_optiq_marketdatagateway_sbe_v6_70.timetables_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Timetables Groups
euronext_optiq_marketdatagateway_sbe_v6_70.timetables_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = euronext_optiq_marketdatagateway_sbe_v6_70.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Timetables Group
  for timetables_group_index = 1, num_in_group do
    index, timetables_group = euronext_optiq_marketdatagateway_sbe_v6_70.timetables_group.dissect(buffer, index, packet, parent, timetables_group_index)
  end

  return index
end

-- Dissect: Timetables Groups
euronext_optiq_marketdatagateway_sbe_v6_70.timetables_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.timetables_groups, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.timetables_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.timetables_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.timetables_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Timetable Message

euronext_optiq_marketdatagateway_sbe_v6_70.timetable_message = {}

-- Calculate size of: Timetable Message
euronext_optiq_marketdatagateway_sbe_v6_70.timetable_message.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.rebroadcast_indicator.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.emm_optional.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.pattern_id.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.symbol_index_optional.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.timetables_groups.size(buffer, offset + index)

  return index
end

-- Display: Timetable Message
euronext_optiq_marketdatagateway_sbe_v6_70.timetable_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Timetable Message
euronext_optiq_marketdatagateway_sbe_v6_70.timetable_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Md Seq Num: uint64_t
  index, md_seq_num = euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num.dissect(buffer, index, packet, parent)

  -- Rebroadcast Indicator: unsigned_char
  index, rebroadcast_indicator = euronext_optiq_marketdatagateway_sbe_v6_70.rebroadcast_indicator.dissect(buffer, index, packet, parent)

  -- Emm Optional: EMM_enum
  index, emm_optional = euronext_optiq_marketdatagateway_sbe_v6_70.emm_optional.dissect(buffer, index, packet, parent)

  -- Pattern Id: uint16_t
  index, pattern_id = euronext_optiq_marketdatagateway_sbe_v6_70.pattern_id.dissect(buffer, index, packet, parent)

  -- Symbol Index Optional: uint32_t
  index, symbol_index_optional = euronext_optiq_marketdatagateway_sbe_v6_70.symbol_index_optional.dissect(buffer, index, packet, parent)

  -- Timetables Groups: Struct of 2 fields
  index, timetables_groups = euronext_optiq_marketdatagateway_sbe_v6_70.timetables_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Timetable Message
euronext_optiq_marketdatagateway_sbe_v6_70.timetable_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.timetable_message, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.timetable_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.timetable_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.timetable_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Market States Group: MarketStates

euronext_optiq_marketdatagateway_sbe_v6_70.market_states_group = {}

-- Size: Market States Group
euronext_optiq_marketdatagateway_sbe_v6_70.market_states_group.size =
  euronext_optiq_marketdatagateway_sbe_v6_70.change_type.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.symbol_index.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.event_time.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.book_state.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.status_reason.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.phase_qualifier.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.trading_period_optional.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.trading_side.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.price_limits.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.quote_spread_multiplier.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.order_entry_qualifier.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.session.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.scheduled_event.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.scheduled_event_time.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.instrument_state.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.trading_phase.size

-- Display: Market States Group
euronext_optiq_marketdatagateway_sbe_v6_70.market_states_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market States Group
euronext_optiq_marketdatagateway_sbe_v6_70.market_states_group.fields = function(buffer, offset, packet, parent, market_states_group_index)
  local index = offset

  -- Implicit Market States Group Index
  if market_states_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.market_states_group_index, market_states_group_index)
    tree.set_generated(iteration)
  end

  -- Change Type: MarketDataChangeType_enum
  index, change_type = euronext_optiq_marketdatagateway_sbe_v6_70.change_type.dissect(buffer, index, packet, parent)

  -- Symbol Index: uint32_t
  index, symbol_index = euronext_optiq_marketdatagateway_sbe_v6_70.symbol_index.dissect(buffer, index, packet, parent)

  -- Event Time: uint64_t
  index, event_time = euronext_optiq_marketdatagateway_sbe_v6_70.event_time.dissect(buffer, index, packet, parent)

  -- Book State: BookState_enum
  index, book_state = euronext_optiq_marketdatagateway_sbe_v6_70.book_state.dissect(buffer, index, packet, parent)

  -- Status Reason: StatusReason_enum
  index, status_reason = euronext_optiq_marketdatagateway_sbe_v6_70.status_reason.dissect(buffer, index, packet, parent)

  -- Phase Qualifier: Struct of 12 fields
  index, phase_qualifier = euronext_optiq_marketdatagateway_sbe_v6_70.phase_qualifier.dissect(buffer, index, packet, parent)

  -- Trading Period Optional: TradingPeriod_enum
  index, trading_period_optional = euronext_optiq_marketdatagateway_sbe_v6_70.trading_period_optional.dissect(buffer, index, packet, parent)

  -- Trading Side: TradingSide_enum
  index, trading_side = euronext_optiq_marketdatagateway_sbe_v6_70.trading_side.dissect(buffer, index, packet, parent)

  -- Price Limits: PriceLimits_enum
  index, price_limits = euronext_optiq_marketdatagateway_sbe_v6_70.price_limits.dissect(buffer, index, packet, parent)

  -- Quote Spread Multiplier: QuoteSpreadMultiplier_enum
  index, quote_spread_multiplier = euronext_optiq_marketdatagateway_sbe_v6_70.quote_spread_multiplier.dissect(buffer, index, packet, parent)

  -- Order Entry Qualifier: OrderEntryQualifier_enum
  index, order_entry_qualifier = euronext_optiq_marketdatagateway_sbe_v6_70.order_entry_qualifier.dissect(buffer, index, packet, parent)

  -- Session: Session_enum
  index, session = euronext_optiq_marketdatagateway_sbe_v6_70.session.dissect(buffer, index, packet, parent)

  -- Scheduled Event: ScheduledEvent_enum
  index, scheduled_event = euronext_optiq_marketdatagateway_sbe_v6_70.scheduled_event.dissect(buffer, index, packet, parent)

  -- Scheduled Event Time: uint64_t
  index, scheduled_event_time = euronext_optiq_marketdatagateway_sbe_v6_70.scheduled_event_time.dissect(buffer, index, packet, parent)

  -- Instrument State: InstrumentState_enum
  index, instrument_state = euronext_optiq_marketdatagateway_sbe_v6_70.instrument_state.dissect(buffer, index, packet, parent)

  -- Trading Phase: TradingPhase_enum
  index, trading_phase = euronext_optiq_marketdatagateway_sbe_v6_70.trading_phase.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market States Group
euronext_optiq_marketdatagateway_sbe_v6_70.market_states_group.dissect = function(buffer, offset, packet, parent, market_states_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.market_states_group, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.market_states_group.fields(buffer, offset, packet, parent, market_states_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.market_states_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.market_states_group.fields(buffer, offset, packet, parent, market_states_group_index)
  end
end

-----------------------------------------------------------------------
-- Market States Groups: MarketStates Block

euronext_optiq_marketdatagateway_sbe_v6_70.market_states_groups = {}

-- Calculate size of: Market States Groups
euronext_optiq_marketdatagateway_sbe_v6_70.market_states_groups.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.group_size_encoding.size

  -- Calculate field size from count
  local market_states_group_count = buffer(offset + index - 1, 1):uint()
  index = index + market_states_group_count * 34

  return index
end

-- Display: Market States Groups
euronext_optiq_marketdatagateway_sbe_v6_70.market_states_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market States Groups
euronext_optiq_marketdatagateway_sbe_v6_70.market_states_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = euronext_optiq_marketdatagateway_sbe_v6_70.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Market States Group
  for market_states_group_index = 1, num_in_group do
    index, market_states_group = euronext_optiq_marketdatagateway_sbe_v6_70.market_states_group.dissect(buffer, index, packet, parent, market_states_group_index)
  end

  return index
end

-- Dissect: Market States Groups
euronext_optiq_marketdatagateway_sbe_v6_70.market_states_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.market_states_groups, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.market_states_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.market_states_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.market_states_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Market Status Change Message

euronext_optiq_marketdatagateway_sbe_v6_70.market_status_change_message = {}

-- Calculate size of: Market Status Change Message
euronext_optiq_marketdatagateway_sbe_v6_70.market_status_change_message.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.rebroadcast_indicator.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.emm.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.market_states_groups.size(buffer, offset + index)

  return index
end

-- Display: Market Status Change Message
euronext_optiq_marketdatagateway_sbe_v6_70.market_status_change_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Status Change Message
euronext_optiq_marketdatagateway_sbe_v6_70.market_status_change_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Md Seq Num: uint64_t
  index, md_seq_num = euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num.dissect(buffer, index, packet, parent)

  -- Rebroadcast Indicator: unsigned_char
  index, rebroadcast_indicator = euronext_optiq_marketdatagateway_sbe_v6_70.rebroadcast_indicator.dissect(buffer, index, packet, parent)

  -- Emm: EMM_enum
  index, emm = euronext_optiq_marketdatagateway_sbe_v6_70.emm.dissect(buffer, index, packet, parent)

  -- Market States Groups: Struct of 2 fields
  index, market_states_groups = euronext_optiq_marketdatagateway_sbe_v6_70.market_states_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Status Change Message
euronext_optiq_marketdatagateway_sbe_v6_70.market_status_change_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.market_status_change_message, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.market_status_change_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.market_status_change_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.market_status_change_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Not Used Groups: NotUsedGroup1 Block

euronext_optiq_marketdatagateway_sbe_v6_70.not_used_groups = {}

-- Calculate size of: Not Used Groups
euronext_optiq_marketdatagateway_sbe_v6_70.not_used_groups.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.group_size_encoding.size

  -- Parse runtime size of: Not Used Group
  index = index + buffer(offset + index - 2, 1):uint()

  return index
end

-- Display: Not Used Groups
euronext_optiq_marketdatagateway_sbe_v6_70.not_used_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Not Used Groups
euronext_optiq_marketdatagateway_sbe_v6_70.not_used_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = euronext_optiq_marketdatagateway_sbe_v6_70.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Not Used Group
  for not_used_group_index = 1, num_in_group do

    -- Dependency element: Block Length Short
    local block_length_short = buffer(index - 2, 1):uint()

    -- Runtime Size Of: Not Used Group
    index, not_used_group = euronext_optiq_marketdatagateway_sbe_v6_70.not_used_group.dissect(buffer, index, packet, parent, block_length_short, not_used_group_index)
  end

  return index
end

-- Dissect: Not Used Groups
euronext_optiq_marketdatagateway_sbe_v6_70.not_used_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.not_used_groups, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.not_used_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.not_used_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.not_used_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trade Qualifier: TradeQualifier_set bit set

euronext_optiq_marketdatagateway_sbe_v6_70.trade_qualifier = {}

-- Size: Trade Qualifier
euronext_optiq_marketdatagateway_sbe_v6_70.trade_qualifier.size = 1

-- Parse: Trade Qualifier
euronext_optiq_marketdatagateway_sbe_v6_70.trade_qualifier.parse = TvbRange.le_uint

-- Display: Trade Qualifier
euronext_optiq_marketdatagateway_sbe_v6_70.trade_qualifier.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Uncrossing Trade flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Uncrossing Trade"
  end
  -- Is First Trade Price flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "First Trade Price"
  end
  -- Is Passive Order flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Passive Order"
  end
  -- Is Aggressive Order flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Aggressive Order"
  end
  -- Is Trade Creation By Market Operations flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Trade Creation By Market Operations"
  end
  -- Is Nav Trade Expressed In Bps flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Nav Trade Expressed In Bps"
  end
  -- Is Nav Trade Expressed In Price Currency flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Nav Trade Expressed In Price Currency"
  end
  -- Is Deferred Publication flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Deferred Publication"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Trade Qualifier
euronext_optiq_marketdatagateway_sbe_v6_70.trade_qualifier.bits = function(range, value, packet, parent)

  -- Uncrossing Trade: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.uncrossing_trade, range, value)

  -- First Trade Price: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.first_trade_price, range, value)

  -- Passive Order: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.passive_order, range, value)

  -- Aggressive Order: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.aggressive_order, range, value)

  -- Trade Creation By Market Operations: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.trade_creation_by_market_operations, range, value)

  -- Nav Trade Expressed In Bps: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.nav_trade_expressed_in_bps, range, value)

  -- Nav Trade Expressed In Price Currency: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.nav_trade_expressed_in_price_currency, range, value)

  -- Deferred Publication: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.deferred_publication, range, value)
end

-- Dissect: Trade Qualifier
euronext_optiq_marketdatagateway_sbe_v6_70.trade_qualifier.dissect = function(buffer, offset, packet, parent)
  local size = euronext_optiq_marketdatagateway_sbe_v6_70.trade_qualifier.size
  local range = buffer(offset, size)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.trade_qualifier.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.trade_qualifier.display(range, value, packet, parent)
  local element = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.trade_qualifier, range, display)

  if show.structs then
    euronext_optiq_marketdatagateway_sbe_v6_70.trade_qualifier.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Full Trade Information Message

euronext_optiq_marketdatagateway_sbe_v6_70.full_trade_information_message = {}

-- Calculate size of: Full Trade Information Message
euronext_optiq_marketdatagateway_sbe_v6_70.full_trade_information_message.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.rebroadcast_indicator.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.emm.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.event_time.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.symbol_index_optional.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.trading_date_time.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.publication_date_time.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.trade_type.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.mifid_instrument_id_type_optional.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.mifid_instrument_id_optional.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.mifid_execution_id.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.mifid_price_optional.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.mifid_quantity.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.mifid_price_notation.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.mifid_currency.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.mifid_qty_in_msrmt_unit_notation.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.mifid_quantity_measurement_unit.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.mifid_notional_amount.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.notional_currency.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.mifid_clearing_flag.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.mmt_market_mechanism.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.mmt_trading_mode.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.mmt_transaction_category.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.mmt_negotiation_indicator.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.mmt_agency_cross_trade_indicator.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.mmt_modification_indicator_optional.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.mmt_benchmark_indicator.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.mmt_special_dividend_indicator.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.mmt_off_book_automated_indicator.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.mmt_contributionto_price.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.mmt_algorithmic_indicator.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.mmt_publication_mode.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.mmt_post_trade_deferral.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.mmt_duplicative_indicator.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.trade_qualifier.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.transaction_type.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.effective_date_indicator.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.block_trade_code.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.trade_reference.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.original_report_timestamp.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.transparency_indicator.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.currency_coefficient.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.price_multiplier.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.price_multiplier_decimals.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.venue.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.start_time_vwap.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.end_time_vwap.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.mifid_emission_allowance_type.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.market_of_reference_mic.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.evaluated_price.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.message_price_notation.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.settlement_date.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.repo_settlement_date.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.trade_unique_identifier.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.missing_price.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.mmt_pre_trade_transparency_waiver_relatedto_sizeand_scale.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.mmt_portfolio_transaction_indicator.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.mmt_contingent_transaction_indicator.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.mmt_publication_mode_illiquid.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.mmt_publication_mode_size_specific.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.venueof_publication.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.post_trade_deferral_flags.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.not_used_groups.size(buffer, offset + index)

  return index
end

-- Display: Full Trade Information Message
euronext_optiq_marketdatagateway_sbe_v6_70.full_trade_information_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Full Trade Information Message
euronext_optiq_marketdatagateway_sbe_v6_70.full_trade_information_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Md Seq Num: uint64_t
  index, md_seq_num = euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num.dissect(buffer, index, packet, parent)

  -- Rebroadcast Indicator: unsigned_char
  index, rebroadcast_indicator = euronext_optiq_marketdatagateway_sbe_v6_70.rebroadcast_indicator.dissect(buffer, index, packet, parent)

  -- Emm: EMM_enum
  index, emm = euronext_optiq_marketdatagateway_sbe_v6_70.emm.dissect(buffer, index, packet, parent)

  -- Event Time: uint64_t
  index, event_time = euronext_optiq_marketdatagateway_sbe_v6_70.event_time.dissect(buffer, index, packet, parent)

  -- Symbol Index Optional: uint32_t
  index, symbol_index_optional = euronext_optiq_marketdatagateway_sbe_v6_70.symbol_index_optional.dissect(buffer, index, packet, parent)

  -- Trading Date Time: char27
  index, trading_date_time = euronext_optiq_marketdatagateway_sbe_v6_70.trading_date_time.dissect(buffer, index, packet, parent)

  -- Publication Date Time: char27
  index, publication_date_time = euronext_optiq_marketdatagateway_sbe_v6_70.publication_date_time.dissect(buffer, index, packet, parent)

  -- Trade Type: TradeType_enum
  index, trade_type = euronext_optiq_marketdatagateway_sbe_v6_70.trade_type.dissect(buffer, index, packet, parent)

  -- Mifid Instrument Id Type Optional: char4
  index, mifid_instrument_id_type_optional = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_instrument_id_type_optional.dissect(buffer, index, packet, parent)

  -- Mifid Instrument Id Optional: char12
  index, mifid_instrument_id_optional = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_instrument_id_optional.dissect(buffer, index, packet, parent)

  -- Mifid Execution Id: char52
  index, mifid_execution_id = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_execution_id.dissect(buffer, index, packet, parent)

  -- Mifid Price Optional: char20
  index, mifid_price_optional = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_price_optional.dissect(buffer, index, packet, parent)

  -- Mifid Quantity: char20
  index, mifid_quantity = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_quantity.dissect(buffer, index, packet, parent)

  -- Mifid Price Notation: char4
  index, mifid_price_notation = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_price_notation.dissect(buffer, index, packet, parent)

  -- Mifid Currency: char3
  index, mifid_currency = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_currency.dissect(buffer, index, packet, parent)

  -- Mifid Qty In Msrmt Unit Notation: char25
  index, mifid_qty_in_msrmt_unit_notation = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_qty_in_msrmt_unit_notation.dissect(buffer, index, packet, parent)

  -- Mifid Quantity Measurement Unit: char20
  index, mifid_quantity_measurement_unit = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_quantity_measurement_unit.dissect(buffer, index, packet, parent)

  -- Mifid Notional Amount: char20
  index, mifid_notional_amount = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_notional_amount.dissect(buffer, index, packet, parent)

  -- Notional Currency: char3
  index, notional_currency = euronext_optiq_marketdatagateway_sbe_v6_70.notional_currency.dissect(buffer, index, packet, parent)

  -- Mifid Clearing Flag: char5
  index, mifid_clearing_flag = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_clearing_flag.dissect(buffer, index, packet, parent)

  -- Mmt Market Mechanism: MMTMarketMechanism_enum
  index, mmt_market_mechanism = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_market_mechanism.dissect(buffer, index, packet, parent)

  -- Mmt Trading Mode: MMTTradingMode_enum
  index, mmt_trading_mode = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_trading_mode.dissect(buffer, index, packet, parent)

  -- Mmt Transaction Category: char4
  index, mmt_transaction_category = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_transaction_category.dissect(buffer, index, packet, parent)

  -- Mmt Negotiation Indicator: char4
  index, mmt_negotiation_indicator = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_negotiation_indicator.dissect(buffer, index, packet, parent)

  -- Mmt Agency Cross Trade Indicator: char4
  index, mmt_agency_cross_trade_indicator = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_agency_cross_trade_indicator.dissect(buffer, index, packet, parent)

  -- Mmt Modification Indicator Optional: char4
  index, mmt_modification_indicator_optional = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_modification_indicator_optional.dissect(buffer, index, packet, parent)

  -- Mmt Benchmark Indicator: char4
  index, mmt_benchmark_indicator = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_benchmark_indicator.dissect(buffer, index, packet, parent)

  -- Mmt Special Dividend Indicator: char4
  index, mmt_special_dividend_indicator = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_special_dividend_indicator.dissect(buffer, index, packet, parent)

  -- Mmt Off Book Automated Indicator: MMTOffBookAutomatedIndicator_enum
  index, mmt_off_book_automated_indicator = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_off_book_automated_indicator.dissect(buffer, index, packet, parent)

  -- Mmt Contributionto Price: char4
  index, mmt_contributionto_price = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_contributionto_price.dissect(buffer, index, packet, parent)

  -- Mmt Algorithmic Indicator: char4
  index, mmt_algorithmic_indicator = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_algorithmic_indicator.dissect(buffer, index, packet, parent)

  -- Mmt Publication Mode: char4
  index, mmt_publication_mode = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_publication_mode.dissect(buffer, index, packet, parent)

  -- Mmt Post Trade Deferral: char4
  index, mmt_post_trade_deferral = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_post_trade_deferral.dissect(buffer, index, packet, parent)

  -- Mmt Duplicative Indicator: char4
  index, mmt_duplicative_indicator = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_duplicative_indicator.dissect(buffer, index, packet, parent)

  -- Trade Qualifier: Struct of 8 fields
  index, trade_qualifier = euronext_optiq_marketdatagateway_sbe_v6_70.trade_qualifier.dissect(buffer, index, packet, parent)

  -- Transaction Type: TransactionType_enum
  index, transaction_type = euronext_optiq_marketdatagateway_sbe_v6_70.transaction_type.dissect(buffer, index, packet, parent)

  -- Effective Date Indicator: EffectiveDateIndicator_enum
  index, effective_date_indicator = euronext_optiq_marketdatagateway_sbe_v6_70.effective_date_indicator.dissect(buffer, index, packet, parent)

  -- Block Trade Code: BlockTradeCode_enum
  index, block_trade_code = euronext_optiq_marketdatagateway_sbe_v6_70.block_trade_code.dissect(buffer, index, packet, parent)

  -- Trade Reference: char30
  index, trade_reference = euronext_optiq_marketdatagateway_sbe_v6_70.trade_reference.dissect(buffer, index, packet, parent)

  -- Original Report Timestamp: uint64_t
  index, original_report_timestamp = euronext_optiq_marketdatagateway_sbe_v6_70.original_report_timestamp.dissect(buffer, index, packet, parent)

  -- Transparency Indicator: TransparencyIndicator_enum
  index, transparency_indicator = euronext_optiq_marketdatagateway_sbe_v6_70.transparency_indicator.dissect(buffer, index, packet, parent)

  -- Currency Coefficient: uint32_t
  index, currency_coefficient = euronext_optiq_marketdatagateway_sbe_v6_70.currency_coefficient.dissect(buffer, index, packet, parent)

  -- Price Multiplier: uint32_t
  index, price_multiplier = euronext_optiq_marketdatagateway_sbe_v6_70.price_multiplier.dissect(buffer, index, packet, parent)

  -- Price Multiplier Decimals: unsigned_char
  index, price_multiplier_decimals = euronext_optiq_marketdatagateway_sbe_v6_70.price_multiplier_decimals.dissect(buffer, index, packet, parent)

  -- Venue: char11
  index, venue = euronext_optiq_marketdatagateway_sbe_v6_70.venue.dissect(buffer, index, packet, parent)

  -- Start Time Vwap: uint32_t
  index, start_time_vwap = euronext_optiq_marketdatagateway_sbe_v6_70.start_time_vwap.dissect(buffer, index, packet, parent)

  -- End Time Vwap: uint32_t
  index, end_time_vwap = euronext_optiq_marketdatagateway_sbe_v6_70.end_time_vwap.dissect(buffer, index, packet, parent)

  -- Mifid Emission Allowance Type: char4
  index, mifid_emission_allowance_type = euronext_optiq_marketdatagateway_sbe_v6_70.mifid_emission_allowance_type.dissect(buffer, index, packet, parent)

  -- Market Of Reference Mic: char4
  index, market_of_reference_mic = euronext_optiq_marketdatagateway_sbe_v6_70.market_of_reference_mic.dissect(buffer, index, packet, parent)

  -- Evaluated Price: int64_t
  index, evaluated_price = euronext_optiq_marketdatagateway_sbe_v6_70.evaluated_price.dissect(buffer, index, packet, parent)

  -- Message Price Notation: MessagePriceNotation_enum
  index, message_price_notation = euronext_optiq_marketdatagateway_sbe_v6_70.message_price_notation.dissect(buffer, index, packet, parent)

  -- Settlement Date: uint16_t
  index, settlement_date = euronext_optiq_marketdatagateway_sbe_v6_70.settlement_date.dissect(buffer, index, packet, parent)

  -- Repo Settlement Date: uint16_t
  index, repo_settlement_date = euronext_optiq_marketdatagateway_sbe_v6_70.repo_settlement_date.dissect(buffer, index, packet, parent)

  -- Trade Unique Identifier: char16
  index, trade_unique_identifier = euronext_optiq_marketdatagateway_sbe_v6_70.trade_unique_identifier.dissect(buffer, index, packet, parent)

  -- Missing Price: char4
  index, missing_price = euronext_optiq_marketdatagateway_sbe_v6_70.missing_price.dissect(buffer, index, packet, parent)

  -- Mmt Pre Trade Transparency Waiver Relatedto Sizeand Scale: char4
  index, mmt_pre_trade_transparency_waiver_relatedto_sizeand_scale = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_pre_trade_transparency_waiver_relatedto_sizeand_scale.dissect(buffer, index, packet, parent)

  -- Mmt Portfolio Transaction Indicator: char4
  index, mmt_portfolio_transaction_indicator = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_portfolio_transaction_indicator.dissect(buffer, index, packet, parent)

  -- Mmt Contingent Transaction Indicator: char4
  index, mmt_contingent_transaction_indicator = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_contingent_transaction_indicator.dissect(buffer, index, packet, parent)

  -- Mmt Publication Mode Illiquid: char4
  index, mmt_publication_mode_illiquid = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_publication_mode_illiquid.dissect(buffer, index, packet, parent)

  -- Mmt Publication Mode Size Specific: char4
  index, mmt_publication_mode_size_specific = euronext_optiq_marketdatagateway_sbe_v6_70.mmt_publication_mode_size_specific.dissect(buffer, index, packet, parent)

  -- Venueof Publication: char4
  index, venueof_publication = euronext_optiq_marketdatagateway_sbe_v6_70.venueof_publication.dissect(buffer, index, packet, parent)

  -- Post Trade Deferral Flags: char4
  index, post_trade_deferral_flags = euronext_optiq_marketdatagateway_sbe_v6_70.post_trade_deferral_flags.dissect(buffer, index, packet, parent)

  -- Not Used Groups: Struct of 2 fields
  index, not_used_groups = euronext_optiq_marketdatagateway_sbe_v6_70.not_used_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Full Trade Information Message
euronext_optiq_marketdatagateway_sbe_v6_70.full_trade_information_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.full_trade_information_message, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.full_trade_information_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.full_trade_information_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.full_trade_information_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Price Updates Group: Prices

euronext_optiq_marketdatagateway_sbe_v6_70.price_updates_group = {}

-- Size: Price Updates Group
euronext_optiq_marketdatagateway_sbe_v6_70.price_updates_group.size =
  euronext_optiq_marketdatagateway_sbe_v6_70.price_type.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.symbol_index.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.price.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.quantity_optional.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.imbalance_qty.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.imbalance_qty_side.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.price_qualifier.size

-- Display: Price Updates Group
euronext_optiq_marketdatagateway_sbe_v6_70.price_updates_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Price Updates Group
euronext_optiq_marketdatagateway_sbe_v6_70.price_updates_group.fields = function(buffer, offset, packet, parent, price_updates_group_index)
  local index = offset

  -- Implicit Price Updates Group Index
  if price_updates_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.price_updates_group_index, price_updates_group_index)
    tree.set_generated(iteration)
  end

  -- Price Type: MarketDataPriceType_enum
  index, price_type = euronext_optiq_marketdatagateway_sbe_v6_70.price_type.dissect(buffer, index, packet, parent)

  -- Symbol Index: uint32_t
  index, symbol_index = euronext_optiq_marketdatagateway_sbe_v6_70.symbol_index.dissect(buffer, index, packet, parent)

  -- Price: int64_t
  index, price = euronext_optiq_marketdatagateway_sbe_v6_70.price.dissect(buffer, index, packet, parent)

  -- Quantity Optional: uint64_t
  index, quantity_optional = euronext_optiq_marketdatagateway_sbe_v6_70.quantity_optional.dissect(buffer, index, packet, parent)

  -- Imbalance Qty: uint64_t
  index, imbalance_qty = euronext_optiq_marketdatagateway_sbe_v6_70.imbalance_qty.dissect(buffer, index, packet, parent)

  -- Imbalance Qty Side: ImbalanceQuantitySide_enum
  index, imbalance_qty_side = euronext_optiq_marketdatagateway_sbe_v6_70.imbalance_qty_side.dissect(buffer, index, packet, parent)

  -- Price Qualifier: PriceQualifier_enum
  index, price_qualifier = euronext_optiq_marketdatagateway_sbe_v6_70.price_qualifier.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Price Updates Group
euronext_optiq_marketdatagateway_sbe_v6_70.price_updates_group.dissect = function(buffer, offset, packet, parent, price_updates_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.price_updates_group, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.price_updates_group.fields(buffer, offset, packet, parent, price_updates_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.price_updates_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.price_updates_group.fields(buffer, offset, packet, parent, price_updates_group_index)
  end
end

-----------------------------------------------------------------------
-- Price Updates Groups: Prices Block

euronext_optiq_marketdatagateway_sbe_v6_70.price_updates_groups = {}

-- Calculate size of: Price Updates Groups
euronext_optiq_marketdatagateway_sbe_v6_70.price_updates_groups.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.group_size_encoding.size

  -- Calculate field size from count
  local price_updates_group_count = buffer(offset + index - 1, 1):uint()
  index = index + price_updates_group_count * 31

  return index
end

-- Display: Price Updates Groups
euronext_optiq_marketdatagateway_sbe_v6_70.price_updates_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Price Updates Groups
euronext_optiq_marketdatagateway_sbe_v6_70.price_updates_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = euronext_optiq_marketdatagateway_sbe_v6_70.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Price Updates Group
  for price_updates_group_index = 1, num_in_group do
    index, price_updates_group = euronext_optiq_marketdatagateway_sbe_v6_70.price_updates_group.dissect(buffer, index, packet, parent, price_updates_group_index)
  end

  return index
end

-- Dissect: Price Updates Groups
euronext_optiq_marketdatagateway_sbe_v6_70.price_updates_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.price_updates_groups, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.price_updates_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.price_updates_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.price_updates_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Price Update Message

euronext_optiq_marketdatagateway_sbe_v6_70.price_update_message = {}

-- Calculate size of: Price Update Message
euronext_optiq_marketdatagateway_sbe_v6_70.price_update_message.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.rebroadcast_indicator.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.emm.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.event_time.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.price_updates_groups.size(buffer, offset + index)

  return index
end

-- Display: Price Update Message
euronext_optiq_marketdatagateway_sbe_v6_70.price_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Price Update Message
euronext_optiq_marketdatagateway_sbe_v6_70.price_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Md Seq Num: uint64_t
  index, md_seq_num = euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num.dissect(buffer, index, packet, parent)

  -- Rebroadcast Indicator: unsigned_char
  index, rebroadcast_indicator = euronext_optiq_marketdatagateway_sbe_v6_70.rebroadcast_indicator.dissect(buffer, index, packet, parent)

  -- Emm: EMM_enum
  index, emm = euronext_optiq_marketdatagateway_sbe_v6_70.emm.dissect(buffer, index, packet, parent)

  -- Event Time: uint64_t
  index, event_time = euronext_optiq_marketdatagateway_sbe_v6_70.event_time.dissect(buffer, index, packet, parent)

  -- Price Updates Groups: Struct of 2 fields
  index, price_updates_groups = euronext_optiq_marketdatagateway_sbe_v6_70.price_updates_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Price Update Message
euronext_optiq_marketdatagateway_sbe_v6_70.price_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.price_update_message, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.price_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.price_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.price_update_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Updates Group: Orders

euronext_optiq_marketdatagateway_sbe_v6_70.order_updates_group = {}

-- Size: Order Updates Group
euronext_optiq_marketdatagateway_sbe_v6_70.order_updates_group.size =
  euronext_optiq_marketdatagateway_sbe_v6_70.symbol_index.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.action_type.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.order_priority.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.previous_priority.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.order_type.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.order_px.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.order_side.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.order_quantity.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.peg_offset.size

-- Display: Order Updates Group
euronext_optiq_marketdatagateway_sbe_v6_70.order_updates_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Updates Group
euronext_optiq_marketdatagateway_sbe_v6_70.order_updates_group.fields = function(buffer, offset, packet, parent, order_updates_group_index)
  local index = offset

  -- Implicit Order Updates Group Index
  if order_updates_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.order_updates_group_index, order_updates_group_index)
    tree.set_generated(iteration)
  end

  -- Symbol Index: uint32_t
  index, symbol_index = euronext_optiq_marketdatagateway_sbe_v6_70.symbol_index.dissect(buffer, index, packet, parent)

  -- Action Type: MarketDataActionType_enum
  index, action_type = euronext_optiq_marketdatagateway_sbe_v6_70.action_type.dissect(buffer, index, packet, parent)

  -- Order Priority: uint64_t
  index, order_priority = euronext_optiq_marketdatagateway_sbe_v6_70.order_priority.dissect(buffer, index, packet, parent)

  -- Previous Priority: uint64_t
  index, previous_priority = euronext_optiq_marketdatagateway_sbe_v6_70.previous_priority.dissect(buffer, index, packet, parent)

  -- Order Type: OrderType_enum
  index, order_type = euronext_optiq_marketdatagateway_sbe_v6_70.order_type.dissect(buffer, index, packet, parent)

  -- Order Px: int64_t
  index, order_px = euronext_optiq_marketdatagateway_sbe_v6_70.order_px.dissect(buffer, index, packet, parent)

  -- Order Side: OrderSide_enum
  index, order_side = euronext_optiq_marketdatagateway_sbe_v6_70.order_side.dissect(buffer, index, packet, parent)

  -- Order Quantity: uint64_t
  index, order_quantity = euronext_optiq_marketdatagateway_sbe_v6_70.order_quantity.dissect(buffer, index, packet, parent)

  -- Peg Offset: int8_t
  index, peg_offset = euronext_optiq_marketdatagateway_sbe_v6_70.peg_offset.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Updates Group
euronext_optiq_marketdatagateway_sbe_v6_70.order_updates_group.dissect = function(buffer, offset, packet, parent, order_updates_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.order_updates_group, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.order_updates_group.fields(buffer, offset, packet, parent, order_updates_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.order_updates_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.order_updates_group.fields(buffer, offset, packet, parent, order_updates_group_index)
  end
end

-----------------------------------------------------------------------
-- Order Updates Groups: Orders Block

euronext_optiq_marketdatagateway_sbe_v6_70.order_updates_groups = {}

-- Calculate size of: Order Updates Groups
euronext_optiq_marketdatagateway_sbe_v6_70.order_updates_groups.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.group_size_encoding.size

  -- Calculate field size from count
  local order_updates_group_count = buffer(offset + index - 1, 1):uint()
  index = index + order_updates_group_count * 40

  return index
end

-- Display: Order Updates Groups
euronext_optiq_marketdatagateway_sbe_v6_70.order_updates_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Updates Groups
euronext_optiq_marketdatagateway_sbe_v6_70.order_updates_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = euronext_optiq_marketdatagateway_sbe_v6_70.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Order Updates Group
  for order_updates_group_index = 1, num_in_group do
    index, order_updates_group = euronext_optiq_marketdatagateway_sbe_v6_70.order_updates_group.dissect(buffer, index, packet, parent, order_updates_group_index)
  end

  return index
end

-- Dissect: Order Updates Groups
euronext_optiq_marketdatagateway_sbe_v6_70.order_updates_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.order_updates_groups, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.order_updates_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.order_updates_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.order_updates_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Update Message

euronext_optiq_marketdatagateway_sbe_v6_70.order_update_message = {}

-- Calculate size of: Order Update Message
euronext_optiq_marketdatagateway_sbe_v6_70.order_update_message.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.rebroadcast_indicator.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.emm.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.event_time.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.order_updates_groups.size(buffer, offset + index)

  return index
end

-- Display: Order Update Message
euronext_optiq_marketdatagateway_sbe_v6_70.order_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Update Message
euronext_optiq_marketdatagateway_sbe_v6_70.order_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Md Seq Num: uint64_t
  index, md_seq_num = euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num.dissect(buffer, index, packet, parent)

  -- Rebroadcast Indicator: unsigned_char
  index, rebroadcast_indicator = euronext_optiq_marketdatagateway_sbe_v6_70.rebroadcast_indicator.dissect(buffer, index, packet, parent)

  -- Emm: EMM_enum
  index, emm = euronext_optiq_marketdatagateway_sbe_v6_70.emm.dissect(buffer, index, packet, parent)

  -- Event Time: uint64_t
  index, event_time = euronext_optiq_marketdatagateway_sbe_v6_70.event_time.dissect(buffer, index, packet, parent)

  -- Order Updates Groups: Struct of 2 fields
  index, order_updates_groups = euronext_optiq_marketdatagateway_sbe_v6_70.order_updates_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Update Message
euronext_optiq_marketdatagateway_sbe_v6_70.order_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.order_update_message, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.order_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.order_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.order_update_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Market Updates Group: Updates

euronext_optiq_marketdatagateway_sbe_v6_70.market_updates_group = {}

-- Size: Market Updates Group
euronext_optiq_marketdatagateway_sbe_v6_70.market_updates_group.size =
  euronext_optiq_marketdatagateway_sbe_v6_70.update_type.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.symbol_index.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.number_of_orders.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.price.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.quantity_optional.size

-- Display: Market Updates Group
euronext_optiq_marketdatagateway_sbe_v6_70.market_updates_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Updates Group
euronext_optiq_marketdatagateway_sbe_v6_70.market_updates_group.fields = function(buffer, offset, packet, parent, market_updates_group_index)
  local index = offset

  -- Implicit Market Updates Group Index
  if market_updates_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.market_updates_group_index, market_updates_group_index)
    tree.set_generated(iteration)
  end

  -- Update Type: MarketDataUpdateType_enum
  index, update_type = euronext_optiq_marketdatagateway_sbe_v6_70.update_type.dissect(buffer, index, packet, parent)

  -- Symbol Index: uint32_t
  index, symbol_index = euronext_optiq_marketdatagateway_sbe_v6_70.symbol_index.dissect(buffer, index, packet, parent)

  -- Number Of Orders: uint16_t
  index, number_of_orders = euronext_optiq_marketdatagateway_sbe_v6_70.number_of_orders.dissect(buffer, index, packet, parent)

  -- Price: int64_t
  index, price = euronext_optiq_marketdatagateway_sbe_v6_70.price.dissect(buffer, index, packet, parent)

  -- Quantity Optional: uint64_t
  index, quantity_optional = euronext_optiq_marketdatagateway_sbe_v6_70.quantity_optional.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Updates Group
euronext_optiq_marketdatagateway_sbe_v6_70.market_updates_group.dissect = function(buffer, offset, packet, parent, market_updates_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.market_updates_group, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.market_updates_group.fields(buffer, offset, packet, parent, market_updates_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.market_updates_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.market_updates_group.fields(buffer, offset, packet, parent, market_updates_group_index)
  end
end

-----------------------------------------------------------------------
-- Market Updates Groups: Updates Block

euronext_optiq_marketdatagateway_sbe_v6_70.market_updates_groups = {}

-- Calculate size of: Market Updates Groups
euronext_optiq_marketdatagateway_sbe_v6_70.market_updates_groups.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.group_size_encoding.size

  -- Calculate field size from count
  local market_updates_group_count = buffer(offset + index - 1, 1):uint()
  index = index + market_updates_group_count * 23

  return index
end

-- Display: Market Updates Groups
euronext_optiq_marketdatagateway_sbe_v6_70.market_updates_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Updates Groups
euronext_optiq_marketdatagateway_sbe_v6_70.market_updates_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = euronext_optiq_marketdatagateway_sbe_v6_70.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Market Updates Group
  for market_updates_group_index = 1, num_in_group do
    index, market_updates_group = euronext_optiq_marketdatagateway_sbe_v6_70.market_updates_group.dissect(buffer, index, packet, parent, market_updates_group_index)
  end

  return index
end

-- Dissect: Market Updates Groups
euronext_optiq_marketdatagateway_sbe_v6_70.market_updates_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.market_updates_groups, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.market_updates_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.market_updates_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.market_updates_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Market Update Message

euronext_optiq_marketdatagateway_sbe_v6_70.market_update_message = {}

-- Calculate size of: Market Update Message
euronext_optiq_marketdatagateway_sbe_v6_70.market_update_message.size = function(buffer, offset)
  local index = 0

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.rebroadcast_indicator.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.emm.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.event_time.size

  index = index + euronext_optiq_marketdatagateway_sbe_v6_70.market_updates_groups.size(buffer, offset + index)

  return index
end

-- Display: Market Update Message
euronext_optiq_marketdatagateway_sbe_v6_70.market_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Update Message
euronext_optiq_marketdatagateway_sbe_v6_70.market_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Md Seq Num: uint64_t
  index, md_seq_num = euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num.dissect(buffer, index, packet, parent)

  -- Rebroadcast Indicator: unsigned_char
  index, rebroadcast_indicator = euronext_optiq_marketdatagateway_sbe_v6_70.rebroadcast_indicator.dissect(buffer, index, packet, parent)

  -- Emm: EMM_enum
  index, emm = euronext_optiq_marketdatagateway_sbe_v6_70.emm.dissect(buffer, index, packet, parent)

  -- Event Time: uint64_t
  index, event_time = euronext_optiq_marketdatagateway_sbe_v6_70.event_time.dissect(buffer, index, packet, parent)

  -- Market Updates Groups: Struct of 2 fields
  index, market_updates_groups = euronext_optiq_marketdatagateway_sbe_v6_70.market_updates_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Update Message
euronext_optiq_marketdatagateway_sbe_v6_70.market_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.market_update_message, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.market_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.market_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.market_update_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Technical Notification Message

euronext_optiq_marketdatagateway_sbe_v6_70.technical_notification_message = {}

-- Size: Technical Notification Message
euronext_optiq_marketdatagateway_sbe_v6_70.technical_notification_message.size =
  euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num_optional.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.technical_notification_type.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.rebroadcast_indicator.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.retransmission_start_time.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.retransmission_end_time.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.symbol_index_optional.size

-- Display: Technical Notification Message
euronext_optiq_marketdatagateway_sbe_v6_70.technical_notification_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Technical Notification Message
euronext_optiq_marketdatagateway_sbe_v6_70.technical_notification_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Md Seq Num Optional: uint64_t
  index, md_seq_num_optional = euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num_optional.dissect(buffer, index, packet, parent)

  -- Technical Notification Type: TechnicalNotificationType_enum
  index, technical_notification_type = euronext_optiq_marketdatagateway_sbe_v6_70.technical_notification_type.dissect(buffer, index, packet, parent)

  -- Rebroadcast Indicator: unsigned_char
  index, rebroadcast_indicator = euronext_optiq_marketdatagateway_sbe_v6_70.rebroadcast_indicator.dissect(buffer, index, packet, parent)

  -- Retransmission Start Time: uint64_t
  index, retransmission_start_time = euronext_optiq_marketdatagateway_sbe_v6_70.retransmission_start_time.dissect(buffer, index, packet, parent)

  -- Retransmission End Time: uint64_t
  index, retransmission_end_time = euronext_optiq_marketdatagateway_sbe_v6_70.retransmission_end_time.dissect(buffer, index, packet, parent)

  -- Symbol Index Optional: uint32_t
  index, symbol_index_optional = euronext_optiq_marketdatagateway_sbe_v6_70.symbol_index_optional.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Technical Notification Message
euronext_optiq_marketdatagateway_sbe_v6_70.technical_notification_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.technical_notification_message, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.technical_notification_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.technical_notification_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.technical_notification_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Health Status Message

euronext_optiq_marketdatagateway_sbe_v6_70.health_status_message = {}

-- Size: Health Status Message
euronext_optiq_marketdatagateway_sbe_v6_70.health_status_message.size =
  euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.event_time.size

-- Display: Health Status Message
euronext_optiq_marketdatagateway_sbe_v6_70.health_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Health Status Message
euronext_optiq_marketdatagateway_sbe_v6_70.health_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Md Seq Num: uint64_t
  index, md_seq_num = euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num.dissect(buffer, index, packet, parent)

  -- Event Time: uint64_t
  index, event_time = euronext_optiq_marketdatagateway_sbe_v6_70.event_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Health Status Message
euronext_optiq_marketdatagateway_sbe_v6_70.health_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.health_status_message, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.health_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.health_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.health_status_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- End Of Day Message

euronext_optiq_marketdatagateway_sbe_v6_70.end_of_day_message = {}

-- Size: End Of Day Message
euronext_optiq_marketdatagateway_sbe_v6_70.end_of_day_message.size =
  euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.session_trading_day.size

-- Display: End Of Day Message
euronext_optiq_marketdatagateway_sbe_v6_70.end_of_day_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Day Message
euronext_optiq_marketdatagateway_sbe_v6_70.end_of_day_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Md Seq Num: uint64_t
  index, md_seq_num = euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num.dissect(buffer, index, packet, parent)

  -- Session Trading Day: uint16_t
  index, session_trading_day = euronext_optiq_marketdatagateway_sbe_v6_70.session_trading_day.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Day Message
euronext_optiq_marketdatagateway_sbe_v6_70.end_of_day_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.end_of_day_message, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.end_of_day_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.end_of_day_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.end_of_day_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Start Of Day Message

euronext_optiq_marketdatagateway_sbe_v6_70.start_of_day_message = {}

-- Size: Start Of Day Message
euronext_optiq_marketdatagateway_sbe_v6_70.start_of_day_message.size =
  euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.session_trading_day.size

-- Display: Start Of Day Message
euronext_optiq_marketdatagateway_sbe_v6_70.start_of_day_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Start Of Day Message
euronext_optiq_marketdatagateway_sbe_v6_70.start_of_day_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Md Seq Num: uint64_t
  index, md_seq_num = euronext_optiq_marketdatagateway_sbe_v6_70.md_seq_num.dissect(buffer, index, packet, parent)

  -- Session Trading Day: uint16_t
  index, session_trading_day = euronext_optiq_marketdatagateway_sbe_v6_70.session_trading_day.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Start Of Day Message
euronext_optiq_marketdatagateway_sbe_v6_70.start_of_day_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.start_of_day_message, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.start_of_day_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.start_of_day_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.start_of_day_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Payload: Branch

euronext_optiq_marketdatagateway_sbe_v6_70.payload = {}

-- Dispatch: Payload
euronext_optiq_marketdatagateway_sbe_v6_70.payload.dispatch = {
  [1101] = euronext_optiq_marketdatagateway_sbe_v6_70.start_of_day_message.dissect,
  [1102] = euronext_optiq_marketdatagateway_sbe_v6_70.end_of_day_message.dissect,
  [1103] = euronext_optiq_marketdatagateway_sbe_v6_70.health_status_message.dissect,
  [1106] = euronext_optiq_marketdatagateway_sbe_v6_70.technical_notification_message.dissect,
  [1001] = euronext_optiq_marketdatagateway_sbe_v6_70.market_update_message.dissect,
  [1002] = euronext_optiq_marketdatagateway_sbe_v6_70.order_update_message.dissect,
  [1003] = euronext_optiq_marketdatagateway_sbe_v6_70.price_update_message.dissect,
  [1004] = euronext_optiq_marketdatagateway_sbe_v6_70.full_trade_information_message.dissect,
  [1005] = euronext_optiq_marketdatagateway_sbe_v6_70.market_status_change_message.dissect,
  [1006] = euronext_optiq_marketdatagateway_sbe_v6_70.timetable_message.dissect,
  [1007] = euronext_optiq_marketdatagateway_sbe_v6_70.standing_data_message.dissect,
  [1008] = euronext_optiq_marketdatagateway_sbe_v6_70.real_time_index_message.dissect,
  [1009] = euronext_optiq_marketdatagateway_sbe_v6_70.statistics_message.dissect,
  [1011] = euronext_optiq_marketdatagateway_sbe_v6_70.index_summary_message.dissect,
  [1012] = euronext_optiq_marketdatagateway_sbe_v6_70.strategy_standing_data_message.dissect,
  [1013] = euronext_optiq_marketdatagateway_sbe_v6_70.contract_standing_data_message.dissect,
  [1014] = euronext_optiq_marketdatagateway_sbe_v6_70.outright_standing_data_message.dissect,
  [1015] = euronext_optiq_marketdatagateway_sbe_v6_70.long_order_update_message.dissect,
  [1016] = euronext_optiq_marketdatagateway_sbe_v6_70.lis_package_structure_message.dissect,
  [1026] = euronext_optiq_marketdatagateway_sbe_v6_70.apa_quotes_message.dissect,
  [1027] = euronext_optiq_marketdatagateway_sbe_v6_70.apa_standing_data_message.dissect,
  [1028] = euronext_optiq_marketdatagateway_sbe_v6_70.apa_full_trade_information_message.dissect,
  [1201] = euronext_optiq_marketdatagateway_sbe_v6_70.bf_instrument_reference_message.dissect,
  [1202] = euronext_optiq_marketdatagateway_sbe_v6_70.bf_trade_message.dissect,
  [1203] = euronext_optiq_marketdatagateway_sbe_v6_70.bfnav_message.dissect,
  [1204] = euronext_optiq_marketdatagateway_sbe_v6_70.bf_instrument_suspension_message.dissect,
  [2101] = euronext_optiq_marketdatagateway_sbe_v6_70.start_of_snapshot_message.dissect,
  [2102] = euronext_optiq_marketdatagateway_sbe_v6_70.end_of_snapshot_message.dissect,
}

-- Dissect: Payload
euronext_optiq_marketdatagateway_sbe_v6_70.payload.dissect = function(buffer, offset, packet, parent, template_id)
  local dissect = euronext_optiq_marketdatagateway_sbe_v6_70.payload.dispatch[template_id]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Message Header: Optiq Sbe message header — message identifiers and length of message root

euronext_optiq_marketdatagateway_sbe_v6_70.message_header = {}

-- Size: Message Header
euronext_optiq_marketdatagateway_sbe_v6_70.message_header.size =
  euronext_optiq_marketdatagateway_sbe_v6_70.block_length.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.template_id.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.schema_id.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.version.size

-- Display: Message Header
euronext_optiq_marketdatagateway_sbe_v6_70.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
euronext_optiq_marketdatagateway_sbe_v6_70.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Block Length: uint16
  index, block_length = euronext_optiq_marketdatagateway_sbe_v6_70.block_length.dissect(buffer, index, packet, parent)

  -- Template Id: uint16
  index, template_id = euronext_optiq_marketdatagateway_sbe_v6_70.template_id.dissect(buffer, index, packet, parent)

  -- Schema Id: uint16
  index, schema_id = euronext_optiq_marketdatagateway_sbe_v6_70.schema_id.dissect(buffer, index, packet, parent)

  -- Version: uint16
  index, version = euronext_optiq_marketdatagateway_sbe_v6_70.version.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
euronext_optiq_marketdatagateway_sbe_v6_70.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.message_header, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.message_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Optiq Message: Optiq Udp Message

euronext_optiq_marketdatagateway_sbe_v6_70.optiq_message = {}

-- Display: Optiq Message
euronext_optiq_marketdatagateway_sbe_v6_70.optiq_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Optiq Message
euronext_optiq_marketdatagateway_sbe_v6_70.optiq_message.fields = function(buffer, offset, packet, parent, size_of_optiq_message)
  local index = offset

  -- Frame: 2 Byte Unsigned Fixed Width Integer
  index, frame = euronext_optiq_marketdatagateway_sbe_v6_70.frame.dissect(buffer, index, packet, parent)

  -- Message Header: Struct of 4 fields
  index, message_header = euronext_optiq_marketdatagateway_sbe_v6_70.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Template Id
  local template_id = buffer(index - 6, 2):le_uint()

  -- Payload: Runtime Type with 28 branches
  index = euronext_optiq_marketdatagateway_sbe_v6_70.payload.dissect(buffer, index, packet, parent, template_id)

  return index
end

-- Dissect: Optiq Message
euronext_optiq_marketdatagateway_sbe_v6_70.optiq_message.dissect = function(buffer, offset, packet, parent, size_of_optiq_message)
  local index = offset + size_of_optiq_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.optiq_message, buffer(offset, 0))
    local decoded, failure = pcall(euronext_optiq_marketdatagateway_sbe_v6_70.optiq_message.fields, bounded, offset, packet, parent, size_of_optiq_message)
    if not decoded then
      undecoded(failure, parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.experts.undecoded, "Optiq Message does not decode within its "..size_of_optiq_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_euronext_optiq_marketdatagateway_sbe_v6_70.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Optiq Message reads "..(failure - offset).." of its "..size_of_optiq_message.." bytes")
    end
    tree.set_len(parent, size_of_optiq_message)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.optiq_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(euronext_optiq_marketdatagateway_sbe_v6_70.optiq_message.fields, bounded, offset, packet, parent, size_of_optiq_message)
    if not decoded then
      undecoded(failure, parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.experts.undecoded, "Optiq Message does not decode within its "..size_of_optiq_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_euronext_optiq_marketdatagateway_sbe_v6_70.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Optiq Message reads "..(failure - offset).." of its "..size_of_optiq_message.." bytes")
    end

    return index
  end
end

-----------------------------------------------------------------------
-- Packet Flags

euronext_optiq_marketdatagateway_sbe_v6_70.packet_flags = {}

-- Size: Packet Flags
euronext_optiq_marketdatagateway_sbe_v6_70.packet_flags.size = 2

-- Parse: Packet Flags
euronext_optiq_marketdatagateway_sbe_v6_70.packet_flags.parse = TvbRange.le_uint

-- Display: Packet Flags
euronext_optiq_marketdatagateway_sbe_v6_70.packet_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Compression flag set?
  if bit.band(value, 0x0001) ~= 0 then
    flags[#flags + 1] = "Compression"
  end
  -- Is Has Start Of Day Snapshot flag set?
  if bit.band(value, 0x0080) ~= 0 then
    flags[#flags + 1] = "Has Start Of Day Snapshot"
  end
  -- Is Has End Of Day Snapshot flag set?
  if bit.band(value, 0x0100) ~= 0 then
    flags[#flags + 1] = "Has End Of Day Snapshot"
  end
  -- Is Has Status Message flag set?
  if bit.band(value, 0x0200) ~= 0 then
    flags[#flags + 1] = "Has Status Message"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Packet Flags
euronext_optiq_marketdatagateway_sbe_v6_70.packet_flags.bits = function(range, value, packet, parent)

  -- Compression: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.compression, range, value)

  -- Mdg Restart Count: 3 Bit Unsigned Fixed Width Integer
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.mdg_restart_count, range, value)

  -- Psn High Weight: 3 Bit Unsigned Fixed Width Integer
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.psn_high_weight, range, value)

  -- Has Start Of Day Snapshot: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.has_start_of_day_snapshot, range, value)

  -- Has End Of Day Snapshot: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.has_end_of_day_snapshot, range, value)

  -- Has Status Message: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.has_status_message, range, value)

  -- Reserved Bits: 6 Bit
  tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.reserved_bits, range, value)
end

-- Dissect: Packet Flags
euronext_optiq_marketdatagateway_sbe_v6_70.packet_flags.dissect = function(buffer, offset, packet, parent)
  local size = euronext_optiq_marketdatagateway_sbe_v6_70.packet_flags.size
  local range = buffer(offset, size)
  local value = euronext_optiq_marketdatagateway_sbe_v6_70.packet_flags.parse(range)
  local display = euronext_optiq_marketdatagateway_sbe_v6_70.packet_flags.display(range, value, packet, parent)
  local element = tree.add_le(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.packet_flags, range, display)

  if show.structs then
    euronext_optiq_marketdatagateway_sbe_v6_70.packet_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Market Data Packet Header: Optiq Udp Market Data Packet Header

euronext_optiq_marketdatagateway_sbe_v6_70.market_data_packet_header = {}

-- Size: Market Data Packet Header
euronext_optiq_marketdatagateway_sbe_v6_70.market_data_packet_header.size =
  euronext_optiq_marketdatagateway_sbe_v6_70.packet_time.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.packet_sequence_number.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.packet_flags.size + 
  euronext_optiq_marketdatagateway_sbe_v6_70.channel_id.size

-- Display: Market Data Packet Header
euronext_optiq_marketdatagateway_sbe_v6_70.market_data_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Data Packet Header
euronext_optiq_marketdatagateway_sbe_v6_70.market_data_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Time: 8 Byte Unsigned Fixed Width Integer
  index, packet_time = euronext_optiq_marketdatagateway_sbe_v6_70.packet_time.dissect(buffer, index, packet, parent)

  -- Packet Sequence Number: 4 Byte Unsigned Fixed Width Integer
  index, packet_sequence_number = euronext_optiq_marketdatagateway_sbe_v6_70.packet_sequence_number.dissect(buffer, index, packet, parent)

  -- Packet Flags: Struct of 7 fields
  index, packet_flags = euronext_optiq_marketdatagateway_sbe_v6_70.packet_flags.dissect(buffer, index, packet, parent)

  -- Channel Id: 2 Byte Unsigned Fixed Width Integer
  index, channel_id = euronext_optiq_marketdatagateway_sbe_v6_70.channel_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Data Packet Header
euronext_optiq_marketdatagateway_sbe_v6_70.market_data_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70.fields.market_data_packet_header, buffer(offset, 0))
    local index = euronext_optiq_marketdatagateway_sbe_v6_70.market_data_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatagateway_sbe_v6_70.market_data_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatagateway_sbe_v6_70.market_data_packet_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Packet: Optiq Udp Packet

euronext_optiq_marketdatagateway_sbe_v6_70.packet = {}

-- Verify required size of Udp packet
euronext_optiq_marketdatagateway_sbe_v6_70.packet.requiredsize = function(buffer)
  return buffer:len() >= euronext_optiq_marketdatagateway_sbe_v6_70.market_data_packet_header.size + euronext_optiq_marketdatagateway_sbe_v6_70.frame.size + euronext_optiq_marketdatagateway_sbe_v6_70.message_header.size
end

-- Dissect Packet
euronext_optiq_marketdatagateway_sbe_v6_70.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Market Data Packet Header: Struct of 4 fields
  index, market_data_packet_header = euronext_optiq_marketdatagateway_sbe_v6_70.market_data_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Packet Flags
  local packet_flags = buffer(index - 4, 2):le_uint()

  local optiq_message_conversion = bit.band(packet_flags, 0x0001) == 1

  local optiq_message_source_buffer = buffer
  local optiq_message_source_index = index
  if optiq_message_conversion then
    local compressed = buffer(index, buffer:len() - index):bytes()
    buffer = lz4_decompress(compressed, 8192):tvb("Decompressed")
    index = 0
  end

  -- Dependency for Optiq Message
  local end_of_payload = buffer:len()

  -- Optiq Message: Struct of 3 fields
  local message_index = 0
  while index < end_of_payload do
    message_index = message_index + 1
    local start_of_entry = index

    -- Stop where the payload ends inside the next size
    if index + 2 > end_of_payload then
      parent:add_proto_expert_info(omi_euronext_optiq_marketdatagateway_sbe_v6_70.experts.undecoded, "Frame runs past the end of the payload")
      break
    end

    -- Dependency element: Frame
    local frame = buffer(index, 2):le_uint()

    -- Stop where the size cannot hold what it is read from
    if frame < 2 then
      parent:add_proto_expert_info(omi_euronext_optiq_marketdatagateway_sbe_v6_70.experts.frame_too_small, "Optiq Message of "..frame.." bytes ends inside its Frame")
      break
    end

    -- Runtime Size Of: Optiq Message
    index, optiq_message = euronext_optiq_marketdatagateway_sbe_v6_70.optiq_message.dissect(buffer, index, packet, parent, frame)

    -- Stop where the entry read nothing, which would never reach the end
    if index <= start_of_entry then
      break
    end
  end

  -- Resume the original buffer after the converted Optiq Message
  if optiq_message_conversion then
    buffer = optiq_message_source_buffer
    index = optiq_message_source_buffer:len()
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_euronext_optiq_marketdatagateway_sbe_v6_70.init()
end

-- Dissector for Euronext Optiq MarketDataGateway Sbe 6.70
function omi_euronext_optiq_marketdatagateway_sbe_v6_70.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_euronext_optiq_marketdatagateway_sbe_v6_70.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_euronext_optiq_marketdatagateway_sbe_v6_70, buffer(), omi_euronext_optiq_marketdatagateway_sbe_v6_70.description, "("..buffer:len().." Bytes)")
  return euronext_optiq_marketdatagateway_sbe_v6_70.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
euronext_optiq_marketdatagateway_sbe_v6_70.packet.fingerprint = function(buffer)
  if buffer:len() < 22 then
    return false
  end

  local template_id = buffer(20, 2):le_uint()

  -- Start Of Day Message
  if template_id == 1101 then
    return true
  end

  -- End Of Day Message
  if template_id == 1102 then
    return true
  end

  -- Health Status Message
  if template_id == 1103 then
    return true
  end

  -- Technical Notification Message
  if template_id == 1106 then
    return true
  end

  -- Market Update Message
  if template_id == 1001 then
    return true
  end

  -- Order Update Message
  if template_id == 1002 then
    return true
  end

  -- Price Update Message
  if template_id == 1003 then
    return true
  end

  -- Full Trade Information Message
  if template_id == 1004 then
    return true
  end

  -- Market Status Change Message
  if template_id == 1005 then
    return true
  end

  -- Timetable Message
  if template_id == 1006 then
    return true
  end

  -- Standing Data Message
  if template_id == 1007 then
    return true
  end

  -- Real Time Index Message
  if template_id == 1008 then
    return true
  end

  -- Statistics Message
  if template_id == 1009 then
    return true
  end

  -- Index Summary Message
  if template_id == 1011 then
    return true
  end

  -- Strategy Standing Data Message
  if template_id == 1012 then
    return true
  end

  -- Contract Standing Data Message
  if template_id == 1013 then
    return true
  end

  -- Outright Standing Data Message
  if template_id == 1014 then
    return true
  end

  -- Long Order Update Message
  if template_id == 1015 then
    return true
  end

  -- Lis Package Structure Message
  if template_id == 1016 then
    return true
  end

  -- Apa Quotes Message
  if template_id == 1026 then
    return true
  end

  -- Apa Standing Data Message
  if template_id == 1027 then
    return true
  end

  -- Apa Full Trade Information Message
  if template_id == 1028 then
    return true
  end

  -- Bf Instrument Reference Message
  if template_id == 1201 then
    return true
  end

  -- Bf Trade Message
  if template_id == 1202 then
    return true
  end

  -- Bfnav Message
  if template_id == 1203 then
    return true
  end

  -- Bf Instrument Suspension Message
  if template_id == 1204 then
    return true
  end

  -- Start Of Snapshot Message
  if template_id == 2101 then
    return true
  end

  -- End Of Snapshot Message
  if template_id == 2102 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Verify Schema Id Field
euronext_optiq_marketdatagateway_sbe_v6_70.schema_id.verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 22 + 2 then
    return false
  end

  -- Attempt to read field
  local value = buffer(22, 2):le_uint()

  if value == 0 then
    return true
  end

  return false
end

-- Verify Version Field
euronext_optiq_marketdatagateway_sbe_v6_70.version.verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 24 + 2 then
    return false
  end

  -- Attempt to read field
  local value = buffer(24, 2):le_uint()

  if value == 370 then
    return true
  end

  return false
end

-- Dissector Heuristic for Euronext Optiq MarketDataGateway Sbe 6.70 (Udp)
local function omi_euronext_optiq_marketdatagateway_sbe_v6_70_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not euronext_optiq_marketdatagateway_sbe_v6_70.packet.requiredsize(buffer) then return false end

  -- Verify Schema Id
  if not euronext_optiq_marketdatagateway_sbe_v6_70.schema_id.verify(buffer) then return false end

  -- Verify Version
  if not euronext_optiq_marketdatagateway_sbe_v6_70.version.verify(buffer) then return false end

  -- Verify the frame matches this udp packet message dispatch
  if not euronext_optiq_marketdatagateway_sbe_v6_70.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_euronext_optiq_marketdatagateway_sbe_v6_70
  omi_euronext_optiq_marketdatagateway_sbe_v6_70.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Euronext Optiq MarketDataGateway Sbe 6.70
omi_euronext_optiq_marketdatagateway_sbe_v6_70:register_heuristic("udp", omi_euronext_optiq_marketdatagateway_sbe_v6_70_udp_heuristic)

-- Register Euronext Optiq MarketDataGateway Sbe 6.70 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_euronext_optiq_marketdatagateway_sbe_v6_70)
