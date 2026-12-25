-----------------------------------------------------------------------
-- Ice IceDataServices PremiumReference Csv v2026.10.12 Lua Wireshark Dissector
--
-- Protocol:
--   Organization: Intercontinental Exchange
--   Version: 2026.10.12
--   Publication: Monday, October 12, 2026
--   Model: Ice.IceDataServices.PremiumReference.Csv.v2026.10.12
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

-- Ice IceDataServices PremiumReference Csv 2026.10.12 Protocol
local omi_ice_icedataservices_premiumreference_csv_v2026_10_12 = Proto("Omi.Ice.IceDataServices.PremiumReference.Csv.v2026.10.12", "Ice IceDataServices PremiumReference Csv 2026.10.12")

-- Protocol table
local ice_icedataservices_premiumreference_csv_v2026_10_12 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Ice IceDataServices PremiumReference Csv 2026.10.12 Fields
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.record_record_tr = ProtoField.new("Record TR", "ice.icedataservices.premiumreference.csv.v2026.10.12.record.recordtr", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.record_record_asrdp = ProtoField.new("Record ASRDP", "ice.icedataservices.premiumreference.csv.v2026.10.12.record.recordasrdp", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.record_type = ProtoField.new("Record Type", "ice.icedataservices.premiumreference.csv.v2026.10.12.recordtype", ftypes.STRING, nil, nil, nil, "The table a line belongs to")
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.enumsrcid = ProtoField.new("ENUM.SRC.ID", "ice.icedataservices.premiumreference.csv.v2026.10.12.enumsrcid", ftypes.INT64, nil, nil, nil, "Wire Protocol source ID.")
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.symbolticker = ProtoField.new("SYMBOL.TICKER", "ice.icedataservices.premiumreference.csv.v2026.10.12.symbolticker", ftypes.STRING, nil, nil, nil, "Wire Protocol symbol")
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.variableticksize = ProtoField.new("VARIABLE.TICK.SIZE", "ice.icedataservices.premiumreference.csv.v2026.10.12.variableticksize", ftypes.STRING, nil, nil, nil, "Tick size regime, for use on sources that support variable tick sizes. Sent as a space-delimited array of alternate tick sizes and upper limits, with the upper limit omitted for the highest tick size band. Example: 0.001 10 0.005 50 0.01 100 0.05")
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.variableticksize_alt = ProtoField.new("VARIABLE.TICK.SIZE_ALT", "ice.icedataservices.premiumreference.csv.v2026.10.12.variableticksize_alt", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.lotsize = ProtoField.new("LOT.SIZE", "ice.icedataservices.premiumreference.csv.v2026.10.12.lotsize", ftypes.INT64, nil, nil, nil, "The instrument's lot size")
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.oddlotsize = ProtoField.new("ODD.LOT.SIZE", "ice.icedataservices.premiumreference.csv.v2026.10.12.oddlotsize", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.blocklotsize = ProtoField.new("BLOCK.LOT.SIZE", "ice.icedataservices.premiumreference.csv.v2026.10.12.blocklotsize", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.blocktradecriteriasize = ProtoField.new("BLOCK.TRADE.CRITERIA.SIZE", "ice.icedataservices.premiumreference.csv.v2026.10.12.blocktradecriteriasize", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.variablelotsize = ProtoField.new("VARIABLE.LOT.SIZE", "ice.icedataservices.premiumreference.csv.v2026.10.12.variablelotsize", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.minordersize = ProtoField.new("MIN.ORDER.SIZE", "ice.icedataservices.premiumreference.csv.v2026.10.12.minordersize", ftypes.INT64, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.mintradesize = ProtoField.new("MIN.TRADE.SIZE", "ice.icedataservices.premiumreference.csv.v2026.10.12.mintradesize", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.minblocktradesize = ProtoField.new("MIN.BLOCK.TRADE.SIZE", "ice.icedataservices.premiumreference.csv.v2026.10.12.minblocktradesize", ftypes.INT64, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.lotincrement = ProtoField.new("LOT.INCREMENT", "ice.icedataservices.premiumreference.csv.v2026.10.12.lotincrement", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.maxtradesize = ProtoField.new("MAX.TRADE.SIZE", "ice.icedataservices.premiumreference.csv.v2026.10.12.maxtradesize", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.crossmaxqty = ProtoField.new("CROSS.MAX.QTY", "ice.icedataservices.premiumreference.csv.v2026.10.12.crossmaxqty", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.contractsize = ProtoField.new("CONTRACT.SIZE", "ice.icedataservices.premiumreference.csv.v2026.10.12.contractsize", ftypes.DOUBLE, nil, nil, nil, "The instrument's contract size")
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.blockquantityincrement = ProtoField.new("BLOCK.QUANTITY.INCREMENT", "ice.icedataservices.premiumreference.csv.v2026.10.12.blockquantityincrement", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.blocktradecriteriavalue = ProtoField.new("BLOCK.TRADE.CRITERIA.VALUE", "ice.icedataservices.premiumreference.csv.v2026.10.12.blocktradecriteriavalue", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.icebergorderminexecutablesize = ProtoField.new("ICEBERG.ORDER.MIN.EXECUTABLE.SIZE", "ice.icedataservices.premiumreference.csv.v2026.10.12.icebergorderminexecutablesize", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.maxordersize = ProtoField.new("MAX.ORDER.SIZE", "ice.icedataservices.premiumreference.csv.v2026.10.12.maxordersize", ftypes.INT64, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.contractunits = ProtoField.new("CONTRACT.UNITS", "ice.icedataservices.premiumreference.csv.v2026.10.12.contractunits", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.enumcontractunits = ProtoField.new("ENUM.CONTRACT.UNITS", "ice.icedataservices.premiumreference.csv.v2026.10.12.enumcontractunits", ftypes.INT64, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.contractsizelocal = ProtoField.new("CONTRACT.SIZE.LOCAL", "ice.icedataservices.premiumreference.csv.v2026.10.12.contractsizelocal", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.enumcontractunitslocal = ProtoField.new("ENUM.CONTRACT.UNITS.LOCAL", "ice.icedataservices.premiumreference.csv.v2026.10.12.enumcontractunitslocal", ftypes.INT64, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.multiplier = ProtoField.new("MULTIPLIER", "ice.icedataservices.premiumreference.csv.v2026.10.12.multiplier", ftypes.DOUBLE, nil, nil, nil, "Option Multiplier is the factor at which the option premium and option strike price is multiplied.")
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.liquidityprovider = ProtoField.new("LIQUIDITY.PROVIDER", "ice.icedataservices.premiumreference.csv.v2026.10.12.liquidityprovider", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.rfqanonymity = ProtoField.new("RFQ.ANONYMITY", "ice.icedataservices.premiumreference.csv.v2026.10.12.rfqanonymity", ftypes.INT64, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.rfqdomain = ProtoField.new("RFQ.DOMAIN", "ice.icedataservices.premiumreference.csv.v2026.10.12.rfqdomain", ftypes.INT64, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.rfqmaxpercentspread = ProtoField.new("RFQ.MAX.PERCENT.SPREAD", "ice.icedataservices.premiumreference.csv.v2026.10.12.rfqmaxpercentspread", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.rfqmaxquantity = ProtoField.new("RFQ.MAX.QUANTITY", "ice.icedataservices.premiumreference.csv.v2026.10.12.rfqmaxquantity", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.rfqminquantity = ProtoField.new("RFQ.MIN.QUANTITY", "ice.icedataservices.premiumreference.csv.v2026.10.12.rfqminquantity", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.blockindicator = ProtoField.new("BLOCK.INDICATOR", "ice.icedataservices.premiumreference.csv.v2026.10.12.blockindicator", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.darkorderbook = ProtoField.new("DARK.ORDERBOOK", "ice.icedataservices.premiumreference.csv.v2026.10.12.darkorderbook", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.daytradingind = ProtoField.new("DAY.TRADING.IND", "ice.icedataservices.premiumreference.csv.v2026.10.12.daytradingind", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.fixingindicator = ProtoField.new("FIXING.INDICATOR", "ice.icedataservices.premiumreference.csv.v2026.10.12.fixingindicator", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.lottypeind = ProtoField.new("LOT.TYPE.IND", "ice.icedataservices.premiumreference.csv.v2026.10.12.lottypeind", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.fractionalind = ProtoField.new("FRACTIONAL.IND", "ice.icedataservices.premiumreference.csv.v2026.10.12.fractionalind", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.fxadjustmentfactor = ProtoField.new("FX.ADJUSTMENT.FACTOR", "ice.icedataservices.premiumreference.csv.v2026.10.12.fxadjustmentfactor", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.tickvalue = ProtoField.new("TICK.VALUE", "ice.icedataservices.premiumreference.csv.v2026.10.12.tickvalue", ftypes.DOUBLE, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.firstsettlementdate = ProtoField.new("FIRST.SETTLEMENT.DATE", "ice.icedataservices.premiumreference.csv.v2026.10.12.firstsettlementdate", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.settleind = ProtoField.new("SETTLE.IND", "ice.icedataservices.premiumreference.csv.v2026.10.12.settleind", ftypes.INT64, nil, nil, nil, "The instrument's settlement indicator (codes undocumented)")
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.secondsettlementdate = ProtoField.new("SECOND.SETTLEMENT.DATE", "ice.icedataservices.premiumreference.csv.v2026.10.12.secondsettlementdate", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.finalsettledate = ProtoField.new("FINAL.SETTLE.DATE", "ice.icedataservices.premiumreference.csv.v2026.10.12.finalsettledate", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.settlementcycle = ProtoField.new("SETTLEMENT.CYCLE", "ice.icedataservices.premiumreference.csv.v2026.10.12.settlementcycle", ftypes.INT64, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.expirationcycle = ProtoField.new("EXPIRATION.CYCLE", "ice.icedataservices.premiumreference.csv.v2026.10.12.expirationcycle", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.deliverydate = ProtoField.new("DELIVERY.DATE", "ice.icedataservices.premiumreference.csv.v2026.10.12.deliverydate", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.deliverystartdate = ProtoField.new("DELIVERY.START.DATE", "ice.icedataservices.premiumreference.csv.v2026.10.12.deliverystartdate", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.deliveryenddate = ProtoField.new("DELIVERY.END.DATE", "ice.icedataservices.premiumreference.csv.v2026.10.12.deliveryenddate", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.exchdaycode = ProtoField.new("EXCH.DAY.CODE", "ice.icedataservices.premiumreference.csv.v2026.10.12.exchdaycode", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.exchweekcode = ProtoField.new("EXCH.WEEK.CODE", "ice.icedataservices.premiumreference.csv.v2026.10.12.exchweekcode", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.exchmonthcode = ProtoField.new("EXCH.MONTH.CODE", "ice.icedataservices.premiumreference.csv.v2026.10.12.exchmonthcode", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.exchyearcode = ProtoField.new("EXCH.YEAR.CODE", "ice.icedataservices.premiumreference.csv.v2026.10.12.exchyearcode", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.enumlocationdelivery = ProtoField.new("ENUM.LOCATION.DELIVERY", "ice.icedataservices.premiumreference.csv.v2026.10.12.enumlocationdelivery", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.margineligibleind = ProtoField.new("MARGIN.ELIGIBLE.IND", "ice.icedataservices.premiumreference.csv.v2026.10.12.margineligibleind", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.moneyness = ProtoField.new("MONEYNESS", "ice.icedataservices.premiumreference.csv.v2026.10.12.moneyness", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.issuedamount = ProtoField.new("ISSUED.AMOUNT", "ice.icedataservices.premiumreference.csv.v2026.10.12.issuedamount", ftypes.INT64, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.benchmarkterm = ProtoField.new("BENCHMARK.TERM", "ice.icedataservices.premiumreference.csv.v2026.10.12.benchmarkterm", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.performanceperiod = ProtoField.new("PERFORMANCE.PERIOD", "ice.icedataservices.premiumreference.csv.v2026.10.12.performanceperiod", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.dayscurrentcouponperiod = ProtoField.new("DAYS.CURRENT.COUPON.PERIOD", "ice.icedataservices.premiumreference.csv.v2026.10.12.dayscurrentcouponperiod", ftypes.INT64, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.conversionratiostring = ProtoField.new("CONVERSION.RATIO.STRING", "ice.icedataservices.premiumreference.csv.v2026.10.12.conversionratiostring", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.enumstrategytype = ProtoField.new("ENUM.STRATEGY.TYPE", "ice.icedataservices.premiumreference.csv.v2026.10.12.enumstrategytype", ftypes.INT64, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.strategylegslocalcode = ProtoField.new("STRATEGY.LEGS.LOCAL.CODE", "ice.icedataservices.premiumreference.csv.v2026.10.12.strategylegslocalcode", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.strategylegslocalcode2 = ProtoField.new("STRATEGY.LEGS.LOCAL.CODE2", "ice.icedataservices.premiumreference.csv.v2026.10.12.strategylegslocalcode2", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.strategylegsmic = ProtoField.new("STRATEGY.LEGS.MIC", "ice.icedataservices.premiumreference.csv.v2026.10.12.strategylegsmic", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.strategylegsproductroot = ProtoField.new("STRATEGY.LEGS.PRODUCT.ROOT", "ice.icedataservices.premiumreference.csv.v2026.10.12.strategylegsproductroot", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.strategyreverselegindicator = ProtoField.new("STRATEGY.REVERSE.LEG.INDICATOR", "ice.icedataservices.premiumreference.csv.v2026.10.12.strategyreverselegindicator", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.strategytype = ProtoField.new("STRATEGY.TYPE", "ice.icedataservices.premiumreference.csv.v2026.10.12.strategytype", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.margininitialcash = ProtoField.new("MARGIN.INITIAL.CASH", "ice.icedataservices.premiumreference.csv.v2026.10.12.margininitialcash", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.marginmaintenancecash = ProtoField.new("MARGIN.MAINTENANCE.CASH", "ice.icedataservices.premiumreference.csv.v2026.10.12.marginmaintenancecash", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.isdatradedefinition = ProtoField.new("ISDA.TRADE.DEFINITION", "ice.icedataservices.premiumreference.csv.v2026.10.12.isdatradedefinition", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.restructuringtype = ProtoField.new("RESTRUCTURING.TYPE", "ice.icedataservices.premiumreference.csv.v2026.10.12.restructuringtype", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.locationdelivery = ProtoField.new("LOCATION.DELIVERY", "ice.icedataservices.premiumreference.csv.v2026.10.12.locationdelivery", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.firstnoticedate = ProtoField.new("FIRST.NOTICE.DATE", "ice.icedataservices.premiumreference.csv.v2026.10.12.firstnoticedate", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.lastnoticedate = ProtoField.new("LAST.NOTICE.DATE", "ice.icedataservices.premiumreference.csv.v2026.10.12.lastnoticedate", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.disseminationflag = ProtoField.new("DISSEMINATION.FLAG", "ice.icedataservices.premiumreference.csv.v2026.10.12.disseminationflag", ftypes.STRING, nil, nil)
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.property = ProtoField.new("Property", "ice.icedataservices.premiumreference.csv.v2026.10.12.property", ftypes.STRING, nil, nil, nil, "A ##name=value line of a file's header: a value the file states before its data")
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.property_name = ProtoField.new("Property Name", "ice.icedataservices.premiumreference.csv.v2026.10.12.propertyname", ftypes.STRING, nil, nil, nil, "The name of a ##name=value header line")
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.property_value = ProtoField.new("Property Value", "ice.icedataservices.premiumreference.csv.v2026.10.12.propertyvalue", ftypes.STRING, nil, nil, nil, "The value of a ##name=value header line")
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.layout = ProtoField.new("Layout", "ice.icedataservices.premiumreference.csv.v2026.10.12.layout", ftypes.STRING, nil, nil, nil, "A layout line of a file's header: the record type it lays out, then the fields its lines hold, in order")
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.layout_letter = ProtoField.new("Layout Letter", "ice.icedataservices.premiumreference.csv.v2026.10.12.layoutletter", ftypes.STRING, nil, nil, nil, "The record type a layout line lays out")
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.layout_column = ProtoField.new("Layout Column", "ice.icedataservices.premiumreference.csv.v2026.10.12.layoutcolumn", ftypes.STRING, nil, nil, nil, "A column of a layout line: a data field's name as the layout prints it")
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.line_outside_layout = ProtoField.new("Line Outside Layout", "ice.icedataservices.premiumreference.csv.v2026.10.12.lineoutsidelayout", ftypes.STRING, nil, nil, nil, "A line the layout does not read: no header row, and not the record")

-----------------------------------------------------------------------
-- Declare Dissection Experts
-----------------------------------------------------------------------

-- A line the layout does not read
omi_ice_icedataservices_premiumreference_csv_v2026_10_12.experts.line_outside_layout = ProtoExpert.new("ice.icedataservices.premiumreference.csv.v2026.10.12.lineoutsidelayout.expert", "Line Outside Layout", expert.group.MALFORMED, expert.severity.WARN)

-----------------------------------------------------------------------
-- Protocol Primitives
-----------------------------------------------------------------------

-- The readings a field calls with its own traits, and the line being dissected
ice_icedataservices_premiumreference_csv_v2026_10_12.lines = {}

-- A line split at a delimiter, from an offset: where each field starts, and its length
ice_icedataservices_premiumreference_csv_v2026_10_12.lines.split = function(offset, delimiter)
  local line = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current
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
-- A quoted field's length from an offset, its quotes included, and the offset after the delimiter
-- after it: a doubled quote inside quotes is one quote; nil and why where its quote is not closed
ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted = function(offset, delimiter, quote)
  local line = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current
  if string.sub(line, offset + 1, offset + #quote) ~= quote then
    local at = string.find(line, delimiter, offset + 1, true)
    if at == nil then
      return #line - offset, #line + 1
    end
    return at - 1 - offset, at - 1 + #delimiter
  end
  local at = offset + #quote + 1
  while true do
    local close = string.find(line, quote, at, true)
    if close == nil then
      return nil, "opens a quote it does not close"
    end
    if string.sub(line, close + #quote, close + 2 * #quote - 1) == quote then
      at = close + 2 * #quote
    else
      local after = close + #quote
      if after > #line then
        return after - 1 - offset, #line + 1
      end
      if string.sub(line, after, after + #delimiter - 1) ~= delimiter then
        return nil, "has text after its closing quote"
      end
      return after - 1 - offset, after - 1 + #delimiter
    end
  end
end

-- A quoted field's text: its quotes removed, a doubled quote one quote
ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote = function(text, quote)
  if #text < 2 * #quote or string.sub(text, 1, #quote) ~= quote then
    return text
  end
  local inner = string.sub(text, #quote + 1, #text - #quote)
  return (string.gsub(inner, quote .. quote, quote))
end
-- A decimal's text that states no places: its text, exactly, where it reads as a decimal (an optional
-- minus sign, digits and a point); nil and why where it does not
ice_icedataservices_premiumreference_csv_v2026_10_12.lines.decimal = function(text)
  if string.find(text, "^%-?%d*%.?%d*$") == nil or string.find(text, "%d") == nil then
    return nil, "is not a decimal"
  end
  return text
end
-- A signed integer's text, exactly, as an Int64: a minus sign first where it is negative; nil and why
-- where it is not one
ice_icedataservices_premiumreference_csv_v2026_10_12.lines.signed = function(text)
  local sign, digits = string.match(text, "^(%-?)(%d+)$")
  if sign == nil then
    return nil, "is not an integer"
  end
  digits = string.match(digits, "^0*(%d.*)$")
  if #digits > 19 or (#digits == 19 and digits > "9223372036854775807") then
    return nil, "overflows its field"
  end
  local value = nil
  if #digits <= 15 then
    value = Int64(tonumber(digits))
  else
    value = Int64(tonumber(string.sub(digits, 1, #digits - 9))) * 1000000000 + tonumber(string.sub(digits, #digits - 8))
  end
  if sign == "-" then
    return -value
  end
  return value
end

-----------------------------------------------------------------------
-- Protocol Fields
-----------------------------------------------------------------------

-- Record Type
ice_icedataservices_premiumreference_csv_v2026_10_12.record_type = {}

-- Record Type ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.record_type.delimiter = "|"
-- Record Type is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.record_type.quote = "\""
-- Record Type is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.record_type.encoding = ENC_ASCII

-- Display: Record Type
ice_icedataservices_premiumreference_csv_v2026_10_12.record_type.labels = {
  ["TR"] = "Record Type: Record TR (TR)",
  ["ASRDP"] = "Record Type: Record ASRDP (ASRDP)",
}

ice_icedataservices_premiumreference_csv_v2026_10_12.record_type.display = function(value)
  return ice_icedataservices_premiumreference_csv_v2026_10_12.record_type.labels[value] or "Record Type: Unknown("..value..")"
end

-- Dissect: Record Type
ice_icedataservices_premiumreference_csv_v2026_10_12.record_type.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before Record Type"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.record_type.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.record_type.quote)
    if length == nil then
      return nil, "Record Type " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.record_type.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.record_type, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.record_type.display(text))
  end
  return index
end

-- ENUM.SRC.ID
ice_icedataservices_premiumreference_csv_v2026_10_12.enumsrcid = {}

-- ENUM.SRC.ID ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.enumsrcid.delimiter = "|"
-- ENUM.SRC.ID is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.enumsrcid.quote = "\""
-- ENUM.SRC.ID is a signed integer

-- Display: ENUM.SRC.ID
ice_icedataservices_premiumreference_csv_v2026_10_12.enumsrcid.display = function(value)
  return "ENUM.SRC.ID: "..value
end

-- Dissect: ENUM.SRC.ID
ice_icedataservices_premiumreference_csv_v2026_10_12.enumsrcid.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before ENUM.SRC.ID"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.enumsrcid.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.enumsrcid.quote)
    if length == nil then
      return nil, "ENUM.SRC.ID " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.enumsrcid.quote)
  local value, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.signed(text)
  if value == nil then
    return nil, "ENUM.SRC.ID \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.enumsrcid, buffer(offset, length), value, ice_icedataservices_premiumreference_csv_v2026_10_12.enumsrcid.display(tostring(value)))
  end
  return index
end

-- SYMBOL.TICKER
ice_icedataservices_premiumreference_csv_v2026_10_12.symbolticker = {}

-- SYMBOL.TICKER ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.symbolticker.delimiter = "|"
-- SYMBOL.TICKER is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.symbolticker.quote = "\""
-- SYMBOL.TICKER is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.symbolticker.encoding = ENC_ASCII

-- Display: SYMBOL.TICKER
ice_icedataservices_premiumreference_csv_v2026_10_12.symbolticker.display = function(value)
  return "SYMBOL.TICKER: "..value
end

-- Dissect: SYMBOL.TICKER
ice_icedataservices_premiumreference_csv_v2026_10_12.symbolticker.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before SYMBOL.TICKER"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.symbolticker.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.symbolticker.quote)
    if length == nil then
      return nil, "SYMBOL.TICKER " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.symbolticker.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.symbolticker, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.symbolticker.display(text))
  end
  return index
end

-- VARIABLE.TICK.SIZE
ice_icedataservices_premiumreference_csv_v2026_10_12.variableticksize = {}

-- VARIABLE.TICK.SIZE ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.variableticksize.delimiter = "|"
-- VARIABLE.TICK.SIZE is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.variableticksize.quote = "\""
-- VARIABLE.TICK.SIZE is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.variableticksize.encoding = ENC_ASCII

-- Display: VARIABLE.TICK.SIZE
ice_icedataservices_premiumreference_csv_v2026_10_12.variableticksize.display = function(value)
  return "VARIABLE.TICK.SIZE: "..value
end

-- Dissect: VARIABLE.TICK.SIZE
ice_icedataservices_premiumreference_csv_v2026_10_12.variableticksize.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before VARIABLE.TICK.SIZE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.variableticksize.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.variableticksize.quote)
    if length == nil then
      return nil, "VARIABLE.TICK.SIZE " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.variableticksize.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.variableticksize, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.variableticksize.display(text))
  end
  return index
end

-- VARIABLE.TICK.SIZE_ALT
ice_icedataservices_premiumreference_csv_v2026_10_12.variableticksize_alt = {}

-- VARIABLE.TICK.SIZE_ALT ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.variableticksize_alt.delimiter = "|"
-- VARIABLE.TICK.SIZE_ALT is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.variableticksize_alt.quote = "\""
-- VARIABLE.TICK.SIZE_ALT is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.variableticksize_alt.encoding = ENC_ASCII

-- Display: VARIABLE.TICK.SIZE_ALT
ice_icedataservices_premiumreference_csv_v2026_10_12.variableticksize_alt.display = function(value)
  return "VARIABLE.TICK.SIZE_ALT: "..value
end

-- Dissect: VARIABLE.TICK.SIZE_ALT
ice_icedataservices_premiumreference_csv_v2026_10_12.variableticksize_alt.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before VARIABLE.TICK.SIZE_ALT"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.variableticksize_alt.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.variableticksize_alt.quote)
    if length == nil then
      return nil, "VARIABLE.TICK.SIZE_ALT " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.variableticksize_alt.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.variableticksize_alt, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.variableticksize_alt.display(text))
  end
  return index
end

-- LOT.SIZE
ice_icedataservices_premiumreference_csv_v2026_10_12.lotsize = {}

-- LOT.SIZE ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.lotsize.delimiter = "|"
-- LOT.SIZE is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.lotsize.quote = "\""
-- LOT.SIZE is a signed integer

-- Display: LOT.SIZE
ice_icedataservices_premiumreference_csv_v2026_10_12.lotsize.display = function(value)
  return "LOT.SIZE: "..value
end

-- Dissect: LOT.SIZE
ice_icedataservices_premiumreference_csv_v2026_10_12.lotsize.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before LOT.SIZE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.lotsize.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.lotsize.quote)
    if length == nil then
      return nil, "LOT.SIZE " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.lotsize.quote)
  local value, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.signed(text)
  if value == nil then
    return nil, "LOT.SIZE \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.lotsize, buffer(offset, length), value, ice_icedataservices_premiumreference_csv_v2026_10_12.lotsize.display(tostring(value)))
  end
  return index
end

-- ODD.LOT.SIZE
ice_icedataservices_premiumreference_csv_v2026_10_12.oddlotsize = {}

-- ODD.LOT.SIZE ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.oddlotsize.delimiter = "|"
-- ODD.LOT.SIZE is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.oddlotsize.quote = "\""
-- ODD.LOT.SIZE is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.oddlotsize.encoding = ENC_ASCII

-- Display: ODD.LOT.SIZE
ice_icedataservices_premiumreference_csv_v2026_10_12.oddlotsize.display = function(value)
  return "ODD.LOT.SIZE: "..value
end

-- Dissect: ODD.LOT.SIZE
ice_icedataservices_premiumreference_csv_v2026_10_12.oddlotsize.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before ODD.LOT.SIZE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.oddlotsize.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.oddlotsize.quote)
    if length == nil then
      return nil, "ODD.LOT.SIZE " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.oddlotsize.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.oddlotsize, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.oddlotsize.display(text))
  end
  return index
end

-- BLOCK.LOT.SIZE
ice_icedataservices_premiumreference_csv_v2026_10_12.blocklotsize = {}

-- BLOCK.LOT.SIZE ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.blocklotsize.delimiter = "|"
-- BLOCK.LOT.SIZE is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.blocklotsize.quote = "\""
-- BLOCK.LOT.SIZE is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.blocklotsize.encoding = ENC_ASCII

-- Display: BLOCK.LOT.SIZE
ice_icedataservices_premiumreference_csv_v2026_10_12.blocklotsize.display = function(value)
  return "BLOCK.LOT.SIZE: "..value
end

-- Dissect: BLOCK.LOT.SIZE
ice_icedataservices_premiumreference_csv_v2026_10_12.blocklotsize.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before BLOCK.LOT.SIZE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.blocklotsize.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.blocklotsize.quote)
    if length == nil then
      return nil, "BLOCK.LOT.SIZE " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.blocklotsize.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.blocklotsize, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.blocklotsize.display(text))
  end
  return index
end

-- BLOCK.TRADE.CRITERIA.SIZE
ice_icedataservices_premiumreference_csv_v2026_10_12.blocktradecriteriasize = {}

-- BLOCK.TRADE.CRITERIA.SIZE ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.blocktradecriteriasize.delimiter = "|"
-- BLOCK.TRADE.CRITERIA.SIZE is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.blocktradecriteriasize.quote = "\""
-- BLOCK.TRADE.CRITERIA.SIZE is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.blocktradecriteriasize.encoding = ENC_ASCII

-- Display: BLOCK.TRADE.CRITERIA.SIZE
ice_icedataservices_premiumreference_csv_v2026_10_12.blocktradecriteriasize.display = function(value)
  return "BLOCK.TRADE.CRITERIA.SIZE: "..value
end

-- Dissect: BLOCK.TRADE.CRITERIA.SIZE
ice_icedataservices_premiumreference_csv_v2026_10_12.blocktradecriteriasize.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before BLOCK.TRADE.CRITERIA.SIZE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.blocktradecriteriasize.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.blocktradecriteriasize.quote)
    if length == nil then
      return nil, "BLOCK.TRADE.CRITERIA.SIZE " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.blocktradecriteriasize.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.blocktradecriteriasize, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.blocktradecriteriasize.display(text))
  end
  return index
end

-- VARIABLE.LOT.SIZE
ice_icedataservices_premiumreference_csv_v2026_10_12.variablelotsize = {}

-- VARIABLE.LOT.SIZE ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.variablelotsize.delimiter = "|"
-- VARIABLE.LOT.SIZE is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.variablelotsize.quote = "\""
-- VARIABLE.LOT.SIZE is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.variablelotsize.encoding = ENC_ASCII

-- Display: VARIABLE.LOT.SIZE
ice_icedataservices_premiumreference_csv_v2026_10_12.variablelotsize.display = function(value)
  return "VARIABLE.LOT.SIZE: "..value
end

-- Dissect: VARIABLE.LOT.SIZE
ice_icedataservices_premiumreference_csv_v2026_10_12.variablelotsize.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before VARIABLE.LOT.SIZE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.variablelotsize.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.variablelotsize.quote)
    if length == nil then
      return nil, "VARIABLE.LOT.SIZE " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.variablelotsize.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.variablelotsize, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.variablelotsize.display(text))
  end
  return index
end

-- MIN.ORDER.SIZE
ice_icedataservices_premiumreference_csv_v2026_10_12.minordersize = {}

-- MIN.ORDER.SIZE ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.minordersize.delimiter = "|"
-- MIN.ORDER.SIZE is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.minordersize.quote = "\""
-- MIN.ORDER.SIZE is a signed integer

-- Display: MIN.ORDER.SIZE
ice_icedataservices_premiumreference_csv_v2026_10_12.minordersize.display = function(value)
  return "MIN.ORDER.SIZE: "..value
end

-- Dissect: MIN.ORDER.SIZE
ice_icedataservices_premiumreference_csv_v2026_10_12.minordersize.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before MIN.ORDER.SIZE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.minordersize.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.minordersize.quote)
    if length == nil then
      return nil, "MIN.ORDER.SIZE " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.minordersize.quote)
  local value, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.signed(text)
  if value == nil then
    return nil, "MIN.ORDER.SIZE \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.minordersize, buffer(offset, length), value, ice_icedataservices_premiumreference_csv_v2026_10_12.minordersize.display(tostring(value)))
  end
  return index
end

-- MIN.TRADE.SIZE
ice_icedataservices_premiumreference_csv_v2026_10_12.mintradesize = {}

-- MIN.TRADE.SIZE ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.mintradesize.delimiter = "|"
-- MIN.TRADE.SIZE is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.mintradesize.quote = "\""
-- MIN.TRADE.SIZE is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.mintradesize.encoding = ENC_ASCII

-- Display: MIN.TRADE.SIZE
ice_icedataservices_premiumreference_csv_v2026_10_12.mintradesize.display = function(value)
  return "MIN.TRADE.SIZE: "..value
end

-- Dissect: MIN.TRADE.SIZE
ice_icedataservices_premiumreference_csv_v2026_10_12.mintradesize.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before MIN.TRADE.SIZE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.mintradesize.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.mintradesize.quote)
    if length == nil then
      return nil, "MIN.TRADE.SIZE " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.mintradesize.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.mintradesize, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.mintradesize.display(text))
  end
  return index
end

-- MIN.BLOCK.TRADE.SIZE
ice_icedataservices_premiumreference_csv_v2026_10_12.minblocktradesize = {}

-- MIN.BLOCK.TRADE.SIZE ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.minblocktradesize.delimiter = "|"
-- MIN.BLOCK.TRADE.SIZE is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.minblocktradesize.quote = "\""
-- MIN.BLOCK.TRADE.SIZE is a signed integer

-- Display: MIN.BLOCK.TRADE.SIZE
ice_icedataservices_premiumreference_csv_v2026_10_12.minblocktradesize.display = function(value)
  return "MIN.BLOCK.TRADE.SIZE: "..value
end

-- Dissect: MIN.BLOCK.TRADE.SIZE
ice_icedataservices_premiumreference_csv_v2026_10_12.minblocktradesize.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before MIN.BLOCK.TRADE.SIZE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.minblocktradesize.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.minblocktradesize.quote)
    if length == nil then
      return nil, "MIN.BLOCK.TRADE.SIZE " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.minblocktradesize.quote)
  local value, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.signed(text)
  if value == nil then
    return nil, "MIN.BLOCK.TRADE.SIZE \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.minblocktradesize, buffer(offset, length), value, ice_icedataservices_premiumreference_csv_v2026_10_12.minblocktradesize.display(tostring(value)))
  end
  return index
end

-- LOT.INCREMENT
ice_icedataservices_premiumreference_csv_v2026_10_12.lotincrement = {}

-- LOT.INCREMENT ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.lotincrement.delimiter = "|"
-- LOT.INCREMENT is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.lotincrement.quote = "\""
-- LOT.INCREMENT is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.lotincrement.encoding = ENC_ASCII

-- Display: LOT.INCREMENT
ice_icedataservices_premiumreference_csv_v2026_10_12.lotincrement.display = function(value)
  return "LOT.INCREMENT: "..value
end

-- Dissect: LOT.INCREMENT
ice_icedataservices_premiumreference_csv_v2026_10_12.lotincrement.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before LOT.INCREMENT"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.lotincrement.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.lotincrement.quote)
    if length == nil then
      return nil, "LOT.INCREMENT " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.lotincrement.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.lotincrement, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.lotincrement.display(text))
  end
  return index
end

-- MAX.TRADE.SIZE
ice_icedataservices_premiumreference_csv_v2026_10_12.maxtradesize = {}

-- MAX.TRADE.SIZE ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.maxtradesize.delimiter = "|"
-- MAX.TRADE.SIZE is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.maxtradesize.quote = "\""
-- MAX.TRADE.SIZE is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.maxtradesize.encoding = ENC_ASCII

-- Display: MAX.TRADE.SIZE
ice_icedataservices_premiumreference_csv_v2026_10_12.maxtradesize.display = function(value)
  return "MAX.TRADE.SIZE: "..value
end

-- Dissect: MAX.TRADE.SIZE
ice_icedataservices_premiumreference_csv_v2026_10_12.maxtradesize.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before MAX.TRADE.SIZE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.maxtradesize.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.maxtradesize.quote)
    if length == nil then
      return nil, "MAX.TRADE.SIZE " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.maxtradesize.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.maxtradesize, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.maxtradesize.display(text))
  end
  return index
end

-- CROSS.MAX.QTY
ice_icedataservices_premiumreference_csv_v2026_10_12.crossmaxqty = {}

-- CROSS.MAX.QTY ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.crossmaxqty.delimiter = "|"
-- CROSS.MAX.QTY is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.crossmaxqty.quote = "\""
-- CROSS.MAX.QTY is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.crossmaxqty.encoding = ENC_ASCII

-- Display: CROSS.MAX.QTY
ice_icedataservices_premiumreference_csv_v2026_10_12.crossmaxqty.display = function(value)
  return "CROSS.MAX.QTY: "..value
end

-- Dissect: CROSS.MAX.QTY
ice_icedataservices_premiumreference_csv_v2026_10_12.crossmaxqty.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before CROSS.MAX.QTY"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.crossmaxqty.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.crossmaxqty.quote)
    if length == nil then
      return nil, "CROSS.MAX.QTY " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.crossmaxqty.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.crossmaxqty, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.crossmaxqty.display(text))
  end
  return index
end

-- CONTRACT.SIZE
ice_icedataservices_premiumreference_csv_v2026_10_12.contractsize = {}

-- CONTRACT.SIZE ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.contractsize.delimiter = "|"
-- CONTRACT.SIZE is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.contractsize.quote = "\""
-- CONTRACT.SIZE is a decimal that states no Scale: shown as its text, its places the line's

-- Display: CONTRACT.SIZE
ice_icedataservices_premiumreference_csv_v2026_10_12.contractsize.display = function(value)
  return "CONTRACT.SIZE: "..value
end

-- Dissect: CONTRACT.SIZE
ice_icedataservices_premiumreference_csv_v2026_10_12.contractsize.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before CONTRACT.SIZE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.contractsize.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.contractsize.quote)
    if length == nil then
      return nil, "CONTRACT.SIZE " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.contractsize.quote)
  -- its text, exactly: it states no places to read it to
  local exact, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.decimal(text)
  if exact == nil then
    return nil, "CONTRACT.SIZE \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.contractsize, buffer(offset, length), tonumber(text), ice_icedataservices_premiumreference_csv_v2026_10_12.contractsize.display(exact))
  end
  return index
end

-- BLOCK.QUANTITY.INCREMENT
ice_icedataservices_premiumreference_csv_v2026_10_12.blockquantityincrement = {}

-- BLOCK.QUANTITY.INCREMENT ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.blockquantityincrement.delimiter = "|"
-- BLOCK.QUANTITY.INCREMENT is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.blockquantityincrement.quote = "\""
-- BLOCK.QUANTITY.INCREMENT is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.blockquantityincrement.encoding = ENC_ASCII

-- Display: BLOCK.QUANTITY.INCREMENT
ice_icedataservices_premiumreference_csv_v2026_10_12.blockquantityincrement.display = function(value)
  return "BLOCK.QUANTITY.INCREMENT: "..value
end

-- Dissect: BLOCK.QUANTITY.INCREMENT
ice_icedataservices_premiumreference_csv_v2026_10_12.blockquantityincrement.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before BLOCK.QUANTITY.INCREMENT"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.blockquantityincrement.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.blockquantityincrement.quote)
    if length == nil then
      return nil, "BLOCK.QUANTITY.INCREMENT " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.blockquantityincrement.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.blockquantityincrement, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.blockquantityincrement.display(text))
  end
  return index
end

-- BLOCK.TRADE.CRITERIA.VALUE
ice_icedataservices_premiumreference_csv_v2026_10_12.blocktradecriteriavalue = {}

-- BLOCK.TRADE.CRITERIA.VALUE ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.blocktradecriteriavalue.delimiter = "|"
-- BLOCK.TRADE.CRITERIA.VALUE is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.blocktradecriteriavalue.quote = "\""
-- BLOCK.TRADE.CRITERIA.VALUE is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.blocktradecriteriavalue.encoding = ENC_ASCII

-- Display: BLOCK.TRADE.CRITERIA.VALUE
ice_icedataservices_premiumreference_csv_v2026_10_12.blocktradecriteriavalue.display = function(value)
  return "BLOCK.TRADE.CRITERIA.VALUE: "..value
end

-- Dissect: BLOCK.TRADE.CRITERIA.VALUE
ice_icedataservices_premiumreference_csv_v2026_10_12.blocktradecriteriavalue.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before BLOCK.TRADE.CRITERIA.VALUE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.blocktradecriteriavalue.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.blocktradecriteriavalue.quote)
    if length == nil then
      return nil, "BLOCK.TRADE.CRITERIA.VALUE " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.blocktradecriteriavalue.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.blocktradecriteriavalue, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.blocktradecriteriavalue.display(text))
  end
  return index
end

-- ICEBERG.ORDER.MIN.EXECUTABLE.SIZE
ice_icedataservices_premiumreference_csv_v2026_10_12.icebergorderminexecutablesize = {}

-- ICEBERG.ORDER.MIN.EXECUTABLE.SIZE ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.icebergorderminexecutablesize.delimiter = "|"
-- ICEBERG.ORDER.MIN.EXECUTABLE.SIZE is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.icebergorderminexecutablesize.quote = "\""
-- ICEBERG.ORDER.MIN.EXECUTABLE.SIZE is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.icebergorderminexecutablesize.encoding = ENC_ASCII

-- Display: ICEBERG.ORDER.MIN.EXECUTABLE.SIZE
ice_icedataservices_premiumreference_csv_v2026_10_12.icebergorderminexecutablesize.display = function(value)
  return "ICEBERG.ORDER.MIN.EXECUTABLE.SIZE: "..value
end

-- Dissect: ICEBERG.ORDER.MIN.EXECUTABLE.SIZE
ice_icedataservices_premiumreference_csv_v2026_10_12.icebergorderminexecutablesize.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before ICEBERG.ORDER.MIN.EXECUTABLE.SIZE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.icebergorderminexecutablesize.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.icebergorderminexecutablesize.quote)
    if length == nil then
      return nil, "ICEBERG.ORDER.MIN.EXECUTABLE.SIZE " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.icebergorderminexecutablesize.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.icebergorderminexecutablesize, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.icebergorderminexecutablesize.display(text))
  end
  return index
end

-- MAX.ORDER.SIZE
ice_icedataservices_premiumreference_csv_v2026_10_12.maxordersize = {}

-- MAX.ORDER.SIZE ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.maxordersize.delimiter = "|"
-- MAX.ORDER.SIZE is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.maxordersize.quote = "\""
-- MAX.ORDER.SIZE is a signed integer

-- Display: MAX.ORDER.SIZE
ice_icedataservices_premiumreference_csv_v2026_10_12.maxordersize.display = function(value)
  return "MAX.ORDER.SIZE: "..value
end

-- Dissect: MAX.ORDER.SIZE
ice_icedataservices_premiumreference_csv_v2026_10_12.maxordersize.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before MAX.ORDER.SIZE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.maxordersize.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.maxordersize.quote)
    if length == nil then
      return nil, "MAX.ORDER.SIZE " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.maxordersize.quote)
  local value, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.signed(text)
  if value == nil then
    return nil, "MAX.ORDER.SIZE \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.maxordersize, buffer(offset, length), value, ice_icedataservices_premiumreference_csv_v2026_10_12.maxordersize.display(tostring(value)))
  end
  return index
end

-- CONTRACT.UNITS
ice_icedataservices_premiumreference_csv_v2026_10_12.contractunits = {}

-- CONTRACT.UNITS ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.contractunits.delimiter = "|"
-- CONTRACT.UNITS is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.contractunits.quote = "\""
-- CONTRACT.UNITS is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.contractunits.encoding = ENC_ASCII

-- Display: CONTRACT.UNITS
ice_icedataservices_premiumreference_csv_v2026_10_12.contractunits.display = function(value)
  return "CONTRACT.UNITS: "..value
end

-- Dissect: CONTRACT.UNITS
ice_icedataservices_premiumreference_csv_v2026_10_12.contractunits.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before CONTRACT.UNITS"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.contractunits.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.contractunits.quote)
    if length == nil then
      return nil, "CONTRACT.UNITS " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.contractunits.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.contractunits, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.contractunits.display(text))
  end
  return index
end

-- ENUM.CONTRACT.UNITS
ice_icedataservices_premiumreference_csv_v2026_10_12.enumcontractunits = {}

-- ENUM.CONTRACT.UNITS ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.enumcontractunits.delimiter = "|"
-- ENUM.CONTRACT.UNITS is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.enumcontractunits.quote = "\""
-- ENUM.CONTRACT.UNITS is a signed integer

-- Display: ENUM.CONTRACT.UNITS
ice_icedataservices_premiumreference_csv_v2026_10_12.enumcontractunits.display = function(value)
  return "ENUM.CONTRACT.UNITS: "..value
end

-- Dissect: ENUM.CONTRACT.UNITS
ice_icedataservices_premiumreference_csv_v2026_10_12.enumcontractunits.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before ENUM.CONTRACT.UNITS"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.enumcontractunits.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.enumcontractunits.quote)
    if length == nil then
      return nil, "ENUM.CONTRACT.UNITS " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.enumcontractunits.quote)
  local value, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.signed(text)
  if value == nil then
    return nil, "ENUM.CONTRACT.UNITS \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.enumcontractunits, buffer(offset, length), value, ice_icedataservices_premiumreference_csv_v2026_10_12.enumcontractunits.display(tostring(value)))
  end
  return index
end

-- CONTRACT.SIZE.LOCAL
ice_icedataservices_premiumreference_csv_v2026_10_12.contractsizelocal = {}

-- CONTRACT.SIZE.LOCAL ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.contractsizelocal.delimiter = "|"
-- CONTRACT.SIZE.LOCAL is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.contractsizelocal.quote = "\""
-- CONTRACT.SIZE.LOCAL is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.contractsizelocal.encoding = ENC_ASCII

-- Display: CONTRACT.SIZE.LOCAL
ice_icedataservices_premiumreference_csv_v2026_10_12.contractsizelocal.display = function(value)
  return "CONTRACT.SIZE.LOCAL: "..value
end

-- Dissect: CONTRACT.SIZE.LOCAL
ice_icedataservices_premiumreference_csv_v2026_10_12.contractsizelocal.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before CONTRACT.SIZE.LOCAL"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.contractsizelocal.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.contractsizelocal.quote)
    if length == nil then
      return nil, "CONTRACT.SIZE.LOCAL " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.contractsizelocal.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.contractsizelocal, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.contractsizelocal.display(text))
  end
  return index
end

-- ENUM.CONTRACT.UNITS.LOCAL
ice_icedataservices_premiumreference_csv_v2026_10_12.enumcontractunitslocal = {}

-- ENUM.CONTRACT.UNITS.LOCAL ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.enumcontractunitslocal.delimiter = "|"
-- ENUM.CONTRACT.UNITS.LOCAL is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.enumcontractunitslocal.quote = "\""
-- ENUM.CONTRACT.UNITS.LOCAL is a signed integer

-- Display: ENUM.CONTRACT.UNITS.LOCAL
ice_icedataservices_premiumreference_csv_v2026_10_12.enumcontractunitslocal.display = function(value)
  return "ENUM.CONTRACT.UNITS.LOCAL: "..value
end

-- Dissect: ENUM.CONTRACT.UNITS.LOCAL
ice_icedataservices_premiumreference_csv_v2026_10_12.enumcontractunitslocal.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before ENUM.CONTRACT.UNITS.LOCAL"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.enumcontractunitslocal.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.enumcontractunitslocal.quote)
    if length == nil then
      return nil, "ENUM.CONTRACT.UNITS.LOCAL " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.enumcontractunitslocal.quote)
  local value, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.signed(text)
  if value == nil then
    return nil, "ENUM.CONTRACT.UNITS.LOCAL \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.enumcontractunitslocal, buffer(offset, length), value, ice_icedataservices_premiumreference_csv_v2026_10_12.enumcontractunitslocal.display(tostring(value)))
  end
  return index
end

-- MULTIPLIER
ice_icedataservices_premiumreference_csv_v2026_10_12.multiplier = {}

-- MULTIPLIER ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.multiplier.delimiter = "|"
-- MULTIPLIER is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.multiplier.quote = "\""
-- MULTIPLIER is a decimal that states no Scale: shown as its text, its places the line's

-- Display: MULTIPLIER
ice_icedataservices_premiumreference_csv_v2026_10_12.multiplier.display = function(value)
  return "MULTIPLIER: "..value
end

-- Dissect: MULTIPLIER
ice_icedataservices_premiumreference_csv_v2026_10_12.multiplier.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before MULTIPLIER"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.multiplier.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.multiplier.quote)
    if length == nil then
      return nil, "MULTIPLIER " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.multiplier.quote)
  -- its text, exactly: it states no places to read it to
  local exact, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.decimal(text)
  if exact == nil then
    return nil, "MULTIPLIER \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.multiplier, buffer(offset, length), tonumber(text), ice_icedataservices_premiumreference_csv_v2026_10_12.multiplier.display(exact))
  end
  return index
end

-- LIQUIDITY.PROVIDER
ice_icedataservices_premiumreference_csv_v2026_10_12.liquidityprovider = {}

-- LIQUIDITY.PROVIDER ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.liquidityprovider.delimiter = "|"
-- LIQUIDITY.PROVIDER is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.liquidityprovider.quote = "\""
-- LIQUIDITY.PROVIDER is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.liquidityprovider.encoding = ENC_ASCII

-- Display: LIQUIDITY.PROVIDER
ice_icedataservices_premiumreference_csv_v2026_10_12.liquidityprovider.display = function(value)
  return "LIQUIDITY.PROVIDER: "..value
end

-- Dissect: LIQUIDITY.PROVIDER
ice_icedataservices_premiumreference_csv_v2026_10_12.liquidityprovider.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before LIQUIDITY.PROVIDER"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.liquidityprovider.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.liquidityprovider.quote)
    if length == nil then
      return nil, "LIQUIDITY.PROVIDER " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.liquidityprovider.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.liquidityprovider, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.liquidityprovider.display(text))
  end
  return index
end

-- RFQ.ANONYMITY
ice_icedataservices_premiumreference_csv_v2026_10_12.rfqanonymity = {}

-- RFQ.ANONYMITY ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.rfqanonymity.delimiter = "|"
-- RFQ.ANONYMITY is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.rfqanonymity.quote = "\""
-- RFQ.ANONYMITY is a signed integer

-- Display: RFQ.ANONYMITY
ice_icedataservices_premiumreference_csv_v2026_10_12.rfqanonymity.display = function(value)
  return "RFQ.ANONYMITY: "..value
end

-- Dissect: RFQ.ANONYMITY
ice_icedataservices_premiumreference_csv_v2026_10_12.rfqanonymity.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before RFQ.ANONYMITY"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.rfqanonymity.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.rfqanonymity.quote)
    if length == nil then
      return nil, "RFQ.ANONYMITY " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.rfqanonymity.quote)
  local value, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.signed(text)
  if value == nil then
    return nil, "RFQ.ANONYMITY \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.rfqanonymity, buffer(offset, length), value, ice_icedataservices_premiumreference_csv_v2026_10_12.rfqanonymity.display(tostring(value)))
  end
  return index
end

-- RFQ.DOMAIN
ice_icedataservices_premiumreference_csv_v2026_10_12.rfqdomain = {}

-- RFQ.DOMAIN ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.rfqdomain.delimiter = "|"
-- RFQ.DOMAIN is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.rfqdomain.quote = "\""
-- RFQ.DOMAIN is a signed integer

-- Display: RFQ.DOMAIN
ice_icedataservices_premiumreference_csv_v2026_10_12.rfqdomain.display = function(value)
  return "RFQ.DOMAIN: "..value
end

-- Dissect: RFQ.DOMAIN
ice_icedataservices_premiumreference_csv_v2026_10_12.rfqdomain.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before RFQ.DOMAIN"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.rfqdomain.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.rfqdomain.quote)
    if length == nil then
      return nil, "RFQ.DOMAIN " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.rfqdomain.quote)
  local value, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.signed(text)
  if value == nil then
    return nil, "RFQ.DOMAIN \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.rfqdomain, buffer(offset, length), value, ice_icedataservices_premiumreference_csv_v2026_10_12.rfqdomain.display(tostring(value)))
  end
  return index
end

-- RFQ.MAX.PERCENT.SPREAD
ice_icedataservices_premiumreference_csv_v2026_10_12.rfqmaxpercentspread = {}

-- RFQ.MAX.PERCENT.SPREAD ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.rfqmaxpercentspread.delimiter = "|"
-- RFQ.MAX.PERCENT.SPREAD is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.rfqmaxpercentspread.quote = "\""
-- RFQ.MAX.PERCENT.SPREAD is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.rfqmaxpercentspread.encoding = ENC_ASCII

-- Display: RFQ.MAX.PERCENT.SPREAD
ice_icedataservices_premiumreference_csv_v2026_10_12.rfqmaxpercentspread.display = function(value)
  return "RFQ.MAX.PERCENT.SPREAD: "..value
end

-- Dissect: RFQ.MAX.PERCENT.SPREAD
ice_icedataservices_premiumreference_csv_v2026_10_12.rfqmaxpercentspread.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before RFQ.MAX.PERCENT.SPREAD"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.rfqmaxpercentspread.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.rfqmaxpercentspread.quote)
    if length == nil then
      return nil, "RFQ.MAX.PERCENT.SPREAD " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.rfqmaxpercentspread.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.rfqmaxpercentspread, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.rfqmaxpercentspread.display(text))
  end
  return index
end

-- RFQ.MAX.QUANTITY
ice_icedataservices_premiumreference_csv_v2026_10_12.rfqmaxquantity = {}

-- RFQ.MAX.QUANTITY ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.rfqmaxquantity.delimiter = "|"
-- RFQ.MAX.QUANTITY is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.rfqmaxquantity.quote = "\""
-- RFQ.MAX.QUANTITY is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.rfqmaxquantity.encoding = ENC_ASCII

-- Display: RFQ.MAX.QUANTITY
ice_icedataservices_premiumreference_csv_v2026_10_12.rfqmaxquantity.display = function(value)
  return "RFQ.MAX.QUANTITY: "..value
end

-- Dissect: RFQ.MAX.QUANTITY
ice_icedataservices_premiumreference_csv_v2026_10_12.rfqmaxquantity.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before RFQ.MAX.QUANTITY"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.rfqmaxquantity.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.rfqmaxquantity.quote)
    if length == nil then
      return nil, "RFQ.MAX.QUANTITY " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.rfqmaxquantity.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.rfqmaxquantity, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.rfqmaxquantity.display(text))
  end
  return index
end

-- RFQ.MIN.QUANTITY
ice_icedataservices_premiumreference_csv_v2026_10_12.rfqminquantity = {}

-- RFQ.MIN.QUANTITY ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.rfqminquantity.delimiter = "|"
-- RFQ.MIN.QUANTITY is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.rfqminquantity.quote = "\""
-- RFQ.MIN.QUANTITY is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.rfqminquantity.encoding = ENC_ASCII

-- Display: RFQ.MIN.QUANTITY
ice_icedataservices_premiumreference_csv_v2026_10_12.rfqminquantity.display = function(value)
  return "RFQ.MIN.QUANTITY: "..value
end

-- Dissect: RFQ.MIN.QUANTITY
ice_icedataservices_premiumreference_csv_v2026_10_12.rfqminquantity.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before RFQ.MIN.QUANTITY"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.rfqminquantity.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.rfqminquantity.quote)
    if length == nil then
      return nil, "RFQ.MIN.QUANTITY " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.rfqminquantity.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.rfqminquantity, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.rfqminquantity.display(text))
  end
  return index
end

-- BLOCK.INDICATOR
ice_icedataservices_premiumreference_csv_v2026_10_12.blockindicator = {}

-- BLOCK.INDICATOR ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.blockindicator.delimiter = "|"
-- BLOCK.INDICATOR is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.blockindicator.quote = "\""
-- BLOCK.INDICATOR is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.blockindicator.encoding = ENC_ASCII

-- Display: BLOCK.INDICATOR
ice_icedataservices_premiumreference_csv_v2026_10_12.blockindicator.display = function(value)
  return "BLOCK.INDICATOR: "..value
end

-- Dissect: BLOCK.INDICATOR
ice_icedataservices_premiumreference_csv_v2026_10_12.blockindicator.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before BLOCK.INDICATOR"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.blockindicator.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.blockindicator.quote)
    if length == nil then
      return nil, "BLOCK.INDICATOR " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.blockindicator.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.blockindicator, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.blockindicator.display(text))
  end
  return index
end

-- DARK.ORDERBOOK
ice_icedataservices_premiumreference_csv_v2026_10_12.darkorderbook = {}

-- DARK.ORDERBOOK ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.darkorderbook.delimiter = "|"
-- DARK.ORDERBOOK is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.darkorderbook.quote = "\""
-- DARK.ORDERBOOK is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.darkorderbook.encoding = ENC_ASCII

-- Display: DARK.ORDERBOOK
ice_icedataservices_premiumreference_csv_v2026_10_12.darkorderbook.display = function(value)
  return "DARK.ORDERBOOK: "..value
end

-- Dissect: DARK.ORDERBOOK
ice_icedataservices_premiumreference_csv_v2026_10_12.darkorderbook.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before DARK.ORDERBOOK"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.darkorderbook.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.darkorderbook.quote)
    if length == nil then
      return nil, "DARK.ORDERBOOK " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.darkorderbook.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.darkorderbook, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.darkorderbook.display(text))
  end
  return index
end

-- DAY.TRADING.IND
ice_icedataservices_premiumreference_csv_v2026_10_12.daytradingind = {}

-- DAY.TRADING.IND ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.daytradingind.delimiter = "|"
-- DAY.TRADING.IND is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.daytradingind.quote = "\""
-- DAY.TRADING.IND is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.daytradingind.encoding = ENC_ASCII

-- Display: DAY.TRADING.IND
ice_icedataservices_premiumreference_csv_v2026_10_12.daytradingind.display = function(value)
  return "DAY.TRADING.IND: "..value
end

-- Dissect: DAY.TRADING.IND
ice_icedataservices_premiumreference_csv_v2026_10_12.daytradingind.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before DAY.TRADING.IND"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.daytradingind.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.daytradingind.quote)
    if length == nil then
      return nil, "DAY.TRADING.IND " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.daytradingind.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.daytradingind, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.daytradingind.display(text))
  end
  return index
end

-- FIXING.INDICATOR
ice_icedataservices_premiumreference_csv_v2026_10_12.fixingindicator = {}

-- FIXING.INDICATOR ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.fixingindicator.delimiter = "|"
-- FIXING.INDICATOR is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.fixingindicator.quote = "\""
-- FIXING.INDICATOR is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.fixingindicator.encoding = ENC_ASCII

-- Display: FIXING.INDICATOR
ice_icedataservices_premiumreference_csv_v2026_10_12.fixingindicator.display = function(value)
  return "FIXING.INDICATOR: "..value
end

-- Dissect: FIXING.INDICATOR
ice_icedataservices_premiumreference_csv_v2026_10_12.fixingindicator.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before FIXING.INDICATOR"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.fixingindicator.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.fixingindicator.quote)
    if length == nil then
      return nil, "FIXING.INDICATOR " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.fixingindicator.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.fixingindicator, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.fixingindicator.display(text))
  end
  return index
end

-- LOT.TYPE.IND
ice_icedataservices_premiumreference_csv_v2026_10_12.lottypeind = {}

-- LOT.TYPE.IND ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.lottypeind.delimiter = "|"
-- LOT.TYPE.IND is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.lottypeind.quote = "\""
-- LOT.TYPE.IND is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.lottypeind.encoding = ENC_ASCII

-- Display: LOT.TYPE.IND
ice_icedataservices_premiumreference_csv_v2026_10_12.lottypeind.display = function(value)
  return "LOT.TYPE.IND: "..value
end

-- Dissect: LOT.TYPE.IND
ice_icedataservices_premiumreference_csv_v2026_10_12.lottypeind.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before LOT.TYPE.IND"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.lottypeind.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.lottypeind.quote)
    if length == nil then
      return nil, "LOT.TYPE.IND " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.lottypeind.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.lottypeind, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.lottypeind.display(text))
  end
  return index
end

-- FRACTIONAL.IND
ice_icedataservices_premiumreference_csv_v2026_10_12.fractionalind = {}

-- FRACTIONAL.IND ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.fractionalind.delimiter = "|"
-- FRACTIONAL.IND is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.fractionalind.quote = "\""
-- FRACTIONAL.IND is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.fractionalind.encoding = ENC_ASCII

-- Display: FRACTIONAL.IND
ice_icedataservices_premiumreference_csv_v2026_10_12.fractionalind.display = function(value)
  return "FRACTIONAL.IND: "..value
end

-- Dissect: FRACTIONAL.IND
ice_icedataservices_premiumreference_csv_v2026_10_12.fractionalind.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before FRACTIONAL.IND"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.fractionalind.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.fractionalind.quote)
    if length == nil then
      return nil, "FRACTIONAL.IND " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.fractionalind.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.fractionalind, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.fractionalind.display(text))
  end
  return index
end

-- FX.ADJUSTMENT.FACTOR
ice_icedataservices_premiumreference_csv_v2026_10_12.fxadjustmentfactor = {}

-- FX.ADJUSTMENT.FACTOR ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.fxadjustmentfactor.delimiter = "|"
-- FX.ADJUSTMENT.FACTOR is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.fxadjustmentfactor.quote = "\""
-- FX.ADJUSTMENT.FACTOR is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.fxadjustmentfactor.encoding = ENC_ASCII

-- Display: FX.ADJUSTMENT.FACTOR
ice_icedataservices_premiumreference_csv_v2026_10_12.fxadjustmentfactor.display = function(value)
  return "FX.ADJUSTMENT.FACTOR: "..value
end

-- Dissect: FX.ADJUSTMENT.FACTOR
ice_icedataservices_premiumreference_csv_v2026_10_12.fxadjustmentfactor.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before FX.ADJUSTMENT.FACTOR"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.fxadjustmentfactor.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.fxadjustmentfactor.quote)
    if length == nil then
      return nil, "FX.ADJUSTMENT.FACTOR " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.fxadjustmentfactor.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.fxadjustmentfactor, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.fxadjustmentfactor.display(text))
  end
  return index
end

-- TICK.VALUE
ice_icedataservices_premiumreference_csv_v2026_10_12.tickvalue = {}

-- TICK.VALUE ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.tickvalue.delimiter = "|"
-- TICK.VALUE is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.tickvalue.quote = "\""
-- TICK.VALUE is a decimal that states no Scale: shown as its text, its places the line's

-- Display: TICK.VALUE
ice_icedataservices_premiumreference_csv_v2026_10_12.tickvalue.display = function(value)
  return "TICK.VALUE: "..value
end

-- Dissect: TICK.VALUE
ice_icedataservices_premiumreference_csv_v2026_10_12.tickvalue.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before TICK.VALUE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.tickvalue.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.tickvalue.quote)
    if length == nil then
      return nil, "TICK.VALUE " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.tickvalue.quote)
  -- its text, exactly: it states no places to read it to
  local exact, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.decimal(text)
  if exact == nil then
    return nil, "TICK.VALUE \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.tickvalue, buffer(offset, length), tonumber(text), ice_icedataservices_premiumreference_csv_v2026_10_12.tickvalue.display(exact))
  end
  return index
end

-- FIRST.SETTLEMENT.DATE
ice_icedataservices_premiumreference_csv_v2026_10_12.firstsettlementdate = {}

-- FIRST.SETTLEMENT.DATE ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.firstsettlementdate.delimiter = "|"
-- FIRST.SETTLEMENT.DATE is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.firstsettlementdate.quote = "\""
-- FIRST.SETTLEMENT.DATE is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.firstsettlementdate.encoding = ENC_ASCII

-- Display: FIRST.SETTLEMENT.DATE
ice_icedataservices_premiumreference_csv_v2026_10_12.firstsettlementdate.display = function(value)
  return "FIRST.SETTLEMENT.DATE: "..value
end

-- Dissect: FIRST.SETTLEMENT.DATE
ice_icedataservices_premiumreference_csv_v2026_10_12.firstsettlementdate.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before FIRST.SETTLEMENT.DATE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.firstsettlementdate.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.firstsettlementdate.quote)
    if length == nil then
      return nil, "FIRST.SETTLEMENT.DATE " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.firstsettlementdate.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.firstsettlementdate, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.firstsettlementdate.display(text))
  end
  return index
end

-- SETTLE.IND
ice_icedataservices_premiumreference_csv_v2026_10_12.settleind = {}

-- SETTLE.IND ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.settleind.delimiter = "|"
-- SETTLE.IND is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.settleind.quote = "\""
-- SETTLE.IND is a signed integer

-- Display: SETTLE.IND
ice_icedataservices_premiumreference_csv_v2026_10_12.settleind.display = function(value)
  return "SETTLE.IND: "..value
end

-- Dissect: SETTLE.IND
ice_icedataservices_premiumreference_csv_v2026_10_12.settleind.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before SETTLE.IND"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.settleind.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.settleind.quote)
    if length == nil then
      return nil, "SETTLE.IND " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.settleind.quote)
  local value, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.signed(text)
  if value == nil then
    return nil, "SETTLE.IND \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.settleind, buffer(offset, length), value, ice_icedataservices_premiumreference_csv_v2026_10_12.settleind.display(tostring(value)))
  end
  return index
end

-- SECOND.SETTLEMENT.DATE
ice_icedataservices_premiumreference_csv_v2026_10_12.secondsettlementdate = {}

-- SECOND.SETTLEMENT.DATE ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.secondsettlementdate.delimiter = "|"
-- SECOND.SETTLEMENT.DATE is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.secondsettlementdate.quote = "\""
-- SECOND.SETTLEMENT.DATE is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.secondsettlementdate.encoding = ENC_ASCII

-- Display: SECOND.SETTLEMENT.DATE
ice_icedataservices_premiumreference_csv_v2026_10_12.secondsettlementdate.display = function(value)
  return "SECOND.SETTLEMENT.DATE: "..value
end

-- Dissect: SECOND.SETTLEMENT.DATE
ice_icedataservices_premiumreference_csv_v2026_10_12.secondsettlementdate.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before SECOND.SETTLEMENT.DATE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.secondsettlementdate.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.secondsettlementdate.quote)
    if length == nil then
      return nil, "SECOND.SETTLEMENT.DATE " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.secondsettlementdate.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.secondsettlementdate, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.secondsettlementdate.display(text))
  end
  return index
end

-- FINAL.SETTLE.DATE
ice_icedataservices_premiumreference_csv_v2026_10_12.finalsettledate = {}

-- FINAL.SETTLE.DATE ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.finalsettledate.delimiter = "|"
-- FINAL.SETTLE.DATE is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.finalsettledate.quote = "\""
-- FINAL.SETTLE.DATE is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.finalsettledate.encoding = ENC_ASCII

-- Display: FINAL.SETTLE.DATE
ice_icedataservices_premiumreference_csv_v2026_10_12.finalsettledate.display = function(value)
  return "FINAL.SETTLE.DATE: "..value
end

-- Dissect: FINAL.SETTLE.DATE
ice_icedataservices_premiumreference_csv_v2026_10_12.finalsettledate.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before FINAL.SETTLE.DATE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.finalsettledate.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.finalsettledate.quote)
    if length == nil then
      return nil, "FINAL.SETTLE.DATE " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.finalsettledate.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.finalsettledate, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.finalsettledate.display(text))
  end
  return index
end

-- SETTLEMENT.CYCLE
ice_icedataservices_premiumreference_csv_v2026_10_12.settlementcycle = {}

-- SETTLEMENT.CYCLE ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.settlementcycle.delimiter = "|"
-- SETTLEMENT.CYCLE is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.settlementcycle.quote = "\""
-- SETTLEMENT.CYCLE is a signed integer

-- Display: SETTLEMENT.CYCLE
ice_icedataservices_premiumreference_csv_v2026_10_12.settlementcycle.display = function(value)
  return "SETTLEMENT.CYCLE: "..value
end

-- Dissect: SETTLEMENT.CYCLE
ice_icedataservices_premiumreference_csv_v2026_10_12.settlementcycle.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before SETTLEMENT.CYCLE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.settlementcycle.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.settlementcycle.quote)
    if length == nil then
      return nil, "SETTLEMENT.CYCLE " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.settlementcycle.quote)
  local value, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.signed(text)
  if value == nil then
    return nil, "SETTLEMENT.CYCLE \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.settlementcycle, buffer(offset, length), value, ice_icedataservices_premiumreference_csv_v2026_10_12.settlementcycle.display(tostring(value)))
  end
  return index
end

-- EXPIRATION.CYCLE
ice_icedataservices_premiumreference_csv_v2026_10_12.expirationcycle = {}

-- EXPIRATION.CYCLE ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.expirationcycle.delimiter = "|"
-- EXPIRATION.CYCLE is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.expirationcycle.quote = "\""
-- EXPIRATION.CYCLE is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.expirationcycle.encoding = ENC_ASCII

-- Display: EXPIRATION.CYCLE
ice_icedataservices_premiumreference_csv_v2026_10_12.expirationcycle.display = function(value)
  return "EXPIRATION.CYCLE: "..value
end

-- Dissect: EXPIRATION.CYCLE
ice_icedataservices_premiumreference_csv_v2026_10_12.expirationcycle.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before EXPIRATION.CYCLE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.expirationcycle.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.expirationcycle.quote)
    if length == nil then
      return nil, "EXPIRATION.CYCLE " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.expirationcycle.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.expirationcycle, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.expirationcycle.display(text))
  end
  return index
end

-- DELIVERY.DATE
ice_icedataservices_premiumreference_csv_v2026_10_12.deliverydate = {}

-- DELIVERY.DATE ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.deliverydate.delimiter = "|"
-- DELIVERY.DATE is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.deliverydate.quote = "\""
-- DELIVERY.DATE is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.deliverydate.encoding = ENC_ASCII

-- Display: DELIVERY.DATE
ice_icedataservices_premiumreference_csv_v2026_10_12.deliverydate.display = function(value)
  return "DELIVERY.DATE: "..value
end

-- Dissect: DELIVERY.DATE
ice_icedataservices_premiumreference_csv_v2026_10_12.deliverydate.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before DELIVERY.DATE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.deliverydate.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.deliverydate.quote)
    if length == nil then
      return nil, "DELIVERY.DATE " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.deliverydate.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.deliverydate, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.deliverydate.display(text))
  end
  return index
end

-- DELIVERY.START.DATE
ice_icedataservices_premiumreference_csv_v2026_10_12.deliverystartdate = {}

-- DELIVERY.START.DATE ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.deliverystartdate.delimiter = "|"
-- DELIVERY.START.DATE is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.deliverystartdate.quote = "\""
-- DELIVERY.START.DATE is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.deliverystartdate.encoding = ENC_ASCII

-- Display: DELIVERY.START.DATE
ice_icedataservices_premiumreference_csv_v2026_10_12.deliverystartdate.display = function(value)
  return "DELIVERY.START.DATE: "..value
end

-- Dissect: DELIVERY.START.DATE
ice_icedataservices_premiumreference_csv_v2026_10_12.deliverystartdate.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before DELIVERY.START.DATE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.deliverystartdate.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.deliverystartdate.quote)
    if length == nil then
      return nil, "DELIVERY.START.DATE " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.deliverystartdate.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.deliverystartdate, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.deliverystartdate.display(text))
  end
  return index
end

-- DELIVERY.END.DATE
ice_icedataservices_premiumreference_csv_v2026_10_12.deliveryenddate = {}

-- DELIVERY.END.DATE ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.deliveryenddate.delimiter = "|"
-- DELIVERY.END.DATE is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.deliveryenddate.quote = "\""
-- DELIVERY.END.DATE is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.deliveryenddate.encoding = ENC_ASCII

-- Display: DELIVERY.END.DATE
ice_icedataservices_premiumreference_csv_v2026_10_12.deliveryenddate.display = function(value)
  return "DELIVERY.END.DATE: "..value
end

-- Dissect: DELIVERY.END.DATE
ice_icedataservices_premiumreference_csv_v2026_10_12.deliveryenddate.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before DELIVERY.END.DATE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.deliveryenddate.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.deliveryenddate.quote)
    if length == nil then
      return nil, "DELIVERY.END.DATE " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.deliveryenddate.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.deliveryenddate, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.deliveryenddate.display(text))
  end
  return index
end

-- EXCH.DAY.CODE
ice_icedataservices_premiumreference_csv_v2026_10_12.exchdaycode = {}

-- EXCH.DAY.CODE ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.exchdaycode.delimiter = "|"
-- EXCH.DAY.CODE is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.exchdaycode.quote = "\""
-- EXCH.DAY.CODE is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.exchdaycode.encoding = ENC_ASCII

-- Display: EXCH.DAY.CODE
ice_icedataservices_premiumreference_csv_v2026_10_12.exchdaycode.display = function(value)
  return "EXCH.DAY.CODE: "..value
end

-- Dissect: EXCH.DAY.CODE
ice_icedataservices_premiumreference_csv_v2026_10_12.exchdaycode.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before EXCH.DAY.CODE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.exchdaycode.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.exchdaycode.quote)
    if length == nil then
      return nil, "EXCH.DAY.CODE " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.exchdaycode.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.exchdaycode, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.exchdaycode.display(text))
  end
  return index
end

-- EXCH.WEEK.CODE
ice_icedataservices_premiumreference_csv_v2026_10_12.exchweekcode = {}

-- EXCH.WEEK.CODE ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.exchweekcode.delimiter = "|"
-- EXCH.WEEK.CODE is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.exchweekcode.quote = "\""
-- EXCH.WEEK.CODE is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.exchweekcode.encoding = ENC_ASCII

-- Display: EXCH.WEEK.CODE
ice_icedataservices_premiumreference_csv_v2026_10_12.exchweekcode.display = function(value)
  return "EXCH.WEEK.CODE: "..value
end

-- Dissect: EXCH.WEEK.CODE
ice_icedataservices_premiumreference_csv_v2026_10_12.exchweekcode.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before EXCH.WEEK.CODE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.exchweekcode.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.exchweekcode.quote)
    if length == nil then
      return nil, "EXCH.WEEK.CODE " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.exchweekcode.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.exchweekcode, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.exchweekcode.display(text))
  end
  return index
