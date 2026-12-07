-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Gpw BondSpot MarketInformation Xdp 6.8 Protocol
local omi_gpw_bondspot_marketinformation_xdp_v6_8 = Proto("Omi.Gpw.BondSpot.MarketInformation.Xdp.v6.8", "Gpw BondSpot MarketInformation Xdp 6.8")

-- Protocol table
local gpw_bondspot_marketinformation_xdp_v6_8 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Gpw BondSpot MarketInformation Xdp 6.8 Fields
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.accumulated_interest = ProtoField.new("Accumulated Interest", "gpw.bondspot.marketinformation.xdp.v6.8.accumulatedinterest", ftypes.UINT32, nil, nil, nil, "Accumulated interest on the bonds or for mortgage-backed bonds on the day of settling the transaction")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.accumulated_interest_scale_code = ProtoField.new("Accumulated Interest Scale Code", "gpw.bondspot.marketinformation.xdp.v6.8.accumulatedinterestscalecode", ftypes.UINT8, nil, nil, nil, "Applicable to the accumulated interest")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.algo = ProtoField.new("Algo", "gpw.bondspot.marketinformation.xdp.v6.8.algo", ftypes.STRING, nil, nil, nil, "Indicates which algorithm is used")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.auth_shares = ProtoField.new("Auth Shares", "gpw.bondspot.marketinformation.xdp.v6.8.authshares", ftypes.UINT64, nil, nil, nil, "Not used")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.average_weighted_price = ProtoField.new("Average Weighted Price", "gpw.bondspot.marketinformation.xdp.v6.8.averageweightedprice", ftypes.UINT32, nil, nil, nil, "The average weighted by the trading volume price of concluding the transaction for a particular instrument during a particular stock exchange session")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.average_weighted_price_scale_code = ProtoField.new("Average Weighted Price Scale Code", "gpw.bondspot.marketinformation.xdp.v6.8.averageweightedpricescalecode", ftypes.UINT8, nil, nil, nil, "Applicable to the average weighted price")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.bic_depositary = ProtoField.new("Bic Depositary", "gpw.bondspot.marketinformation.xdp.v6.8.bicdepositary", ftypes.STRING, nil, nil, nil, "Identifies the depository organization for the shares of an instrument, or when the same organization manages several systems, this item identifies the relevant settlement system for settling trades on a given listed security")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.block_size = ProtoField.new("Block Size", "gpw.bondspot.marketinformation.xdp.v6.8.blocksize", ftypes.UINT32, nil, nil, nil, "Size of a normal block")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.block_trades_number = ProtoField.new("Block Trades Number", "gpw.bondspot.marketinformation.xdp.v6.8.blocktradesnumber", ftypes.UINT32, nil, nil, nil, "The total number of block trades concluded on a particular instrument during the current trading session")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.cfi = ProtoField.new("Cfi", "gpw.bondspot.marketinformation.xdp.v6.8.cfi", ftypes.STRING, nil, nil, nil, "Classification code of a financial instrument defined by the ISO- 10962 standard")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.class_phase = ProtoField.new("Class Phase", "gpw.bondspot.marketinformation.xdp.v6.8.classphase", ftypes.STRING, nil, nil, nil, "A class phase of the session timetable, the start time of the phase and the phase itself, repeated 15 times")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.class_phase_number = ProtoField.new("Class Phase Number", "gpw.bondspot.marketinformation.xdp.v6.8.classphasenumber", ftypes.UINT16, nil, nil, nil, "Indicates the number of class phases")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.class_state = ProtoField.new("Class State", "gpw.bondspot.marketinformation.xdp.v6.8.classstate", ftypes.STRING, nil, nil, nil, "Class status representing the current trading market phase for instruments belonging to that class and whose status is inherited")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.class_state_time = ProtoField.new("Class State Time", "gpw.bondspot.marketinformation.xdp.v6.8.classstatetime", ftypes.STRING, nil, nil, nil, "Indicates the start time of the class phase, format HHMM")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.closing_price = ProtoField.new("Closing Price", "gpw.bondspot.marketinformation.xdp.v6.8.closingprice", ftypes.UINT32, nil, nil, nil, "Single-price quotation: Single-price determined at the last fixing during a particular session")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.closing_price_scale_code = ProtoField.new("Closing Price Scale Code", "gpw.bondspot.marketinformation.xdp.v6.8.closingpricescalecode", ftypes.UINT8, nil, nil, nil, "Applicable to the closing price")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.collar_type = ProtoField.new("Collar Type", "gpw.bondspot.marketinformation.xdp.v6.8.collartype", ftypes.STRING, nil, nil, nil, "Defines the type of collars")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.currency_coef = ProtoField.new("Currency Coef", "gpw.bondspot.marketinformation.xdp.v6.8.currencycoef", ftypes.UINT32, nil, nil, nil, "Change ratio coefficient of currency applied to instrument: Used in conjunction with one of the change rate indicators in order to apply this coefficient to a currency among two available currencies defined for the instrument: - Trading currency - Currency code of strike price for Derivative Instrument The currency to which this coefficient will be applied depends on just one of the two values set to the related indicators (defined below in the integrity constraints)")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.currency_coef_scale_code = ProtoField.new("Currency Coef Scale Code", "gpw.bondspot.marketinformation.xdp.v6.8.currencycoefscalecode", ftypes.UINT8, nil, nil, nil, "To be combined with CurrencyCoef Not used")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.currency_price = ProtoField.new("Currency Price", "gpw.bondspot.marketinformation.xdp.v6.8.currencyprice", ftypes.UINT32, nil, nil, nil, "The field contains the currency price from the Stock Exchange trading session day")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.currency_price_scale_code = ProtoField.new("Currency Price Scale Code", "gpw.bondspot.marketinformation.xdp.v6.8.currencypricescalecode", ftypes.UINT8, nil, nil, nil, "Applicable to the currency price")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.date = ProtoField.new("Date", "gpw.bondspot.marketinformation.xdp.v6.8.date", ftypes.UINT32, nil, nil, nil, "Stock Exchange date (YYYYMMDD)")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.date_of_last_trade = ProtoField.new("Date Of Last Trade", "gpw.bondspot.marketinformation.xdp.v6.8.dateoflasttrade", ftypes.STRING, nil, nil, nil, "Not Available")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.delivery_flag = ProtoField.new("Delivery Flag", "gpw.bondspot.marketinformation.xdp.v6.8.deliveryflag", ftypes.UINT8, nil, nil, nil, "Indicates delivery method, and a client reads it to determine whether the packet is ZliB compressed")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.delivery_type = ProtoField.new("Delivery Type", "gpw.bondspot.marketinformation.xdp.v6.8.deliverytype", ftypes.STRING, nil, nil, nil, "Indicates the type of delivery for a derivatives instrument only (otherwise left blank i.e")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.delta = ProtoField.new("Delta", "gpw.bondspot.marketinformation.xdp.v6.8.delta", ftypes.UINT32, nil, nil, nil, "Value of Delta indicator from the current session")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.delta_scale_code = ProtoField.new("Delta Scale Code", "gpw.bondspot.marketinformation.xdp.v6.8.deltascalecode", ftypes.UINT8, nil, nil, nil, "Applicable to the delta")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.depositary = ProtoField.new("Depositary", "gpw.bondspot.marketinformation.xdp.v6.8.depositary", ftypes.STRING, nil, nil, nil, "A depository organization of the instrument, 5 characters padded with zeros. The document gives Null - Not significant for an entry that is not populated, and '00000' - No depository organization as a value of its own; its nulls are binary NULLs (page 2, All FILLERs in XDP messages are filled with binary NULLs; page 31, blank (binary null))")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.depositary_list = ProtoField.new("Depositary List", "gpw.bondspot.marketinformation.xdp.v6.8.depositarylist", ftypes.STRING, nil, nil, nil, "The possible main depository organizations of an instrument. Section 1.2.10.3 gives the entry width, max 5 characters padded with zeros, and the field width, 25 bytes, so the run is five entries; the document does not state the count in words. Used by the clearing house to determine the relevant system for settling trades")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.dividend = ProtoField.new("Dividend", "gpw.bondspot.marketinformation.xdp.v6.8.dividend", ftypes.STRING, nil, nil, nil, "This field informs that the instruments are traded the first time after determining the right to dividend")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.dividend_rate = ProtoField.new("Dividend Rate", "gpw.bondspot.marketinformation.xdp.v6.8.dividendrate", ftypes.UINT32, nil, nil, nil, "Dividend rate for the company is given on the basis of dividends paid by companies being the base instrument for futures and options")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.dividend_rate_scale_code = ProtoField.new("Dividend Rate Scale Code", "gpw.bondspot.marketinformation.xdp.v6.8.dividendratescalecode", ftypes.UINT8, nil, nil, nil, "Applicable to the dividend rate")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.eighth_reserved_1 = ProtoField.new("Eighth Reserved 1", "gpw.bondspot.marketinformation.xdp.v6.8.eighthreserved1", ftypes.BYTES, nil, nil, nil, "For future use")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.end_trading = ProtoField.new("End Trading", "gpw.bondspot.marketinformation.xdp.v6.8.endtrading", ftypes.UINT32, nil, nil, nil, "End of trading date (YYYYMMDD)")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.event_date = ProtoField.new("Event Date", "gpw.bondspot.marketinformation.xdp.v6.8.eventdate", ftypes.STRING, nil, nil, nil, "Date of the last modification of the characteristics of the instrument except the following ones (which are modified every day)")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.exercise_type = ProtoField.new("Exercise Type", "gpw.bondspot.marketinformation.xdp.v6.8.exercisetype", ftypes.STRING, nil, nil, nil, "Indicates the type of exercise for an option only (otherwise left blank i.e")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.expiry_date = ProtoField.new("Expiry Date", "gpw.bondspot.marketinformation.xdp.v6.8.expirydate", ftypes.STRING, nil, nil, nil, "Instrument expiry date")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.fifth_reserved_1 = ProtoField.new("Fifth Reserved 1", "gpw.bondspot.marketinformation.xdp.v6.8.fifthreserved1", ftypes.BYTES, nil, nil, nil, "For future use")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.financial_market_code = ProtoField.new("Financial Market Code", "gpw.bondspot.marketinformation.xdp.v6.8.financialmarketcode", ftypes.STRING, nil, nil, nil, "Not Used")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.first_settlement_date = ProtoField.new("First Settlement Date", "gpw.bondspot.marketinformation.xdp.v6.8.firstsettlementdate", ftypes.STRING, nil, nil, nil, "Represents the first possible settlement date for a given instrument with the instrument's depository")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.fourth_reserved_1 = ProtoField.new("Fourth Reserved 1", "gpw.bondspot.marketinformation.xdp.v6.8.fourthreserved1", ftypes.BYTES, nil, nil, nil, "For future use")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.fourth_reserved_4 = ProtoField.new("Fourth Reserved 4", "gpw.bondspot.marketinformation.xdp.v6.8.fourthreserved4", ftypes.BYTES, nil, nil, nil, "For future use")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.gamma = ProtoField.new("Gamma", "gpw.bondspot.marketinformation.xdp.v6.8.gamma", ftypes.UINT32, nil, nil, nil, "Value of gamma indicator from the current session")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.gamma_scale_code = ProtoField.new("Gamma Scale Code", "gpw.bondspot.marketinformation.xdp.v6.8.gammascalecode", ftypes.UINT8, nil, nil, nil, "Applicable to the gamma")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.high_collar = ProtoField.new("High Collar", "gpw.bondspot.marketinformation.xdp.v6.8.highcollar", ftypes.UINT32, nil, nil, nil, "Higher bound of the collar price range (To be calculated with the HighScaleCode)")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.high_scale_code = ProtoField.new("High Scale Code", "gpw.bondspot.marketinformation.xdp.v6.8.highscalecode", ftypes.UINT8, nil, nil, nil, "To be combined with HighCollar")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.icb = ProtoField.new("Icb", "gpw.bondspot.marketinformation.xdp.v6.8.icb", ftypes.STRING, nil, nil, nil, "Identifies for a listed instrument, the economic subsector of the issuing company in the ICB (Industry Classification Benchmark) classification")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.implied_volatility = ProtoField.new("Implied Volatility", "gpw.bondspot.marketinformation.xdp.v6.8.impliedvolatility", ftypes.UINT32, nil, nil, nil, "Implied volatility of WIG 20 index calculated on the basis of the price of the last transaction at the session for options on WIG 20 index with the use of Black-Scholes option pricing model according to algorithm worked out by the WSE, which is available on the website: www.opcje.gpw.pl")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.implied_volatility_scale_code = ProtoField.new("Implied Volatility Scale Code", "gpw.bondspot.marketinformation.xdp.v6.8.impliedvolatilityscalecode", ftypes.UINT8, nil, nil, nil, "Applicable to the implied volatility")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.index_set_of_var_price_tick = ProtoField.new("Index Set Of Var Price Tick", "gpw.bondspot.marketinformation.xdp.v6.8.indexsetofvarpricetick", ftypes.STRING, nil, nil, nil, "When the instrument's tick is defined via a Variable Tick Table: The key for the variable price tick table consists of two data items [the index for a set of variable price ticks, the lowest value in a range of prices]. The index data item refers to a set of lines in that table which make it possible to determine the price tick for an instrument, based on the price range in which a given price for the instrument falls (i.e")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.indicator = ProtoField.new("Indicator", "gpw.bondspot.marketinformation.xdp.v6.8.indicator", ftypes.STRING, nil, nil, nil, "This field indicates the start of the Referential flow")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.industry_code = ProtoField.new("Industry Code", "gpw.bondspot.marketinformation.xdp.v6.8.industrycode", ftypes.STRING, nil, nil, nil, "Not used")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.industry_text = ProtoField.new("Industry Text", "gpw.bondspot.marketinformation.xdp.v6.8.industrytext", ftypes.STRING, nil, nil, nil, "Not used")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.instrument_category = ProtoField.new("Instrument Category", "gpw.bondspot.marketinformation.xdp.v6.8.instrumentcategory", ftypes.STRING, nil, nil, nil, "Indicates to which category, the security belongs")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.instrument_code = ProtoField.new("Instrument Code", "gpw.bondspot.marketinformation.xdp.v6.8.instrumentcode", ftypes.STRING, nil, nil, nil, "ISIN Code, International Securities Identification Number, according to the ISO-6166")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.instrument_group_code = ProtoField.new("Instrument Group Code", "gpw.bondspot.marketinformation.xdp.v6.8.instrumentgroupcode", ftypes.STRING, nil, nil, nil, "Class Identification")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.instrument_group_state = ProtoField.new("Instrument Group State", "gpw.bondspot.marketinformation.xdp.v6.8.instrumentgroupstate", ftypes.STRING, nil, nil, nil, "Not used")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.instrument_name = ProtoField.new("Instrument Name", "gpw.bondspot.marketinformation.xdp.v6.8.instrumentname", ftypes.STRING, nil, nil, nil, "Instrument Name For instrument others than SHARES: Contains a short instrument name (Formally known as mnemonic)")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.interest_rate = ProtoField.new("Interest Rate", "gpw.bondspot.marketinformation.xdp.v6.8.interestrate", ftypes.UINT32, nil, nil, nil, "Interest rate is determined on the basis of WIBOR/WIBID rates for each expiration date of options and futures")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.interest_rate_scale_code = ProtoField.new("Interest Rate Scale Code", "gpw.bondspot.marketinformation.xdp.v6.8.interestratescalecode", ftypes.UINT8, nil, nil, nil, "Applicable to the interest rate")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.interim_dividend_right = ProtoField.new("Interim Dividend Right", "gpw.bondspot.marketinformation.xdp.v6.8.interimdividendright", ftypes.STRING, nil, nil, nil, "This field informs that the shares are traded the first time after determining the interim dividend rights")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.issuing_country_code = ProtoField.new("Issuing Country Code", "gpw.bondspot.marketinformation.xdp.v6.8.issuingcountrycode", ftypes.STRING, nil, nil, nil, "Country code of location for the corporate headquarters of the company that issued the instrument")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.last_adj_price = ProtoField.new("Last Adj Price", "gpw.bondspot.marketinformation.xdp.v6.8.lastadjprice", ftypes.UINT32, nil, nil, nil, "Last traded price of the previous trading day after application of the adjustment coefficient (To be calculated with the LastAdjPriceScaleCode)")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.last_adj_price_scale_code = ProtoField.new("Last Adj Price Scale Code", "gpw.bondspot.marketinformation.xdp.v6.8.lastadjpricescalecode", ftypes.UINT8, nil, nil, nil, "To be combined with LastAdjPrice")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.last_trade_date = ProtoField.new("Last Trade Date", "gpw.bondspot.marketinformation.xdp.v6.8.lasttradedate", ftypes.UINT32, nil, nil, nil, "The date of execution of the last trade for the given instrument (YYYYMMDD)")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.last_trade_price = ProtoField.new("Last Trade Price", "gpw.bondspot.marketinformation.xdp.v6.8.lasttradeprice", ftypes.UINT32, nil, nil, nil, "The price of the last trade for given instrument")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.last_trade_price_scale_code = ProtoField.new("Last Trade Price Scale Code", "gpw.bondspot.marketinformation.xdp.v6.8.lasttradepricescalecode", ftypes.UINT8, nil, nil, nil, "Applicable to the last trade price")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.liquidity_support_pge = ProtoField.new("Liquidity Support Pge", "gpw.bondspot.marketinformation.xdp.v6.8.liquiditysupportpge", ftypes.STRING, nil, nil, nil, "The field informs if the company entered to Liquidity Support Programme")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.local_name = ProtoField.new("Local Name", "gpw.bondspot.marketinformation.xdp.v6.8.localname", ftypes.STRING, nil, nil, nil, "Issuing company short name")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.lot_size = ProtoField.new("Lot Size", "gpw.bondspot.marketinformation.xdp.v6.8.lotsize", ftypes.UINT64, nil, nil, nil, "Expressed in number of shares or in an amount or a volume of the capital, of the lot size")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.lot_size_scale_code = ProtoField.new("Lot Size Scale Code", "gpw.bondspot.marketinformation.xdp.v6.8.lotsizescalecode", ftypes.UINT8, nil, nil, nil, "To be combined with LotSize")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.low_collar = ProtoField.new("Low Collar", "gpw.bondspot.marketinformation.xdp.v6.8.lowcollar", ftypes.UINT32, nil, nil, nil, "Lower bound of the collar price range (To be calculated with the LowScaleCode)")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.low_scale_code = ProtoField.new("Low Scale Code", "gpw.bondspot.marketinformation.xdp.v6.8.lowscalecode", ftypes.UINT8, nil, nil, nil, "To be combined with LowCollar")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.lower_liquidity = ProtoField.new("Lower Liquidity", "gpw.bondspot.marketinformation.xdp.v6.8.lowerliquidity", ftypes.STRING, nil, nil, nil, "The field informs if the company was qualified to Lower Liquidity Space")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.main_depositary = ProtoField.new("Main Depositary", "gpw.bondspot.marketinformation.xdp.v6.8.maindepositary", ftypes.STRING, nil, nil, nil, "Identifies the default (or main) depository organisation of the instrument used by priority for the settlement (e.g.: multi-listed instruments which have several depositories)")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.marker_pct_change_price = ProtoField.new("Marker Pct Change Price", "gpw.bondspot.marketinformation.xdp.v6.8.markerpctchangeprice", ftypes.STRING, nil, nil, nil, "The field contains the market of the percentage change of the instrument closing price from the current session in relation to the reference price")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.market = ProtoField.new("Market", "gpw.bondspot.marketinformation.xdp.v6.8.market", ftypes.STRING, nil, nil, nil, "Defines the market the instrument belongs to")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.market_feed_code = ProtoField.new("Market Feed Code", "gpw.bondspot.marketinformation.xdp.v6.8.marketfeedcode", ftypes.STRING, nil, nil, nil, "Not Available")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.market_indicator = ProtoField.new("Market Indicator", "gpw.bondspot.marketinformation.xdp.v6.8.marketindicator", ftypes.UINT8, nil, nil, nil, "Indicates the market regulations governing the market on which the security is traded")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.market_segment = ProtoField.new("Market Segment", "gpw.bondspot.marketinformation.xdp.v6.8.marketsegment", ftypes.STRING)
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.max_quantity = ProtoField.new("Max Quantity", "gpw.bondspot.marketinformation.xdp.v6.8.maxquantity", ftypes.UINT32, nil, nil, nil, "Maximum quantity allowed for orders on that instrument")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.max_value = ProtoField.new("Max Value", "gpw.bondspot.marketinformation.xdp.v6.8.maxvalue", ftypes.UINT64, nil, nil, nil, "Maximum order value allowed for orders on that instrument")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.maximum_block_price = ProtoField.new("Maximum Block Price", "gpw.bondspot.marketinformation.xdp.v6.8.maximumblockprice", ftypes.UINT32, nil, nil, nil, "Maximum price of block trades in the instrument during the current trading session")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.maximum_block_price_scale_code = ProtoField.new("Maximum Block Price Scale Code", "gpw.bondspot.marketinformation.xdp.v6.8.maximumblockpricescalecode", ftypes.UINT8, nil, nil, nil, "Applicable to the maximum block price")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.maximum_price = ProtoField.new("Maximum Price", "gpw.bondspot.marketinformation.xdp.v6.8.maximumprice", ftypes.UINT32, nil, nil, nil, "Single-price quotation: The maximum single-price during the current stock exchange session")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.maximum_price_scale_code = ProtoField.new("Maximum Price Scale Code", "gpw.bondspot.marketinformation.xdp.v6.8.maximumpricescalecode", ftypes.UINT8, nil, nil, nil, "Applicable to the maximum price")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.message_buffer = ProtoField.new("Message Buffer", "gpw.bondspot.marketinformation.xdp.v6.8.messagebuffer", ftypes.STRING, nil, nil, nil, "The packet's message area: the messages it counts, or one ZliB block holding them")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.message_size = ProtoField.new("Message Size", "gpw.bondspot.marketinformation.xdp.v6.8.messagesize", ftypes.UINT16, nil, nil, nil, "Length of the message body, excluding the 2 byte MsgSize field")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.message_type = ProtoField.new("Message Type", "gpw.bondspot.marketinformation.xdp.v6.8.messagetype", ftypes.UINT16, nil, nil, nil, "The type of this message")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.mic = ProtoField.new("Mic", "gpw.bondspot.marketinformation.xdp.v6.8.mic", ftypes.STRING, nil, nil, nil, "Identifies the market to which an instrument belongs to by its MIC (Market Identification code), according to ISO 10383")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.mic_list = ProtoField.new("Mic List", "gpw.bondspot.marketinformation.xdp.v6.8.miclist", ftypes.STRING, nil, nil, nil, "Not used")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.min_quantity = ProtoField.new("Min Quantity", "gpw.bondspot.marketinformation.xdp.v6.8.minquantity", ftypes.UINT32, nil, nil, nil, "Minimum quantity allowed for orders on that instrument")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.minimum_block_price = ProtoField.new("Minimum Block Price", "gpw.bondspot.marketinformation.xdp.v6.8.minimumblockprice", ftypes.UINT32, nil, nil, nil, "Minimum price of block trades in the instrument during the current trading session")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.minimum_block_price_scale_code = ProtoField.new("Minimum Block Price Scale Code", "gpw.bondspot.marketinformation.xdp.v6.8.minimumblockpricescalecode", ftypes.UINT8, nil, nil, nil, "Applicable to the minimum block price")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.minimum_price = ProtoField.new("Minimum Price", "gpw.bondspot.marketinformation.xdp.v6.8.minimumprice", ftypes.UINT32, nil, nil, nil, "Single-price quotation: The minimum single-price during the current session")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.minimum_price_scale_code = ProtoField.new("Minimum Price Scale Code", "gpw.bondspot.marketinformation.xdp.v6.8.minimumpricescalecode", ftypes.UINT8, nil, nil, nil, "Applicable to the minimum price")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.mnemo = ProtoField.new("Mnemo", "gpw.bondspot.marketinformation.xdp.v6.8.mnemo", ftypes.STRING, nil, nil, nil, "Mnemonic code of the instrument")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.multiplier = ProtoField.new("Multiplier", "gpw.bondspot.marketinformation.xdp.v6.8.multiplier", ftypes.UINT32)
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.multiplier_scale_code = ProtoField.new("Multiplier Scale Code", "gpw.bondspot.marketinformation.xdp.v6.8.multiplierscalecode", ftypes.UINT8, nil, nil, nil, "To be combined with Multiplier")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.ninth_reserved_1 = ProtoField.new("Ninth Reserved 1", "gpw.bondspot.marketinformation.xdp.v6.8.ninthreserved1", ftypes.BYTES, nil, nil, nil, "For future use")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.notional_amount = ProtoField.new("Notional Amount", "gpw.bondspot.marketinformation.xdp.v6.8.notionalamount", ftypes.STRING, nil, nil, nil, "Nominal amount or notional amount")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.notional_currency = ProtoField.new("Notional Currency", "gpw.bondspot.marketinformation.xdp.v6.8.notionalcurrency", ftypes.STRING, nil, nil, nil, "Currency in which the notional is denominated as defined by ISO 4217")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.number_instrument_circ = ProtoField.new("Number Instrument Circ", "gpw.bondspot.marketinformation.xdp.v6.8.numberinstrumentcirc", ftypes.UINT64, nil, nil, nil, "Number of shares issued/bonds outstanding after payments")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.number_msg_entries = ProtoField.new("Number Msg Entries", "gpw.bondspot.marketinformation.xdp.v6.8.numbermsgentries", ftypes.UINT8, nil, nil, nil, "The number of messages that are contained within the packet")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.number_of_instruments = ProtoField.new("Number Of Instruments", "gpw.bondspot.marketinformation.xdp.v6.8.numberofinstruments", ftypes.UINT32, nil, nil, nil, "Number of instruments admitted to trading For European type of warrants, the number of warrants in trade is equal to the number of issued warrants, while for the American type of warrants, the number of warrants in trade is equal to the number of issued warrants reduced by the number of executed warrants")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.open_positions = ProtoField.new("Open Positions", "gpw.bondspot.marketinformation.xdp.v6.8.openpositions", ftypes.UINT32, nil, nil, nil, "Number of open positions after the end of the session")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.opening_price = ProtoField.new("Opening Price", "gpw.bondspot.marketinformation.xdp.v6.8.openingprice", ftypes.UINT32, nil, nil, nil, "Single-price quotation: The first single-price defined at the fixing during a particular stock exchange session")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.opening_price_scale_code = ProtoField.new("Opening Price Scale Code", "gpw.bondspot.marketinformation.xdp.v6.8.openingpricescalecode", ftypes.UINT8, nil, nil, nil, "Applicable to the opening price")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.option_type = ProtoField.new("Option Type", "gpw.bondspot.marketinformation.xdp.v6.8.optiontype", ftypes.STRING, nil, nil, nil, "Indicates the type of an option only (otherwise left blank i.e")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.packet_length = ProtoField.new("Packet Length", "gpw.bondspot.marketinformation.xdp.v6.8.packetlength", ftypes.UINT16, nil, nil, nil, "Length of the packet including the 16 byte packet header")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.packet_sequence_number = ProtoField.new("Packet Sequence Number", "gpw.bondspot.marketinformation.xdp.v6.8.packetsequencenumber", ftypes.UINT32, nil, nil, nil, "The packet sequence number, unique for each broadcast stream and used for gap detection. It increases serially and monotonically and is reset to 1 at the beginning of each trading day. It is unique for packets containing market data only, and heartbeats inherit it from the last market data packet or packet sequence number reset packet")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.packet_type = ProtoField.new("Packet Type", "gpw.bondspot.marketinformation.xdp.v6.8.packettype", ftypes.UINT16, nil, nil, nil, "Identifier for the type of data contained in the packet. Section 1.1 states one value, 501 for Market Data messages, for every feed the document specifies")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.pct_change_price = ProtoField.new("Pct Change Price", "gpw.bondspot.marketinformation.xdp.v6.8.pctchangeprice", ftypes.UINT32, nil, nil, nil, "Percentage change of the instrument closing price at the current session in relation to the reference price")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.pct_change_price_scale_code = ProtoField.new("Pct Change Price Scale Code", "gpw.bondspot.marketinformation.xdp.v6.8.pctchangepricescalecode", ftypes.UINT8, nil, nil, nil, "Applicable to the percentage change price")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.period_indicator = ProtoField.new("Period Indicator", "gpw.bondspot.marketinformation.xdp.v6.8.periodindicator", ftypes.STRING, nil, nil, nil, "Not used")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.prev_day_capital_traded = ProtoField.new("Prev Day Capital Traded", "gpw.bondspot.marketinformation.xdp.v6.8.prevdaycapitaltraded", ftypes.UINT64, nil, nil, nil, "Not used")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.prev_day_capital_traded_scale_code = ProtoField.new("Prev Day Capital Traded Scale Code", "gpw.bondspot.marketinformation.xdp.v6.8.prevdaycapitaltradedscalecode", ftypes.UINT8, nil, nil, nil, "Not used")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.prev_volume_traded = ProtoField.new("Prev Volume Traded", "gpw.bondspot.marketinformation.xdp.v6.8.prevvolumetraded", ftypes.UINT32, nil, nil, nil, "Not used")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.price_notation = ProtoField.new("Price Notation", "gpw.bondspot.marketinformation.xdp.v6.8.pricenotation", ftypes.STRING, nil, nil, nil, "Indication as to whether the price and the strike price is expressed in monetary value, in percentage or in yield Possible values: - MONE: monetary value")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.quotation_system = ProtoField.new("Quotation System", "gpw.bondspot.marketinformation.xdp.v6.8.quotationsystem", ftypes.STRING, nil, nil, nil, "The field informing about the system of listing the instrument")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.reference_price = ProtoField.new("Reference Price", "gpw.bondspot.marketinformation.xdp.v6.8.referenceprice", ftypes.UINT32, nil, nil, nil, "The reference price valid for the current session")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.reference_price_scale_code = ProtoField.new("Reference Price Scale Code", "gpw.bondspot.marketinformation.xdp.v6.8.referencepricescalecode", ftypes.UINT8, nil, nil, nil, "Applicable to the reference price")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.repo_indicator = ProtoField.new("Repo Indicator", "gpw.bondspot.marketinformation.xdp.v6.8.repoindicator", ftypes.STRING, nil, nil, nil, "Not used")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.reserved_1 = ProtoField.new("Reserved 1", "gpw.bondspot.marketinformation.xdp.v6.8.reserved1", ftypes.BYTES, nil, nil, nil, "For future use")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.reserved_2 = ProtoField.new("Reserved 2", "gpw.bondspot.marketinformation.xdp.v6.8.reserved2", ftypes.BYTES, nil, nil, nil, "For future use")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.reserved_3 = ProtoField.new("Reserved 3", "gpw.bondspot.marketinformation.xdp.v6.8.reserved3", ftypes.BYTES, nil, nil, nil, "For future use")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.reserved_4 = ProtoField.new("Reserved 4", "gpw.bondspot.marketinformation.xdp.v6.8.reserved4", ftypes.BYTES, nil, nil, nil, "For future use")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.rho = ProtoField.new("Rho", "gpw.bondspot.marketinformation.xdp.v6.8.rho", ftypes.UINT32, nil, nil, nil, "Value of rho indicator from the current session")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.rho_scale_code = ProtoField.new("Rho Scale Code", "gpw.bondspot.marketinformation.xdp.v6.8.rhoscalecode", ftypes.UINT8, nil, nil, nil, "Applicable to the rho")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.scope = ProtoField.new("Scope", "gpw.bondspot.marketinformation.xdp.v6.8.scope", ftypes.STRING)
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.second_reserved_1 = ProtoField.new("Second Reserved 1", "gpw.bondspot.marketinformation.xdp.v6.8.secondreserved1", ftypes.BYTES, nil, nil, nil, "For future use")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.second_reserved_2 = ProtoField.new("Second Reserved 2", "gpw.bondspot.marketinformation.xdp.v6.8.secondreserved2", ftypes.BYTES, nil, nil, nil, "For future use")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.second_reserved_4 = ProtoField.new("Second Reserved 4", "gpw.bondspot.marketinformation.xdp.v6.8.secondreserved4", ftypes.BYTES, nil, nil, nil, "For future use")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.sector = ProtoField.new("Sector", "gpw.bondspot.marketinformation.xdp.v6.8.sector", ftypes.STRING, nil, nil, nil, "Defines the sector of the economy that the company belongs to")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.segment = ProtoField.new("Segment", "gpw.bondspot.marketinformation.xdp.v6.8.segment", ftypes.STRING, nil, nil, nil, "Informs in which segment the instrument is traded")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.send_time = ProtoField.new("Send Time", "gpw.bondspot.marketinformation.xdp.v6.8.sendtime", ftypes.UINT32, nil, nil, nil, "Timestamp in millisecond indicating the packet broadcast time. The number represents the number of milliseconds since midnight of the last Sunday 00:00 UTC, a weekly epoch no Epoch trait represents, so the field carries no epoch and a reader resolves the absolute time against the Sunday preceding the capture")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.service_id = ProtoField.new("Service Id", "gpw.bondspot.marketinformation.xdp.v6.8.serviceid", ftypes.UINT16, nil, nil, nil, "Numeric value identifying the broadcast stream. Section 1.1 states that the possible values are described in the XDP CDE Configuration document, a companion this specification does not reproduce, so no value set is declared here")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.session_type = ProtoField.new("Session Type", "gpw.bondspot.marketinformation.xdp.v6.8.sessiontype", ftypes.STRING, nil, nil, nil, "Market Session")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.settlement_delay = ProtoField.new("Settlement Delay", "gpw.bondspot.marketinformation.xdp.v6.8.settlementdelay", ftypes.STRING, nil, nil, nil, "Settlement delay for the trades")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.settlement_price = ProtoField.new("Settlement Price", "gpw.bondspot.marketinformation.xdp.v6.8.settlementprice", ftypes.UINT32, nil, nil, nil, "The price defined according to the trading conditions depending on the type of instrument")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.settlement_price_scale_code = ProtoField.new("Settlement Price Scale Code", "gpw.bondspot.marketinformation.xdp.v6.8.settlementpricescalecode", ftypes.UINT8, nil, nil, nil, "Applicable to the settlement price")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.settlement_value = ProtoField.new("Settlement Value", "gpw.bondspot.marketinformation.xdp.v6.8.settlementvalue", ftypes.UINT32, nil, nil, nil, "The price defined depending on the type of instrument")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.settlement_value_scale_code = ProtoField.new("Settlement Value Scale Code", "gpw.bondspot.marketinformation.xdp.v6.8.settlementvaluescalecode", ftypes.UINT8, nil, nil, nil, "Applicable to the settlement value")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.seventh_reserved_1 = ProtoField.new("Seventh Reserved 1", "gpw.bondspot.marketinformation.xdp.v6.8.seventhreserved1", ftypes.BYTES, nil, nil, nil, "For future use")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.shares_out = ProtoField.new("Shares Out", "gpw.bondspot.marketinformation.xdp.v6.8.sharesout", ftypes.UINT64, nil, nil, nil, "For BondSpot ONLY: Number of quoted instrument For WSE: filled with zero")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.short_sale = ProtoField.new("Short Sale", "gpw.bondspot.marketinformation.xdp.v6.8.shortsale", ftypes.STRING, nil, nil, nil, "Field should be ignored")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.short_selling_trades_number = ProtoField.new("Short Selling Trades Number", "gpw.bondspot.marketinformation.xdp.v6.8.shortsellingtradesnumber", ftypes.UINT32, nil, nil, nil, "Field should be ignored")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.sixth_reserved_1 = ProtoField.new("Sixth Reserved 1", "gpw.bondspot.marketinformation.xdp.v6.8.sixthreserved1", ftypes.BYTES, nil, nil, nil, "For future use")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.source_seq_num = ProtoField.new("Source Seq Num", "gpw.bondspot.marketinformation.xdp.v6.8.sourceseqnum", ftypes.UINT32, nil, nil, nil, "This field specifies the sequence number assigned by the source system to this message")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.source_time = ProtoField.new("Source Time", "gpw.bondspot.marketinformation.xdp.v6.8.sourcetime", ftypes.UINT32, nil, nil, nil, "This field specifies the message generation time")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.source_time_micro_secs = ProtoField.new("Source Time Micro Secs", "gpw.bondspot.marketinformation.xdp.v6.8.sourcetimemicrosecs", ftypes.UINT16, nil, nil, nil, "Number of micro seconds")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.split = ProtoField.new("Split", "gpw.bondspot.marketinformation.xdp.v6.8.split", ftypes.STRING, nil, nil, nil, "This field informs that the securities are traded the first time after the change of the nominal value of shares")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.ss_market_maker = ProtoField.new("Ss Market Maker", "gpw.bondspot.marketinformation.xdp.v6.8.ssmarketmaker", ftypes.STRING, nil, nil, nil, "Field should be ignored Short sale eligibility for a capacity of a market maker")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.ss_non_market_maker = ProtoField.new("Ss Non Market Maker", "gpw.bondspot.marketinformation.xdp.v6.8.ssnonmarketmaker", ftypes.STRING, nil, nil, nil, "Field should be ignored Short sale eligibility for a capacity different from market maker")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.status_indicator = ProtoField.new("Status Indicator", "gpw.bondspot.marketinformation.xdp.v6.8.statusindicator", ftypes.STRING, nil, nil, nil, "Defines the status of the instrument at the end of the stock exchange session")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.stock_exchange_code = ProtoField.new("Stock Exchange Code", "gpw.bondspot.marketinformation.xdp.v6.8.stockexchangecode", ftypes.UINT16, nil, nil, nil, "Indicates the Market Place")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.strike_currency = ProtoField.new("Strike Currency", "gpw.bondspot.marketinformation.xdp.v6.8.strikecurrency", ftypes.STRING, nil, nil, nil, "This field contains the currency in which the Warrant Strike Price is expressed")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.strike_currency_indicator = ProtoField.new("Strike Currency Indicator", "gpw.bondspot.marketinformation.xdp.v6.8.strikecurrencyindicator", ftypes.UINT8, nil, nil, nil, "Change rate indicator for currency of the strike price Indicates if the change rate will be applied to the currency defined for strike prices of the instrument")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.strike_price = ProtoField.new("Strike Price", "gpw.bondspot.marketinformation.xdp.v6.8.strikeprice", ftypes.UINT32, nil, nil, nil, "The specified price of an option contract at which the contract may be exercised, whereby a call option buyer can buy the underlying or a put option buyer can sell the underlying")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.strike_price_scale_code = ProtoField.new("Strike Price Scale Code", "gpw.bondspot.marketinformation.xdp.v6.8.strikepricescalecode", ftypes.UINT8, nil, nil, nil, "Applicable to the strike price")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.strike_scale_code = ProtoField.new("Strike Scale Code", "gpw.bondspot.marketinformation.xdp.v6.8.strikescalecode", ftypes.UINT8, nil, nil, nil, "To be combined with StrikePrice")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.subscription_right = ProtoField.new("Subscription Right", "gpw.bondspot.marketinformation.xdp.v6.8.subscriptionright", ftypes.STRING, nil, nil, nil, "This field informs that the securities are traded the first time after determining the subscription right")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.symbol_delta = ProtoField.new("Symbol Delta", "gpw.bondspot.marketinformation.xdp.v6.8.symboldelta", ftypes.STRING, nil, nil, nil, "The field contains a symbol of Delta indicator from the current session")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.symbol_gamma = ProtoField.new("Symbol Gamma", "gpw.bondspot.marketinformation.xdp.v6.8.symbolgamma", ftypes.STRING, nil, nil, nil, "The field contains a symbol of Gamma indicator from the current session")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.symbol_index = ProtoField.new("Symbol Index", "gpw.bondspot.marketinformation.xdp.v6.8.symbolindex", ftypes.UINT32, nil, nil, nil, "UTP-MD proprietary identification of the instrument")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.symbol_rho = ProtoField.new("Symbol Rho", "gpw.bondspot.marketinformation.xdp.v6.8.symbolrho", ftypes.STRING, nil, nil, nil, "The field contains a symbol of Rho indicator from the current session")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.symbol_theta = ProtoField.new("Symbol Theta", "gpw.bondspot.marketinformation.xdp.v6.8.symboltheta", ftypes.STRING, nil, nil, nil, "The field contains a symbol of Theta indicator from the current session")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.symbol_vega = ProtoField.new("Symbol Vega", "gpw.bondspot.marketinformation.xdp.v6.8.symbolvega", ftypes.STRING, nil, nil, nil, "The field contains a symbol of Vega indicator from the current session")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.system_id = ProtoField.new("System Id", "gpw.bondspot.marketinformation.xdp.v6.8.systemid", ftypes.UINT32, nil, nil, nil, "The ID of the originating Exchange/System of the message")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.tax_code = ProtoField.new("Tax Code", "gpw.bondspot.marketinformation.xdp.v6.8.taxcode", ftypes.UINT8, nil, nil, nil, "Not used")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.text = ProtoField.new("Text", "gpw.bondspot.marketinformation.xdp.v6.8.text", ftypes.STRING)
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.theta = ProtoField.new("Theta", "gpw.bondspot.marketinformation.xdp.v6.8.theta", ftypes.UINT32, nil, nil, nil, "Value of theta indicator from the current session")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.theta_scale_code = ProtoField.new("Theta Scale Code", "gpw.bondspot.marketinformation.xdp.v6.8.thetascalecode", ftypes.UINT8, nil, nil, nil, "Applicable to the theta")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.third_reserved_1 = ProtoField.new("Third Reserved 1", "gpw.bondspot.marketinformation.xdp.v6.8.thirdreserved1", ftypes.BYTES, nil, nil, nil, "For future use")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.third_reserved_4 = ProtoField.new("Third Reserved 4", "gpw.bondspot.marketinformation.xdp.v6.8.thirdreserved4", ftypes.BYTES, nil, nil, nil, "For future use")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.time_lag_euronext_utc = ProtoField.new("Time Lag Euronext Utc", "gpw.bondspot.marketinformation.xdp.v6.8.timelageuronextutc", ftypes.STRING, nil, nil, nil, "Not used")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.time_lag_mi_fid_reg_utc = ProtoField.new("Time Lag Mi Fid Reg Utc", "gpw.bondspot.marketinformation.xdp.v6.8.timelagmifidregutc", ftypes.STRING, nil, nil, nil, "Not used")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.title = ProtoField.new("Title", "gpw.bondspot.marketinformation.xdp.v6.8.title", ftypes.STRING)
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.trading_code = ProtoField.new("Trading Code", "gpw.bondspot.marketinformation.xdp.v6.8.tradingcode", ftypes.STRING, nil, nil, nil, "For WSE: Trading code of the instrument")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.trading_currency = ProtoField.new("Trading Currency", "gpw.bondspot.marketinformation.xdp.v6.8.tradingcurrency", ftypes.STRING, nil, nil, nil, "Code of the currency in which the instrument is traded")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.trading_currency_indicator = ProtoField.new("Trading Currency Indicator", "gpw.bondspot.marketinformation.xdp.v6.8.tradingcurrencyindicator", ftypes.UINT8, nil, nil, nil, "Change rate indicator for currency of Instrument Traded Price")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.trading_value = ProtoField.new("Trading Value", "gpw.bondspot.marketinformation.xdp.v6.8.tradingvalue", ftypes.UINT64, nil, nil, nil, "Accumulated value of all transactions concluded on a particular instrument during the current stock exchange session")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.trading_value_currency = ProtoField.new("Trading Value Currency", "gpw.bondspot.marketinformation.xdp.v6.8.tradingvaluecurrency", ftypes.UINT64, nil, nil, nil, "The field comprises the trading value expressed in trading currency")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.trading_value_currency_scale_code = ProtoField.new("Trading Value Currency Scale Code", "gpw.bondspot.marketinformation.xdp.v6.8.tradingvaluecurrencyscalecode", ftypes.UINT8, nil, nil, nil, "Applicable to the trading value")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.trading_value_scale_code = ProtoField.new("Trading Value Scale Code", "gpw.bondspot.marketinformation.xdp.v6.8.tradingvaluescalecode", ftypes.UINT8, nil, nil, nil, "Applicable to the trading value")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.trading_volume = ProtoField.new("Trading Volume", "gpw.bondspot.marketinformation.xdp.v6.8.tradingvolume", ftypes.UINT32, nil, nil, nil, "Accumulated trading volume of all transactions concluded on a particular instrument during the current session")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.transactions_number = ProtoField.new("Transactions Number", "gpw.bondspot.marketinformation.xdp.v6.8.transactionsnumber", ftypes.UINT32, nil, nil, nil, "The total number of transactions concluded on a particular instrument during the current market session")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.type_of_corporate_event = ProtoField.new("Type Of Corporate Event", "gpw.bondspot.marketinformation.xdp.v6.8.typeofcorporateevent", ftypes.STRING, nil, nil, nil, "Indicates the last type of corporate event that has occurred on an instrument, such as detachment of rights, or of coupons")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.type_of_derivatives = ProtoField.new("Type Of Derivatives", "gpw.bondspot.marketinformation.xdp.v6.8.typeofderivatives", ftypes.STRING, nil, nil, nil, "Type of derivative instrument associated to the security")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.type_of_instrument = ProtoField.new("Type Of Instrument", "gpw.bondspot.marketinformation.xdp.v6.8.typeofinstrument", ftypes.UINT16)
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.type_of_market_admission = ProtoField.new("Type Of Market Admission", "gpw.bondspot.marketinformation.xdp.v6.8.typeofmarketadmission", ftypes.STRING, nil, nil, nil, "Not used")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.underlying_isin_code = ProtoField.new("Underlying Isin Code", "gpw.bondspot.marketinformation.xdp.v6.8.underlyingisincode", ftypes.STRING, nil, nil, nil, "Gives the ISIN Code of a warrant or a derivatives instrument")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.underlying_repo_isin_code = ProtoField.new("Underlying Repo Isin Code", "gpw.bondspot.marketinformation.xdp.v6.8.underlyingrepoisincode", ftypes.STRING, nil, nil, nil, "Underlying security (security used in the loan quotation system) for loan contracts at given value on centralized lending market")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.us_indicators = ProtoField.new("Us Indicators", "gpw.bondspot.marketinformation.xdp.v6.8.usindicators", ftypes.STRING, nil, nil, nil, "Not used")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.value_block_trades = ProtoField.new("Value Block Trades", "gpw.bondspot.marketinformation.xdp.v6.8.valueblocktrades", ftypes.UINT32, nil, nil, nil, "The total turnover value of block trades concluded on a particular instrument during the current trading session")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.value_block_trades_scale_code = ProtoField.new("Value Block Trades Scale Code", "gpw.bondspot.marketinformation.xdp.v6.8.valueblocktradesscalecode", ftypes.UINT8, nil, nil, nil, "Applicable to the value of the block trades")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.value_short_selling_trades = ProtoField.new("Value Short Selling Trades", "gpw.bondspot.marketinformation.xdp.v6.8.valueshortsellingtrades", ftypes.UINT32, nil, nil, nil, "Field should be ignored")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.value_short_selling_trades_scale_code = ProtoField.new("Value Short Selling Trades Scale Code", "gpw.bondspot.marketinformation.xdp.v6.8.valueshortsellingtradesscalecode", ftypes.UINT8, nil, nil, nil, "Field should be ignored")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.vega = ProtoField.new("Vega", "gpw.bondspot.marketinformation.xdp.v6.8.vega", ftypes.UINT32, nil, nil, nil, "Value of vega indicator from the current session")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.vega_scale_code = ProtoField.new("Vega Scale Code", "gpw.bondspot.marketinformation.xdp.v6.8.vegascalecode", ftypes.UINT8, nil, nil, nil, "Applicable to the vega")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.volatility = ProtoField.new("Volatility", "gpw.bondspot.marketinformation.xdp.v6.8.volatility", ftypes.UINT32, nil, nil, nil, "Volatility to be calculated is based on the implied volatility (provided in field ImpliedVolatility) according to algorithm worked out by the WSE, which is available on the website: www.opcje.gpw.pl")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.volatility_scale_code = ProtoField.new("Volatility Scale Code", "gpw.bondspot.marketinformation.xdp.v6.8.volatilityscalecode", ftypes.UINT8, nil, nil, nil, "Applicable to the volatility")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.volume_block_trades = ProtoField.new("Volume Block Trades", "gpw.bondspot.marketinformation.xdp.v6.8.volumeblocktrades", ftypes.UINT32, nil, nil, nil, "The total turnover volume of block trades concluded on a particular instrument during the current trading session")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.volume_short_selling_trades = ProtoField.new("Volume Short Selling Trades", "gpw.bondspot.marketinformation.xdp.v6.8.volumeshortsellingtrades", ftypes.UINT32, nil, nil, nil, "Field should be ignored")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.vwap_blocktrade = ProtoField.new("Vwap Blocktrade", "gpw.bondspot.marketinformation.xdp.v6.8.vwapblocktrade", ftypes.UINT32, nil, nil, nil, "Volume weighted average price of block trades for a particular instrument during a particular trading session, calculated according the following algorithm: ( TCS trade price * TCS trade volume ) /  (TCS trade volume) If no block trades were concluded during the trading session, the field is completed with zeros")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.vwap_blocktrade_scale_code = ProtoField.new("Vwap Blocktrade Scale Code", "gpw.bondspot.marketinformation.xdp.v6.8.vwapblocktradescalecode", ftypes.UINT8, nil, nil, nil, "Applicable to the VWAP block trade")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.warrant_threshold_max = ProtoField.new("Warrant Threshold Max", "gpw.bondspot.marketinformation.xdp.v6.8.warrantthresholdmax", ftypes.UINT32, nil, nil, nil, "Maximum threshold for the warrant underlying")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.warrant_threshold_max_scale_code = ProtoField.new("Warrant Threshold Max Scale Code", "gpw.bondspot.marketinformation.xdp.v6.8.warrantthresholdmaxscalecode", ftypes.UINT8, nil, nil, nil, "To be combined with WarrantThresholdMax")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.warrant_threshold_min = ProtoField.new("Warrant Threshold Min", "gpw.bondspot.marketinformation.xdp.v6.8.warrantthresholdmin", ftypes.UINT32, nil, nil, nil, "Minimum threshold for the warrant underlying")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.warrant_threshold_min_scale_code = ProtoField.new("Warrant Threshold Min Scale Code", "gpw.bondspot.marketinformation.xdp.v6.8.warrantthresholdminscalecode", ftypes.UINT8, nil, nil, nil, "To be combined with WarrantThresholdMin")

