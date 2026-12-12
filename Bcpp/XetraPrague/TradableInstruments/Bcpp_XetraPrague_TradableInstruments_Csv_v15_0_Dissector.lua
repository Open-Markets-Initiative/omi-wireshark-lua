-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Bcpp XetraPrague TradableInstruments Csv 15.0 Protocol
local omi_bcpp_xetraprague_tradableinstruments_csv_v15_0 = Proto("Omi.Bcpp.XetraPrague.TradableInstruments.Csv.v15.0", "Bcpp XetraPrague TradableInstruments Csv 15.0")

-- Protocol table
local bcpp_xetraprague_tradableinstruments_csv_v15_0 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Bcpp XetraPrague TradableInstruments Csv 15.0 Fields
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.record_instrument = ProtoField.new("Instrument", "bcpp.xetraprague.tradableinstruments.csv.v15.0.record.instrument", ftypes.STRING, nil, nil)
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.product_status = ProtoField.new("Product Status", "bcpp.xetraprague.tradableinstruments.csv.v15.0.productstatus", ftypes.STRING, nil, nil, nil, "This field indicates whether the instrument is already tradable in T7 (field 1)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.instrument_status = ProtoField.new("Instrument Status", "bcpp.xetraprague.tradableinstruments.csv.v15.0.instrumentstatus", ftypes.STRING, nil, nil, nil, "Instrument Status (field 2)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.instrument = ProtoField.new("Instrument", "bcpp.xetraprague.tradableinstruments.csv.v15.0.instrument", ftypes.STRING, nil, nil, nil, "Instrument description (field 3)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.isin = ProtoField.new("ISIN", "bcpp.xetraprague.tradableinstruments.csv.v15.0.isin", ftypes.STRING, nil, nil, nil, "ISIN of the instrument (field 4)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.product_id = ProtoField.new("Product ID", "bcpp.xetraprague.tradableinstruments.csv.v15.0.productid", ftypes.STRING, nil, nil, nil, "System generated identifier unique per market. Products usually provide access to instruments within the market that share common attributes such as market model and schedules (field 5)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.instrument_id = ProtoField.new("Instrument ID", "bcpp.xetraprague.tradableinstruments.csv.v15.0.instrumentid", ftypes.STRING, nil, nil, nil, "System generated identifier unique per market. Former Isix. In case of product relation of 1:n (e.g. for ETPs) more than one Instrument ID may refer to the same Product ID (field 6)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.wkn = ProtoField.new("WKN", "bcpp.xetraprague.tradableinstruments.csv.v15.0.wkn", ftypes.STRING, nil, nil, nil, "Wertpapierkennnummer (field 7)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.mnemonic = ProtoField.new("Mnemonic", "bcpp.xetraprague.tradableinstruments.csv.v15.0.mnemonic", ftypes.STRING, nil, nil, nil, "Instrument mnemonic (field 8)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.mic_code = ProtoField.new("MIC Code", "bcpp.xetraprague.tradableinstruments.csv.v15.0.miccode", ftypes.STRING, nil, nil, nil, "MIC Code of the market (field 9)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.ccp_eligible_code = ProtoField.new("CCP eligible Code", "bcpp.xetraprague.tradableinstruments.csv.v15.0.ccpeligiblecode", ftypes.STRING, nil, nil, nil, "Indicator whether instrument is CCP eligible (field 10)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.trading_model_type = ProtoField.new("Trading Model Type", "bcpp.xetraprague.tradableinstruments.csv.v15.0.tradingmodeltype", ftypes.STRING, nil, nil, nil, "Trading Model Types (field 11)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.product_assignment_group = ProtoField.new("Product Assignment Group", "bcpp.xetraprague.tradableinstruments.csv.v15.0.productassignmentgroup", ftypes.STRING, nil, nil, nil, "Product Assignment Group, e.g. ATX (field 12)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.product_assignment_group_description = ProtoField.new("Product Assignment Group Description", "bcpp.xetraprague.tradableinstruments.csv.v15.0.productassignmentgroupdescription", ftypes.STRING, nil, nil, nil, "Description of the Product Assignment Group (field 13)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.designated_sponsor_member_id = ProtoField.new("Designated Sponsor Member ID", "bcpp.xetraprague.tradableinstruments.csv.v15.0.designatedsponsormemberid", ftypes.STRING, nil, nil, nil, "DS Member ID. For more than one DS, Member IDs are separated with #, the Member ID of the delegated member is separated with * at the end of the field (field 14)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.designated_sponsor = ProtoField.new("Designated Sponsor", "bcpp.xetraprague.tradableinstruments.csv.v15.0.designatedsponsor", ftypes.STRING, nil, nil, nil, "DS Member long name. For more than one DS, members' long names are separated with #, the members' long name of the delegated member is separated with * at the end of the field (field 15)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.price_range_value = ProtoField.new("Price Range Value", "bcpp.xetraprague.tradableinstruments.csv.v15.0.pricerangevalue", ftypes.STRING, nil, nil, nil, "Maximum allowable quote spread (absolute value). Conditionally provided if Price Range Percentage is absent (field 16)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.price_range_percentage = ProtoField.new("Price Range Percentage", "bcpp.xetraprague.tradableinstruments.csv.v15.0.pricerangepercentage", ftypes.STRING, nil, nil, nil, "Maximum allowable quote spread (percentage value). Conditionally provided if Price Range Value is absent (field 17)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.minimum_quote_size = ProtoField.new("Minimum Quote Size", "bcpp.xetraprague.tradableinstruments.csv.v15.0.minimumquotesize", ftypes.STRING, nil, nil, nil, "Market Making Parameter: Minimum Quote Size (field 18)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.instrument_type = ProtoField.new("Instrument Type", "bcpp.xetraprague.tradableinstruments.csv.v15.0.instrumenttype", ftypes.STRING, nil, nil, nil, "Instrument type (field 19)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.tick_size_1 = ProtoField.new("Tick Size 1", "bcpp.xetraprague.tradableinstruments.csv.v15.0.ticksize1", ftypes.STRING, nil, nil, nil, "Tick size 1 of 20: a tick size represents a limit price/range step. Twenty different tick sizes are possible for an instrument (field 20)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.upper_price_limit_max = ProtoField.new("Upper Price Limit Max", "bcpp.xetraprague.tradableinstruments.csv.v15.0.upperpricelimitmax", ftypes.STRING, nil, nil, nil, "Maximum price for that instrument. Upper price limit max represents a limit range for which a tick size applies (field 21)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.tick_size_2 = ProtoField.new("Tick Size 2", "bcpp.xetraprague.tradableinstruments.csv.v15.0.ticksize2", ftypes.STRING, nil, nil, nil, "Tick size 2 of 20: a tick size represents a limit price/range step. Twenty different tick sizes are possible for an instrument (field 22)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.upper_price_limit_2 = ProtoField.new("Upper Price Limit 2", "bcpp.xetraprague.tradableinstruments.csv.v15.0.upperpricelimit2", ftypes.STRING, nil, nil, nil, "Upper price limit 2 of 20: represents a limit range for which a tick size applies. There is a total of twenty possible for an instrument (field 23)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.tick_size_3 = ProtoField.new("Tick Size 3", "bcpp.xetraprague.tradableinstruments.csv.v15.0.ticksize3", ftypes.STRING, nil, nil, nil, "Tick size 3 of 20: a tick size represents a limit price/range step. Twenty different tick sizes are possible for an instrument (field 24)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.upper_price_limit_3 = ProtoField.new("Upper Price Limit 3", "bcpp.xetraprague.tradableinstruments.csv.v15.0.upperpricelimit3", ftypes.STRING, nil, nil, nil, "Upper price limit 3 of 20: represents a limit range for which a tick size applies. There is a total of twenty possible for an instrument (field 25)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.tick_size_4 = ProtoField.new("Tick Size 4", "bcpp.xetraprague.tradableinstruments.csv.v15.0.ticksize4", ftypes.STRING, nil, nil, nil, "Tick size 4 of 20: a tick size represents a limit price/range step. Twenty different tick sizes are possible for an instrument (field 26)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.upper_price_limit_4 = ProtoField.new("Upper Price Limit 4", "bcpp.xetraprague.tradableinstruments.csv.v15.0.upperpricelimit4", ftypes.STRING, nil, nil, nil, "Upper price limit 4 of 20: represents a limit range for which a tick size applies. There is a total of twenty possible for an instrument (field 27)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.tick_size_5 = ProtoField.new("Tick Size 5", "bcpp.xetraprague.tradableinstruments.csv.v15.0.ticksize5", ftypes.STRING, nil, nil, nil, "Tick size 5 of 20: a tick size represents a limit price/range step. Twenty different tick sizes are possible for an instrument (field 28)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.upper_price_limit_5 = ProtoField.new("Upper Price Limit 5", "bcpp.xetraprague.tradableinstruments.csv.v15.0.upperpricelimit5", ftypes.STRING, nil, nil, nil, "Upper price limit 5 of 20: represents a limit range for which a tick size applies. There is a total of twenty possible for an instrument (field 29)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.tick_size_6 = ProtoField.new("Tick Size 6", "bcpp.xetraprague.tradableinstruments.csv.v15.0.ticksize6", ftypes.STRING, nil, nil, nil, "Tick size 6 of 20: a tick size represents a limit price/range step. Twenty different tick sizes are possible for an instrument (field 30)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.upper_price_limit_6 = ProtoField.new("Upper Price Limit 6", "bcpp.xetraprague.tradableinstruments.csv.v15.0.upperpricelimit6", ftypes.STRING, nil, nil, nil, "Upper price limit 6 of 20: represents a limit range for which a tick size applies. There is a total of twenty possible for an instrument (field 31)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.tick_size_7 = ProtoField.new("Tick Size 7", "bcpp.xetraprague.tradableinstruments.csv.v15.0.ticksize7", ftypes.STRING, nil, nil, nil, "Tick size 7 of 20: a tick size represents a limit price/range step. Twenty different tick sizes are possible for an instrument (field 32)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.upper_price_limit_7 = ProtoField.new("Upper Price Limit 7", "bcpp.xetraprague.tradableinstruments.csv.v15.0.upperpricelimit7", ftypes.STRING, nil, nil, nil, "Upper price limit 7 of 20: represents a limit range for which a tick size applies. There is a total of twenty possible for an instrument (field 33)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.tick_size_8 = ProtoField.new("Tick Size 8", "bcpp.xetraprague.tradableinstruments.csv.v15.0.ticksize8", ftypes.STRING, nil, nil, nil, "Tick size 8 of 20: a tick size represents a limit price/range step. Twenty different tick sizes are possible for an instrument (field 34)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.upper_price_limit_8 = ProtoField.new("Upper Price Limit 8", "bcpp.xetraprague.tradableinstruments.csv.v15.0.upperpricelimit8", ftypes.STRING, nil, nil, nil, "Upper price limit 8 of 20: represents a limit range for which a tick size applies. There is a total of twenty possible for an instrument (field 35)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.tick_size_9 = ProtoField.new("Tick Size 9", "bcpp.xetraprague.tradableinstruments.csv.v15.0.ticksize9", ftypes.STRING, nil, nil, nil, "Tick size 9 of 20: a tick size represents a limit price/range step. Twenty different tick sizes are possible for an instrument (field 36)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.upper_price_limit_9 = ProtoField.new("Upper Price Limit 9", "bcpp.xetraprague.tradableinstruments.csv.v15.0.upperpricelimit9", ftypes.STRING, nil, nil, nil, "Upper price limit 9 of 20: represents a limit range for which a tick size applies. There is a total of twenty possible for an instrument (field 37)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.tick_size_10 = ProtoField.new("Tick Size 10", "bcpp.xetraprague.tradableinstruments.csv.v15.0.ticksize10", ftypes.STRING, nil, nil, nil, "Tick size 10 of 20: a tick size represents a limit price/range step. Twenty different tick sizes are possible for an instrument (field 38)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.upper_price_limit_10 = ProtoField.new("Upper Price Limit 10", "bcpp.xetraprague.tradableinstruments.csv.v15.0.upperpricelimit10", ftypes.STRING, nil, nil, nil, "Upper price limit 10 of 20: represents a limit range for which a tick size applies. There is a total of twenty possible for an instrument (field 39)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.tick_size_11 = ProtoField.new("Tick Size 11", "bcpp.xetraprague.tradableinstruments.csv.v15.0.ticksize11", ftypes.STRING, nil, nil, nil, "Tick size 11 of 20: a tick size represents a limit price/range step. Twenty different tick sizes are possible for an instrument (field 40)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.upper_price_limit_11 = ProtoField.new("Upper Price Limit 11", "bcpp.xetraprague.tradableinstruments.csv.v15.0.upperpricelimit11", ftypes.STRING, nil, nil, nil, "Upper price limit 11 of 20: represents a limit range for which a tick size applies. There is a total of twenty possible for an instrument (field 41)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.tick_size_12 = ProtoField.new("Tick Size 12", "bcpp.xetraprague.tradableinstruments.csv.v15.0.ticksize12", ftypes.STRING, nil, nil, nil, "Tick size 12 of 20: a tick size represents a limit price/range step. Twenty different tick sizes are possible for an instrument (field 42)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.upper_price_limit_12 = ProtoField.new("Upper Price Limit 12", "bcpp.xetraprague.tradableinstruments.csv.v15.0.upperpricelimit12", ftypes.STRING, nil, nil, nil, "Upper price limit 12 of 20: represents a limit range for which a tick size applies. There is a total of twenty possible for an instrument (field 43)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.tick_size_13 = ProtoField.new("Tick Size 13", "bcpp.xetraprague.tradableinstruments.csv.v15.0.ticksize13", ftypes.STRING, nil, nil, nil, "Tick size 13 of 20: a tick size represents a limit price/range step. Twenty different tick sizes are possible for an instrument (field 44)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.upper_price_limit_13 = ProtoField.new("Upper Price Limit 13", "bcpp.xetraprague.tradableinstruments.csv.v15.0.upperpricelimit13", ftypes.STRING, nil, nil, nil, "Upper price limit 13 of 20: represents a limit range for which a tick size applies. There is a total of twenty possible for an instrument (field 45)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.tick_size_14 = ProtoField.new("Tick Size 14", "bcpp.xetraprague.tradableinstruments.csv.v15.0.ticksize14", ftypes.STRING, nil, nil, nil, "Tick size 14 of 20: a tick size represents a limit price/range step. Twenty different tick sizes are possible for an instrument (field 46)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.upper_price_limit_14 = ProtoField.new("Upper Price Limit 14", "bcpp.xetraprague.tradableinstruments.csv.v15.0.upperpricelimit14", ftypes.STRING, nil, nil, nil, "Upper price limit 14 of 20: represents a limit range for which a tick size applies. There is a total of twenty possible for an instrument (field 47)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.tick_size_15 = ProtoField.new("Tick Size 15", "bcpp.xetraprague.tradableinstruments.csv.v15.0.ticksize15", ftypes.STRING, nil, nil, nil, "Tick size 15 of 20: a tick size represents a limit price/range step. Twenty different tick sizes are possible for an instrument (field 48)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.upper_price_limit_15 = ProtoField.new("Upper Price Limit 15", "bcpp.xetraprague.tradableinstruments.csv.v15.0.upperpricelimit15", ftypes.STRING, nil, nil, nil, "Upper price limit 15 of 20: represents a limit range for which a tick size applies. There is a total of twenty possible for an instrument (field 49)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.tick_size_16 = ProtoField.new("Tick Size 16", "bcpp.xetraprague.tradableinstruments.csv.v15.0.ticksize16", ftypes.STRING, nil, nil, nil, "Tick size 16 of 20: a tick size represents a limit price/range step. Twenty different tick sizes are possible for an instrument (field 50)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.upper_price_limit_16 = ProtoField.new("Upper Price Limit 16", "bcpp.xetraprague.tradableinstruments.csv.v15.0.upperpricelimit16", ftypes.STRING, nil, nil, nil, "Upper price limit 16 of 20: represents a limit range for which a tick size applies. There is a total of twenty possible for an instrument (field 51)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.tick_size_17 = ProtoField.new("Tick Size 17", "bcpp.xetraprague.tradableinstruments.csv.v15.0.ticksize17", ftypes.STRING, nil, nil, nil, "Tick size 17 of 20: a tick size represents a limit price/range step. Twenty different tick sizes are possible for an instrument (field 52)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.upper_price_limit_17 = ProtoField.new("Upper Price Limit 17", "bcpp.xetraprague.tradableinstruments.csv.v15.0.upperpricelimit17", ftypes.STRING, nil, nil, nil, "Upper price limit 17 of 20: represents a limit range for which a tick size applies. There is a total of twenty possible for an instrument (field 53)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.tick_size_18 = ProtoField.new("Tick Size 18", "bcpp.xetraprague.tradableinstruments.csv.v15.0.ticksize18", ftypes.STRING, nil, nil, nil, "Tick size 18 of 20: a tick size represents a limit price/range step. Twenty different tick sizes are possible for an instrument (field 54)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.upper_price_limit_18 = ProtoField.new("Upper Price Limit 18", "bcpp.xetraprague.tradableinstruments.csv.v15.0.upperpricelimit18", ftypes.STRING, nil, nil, nil, "Upper price limit 18 of 20: represents a limit range for which a tick size applies. There is a total of twenty possible for an instrument (field 55)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.tick_size_19 = ProtoField.new("Tick Size 19", "bcpp.xetraprague.tradableinstruments.csv.v15.0.ticksize19", ftypes.STRING, nil, nil, nil, "Tick size 19 of 20: a tick size represents a limit price/range step. Twenty different tick sizes are possible for an instrument (field 56)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.upper_price_limit_19 = ProtoField.new("Upper Price Limit 19", "bcpp.xetraprague.tradableinstruments.csv.v15.0.upperpricelimit19", ftypes.STRING, nil, nil, nil, "Upper price limit 19 of 20: represents a limit range for which a tick size applies. There is a total of twenty possible for an instrument (field 57)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.tick_size_20 = ProtoField.new("Tick Size 20", "bcpp.xetraprague.tradableinstruments.csv.v15.0.ticksize20", ftypes.STRING, nil, nil, nil, "Tick size 20 of 20: a tick size represents a limit price/range step. Twenty different tick sizes are possible for an instrument (field 58)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.upper_price_limit_20 = ProtoField.new("Upper Price Limit 20", "bcpp.xetraprague.tradableinstruments.csv.v15.0.upperpricelimit20", ftypes.STRING, nil, nil, nil, "Upper price limit 20 of 20: represents a limit range for which a tick size applies. There is a total of twenty possible for an instrument (field 59)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.number_of_decimal_digits = ProtoField.new("Number of Decimal Digits", "bcpp.xetraprague.tradableinstruments.csv.v15.0.numberofdecimaldigits", ftypes.STRING, nil, nil, nil, "Displayed decimals (field 60)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.unit_of_quotation = ProtoField.new("Unit of Quotation", "bcpp.xetraprague.tradableinstruments.csv.v15.0.unitofquotation", ftypes.STRING, nil, nil, nil, "The unit in which an instrument is quoted/stated when buying or selling, e.g. shares (number of items) (field 61)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.market_segment = ProtoField.new("Market Segment", "bcpp.xetraprague.tradableinstruments.csv.v15.0.marketsegment", ftypes.STRING, nil, nil, nil, "This field indicates the type of Market Admission, e.g. Open Market, Regulated Market (field 62)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.market_segment_supplement = ProtoField.new("Market Segment Supplement", "bcpp.xetraprague.tradableinstruments.csv.v15.0.marketsegmentsupplement", ftypes.STRING, nil, nil, nil, "This field indicates the market segment supplement, e.g. VIE for WBAG Exchange Traded Funds (field 63)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.clearing_location = ProtoField.new("Clearing Location", "bcpp.xetraprague.tradableinstruments.csv.v15.0.clearinglocation", ftypes.STRING, nil, nil, nil, "Identifier for the location at which trades are cleared (field 64)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.primary_market_mic_code = ProtoField.new("Primary Market MIC Code", "bcpp.xetraprague.tradableinstruments.csv.v15.0.primarymarketmiccode", ftypes.STRING, nil, nil, nil, "Market Identifier Code (ISO 10383) of the home market, where the first IPO took place (field 65)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.reporting_market = ProtoField.new("Reporting Market", "bcpp.xetraprague.tradableinstruments.csv.v15.0.reportingmarket", ftypes.STRING, nil, nil, nil, "Market Identifier Code (ISO 10383) required for reporting to supervisory authority (field 66)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.settlement_period = ProtoField.new("Settlement Period", "bcpp.xetraprague.tradableinstruments.csv.v15.0.settlementperiod", ftypes.STRING, nil, nil, nil, "This field indicates the number of business days from trade execution after which settlement is to be effected (field 67)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.settlement_currency = ProtoField.new("Settlement Currency", "bcpp.xetraprague.tradableinstruments.csv.v15.0.settlementcurrency", ftypes.STRING, nil, nil, nil, "Currency used for settlement (field 68)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.closed_book_indicator = ProtoField.new("Closed Book Indicator", "bcpp.xetraprague.tradableinstruments.csv.v15.0.closedbookindicator", ftypes.STRING, nil, nil, nil, "Indicates whether the Order book is closed during auction trading (field 69)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.market_imbalance_indicator = ProtoField.new("Market Imbalance Indicator", "bcpp.xetraprague.tradableinstruments.csv.v15.0.marketimbalanceindicator", ftypes.STRING, nil, nil, nil, "Controls if during auction call/ volatility interruption/ extended volatility interruption phase a surplus (side and volume) at the indicative price (if crossed order book) or the best bid/ best ask limit and quantity (if uncrossed order book) is displayed to the market (field 70)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.cum_ex_indicator = ProtoField.new("CUM/ EX Indicator", "bcpp.xetraprague.tradableinstruments.csv.v15.0.cumexindicator", ftypes.STRING, nil, nil, nil, "CUM/ EX Indicator (field 71)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.minimum_iceberg_total_volume = ProtoField.new("Minimum Iceberg Total Volume", "bcpp.xetraprague.tradableinstruments.csv.v15.0.minimumicebergtotalvolume", ftypes.STRING, nil, nil, nil, "Minimum Iceberg Total Volume (field 72)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.minimum_iceberg_display_volume = ProtoField.new("Minimum Iceberg Display Volume", "bcpp.xetraprague.tradableinstruments.csv.v15.0.minimumicebergdisplayvolume", ftypes.STRING, nil, nil, nil, "Minimum Iceberg Display Volume (Peak) (field 73)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.emdi_incremental_a_unnetted = ProtoField.new("EMDI Incremental A - Unnetted", "bcpp.xetraprague.tradableinstruments.csv.v15.0.emdiincrementalaunnetted", ftypes.STRING, nil, nil, nil, "Incremental address for EMDI Unnetted multicast stream A (field 74)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.emdi_incremental_a_unnetted_port = ProtoField.new("EMDI Incremental A – Unnetted Port", "bcpp.xetraprague.tradableinstruments.csv.v15.0.emdiincrementalaunnettedport", ftypes.STRING, nil, nil, nil, "EMDI Port address A for EMDI Unnetted (field 75)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.emdi_incremental_b_unnetted = ProtoField.new("EMDI Incremental B – Unnetted", "bcpp.xetraprague.tradableinstruments.csv.v15.0.emdiincrementalbunnetted", ftypes.STRING, nil, nil, nil, "Incremental address for EMDI Unnetted multicast stream B (field 76)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.emdi_incremental_b_unnetted_port = ProtoField.new("EMDI Incremental B – Unnetted Port", "bcpp.xetraprague.tradableinstruments.csv.v15.0.emdiincrementalbunnettedport", ftypes.STRING, nil, nil, nil, "Port address B for EMDI Unnetted (field 77)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.emdi_snapshot_a_unnetted = ProtoField.new("EMDI Snapshot A – Unnetted", "bcpp.xetraprague.tradableinstruments.csv.v15.0.emdisnapshotaunnetted", ftypes.STRING, nil, nil, nil, "Snapshot address for EMDI Unnetted multicast stream A (field 78)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.emdi_snapshot_a_unnetted_port = ProtoField.new("EMDI Snapshot A – Unnetted Port", "bcpp.xetraprague.tradableinstruments.csv.v15.0.emdisnapshotaunnettedport", ftypes.STRING, nil, nil, nil, "EMDI Port address A for EMDI Unnetted (field 79)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.emdi_snapshot_b_unnetted = ProtoField.new("EMDI Snapshot B – Unnetted", "bcpp.xetraprague.tradableinstruments.csv.v15.0.emdisnapshotbunnetted", ftypes.STRING, nil, nil, nil, "Snapshot address for EMDI Unnetted multicast stream B (field 80)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.emdi_snapshot_b_unnetted_port = ProtoField.new("EMDI Snapshot B – Unnetted Port", "bcpp.xetraprague.tradableinstruments.csv.v15.0.emdisnapshotbunnettedport", ftypes.STRING, nil, nil, nil, "EMDI Port address B for EMDI Unnetted (field 81)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.emdi_market_depth_unnetted = ProtoField.new("EMDI Market Depth – Unnetted", "bcpp.xetraprague.tradableinstruments.csv.v15.0.emdimarketdepthunnetted", ftypes.STRING, nil, nil, nil, "Market depth for EMDI Unnetted (field 82)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.emdi_snapshot_recovery_time_interval_unnetted = ProtoField.new("EMDI Snapshot Recovery Time Interval - Unnetted", "bcpp.xetraprague.tradableinstruments.csv.v15.0.emdisnapshotrecoverytimeintervalunnetted", ftypes.STRING, nil, nil, nil, "Recovery interval (duration of one cycle) (field 83)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.emdi_address_a_netted = ProtoField.new("EMDI Address A - Netted", "bcpp.xetraprague.tradableinstruments.csv.v15.0.emdiaddressanetted", ftypes.STRING, nil, nil, nil, "Incremental address for EMDI Netted multicast stream A (field 84)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.emdi_port_a_netted = ProtoField.new("EMDI Port A – Netted", "bcpp.xetraprague.tradableinstruments.csv.v15.0.emdiportanetted", ftypes.STRING, nil, nil, nil, "Port address A for EMDI Netted (field 85)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.emdi_address_b_netted = ProtoField.new("EMDI Address B - Netted", "bcpp.xetraprague.tradableinstruments.csv.v15.0.emdiaddressbnetted", ftypes.STRING, nil, nil, nil, "Incremental address for EMDI Netted multicast stream B (field 86)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.emdi_port_b_netted = ProtoField.new("EMDI Port B – Netted", "bcpp.xetraprague.tradableinstruments.csv.v15.0.emdiportbnetted", ftypes.STRING, nil, nil, nil, "Port address B for EMDI Netted (field 87)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.emdi_market_depth_netted = ProtoField.new("EMDI Market Depth – Netted", "bcpp.xetraprague.tradableinstruments.csv.v15.0.emdimarketdepthnetted", ftypes.STRING, nil, nil, nil, "Market depth for EMDI Netted (field 88)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.emdi_market_depth_time_interval_netted = ProtoField.new("EMDI Market Depth Time Interval - Netted", "bcpp.xetraprague.tradableinstruments.csv.v15.0.emdimarketdepthtimeintervalnetted", ftypes.STRING, nil, nil, nil, "Netting interval for low bandwidth feeds (0=no netting) (field 89)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.emdi_recovery_time_interval_netted = ProtoField.new("EMDI Recovery Time Interval - Netted", "bcpp.xetraprague.tradableinstruments.csv.v15.0.emdirecoverytimeintervalnetted", ftypes.STRING, nil, nil, nil, "Recovery interval (duration of one cycle) (field 90)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.eobi_incremental_a = ProtoField.new("EOBI Incremental A", "bcpp.xetraprague.tradableinstruments.csv.v15.0.eobiincrementala", ftypes.STRING, nil, nil, nil, "Address A for EOBI Incremental multicast stream (Order by Order) (field 91)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.eobi_incremental_port_a = ProtoField.new("EOBI Incremental Port A", "bcpp.xetraprague.tradableinstruments.csv.v15.0.eobiincrementalporta", ftypes.STRING, nil, nil, nil, "Port address A for EOBI Incremental (field 92)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.eobi_incremental_b = ProtoField.new("EOBI Incremental B", "bcpp.xetraprague.tradableinstruments.csv.v15.0.eobiincrementalb", ftypes.STRING, nil, nil, nil, "Address B for EOBI Incremental multicast stream (field 93)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.eobi_incremental_port_b = ProtoField.new("EOBI Incremental Port B", "bcpp.xetraprague.tradableinstruments.csv.v15.0.eobiincrementalportb", ftypes.STRING, nil, nil, nil, "Port address B for EOBI Incremental (field 94)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.eobi_snapshot_a = ProtoField.new("EOBI Snapshot A", "bcpp.xetraprague.tradableinstruments.csv.v15.0.eobisnapshota", ftypes.STRING, nil, nil, nil, "Address A for EOBI Snapshot multicast stream (field 95)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.eobi_snapshot_port_a = ProtoField.new("EOBI Snapshot Port A", "bcpp.xetraprague.tradableinstruments.csv.v15.0.eobisnapshotporta", ftypes.STRING, nil, nil, nil, "Port address A for EOBI Snapshot multicast stream (field 96)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.eobi_snapshot_b = ProtoField.new("EOBI Snapshot B", "bcpp.xetraprague.tradableinstruments.csv.v15.0.eobisnapshotb", ftypes.STRING, nil, nil, nil, "Address B for EOBI Snapshot multicast stream (field 97)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.eobi_snapshot_port_b = ProtoField.new("EOBI Snapshot Port B", "bcpp.xetraprague.tradableinstruments.csv.v15.0.eobisnapshotportb", ftypes.STRING, nil, nil, nil, "Port address B for EOBI Snapshot multicast stream (field 98)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.market_maker_member_id = ProtoField.new("Market Maker Member ID", "bcpp.xetraprague.tradableinstruments.csv.v15.0.marketmakermemberid", ftypes.STRING, nil, nil, nil, "MemberID of the Xetra member admitted as a Market Maker according to MiFID II/MiFIR regulations. For more than one Market Maker, MemberIDs are separated with # (field 99)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.market_maker = ProtoField.new("Market Maker", "bcpp.xetraprague.tradableinstruments.csv.v15.0.marketmaker", ftypes.STRING, nil, nil, nil, "Long name of the Xetra member admitted as a Market Maker according to MiFID II/MiFIR regulations. For more than one Market Maker, members' long names are separated with # (field 100)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.regulatory_liquid_instrument = ProtoField.new("Regulatory Liquid Instrument", "bcpp.xetraprague.tradableinstruments.csv.v15.0.regulatoryliquidinstrument", ftypes.STRING, nil, nil, nil, "Indicates shares and exchange traded funds for which there is a liquid market as classified by the regulator (field 101)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.pretrade_lis_value = ProtoField.new("Pre-Trade LIS Value", "bcpp.xetraprague.tradableinstruments.csv.v15.0.pretradelisvalue", ftypes.STRING, nil, nil, nil, "n/a (default 0.00000000). This value is used as Minimum Execution Volume of the hidden part of a Volume Discovery Order. Furthermore, this value is the minimum trade volume of TES Type LIS (field 102)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.partition_id = ProtoField.new("Partition ID", "bcpp.xetraprague.tradableinstruments.csv.v15.0.partitionid", ftypes.STRING, nil, nil, nil, "Partition ID of the market (field 103)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.multi_ccpeligible = ProtoField.new("Multi CCP-eligible", "bcpp.xetraprague.tradableinstruments.csv.v15.0.multiccpeligible", ftypes.STRING, nil, nil, nil, "This field indicates whether instrument is available for multiple CCP. Intraday change of this indicator will be communicated via news board messages (field 104)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.tick_size_band = ProtoField.new("Tick Size Band", "bcpp.xetraprague.tradableinstruments.csv.v15.0.ticksizeband", ftypes.STRING, nil, nil, nil, "Tick Size Band information, e.g. in order to identify which ESMA tick size table apply for that instrument. Respective tick sizes are provided in the columns 20-59 (field 105)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.security_sub_type = ProtoField.new("Security Sub Type", "bcpp.xetraprague.tradableinstruments.csv.v15.0.securitysubtype", ftypes.STRING, nil, nil, nil, "Id of the short name of the Bond and Warrant sub-classification (section 5.7 Security Sub Types) (field 106)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.issue_date = ProtoField.new("Issue Date", "bcpp.xetraprague.tradableinstruments.csv.v15.0.issuedate", ftypes.STRING, nil, nil, nil, "The date on which a security was issued (field 107)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.underlying = ProtoField.new("Underlying", "bcpp.xetraprague.tradableinstruments.csv.v15.0.underlying", ftypes.STRING, nil, nil, nil, "The code of the underlying of a warrant or a bond instrument (field 108)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.maturity_date = ProtoField.new("Maturity Date", "bcpp.xetraprague.tradableinstruments.csv.v15.0.maturitydate", ftypes.STRING, nil, nil, nil, "Maturity Date of the bond or warrant (field 109)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.flat_indicator = ProtoField.new("Flat Indicator", "bcpp.xetraprague.tradableinstruments.csv.v15.0.flatindicator", ftypes.STRING, nil, nil, nil, "Indicator if accrued interest calculation and pool factor is taken into account, e.g. there is no accrued interest for flat bonds (field 110)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.coupon_rate = ProtoField.new("Coupon Rate", "bcpp.xetraprague.tradableinstruments.csv.v15.0.couponrate", ftypes.STRING, nil, nil, nil, "Coupon rate of the bond. Intraday change of the Coupon rate will be published on the next Business Day (field 111)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.previous_coupon_payment_date = ProtoField.new("Previous Coupon Payment Date", "bcpp.xetraprague.tradableinstruments.csv.v15.0.previouscouponpaymentdate", ftypes.STRING, nil, nil, nil, "The date of the previous coupon payment (field 112)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.next_coupon_payment_date = ProtoField.new("Next Coupon Payment Date", "bcpp.xetraprague.tradableinstruments.csv.v15.0.nextcouponpaymentdate", ftypes.STRING, nil, nil, nil, "The date for the next Coupon payment (field 113)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.pool_factor = ProtoField.new("Pool Factor", "bcpp.xetraprague.tradableinstruments.csv.v15.0.poolfactor", ftypes.STRING, nil, nil, nil, "Current Pool Factor value (field 114)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.indexation_coefficient = ProtoField.new("Indexation Coefficient", "bcpp.xetraprague.tradableinstruments.csv.v15.0.indexationcoefficient", ftypes.STRING, nil, nil, nil, "Coefficient factor of an inflation-linked bond (field 115)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.accrued_interest_calculation_method = ProtoField.new("Accrued Interest Calculation Method", "bcpp.xetraprague.tradableinstruments.csv.v15.0.accruedinterestcalculationmethod", ftypes.STRING, nil, nil, nil, "This field indicates the accrued interest calculation method of a bond, according to FIX convention (field 116)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.country_of_issue = ProtoField.new("Country Of Issue", "bcpp.xetraprague.tradableinstruments.csv.v15.0.countryofissue", ftypes.STRING, nil, nil, nil, "ISO Country code. The calculated accrued interest rate is rounded to the 12th decimal, except for FR (9th decimal), IT, PL and HU (7th decimal) (field 117)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.minimum_tradable_unit = ProtoField.new("Minimum Tradable Unit", "bcpp.xetraprague.tradableinstruments.csv.v15.0.minimumtradableunit", ftypes.STRING, nil, nil, nil, "This field indicates the Minimum Tradable Unit for a given instrument (field 118)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.insubscription = ProtoField.new("In-Subscription", "bcpp.xetraprague.tradableinstruments.csv.v15.0.insubscription", ftypes.STRING, nil, nil, nil, "Indicator for subscription trading (primary market) (field 119)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.strike_price = ProtoField.new("Strike Price", "bcpp.xetraprague.tradableinstruments.csv.v15.0.strikeprice", ftypes.STRING, nil, nil, nil, "Strike Price of the warrant (field 120)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.minimum_order_quantity = ProtoField.new("Minimum Order Quantity", "bcpp.xetraprague.tradableinstruments.csv.v15.0.minimumorderquantity", ftypes.STRING, nil, nil, nil, "This field indicates the Minimum Order Quantity for a given instrument (field 121)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.offbook_reporting_market = ProtoField.new("Off-Book Reporting Market", "bcpp.xetraprague.tradableinstruments.csv.v15.0.offbookreportingmarket", ftypes.STRING, nil, nil, nil, "Market Identifier Code (ISO 10383) required for reporting of Off-Book trades (field 122)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.instrument_auction_type = ProtoField.new("Instrument Auction Type", "bcpp.xetraprague.tradableinstruments.csv.v15.0.instrumentauctiontype", ftypes.STRING, nil, nil, nil, "Auction Type relevant in Continuous Auction with Specialist (field 123)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.specialist_member_id = ProtoField.new("Specialist Member ID", "bcpp.xetraprague.tradableinstruments.csv.v15.0.specialistmemberid", ftypes.STRING, nil, nil, nil, "Five-digit member ID of the Specialist (field 124)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.specialist = ProtoField.new("Specialist", "bcpp.xetraprague.tradableinstruments.csv.v15.0.specialist", ftypes.STRING, nil, nil, nil, "Name of the Specialist (field 125)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.liquidity_provider_user_group = ProtoField.new("Liquidity Provider User Group", "bcpp.xetraprague.tradableinstruments.csv.v15.0.liquidityproviderusergroup", ftypes.STRING, nil, nil, nil, "This field contains the three-digit user group of the Liquidity Provider (also known as Quote Provider) (field 126)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.specialist_user_group = ProtoField.new("Specialist User Group", "bcpp.xetraprague.tradableinstruments.csv.v15.0.specialistusergroup", ftypes.STRING, nil, nil, nil, "This field contains the three-digit user group of the Specialist (field 127)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.quoting_period_start = ProtoField.new("Quoting Period Start", "bcpp.xetraprague.tradableinstruments.csv.v15.0.quotingperiodstart", ftypes.STRING, nil, nil, nil, "Quoting period start time in Continuous Auction with Specialist. Time format: HH:MM:SS (field 128)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.quoting_period_end = ProtoField.new("Quoting Period End", "bcpp.xetraprague.tradableinstruments.csv.v15.0.quotingperiodend", ftypes.STRING, nil, nil, nil, "Quoting period end time in Continuous Auction with Specialist. Time format: HH:MM:SS (field 129)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.currency = ProtoField.new("Currency", "bcpp.xetraprague.tradableinstruments.csv.v15.0.currency", ftypes.STRING, nil, nil, nil, "Trading currency of the instrument (field 130)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.warrant_type = ProtoField.new("Warrant Type", "bcpp.xetraprague.tradableinstruments.csv.v15.0.warranttype", ftypes.STRING, nil, nil, nil, "Warrant Type (field 131)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.first_trading_date = ProtoField.new("First Trading Date", "bcpp.xetraprague.tradableinstruments.csv.v15.0.firsttradingdate", ftypes.STRING, nil, nil, nil, "First day of trading (field 132)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.last_trading_date = ProtoField.new("Last Trading Date", "bcpp.xetraprague.tradableinstruments.csv.v15.0.lasttradingdate", ftypes.STRING, nil, nil, nil, "Last day of trading (field 133)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.deposit_type = ProtoField.new("Deposit Type", "bcpp.xetraprague.tradableinstruments.csv.v15.0.deposittype", ftypes.STRING, nil, nil, nil, "Type of depository (field 134)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.single_sided_quote_support = ProtoField.new("Single Sided Quote Support", "bcpp.xetraprague.tradableinstruments.csv.v15.0.singlesidedquotesupport", ftypes.STRING, nil, nil, nil, "Single sided quote support (field 135)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.liquidity_class = ProtoField.new("Liquidity Class", "bcpp.xetraprague.tradableinstruments.csv.v15.0.liquidityclass", ftypes.STRING, nil, nil, nil, "Utilization at WBAG: still t.b.d. Utilization at DBAG: each equity is assigned to a liquidity class 1 up to 4 depending on the XLM data, updated monthly (field 136)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.cover_indicator = ProtoField.new("Cover Indicator", "bcpp.xetraprague.tradableinstruments.csv.v15.0.coverindicator", ftypes.STRING, nil, nil, nil, "Cover indicator (field 137)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.volatilitycorridoropeningauction = ProtoField.new("VolatilityCorridorOpeningAuction", "bcpp.xetraprague.tradableinstruments.csv.v15.0.volatilitycorridoropeningauction", ftypes.STRING, nil, nil, nil, "Reference to the Volatility Corridor Table assigned for the opening auction (field 138)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.volatilitycorridorintradayauction = ProtoField.new("VolatilityCorridorIntradayAuction", "bcpp.xetraprague.tradableinstruments.csv.v15.0.volatilitycorridorintradayauction", ftypes.STRING, nil, nil, nil, "Reference to the Volatility Corridor Table assigned for the intraday auction (field 139)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.volatilitycorridorclosingauction = ProtoField.new("VolatilityCorridorClosingAuction", "bcpp.xetraprague.tradableinstruments.csv.v15.0.volatilitycorridorclosingauction", ftypes.STRING, nil, nil, nil, "Reference to the Volatility Corridor Table assigned for the closing auction (field 140)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.volatilitycorridorcontinuous = ProtoField.new("VolatilityCorridorContinuous", "bcpp.xetraprague.tradableinstruments.csv.v15.0.volatilitycorridorcontinuous", ftypes.STRING, nil, nil, nil, "Reference to the Volatility Corridor Table assigned for continuous trading (field 141)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.disableonbooktrading = ProtoField.new("disableOnBookTrading", "bcpp.xetraprague.tradableinstruments.csv.v15.0.disableonbooktrading", ftypes.STRING, nil, nil, nil, "This field indicated whether the product is eligible for on-book trading (field 142)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.maximum_order_quantity = ProtoField.new("Maximum Order Quantity", "bcpp.xetraprague.tradableinstruments.csv.v15.0.maximumorderquantity", ftypes.STRING, nil, nil, nil, "This field contains the maximum quantity of a regular order or quote, which is allowed to be traded in a given instrument (field 143)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.maximum_order_value = ProtoField.new("Maximum Order Value", "bcpp.xetraprague.tradableinstruments.csv.v15.0.maximumordervalue", ftypes.STRING, nil, nil, nil, "This field contains the maximum value of a regular order or quote, which is allowed to be traded in a given instrument (field 144)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.security_classification_value = ProtoField.new("Security Classification Value", "bcpp.xetraprague.tradableinstruments.csv.v15.0.securityclassificationvalue", ftypes.STRING, nil, nil, nil, "This field contains the security classification value to indicates which trading activities are allowed (field 145)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.midpointtrading = ProtoField.new("MidpointTrading", "bcpp.xetraprague.tradableinstruments.csv.v15.0.midpointtrading", ftypes.STRING, nil, nil, nil, "This field indicates whether the instrument is enabled for Midpoint trading (field 146)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.midpoint_execution_venue_id = ProtoField.new("Midpoint Execution Venue ID", "bcpp.xetraprague.tradableinstruments.csv.v15.0.midpointexecutionvenueid", ftypes.STRING, nil, nil, nil, "This field contains the details of the Market Identifier Code (ISO 10383) used for reporting midpoint trades to the supervisory authority (field 147)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.fixedabsvolainterruptionlimit = ProtoField.new("FixedAbsVolaInterruptionLimit", "bcpp.xetraprague.tradableinstruments.csv.v15.0.fixedabsvolainterruptionlimit", ftypes.STRING, nil, nil, nil, "Static price range as absolute price (field 148)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.floatabsvolainterruptionlimit = ProtoField.new("FloatAbsVolaInterruptionLimit", "bcpp.xetraprague.tradableinstruments.csv.v15.0.floatabsvolainterruptionlimit", ftypes.STRING, nil, nil, nil, "Dynamic price range as absolute price (field 149)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.fixedpctvolainterruptionlimit = ProtoField.new("FixedPctVolaInterruptionLimit", "bcpp.xetraprague.tradableinstruments.csv.v15.0.fixedpctvolainterruptionlimit", ftypes.STRING, nil, nil, nil, "Static price range as percentage value (field 150)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.floatpctvolainterruptionlimit = ProtoField.new("FloatPctVolaInterruptionLimit", "bcpp.xetraprague.tradableinstruments.csv.v15.0.floatpctvolainterruptionlimit", ftypes.STRING, nil, nil, nil, "Dynamic price range as percentage value (field 151)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.cross_match_instruction_default = ProtoField.new("Cross Match Instruction Default", "bcpp.xetraprague.tradableinstruments.csv.v15.0.crossmatchinstructiondefault", ftypes.STRING, nil, nil, nil, "This field contains the default Cross Match Instruction (field 152)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.volatility_corridor_retail_auction = ProtoField.new("Volatility Corridor Retail Auction", "bcpp.xetraprague.tradableinstruments.csv.v15.0.volatilitycorridorretailauction", ftypes.STRING, nil, nil, nil, "Reference to Volatility Corridor Table in Retail Auction (field 153)")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.header_row = ProtoField.new("Header Row", "bcpp.xetraprague.tradableinstruments.csv.v15.0.headerrow", ftypes.STRING, nil, nil, nil, "The line naming a file's columns, which states the layout its lines are read in")
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.line_outside_layout = ProtoField.new("Line Outside Layout", "bcpp.xetraprague.tradableinstruments.csv.v15.0.lineoutsidelayout", ftypes.STRING, nil, nil, nil, "A line the layout does not read: no header row, and not the record")

-----------------------------------------------------------------------
-- Declare Dissection Experts
-----------------------------------------------------------------------

-- A line the layout does not read
omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.experts.line_outside_layout = ProtoExpert.new("bcpp.xetraprague.tradableinstruments.csv.v15.0.lineoutsidelayout.expert", "Line Outside Layout", expert.group.MALFORMED, expert.severity.WARN)

-----------------------------------------------------------------------
-- Protocol Primitives
-----------------------------------------------------------------------

-- The readings a field calls with its own traits, and the line being dissected
bcpp_xetraprague_tradableinstruments_csv_v15_0.lines = {}

-- A line split at a delimiter, from an offset: where each field starts, and its length
bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.split = function(offset, delimiter)
  local line = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current
  local starts = {}
  local lengths = {}
  local start = offset + 1
  while true do
    local at = string.find(line, delimiter, start, true)
    if at == nil then
      starts[#starts + 1] = start - 1
      lengths[#lengths + 1] = #line - start + 1
      return starts, lengths
    end
    starts[#starts + 1] = start - 1
    lengths[#lengths + 1] = at - start
    start = at + #delimiter
  end
end
-- A field's length from an offset to a delimiter, and the offset after it; to the line's end where
-- none follows, the offset then past the line
bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan = function(offset, delimiter)
  local line = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current
  local at = string.find(line, delimiter, offset + 1, true)
  if at == nil then
    return #line - offset, #line + 1
  end
  return at - 1 - offset, at - 1 + #delimiter
end

-----------------------------------------------------------------------
-- Protocol Fields
-----------------------------------------------------------------------

-- Product Status
bcpp_xetraprague_tradableinstruments_csv_v15_0.product_status = {}

-- Product Status ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.product_status.delimiter = ";"
-- Product Status is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.product_status.encoding = ENC_ASCII

-- Display: Product Status
bcpp_xetraprague_tradableinstruments_csv_v15_0.product_status.labels = {
  ["Published"] = "Product Status: Published (Published)",
  ["Active"] = "Product Status: Active (Active)",
}

bcpp_xetraprague_tradableinstruments_csv_v15_0.product_status.display = function(value)
  return bcpp_xetraprague_tradableinstruments_csv_v15_0.product_status.labels[value] or "Product Status: Unknown("..value..")"
end

-- Dissect: Product Status
bcpp_xetraprague_tradableinstruments_csv_v15_0.product_status.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Product Status"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.product_status.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.product_status, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.product_status.display(text))
  end
  return index
end

-- Instrument Status
bcpp_xetraprague_tradableinstruments_csv_v15_0.instrument_status = {}

-- Instrument Status ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.instrument_status.delimiter = ";"
-- Instrument Status is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.instrument_status.encoding = ENC_ASCII

-- Display: Instrument Status
bcpp_xetraprague_tradableinstruments_csv_v15_0.instrument_status.labels = {
  ["Active"] = "Instrument Status: Active (Active)",
  ["Pending deletion"] = "Instrument Status: Pending Deletion (Pending deletion)",
}

bcpp_xetraprague_tradableinstruments_csv_v15_0.instrument_status.display = function(value)
  return bcpp_xetraprague_tradableinstruments_csv_v15_0.instrument_status.labels[value] or "Instrument Status: Unknown("..value..")"
end

-- Dissect: Instrument Status
bcpp_xetraprague_tradableinstruments_csv_v15_0.instrument_status.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Instrument Status"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.instrument_status.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.instrument_status, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.instrument_status.display(text))
  end
  return index
end

-- Instrument
bcpp_xetraprague_tradableinstruments_csv_v15_0.instrument = {}

-- Instrument ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.instrument.delimiter = ";"
-- Instrument is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.instrument.encoding = ENC_ASCII

-- Display: Instrument
bcpp_xetraprague_tradableinstruments_csv_v15_0.instrument.display = function(value)
  return "Instrument: "..value
end

-- Dissect: Instrument
bcpp_xetraprague_tradableinstruments_csv_v15_0.instrument.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Instrument"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.instrument.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.instrument, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.instrument.display(text))
  end
  return index
end

-- ISIN
bcpp_xetraprague_tradableinstruments_csv_v15_0.isin = {}

-- ISIN ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.isin.delimiter = ";"
-- ISIN is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.isin.encoding = ENC_ASCII

-- Display: ISIN
bcpp_xetraprague_tradableinstruments_csv_v15_0.isin.display = function(value)
  return "ISIN: "..value
end

-- Dissect: ISIN
bcpp_xetraprague_tradableinstruments_csv_v15_0.isin.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before ISIN"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.isin.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.isin, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.isin.display(text))
  end
  return index
end

-- Product ID
bcpp_xetraprague_tradableinstruments_csv_v15_0.product_id = {}

-- Product ID ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.product_id.delimiter = ";"
-- Product ID is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.product_id.encoding = ENC_ASCII

-- Display: Product ID
bcpp_xetraprague_tradableinstruments_csv_v15_0.product_id.display = function(value)
  return "Product ID: "..value
end

-- Dissect: Product ID
bcpp_xetraprague_tradableinstruments_csv_v15_0.product_id.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Product ID"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.product_id.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.product_id, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.product_id.display(text))
  end
  return index
end

-- Instrument ID
bcpp_xetraprague_tradableinstruments_csv_v15_0.instrument_id = {}

-- Instrument ID ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.instrument_id.delimiter = ";"
-- Instrument ID is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.instrument_id.encoding = ENC_ASCII

-- Display: Instrument ID
bcpp_xetraprague_tradableinstruments_csv_v15_0.instrument_id.display = function(value)
  return "Instrument ID: "..value
end

-- Dissect: Instrument ID
bcpp_xetraprague_tradableinstruments_csv_v15_0.instrument_id.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Instrument ID"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.instrument_id.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.instrument_id, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.instrument_id.display(text))
  end
  return index
end

-- WKN
bcpp_xetraprague_tradableinstruments_csv_v15_0.wkn = {}

-- WKN ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.wkn.delimiter = ";"
-- WKN is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.wkn.encoding = ENC_ASCII

-- Display: WKN
bcpp_xetraprague_tradableinstruments_csv_v15_0.wkn.display = function(value)
  return "WKN: "..value
end

-- Dissect: WKN
bcpp_xetraprague_tradableinstruments_csv_v15_0.wkn.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before WKN"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.wkn.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.wkn, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.wkn.display(text))
  end
  return index
end

-- Mnemonic
bcpp_xetraprague_tradableinstruments_csv_v15_0.mnemonic = {}

-- Mnemonic ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.mnemonic.delimiter = ";"
-- Mnemonic is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.mnemonic.encoding = ENC_ASCII

-- Display: Mnemonic
bcpp_xetraprague_tradableinstruments_csv_v15_0.mnemonic.display = function(value)
  return "Mnemonic: "..value
end

-- Dissect: Mnemonic
bcpp_xetraprague_tradableinstruments_csv_v15_0.mnemonic.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Mnemonic"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.mnemonic.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.mnemonic, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.mnemonic.display(text))
  end
  return index
end

-- MIC Code
bcpp_xetraprague_tradableinstruments_csv_v15_0.mic_code = {}

-- MIC Code ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.mic_code.delimiter = ";"
-- MIC Code is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.mic_code.encoding = ENC_ASCII

-- Display: MIC Code
bcpp_xetraprague_tradableinstruments_csv_v15_0.mic_code.display = function(value)
  return "MIC Code: "..value
end

-- Dissect: MIC Code
bcpp_xetraprague_tradableinstruments_csv_v15_0.mic_code.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before MIC Code"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.mic_code.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.mic_code, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.mic_code.display(text))
  end
  return index
end

-- CCP eligible Code
bcpp_xetraprague_tradableinstruments_csv_v15_0.ccp_eligible_code = {}

-- CCP eligible Code ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.ccp_eligible_code.delimiter = ";"
-- CCP eligible Code is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.ccp_eligible_code.encoding = ENC_ASCII

-- Display: CCP eligible Code
bcpp_xetraprague_tradableinstruments_csv_v15_0.ccp_eligible_code.labels = {
  ["Y"] = "CCP eligible Code: Ccp Eligible (Y)",
  ["N"] = "CCP eligible Code: Not Ccp Eligible (N)",
}

bcpp_xetraprague_tradableinstruments_csv_v15_0.ccp_eligible_code.display = function(value)
  return bcpp_xetraprague_tradableinstruments_csv_v15_0.ccp_eligible_code.labels[value] or "CCP eligible Code: Unknown("..value..")"
end

-- Dissect: CCP eligible Code
bcpp_xetraprague_tradableinstruments_csv_v15_0.ccp_eligible_code.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before CCP eligible Code"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.ccp_eligible_code.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.ccp_eligible_code, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.ccp_eligible_code.display(text))
  end
  return index
end

-- Trading Model Type
bcpp_xetraprague_tradableinstruments_csv_v15_0.trading_model_type = {}

-- Trading Model Type ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.trading_model_type.delimiter = ";"
-- Trading Model Type is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.trading_model_type.encoding = ENC_ASCII

-- Display: Trading Model Type
bcpp_xetraprague_tradableinstruments_csv_v15_0.trading_model_type.labels = {
  ["Continuous"] = "Trading Model Type: Continuous (Continuous)",
  ["ScheduledIntradayAuction"] = "Trading Model Type: Scheduled Intraday Auction (ScheduledIntradayAuction)",
  ["AnyAuction"] = "Trading Model Type: Any Auction (AnyAuction)",
  ["ContinuousAuctionIssuer"] = "Trading Model Type: Continuous Auction Issuer (ContinuousAuctionIssuer)",
  ["ContinuousAuctionSpecialist"] = "Trading Model Type: Continuous Auction Specialist (ContinuousAuctionSpecialist)",
}

bcpp_xetraprague_tradableinstruments_csv_v15_0.trading_model_type.display = function(value)
  return bcpp_xetraprague_tradableinstruments_csv_v15_0.trading_model_type.labels[value] or "Trading Model Type: Unknown("..value..")"
end

-- Dissect: Trading Model Type
bcpp_xetraprague_tradableinstruments_csv_v15_0.trading_model_type.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Trading Model Type"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.trading_model_type.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.trading_model_type, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.trading_model_type.display(text))
  end
  return index
end

-- Product Assignment Group
bcpp_xetraprague_tradableinstruments_csv_v15_0.product_assignment_group = {}

-- Product Assignment Group ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.product_assignment_group.delimiter = ";"
-- Product Assignment Group is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.product_assignment_group.encoding = ENC_ASCII

-- Display: Product Assignment Group
bcpp_xetraprague_tradableinstruments_csv_v15_0.product_assignment_group.display = function(value)
  return "Product Assignment Group: "..value
end

-- Dissect: Product Assignment Group
bcpp_xetraprague_tradableinstruments_csv_v15_0.product_assignment_group.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Product Assignment Group"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.product_assignment_group.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.product_assignment_group, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.product_assignment_group.display(text))
  end
  return index
end

-- Product Assignment Group Description
bcpp_xetraprague_tradableinstruments_csv_v15_0.product_assignment_group_description = {}

-- Product Assignment Group Description ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.product_assignment_group_description.delimiter = ";"
-- Product Assignment Group Description is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.product_assignment_group_description.encoding = ENC_ASCII

-- Display: Product Assignment Group Description
bcpp_xetraprague_tradableinstruments_csv_v15_0.product_assignment_group_description.display = function(value)
  return "Product Assignment Group Description: "..value
end

-- Dissect: Product Assignment Group Description
bcpp_xetraprague_tradableinstruments_csv_v15_0.product_assignment_group_description.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Product Assignment Group Description"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.product_assignment_group_description.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.product_assignment_group_description, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.product_assignment_group_description.display(text))
  end
  return index
end

-- Designated Sponsor Member ID
bcpp_xetraprague_tradableinstruments_csv_v15_0.designated_sponsor_member_id = {}

-- Designated Sponsor Member ID ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.designated_sponsor_member_id.delimiter = ";"
-- Designated Sponsor Member ID is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.designated_sponsor_member_id.encoding = ENC_ASCII

-- Display: Designated Sponsor Member ID
bcpp_xetraprague_tradableinstruments_csv_v15_0.designated_sponsor_member_id.display = function(value)
  return "Designated Sponsor Member ID: "..value
end

-- Dissect: Designated Sponsor Member ID
bcpp_xetraprague_tradableinstruments_csv_v15_0.designated_sponsor_member_id.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Designated Sponsor Member ID"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.designated_sponsor_member_id.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.designated_sponsor_member_id, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.designated_sponsor_member_id.display(text))
  end
  return index
end

-- Designated Sponsor
bcpp_xetraprague_tradableinstruments_csv_v15_0.designated_sponsor = {}

-- Designated Sponsor ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.designated_sponsor.delimiter = ";"
-- Designated Sponsor is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.designated_sponsor.encoding = ENC_ASCII

-- Display: Designated Sponsor
bcpp_xetraprague_tradableinstruments_csv_v15_0.designated_sponsor.display = function(value)
  return "Designated Sponsor: "..value
end

-- Dissect: Designated Sponsor
bcpp_xetraprague_tradableinstruments_csv_v15_0.designated_sponsor.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Designated Sponsor"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.designated_sponsor.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.designated_sponsor, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.designated_sponsor.display(text))
  end
  return index
end

-- Price Range Value
bcpp_xetraprague_tradableinstruments_csv_v15_0.price_range_value = {}

-- Price Range Value ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.price_range_value.delimiter = ";"
-- Price Range Value is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.price_range_value.encoding = ENC_ASCII

-- Display: Price Range Value
bcpp_xetraprague_tradableinstruments_csv_v15_0.price_range_value.display = function(value)
  return "Price Range Value: "..value
end

-- Dissect: Price Range Value
bcpp_xetraprague_tradableinstruments_csv_v15_0.price_range_value.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Price Range Value"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.price_range_value.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.price_range_value, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.price_range_value.display(text))
  end
  return index
end

-- Price Range Percentage
bcpp_xetraprague_tradableinstruments_csv_v15_0.price_range_percentage = {}

-- Price Range Percentage ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.price_range_percentage.delimiter = ";"
-- Price Range Percentage is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.price_range_percentage.encoding = ENC_ASCII

-- Display: Price Range Percentage
bcpp_xetraprague_tradableinstruments_csv_v15_0.price_range_percentage.display = function(value)
  return "Price Range Percentage: "..value
end

-- Dissect: Price Range Percentage
bcpp_xetraprague_tradableinstruments_csv_v15_0.price_range_percentage.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Price Range Percentage"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.price_range_percentage.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.price_range_percentage, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.price_range_percentage.display(text))
  end
  return index
end

-- Minimum Quote Size
bcpp_xetraprague_tradableinstruments_csv_v15_0.minimum_quote_size = {}

-- Minimum Quote Size ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.minimum_quote_size.delimiter = ";"
-- Minimum Quote Size is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.minimum_quote_size.encoding = ENC_ASCII

-- Display: Minimum Quote Size
bcpp_xetraprague_tradableinstruments_csv_v15_0.minimum_quote_size.display = function(value)
  return "Minimum Quote Size: "..value
end

-- Dissect: Minimum Quote Size
bcpp_xetraprague_tradableinstruments_csv_v15_0.minimum_quote_size.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Minimum Quote Size"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.minimum_quote_size.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.minimum_quote_size, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.minimum_quote_size.display(text))
  end
  return index
end

-- Instrument Type
bcpp_xetraprague_tradableinstruments_csv_v15_0.instrument_type = {}

-- Instrument Type ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.instrument_type.delimiter = ";"
-- Instrument Type is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.instrument_type.encoding = ENC_ASCII

-- Display: Instrument Type
bcpp_xetraprague_tradableinstruments_csv_v15_0.instrument_type.labels = {
  ["CS"] = "Instrument Type: Common Stock (CS)",
  ["ETF"] = "Instrument Type: Exchange Traded Funds (ETF)",
  ["ETN"] = "Instrument Type: Exchange Traded Notes (ETN)",
  ["ETC"] = "Instrument Type: Exchange Traded Commodities (ETC)",
  ["OTHER"] = "Instrument Type: Other (OTHER)",
  ["BOND"] = "Instrument Type: Bond (BOND)",
  ["WAR"] = "Instrument Type: Warrant (WAR)",
  ["SR"] = "Instrument Type: Subscription Rights (SR)",
  ["FUN"] = "Instrument Type: Investment Funds (FUN)",
}

bcpp_xetraprague_tradableinstruments_csv_v15_0.instrument_type.display = function(value)
  return bcpp_xetraprague_tradableinstruments_csv_v15_0.instrument_type.labels[value] or "Instrument Type: Unknown("..value..")"
end

-- Dissect: Instrument Type
bcpp_xetraprague_tradableinstruments_csv_v15_0.instrument_type.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Instrument Type"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.instrument_type.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.instrument_type, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.instrument_type.display(text))
  end
  return index
end

-- Tick Size 1
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_1 = {}

-- Tick Size 1 ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_1.delimiter = ";"
-- Tick Size 1 is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_1.encoding = ENC_ASCII

-- Display: Tick Size 1
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_1.display = function(value)
  return "Tick Size 1: "..value
end

-- Dissect: Tick Size 1
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_1.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Tick Size 1"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_1.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.tick_size_1, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_1.display(text))
  end
  return index
end

-- Upper Price Limit Max
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_max = {}

-- Upper Price Limit Max ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_max.delimiter = ";"
-- Upper Price Limit Max is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_max.encoding = ENC_ASCII

-- Display: Upper Price Limit Max
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_max.display = function(value)
  return "Upper Price Limit Max: "..value
end

-- Dissect: Upper Price Limit Max
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_max.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Upper Price Limit Max"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_max.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.upper_price_limit_max, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_max.display(text))
  end
  return index
end

-- Tick Size 2
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_2 = {}

-- Tick Size 2 ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_2.delimiter = ";"
-- Tick Size 2 is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_2.encoding = ENC_ASCII

-- Display: Tick Size 2
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_2.display = function(value)
  return "Tick Size 2: "..value
end

-- Dissect: Tick Size 2
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_2.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Tick Size 2"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_2.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.tick_size_2, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_2.display(text))
  end
  return index
end

-- Upper Price Limit 2
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_2 = {}

-- Upper Price Limit 2 ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_2.delimiter = ";"
-- Upper Price Limit 2 is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_2.encoding = ENC_ASCII

-- Display: Upper Price Limit 2
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_2.display = function(value)
  return "Upper Price Limit 2: "..value
end

-- Dissect: Upper Price Limit 2
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_2.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Upper Price Limit 2"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_2.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.upper_price_limit_2, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_2.display(text))
  end
  return index
end

-- Tick Size 3
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_3 = {}

-- Tick Size 3 ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_3.delimiter = ";"
-- Tick Size 3 is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_3.encoding = ENC_ASCII

-- Display: Tick Size 3
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_3.display = function(value)
  return "Tick Size 3: "..value
end

-- Dissect: Tick Size 3
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_3.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Tick Size 3"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_3.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.tick_size_3, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_3.display(text))
  end
  return index
end

-- Upper Price Limit 3
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_3 = {}

-- Upper Price Limit 3 ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_3.delimiter = ";"
-- Upper Price Limit 3 is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_3.encoding = ENC_ASCII

-- Display: Upper Price Limit 3
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_3.display = function(value)
  return "Upper Price Limit 3: "..value
end

-- Dissect: Upper Price Limit 3
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_3.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Upper Price Limit 3"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_3.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.upper_price_limit_3, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_3.display(text))
  end
  return index
end

-- Tick Size 4
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_4 = {}

-- Tick Size 4 ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_4.delimiter = ";"
-- Tick Size 4 is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_4.encoding = ENC_ASCII

-- Display: Tick Size 4
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_4.display = function(value)
  return "Tick Size 4: "..value
end

-- Dissect: Tick Size 4
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_4.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Tick Size 4"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_4.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.tick_size_4, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_4.display(text))
  end
  return index
end

-- Upper Price Limit 4
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_4 = {}

-- Upper Price Limit 4 ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_4.delimiter = ";"
-- Upper Price Limit 4 is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_4.encoding = ENC_ASCII

-- Display: Upper Price Limit 4
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_4.display = function(value)
  return "Upper Price Limit 4: "..value
end

-- Dissect: Upper Price Limit 4
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_4.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Upper Price Limit 4"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_4.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.upper_price_limit_4, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_4.display(text))
  end
  return index
end

-- Tick Size 5
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_5 = {}

-- Tick Size 5 ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_5.delimiter = ";"
-- Tick Size 5 is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_5.encoding = ENC_ASCII

-- Display: Tick Size 5
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_5.display = function(value)
  return "Tick Size 5: "..value
end

-- Dissect: Tick Size 5
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_5.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Tick Size 5"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_5.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.tick_size_5, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_5.display(text))
  end
  return index
end

-- Upper Price Limit 5
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_5 = {}

-- Upper Price Limit 5 ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_5.delimiter = ";"
-- Upper Price Limit 5 is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_5.encoding = ENC_ASCII

-- Display: Upper Price Limit 5
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_5.display = function(value)
  return "Upper Price Limit 5: "..value
end

-- Dissect: Upper Price Limit 5
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_5.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Upper Price Limit 5"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_5.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.upper_price_limit_5, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_5.display(text))
  end
  return index
end

-- Tick Size 6
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_6 = {}

-- Tick Size 6 ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_6.delimiter = ";"
-- Tick Size 6 is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_6.encoding = ENC_ASCII

-- Display: Tick Size 6
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_6.display = function(value)
  return "Tick Size 6: "..value
end

-- Dissect: Tick Size 6
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_6.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Tick Size 6"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_6.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.tick_size_6, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_6.display(text))
  end
  return index
end

-- Upper Price Limit 6
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_6 = {}

-- Upper Price Limit 6 ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_6.delimiter = ";"
-- Upper Price Limit 6 is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_6.encoding = ENC_ASCII

-- Display: Upper Price Limit 6
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_6.display = function(value)
  return "Upper Price Limit 6: "..value
end

-- Dissect: Upper Price Limit 6
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_6.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Upper Price Limit 6"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_6.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.upper_price_limit_6, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_6.display(text))
  end
  return index
end

-- Tick Size 7
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_7 = {}

-- Tick Size 7 ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_7.delimiter = ";"
-- Tick Size 7 is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_7.encoding = ENC_ASCII

-- Display: Tick Size 7
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_7.display = function(value)
  return "Tick Size 7: "..value
end

-- Dissect: Tick Size 7
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_7.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Tick Size 7"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_7.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.tick_size_7, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_7.display(text))
  end
  return index
end

-- Upper Price Limit 7
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_7 = {}

-- Upper Price Limit 7 ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_7.delimiter = ";"
-- Upper Price Limit 7 is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_7.encoding = ENC_ASCII

-- Display: Upper Price Limit 7
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_7.display = function(value)
  return "Upper Price Limit 7: "..value
end

-- Dissect: Upper Price Limit 7
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_7.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Upper Price Limit 7"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_7.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.upper_price_limit_7, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_7.display(text))
  end
  return index
end

-- Tick Size 8
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_8 = {}

-- Tick Size 8 ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_8.delimiter = ";"
-- Tick Size 8 is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_8.encoding = ENC_ASCII

-- Display: Tick Size 8
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_8.display = function(value)
  return "Tick Size 8: "..value
end

-- Dissect: Tick Size 8
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_8.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Tick Size 8"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_8.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.tick_size_8, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_8.display(text))
  end
  return index
end

-- Upper Price Limit 8
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_8 = {}

-- Upper Price Limit 8 ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_8.delimiter = ";"
-- Upper Price Limit 8 is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_8.encoding = ENC_ASCII

-- Display: Upper Price Limit 8
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_8.display = function(value)
  return "Upper Price Limit 8: "..value
end

-- Dissect: Upper Price Limit 8
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_8.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Upper Price Limit 8"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_8.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.upper_price_limit_8, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_8.display(text))
  end
  return index
end

-- Tick Size 9
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_9 = {}

-- Tick Size 9 ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_9.delimiter = ";"
-- Tick Size 9 is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_9.encoding = ENC_ASCII

-- Display: Tick Size 9
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_9.display = function(value)
  return "Tick Size 9: "..value
end

-- Dissect: Tick Size 9
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_9.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Tick Size 9"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_9.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.tick_size_9, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_9.display(text))
  end
  return index
end

-- Upper Price Limit 9
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_9 = {}

-- Upper Price Limit 9 ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_9.delimiter = ";"
-- Upper Price Limit 9 is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_9.encoding = ENC_ASCII

-- Display: Upper Price Limit 9
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_9.display = function(value)
  return "Upper Price Limit 9: "..value
end

-- Dissect: Upper Price Limit 9
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_9.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Upper Price Limit 9"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_9.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.upper_price_limit_9, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_9.display(text))
  end
  return index
end

-- Tick Size 10
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_10 = {}

-- Tick Size 10 ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_10.delimiter = ";"
-- Tick Size 10 is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_10.encoding = ENC_ASCII

-- Display: Tick Size 10
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_10.display = function(value)
  return "Tick Size 10: "..value
end

-- Dissect: Tick Size 10
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_10.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Tick Size 10"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_10.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.tick_size_10, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_10.display(text))
  end
  return index
end

-- Upper Price Limit 10
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_10 = {}

-- Upper Price Limit 10 ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_10.delimiter = ";"
-- Upper Price Limit 10 is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_10.encoding = ENC_ASCII

-- Display: Upper Price Limit 10
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_10.display = function(value)
  return "Upper Price Limit 10: "..value
end

-- Dissect: Upper Price Limit 10
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_10.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Upper Price Limit 10"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_10.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.upper_price_limit_10, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_10.display(text))
  end
  return index
end

-- Tick Size 11
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_11 = {}

-- Tick Size 11 ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_11.delimiter = ";"
-- Tick Size 11 is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_11.encoding = ENC_ASCII

-- Display: Tick Size 11
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_11.display = function(value)
  return "Tick Size 11: "..value
end

-- Dissect: Tick Size 11
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_11.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Tick Size 11"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_11.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.tick_size_11, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_11.display(text))
  end
  return index
end

-- Upper Price Limit 11
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_11 = {}

-- Upper Price Limit 11 ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_11.delimiter = ";"
-- Upper Price Limit 11 is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_11.encoding = ENC_ASCII

-- Display: Upper Price Limit 11
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_11.display = function(value)
  return "Upper Price Limit 11: "..value
end

-- Dissect: Upper Price Limit 11
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_11.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Upper Price Limit 11"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_11.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.upper_price_limit_11, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_11.display(text))
  end
  return index
end

-- Tick Size 12
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_12 = {}

-- Tick Size 12 ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_12.delimiter = ";"
-- Tick Size 12 is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_12.encoding = ENC_ASCII

-- Display: Tick Size 12
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_12.display = function(value)
  return "Tick Size 12: "..value
end

-- Dissect: Tick Size 12
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_12.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Tick Size 12"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_12.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.tick_size_12, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_12.display(text))
  end
  return index
end

-- Upper Price Limit 12
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_12 = {}

-- Upper Price Limit 12 ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_12.delimiter = ";"
-- Upper Price Limit 12 is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_12.encoding = ENC_ASCII

-- Display: Upper Price Limit 12
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_12.display = function(value)
  return "Upper Price Limit 12: "..value
end

-- Dissect: Upper Price Limit 12
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_12.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Upper Price Limit 12"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_12.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.upper_price_limit_12, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_12.display(text))
  end
  return index
end

-- Tick Size 13
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_13 = {}

-- Tick Size 13 ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_13.delimiter = ";"
-- Tick Size 13 is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_13.encoding = ENC_ASCII

-- Display: Tick Size 13
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_13.display = function(value)
  return "Tick Size 13: "..value
end

-- Dissect: Tick Size 13
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_13.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Tick Size 13"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_13.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.tick_size_13, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_13.display(text))
  end
  return index
end

-- Upper Price Limit 13
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_13 = {}

-- Upper Price Limit 13 ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_13.delimiter = ";"
-- Upper Price Limit 13 is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_13.encoding = ENC_ASCII

-- Display: Upper Price Limit 13
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_13.display = function(value)
  return "Upper Price Limit 13: "..value
end

-- Dissect: Upper Price Limit 13
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_13.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Upper Price Limit 13"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_13.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.upper_price_limit_13, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_13.display(text))
  end
  return index
end

-- Tick Size 14
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_14 = {}

-- Tick Size 14 ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_14.delimiter = ";"
-- Tick Size 14 is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_14.encoding = ENC_ASCII

-- Display: Tick Size 14
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_14.display = function(value)
  return "Tick Size 14: "..value
end

-- Dissect: Tick Size 14
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_14.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Tick Size 14"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_14.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.tick_size_14, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_14.display(text))
  end
  return index
end

-- Upper Price Limit 14
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_14 = {}

-- Upper Price Limit 14 ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_14.delimiter = ";"
-- Upper Price Limit 14 is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_14.encoding = ENC_ASCII

-- Display: Upper Price Limit 14
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_14.display = function(value)
  return "Upper Price Limit 14: "..value
end

-- Dissect: Upper Price Limit 14
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_14.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Upper Price Limit 14"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_14.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.upper_price_limit_14, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_14.display(text))
  end
  return index
end

-- Tick Size 15
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_15 = {}

-- Tick Size 15 ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_15.delimiter = ";"
-- Tick Size 15 is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_15.encoding = ENC_ASCII

-- Display: Tick Size 15
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_15.display = function(value)
  return "Tick Size 15: "..value
end

-- Dissect: Tick Size 15
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_15.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Tick Size 15"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_15.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.tick_size_15, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_15.display(text))
  end
  return index
end

-- Upper Price Limit 15
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_15 = {}

-- Upper Price Limit 15 ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_15.delimiter = ";"
-- Upper Price Limit 15 is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_15.encoding = ENC_ASCII

-- Display: Upper Price Limit 15
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_15.display = function(value)
  return "Upper Price Limit 15: "..value
end

-- Dissect: Upper Price Limit 15
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_15.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Upper Price Limit 15"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_15.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.upper_price_limit_15, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_15.display(text))
  end
  return index
end

-- Tick Size 16
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_16 = {}

-- Tick Size 16 ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_16.delimiter = ";"
-- Tick Size 16 is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_16.encoding = ENC_ASCII

-- Display: Tick Size 16
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_16.display = function(value)
  return "Tick Size 16: "..value
end

-- Dissect: Tick Size 16
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_16.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Tick Size 16"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_16.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.tick_size_16, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_16.display(text))
  end
  return index
end

-- Upper Price Limit 16
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_16 = {}

-- Upper Price Limit 16 ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_16.delimiter = ";"
-- Upper Price Limit 16 is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_16.encoding = ENC_ASCII

-- Display: Upper Price Limit 16
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_16.display = function(value)
  return "Upper Price Limit 16: "..value
end

-- Dissect: Upper Price Limit 16
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_16.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Upper Price Limit 16"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_16.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.upper_price_limit_16, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_16.display(text))
  end
  return index
end

-- Tick Size 17
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_17 = {}

-- Tick Size 17 ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_17.delimiter = ";"
-- Tick Size 17 is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_17.encoding = ENC_ASCII

-- Display: Tick Size 17
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_17.display = function(value)
  return "Tick Size 17: "..value
end

-- Dissect: Tick Size 17
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_17.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Tick Size 17"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_17.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.tick_size_17, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_17.display(text))
  end
  return index
end

-- Upper Price Limit 17
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_17 = {}

-- Upper Price Limit 17 ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_17.delimiter = ";"
-- Upper Price Limit 17 is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_17.encoding = ENC_ASCII

-- Display: Upper Price Limit 17
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_17.display = function(value)
  return "Upper Price Limit 17: "..value
end

-- Dissect: Upper Price Limit 17
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_17.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Upper Price Limit 17"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_17.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.upper_price_limit_17, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_17.display(text))
  end
  return index
end

-- Tick Size 18
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_18 = {}

-- Tick Size 18 ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_18.delimiter = ";"
-- Tick Size 18 is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_18.encoding = ENC_ASCII

-- Display: Tick Size 18
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_18.display = function(value)
  return "Tick Size 18: "..value
end

-- Dissect: Tick Size 18
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_18.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Tick Size 18"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_18.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.tick_size_18, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_18.display(text))
  end
  return index
end

-- Upper Price Limit 18
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_18 = {}

-- Upper Price Limit 18 ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_18.delimiter = ";"
-- Upper Price Limit 18 is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_18.encoding = ENC_ASCII

-- Display: Upper Price Limit 18
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_18.display = function(value)
  return "Upper Price Limit 18: "..value
end

-- Dissect: Upper Price Limit 18
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_18.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Upper Price Limit 18"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_18.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.upper_price_limit_18, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_18.display(text))
  end
  return index
end

-- Tick Size 19
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_19 = {}

-- Tick Size 19 ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_19.delimiter = ";"
-- Tick Size 19 is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_19.encoding = ENC_ASCII

-- Display: Tick Size 19
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_19.display = function(value)
  return "Tick Size 19: "..value
end

-- Dissect: Tick Size 19
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_19.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Tick Size 19"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_19.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.tick_size_19, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_19.display(text))
  end
  return index
end

-- Upper Price Limit 19
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_19 = {}

-- Upper Price Limit 19 ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_19.delimiter = ";"
-- Upper Price Limit 19 is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_19.encoding = ENC_ASCII

-- Display: Upper Price Limit 19
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_19.display = function(value)
  return "Upper Price Limit 19: "..value
end

-- Dissect: Upper Price Limit 19
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_19.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Upper Price Limit 19"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_19.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.upper_price_limit_19, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_19.display(text))
  end
  return index
end

-- Tick Size 20
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_20 = {}

-- Tick Size 20 ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_20.delimiter = ";"
-- Tick Size 20 is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_20.encoding = ENC_ASCII

-- Display: Tick Size 20
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_20.display = function(value)
  return "Tick Size 20: "..value
end

-- Dissect: Tick Size 20
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_20.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Tick Size 20"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_20.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.tick_size_20, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_20.display(text))
  end
  return index
end

-- Upper Price Limit 20
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_20 = {}

-- Upper Price Limit 20 ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_20.delimiter = ";"
-- Upper Price Limit 20 is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_20.encoding = ENC_ASCII

-- Display: Upper Price Limit 20
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_20.display = function(value)
  return "Upper Price Limit 20: "..value
end

-- Dissect: Upper Price Limit 20
bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_20.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Upper Price Limit 20"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_20.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.upper_price_limit_20, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_20.display(text))
  end
  return index
end

-- Number of Decimal Digits
bcpp_xetraprague_tradableinstruments_csv_v15_0.number_of_decimal_digits = {}

-- Number of Decimal Digits ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.number_of_decimal_digits.delimiter = ";"
-- Number of Decimal Digits is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.number_of_decimal_digits.encoding = ENC_ASCII

-- Display: Number of Decimal Digits
bcpp_xetraprague_tradableinstruments_csv_v15_0.number_of_decimal_digits.display = function(value)
  return "Number of Decimal Digits: "..value
end

-- Dissect: Number of Decimal Digits
bcpp_xetraprague_tradableinstruments_csv_v15_0.number_of_decimal_digits.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Number of Decimal Digits"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.number_of_decimal_digits.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.number_of_decimal_digits, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.number_of_decimal_digits.display(text))
  end
  return index
end

-- Unit of Quotation
bcpp_xetraprague_tradableinstruments_csv_v15_0.unit_of_quotation = {}

-- Unit of Quotation ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.unit_of_quotation.delimiter = ";"
-- Unit of Quotation is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.unit_of_quotation.encoding = ENC_ASCII

-- Display: Unit of Quotation
bcpp_xetraprague_tradableinstruments_csv_v15_0.unit_of_quotation.display = function(value)
  return "Unit of Quotation: "..value
end

-- Dissect: Unit of Quotation
bcpp_xetraprague_tradableinstruments_csv_v15_0.unit_of_quotation.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Unit of Quotation"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.unit_of_quotation.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.unit_of_quotation, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.unit_of_quotation.display(text))
  end
  return index
end

-- Market Segment
bcpp_xetraprague_tradableinstruments_csv_v15_0.market_segment = {}

-- Market Segment ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.market_segment.delimiter = ";"
-- Market Segment is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.market_segment.encoding = ENC_ASCII

-- Display: Market Segment
bcpp_xetraprague_tradableinstruments_csv_v15_0.market_segment.display = function(value)
  return "Market Segment: "..value
end

-- Dissect: Market Segment
bcpp_xetraprague_tradableinstruments_csv_v15_0.market_segment.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Market Segment"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.market_segment.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.market_segment, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.market_segment.display(text))
  end
  return index
end

-- Market Segment Supplement
bcpp_xetraprague_tradableinstruments_csv_v15_0.market_segment_supplement = {}

-- Market Segment Supplement ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.market_segment_supplement.delimiter = ";"
-- Market Segment Supplement is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.market_segment_supplement.encoding = ENC_ASCII

-- Display: Market Segment Supplement
bcpp_xetraprague_tradableinstruments_csv_v15_0.market_segment_supplement.display = function(value)
  return "Market Segment Supplement: "..value
end

-- Dissect: Market Segment Supplement
bcpp_xetraprague_tradableinstruments_csv_v15_0.market_segment_supplement.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Market Segment Supplement"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.market_segment_supplement.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.market_segment_supplement, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.market_segment_supplement.display(text))
  end
  return index
end

-- Clearing Location
bcpp_xetraprague_tradableinstruments_csv_v15_0.clearing_location = {}

-- Clearing Location ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.clearing_location.delimiter = ";"
-- Clearing Location is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.clearing_location.encoding = ENC_ASCII

-- Display: Clearing Location
bcpp_xetraprague_tradableinstruments_csv_v15_0.clearing_location.display = function(value)
  return "Clearing Location: "..value
end

-- Dissect: Clearing Location
bcpp_xetraprague_tradableinstruments_csv_v15_0.clearing_location.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Clearing Location"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.clearing_location.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.clearing_location, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.clearing_location.display(text))
  end
  return index
end

-- Primary Market MIC Code
bcpp_xetraprague_tradableinstruments_csv_v15_0.primary_market_mic_code = {}

-- Primary Market MIC Code ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.primary_market_mic_code.delimiter = ";"
-- Primary Market MIC Code is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.primary_market_mic_code.encoding = ENC_ASCII

-- Display: Primary Market MIC Code
bcpp_xetraprague_tradableinstruments_csv_v15_0.primary_market_mic_code.display = function(value)
  return "Primary Market MIC Code: "..value
end

-- Dissect: Primary Market MIC Code
bcpp_xetraprague_tradableinstruments_csv_v15_0.primary_market_mic_code.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Primary Market MIC Code"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.primary_market_mic_code.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.primary_market_mic_code, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.primary_market_mic_code.display(text))
  end
  return index
end

-- Reporting Market
bcpp_xetraprague_tradableinstruments_csv_v15_0.reporting_market = {}

-- Reporting Market ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.reporting_market.delimiter = ";"
-- Reporting Market is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.reporting_market.encoding = ENC_ASCII

-- Display: Reporting Market
bcpp_xetraprague_tradableinstruments_csv_v15_0.reporting_market.display = function(value)
  return "Reporting Market: "..value
end

-- Dissect: Reporting Market
bcpp_xetraprague_tradableinstruments_csv_v15_0.reporting_market.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Reporting Market"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.reporting_market.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.reporting_market, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.reporting_market.display(text))
  end
  return index
end

-- Settlement Period
bcpp_xetraprague_tradableinstruments_csv_v15_0.settlement_period = {}

-- Settlement Period ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.settlement_period.delimiter = ";"
-- Settlement Period is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.settlement_period.encoding = ENC_ASCII

-- Display: Settlement Period
bcpp_xetraprague_tradableinstruments_csv_v15_0.settlement_period.display = function(value)
  return "Settlement Period: "..value
end

-- Dissect: Settlement Period
bcpp_xetraprague_tradableinstruments_csv_v15_0.settlement_period.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Settlement Period"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.settlement_period.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.settlement_period, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.settlement_period.display(text))
  end
  return index
end

-- Settlement Currency
bcpp_xetraprague_tradableinstruments_csv_v15_0.settlement_currency = {}

-- Settlement Currency ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.settlement_currency.delimiter = ";"
-- Settlement Currency is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.settlement_currency.encoding = ENC_ASCII

-- Display: Settlement Currency
bcpp_xetraprague_tradableinstruments_csv_v15_0.settlement_currency.display = function(value)
  return "Settlement Currency: "..value
end

-- Dissect: Settlement Currency
bcpp_xetraprague_tradableinstruments_csv_v15_0.settlement_currency.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Settlement Currency"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.settlement_currency.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.settlement_currency, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.settlement_currency.display(text))
  end
  return index
end

-- Closed Book Indicator
bcpp_xetraprague_tradableinstruments_csv_v15_0.closed_book_indicator = {}

-- Closed Book Indicator ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.closed_book_indicator.delimiter = ";"
-- Closed Book Indicator is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.closed_book_indicator.encoding = ENC_ASCII

-- Display: Closed Book Indicator
bcpp_xetraprague_tradableinstruments_csv_v15_0.closed_book_indicator.display = function(value)
  return "Closed Book Indicator: "..value
end

-- Dissect: Closed Book Indicator
bcpp_xetraprague_tradableinstruments_csv_v15_0.closed_book_indicator.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Closed Book Indicator"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.closed_book_indicator.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.closed_book_indicator, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.closed_book_indicator.display(text))
  end
  return index
end

-- Market Imbalance Indicator
bcpp_xetraprague_tradableinstruments_csv_v15_0.market_imbalance_indicator = {}

-- Market Imbalance Indicator ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.market_imbalance_indicator.delimiter = ";"
-- Market Imbalance Indicator is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.market_imbalance_indicator.encoding = ENC_ASCII

-- Display: Market Imbalance Indicator
bcpp_xetraprague_tradableinstruments_csv_v15_0.market_imbalance_indicator.display = function(value)
  return "Market Imbalance Indicator: "..value
end

-- Dissect: Market Imbalance Indicator
bcpp_xetraprague_tradableinstruments_csv_v15_0.market_imbalance_indicator.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Market Imbalance Indicator"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.market_imbalance_indicator.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.market_imbalance_indicator, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.market_imbalance_indicator.display(text))
  end
  return index
end

-- CUM/ EX Indicator
bcpp_xetraprague_tradableinstruments_csv_v15_0.cum_ex_indicator = {}

-- CUM/ EX Indicator ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.cum_ex_indicator.delimiter = ";"
-- CUM/ EX Indicator is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.cum_ex_indicator.encoding = ENC_ASCII

-- Display: CUM/ EX Indicator
bcpp_xetraprague_tradableinstruments_csv_v15_0.cum_ex_indicator.labels = {
  ["C"] = "CUM/ EX Indicator: Cum (C)",
  ["E"] = "CUM/ EX Indicator: Ex (E)",
}

bcpp_xetraprague_tradableinstruments_csv_v15_0.cum_ex_indicator.display = function(value)
  return bcpp_xetraprague_tradableinstruments_csv_v15_0.cum_ex_indicator.labels[value] or "CUM/ EX Indicator: Unknown("..value..")"
end

-- Dissect: CUM/ EX Indicator
bcpp_xetraprague_tradableinstruments_csv_v15_0.cum_ex_indicator.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before CUM/ EX Indicator"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.cum_ex_indicator.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.cum_ex_indicator, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.cum_ex_indicator.display(text))
  end
  return index
end

-- Minimum Iceberg Total Volume
bcpp_xetraprague_tradableinstruments_csv_v15_0.minimum_iceberg_total_volume = {}

-- Minimum Iceberg Total Volume ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.minimum_iceberg_total_volume.delimiter = ";"
-- Minimum Iceberg Total Volume is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.minimum_iceberg_total_volume.encoding = ENC_ASCII

-- Display: Minimum Iceberg Total Volume
bcpp_xetraprague_tradableinstruments_csv_v15_0.minimum_iceberg_total_volume.display = function(value)
  return "Minimum Iceberg Total Volume: "..value
end

-- Dissect: Minimum Iceberg Total Volume
bcpp_xetraprague_tradableinstruments_csv_v15_0.minimum_iceberg_total_volume.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Minimum Iceberg Total Volume"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.minimum_iceberg_total_volume.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.minimum_iceberg_total_volume, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.minimum_iceberg_total_volume.display(text))
  end
  return index
end

-- Minimum Iceberg Display Volume
bcpp_xetraprague_tradableinstruments_csv_v15_0.minimum_iceberg_display_volume = {}

-- Minimum Iceberg Display Volume ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.minimum_iceberg_display_volume.delimiter = ";"
-- Minimum Iceberg Display Volume is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.minimum_iceberg_display_volume.encoding = ENC_ASCII

-- Display: Minimum Iceberg Display Volume
bcpp_xetraprague_tradableinstruments_csv_v15_0.minimum_iceberg_display_volume.display = function(value)
  return "Minimum Iceberg Display Volume: "..value
end

-- Dissect: Minimum Iceberg Display Volume
bcpp_xetraprague_tradableinstruments_csv_v15_0.minimum_iceberg_display_volume.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Minimum Iceberg Display Volume"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.minimum_iceberg_display_volume.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.minimum_iceberg_display_volume, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.minimum_iceberg_display_volume.display(text))
  end
  return index
end

-- EMDI Incremental A - Unnetted
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_incremental_a_unnetted = {}

-- EMDI Incremental A - Unnetted ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_incremental_a_unnetted.delimiter = ";"
-- EMDI Incremental A - Unnetted is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_incremental_a_unnetted.encoding = ENC_ASCII

-- Display: EMDI Incremental A - Unnetted
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_incremental_a_unnetted.display = function(value)
  return "EMDI Incremental A - Unnetted: "..value
end

-- Dissect: EMDI Incremental A - Unnetted
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_incremental_a_unnetted.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before EMDI Incremental A - Unnetted"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_incremental_a_unnetted.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.emdi_incremental_a_unnetted, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_incremental_a_unnetted.display(text))
  end
  return index
end

-- EMDI Incremental A – Unnetted Port
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_incremental_a_unnetted_port = {}

-- EMDI Incremental A – Unnetted Port ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_incremental_a_unnetted_port.delimiter = ";"
-- EMDI Incremental A – Unnetted Port is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_incremental_a_unnetted_port.encoding = ENC_ASCII

-- Display: EMDI Incremental A – Unnetted Port
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_incremental_a_unnetted_port.display = function(value)
  return "EMDI Incremental A – Unnetted Port: "..value
end

-- Dissect: EMDI Incremental A – Unnetted Port
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_incremental_a_unnetted_port.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before EMDI Incremental A – Unnetted Port"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_incremental_a_unnetted_port.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.emdi_incremental_a_unnetted_port, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_incremental_a_unnetted_port.display(text))
  end
  return index
end

-- EMDI Incremental B – Unnetted
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_incremental_b_unnetted = {}

-- EMDI Incremental B – Unnetted ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_incremental_b_unnetted.delimiter = ";"
-- EMDI Incremental B – Unnetted is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_incremental_b_unnetted.encoding = ENC_ASCII

-- Display: EMDI Incremental B – Unnetted
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_incremental_b_unnetted.display = function(value)
  return "EMDI Incremental B – Unnetted: "..value
end

-- Dissect: EMDI Incremental B – Unnetted
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_incremental_b_unnetted.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before EMDI Incremental B – Unnetted"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_incremental_b_unnetted.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.emdi_incremental_b_unnetted, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_incremental_b_unnetted.display(text))
  end
  return index
end

-- EMDI Incremental B – Unnetted Port
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_incremental_b_unnetted_port = {}

-- EMDI Incremental B – Unnetted Port ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_incremental_b_unnetted_port.delimiter = ";"
-- EMDI Incremental B – Unnetted Port is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_incremental_b_unnetted_port.encoding = ENC_ASCII

-- Display: EMDI Incremental B – Unnetted Port
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_incremental_b_unnetted_port.display = function(value)
  return "EMDI Incremental B – Unnetted Port: "..value
end

-- Dissect: EMDI Incremental B – Unnetted Port
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_incremental_b_unnetted_port.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before EMDI Incremental B – Unnetted Port"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_incremental_b_unnetted_port.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.emdi_incremental_b_unnetted_port, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_incremental_b_unnetted_port.display(text))
  end
  return index
end

-- EMDI Snapshot A – Unnetted
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_snapshot_a_unnetted = {}

-- EMDI Snapshot A – Unnetted ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_snapshot_a_unnetted.delimiter = ";"
-- EMDI Snapshot A – Unnetted is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_snapshot_a_unnetted.encoding = ENC_ASCII

-- Display: EMDI Snapshot A – Unnetted
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_snapshot_a_unnetted.display = function(value)
  return "EMDI Snapshot A – Unnetted: "..value
end

-- Dissect: EMDI Snapshot A – Unnetted
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_snapshot_a_unnetted.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before EMDI Snapshot A – Unnetted"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_snapshot_a_unnetted.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.emdi_snapshot_a_unnetted, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_snapshot_a_unnetted.display(text))
  end
  return index
end

-- EMDI Snapshot A – Unnetted Port
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_snapshot_a_unnetted_port = {}

-- EMDI Snapshot A – Unnetted Port ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_snapshot_a_unnetted_port.delimiter = ";"
-- EMDI Snapshot A – Unnetted Port is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_snapshot_a_unnetted_port.encoding = ENC_ASCII

-- Display: EMDI Snapshot A – Unnetted Port
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_snapshot_a_unnetted_port.display = function(value)
  return "EMDI Snapshot A – Unnetted Port: "..value
end

-- Dissect: EMDI Snapshot A – Unnetted Port
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_snapshot_a_unnetted_port.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before EMDI Snapshot A – Unnetted Port"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_snapshot_a_unnetted_port.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.emdi_snapshot_a_unnetted_port, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_snapshot_a_unnetted_port.display(text))
  end
  return index
end

-- EMDI Snapshot B – Unnetted
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_snapshot_b_unnetted = {}

-- EMDI Snapshot B – Unnetted ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_snapshot_b_unnetted.delimiter = ";"
-- EMDI Snapshot B – Unnetted is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_snapshot_b_unnetted.encoding = ENC_ASCII

-- Display: EMDI Snapshot B – Unnetted
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_snapshot_b_unnetted.display = function(value)
  return "EMDI Snapshot B – Unnetted: "..value
end

-- Dissect: EMDI Snapshot B – Unnetted
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_snapshot_b_unnetted.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before EMDI Snapshot B – Unnetted"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_snapshot_b_unnetted.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.emdi_snapshot_b_unnetted, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_snapshot_b_unnetted.display(text))
  end
  return index
end

-- EMDI Snapshot B – Unnetted Port
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_snapshot_b_unnetted_port = {}

-- EMDI Snapshot B – Unnetted Port ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_snapshot_b_unnetted_port.delimiter = ";"
-- EMDI Snapshot B – Unnetted Port is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_snapshot_b_unnetted_port.encoding = ENC_ASCII

-- Display: EMDI Snapshot B – Unnetted Port
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_snapshot_b_unnetted_port.display = function(value)
  return "EMDI Snapshot B – Unnetted Port: "..value
end

-- Dissect: EMDI Snapshot B – Unnetted Port
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_snapshot_b_unnetted_port.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before EMDI Snapshot B – Unnetted Port"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_snapshot_b_unnetted_port.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.emdi_snapshot_b_unnetted_port, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_snapshot_b_unnetted_port.display(text))
  end
  return index
end

-- EMDI Market Depth – Unnetted
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_market_depth_unnetted = {}

-- EMDI Market Depth – Unnetted ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_market_depth_unnetted.delimiter = ";"
-- EMDI Market Depth – Unnetted is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_market_depth_unnetted.encoding = ENC_ASCII

-- Display: EMDI Market Depth – Unnetted
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_market_depth_unnetted.display = function(value)
  return "EMDI Market Depth – Unnetted: "..value
end

-- Dissect: EMDI Market Depth – Unnetted
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_market_depth_unnetted.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before EMDI Market Depth – Unnetted"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_market_depth_unnetted.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.emdi_market_depth_unnetted, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_market_depth_unnetted.display(text))
  end
  return index
end

-- EMDI Snapshot Recovery Time Interval - Unnetted
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_snapshot_recovery_time_interval_unnetted = {}

-- EMDI Snapshot Recovery Time Interval - Unnetted ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_snapshot_recovery_time_interval_unnetted.delimiter = ";"
-- EMDI Snapshot Recovery Time Interval - Unnetted is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_snapshot_recovery_time_interval_unnetted.encoding = ENC_ASCII

-- Display: EMDI Snapshot Recovery Time Interval - Unnetted
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_snapshot_recovery_time_interval_unnetted.display = function(value)
  return "EMDI Snapshot Recovery Time Interval - Unnetted: "..value
end

-- Dissect: EMDI Snapshot Recovery Time Interval - Unnetted
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_snapshot_recovery_time_interval_unnetted.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before EMDI Snapshot Recovery Time Interval - Unnetted"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_snapshot_recovery_time_interval_unnetted.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.emdi_snapshot_recovery_time_interval_unnetted, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_snapshot_recovery_time_interval_unnetted.display(text))
  end
  return index
end

-- EMDI Address A - Netted
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_address_a_netted = {}

-- EMDI Address A - Netted ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_address_a_netted.delimiter = ";"
-- EMDI Address A - Netted is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_address_a_netted.encoding = ENC_ASCII

-- Display: EMDI Address A - Netted
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_address_a_netted.display = function(value)
  return "EMDI Address A - Netted: "..value
end

-- Dissect: EMDI Address A - Netted
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_address_a_netted.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before EMDI Address A - Netted"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_address_a_netted.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.emdi_address_a_netted, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_address_a_netted.display(text))
  end
  return index
end

-- EMDI Port A – Netted
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_port_a_netted = {}

-- EMDI Port A – Netted ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_port_a_netted.delimiter = ";"
-- EMDI Port A – Netted is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_port_a_netted.encoding = ENC_ASCII

-- Display: EMDI Port A – Netted
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_port_a_netted.display = function(value)
  return "EMDI Port A – Netted: "..value
end

-- Dissect: EMDI Port A – Netted
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_port_a_netted.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before EMDI Port A – Netted"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_port_a_netted.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.emdi_port_a_netted, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_port_a_netted.display(text))
  end
  return index
end

-- EMDI Address B - Netted
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_address_b_netted = {}

-- EMDI Address B - Netted ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_address_b_netted.delimiter = ";"
-- EMDI Address B - Netted is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_address_b_netted.encoding = ENC_ASCII

-- Display: EMDI Address B - Netted
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_address_b_netted.display = function(value)
  return "EMDI Address B - Netted: "..value
end

-- Dissect: EMDI Address B - Netted
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_address_b_netted.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before EMDI Address B - Netted"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_address_b_netted.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.emdi_address_b_netted, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_address_b_netted.display(text))
  end
  return index
end

-- EMDI Port B – Netted
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_port_b_netted = {}

-- EMDI Port B – Netted ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_port_b_netted.delimiter = ";"
-- EMDI Port B – Netted is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_port_b_netted.encoding = ENC_ASCII

-- Display: EMDI Port B – Netted
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_port_b_netted.display = function(value)
  return "EMDI Port B – Netted: "..value
end

-- Dissect: EMDI Port B – Netted
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_port_b_netted.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before EMDI Port B – Netted"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_port_b_netted.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.emdi_port_b_netted, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_port_b_netted.display(text))
  end
  return index
end

-- EMDI Market Depth – Netted
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_market_depth_netted = {}

-- EMDI Market Depth – Netted ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_market_depth_netted.delimiter = ";"
-- EMDI Market Depth – Netted is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_market_depth_netted.encoding = ENC_ASCII

-- Display: EMDI Market Depth – Netted
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_market_depth_netted.display = function(value)
  return "EMDI Market Depth – Netted: "..value
end

-- Dissect: EMDI Market Depth – Netted
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_market_depth_netted.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before EMDI Market Depth – Netted"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_market_depth_netted.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.emdi_market_depth_netted, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_market_depth_netted.display(text))
  end
  return index
end

-- EMDI Market Depth Time Interval - Netted
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_market_depth_time_interval_netted = {}

-- EMDI Market Depth Time Interval - Netted ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_market_depth_time_interval_netted.delimiter = ";"
-- EMDI Market Depth Time Interval - Netted is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_market_depth_time_interval_netted.encoding = ENC_ASCII

-- Display: EMDI Market Depth Time Interval - Netted
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_market_depth_time_interval_netted.display = function(value)
  return "EMDI Market Depth Time Interval - Netted: "..value
end

-- Dissect: EMDI Market Depth Time Interval - Netted
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_market_depth_time_interval_netted.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before EMDI Market Depth Time Interval - Netted"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_market_depth_time_interval_netted.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.emdi_market_depth_time_interval_netted, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_market_depth_time_interval_netted.display(text))
  end
  return index
end

-- EMDI Recovery Time Interval - Netted
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_recovery_time_interval_netted = {}

-- EMDI Recovery Time Interval - Netted ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_recovery_time_interval_netted.delimiter = ";"
-- EMDI Recovery Time Interval - Netted is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_recovery_time_interval_netted.encoding = ENC_ASCII

-- Display: EMDI Recovery Time Interval - Netted
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_recovery_time_interval_netted.display = function(value)
  return "EMDI Recovery Time Interval - Netted: "..value
end

-- Dissect: EMDI Recovery Time Interval - Netted
bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_recovery_time_interval_netted.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before EMDI Recovery Time Interval - Netted"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_recovery_time_interval_netted.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.emdi_recovery_time_interval_netted, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_recovery_time_interval_netted.display(text))
  end
  return index
end

-- EOBI Incremental A
bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_incremental_a = {}

-- EOBI Incremental A ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_incremental_a.delimiter = ";"
-- EOBI Incremental A is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_incremental_a.encoding = ENC_ASCII

-- Display: EOBI Incremental A
bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_incremental_a.display = function(value)
  return "EOBI Incremental A: "..value
end

-- Dissect: EOBI Incremental A
bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_incremental_a.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before EOBI Incremental A"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_incremental_a.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.eobi_incremental_a, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_incremental_a.display(text))
  end
  return index
end

-- EOBI Incremental Port A
bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_incremental_port_a = {}

-- EOBI Incremental Port A ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_incremental_port_a.delimiter = ";"
-- EOBI Incremental Port A is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_incremental_port_a.encoding = ENC_ASCII

-- Display: EOBI Incremental Port A
bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_incremental_port_a.display = function(value)
  return "EOBI Incremental Port A: "..value
end

-- Dissect: EOBI Incremental Port A
bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_incremental_port_a.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before EOBI Incremental Port A"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_incremental_port_a.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.eobi_incremental_port_a, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_incremental_port_a.display(text))
  end
  return index
end

-- EOBI Incremental B
bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_incremental_b = {}

-- EOBI Incremental B ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_incremental_b.delimiter = ";"
-- EOBI Incremental B is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_incremental_b.encoding = ENC_ASCII

-- Display: EOBI Incremental B
bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_incremental_b.display = function(value)
  return "EOBI Incremental B: "..value
end

-- Dissect: EOBI Incremental B
bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_incremental_b.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before EOBI Incremental B"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_incremental_b.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.eobi_incremental_b, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_incremental_b.display(text))
  end
  return index
end

-- EOBI Incremental Port B
bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_incremental_port_b = {}

-- EOBI Incremental Port B ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_incremental_port_b.delimiter = ";"
-- EOBI Incremental Port B is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_incremental_port_b.encoding = ENC_ASCII

-- Display: EOBI Incremental Port B
bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_incremental_port_b.display = function(value)
  return "EOBI Incremental Port B: "..value
end

-- Dissect: EOBI Incremental Port B
bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_incremental_port_b.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before EOBI Incremental Port B"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_incremental_port_b.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.eobi_incremental_port_b, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_incremental_port_b.display(text))
  end
  return index
end

-- EOBI Snapshot A
bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_snapshot_a = {}

-- EOBI Snapshot A ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_snapshot_a.delimiter = ";"
-- EOBI Snapshot A is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_snapshot_a.encoding = ENC_ASCII

-- Display: EOBI Snapshot A
bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_snapshot_a.display = function(value)
  return "EOBI Snapshot A: "..value
end

-- Dissect: EOBI Snapshot A
bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_snapshot_a.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before EOBI Snapshot A"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_snapshot_a.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.eobi_snapshot_a, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_snapshot_a.display(text))
  end
  return index
end

-- EOBI Snapshot Port A
bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_snapshot_port_a = {}

-- EOBI Snapshot Port A ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_snapshot_port_a.delimiter = ";"
-- EOBI Snapshot Port A is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_snapshot_port_a.encoding = ENC_ASCII

-- Display: EOBI Snapshot Port A
bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_snapshot_port_a.display = function(value)
  return "EOBI Snapshot Port A: "..value
end

-- Dissect: EOBI Snapshot Port A
bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_snapshot_port_a.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before EOBI Snapshot Port A"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_snapshot_port_a.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.eobi_snapshot_port_a, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_snapshot_port_a.display(text))
  end
  return index
end

-- EOBI Snapshot B
bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_snapshot_b = {}

-- EOBI Snapshot B ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_snapshot_b.delimiter = ";"
-- EOBI Snapshot B is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_snapshot_b.encoding = ENC_ASCII

-- Display: EOBI Snapshot B
bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_snapshot_b.display = function(value)
  return "EOBI Snapshot B: "..value
end

-- Dissect: EOBI Snapshot B
bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_snapshot_b.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before EOBI Snapshot B"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_snapshot_b.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.eobi_snapshot_b, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_snapshot_b.display(text))
  end
  return index
end

-- EOBI Snapshot Port B
bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_snapshot_port_b = {}

-- EOBI Snapshot Port B ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_snapshot_port_b.delimiter = ";"
-- EOBI Snapshot Port B is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_snapshot_port_b.encoding = ENC_ASCII

-- Display: EOBI Snapshot Port B
bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_snapshot_port_b.display = function(value)
  return "EOBI Snapshot Port B: "..value
end

-- Dissect: EOBI Snapshot Port B
bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_snapshot_port_b.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before EOBI Snapshot Port B"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_snapshot_port_b.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.eobi_snapshot_port_b, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_snapshot_port_b.display(text))
  end
  return index
end

-- Market Maker Member ID
bcpp_xetraprague_tradableinstruments_csv_v15_0.market_maker_member_id = {}

-- Market Maker Member ID ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.market_maker_member_id.delimiter = ";"
-- Market Maker Member ID is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.market_maker_member_id.encoding = ENC_ASCII

-- Display: Market Maker Member ID
bcpp_xetraprague_tradableinstruments_csv_v15_0.market_maker_member_id.display = function(value)
  return "Market Maker Member ID: "..value
end

-- Dissect: Market Maker Member ID
bcpp_xetraprague_tradableinstruments_csv_v15_0.market_maker_member_id.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Market Maker Member ID"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.market_maker_member_id.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.market_maker_member_id, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.market_maker_member_id.display(text))
  end
  return index
end

-- Market Maker
bcpp_xetraprague_tradableinstruments_csv_v15_0.market_maker = {}

-- Market Maker ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.market_maker.delimiter = ";"
-- Market Maker is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.market_maker.encoding = ENC_ASCII

-- Display: Market Maker
bcpp_xetraprague_tradableinstruments_csv_v15_0.market_maker.display = function(value)
  return "Market Maker: "..value
end

-- Dissect: Market Maker
bcpp_xetraprague_tradableinstruments_csv_v15_0.market_maker.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Market Maker"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.market_maker.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.market_maker, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.market_maker.display(text))
  end
  return index
end

-- Regulatory Liquid Instrument
bcpp_xetraprague_tradableinstruments_csv_v15_0.regulatory_liquid_instrument = {}

-- Regulatory Liquid Instrument ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.regulatory_liquid_instrument.delimiter = ";"
-- Regulatory Liquid Instrument is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.regulatory_liquid_instrument.encoding = ENC_ASCII

-- Display: Regulatory Liquid Instrument
bcpp_xetraprague_tradableinstruments_csv_v15_0.regulatory_liquid_instrument.labels = {
  ["Y"] = "Regulatory Liquid Instrument: Liquid (Y)",
  ["N"] = "Regulatory Liquid Instrument: Not Liquid (N)",
}

bcpp_xetraprague_tradableinstruments_csv_v15_0.regulatory_liquid_instrument.display = function(value)
  return bcpp_xetraprague_tradableinstruments_csv_v15_0.regulatory_liquid_instrument.labels[value] or "Regulatory Liquid Instrument: Unknown("..value..")"
end

-- Dissect: Regulatory Liquid Instrument
bcpp_xetraprague_tradableinstruments_csv_v15_0.regulatory_liquid_instrument.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Regulatory Liquid Instrument"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.regulatory_liquid_instrument.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.regulatory_liquid_instrument, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.regulatory_liquid_instrument.display(text))
  end
  return index
end

-- Pre-Trade LIS Value
bcpp_xetraprague_tradableinstruments_csv_v15_0.pretrade_lis_value = {}

-- Pre-Trade LIS Value ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.pretrade_lis_value.delimiter = ";"
-- Pre-Trade LIS Value is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.pretrade_lis_value.encoding = ENC_ASCII

-- Display: Pre-Trade LIS Value
bcpp_xetraprague_tradableinstruments_csv_v15_0.pretrade_lis_value.display = function(value)
  return "Pre-Trade LIS Value: "..value
end

-- Dissect: Pre-Trade LIS Value
bcpp_xetraprague_tradableinstruments_csv_v15_0.pretrade_lis_value.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Pre-Trade LIS Value"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.pretrade_lis_value.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.pretrade_lis_value, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.pretrade_lis_value.display(text))
  end
  return index
end

-- Partition ID
bcpp_xetraprague_tradableinstruments_csv_v15_0.partition_id = {}

-- Partition ID ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.partition_id.delimiter = ";"
-- Partition ID is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.partition_id.encoding = ENC_ASCII

-- Display: Partition ID
bcpp_xetraprague_tradableinstruments_csv_v15_0.partition_id.labels = {
  ["81"] = "Partition ID: Wbag (81)",
  ["85"] = "Partition ID: Xbud (85)",
  ["86"] = "Partition ID: Xlju (86)",
  ["87"] = "Partition ID: Xpra (87)",
  ["88"] = "Partition ID: Xzag (88)",
}

bcpp_xetraprague_tradableinstruments_csv_v15_0.partition_id.display = function(value)
  return bcpp_xetraprague_tradableinstruments_csv_v15_0.partition_id.labels[value] or "Partition ID: Unknown("..value..")"
end

-- Dissect: Partition ID
bcpp_xetraprague_tradableinstruments_csv_v15_0.partition_id.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Partition ID"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.partition_id.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.partition_id, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.partition_id.display(text))
  end
  return index
end

-- Multi CCP-eligible
bcpp_xetraprague_tradableinstruments_csv_v15_0.multi_ccpeligible = {}

-- Multi CCP-eligible ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.multi_ccpeligible.delimiter = ";"
-- Multi CCP-eligible is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.multi_ccpeligible.encoding = ENC_ASCII

-- Display: Multi CCP-eligible
bcpp_xetraprague_tradableinstruments_csv_v15_0.multi_ccpeligible.labels = {
  ["Y"] = "Multi CCP-eligible: Multiple Ccp Eligible (Y)",
  ["N"] = "Multi CCP-eligible: Not Multiple Ccp Eligible (N)",
}

bcpp_xetraprague_tradableinstruments_csv_v15_0.multi_ccpeligible.display = function(value)
  return bcpp_xetraprague_tradableinstruments_csv_v15_0.multi_ccpeligible.labels[value] or "Multi CCP-eligible: Unknown("..value..")"
end

-- Dissect: Multi CCP-eligible
bcpp_xetraprague_tradableinstruments_csv_v15_0.multi_ccpeligible.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Multi CCP-eligible"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.multi_ccpeligible.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.multi_ccpeligible, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.multi_ccpeligible.display(text))
  end
  return index
end

-- Tick Size Band
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_band = {}

-- Tick Size Band ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_band.delimiter = ";"
-- Tick Size Band is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_band.encoding = ENC_ASCII

-- Display: Tick Size Band
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_band.display = function(value)
  return "Tick Size Band: "..value
end

-- Dissect: Tick Size Band
bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_band.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Tick Size Band"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_band.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.tick_size_band, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_band.display(text))
  end
  return index
end

-- Security Sub Type
bcpp_xetraprague_tradableinstruments_csv_v15_0.security_sub_type = {}

-- Security Sub Type ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.security_sub_type.delimiter = ";"
-- Security Sub Type is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.security_sub_type.encoding = ENC_ASCII

-- Display: Security Sub Type
bcpp_xetraprague_tradableinstruments_csv_v15_0.security_sub_type.display = function(value)
  return "Security Sub Type: "..value
end

-- Dissect: Security Sub Type
bcpp_xetraprague_tradableinstruments_csv_v15_0.security_sub_type.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Security Sub Type"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.security_sub_type.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.security_sub_type, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.security_sub_type.display(text))
  end
  return index
end

-- Issue Date
bcpp_xetraprague_tradableinstruments_csv_v15_0.issue_date = {}

-- Issue Date ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.issue_date.delimiter = ";"
-- Issue Date is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.issue_date.encoding = ENC_ASCII

-- Display: Issue Date
bcpp_xetraprague_tradableinstruments_csv_v15_0.issue_date.display = function(value)
  return "Issue Date: "..value
end

-- Dissect: Issue Date
bcpp_xetraprague_tradableinstruments_csv_v15_0.issue_date.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Issue Date"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.issue_date.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.issue_date, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.issue_date.display(text))
  end
  return index
end

-- Underlying
bcpp_xetraprague_tradableinstruments_csv_v15_0.underlying = {}

-- Underlying ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.underlying.delimiter = ";"
-- Underlying is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.underlying.encoding = ENC_ASCII

-- Display: Underlying
bcpp_xetraprague_tradableinstruments_csv_v15_0.underlying.display = function(value)
  return "Underlying: "..value
end

-- Dissect: Underlying
bcpp_xetraprague_tradableinstruments_csv_v15_0.underlying.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Underlying"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.underlying.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.underlying, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.underlying.display(text))
  end
  return index
end

-- Maturity Date
bcpp_xetraprague_tradableinstruments_csv_v15_0.maturity_date = {}

-- Maturity Date ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.maturity_date.delimiter = ";"
-- Maturity Date is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.maturity_date.encoding = ENC_ASCII

-- Display: Maturity Date
bcpp_xetraprague_tradableinstruments_csv_v15_0.maturity_date.display = function(value)
  return "Maturity Date: "..value
end

-- Dissect: Maturity Date
bcpp_xetraprague_tradableinstruments_csv_v15_0.maturity_date.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Maturity Date"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.maturity_date.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.maturity_date, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.maturity_date.display(text))
  end
  return index
end

-- Flat Indicator
bcpp_xetraprague_tradableinstruments_csv_v15_0.flat_indicator = {}

-- Flat Indicator ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.flat_indicator.delimiter = ";"
-- Flat Indicator is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.flat_indicator.encoding = ENC_ASCII

-- Display: Flat Indicator
bcpp_xetraprague_tradableinstruments_csv_v15_0.flat_indicator.labels = {
  ["NO_FLAT"] = "Flat Indicator: No Flat (NO_FLAT)",
  ["FLAT"] = "Flat Indicator: Flat (FLAT)",
  ["XFLAT"] = "Flat Indicator: X Flat (XFLAT)",
}

bcpp_xetraprague_tradableinstruments_csv_v15_0.flat_indicator.display = function(value)
  return bcpp_xetraprague_tradableinstruments_csv_v15_0.flat_indicator.labels[value] or "Flat Indicator: Unknown("..value..")"
end

-- Dissect: Flat Indicator
bcpp_xetraprague_tradableinstruments_csv_v15_0.flat_indicator.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Flat Indicator"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.flat_indicator.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.flat_indicator, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.flat_indicator.display(text))
  end
  return index
end

-- Coupon Rate
bcpp_xetraprague_tradableinstruments_csv_v15_0.coupon_rate = {}

-- Coupon Rate ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.coupon_rate.delimiter = ";"
-- Coupon Rate is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.coupon_rate.encoding = ENC_ASCII

-- Display: Coupon Rate
bcpp_xetraprague_tradableinstruments_csv_v15_0.coupon_rate.display = function(value)
  return "Coupon Rate: "..value
end

-- Dissect: Coupon Rate
bcpp_xetraprague_tradableinstruments_csv_v15_0.coupon_rate.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Coupon Rate"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.coupon_rate.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.coupon_rate, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.coupon_rate.display(text))
  end
  return index
end

-- Previous Coupon Payment Date
bcpp_xetraprague_tradableinstruments_csv_v15_0.previous_coupon_payment_date = {}

-- Previous Coupon Payment Date ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.previous_coupon_payment_date.delimiter = ";"
-- Previous Coupon Payment Date is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.previous_coupon_payment_date.encoding = ENC_ASCII

-- Display: Previous Coupon Payment Date
bcpp_xetraprague_tradableinstruments_csv_v15_0.previous_coupon_payment_date.display = function(value)
  return "Previous Coupon Payment Date: "..value
end

-- Dissect: Previous Coupon Payment Date
bcpp_xetraprague_tradableinstruments_csv_v15_0.previous_coupon_payment_date.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Previous Coupon Payment Date"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.previous_coupon_payment_date.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.previous_coupon_payment_date, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.previous_coupon_payment_date.display(text))
  end
  return index
end

-- Next Coupon Payment Date
bcpp_xetraprague_tradableinstruments_csv_v15_0.next_coupon_payment_date = {}

-- Next Coupon Payment Date ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.next_coupon_payment_date.delimiter = ";"
-- Next Coupon Payment Date is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.next_coupon_payment_date.encoding = ENC_ASCII

-- Display: Next Coupon Payment Date
bcpp_xetraprague_tradableinstruments_csv_v15_0.next_coupon_payment_date.display = function(value)
  return "Next Coupon Payment Date: "..value
end

-- Dissect: Next Coupon Payment Date
bcpp_xetraprague_tradableinstruments_csv_v15_0.next_coupon_payment_date.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Next Coupon Payment Date"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.next_coupon_payment_date.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.next_coupon_payment_date, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.next_coupon_payment_date.display(text))
  end
  return index
end

-- Pool Factor
bcpp_xetraprague_tradableinstruments_csv_v15_0.pool_factor = {}

-- Pool Factor ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.pool_factor.delimiter = ";"
-- Pool Factor is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.pool_factor.encoding = ENC_ASCII

-- Display: Pool Factor
bcpp_xetraprague_tradableinstruments_csv_v15_0.pool_factor.display = function(value)
  return "Pool Factor: "..value
end

-- Dissect: Pool Factor
bcpp_xetraprague_tradableinstruments_csv_v15_0.pool_factor.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Pool Factor"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.pool_factor.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.pool_factor, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.pool_factor.display(text))
  end
  return index
end

-- Indexation Coefficient
bcpp_xetraprague_tradableinstruments_csv_v15_0.indexation_coefficient = {}

-- Indexation Coefficient ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.indexation_coefficient.delimiter = ";"
-- Indexation Coefficient is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.indexation_coefficient.encoding = ENC_ASCII

-- Display: Indexation Coefficient
bcpp_xetraprague_tradableinstruments_csv_v15_0.indexation_coefficient.display = function(value)
  return "Indexation Coefficient: "..value
end

-- Dissect: Indexation Coefficient
bcpp_xetraprague_tradableinstruments_csv_v15_0.indexation_coefficient.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Indexation Coefficient"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.indexation_coefficient.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.indexation_coefficient, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.indexation_coefficient.display(text))
  end
  return index
end

-- Accrued Interest Calculation Method
bcpp_xetraprague_tradableinstruments_csv_v15_0.accrued_interest_calculation_method = {}

-- Accrued Interest Calculation Method ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.accrued_interest_calculation_method.delimiter = ";"
-- Accrued Interest Calculation Method is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.accrued_interest_calculation_method.encoding = ENC_ASCII

-- Display: Accrued Interest Calculation Method
bcpp_xetraprague_tradableinstruments_csv_v15_0.accrued_interest_calculation_method.labels = {
  ["1"] = "Accrued Interest Calculation Method: Thirty 360 (1)",
  ["3"] = "Accrued Interest Calculation Method: Thirty 360 M (3)",
  ["6"] = "Accrued Interest Calculation Method: Act 360 (6)",
  ["7"] = "Accrued Interest Calculation Method: Act 365 Fixed (7)",
  ["8"] = "Accrued Interest Calculation Method: Act Act Afb (8)",
  ["9"] = "Accrued Interest Calculation Method: Act Act Icma (9)",
  ["11"] = "Accrued Interest Calculation Method: Act Act Isda (11)",
  ["14"] = "Accrued Interest Calculation Method: Act 365 L (14)",
}

bcpp_xetraprague_tradableinstruments_csv_v15_0.accrued_interest_calculation_method.display = function(value)
  return bcpp_xetraprague_tradableinstruments_csv_v15_0.accrued_interest_calculation_method.labels[value] or "Accrued Interest Calculation Method: Unknown("..value..")"
end

-- Dissect: Accrued Interest Calculation Method
bcpp_xetraprague_tradableinstruments_csv_v15_0.accrued_interest_calculation_method.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Accrued Interest Calculation Method"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.accrued_interest_calculation_method.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.accrued_interest_calculation_method, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.accrued_interest_calculation_method.display(text))
  end
  return index
end

-- Country Of Issue
bcpp_xetraprague_tradableinstruments_csv_v15_0.country_of_issue = {}

-- Country Of Issue ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.country_of_issue.delimiter = ";"
-- Country Of Issue is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.country_of_issue.encoding = ENC_ASCII

-- Display: Country Of Issue
bcpp_xetraprague_tradableinstruments_csv_v15_0.country_of_issue.display = function(value)
  return "Country Of Issue: "..value
end

-- Dissect: Country Of Issue
bcpp_xetraprague_tradableinstruments_csv_v15_0.country_of_issue.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Country Of Issue"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.country_of_issue.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.country_of_issue, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.country_of_issue.display(text))
  end
  return index
end

-- Minimum Tradable Unit
bcpp_xetraprague_tradableinstruments_csv_v15_0.minimum_tradable_unit = {}

-- Minimum Tradable Unit ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.minimum_tradable_unit.delimiter = ";"
-- Minimum Tradable Unit is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.minimum_tradable_unit.encoding = ENC_ASCII

-- Display: Minimum Tradable Unit
bcpp_xetraprague_tradableinstruments_csv_v15_0.minimum_tradable_unit.display = function(value)
  return "Minimum Tradable Unit: "..value
end

-- Dissect: Minimum Tradable Unit
bcpp_xetraprague_tradableinstruments_csv_v15_0.minimum_tradable_unit.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Minimum Tradable Unit"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.minimum_tradable_unit.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.minimum_tradable_unit, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.minimum_tradable_unit.display(text))
  end
  return index
end

-- In-Subscription
bcpp_xetraprague_tradableinstruments_csv_v15_0.insubscription = {}

-- In-Subscription ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.insubscription.delimiter = ";"
-- In-Subscription is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.insubscription.encoding = ENC_ASCII

-- Display: In-Subscription
bcpp_xetraprague_tradableinstruments_csv_v15_0.insubscription.labels = {
  ["Y"] = "In-Subscription: In Subscription (Y)",
}

bcpp_xetraprague_tradableinstruments_csv_v15_0.insubscription.display = function(value)
  return bcpp_xetraprague_tradableinstruments_csv_v15_0.insubscription.labels[value] or "In-Subscription: Unknown("..value..")"
end

-- Dissect: In-Subscription
bcpp_xetraprague_tradableinstruments_csv_v15_0.insubscription.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before In-Subscription"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.insubscription.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.insubscription, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.insubscription.display(text))
  end
  return index
end

-- Strike Price
bcpp_xetraprague_tradableinstruments_csv_v15_0.strike_price = {}

-- Strike Price ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.strike_price.delimiter = ";"
-- Strike Price is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.strike_price.encoding = ENC_ASCII

-- Display: Strike Price
bcpp_xetraprague_tradableinstruments_csv_v15_0.strike_price.display = function(value)
  return "Strike Price: "..value
end

-- Dissect: Strike Price
bcpp_xetraprague_tradableinstruments_csv_v15_0.strike_price.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Strike Price"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.strike_price.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.strike_price, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.strike_price.display(text))
  end
  return index
end

-- Minimum Order Quantity
bcpp_xetraprague_tradableinstruments_csv_v15_0.minimum_order_quantity = {}

-- Minimum Order Quantity ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.minimum_order_quantity.delimiter = ";"
-- Minimum Order Quantity is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.minimum_order_quantity.encoding = ENC_ASCII

-- Display: Minimum Order Quantity
bcpp_xetraprague_tradableinstruments_csv_v15_0.minimum_order_quantity.display = function(value)
  return "Minimum Order Quantity: "..value
end

-- Dissect: Minimum Order Quantity
bcpp_xetraprague_tradableinstruments_csv_v15_0.minimum_order_quantity.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Minimum Order Quantity"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.minimum_order_quantity.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.minimum_order_quantity, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.minimum_order_quantity.display(text))
  end
  return index
end

-- Off-Book Reporting Market
bcpp_xetraprague_tradableinstruments_csv_v15_0.offbook_reporting_market = {}

-- Off-Book Reporting Market ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.offbook_reporting_market.delimiter = ";"
-- Off-Book Reporting Market is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.offbook_reporting_market.encoding = ENC_ASCII

-- Display: Off-Book Reporting Market
bcpp_xetraprague_tradableinstruments_csv_v15_0.offbook_reporting_market.display = function(value)
  return "Off-Book Reporting Market: "..value
end

-- Dissect: Off-Book Reporting Market
bcpp_xetraprague_tradableinstruments_csv_v15_0.offbook_reporting_market.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Off-Book Reporting Market"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.offbook_reporting_market.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.offbook_reporting_market, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.offbook_reporting_market.display(text))
  end
  return index
end

-- Instrument Auction Type
bcpp_xetraprague_tradableinstruments_csv_v15_0.instrument_auction_type = {}

-- Instrument Auction Type ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.instrument_auction_type.delimiter = ";"
-- Instrument Auction Type is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.instrument_auction_type.encoding = ENC_ASCII

-- Display: Instrument Auction Type
bcpp_xetraprague_tradableinstruments_csv_v15_0.instrument_auction_type.labels = {
  ["0"] = "Instrument Auction Type: No Value (0)",
  ["1"] = "Instrument Auction Type: Single Auction (1)",
  ["2"] = "Instrument Auction Type: Special Auction (2)",
}

bcpp_xetraprague_tradableinstruments_csv_v15_0.instrument_auction_type.display = function(value)
  return bcpp_xetraprague_tradableinstruments_csv_v15_0.instrument_auction_type.labels[value] or "Instrument Auction Type: Unknown("..value..")"
end

-- Dissect: Instrument Auction Type
bcpp_xetraprague_tradableinstruments_csv_v15_0.instrument_auction_type.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Instrument Auction Type"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.instrument_auction_type.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.instrument_auction_type, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.instrument_auction_type.display(text))
  end
  return index
end

-- Specialist Member ID
bcpp_xetraprague_tradableinstruments_csv_v15_0.specialist_member_id = {}

-- Specialist Member ID ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.specialist_member_id.delimiter = ";"
-- Specialist Member ID is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.specialist_member_id.encoding = ENC_ASCII

-- Display: Specialist Member ID
bcpp_xetraprague_tradableinstruments_csv_v15_0.specialist_member_id.display = function(value)
  return "Specialist Member ID: "..value
end

-- Dissect: Specialist Member ID
bcpp_xetraprague_tradableinstruments_csv_v15_0.specialist_member_id.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Specialist Member ID"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.specialist_member_id.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.specialist_member_id, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.specialist_member_id.display(text))
  end
  return index
end

-- Specialist
bcpp_xetraprague_tradableinstruments_csv_v15_0.specialist = {}

-- Specialist ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.specialist.delimiter = ";"
-- Specialist is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.specialist.encoding = ENC_ASCII

-- Display: Specialist
bcpp_xetraprague_tradableinstruments_csv_v15_0.specialist.display = function(value)
  return "Specialist: "..value
end

-- Dissect: Specialist
bcpp_xetraprague_tradableinstruments_csv_v15_0.specialist.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Specialist"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.specialist.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.specialist, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.specialist.display(text))
  end
  return index
end

-- Liquidity Provider User Group
bcpp_xetraprague_tradableinstruments_csv_v15_0.liquidity_provider_user_group = {}

-- Liquidity Provider User Group ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.liquidity_provider_user_group.delimiter = ";"
-- Liquidity Provider User Group is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.liquidity_provider_user_group.encoding = ENC_ASCII

-- Display: Liquidity Provider User Group
bcpp_xetraprague_tradableinstruments_csv_v15_0.liquidity_provider_user_group.display = function(value)
  return "Liquidity Provider User Group: "..value
end

-- Dissect: Liquidity Provider User Group
bcpp_xetraprague_tradableinstruments_csv_v15_0.liquidity_provider_user_group.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Liquidity Provider User Group"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.liquidity_provider_user_group.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.liquidity_provider_user_group, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.liquidity_provider_user_group.display(text))
  end
  return index
end

-- Specialist User Group
bcpp_xetraprague_tradableinstruments_csv_v15_0.specialist_user_group = {}

-- Specialist User Group ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.specialist_user_group.delimiter = ";"
-- Specialist User Group is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.specialist_user_group.encoding = ENC_ASCII

-- Display: Specialist User Group
bcpp_xetraprague_tradableinstruments_csv_v15_0.specialist_user_group.display = function(value)
  return "Specialist User Group: "..value
end

-- Dissect: Specialist User Group
bcpp_xetraprague_tradableinstruments_csv_v15_0.specialist_user_group.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Specialist User Group"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.specialist_user_group.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.specialist_user_group, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.specialist_user_group.display(text))
  end
  return index
end

-- Quoting Period Start
bcpp_xetraprague_tradableinstruments_csv_v15_0.quoting_period_start = {}

-- Quoting Period Start ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.quoting_period_start.delimiter = ";"
-- Quoting Period Start is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.quoting_period_start.encoding = ENC_ASCII

-- Display: Quoting Period Start
bcpp_xetraprague_tradableinstruments_csv_v15_0.quoting_period_start.display = function(value)
  return "Quoting Period Start: "..value
end

-- Dissect: Quoting Period Start
bcpp_xetraprague_tradableinstruments_csv_v15_0.quoting_period_start.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Quoting Period Start"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.quoting_period_start.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.quoting_period_start, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.quoting_period_start.display(text))
  end
  return index
end

-- Quoting Period End
bcpp_xetraprague_tradableinstruments_csv_v15_0.quoting_period_end = {}

-- Quoting Period End ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.quoting_period_end.delimiter = ";"
-- Quoting Period End is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.quoting_period_end.encoding = ENC_ASCII

-- Display: Quoting Period End
bcpp_xetraprague_tradableinstruments_csv_v15_0.quoting_period_end.display = function(value)
  return "Quoting Period End: "..value
end

-- Dissect: Quoting Period End
bcpp_xetraprague_tradableinstruments_csv_v15_0.quoting_period_end.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Quoting Period End"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.quoting_period_end.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.quoting_period_end, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.quoting_period_end.display(text))
  end
  return index
end

-- Currency
bcpp_xetraprague_tradableinstruments_csv_v15_0.currency = {}

-- Currency ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.currency.delimiter = ";"
-- Currency is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.currency.encoding = ENC_ASCII

-- Display: Currency
bcpp_xetraprague_tradableinstruments_csv_v15_0.currency.display = function(value)
  return "Currency: "..value
end

-- Dissect: Currency
bcpp_xetraprague_tradableinstruments_csv_v15_0.currency.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Currency"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.currency.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.currency, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.currency.display(text))
  end
  return index
end

-- Warrant Type
bcpp_xetraprague_tradableinstruments_csv_v15_0.warrant_type = {}

-- Warrant Type ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.warrant_type.delimiter = ";"
-- Warrant Type is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.warrant_type.encoding = ENC_ASCII

-- Display: Warrant Type
bcpp_xetraprague_tradableinstruments_csv_v15_0.warrant_type.labels = {
  ["1"] = "Warrant Type: Other (1)",
  ["2"] = "Warrant Type: Call (2)",
  ["3"] = "Warrant Type: Put (3)",
  ["4"] = "Warrant Type: Range (4)",
  ["5"] = "Warrant Type: Certificate (5)",
}

bcpp_xetraprague_tradableinstruments_csv_v15_0.warrant_type.display = function(value)
  return bcpp_xetraprague_tradableinstruments_csv_v15_0.warrant_type.labels[value] or "Warrant Type: Unknown("..value..")"
end

-- Dissect: Warrant Type
bcpp_xetraprague_tradableinstruments_csv_v15_0.warrant_type.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Warrant Type"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.warrant_type.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.warrant_type, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.warrant_type.display(text))
  end
  return index
end

-- First Trading Date
bcpp_xetraprague_tradableinstruments_csv_v15_0.first_trading_date = {}

-- First Trading Date ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.first_trading_date.delimiter = ";"
-- First Trading Date is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.first_trading_date.encoding = ENC_ASCII

-- Display: First Trading Date
bcpp_xetraprague_tradableinstruments_csv_v15_0.first_trading_date.display = function(value)
  return "First Trading Date: "..value
end

-- Dissect: First Trading Date
bcpp_xetraprague_tradableinstruments_csv_v15_0.first_trading_date.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before First Trading Date"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.first_trading_date.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.first_trading_date, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.first_trading_date.display(text))
  end
  return index
end

-- Last Trading Date
bcpp_xetraprague_tradableinstruments_csv_v15_0.last_trading_date = {}

-- Last Trading Date ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.last_trading_date.delimiter = ";"
-- Last Trading Date is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.last_trading_date.encoding = ENC_ASCII

-- Display: Last Trading Date
bcpp_xetraprague_tradableinstruments_csv_v15_0.last_trading_date.display = function(value)
  return "Last Trading Date: "..value
end

-- Dissect: Last Trading Date
bcpp_xetraprague_tradableinstruments_csv_v15_0.last_trading_date.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Last Trading Date"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.last_trading_date.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.last_trading_date, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.last_trading_date.display(text))
  end
  return index
end

-- Deposit Type
bcpp_xetraprague_tradableinstruments_csv_v15_0.deposit_type = {}

-- Deposit Type ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.deposit_type.delimiter = ";"
-- Deposit Type is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.deposit_type.encoding = ENC_ASCII

-- Display: Deposit Type
bcpp_xetraprague_tradableinstruments_csv_v15_0.deposit_type.display = function(value)
  return "Deposit Type: "..value
end

-- Dissect: Deposit Type
bcpp_xetraprague_tradableinstruments_csv_v15_0.deposit_type.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Deposit Type"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.deposit_type.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.deposit_type, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.deposit_type.display(text))
  end
  return index
end

-- Single Sided Quote Support
bcpp_xetraprague_tradableinstruments_csv_v15_0.single_sided_quote_support = {}

-- Single Sided Quote Support ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.single_sided_quote_support.delimiter = ";"
-- Single Sided Quote Support is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.single_sided_quote_support.encoding = ENC_ASCII

-- Display: Single Sided Quote Support
bcpp_xetraprague_tradableinstruments_csv_v15_0.single_sided_quote_support.labels = {
  ["0"] = "Single Sided Quote Support: Ssq Not Allowed (0)",
  ["1"] = "Single Sided Quote Support: Ssq On Entry Allowed (1)",
  ["2"] = "Single Sided Quote Support: Ssq Supported (2)",
}

bcpp_xetraprague_tradableinstruments_csv_v15_0.single_sided_quote_support.display = function(value)
  return bcpp_xetraprague_tradableinstruments_csv_v15_0.single_sided_quote_support.labels[value] or "Single Sided Quote Support: Unknown("..value..")"
end

-- Dissect: Single Sided Quote Support
bcpp_xetraprague_tradableinstruments_csv_v15_0.single_sided_quote_support.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Single Sided Quote Support"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.single_sided_quote_support.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.single_sided_quote_support, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.single_sided_quote_support.display(text))
  end
  return index
end

-- Liquidity Class
bcpp_xetraprague_tradableinstruments_csv_v15_0.liquidity_class = {}

-- Liquidity Class ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.liquidity_class.delimiter = ";"
-- Liquidity Class is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.liquidity_class.encoding = ENC_ASCII

-- Display: Liquidity Class
bcpp_xetraprague_tradableinstruments_csv_v15_0.liquidity_class.labels = {
  ["1"] = "Liquidity Class: Liquidity Class 1 (1)",
  ["2"] = "Liquidity Class: Liquidity Class 2 (2)",
  ["3"] = "Liquidity Class: Liquidity Class 3 (3)",
  ["4"] = "Liquidity Class: Liquidity Class 4 (4)",
}

bcpp_xetraprague_tradableinstruments_csv_v15_0.liquidity_class.display = function(value)
  return bcpp_xetraprague_tradableinstruments_csv_v15_0.liquidity_class.labels[value] or "Liquidity Class: Unknown("..value..")"
end

-- Dissect: Liquidity Class
bcpp_xetraprague_tradableinstruments_csv_v15_0.liquidity_class.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Liquidity Class"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.liquidity_class.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.liquidity_class, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.liquidity_class.display(text))
  end
  return index
end

-- Cover Indicator
bcpp_xetraprague_tradableinstruments_csv_v15_0.cover_indicator = {}

-- Cover Indicator ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.cover_indicator.delimiter = ";"
-- Cover Indicator is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.cover_indicator.encoding = ENC_ASCII

-- Display: Cover Indicator
bcpp_xetraprague_tradableinstruments_csv_v15_0.cover_indicator.labels = {
  ["1"] = "Cover Indicator: Intraday Cover (1)",
  ["2"] = "Cover Indicator: Longterm Cover (2)",
  ["3"] = "Cover Indicator: Activated Cover (3)",
}

bcpp_xetraprague_tradableinstruments_csv_v15_0.cover_indicator.display = function(value)
  return bcpp_xetraprague_tradableinstruments_csv_v15_0.cover_indicator.labels[value] or "Cover Indicator: Unknown("..value..")"
end

-- Dissect: Cover Indicator
bcpp_xetraprague_tradableinstruments_csv_v15_0.cover_indicator.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Cover Indicator"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.cover_indicator.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.cover_indicator, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.cover_indicator.display(text))
  end
  return index
end

-- VolatilityCorridorOpeningAuction
bcpp_xetraprague_tradableinstruments_csv_v15_0.volatilitycorridoropeningauction = {}

-- VolatilityCorridorOpeningAuction ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.volatilitycorridoropeningauction.delimiter = ";"
-- VolatilityCorridorOpeningAuction is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.volatilitycorridoropeningauction.encoding = ENC_ASCII

-- Display: VolatilityCorridorOpeningAuction
bcpp_xetraprague_tradableinstruments_csv_v15_0.volatilitycorridoropeningauction.display = function(value)
  return "VolatilityCorridorOpeningAuction: "..value
end

-- Dissect: VolatilityCorridorOpeningAuction
bcpp_xetraprague_tradableinstruments_csv_v15_0.volatilitycorridoropeningauction.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before VolatilityCorridorOpeningAuction"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.volatilitycorridoropeningauction.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.volatilitycorridoropeningauction, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.volatilitycorridoropeningauction.display(text))
  end
  return index
end

-- VolatilityCorridorIntradayAuction
bcpp_xetraprague_tradableinstruments_csv_v15_0.volatilitycorridorintradayauction = {}

-- VolatilityCorridorIntradayAuction ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.volatilitycorridorintradayauction.delimiter = ";"
-- VolatilityCorridorIntradayAuction is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.volatilitycorridorintradayauction.encoding = ENC_ASCII

-- Display: VolatilityCorridorIntradayAuction
bcpp_xetraprague_tradableinstruments_csv_v15_0.volatilitycorridorintradayauction.display = function(value)
  return "VolatilityCorridorIntradayAuction: "..value
end

-- Dissect: VolatilityCorridorIntradayAuction
bcpp_xetraprague_tradableinstruments_csv_v15_0.volatilitycorridorintradayauction.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before VolatilityCorridorIntradayAuction"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.volatilitycorridorintradayauction.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.volatilitycorridorintradayauction, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.volatilitycorridorintradayauction.display(text))
  end
  return index
end

-- VolatilityCorridorClosingAuction
bcpp_xetraprague_tradableinstruments_csv_v15_0.volatilitycorridorclosingauction = {}

-- VolatilityCorridorClosingAuction ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.volatilitycorridorclosingauction.delimiter = ";"
-- VolatilityCorridorClosingAuction is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.volatilitycorridorclosingauction.encoding = ENC_ASCII

-- Display: VolatilityCorridorClosingAuction
bcpp_xetraprague_tradableinstruments_csv_v15_0.volatilitycorridorclosingauction.display = function(value)
  return "VolatilityCorridorClosingAuction: "..value
end

-- Dissect: VolatilityCorridorClosingAuction
bcpp_xetraprague_tradableinstruments_csv_v15_0.volatilitycorridorclosingauction.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before VolatilityCorridorClosingAuction"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.volatilitycorridorclosingauction.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.volatilitycorridorclosingauction, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.volatilitycorridorclosingauction.display(text))
  end
  return index
end

-- VolatilityCorridorContinuous
bcpp_xetraprague_tradableinstruments_csv_v15_0.volatilitycorridorcontinuous = {}

-- VolatilityCorridorContinuous ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.volatilitycorridorcontinuous.delimiter = ";"
-- VolatilityCorridorContinuous is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.volatilitycorridorcontinuous.encoding = ENC_ASCII

-- Display: VolatilityCorridorContinuous
bcpp_xetraprague_tradableinstruments_csv_v15_0.volatilitycorridorcontinuous.display = function(value)
  return "VolatilityCorridorContinuous: "..value
end

-- Dissect: VolatilityCorridorContinuous
bcpp_xetraprague_tradableinstruments_csv_v15_0.volatilitycorridorcontinuous.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before VolatilityCorridorContinuous"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.volatilitycorridorcontinuous.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.volatilitycorridorcontinuous, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.volatilitycorridorcontinuous.display(text))
  end
  return index
end

-- disableOnBookTrading
bcpp_xetraprague_tradableinstruments_csv_v15_0.disableonbooktrading = {}

-- disableOnBookTrading ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.disableonbooktrading.delimiter = ";"
-- disableOnBookTrading is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.disableonbooktrading.encoding = ENC_ASCII

-- Display: disableOnBookTrading
bcpp_xetraprague_tradableinstruments_csv_v15_0.disableonbooktrading.display = function(value)
  return "disableOnBookTrading: "..value
end

-- Dissect: disableOnBookTrading
bcpp_xetraprague_tradableinstruments_csv_v15_0.disableonbooktrading.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before disableOnBookTrading"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.disableonbooktrading.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.disableonbooktrading, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.disableonbooktrading.display(text))
  end
  return index
end

-- Maximum Order Quantity
bcpp_xetraprague_tradableinstruments_csv_v15_0.maximum_order_quantity = {}

-- Maximum Order Quantity ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.maximum_order_quantity.delimiter = ";"
-- Maximum Order Quantity is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.maximum_order_quantity.encoding = ENC_ASCII

-- Display: Maximum Order Quantity
bcpp_xetraprague_tradableinstruments_csv_v15_0.maximum_order_quantity.display = function(value)
  return "Maximum Order Quantity: "..value
end

-- Dissect: Maximum Order Quantity
bcpp_xetraprague_tradableinstruments_csv_v15_0.maximum_order_quantity.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Maximum Order Quantity"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.maximum_order_quantity.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.maximum_order_quantity, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.maximum_order_quantity.display(text))
  end
  return index
end

-- Maximum Order Value
bcpp_xetraprague_tradableinstruments_csv_v15_0.maximum_order_value = {}

-- Maximum Order Value ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.maximum_order_value.delimiter = ";"
-- Maximum Order Value is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.maximum_order_value.encoding = ENC_ASCII

-- Display: Maximum Order Value
bcpp_xetraprague_tradableinstruments_csv_v15_0.maximum_order_value.display = function(value)
  return "Maximum Order Value: "..value
end

-- Dissect: Maximum Order Value
bcpp_xetraprague_tradableinstruments_csv_v15_0.maximum_order_value.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Maximum Order Value"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.maximum_order_value.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.maximum_order_value, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.maximum_order_value.display(text))
  end
  return index
end

-- Security Classification Value
bcpp_xetraprague_tradableinstruments_csv_v15_0.security_classification_value = {}

-- Security Classification Value ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.security_classification_value.delimiter = ";"
-- Security Classification Value is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.security_classification_value.encoding = ENC_ASCII

-- Display: Security Classification Value
bcpp_xetraprague_tradableinstruments_csv_v15_0.security_classification_value.labels = {
  ["1"] = "Security Classification Value: Eligible For All Trading Activities (1)",
  ["2"] = "Security Classification Value: Not Eligible For Otc Trade Upload (2)",
  ["3"] = "Security Classification Value: Eligible Only For Otc Trade Upload (3)",
}

bcpp_xetraprague_tradableinstruments_csv_v15_0.security_classification_value.display = function(value)
  return bcpp_xetraprague_tradableinstruments_csv_v15_0.security_classification_value.labels[value] or "Security Classification Value: Unknown("..value..")"
end

-- Dissect: Security Classification Value
bcpp_xetraprague_tradableinstruments_csv_v15_0.security_classification_value.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Security Classification Value"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.security_classification_value.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.security_classification_value, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.security_classification_value.display(text))
  end
  return index
end

-- MidpointTrading
bcpp_xetraprague_tradableinstruments_csv_v15_0.midpointtrading = {}

-- MidpointTrading ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.midpointtrading.delimiter = ";"
-- MidpointTrading is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.midpointtrading.encoding = ENC_ASCII

-- Display: MidpointTrading
bcpp_xetraprague_tradableinstruments_csv_v15_0.midpointtrading.labels = {
  ["0"] = "MidpointTrading: Disabled (0)",
  ["1"] = "MidpointTrading: Enabled (1)",
}

bcpp_xetraprague_tradableinstruments_csv_v15_0.midpointtrading.display = function(value)
  return bcpp_xetraprague_tradableinstruments_csv_v15_0.midpointtrading.labels[value] or "MidpointTrading: Unknown("..value..")"
end

-- Dissect: MidpointTrading
bcpp_xetraprague_tradableinstruments_csv_v15_0.midpointtrading.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before MidpointTrading"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.midpointtrading.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.midpointtrading, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.midpointtrading.display(text))
  end
  return index
end

-- Midpoint Execution Venue ID
bcpp_xetraprague_tradableinstruments_csv_v15_0.midpoint_execution_venue_id = {}

-- Midpoint Execution Venue ID ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.midpoint_execution_venue_id.delimiter = ";"
-- Midpoint Execution Venue ID is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.midpoint_execution_venue_id.encoding = ENC_ASCII

-- Display: Midpoint Execution Venue ID
bcpp_xetraprague_tradableinstruments_csv_v15_0.midpoint_execution_venue_id.display = function(value)
  return "Midpoint Execution Venue ID: "..value
end

-- Dissect: Midpoint Execution Venue ID
bcpp_xetraprague_tradableinstruments_csv_v15_0.midpoint_execution_venue_id.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Midpoint Execution Venue ID"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.midpoint_execution_venue_id.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.midpoint_execution_venue_id, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.midpoint_execution_venue_id.display(text))
  end
  return index
end

-- FixedAbsVolaInterruptionLimit
bcpp_xetraprague_tradableinstruments_csv_v15_0.fixedabsvolainterruptionlimit = {}

-- FixedAbsVolaInterruptionLimit ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.fixedabsvolainterruptionlimit.delimiter = ";"
-- FixedAbsVolaInterruptionLimit is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.fixedabsvolainterruptionlimit.encoding = ENC_ASCII

-- Display: FixedAbsVolaInterruptionLimit
bcpp_xetraprague_tradableinstruments_csv_v15_0.fixedabsvolainterruptionlimit.display = function(value)
  return "FixedAbsVolaInterruptionLimit: "..value
end

-- Dissect: FixedAbsVolaInterruptionLimit
bcpp_xetraprague_tradableinstruments_csv_v15_0.fixedabsvolainterruptionlimit.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before FixedAbsVolaInterruptionLimit"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.fixedabsvolainterruptionlimit.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.fixedabsvolainterruptionlimit, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.fixedabsvolainterruptionlimit.display(text))
  end
  return index
end

-- FloatAbsVolaInterruptionLimit
bcpp_xetraprague_tradableinstruments_csv_v15_0.floatabsvolainterruptionlimit = {}

-- FloatAbsVolaInterruptionLimit ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.floatabsvolainterruptionlimit.delimiter = ";"
-- FloatAbsVolaInterruptionLimit is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.floatabsvolainterruptionlimit.encoding = ENC_ASCII

-- Display: FloatAbsVolaInterruptionLimit
bcpp_xetraprague_tradableinstruments_csv_v15_0.floatabsvolainterruptionlimit.display = function(value)
  return "FloatAbsVolaInterruptionLimit: "..value
end

-- Dissect: FloatAbsVolaInterruptionLimit
bcpp_xetraprague_tradableinstruments_csv_v15_0.floatabsvolainterruptionlimit.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before FloatAbsVolaInterruptionLimit"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.floatabsvolainterruptionlimit.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.floatabsvolainterruptionlimit, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.floatabsvolainterruptionlimit.display(text))
  end
  return index
end

-- FixedPctVolaInterruptionLimit
bcpp_xetraprague_tradableinstruments_csv_v15_0.fixedpctvolainterruptionlimit = {}

-- FixedPctVolaInterruptionLimit ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.fixedpctvolainterruptionlimit.delimiter = ";"
-- FixedPctVolaInterruptionLimit is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.fixedpctvolainterruptionlimit.encoding = ENC_ASCII

-- Display: FixedPctVolaInterruptionLimit
bcpp_xetraprague_tradableinstruments_csv_v15_0.fixedpctvolainterruptionlimit.display = function(value)
  return "FixedPctVolaInterruptionLimit: "..value
end

-- Dissect: FixedPctVolaInterruptionLimit
bcpp_xetraprague_tradableinstruments_csv_v15_0.fixedpctvolainterruptionlimit.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before FixedPctVolaInterruptionLimit"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.fixedpctvolainterruptionlimit.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.fixedpctvolainterruptionlimit, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.fixedpctvolainterruptionlimit.display(text))
  end
  return index
end

-- FloatPctVolaInterruptionLimit
bcpp_xetraprague_tradableinstruments_csv_v15_0.floatpctvolainterruptionlimit = {}

-- FloatPctVolaInterruptionLimit ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.floatpctvolainterruptionlimit.delimiter = ";"
-- FloatPctVolaInterruptionLimit is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.floatpctvolainterruptionlimit.encoding = ENC_ASCII

-- Display: FloatPctVolaInterruptionLimit
bcpp_xetraprague_tradableinstruments_csv_v15_0.floatpctvolainterruptionlimit.display = function(value)
  return "FloatPctVolaInterruptionLimit: "..value
end

-- Dissect: FloatPctVolaInterruptionLimit
bcpp_xetraprague_tradableinstruments_csv_v15_0.floatpctvolainterruptionlimit.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before FloatPctVolaInterruptionLimit"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.floatpctvolainterruptionlimit.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.floatpctvolainterruptionlimit, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.floatpctvolainterruptionlimit.display(text))
  end
  return index
end

-- Cross Match Instruction Default
bcpp_xetraprague_tradableinstruments_csv_v15_0.cross_match_instruction_default = {}

-- Cross Match Instruction Default ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.cross_match_instruction_default.delimiter = ";"
-- Cross Match Instruction Default is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.cross_match_instruction_default.encoding = ENC_ASCII

-- Display: Cross Match Instruction Default
bcpp_xetraprague_tradableinstruments_csv_v15_0.cross_match_instruction_default.labels = {
  ["1"] = "Cross Match Instruction Default: Cancel Aggressive (1)",
  ["2"] = "Cross Match Instruction Default: Cancel Passive (2)",
  ["3"] = "Cross Match Instruction Default: Cancel Aggressive And Passive (3)",
}

bcpp_xetraprague_tradableinstruments_csv_v15_0.cross_match_instruction_default.display = function(value)
  return bcpp_xetraprague_tradableinstruments_csv_v15_0.cross_match_instruction_default.labels[value] or "Cross Match Instruction Default: Unknown("..value..")"
end

-- Dissect: Cross Match Instruction Default
bcpp_xetraprague_tradableinstruments_csv_v15_0.cross_match_instruction_default.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Cross Match Instruction Default"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.cross_match_instruction_default.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.cross_match_instruction_default, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.cross_match_instruction_default.display(text))
  end
  return index
end

-- Volatility Corridor Retail Auction
bcpp_xetraprague_tradableinstruments_csv_v15_0.volatility_corridor_retail_auction = {}

-- Volatility Corridor Retail Auction ends at ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.volatility_corridor_retail_auction.delimiter = ";"
-- Volatility Corridor Retail Auction is text in Ascii
bcpp_xetraprague_tradableinstruments_csv_v15_0.volatility_corridor_retail_auction.encoding = ENC_ASCII

-- Display: Volatility Corridor Retail Auction
bcpp_xetraprague_tradableinstruments_csv_v15_0.volatility_corridor_retail_auction.display = function(value)
  return "Volatility Corridor Retail Auction: "..value
end

-- Dissect: Volatility Corridor Retail Auction
bcpp_xetraprague_tradableinstruments_csv_v15_0.volatility_corridor_retail_auction.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current then
    return nil, "the line stops before Volatility Corridor Retail Auction"
  end
  local index = nil
  if length == nil then
    length, index = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.scan(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.volatility_corridor_retail_auction.delimiter)
  end
  local text = string.sub(bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.volatility_corridor_retail_auction, buffer(offset, length), text, bcpp_xetraprague_tradableinstruments_csv_v15_0.volatility_corridor_retail_auction.display(text))
  end
  return index
end


-----------------------------------------------------------------------
-- Protocol Records
-----------------------------------------------------------------------

-- Instrument
bcpp_xetraprague_tradableinstruments_csv_v15_0.record_instrument = {}

-- The delimiter every field of Instrument ends at, which its line is split at
bcpp_xetraprague_tradableinstruments_csv_v15_0.record_instrument.delimiter = ";"

-- Dissect Fields: Instrument
-- Split: every field of Instrument ends at ";" and none is quoted, so its line is split once and each field handed its range
bcpp_xetraprague_tradableinstruments_csv_v15_0.record_instrument.fields = function(buffer, offset, packet, parent)
  local starts, lengths = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.split(offset, bcpp_xetraprague_tradableinstruments_csv_v15_0.record_instrument.delimiter)
  if #starts > 153 then
    return nil, "Instrument: the line has " .. #starts .. " fields, its layout 153"
  end
  local index = nil
  local failure = nil

  -- Product Status: field 1
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.product_status.dissect(buffer, starts[1], packet, parent, lengths[1])
  if failure ~= nil then
    return nil, failure
  end

  -- Instrument Status: field 2
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.instrument_status.dissect(buffer, starts[2], packet, parent, lengths[2])
  if failure ~= nil then
    return nil, failure
  end

  -- Instrument: field 3
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.instrument.dissect(buffer, starts[3], packet, parent, lengths[3])
  if failure ~= nil then
    return nil, failure
  end

  -- ISIN: field 4
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.isin.dissect(buffer, starts[4], packet, parent, lengths[4])
  if failure ~= nil then
    return nil, failure
  end

  -- Product ID: field 5
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.product_id.dissect(buffer, starts[5], packet, parent, lengths[5])
  if failure ~= nil then
    return nil, failure
  end

  -- Instrument ID: field 6
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.instrument_id.dissect(buffer, starts[6], packet, parent, lengths[6])
  if failure ~= nil then
    return nil, failure
  end

  -- WKN: field 7
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.wkn.dissect(buffer, starts[7], packet, parent, lengths[7])
  if failure ~= nil then
    return nil, failure
  end

  -- Mnemonic: field 8
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.mnemonic.dissect(buffer, starts[8], packet, parent, lengths[8])
  if failure ~= nil then
    return nil, failure
  end

  -- MIC Code: field 9
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.mic_code.dissect(buffer, starts[9], packet, parent, lengths[9])
  if failure ~= nil then
    return nil, failure
  end

  -- CCP eligible Code: field 10
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.ccp_eligible_code.dissect(buffer, starts[10], packet, parent, lengths[10])
  if failure ~= nil then
    return nil, failure
  end

  -- Trading Model Type: field 11
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.trading_model_type.dissect(buffer, starts[11], packet, parent, lengths[11])
  if failure ~= nil then
    return nil, failure
  end

  -- Product Assignment Group: field 12
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.product_assignment_group.dissect(buffer, starts[12], packet, parent, lengths[12])
  if failure ~= nil then
    return nil, failure
  end

  -- Product Assignment Group Description: field 13
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.product_assignment_group_description.dissect(buffer, starts[13], packet, parent, lengths[13])
  if failure ~= nil then
    return nil, failure
  end

  -- Designated Sponsor Member ID: field 14
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.designated_sponsor_member_id.dissect(buffer, starts[14], packet, parent, lengths[14])
  if failure ~= nil then
    return nil, failure
  end

  -- Designated Sponsor: field 15
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.designated_sponsor.dissect(buffer, starts[15], packet, parent, lengths[15])
  if failure ~= nil then
    return nil, failure
  end

  -- Price Range Value: field 16
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.price_range_value.dissect(buffer, starts[16], packet, parent, lengths[16])
  if failure ~= nil then
    return nil, failure
  end

  -- Price Range Percentage: field 17
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.price_range_percentage.dissect(buffer, starts[17], packet, parent, lengths[17])
  if failure ~= nil then
    return nil, failure
  end

  -- Minimum Quote Size: field 18
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.minimum_quote_size.dissect(buffer, starts[18], packet, parent, lengths[18])
  if failure ~= nil then
    return nil, failure
  end

  -- Instrument Type: field 19
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.instrument_type.dissect(buffer, starts[19], packet, parent, lengths[19])
  if failure ~= nil then
    return nil, failure
  end

  -- Tick Size 1: field 20
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_1.dissect(buffer, starts[20], packet, parent, lengths[20])
  if failure ~= nil then
    return nil, failure
  end

  -- Upper Price Limit Max: field 21
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_max.dissect(buffer, starts[21], packet, parent, lengths[21])
  if failure ~= nil then
    return nil, failure
  end

  -- Tick Size 2: field 22
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_2.dissect(buffer, starts[22], packet, parent, lengths[22])
  if failure ~= nil then
    return nil, failure
  end

  -- Upper Price Limit 2: field 23
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_2.dissect(buffer, starts[23], packet, parent, lengths[23])
  if failure ~= nil then
    return nil, failure
  end

  -- Tick Size 3: field 24
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_3.dissect(buffer, starts[24], packet, parent, lengths[24])
  if failure ~= nil then
    return nil, failure
  end

  -- Upper Price Limit 3: field 25
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_3.dissect(buffer, starts[25], packet, parent, lengths[25])
  if failure ~= nil then
    return nil, failure
  end

  -- Tick Size 4: field 26
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_4.dissect(buffer, starts[26], packet, parent, lengths[26])
  if failure ~= nil then
    return nil, failure
  end

  -- Upper Price Limit 4: field 27
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_4.dissect(buffer, starts[27], packet, parent, lengths[27])
  if failure ~= nil then
    return nil, failure
  end

  -- Tick Size 5: field 28
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_5.dissect(buffer, starts[28], packet, parent, lengths[28])
  if failure ~= nil then
    return nil, failure
  end

  -- Upper Price Limit 5: field 29
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_5.dissect(buffer, starts[29], packet, parent, lengths[29])
  if failure ~= nil then
    return nil, failure
  end

  -- Tick Size 6: field 30
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_6.dissect(buffer, starts[30], packet, parent, lengths[30])
  if failure ~= nil then
    return nil, failure
  end

  -- Upper Price Limit 6: field 31
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_6.dissect(buffer, starts[31], packet, parent, lengths[31])
  if failure ~= nil then
    return nil, failure
  end

  -- Tick Size 7: field 32
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_7.dissect(buffer, starts[32], packet, parent, lengths[32])
  if failure ~= nil then
    return nil, failure
  end

  -- Upper Price Limit 7: field 33
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_7.dissect(buffer, starts[33], packet, parent, lengths[33])
  if failure ~= nil then
    return nil, failure
  end

  -- Tick Size 8: field 34
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_8.dissect(buffer, starts[34], packet, parent, lengths[34])
  if failure ~= nil then
    return nil, failure
  end

  -- Upper Price Limit 8: field 35
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_8.dissect(buffer, starts[35], packet, parent, lengths[35])
  if failure ~= nil then
    return nil, failure
  end

  -- Tick Size 9: field 36
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_9.dissect(buffer, starts[36], packet, parent, lengths[36])
  if failure ~= nil then
    return nil, failure
  end

  -- Upper Price Limit 9: field 37
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_9.dissect(buffer, starts[37], packet, parent, lengths[37])
  if failure ~= nil then
    return nil, failure
  end

  -- Tick Size 10: field 38
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_10.dissect(buffer, starts[38], packet, parent, lengths[38])
  if failure ~= nil then
    return nil, failure
  end

  -- Upper Price Limit 10: field 39
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_10.dissect(buffer, starts[39], packet, parent, lengths[39])
  if failure ~= nil then
    return nil, failure
  end

  -- Tick Size 11: field 40
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_11.dissect(buffer, starts[40], packet, parent, lengths[40])
  if failure ~= nil then
    return nil, failure
  end

  -- Upper Price Limit 11: field 41
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_11.dissect(buffer, starts[41], packet, parent, lengths[41])
  if failure ~= nil then
    return nil, failure
  end

  -- Tick Size 12: field 42
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_12.dissect(buffer, starts[42], packet, parent, lengths[42])
  if failure ~= nil then
    return nil, failure
  end

  -- Upper Price Limit 12: field 43
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_12.dissect(buffer, starts[43], packet, parent, lengths[43])
  if failure ~= nil then
    return nil, failure
  end

  -- Tick Size 13: field 44
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_13.dissect(buffer, starts[44], packet, parent, lengths[44])
  if failure ~= nil then
    return nil, failure
  end

  -- Upper Price Limit 13: field 45
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_13.dissect(buffer, starts[45], packet, parent, lengths[45])
  if failure ~= nil then
    return nil, failure
  end

  -- Tick Size 14: field 46
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_14.dissect(buffer, starts[46], packet, parent, lengths[46])
  if failure ~= nil then
    return nil, failure
  end

  -- Upper Price Limit 14: field 47
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_14.dissect(buffer, starts[47], packet, parent, lengths[47])
  if failure ~= nil then
    return nil, failure
  end

  -- Tick Size 15: field 48
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_15.dissect(buffer, starts[48], packet, parent, lengths[48])
  if failure ~= nil then
    return nil, failure
  end

  -- Upper Price Limit 15: field 49
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_15.dissect(buffer, starts[49], packet, parent, lengths[49])
  if failure ~= nil then
    return nil, failure
  end

  -- Tick Size 16: field 50
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_16.dissect(buffer, starts[50], packet, parent, lengths[50])
  if failure ~= nil then
    return nil, failure
  end

  -- Upper Price Limit 16: field 51
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_16.dissect(buffer, starts[51], packet, parent, lengths[51])
  if failure ~= nil then
    return nil, failure
  end

  -- Tick Size 17: field 52
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_17.dissect(buffer, starts[52], packet, parent, lengths[52])
  if failure ~= nil then
    return nil, failure
  end

  -- Upper Price Limit 17: field 53
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_17.dissect(buffer, starts[53], packet, parent, lengths[53])
  if failure ~= nil then
    return nil, failure
  end

  -- Tick Size 18: field 54
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_18.dissect(buffer, starts[54], packet, parent, lengths[54])
  if failure ~= nil then
    return nil, failure
  end

  -- Upper Price Limit 18: field 55
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_18.dissect(buffer, starts[55], packet, parent, lengths[55])
  if failure ~= nil then
    return nil, failure
  end

  -- Tick Size 19: field 56
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_19.dissect(buffer, starts[56], packet, parent, lengths[56])
  if failure ~= nil then
    return nil, failure
  end

  -- Upper Price Limit 19: field 57
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_19.dissect(buffer, starts[57], packet, parent, lengths[57])
  if failure ~= nil then
    return nil, failure
  end

  -- Tick Size 20: field 58
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_20.dissect(buffer, starts[58], packet, parent, lengths[58])
  if failure ~= nil then
    return nil, failure
  end

  -- Upper Price Limit 20: field 59
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.upper_price_limit_20.dissect(buffer, starts[59], packet, parent, lengths[59])
  if failure ~= nil then
    return nil, failure
  end

  -- Number of Decimal Digits: field 60
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.number_of_decimal_digits.dissect(buffer, starts[60], packet, parent, lengths[60])
  if failure ~= nil then
    return nil, failure
  end

  -- Unit of Quotation: field 61
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.unit_of_quotation.dissect(buffer, starts[61], packet, parent, lengths[61])
  if failure ~= nil then
    return nil, failure
  end

  -- Market Segment: field 62
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.market_segment.dissect(buffer, starts[62], packet, parent, lengths[62])
  if failure ~= nil then
    return nil, failure
  end

  -- Market Segment Supplement: field 63
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.market_segment_supplement.dissect(buffer, starts[63], packet, parent, lengths[63])
  if failure ~= nil then
    return nil, failure
  end

  -- Clearing Location: field 64
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.clearing_location.dissect(buffer, starts[64], packet, parent, lengths[64])
  if failure ~= nil then
    return nil, failure
  end

  -- Primary Market MIC Code: field 65
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.primary_market_mic_code.dissect(buffer, starts[65], packet, parent, lengths[65])
  if failure ~= nil then
    return nil, failure
  end

  -- Reporting Market: field 66
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.reporting_market.dissect(buffer, starts[66], packet, parent, lengths[66])
  if failure ~= nil then
    return nil, failure
  end

  -- Settlement Period: field 67
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.settlement_period.dissect(buffer, starts[67], packet, parent, lengths[67])
  if failure ~= nil then
    return nil, failure
  end

  -- Settlement Currency: field 68
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.settlement_currency.dissect(buffer, starts[68], packet, parent, lengths[68])
  if failure ~= nil then
    return nil, failure
  end

  -- Closed Book Indicator: field 69
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.closed_book_indicator.dissect(buffer, starts[69], packet, parent, lengths[69])
  if failure ~= nil then
    return nil, failure
  end

  -- Market Imbalance Indicator: field 70
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.market_imbalance_indicator.dissect(buffer, starts[70], packet, parent, lengths[70])
  if failure ~= nil then
    return nil, failure
  end

  -- CUM/ EX Indicator: field 71
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.cum_ex_indicator.dissect(buffer, starts[71], packet, parent, lengths[71])
  if failure ~= nil then
    return nil, failure
  end

  -- Minimum Iceberg Total Volume: field 72
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.minimum_iceberg_total_volume.dissect(buffer, starts[72], packet, parent, lengths[72])
  if failure ~= nil then
    return nil, failure
  end

  -- Minimum Iceberg Display Volume: field 73
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.minimum_iceberg_display_volume.dissect(buffer, starts[73], packet, parent, lengths[73])
  if failure ~= nil then
    return nil, failure
  end

  -- EMDI Incremental A - Unnetted: field 74
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_incremental_a_unnetted.dissect(buffer, starts[74], packet, parent, lengths[74])
  if failure ~= nil then
    return nil, failure
  end

  -- EMDI Incremental A – Unnetted Port: field 75
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_incremental_a_unnetted_port.dissect(buffer, starts[75], packet, parent, lengths[75])
  if failure ~= nil then
    return nil, failure
  end

  -- EMDI Incremental B – Unnetted: field 76
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_incremental_b_unnetted.dissect(buffer, starts[76], packet, parent, lengths[76])
  if failure ~= nil then
    return nil, failure
  end

  -- EMDI Incremental B – Unnetted Port: field 77
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_incremental_b_unnetted_port.dissect(buffer, starts[77], packet, parent, lengths[77])
  if failure ~= nil then
    return nil, failure
  end

  -- EMDI Snapshot A – Unnetted: field 78
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_snapshot_a_unnetted.dissect(buffer, starts[78], packet, parent, lengths[78])
  if failure ~= nil then
    return nil, failure
  end

  -- EMDI Snapshot A – Unnetted Port: field 79
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_snapshot_a_unnetted_port.dissect(buffer, starts[79], packet, parent, lengths[79])
  if failure ~= nil then
    return nil, failure
  end

  -- EMDI Snapshot B – Unnetted: field 80
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_snapshot_b_unnetted.dissect(buffer, starts[80], packet, parent, lengths[80])
  if failure ~= nil then
    return nil, failure
  end

  -- EMDI Snapshot B – Unnetted Port: field 81
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_snapshot_b_unnetted_port.dissect(buffer, starts[81], packet, parent, lengths[81])
  if failure ~= nil then
    return nil, failure
  end

  -- EMDI Market Depth – Unnetted: field 82
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_market_depth_unnetted.dissect(buffer, starts[82], packet, parent, lengths[82])
  if failure ~= nil then
    return nil, failure
  end

  -- EMDI Snapshot Recovery Time Interval - Unnetted: field 83
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_snapshot_recovery_time_interval_unnetted.dissect(buffer, starts[83], packet, parent, lengths[83])
  if failure ~= nil then
    return nil, failure
  end

  -- EMDI Address A - Netted: field 84
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_address_a_netted.dissect(buffer, starts[84], packet, parent, lengths[84])
  if failure ~= nil then
    return nil, failure
  end

  -- EMDI Port A – Netted: field 85
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_port_a_netted.dissect(buffer, starts[85], packet, parent, lengths[85])
  if failure ~= nil then
    return nil, failure
  end

  -- EMDI Address B - Netted: field 86
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_address_b_netted.dissect(buffer, starts[86], packet, parent, lengths[86])
  if failure ~= nil then
    return nil, failure
  end

  -- EMDI Port B – Netted: field 87
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_port_b_netted.dissect(buffer, starts[87], packet, parent, lengths[87])
  if failure ~= nil then
    return nil, failure
  end

  -- EMDI Market Depth – Netted: field 88
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_market_depth_netted.dissect(buffer, starts[88], packet, parent, lengths[88])
  if failure ~= nil then
    return nil, failure
  end

  -- EMDI Market Depth Time Interval - Netted: field 89
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_market_depth_time_interval_netted.dissect(buffer, starts[89], packet, parent, lengths[89])
  if failure ~= nil then
    return nil, failure
  end

  -- EMDI Recovery Time Interval - Netted: field 90
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.emdi_recovery_time_interval_netted.dissect(buffer, starts[90], packet, parent, lengths[90])
  if failure ~= nil then
    return nil, failure
  end

  -- EOBI Incremental A: field 91
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_incremental_a.dissect(buffer, starts[91], packet, parent, lengths[91])
  if failure ~= nil then
    return nil, failure
  end

  -- EOBI Incremental Port A: field 92
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_incremental_port_a.dissect(buffer, starts[92], packet, parent, lengths[92])
  if failure ~= nil then
    return nil, failure
  end

  -- EOBI Incremental B: field 93
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_incremental_b.dissect(buffer, starts[93], packet, parent, lengths[93])
  if failure ~= nil then
    return nil, failure
  end

  -- EOBI Incremental Port B: field 94
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_incremental_port_b.dissect(buffer, starts[94], packet, parent, lengths[94])
  if failure ~= nil then
    return nil, failure
  end

  -- EOBI Snapshot A: field 95
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_snapshot_a.dissect(buffer, starts[95], packet, parent, lengths[95])
  if failure ~= nil then
    return nil, failure
  end

  -- EOBI Snapshot Port A: field 96
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_snapshot_port_a.dissect(buffer, starts[96], packet, parent, lengths[96])
  if failure ~= nil then
    return nil, failure
  end

  -- EOBI Snapshot B: field 97
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_snapshot_b.dissect(buffer, starts[97], packet, parent, lengths[97])
  if failure ~= nil then
    return nil, failure
  end

  -- EOBI Snapshot Port B: field 98
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.eobi_snapshot_port_b.dissect(buffer, starts[98], packet, parent, lengths[98])
  if failure ~= nil then
    return nil, failure
  end

  -- Market Maker Member ID: field 99
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.market_maker_member_id.dissect(buffer, starts[99], packet, parent, lengths[99])
  if failure ~= nil then
    return nil, failure
  end

  -- Market Maker: field 100
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.market_maker.dissect(buffer, starts[100], packet, parent, lengths[100])
  if failure ~= nil then
    return nil, failure
  end

  -- Regulatory Liquid Instrument: field 101
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.regulatory_liquid_instrument.dissect(buffer, starts[101], packet, parent, lengths[101])
  if failure ~= nil then
    return nil, failure
  end

  -- Pre-Trade LIS Value: field 102
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.pretrade_lis_value.dissect(buffer, starts[102], packet, parent, lengths[102])
  if failure ~= nil then
    return nil, failure
  end

  -- Partition ID: field 103
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.partition_id.dissect(buffer, starts[103], packet, parent, lengths[103])
  if failure ~= nil then
    return nil, failure
  end

  -- Multi CCP-eligible: field 104
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.multi_ccpeligible.dissect(buffer, starts[104], packet, parent, lengths[104])
  if failure ~= nil then
    return nil, failure
  end

  -- Tick Size Band: field 105
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.tick_size_band.dissect(buffer, starts[105], packet, parent, lengths[105])
  if failure ~= nil then
    return nil, failure
  end

  -- Security Sub Type: field 106
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.security_sub_type.dissect(buffer, starts[106], packet, parent, lengths[106])
  if failure ~= nil then
    return nil, failure
  end

  -- Issue Date: field 107
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.issue_date.dissect(buffer, starts[107], packet, parent, lengths[107])
  if failure ~= nil then
    return nil, failure
  end

  -- Underlying: field 108
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.underlying.dissect(buffer, starts[108], packet, parent, lengths[108])
  if failure ~= nil then
    return nil, failure
  end

  -- Maturity Date: field 109
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.maturity_date.dissect(buffer, starts[109], packet, parent, lengths[109])
  if failure ~= nil then
    return nil, failure
  end

  -- Flat Indicator: field 110
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.flat_indicator.dissect(buffer, starts[110], packet, parent, lengths[110])
  if failure ~= nil then
    return nil, failure
  end

  -- Coupon Rate: field 111
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.coupon_rate.dissect(buffer, starts[111], packet, parent, lengths[111])
  if failure ~= nil then
    return nil, failure
  end

  -- Previous Coupon Payment Date: field 112
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.previous_coupon_payment_date.dissect(buffer, starts[112], packet, parent, lengths[112])
  if failure ~= nil then
    return nil, failure
  end

  -- Next Coupon Payment Date: field 113
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.next_coupon_payment_date.dissect(buffer, starts[113], packet, parent, lengths[113])
  if failure ~= nil then
    return nil, failure
  end

  -- Pool Factor: field 114
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.pool_factor.dissect(buffer, starts[114], packet, parent, lengths[114])
  if failure ~= nil then
    return nil, failure
  end

  -- Indexation Coefficient: field 115
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.indexation_coefficient.dissect(buffer, starts[115], packet, parent, lengths[115])
  if failure ~= nil then
    return nil, failure
  end

  -- Accrued Interest Calculation Method: field 116
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.accrued_interest_calculation_method.dissect(buffer, starts[116], packet, parent, lengths[116])
  if failure ~= nil then
    return nil, failure
  end

  -- Country Of Issue: field 117
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.country_of_issue.dissect(buffer, starts[117], packet, parent, lengths[117])
  if failure ~= nil then
    return nil, failure
  end

  -- Minimum Tradable Unit: field 118
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.minimum_tradable_unit.dissect(buffer, starts[118], packet, parent, lengths[118])
  if failure ~= nil then
    return nil, failure
  end

  -- In-Subscription: field 119
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.insubscription.dissect(buffer, starts[119], packet, parent, lengths[119])
  if failure ~= nil then
    return nil, failure
  end

  -- Strike Price: field 120
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.strike_price.dissect(buffer, starts[120], packet, parent, lengths[120])
  if failure ~= nil then
    return nil, failure
  end

  -- Minimum Order Quantity: field 121
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.minimum_order_quantity.dissect(buffer, starts[121], packet, parent, lengths[121])
  if failure ~= nil then
    return nil, failure
  end

  -- Off-Book Reporting Market: field 122
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.offbook_reporting_market.dissect(buffer, starts[122], packet, parent, lengths[122])
  if failure ~= nil then
    return nil, failure
  end

  -- Instrument Auction Type: field 123
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.instrument_auction_type.dissect(buffer, starts[123], packet, parent, lengths[123])
  if failure ~= nil then
    return nil, failure
  end

  -- Specialist Member ID: field 124
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.specialist_member_id.dissect(buffer, starts[124], packet, parent, lengths[124])
  if failure ~= nil then
    return nil, failure
  end

  -- Specialist: field 125
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.specialist.dissect(buffer, starts[125], packet, parent, lengths[125])
  if failure ~= nil then
    return nil, failure
  end

  -- Liquidity Provider User Group: field 126
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.liquidity_provider_user_group.dissect(buffer, starts[126], packet, parent, lengths[126])
  if failure ~= nil then
    return nil, failure
  end

  -- Specialist User Group: field 127
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.specialist_user_group.dissect(buffer, starts[127], packet, parent, lengths[127])
  if failure ~= nil then
    return nil, failure
  end

  -- Quoting Period Start: field 128
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.quoting_period_start.dissect(buffer, starts[128], packet, parent, lengths[128])
  if failure ~= nil then
    return nil, failure
  end

  -- Quoting Period End: field 129
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.quoting_period_end.dissect(buffer, starts[129], packet, parent, lengths[129])
  if failure ~= nil then
    return nil, failure
  end

  -- Currency: field 130
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.currency.dissect(buffer, starts[130], packet, parent, lengths[130])
  if failure ~= nil then
    return nil, failure
  end

  -- Warrant Type: field 131
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.warrant_type.dissect(buffer, starts[131], packet, parent, lengths[131])
  if failure ~= nil then
    return nil, failure
  end

  -- First Trading Date: field 132
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.first_trading_date.dissect(buffer, starts[132], packet, parent, lengths[132])
  if failure ~= nil then
    return nil, failure
  end

  -- Last Trading Date: field 133
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.last_trading_date.dissect(buffer, starts[133], packet, parent, lengths[133])
  if failure ~= nil then
    return nil, failure
  end

  -- Deposit Type: field 134
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.deposit_type.dissect(buffer, starts[134], packet, parent, lengths[134])
  if failure ~= nil then
    return nil, failure
  end

  -- Single Sided Quote Support: field 135
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.single_sided_quote_support.dissect(buffer, starts[135], packet, parent, lengths[135])
  if failure ~= nil then
    return nil, failure
  end

  -- Liquidity Class: field 136
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.liquidity_class.dissect(buffer, starts[136], packet, parent, lengths[136])
  if failure ~= nil then
    return nil, failure
  end

  -- Cover Indicator: field 137
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.cover_indicator.dissect(buffer, starts[137], packet, parent, lengths[137])
  if failure ~= nil then
    return nil, failure
  end

  -- VolatilityCorridorOpeningAuction: field 138
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.volatilitycorridoropeningauction.dissect(buffer, starts[138], packet, parent, lengths[138])
  if failure ~= nil then
    return nil, failure
  end

  -- VolatilityCorridorIntradayAuction: field 139
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.volatilitycorridorintradayauction.dissect(buffer, starts[139], packet, parent, lengths[139])
  if failure ~= nil then
    return nil, failure
  end

  -- VolatilityCorridorClosingAuction: field 140
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.volatilitycorridorclosingauction.dissect(buffer, starts[140], packet, parent, lengths[140])
  if failure ~= nil then
    return nil, failure
  end

  -- VolatilityCorridorContinuous: field 141
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.volatilitycorridorcontinuous.dissect(buffer, starts[141], packet, parent, lengths[141])
  if failure ~= nil then
    return nil, failure
  end

  -- disableOnBookTrading: field 142
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.disableonbooktrading.dissect(buffer, starts[142], packet, parent, lengths[142])
  if failure ~= nil then
    return nil, failure
  end

  -- Maximum Order Quantity: field 143
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.maximum_order_quantity.dissect(buffer, starts[143], packet, parent, lengths[143])
  if failure ~= nil then
    return nil, failure
  end

  -- Maximum Order Value: field 144
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.maximum_order_value.dissect(buffer, starts[144], packet, parent, lengths[144])
  if failure ~= nil then
    return nil, failure
  end

  -- Security Classification Value: field 145
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.security_classification_value.dissect(buffer, starts[145], packet, parent, lengths[145])
  if failure ~= nil then
    return nil, failure
  end

  -- MidpointTrading: field 146
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.midpointtrading.dissect(buffer, starts[146], packet, parent, lengths[146])
  if failure ~= nil then
    return nil, failure
  end

  -- Midpoint Execution Venue ID: field 147
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.midpoint_execution_venue_id.dissect(buffer, starts[147], packet, parent, lengths[147])
  if failure ~= nil then
    return nil, failure
  end

  -- FixedAbsVolaInterruptionLimit: field 148
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.fixedabsvolainterruptionlimit.dissect(buffer, starts[148], packet, parent, lengths[148])
  if failure ~= nil then
    return nil, failure
  end

  -- FloatAbsVolaInterruptionLimit: field 149
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.floatabsvolainterruptionlimit.dissect(buffer, starts[149], packet, parent, lengths[149])
  if failure ~= nil then
    return nil, failure
  end

  -- FixedPctVolaInterruptionLimit: field 150
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.fixedpctvolainterruptionlimit.dissect(buffer, starts[150], packet, parent, lengths[150])
  if failure ~= nil then
    return nil, failure
  end

  -- FloatPctVolaInterruptionLimit: field 151
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.floatpctvolainterruptionlimit.dissect(buffer, starts[151], packet, parent, lengths[151])
  if failure ~= nil then
    return nil, failure
  end

  -- Cross Match Instruction Default: field 152
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.cross_match_instruction_default.dissect(buffer, starts[152], packet, parent, lengths[152])
  if failure ~= nil then
    return nil, failure
  end

  -- Volatility Corridor Retail Auction: field 153
  index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.volatility_corridor_retail_auction.dissect(buffer, starts[153], packet, parent, lengths[153])
  if failure ~= nil then
    return nil, failure
  end

  return #bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current + 1
end

-- Dissect: Instrument
bcpp_xetraprague_tradableinstruments_csv_v15_0.record_instrument.dissect = function(buffer, offset, packet, parent)
  local element = parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.record_instrument, buffer(), "Instrument", "Instrument")
  return bcpp_xetraprague_tradableinstruments_csv_v15_0.record_instrument.fields(buffer, offset, packet, element)
end


-----------------------------------------------------------------------
-- Protocol Lines
-----------------------------------------------------------------------

-- The text between a line's fields, its Packet rule's Delimiter: ";"
bcpp_xetraprague_tradableinstruments_csv_v15_0.delimiter = ";"

-- The character ending a line, its Packet rule's Terminator: 10
bcpp_xetraprague_tradableinstruments_csv_v15_0.terminator = "\010"

-- The layouts a file states in its header, in model order: the header lines each states
bcpp_xetraprague_tradableinstruments_csv_v15_0.variants = {
  {
    name = "Instrument.v15.0",
    headers = { "Product Status;Instrument Status;Instrument;ISIN;Product ID;Instrument ID;WKN;Mnemonic;MIC Code;CCP eligible Code;Trading Model Type;Product Assignment Group;Product Assignment Group Description;Designated Sponsor Member ID;Designated Sponsor;Price Range Value;Price Range Percentage;Minimum Quote Size;Instrument Type;Tick Size 1;Upper Price Limit Max;Tick Size 2;Upper Price Limit 2;Tick Size 3;Upper Price Limit 3;Tick Size 4;Upper Price Limit 4;Tick Size 5;Upper Price Limit 5;Tick Size 6;Upper Price Limit 6;Tick Size 7;Upper Price Limit 7;Tick Size 8;Upper Price Limit 8;Tick Size 9;Upper Price Limit 9;Tick Size 10;Upper Price Limit 10;Tick Size 11;Upper Price Limit 11;Tick Size 12;Upper Price Limit 12;Tick Size 13;Upper Price Limit 13;Tick Size 14;Upper Price Limit 14;Tick Size 15;Upper Price Limit 15;Tick Size 16;Upper Price Limit 16;Tick Size 17;Upper Price Limit 17;Tick Size 18;Upper Price Limit 18;Tick Size 19;Upper Price Limit 19;Tick Size 20;Upper Price Limit 20;Number of Decimal Digits;Unit of Quotation;Market Segment;Market Segment Supplement;Clearing Location;Primary Market MIC Code;Reporting Market;Settlement Period;Settlement Currency;Closed Book Indicator;Market Imbalance Indicator;CUM/ EX Indicator;Minimum Iceberg Total Volume;Minimum Iceberg Display Volume;EMDI Incremental A - Unnetted;EMDI Incremental A – Unnetted Port;EMDI Incremental B – Unnetted;EMDI Incremental B – Unnetted Port;EMDI Snapshot A – Unnetted;EMDI Snapshot A – Unnetted Port;EMDI Snapshot B – Unnetted;EMDI Snapshot B – Unnetted Port;EMDI Market Depth – Unnetted;EMDI Snapshot Recovery Time Interval - Unnetted;EMDI Address A - Netted;EMDI Port A – Netted;EMDI Address B - Netted;EMDI Port B – Netted;EMDI Market Depth – Netted;EMDI Market Depth Time Interval - Netted;EMDI Recovery Time Interval - Netted;EOBI Incremental A;EOBI Incremental Port A;EOBI Incremental B;EOBI Incremental Port B;EOBI Snapshot A;EOBI Snapshot Port A;EOBI Snapshot B;EOBI Snapshot Port B;Market Maker Member ID;Market Maker;Regulatory Liquid Instrument;Pre-Trade LIS Value;Partition ID;Multi CCP-eligible;Tick Size Band;Security Sub Type;Issue Date;Underlying;Maturity Date;Flat Indicator;Coupon Rate;Previous Coupon Payment Date;Next Coupon Payment Date;Pool Factor;Indexation Coefficient;Accrued Interest Calculation Method;Country Of Issue;Minimum Tradable Unit;In-Subscription;Strike Price;Minimum Order Quantity;Off-Book Reporting Market;Instrument Auction Type;Specialist Member ID;Specialist;Liquidity Provider User Group;Specialist User Group;Quoting Period Start;Quoting Period End;Currency;Warrant Type;First Trading Date;Last Trading Date;Deposit Type;Single Sided Quote Support;Liquidity Class;Cover Indicator;VolatilityCorridorOpeningAuction;VolatilityCorridorIntradayAuction;VolatilityCorridorClosingAuction;VolatilityCorridorContinuous;disableOnBookTrading;Maximum Order Quantity;Maximum Order Value;Security Classification Value;MidpointTrading;Midpoint Execution Venue ID;FixedAbsVolaInterruptionLimit;FloatAbsVolaInterruptionLimit;FixedPctVolaInterruptionLimit;FloatPctVolaInterruptionLimit;Cross Match Instruction Default;Volatility Corridor Retail Auction" },
  },
}

-- The layout the file's lines are read by: the one its file handler found, the first where none did
bcpp_xetraprague_tradableinstruments_csv_v15_0.variant = function()
  if bcpp_xetraprague_tradableinstruments_csv_v15_0.file == nil or bcpp_xetraprague_tradableinstruments_csv_v15_0.file.variant == nil then
    return 1
  end
  return bcpp_xetraprague_tradableinstruments_csv_v15_0.file.variant
end

-- A header line: its layout, and its columns
bcpp_xetraprague_tradableinstruments_csv_v15_0.header = function(buffer, packet, parent, variant)
  packet.cols.info = "Header Row"
  local name = bcpp_xetraprague_tradableinstruments_csv_v15_0.variants[variant].name
  local item = parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.header_row, buffer(), name, "Header Row: " .. name)
  local starts, lengths = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.split(0, bcpp_xetraprague_tradableinstruments_csv_v15_0.delimiter)
  for index = 1, #starts do
    local range = buffer(starts[index], lengths[index])
    item:add(range, "Column " .. index .. ": " .. range:string(ENC_ASCII))
  end
end

-- A line the layout does not read, and why: its fields, as they are
bcpp_xetraprague_tradableinstruments_csv_v15_0.outside = function(buffer, packet, parent, reason)
  packet.cols.info = "Line Outside Layout"
  local item = parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.fields.line_outside_layout, buffer(), reason, "Line Outside Layout: " .. reason)
  item:add_proto_expert_info(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.experts.line_outside_layout, reason)
  local starts, lengths = bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.split(0, bcpp_xetraprague_tradableinstruments_csv_v15_0.delimiter)
  for index = 1, #starts do
    local range = buffer(starts[index], lengths[index])
    item:add(range, "Field " .. index .. ": " .. range:string(ENC_ASCII))
  end
end

-- Is a line one of the layout's header lines?
bcpp_xetraprague_tradableinstruments_csv_v15_0.headed = function(line, variant)
  for index, header in ipairs(bcpp_xetraprague_tradableinstruments_csv_v15_0.variants[variant].headers) do
    if line == header then
      return true
    end
  end
  return false
end

-- Does a line read as the layout's: a header line, or Instrument?
bcpp_xetraprague_tradableinstruments_csv_v15_0.reads = function(buffer, packet, line)
  bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current = line
  local variant = bcpp_xetraprague_tradableinstruments_csv_v15_0.variant()
  if bcpp_xetraprague_tradableinstruments_csv_v15_0.headed(line, variant) then
    return true
  end
  local index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.record_instrument.fields(buffer, 0, packet, nil)
  return failure == nil
end

-- Dissect a line: a header line, or Instrument, or a line outside the layout
bcpp_xetraprague_tradableinstruments_csv_v15_0.line = function(buffer, packet, parent)
  local line = buffer:raw()
  bcpp_xetraprague_tradableinstruments_csv_v15_0.lines.current = line
  local variant = bcpp_xetraprague_tradableinstruments_csv_v15_0.variant()
  if bcpp_xetraprague_tradableinstruments_csv_v15_0.headed(line, variant) then
    return bcpp_xetraprague_tradableinstruments_csv_v15_0.header(buffer, packet, parent, variant)
  end

  -- read first with no tree, so a line the layout does not read is shown whole
  local index, failure = bcpp_xetraprague_tradableinstruments_csv_v15_0.record_instrument.fields(buffer, 0, packet, nil)
  if failure ~= nil then
    return bcpp_xetraprague_tradableinstruments_csv_v15_0.outside(buffer, packet, parent, failure)
  end

  packet.cols.info = "Instrument"
  bcpp_xetraprague_tradableinstruments_csv_v15_0.record_instrument.dissect(buffer, 0, packet, parent)
end
-- Dissect Bcpp XetraPrague TradableInstruments Csv 15.0
function omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.dissector(buffer, packet, parent)
  packet.cols.protocol = omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.name

  local protocol = parent:add(omi_bcpp_xetraprague_tradableinstruments_csv_v15_0, buffer(), omi_bcpp_xetraprague_tradableinstruments_csv_v15_0.description, "(" .. buffer:len() .. " Bytes)")
  return bcpp_xetraprague_tradableinstruments_csv_v15_0.line(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- File Lines
-----------------------------------------------------------------------

-- A file's line, the one at an offset or with none the next, to the terminator: its offset, its text,
-- and its frame's time. The file is read a block at a time, the block kept in the capture's private
-- table; a line read again reads a block of its own
bcpp_xetraprague_tradableinstruments_csv_v15_0.read = function(file, capture, offset)
  local block = capture.private_table
  if offset ~= nil then
    file:seek("set", offset)
    block = { data = "", at = 1, offset = offset }
  elseif block.data == nil then
    block.data = ""
    block.at = 1
    block.offset = 0
  end
  local start = nil
  local line = nil
  while line == nil do
    local ends = string.find(block.data, bcpp_xetraprague_tradableinstruments_csv_v15_0.terminator, block.at, true)
    if ends ~= nil then
      start = block.offset + block.at - 1
      line = string.sub(block.data, block.at, ends - 1)
      block.at = ends + #bcpp_xetraprague_tradableinstruments_csv_v15_0.terminator
    else
      local more = file:read(65536)
      if more == nil or #more == 0 then
        if block.at > #block.data then
          return nil
        end
        start = block.offset + block.at - 1
        line = string.sub(block.data, block.at)
        block.at = #block.data + 1
      else
        block.offset = block.offset + block.at - 1
        block.data = string.sub(block.data, block.at) .. more
        block.at = 1
      end
    end
  end
  -- the record states no time a line is split to, so its frame has none
  return start, line
end

-----------------------------------------------------------------------
-- File Handler
-----------------------------------------------------------------------

-- File handler state
bcpp_xetraprague_tradableinstruments_csv_v15_0.file = {}

-- Exported pdu tags each frame starts with: the dissector it is for, then the end of the tags
bcpp_xetraprague_tradableinstruments_csv_v15_0.file.prefix = "\000\012\000\052omi.bcpp.xetraprague.tradableinstruments.csv.v15.0\000\000\000\000\000\000"

-- The text a file of each layout starts with
bcpp_xetraprague_tradableinstruments_csv_v15_0.file.signatures = {
  "Product Status;Instrument Status;Instrument;ISIN;Product ID;Instrument ID;WKN;Mnemonic;MIC Code;CCP eligible Code;Trading Model Type;Product Assignment Group;Product Assignment Group Description;Designated Sponsor Member ID;Designated Sponsor;Price Range Value;Price Range Percentage;Minimum Quote Size;Instrument Type;Tick Size 1;Upper Price Limit Max;Tick Size 2;Upper Price Limit 2;Tick Size 3;Upper Price Limit 3;Tick Size 4;Upper Price Limit 4;Tick Size 5;Upper Price Limit 5;Tick Size 6;Upper Price Limit 6;Tick Size 7;Upper Price Limit 7;Tick Size 8;Upper Price Limit 8;Tick Size 9;Upper Price Limit 9;Tick Size 10;Upper Price Limit 10;Tick Size 11;Upper Price Limit 11;Tick Size 12;Upper Price Limit 12;Tick Size 13;Upper Price Limit 13;Tick Size 14;Upper Price Limit 14;Tick Size 15;Upper Price Limit 15;Tick Size 16;Upper Price Limit 16;Tick Size 17;Upper Price Limit 17;Tick Size 18;Upper Price Limit 18;Tick Size 19;Upper Price Limit 19;Tick Size 20;Upper Price Limit 20;Number of Decimal Digits;Unit of Quotation;Market Segment;Market Segment Supplement;Clearing Location;Primary Market MIC Code;Reporting Market;Settlement Period;Settlement Currency;Closed Book Indicator;Market Imbalance Indicator;CUM/ EX Indicator;Minimum Iceberg Total Volume;Minimum Iceberg Display Volume;EMDI Incremental A - Unnetted;EMDI Incremental A – Unnetted Port;EMDI Incremental B – Unnetted;EMDI Incremental B – Unnetted Port;EMDI Snapshot A – Unnetted;EMDI Snapshot A – Unnetted Port;EMDI Snapshot B – Unnetted;EMDI Snapshot B – Unnetted Port;EMDI Market Depth – Unnetted;EMDI Snapshot Recovery Time Interval - Unnetted;EMDI Address A - Netted;EMDI Port A – Netted;EMDI Address B - Netted;EMDI Port B – Netted;EMDI Market Depth – Netted;EMDI Market Depth Time Interval - Netted;EMDI Recovery Time Interval - Netted;EOBI Incremental A;EOBI Incremental Port A;EOBI Incremental B;EOBI Incremental Port B;EOBI Snapshot A;EOBI Snapshot Port A;EOBI Snapshot B;EOBI Snapshot Port B;Market Maker Member ID;Market Maker;Regulatory Liquid Instrument;Pre-Trade LIS Value;Partition ID;Multi CCP-eligible;Tick Size Band;Security Sub Type;Issue Date;Underlying;Maturity Date;Flat Indicator;Coupon Rate;Previous Coupon Payment Date;Next Coupon Payment Date;Pool Factor;Indexation Coefficient;Accrued Interest Calculation Method;Country Of Issue;Minimum Tradable Unit;In-Subscription;Strike Price;Minimum Order Quantity;Off-Book Reporting Market;Instrument Auction Type;Specialist Member ID;Specialist;Liquidity Provider User Group;Specialist User Group;Quoting Period Start;Quoting Period End;Currency;Warrant Type;First Trading Date;Last Trading Date;Deposit Type;Single Sided Quote Support;Liquidity Class;Cover Indicator;VolatilityCorridorOpeningAuction;VolatilityCorridorIntradayAuction;VolatilityCorridorClosingAuction;VolatilityCorridorContinuous;disableOnBookTrading;Maximum Order Quantity;Maximum Order Value;Security Classification Value;MidpointTrading;Midpoint Execution Venue ID;FixedAbsVolaInterruptionLimit;FloatAbsVolaInterruptionLimit;FixedPctVolaInterruptionLimit;FloatPctVolaInterruptionLimit;Cross Match Instruction Default;Volatility Corridor Retail Auction\010",
}

-- The layout a file's first bytes are the signature of, or nil for a file of no layout
bcpp_xetraprague_tradableinstruments_csv_v15_0.file.layout = function(file)
  local first = file:read(3159)
  if first == nil then
    return nil
  end
  for index, signature in ipairs(bcpp_xetraprague_tradableinstruments_csv_v15_0.file.signatures) do
    if first:sub(1, #signature) == signature then
      return index
    end
  end
  return nil
end

-- A record read into a frame, the one at an offset or with none the next: its offset, nil at the end of the file
bcpp_xetraprague_tradableinstruments_csv_v15_0.file.frame = function(file, capture, frame, offset)
  local at, data, seconds, nanoseconds = bcpp_xetraprague_tradableinstruments_csv_v15_0.read(file, capture, offset)
  if at == nil then
    return nil
  end
  data = bcpp_xetraprague_tradableinstruments_csv_v15_0.file.prefix .. data
  frame.rec_type = wtap_rec_types.PACKET
  frame.captured_length = #data
  frame.original_length = #data
  frame.flags = wtap_presence_flags.CAP_LEN
  if seconds ~= nil then
    frame.time = NSTime(seconds, nanoseconds)
    frame.flags = wtap_presence_flags.TS + wtap_presence_flags.CAP_LEN
  end
  frame.data = data
  return at
end

-- Bcpp XetraPrague TradableInstruments Csv 15.0 (Omi) file handler: a magic number reader, its signatures the magic
bcpp_xetraprague_tradableinstruments_csv_v15_0.file.handler = FileHandler.new("Bcpp XetraPrague TradableInstruments Csv 15.0 (Omi)", "omi_bcpp_xetraprague_tradableinstruments_csv_v15_0", "Bcpp XetraPrague TradableInstruments Csv 15.0 (Omi) file", "rm")

-- A file of a layout is this protocol's; read from its start, so its first line is the first frame
bcpp_xetraprague_tradableinstruments_csv_v15_0.file.handler.read_open = function(file, capture)
  local layout = bcpp_xetraprague_tradableinstruments_csv_v15_0.file.layout(file)
  if layout == nil then
    return false
  end
  bcpp_xetraprague_tradableinstruments_csv_v15_0.file.variant = layout
  file:seek("set", 0)
  capture.private_table = {}
  capture.encap = wtap_encaps.WIRESHARK_UPPER_PDU
  capture.time_precision = wtap_tsprecs.NSEC
  return true
end

-- The next record, returning its offset in the file
bcpp_xetraprague_tradableinstruments_csv_v15_0.file.handler.read = function(file, capture, frame)
  local offset = bcpp_xetraprague_tradableinstruments_csv_v15_0.file.frame(file, capture, frame, nil)
  if offset == nil then
    return false
  end
  return offset
end

-- The record at an offset read before
bcpp_xetraprague_tradableinstruments_csv_v15_0.file.handler.seek_read = function(file, capture, frame, offset)
  return bcpp_xetraprague_tradableinstruments_csv_v15_0.file.frame(file, capture, frame, offset) ~= nil
end

-- Nothing is held open beyond the file Wireshark closes
bcpp_xetraprague_tradableinstruments_csv_v15_0.file.handler.read_close = function(file, capture)
  return true
end

bcpp_xetraprague_tradableinstruments_csv_v15_0.file.handler.seq_read_close = function(file, capture)
  return true
end

-- Register Bcpp XetraPrague TradableInstruments Csv 15.0 (Omi) files
register_filehandler(bcpp_xetraprague_tradableinstruments_csv_v15_0.file.handler)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Prague Stock Exchange
--   Version: 15.0
--   Date: Monday, August 31, 2026
--   Specification: interface-description-xetra-reference-data-file.pdf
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