end

-- EXCH.MONTH.CODE
ice_icedataservices_premiumreference_csv_v2026_10_12.exchmonthcode = {}

-- EXCH.MONTH.CODE ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.exchmonthcode.delimiter = "|"
-- EXCH.MONTH.CODE is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.exchmonthcode.quote = "\""
-- EXCH.MONTH.CODE is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.exchmonthcode.encoding = ENC_ASCII

-- Display: EXCH.MONTH.CODE
ice_icedataservices_premiumreference_csv_v2026_10_12.exchmonthcode.display = function(value)
  return "EXCH.MONTH.CODE: "..value
end

-- Dissect: EXCH.MONTH.CODE
ice_icedataservices_premiumreference_csv_v2026_10_12.exchmonthcode.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before EXCH.MONTH.CODE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.exchmonthcode.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.exchmonthcode.quote)
    if length == nil then
      return nil, "EXCH.MONTH.CODE " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.exchmonthcode.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.exchmonthcode, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.exchmonthcode.display(text))
  end
  return index
end

-- EXCH.YEAR.CODE
ice_icedataservices_premiumreference_csv_v2026_10_12.exchyearcode = {}

-- EXCH.YEAR.CODE ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.exchyearcode.delimiter = "|"
-- EXCH.YEAR.CODE is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.exchyearcode.quote = "\""
-- EXCH.YEAR.CODE is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.exchyearcode.encoding = ENC_ASCII