-- Gpw BondSpot MarketInformation Xdp 6.8 Framing
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.message = ProtoField.new("Message", "gpw.bondspot.marketinformation.xdp.v6.8.message", ftypes.STRING)
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.message_header = ProtoField.new("Message Header", "gpw.bondspot.marketinformation.xdp.v6.8.messageheader", ftypes.STRING)
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.packet = ProtoField.new("Packet", "gpw.bondspot.marketinformation.xdp.v6.8.packet", ftypes.STRING, nil, nil, nil, "Gpw Xdp Udp Packet")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.packet_header = ProtoField.new("Packet Header", "gpw.bondspot.marketinformation.xdp.v6.8.packetheader", ftypes.STRING, nil, nil, nil, "All messages are preceded by a common packet header format, which section 1.1 states for every Market Information message")

-- Gpw BondSpot MarketInformation 6.8 Application Messages
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.class_state_change_message = ProtoField.new("Class State Change Message", "gpw.bondspot.marketinformation.xdp.v6.8.classstatechangemessage", ftypes.STRING, nil, nil, nil, "The Class State Change message indicates a change in the state of a class")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.collars_message = ProtoField.new("Collars Message", "gpw.bondspot.marketinformation.xdp.v6.8.collarsmessage", ftypes.STRING, nil, nil, nil, "A Collars message informs Clients of modifications in authorized price fluctuations for an instrument")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.end_referential_message = ProtoField.new("End Referential Message", "gpw.bondspot.marketinformation.xdp.v6.8.endreferentialmessage", ftypes.STRING, nil, nil, nil, "The End referential message is sent to signal the end of transmission of the Instrument Reference Data Flow")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.mail_message = ProtoField.new("Mail Message", "gpw.bondspot.marketinformation.xdp.v6.8.mailmessage", ftypes.STRING, nil, nil, nil, "This message supplies a part or a complete electronic message (E-mail), in order to inform members and rebroadcasting members about quotation conditions on a given listed instrument or a set of listed instruments or otherwise about a technical problem")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.referential_message = ProtoField.new("Referential Message", "gpw.bondspot.marketinformation.xdp.v6.8.referentialmessage", ftypes.STRING, nil, nil, nil, "The referential message indicates the main characteristics of a listed instrument:  Characteristics of the instrument itself  Trading characteristics of the instrument  Previous trading day price")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.session_summary_message = ProtoField.new("Session Summary Message", "gpw.bondspot.marketinformation.xdp.v6.8.sessionsummarymessage", ftypes.STRING, nil, nil, nil, "This message contains statistical data")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.session_timetable_message = ProtoField.new("Session Timetable Message", "gpw.bondspot.marketinformation.xdp.v6.8.sessiontimetablemessage", ftypes.STRING, nil, nil, nil, "The session timetable message indicates the timetable listing all the states changes of a Class for the current trading day")
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.start_referential_message = ProtoField.new("Start Referential Message", "gpw.bondspot.marketinformation.xdp.v6.8.startreferentialmessage", ftypes.STRING, nil, nil, nil, "The Start referential message is sent to signal the start of transmission of the Instrument Reference Data Flow")

-- Gpw BondSpot MarketInformation Xdp 6.8 Generated Fields
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.class_phase_index = ProtoField.new("Class Phase Index", "gpw.bondspot.marketinformation.xdp.v6.8.classphaseindex", ftypes.UINT16)
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.depositary_list_index = ProtoField.new("Depositary List Index", "gpw.bondspot.marketinformation.xdp.v6.8.depositarylistindex", ftypes.UINT16)
omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.message_index = ProtoField.new("Message Index", "gpw.bondspot.marketinformation.xdp.v6.8.messageindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_gpw_bondspot_marketinformation_xdp_v6_8.experts.undecoded = ProtoExpert.new("gpw.bondspot.marketinformation.xdp.v6.8.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_gpw_bondspot_marketinformation_xdp_v6_8.experts.trailing_bytes = ProtoExpert.new("gpw.bondspot.marketinformation.xdp.v6.8.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_gpw_bondspot_marketinformation_xdp_v6_8.experts.message_size_too_small = ProtoExpert.new("gpw.bondspot.marketinformation.xdp.v6.8.messagesizetoosmall", "Message Size too small to reach the end of its Message Header", expert.group.MALFORMED, expert.severity.ERROR)
omi_gpw_bondspot_marketinformation_xdp_v6_8.experts.uncounted = ProtoExpert.new("gpw.bondspot.marketinformation.xdp.v6.8.uncounted", "Bytes remain past the entries the count states", expert.group.PROTOCOL, expert.severity.WARN)

-----------------------------------------------------------------------
-- Gpw BondSpot MarketInformation Xdp 6.8 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "Time of Day", 1 },
  { 3, "DateTime Local", 2 },
  { 4, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
gpw_bondspot_marketinformation_xdp_v6_8.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Gpw BondSpot MarketInformation Xdp 6.8 Element Dissection Options
show.repeating_groups = true
show.application_messages = true
show.structs = true
show.headers = true
show.padding = false
show.indexes = true

-- Register Gpw BondSpot MarketInformation Xdp 6.8 Show Options
omi_gpw_bondspot_marketinformation_xdp_v6_8.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_gpw_bondspot_marketinformation_xdp_v6_8.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_gpw_bondspot_marketinformation_xdp_v6_8.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_gpw_bondspot_marketinformation_xdp_v6_8.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_gpw_bondspot_marketinformation_xdp_v6_8.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_gpw_bondspot_marketinformation_xdp_v6_8.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_gpw_bondspot_marketinformation_xdp_v6_8.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_gpw_bondspot_marketinformation_xdp_v6_8.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_gpw_bondspot_marketinformation_xdp_v6_8.prefs.show_application_messages then
    show.application_messages = omi_gpw_bondspot_marketinformation_xdp_v6_8.prefs.show_application_messages
  end
  if show.headers ~= omi_gpw_bondspot_marketinformation_xdp_v6_8.prefs.show_headers then
    show.headers = omi_gpw_bondspot_marketinformation_xdp_v6_8.prefs.show_headers
  end
  if show.padding ~= omi_gpw_bondspot_marketinformation_xdp_v6_8.prefs.show_padding then
    show.padding = omi_gpw_bondspot_marketinformation_xdp_v6_8.prefs.show_padding
  end
  if show.repeating_groups ~= omi_gpw_bondspot_marketinformation_xdp_v6_8.prefs.show_repeating_groups then
    show.repeating_groups = omi_gpw_bondspot_marketinformation_xdp_v6_8.prefs.show_repeating_groups
  end
  if show.structs ~= omi_gpw_bondspot_marketinformation_xdp_v6_8.prefs.show_structs then
    show.structs = omi_gpw_bondspot_marketinformation_xdp_v6_8.prefs.show_structs
  end
  if show.indexes ~= omi_gpw_bondspot_marketinformation_xdp_v6_8.prefs.show_indexes then
    show.indexes = omi_gpw_bondspot_marketinformation_xdp_v6_8.prefs.show_indexes
  end
  if gpw_bondspot_marketinformation_xdp_v6_8.timestamp_format ~= omi_gpw_bondspot_marketinformation_xdp_v6_8.prefs.timestamp_format then
    gpw_bondspot_marketinformation_xdp_v6_8.timestamp_format = omi_gpw_bondspot_marketinformation_xdp_v6_8.prefs.timestamp_format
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


-- Zlib decompression: wireshark built in inflate (uncompress_zlib from 4.4, uncompress before)
local function zlib_decompress(range)
  local ok, decompressed = pcall(function() return range:uncompress_zlib("Decompressed") end)

  if ok then
    return decompressed
  end

  return range:uncompress("Decompressed")
end
-- Mark a sized group whose fields read past its end; raise any other failure as it was
local function undecoded(failure, parent, expert, text)
  if not string.find(tostring(failure), "Range is out of bounds", 1, true) then
    error(failure, 0)
  end

  parent:add_proto_expert_info(expert, text)
end
-----------------------------------------------------------------------
-- Gpw BondSpot MarketInformation Xdp 6.8 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Accumulated Interest: Accumulated interest on the bonds or for mortgage-backed bonds on the day
-- of settling the transaction

gpw_bondspot_marketinformation_xdp_v6_8.accumulated_interest = {}

-- Size: Accumulated Interest
gpw_bondspot_marketinformation_xdp_v6_8.accumulated_interest.size = 4

-- Parse: Accumulated Interest
gpw_bondspot_marketinformation_xdp_v6_8.accumulated_interest.parse = TvbRange.uint

-- Display: Accumulated Interest
gpw_bondspot_marketinformation_xdp_v6_8.accumulated_interest.display = function(value)
  return "Accumulated Interest: "..value
end

-- Dissect: Accumulated Interest
gpw_bondspot_marketinformation_xdp_v6_8.accumulated_interest.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.accumulated_interest.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.accumulated_interest.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.accumulated_interest.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.accumulated_interest, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Accumulated Interest Scale Code: Applicable to the accumulated interest

gpw_bondspot_marketinformation_xdp_v6_8.accumulated_interest_scale_code = {}

-- Size: Accumulated Interest Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.accumulated_interest_scale_code.size = 1

-- Parse: Accumulated Interest Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.accumulated_interest_scale_code.parse = TvbRange.uint

-- Display: Accumulated Interest Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.accumulated_interest_scale_code.display = function(value)
  return "Accumulated Interest Scale Code: "..value
end

-- Dissect: Accumulated Interest Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.accumulated_interest_scale_code.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.accumulated_interest_scale_code.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.accumulated_interest_scale_code.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.accumulated_interest_scale_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.accumulated_interest_scale_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Algo: Indicates which algorithm is used

gpw_bondspot_marketinformation_xdp_v6_8.algo = {}

-- Size: Algo
gpw_bondspot_marketinformation_xdp_v6_8.algo.size = 1

-- Parse: Algo
gpw_bondspot_marketinformation_xdp_v6_8.algo.parse = TvbRange.string

-- Display: Algo
gpw_bondspot_marketinformation_xdp_v6_8.algo.labels = {
  ["F"] = "Algo: Fifo (F)",
  ["O"] = "Algo: Fifo Origin (O)",
}

gpw_bondspot_marketinformation_xdp_v6_8.algo.display = function(value)
  return gpw_bondspot_marketinformation_xdp_v6_8.algo.labels[value] or "Algo: Unknown("..value..")"
end

-- Dissect: Algo
gpw_bondspot_marketinformation_xdp_v6_8.algo.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.algo.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.algo.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.algo.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.algo, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auth Shares: Not used

gpw_bondspot_marketinformation_xdp_v6_8.auth_shares = {}

-- Size: Auth Shares
gpw_bondspot_marketinformation_xdp_v6_8.auth_shares.size = 8

-- Parse: Auth Shares
gpw_bondspot_marketinformation_xdp_v6_8.auth_shares.parse = TvbRange.uint64

-- Display: Auth Shares
gpw_bondspot_marketinformation_xdp_v6_8.auth_shares.display = function(value)
  return "Auth Shares: "..value
end

-- Dissect: Auth Shares
gpw_bondspot_marketinformation_xdp_v6_8.auth_shares.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.auth_shares.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.auth_shares.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.auth_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.auth_shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Average Weighted Price: The average weighted by the trading volume price of concluding the
-- transaction for a particular instrument during a particular stock exchange session

gpw_bondspot_marketinformation_xdp_v6_8.average_weighted_price = {}

-- Size: Average Weighted Price
gpw_bondspot_marketinformation_xdp_v6_8.average_weighted_price.size = 4

-- Parse: Average Weighted Price
gpw_bondspot_marketinformation_xdp_v6_8.average_weighted_price.parse = TvbRange.uint

-- Display: Average Weighted Price
gpw_bondspot_marketinformation_xdp_v6_8.average_weighted_price.display = function(value)
  return "Average Weighted Price: "..value
end

-- Dissect: Average Weighted Price
gpw_bondspot_marketinformation_xdp_v6_8.average_weighted_price.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.average_weighted_price.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.average_weighted_price.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.average_weighted_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.average_weighted_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Average Weighted Price Scale Code: Applicable to the average weighted price

gpw_bondspot_marketinformation_xdp_v6_8.average_weighted_price_scale_code = {}

-- Size: Average Weighted Price Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.average_weighted_price_scale_code.size = 1

-- Parse: Average Weighted Price Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.average_weighted_price_scale_code.parse = TvbRange.uint

-- Display: Average Weighted Price Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.average_weighted_price_scale_code.display = function(value)
  return "Average Weighted Price Scale Code: "..value
end

-- Dissect: Average Weighted Price Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.average_weighted_price_scale_code.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.average_weighted_price_scale_code.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.average_weighted_price_scale_code.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.average_weighted_price_scale_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.average_weighted_price_scale_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bic Depositary: Identifies the depository organization for the shares of an instrument, or when
-- the same organization manages several systems, this item identifies the relevant settlement
-- system for settling trades on a given listed security

gpw_bondspot_marketinformation_xdp_v6_8.bic_depositary = {}

-- Size: Bic Depositary
gpw_bondspot_marketinformation_xdp_v6_8.bic_depositary.size = 11

-- Display: Bic Depositary
gpw_bondspot_marketinformation_xdp_v6_8.bic_depositary.display = function(value)
  return "Bic Depositary: "..value
end

-- Dissect: Bic Depositary
gpw_bondspot_marketinformation_xdp_v6_8.bic_depositary.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.bic_depositary.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = gpw_bondspot_marketinformation_xdp_v6_8.bic_depositary.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.bic_depositary, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Size: Size of a normal block

gpw_bondspot_marketinformation_xdp_v6_8.block_size = {}

-- Size: Block Size
gpw_bondspot_marketinformation_xdp_v6_8.block_size.size = 4

-- Parse: Block Size
gpw_bondspot_marketinformation_xdp_v6_8.block_size.parse = TvbRange.uint

-- Display: Block Size
gpw_bondspot_marketinformation_xdp_v6_8.block_size.display = function(value)
  return "Block Size: "..value
end

-- Dissect: Block Size
gpw_bondspot_marketinformation_xdp_v6_8.block_size.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.block_size.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.block_size.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.block_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.block_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Trades Number: The total number of block trades concluded on a particular instrument during
-- the current trading session

gpw_bondspot_marketinformation_xdp_v6_8.block_trades_number = {}

-- Size: Block Trades Number
gpw_bondspot_marketinformation_xdp_v6_8.block_trades_number.size = 4

-- Parse: Block Trades Number
gpw_bondspot_marketinformation_xdp_v6_8.block_trades_number.parse = TvbRange.uint

-- Display: Block Trades Number
gpw_bondspot_marketinformation_xdp_v6_8.block_trades_number.display = function(value)
  return "Block Trades Number: "..value
end

-- Dissect: Block Trades Number
gpw_bondspot_marketinformation_xdp_v6_8.block_trades_number.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.block_trades_number.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.block_trades_number.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.block_trades_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.block_trades_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cfi: Classification code of a financial instrument defined by the ISO- 10962 standard

gpw_bondspot_marketinformation_xdp_v6_8.cfi = {}

-- Size: Cfi
gpw_bondspot_marketinformation_xdp_v6_8.cfi.size = 6

-- Display: Cfi
gpw_bondspot_marketinformation_xdp_v6_8.cfi.display = function(value)
  return "Cfi: "..value
end

-- Dissect: Cfi
gpw_bondspot_marketinformation_xdp_v6_8.cfi.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.cfi.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = gpw_bondspot_marketinformation_xdp_v6_8.cfi.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.cfi, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Class Phase Number: Indicates the number of class phases

gpw_bondspot_marketinformation_xdp_v6_8.class_phase_number = {}

-- Size: Class Phase Number
gpw_bondspot_marketinformation_xdp_v6_8.class_phase_number.size = 2

-- Parse: Class Phase Number
gpw_bondspot_marketinformation_xdp_v6_8.class_phase_number.parse = TvbRange.uint

-- Display: Class Phase Number
gpw_bondspot_marketinformation_xdp_v6_8.class_phase_number.display = function(value)
  return "Class Phase Number: "..value
end

-- Dissect: Class Phase Number
gpw_bondspot_marketinformation_xdp_v6_8.class_phase_number.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.class_phase_number.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.class_phase_number.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.class_phase_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.class_phase_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Class State: Class status representing the current trading market phase for instruments belonging
-- to that class and whose status is inherited

gpw_bondspot_marketinformation_xdp_v6_8.class_state = {}

-- Size: Class State
gpw_bondspot_marketinformation_xdp_v6_8.class_state.size = 4

-- Display: Class State
gpw_bondspot_marketinformation_xdp_v6_8.class_state.display = function(value)
  if value == "EAMO" then
    return "Class State: Early Monitoring (EAMO)"
  end
  if value == "COCA" then
    return "Class State: Core Call (COCA)"
  end
  if value == "COAU" then
    return "Class State: Core Auction (COAU)"
  end
  if value == "COCO" then
    return "Class State: Core Continuous (COCO)"
  end
  if value == "CLCA" then
    return "Class State: Closing Call (CLCA)"
  end
  if value == "CLAU" then
    return "Class State: Closing Auction (CLAU)"
  end
  if value == "LTAL" then
    return "Class State: Late Trading At Last (LTAL)"
  end
  if value == "CTAL" then
    return "Class State: Core Trading At Last (CTAL)"
  end
  if value == "COMO" then
    return "Class State: Core Monitoring (COMO)"
  end
  if value == "LAMO" then
    return "Class State: Late Monitoring (LAMO)"
  end
  if value == "HALT" then
    return "Class State: Halted Listed For The Class State Of The 523 Mail Message (HALT)"
  end
  if value == "CLSD" then
    return "Class State: Closed (CLSD)"
  end
  if value == "" then
    return "Class State: Inactive Class Phase Listed For The Class State Of The 539 Session Timetable Message (<whitespace>)"
  end

  return "Class State: Unknown("..value..")"
end

-- Dissect: Class State
gpw_bondspot_marketinformation_xdp_v6_8.class_state.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.class_state.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = gpw_bondspot_marketinformation_xdp_v6_8.class_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.class_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Class State Time: Indicates the start time of the class phase, format HHMM

gpw_bondspot_marketinformation_xdp_v6_8.class_state_time = {}

-- Size: Class State Time
gpw_bondspot_marketinformation_xdp_v6_8.class_state_time.size = 4

-- Display: Class State Time
gpw_bondspot_marketinformation_xdp_v6_8.class_state_time.display = function(value)
  if #value < 4 then
    return "Class State Time: "..value
  end

  local hour = value:sub(1, 2)
  local minute = value:sub(3, 4)

  if minute:match("^%s*$") then
    return "Class State Time: "..hour
  end

  return "Class State Time: "..hour..":"..minute
end

-- Dissect: Class State Time
gpw_bondspot_marketinformation_xdp_v6_8.class_state_time.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.class_state_time.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = gpw_bondspot_marketinformation_xdp_v6_8.class_state_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.class_state_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Closing Price: Single-price quotation: Single-price determined at the last fixing during a
-- particular session

gpw_bondspot_marketinformation_xdp_v6_8.closing_price = {}

-- Size: Closing Price
gpw_bondspot_marketinformation_xdp_v6_8.closing_price.size = 4

-- Parse: Closing Price
gpw_bondspot_marketinformation_xdp_v6_8.closing_price.parse = TvbRange.uint

-- Display: Closing Price
gpw_bondspot_marketinformation_xdp_v6_8.closing_price.display = function(value)
  return "Closing Price: "..value
end

-- Dissect: Closing Price
gpw_bondspot_marketinformation_xdp_v6_8.closing_price.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.closing_price.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.closing_price.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.closing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.closing_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Closing Price Scale Code: Applicable to the closing price

gpw_bondspot_marketinformation_xdp_v6_8.closing_price_scale_code = {}

-- Size: Closing Price Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.closing_price_scale_code.size = 1

-- Parse: Closing Price Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.closing_price_scale_code.parse = TvbRange.uint

-- Display: Closing Price Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.closing_price_scale_code.display = function(value)
  return "Closing Price Scale Code: "..value
end

-- Dissect: Closing Price Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.closing_price_scale_code.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.closing_price_scale_code.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.closing_price_scale_code.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.closing_price_scale_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.closing_price_scale_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Collar Type: Defines the type of collars

gpw_bondspot_marketinformation_xdp_v6_8.collar_type = {}

-- Size: Collar Type
gpw_bondspot_marketinformation_xdp_v6_8.collar_type.size = 1

-- Parse: Collar Type
gpw_bondspot_marketinformation_xdp_v6_8.collar_type.parse = TvbRange.string

-- Display: Collar Type
gpw_bondspot_marketinformation_xdp_v6_8.collar_type.labels = {
  ["D"] = "Collar Type: Dynamic Collars (D)",
  ["S"] = "Collar Type: Static Thresholds (S)",
}

gpw_bondspot_marketinformation_xdp_v6_8.collar_type.display = function(value)
  return gpw_bondspot_marketinformation_xdp_v6_8.collar_type.labels[value] or "Collar Type: Unknown("..value..")"
end

-- Dissect: Collar Type
gpw_bondspot_marketinformation_xdp_v6_8.collar_type.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.collar_type.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.collar_type.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.collar_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.collar_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Currency Coef: Change ratio coefficient of currency applied to instrument: Used in conjunction
-- with one of the change rate indicators in order to apply this coefficient to a currency among two
-- available currencies defined for the instrument: - Trading currency - Currency code of strike
-- price for Derivative Instrument The currency to which this coefficient will be applied depends on
-- just one of the two values set to the related indicators (defined below in the integrity
-- constraints)

gpw_bondspot_marketinformation_xdp_v6_8.currency_coef = {}

-- Size: Currency Coef
gpw_bondspot_marketinformation_xdp_v6_8.currency_coef.size = 4

-- Parse: Currency Coef
gpw_bondspot_marketinformation_xdp_v6_8.currency_coef.parse = TvbRange.uint

-- Display: Currency Coef
gpw_bondspot_marketinformation_xdp_v6_8.currency_coef.display = function(value)
  return "Currency Coef: "..value
end

-- Dissect: Currency Coef
gpw_bondspot_marketinformation_xdp_v6_8.currency_coef.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.currency_coef.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.currency_coef.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.currency_coef.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.currency_coef, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Currency Coef Scale Code: To be combined with CurrencyCoef Not used

gpw_bondspot_marketinformation_xdp_v6_8.currency_coef_scale_code = {}

-- Size: Currency Coef Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.currency_coef_scale_code.size = 1

-- Parse: Currency Coef Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.currency_coef_scale_code.parse = TvbRange.uint

-- Display: Currency Coef Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.currency_coef_scale_code.display = function(value)
  return "Currency Coef Scale Code: "..value
end

-- Dissect: Currency Coef Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.currency_coef_scale_code.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.currency_coef_scale_code.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.currency_coef_scale_code.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.currency_coef_scale_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.currency_coef_scale_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Currency Price: The field contains the currency price from the Stock Exchange trading session day

gpw_bondspot_marketinformation_xdp_v6_8.currency_price = {}

-- Size: Currency Price
gpw_bondspot_marketinformation_xdp_v6_8.currency_price.size = 4

-- Parse: Currency Price
gpw_bondspot_marketinformation_xdp_v6_8.currency_price.parse = TvbRange.uint

-- Display: Currency Price
gpw_bondspot_marketinformation_xdp_v6_8.currency_price.display = function(value)
  return "Currency Price: "..value
end

-- Dissect: Currency Price
gpw_bondspot_marketinformation_xdp_v6_8.currency_price.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.currency_price.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.currency_price.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.currency_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.currency_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Currency Price Scale Code: Applicable to the currency price

gpw_bondspot_marketinformation_xdp_v6_8.currency_price_scale_code = {}

-- Size: Currency Price Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.currency_price_scale_code.size = 1

-- Parse: Currency Price Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.currency_price_scale_code.parse = TvbRange.uint

-- Display: Currency Price Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.currency_price_scale_code.display = function(value)
  return "Currency Price Scale Code: "..value
end

-- Dissect: Currency Price Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.currency_price_scale_code.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.currency_price_scale_code.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.currency_price_scale_code.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.currency_price_scale_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.currency_price_scale_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Date: Stock Exchange date (YYYYMMDD)

gpw_bondspot_marketinformation_xdp_v6_8.date = {}

-- Size: Date
gpw_bondspot_marketinformation_xdp_v6_8.date.size = 4

-- Parse: Date
gpw_bondspot_marketinformation_xdp_v6_8.date.parse = TvbRange.uint

-- Display: Date
gpw_bondspot_marketinformation_xdp_v6_8.date.display = function(value)
  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Date
gpw_bondspot_marketinformation_xdp_v6_8.date.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.date.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.date.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Date Of Last Trade: Not Available

gpw_bondspot_marketinformation_xdp_v6_8.date_of_last_trade = {}

-- Size: Date Of Last Trade
gpw_bondspot_marketinformation_xdp_v6_8.date_of_last_trade.size = 8

-- Display: Date Of Last Trade
gpw_bondspot_marketinformation_xdp_v6_8.date_of_last_trade.display = function(value)
  return "Date Of Last Trade: "..value
end

-- Dissect: Date Of Last Trade
gpw_bondspot_marketinformation_xdp_v6_8.date_of_last_trade.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.date_of_last_trade.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = gpw_bondspot_marketinformation_xdp_v6_8.date_of_last_trade.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.date_of_last_trade, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Delivery Flag: Indicates delivery method, and a client reads it to determine whether the packet
-- is ZliB compressed

gpw_bondspot_marketinformation_xdp_v6_8.delivery_flag = {}

-- Size: Delivery Flag
gpw_bondspot_marketinformation_xdp_v6_8.delivery_flag.size = 1

-- Parse: Delivery Flag
gpw_bondspot_marketinformation_xdp_v6_8.delivery_flag.parse = TvbRange.uint

-- Display: Delivery Flag
gpw_bondspot_marketinformation_xdp_v6_8.delivery_flag.labels = {
  [0] = "Delivery Flag: Real Time Message Uncompressed (0)",
  [2] = "Delivery Flag: Retransmission Message Uncompressed (2)",
  [16] = "Delivery Flag: Real Time Message Zlib Compressed (16)",
  [17] = "Delivery Flag: Refresh Message Zlib Compressed (17)",
  [18] = "Delivery Flag: Retransmission Message Compressed (18)",
}

gpw_bondspot_marketinformation_xdp_v6_8.delivery_flag.display = function(value)
  return gpw_bondspot_marketinformation_xdp_v6_8.delivery_flag.labels[value] or "Delivery Flag: Unknown("..value..")"
end

-- Dissect: Delivery Flag
gpw_bondspot_marketinformation_xdp_v6_8.delivery_flag.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.delivery_flag.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.delivery_flag.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.delivery_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.delivery_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Delivery Type: Indicates the type of delivery for a derivatives instrument only (otherwise left
-- blank i.e

gpw_bondspot_marketinformation_xdp_v6_8.delivery_type = {}

-- Size: Delivery Type
gpw_bondspot_marketinformation_xdp_v6_8.delivery_type.size = 1

-- Display: Delivery Type
gpw_bondspot_marketinformation_xdp_v6_8.delivery_type.labels = {
  ["C"] = "Delivery Type: Cash Settlement (C)",
  ["P"] = "Delivery Type: Physical Delivery (P)",
}

gpw_bondspot_marketinformation_xdp_v6_8.delivery_type.display = function(value)
  return gpw_bondspot_marketinformation_xdp_v6_8.delivery_type.labels[value] or "Delivery Type: Unknown("..value..")"
end

-- Dissect: Delivery Type
gpw_bondspot_marketinformation_xdp_v6_8.delivery_type.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.delivery_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = gpw_bondspot_marketinformation_xdp_v6_8.delivery_type.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Delivery Type: No Value"
  end

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.delivery_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Delta: Value of Delta indicator from the current session

gpw_bondspot_marketinformation_xdp_v6_8.delta = {}

-- Size: Delta
gpw_bondspot_marketinformation_xdp_v6_8.delta.size = 4

-- Parse: Delta
gpw_bondspot_marketinformation_xdp_v6_8.delta.parse = TvbRange.uint

-- Display: Delta
gpw_bondspot_marketinformation_xdp_v6_8.delta.display = function(value)
  return "Delta: "..value
end

-- Dissect: Delta
gpw_bondspot_marketinformation_xdp_v6_8.delta.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.delta.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.delta.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.delta.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.delta, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Delta Scale Code: Applicable to the delta

gpw_bondspot_marketinformation_xdp_v6_8.delta_scale_code = {}

-- Size: Delta Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.delta_scale_code.size = 1

-- Parse: Delta Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.delta_scale_code.parse = TvbRange.uint

-- Display: Delta Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.delta_scale_code.display = function(value)
  return "Delta Scale Code: "..value
end

-- Dissect: Delta Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.delta_scale_code.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.delta_scale_code.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.delta_scale_code.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.delta_scale_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.delta_scale_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Depositary: A depository organization of the instrument, 5 characters padded with zeros. The
-- document gives Null - Not significant for an entry that is not populated, and '00000' - No
-- depository organization as a value of its own; its nulls are binary NULLs (page 2, All FILLERs in
-- XDP messages are filled with binary NULLs; page 31, blank (binary null))

gpw_bondspot_marketinformation_xdp_v6_8.depositary = {}

-- Size: Depositary
gpw_bondspot_marketinformation_xdp_v6_8.depositary.size = 5

-- Display: Depositary
gpw_bondspot_marketinformation_xdp_v6_8.depositary.display = function(value)
  if value == "00001" then
    return "Depositary: Kdpw (00001)"
  end
  if value == "00000" then
    return "Depositary: No Depository Organization (00000)"
  end
  if value == '' then
    return "Depositary: Not Significant"
  end

  -- Check if field has value
  if value == nil or value == '' then
    return "Depositary: Not Significant"
  end

  return "Depositary: Unknown("..value..")"
end

-- Dissect: Depositary
gpw_bondspot_marketinformation_xdp_v6_8.depositary.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.depositary.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = gpw_bondspot_marketinformation_xdp_v6_8.depositary.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Depositary: Not Significant"
  end

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.depositary, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Dividend: This field informs that the instruments are traded the first time after determining the
-- right to dividend

gpw_bondspot_marketinformation_xdp_v6_8.dividend = {}

-- Size: Dividend
gpw_bondspot_marketinformation_xdp_v6_8.dividend.size = 2

-- Display: Dividend
gpw_bondspot_marketinformation_xdp_v6_8.dividend.display = function(value)
  return "Dividend: "..value
end

-- Dissect: Dividend
gpw_bondspot_marketinformation_xdp_v6_8.dividend.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.dividend.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = gpw_bondspot_marketinformation_xdp_v6_8.dividend.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.dividend, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Dividend Rate: Dividend rate for the company is given on the basis of dividends paid by companies
-- being the base instrument for futures and options

gpw_bondspot_marketinformation_xdp_v6_8.dividend_rate = {}

-- Size: Dividend Rate
gpw_bondspot_marketinformation_xdp_v6_8.dividend_rate.size = 4

-- Parse: Dividend Rate
gpw_bondspot_marketinformation_xdp_v6_8.dividend_rate.parse = TvbRange.uint

-- Display: Dividend Rate
gpw_bondspot_marketinformation_xdp_v6_8.dividend_rate.display = function(value)
  return "Dividend Rate: "..value
end

-- Dissect: Dividend Rate
gpw_bondspot_marketinformation_xdp_v6_8.dividend_rate.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.dividend_rate.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.dividend_rate.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.dividend_rate.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.dividend_rate, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Dividend Rate Scale Code: Applicable to the dividend rate

gpw_bondspot_marketinformation_xdp_v6_8.dividend_rate_scale_code = {}

-- Size: Dividend Rate Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.dividend_rate_scale_code.size = 1

-- Parse: Dividend Rate Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.dividend_rate_scale_code.parse = TvbRange.uint

-- Display: Dividend Rate Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.dividend_rate_scale_code.display = function(value)
  return "Dividend Rate Scale Code: "..value
end

-- Dissect: Dividend Rate Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.dividend_rate_scale_code.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.dividend_rate_scale_code.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.dividend_rate_scale_code.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.dividend_rate_scale_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.dividend_rate_scale_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Eighth Reserved 1: For future use

gpw_bondspot_marketinformation_xdp_v6_8.eighth_reserved_1 = {}

-- Size: Eighth Reserved 1
gpw_bondspot_marketinformation_xdp_v6_8.eighth_reserved_1.size = 1

-- Parse: Eighth Reserved 1
gpw_bondspot_marketinformation_xdp_v6_8.eighth_reserved_1.parse = TvbRange.bytes

-- Display: Eighth Reserved 1
gpw_bondspot_marketinformation_xdp_v6_8.eighth_reserved_1.display = function(value)
  return "Eighth Reserved 1: "..value
end

-- Dissect: Eighth Reserved 1
gpw_bondspot_marketinformation_xdp_v6_8.eighth_reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.eighth_reserved_1.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.eighth_reserved_1.parse(range):tohex(false, " ")
  local display = gpw_bondspot_marketinformation_xdp_v6_8.eighth_reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.eighth_reserved_1, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- End Trading: End of trading date (YYYYMMDD)

gpw_bondspot_marketinformation_xdp_v6_8.end_trading = {}

-- Size: End Trading
gpw_bondspot_marketinformation_xdp_v6_8.end_trading.size = 4

-- Parse: End Trading
gpw_bondspot_marketinformation_xdp_v6_8.end_trading.parse = TvbRange.uint

-- Display: End Trading
gpw_bondspot_marketinformation_xdp_v6_8.end_trading.display = function(value)
  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("End Trading: %04d-%02d-%02d", year, month, day)
end

-- Dissect: End Trading
gpw_bondspot_marketinformation_xdp_v6_8.end_trading.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.end_trading.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.end_trading.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.end_trading.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.end_trading, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Date: Date of the last modification of the characteristics of the instrument except the
-- following ones (which are modified every day)

gpw_bondspot_marketinformation_xdp_v6_8.event_date = {}

-- Size: Event Date
gpw_bondspot_marketinformation_xdp_v6_8.event_date.size = 8

-- Display: Event Date
gpw_bondspot_marketinformation_xdp_v6_8.event_date.display = function(value)
  if #value < 8 then
    return "Event Date: "..value
  end

  return "Event Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Event Date
gpw_bondspot_marketinformation_xdp_v6_8.event_date.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.event_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = gpw_bondspot_marketinformation_xdp_v6_8.event_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.event_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exercise Type: Indicates the type of exercise for an option only (otherwise left blank i.e

gpw_bondspot_marketinformation_xdp_v6_8.exercise_type = {}

-- Size: Exercise Type
gpw_bondspot_marketinformation_xdp_v6_8.exercise_type.size = 1

-- Display: Exercise Type
gpw_bondspot_marketinformation_xdp_v6_8.exercise_type.labels = {
  ["A"] = "Exercise Type: American (A)",
  ["E"] = "Exercise Type: European (E)",
}

gpw_bondspot_marketinformation_xdp_v6_8.exercise_type.display = function(value)
  return gpw_bondspot_marketinformation_xdp_v6_8.exercise_type.labels[value] or "Exercise Type: Unknown("..value..")"
end

-- Dissect: Exercise Type
gpw_bondspot_marketinformation_xdp_v6_8.exercise_type.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.exercise_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = gpw_bondspot_marketinformation_xdp_v6_8.exercise_type.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Exercise Type: No Value"
  end

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.exercise_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expiry Date: Instrument expiry date

gpw_bondspot_marketinformation_xdp_v6_8.expiry_date = {}

-- Size: Expiry Date
gpw_bondspot_marketinformation_xdp_v6_8.expiry_date.size = 8

-- Display: Expiry Date
gpw_bondspot_marketinformation_xdp_v6_8.expiry_date.display = function(value)
  if #value < 8 then
    return "Expiry Date: "..value
  end

  return "Expiry Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Expiry Date
gpw_bondspot_marketinformation_xdp_v6_8.expiry_date.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.expiry_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = gpw_bondspot_marketinformation_xdp_v6_8.expiry_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.expiry_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Fifth Reserved 1: For future use

gpw_bondspot_marketinformation_xdp_v6_8.fifth_reserved_1 = {}

-- Size: Fifth Reserved 1
gpw_bondspot_marketinformation_xdp_v6_8.fifth_reserved_1.size = 1

-- Parse: Fifth Reserved 1
gpw_bondspot_marketinformation_xdp_v6_8.fifth_reserved_1.parse = TvbRange.bytes

-- Display: Fifth Reserved 1
gpw_bondspot_marketinformation_xdp_v6_8.fifth_reserved_1.display = function(value)
  return "Fifth Reserved 1: "..value
end

-- Dissect: Fifth Reserved 1
gpw_bondspot_marketinformation_xdp_v6_8.fifth_reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.fifth_reserved_1.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.fifth_reserved_1.parse(range):tohex(false, " ")
  local display = gpw_bondspot_marketinformation_xdp_v6_8.fifth_reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.fifth_reserved_1, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Financial Market Code: Not Used

gpw_bondspot_marketinformation_xdp_v6_8.financial_market_code = {}

-- Size: Financial Market Code
gpw_bondspot_marketinformation_xdp_v6_8.financial_market_code.size = 3

-- Display: Financial Market Code
gpw_bondspot_marketinformation_xdp_v6_8.financial_market_code.display = function(value)
  return "Financial Market Code: "..value
end

-- Dissect: Financial Market Code
gpw_bondspot_marketinformation_xdp_v6_8.financial_market_code.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.financial_market_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = gpw_bondspot_marketinformation_xdp_v6_8.financial_market_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.financial_market_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- First Settlement Date: Represents the first possible settlement date for a given instrument with
-- the instrument's depository

gpw_bondspot_marketinformation_xdp_v6_8.first_settlement_date = {}

-- Size: First Settlement Date
gpw_bondspot_marketinformation_xdp_v6_8.first_settlement_date.size = 8

-- Display: First Settlement Date
gpw_bondspot_marketinformation_xdp_v6_8.first_settlement_date.display = function(value)
  return "First Settlement Date: "..value
end

-- Dissect: First Settlement Date
gpw_bondspot_marketinformation_xdp_v6_8.first_settlement_date.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.first_settlement_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = gpw_bondspot_marketinformation_xdp_v6_8.first_settlement_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.first_settlement_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Fourth Reserved 1: For future use

gpw_bondspot_marketinformation_xdp_v6_8.fourth_reserved_1 = {}

-- Size: Fourth Reserved 1
gpw_bondspot_marketinformation_xdp_v6_8.fourth_reserved_1.size = 1

-- Parse: Fourth Reserved 1
gpw_bondspot_marketinformation_xdp_v6_8.fourth_reserved_1.parse = TvbRange.bytes

-- Display: Fourth Reserved 1
gpw_bondspot_marketinformation_xdp_v6_8.fourth_reserved_1.display = function(value)
  return "Fourth Reserved 1: "..value
end

-- Dissect: Fourth Reserved 1
gpw_bondspot_marketinformation_xdp_v6_8.fourth_reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.fourth_reserved_1.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.fourth_reserved_1.parse(range):tohex(false, " ")
  local display = gpw_bondspot_marketinformation_xdp_v6_8.fourth_reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.fourth_reserved_1, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Fourth Reserved 4: For future use

gpw_bondspot_marketinformation_xdp_v6_8.fourth_reserved_4 = {}

-- Size: Fourth Reserved 4
gpw_bondspot_marketinformation_xdp_v6_8.fourth_reserved_4.size = 4

-- Parse: Fourth Reserved 4
gpw_bondspot_marketinformation_xdp_v6_8.fourth_reserved_4.parse = TvbRange.bytes

-- Display: Fourth Reserved 4
gpw_bondspot_marketinformation_xdp_v6_8.fourth_reserved_4.display = function(value)
  return "Fourth Reserved 4: "..value
end

-- Dissect: Fourth Reserved 4
gpw_bondspot_marketinformation_xdp_v6_8.fourth_reserved_4.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.fourth_reserved_4.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.fourth_reserved_4.parse(range):tohex(false, " ")
  local display = gpw_bondspot_marketinformation_xdp_v6_8.fourth_reserved_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.fourth_reserved_4, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Gamma: Value of gamma indicator from the current session

gpw_bondspot_marketinformation_xdp_v6_8.gamma = {}

-- Size: Gamma
gpw_bondspot_marketinformation_xdp_v6_8.gamma.size = 4

-- Parse: Gamma
gpw_bondspot_marketinformation_xdp_v6_8.gamma.parse = TvbRange.uint

-- Display: Gamma
gpw_bondspot_marketinformation_xdp_v6_8.gamma.display = function(value)
  return "Gamma: "..value
end

-- Dissect: Gamma
gpw_bondspot_marketinformation_xdp_v6_8.gamma.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.gamma.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.gamma.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.gamma.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.gamma, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Gamma Scale Code: Applicable to the gamma

gpw_bondspot_marketinformation_xdp_v6_8.gamma_scale_code = {}

-- Size: Gamma Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.gamma_scale_code.size = 1

-- Parse: Gamma Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.gamma_scale_code.parse = TvbRange.uint

-- Display: Gamma Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.gamma_scale_code.display = function(value)
  return "Gamma Scale Code: "..value
end

-- Dissect: Gamma Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.gamma_scale_code.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.gamma_scale_code.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.gamma_scale_code.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.gamma_scale_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.gamma_scale_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- High Collar: Higher bound of the collar price range (To be calculated with the HighScaleCode)

gpw_bondspot_marketinformation_xdp_v6_8.high_collar = {}

-- Size: High Collar
gpw_bondspot_marketinformation_xdp_v6_8.high_collar.size = 4

-- Parse: High Collar
gpw_bondspot_marketinformation_xdp_v6_8.high_collar.parse = TvbRange.uint

-- Display: High Collar
gpw_bondspot_marketinformation_xdp_v6_8.high_collar.display = function(value)
  return "High Collar: "..value
end

-- Dissect: High Collar
gpw_bondspot_marketinformation_xdp_v6_8.high_collar.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.high_collar.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.high_collar.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.high_collar.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.high_collar, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- High Scale Code: To be combined with HighCollar

gpw_bondspot_marketinformation_xdp_v6_8.high_scale_code = {}

-- Size: High Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.high_scale_code.size = 1

-- Parse: High Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.high_scale_code.parse = TvbRange.uint

-- Display: High Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.high_scale_code.display = function(value)
  return "High Scale Code: "..value
end

-- Dissect: High Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.high_scale_code.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.high_scale_code.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.high_scale_code.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.high_scale_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.high_scale_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Icb: Identifies for a listed instrument, the economic subsector of the issuing company in the ICB
-- (Industry Classification Benchmark) classification

gpw_bondspot_marketinformation_xdp_v6_8.icb = {}

-- Size: Icb
gpw_bondspot_marketinformation_xdp_v6_8.icb.size = 4

-- Display: Icb
gpw_bondspot_marketinformation_xdp_v6_8.icb.display = function(value)
  return "Icb: "..value
end

-- Dissect: Icb
gpw_bondspot_marketinformation_xdp_v6_8.icb.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.icb.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = gpw_bondspot_marketinformation_xdp_v6_8.icb.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.icb, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Implied Volatility: Implied volatility of WIG 20 index calculated on the basis of the price of
-- the last transaction at the session for options on WIG 20 index with the use of Black-Scholes
-- option pricing model according to algorithm worked out by the WSE, which is available on the
-- website: www.opcje.gpw.pl

gpw_bondspot_marketinformation_xdp_v6_8.implied_volatility = {}

-- Size: Implied Volatility
gpw_bondspot_marketinformation_xdp_v6_8.implied_volatility.size = 4

-- Parse: Implied Volatility
gpw_bondspot_marketinformation_xdp_v6_8.implied_volatility.parse = TvbRange.uint

-- Display: Implied Volatility
gpw_bondspot_marketinformation_xdp_v6_8.implied_volatility.display = function(value)
  return "Implied Volatility: "..value
end

-- Dissect: Implied Volatility
gpw_bondspot_marketinformation_xdp_v6_8.implied_volatility.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.implied_volatility.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.implied_volatility.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.implied_volatility.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.implied_volatility, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Implied Volatility Scale Code: Applicable to the implied volatility

gpw_bondspot_marketinformation_xdp_v6_8.implied_volatility_scale_code = {}

-- Size: Implied Volatility Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.implied_volatility_scale_code.size = 1

-- Parse: Implied Volatility Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.implied_volatility_scale_code.parse = TvbRange.uint

-- Display: Implied Volatility Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.implied_volatility_scale_code.display = function(value)
  return "Implied Volatility Scale Code: "..value
end

-- Dissect: Implied Volatility Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.implied_volatility_scale_code.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.implied_volatility_scale_code.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.implied_volatility_scale_code.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.implied_volatility_scale_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.implied_volatility_scale_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Index Set Of Var Price Tick: When the instrument's tick is defined via a Variable Tick Table: The
-- key for the variable price tick table consists of two data items [the index for a set of variable
-- price ticks, the lowest value in a range of prices]. The index data item refers to a set of lines
-- in that table which make it possible to determine the price tick for an instrument, based on the
-- price range in which a given price for the instrument falls (i.e

gpw_bondspot_marketinformation_xdp_v6_8.index_set_of_var_price_tick = {}

-- Size: Index Set Of Var Price Tick
gpw_bondspot_marketinformation_xdp_v6_8.index_set_of_var_price_tick.size = 2

-- Display: Index Set Of Var Price Tick
gpw_bondspot_marketinformation_xdp_v6_8.index_set_of_var_price_tick.display = function(value)
  return "Index Set Of Var Price Tick: "..value
end

-- Dissect: Index Set Of Var Price Tick
gpw_bondspot_marketinformation_xdp_v6_8.index_set_of_var_price_tick.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.index_set_of_var_price_tick.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = gpw_bondspot_marketinformation_xdp_v6_8.index_set_of_var_price_tick.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.index_set_of_var_price_tick, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Indicator: This field indicates the start of the Referential flow

gpw_bondspot_marketinformation_xdp_v6_8.indicator = {}

-- Size: Indicator
gpw_bondspot_marketinformation_xdp_v6_8.indicator.size = 1

-- Parse: Indicator
gpw_bondspot_marketinformation_xdp_v6_8.indicator.parse = TvbRange.string

-- Display: Indicator
gpw_bondspot_marketinformation_xdp_v6_8.indicator.display = function(value)
  return "Indicator: "..value
end

-- Dissect: Indicator
gpw_bondspot_marketinformation_xdp_v6_8.indicator.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.indicator.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.indicator.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Industry Code: Not used

gpw_bondspot_marketinformation_xdp_v6_8.industry_code = {}

-- Size: Industry Code
gpw_bondspot_marketinformation_xdp_v6_8.industry_code.size = 4

-- Display: Industry Code
gpw_bondspot_marketinformation_xdp_v6_8.industry_code.display = function(value)
  return "Industry Code: "..value
end

-- Dissect: Industry Code
gpw_bondspot_marketinformation_xdp_v6_8.industry_code.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.industry_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = gpw_bondspot_marketinformation_xdp_v6_8.industry_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.industry_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Industry Text: Not used

gpw_bondspot_marketinformation_xdp_v6_8.industry_text = {}

-- Size: Industry Text
gpw_bondspot_marketinformation_xdp_v6_8.industry_text.size = 100

-- Display: Industry Text
gpw_bondspot_marketinformation_xdp_v6_8.industry_text.display = function(value)
  return "Industry Text: "..value
end

-- Dissect: Industry Text
gpw_bondspot_marketinformation_xdp_v6_8.industry_text.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.industry_text.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = gpw_bondspot_marketinformation_xdp_v6_8.industry_text.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.industry_text, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Category: Indicates to which category, the security belongs

gpw_bondspot_marketinformation_xdp_v6_8.instrument_category = {}

-- Size: Instrument Category
gpw_bondspot_marketinformation_xdp_v6_8.instrument_category.size = 1

-- Parse: Instrument Category
gpw_bondspot_marketinformation_xdp_v6_8.instrument_category.parse = TvbRange.string

-- Display: Instrument Category
gpw_bondspot_marketinformation_xdp_v6_8.instrument_category.labels = {
  ["A"] = "Instrument Category: Stock (A)",
  ["W"] = "Instrument Category: Warrant And Certificate (W)",
  ["T"] = "Instrument Category: Tracker (T)",
  ["I"] = "Instrument Category: Index (I)",
  ["F"] = "Instrument Category: Future (F)",
  ["X"] = "Instrument Category: Option (X)",
  ["Z"] = "Instrument Category: Bond Quoted On Information Fixing (Z)",
  ["O"] = "Instrument Category: Treasury Bills And Bonds Not Quoted On Information Fixing (O)",
}

gpw_bondspot_marketinformation_xdp_v6_8.instrument_category.display = function(value)
  return gpw_bondspot_marketinformation_xdp_v6_8.instrument_category.labels[value] or "Instrument Category: Unknown("..value..")"
end

-- Dissect: Instrument Category
gpw_bondspot_marketinformation_xdp_v6_8.instrument_category.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.instrument_category.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.instrument_category.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.instrument_category.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.instrument_category, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Code: ISIN Code, International Securities Identification Number, according to the
-- ISO-6166

gpw_bondspot_marketinformation_xdp_v6_8.instrument_code = {}

-- Size: Instrument Code
gpw_bondspot_marketinformation_xdp_v6_8.instrument_code.size = 12

-- Display: Instrument Code
gpw_bondspot_marketinformation_xdp_v6_8.instrument_code.display = function(value)
  return "Instrument Code: "..value
end

-- Dissect: Instrument Code
gpw_bondspot_marketinformation_xdp_v6_8.instrument_code.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.instrument_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = gpw_bondspot_marketinformation_xdp_v6_8.instrument_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.instrument_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Group Code: Class Identification

gpw_bondspot_marketinformation_xdp_v6_8.instrument_group_code = {}

-- Size: Instrument Group Code
gpw_bondspot_marketinformation_xdp_v6_8.instrument_group_code.size = 3

-- Display: Instrument Group Code
gpw_bondspot_marketinformation_xdp_v6_8.instrument_group_code.display = function(value)
  return "Instrument Group Code: "..value
end

-- Dissect: Instrument Group Code
gpw_bondspot_marketinformation_xdp_v6_8.instrument_group_code.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.instrument_group_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = gpw_bondspot_marketinformation_xdp_v6_8.instrument_group_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.instrument_group_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Group State: Not used

gpw_bondspot_marketinformation_xdp_v6_8.instrument_group_state = {}

-- Size: Instrument Group State
gpw_bondspot_marketinformation_xdp_v6_8.instrument_group_state.size = 1

-- Parse: Instrument Group State
gpw_bondspot_marketinformation_xdp_v6_8.instrument_group_state.parse = TvbRange.string

-- Display: Instrument Group State
gpw_bondspot_marketinformation_xdp_v6_8.instrument_group_state.display = function(value)
  return "Instrument Group State: "..value
end

-- Dissect: Instrument Group State
gpw_bondspot_marketinformation_xdp_v6_8.instrument_group_state.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.instrument_group_state.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.instrument_group_state.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.instrument_group_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.instrument_group_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Name: Instrument Name For instrument others than SHARES: Contains a short instrument
-- name (Formally known as mnemonic)

gpw_bondspot_marketinformation_xdp_v6_8.instrument_name = {}

-- Size: Instrument Name
gpw_bondspot_marketinformation_xdp_v6_8.instrument_name.size = 18

-- Display: Instrument Name
gpw_bondspot_marketinformation_xdp_v6_8.instrument_name.display = function(value)
  return "Instrument Name: "..value
end

-- Dissect: Instrument Name
gpw_bondspot_marketinformation_xdp_v6_8.instrument_name.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.instrument_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = gpw_bondspot_marketinformation_xdp_v6_8.instrument_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.instrument_name, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Interest Rate: Interest rate is determined on the basis of WIBOR/WIBID rates for each expiration
-- date of options and futures

gpw_bondspot_marketinformation_xdp_v6_8.interest_rate = {}

-- Size: Interest Rate
gpw_bondspot_marketinformation_xdp_v6_8.interest_rate.size = 4

-- Parse: Interest Rate
gpw_bondspot_marketinformation_xdp_v6_8.interest_rate.parse = TvbRange.uint

-- Display: Interest Rate
gpw_bondspot_marketinformation_xdp_v6_8.interest_rate.display = function(value)
  return "Interest Rate: "..value
end

-- Dissect: Interest Rate
gpw_bondspot_marketinformation_xdp_v6_8.interest_rate.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.interest_rate.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.interest_rate.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.interest_rate.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.interest_rate, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Interest Rate Scale Code: Applicable to the interest rate

gpw_bondspot_marketinformation_xdp_v6_8.interest_rate_scale_code = {}

-- Size: Interest Rate Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.interest_rate_scale_code.size = 1

-- Parse: Interest Rate Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.interest_rate_scale_code.parse = TvbRange.uint

-- Display: Interest Rate Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.interest_rate_scale_code.display = function(value)
  return "Interest Rate Scale Code: "..value
end

-- Dissect: Interest Rate Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.interest_rate_scale_code.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.interest_rate_scale_code.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.interest_rate_scale_code.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.interest_rate_scale_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.interest_rate_scale_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Interim Dividend Right: This field informs that the shares are traded the first time after
-- determining the interim dividend rights

gpw_bondspot_marketinformation_xdp_v6_8.interim_dividend_right = {}

-- Size: Interim Dividend Right
gpw_bondspot_marketinformation_xdp_v6_8.interim_dividend_right.size = 2

-- Display: Interim Dividend Right
gpw_bondspot_marketinformation_xdp_v6_8.interim_dividend_right.display = function(value)
  return "Interim Dividend Right: "..value
end

-- Dissect: Interim Dividend Right
gpw_bondspot_marketinformation_xdp_v6_8.interim_dividend_right.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.interim_dividend_right.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = gpw_bondspot_marketinformation_xdp_v6_8.interim_dividend_right.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.interim_dividend_right, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Issuing Country Code: Country code of location for the corporate headquarters of the company that
-- issued the instrument

gpw_bondspot_marketinformation_xdp_v6_8.issuing_country_code = {}

-- Size: Issuing Country Code
gpw_bondspot_marketinformation_xdp_v6_8.issuing_country_code.size = 3

-- Display: Issuing Country Code
gpw_bondspot_marketinformation_xdp_v6_8.issuing_country_code.display = function(value)
  return "Issuing Country Code: "..value
end

-- Dissect: Issuing Country Code
gpw_bondspot_marketinformation_xdp_v6_8.issuing_country_code.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.issuing_country_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = gpw_bondspot_marketinformation_xdp_v6_8.issuing_country_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.issuing_country_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Adj Price: Last traded price of the previous trading day after application of the adjustment
-- coefficient (To be calculated with the LastAdjPriceScaleCode)

gpw_bondspot_marketinformation_xdp_v6_8.last_adj_price = {}

-- Size: Last Adj Price
gpw_bondspot_marketinformation_xdp_v6_8.last_adj_price.size = 4

-- Parse: Last Adj Price
gpw_bondspot_marketinformation_xdp_v6_8.last_adj_price.parse = TvbRange.uint

-- Display: Last Adj Price
gpw_bondspot_marketinformation_xdp_v6_8.last_adj_price.display = function(value)
  return "Last Adj Price: "..value
end

-- Dissect: Last Adj Price
gpw_bondspot_marketinformation_xdp_v6_8.last_adj_price.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.last_adj_price.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.last_adj_price.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.last_adj_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.last_adj_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Adj Price Scale Code: To be combined with LastAdjPrice

gpw_bondspot_marketinformation_xdp_v6_8.last_adj_price_scale_code = {}

-- Size: Last Adj Price Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.last_adj_price_scale_code.size = 1

-- Parse: Last Adj Price Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.last_adj_price_scale_code.parse = TvbRange.uint

-- Display: Last Adj Price Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.last_adj_price_scale_code.display = function(value)
  return "Last Adj Price Scale Code: "..value
end

-- Dissect: Last Adj Price Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.last_adj_price_scale_code.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.last_adj_price_scale_code.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.last_adj_price_scale_code.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.last_adj_price_scale_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.last_adj_price_scale_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Trade Date: The date of execution of the last trade for the given instrument (YYYYMMDD)

gpw_bondspot_marketinformation_xdp_v6_8.last_trade_date = {}

-- Size: Last Trade Date
gpw_bondspot_marketinformation_xdp_v6_8.last_trade_date.size = 4

-- Parse: Last Trade Date
gpw_bondspot_marketinformation_xdp_v6_8.last_trade_date.parse = TvbRange.uint

-- Display: Last Trade Date
gpw_bondspot_marketinformation_xdp_v6_8.last_trade_date.display = function(value)
  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Last Trade Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Last Trade Date
gpw_bondspot_marketinformation_xdp_v6_8.last_trade_date.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.last_trade_date.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.last_trade_date.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.last_trade_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.last_trade_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Trade Price: The price of the last trade for given instrument

gpw_bondspot_marketinformation_xdp_v6_8.last_trade_price = {}

-- Size: Last Trade Price
gpw_bondspot_marketinformation_xdp_v6_8.last_trade_price.size = 4

-- Parse: Last Trade Price
gpw_bondspot_marketinformation_xdp_v6_8.last_trade_price.parse = TvbRange.uint

-- Display: Last Trade Price
gpw_bondspot_marketinformation_xdp_v6_8.last_trade_price.display = function(value)
  return "Last Trade Price: "..value
end

-- Dissect: Last Trade Price
gpw_bondspot_marketinformation_xdp_v6_8.last_trade_price.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.last_trade_price.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.last_trade_price.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.last_trade_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.last_trade_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Trade Price Scale Code: Applicable to the last trade price

gpw_bondspot_marketinformation_xdp_v6_8.last_trade_price_scale_code = {}

-- Size: Last Trade Price Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.last_trade_price_scale_code.size = 1

-- Parse: Last Trade Price Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.last_trade_price_scale_code.parse = TvbRange.uint

-- Display: Last Trade Price Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.last_trade_price_scale_code.display = function(value)
  return "Last Trade Price Scale Code: "..value
end

-- Dissect: Last Trade Price Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.last_trade_price_scale_code.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.last_trade_price_scale_code.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.last_trade_price_scale_code.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.last_trade_price_scale_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.last_trade_price_scale_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Liquidity Support Pge: The field informs if the company entered to Liquidity Support Programme

gpw_bondspot_marketinformation_xdp_v6_8.liquidity_support_pge = {}

-- Size: Liquidity Support Pge
gpw_bondspot_marketinformation_xdp_v6_8.liquidity_support_pge.size = 2

-- Display: Liquidity Support Pge
gpw_bondspot_marketinformation_xdp_v6_8.liquidity_support_pge.display = function(value)
  return "Liquidity Support Pge: "..value
end

-- Dissect: Liquidity Support Pge
gpw_bondspot_marketinformation_xdp_v6_8.liquidity_support_pge.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.liquidity_support_pge.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = gpw_bondspot_marketinformation_xdp_v6_8.liquidity_support_pge.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.liquidity_support_pge, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Local Name: Issuing company short name

gpw_bondspot_marketinformation_xdp_v6_8.local_name = {}

-- Size: Local Name
gpw_bondspot_marketinformation_xdp_v6_8.local_name.size = 30

-- Display: Local Name
gpw_bondspot_marketinformation_xdp_v6_8.local_name.display = function(value)
  return "Local Name: "..value
end

-- Dissect: Local Name
gpw_bondspot_marketinformation_xdp_v6_8.local_name.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.local_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = gpw_bondspot_marketinformation_xdp_v6_8.local_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.local_name, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lot Size: Expressed in number of shares or in an amount or a volume of the capital, of the lot
-- size

gpw_bondspot_marketinformation_xdp_v6_8.lot_size = {}

-- Size: Lot Size
gpw_bondspot_marketinformation_xdp_v6_8.lot_size.size = 8

-- Parse: Lot Size
gpw_bondspot_marketinformation_xdp_v6_8.lot_size.parse = TvbRange.uint64

-- Display: Lot Size
gpw_bondspot_marketinformation_xdp_v6_8.lot_size.display = function(value)
  return "Lot Size: "..value
end

-- Dissect: Lot Size
gpw_bondspot_marketinformation_xdp_v6_8.lot_size.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.lot_size.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.lot_size.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lot Size Scale Code: To be combined with LotSize

gpw_bondspot_marketinformation_xdp_v6_8.lot_size_scale_code = {}

-- Size: Lot Size Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.lot_size_scale_code.size = 1

-- Parse: Lot Size Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.lot_size_scale_code.parse = TvbRange.uint

-- Display: Lot Size Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.lot_size_scale_code.display = function(value)
  return "Lot Size Scale Code: "..value
end

-- Dissect: Lot Size Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.lot_size_scale_code.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.lot_size_scale_code.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.lot_size_scale_code.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.lot_size_scale_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.lot_size_scale_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Low Collar: Lower bound of the collar price range (To be calculated with the LowScaleCode)

gpw_bondspot_marketinformation_xdp_v6_8.low_collar = {}

-- Size: Low Collar
gpw_bondspot_marketinformation_xdp_v6_8.low_collar.size = 4

-- Parse: Low Collar
gpw_bondspot_marketinformation_xdp_v6_8.low_collar.parse = TvbRange.uint

-- Display: Low Collar
gpw_bondspot_marketinformation_xdp_v6_8.low_collar.display = function(value)
  return "Low Collar: "..value
end

-- Dissect: Low Collar
gpw_bondspot_marketinformation_xdp_v6_8.low_collar.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.low_collar.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.low_collar.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.low_collar.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.low_collar, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Low Scale Code: To be combined with LowCollar

gpw_bondspot_marketinformation_xdp_v6_8.low_scale_code = {}

-- Size: Low Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.low_scale_code.size = 1

-- Parse: Low Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.low_scale_code.parse = TvbRange.uint

-- Display: Low Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.low_scale_code.display = function(value)
  return "Low Scale Code: "..value
end

-- Dissect: Low Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.low_scale_code.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.low_scale_code.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.low_scale_code.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.low_scale_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.low_scale_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lower Liquidity: The field informs if the company was qualified to Lower Liquidity Space

gpw_bondspot_marketinformation_xdp_v6_8.lower_liquidity = {}

-- Size: Lower Liquidity
gpw_bondspot_marketinformation_xdp_v6_8.lower_liquidity.size = 1

-- Parse: Lower Liquidity
gpw_bondspot_marketinformation_xdp_v6_8.lower_liquidity.parse = TvbRange.string

-- Display: Lower Liquidity
gpw_bondspot_marketinformation_xdp_v6_8.lower_liquidity.display = function(value)
  return "Lower Liquidity: "..value
end

-- Dissect: Lower Liquidity
gpw_bondspot_marketinformation_xdp_v6_8.lower_liquidity.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.lower_liquidity.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.lower_liquidity.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.lower_liquidity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.lower_liquidity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Main Depositary: Identifies the default (or main) depository organisation of the instrument used
-- by priority for the settlement (e.g.: multi-listed instruments which have several depositories)

gpw_bondspot_marketinformation_xdp_v6_8.main_depositary = {}

-- Size: Main Depositary
gpw_bondspot_marketinformation_xdp_v6_8.main_depositary.size = 5

-- Display: Main Depositary
gpw_bondspot_marketinformation_xdp_v6_8.main_depositary.labels = {
  ["00001"] = "Main Depositary: Kdpw (00001)",
  ["00000"] = "Main Depositary: No Depository Organization (00000)",
}

gpw_bondspot_marketinformation_xdp_v6_8.main_depositary.display = function(value)
  return gpw_bondspot_marketinformation_xdp_v6_8.main_depositary.labels[value] or "Main Depositary: Unknown("..value..")"
end

-- Dissect: Main Depositary
gpw_bondspot_marketinformation_xdp_v6_8.main_depositary.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.main_depositary.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = gpw_bondspot_marketinformation_xdp_v6_8.main_depositary.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.main_depositary, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Marker Pct Change Price: The field contains the market of the percentage change of the instrument
-- closing price from the current session in relation to the reference price

gpw_bondspot_marketinformation_xdp_v6_8.marker_pct_change_price = {}

-- Size: Marker Pct Change Price
gpw_bondspot_marketinformation_xdp_v6_8.marker_pct_change_price.size = 1

-- Parse: Marker Pct Change Price
gpw_bondspot_marketinformation_xdp_v6_8.marker_pct_change_price.parse = TvbRange.string

-- Display: Marker Pct Change Price
gpw_bondspot_marketinformation_xdp_v6_8.marker_pct_change_price.display = function(value)
  if value == "+" then
    return "Marker Pct Change Price: Increase (+)"
  end
  if value == "-" then
    return "Marker Pct Change Price: Decrease (-)"
  end
  if value == " " then
    return "Marker Pct Change Price: No Change (<whitespace>)"
  end

  return "Marker Pct Change Price: Unknown("..value..")"
end

-- Dissect: Marker Pct Change Price
gpw_bondspot_marketinformation_xdp_v6_8.marker_pct_change_price.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.marker_pct_change_price.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.marker_pct_change_price.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.marker_pct_change_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.marker_pct_change_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market: Defines the market the instrument belongs to

gpw_bondspot_marketinformation_xdp_v6_8.market = {}

-- Size: Market
gpw_bondspot_marketinformation_xdp_v6_8.market.size = 1

-- Parse: Market
gpw_bondspot_marketinformation_xdp_v6_8.market.parse = TvbRange.string

-- Display: Market
gpw_bondspot_marketinformation_xdp_v6_8.market.labels = {
  ["P"] = "Market: Primary Market (P)",
  ["R"] = "Market: Parallel Market (R)",
  ["Z"] = "Market: New Connect Market Price Driven Market (Z)",
  ["C"] = "Market: New Connect Marketorder Driven Market (C)",
  ["O"] = "Market: Catalyst Regulated Market (O)",
  ["N"] = "Market: Catalyst Aso (N)",
}

gpw_bondspot_marketinformation_xdp_v6_8.market.display = function(value)
  return gpw_bondspot_marketinformation_xdp_v6_8.market.labels[value] or "Market: Unknown("..value..")"
end

-- Dissect: Market
gpw_bondspot_marketinformation_xdp_v6_8.market.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.market.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.market.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.market.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.market, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Feed Code: Not Available

gpw_bondspot_marketinformation_xdp_v6_8.market_feed_code = {}

-- Size: Market Feed Code
gpw_bondspot_marketinformation_xdp_v6_8.market_feed_code.size = 2

-- Display: Market Feed Code
gpw_bondspot_marketinformation_xdp_v6_8.market_feed_code.display = function(value)
  return "Market Feed Code: "..value
end

-- Dissect: Market Feed Code
gpw_bondspot_marketinformation_xdp_v6_8.market_feed_code.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.market_feed_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = gpw_bondspot_marketinformation_xdp_v6_8.market_feed_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.market_feed_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Indicator: Indicates the market regulations governing the market on which the security is
-- traded

gpw_bondspot_marketinformation_xdp_v6_8.market_indicator = {}

-- Size: Market Indicator
gpw_bondspot_marketinformation_xdp_v6_8.market_indicator.size = 1

-- Parse: Market Indicator
gpw_bondspot_marketinformation_xdp_v6_8.market_indicator.parse = TvbRange.uint

-- Display: Market Indicator
gpw_bondspot_marketinformation_xdp_v6_8.market_indicator.labels = {
  [0] = "Market Indicator: Not Used (0)",
}

gpw_bondspot_marketinformation_xdp_v6_8.market_indicator.display = function(value)
  return gpw_bondspot_marketinformation_xdp_v6_8.market_indicator.labels[value] or "Market Indicator: Unknown("..value..")"
end

-- Dissect: Market Indicator
gpw_bondspot_marketinformation_xdp_v6_8.market_indicator.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.market_indicator.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.market_indicator.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.market_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.market_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Segment

gpw_bondspot_marketinformation_xdp_v6_8.market_segment = {}

-- Size: Market Segment
gpw_bondspot_marketinformation_xdp_v6_8.market_segment.size = 2

-- Display: Market Segment
gpw_bondspot_marketinformation_xdp_v6_8.market_segment.labels = {
  ["NM"] = "Market Segment: Cash Normal Market (NM)",
  ["OT"] = "Market Segment: Cash Block Trading (OT)",
  ["TO"] = "Market Segment: Tender Offer (TO)",
  ["IP"] = "Market Segment: Ipo (IP)",
  ["IN"] = "Market Segment: Investment (IN)",
  ["LE"] = "Market Segment: Leverage (LE)",
  ["DN"] = "Market Segment: Derivatives Normal Market (DN)",
  ["DB"] = "Market Segment: Derivatives Block Trading (DB)",
  ["IX"] = "Market Segment: Wse Indices (IX)",
  ["BR"] = "Market Segment: Retail Market (BR)",
  ["BW"] = "Market Segment: Wholesale Market (BW)",
  ["BT"] = "Market Segment: Bond Spot Tbs Poland (BT)",
  ["BA"] = "Market Segment: Bond Spot Ats (BA)",
}

gpw_bondspot_marketinformation_xdp_v6_8.market_segment.display = function(value)
  return gpw_bondspot_marketinformation_xdp_v6_8.market_segment.labels[value] or "Market Segment: Unknown("..value..")"
end

-- Dissect: Market Segment
gpw_bondspot_marketinformation_xdp_v6_8.market_segment.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.market_segment.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = gpw_bondspot_marketinformation_xdp_v6_8.market_segment.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.market_segment, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Max Quantity: Maximum quantity allowed for orders on that instrument

gpw_bondspot_marketinformation_xdp_v6_8.max_quantity = {}

-- Size: Max Quantity
gpw_bondspot_marketinformation_xdp_v6_8.max_quantity.size = 4

-- Parse: Max Quantity
gpw_bondspot_marketinformation_xdp_v6_8.max_quantity.parse = TvbRange.uint

-- Display: Max Quantity
gpw_bondspot_marketinformation_xdp_v6_8.max_quantity.display = function(value)
  return "Max Quantity: "..value
end

-- Dissect: Max Quantity
gpw_bondspot_marketinformation_xdp_v6_8.max_quantity.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.max_quantity.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.max_quantity.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.max_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.max_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Max Value: Maximum order value allowed for orders on that instrument

gpw_bondspot_marketinformation_xdp_v6_8.max_value = {}

-- Size: Max Value
gpw_bondspot_marketinformation_xdp_v6_8.max_value.size = 8

-- Parse: Max Value
gpw_bondspot_marketinformation_xdp_v6_8.max_value.parse = TvbRange.uint64

-- Display: Max Value
gpw_bondspot_marketinformation_xdp_v6_8.max_value.display = function(value)
  return "Max Value: "..value
end

-- Dissect: Max Value
gpw_bondspot_marketinformation_xdp_v6_8.max_value.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.max_value.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.max_value.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.max_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.max_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Maximum Block Price: Maximum price of block trades in the instrument during the current trading
-- session

gpw_bondspot_marketinformation_xdp_v6_8.maximum_block_price = {}

-- Size: Maximum Block Price
gpw_bondspot_marketinformation_xdp_v6_8.maximum_block_price.size = 4

-- Parse: Maximum Block Price
gpw_bondspot_marketinformation_xdp_v6_8.maximum_block_price.parse = TvbRange.uint

-- Display: Maximum Block Price
gpw_bondspot_marketinformation_xdp_v6_8.maximum_block_price.display = function(value)
  return "Maximum Block Price: "..value
end

-- Dissect: Maximum Block Price
gpw_bondspot_marketinformation_xdp_v6_8.maximum_block_price.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.maximum_block_price.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.maximum_block_price.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.maximum_block_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.maximum_block_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Maximum Block Price Scale Code: Applicable to the maximum block price

gpw_bondspot_marketinformation_xdp_v6_8.maximum_block_price_scale_code = {}

-- Size: Maximum Block Price Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.maximum_block_price_scale_code.size = 1

-- Parse: Maximum Block Price Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.maximum_block_price_scale_code.parse = TvbRange.uint

-- Display: Maximum Block Price Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.maximum_block_price_scale_code.display = function(value)
  return "Maximum Block Price Scale Code: "..value
end

-- Dissect: Maximum Block Price Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.maximum_block_price_scale_code.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.maximum_block_price_scale_code.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.maximum_block_price_scale_code.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.maximum_block_price_scale_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.maximum_block_price_scale_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Maximum Price: Single-price quotation: The maximum single-price during the current stock exchange
-- session

gpw_bondspot_marketinformation_xdp_v6_8.maximum_price = {}

-- Size: Maximum Price
gpw_bondspot_marketinformation_xdp_v6_8.maximum_price.size = 4

-- Parse: Maximum Price
gpw_bondspot_marketinformation_xdp_v6_8.maximum_price.parse = TvbRange.uint

-- Display: Maximum Price
gpw_bondspot_marketinformation_xdp_v6_8.maximum_price.display = function(value)
  return "Maximum Price: "..value
end

-- Dissect: Maximum Price
gpw_bondspot_marketinformation_xdp_v6_8.maximum_price.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.maximum_price.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.maximum_price.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.maximum_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.maximum_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Maximum Price Scale Code: Applicable to the maximum price

gpw_bondspot_marketinformation_xdp_v6_8.maximum_price_scale_code = {}

-- Size: Maximum Price Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.maximum_price_scale_code.size = 1

-- Parse: Maximum Price Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.maximum_price_scale_code.parse = TvbRange.uint

-- Display: Maximum Price Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.maximum_price_scale_code.display = function(value)
  return "Maximum Price Scale Code: "..value
end

-- Dissect: Maximum Price Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.maximum_price_scale_code.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.maximum_price_scale_code.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.maximum_price_scale_code.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.maximum_price_scale_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.maximum_price_scale_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Size: Length of the message body, excluding the 2 byte MsgSize field

gpw_bondspot_marketinformation_xdp_v6_8.message_size = {}

-- Size: Message Size
gpw_bondspot_marketinformation_xdp_v6_8.message_size.size = 2

-- Parse: Message Size
gpw_bondspot_marketinformation_xdp_v6_8.message_size.parse = TvbRange.uint

-- Display: Message Size
gpw_bondspot_marketinformation_xdp_v6_8.message_size.display = function(value)
  return "Message Size: "..value
end

-- Dissect: Message Size
gpw_bondspot_marketinformation_xdp_v6_8.message_size.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.message_size.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.message_size.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.message_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.message_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: The type of this message

gpw_bondspot_marketinformation_xdp_v6_8.message_type = {}

-- Size: Message Type
gpw_bondspot_marketinformation_xdp_v6_8.message_type.size = 2

-- Parse: Message Type
gpw_bondspot_marketinformation_xdp_v6_8.message_type.parse = TvbRange.uint

-- Display: Message Type
gpw_bondspot_marketinformation_xdp_v6_8.message_type.labels = {
  [516] = "Message Type: Class State Change Message (516)",
  [523] = "Message Type: Mail Message (523)",
  [537] = "Message Type: Collars Message (537)",
  [539] = "Message Type: Session Timetable Message (539)",
  [550] = "Message Type: Start Referential Message (550)",
  [551] = "Message Type: End Referential Message (551)",
  [556] = "Message Type: Referential Message (556)",
  [561] = "Message Type: Session Summary Message (561)",
}

gpw_bondspot_marketinformation_xdp_v6_8.message_type.display = function(value)
  return gpw_bondspot_marketinformation_xdp_v6_8.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
gpw_bondspot_marketinformation_xdp_v6_8.message_type.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.message_type.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.message_type.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mic: Identifies the market to which an instrument belongs to by its MIC (Market Identification
-- code), according to ISO 10383

gpw_bondspot_marketinformation_xdp_v6_8.mic = {}

-- Size: Mic
gpw_bondspot_marketinformation_xdp_v6_8.mic.size = 4

-- Display: Mic
gpw_bondspot_marketinformation_xdp_v6_8.mic.labels = {
  ["XWAR"] = "Mic: Warsaw Stock Exchange (XWAR)",
  ["XNCO"] = "Mic: Warsaw Stock Exchange Equities New Connect Mtf (XNCO)",
  ["WBON"] = "Mic: Warsaw Stock Exchange Bonds Catalyst Main Market (WBON)",
  ["WMTF"] = "Mic: Warsaw Stock Exchange Bonds Catalyst Mtf (WMTF)",
  ["WDER"] = "Mic: Warsaw Stock Exchange Financial Derivatives (WDER)",
  ["WETP"] = "Mic: Warsaw Stock Exchange Et Ps (WETP)",
  ["WIND"] = "Mic: Warsaw Stock Exchange Indices (WIND)",
  ["RPWC"] = "Mic: Warsaw Stock Exchange Bonds Catalyst Bondspot Main Market (RPWC)",
  ["BOSP"] = "Mic: Warsaw Stock Exchange Bonds Catalyst Bondspot Mtf (BOSP)",
  ["TBSP"] = "Mic: Warsaw Stock Exchange Bonds Bondspot Treasury Bond Market (TBSP)",
  ["WBCL"] = "Mic: Warsaw Stock Exchange Bonds Catalyst Listing (WBCL)",
  ["WIPO"] = "Mic: Warsaw Stock Exchange Other Than Xoff Or Xxxx (WIPO)",
  ["XOFF"] = "Mic: Off Exchange Transactions Listed Instruments (XOFF)",
  ["XXXX"] = "Mic: No Market Eg Unlisted (XXXX)",
}

gpw_bondspot_marketinformation_xdp_v6_8.mic.display = function(value)
  return gpw_bondspot_marketinformation_xdp_v6_8.mic.labels[value] or "Mic: Unknown("..value..")"
end

-- Dissect: Mic
gpw_bondspot_marketinformation_xdp_v6_8.mic.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.mic.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = gpw_bondspot_marketinformation_xdp_v6_8.mic.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.mic, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mic List: Not used

gpw_bondspot_marketinformation_xdp_v6_8.mic_list = {}

-- Size: Mic List
gpw_bondspot_marketinformation_xdp_v6_8.mic_list.size = 24

-- Display: Mic List
gpw_bondspot_marketinformation_xdp_v6_8.mic_list.display = function(value)
  return "Mic List: "..value
end

-- Dissect: Mic List
gpw_bondspot_marketinformation_xdp_v6_8.mic_list.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.mic_list.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = gpw_bondspot_marketinformation_xdp_v6_8.mic_list.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.mic_list, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Min Quantity: Minimum quantity allowed for orders on that instrument

gpw_bondspot_marketinformation_xdp_v6_8.min_quantity = {}

-- Size: Min Quantity
gpw_bondspot_marketinformation_xdp_v6_8.min_quantity.size = 4

-- Parse: Min Quantity
gpw_bondspot_marketinformation_xdp_v6_8.min_quantity.parse = TvbRange.uint

-- Display: Min Quantity
gpw_bondspot_marketinformation_xdp_v6_8.min_quantity.display = function(value)
  return "Min Quantity: "..value
end

-- Dissect: Min Quantity
gpw_bondspot_marketinformation_xdp_v6_8.min_quantity.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.min_quantity.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.min_quantity.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.min_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.min_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Minimum Block Price: Minimum price of block trades in the instrument during the current trading
-- session

gpw_bondspot_marketinformation_xdp_v6_8.minimum_block_price = {}

-- Size: Minimum Block Price
gpw_bondspot_marketinformation_xdp_v6_8.minimum_block_price.size = 4

-- Parse: Minimum Block Price
gpw_bondspot_marketinformation_xdp_v6_8.minimum_block_price.parse = TvbRange.uint

-- Display: Minimum Block Price
gpw_bondspot_marketinformation_xdp_v6_8.minimum_block_price.display = function(value)
  return "Minimum Block Price: "..value
end

-- Dissect: Minimum Block Price
gpw_bondspot_marketinformation_xdp_v6_8.minimum_block_price.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.minimum_block_price.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.minimum_block_price.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.minimum_block_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.minimum_block_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Minimum Block Price Scale Code: Applicable to the minimum block price

gpw_bondspot_marketinformation_xdp_v6_8.minimum_block_price_scale_code = {}

-- Size: Minimum Block Price Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.minimum_block_price_scale_code.size = 1

-- Parse: Minimum Block Price Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.minimum_block_price_scale_code.parse = TvbRange.uint

-- Display: Minimum Block Price Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.minimum_block_price_scale_code.display = function(value)
  return "Minimum Block Price Scale Code: "..value
end

-- Dissect: Minimum Block Price Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.minimum_block_price_scale_code.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.minimum_block_price_scale_code.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.minimum_block_price_scale_code.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.minimum_block_price_scale_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.minimum_block_price_scale_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Minimum Price: Single-price quotation: The minimum single-price during the current session

gpw_bondspot_marketinformation_xdp_v6_8.minimum_price = {}

-- Size: Minimum Price
gpw_bondspot_marketinformation_xdp_v6_8.minimum_price.size = 4

-- Parse: Minimum Price
gpw_bondspot_marketinformation_xdp_v6_8.minimum_price.parse = TvbRange.uint

-- Display: Minimum Price
gpw_bondspot_marketinformation_xdp_v6_8.minimum_price.display = function(value)
  return "Minimum Price: "..value
end

-- Dissect: Minimum Price
gpw_bondspot_marketinformation_xdp_v6_8.minimum_price.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.minimum_price.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.minimum_price.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.minimum_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.minimum_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Minimum Price Scale Code: Applicable to the minimum price

gpw_bondspot_marketinformation_xdp_v6_8.minimum_price_scale_code = {}

-- Size: Minimum Price Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.minimum_price_scale_code.size = 1

-- Parse: Minimum Price Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.minimum_price_scale_code.parse = TvbRange.uint

-- Display: Minimum Price Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.minimum_price_scale_code.display = function(value)
  return "Minimum Price Scale Code: "..value
end

-- Dissect: Minimum Price Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.minimum_price_scale_code.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.minimum_price_scale_code.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.minimum_price_scale_code.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.minimum_price_scale_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.minimum_price_scale_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mnemo: Mnemonic code of the instrument

gpw_bondspot_marketinformation_xdp_v6_8.mnemo = {}

-- Size: Mnemo
gpw_bondspot_marketinformation_xdp_v6_8.mnemo.size = 5

-- Display: Mnemo
gpw_bondspot_marketinformation_xdp_v6_8.mnemo.display = function(value)
  return "Mnemo: "..value
end

-- Dissect: Mnemo
gpw_bondspot_marketinformation_xdp_v6_8.mnemo.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.mnemo.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = gpw_bondspot_marketinformation_xdp_v6_8.mnemo.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.mnemo, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Multiplier

gpw_bondspot_marketinformation_xdp_v6_8.multiplier = {}

-- Size: Multiplier
gpw_bondspot_marketinformation_xdp_v6_8.multiplier.size = 4

-- Parse: Multiplier
gpw_bondspot_marketinformation_xdp_v6_8.multiplier.parse = TvbRange.uint

-- Display: Multiplier
gpw_bondspot_marketinformation_xdp_v6_8.multiplier.display = function(value)
  return "Multiplier: "..value
end

-- Dissect: Multiplier
gpw_bondspot_marketinformation_xdp_v6_8.multiplier.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.multiplier.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.multiplier.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.multiplier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.multiplier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Multiplier Scale Code: To be combined with Multiplier

gpw_bondspot_marketinformation_xdp_v6_8.multiplier_scale_code = {}

-- Size: Multiplier Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.multiplier_scale_code.size = 1

-- Parse: Multiplier Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.multiplier_scale_code.parse = TvbRange.uint

-- Display: Multiplier Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.multiplier_scale_code.display = function(value)
  return "Multiplier Scale Code: "..value
end

-- Dissect: Multiplier Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.multiplier_scale_code.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.multiplier_scale_code.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.multiplier_scale_code.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.multiplier_scale_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.multiplier_scale_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ninth Reserved 1: For future use

gpw_bondspot_marketinformation_xdp_v6_8.ninth_reserved_1 = {}

-- Size: Ninth Reserved 1
gpw_bondspot_marketinformation_xdp_v6_8.ninth_reserved_1.size = 1

-- Parse: Ninth Reserved 1
gpw_bondspot_marketinformation_xdp_v6_8.ninth_reserved_1.parse = TvbRange.bytes

-- Display: Ninth Reserved 1
gpw_bondspot_marketinformation_xdp_v6_8.ninth_reserved_1.display = function(value)
  return "Ninth Reserved 1: "..value
end

-- Dissect: Ninth Reserved 1
gpw_bondspot_marketinformation_xdp_v6_8.ninth_reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.ninth_reserved_1.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.ninth_reserved_1.parse(range):tohex(false, " ")
  local display = gpw_bondspot_marketinformation_xdp_v6_8.ninth_reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.ninth_reserved_1, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Notional Amount: Nominal amount or notional amount

gpw_bondspot_marketinformation_xdp_v6_8.notional_amount = {}

-- Size: Notional Amount
gpw_bondspot_marketinformation_xdp_v6_8.notional_amount.size = 20

-- Display: Notional Amount
gpw_bondspot_marketinformation_xdp_v6_8.notional_amount.display = function(value)
  return "Notional Amount: "..value
end

-- Dissect: Notional Amount
gpw_bondspot_marketinformation_xdp_v6_8.notional_amount.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.notional_amount.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = gpw_bondspot_marketinformation_xdp_v6_8.notional_amount.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.notional_amount, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Notional Currency: Currency in which the notional is denominated as defined by ISO 4217

gpw_bondspot_marketinformation_xdp_v6_8.notional_currency = {}

-- Size: Notional Currency
gpw_bondspot_marketinformation_xdp_v6_8.notional_currency.size = 3

-- Display: Notional Currency
gpw_bondspot_marketinformation_xdp_v6_8.notional_currency.display = function(value)
  return "Notional Currency: "..value
end

-- Dissect: Notional Currency
gpw_bondspot_marketinformation_xdp_v6_8.notional_currency.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.notional_currency.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = gpw_bondspot_marketinformation_xdp_v6_8.notional_currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.notional_currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Instrument Circ: Number of shares issued/bonds outstanding after payments

gpw_bondspot_marketinformation_xdp_v6_8.number_instrument_circ = {}

-- Size: Number Instrument Circ
gpw_bondspot_marketinformation_xdp_v6_8.number_instrument_circ.size = 8

-- Parse: Number Instrument Circ
gpw_bondspot_marketinformation_xdp_v6_8.number_instrument_circ.parse = TvbRange.uint64

-- Display: Number Instrument Circ
gpw_bondspot_marketinformation_xdp_v6_8.number_instrument_circ.display = function(value)
  return "Number Instrument Circ: "..value
end

-- Dissect: Number Instrument Circ
gpw_bondspot_marketinformation_xdp_v6_8.number_instrument_circ.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.number_instrument_circ.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.number_instrument_circ.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.number_instrument_circ.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.number_instrument_circ, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Msg Entries: The number of messages that are contained within the packet

gpw_bondspot_marketinformation_xdp_v6_8.number_msg_entries = {}

-- Size: Number Msg Entries
gpw_bondspot_marketinformation_xdp_v6_8.number_msg_entries.size = 1

-- Parse: Number Msg Entries
gpw_bondspot_marketinformation_xdp_v6_8.number_msg_entries.parse = TvbRange.uint

-- Display: Number Msg Entries
gpw_bondspot_marketinformation_xdp_v6_8.number_msg_entries.display = function(value)
  return "Number Msg Entries: "..value
end

-- Dissect: Number Msg Entries
gpw_bondspot_marketinformation_xdp_v6_8.number_msg_entries.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.number_msg_entries.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.number_msg_entries.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.number_msg_entries.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.number_msg_entries, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Instruments: Number of instruments admitted to trading For European type of warrants,
-- the number of warrants in trade is equal to the number of issued warrants, while for the American
-- type of warrants, the number of warrants in trade is equal to the number of issued warrants
-- reduced by the number of executed warrants

gpw_bondspot_marketinformation_xdp_v6_8.number_of_instruments = {}

-- Size: Number Of Instruments
gpw_bondspot_marketinformation_xdp_v6_8.number_of_instruments.size = 4

-- Parse: Number Of Instruments
gpw_bondspot_marketinformation_xdp_v6_8.number_of_instruments.parse = TvbRange.uint

-- Display: Number Of Instruments
gpw_bondspot_marketinformation_xdp_v6_8.number_of_instruments.display = function(value)
  return "Number Of Instruments: "..value
end

-- Dissect: Number Of Instruments
gpw_bondspot_marketinformation_xdp_v6_8.number_of_instruments.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.number_of_instruments.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.number_of_instruments.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.number_of_instruments.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.number_of_instruments, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Open Positions: Number of open positions after the end of the session

gpw_bondspot_marketinformation_xdp_v6_8.open_positions = {}

-- Size: Open Positions
gpw_bondspot_marketinformation_xdp_v6_8.open_positions.size = 4

-- Parse: Open Positions
gpw_bondspot_marketinformation_xdp_v6_8.open_positions.parse = TvbRange.uint

-- Display: Open Positions
gpw_bondspot_marketinformation_xdp_v6_8.open_positions.display = function(value)
  return "Open Positions: "..value
end

-- Dissect: Open Positions
gpw_bondspot_marketinformation_xdp_v6_8.open_positions.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.open_positions.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.open_positions.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.open_positions.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.open_positions, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Opening Price: Single-price quotation: The first single-price defined at the fixing during a
-- particular stock exchange session

gpw_bondspot_marketinformation_xdp_v6_8.opening_price = {}

-- Size: Opening Price
gpw_bondspot_marketinformation_xdp_v6_8.opening_price.size = 4

-- Parse: Opening Price
gpw_bondspot_marketinformation_xdp_v6_8.opening_price.parse = TvbRange.uint

-- Display: Opening Price
gpw_bondspot_marketinformation_xdp_v6_8.opening_price.display = function(value)
  return "Opening Price: "..value
end

-- Dissect: Opening Price
gpw_bondspot_marketinformation_xdp_v6_8.opening_price.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.opening_price.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.opening_price.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.opening_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.opening_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Opening Price Scale Code: Applicable to the opening price

gpw_bondspot_marketinformation_xdp_v6_8.opening_price_scale_code = {}

-- Size: Opening Price Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.opening_price_scale_code.size = 1

-- Parse: Opening Price Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.opening_price_scale_code.parse = TvbRange.uint

-- Display: Opening Price Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.opening_price_scale_code.display = function(value)
  return "Opening Price Scale Code: "..value
end

-- Dissect: Opening Price Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.opening_price_scale_code.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.opening_price_scale_code.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.opening_price_scale_code.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.opening_price_scale_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.opening_price_scale_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Option Type: Indicates the type of an option only (otherwise left blank i.e

gpw_bondspot_marketinformation_xdp_v6_8.option_type = {}

-- Size: Option Type
gpw_bondspot_marketinformation_xdp_v6_8.option_type.size = 1

-- Display: Option Type
gpw_bondspot_marketinformation_xdp_v6_8.option_type.labels = {
  ["C"] = "Option Type: Call (C)",
  ["P"] = "Option Type: Put (P)",
}

gpw_bondspot_marketinformation_xdp_v6_8.option_type.display = function(value)
  return gpw_bondspot_marketinformation_xdp_v6_8.option_type.labels[value] or "Option Type: Unknown("..value..")"
end

-- Dissect: Option Type
gpw_bondspot_marketinformation_xdp_v6_8.option_type.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.option_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = gpw_bondspot_marketinformation_xdp_v6_8.option_type.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Option Type: No Value"
  end

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.option_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Packet Length: Length of the packet including the 16 byte packet header

gpw_bondspot_marketinformation_xdp_v6_8.packet_length = {}

-- Size: Packet Length
gpw_bondspot_marketinformation_xdp_v6_8.packet_length.size = 2

-- Parse: Packet Length
gpw_bondspot_marketinformation_xdp_v6_8.packet_length.parse = TvbRange.uint

-- Display: Packet Length
gpw_bondspot_marketinformation_xdp_v6_8.packet_length.display = function(value)
  return "Packet Length: "..value
end

-- Dissect: Packet Length
gpw_bondspot_marketinformation_xdp_v6_8.packet_length.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.packet_length.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.packet_length.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.packet_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.packet_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Packet Sequence Number: The packet sequence number, unique for each broadcast stream and used for
-- gap detection. It increases serially and monotonically and is reset to 1 at the beginning of each
-- trading day. It is unique for packets containing market data only, and heartbeats inherit it from
-- the last market data packet or packet sequence number reset packet

gpw_bondspot_marketinformation_xdp_v6_8.packet_sequence_number = {}

-- Size: Packet Sequence Number
gpw_bondspot_marketinformation_xdp_v6_8.packet_sequence_number.size = 4

-- Parse: Packet Sequence Number
gpw_bondspot_marketinformation_xdp_v6_8.packet_sequence_number.parse = TvbRange.uint

-- Display: Packet Sequence Number
gpw_bondspot_marketinformation_xdp_v6_8.packet_sequence_number.display = function(value)
  return "Packet Sequence Number: "..value
end

-- Dissect: Packet Sequence Number
gpw_bondspot_marketinformation_xdp_v6_8.packet_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.packet_sequence_number.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.packet_sequence_number.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.packet_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.packet_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Packet Type: Identifier for the type of data contained in the packet. Section 1.1 states one
-- value, 501 for Market Data messages, for every feed the document specifies

gpw_bondspot_marketinformation_xdp_v6_8.packet_type = {}

-- Size: Packet Type
gpw_bondspot_marketinformation_xdp_v6_8.packet_type.size = 2

-- Parse: Packet Type
gpw_bondspot_marketinformation_xdp_v6_8.packet_type.parse = TvbRange.uint

-- Display: Packet Type
gpw_bondspot_marketinformation_xdp_v6_8.packet_type.labels = {
  [501] = "Packet Type: Market Data Messages (501)",
}

gpw_bondspot_marketinformation_xdp_v6_8.packet_type.display = function(value)
  return gpw_bondspot_marketinformation_xdp_v6_8.packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Packet Type
gpw_bondspot_marketinformation_xdp_v6_8.packet_type.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.packet_type.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.packet_type.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Pct Change Price: Percentage change of the instrument closing price at the current session in
-- relation to the reference price

gpw_bondspot_marketinformation_xdp_v6_8.pct_change_price = {}

-- Size: Pct Change Price
gpw_bondspot_marketinformation_xdp_v6_8.pct_change_price.size = 4

-- Parse: Pct Change Price
gpw_bondspot_marketinformation_xdp_v6_8.pct_change_price.parse = TvbRange.uint

-- Display: Pct Change Price
gpw_bondspot_marketinformation_xdp_v6_8.pct_change_price.display = function(value)
  return "Pct Change Price: "..value
end

-- Dissect: Pct Change Price
gpw_bondspot_marketinformation_xdp_v6_8.pct_change_price.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.pct_change_price.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.pct_change_price.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.pct_change_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.pct_change_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Pct Change Price Scale Code: Applicable to the percentage change price

gpw_bondspot_marketinformation_xdp_v6_8.pct_change_price_scale_code = {}

-- Size: Pct Change Price Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.pct_change_price_scale_code.size = 1

-- Parse: Pct Change Price Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.pct_change_price_scale_code.parse = TvbRange.uint

-- Display: Pct Change Price Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.pct_change_price_scale_code.display = function(value)
  return "Pct Change Price Scale Code: "..value
end

-- Dissect: Pct Change Price Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.pct_change_price_scale_code.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.pct_change_price_scale_code.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.pct_change_price_scale_code.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.pct_change_price_scale_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.pct_change_price_scale_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Period Indicator: Not used

gpw_bondspot_marketinformation_xdp_v6_8.period_indicator = {}

-- Size: Period Indicator
gpw_bondspot_marketinformation_xdp_v6_8.period_indicator.size = 1

-- Parse: Period Indicator
gpw_bondspot_marketinformation_xdp_v6_8.period_indicator.parse = TvbRange.string

-- Display: Period Indicator
gpw_bondspot_marketinformation_xdp_v6_8.period_indicator.display = function(value)
  return "Period Indicator: "..value
end

-- Dissect: Period Indicator
gpw_bondspot_marketinformation_xdp_v6_8.period_indicator.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.period_indicator.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.period_indicator.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.period_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.period_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Prev Day Capital Traded: Not used

gpw_bondspot_marketinformation_xdp_v6_8.prev_day_capital_traded = {}

-- Size: Prev Day Capital Traded
gpw_bondspot_marketinformation_xdp_v6_8.prev_day_capital_traded.size = 8

-- Parse: Prev Day Capital Traded
gpw_bondspot_marketinformation_xdp_v6_8.prev_day_capital_traded.parse = TvbRange.uint64

-- Display: Prev Day Capital Traded
gpw_bondspot_marketinformation_xdp_v6_8.prev_day_capital_traded.display = function(value)
  return "Prev Day Capital Traded: "..value
end

-- Dissect: Prev Day Capital Traded
gpw_bondspot_marketinformation_xdp_v6_8.prev_day_capital_traded.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.prev_day_capital_traded.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.prev_day_capital_traded.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.prev_day_capital_traded.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.prev_day_capital_traded, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Prev Day Capital Traded Scale Code: Not used

gpw_bondspot_marketinformation_xdp_v6_8.prev_day_capital_traded_scale_code = {}

-- Size: Prev Day Capital Traded Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.prev_day_capital_traded_scale_code.size = 1

-- Parse: Prev Day Capital Traded Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.prev_day_capital_traded_scale_code.parse = TvbRange.uint

-- Display: Prev Day Capital Traded Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.prev_day_capital_traded_scale_code.display = function(value)
  return "Prev Day Capital Traded Scale Code: "..value
end

-- Dissect: Prev Day Capital Traded Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.prev_day_capital_traded_scale_code.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.prev_day_capital_traded_scale_code.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.prev_day_capital_traded_scale_code.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.prev_day_capital_traded_scale_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.prev_day_capital_traded_scale_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Prev Volume Traded: Not used

gpw_bondspot_marketinformation_xdp_v6_8.prev_volume_traded = {}

-- Size: Prev Volume Traded
gpw_bondspot_marketinformation_xdp_v6_8.prev_volume_traded.size = 4

-- Parse: Prev Volume Traded
gpw_bondspot_marketinformation_xdp_v6_8.prev_volume_traded.parse = TvbRange.uint

-- Display: Prev Volume Traded
gpw_bondspot_marketinformation_xdp_v6_8.prev_volume_traded.display = function(value)
  return "Prev Volume Traded: "..value
end

-- Dissect: Prev Volume Traded
gpw_bondspot_marketinformation_xdp_v6_8.prev_volume_traded.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.prev_volume_traded.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.prev_volume_traded.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.prev_volume_traded.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.prev_volume_traded, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Notation: Indication as to whether the price and the strike price is expressed in monetary
-- value, in percentage or in yield Possible values: - MONE: monetary value

gpw_bondspot_marketinformation_xdp_v6_8.price_notation = {}

-- Size: Price Notation
gpw_bondspot_marketinformation_xdp_v6_8.price_notation.size = 4

-- Display: Price Notation
gpw_bondspot_marketinformation_xdp_v6_8.price_notation.display = function(value)
  return "Price Notation: "..value
end

-- Dissect: Price Notation
gpw_bondspot_marketinformation_xdp_v6_8.price_notation.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.price_notation.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = gpw_bondspot_marketinformation_xdp_v6_8.price_notation.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.price_notation, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quotation System: The field informing about the system of listing the instrument

gpw_bondspot_marketinformation_xdp_v6_8.quotation_system = {}

-- Size: Quotation System
gpw_bondspot_marketinformation_xdp_v6_8.quotation_system.size = 2

-- Display: Quotation System
gpw_bondspot_marketinformation_xdp_v6_8.quotation_system.labels = {
  ["81"] = "Quotation System: Single Price Quotation System With A Single Fixing (81)",
  ["82"] = "Quotation System: Continuous Trading (82)",
  ["83"] = "Quotation System: Single Price Quotation System With Two Fixings (83)",
}

gpw_bondspot_marketinformation_xdp_v6_8.quotation_system.display = function(value)
  return gpw_bondspot_marketinformation_xdp_v6_8.quotation_system.labels[value] or "Quotation System: Unknown("..value..")"
end

-- Dissect: Quotation System
gpw_bondspot_marketinformation_xdp_v6_8.quotation_system.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.quotation_system.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = gpw_bondspot_marketinformation_xdp_v6_8.quotation_system.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.quotation_system, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reference Price: The reference price valid for the current session

gpw_bondspot_marketinformation_xdp_v6_8.reference_price = {}

-- Size: Reference Price
gpw_bondspot_marketinformation_xdp_v6_8.reference_price.size = 4

-- Parse: Reference Price
gpw_bondspot_marketinformation_xdp_v6_8.reference_price.parse = TvbRange.uint

-- Display: Reference Price
gpw_bondspot_marketinformation_xdp_v6_8.reference_price.display = function(value)
  return "Reference Price: "..value
end

-- Dissect: Reference Price
gpw_bondspot_marketinformation_xdp_v6_8.reference_price.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.reference_price.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.reference_price.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.reference_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.reference_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reference Price Scale Code: Applicable to the reference price

gpw_bondspot_marketinformation_xdp_v6_8.reference_price_scale_code = {}

-- Size: Reference Price Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.reference_price_scale_code.size = 1

-- Parse: Reference Price Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.reference_price_scale_code.parse = TvbRange.uint

-- Display: Reference Price Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.reference_price_scale_code.display = function(value)
  return "Reference Price Scale Code: "..value
end

-- Dissect: Reference Price Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.reference_price_scale_code.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.reference_price_scale_code.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.reference_price_scale_code.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.reference_price_scale_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.reference_price_scale_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Repo Indicator: Not used

gpw_bondspot_marketinformation_xdp_v6_8.repo_indicator = {}

-- Size: Repo Indicator
gpw_bondspot_marketinformation_xdp_v6_8.repo_indicator.size = 1

-- Parse: Repo Indicator
gpw_bondspot_marketinformation_xdp_v6_8.repo_indicator.parse = TvbRange.string

-- Display: Repo Indicator
gpw_bondspot_marketinformation_xdp_v6_8.repo_indicator.display = function(value)
  return "Repo Indicator: "..value
end

-- Dissect: Repo Indicator
gpw_bondspot_marketinformation_xdp_v6_8.repo_indicator.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.repo_indicator.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.repo_indicator.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.repo_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.repo_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 1: For future use

gpw_bondspot_marketinformation_xdp_v6_8.reserved_1 = {}

-- Size: Reserved 1
gpw_bondspot_marketinformation_xdp_v6_8.reserved_1.size = 1

-- Parse: Reserved 1
gpw_bondspot_marketinformation_xdp_v6_8.reserved_1.parse = TvbRange.bytes

-- Display: Reserved 1
gpw_bondspot_marketinformation_xdp_v6_8.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
gpw_bondspot_marketinformation_xdp_v6_8.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.reserved_1.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.reserved_1.parse(range):tohex(false, " ")
  local display = gpw_bondspot_marketinformation_xdp_v6_8.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.reserved_1, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 2: For future use

gpw_bondspot_marketinformation_xdp_v6_8.reserved_2 = {}

-- Size: Reserved 2
gpw_bondspot_marketinformation_xdp_v6_8.reserved_2.size = 2

-- Parse: Reserved 2
gpw_bondspot_marketinformation_xdp_v6_8.reserved_2.parse = TvbRange.bytes

-- Display: Reserved 2
gpw_bondspot_marketinformation_xdp_v6_8.reserved_2.display = function(value)
  return "Reserved 2: "..value
end

-- Dissect: Reserved 2
gpw_bondspot_marketinformation_xdp_v6_8.reserved_2.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.reserved_2.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.reserved_2.parse(range):tohex(false, " ")
  local display = gpw_bondspot_marketinformation_xdp_v6_8.reserved_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.reserved_2, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 3: For future use

gpw_bondspot_marketinformation_xdp_v6_8.reserved_3 = {}

-- Size: Reserved 3
gpw_bondspot_marketinformation_xdp_v6_8.reserved_3.size = 3

-- Parse: Reserved 3
gpw_bondspot_marketinformation_xdp_v6_8.reserved_3.parse = TvbRange.bytes

-- Display: Reserved 3
gpw_bondspot_marketinformation_xdp_v6_8.reserved_3.display = function(value)
  return "Reserved 3: "..value
end

-- Dissect: Reserved 3
gpw_bondspot_marketinformation_xdp_v6_8.reserved_3.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.reserved_3.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.reserved_3.parse(range):tohex(false, " ")
  local display = gpw_bondspot_marketinformation_xdp_v6_8.reserved_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.reserved_3, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 4: For future use

gpw_bondspot_marketinformation_xdp_v6_8.reserved_4 = {}

-- Size: Reserved 4
gpw_bondspot_marketinformation_xdp_v6_8.reserved_4.size = 4

-- Parse: Reserved 4
gpw_bondspot_marketinformation_xdp_v6_8.reserved_4.parse = TvbRange.bytes

-- Display: Reserved 4
gpw_bondspot_marketinformation_xdp_v6_8.reserved_4.display = function(value)
  return "Reserved 4: "..value
end

-- Dissect: Reserved 4
gpw_bondspot_marketinformation_xdp_v6_8.reserved_4.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.reserved_4.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.reserved_4.parse(range):tohex(false, " ")
  local display = gpw_bondspot_marketinformation_xdp_v6_8.reserved_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.reserved_4, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Rho: Value of rho indicator from the current session

gpw_bondspot_marketinformation_xdp_v6_8.rho = {}

-- Size: Rho
gpw_bondspot_marketinformation_xdp_v6_8.rho.size = 4

-- Parse: Rho
gpw_bondspot_marketinformation_xdp_v6_8.rho.parse = TvbRange.uint

-- Display: Rho
gpw_bondspot_marketinformation_xdp_v6_8.rho.display = function(value)
  return "Rho: "..value
end

-- Dissect: Rho
gpw_bondspot_marketinformation_xdp_v6_8.rho.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.rho.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.rho.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.rho.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.rho, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Rho Scale Code: Applicable to the rho

gpw_bondspot_marketinformation_xdp_v6_8.rho_scale_code = {}

-- Size: Rho Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.rho_scale_code.size = 1

-- Parse: Rho Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.rho_scale_code.parse = TvbRange.uint

-- Display: Rho Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.rho_scale_code.display = function(value)
  return "Rho Scale Code: "..value
end

-- Dissect: Rho Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.rho_scale_code.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.rho_scale_code.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.rho_scale_code.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.rho_scale_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.rho_scale_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Scope

gpw_bondspot_marketinformation_xdp_v6_8.scope = {}

-- Size: Scope
gpw_bondspot_marketinformation_xdp_v6_8.scope.size = 1

-- Parse: Scope
gpw_bondspot_marketinformation_xdp_v6_8.scope.parse = TvbRange.string

-- Display: Scope
gpw_bondspot_marketinformation_xdp_v6_8.scope.display = function(value)
  return "Scope: "..value
end

-- Dissect: Scope
gpw_bondspot_marketinformation_xdp_v6_8.scope.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.scope.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.scope.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.scope.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.scope, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Second Reserved 1: For future use

gpw_bondspot_marketinformation_xdp_v6_8.second_reserved_1 = {}

-- Size: Second Reserved 1
gpw_bondspot_marketinformation_xdp_v6_8.second_reserved_1.size = 1

-- Parse: Second Reserved 1
gpw_bondspot_marketinformation_xdp_v6_8.second_reserved_1.parse = TvbRange.bytes

-- Display: Second Reserved 1
gpw_bondspot_marketinformation_xdp_v6_8.second_reserved_1.display = function(value)
  return "Second Reserved 1: "..value
end

-- Dissect: Second Reserved 1
gpw_bondspot_marketinformation_xdp_v6_8.second_reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.second_reserved_1.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.second_reserved_1.parse(range):tohex(false, " ")
  local display = gpw_bondspot_marketinformation_xdp_v6_8.second_reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.second_reserved_1, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Second Reserved 2: For future use

gpw_bondspot_marketinformation_xdp_v6_8.second_reserved_2 = {}

-- Size: Second Reserved 2
gpw_bondspot_marketinformation_xdp_v6_8.second_reserved_2.size = 2

-- Parse: Second Reserved 2
gpw_bondspot_marketinformation_xdp_v6_8.second_reserved_2.parse = TvbRange.bytes

-- Display: Second Reserved 2
gpw_bondspot_marketinformation_xdp_v6_8.second_reserved_2.display = function(value)
  return "Second Reserved 2: "..value
end

-- Dissect: Second Reserved 2
gpw_bondspot_marketinformation_xdp_v6_8.second_reserved_2.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.second_reserved_2.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.second_reserved_2.parse(range):tohex(false, " ")
  local display = gpw_bondspot_marketinformation_xdp_v6_8.second_reserved_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.second_reserved_2, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Second Reserved 4: For future use

gpw_bondspot_marketinformation_xdp_v6_8.second_reserved_4 = {}

-- Size: Second Reserved 4
gpw_bondspot_marketinformation_xdp_v6_8.second_reserved_4.size = 4

-- Parse: Second Reserved 4
gpw_bondspot_marketinformation_xdp_v6_8.second_reserved_4.parse = TvbRange.bytes

-- Display: Second Reserved 4
gpw_bondspot_marketinformation_xdp_v6_8.second_reserved_4.display = function(value)
  return "Second Reserved 4: "..value
end

-- Dissect: Second Reserved 4
gpw_bondspot_marketinformation_xdp_v6_8.second_reserved_4.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.second_reserved_4.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.second_reserved_4.parse(range):tohex(false, " ")
  local display = gpw_bondspot_marketinformation_xdp_v6_8.second_reserved_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.second_reserved_4, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Sector: Defines the sector of the economy that the company belongs to

gpw_bondspot_marketinformation_xdp_v6_8.sector = {}

-- Size: Sector
gpw_bondspot_marketinformation_xdp_v6_8.sector.size = 3

-- Display: Sector
gpw_bondspot_marketinformation_xdp_v6_8.sector.display = function(value)
  if value == "111" then
    return "Sector: Commercial Banks (111)"
  end
  if value == "112" then
    return "Sector: Cooperative Banks (112)"
  end
  if value == "113" then
    return "Sector: Mortgage Banks (113)"
  end
  if value == "114" then
    return "Sector: Government And International Banks (114)"
  end
  if value == "119" then
    return "Sector: Banks Other (119)"
  end
  if value == "121" then
    return "Sector: Insurance Offices (121)"
  end
  if value == "129" then
    return "Sector: Insurance Other (129)"
  end
  if value == "131" then
    return "Sector: Exchanges And Brokers (131)"
  end
  if value == "132" then
    return "Sector: Asset Management (132)"
  end
  if value == "139" then
    return "Sector: Capital Market Other (139)"
  end
  if value == "141" then
    return "Sector: Real Estate Sales (141)"
  end
  if value == "142" then
    return "Sector: Real Estate Rent (142)"
  end
  if value == "149" then
    return "Sector: Real Estate Other (149)"
  end
  if value == "150" then
    return "Sector: Leasing Factoring (150)"
  end
  if value == "160" then
    return "Sector: Mortgage (160)"
  end
  if value == "170" then
    return "Sector: Financial Services (170)"
  end
  if value == "180" then
    return "Sector: Investment (180)"
  end
  if value == "190" then
    return "Sector: Financials Other (190)"
  end
  if value == "211" then
    return "Sector: Oil Gas Exploration And Production (211)"
  end
  if value == "212" then
    return "Sector: Oil Gas Refining And Transportation (212)"
  end
  if value == "219" then
    return "Sector: Oil Gas Other (219)"
  end
  if value == "221" then
    return "Sector: Power Engineering (221)"
  end
  if value == "222" then
    return "Sector: Eco Energy (222)"
  end
  if value == "229" then
    return "Sector: Energy Other (229)"
  end
  if value == "230" then
    return "Sector: Water Multi Utilities (230)"
  end
  if value == "290" then
    return "Sector: Oil Energy Other (290)"
  end
  if value == "311" then
    return "Sector: Basic Chemicals (311)"
  end
  if value == "312" then
    return "Sector: Specialty Chemicals (312)"
  end
  if value == "319" then
    return "Sector: Chemicals Other (319)"
  end
  if value == "321" then
    return "Sector: Carbon Mining (321)"
  end
  if value == "322" then
    return "Sector: Metals Mining (322)"
  end
  if value == "329" then
    return "Sector: Mining Other (329)"
  end
  if value == "331" then
    return "Sector: Steel Metallurgy (331)"
  end
  if value == "332" then
    return "Sector: Non Ferrous Metallurgy (332)"
  end
  if value == "339" then
    return "Sector: Metallurgy Other (339)"
  end
  if value == "340" then
    return "Sector: Basic Materials (340)"
  end
  if value == "351" then
    return "Sector: Plastic (351)"
  end
  if value == "352" then
    return "Sector: Rubber (352)"
  end
  if value == "359" then
    return "Sector: Rubber Plastic Other (359)"
  end
  if value == "361" then
    return "Sector: Forestry (361)"
  end
  if value == "362" then
    return "Sector: Paper Packing (362)"
  end
  if value == "369" then
    return "Sector: Paper Forestry Other (369)"
  end
  if value == "370" then
    return "Sector: Recycling (370)"
  end
  if value == "390" then
    return "Sector: Chemicals Materials Other (390)"
  end
  if value == "411" then
    return "Sector: General Construction (411)"
  end
  if value == "412" then
    return "Sector: Industry Construction (412)"
  end
  if value == "413" then
    return "Sector: Engineering (413)"
  end
  if value == "414" then
    return "Sector: Construction Materials (414)"
  end
  if value == "415" then
    return "Sector: Building Products (415)"
  end
  if value == "419" then
    return "Sector: Construction Other (419)"
  end
  if value == "421" then
    return "Sector: Electro Machinery (421)"
  end
  if value == "422" then
    return "Sector: Industrial Machinery (422)"
  end
  if value == "423" then
    return "Sector: Metals Products (423)"
  end
  if value == "424" then
    return "Sector: Farm Heavy Trucks (424)"
  end
  if value == "429" then
    return "Sector: Machinery Other (429)"
  end
  if value == "431" then
    return "Sector: Transport (431)"
  end
  if value == "432" then
    return "Sector: Logistics (432)"
  end
  if value == "439" then
    return "Sector: Transportation Other (439)"
  end
  if value == "441" then
    return "Sector: Electro Products (441)"
  end
  if value == "442" then
    return "Sector: Steel Products (442)"
  end
  if value == "443" then
    return "Sector: Chemical Products (443)"
  end
  if value == "449" then
    return "Sector: Industrial Supplies Other (449)"
  end
  if value == "450" then
    return "Sector: Industry Services (450)"
  end
  if value == "490" then
    return "Sector: Industrials Other (490)"
  end
  if value == "511" then
    return "Sector: Food (511)"
  end
  if value == "512" then
    return "Sector: Drinks (512)"
  end
  if value == "513" then
    return "Sector: Agricultural Products And Fishing (513)"
  end
  if value == "519" then
    return "Sector: Food Drinks Other (519)"
  end
  if value == "521" then
    return "Sector: Clothes Footwear (521)"
  end
  if value == "522" then
    return "Sector: Cosmetics Household Chemicals (522)"
  end
  if value == "529" then
    return "Sector: Clothes Cosmetics Other (529)"
  end
  if value == "531" then
    return "Sector: Household Durables (531)"
  end
  if value == "532" then
    return "Sector: Electrical Electronic Equipment (532)"
  end
  if value == "539" then
    return "Sector: Consumer Durables Other (539)"
  end
  if value == "541" then
    return "Sector: Auto Parts (541)"
  end
  if value == "549" then
    return "Sector: Automobiles Parts Other (549)"
  end
  if value == "590" then
    return "Sector: Consumer Goods Other (590)"
  end
  if value == "611" then
    return "Sector: Consumer Staples (611)"
  end
  if value == "612" then
    return "Sector: Computers Electronics (612)"
  end
  if value == "619" then
    return "Sector: Wholesale Trade Other (619)"
  end
  if value == "621" then
    return "Sector: Consumer Discretionary (621)"
  end
  if value == "622" then
    return "Sector: Consumer Electronics (622)"
  end
  if value == "629" then
    return "Sector: General Retailers Other (629)"
  end
  if value == "631" then
    return "Sector: Hotels Restaurants (631)"
  end
  if value == "632" then
    return "Sector: Travel Agencies (632)"
  end
  if value == "633" then
    return "Sector: Sports Clubs (633)"
  end
  if value == "634" then
    return "Sector: Sport Leisure (634)"
  end
  if value == "639" then
    return "Sector: Leisure Facilities Other (639)"
  end
  if value == "641" then
    return "Sector: Radio Tv (641)"
  end
  if value == "642" then
    return "Sector: Publishing (642)"
  end
  if value == "643" then
    return "Sector: Advertising (643)"
  end
  if value == "644" then
    return "Sector: Internet (644)"
  end
  if value == "649" then
    return "Sector: Media Other (649)"
  end
  if value == "650" then
    return "Sector: Video Games (650)"
  end
  if value == "660" then
    return "Sector: E Trade (660)"
  end
  if value == "690" then
    return "Sector: Trade Services Other (690)"
  end
  if value == "710" then
    return "Sector: Health Care Services (710)"
  end
  if value == "720" then
    return "Sector: Health Care Equipment (720)"
  end
  if value == "730" then
    return "Sector: Pharmaceuticals (730)"
  end
  if value == "740" then
    return "Sector: Pharmaceuticals Wholesales (740)"
  end
  if value == "750" then
    return "Sector: Biotechnology (750)"
  end
  if value == "790" then
    return "Sector: Health Care Other (790)"
  end
  if value == "810" then
    return "Sector: Telecom (810)"
  end
  if value == "821" then
    return "Sector: Software (821)"
  end
  if value == "822" then
    return "Sector: It Systems (822)"
  end
  if value == "823" then
    return "Sector: Hardware (823)"
  end
  if value == "829" then
    return "Sector: It Other (829)"
  end
  if value == "830" then
    return "Sector: New Technology (830)"
  end
  if value == "890" then
    return "Sector: Technology Other (890)"
  end
  if value == "910" then
    return "Sector: State (910)"
  end
  if value == "921" then
    return "Sector: Voivodship (921)"
  end
  if value == "922" then
    return "Sector: County (922)"
  end
  if value == "923" then
    return "Sector: County State (923)"
  end
  if value == "924" then
    return "Sector: Community (924)"
  end
  if value == "929" then
    return "Sector: Local Government Other (929)"
  end
  if value == "930" then
    return "Sector: Central Banks (930)"
  end
  if value == "990" then
    return "Sector: Government Other (990)"
  end
  if value == "000" then
    return "Sector: Non Classified (000)"
  end

  -- Check if field has value
  if value == nil or value == '' then
    return "Sector: No Value"
  end

  return "Sector: Unknown("..value..")"
end

-- Dissect: Sector
gpw_bondspot_marketinformation_xdp_v6_8.sector.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.sector.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = gpw_bondspot_marketinformation_xdp_v6_8.sector.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Sector: No Value"
  end

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.sector, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Segment: Informs in which segment the instrument is traded

gpw_bondspot_marketinformation_xdp_v6_8.segment = {}

-- Size: Segment
gpw_bondspot_marketinformation_xdp_v6_8.segment.size = 2

-- Display: Segment
gpw_bondspot_marketinformation_xdp_v6_8.segment.labels = {
  ["LA"] = "Segment: Segment Alerts List (LA)",
  ["NF"] = "Segment: Segment New Connect Focus (NF)",
  ["NB"] = "Segment: Segment New Connect Base (NB)",
  ["NA"] = "Segment: Segment New Connect Alert (NA)",
}

gpw_bondspot_marketinformation_xdp_v6_8.segment.display = function(value)
  return gpw_bondspot_marketinformation_xdp_v6_8.segment.labels[value] or "Segment: Unknown("..value..")"
end

-- Dissect: Segment
gpw_bondspot_marketinformation_xdp_v6_8.segment.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.segment.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = gpw_bondspot_marketinformation_xdp_v6_8.segment.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.segment, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Send Time: Timestamp in millisecond indicating the packet broadcast time. The number represents
-- the number of milliseconds since midnight of the last Sunday 00:00 UTC, a weekly epoch no Epoch
-- trait represents, so the field carries no epoch and a reader resolves the absolute time against
-- the Sunday preceding the capture

gpw_bondspot_marketinformation_xdp_v6_8.send_time = {}

-- Size: Send Time
gpw_bondspot_marketinformation_xdp_v6_8.send_time.size = 4

-- Parse: Send Time
gpw_bondspot_marketinformation_xdp_v6_8.send_time.parse = TvbRange.uint

-- Display: Send Time
gpw_bondspot_marketinformation_xdp_v6_8.send_time.display = function(value)
  return "Send Time: "..value
end

-- Dissect: Send Time
gpw_bondspot_marketinformation_xdp_v6_8.send_time.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.send_time.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.send_time.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.send_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.send_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Service Id: Numeric value identifying the broadcast stream. Section 1.1 states that the possible
-- values are described in the XDP CDE Configuration document, a companion this specification does
-- not reproduce, so no value set is declared here

gpw_bondspot_marketinformation_xdp_v6_8.service_id = {}

-- Size: Service Id
gpw_bondspot_marketinformation_xdp_v6_8.service_id.size = 2

-- Parse: Service Id
gpw_bondspot_marketinformation_xdp_v6_8.service_id.parse = TvbRange.uint

-- Display: Service Id
gpw_bondspot_marketinformation_xdp_v6_8.service_id.display = function(value)
  return "Service Id: "..value
end

-- Dissect: Service Id
gpw_bondspot_marketinformation_xdp_v6_8.service_id.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.service_id.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.service_id.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.service_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.service_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Type: Market Session

gpw_bondspot_marketinformation_xdp_v6_8.session_type = {}

-- Size: Session Type
gpw_bondspot_marketinformation_xdp_v6_8.session_type.size = 1

-- Parse: Session Type
gpw_bondspot_marketinformation_xdp_v6_8.session_type.parse = TvbRange.string

-- Display: Session Type
gpw_bondspot_marketinformation_xdp_v6_8.session_type.labels = {
  ["E"] = "Session Type: Early Not Used (E)",
  ["C"] = "Session Type: Core Session (C)",
  ["L"] = "Session Type: Late Not Used (L)",
}

gpw_bondspot_marketinformation_xdp_v6_8.session_type.display = function(value)
  return gpw_bondspot_marketinformation_xdp_v6_8.session_type.labels[value] or "Session Type: Unknown("..value..")"
end

-- Dissect: Session Type
gpw_bondspot_marketinformation_xdp_v6_8.session_type.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.session_type.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.session_type.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.session_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.session_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settlement Delay: Settlement delay for the trades

gpw_bondspot_marketinformation_xdp_v6_8.settlement_delay = {}

-- Size: Settlement Delay
gpw_bondspot_marketinformation_xdp_v6_8.settlement_delay.size = 2

-- Display: Settlement Delay
gpw_bondspot_marketinformation_xdp_v6_8.settlement_delay.display = function(value)
  return "Settlement Delay: "..value
end

-- Dissect: Settlement Delay
gpw_bondspot_marketinformation_xdp_v6_8.settlement_delay.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.settlement_delay.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = gpw_bondspot_marketinformation_xdp_v6_8.settlement_delay.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.settlement_delay, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settlement Price: The price defined according to the trading conditions depending on the type of
-- instrument

gpw_bondspot_marketinformation_xdp_v6_8.settlement_price = {}

-- Size: Settlement Price
gpw_bondspot_marketinformation_xdp_v6_8.settlement_price.size = 4

-- Parse: Settlement Price
gpw_bondspot_marketinformation_xdp_v6_8.settlement_price.parse = TvbRange.uint

-- Display: Settlement Price
gpw_bondspot_marketinformation_xdp_v6_8.settlement_price.display = function(value)
  return "Settlement Price: "..value
end

-- Dissect: Settlement Price
gpw_bondspot_marketinformation_xdp_v6_8.settlement_price.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.settlement_price.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.settlement_price.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.settlement_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.settlement_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settlement Price Scale Code: Applicable to the settlement price

gpw_bondspot_marketinformation_xdp_v6_8.settlement_price_scale_code = {}

-- Size: Settlement Price Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.settlement_price_scale_code.size = 1

-- Parse: Settlement Price Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.settlement_price_scale_code.parse = TvbRange.uint

-- Display: Settlement Price Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.settlement_price_scale_code.display = function(value)
  return "Settlement Price Scale Code: "..value
end

-- Dissect: Settlement Price Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.settlement_price_scale_code.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.settlement_price_scale_code.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.settlement_price_scale_code.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.settlement_price_scale_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.settlement_price_scale_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settlement Value: The price defined depending on the type of instrument

gpw_bondspot_marketinformation_xdp_v6_8.settlement_value = {}

-- Size: Settlement Value
gpw_bondspot_marketinformation_xdp_v6_8.settlement_value.size = 4

-- Parse: Settlement Value
gpw_bondspot_marketinformation_xdp_v6_8.settlement_value.parse = TvbRange.uint

-- Display: Settlement Value
gpw_bondspot_marketinformation_xdp_v6_8.settlement_value.display = function(value)
  return "Settlement Value: "..value
end

-- Dissect: Settlement Value
gpw_bondspot_marketinformation_xdp_v6_8.settlement_value.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.settlement_value.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.settlement_value.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.settlement_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.settlement_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settlement Value Scale Code: Applicable to the settlement value

gpw_bondspot_marketinformation_xdp_v6_8.settlement_value_scale_code = {}

-- Size: Settlement Value Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.settlement_value_scale_code.size = 1

-- Parse: Settlement Value Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.settlement_value_scale_code.parse = TvbRange.uint

-- Display: Settlement Value Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.settlement_value_scale_code.display = function(value)
  return "Settlement Value Scale Code: "..value
end

-- Dissect: Settlement Value Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.settlement_value_scale_code.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.settlement_value_scale_code.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.settlement_value_scale_code.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.settlement_value_scale_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.settlement_value_scale_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Seventh Reserved 1: For future use

gpw_bondspot_marketinformation_xdp_v6_8.seventh_reserved_1 = {}

-- Size: Seventh Reserved 1
gpw_bondspot_marketinformation_xdp_v6_8.seventh_reserved_1.size = 1

-- Parse: Seventh Reserved 1
gpw_bondspot_marketinformation_xdp_v6_8.seventh_reserved_1.parse = TvbRange.bytes

-- Display: Seventh Reserved 1
gpw_bondspot_marketinformation_xdp_v6_8.seventh_reserved_1.display = function(value)
  return "Seventh Reserved 1: "..value
end

-- Dissect: Seventh Reserved 1
gpw_bondspot_marketinformation_xdp_v6_8.seventh_reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.seventh_reserved_1.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.seventh_reserved_1.parse(range):tohex(false, " ")
  local display = gpw_bondspot_marketinformation_xdp_v6_8.seventh_reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.seventh_reserved_1, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Shares Out: For BondSpot ONLY: Number of quoted instrument For WSE: filled with zero

gpw_bondspot_marketinformation_xdp_v6_8.shares_out = {}

-- Size: Shares Out
gpw_bondspot_marketinformation_xdp_v6_8.shares_out.size = 8

-- Parse: Shares Out
gpw_bondspot_marketinformation_xdp_v6_8.shares_out.parse = TvbRange.uint64

-- Display: Shares Out
gpw_bondspot_marketinformation_xdp_v6_8.shares_out.display = function(value)
  return "Shares Out: "..value
end

-- Dissect: Shares Out
gpw_bondspot_marketinformation_xdp_v6_8.shares_out.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.shares_out.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.shares_out.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.shares_out.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.shares_out, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Short Sale: Field should be ignored

gpw_bondspot_marketinformation_xdp_v6_8.short_sale = {}

-- Size: Short Sale
gpw_bondspot_marketinformation_xdp_v6_8.short_sale.size = 1

-- Parse: Short Sale
gpw_bondspot_marketinformation_xdp_v6_8.short_sale.parse = TvbRange.string

-- Display: Short Sale
gpw_bondspot_marketinformation_xdp_v6_8.short_sale.display = function(value)
  return "Short Sale: "..value
end

-- Dissect: Short Sale
gpw_bondspot_marketinformation_xdp_v6_8.short_sale.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.short_sale.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.short_sale.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.short_sale.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.short_sale, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Short Selling Trades Number: Field should be ignored

gpw_bondspot_marketinformation_xdp_v6_8.short_selling_trades_number = {}

-- Size: Short Selling Trades Number
gpw_bondspot_marketinformation_xdp_v6_8.short_selling_trades_number.size = 4

-- Parse: Short Selling Trades Number
gpw_bondspot_marketinformation_xdp_v6_8.short_selling_trades_number.parse = TvbRange.uint

-- Display: Short Selling Trades Number
gpw_bondspot_marketinformation_xdp_v6_8.short_selling_trades_number.display = function(value)
  return "Short Selling Trades Number: "..value
end

-- Dissect: Short Selling Trades Number
gpw_bondspot_marketinformation_xdp_v6_8.short_selling_trades_number.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.short_selling_trades_number.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.short_selling_trades_number.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.short_selling_trades_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.short_selling_trades_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sixth Reserved 1: For future use

gpw_bondspot_marketinformation_xdp_v6_8.sixth_reserved_1 = {}

-- Size: Sixth Reserved 1
gpw_bondspot_marketinformation_xdp_v6_8.sixth_reserved_1.size = 1

-- Parse: Sixth Reserved 1
gpw_bondspot_marketinformation_xdp_v6_8.sixth_reserved_1.parse = TvbRange.bytes

-- Display: Sixth Reserved 1
gpw_bondspot_marketinformation_xdp_v6_8.sixth_reserved_1.display = function(value)
  return "Sixth Reserved 1: "..value
end

-- Dissect: Sixth Reserved 1
gpw_bondspot_marketinformation_xdp_v6_8.sixth_reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.sixth_reserved_1.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.sixth_reserved_1.parse(range):tohex(false, " ")
  local display = gpw_bondspot_marketinformation_xdp_v6_8.sixth_reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.sixth_reserved_1, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Source Seq Num: This field specifies the sequence number assigned by the source system to this
-- message

gpw_bondspot_marketinformation_xdp_v6_8.source_seq_num = {}

-- Size: Source Seq Num
gpw_bondspot_marketinformation_xdp_v6_8.source_seq_num.size = 4

-- Parse: Source Seq Num
gpw_bondspot_marketinformation_xdp_v6_8.source_seq_num.parse = TvbRange.uint

-- Display: Source Seq Num
gpw_bondspot_marketinformation_xdp_v6_8.source_seq_num.display = function(value)
  return "Source Seq Num: "..value
end

-- Dissect: Source Seq Num
gpw_bondspot_marketinformation_xdp_v6_8.source_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.source_seq_num.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.source_seq_num.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.source_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.source_seq_num, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Source Time: This field specifies the message generation time

gpw_bondspot_marketinformation_xdp_v6_8.source_time = {}

-- Size: Source Time
gpw_bondspot_marketinformation_xdp_v6_8.source_time.size = 4

-- Parse: Source Time
gpw_bondspot_marketinformation_xdp_v6_8.source_time.parse = TvbRange.uint

-- Display: Source Time
gpw_bondspot_marketinformation_xdp_v6_8.source_time.display = function(value, buffer, offset, packet, parent)
  -- Raw display mode
  if gpw_bondspot_marketinformation_xdp_v6_8.timestamp_format == 0 then
    return "Source Time: "..value
  end

  -- Parse milliseconds since midnight
  local seconds = math.floor(value / 1000)
  local milliseconds = value % 1000

  -- Full datetime mode (the day the frame that carried it settled on)
  if gpw_bondspot_marketinformation_xdp_v6_8.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      local format = gpw_bondspot_marketinformation_xdp_v6_8.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Source Time: "..os.date(format, settled + seconds)..string.format("%03d", milliseconds)
    end
  end

  -- Time of day mode
  return "Source Time: "..os.date("!%H:%M:%S.", seconds)..string.format("%03d", milliseconds)
end

-- Dissect: Source Time
gpw_bondspot_marketinformation_xdp_v6_8.source_time.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.source_time.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.source_time.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.source_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.source_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Source Time Micro Secs: Number of micro seconds

gpw_bondspot_marketinformation_xdp_v6_8.source_time_micro_secs = {}

-- Size: Source Time Micro Secs
gpw_bondspot_marketinformation_xdp_v6_8.source_time_micro_secs.size = 2

-- Parse: Source Time Micro Secs
gpw_bondspot_marketinformation_xdp_v6_8.source_time_micro_secs.parse = TvbRange.uint

-- Display: Source Time Micro Secs
gpw_bondspot_marketinformation_xdp_v6_8.source_time_micro_secs.display = function(value)
  return "Source Time Micro Secs: "..value
end

-- Dissect: Source Time Micro Secs
gpw_bondspot_marketinformation_xdp_v6_8.source_time_micro_secs.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.source_time_micro_secs.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.source_time_micro_secs.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.source_time_micro_secs.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.source_time_micro_secs, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Split: This field informs that the securities are traded the first time after the change of the
-- nominal value of shares

gpw_bondspot_marketinformation_xdp_v6_8.split = {}

-- Size: Split
gpw_bondspot_marketinformation_xdp_v6_8.split.size = 2

-- Display: Split
gpw_bondspot_marketinformation_xdp_v6_8.split.labels = {
  ["pw"] = "Split: After The Change (pw)",
  ["zj"] = "Split: Change Of The Trading Unit From The Moment Of Change Until The Last Session Before The Date Of The Shares Merger (zj)",
}

gpw_bondspot_marketinformation_xdp_v6_8.split.display = function(value)
  return gpw_bondspot_marketinformation_xdp_v6_8.split.labels[value] or "Split: Unknown("..value..")"
end

-- Dissect: Split
gpw_bondspot_marketinformation_xdp_v6_8.split.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.split.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = gpw_bondspot_marketinformation_xdp_v6_8.split.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.split, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ss Market Maker: Field should be ignored Short sale eligibility for a capacity of a market maker

gpw_bondspot_marketinformation_xdp_v6_8.ss_market_maker = {}

-- Size: Ss Market Maker
gpw_bondspot_marketinformation_xdp_v6_8.ss_market_maker.size = 1

-- Parse: Ss Market Maker
gpw_bondspot_marketinformation_xdp_v6_8.ss_market_maker.parse = TvbRange.string

-- Display: Ss Market Maker
gpw_bondspot_marketinformation_xdp_v6_8.ss_market_maker.display = function(value)
  if value == "Y" then
    return "Ss Market Maker: Short Sale Is Authorized (Y)"
  end
  if value == "N" then
    return "Ss Market Maker: Short Sale Is Forbidden Which The 561 Session Summary Message Words As Suspended (N)"
  end
  if value == " " then
    return "Ss Market Maker: Not Significant For Warrants And Derivatives Instruments As Well As Instruments Traded On Ipo And To Segments (<whitespace>)"
  end

  return "Ss Market Maker: Unknown("..value..")"
end

-- Dissect: Ss Market Maker
gpw_bondspot_marketinformation_xdp_v6_8.ss_market_maker.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.ss_market_maker.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.ss_market_maker.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.ss_market_maker.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.ss_market_maker, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ss Non Market Maker: Field should be ignored Short sale eligibility for a capacity different from
-- market maker

gpw_bondspot_marketinformation_xdp_v6_8.ss_non_market_maker = {}

-- Size: Ss Non Market Maker
gpw_bondspot_marketinformation_xdp_v6_8.ss_non_market_maker.size = 1

-- Parse: Ss Non Market Maker
gpw_bondspot_marketinformation_xdp_v6_8.ss_non_market_maker.parse = TvbRange.string

-- Display: Ss Non Market Maker
gpw_bondspot_marketinformation_xdp_v6_8.ss_non_market_maker.display = function(value)
  if value == "Y" then
    return "Ss Non Market Maker: Short Sale Is Authorized (Y)"
  end
  if value == "N" then
    return "Ss Non Market Maker: Short Sale Is Forbidden Which The 561 Session Summary Message Words As Suspended (N)"
  end
  if value == " " then
    return "Ss Non Market Maker: Not Significant For Warrants And Derivatives Instruments As Well As Instruments Traded On Ipo And To Segments (<whitespace>)"
  end

  return "Ss Non Market Maker: Unknown("..value..")"
end

-- Dissect: Ss Non Market Maker
gpw_bondspot_marketinformation_xdp_v6_8.ss_non_market_maker.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.ss_non_market_maker.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.ss_non_market_maker.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.ss_non_market_maker.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.ss_non_market_maker, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Status Indicator: Defines the status of the instrument at the end of the stock exchange session

gpw_bondspot_marketinformation_xdp_v6_8.status_indicator = {}

-- Size: Status Indicator
gpw_bondspot_marketinformation_xdp_v6_8.status_indicator.size = 1

-- Parse: Status Indicator
gpw_bondspot_marketinformation_xdp_v6_8.status_indicator.parse = TvbRange.string

-- Display: Status Indicator
gpw_bondspot_marketinformation_xdp_v6_8.status_indicator.display = function(value)
  if value == "Z" then
    return "Status Indicator: Suspended (Z)"
  end
  if value == " " then
    return "Status Indicator: Active (<whitespace>)"
  end

  return "Status Indicator: Unknown("..value..")"
end

-- Dissect: Status Indicator
gpw_bondspot_marketinformation_xdp_v6_8.status_indicator.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.status_indicator.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.status_indicator.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.status_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.status_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Stock Exchange Code: Indicates the Market Place

gpw_bondspot_marketinformation_xdp_v6_8.stock_exchange_code = {}

-- Size: Stock Exchange Code
gpw_bondspot_marketinformation_xdp_v6_8.stock_exchange_code.size = 2

-- Parse: Stock Exchange Code
gpw_bondspot_marketinformation_xdp_v6_8.stock_exchange_code.parse = TvbRange.uint

-- Display: Stock Exchange Code
gpw_bondspot_marketinformation_xdp_v6_8.stock_exchange_code.labels = {
  [243] = "Stock Exchange Code: Warsaw Stock Exchange (243)",
  [986] = "Stock Exchange Code: Bond Spot Non Exchange Regulated Market (986)",
  [988] = "Stock Exchange Code: Treasury Bond Spot Poland (988)",
  [989] = "Stock Exchange Code: Bond Spot Ats (989)",
}

gpw_bondspot_marketinformation_xdp_v6_8.stock_exchange_code.display = function(value)
  return gpw_bondspot_marketinformation_xdp_v6_8.stock_exchange_code.labels[value] or "Stock Exchange Code: Unknown("..value..")"
end

-- Dissect: Stock Exchange Code
gpw_bondspot_marketinformation_xdp_v6_8.stock_exchange_code.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.stock_exchange_code.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.stock_exchange_code.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.stock_exchange_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.stock_exchange_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strike Currency: This field contains the currency in which the Warrant Strike Price is expressed

gpw_bondspot_marketinformation_xdp_v6_8.strike_currency = {}

-- Size: Strike Currency
gpw_bondspot_marketinformation_xdp_v6_8.strike_currency.size = 3

-- Display: Strike Currency
gpw_bondspot_marketinformation_xdp_v6_8.strike_currency.display = function(value)
  return "Strike Currency: "..value
end

-- Dissect: Strike Currency
gpw_bondspot_marketinformation_xdp_v6_8.strike_currency.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.strike_currency.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = gpw_bondspot_marketinformation_xdp_v6_8.strike_currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.strike_currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strike Currency Indicator: Change rate indicator for currency of the strike price Indicates if
-- the change rate will be applied to the currency defined for strike prices of the instrument

gpw_bondspot_marketinformation_xdp_v6_8.strike_currency_indicator = {}

-- Size: Strike Currency Indicator
gpw_bondspot_marketinformation_xdp_v6_8.strike_currency_indicator.size = 1

-- Parse: Strike Currency Indicator
gpw_bondspot_marketinformation_xdp_v6_8.strike_currency_indicator.parse = TvbRange.uint

-- Display: Strike Currency Indicator
gpw_bondspot_marketinformation_xdp_v6_8.strike_currency_indicator.display = function(value)
  return "Strike Currency Indicator: "..value
end

-- Dissect: Strike Currency Indicator
gpw_bondspot_marketinformation_xdp_v6_8.strike_currency_indicator.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.strike_currency_indicator.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.strike_currency_indicator.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.strike_currency_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.strike_currency_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strike Price: The specified price of an option contract at which the contract may be exercised,
-- whereby a call option buyer can buy the underlying or a put option buyer can sell the underlying

gpw_bondspot_marketinformation_xdp_v6_8.strike_price = {}

-- Size: Strike Price
gpw_bondspot_marketinformation_xdp_v6_8.strike_price.size = 4

-- Parse: Strike Price
gpw_bondspot_marketinformation_xdp_v6_8.strike_price.parse = TvbRange.uint

-- Display: Strike Price
gpw_bondspot_marketinformation_xdp_v6_8.strike_price.display = function(value)
  return "Strike Price: "..value
end

-- Dissect: Strike Price
gpw_bondspot_marketinformation_xdp_v6_8.strike_price.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.strike_price.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.strike_price.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strike Price Scale Code: Applicable to the strike price

gpw_bondspot_marketinformation_xdp_v6_8.strike_price_scale_code = {}

-- Size: Strike Price Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.strike_price_scale_code.size = 1

-- Parse: Strike Price Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.strike_price_scale_code.parse = TvbRange.uint

-- Display: Strike Price Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.strike_price_scale_code.display = function(value)
  return "Strike Price Scale Code: "..value
end

-- Dissect: Strike Price Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.strike_price_scale_code.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.strike_price_scale_code.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.strike_price_scale_code.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.strike_price_scale_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.strike_price_scale_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strike Scale Code: To be combined with StrikePrice

gpw_bondspot_marketinformation_xdp_v6_8.strike_scale_code = {}

-- Size: Strike Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.strike_scale_code.size = 1

-- Parse: Strike Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.strike_scale_code.parse = TvbRange.uint

-- Display: Strike Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.strike_scale_code.display = function(value)
  return "Strike Scale Code: "..value
end

-- Dissect: Strike Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.strike_scale_code.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.strike_scale_code.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.strike_scale_code.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.strike_scale_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.strike_scale_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Subscription Right: This field informs that the securities are traded the first time after
-- determining the subscription right

gpw_bondspot_marketinformation_xdp_v6_8.subscription_right = {}

-- Size: Subscription Right
gpw_bondspot_marketinformation_xdp_v6_8.subscription_right.size = 2

-- Display: Subscription Right
gpw_bondspot_marketinformation_xdp_v6_8.subscription_right.display = function(value)
  return "Subscription Right: "..value
end

-- Dissect: Subscription Right
gpw_bondspot_marketinformation_xdp_v6_8.subscription_right.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.subscription_right.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = gpw_bondspot_marketinformation_xdp_v6_8.subscription_right.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.subscription_right, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Delta: The field contains a symbol of Delta indicator from the current session

gpw_bondspot_marketinformation_xdp_v6_8.symbol_delta = {}

-- Size: Symbol Delta
gpw_bondspot_marketinformation_xdp_v6_8.symbol_delta.size = 1

-- Parse: Symbol Delta
gpw_bondspot_marketinformation_xdp_v6_8.symbol_delta.parse = TvbRange.string

-- Display: Symbol Delta
gpw_bondspot_marketinformation_xdp_v6_8.symbol_delta.display = function(value)
  if value == "+" then
    return "Symbol Delta: Positive Value (+)"
  end
  if value == "-" then
    return "Symbol Delta: Negative Value (-)"
  end
  if value == " " then
    return "Symbol Delta: Zero Value (<whitespace>)"
  end

  return "Symbol Delta: Unknown("..value..")"
end

-- Dissect: Symbol Delta
gpw_bondspot_marketinformation_xdp_v6_8.symbol_delta.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.symbol_delta.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.symbol_delta.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.symbol_delta.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.symbol_delta, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Gamma: The field contains a symbol of Gamma indicator from the current session

gpw_bondspot_marketinformation_xdp_v6_8.symbol_gamma = {}

-- Size: Symbol Gamma
gpw_bondspot_marketinformation_xdp_v6_8.symbol_gamma.size = 1

-- Parse: Symbol Gamma
gpw_bondspot_marketinformation_xdp_v6_8.symbol_gamma.parse = TvbRange.string

-- Display: Symbol Gamma
gpw_bondspot_marketinformation_xdp_v6_8.symbol_gamma.display = function(value)
  if value == "+" then
    return "Symbol Gamma: Positive Value (+)"
  end
  if value == "-" then
    return "Symbol Gamma: Negative Value (-)"
  end
  if value == " " then
    return "Symbol Gamma: Zero Value (<whitespace>)"
  end

  return "Symbol Gamma: Unknown("..value..")"
end

-- Dissect: Symbol Gamma
gpw_bondspot_marketinformation_xdp_v6_8.symbol_gamma.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.symbol_gamma.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.symbol_gamma.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.symbol_gamma.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.symbol_gamma, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Index: UTP-MD proprietary identification of the instrument

gpw_bondspot_marketinformation_xdp_v6_8.symbol_index = {}

-- Size: Symbol Index
gpw_bondspot_marketinformation_xdp_v6_8.symbol_index.size = 4

-- Parse: Symbol Index
gpw_bondspot_marketinformation_xdp_v6_8.symbol_index.parse = TvbRange.uint

-- Display: Symbol Index
gpw_bondspot_marketinformation_xdp_v6_8.symbol_index.display = function(value)
  return "Symbol Index: "..value
end

-- Dissect: Symbol Index
gpw_bondspot_marketinformation_xdp_v6_8.symbol_index.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.symbol_index.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.symbol_index.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.symbol_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.symbol_index, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Rho: The field contains a symbol of Rho indicator from the current session

gpw_bondspot_marketinformation_xdp_v6_8.symbol_rho = {}

-- Size: Symbol Rho
gpw_bondspot_marketinformation_xdp_v6_8.symbol_rho.size = 1

-- Parse: Symbol Rho
gpw_bondspot_marketinformation_xdp_v6_8.symbol_rho.parse = TvbRange.string

-- Display: Symbol Rho
gpw_bondspot_marketinformation_xdp_v6_8.symbol_rho.display = function(value)
  if value == "+" then
    return "Symbol Rho: Positive Value (+)"
  end
  if value == "-" then
    return "Symbol Rho: Negative Value (-)"
  end
  if value == " " then
    return "Symbol Rho: Zero Value (<whitespace>)"
  end

  return "Symbol Rho: Unknown("..value..")"
end

-- Dissect: Symbol Rho
gpw_bondspot_marketinformation_xdp_v6_8.symbol_rho.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.symbol_rho.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.symbol_rho.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.symbol_rho.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.symbol_rho, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Theta: The field contains a symbol of Theta indicator from the current session

gpw_bondspot_marketinformation_xdp_v6_8.symbol_theta = {}

-- Size: Symbol Theta
gpw_bondspot_marketinformation_xdp_v6_8.symbol_theta.size = 1

-- Parse: Symbol Theta
gpw_bondspot_marketinformation_xdp_v6_8.symbol_theta.parse = TvbRange.string

-- Display: Symbol Theta
gpw_bondspot_marketinformation_xdp_v6_8.symbol_theta.display = function(value)
  if value == "+" then
    return "Symbol Theta: Positive Value (+)"
  end
  if value == "-" then
    return "Symbol Theta: Negative Value (-)"
  end
  if value == " " then
    return "Symbol Theta: Zero Value (<whitespace>)"
  end

  return "Symbol Theta: Unknown("..value..")"
end

-- Dissect: Symbol Theta
gpw_bondspot_marketinformation_xdp_v6_8.symbol_theta.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.symbol_theta.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.symbol_theta.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.symbol_theta.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.symbol_theta, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Vega: The field contains a symbol of Vega indicator from the current session

gpw_bondspot_marketinformation_xdp_v6_8.symbol_vega = {}

-- Size: Symbol Vega
gpw_bondspot_marketinformation_xdp_v6_8.symbol_vega.size = 1

-- Parse: Symbol Vega
gpw_bondspot_marketinformation_xdp_v6_8.symbol_vega.parse = TvbRange.string

-- Display: Symbol Vega
gpw_bondspot_marketinformation_xdp_v6_8.symbol_vega.display = function(value)
  if value == "+" then
    return "Symbol Vega: Positive Value (+)"
  end
  if value == "-" then
    return "Symbol Vega: Negative Value (-)"
  end
  if value == " " then
    return "Symbol Vega: Zero Value (<whitespace>)"
  end

  return "Symbol Vega: Unknown("..value..")"
end

-- Dissect: Symbol Vega
gpw_bondspot_marketinformation_xdp_v6_8.symbol_vega.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.symbol_vega.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.symbol_vega.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.symbol_vega.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.symbol_vega, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- System Id: The ID of the originating Exchange/System of the message

gpw_bondspot_marketinformation_xdp_v6_8.system_id = {}

-- Size: System Id
gpw_bondspot_marketinformation_xdp_v6_8.system_id.size = 4

-- Parse: System Id
gpw_bondspot_marketinformation_xdp_v6_8.system_id.parse = TvbRange.uint

-- Display: System Id
gpw_bondspot_marketinformation_xdp_v6_8.system_id.labels = {
  [1] = "System Id: All Non Utp Systems (1)",
  [11] = "System Id: Utp Trading Unit 1 (11)",
  [12] = "System Id: Utp Trading Unit 2 (12)",
}

gpw_bondspot_marketinformation_xdp_v6_8.system_id.display = function(value)
  return gpw_bondspot_marketinformation_xdp_v6_8.system_id.labels[value] or "System Id: Unknown("..value..")"
end

-- Dissect: System Id
gpw_bondspot_marketinformation_xdp_v6_8.system_id.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.system_id.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.system_id.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.system_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.system_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tax Code: Not used

gpw_bondspot_marketinformation_xdp_v6_8.tax_code = {}

-- Size: Tax Code
gpw_bondspot_marketinformation_xdp_v6_8.tax_code.size = 1

-- Parse: Tax Code
gpw_bondspot_marketinformation_xdp_v6_8.tax_code.parse = TvbRange.uint

-- Display: Tax Code
gpw_bondspot_marketinformation_xdp_v6_8.tax_code.display = function(value)
  return "Tax Code: "..value
end

-- Dissect: Tax Code
gpw_bondspot_marketinformation_xdp_v6_8.tax_code.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.tax_code.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.tax_code.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.tax_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.tax_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Text

gpw_bondspot_marketinformation_xdp_v6_8.text = {}

-- Size: Text
gpw_bondspot_marketinformation_xdp_v6_8.text.size = 1000

-- Display: Text
gpw_bondspot_marketinformation_xdp_v6_8.text.display = function(value)
  return "Text: "..value
end

-- Dissect: Text
gpw_bondspot_marketinformation_xdp_v6_8.text.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.text.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = gpw_bondspot_marketinformation_xdp_v6_8.text.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.text, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Theta: Value of theta indicator from the current session

gpw_bondspot_marketinformation_xdp_v6_8.theta = {}

-- Size: Theta
gpw_bondspot_marketinformation_xdp_v6_8.theta.size = 4

-- Parse: Theta
gpw_bondspot_marketinformation_xdp_v6_8.theta.parse = TvbRange.uint

-- Display: Theta
gpw_bondspot_marketinformation_xdp_v6_8.theta.display = function(value)
  return "Theta: "..value
end

-- Dissect: Theta
gpw_bondspot_marketinformation_xdp_v6_8.theta.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.theta.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.theta.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.theta.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.theta, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Theta Scale Code: Applicable to the theta

gpw_bondspot_marketinformation_xdp_v6_8.theta_scale_code = {}

-- Size: Theta Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.theta_scale_code.size = 1

-- Parse: Theta Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.theta_scale_code.parse = TvbRange.uint

-- Display: Theta Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.theta_scale_code.display = function(value)
  return "Theta Scale Code: "..value
end

-- Dissect: Theta Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.theta_scale_code.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.theta_scale_code.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.theta_scale_code.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.theta_scale_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.theta_scale_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Third Reserved 1: For future use

gpw_bondspot_marketinformation_xdp_v6_8.third_reserved_1 = {}

-- Size: Third Reserved 1
gpw_bondspot_marketinformation_xdp_v6_8.third_reserved_1.size = 1

-- Parse: Third Reserved 1
gpw_bondspot_marketinformation_xdp_v6_8.third_reserved_1.parse = TvbRange.bytes

-- Display: Third Reserved 1
gpw_bondspot_marketinformation_xdp_v6_8.third_reserved_1.display = function(value)
  return "Third Reserved 1: "..value
end

-- Dissect: Third Reserved 1
gpw_bondspot_marketinformation_xdp_v6_8.third_reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.third_reserved_1.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.third_reserved_1.parse(range):tohex(false, " ")
  local display = gpw_bondspot_marketinformation_xdp_v6_8.third_reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.third_reserved_1, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Third Reserved 4: For future use

gpw_bondspot_marketinformation_xdp_v6_8.third_reserved_4 = {}

-- Size: Third Reserved 4
gpw_bondspot_marketinformation_xdp_v6_8.third_reserved_4.size = 4

-- Parse: Third Reserved 4
gpw_bondspot_marketinformation_xdp_v6_8.third_reserved_4.parse = TvbRange.bytes

-- Display: Third Reserved 4
gpw_bondspot_marketinformation_xdp_v6_8.third_reserved_4.display = function(value)
  return "Third Reserved 4: "..value
end

-- Dissect: Third Reserved 4
gpw_bondspot_marketinformation_xdp_v6_8.third_reserved_4.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.third_reserved_4.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.third_reserved_4.parse(range):tohex(false, " ")
  local display = gpw_bondspot_marketinformation_xdp_v6_8.third_reserved_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.third_reserved_4, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Time Lag Euronext Utc: Not used

gpw_bondspot_marketinformation_xdp_v6_8.time_lag_euronext_utc = {}

-- Size: Time Lag Euronext Utc
gpw_bondspot_marketinformation_xdp_v6_8.time_lag_euronext_utc.size = 5

-- Display: Time Lag Euronext Utc
gpw_bondspot_marketinformation_xdp_v6_8.time_lag_euronext_utc.display = function(value)
  return "Time Lag Euronext Utc: "..value
end

-- Dissect: Time Lag Euronext Utc
gpw_bondspot_marketinformation_xdp_v6_8.time_lag_euronext_utc.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.time_lag_euronext_utc.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = gpw_bondspot_marketinformation_xdp_v6_8.time_lag_euronext_utc.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.time_lag_euronext_utc, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time Lag Mi Fid Reg Utc: Not used

gpw_bondspot_marketinformation_xdp_v6_8.time_lag_mi_fid_reg_utc = {}

-- Size: Time Lag Mi Fid Reg Utc
gpw_bondspot_marketinformation_xdp_v6_8.time_lag_mi_fid_reg_utc.size = 5

-- Display: Time Lag Mi Fid Reg Utc
gpw_bondspot_marketinformation_xdp_v6_8.time_lag_mi_fid_reg_utc.display = function(value)
  return "Time Lag Mi Fid Reg Utc: "..value
end

-- Dissect: Time Lag Mi Fid Reg Utc
gpw_bondspot_marketinformation_xdp_v6_8.time_lag_mi_fid_reg_utc.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.time_lag_mi_fid_reg_utc.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = gpw_bondspot_marketinformation_xdp_v6_8.time_lag_mi_fid_reg_utc.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.time_lag_mi_fid_reg_utc, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Title

gpw_bondspot_marketinformation_xdp_v6_8.title = {}

-- Size: Title
gpw_bondspot_marketinformation_xdp_v6_8.title.size = 80

-- Display: Title
gpw_bondspot_marketinformation_xdp_v6_8.title.display = function(value)
  return "Title: "..value
end

-- Dissect: Title
gpw_bondspot_marketinformation_xdp_v6_8.title.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.title.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = gpw_bondspot_marketinformation_xdp_v6_8.title.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.title, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Code: For WSE: Trading code of the instrument

gpw_bondspot_marketinformation_xdp_v6_8.trading_code = {}

-- Size: Trading Code
gpw_bondspot_marketinformation_xdp_v6_8.trading_code.size = 12

-- Display: Trading Code
gpw_bondspot_marketinformation_xdp_v6_8.trading_code.display = function(value)
  return "Trading Code: "..value
end

-- Dissect: Trading Code
gpw_bondspot_marketinformation_xdp_v6_8.trading_code.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.trading_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = gpw_bondspot_marketinformation_xdp_v6_8.trading_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.trading_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Currency: Code of the currency in which the instrument is traded

gpw_bondspot_marketinformation_xdp_v6_8.trading_currency = {}

-- Size: Trading Currency
gpw_bondspot_marketinformation_xdp_v6_8.trading_currency.size = 3

-- Display: Trading Currency
gpw_bondspot_marketinformation_xdp_v6_8.trading_currency.display = function(value)
  return "Trading Currency: "..value
end

-- Dissect: Trading Currency
gpw_bondspot_marketinformation_xdp_v6_8.trading_currency.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.trading_currency.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = gpw_bondspot_marketinformation_xdp_v6_8.trading_currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.trading_currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Currency Indicator: Change rate indicator for currency of Instrument Traded Price

gpw_bondspot_marketinformation_xdp_v6_8.trading_currency_indicator = {}

-- Size: Trading Currency Indicator
gpw_bondspot_marketinformation_xdp_v6_8.trading_currency_indicator.size = 1

-- Parse: Trading Currency Indicator
gpw_bondspot_marketinformation_xdp_v6_8.trading_currency_indicator.parse = TvbRange.uint

-- Display: Trading Currency Indicator
gpw_bondspot_marketinformation_xdp_v6_8.trading_currency_indicator.display = function(value)
  return "Trading Currency Indicator: "..value
end

-- Dissect: Trading Currency Indicator
gpw_bondspot_marketinformation_xdp_v6_8.trading_currency_indicator.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.trading_currency_indicator.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.trading_currency_indicator.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.trading_currency_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.trading_currency_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Value: Accumulated value of all transactions concluded on a particular instrument during
-- the current stock exchange session

gpw_bondspot_marketinformation_xdp_v6_8.trading_value = {}

-- Size: Trading Value
gpw_bondspot_marketinformation_xdp_v6_8.trading_value.size = 8

-- Parse: Trading Value
gpw_bondspot_marketinformation_xdp_v6_8.trading_value.parse = TvbRange.uint64

-- Display: Trading Value
gpw_bondspot_marketinformation_xdp_v6_8.trading_value.display = function(value)
  return "Trading Value: "..value
end

-- Dissect: Trading Value
gpw_bondspot_marketinformation_xdp_v6_8.trading_value.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.trading_value.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.trading_value.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.trading_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.trading_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Value Currency: The field comprises the trading value expressed in trading currency

gpw_bondspot_marketinformation_xdp_v6_8.trading_value_currency = {}

-- Size: Trading Value Currency
gpw_bondspot_marketinformation_xdp_v6_8.trading_value_currency.size = 8

-- Parse: Trading Value Currency
gpw_bondspot_marketinformation_xdp_v6_8.trading_value_currency.parse = TvbRange.uint64

-- Display: Trading Value Currency
gpw_bondspot_marketinformation_xdp_v6_8.trading_value_currency.display = function(value)
  return "Trading Value Currency: "..value
end

-- Dissect: Trading Value Currency
gpw_bondspot_marketinformation_xdp_v6_8.trading_value_currency.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.trading_value_currency.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.trading_value_currency.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.trading_value_currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.trading_value_currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Value Currency Scale Code: Applicable to the trading value

gpw_bondspot_marketinformation_xdp_v6_8.trading_value_currency_scale_code = {}

-- Size: Trading Value Currency Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.trading_value_currency_scale_code.size = 1

-- Parse: Trading Value Currency Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.trading_value_currency_scale_code.parse = TvbRange.uint

-- Display: Trading Value Currency Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.trading_value_currency_scale_code.display = function(value)
  return "Trading Value Currency Scale Code: "..value
end

-- Dissect: Trading Value Currency Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.trading_value_currency_scale_code.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.trading_value_currency_scale_code.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.trading_value_currency_scale_code.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.trading_value_currency_scale_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.trading_value_currency_scale_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Value Scale Code: Applicable to the trading value

gpw_bondspot_marketinformation_xdp_v6_8.trading_value_scale_code = {}

-- Size: Trading Value Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.trading_value_scale_code.size = 1

-- Parse: Trading Value Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.trading_value_scale_code.parse = TvbRange.uint

-- Display: Trading Value Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.trading_value_scale_code.display = function(value)
  return "Trading Value Scale Code: "..value
end

-- Dissect: Trading Value Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.trading_value_scale_code.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.trading_value_scale_code.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.trading_value_scale_code.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.trading_value_scale_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.trading_value_scale_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Volume: Accumulated trading volume of all transactions concluded on a particular
-- instrument during the current session

gpw_bondspot_marketinformation_xdp_v6_8.trading_volume = {}

-- Size: Trading Volume
gpw_bondspot_marketinformation_xdp_v6_8.trading_volume.size = 4

-- Parse: Trading Volume
gpw_bondspot_marketinformation_xdp_v6_8.trading_volume.parse = TvbRange.uint

-- Display: Trading Volume
gpw_bondspot_marketinformation_xdp_v6_8.trading_volume.display = function(value)
  return "Trading Volume: "..value
end

-- Dissect: Trading Volume
gpw_bondspot_marketinformation_xdp_v6_8.trading_volume.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.trading_volume.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.trading_volume.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.trading_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.trading_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Transactions Number: The total number of transactions concluded on a particular instrument during
-- the current market session

gpw_bondspot_marketinformation_xdp_v6_8.transactions_number = {}

-- Size: Transactions Number
gpw_bondspot_marketinformation_xdp_v6_8.transactions_number.size = 4

-- Parse: Transactions Number
gpw_bondspot_marketinformation_xdp_v6_8.transactions_number.parse = TvbRange.uint

-- Display: Transactions Number
gpw_bondspot_marketinformation_xdp_v6_8.transactions_number.display = function(value)
  return "Transactions Number: "..value
end

-- Dissect: Transactions Number
gpw_bondspot_marketinformation_xdp_v6_8.transactions_number.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.transactions_number.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.transactions_number.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.transactions_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.transactions_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Type Of Corporate Event: Indicates the last type of corporate event that has occurred on an
-- instrument, such as detachment of rights, or of coupons

gpw_bondspot_marketinformation_xdp_v6_8.type_of_corporate_event = {}

-- Size: Type Of Corporate Event
gpw_bondspot_marketinformation_xdp_v6_8.type_of_corporate_event.size = 2

-- Display: Type Of Corporate Event
gpw_bondspot_marketinformation_xdp_v6_8.type_of_corporate_event.labels = {
  ["00"] = "Type Of Corporate Event: No Specific Event (00)",
  ["01"] = "Type Of Corporate Event: Dividend Payment In Cash Or In Stocks (01)",
  ["03"] = "Type Of Corporate Event: Interest Payment Bonds For Which The Price Is Expressed In Of The Nominal (03)",
  ["04"] = "Type Of Corporate Event: Split (04)",
  ["05"] = "Type Of Corporate Event: Bonus Ie Attribution (05)",
  ["09"] = "Type Of Corporate Event: Reverse Split (09)",
  ["12"] = "Type Of Corporate Event: Purge Of The Order Book In The Absence Of A Corporate Event Eg Following The Modification Of The Variable Tick Of The Listed Instrument (12)",
  ["17"] = "Type Of Corporate Event: Spin Off (17)",
  ["18"] = "Type Of Corporate Event: Rights (18)",
  ["19"] = "Type Of Corporate Event: Bonus And Rights (19)",
  ["20"] = "Type Of Corporate Event: Bonus Also Entitled For Rights (20)",
  ["21"] = "Type Of Corporate Event: Rights Also Entitled For Bonus (21)",
  ["99"] = "Type Of Corporate Event: Multiple Corporate Events (99)",
}

gpw_bondspot_marketinformation_xdp_v6_8.type_of_corporate_event.display = function(value)
  return gpw_bondspot_marketinformation_xdp_v6_8.type_of_corporate_event.labels[value] or "Type Of Corporate Event: Unknown("..value..")"
end

-- Dissect: Type Of Corporate Event
gpw_bondspot_marketinformation_xdp_v6_8.type_of_corporate_event.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.type_of_corporate_event.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = gpw_bondspot_marketinformation_xdp_v6_8.type_of_corporate_event.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.type_of_corporate_event, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Type Of Derivatives: Type of derivative instrument associated to the security

gpw_bondspot_marketinformation_xdp_v6_8.type_of_derivatives = {}

-- Size: Type Of Derivatives
gpw_bondspot_marketinformation_xdp_v6_8.type_of_derivatives.size = 1

-- Parse: Type Of Derivatives
gpw_bondspot_marketinformation_xdp_v6_8.type_of_derivatives.parse = TvbRange.string

-- Display: Type Of Derivatives
gpw_bondspot_marketinformation_xdp_v6_8.type_of_derivatives.labels = {
  ["1"] = "Type Of Derivatives: Inav Indicative Net Asset Value For Etf Exchange Traded Funds (1)",
  ["4"] = "Type Of Derivatives: Supports Short Terms Options (4)",
  ["6"] = "Type Of Derivatives: Supports Long Term Options (6)",
  ["9"] = "Type Of Derivatives: No (9)",
}

gpw_bondspot_marketinformation_xdp_v6_8.type_of_derivatives.display = function(value)
  return gpw_bondspot_marketinformation_xdp_v6_8.type_of_derivatives.labels[value] or "Type Of Derivatives: Unknown("..value..")"
end

-- Dissect: Type Of Derivatives
gpw_bondspot_marketinformation_xdp_v6_8.type_of_derivatives.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.type_of_derivatives.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.type_of_derivatives.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.type_of_derivatives.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.type_of_derivatives, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Type Of Instrument

gpw_bondspot_marketinformation_xdp_v6_8.type_of_instrument = {}

-- Size: Type Of Instrument
gpw_bondspot_marketinformation_xdp_v6_8.type_of_instrument.size = 2

-- Parse: Type Of Instrument
gpw_bondspot_marketinformation_xdp_v6_8.type_of_instrument.parse = TvbRange.uint

-- Display: Type Of Instrument
gpw_bondspot_marketinformation_xdp_v6_8.type_of_instrument.labels = {
  [0] = "Type Of Instrument: Index (0)",
  [100] = "Type Of Instrument: Equity Ordinary Shares (100)",
  [101] = "Type Of Instrument: Equity Preferred Shares (101)",
  [102] = "Type Of Instrument: Equity Preference Shares (102)",
  [103] = "Type Of Instrument: Equity Convertible Shares (103)",
  [104] = "Type Of Instrument: Equity Depositary Receipts (104)",
  [105] = "Type Of Instrument: Equity Unit Trust Units (105)",
  [106] = "Type Of Instrument: Equity Investment Trust Shares (106)",
  [107] = "Type Of Instrument: Equity National Fund Certificates (107)",
  [108] = "Type Of Instrument: Equity Linked Allotment Rights (108)",
  [109] = "Type Of Instrument: Equity Linked Subscription Rights (109)",
  [110] = "Type Of Instrument: Equity Linked Issue Rights (110)",
  [111] = "Type Of Instrument: Structured Product Cash Certificates (111)",
  [112] = "Type Of Instrument: Equity Linked Subscription Warrants (112)",
  [200] = "Type Of Instrument: Bond Bonds (200)",
  [201] = "Type Of Instrument: Bond Treasury Bonds (201)",
  [202] = "Type Of Instrument: Bond Treasury Notes (202)",
  [203] = "Type Of Instrument: Bond Treasury Bills (203)",
  [204] = "Type Of Instrument: Bond Municipal Bond (204)",
  [205] = "Type Of Instrument: Bond Corporate Bonds (205)",
  [206] = "Type Of Instrument: Bond Commercial Papers (206)",
  [207] = "Type Of Instrument: Bond Convertible Bonds (207)",
  [208] = "Type Of Instrument: Bond Mortgage Backed Bonds (208)",
  [209] = "Type Of Instrument: Bond Public Mortgage Bonds (209)",
  [210] = "Type Of Instrument: Structured Product Cash Structured Bonds (210)",
  [300] = "Type Of Instrument: Tracker Etf (300)",
  [301] = "Type Of Instrument: Tracker Etn (301)",
  [302] = "Type Of Instrument: Tracker Etc (302)",
  [303] = "Type Of Instrument: Tracker Etv (303)",
  [400] = "Type Of Instrument: Structured Product Warrants (400)",
  [401] = "Type Of Instrument: Structured Product Warrants With Knock Out (401)",
  [402] = "Type Of Instrument: Structured Product Certificates With Knock Out (402)",
  [403] = "Type Of Instrument: Structured Product Leveraged Structured Certificates (403)",
  [404] = "Type Of Instrument: Structured Product Certificates (404)",
  [410] = "Type Of Instrument: Structured Product Structured Bonds (410)",
  [500] = "Type Of Instrument: Futures Futures (500)",
  [600] = "Type Of Instrument: Options Vanilla Options (600)",
  [601] = "Type Of Instrument: Options Binary Options (601)",
  [700] = "Type Of Instrument: Participation Unit Index Participation Units (700)",
}

gpw_bondspot_marketinformation_xdp_v6_8.type_of_instrument.display = function(value)
  return gpw_bondspot_marketinformation_xdp_v6_8.type_of_instrument.labels[value] or "Type Of Instrument: Unknown("..value..")"
end

-- Dissect: Type Of Instrument
gpw_bondspot_marketinformation_xdp_v6_8.type_of_instrument.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.type_of_instrument.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.type_of_instrument.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.type_of_instrument.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.type_of_instrument, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Type Of Market Admission: Not used

gpw_bondspot_marketinformation_xdp_v6_8.type_of_market_admission = {}

-- Size: Type Of Market Admission
gpw_bondspot_marketinformation_xdp_v6_8.type_of_market_admission.size = 1

-- Parse: Type Of Market Admission
gpw_bondspot_marketinformation_xdp_v6_8.type_of_market_admission.parse = TvbRange.string

-- Display: Type Of Market Admission
gpw_bondspot_marketinformation_xdp_v6_8.type_of_market_admission.display = function(value)
  return "Type Of Market Admission: "..value
end

-- Dissect: Type Of Market Admission
gpw_bondspot_marketinformation_xdp_v6_8.type_of_market_admission.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.type_of_market_admission.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.type_of_market_admission.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.type_of_market_admission.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.type_of_market_admission, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Isin Code: Gives the ISIN Code of a warrant or a derivatives instrument

gpw_bondspot_marketinformation_xdp_v6_8.underlying_isin_code = {}

-- Size: Underlying Isin Code
gpw_bondspot_marketinformation_xdp_v6_8.underlying_isin_code.size = 12

-- Display: Underlying Isin Code
gpw_bondspot_marketinformation_xdp_v6_8.underlying_isin_code.display = function(value)
  return "Underlying Isin Code: "..value
end

-- Dissect: Underlying Isin Code
gpw_bondspot_marketinformation_xdp_v6_8.underlying_isin_code.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.underlying_isin_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = gpw_bondspot_marketinformation_xdp_v6_8.underlying_isin_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.underlying_isin_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Repo Isin Code: Underlying security (security used in the loan quotation system) for
-- loan contracts at given value on centralized lending market

gpw_bondspot_marketinformation_xdp_v6_8.underlying_repo_isin_code = {}

-- Size: Underlying Repo Isin Code
gpw_bondspot_marketinformation_xdp_v6_8.underlying_repo_isin_code.size = 12

-- Display: Underlying Repo Isin Code
gpw_bondspot_marketinformation_xdp_v6_8.underlying_repo_isin_code.display = function(value)
  return "Underlying Repo Isin Code: "..value
end

-- Dissect: Underlying Repo Isin Code
gpw_bondspot_marketinformation_xdp_v6_8.underlying_repo_isin_code.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.underlying_repo_isin_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = gpw_bondspot_marketinformation_xdp_v6_8.underlying_repo_isin_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.underlying_repo_isin_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Us Indicators: Not used

gpw_bondspot_marketinformation_xdp_v6_8.us_indicators = {}

-- Size: Us Indicators
gpw_bondspot_marketinformation_xdp_v6_8.us_indicators.size = 7

-- Display: Us Indicators
gpw_bondspot_marketinformation_xdp_v6_8.us_indicators.display = function(value)
  return "Us Indicators: "..value
end

-- Dissect: Us Indicators
gpw_bondspot_marketinformation_xdp_v6_8.us_indicators.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.us_indicators.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = gpw_bondspot_marketinformation_xdp_v6_8.us_indicators.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.us_indicators, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Value Block Trades: The total turnover value of block trades concluded on a particular instrument
-- during the current trading session

gpw_bondspot_marketinformation_xdp_v6_8.value_block_trades = {}

-- Size: Value Block Trades
gpw_bondspot_marketinformation_xdp_v6_8.value_block_trades.size = 4

-- Parse: Value Block Trades
gpw_bondspot_marketinformation_xdp_v6_8.value_block_trades.parse = TvbRange.uint

-- Display: Value Block Trades
gpw_bondspot_marketinformation_xdp_v6_8.value_block_trades.display = function(value)
  return "Value Block Trades: "..value
end

-- Dissect: Value Block Trades
gpw_bondspot_marketinformation_xdp_v6_8.value_block_trades.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.value_block_trades.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.value_block_trades.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.value_block_trades.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.value_block_trades, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Value Block Trades Scale Code: Applicable to the value of the block trades

gpw_bondspot_marketinformation_xdp_v6_8.value_block_trades_scale_code = {}

-- Size: Value Block Trades Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.value_block_trades_scale_code.size = 1

-- Parse: Value Block Trades Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.value_block_trades_scale_code.parse = TvbRange.uint

-- Display: Value Block Trades Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.value_block_trades_scale_code.display = function(value)
  return "Value Block Trades Scale Code: "..value
end

-- Dissect: Value Block Trades Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.value_block_trades_scale_code.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.value_block_trades_scale_code.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.value_block_trades_scale_code.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.value_block_trades_scale_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.value_block_trades_scale_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Value Short Selling Trades: Field should be ignored

gpw_bondspot_marketinformation_xdp_v6_8.value_short_selling_trades = {}

-- Size: Value Short Selling Trades
gpw_bondspot_marketinformation_xdp_v6_8.value_short_selling_trades.size = 4

-- Parse: Value Short Selling Trades
gpw_bondspot_marketinformation_xdp_v6_8.value_short_selling_trades.parse = TvbRange.uint

-- Display: Value Short Selling Trades
gpw_bondspot_marketinformation_xdp_v6_8.value_short_selling_trades.display = function(value)
  return "Value Short Selling Trades: "..value
end

-- Dissect: Value Short Selling Trades
gpw_bondspot_marketinformation_xdp_v6_8.value_short_selling_trades.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.value_short_selling_trades.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.value_short_selling_trades.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.value_short_selling_trades.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.value_short_selling_trades, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Value Short Selling Trades Scale Code: Field should be ignored

gpw_bondspot_marketinformation_xdp_v6_8.value_short_selling_trades_scale_code = {}

-- Size: Value Short Selling Trades Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.value_short_selling_trades_scale_code.size = 1

-- Parse: Value Short Selling Trades Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.value_short_selling_trades_scale_code.parse = TvbRange.uint

-- Display: Value Short Selling Trades Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.value_short_selling_trades_scale_code.display = function(value)
  return "Value Short Selling Trades Scale Code: "..value
end

-- Dissect: Value Short Selling Trades Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.value_short_selling_trades_scale_code.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.value_short_selling_trades_scale_code.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.value_short_selling_trades_scale_code.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.value_short_selling_trades_scale_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.value_short_selling_trades_scale_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Vega: Value of vega indicator from the current session

gpw_bondspot_marketinformation_xdp_v6_8.vega = {}

-- Size: Vega
gpw_bondspot_marketinformation_xdp_v6_8.vega.size = 4

-- Parse: Vega
gpw_bondspot_marketinformation_xdp_v6_8.vega.parse = TvbRange.uint

-- Display: Vega
gpw_bondspot_marketinformation_xdp_v6_8.vega.display = function(value)
  return "Vega: "..value
end

-- Dissect: Vega
gpw_bondspot_marketinformation_xdp_v6_8.vega.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.vega.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.vega.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.vega.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.vega, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Vega Scale Code: Applicable to the vega

gpw_bondspot_marketinformation_xdp_v6_8.vega_scale_code = {}

-- Size: Vega Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.vega_scale_code.size = 1

-- Parse: Vega Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.vega_scale_code.parse = TvbRange.uint

-- Display: Vega Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.vega_scale_code.display = function(value)
  return "Vega Scale Code: "..value
end

-- Dissect: Vega Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.vega_scale_code.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.vega_scale_code.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.vega_scale_code.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.vega_scale_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.vega_scale_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Volatility: Volatility to be calculated is based on the implied volatility (provided in field
-- ImpliedVolatility) according to algorithm worked out by the WSE, which is available on the
-- website: www.opcje.gpw.pl

gpw_bondspot_marketinformation_xdp_v6_8.volatility = {}

-- Size: Volatility
gpw_bondspot_marketinformation_xdp_v6_8.volatility.size = 4

-- Parse: Volatility
gpw_bondspot_marketinformation_xdp_v6_8.volatility.parse = TvbRange.uint

-- Display: Volatility
gpw_bondspot_marketinformation_xdp_v6_8.volatility.display = function(value)
  return "Volatility: "..value
end

-- Dissect: Volatility
gpw_bondspot_marketinformation_xdp_v6_8.volatility.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.volatility.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.volatility.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.volatility.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.volatility, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Volatility Scale Code: Applicable to the volatility

gpw_bondspot_marketinformation_xdp_v6_8.volatility_scale_code = {}

-- Size: Volatility Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.volatility_scale_code.size = 1

-- Parse: Volatility Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.volatility_scale_code.parse = TvbRange.uint

-- Display: Volatility Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.volatility_scale_code.display = function(value)
  return "Volatility Scale Code: "..value
end

-- Dissect: Volatility Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.volatility_scale_code.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.volatility_scale_code.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.volatility_scale_code.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.volatility_scale_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.volatility_scale_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Volume Block Trades: The total turnover volume of block trades concluded on a particular
-- instrument during the current trading session

gpw_bondspot_marketinformation_xdp_v6_8.volume_block_trades = {}

-- Size: Volume Block Trades
gpw_bondspot_marketinformation_xdp_v6_8.volume_block_trades.size = 4

-- Parse: Volume Block Trades
gpw_bondspot_marketinformation_xdp_v6_8.volume_block_trades.parse = TvbRange.uint

-- Display: Volume Block Trades
gpw_bondspot_marketinformation_xdp_v6_8.volume_block_trades.display = function(value)
  return "Volume Block Trades: "..value
end

-- Dissect: Volume Block Trades
gpw_bondspot_marketinformation_xdp_v6_8.volume_block_trades.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.volume_block_trades.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.volume_block_trades.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.volume_block_trades.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.volume_block_trades, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Volume Short Selling Trades: Field should be ignored

gpw_bondspot_marketinformation_xdp_v6_8.volume_short_selling_trades = {}

-- Size: Volume Short Selling Trades
gpw_bondspot_marketinformation_xdp_v6_8.volume_short_selling_trades.size = 4

-- Parse: Volume Short Selling Trades
gpw_bondspot_marketinformation_xdp_v6_8.volume_short_selling_trades.parse = TvbRange.uint

-- Display: Volume Short Selling Trades
gpw_bondspot_marketinformation_xdp_v6_8.volume_short_selling_trades.display = function(value)
  return "Volume Short Selling Trades: "..value
end

-- Dissect: Volume Short Selling Trades
gpw_bondspot_marketinformation_xdp_v6_8.volume_short_selling_trades.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.volume_short_selling_trades.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.volume_short_selling_trades.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.volume_short_selling_trades.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.volume_short_selling_trades, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Vwap Blocktrade: Volume weighted average price of block trades for a particular instrument during
-- a particular trading session, calculated according the following algorithm: ( TCS trade price *
-- TCS trade volume ) /  (TCS trade volume) If no block trades were concluded during the trading
-- session, the field is completed with zeros

gpw_bondspot_marketinformation_xdp_v6_8.vwap_blocktrade = {}

-- Size: Vwap Blocktrade
gpw_bondspot_marketinformation_xdp_v6_8.vwap_blocktrade.size = 4

-- Parse: Vwap Blocktrade
gpw_bondspot_marketinformation_xdp_v6_8.vwap_blocktrade.parse = TvbRange.uint

-- Display: Vwap Blocktrade
gpw_bondspot_marketinformation_xdp_v6_8.vwap_blocktrade.display = function(value)
  return "Vwap Blocktrade: "..value
end

-- Dissect: Vwap Blocktrade
gpw_bondspot_marketinformation_xdp_v6_8.vwap_blocktrade.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.vwap_blocktrade.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.vwap_blocktrade.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.vwap_blocktrade.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.vwap_blocktrade, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Vwap Blocktrade Scale Code: Applicable to the VWAP block trade

gpw_bondspot_marketinformation_xdp_v6_8.vwap_blocktrade_scale_code = {}

-- Size: Vwap Blocktrade Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.vwap_blocktrade_scale_code.size = 1

-- Parse: Vwap Blocktrade Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.vwap_blocktrade_scale_code.parse = TvbRange.uint

-- Display: Vwap Blocktrade Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.vwap_blocktrade_scale_code.display = function(value)
  return "Vwap Blocktrade Scale Code: "..value
end

-- Dissect: Vwap Blocktrade Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.vwap_blocktrade_scale_code.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.vwap_blocktrade_scale_code.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.vwap_blocktrade_scale_code.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.vwap_blocktrade_scale_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.vwap_blocktrade_scale_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Warrant Threshold Max: Maximum threshold for the warrant underlying

gpw_bondspot_marketinformation_xdp_v6_8.warrant_threshold_max = {}

-- Size: Warrant Threshold Max
gpw_bondspot_marketinformation_xdp_v6_8.warrant_threshold_max.size = 4

-- Parse: Warrant Threshold Max
gpw_bondspot_marketinformation_xdp_v6_8.warrant_threshold_max.parse = TvbRange.uint

-- Display: Warrant Threshold Max
gpw_bondspot_marketinformation_xdp_v6_8.warrant_threshold_max.display = function(value)
  return "Warrant Threshold Max: "..value
end

-- Dissect: Warrant Threshold Max
gpw_bondspot_marketinformation_xdp_v6_8.warrant_threshold_max.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.warrant_threshold_max.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.warrant_threshold_max.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.warrant_threshold_max.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.warrant_threshold_max, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Warrant Threshold Max Scale Code: To be combined with WarrantThresholdMax

gpw_bondspot_marketinformation_xdp_v6_8.warrant_threshold_max_scale_code = {}

-- Size: Warrant Threshold Max Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.warrant_threshold_max_scale_code.size = 1

-- Parse: Warrant Threshold Max Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.warrant_threshold_max_scale_code.parse = TvbRange.uint

-- Display: Warrant Threshold Max Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.warrant_threshold_max_scale_code.display = function(value)
  return "Warrant Threshold Max Scale Code: "..value
end

-- Dissect: Warrant Threshold Max Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.warrant_threshold_max_scale_code.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.warrant_threshold_max_scale_code.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.warrant_threshold_max_scale_code.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.warrant_threshold_max_scale_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.warrant_threshold_max_scale_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Warrant Threshold Min: Minimum threshold for the warrant underlying

gpw_bondspot_marketinformation_xdp_v6_8.warrant_threshold_min = {}

-- Size: Warrant Threshold Min
gpw_bondspot_marketinformation_xdp_v6_8.warrant_threshold_min.size = 4

-- Parse: Warrant Threshold Min
gpw_bondspot_marketinformation_xdp_v6_8.warrant_threshold_min.parse = TvbRange.uint

-- Display: Warrant Threshold Min
gpw_bondspot_marketinformation_xdp_v6_8.warrant_threshold_min.display = function(value)
  return "Warrant Threshold Min: "..value
end

-- Dissect: Warrant Threshold Min
gpw_bondspot_marketinformation_xdp_v6_8.warrant_threshold_min.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.warrant_threshold_min.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.warrant_threshold_min.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.warrant_threshold_min.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.warrant_threshold_min, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Warrant Threshold Min Scale Code: To be combined with WarrantThresholdMin

gpw_bondspot_marketinformation_xdp_v6_8.warrant_threshold_min_scale_code = {}

-- Size: Warrant Threshold Min Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.warrant_threshold_min_scale_code.size = 1

-- Parse: Warrant Threshold Min Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.warrant_threshold_min_scale_code.parse = TvbRange.uint

-- Display: Warrant Threshold Min Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.warrant_threshold_min_scale_code.display = function(value)
  return "Warrant Threshold Min Scale Code: "..value
end

-- Dissect: Warrant Threshold Min Scale Code
gpw_bondspot_marketinformation_xdp_v6_8.warrant_threshold_min_scale_code.dissect = function(buffer, offset, packet, parent)
  local length = gpw_bondspot_marketinformation_xdp_v6_8.warrant_threshold_min_scale_code.size
  local range = buffer(offset, length)
  local value = gpw_bondspot_marketinformation_xdp_v6_8.warrant_threshold_min_scale_code.parse(range)
  local display = gpw_bondspot_marketinformation_xdp_v6_8.warrant_threshold_min_scale_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.warrant_threshold_min_scale_code, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Gpw BondSpot MarketInformation Xdp 6.8
-----------------------------------------------------------------------

-- ***********************************************************************
-- Session Summary Message: This message contains statistical data

gpw_bondspot_marketinformation_xdp_v6_8.session_summary_message = {}

-- Size: Session Summary Message
gpw_bondspot_marketinformation_xdp_v6_8.session_summary_message.size =
  gpw_bondspot_marketinformation_xdp_v6_8.symbol_index.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.source_time.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.source_seq_num.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.date.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.multiplier.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.accumulated_interest.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.opening_price.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.maximum_price.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.minimum_price.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.closing_price.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.implied_volatility.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.average_weighted_price.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.reference_price.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.pct_change_price.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.dividend_rate.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.settlement_price.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.settlement_value.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.reserved_4.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.open_positions.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.trading_volume.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.transactions_number.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.trading_value.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.currency_price.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.delta.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.gamma.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.rho.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.theta.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.vega.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.end_trading.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.number_of_instruments.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.trading_value_currency.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.interest_rate.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.volatility.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.strike_price.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.short_selling_trades_number.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.volume_short_selling_trades.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.value_short_selling_trades.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.last_trade_date.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.last_trade_price.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.block_trades_number.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.volume_block_trades.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.value_block_trades.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.vwap_blocktrade.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.maximum_block_price.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.minimum_block_price.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.system_id.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.source_time_micro_secs.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.multiplier_scale_code.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.accumulated_interest_scale_code.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.opening_price_scale_code.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.maximum_price_scale_code.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.minimum_price_scale_code.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.closing_price_scale_code.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.implied_volatility_scale_code.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.average_weighted_price_scale_code.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.reference_price_scale_code.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.pct_change_price_scale_code.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.dividend_rate_scale_code.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.settlement_price_scale_code.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.settlement_value_scale_code.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.reserved_1.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.trading_value_scale_code.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.currency_price_scale_code.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.delta_scale_code.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.gamma_scale_code.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.rho_scale_code.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.theta_scale_code.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.vega_scale_code.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.trading_value_currency_scale_code.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.interest_rate_scale_code.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.volatility_scale_code.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.strike_price_scale_code.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.value_short_selling_trades_scale_code.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.last_trade_price_scale_code.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.value_block_trades_scale_code.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.vwap_blocktrade_scale_code.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.maximum_block_price_scale_code.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.minimum_block_price_scale_code.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.status_indicator.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.sector.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.market.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.second_reserved_1.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.short_sale.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.marker_pct_change_price.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.symbol_delta.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.symbol_gamma.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.symbol_rho.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.symbol_theta.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.symbol_vega.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.third_reserved_1.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.fourth_reserved_1.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.fifth_reserved_1.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.sixth_reserved_1.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.seventh_reserved_1.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.eighth_reserved_1.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.segment.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.lower_liquidity.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.dividend.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.subscription_right.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.split.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.interim_dividend_right.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.quotation_system.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.liquidity_support_pge.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.ninth_reserved_1.size

-- Display: Session Summary Message
gpw_bondspot_marketinformation_xdp_v6_8.session_summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Session Summary Message
gpw_bondspot_marketinformation_xdp_v6_8.session_summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol Index: Binary Int.
  index, symbol_index = gpw_bondspot_marketinformation_xdp_v6_8.symbol_index.dissect(buffer, index, packet, parent)

  -- Source Time: Binary Int.
  index, source_time = gpw_bondspot_marketinformation_xdp_v6_8.source_time.dissect(buffer, index, packet, parent)

  -- Source Seq Num: Binary Int.
  index, source_seq_num = gpw_bondspot_marketinformation_xdp_v6_8.source_seq_num.dissect(buffer, index, packet, parent)

  -- Date: Binary Int.
  index, date = gpw_bondspot_marketinformation_xdp_v6_8.date.dissect(buffer, index, packet, parent)

  -- Multiplier: Binary Int.
  index, multiplier = gpw_bondspot_marketinformation_xdp_v6_8.multiplier.dissect(buffer, index, packet, parent)

  -- Accumulated Interest: Binary Int.
  index, accumulated_interest = gpw_bondspot_marketinformation_xdp_v6_8.accumulated_interest.dissect(buffer, index, packet, parent)

  -- Opening Price: Binary Int.
  index, opening_price = gpw_bondspot_marketinformation_xdp_v6_8.opening_price.dissect(buffer, index, packet, parent)

  -- Maximum Price: Binary Int.
  index, maximum_price = gpw_bondspot_marketinformation_xdp_v6_8.maximum_price.dissect(buffer, index, packet, parent)

  -- Minimum Price: Binary Int.
  index, minimum_price = gpw_bondspot_marketinformation_xdp_v6_8.minimum_price.dissect(buffer, index, packet, parent)

  -- Closing Price: Binary Int.
  index, closing_price = gpw_bondspot_marketinformation_xdp_v6_8.closing_price.dissect(buffer, index, packet, parent)

  -- Implied Volatility: Binary Int.
  index, implied_volatility = gpw_bondspot_marketinformation_xdp_v6_8.implied_volatility.dissect(buffer, index, packet, parent)

  -- Average Weighted Price: Binary Int.
  index, average_weighted_price = gpw_bondspot_marketinformation_xdp_v6_8.average_weighted_price.dissect(buffer, index, packet, parent)

  -- Reference Price: Binary Int.
  index, reference_price = gpw_bondspot_marketinformation_xdp_v6_8.reference_price.dissect(buffer, index, packet, parent)

  -- Pct Change Price: Binary Int.
  index, pct_change_price = gpw_bondspot_marketinformation_xdp_v6_8.pct_change_price.dissect(buffer, index, packet, parent)

  -- Dividend Rate: Binary Int.
  index, dividend_rate = gpw_bondspot_marketinformation_xdp_v6_8.dividend_rate.dissect(buffer, index, packet, parent)

  -- Settlement Price: Binary Int.
  index, settlement_price = gpw_bondspot_marketinformation_xdp_v6_8.settlement_price.dissect(buffer, index, packet, parent)

  -- Settlement Value: Binary Int.
  index, settlement_value = gpw_bondspot_marketinformation_xdp_v6_8.settlement_value.dissect(buffer, index, packet, parent)

  -- Reserved 4: Binary Int.
  if show.padding then
    index, reserved_4 = gpw_bondspot_marketinformation_xdp_v6_8.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + gpw_bondspot_marketinformation_xdp_v6_8.reserved_4.size
  end

  -- Open Positions: Binary Int.
  index, open_positions = gpw_bondspot_marketinformation_xdp_v6_8.open_positions.dissect(buffer, index, packet, parent)

  -- Trading Volume: Binary Int.
  index, trading_volume = gpw_bondspot_marketinformation_xdp_v6_8.trading_volume.dissect(buffer, index, packet, parent)

  -- Transactions Number: Binary Int.
  index, transactions_number = gpw_bondspot_marketinformation_xdp_v6_8.transactions_number.dissect(buffer, index, packet, parent)

  -- Trading Value: Binary Int.
  index, trading_value = gpw_bondspot_marketinformation_xdp_v6_8.trading_value.dissect(buffer, index, packet, parent)

  -- Currency Price: Binary Int.
  index, currency_price = gpw_bondspot_marketinformation_xdp_v6_8.currency_price.dissect(buffer, index, packet, parent)

  -- Delta: Binary Int.
  index, delta = gpw_bondspot_marketinformation_xdp_v6_8.delta.dissect(buffer, index, packet, parent)

  -- Gamma: Binary Int.
  index, gamma = gpw_bondspot_marketinformation_xdp_v6_8.gamma.dissect(buffer, index, packet, parent)

  -- Rho: Binary Int.
  index, rho = gpw_bondspot_marketinformation_xdp_v6_8.rho.dissect(buffer, index, packet, parent)

  -- Theta: Binary Int.
  index, theta = gpw_bondspot_marketinformation_xdp_v6_8.theta.dissect(buffer, index, packet, parent)

  -- Vega: Binary Int.
  index, vega = gpw_bondspot_marketinformation_xdp_v6_8.vega.dissect(buffer, index, packet, parent)

  -- End Trading: Binary Int.
  index, end_trading = gpw_bondspot_marketinformation_xdp_v6_8.end_trading.dissect(buffer, index, packet, parent)

  -- Number Of Instruments: Binary Int.
  index, number_of_instruments = gpw_bondspot_marketinformation_xdp_v6_8.number_of_instruments.dissect(buffer, index, packet, parent)

  -- Trading Value Currency: Binary Int.
  index, trading_value_currency = gpw_bondspot_marketinformation_xdp_v6_8.trading_value_currency.dissect(buffer, index, packet, parent)

  -- Interest Rate: Binary Int.
  index, interest_rate = gpw_bondspot_marketinformation_xdp_v6_8.interest_rate.dissect(buffer, index, packet, parent)

  -- Volatility: Binary Int.
  index, volatility = gpw_bondspot_marketinformation_xdp_v6_8.volatility.dissect(buffer, index, packet, parent)

  -- Strike Price: Binary Int.
  index, strike_price = gpw_bondspot_marketinformation_xdp_v6_8.strike_price.dissect(buffer, index, packet, parent)

  -- Short Selling Trades Number: Binary Int.
  index, short_selling_trades_number = gpw_bondspot_marketinformation_xdp_v6_8.short_selling_trades_number.dissect(buffer, index, packet, parent)

  -- Volume Short Selling Trades: Binary Int.
  index, volume_short_selling_trades = gpw_bondspot_marketinformation_xdp_v6_8.volume_short_selling_trades.dissect(buffer, index, packet, parent)

  -- Value Short Selling Trades: Binary Int.
  index, value_short_selling_trades = gpw_bondspot_marketinformation_xdp_v6_8.value_short_selling_trades.dissect(buffer, index, packet, parent)

  -- Last Trade Date: Binary Int.
  index, last_trade_date = gpw_bondspot_marketinformation_xdp_v6_8.last_trade_date.dissect(buffer, index, packet, parent)

  -- Last Trade Price: Binary Int.
  index, last_trade_price = gpw_bondspot_marketinformation_xdp_v6_8.last_trade_price.dissect(buffer, index, packet, parent)

  -- Block Trades Number: Binary Int.
  index, block_trades_number = gpw_bondspot_marketinformation_xdp_v6_8.block_trades_number.dissect(buffer, index, packet, parent)

  -- Volume Block Trades: Binary Int.
  index, volume_block_trades = gpw_bondspot_marketinformation_xdp_v6_8.volume_block_trades.dissect(buffer, index, packet, parent)

  -- Value Block Trades: Binary Int.
  index, value_block_trades = gpw_bondspot_marketinformation_xdp_v6_8.value_block_trades.dissect(buffer, index, packet, parent)

  -- Vwap Blocktrade: Binary Int.
  index, vwap_blocktrade = gpw_bondspot_marketinformation_xdp_v6_8.vwap_blocktrade.dissect(buffer, index, packet, parent)

  -- Maximum Block Price: Binary Int.
  index, maximum_block_price = gpw_bondspot_marketinformation_xdp_v6_8.maximum_block_price.dissect(buffer, index, packet, parent)

  -- Minimum Block Price: Binary Int.
  index, minimum_block_price = gpw_bondspot_marketinformation_xdp_v6_8.minimum_block_price.dissect(buffer, index, packet, parent)

  -- System Id: Binary Int.
  index, system_id = gpw_bondspot_marketinformation_xdp_v6_8.system_id.dissect(buffer, index, packet, parent)

  -- Source Time Micro Secs: Binary Int.
  index, source_time_micro_secs = gpw_bondspot_marketinformation_xdp_v6_8.source_time_micro_secs.dissect(buffer, index, packet, parent)

  -- Multiplier Scale Code: Binary Int.
  index, multiplier_scale_code = gpw_bondspot_marketinformation_xdp_v6_8.multiplier_scale_code.dissect(buffer, index, packet, parent)

  -- Accumulated Interest Scale Code: Binary Int.
  index, accumulated_interest_scale_code = gpw_bondspot_marketinformation_xdp_v6_8.accumulated_interest_scale_code.dissect(buffer, index, packet, parent)

  -- Opening Price Scale Code: Binary Int.
  index, opening_price_scale_code = gpw_bondspot_marketinformation_xdp_v6_8.opening_price_scale_code.dissect(buffer, index, packet, parent)

  -- Maximum Price Scale Code: Binary Int.
  index, maximum_price_scale_code = gpw_bondspot_marketinformation_xdp_v6_8.maximum_price_scale_code.dissect(buffer, index, packet, parent)

  -- Minimum Price Scale Code: Binary Int.
  index, minimum_price_scale_code = gpw_bondspot_marketinformation_xdp_v6_8.minimum_price_scale_code.dissect(buffer, index, packet, parent)

  -- Closing Price Scale Code: Binary Int.
  index, closing_price_scale_code = gpw_bondspot_marketinformation_xdp_v6_8.closing_price_scale_code.dissect(buffer, index, packet, parent)

  -- Implied Volatility Scale Code: Binary Int.
  index, implied_volatility_scale_code = gpw_bondspot_marketinformation_xdp_v6_8.implied_volatility_scale_code.dissect(buffer, index, packet, parent)

  -- Average Weighted Price Scale Code: Binary Int.
  index, average_weighted_price_scale_code = gpw_bondspot_marketinformation_xdp_v6_8.average_weighted_price_scale_code.dissect(buffer, index, packet, parent)

  -- Reference Price Scale Code: Binary Int.
  index, reference_price_scale_code = gpw_bondspot_marketinformation_xdp_v6_8.reference_price_scale_code.dissect(buffer, index, packet, parent)

  -- Pct Change Price Scale Code: Binary Int.
  index, pct_change_price_scale_code = gpw_bondspot_marketinformation_xdp_v6_8.pct_change_price_scale_code.dissect(buffer, index, packet, parent)

  -- Dividend Rate Scale Code: Binary Int.
  index, dividend_rate_scale_code = gpw_bondspot_marketinformation_xdp_v6_8.dividend_rate_scale_code.dissect(buffer, index, packet, parent)

  -- Settlement Price Scale Code: Binary Int.
  index, settlement_price_scale_code = gpw_bondspot_marketinformation_xdp_v6_8.settlement_price_scale_code.dissect(buffer, index, packet, parent)

  -- Settlement Value Scale Code: Binary Int.
  index, settlement_value_scale_code = gpw_bondspot_marketinformation_xdp_v6_8.settlement_value_scale_code.dissect(buffer, index, packet, parent)

  -- Reserved 1: Binary Int.
  if show.padding then
    index, reserved_1 = gpw_bondspot_marketinformation_xdp_v6_8.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + gpw_bondspot_marketinformation_xdp_v6_8.reserved_1.size
  end

  -- Trading Value Scale Code: Binary Int.
  index, trading_value_scale_code = gpw_bondspot_marketinformation_xdp_v6_8.trading_value_scale_code.dissect(buffer, index, packet, parent)

  -- Currency Price Scale Code: Binary Int.
  index, currency_price_scale_code = gpw_bondspot_marketinformation_xdp_v6_8.currency_price_scale_code.dissect(buffer, index, packet, parent)

  -- Delta Scale Code: Binary Int.
  index, delta_scale_code = gpw_bondspot_marketinformation_xdp_v6_8.delta_scale_code.dissect(buffer, index, packet, parent)

  -- Gamma Scale Code: Binary Int.
  index, gamma_scale_code = gpw_bondspot_marketinformation_xdp_v6_8.gamma_scale_code.dissect(buffer, index, packet, parent)

  -- Rho Scale Code: Binary Int.
  index, rho_scale_code = gpw_bondspot_marketinformation_xdp_v6_8.rho_scale_code.dissect(buffer, index, packet, parent)

  -- Theta Scale Code: Binary Int.
  index, theta_scale_code = gpw_bondspot_marketinformation_xdp_v6_8.theta_scale_code.dissect(buffer, index, packet, parent)

  -- Vega Scale Code: Binary Int.
  index, vega_scale_code = gpw_bondspot_marketinformation_xdp_v6_8.vega_scale_code.dissect(buffer, index, packet, parent)

  -- Trading Value Currency Scale Code: Binary Int.
  index, trading_value_currency_scale_code = gpw_bondspot_marketinformation_xdp_v6_8.trading_value_currency_scale_code.dissect(buffer, index, packet, parent)

  -- Interest Rate Scale Code: Binary Int.
  index, interest_rate_scale_code = gpw_bondspot_marketinformation_xdp_v6_8.interest_rate_scale_code.dissect(buffer, index, packet, parent)

  -- Volatility Scale Code: Binary Int.
  index, volatility_scale_code = gpw_bondspot_marketinformation_xdp_v6_8.volatility_scale_code.dissect(buffer, index, packet, parent)

  -- Strike Price Scale Code: Binary Int.
  index, strike_price_scale_code = gpw_bondspot_marketinformation_xdp_v6_8.strike_price_scale_code.dissect(buffer, index, packet, parent)

  -- Value Short Selling Trades Scale Code: Binary Int.
  index, value_short_selling_trades_scale_code = gpw_bondspot_marketinformation_xdp_v6_8.value_short_selling_trades_scale_code.dissect(buffer, index, packet, parent)

  -- Last Trade Price Scale Code: Binary Int.
  index, last_trade_price_scale_code = gpw_bondspot_marketinformation_xdp_v6_8.last_trade_price_scale_code.dissect(buffer, index, packet, parent)

  -- Value Block Trades Scale Code: Binary Int.
  index, value_block_trades_scale_code = gpw_bondspot_marketinformation_xdp_v6_8.value_block_trades_scale_code.dissect(buffer, index, packet, parent)

  -- Vwap Blocktrade Scale Code: Binary Int.
  index, vwap_blocktrade_scale_code = gpw_bondspot_marketinformation_xdp_v6_8.vwap_blocktrade_scale_code.dissect(buffer, index, packet, parent)

  -- Maximum Block Price Scale Code: Binary Int.
  index, maximum_block_price_scale_code = gpw_bondspot_marketinformation_xdp_v6_8.maximum_block_price_scale_code.dissect(buffer, index, packet, parent)

  -- Minimum Block Price Scale Code: Binary Int.
  index, minimum_block_price_scale_code = gpw_bondspot_marketinformation_xdp_v6_8.minimum_block_price_scale_code.dissect(buffer, index, packet, parent)

  -- Status Indicator: ASCII Str.
  index, status_indicator = gpw_bondspot_marketinformation_xdp_v6_8.status_indicator.dissect(buffer, index, packet, parent)

  -- Sector: ASCII Str.
  index, sector = gpw_bondspot_marketinformation_xdp_v6_8.sector.dissect(buffer, index, packet, parent)

  -- Market: ASCII Str.
  index, market = gpw_bondspot_marketinformation_xdp_v6_8.market.dissect(buffer, index, packet, parent)

  -- Second Reserved 1: Binary Int.
  if show.padding then
    index, second_reserved_1 = gpw_bondspot_marketinformation_xdp_v6_8.second_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + gpw_bondspot_marketinformation_xdp_v6_8.second_reserved_1.size
  end

  -- Short Sale: ASCII Str.
  index, short_sale = gpw_bondspot_marketinformation_xdp_v6_8.short_sale.dissect(buffer, index, packet, parent)

  -- Marker Pct Change Price: ASCII Str.
  index, marker_pct_change_price = gpw_bondspot_marketinformation_xdp_v6_8.marker_pct_change_price.dissect(buffer, index, packet, parent)

  -- Symbol Delta: ASCII Str.
  index, symbol_delta = gpw_bondspot_marketinformation_xdp_v6_8.symbol_delta.dissect(buffer, index, packet, parent)

  -- Symbol Gamma: ASCII Str.
  index, symbol_gamma = gpw_bondspot_marketinformation_xdp_v6_8.symbol_gamma.dissect(buffer, index, packet, parent)

  -- Symbol Rho: ASCII Str.
  index, symbol_rho = gpw_bondspot_marketinformation_xdp_v6_8.symbol_rho.dissect(buffer, index, packet, parent)

  -- Symbol Theta: ASCII Str.
  index, symbol_theta = gpw_bondspot_marketinformation_xdp_v6_8.symbol_theta.dissect(buffer, index, packet, parent)

  -- Symbol Vega: ASCII Str.
  index, symbol_vega = gpw_bondspot_marketinformation_xdp_v6_8.symbol_vega.dissect(buffer, index, packet, parent)

  -- Third Reserved 1: Binary Int.
  if show.padding then
    index, third_reserved_1 = gpw_bondspot_marketinformation_xdp_v6_8.third_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + gpw_bondspot_marketinformation_xdp_v6_8.third_reserved_1.size
  end

  -- Fourth Reserved 1: Binary Int.
  if show.padding then
    index, fourth_reserved_1 = gpw_bondspot_marketinformation_xdp_v6_8.fourth_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + gpw_bondspot_marketinformation_xdp_v6_8.fourth_reserved_1.size
  end

  -- Fifth Reserved 1: Binary Int.
  if show.padding then
    index, fifth_reserved_1 = gpw_bondspot_marketinformation_xdp_v6_8.fifth_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + gpw_bondspot_marketinformation_xdp_v6_8.fifth_reserved_1.size
  end

  -- Sixth Reserved 1: Binary Int.
  if show.padding then
    index, sixth_reserved_1 = gpw_bondspot_marketinformation_xdp_v6_8.sixth_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + gpw_bondspot_marketinformation_xdp_v6_8.sixth_reserved_1.size
  end

  -- Seventh Reserved 1: Binary Int.
  if show.padding then
    index, seventh_reserved_1 = gpw_bondspot_marketinformation_xdp_v6_8.seventh_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + gpw_bondspot_marketinformation_xdp_v6_8.seventh_reserved_1.size
  end

  -- Eighth Reserved 1: Binary Int.
  if show.padding then
    index, eighth_reserved_1 = gpw_bondspot_marketinformation_xdp_v6_8.eighth_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + gpw_bondspot_marketinformation_xdp_v6_8.eighth_reserved_1.size
  end

  -- Segment: ASCII Str.
  index, segment = gpw_bondspot_marketinformation_xdp_v6_8.segment.dissect(buffer, index, packet, parent)

  -- Lower Liquidity: ASCII Str.
  index, lower_liquidity = gpw_bondspot_marketinformation_xdp_v6_8.lower_liquidity.dissect(buffer, index, packet, parent)

  -- Dividend: ASCII Str.
  index, dividend = gpw_bondspot_marketinformation_xdp_v6_8.dividend.dissect(buffer, index, packet, parent)

  -- Subscription Right: ASCII Str.
  index, subscription_right = gpw_bondspot_marketinformation_xdp_v6_8.subscription_right.dissect(buffer, index, packet, parent)

  -- Split: ASCII Str.
  index, split = gpw_bondspot_marketinformation_xdp_v6_8.split.dissect(buffer, index, packet, parent)

  -- Interim Dividend Right: ASCII Str.
  index, interim_dividend_right = gpw_bondspot_marketinformation_xdp_v6_8.interim_dividend_right.dissect(buffer, index, packet, parent)

  -- Quotation System: ASCII Str.
  index, quotation_system = gpw_bondspot_marketinformation_xdp_v6_8.quotation_system.dissect(buffer, index, packet, parent)

  -- Liquidity Support Pge: ASCII Str.
  index, liquidity_support_pge = gpw_bondspot_marketinformation_xdp_v6_8.liquidity_support_pge.dissect(buffer, index, packet, parent)

  -- Ninth Reserved 1: Binary Int.
  if show.padding then
    index, ninth_reserved_1 = gpw_bondspot_marketinformation_xdp_v6_8.ninth_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + gpw_bondspot_marketinformation_xdp_v6_8.ninth_reserved_1.size
  end

  return index
end

-- Dissect: Session Summary Message
gpw_bondspot_marketinformation_xdp_v6_8.session_summary_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.session_summary_message, buffer(offset, 0))
    local index = gpw_bondspot_marketinformation_xdp_v6_8.session_summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_bondspot_marketinformation_xdp_v6_8.session_summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_bondspot_marketinformation_xdp_v6_8.session_summary_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Depositary List: The possible main depository organizations of an instrument. Section 1.2.10.3
-- gives the entry width, max 5 characters padded with zeros, and the field width, 25 bytes, so the
-- run is five entries; the document does not state the count in words. Used by the clearing house
-- to determine the relevant system for settling trades

gpw_bondspot_marketinformation_xdp_v6_8.depositary_list = {}

-- Size: Depositary List
gpw_bondspot_marketinformation_xdp_v6_8.depositary_list.size =
  gpw_bondspot_marketinformation_xdp_v6_8.depositary.size

-- Display: Depositary List
gpw_bondspot_marketinformation_xdp_v6_8.depositary_list.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Depositary List
gpw_bondspot_marketinformation_xdp_v6_8.depositary_list.fields = function(buffer, offset, packet, parent, depositary_list_index)
  local index = offset

  -- Implicit Depositary List Index
  if depositary_list_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.depositary_list_index, depositary_list_index)
    tree.set_generated(iteration)
  end

  -- Depositary: ASCII Str.
  index, depositary = gpw_bondspot_marketinformation_xdp_v6_8.depositary.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Depositary List
gpw_bondspot_marketinformation_xdp_v6_8.depositary_list.dissect = function(buffer, offset, packet, parent, depositary_list_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.depositary_list, buffer(offset, 0))
    local index = gpw_bondspot_marketinformation_xdp_v6_8.depositary_list.fields(buffer, offset, packet, parent, depositary_list_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_bondspot_marketinformation_xdp_v6_8.depositary_list.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_bondspot_marketinformation_xdp_v6_8.depositary_list.fields(buffer, offset, packet, parent, depositary_list_index)
  end
end

-- ***********************************************************************
-- Referential Message: The referential message indicates the main characteristics of a listed
-- instrument:  Characteristics of the instrument itself  Trading characteristics of the
-- instrument  Previous trading day price

gpw_bondspot_marketinformation_xdp_v6_8.referential_message = {}

-- Size: Referential Message
gpw_bondspot_marketinformation_xdp_v6_8.referential_message.size =
  gpw_bondspot_marketinformation_xdp_v6_8.symbol_index.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.source_seq_num.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.source_time.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.last_adj_price.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.system_id.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.prev_volume_traded.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.reserved_4.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.source_time_micro_secs.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.stock_exchange_code.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.type_of_instrument.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.event_date.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.instrument_name.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.period_indicator.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.type_of_market_admission.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.issuing_country_code.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.trading_currency.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.instrument_group_code.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.instrument_category.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.instrument_code.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.date_of_last_trade.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.underlying_repo_isin_code.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.expiry_date.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.first_settlement_date.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.type_of_derivatives.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.bic_depositary.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.icb.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.mic.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.underlying_isin_code.size + 
  5 * gpw_bondspot_marketinformation_xdp_v6_8.depositary_list.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.main_depositary.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.type_of_corporate_event.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.time_lag_euronext_utc.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.time_lag_mi_fid_reg_utc.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.cfi.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.second_reserved_4.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.index_set_of_var_price_tick.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.market_feed_code.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.mic_list.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.industry_code.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.industry_text.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.financial_market_code.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.us_indicators.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.reserved_2.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.prev_day_capital_traded.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.lot_size.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.number_instrument_circ.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.shares_out.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.auth_shares.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.price_notation.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.repo_indicator.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.notional_amount.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.notional_currency.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.last_adj_price_scale_code.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.market_indicator.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.prev_day_capital_traded_scale_code.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.tax_code.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.reserved_1.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.lot_size_scale_code.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.second_reserved_1.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.mnemo.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.trading_code.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.third_reserved_4.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.strike_price.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.strike_currency.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.strike_scale_code.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.currency_coef.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.currency_coef_scale_code.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.trading_currency_indicator.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.strike_currency_indicator.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.market_segment.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.algo.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.local_name.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.block_size.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.ss_market_maker.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.ss_non_market_maker.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.settlement_delay.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.option_type.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.delivery_type.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.exercise_type.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.multiplier_scale_code.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.warrant_threshold_min_scale_code.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.warrant_threshold_max_scale_code.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.second_reserved_2.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.warrant_threshold_min.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.warrant_threshold_max.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.min_quantity.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.max_quantity.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.multiplier.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.fourth_reserved_4.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.max_value.size

-- Display: Referential Message
gpw_bondspot_marketinformation_xdp_v6_8.referential_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Referential Message
gpw_bondspot_marketinformation_xdp_v6_8.referential_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol Index: Binary Int.
  index, symbol_index = gpw_bondspot_marketinformation_xdp_v6_8.symbol_index.dissect(buffer, index, packet, parent)

  -- Source Seq Num: Binary Int.
  index, source_seq_num = gpw_bondspot_marketinformation_xdp_v6_8.source_seq_num.dissect(buffer, index, packet, parent)

  -- Source Time: Binary Int.
  index, source_time = gpw_bondspot_marketinformation_xdp_v6_8.source_time.dissect(buffer, index, packet, parent)

  -- Last Adj Price: Binary Int.
  index, last_adj_price = gpw_bondspot_marketinformation_xdp_v6_8.last_adj_price.dissect(buffer, index, packet, parent)

  -- System Id: Binary Int.
  index, system_id = gpw_bondspot_marketinformation_xdp_v6_8.system_id.dissect(buffer, index, packet, parent)

  -- Prev Volume Traded: Binary Int.
  index, prev_volume_traded = gpw_bondspot_marketinformation_xdp_v6_8.prev_volume_traded.dissect(buffer, index, packet, parent)

  -- Reserved 4: Binary Int.
  if show.padding then
    index, reserved_4 = gpw_bondspot_marketinformation_xdp_v6_8.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + gpw_bondspot_marketinformation_xdp_v6_8.reserved_4.size
  end

  -- Source Time Micro Secs: Binary Int.
  index, source_time_micro_secs = gpw_bondspot_marketinformation_xdp_v6_8.source_time_micro_secs.dissect(buffer, index, packet, parent)

  -- Stock Exchange Code: Binary Int.
  index, stock_exchange_code = gpw_bondspot_marketinformation_xdp_v6_8.stock_exchange_code.dissect(buffer, index, packet, parent)

  -- Type Of Instrument: Binary Int.
  index, type_of_instrument = gpw_bondspot_marketinformation_xdp_v6_8.type_of_instrument.dissect(buffer, index, packet, parent)

  -- Event Date: ASCII Str.
  index, event_date = gpw_bondspot_marketinformation_xdp_v6_8.event_date.dissect(buffer, index, packet, parent)

  -- Instrument Name: ASCII Str.
  index, instrument_name = gpw_bondspot_marketinformation_xdp_v6_8.instrument_name.dissect(buffer, index, packet, parent)

  -- Period Indicator: ASCII Ch.
  index, period_indicator = gpw_bondspot_marketinformation_xdp_v6_8.period_indicator.dissect(buffer, index, packet, parent)

  -- Type Of Market Admission: ASCII Ch.
  index, type_of_market_admission = gpw_bondspot_marketinformation_xdp_v6_8.type_of_market_admission.dissect(buffer, index, packet, parent)

  -- Issuing Country Code: ASCII Str.
  index, issuing_country_code = gpw_bondspot_marketinformation_xdp_v6_8.issuing_country_code.dissect(buffer, index, packet, parent)

  -- Trading Currency: ASCII Str.
  index, trading_currency = gpw_bondspot_marketinformation_xdp_v6_8.trading_currency.dissect(buffer, index, packet, parent)

  -- Instrument Group Code: ASCII Str.
  index, instrument_group_code = gpw_bondspot_marketinformation_xdp_v6_8.instrument_group_code.dissect(buffer, index, packet, parent)

  -- Instrument Category: ASCII Ch.
  index, instrument_category = gpw_bondspot_marketinformation_xdp_v6_8.instrument_category.dissect(buffer, index, packet, parent)

  -- Instrument Code: ASCII Str.
  index, instrument_code = gpw_bondspot_marketinformation_xdp_v6_8.instrument_code.dissect(buffer, index, packet, parent)

  -- Date Of Last Trade: ASCII Str.
  index, date_of_last_trade = gpw_bondspot_marketinformation_xdp_v6_8.date_of_last_trade.dissect(buffer, index, packet, parent)

  -- Underlying Repo Isin Code: ASCII Str.
  index, underlying_repo_isin_code = gpw_bondspot_marketinformation_xdp_v6_8.underlying_repo_isin_code.dissect(buffer, index, packet, parent)

  -- Expiry Date: ASCII Str.
  index, expiry_date = gpw_bondspot_marketinformation_xdp_v6_8.expiry_date.dissect(buffer, index, packet, parent)

  -- First Settlement Date: ASCII Str.
  index, first_settlement_date = gpw_bondspot_marketinformation_xdp_v6_8.first_settlement_date.dissect(buffer, index, packet, parent)

  -- Type Of Derivatives: ASCII Ch.
  index, type_of_derivatives = gpw_bondspot_marketinformation_xdp_v6_8.type_of_derivatives.dissect(buffer, index, packet, parent)

  -- Bic Depositary: ASCII Str.
  index, bic_depositary = gpw_bondspot_marketinformation_xdp_v6_8.bic_depositary.dissect(buffer, index, packet, parent)

  -- Icb: ASCII Str.
  index, icb = gpw_bondspot_marketinformation_xdp_v6_8.icb.dissect(buffer, index, packet, parent)

  -- Mic: ASCII Str.
  index, mic = gpw_bondspot_marketinformation_xdp_v6_8.mic.dissect(buffer, index, packet, parent)

  -- Underlying Isin Code: ASCII Str.
  index, underlying_isin_code = gpw_bondspot_marketinformation_xdp_v6_8.underlying_isin_code.dissect(buffer, index, packet, parent)

  -- Array Of: Depositary List
  for depositary_list_index = 1, 5 do
    index, depositary_list = gpw_bondspot_marketinformation_xdp_v6_8.depositary_list.dissect(buffer, index, packet, parent, depositary_list_index)
  end

  -- Main Depositary: ASCII Str.
  index, main_depositary = gpw_bondspot_marketinformation_xdp_v6_8.main_depositary.dissect(buffer, index, packet, parent)

  -- Type Of Corporate Event: ASCII Str.
  index, type_of_corporate_event = gpw_bondspot_marketinformation_xdp_v6_8.type_of_corporate_event.dissect(buffer, index, packet, parent)

  -- Time Lag Euronext Utc: ASCII Str.
  index, time_lag_euronext_utc = gpw_bondspot_marketinformation_xdp_v6_8.time_lag_euronext_utc.dissect(buffer, index, packet, parent)

  -- Time Lag Mi Fid Reg Utc: ASCII Str.
  index, time_lag_mi_fid_reg_utc = gpw_bondspot_marketinformation_xdp_v6_8.time_lag_mi_fid_reg_utc.dissect(buffer, index, packet, parent)

  -- Cfi: ASCII Str.
  index, cfi = gpw_bondspot_marketinformation_xdp_v6_8.cfi.dissect(buffer, index, packet, parent)

  -- Second Reserved 4: Binary Int.
  if show.padding then
    index, second_reserved_4 = gpw_bondspot_marketinformation_xdp_v6_8.second_reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + gpw_bondspot_marketinformation_xdp_v6_8.second_reserved_4.size
  end

  -- Index Set Of Var Price Tick: ASCII Str.
  index, index_set_of_var_price_tick = gpw_bondspot_marketinformation_xdp_v6_8.index_set_of_var_price_tick.dissect(buffer, index, packet, parent)

  -- Market Feed Code: ASCII Str.
  index, market_feed_code = gpw_bondspot_marketinformation_xdp_v6_8.market_feed_code.dissect(buffer, index, packet, parent)

  -- Mic List: ASCII Str.
  index, mic_list = gpw_bondspot_marketinformation_xdp_v6_8.mic_list.dissect(buffer, index, packet, parent)

  -- Industry Code: ASCII Str.
  index, industry_code = gpw_bondspot_marketinformation_xdp_v6_8.industry_code.dissect(buffer, index, packet, parent)

  -- Industry Text: ASCII Str.
  index, industry_text = gpw_bondspot_marketinformation_xdp_v6_8.industry_text.dissect(buffer, index, packet, parent)

  -- Financial Market Code: ASCII Str.
  index, financial_market_code = gpw_bondspot_marketinformation_xdp_v6_8.financial_market_code.dissect(buffer, index, packet, parent)

  -- Us Indicators: ASCII Str.
  index, us_indicators = gpw_bondspot_marketinformation_xdp_v6_8.us_indicators.dissect(buffer, index, packet, parent)

  -- Reserved 2: Binary Int.
  if show.padding then
    index, reserved_2 = gpw_bondspot_marketinformation_xdp_v6_8.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + gpw_bondspot_marketinformation_xdp_v6_8.reserved_2.size
  end

  -- Prev Day Capital Traded: Binary Int.
  index, prev_day_capital_traded = gpw_bondspot_marketinformation_xdp_v6_8.prev_day_capital_traded.dissect(buffer, index, packet, parent)

  -- Lot Size: Binary Int.
  index, lot_size = gpw_bondspot_marketinformation_xdp_v6_8.lot_size.dissect(buffer, index, packet, parent)

  -- Number Instrument Circ: Binary Int.
  index, number_instrument_circ = gpw_bondspot_marketinformation_xdp_v6_8.number_instrument_circ.dissect(buffer, index, packet, parent)

  -- Shares Out: Binary Int.
  index, shares_out = gpw_bondspot_marketinformation_xdp_v6_8.shares_out.dissect(buffer, index, packet, parent)

  -- Auth Shares: Binary Int.
  index, auth_shares = gpw_bondspot_marketinformation_xdp_v6_8.auth_shares.dissect(buffer, index, packet, parent)

  -- Price Notation: ASCII Str.
  index, price_notation = gpw_bondspot_marketinformation_xdp_v6_8.price_notation.dissect(buffer, index, packet, parent)

  -- Repo Indicator: ASCII Ch.
  index, repo_indicator = gpw_bondspot_marketinformation_xdp_v6_8.repo_indicator.dissect(buffer, index, packet, parent)

  -- Notional Amount: ASCII Ch.
  index, notional_amount = gpw_bondspot_marketinformation_xdp_v6_8.notional_amount.dissect(buffer, index, packet, parent)

  -- Notional Currency: ASCII Ch.
  index, notional_currency = gpw_bondspot_marketinformation_xdp_v6_8.notional_currency.dissect(buffer, index, packet, parent)

  -- Last Adj Price Scale Code: Binary Int.
  index, last_adj_price_scale_code = gpw_bondspot_marketinformation_xdp_v6_8.last_adj_price_scale_code.dissect(buffer, index, packet, parent)

  -- Market Indicator: Binary Int.
  index, market_indicator = gpw_bondspot_marketinformation_xdp_v6_8.market_indicator.dissect(buffer, index, packet, parent)

  -- Prev Day Capital Traded Scale Code: Binary Int.
  index, prev_day_capital_traded_scale_code = gpw_bondspot_marketinformation_xdp_v6_8.prev_day_capital_traded_scale_code.dissect(buffer, index, packet, parent)

  -- Tax Code: Binary Int.
  index, tax_code = gpw_bondspot_marketinformation_xdp_v6_8.tax_code.dissect(buffer, index, packet, parent)

  -- Reserved 1: Binary Int.
  if show.padding then
    index, reserved_1 = gpw_bondspot_marketinformation_xdp_v6_8.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + gpw_bondspot_marketinformation_xdp_v6_8.reserved_1.size
  end

  -- Lot Size Scale Code: Binary Int.
  index, lot_size_scale_code = gpw_bondspot_marketinformation_xdp_v6_8.lot_size_scale_code.dissect(buffer, index, packet, parent)

  -- Second Reserved 1: Binary Int.
  if show.padding then
    index, second_reserved_1 = gpw_bondspot_marketinformation_xdp_v6_8.second_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + gpw_bondspot_marketinformation_xdp_v6_8.second_reserved_1.size
  end

  -- Mnemo: ASCII Str.
  index, mnemo = gpw_bondspot_marketinformation_xdp_v6_8.mnemo.dissect(buffer, index, packet, parent)

  -- Trading Code: ASCII Str.
  index, trading_code = gpw_bondspot_marketinformation_xdp_v6_8.trading_code.dissect(buffer, index, packet, parent)

  -- Third Reserved 4: Binary Int.
  if show.padding then
    index, third_reserved_4 = gpw_bondspot_marketinformation_xdp_v6_8.third_reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + gpw_bondspot_marketinformation_xdp_v6_8.third_reserved_4.size
  end

  -- Strike Price: Binary Int.
  index, strike_price = gpw_bondspot_marketinformation_xdp_v6_8.strike_price.dissect(buffer, index, packet, parent)

  -- Strike Currency: ASCII Str.
  index, strike_currency = gpw_bondspot_marketinformation_xdp_v6_8.strike_currency.dissect(buffer, index, packet, parent)

  -- Strike Scale Code: Binary Int.
  index, strike_scale_code = gpw_bondspot_marketinformation_xdp_v6_8.strike_scale_code.dissect(buffer, index, packet, parent)

  -- Currency Coef: Binary Int.
  index, currency_coef = gpw_bondspot_marketinformation_xdp_v6_8.currency_coef.dissect(buffer, index, packet, parent)

  -- Currency Coef Scale Code: Binary Int.
  index, currency_coef_scale_code = gpw_bondspot_marketinformation_xdp_v6_8.currency_coef_scale_code.dissect(buffer, index, packet, parent)

  -- Trading Currency Indicator: Binary Int.
  index, trading_currency_indicator = gpw_bondspot_marketinformation_xdp_v6_8.trading_currency_indicator.dissect(buffer, index, packet, parent)

  -- Strike Currency Indicator: Binary Int.
  index, strike_currency_indicator = gpw_bondspot_marketinformation_xdp_v6_8.strike_currency_indicator.dissect(buffer, index, packet, parent)

  -- Market Segment: ASCII Ch.
  index, market_segment = gpw_bondspot_marketinformation_xdp_v6_8.market_segment.dissect(buffer, index, packet, parent)

  -- Algo: ASCII Ch.
  index, algo = gpw_bondspot_marketinformation_xdp_v6_8.algo.dissect(buffer, index, packet, parent)

  -- Local Name: ASCII Ch.
  index, local_name = gpw_bondspot_marketinformation_xdp_v6_8.local_name.dissect(buffer, index, packet, parent)

  -- Block Size: Binary Int.
  index, block_size = gpw_bondspot_marketinformation_xdp_v6_8.block_size.dissect(buffer, index, packet, parent)

  -- Ss Market Maker: ASCII Ch.
  index, ss_market_maker = gpw_bondspot_marketinformation_xdp_v6_8.ss_market_maker.dissect(buffer, index, packet, parent)

  -- Ss Non Market Maker: ASCII Ch.
  index, ss_non_market_maker = gpw_bondspot_marketinformation_xdp_v6_8.ss_non_market_maker.dissect(buffer, index, packet, parent)

  -- Settlement Delay: ASCII Ch.
  index, settlement_delay = gpw_bondspot_marketinformation_xdp_v6_8.settlement_delay.dissect(buffer, index, packet, parent)

  -- Option Type: ASCII Ch.
  index, option_type = gpw_bondspot_marketinformation_xdp_v6_8.option_type.dissect(buffer, index, packet, parent)

  -- Delivery Type: ASCII Ch.
  index, delivery_type = gpw_bondspot_marketinformation_xdp_v6_8.delivery_type.dissect(buffer, index, packet, parent)

  -- Exercise Type: ASCII Ch.
  index, exercise_type = gpw_bondspot_marketinformation_xdp_v6_8.exercise_type.dissect(buffer, index, packet, parent)

  -- Multiplier Scale Code: Binary Int.
  index, multiplier_scale_code = gpw_bondspot_marketinformation_xdp_v6_8.multiplier_scale_code.dissect(buffer, index, packet, parent)

  -- Warrant Threshold Min Scale Code: Binary Int.
  index, warrant_threshold_min_scale_code = gpw_bondspot_marketinformation_xdp_v6_8.warrant_threshold_min_scale_code.dissect(buffer, index, packet, parent)

  -- Warrant Threshold Max Scale Code: Binary Int.
  index, warrant_threshold_max_scale_code = gpw_bondspot_marketinformation_xdp_v6_8.warrant_threshold_max_scale_code.dissect(buffer, index, packet, parent)

  -- Second Reserved 2: Binary Int.
  if show.padding then
    index, second_reserved_2 = gpw_bondspot_marketinformation_xdp_v6_8.second_reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + gpw_bondspot_marketinformation_xdp_v6_8.second_reserved_2.size
  end

  -- Warrant Threshold Min: Binary Int.
  index, warrant_threshold_min = gpw_bondspot_marketinformation_xdp_v6_8.warrant_threshold_min.dissect(buffer, index, packet, parent)

  -- Warrant Threshold Max: Binary Int.
  index, warrant_threshold_max = gpw_bondspot_marketinformation_xdp_v6_8.warrant_threshold_max.dissect(buffer, index, packet, parent)

  -- Min Quantity: Binary Int.
  index, min_quantity = gpw_bondspot_marketinformation_xdp_v6_8.min_quantity.dissect(buffer, index, packet, parent)

  -- Max Quantity: Binary Int.
  index, max_quantity = gpw_bondspot_marketinformation_xdp_v6_8.max_quantity.dissect(buffer, index, packet, parent)

  -- Multiplier: Binary Int.
  index, multiplier = gpw_bondspot_marketinformation_xdp_v6_8.multiplier.dissect(buffer, index, packet, parent)

  -- Fourth Reserved 4: Binary Int.
  if show.padding then
    index, fourth_reserved_4 = gpw_bondspot_marketinformation_xdp_v6_8.fourth_reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + gpw_bondspot_marketinformation_xdp_v6_8.fourth_reserved_4.size
  end

  -- Max Value: Binary Int.
  index, max_value = gpw_bondspot_marketinformation_xdp_v6_8.max_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Referential Message
gpw_bondspot_marketinformation_xdp_v6_8.referential_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.referential_message, buffer(offset, 0))
    local index = gpw_bondspot_marketinformation_xdp_v6_8.referential_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_bondspot_marketinformation_xdp_v6_8.referential_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_bondspot_marketinformation_xdp_v6_8.referential_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- End Referential Message: The End referential message is sent to signal the end of transmission of
-- the Instrument Reference Data Flow

gpw_bondspot_marketinformation_xdp_v6_8.end_referential_message = {}

-- Size: End Referential Message
gpw_bondspot_marketinformation_xdp_v6_8.end_referential_message.size =
  gpw_bondspot_marketinformation_xdp_v6_8.indicator.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.reserved_3.size

-- Display: End Referential Message
gpw_bondspot_marketinformation_xdp_v6_8.end_referential_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Referential Message
gpw_bondspot_marketinformation_xdp_v6_8.end_referential_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Indicator: ASCII Ch.
  index, indicator = gpw_bondspot_marketinformation_xdp_v6_8.indicator.dissect(buffer, index, packet, parent)

  -- Reserved 3: Binary Int.
  if show.padding then
    index, reserved_3 = gpw_bondspot_marketinformation_xdp_v6_8.reserved_3.dissect(buffer, index, packet, parent)
  else
    index = index + gpw_bondspot_marketinformation_xdp_v6_8.reserved_3.size
  end

  return index
end

-- Dissect: End Referential Message
gpw_bondspot_marketinformation_xdp_v6_8.end_referential_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.end_referential_message, buffer(offset, 0))
    local index = gpw_bondspot_marketinformation_xdp_v6_8.end_referential_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_bondspot_marketinformation_xdp_v6_8.end_referential_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_bondspot_marketinformation_xdp_v6_8.end_referential_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Start Referential Message: The Start referential message is sent to signal the start of
-- transmission of the Instrument Reference Data Flow

gpw_bondspot_marketinformation_xdp_v6_8.start_referential_message = {}

-- Size: Start Referential Message
gpw_bondspot_marketinformation_xdp_v6_8.start_referential_message.size =
  gpw_bondspot_marketinformation_xdp_v6_8.indicator.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.reserved_3.size

-- Display: Start Referential Message
gpw_bondspot_marketinformation_xdp_v6_8.start_referential_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Start Referential Message
gpw_bondspot_marketinformation_xdp_v6_8.start_referential_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Indicator: ASCII Ch.
  index, indicator = gpw_bondspot_marketinformation_xdp_v6_8.indicator.dissect(buffer, index, packet, parent)

  -- Reserved 3: Binary Int.
  if show.padding then
    index, reserved_3 = gpw_bondspot_marketinformation_xdp_v6_8.reserved_3.dissect(buffer, index, packet, parent)
  else
    index = index + gpw_bondspot_marketinformation_xdp_v6_8.reserved_3.size
  end

  return index
end

-- Dissect: Start Referential Message
gpw_bondspot_marketinformation_xdp_v6_8.start_referential_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.start_referential_message, buffer(offset, 0))
    local index = gpw_bondspot_marketinformation_xdp_v6_8.start_referential_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_bondspot_marketinformation_xdp_v6_8.start_referential_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_bondspot_marketinformation_xdp_v6_8.start_referential_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Class Phase: A class phase of the session timetable, the start time of the phase and the phase
-- itself, repeated 15 times

gpw_bondspot_marketinformation_xdp_v6_8.class_phase = {}

-- Size: Class Phase
gpw_bondspot_marketinformation_xdp_v6_8.class_phase.size =
  gpw_bondspot_marketinformation_xdp_v6_8.class_state_time.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.class_state.size

-- Display: Class Phase
gpw_bondspot_marketinformation_xdp_v6_8.class_phase.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Class Phase
gpw_bondspot_marketinformation_xdp_v6_8.class_phase.fields = function(buffer, offset, packet, parent, class_phase_index)
  local index = offset

  -- Implicit Class Phase Index
  if class_phase_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.class_phase_index, class_phase_index)
    tree.set_generated(iteration)
  end

  -- Class State Time: ASCII Str.
  index, class_state_time = gpw_bondspot_marketinformation_xdp_v6_8.class_state_time.dissect(buffer, index, packet, parent)

  -- Class State: ASCII Ch.
  index, class_state = gpw_bondspot_marketinformation_xdp_v6_8.class_state.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Class Phase
gpw_bondspot_marketinformation_xdp_v6_8.class_phase.dissect = function(buffer, offset, packet, parent, class_phase_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.class_phase, buffer(offset, 0))
    local index = gpw_bondspot_marketinformation_xdp_v6_8.class_phase.fields(buffer, offset, packet, parent, class_phase_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_bondspot_marketinformation_xdp_v6_8.class_phase.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_bondspot_marketinformation_xdp_v6_8.class_phase.fields(buffer, offset, packet, parent, class_phase_index)
  end
end

-- ***********************************************************************
-- Session Timetable Message: The session timetable message indicates the timetable listing all the
-- states changes of a Class for the current trading day

gpw_bondspot_marketinformation_xdp_v6_8.session_timetable_message = {}

-- Size: Session Timetable Message
gpw_bondspot_marketinformation_xdp_v6_8.session_timetable_message.size =
  gpw_bondspot_marketinformation_xdp_v6_8.source_seq_num.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.source_time.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.system_id.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.source_time_micro_secs.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.instrument_group_code.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.reserved_1.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.class_phase_number.size + 
  15 * gpw_bondspot_marketinformation_xdp_v6_8.class_phase.size

-- Display: Session Timetable Message
gpw_bondspot_marketinformation_xdp_v6_8.session_timetable_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Session Timetable Message
gpw_bondspot_marketinformation_xdp_v6_8.session_timetable_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Seq Num: Binary Int.
  index, source_seq_num = gpw_bondspot_marketinformation_xdp_v6_8.source_seq_num.dissect(buffer, index, packet, parent)

  -- Source Time: Binary Int.
  index, source_time = gpw_bondspot_marketinformation_xdp_v6_8.source_time.dissect(buffer, index, packet, parent)

  -- System Id: Binary Int.
  index, system_id = gpw_bondspot_marketinformation_xdp_v6_8.system_id.dissect(buffer, index, packet, parent)

  -- Source Time Micro Secs: Binary Int.
  index, source_time_micro_secs = gpw_bondspot_marketinformation_xdp_v6_8.source_time_micro_secs.dissect(buffer, index, packet, parent)

  -- Instrument Group Code: ASCII Str.
  index, instrument_group_code = gpw_bondspot_marketinformation_xdp_v6_8.instrument_group_code.dissect(buffer, index, packet, parent)

  -- Reserved 1: Binary Int.
  if show.padding then
    index, reserved_1 = gpw_bondspot_marketinformation_xdp_v6_8.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + gpw_bondspot_marketinformation_xdp_v6_8.reserved_1.size
  end

  -- Class Phase Number: Binary Int.
  index, class_phase_number = gpw_bondspot_marketinformation_xdp_v6_8.class_phase_number.dissect(buffer, index, packet, parent)

  -- Array Of: Class Phase
  for class_phase_index = 1, 15 do
    index, class_phase = gpw_bondspot_marketinformation_xdp_v6_8.class_phase.dissect(buffer, index, packet, parent, class_phase_index)
  end

  return index
end

-- Dissect: Session Timetable Message
gpw_bondspot_marketinformation_xdp_v6_8.session_timetable_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.session_timetable_message, buffer(offset, 0))
    local index = gpw_bondspot_marketinformation_xdp_v6_8.session_timetable_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_bondspot_marketinformation_xdp_v6_8.session_timetable_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_bondspot_marketinformation_xdp_v6_8.session_timetable_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Collars Message: A Collars message informs Clients of modifications in authorized price
-- fluctuations for an instrument

gpw_bondspot_marketinformation_xdp_v6_8.collars_message = {}

-- Size: Collars Message
gpw_bondspot_marketinformation_xdp_v6_8.collars_message.size =
  gpw_bondspot_marketinformation_xdp_v6_8.symbol_index.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.source_seq_num.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.source_time.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.high_collar.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.low_collar.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.system_id.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.source_time_micro_secs.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.high_scale_code.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.low_scale_code.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.collar_type.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.reserved_3.size

-- Display: Collars Message
gpw_bondspot_marketinformation_xdp_v6_8.collars_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Collars Message
gpw_bondspot_marketinformation_xdp_v6_8.collars_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol Index: Binary Int.
  index, symbol_index = gpw_bondspot_marketinformation_xdp_v6_8.symbol_index.dissect(buffer, index, packet, parent)

  -- Source Seq Num: Binary Int.
  index, source_seq_num = gpw_bondspot_marketinformation_xdp_v6_8.source_seq_num.dissect(buffer, index, packet, parent)

  -- Source Time: Binary Int.
  index, source_time = gpw_bondspot_marketinformation_xdp_v6_8.source_time.dissect(buffer, index, packet, parent)

  -- High Collar: Binary Int.
  index, high_collar = gpw_bondspot_marketinformation_xdp_v6_8.high_collar.dissect(buffer, index, packet, parent)

  -- Low Collar: Binary Int.
  index, low_collar = gpw_bondspot_marketinformation_xdp_v6_8.low_collar.dissect(buffer, index, packet, parent)

  -- System Id: Binary Int.
  index, system_id = gpw_bondspot_marketinformation_xdp_v6_8.system_id.dissect(buffer, index, packet, parent)

  -- Source Time Micro Secs: Binary Int.
  index, source_time_micro_secs = gpw_bondspot_marketinformation_xdp_v6_8.source_time_micro_secs.dissect(buffer, index, packet, parent)

  -- High Scale Code: Binary Int.
  index, high_scale_code = gpw_bondspot_marketinformation_xdp_v6_8.high_scale_code.dissect(buffer, index, packet, parent)

  -- Low Scale Code: Binary Int.
  index, low_scale_code = gpw_bondspot_marketinformation_xdp_v6_8.low_scale_code.dissect(buffer, index, packet, parent)

  -- Collar Type: ASCII Ch.
  index, collar_type = gpw_bondspot_marketinformation_xdp_v6_8.collar_type.dissect(buffer, index, packet, parent)

  -- Reserved 3: Binary Int.
  if show.padding then
    index, reserved_3 = gpw_bondspot_marketinformation_xdp_v6_8.reserved_3.dissect(buffer, index, packet, parent)
  else
    index = index + gpw_bondspot_marketinformation_xdp_v6_8.reserved_3.size
  end

  return index
end

-- Dissect: Collars Message
gpw_bondspot_marketinformation_xdp_v6_8.collars_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.collars_message, buffer(offset, 0))
    local index = gpw_bondspot_marketinformation_xdp_v6_8.collars_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_bondspot_marketinformation_xdp_v6_8.collars_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_bondspot_marketinformation_xdp_v6_8.collars_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Mail Message: This message supplies a part or a complete electronic message (E-mail), in order to