-- Display: EXCH.YEAR.CODE
ice_icedataservices_premiumreference_csv_v2026_10_12.exchyearcode.display = function(value)
  return "EXCH.YEAR.CODE: "..value
end

-- Dissect: EXCH.YEAR.CODE
ice_icedataservices_premiumreference_csv_v2026_10_12.exchyearcode.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before EXCH.YEAR.CODE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.exchyearcode.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.exchyearcode.quote)
    if length == nil then
      return nil, "EXCH.YEAR.CODE " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.exchyearcode.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.exchyearcode, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.exchyearcode.display(text))
  end
  return index
end

-- ENUM.LOCATION.DELIVERY
ice_icedataservices_premiumreference_csv_v2026_10_12.enumlocationdelivery = {}

-- ENUM.LOCATION.DELIVERY ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.enumlocationdelivery.delimiter = "|"
-- ENUM.LOCATION.DELIVERY is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.enumlocationdelivery.quote = "\""
-- ENUM.LOCATION.DELIVERY is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.enumlocationdelivery.encoding = ENC_ASCII

-- Display: ENUM.LOCATION.DELIVERY
ice_icedataservices_premiumreference_csv_v2026_10_12.enumlocationdelivery.display = function(value)
  return "ENUM.LOCATION.DELIVERY: "..value