-- inform members and rebroadcasting members about quotation conditions on a given listed instrument
-- or a set of listed instruments or otherwise about a technical problem

gpw_bondspot_marketinformation_xdp_v6_8.mail_message = {}

-- Size: Mail Message
gpw_bondspot_marketinformation_xdp_v6_8.mail_message.size =
  gpw_bondspot_marketinformation_xdp_v6_8.source_seq_num.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.source_time.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.system_id.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.source_time_micro_secs.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.scope.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.title.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.text.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.reserved_3.size

-- Display: Mail Message
gpw_bondspot_marketinformation_xdp_v6_8.mail_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mail Message
gpw_bondspot_marketinformation_xdp_v6_8.mail_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Seq Num: Binary Int.
  index, source_seq_num = gpw_bondspot_marketinformation_xdp_v6_8.source_seq_num.dissect(buffer, index, packet, parent)

  -- Source Time: Binary Int.
  index, source_time = gpw_bondspot_marketinformation_xdp_v6_8.source_time.dissect(buffer, index, packet, parent)

  -- System Id: Binary Int.
  index, system_id = gpw_bondspot_marketinformation_xdp_v6_8.system_id.dissect(buffer, index, packet, parent)

  -- Source Time Micro Secs: Binary Int.
  index, source_time_micro_secs = gpw_bondspot_marketinformation_xdp_v6_8.source_time_micro_secs.dissect(buffer, index, packet, parent)

  -- Scope: ASCII Ch.
  index, scope = gpw_bondspot_marketinformation_xdp_v6_8.scope.dissect(buffer, index, packet, parent)

  -- Title: ASCII Ch.
  index, title = gpw_bondspot_marketinformation_xdp_v6_8.title.dissect(buffer, index, packet, parent)

  -- Text: ASCII Str.
  index, text = gpw_bondspot_marketinformation_xdp_v6_8.text.dissect(buffer, index, packet, parent)

  -- Reserved 3: Binary Int.
  if show.padding then
    index, reserved_3 = gpw_bondspot_marketinformation_xdp_v6_8.reserved_3.dissect(buffer, index, packet, parent)
  else
    index = index + gpw_bondspot_marketinformation_xdp_v6_8.reserved_3.size
  end

  return index
end

-- Dissect: Mail Message
gpw_bondspot_marketinformation_xdp_v6_8.mail_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.mail_message, buffer(offset, 0))
    local index = gpw_bondspot_marketinformation_xdp_v6_8.mail_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_bondspot_marketinformation_xdp_v6_8.mail_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_bondspot_marketinformation_xdp_v6_8.mail_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Class State Change Message: The Class State Change message indicates a change in the state of a
-- class

gpw_bondspot_marketinformation_xdp_v6_8.class_state_change_message = {}

-- Size: Class State Change Message
gpw_bondspot_marketinformation_xdp_v6_8.class_state_change_message.size =
  gpw_bondspot_marketinformation_xdp_v6_8.source_seq_num.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.source_time.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.system_id.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.source_time_micro_secs.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.instrument_group_code.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.instrument_group_state.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.session_type.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.reserved_1.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.class_state.size

-- Display: Class State Change Message
gpw_bondspot_marketinformation_xdp_v6_8.class_state_change_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Class State Change Message
gpw_bondspot_marketinformation_xdp_v6_8.class_state_change_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Seq Num: Binary Int.
  index, source_seq_num = gpw_bondspot_marketinformation_xdp_v6_8.source_seq_num.dissect(buffer, index, packet, parent)

  -- Source Time: Binary Int.
  index, source_time = gpw_bondspot_marketinformation_xdp_v6_8.source_time.dissect(buffer, index, packet, parent)

  -- System Id: Binary Int.
  index, system_id = gpw_bondspot_marketinformation_xdp_v6_8.system_id.dissect(buffer, index, packet, parent)

  -- Source Time Micro Secs: Binary Int.
  index, source_time_micro_secs = gpw_bondspot_marketinformation_xdp_v6_8.source_time_micro_secs.dissect(buffer, index, packet, parent)

  -- Instrument Group Code: ASCII Str.
  index, instrument_group_code = gpw_bondspot_marketinformation_xdp_v6_8.instrument_group_code.dissect(buffer, index, packet, parent)

  -- Instrument Group State: ASCII Ch.
  index, instrument_group_state = gpw_bondspot_marketinformation_xdp_v6_8.instrument_group_state.dissect(buffer, index, packet, parent)

  -- Session Type: ASCII Ch.
  index, session_type = gpw_bondspot_marketinformation_xdp_v6_8.session_type.dissect(buffer, index, packet, parent)

  -- Reserved 1: Binary Int.
  if show.padding then
    index, reserved_1 = gpw_bondspot_marketinformation_xdp_v6_8.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + gpw_bondspot_marketinformation_xdp_v6_8.reserved_1.size
  end

  -- Class State: ASCII Ch.
  index, class_state = gpw_bondspot_marketinformation_xdp_v6_8.class_state.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Class State Change Message