end

-- Dissect: ENUM.LOCATION.DELIVERY
ice_icedataservices_premiumreference_csv_v2026_10_12.enumlocationdelivery.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before ENUM.LOCATION.DELIVERY"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.enumlocationdelivery.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.enumlocationdelivery.quote)
    if length == nil then
      return nil, "ENUM.LOCATION.DELIVERY " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.enumlocationdelivery.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.enumlocationdelivery, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.enumlocationdelivery.display(text))
  end
  return index
end

-- MARGIN.ELIGIBLE.IND
ice_icedataservices_premiumreference_csv_v2026_10_12.margineligibleind = {}

-- MARGIN.ELIGIBLE.IND ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.margineligibleind.delimiter = "|"
-- MARGIN.ELIGIBLE.IND is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.margineligibleind.quote = "\""
-- MARGIN.ELIGIBLE.IND is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.margineligibleind.encoding = ENC_ASCII

-- Display: MARGIN.ELIGIBLE.IND
ice_icedataservices_premiumreference_csv_v2026_10_12.margineligibleind.display = function(value)
  return "MARGIN.ELIGIBLE.IND: "..value
end

-- Dissect: MARGIN.ELIGIBLE.IND
ice_icedataservices_premiumreference_csv_v2026_10_12.margineligibleind.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before MARGIN.ELIGIBLE.IND"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.margineligibleind.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.margineligibleind.quote)
    if length == nil then
      return nil, "MARGIN.ELIGIBLE.IND " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.margineligibleind.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.margineligibleind, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.margineligibleind.display(text))
  end
  return index