gpw_bondspot_marketinformation_xdp_v6_8.class_state_change_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.class_state_change_message, buffer(offset, 0))
    local index = gpw_bondspot_marketinformation_xdp_v6_8.class_state_change_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_bondspot_marketinformation_xdp_v6_8.class_state_change_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_bondspot_marketinformation_xdp_v6_8.class_state_change_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

gpw_bondspot_marketinformation_xdp_v6_8.payload = {}

-- Dispatch: Payload
gpw_bondspot_marketinformation_xdp_v6_8.payload.dispatch = {
  [516] = gpw_bondspot_marketinformation_xdp_v6_8.class_state_change_message.dissect,
  [523] = gpw_bondspot_marketinformation_xdp_v6_8.mail_message.dissect,
  [537] = gpw_bondspot_marketinformation_xdp_v6_8.collars_message.dissect,
  [539] = gpw_bondspot_marketinformation_xdp_v6_8.session_timetable_message.dissect,
  [550] = gpw_bondspot_marketinformation_xdp_v6_8.start_referential_message.dissect,
  [551] = gpw_bondspot_marketinformation_xdp_v6_8.end_referential_message.dissect,
  [556] = gpw_bondspot_marketinformation_xdp_v6_8.referential_message.dissect,
  [561] = gpw_bondspot_marketinformation_xdp_v6_8.session_summary_message.dissect,
}

-- Dissect: Payload
gpw_bondspot_marketinformation_xdp_v6_8.payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = gpw_bondspot_marketinformation_xdp_v6_8.payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header

gpw_bondspot_marketinformation_xdp_v6_8.message_header = {}

-- Size: Message Header
gpw_bondspot_marketinformation_xdp_v6_8.message_header.size =
  gpw_bondspot_marketinformation_xdp_v6_8.message_size.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.message_type.size

-- Display: Message Header
gpw_bondspot_marketinformation_xdp_v6_8.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
gpw_bondspot_marketinformation_xdp_v6_8.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Size: Binary Int.
  index, message_size = gpw_bondspot_marketinformation_xdp_v6_8.message_size.dissect(buffer, index, packet, parent)

  -- Message Type: Binary Int.
  index, message_type = gpw_bondspot_marketinformation_xdp_v6_8.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
gpw_bondspot_marketinformation_xdp_v6_8.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.message_header, buffer(offset, 0))
    local index = gpw_bondspot_marketinformation_xdp_v6_8.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_bondspot_marketinformation_xdp_v6_8.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_bondspot_marketinformation_xdp_v6_8.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message

gpw_bondspot_marketinformation_xdp_v6_8.message = {}

-- Display: Message
gpw_bondspot_marketinformation_xdp_v6_8.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
gpw_bondspot_marketinformation_xdp_v6_8.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = gpw_bondspot_marketinformation_xdp_v6_8.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 2, 2):uint()

  -- Payload: Runtime Type with 8 branches
  index = gpw_bondspot_marketinformation_xdp_v6_8.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