end

-- MONEYNESS
ice_icedataservices_premiumreference_csv_v2026_10_12.moneyness = {}

-- MONEYNESS ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.moneyness.delimiter = "|"
-- MONEYNESS is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.moneyness.quote = "\""
-- MONEYNESS is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.moneyness.encoding = ENC_ASCII

-- Display: MONEYNESS
ice_icedataservices_premiumreference_csv_v2026_10_12.moneyness.display = function(value)
  return "MONEYNESS: "..value
end

-- Dissect: MONEYNESS
ice_icedataservices_premiumreference_csv_v2026_10_12.moneyness.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before MONEYNESS"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.moneyness.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.moneyness.quote)
    if length == nil then
      return nil, "MONEYNESS " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.moneyness.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.moneyness, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.moneyness.display(text))
  end
  return index
end

-- ISSUED.AMOUNT
ice_icedataservices_premiumreference_csv_v2026_10_12.issuedamount = {}

-- ISSUED.AMOUNT ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.issuedamount.delimiter = "|"
-- ISSUED.AMOUNT is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.issuedamount.quote = "\""
-- ISSUED.AMOUNT is a signed integer

-- Display: ISSUED.AMOUNT
ice_icedataservices_premiumreference_csv_v2026_10_12.issuedamount.display = function(value)
  return "ISSUED.AMOUNT: "..value
end

-- Dissect: ISSUED.AMOUNT
ice_icedataservices_premiumreference_csv_v2026_10_12.issuedamount.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before ISSUED.AMOUNT"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.issuedamount.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.issuedamount.quote)
    if length == nil then
      return nil, "ISSUED.AMOUNT " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.issuedamount.quote)
  local value, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.signed(text)
  if value == nil then
    return nil, "ISSUED.AMOUNT \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.issuedamount, buffer(offset, length), value, ice_icedataservices_premiumreference_csv_v2026_10_12.issuedamount.display(tostring(value)))
  end
  return index
end

-- BENCHMARK.TERM
ice_icedataservices_premiumreference_csv_v2026_10_12.benchmarkterm = {}

-- BENCHMARK.TERM ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.benchmarkterm.delimiter = "|"
-- BENCHMARK.TERM is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.benchmarkterm.quote = "\""
-- BENCHMARK.TERM is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.benchmarkterm.encoding = ENC_ASCII

-- Display: BENCHMARK.TERM
ice_icedataservices_premiumreference_csv_v2026_10_12.benchmarkterm.display = function(value)
  return "BENCHMARK.TERM: "..value
end

-- Dissect: BENCHMARK.TERM
ice_icedataservices_premiumreference_csv_v2026_10_12.benchmarkterm.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before BENCHMARK.TERM"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.benchmarkterm.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.benchmarkterm.quote)
    if length == nil then
      return nil, "BENCHMARK.TERM " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.benchmarkterm.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.benchmarkterm, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.benchmarkterm.display(text))
  end
  return index
end

-- PERFORMANCE.PERIOD
ice_icedataservices_premiumreference_csv_v2026_10_12.performanceperiod = {}

-- PERFORMANCE.PERIOD ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.performanceperiod.delimiter = "|"
-- PERFORMANCE.PERIOD is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.performanceperiod.quote = "\""
-- PERFORMANCE.PERIOD is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.performanceperiod.encoding = ENC_ASCII

-- Display: PERFORMANCE.PERIOD
ice_icedataservices_premiumreference_csv_v2026_10_12.performanceperiod.display = function(value)
  return "PERFORMANCE.PERIOD: "..value
end

-- Dissect: PERFORMANCE.PERIOD
ice_icedataservices_premiumreference_csv_v2026_10_12.performanceperiod.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before PERFORMANCE.PERIOD"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.performanceperiod.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.performanceperiod.quote)
    if length == nil then
      return nil, "PERFORMANCE.PERIOD " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.performanceperiod.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.performanceperiod, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.performanceperiod.display(text))
  end
  return index
end

-- DAYS.CURRENT.COUPON.PERIOD
ice_icedataservices_premiumreference_csv_v2026_10_12.dayscurrentcouponperiod = {}

-- DAYS.CURRENT.COUPON.PERIOD ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.dayscurrentcouponperiod.delimiter = "|"
-- DAYS.CURRENT.COUPON.PERIOD is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.dayscurrentcouponperiod.quote = "\""
-- DAYS.CURRENT.COUPON.PERIOD is a signed integer

-- Display: DAYS.CURRENT.COUPON.PERIOD
ice_icedataservices_premiumreference_csv_v2026_10_12.dayscurrentcouponperiod.display = function(value)
  return "DAYS.CURRENT.COUPON.PERIOD: "..value
end

-- Dissect: DAYS.CURRENT.COUPON.PERIOD
ice_icedataservices_premiumreference_csv_v2026_10_12.dayscurrentcouponperiod.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before DAYS.CURRENT.COUPON.PERIOD"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.dayscurrentcouponperiod.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.dayscurrentcouponperiod.quote)
    if length == nil then
      return nil, "DAYS.CURRENT.COUPON.PERIOD " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.dayscurrentcouponperiod.quote)
  local value, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.signed(text)
  if value == nil then
    return nil, "DAYS.CURRENT.COUPON.PERIOD \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.dayscurrentcouponperiod, buffer(offset, length), value, ice_icedataservices_premiumreference_csv_v2026_10_12.dayscurrentcouponperiod.display(tostring(value)))
  end
  return index
end

-- CONVERSION.RATIO.STRING
ice_icedataservices_premiumreference_csv_v2026_10_12.conversionratiostring = {}

-- CONVERSION.RATIO.STRING ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.conversionratiostring.delimiter = "|"
-- CONVERSION.RATIO.STRING is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.conversionratiostring.quote = "\""
-- CONVERSION.RATIO.STRING is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.conversionratiostring.encoding = ENC_ASCII

-- Display: CONVERSION.RATIO.STRING
ice_icedataservices_premiumreference_csv_v2026_10_12.conversionratiostring.display = function(value)
  return "CONVERSION.RATIO.STRING: "..value
end

-- Dissect: CONVERSION.RATIO.STRING
ice_icedataservices_premiumreference_csv_v2026_10_12.conversionratiostring.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before CONVERSION.RATIO.STRING"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.conversionratiostring.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.conversionratiostring.quote)
    if length == nil then
      return nil, "CONVERSION.RATIO.STRING " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.conversionratiostring.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.conversionratiostring, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.conversionratiostring.display(text))
  end
  return index
end

-- ENUM.STRATEGY.TYPE
ice_icedataservices_premiumreference_csv_v2026_10_12.enumstrategytype = {}

-- ENUM.STRATEGY.TYPE ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.enumstrategytype.delimiter = "|"
-- ENUM.STRATEGY.TYPE is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.enumstrategytype.quote = "\""
-- ENUM.STRATEGY.TYPE is a signed integer

-- Display: ENUM.STRATEGY.TYPE
ice_icedataservices_premiumreference_csv_v2026_10_12.enumstrategytype.display = function(value)
  return "ENUM.STRATEGY.TYPE: "..value
end

-- Dissect: ENUM.STRATEGY.TYPE
ice_icedataservices_premiumreference_csv_v2026_10_12.enumstrategytype.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before ENUM.STRATEGY.TYPE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.enumstrategytype.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.enumstrategytype.quote)
    if length == nil then
      return nil, "ENUM.STRATEGY.TYPE " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.enumstrategytype.quote)
  local value, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.signed(text)
  if value == nil then
    return nil, "ENUM.STRATEGY.TYPE \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.enumstrategytype, buffer(offset, length), value, ice_icedataservices_premiumreference_csv_v2026_10_12.enumstrategytype.display(tostring(value)))
  end
  return index
end

-- STRATEGY.LEGS.LOCAL.CODE
ice_icedataservices_premiumreference_csv_v2026_10_12.strategylegslocalcode = {}

-- STRATEGY.LEGS.LOCAL.CODE ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.strategylegslocalcode.delimiter = "|"
-- STRATEGY.LEGS.LOCAL.CODE is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.strategylegslocalcode.quote = "\""
-- STRATEGY.LEGS.LOCAL.CODE is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.strategylegslocalcode.encoding = ENC_ASCII

-- Display: STRATEGY.LEGS.LOCAL.CODE
ice_icedataservices_premiumreference_csv_v2026_10_12.strategylegslocalcode.display = function(value)
  return "STRATEGY.LEGS.LOCAL.CODE: "..value
end

-- Dissect: STRATEGY.LEGS.LOCAL.CODE
ice_icedataservices_premiumreference_csv_v2026_10_12.strategylegslocalcode.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before STRATEGY.LEGS.LOCAL.CODE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.strategylegslocalcode.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.strategylegslocalcode.quote)
    if length == nil then
      return nil, "STRATEGY.LEGS.LOCAL.CODE " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.strategylegslocalcode.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.strategylegslocalcode, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.strategylegslocalcode.display(text))
  end
  return index
end

-- STRATEGY.LEGS.LOCAL.CODE2
ice_icedataservices_premiumreference_csv_v2026_10_12.strategylegslocalcode2 = {}

-- STRATEGY.LEGS.LOCAL.CODE2 ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.strategylegslocalcode2.delimiter = "|"
-- STRATEGY.LEGS.LOCAL.CODE2 is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.strategylegslocalcode2.quote = "\""
-- STRATEGY.LEGS.LOCAL.CODE2 is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.strategylegslocalcode2.encoding = ENC_ASCII

-- Display: STRATEGY.LEGS.LOCAL.CODE2
ice_icedataservices_premiumreference_csv_v2026_10_12.strategylegslocalcode2.display = function(value)
  return "STRATEGY.LEGS.LOCAL.CODE2: "..value
end

-- Dissect: STRATEGY.LEGS.LOCAL.CODE2
ice_icedataservices_premiumreference_csv_v2026_10_12.strategylegslocalcode2.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before STRATEGY.LEGS.LOCAL.CODE2"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.strategylegslocalcode2.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.strategylegslocalcode2.quote)
    if length == nil then
      return nil, "STRATEGY.LEGS.LOCAL.CODE2 " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.strategylegslocalcode2.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.strategylegslocalcode2, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.strategylegslocalcode2.display(text))
  end
  return index
end

-- STRATEGY.LEGS.MIC
ice_icedataservices_premiumreference_csv_v2026_10_12.strategylegsmic = {}

-- STRATEGY.LEGS.MIC ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.strategylegsmic.delimiter = "|"
-- STRATEGY.LEGS.MIC is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.strategylegsmic.quote = "\""
-- STRATEGY.LEGS.MIC is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.strategylegsmic.encoding = ENC_ASCII

-- Display: STRATEGY.LEGS.MIC
ice_icedataservices_premiumreference_csv_v2026_10_12.strategylegsmic.display = function(value)
  return "STRATEGY.LEGS.MIC: "..value
end

-- Dissect: STRATEGY.LEGS.MIC
ice_icedataservices_premiumreference_csv_v2026_10_12.strategylegsmic.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before STRATEGY.LEGS.MIC"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.strategylegsmic.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.strategylegsmic.quote)
    if length == nil then
      return nil, "STRATEGY.LEGS.MIC " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.strategylegsmic.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.strategylegsmic, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.strategylegsmic.display(text))
  end
  return index
end

-- STRATEGY.LEGS.PRODUCT.ROOT
ice_icedataservices_premiumreference_csv_v2026_10_12.strategylegsproductroot = {}

-- STRATEGY.LEGS.PRODUCT.ROOT ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.strategylegsproductroot.delimiter = "|"
-- STRATEGY.LEGS.PRODUCT.ROOT is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.strategylegsproductroot.quote = "\""
-- STRATEGY.LEGS.PRODUCT.ROOT is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.strategylegsproductroot.encoding = ENC_ASCII

-- Display: STRATEGY.LEGS.PRODUCT.ROOT
ice_icedataservices_premiumreference_csv_v2026_10_12.strategylegsproductroot.display = function(value)
  return "STRATEGY.LEGS.PRODUCT.ROOT: "..value
end

-- Dissect: STRATEGY.LEGS.PRODUCT.ROOT
ice_icedataservices_premiumreference_csv_v2026_10_12.strategylegsproductroot.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before STRATEGY.LEGS.PRODUCT.ROOT"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.strategylegsproductroot.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.strategylegsproductroot.quote)
    if length == nil then
      return nil, "STRATEGY.LEGS.PRODUCT.ROOT " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.strategylegsproductroot.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.strategylegsproductroot, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.strategylegsproductroot.display(text))
  end
  return index
end

-- STRATEGY.REVERSE.LEG.INDICATOR
ice_icedataservices_premiumreference_csv_v2026_10_12.strategyreverselegindicator = {}

-- STRATEGY.REVERSE.LEG.INDICATOR ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.strategyreverselegindicator.delimiter = "|"
-- STRATEGY.REVERSE.LEG.INDICATOR is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.strategyreverselegindicator.quote = "\""
-- STRATEGY.REVERSE.LEG.INDICATOR is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.strategyreverselegindicator.encoding = ENC_ASCII

-- Display: STRATEGY.REVERSE.LEG.INDICATOR
ice_icedataservices_premiumreference_csv_v2026_10_12.strategyreverselegindicator.display = function(value)
  return "STRATEGY.REVERSE.LEG.INDICATOR: "..value
end

-- Dissect: STRATEGY.REVERSE.LEG.INDICATOR
ice_icedataservices_premiumreference_csv_v2026_10_12.strategyreverselegindicator.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before STRATEGY.REVERSE.LEG.INDICATOR"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.strategyreverselegindicator.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.strategyreverselegindicator.quote)
    if length == nil then
      return nil, "STRATEGY.REVERSE.LEG.INDICATOR " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.strategyreverselegindicator.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.strategyreverselegindicator, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.strategyreverselegindicator.display(text))
  end
  return index
end

-- STRATEGY.TYPE
ice_icedataservices_premiumreference_csv_v2026_10_12.strategytype = {}

-- STRATEGY.TYPE ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.strategytype.delimiter = "|"
-- STRATEGY.TYPE is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.strategytype.quote = "\""
-- STRATEGY.TYPE is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.strategytype.encoding = ENC_ASCII

-- Display: STRATEGY.TYPE
ice_icedataservices_premiumreference_csv_v2026_10_12.strategytype.display = function(value)
  return "STRATEGY.TYPE: "..value
end

-- Dissect: STRATEGY.TYPE
ice_icedataservices_premiumreference_csv_v2026_10_12.strategytype.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before STRATEGY.TYPE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.strategytype.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.strategytype.quote)
    if length == nil then
      return nil, "STRATEGY.TYPE " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.strategytype.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.strategytype, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.strategytype.display(text))
  end
  return index
end

-- MARGIN.INITIAL.CASH
ice_icedataservices_premiumreference_csv_v2026_10_12.margininitialcash = {}

-- MARGIN.INITIAL.CASH ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.margininitialcash.delimiter = "|"
-- MARGIN.INITIAL.CASH is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.margininitialcash.quote = "\""
-- MARGIN.INITIAL.CASH is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.margininitialcash.encoding = ENC_ASCII

-- Display: MARGIN.INITIAL.CASH
ice_icedataservices_premiumreference_csv_v2026_10_12.margininitialcash.display = function(value)
  return "MARGIN.INITIAL.CASH: "..value
end

-- Dissect: MARGIN.INITIAL.CASH
ice_icedataservices_premiumreference_csv_v2026_10_12.margininitialcash.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before MARGIN.INITIAL.CASH"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.margininitialcash.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.margininitialcash.quote)
    if length == nil then
      return nil, "MARGIN.INITIAL.CASH " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.margininitialcash.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.margininitialcash, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.margininitialcash.display(text))
  end
  return index
end

-- MARGIN.MAINTENANCE.CASH
ice_icedataservices_premiumreference_csv_v2026_10_12.marginmaintenancecash = {}

-- MARGIN.MAINTENANCE.CASH ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.marginmaintenancecash.delimiter = "|"
-- MARGIN.MAINTENANCE.CASH is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.marginmaintenancecash.quote = "\""
-- MARGIN.MAINTENANCE.CASH is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.marginmaintenancecash.encoding = ENC_ASCII

-- Display: MARGIN.MAINTENANCE.CASH
ice_icedataservices_premiumreference_csv_v2026_10_12.marginmaintenancecash.display = function(value)
  return "MARGIN.MAINTENANCE.CASH: "..value