gpw_bondspot_marketinformation_xdp_v6_8.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset + size_of_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.message, buffer(offset, 0))
    local decoded, failure = pcall(gpw_bondspot_marketinformation_xdp_v6_8.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_gpw_bondspot_marketinformation_xdp_v6_8.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end
    tree.set_len(parent, size_of_message)
    local display = gpw_bondspot_marketinformation_xdp_v6_8.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(gpw_bondspot_marketinformation_xdp_v6_8.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_gpw_bondspot_marketinformation_xdp_v6_8.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end

    return index
  end
end

-- ***********************************************************************
-- Message Buffer: The packet's message area: the messages it counts, or one ZliB block holding them

gpw_bondspot_marketinformation_xdp_v6_8.message_buffer = {}

-- Size: Message Buffer
gpw_bondspot_marketinformation_xdp_v6_8.message_buffer.size = function(buffer, offset)
  return buffer:len() - offset
end

-- Display: Message Buffer
gpw_bondspot_marketinformation_xdp_v6_8.message_buffer.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Buffer
gpw_bondspot_marketinformation_xdp_v6_8.message_buffer.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency for Message
  local end_of_payload = buffer:len()

  -- Message: Struct of 2 fields
  local message_index = 0
  while index < end_of_payload and message_index < number_msg_entries do
    message_index = message_index + 1
    local start_of_entry = index

    -- Stop where the payload ends inside the next size
    if index + 2 > end_of_payload then
      parent:add_proto_expert_info(omi_gpw_bondspot_marketinformation_xdp_v6_8.experts.undecoded, "Message Size runs past the end of the payload")
      break
    end

    -- Dependency element: Message Size
    local message_size = buffer(index, 2):uint()

    -- Runtime Size Of: Message
    local size_of_message = message_size + 2

    -- Stop where the size cannot hold what it is read from
    if size_of_message < 4 then
      parent:add_proto_expert_info(omi_gpw_bondspot_marketinformation_xdp_v6_8.experts.message_size_too_small, "Message of "..size_of_message.." bytes ends inside its Message Header")
      break
    end

    -- Message: Struct of 2 fields
    index, message = gpw_bondspot_marketinformation_xdp_v6_8.message.dissect(buffer, index, packet, parent, size_of_message, message_index)

    -- Stop where the entry read nothing, which would never reach the end
    if index <= start_of_entry then
      break
    end
  end

  -- Bytes the count leaves are no entry it states
  if message_index >= number_msg_entries and index < end_of_payload then
    parent:add_proto_expert_info(omi_gpw_bondspot_marketinformation_xdp_v6_8.experts.uncounted, "Bytes remain past the "..number_msg_entries.." Message the count states")
  end

  return index
end

-- Dissect: Message Buffer
gpw_bondspot_marketinformation_xdp_v6_8.message_buffer.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.message_buffer, buffer(offset, 0))
    local index = gpw_bondspot_marketinformation_xdp_v6_8.message_buffer.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_bondspot_marketinformation_xdp_v6_8.message_buffer.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_bondspot_marketinformation_xdp_v6_8.message_buffer.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet Header: All messages are preceded by a common packet header format, which section 1.1
-- states for every Market Information message

gpw_bondspot_marketinformation_xdp_v6_8.packet_header = {}

-- Size: Packet Header
gpw_bondspot_marketinformation_xdp_v6_8.packet_header.size =
  gpw_bondspot_marketinformation_xdp_v6_8.packet_length.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.packet_type.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.packet_sequence_number.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.send_time.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.service_id.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.delivery_flag.size + 
  gpw_bondspot_marketinformation_xdp_v6_8.number_msg_entries.size

-- Display: Packet Header
gpw_bondspot_marketinformation_xdp_v6_8.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
gpw_bondspot_marketinformation_xdp_v6_8.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Length: Binary Int.
  index, packet_length = gpw_bondspot_marketinformation_xdp_v6_8.packet_length.dissect(buffer, index, packet, parent)

  -- Packet Type: Binary Int.
  index, packet_type = gpw_bondspot_marketinformation_xdp_v6_8.packet_type.dissect(buffer, index, packet, parent)

  -- Packet Sequence Number: Binary Int.
  index, packet_sequence_number = gpw_bondspot_marketinformation_xdp_v6_8.packet_sequence_number.dissect(buffer, index, packet, parent)

  -- Send Time: Binary Int.
  index, send_time = gpw_bondspot_marketinformation_xdp_v6_8.send_time.dissect(buffer, index, packet, parent)

  -- Service Id: Binary Int.
  index, service_id = gpw_bondspot_marketinformation_xdp_v6_8.service_id.dissect(buffer, index, packet, parent)

  -- Delivery Flag: Binary Int.
  index, delivery_flag = gpw_bondspot_marketinformation_xdp_v6_8.delivery_flag.dissect(buffer, index, packet, parent)

  -- Number Msg Entries: Binary Int.
  index, number_msg_entries = gpw_bondspot_marketinformation_xdp_v6_8.number_msg_entries.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Packet Header
gpw_bondspot_marketinformation_xdp_v6_8.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8.fields.packet_header, buffer(offset, 0))
    local index = gpw_bondspot_marketinformation_xdp_v6_8.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = gpw_bondspot_marketinformation_xdp_v6_8.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return gpw_bondspot_marketinformation_xdp_v6_8.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Gpw Xdp Udp Packet

gpw_bondspot_marketinformation_xdp_v6_8.packet = {}

-- Verify required size of Udp packet
gpw_bondspot_marketinformation_xdp_v6_8.packet.requiredsize = function(buffer)
  return buffer:len() >= gpw_bondspot_marketinformation_xdp_v6_8.packet_header.size
end

-- Dissect Packet
gpw_bondspot_marketinformation_xdp_v6_8.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Packet Header: Struct of 7 fields
  index, packet_header = gpw_bondspot_marketinformation_xdp_v6_8.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Delivery Flag
  local delivery_flag = buffer(index - 2, 1):uint()

  local message_buffer_conversion = delivery_flag > 15

  local message_buffer_source_buffer = buffer
  local message_buffer_source_index = index
  if message_buffer_conversion then
    buffer = zlib_decompress(buffer(index, buffer:len() - index))
    index = 0
  end

  -- Message Buffer: Struct of 1 fields
  index, message_buffer = gpw_bondspot_marketinformation_xdp_v6_8.message_buffer.dissect(buffer, index, packet, parent)

  -- Resume the original buffer after the converted Message Buffer
  if message_buffer_conversion then
    buffer = message_buffer_source_buffer
    index = message_buffer_source_buffer:len()
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_gpw_bondspot_marketinformation_xdp_v6_8.init()
end

-- Dissector for Gpw BondSpot MarketInformation Xdp 6.8
function omi_gpw_bondspot_marketinformation_xdp_v6_8.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_gpw_bondspot_marketinformation_xdp_v6_8.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_gpw_bondspot_marketinformation_xdp_v6_8, buffer(), omi_gpw_bondspot_marketinformation_xdp_v6_8.description, "("..buffer:len().." Bytes)")
  return gpw_bondspot_marketinformation_xdp_v6_8.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
gpw_bondspot_marketinformation_xdp_v6_8.packet.fingerprint = function(buffer)
  if buffer:len() < 20 then
    return false
  end

  local message_type = buffer(18, 2):uint()

  -- Class State Change Message
  if message_type == 516 then
    return true
  end

  -- Mail Message
  if message_type == 523 then
    return true
  end

  -- Collars Message
  if message_type == 537 then
    return true
  end

  -- Session Timetable Message
  if message_type == 539 then
    return true
  end

  -- Start Referential Message
  if message_type == 550 then
    return true
  end

  -- End Referential Message
  if message_type == 551 then
    return true
  end

  -- Referential Message
  if message_type == 556 then
    return true
  end

  -- Session Summary Message
  if message_type == 561 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Gpw BondSpot MarketInformation Xdp 6.8 (Udp)
local function omi_gpw_bondspot_marketinformation_xdp_v6_8_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not gpw_bondspot_marketinformation_xdp_v6_8.packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this udp packet message dispatch
  if not gpw_bondspot_marketinformation_xdp_v6_8.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_gpw_bondspot_marketinformation_xdp_v6_8
  omi_gpw_bondspot_marketinformation_xdp_v6_8.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Gpw BondSpot MarketInformation Xdp 6.8
omi_gpw_bondspot_marketinformation_xdp_v6_8:register_heuristic("udp", omi_gpw_bondspot_marketinformation_xdp_v6_8_udp_heuristic)

-- Register Gpw BondSpot MarketInformation Xdp 6.8 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_gpw_bondspot_marketinformation_xdp_v6_8)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Giełda Papierów Wartościowych w Warszawie
--   Version: 6.8
--   Date: Tuesday, February 11, 2020
--   Specification: WSE_CDE_XDP_Message_Specifications_v_68.pdf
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