end

-- Dissect: MARGIN.MAINTENANCE.CASH
ice_icedataservices_premiumreference_csv_v2026_10_12.marginmaintenancecash.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before MARGIN.MAINTENANCE.CASH"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.marginmaintenancecash.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.marginmaintenancecash.quote)
    if length == nil then
      return nil, "MARGIN.MAINTENANCE.CASH " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.marginmaintenancecash.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.marginmaintenancecash, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.marginmaintenancecash.display(text))
  end
  return index
end

-- ISDA.TRADE.DEFINITION
ice_icedataservices_premiumreference_csv_v2026_10_12.isdatradedefinition = {}

-- ISDA.TRADE.DEFINITION ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.isdatradedefinition.delimiter = "|"
-- ISDA.TRADE.DEFINITION is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.isdatradedefinition.quote = "\""
-- ISDA.TRADE.DEFINITION is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.isdatradedefinition.encoding = ENC_ASCII

-- Display: ISDA.TRADE.DEFINITION
ice_icedataservices_premiumreference_csv_v2026_10_12.isdatradedefinition.display = function(value)
  return "ISDA.TRADE.DEFINITION: "..value
end

-- Dissect: ISDA.TRADE.DEFINITION
ice_icedataservices_premiumreference_csv_v2026_10_12.isdatradedefinition.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before ISDA.TRADE.DEFINITION"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.isdatradedefinition.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.isdatradedefinition.quote)
    if length == nil then
      return nil, "ISDA.TRADE.DEFINITION " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.isdatradedefinition.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.isdatradedefinition, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.isdatradedefinition.display(text))
  end
  return index
end

-- RESTRUCTURING.TYPE
ice_icedataservices_premiumreference_csv_v2026_10_12.restructuringtype = {}

-- RESTRUCTURING.TYPE ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.restructuringtype.delimiter = "|"
-- RESTRUCTURING.TYPE is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.restructuringtype.quote = "\""
-- RESTRUCTURING.TYPE is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.restructuringtype.encoding = ENC_ASCII

-- Display: RESTRUCTURING.TYPE
ice_icedataservices_premiumreference_csv_v2026_10_12.restructuringtype.display = function(value)
  return "RESTRUCTURING.TYPE: "..value
end

-- Dissect: RESTRUCTURING.TYPE
ice_icedataservices_premiumreference_csv_v2026_10_12.restructuringtype.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before RESTRUCTURING.TYPE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.restructuringtype.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.restructuringtype.quote)
    if length == nil then
      return nil, "RESTRUCTURING.TYPE " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.restructuringtype.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.restructuringtype, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.restructuringtype.display(text))
  end
  return index
end

-- LOCATION.DELIVERY
ice_icedataservices_premiumreference_csv_v2026_10_12.locationdelivery = {}

-- LOCATION.DELIVERY ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.locationdelivery.delimiter = "|"
-- LOCATION.DELIVERY is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.locationdelivery.quote = "\""
-- LOCATION.DELIVERY is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.locationdelivery.encoding = ENC_ASCII

-- Display: LOCATION.DELIVERY
ice_icedataservices_premiumreference_csv_v2026_10_12.locationdelivery.display = function(value)
  return "LOCATION.DELIVERY: "..value
end

-- Dissect: LOCATION.DELIVERY
ice_icedataservices_premiumreference_csv_v2026_10_12.locationdelivery.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before LOCATION.DELIVERY"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.locationdelivery.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.locationdelivery.quote)
    if length == nil then
      return nil, "LOCATION.DELIVERY " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.locationdelivery.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.locationdelivery, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.locationdelivery.display(text))
  end
  return index
end

-- FIRST.NOTICE.DATE
ice_icedataservices_premiumreference_csv_v2026_10_12.firstnoticedate = {}

-- FIRST.NOTICE.DATE ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.firstnoticedate.delimiter = "|"
-- FIRST.NOTICE.DATE is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.firstnoticedate.quote = "\""
-- FIRST.NOTICE.DATE is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.firstnoticedate.encoding = ENC_ASCII

-- Display: FIRST.NOTICE.DATE
ice_icedataservices_premiumreference_csv_v2026_10_12.firstnoticedate.display = function(value)
  return "FIRST.NOTICE.DATE: "..value
end

-- Dissect: FIRST.NOTICE.DATE
ice_icedataservices_premiumreference_csv_v2026_10_12.firstnoticedate.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before FIRST.NOTICE.DATE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.firstnoticedate.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.firstnoticedate.quote)
    if length == nil then
      return nil, "FIRST.NOTICE.DATE " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.firstnoticedate.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.firstnoticedate, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.firstnoticedate.display(text))
  end
  return index
end

-- LAST.NOTICE.DATE
ice_icedataservices_premiumreference_csv_v2026_10_12.lastnoticedate = {}

-- LAST.NOTICE.DATE ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.lastnoticedate.delimiter = "|"
-- LAST.NOTICE.DATE is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.lastnoticedate.quote = "\""
-- LAST.NOTICE.DATE is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.lastnoticedate.encoding = ENC_ASCII

-- Display: LAST.NOTICE.DATE
ice_icedataservices_premiumreference_csv_v2026_10_12.lastnoticedate.display = function(value)
  return "LAST.NOTICE.DATE: "..value
end

-- Dissect: LAST.NOTICE.DATE
ice_icedataservices_premiumreference_csv_v2026_10_12.lastnoticedate.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before LAST.NOTICE.DATE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.lastnoticedate.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.lastnoticedate.quote)
    if length == nil then
      return nil, "LAST.NOTICE.DATE " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.lastnoticedate.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.lastnoticedate, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.lastnoticedate.display(text))
  end
  return index
end

-- DISSEMINATION.FLAG
ice_icedataservices_premiumreference_csv_v2026_10_12.disseminationflag = {}

-- DISSEMINATION.FLAG ends at "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.disseminationflag.delimiter = "|"
-- DISSEMINATION.FLAG is quoted by """ where it holds its delimiter
ice_icedataservices_premiumreference_csv_v2026_10_12.disseminationflag.quote = "\""
-- DISSEMINATION.FLAG is text in Ascii
ice_icedataservices_premiumreference_csv_v2026_10_12.disseminationflag.encoding = ENC_ASCII

-- Display: DISSEMINATION.FLAG
ice_icedataservices_premiumreference_csv_v2026_10_12.disseminationflag.display = function(value)
  return "DISSEMINATION.FLAG: "..value
end

-- Dissect: DISSEMINATION.FLAG
ice_icedataservices_premiumreference_csv_v2026_10_12.disseminationflag.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before DISSEMINATION.FLAG"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_premiumreference_csv_v2026_10_12.disseminationflag.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.disseminationflag.quote)
    if length == nil then
      return nil, "DISSEMINATION.FLAG " .. index
    end
  end
  local text = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_premiumreference_csv_v2026_10_12.disseminationflag.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.disseminationflag, buffer(offset, length), text, ice_icedataservices_premiumreference_csv_v2026_10_12.disseminationflag.display(text))
  end
  return index
end


-----------------------------------------------------------------------
-- Protocol Records
-----------------------------------------------------------------------

-- Record TR
ice_icedataservices_premiumreference_csv_v2026_10_12.record_record_tr = {}

-- The record type TR selects Record TR, which a line of it is shown as
ice_icedataservices_premiumreference_csv_v2026_10_12.record_record_tr.name = "Record TR"

-- Dissect Fields: Record TR
-- Readers: the fields of Record TR end at their own delimiters ("|") or are quoted, so each reads from where the last ended
ice_icedataservices_premiumreference_csv_v2026_10_12.record_record_tr.fields = function(buffer, offset, packet, parent)
  local index = offset
  local failure = nil

  -- Record Type: field 1
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.record_type.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- ENUM.SRC.ID: field 2
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.enumsrcid.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- SYMBOL.TICKER: field 3
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.symbolticker.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- VARIABLE.TICK.SIZE: field 4
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.variableticksize.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- VARIABLE.TICK.SIZE_ALT: field 5
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.variableticksize_alt.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- LOT.SIZE: field 6
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.lotsize.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- ODD.LOT.SIZE: field 7
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.oddlotsize.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- BLOCK.LOT.SIZE: field 8
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.blocklotsize.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- BLOCK.TRADE.CRITERIA.SIZE: field 9
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.blocktradecriteriasize.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- VARIABLE.LOT.SIZE: field 10
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.variablelotsize.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- MIN.ORDER.SIZE: field 11
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.minordersize.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- MIN.TRADE.SIZE: field 12
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.mintradesize.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- MIN.BLOCK.TRADE.SIZE: field 13
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.minblocktradesize.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- LOT.INCREMENT: field 14
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.lotincrement.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- MAX.TRADE.SIZE: field 15
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.maxtradesize.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- CROSS.MAX.QTY: field 16
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.crossmaxqty.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- CONTRACT.SIZE: field 17
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.contractsize.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- BLOCK.QUANTITY.INCREMENT: field 18
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.blockquantityincrement.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- BLOCK.TRADE.CRITERIA.VALUE: field 19
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.blocktradecriteriavalue.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- ICEBERG.ORDER.MIN.EXECUTABLE.SIZE: field 20
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.icebergorderminexecutablesize.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- MAX.ORDER.SIZE: field 21
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.maxordersize.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- CONTRACT.UNITS: field 22
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.contractunits.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- ENUM.CONTRACT.UNITS: field 23
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.enumcontractunits.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- CONTRACT.SIZE.LOCAL: field 24
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.contractsizelocal.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- ENUM.CONTRACT.UNITS.LOCAL: field 25
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.enumcontractunitslocal.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- MULTIPLIER: field 26
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.multiplier.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- LIQUIDITY.PROVIDER: field 27
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.liquidityprovider.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- RFQ.ANONYMITY: field 28
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.rfqanonymity.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- RFQ.DOMAIN: field 29
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.rfqdomain.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- RFQ.MAX.PERCENT.SPREAD: field 30
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.rfqmaxpercentspread.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- RFQ.MAX.QUANTITY: field 31
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.rfqmaxquantity.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- RFQ.MIN.QUANTITY: field 32
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.rfqminquantity.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- BLOCK.INDICATOR: field 33
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.blockindicator.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- DARK.ORDERBOOK: field 34
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.darkorderbook.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- DAY.TRADING.IND: field 35
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.daytradingind.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- FIXING.INDICATOR: field 36
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.fixingindicator.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- LOT.TYPE.IND: field 37
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.lottypeind.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- FRACTIONAL.IND: field 38
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.fractionalind.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- FX.ADJUSTMENT.FACTOR: field 39
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.fxadjustmentfactor.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- TICK.VALUE: field 40
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.tickvalue.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- nothing follows its last field
  if index ~= nil and index <= #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "Record TR: the line has more fields than its layout's 40"
  end
  return index
end

-- Dissect: Record TR
ice_icedataservices_premiumreference_csv_v2026_10_12.record_record_tr.dissect = function(buffer, offset, packet, parent)
  local element = parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.record_record_tr, buffer(), "Record TR", "Record TR")
  return ice_icedataservices_premiumreference_csv_v2026_10_12.record_record_tr.fields(buffer, offset, packet, element)
end

-- Record ASRDP
ice_icedataservices_premiumreference_csv_v2026_10_12.record_record_asrdp = {}

-- The record type ASRDP selects Record ASRDP, which a line of it is shown as
ice_icedataservices_premiumreference_csv_v2026_10_12.record_record_asrdp.name = "Record ASRDP"

-- Dissect Fields: Record ASRDP
-- Readers: the fields of Record ASRDP end at their own delimiters ("|") or are quoted, so each reads from where the last ended
ice_icedataservices_premiumreference_csv_v2026_10_12.record_record_asrdp.fields = function(buffer, offset, packet, parent)
  local index = offset
  local failure = nil

  -- Record Type: field 1
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.record_type.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- ENUM.SRC.ID: field 2
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.enumsrcid.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- SYMBOL.TICKER: field 3
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.symbolticker.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- FIRST.SETTLEMENT.DATE: field 4
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.firstsettlementdate.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- SETTLE.IND: field 5
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.settleind.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- SECOND.SETTLEMENT.DATE: field 6
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.secondsettlementdate.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- FINAL.SETTLE.DATE: field 7
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.finalsettledate.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- SETTLEMENT.CYCLE: field 8
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.settlementcycle.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- EXPIRATION.CYCLE: field 9
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.expirationcycle.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- DELIVERY.DATE: field 10
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.deliverydate.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- DELIVERY.START.DATE: field 11
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.deliverystartdate.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- DELIVERY.END.DATE: field 12
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.deliveryenddate.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- EXCH.DAY.CODE: field 13
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.exchdaycode.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- EXCH.WEEK.CODE: field 14
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.exchweekcode.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- EXCH.MONTH.CODE: field 15
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.exchmonthcode.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- EXCH.YEAR.CODE: field 16
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.exchyearcode.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- ENUM.LOCATION.DELIVERY: field 17
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.enumlocationdelivery.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- MARGIN.ELIGIBLE.IND: field 18
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.margineligibleind.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- MONEYNESS: field 19
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.moneyness.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- ISSUED.AMOUNT: field 20
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.issuedamount.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- BENCHMARK.TERM: field 21
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.benchmarkterm.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- PERFORMANCE.PERIOD: field 22
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.performanceperiod.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- DAYS.CURRENT.COUPON.PERIOD: field 23
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.dayscurrentcouponperiod.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- CONVERSION.RATIO.STRING: field 24
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.conversionratiostring.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- ENUM.STRATEGY.TYPE: field 25
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.enumstrategytype.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- STRATEGY.LEGS.LOCAL.CODE: field 26
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.strategylegslocalcode.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- STRATEGY.LEGS.LOCAL.CODE2: field 27
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.strategylegslocalcode2.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- STRATEGY.LEGS.MIC: field 28
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.strategylegsmic.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- STRATEGY.LEGS.PRODUCT.ROOT: field 29
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.strategylegsproductroot.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- STRATEGY.REVERSE.LEG.INDICATOR: field 30
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.strategyreverselegindicator.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- STRATEGY.TYPE: field 31
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.strategytype.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- MARGIN.INITIAL.CASH: field 32
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.margininitialcash.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- MARGIN.MAINTENANCE.CASH: field 33
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.marginmaintenancecash.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- ISDA.TRADE.DEFINITION: field 34
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.isdatradedefinition.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- RESTRUCTURING.TYPE: field 35
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.restructuringtype.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- LOCATION.DELIVERY: field 36
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.locationdelivery.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- FIRST.NOTICE.DATE: field 37
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.firstnoticedate.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- LAST.NOTICE.DATE: field 38
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.lastnoticedate.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- DISSEMINATION.FLAG: field 39
  index, failure = ice_icedataservices_premiumreference_csv_v2026_10_12.disseminationflag.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- nothing follows its last field
  if index ~= nil and index <= #ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current then
    return nil, "Record ASRDP: the line has more fields than its layout's 39"
  end
  return index
end

-- Dissect: Record ASRDP
ice_icedataservices_premiumreference_csv_v2026_10_12.record_record_asrdp.dissect = function(buffer, offset, packet, parent)
  local element = parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.record_record_asrdp, buffer(), "Record ASRDP", "Record ASRDP")
  return ice_icedataservices_premiumreference_csv_v2026_10_12.record_record_asrdp.fields(buffer, offset, packet, element)
end

-- The record each record type selects: a line's first field, Record Type
ice_icedataservices_premiumreference_csv_v2026_10_12.records = {
  ["TR"] = ice_icedataservices_premiumreference_csv_v2026_10_12.record_record_tr,
  ["ASRDP"] = ice_icedataservices_premiumreference_csv_v2026_10_12.record_record_asrdp,
}


-----------------------------------------------------------------------
-- Protocol Lines
-----------------------------------------------------------------------

-- The text between a line's fields, its Packet rule's Delimiter: "|"
ice_icedataservices_premiumreference_csv_v2026_10_12.delimiter = "|"

-- The character ending a line, its Packet rule's Terminator: 10
ice_icedataservices_premiumreference_csv_v2026_10_12.terminator = "\010"

-- A layout header line, its header record named: the record type it lays out, then each field its
-- lines hold, the line split at its delimiter after its prefix
ice_icedataservices_premiumreference_csv_v2026_10_12.layout = function(buffer, packet, parent, header)
  packet.cols.info = header.name
  local item = parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.layout, buffer(), header.name, header.name)
  local starts, lengths = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.split(#header.prefix, header.delimiter)
  item:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.layout_letter, buffer(starts[1], lengths[1]))
  for index = 2, #starts do
    local range = buffer(starts[index], lengths[index])
    item:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.layout_column, range, range:string(ENC_ASCII), "Field " .. index .. ": " .. range:string(ENC_ASCII))
  end
end
-- The layouts a file states in its header, in model order: each header line, the header record it is,
-- the prefix and delimiter it is split at, and how it is shown
ice_icedataservices_premiumreference_csv_v2026_10_12.variants = {
  {
    name = "PremiumReference.v2026.10.12",
    headers = {
      { text = "TR|ENUM.SRC.ID|SYMBOL.TICKER|VARIABLE.TICK.SIZE|VARIABLE.TICK.SIZE_ALT|LOT.SIZE|ODD.LOT.SIZE|BLOCK.LOT.SIZE|BLOCK.TRADE.CRITERIA.SIZE|VARIABLE.LOT.SIZE|MIN.ORDER.SIZE|MIN.TRADE.SIZE|MIN.BLOCK.TRADE.SIZE|LOT.INCREMENT|MAX.TRADE.SIZE|CROSS.MAX.QTY|CONTRACT.SIZE|BLOCK.QUANTITY.INCREMENT|BLOCK.TRADE.CRITERIA.VALUE|ICEBERG.ORDER.MIN.EXECUTABLE.SIZE|MAX.ORDER.SIZE|CONTRACT.UNITS|ENUM.CONTRACT.UNITS|CONTRACT.SIZE.LOCAL|ENUM.CONTRACT.UNITS.LOCAL|MULTIPLIER|LIQUIDITY.PROVIDER|RFQ.ANONYMITY|RFQ.DOMAIN|RFQ.MAX.PERCENT.SPREAD|RFQ.MAX.QUANTITY|RFQ.MIN.QUANTITY|BLOCK.INDICATOR|DARK.ORDERBOOK|DAY.TRADING.IND|FIXING.INDICATOR|LOT.TYPE.IND|FRACTIONAL.IND|FX.ADJUSTMENT.FACTOR|TICK.VALUE", name = "Layout TR", prefix = "", delimiter = "|", show = ice_icedataservices_premiumreference_csv_v2026_10_12.layout },
      { text = "ASRDP|ENUM.SRC.ID|SYMBOL.TICKER|FIRST.SETTLEMENT.DATE|SETTLE.IND|SECOND.SETTLEMENT.DATE|FINAL.SETTLE.DATE|SETTLEMENT.CYCLE|EXPIRATION.CYCLE|DELIVERY.DATE|DELIVERY.START.DATE|DELIVERY.END.DATE|EXCH.DAY.CODE|EXCH.WEEK.CODE|EXCH.MONTH.CODE|EXCH.YEAR.CODE|ENUM.LOCATION.DELIVERY|MARGIN.ELIGIBLE.IND|MONEYNESS|ISSUED.AMOUNT|BENCHMARK.TERM|PERFORMANCE.PERIOD|DAYS.CURRENT.COUPON.PERIOD|CONVERSION.RATIO.STRING|ENUM.STRATEGY.TYPE|STRATEGY.LEGS.LOCAL.CODE|STRATEGY.LEGS.LOCAL.CODE2|STRATEGY.LEGS.MIC|STRATEGY.LEGS.PRODUCT.ROOT|STRATEGY.REVERSE.LEG.INDICATOR|STRATEGY.TYPE|MARGIN.INITIAL.CASH|MARGIN.MAINTENANCE.CASH|ISDA.TRADE.DEFINITION|RESTRUCTURING.TYPE|LOCATION.DELIVERY|FIRST.NOTICE.DATE|LAST.NOTICE.DATE|DISSEMINATION.FLAG", name = "Layout ASRDP", prefix = "", delimiter = "|", show = ice_icedataservices_premiumreference_csv_v2026_10_12.layout },
    },
  },
}

-- The layout the file's lines are read by: the one its file handler found, the first where none did
ice_icedataservices_premiumreference_csv_v2026_10_12.variant = function()
  if ice_icedataservices_premiumreference_csv_v2026_10_12.file == nil or ice_icedataservices_premiumreference_csv_v2026_10_12.file.variant == nil then
    return 1
  end
  return ice_icedataservices_premiumreference_csv_v2026_10_12.file.variant
end

-- A line the layout does not read, and why: its fields, as they are
ice_icedataservices_premiumreference_csv_v2026_10_12.outside = function(buffer, packet, parent, reason)
  packet.cols.info = "Line Outside Layout"
  local item = parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.fields.line_outside_layout, buffer(), reason, "Line Outside Layout: " .. reason)
  item:add_proto_expert_info(omi_ice_icedataservices_premiumreference_csv_v2026_10_12.experts.line_outside_layout, reason)
  local starts, lengths = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.split(0, ice_icedataservices_premiumreference_csv_v2026_10_12.delimiter)
  for index = 1, #starts do
    local range = buffer(starts[index], lengths[index])
    item:add(range, "Field " .. index .. ": " .. range:string(ENC_ASCII))
  end
end

-- The header line of the layout a line is, nil for a line that is none
ice_icedataservices_premiumreference_csv_v2026_10_12.headed = function(line, variant)
  for index, header in ipairs(ice_icedataservices_premiumreference_csv_v2026_10_12.variants[variant].headers) do
    if line == header.text then
      return header
    end
  end
  return nil
end

-- A line's record type: its first field, Record Type, to its delimiter, unquoted; none where its quote is not closed
ice_icedataservices_premiumreference_csv_v2026_10_12.typed = function()
  local length = ice_icedataservices_premiumreference_csv_v2026_10_12.lines.quoted(0, ice_icedataservices_premiumreference_csv_v2026_10_12.record_type.delimiter, ice_icedataservices_premiumreference_csv_v2026_10_12.record_type.quote)
  if length == nil then
    return ""
  end
  return ice_icedataservices_premiumreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current, 1, length), ice_icedataservices_premiumreference_csv_v2026_10_12.record_type.quote)
end

-- Dissect a line: a header line, or the record its record type selects, or a line outside the layout
ice_icedataservices_premiumreference_csv_v2026_10_12.line = function(buffer, packet, parent)
  local line = buffer:raw()
  ice_icedataservices_premiumreference_csv_v2026_10_12.lines.current = line
  local header = ice_icedataservices_premiumreference_csv_v2026_10_12.headed(line, ice_icedataservices_premiumreference_csv_v2026_10_12.variant())
  if header ~= nil then
    return header.show(buffer, packet, parent, header)
  end

  local recordtype = ice_icedataservices_premiumreference_csv_v2026_10_12.typed()
  local record = ice_icedataservices_premiumreference_csv_v2026_10_12.records[recordtype]
  if record == nil then
    return ice_icedataservices_premiumreference_csv_v2026_10_12.outside(buffer, packet, parent, "Record Type \"" .. recordtype .. "\" selects no record")
  end

  -- read first with no tree, so a line its record does not read is shown whole
  local index, failure = record.fields(buffer, 0, packet, nil)
  if failure ~= nil then
    return ice_icedataservices_premiumreference_csv_v2026_10_12.outside(buffer, packet, parent, failure)
  end

  packet.cols.info = record.name
  record.dissect(buffer, 0, packet, parent)
end
-- Dissect Ice IceDataServices PremiumReference Csv 2026.10.12
function omi_ice_icedataservices_premiumreference_csv_v2026_10_12.dissector(buffer, packet, parent)
  packet.cols.protocol = omi_ice_icedataservices_premiumreference_csv_v2026_10_12.name

  local protocol = parent:add(omi_ice_icedataservices_premiumreference_csv_v2026_10_12, buffer(), omi_ice_icedataservices_premiumreference_csv_v2026_10_12.description, "(" .. buffer:len() .. " Bytes)")
  return ice_icedataservices_premiumreference_csv_v2026_10_12.line(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- File Lines
-----------------------------------------------------------------------

-- A file's line, the one at an offset or with none the next, to the terminator: its offset, its text,
-- and its frame's time. The file is read a block at a time, the block kept in the capture's private
-- table; a line read again reads a block of its own
ice_icedataservices_premiumreference_csv_v2026_10_12.read = function(file, capture, offset)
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
    local ends = string.find(block.data, ice_icedataservices_premiumreference_csv_v2026_10_12.terminator, block.at, true)
    if ends ~= nil then
      start = block.offset + block.at - 1
      line = string.sub(block.data, block.at, ends - 1)
      block.at = ends + #ice_icedataservices_premiumreference_csv_v2026_10_12.terminator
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
  -- no record states a time a line is split to, so a frame has none
  return start, line
end

-----------------------------------------------------------------------
-- File Handler
-----------------------------------------------------------------------

-- File handler state
ice_icedataservices_premiumreference_csv_v2026_10_12.file = {}

-- Exported pdu tags each frame starts with: the dissector it is for, then the end of the tags
ice_icedataservices_premiumreference_csv_v2026_10_12.file.prefix = "\000\012\000\056omi.ice.icedataservices.premiumreference.csv.v2026.10.12\000\000\000\000"

-- The text a file of each layout starts with
ice_icedataservices_premiumreference_csv_v2026_10_12.file.signatures = {
  "TR|ENUM.SRC.ID|SYMBOL.TICKER|VARIABLE.TICK.SIZE|VARIABLE.TICK.SIZE_ALT|LOT.SIZE|ODD.LOT.SIZE|BLOCK.LOT.SIZE|BLOCK.TRADE.CRITERIA.SIZE|VARIABLE.LOT.SIZE|MIN.ORDER.SIZE|MIN.TRADE.SIZE|MIN.BLOCK.TRADE.SIZE|LOT.INCREMENT|MAX.TRADE.SIZE|CROSS.MAX.QTY|CONTRACT.SIZE|BLOCK.QUANTITY.INCREMENT|BLOCK.TRADE.CRITERIA.VALUE|ICEBERG.ORDER.MIN.EXECUTABLE.SIZE|MAX.ORDER.SIZE|CONTRACT.UNITS|ENUM.CONTRACT.UNITS|CONTRACT.SIZE.LOCAL|ENUM.CONTRACT.UNITS.LOCAL|MULTIPLIER|LIQUIDITY.PROVIDER|RFQ.ANONYMITY|RFQ.DOMAIN|RFQ.MAX.PERCENT.SPREAD|RFQ.MAX.QUANTITY|RFQ.MIN.QUANTITY|BLOCK.INDICATOR|DARK.ORDERBOOK|DAY.TRADING.IND|FIXING.INDICATOR|LOT.TYPE.IND|FRACTIONAL.IND|FX.ADJUSTMENT.FACTOR|TICK.VALUE\010ASRDP|ENUM.SRC.ID|SYMBOL.TICKER|FIRST.SETTLEMENT.DATE|SETTLE.IND|SECOND.SETTLEMENT.DATE|FINAL.SETTLE.DATE|SETTLEMENT.CYCLE|EXPIRATION.CYCLE|DELIVERY.DATE|DELIVERY.START.DATE|DELIVERY.END.DATE|EXCH.DAY.CODE|EXCH.WEEK.CODE|EXCH.MONTH.CODE|EXCH.YEAR.CODE|ENUM.LOCATION.DELIVERY|MARGIN.ELIGIBLE.IND|MONEYNESS|ISSUED.AMOUNT|BENCHMARK.TERM|PERFORMANCE.PERIOD|DAYS.CURRENT.COUPON.PERIOD|CONVERSION.RATIO.STRING|ENUM.STRATEGY.TYPE|STRATEGY.LEGS.LOCAL.CODE|STRATEGY.LEGS.LOCAL.CODE2|STRATEGY.LEGS.MIC|STRATEGY.LEGS.PRODUCT.ROOT|STRATEGY.REVERSE.LEG.INDICATOR|STRATEGY.TYPE|MARGIN.INITIAL.CASH|MARGIN.MAINTENANCE.CASH|ISDA.TRADE.DEFINITION|RESTRUCTURING.TYPE|LOCATION.DELIVERY|FIRST.NOTICE.DATE|LAST.NOTICE.DATE|DISSEMINATION.FLAG\010",
}

-- The layout a file's first bytes are the signature of, or nil for a file of no layout
ice_icedataservices_premiumreference_csv_v2026_10_12.file.layout = function(file)
  local first = file:read(1399)
  if first == nil then
    return nil
  end
  for index, signature in ipairs(ice_icedataservices_premiumreference_csv_v2026_10_12.file.signatures) do
    if first:sub(1, #signature) == signature then
      return index
    end
  end
  return nil
end

-- A record read into a frame, the one at an offset or with none the next: its offset, nil at the end of the file
ice_icedataservices_premiumreference_csv_v2026_10_12.file.frame = function(file, capture, frame, offset)
  local at, data, seconds, nanoseconds = ice_icedataservices_premiumreference_csv_v2026_10_12.read(file, capture, offset)
  if at == nil then
    return nil
  end
  data = ice_icedataservices_premiumreference_csv_v2026_10_12.file.prefix .. data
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

-- Ice IceDataServices PremiumReference Csv 2026.10.12 (Omi) file handler: a magic number reader, its signatures the magic
ice_icedataservices_premiumreference_csv_v2026_10_12.file.handler = FileHandler.new("Ice IceDataServices PremiumReference Csv 2026.10.12 (Omi)", "omi_ice_icedataservices_premiumreference_csv_v2026_10_12", "Ice IceDataServices PremiumReference Csv 2026.10.12 (Omi) file", "rm")

-- A file of a layout is this protocol's; read from its start, so its first line is the first frame
ice_icedataservices_premiumreference_csv_v2026_10_12.file.handler.read_open = function(file, capture)
  local layout = ice_icedataservices_premiumreference_csv_v2026_10_12.file.layout(file)
  if layout == nil then
    return false
  end
  ice_icedataservices_premiumreference_csv_v2026_10_12.file.variant = layout
  file:seek("set", 0)
  capture.private_table = {}
  capture.encap = wtap_encaps.WIRESHARK_UPPER_PDU
  capture.time_precision = wtap_tsprecs.NSEC
  return true
end

-- The next record, returning its offset in the file
ice_icedataservices_premiumreference_csv_v2026_10_12.file.handler.read = function(file, capture, frame)
  local offset = ice_icedataservices_premiumreference_csv_v2026_10_12.file.frame(file, capture, frame, nil)
  if offset == nil then
    return false
  end
  return offset
end

-- The record at an offset read before
ice_icedataservices_premiumreference_csv_v2026_10_12.file.handler.seek_read = function(file, capture, frame, offset)
  return ice_icedataservices_premiumreference_csv_v2026_10_12.file.frame(file, capture, frame, offset) ~= nil
end

-- Nothing is held open beyond the file Wireshark closes
ice_icedataservices_premiumreference_csv_v2026_10_12.file.handler.read_close = function(file, capture)
  return true
end

ice_icedataservices_premiumreference_csv_v2026_10_12.file.handler.seq_read_close = function(file, capture)
  return true
end

-- Register Ice IceDataServices PremiumReference Csv 2026.10.12 (Omi) files
register_filehandler(ice_icedataservices_premiumreference_csv_v2026_10_12.file.handler)
