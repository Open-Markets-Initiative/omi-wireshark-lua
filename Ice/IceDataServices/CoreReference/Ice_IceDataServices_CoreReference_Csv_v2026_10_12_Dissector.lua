-----------------------------------------------------------------------
-- Ice IceDataServices CoreReference Csv v2026.10.12 Lua Wireshark Dissector
--
-- Protocol:
--   Organization: Intercontinental Exchange
--   Version: 2026.10.12
--   Publication: Monday, October 12, 2026
--   Model: Ice.IceDataServices.CoreReference.Csv.v2026.10.12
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

-- Ice IceDataServices CoreReference Csv 2026.10.12 Protocol
local omi_ice_icedataservices_corereference_csv_v2026_10_12 = Proto("Omi.Ice.IceDataServices.CoreReference.Csv.v2026.10.12", "Ice IceDataServices CoreReference Csv 2026.10.12")

-- Protocol table
local ice_icedataservices_corereference_csv_v2026_10_12 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Ice IceDataServices CoreReference Csv 2026.10.12 Fields
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.record_record_dc = ProtoField.new("Record DC", "ice.icedataservices.corereference.csv.v2026.10.12.record.recorddc", ftypes.STRING, nil, nil)
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.record_record_asrd = ProtoField.new("Record ASRD", "ice.icedataservices.corereference.csv.v2026.10.12.record.recordasrd", ftypes.STRING, nil, nil)
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.record_record_mktp = ProtoField.new("Record MKTP", "ice.icedataservices.corereference.csv.v2026.10.12.record.recordmktp", ftypes.STRING, nil, nil)
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.record_type = ProtoField.new("Record Type", "ice.icedataservices.corereference.csv.v2026.10.12.recordtype", ftypes.STRING, nil, nil, nil, "The table a line belongs to")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.enumsrcid = ProtoField.new("ENUM.SRC.ID", "ice.icedataservices.corereference.csv.v2026.10.12.enumsrcid", ftypes.INT64, nil, nil, nil, "Wire Protocol source ID.")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.symbolticker = ProtoField.new("SYMBOL.TICKER", "ice.icedataservices.corereference.csv.v2026.10.12.symbolticker", ftypes.STRING, nil, nil, nil, "Wire Protocol symbol")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.instr_name2 = ProtoField.new("INSTR_NAME2", "ice.icedataservices.corereference.csv.v2026.10.12.instr_name2", ftypes.STRING, nil, nil, nil, "Instrument description. Naming syntax and format are usually a Consolidated Feed proprietary version, though in some cases will be an individual excha")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.instr_namelocal = ProtoField.new("INSTR_NAME.LOCAL", "ice.icedataservices.corereference.csv.v2026.10.12.instr_namelocal", ftypes.STRING, nil, nil, nil, "Instrument description sourced from official data source (i.e. Exchange Feed). This field may contain HTML escape characters.")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.instr_namelocallang = ProtoField.new("INSTR_NAME.LOCAL.LANG", "ice.icedataservices.corereference.csv.v2026.10.12.instr_namelocallang", ftypes.STRING, nil, nil, nil, "The DC column INSTR_NAME.LOCAL.LANG; no document describes it")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.instr_namesimplifiedchinese = ProtoField.new("INSTR_NAME.SIMPLIFIED.CHINESE", "ice.icedataservices.corereference.csv.v2026.10.12.instr_namesimplifiedchinese", ftypes.STRING, nil, nil, nil, "The DC column INSTR_NAME.SIMPLIFIED.CHINESE; no document describes it")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.enuminstrtype = ProtoField.new("ENUM.INSTR.TYPE", "ice.icedataservices.corereference.csv.v2026.10.12.enuminstrtype", ftypes.INT64, nil, nil, nil, "Enumerated instrument type. Used in conjunction with CTF field 'INSTR.TYPE'.")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.instrlocal_type = ProtoField.new("INSTR.LOCAL_TYPE", "ice.icedataservices.corereference.csv.v2026.10.12.instrlocal_type", ftypes.STRING, nil, nil, nil, "Local instrument type. See enumerated values.")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.instrlocal_type2 = ProtoField.new("INSTR.LOCAL_TYPE2", "ice.icedataservices.corereference.csv.v2026.10.12.instrlocal_type2", ftypes.STRING, nil, nil, nil, "Alternative local instrument type. See enumerated values.")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.instrlocal_type3 = ProtoField.new("INSTR.LOCAL_TYPE3", "ice.icedataservices.corereference.csv.v2026.10.12.instrlocal_type3", ftypes.STRING, nil, nil, nil, "Alternative local instrument type. See enumerated values.")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.underlyinginstrtype = ProtoField.new("UNDERLYING.INSTR.TYPE", "ice.icedataservices.corereference.csv.v2026.10.12.underlyinginstrtype", ftypes.INT64, nil, nil, nil, "Underlying instrument type. See enumerated values.")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.cfi_code = ProtoField.new("CFI_CODE", "ice.icedataservices.corereference.csv.v2026.10.12.cfi_code", ftypes.STRING, nil, nil, nil, "Indicates the type of security using ISO 10962 standard. Classification of Financial Instruments (CFI Code) values.")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.bloombergexchcode = ProtoField.new("BLOOMBERG.EXCH.CODE", "ice.icedataservices.corereference.csv.v2026.10.12.bloombergexchcode", ftypes.STRING, nil, nil, nil, "Bloomberg Exchange Code")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.bloombergfeedsrc = ProtoField.new("BLOOMBERG.FEED.SRC", "ice.icedataservices.corereference.csv.v2026.10.12.bloombergfeedsrc", ftypes.STRING, nil, nil, nil, "The DC column BLOOMBERG.FEED.SRC; no document describes it")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.bloombergsecnumdes = ProtoField.new("BLOOMBERG.SEC.NUM.DES", "ice.icedataservices.corereference.csv.v2026.10.12.bloombergsecnumdes", ftypes.STRING, nil, nil, nil, "Bloomberg Security ID Number Description")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.enumbloombergsectordesc = ProtoField.new("ENUM.BLOOMBERG.SECTOR.DESC", "ice.icedataservices.corereference.csv.v2026.10.12.enumbloombergsectordesc", ftypes.INT64, nil, nil, nil, "Bloomberg Market Sector Description. Used in conjunction with BLOOMBERG.SECTOR.DESC")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.enumbloombergsecuritytype = ProtoField.new("ENUM.BLOOMBERG.SECURITY.TYPE", "ice.icedataservices.corereference.csv.v2026.10.12.enumbloombergsecuritytype", ftypes.INT64, nil, nil, nil, "Bloomberg Security Type. Used in conjunction with BLOOMBERG.SECURITY.TYPE")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.citycode = ProtoField.new("CITY.CODE", "ice.icedataservices.corereference.csv.v2026.10.12.citycode", ftypes.STRING, nil, nil, nil, "City code.")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.countrycode = ProtoField.new("COUNTRY.CODE", "ice.icedataservices.corereference.csv.v2026.10.12.countrycode", ftypes.STRING, nil, nil, nil, "The DC column COUNTRY.CODE; no document describes it")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.enumregionname = ProtoField.new("ENUM.REGION.NAME", "ice.icedataservices.corereference.csv.v2026.10.12.enumregionname", ftypes.STRING, nil, nil, nil, "The DC column ENUM.REGION.NAME; no document describes it")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.regioncode = ProtoField.new("REGION.CODE", "ice.icedataservices.corereference.csv.v2026.10.12.regioncode", ftypes.STRING, nil, nil, nil, "Region code.")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.incorporationcountry = ProtoField.new("INCORPORATION.COUNTRY", "ice.icedataservices.corereference.csv.v2026.10.12.incorporationcountry", ftypes.STRING, nil, nil, nil, "The DC column INCORPORATION.COUNTRY; no document describes it")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.rtssub_markettype = ProtoField.new("RTS.SUB_MARKET.TYPE", "ice.icedataservices.corereference.csv.v2026.10.12.rtssub_markettype", ftypes.STRING, nil, nil, nil, "Item Fragmentation indicator - used to differentiate RTS Symbols on the same Source ID when they represent the same security/item. See enumerated values.")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.bondtype = ProtoField.new("BOND.TYPE", "ice.icedataservices.corereference.csv.v2026.10.12.bondtype", ftypes.INT64, nil, nil, nil, "Specifies the type of fixed income security. Values: 1 = Bill 2 = Bond 4 = Bond Floating")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.enummarketsectoridc = ProtoField.new("ENUM.MARKET.SECTOR.IDC", "ice.icedataservices.corereference.csv.v2026.10.12.enummarketsectoridc", ftypes.INT64, nil, nil, nil, "The DC column ENUM.MARKET.SECTOR.IDC; no document describes it")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.fundindex_membership = ProtoField.new("FUND.INDEX_MEMBERSHIP", "ice.icedataservices.corereference.csv.v2026.10.12.fundindex_membership", ftypes.STRING, nil, nil, nil, "The DC column FUND.INDEX_MEMBERSHIP; no document describes it")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.enummarketsub_sectoridc = ProtoField.new("ENUM.MARKET.SUB_SECTOR.IDC", "ice.icedataservices.corereference.csv.v2026.10.12.enummarketsub_sectoridc", ftypes.INT64, nil, nil, nil, "The DC column ENUM.MARKET.SUB_SECTOR.IDC; no document describes it")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.fundlocal_ind_sector = ProtoField.new("FUND.LOCAL_IND_SECTOR", "ice.icedataservices.corereference.csv.v2026.10.12.fundlocal_ind_sector", ftypes.STRING, nil, nil, nil, "Local industry sector. See enumerated values.")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.issuername = ProtoField.new("ISSUER.NAME", "ice.icedataservices.corereference.csv.v2026.10.12.issuername", ftypes.STRING, nil, nil, nil, "States the name of the company/institute which has issued the asset in question.")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.issuersymbol = ProtoField.new("ISSUER.SYMBOL", "ice.icedataservices.corereference.csv.v2026.10.12.issuersymbol", ftypes.STRING, nil, nil, nil, "The DC column ISSUER.SYMBOL; no document describes it")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.referenceinstrumentindicator = ProtoField.new("REFERENCE.INSTRUMENT.INDICATOR", "ice.icedataservices.corereference.csv.v2026.10.12.referenceinstrumentindicator", ftypes.INT64, nil, nil, nil, "The DC column REFERENCE.INSTRUMENT.INDICATOR; no document describes it")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.shariaind = ProtoField.new("SHARIA.IND", "ice.icedataservices.corereference.csv.v2026.10.12.shariaind", ftypes.INT64, nil, nil, nil, "Indication of Sharia compliance. The instrument may comply with a variety of Islamic rules, such as appointing a Sharia board, carrying out an annual")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.stocktype = ProtoField.new("STOCK.TYPE", "ice.icedataservices.corereference.csv.v2026.10.12.stocktype", ftypes.STRING, nil, nil, nil, "The DC column STOCK.TYPE; no document describes it")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.userdefinedinstrument = ProtoField.new("USER.DEFINED.INSTRUMENT", "ice.icedataservices.corereference.csv.v2026.10.12.userdefinedinstrument", ftypes.INT64, nil, nil, nil, "Indicates if an instrument is a user defined instrument (0 = No, 1 =Yes)")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.blocktradeprecision = ProtoField.new("BLOCK.TRADE.PRECISION", "ice.icedataservices.corereference.csv.v2026.10.12.blocktradeprecision", ftypes.STRING, nil, nil, nil, "The DC column BLOCK.TRADE.PRECISION; no document describes it")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.displayprecision = ProtoField.new("DISPLAY.PRECISION", "ice.icedataservices.corereference.csv.v2026.10.12.displayprecision", ftypes.INT64, nil, nil, nil, "Number of decimal places applied to price fields.")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.recordprecision = ProtoField.new("RECORD.PRECISION", "ice.icedataservices.corereference.csv.v2026.10.12.recordprecision", ftypes.INT64, nil, nil, nil, "Decimal precision. This value can be 1 through 9. Does not appear in CTF output.")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.abrvcurrency = ProtoField.new("ABRV.CURRENCY", "ice.icedataservices.corereference.csv.v2026.10.12.abrvcurrency", ftypes.STRING, nil, nil, nil, "3-character currency code")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.calculationcurrency = ProtoField.new("CALCULATION.CURRENCY", "ice.icedataservices.corereference.csv.v2026.10.12.calculationcurrency", ftypes.STRING, nil, nil, nil, "Currency that is commonly converted to for index and funds before calculating NAV or Index price. ISO 4217 as standard - or INDEX for index calculation Value: BRL")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.currency = ProtoField.new("CURRENCY", "ice.icedataservices.corereference.csv.v2026.10.12.currency", ftypes.STRING, nil, nil, nil, "The DC column CURRENCY; no document describes it")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.currencystring = ProtoField.new("CURRENCY.STRING", "ice.icedataservices.corereference.csv.v2026.10.12.currencystring", ftypes.STRING, nil, nil, nil, "Currency code, typically the standard ISO code Value: XXP")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.enumcurrency = ProtoField.new("ENUM.CURRENCY", "ice.icedataservices.corereference.csv.v2026.10.12.enumcurrency", ftypes.INT64, nil, nil, nil, "Currency enumeration. (The CSP outputs octal digits in DDF mode and alpha code in CTF mode.)")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.fundrecordstatus = ProtoField.new("FUND.RECORD.STATUS", "ice.icedataservices.corereference.csv.v2026.10.12.fundrecordstatus", ftypes.STRING, nil, nil, nil, "Instrument Status that indicates if a particular instrument is active and/or available for trading, delisted or going through a corporate action. See")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.productroot = ProtoField.new("PRODUCT.ROOT", "ice.icedataservices.corereference.csv.v2026.10.12.productroot", ftypes.STRING, nil, nil, nil, "The primary product root code for a series of futures or options. Presented in ICE symbol format.")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.productroot_2 = ProtoField.new("PRODUCT.ROOT_2", "ice.icedataservices.corereference.csv.v2026.10.12.productroot_2", ftypes.STRING, nil, nil, nil, "The ASRD column PRODUCT.ROOT_2; no document describes it")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.productroot_3 = ProtoField.new("PRODUCT.ROOT_3", "ice.icedataservices.corereference.csv.v2026.10.12.productroot_3", ftypes.STRING, nil, nil, nil, "The ASRD column PRODUCT.ROOT_3; no document describes it")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.exchproductroot = ProtoField.new("EXCH.PRODUCT.ROOT", "ice.icedataservices.corereference.csv.v2026.10.12.exchproductroot", ftypes.STRING, nil, nil, nil, "The primary exchange product root for a group of instruments with common characteristics. Primarily used for Futures, Options, and Strategies.")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.exchproductroot_2 = ProtoField.new("EXCH.PRODUCT.ROOT_2", "ice.icedataservices.corereference.csv.v2026.10.12.exchproductroot_2", ftypes.STRING, nil, nil, nil, "The ASRD column EXCH.PRODUCT.ROOT_2; no document describes it")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.exchproductroot_3 = ProtoField.new("EXCH.PRODUCT.ROOT_3", "ice.icedataservices.corereference.csv.v2026.10.12.exchproductroot_3", ftypes.STRING, nil, nil, nil, "The ASRD column EXCH.PRODUCT.ROOT_3; no document describes it")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.clearingcoderoot = ProtoField.new("CLEARING.CODE.ROOT", "ice.icedataservices.corereference.csv.v2026.10.12.clearingcoderoot", ftypes.STRING, nil, nil, nil, "The ASRD column CLEARING.CODE.ROOT; no document describes it")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.exchproductcode = ProtoField.new("EXCH.PRODUCT.CODE", "ice.icedataservices.corereference.csv.v2026.10.12.exchproductcode", ftypes.STRING, nil, nil, nil, "The primary product root code for a series of futures or options. Exchange provided.")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.symbolexchtickerreferencesession_1 = ProtoField.new("SYMBOL.EXCH.TICKER.REFERENCE.SESSION_1", "ice.icedataservices.corereference.csv.v2026.10.12.symbolexchtickerreferencesession_1", ftypes.STRING, nil, nil, nil, "The ASRD column SYMBOL.EXCH.TICKER.REFERENCE.SESSION_1; no document describes it")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.symbolexchtickerreferencesession_2 = ProtoField.new("SYMBOL.EXCH.TICKER.REFERENCE.SESSION_2", "ice.icedataservices.corereference.csv.v2026.10.12.symbolexchtickerreferencesession_2", ftypes.STRING, nil, nil, nil, "The ASRD column SYMBOL.EXCH.TICKER.REFERENCE.SESSION_2; no document describes it")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.firsttradingdate = ProtoField.new("FIRST.TRADING.DATE", "ice.icedataservices.corereference.csv.v2026.10.12.firsttradingdate", ftypes.INT64, nil, nil, nil, "First eligible trading day")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.tsfirsttradingdate = ProtoField.new("TS.FIRST.TRADING.DATE", "ice.icedataservices.corereference.csv.v2026.10.12.tsfirsttradingdate", ftypes.INT64, nil, nil, nil, "First time trading is allowed to occur for an instrument. Not the time of the first actual trade. (format: HHMMSS)")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.lasttradingdate = ProtoField.new("LAST.TRADING.DATE", "ice.icedataservices.corereference.csv.v2026.10.12.lasttradingdate", ftypes.STRING, nil, nil, nil, "Final day an instrument can be quotes and/or traded")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.tslasttradingdate = ProtoField.new("TS.LAST.TRADING.DATE", "ice.icedataservices.corereference.csv.v2026.10.12.tslasttradingdate", ftypes.INT64, nil, nil, nil, "Last time trading is allowed to occur for an instrument. Not the time of the last actual trade. (format: HHMMSS)")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.expirationdate = ProtoField.new("EXPIRATION.DATE", "ice.icedataservices.corereference.csv.v2026.10.12.expirationdate", ftypes.STRING, nil, nil, nil, "Expiration date")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.symboltickerreferencecomposite = ProtoField.new("SYMBOL.TICKER.REFERENCE.COMPOSITE", "ice.icedataservices.corereference.csv.v2026.10.12.symboltickerreferencecomposite", ftypes.STRING, nil, nil, nil, "The ASRD column SYMBOL.TICKER.REFERENCE.COMPOSITE; no document describes it")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.symboltickerreferencesession_1 = ProtoField.new("SYMBOL.TICKER.REFERENCE.SESSION_1", "ice.icedataservices.corereference.csv.v2026.10.12.symboltickerreferencesession_1", ftypes.STRING, nil, nil, nil, "The ASRD column SYMBOL.TICKER.REFERENCE.SESSION_1; no document describes it")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.symboltickerreferencesession_2 = ProtoField.new("SYMBOL.TICKER.REFERENCE.SESSION_2", "ice.icedataservices.corereference.csv.v2026.10.12.symboltickerreferencesession_2", ftypes.STRING, nil, nil, nil, "The ASRD column SYMBOL.TICKER.REFERENCE.SESSION_2; no document describes it")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.settlementcurrency = ProtoField.new("SETTLEMENT.CURRENCY", "ice.icedataservices.corereference.csv.v2026.10.12.settlementcurrency", ftypes.STRING, nil, nil, nil, "The settlement currency for the instrument")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.enumsrcunderlyingid = ProtoField.new("ENUM.SRC.UNDERLYING.ID", "ice.icedataservices.corereference.csv.v2026.10.12.enumsrcunderlyingid", ftypes.INT64, nil, nil, nil, "ENUM.SRC.ID of the underlying source.")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.symbolunderlyingticker = ProtoField.new("SYMBOL.UNDERLYING.TICKER", "ice.icedataservices.corereference.csv.v2026.10.12.symbolunderlyingticker", ftypes.STRING, nil, nil, nil, "Underlying ticker symbol")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.symbolunderlyingexchticker = ProtoField.new("SYMBOL.UNDERLYING.EXCH.TICKER", "ice.icedataservices.corereference.csv.v2026.10.12.symbolunderlyingexchticker", ftypes.STRING, nil, nil, nil, "The ASRD column SYMBOL.UNDERLYING.EXCH.TICKER; no document describes it")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.localunderlyingcode = ProtoField.new("LOCAL.UNDERLYING.CODE", "ice.icedataservices.corereference.csv.v2026.10.12.localunderlyingcode", ftypes.STRING, nil, nil, nil, "The ASRD column LOCAL.UNDERLYING.CODE; no document describes it")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.underlyingsourceinstrumentcode = ProtoField.new("UNDERLYING.SOURCE.INSTRUMENT.CODE", "ice.icedataservices.corereference.csv.v2026.10.12.underlyingsourceinstrumentcode", ftypes.STRING, nil, nil, nil, "Underlying Source Identifier Code of primary underlying asset")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.tradablefuture = ProtoField.new("TRADABLE.FUTURE", "ice.icedataservices.corereference.csv.v2026.10.12.tradablefuture", ftypes.STRING, nil, nil, nil, "The ASRD column TRADABLE.FUTURE; no document describes it")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.contractversion = ProtoField.new("CONTRACT.VERSION", "ice.icedataservices.corereference.csv.v2026.10.12.contractversion", ftypes.STRING, nil, nil, nil, "Expiration date modifiers. The value is zero when the instrument is new, and it will be incremented by one each time the instrument is involved in an")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.localcontractversion = ProtoField.new("LOCAL.CONTRACT.VERSION", "ice.icedataservices.corereference.csv.v2026.10.12.localcontractversion", ftypes.STRING, nil, nil, nil, "The ASRD column LOCAL.CONTRACT.VERSION; no document describes it")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.strikeprice = ProtoField.new("STRIKE.PRICE", "ice.icedataservices.corereference.csv.v2026.10.12.strikeprice", ftypes.DOUBLE, nil, nil, nil, "Strike price")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.strikedisplayprecision = ProtoField.new("STRIKE.DISPLAY.PRECISION", "ice.icedataservices.corereference.csv.v2026.10.12.strikedisplayprecision", ftypes.STRING, nil, nil, nil, "The ASRD column STRIKE.DISPLAY.PRECISION; no document describes it")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.strikedivisor = ProtoField.new("STRIKE.DIVISOR", "ice.icedataservices.corereference.csv.v2026.10.12.strikedivisor", ftypes.INT64, nil, nil, nil, "Strike price divisor / decimal precision (not used in CTF output since decimal point is explicit)")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.strikefractionalind = ProtoField.new("STRIKE.FRACTIONAL.IND", "ice.icedataservices.corereference.csv.v2026.10.12.strikefractionalind", ftypes.STRING, nil, nil, nil, "The ASRD column STRIKE.FRACTIONAL.IND; no document describes it")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.strikemintick = ProtoField.new("STRIKE.MIN.TICK", "ice.icedataservices.corereference.csv.v2026.10.12.strikemintick", ftypes.DOUBLE, nil, nil, nil, "Minimum increase or decrease in the strike price for an option. This is an RTSD token and clients must be permissioned for RTSD in order to see it.")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.optionexpirytype = ProtoField.new("OPTION.EXPIRY.TYPE", "ice.icedataservices.corereference.csv.v2026.10.12.optionexpirytype", ftypes.STRING, nil, nil, nil, "Option expiry type (A=American, E=European)")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.putcallind = ProtoField.new("PUT.CALL.IND", "ice.icedataservices.corereference.csv.v2026.10.12.putcallind", ftypes.STRING, nil, nil, nil, "Instrument put/call indicator (P=put, C=call, B=both in special warrant case)")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.cashcomponent = ProtoField.new("CASH.COMPONENT", "ice.icedataservices.corereference.csv.v2026.10.12.cashcomponent", ftypes.STRING, nil, nil, nil, "The ASRD column CASH.COMPONENT; no document describes it")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.enumexpirationcycle = ProtoField.new("ENUM.EXPIRATION.CYCLE", "ice.icedataservices.corereference.csv.v2026.10.12.enumexpirationcycle", ftypes.INT64, nil, nil, nil, "Derivative expiration cycle (daily, weekly, monthly etc.).")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.exerdateearliest = ProtoField.new("EXER.DATE.EARLIEST", "ice.icedataservices.corereference.csv.v2026.10.12.exerdateearliest", ftypes.STRING, nil, nil, nil, "The ASRD column EXER.DATE.EARLIEST; no document describes it")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.exerwarrantprice = ProtoField.new("EXER.WARRANT.PRICE", "ice.icedataservices.corereference.csv.v2026.10.12.exerwarrantprice", ftypes.STRING, nil, nil, nil, "The ASRD column EXER.WARRANT.PRICE; no document describes it")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.flexindicator = ProtoField.new("FLEX.INDICATOR", "ice.icedataservices.corereference.csv.v2026.10.12.flexindicator", ftypes.STRING, nil, nil, nil, "The ASRD column FLEX.INDICATOR; no document describes it")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.exerstyle = ProtoField.new("EXER.STYLE", "ice.icedataservices.corereference.csv.v2026.10.12.exerstyle", ftypes.INT64, nil, nil, nil, "Exercise Style 0 = European Style option 1 = American Style option")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.exercisetype = ProtoField.new("EXERCISE.TYPE", "ice.icedataservices.corereference.csv.v2026.10.12.exercisetype", ftypes.STRING, nil, nil, nil, "The ASRD column EXERCISE.TYPE; no document describes it")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.strategylegcount = ProtoField.new("STRATEGY.LEG.COUNT", "ice.icedataservices.corereference.csv.v2026.10.12.strategylegcount", ftypes.INT64, nil, nil, nil, "Number of legs in a spread.")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.strategylegprices = ProtoField.new("STRATEGY.LEG.PRICES", "ice.icedataservices.corereference.csv.v2026.10.12.strategylegprices", ftypes.STRING, nil, nil, nil, "The ASRD column STRATEGY.LEG.PRICES; no document describes it")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.strategylegsides = ProtoField.new("STRATEGY.LEG.SIDES", "ice.icedataservices.corereference.csv.v2026.10.12.strategylegsides", ftypes.STRING, nil, nil, nil, "Space-delimited list of B (Buy) or S (Sell) indicating whether each leg is bought or sold when buying a spread. The sides should appear in the same or")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.strategylegtypes = ProtoField.new("STRATEGY.LEG.TYPES", "ice.icedataservices.corereference.csv.v2026.10.12.strategylegtypes", ftypes.STRING, nil, nil, nil, "Strategy leg type; may contain multiple space-delimited values corresponding to each leg. See enumerated values")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.strategylegs = ProtoField.new("STRATEGY.LEGS", "ice.icedataservices.corereference.csv.v2026.10.12.strategylegs", ftypes.STRING, nil, nil, nil, "Space-delimited list of PlusFeed symbols for the legs of a strategy.")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.strategyratio = ProtoField.new("STRATEGY.RATIO", "ice.icedataservices.corereference.csv.v2026.10.12.strategyratio", ftypes.STRING, nil, nil, nil, "Space-delimited list of ratios for the legs of a strategy")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.accruedintereststyle = ProtoField.new("ACCRUED.INTEREST.STYLE", "ice.icedataservices.corereference.csv.v2026.10.12.accruedintereststyle", ftypes.STRING, nil, nil, nil, "The ASRD column ACCRUED.INTEREST.STYLE; no document describes it")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.benchmarkrefindex = ProtoField.new("BENCHMARK.REF.INDEX", "ice.icedataservices.corereference.csv.v2026.10.12.benchmarkrefindex", ftypes.STRING, nil, nil, nil, "The ASRD column BENCHMARK.REF.INDEX; no document describes it")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.benchmarksecurityid = ProtoField.new("BENCHMARK.SECURITY.ID", "ice.icedataservices.corereference.csv.v2026.10.12.benchmarksecurityid", ftypes.STRING, nil, nil, nil, "The ASRD column BENCHMARK.SECURITY.ID; no document describes it")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.bondseniority = ProtoField.new("BOND.SENIORITY", "ice.icedataservices.corereference.csv.v2026.10.12.bondseniority", ftypes.STRING, nil, nil, nil, "The ASRD column BOND.SENIORITY; no document describes it")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.conversionratio = ProtoField.new("CONVERSION.RATIO", "ice.icedataservices.corereference.csv.v2026.10.12.conversionratio", ftypes.DOUBLE, nil, nil, nil, "Number of shares received at the time of conversion for each convertible security.")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.coupondate = ProtoField.new("COUPON.DATE", "ice.icedataservices.corereference.csv.v2026.10.12.coupondate", ftypes.STRING, nil, nil, nil, "The ASRD column COUPON.DATE; no document describes it")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.couponrate = ProtoField.new("COUPON.RATE", "ice.icedataservices.corereference.csv.v2026.10.12.couponrate", ftypes.DOUBLE, nil, nil, nil, "Coupon Rate")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.couponvalue = ProtoField.new("COUPON.VALUE", "ice.icedataservices.corereference.csv.v2026.10.12.couponvalue", ftypes.STRING, nil, nil, nil, "The ASRD column COUPON.VALUE; no document describes it")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.curveidentifier = ProtoField.new("CURVE.IDENTIFIER", "ice.icedataservices.corereference.csv.v2026.10.12.curveidentifier", ftypes.STRING, nil, nil, nil, "The ASRD column CURVE.IDENTIFIER; no document describes it")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.issuedate = ProtoField.new("ISSUE.DATE", "ice.icedataservices.corereference.csv.v2026.10.12.issuedate", ftypes.INT64, nil, nil, nil, "Issue date (format yyyymmdd)")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.maturitydate = ProtoField.new("MATURITY.DATE", "ice.icedataservices.corereference.csv.v2026.10.12.maturitydate", ftypes.INT64, nil, nil, nil, "Maturity date (YYYYMMDD format)")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.purchaseredate = ProtoField.new("PURCHASE.RE.DATE", "ice.icedataservices.corereference.csv.v2026.10.12.purchaseredate", ftypes.INT64, nil, nil, nil, "Re-purchase Date Format: yyyymmdd")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.ratetype = ProtoField.new("RATE.TYPE", "ice.icedataservices.corereference.csv.v2026.10.12.ratetype", ftypes.STRING, nil, nil, nil, "The ASRD column RATE.TYPE; no document describes it")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.redemptiondate = ProtoField.new("REDEMPTION.DATE", "ice.icedataservices.corereference.csv.v2026.10.12.redemptiondate", ftypes.STRING, nil, nil, nil, "The ASRD column REDEMPTION.DATE; no document describes it")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.issuersign = ProtoField.new("ISSUER.SIGN", "ice.icedataservices.corereference.csv.v2026.10.12.issuersign", ftypes.STRING, nil, nil, nil, "The ASRD column ISSUER.SIGN; no document describes it")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.currencylist = ProtoField.new("CURRENCY.LIST", "ice.icedataservices.corereference.csv.v2026.10.12.currencylist", ftypes.STRING, nil, nil, nil, "The ASRD column CURRENCY.LIST; no document describes it")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.paralleltradingind = ProtoField.new("PARALLEL.TRADING.IND", "ice.icedataservices.corereference.csv.v2026.10.12.paralleltradingind", ftypes.STRING, nil, nil, nil, "The ASRD column PARALLEL.TRADING.IND; no document describes it")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.symboltemporaryflag = ProtoField.new("SYMBOL.TEMPORARY.FLAG", "ice.icedataservices.corereference.csv.v2026.10.12.symboltemporaryflag", ftypes.STRING, nil, nil, nil, "The ASRD column SYMBOL.TEMPORARY.FLAG; no document describes it")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.miccode = ProtoField.new("MIC.CODE", "ice.icedataservices.corereference.csv.v2026.10.12.miccode", ftypes.STRING, nil, nil, nil, "The Segment MIC, as defined by ISO-10383 Market Identifier Code (MIC). ISO-10383 specifies a universal classification scheme to identify exchanges, tr")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.operatingmic = ProtoField.new("OPERATING.MIC", "ice.icedataservices.corereference.csv.v2026.10.12.operatingmic", ftypes.STRING, nil, nil, nil, "The Operating MIC, as defined by ISO-10383 Market Identifier Code (MIC).")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.miccode_refmkt = ProtoField.new("MIC.CODE_REF.MKT", "ice.icedataservices.corereference.csv.v2026.10.12.miccode_refmkt", ftypes.STRING, nil, nil, nil, "The MKTP column MIC.CODE_REF.MKT; no document describes it")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.altmic = ProtoField.new("ALT.MIC", "ice.icedataservices.corereference.csv.v2026.10.12.altmic", ftypes.STRING, nil, nil, nil, "The MKTP column ALT.MIC; no document describes it")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.mktsegment = ProtoField.new("MKT.SEGMENT", "ice.icedataservices.corereference.csv.v2026.10.12.mktsegment", ftypes.INT64, nil, nil, nil, "Identifies market segment to which MKT.PHASE (351/f52) applies")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.mktsegmentstring = ProtoField.new("MKT.SEGMENT.STRING", "ice.icedataservices.corereference.csv.v2026.10.12.mktsegmentstring", ftypes.STRING, nil, nil, nil, "Alphanumeric code representing an instrument's local Market Segment. See enumerated values.")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.mktsegmentsector = ProtoField.new("MKT.SEGMENT.SECTOR", "ice.icedataservices.corereference.csv.v2026.10.12.mktsegmentsector", ftypes.STRING, nil, nil, nil, "The MKTP column MKT.SEGMENT.SECTOR; no document describes it")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.mktsector = ProtoField.new("MKT.SECTOR", "ice.icedataservices.corereference.csv.v2026.10.12.mktsector", ftypes.STRING, nil, nil, nil, "The MKTP column MKT.SECTOR; no document describes it")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.marketid = ProtoField.new("MARKET.ID", "ice.icedataservices.corereference.csv.v2026.10.12.marketid", ftypes.STRING, nil, nil, nil, "Liffe market code. See enumeration table for token 1283.")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.marketidcode = ProtoField.new("MARKET.ID.CODE", "ice.icedataservices.corereference.csv.v2026.10.12.marketidcode", ftypes.INT64, nil, nil, nil, "Identifies market to which MKT.PHASE (351/f52) applies")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.datasource = ProtoField.new("DATA.SOURCE", "ice.icedataservices.corereference.csv.v2026.10.12.datasource", ftypes.STRING, nil, nil, nil, "The MKTP column DATA.SOURCE; no document describes it")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.enumsrcprimaryid = ProtoField.new("ENUM.SRC.PRIMARY.ID", "ice.icedataservices.corereference.csv.v2026.10.12.enumsrcprimaryid", ftypes.STRING, nil, nil, nil, "The MKTP column ENUM.SRC.PRIMARY.ID; no document describes it")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.enummktsubid = ProtoField.new("ENUM.MKT.SUB.ID", "ice.icedataservices.corereference.csv.v2026.10.12.enummktsubid", ftypes.STRING, nil, nil, nil, "The MKTP column ENUM.MKT.SUB.ID; no document describes it")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.property = ProtoField.new("Property", "ice.icedataservices.corereference.csv.v2026.10.12.property", ftypes.STRING, nil, nil, nil, "A ##name=value line of a file's header: a value the file states before its data")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.property_name = ProtoField.new("Property Name", "ice.icedataservices.corereference.csv.v2026.10.12.propertyname", ftypes.STRING, nil, nil, nil, "The name of a ##name=value header line")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.property_value = ProtoField.new("Property Value", "ice.icedataservices.corereference.csv.v2026.10.12.propertyvalue", ftypes.STRING, nil, nil, nil, "The value of a ##name=value header line")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.layout = ProtoField.new("Layout", "ice.icedataservices.corereference.csv.v2026.10.12.layout", ftypes.STRING, nil, nil, nil, "A layout line of a file's header: the record type it lays out, then the fields its lines hold, in order")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.layout_letter = ProtoField.new("Layout Letter", "ice.icedataservices.corereference.csv.v2026.10.12.layoutletter", ftypes.STRING, nil, nil, nil, "The record type a layout line lays out")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.layout_column = ProtoField.new("Layout Column", "ice.icedataservices.corereference.csv.v2026.10.12.layoutcolumn", ftypes.STRING, nil, nil, nil, "A column of a layout line: a data field's name as the layout prints it")
omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.line_outside_layout = ProtoField.new("Line Outside Layout", "ice.icedataservices.corereference.csv.v2026.10.12.lineoutsidelayout", ftypes.STRING, nil, nil, nil, "A line the layout does not read: no header row, and not the record")

-----------------------------------------------------------------------
-- Declare Dissection Experts
-----------------------------------------------------------------------

-- A line the layout does not read
omi_ice_icedataservices_corereference_csv_v2026_10_12.experts.line_outside_layout = ProtoExpert.new("ice.icedataservices.corereference.csv.v2026.10.12.lineoutsidelayout.expert", "Line Outside Layout", expert.group.MALFORMED, expert.severity.WARN)

-----------------------------------------------------------------------
-- Protocol Primitives
-----------------------------------------------------------------------

-- The readings a field calls with its own traits, and the line being dissected
ice_icedataservices_corereference_csv_v2026_10_12.lines = {}

-- A line split at a delimiter, from an offset: where each field starts, and its length
ice_icedataservices_corereference_csv_v2026_10_12.lines.split = function(offset, delimiter)
  local line = ice_icedataservices_corereference_csv_v2026_10_12.lines.current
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
ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted = function(offset, delimiter, quote)
  local line = ice_icedataservices_corereference_csv_v2026_10_12.lines.current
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
ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote = function(text, quote)
  if #text < 2 * #quote or string.sub(text, 1, #quote) ~= quote then
    return text
  end
  local inner = string.sub(text, #quote + 1, #text - #quote)
  return (string.gsub(inner, quote .. quote, quote))
end
-- A decimal's text that states no places: its text, exactly, where it reads as a decimal (an optional
-- minus sign, digits and a point); nil and why where it does not
ice_icedataservices_corereference_csv_v2026_10_12.lines.decimal = function(text)
  if string.find(text, "^%-?%d*%.?%d*$") == nil or string.find(text, "%d") == nil then
    return nil, "is not a decimal"
  end
  return text
end
-- A signed integer's text, exactly, as an Int64: a minus sign first where it is negative; nil and why
-- where it is not one
ice_icedataservices_corereference_csv_v2026_10_12.lines.signed = function(text)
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
-- Days since 1970-01-01 of a calendar date, or nil for text naming no day: eight digits,
-- or yyyy-mm-dd where the column states its dashes
ice_icedataservices_corereference_csv_v2026_10_12.lines.days = function(text, dashed)
  local year, month, day
  if dashed then
    if #text ~= 10 or string.find(text, "^%d%d%d%d%-%d%d%-%d%d$") == nil then
      return nil
    end
    year = tonumber(string.sub(text, 1, 4))
    month = tonumber(string.sub(text, 6, 7))
    day = tonumber(string.sub(text, 9, 10))
  else
    if #text ~= 8 or string.find(text, "^%d+$") == nil then
      return nil
    end
    year = tonumber(string.sub(text, 1, 4))
    month = tonumber(string.sub(text, 5, 6))
    day = tonumber(string.sub(text, 7, 8))
  end
  local lengths = { 31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31 }
  if month < 1 or month > 12 or day < 1 then
    return nil
  end
  local length = lengths[month]
  if month == 2 and ((year % 4 == 0 and year % 100 ~= 0) or year % 400 == 0) then
    length = 29
  end
  if day > length then
    return nil
  end
  -- days from the civil calendar, counted in 400 year eras from a year starting in March
  local shifted = year
  if month <= 2 then
    shifted = year - 1
  end
  local era = math.floor(shifted / 400)
  local years = shifted - era * 400
  local days = math.floor((153 * ((month + 9) % 12) + 2) / 5) + day - 1
  local count = years * 365 + math.floor(years / 4) - math.floor(years / 100) + days
  return era * 146097 + count - 719468
end

-----------------------------------------------------------------------
-- Protocol Fields
-----------------------------------------------------------------------

-- Record Type
ice_icedataservices_corereference_csv_v2026_10_12.record_type = {}

-- Record Type ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.record_type.delimiter = "|"
-- Record Type is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.record_type.quote = "\""
-- Record Type is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.record_type.encoding = ENC_ASCII

-- Display: Record Type
ice_icedataservices_corereference_csv_v2026_10_12.record_type.labels = {
  ["DC"] = "Record Type: Record DC (DC)",
  ["ASRD"] = "Record Type: Record ASRD (ASRD)",
  ["MKTP"] = "Record Type: Record MKTP (MKTP)",
}

ice_icedataservices_corereference_csv_v2026_10_12.record_type.display = function(value)
  return ice_icedataservices_corereference_csv_v2026_10_12.record_type.labels[value] or "Record Type: Unknown("..value..")"
end

-- Dissect: Record Type
ice_icedataservices_corereference_csv_v2026_10_12.record_type.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before Record Type"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.record_type.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.record_type.quote)
    if length == nil then
      return nil, "Record Type " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.record_type.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.record_type, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.record_type.display(text))
  end
  return index
end

-- ENUM.SRC.ID
ice_icedataservices_corereference_csv_v2026_10_12.enumsrcid = {}

-- ENUM.SRC.ID ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.enumsrcid.delimiter = "|"
-- ENUM.SRC.ID is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.enumsrcid.quote = "\""
-- ENUM.SRC.ID is a signed integer

-- Display: ENUM.SRC.ID
ice_icedataservices_corereference_csv_v2026_10_12.enumsrcid.display = function(value)
  return "ENUM.SRC.ID: "..value
end

-- Dissect: ENUM.SRC.ID
ice_icedataservices_corereference_csv_v2026_10_12.enumsrcid.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before ENUM.SRC.ID"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.enumsrcid.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.enumsrcid.quote)
    if length == nil then
      return nil, "ENUM.SRC.ID " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.enumsrcid.quote)
  local value, failure = ice_icedataservices_corereference_csv_v2026_10_12.lines.signed(text)
  if value == nil then
    return nil, "ENUM.SRC.ID \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.enumsrcid, buffer(offset, length), value, ice_icedataservices_corereference_csv_v2026_10_12.enumsrcid.display(tostring(value)))
  end
  return index
end

-- SYMBOL.TICKER
ice_icedataservices_corereference_csv_v2026_10_12.symbolticker = {}

-- SYMBOL.TICKER ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.symbolticker.delimiter = "|"
-- SYMBOL.TICKER is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.symbolticker.quote = "\""
-- SYMBOL.TICKER is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.symbolticker.encoding = ENC_ASCII

-- Display: SYMBOL.TICKER
ice_icedataservices_corereference_csv_v2026_10_12.symbolticker.display = function(value)
  return "SYMBOL.TICKER: "..value
end

-- Dissect: SYMBOL.TICKER
ice_icedataservices_corereference_csv_v2026_10_12.symbolticker.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before SYMBOL.TICKER"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.symbolticker.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.symbolticker.quote)
    if length == nil then
      return nil, "SYMBOL.TICKER " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.symbolticker.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.symbolticker, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.symbolticker.display(text))
  end
  return index
end

-- INSTR_NAME2
ice_icedataservices_corereference_csv_v2026_10_12.instr_name2 = {}

-- INSTR_NAME2 ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.instr_name2.delimiter = "|"
-- INSTR_NAME2 is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.instr_name2.quote = "\""
-- INSTR_NAME2 is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.instr_name2.encoding = ENC_ASCII

-- Display: INSTR_NAME2
ice_icedataservices_corereference_csv_v2026_10_12.instr_name2.display = function(value)
  return "INSTR_NAME2: "..value
end

-- Dissect: INSTR_NAME2
ice_icedataservices_corereference_csv_v2026_10_12.instr_name2.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before INSTR_NAME2"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.instr_name2.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.instr_name2.quote)
    if length == nil then
      return nil, "INSTR_NAME2 " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.instr_name2.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.instr_name2, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.instr_name2.display(text))
  end
  return index
end

-- INSTR_NAME.LOCAL
ice_icedataservices_corereference_csv_v2026_10_12.instr_namelocal = {}

-- INSTR_NAME.LOCAL ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.instr_namelocal.delimiter = "|"
-- INSTR_NAME.LOCAL is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.instr_namelocal.quote = "\""
-- INSTR_NAME.LOCAL is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.instr_namelocal.encoding = ENC_ASCII

-- Display: INSTR_NAME.LOCAL
ice_icedataservices_corereference_csv_v2026_10_12.instr_namelocal.display = function(value)
  return "INSTR_NAME.LOCAL: "..value
end

-- Dissect: INSTR_NAME.LOCAL
ice_icedataservices_corereference_csv_v2026_10_12.instr_namelocal.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before INSTR_NAME.LOCAL"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.instr_namelocal.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.instr_namelocal.quote)
    if length == nil then
      return nil, "INSTR_NAME.LOCAL " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.instr_namelocal.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.instr_namelocal, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.instr_namelocal.display(text))
  end
  return index
end

-- INSTR_NAME.LOCAL.LANG
ice_icedataservices_corereference_csv_v2026_10_12.instr_namelocallang = {}

-- INSTR_NAME.LOCAL.LANG ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.instr_namelocallang.delimiter = "|"
-- INSTR_NAME.LOCAL.LANG is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.instr_namelocallang.quote = "\""
-- INSTR_NAME.LOCAL.LANG is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.instr_namelocallang.encoding = ENC_ASCII

-- Display: INSTR_NAME.LOCAL.LANG
ice_icedataservices_corereference_csv_v2026_10_12.instr_namelocallang.display = function(value)
  return "INSTR_NAME.LOCAL.LANG: "..value
end

-- Dissect: INSTR_NAME.LOCAL.LANG
ice_icedataservices_corereference_csv_v2026_10_12.instr_namelocallang.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before INSTR_NAME.LOCAL.LANG"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.instr_namelocallang.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.instr_namelocallang.quote)
    if length == nil then
      return nil, "INSTR_NAME.LOCAL.LANG " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.instr_namelocallang.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.instr_namelocallang, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.instr_namelocallang.display(text))
  end
  return index
end

-- INSTR_NAME.SIMPLIFIED.CHINESE
ice_icedataservices_corereference_csv_v2026_10_12.instr_namesimplifiedchinese = {}

-- INSTR_NAME.SIMPLIFIED.CHINESE ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.instr_namesimplifiedchinese.delimiter = "|"
-- INSTR_NAME.SIMPLIFIED.CHINESE is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.instr_namesimplifiedchinese.quote = "\""
-- INSTR_NAME.SIMPLIFIED.CHINESE is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.instr_namesimplifiedchinese.encoding = ENC_ASCII

-- Display: INSTR_NAME.SIMPLIFIED.CHINESE
ice_icedataservices_corereference_csv_v2026_10_12.instr_namesimplifiedchinese.display = function(value)
  return "INSTR_NAME.SIMPLIFIED.CHINESE: "..value
end

-- Dissect: INSTR_NAME.SIMPLIFIED.CHINESE
ice_icedataservices_corereference_csv_v2026_10_12.instr_namesimplifiedchinese.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before INSTR_NAME.SIMPLIFIED.CHINESE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.instr_namesimplifiedchinese.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.instr_namesimplifiedchinese.quote)
    if length == nil then
      return nil, "INSTR_NAME.SIMPLIFIED.CHINESE " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.instr_namesimplifiedchinese.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.instr_namesimplifiedchinese, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.instr_namesimplifiedchinese.display(text))
  end
  return index
end

-- ENUM.INSTR.TYPE
ice_icedataservices_corereference_csv_v2026_10_12.enuminstrtype = {}

-- ENUM.INSTR.TYPE ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.enuminstrtype.delimiter = "|"
-- ENUM.INSTR.TYPE is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.enuminstrtype.quote = "\""
-- ENUM.INSTR.TYPE is a signed integer

-- Display: ENUM.INSTR.TYPE
ice_icedataservices_corereference_csv_v2026_10_12.enuminstrtype.labels = {
  ["1025"] = "ENUM.INSTR.TYPE: Future Spread (1025)",
  ["1280"] = "ENUM.INSTR.TYPE: Future (1280)",
  ["1290"] = "ENUM.INSTR.TYPE: Forward (1290)",
  ["1306"] = "ENUM.INSTR.TYPE: Spot (1306)",
  ["2048"] = "ENUM.INSTR.TYPE: Option (2048)",
  ["2049"] = "ENUM.INSTR.TYPE: Option Spread (2049)",
  ["2304"] = "ENUM.INSTR.TYPE: Equity Option (2304)",
  ["2560"] = "ENUM.INSTR.TYPE: Index Option (2560)",
  ["3072"] = "ENUM.INSTR.TYPE: Future Option (3072)",
  ["5102"] = "ENUM.INSTR.TYPE: Interest Rate Swap (5102)",
  ["16384"] = "ENUM.INSTR.TYPE: FOREX (16384)",
  ["18432"] = "ENUM.INSTR.TYPE: FOREX Option (18432)",
  ["65534"] = "ENUM.INSTR.TYPE: Test (65534)",
}

ice_icedataservices_corereference_csv_v2026_10_12.enuminstrtype.display = function(value)
  return ice_icedataservices_corereference_csv_v2026_10_12.enuminstrtype.labels[value] or "ENUM.INSTR.TYPE: Unknown("..value..")"
end

-- Dissect: ENUM.INSTR.TYPE
ice_icedataservices_corereference_csv_v2026_10_12.enuminstrtype.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before ENUM.INSTR.TYPE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.enuminstrtype.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.enuminstrtype.quote)
    if length == nil then
      return nil, "ENUM.INSTR.TYPE " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.enuminstrtype.quote)
  local value, failure = ice_icedataservices_corereference_csv_v2026_10_12.lines.signed(text)
  if value == nil then
    return nil, "ENUM.INSTR.TYPE \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.enuminstrtype, buffer(offset, length), value, ice_icedataservices_corereference_csv_v2026_10_12.enuminstrtype.display(text))
  end
  return index
end

-- INSTR.LOCAL_TYPE
ice_icedataservices_corereference_csv_v2026_10_12.instrlocal_type = {}

-- INSTR.LOCAL_TYPE ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.instrlocal_type.delimiter = "|"
-- INSTR.LOCAL_TYPE is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.instrlocal_type.quote = "\""
-- INSTR.LOCAL_TYPE is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.instrlocal_type.encoding = ENC_ASCII

-- Display: INSTR.LOCAL_TYPE
ice_icedataservices_corereference_csv_v2026_10_12.instrlocal_type.labels = {
  ["DTERM"] = "INSTR.LOCAL_TYPE: Forward derivatives (DTERM)",
  ["FOPT"] = "INSTR.LOCAL_TYPE: Future Option (FOPT)",
  ["FUT"] = "INSTR.LOCAL_TYPE: Future (FUT)",
  ["SOPT"] = "INSTR.LOCAL_TYPE: Spot option (SOPT)",
  ["SPOT"] = "INSTR.LOCAL_TYPE: Spot (SPOT)",
  ["<blank>"] = "INSTR.LOCAL_TYPE: Unknown (<blank>)",
  ["CASH"] = "INSTR.LOCAL_TYPE: Right (CASH)",
  ["CORP"] = "INSTR.LOCAL_TYPE: Corporate fixed income (CORP)",
  ["CS"] = "INSTR.LOCAL_TYPE: Common stock (CS)",
  ["ETF"] = "INSTR.LOCAL_TYPE: Exchange traded fund (ETF)",
  ["FORWARD"] = "INSTR.LOCAL_TYPE: Equity forward (FORWARD)",
  ["INDEX"] = "INSTR.LOCAL_TYPE: Index (INDEX)",
  ["INDEXOPT"] = "INSTR.LOCAL_TYPE: Index option (INDEXOPT)",
  ["MLEG"] = "INSTR.LOCAL_TYPE: Multileg instrument (MLEG)",
  ["OPT"] = "INSTR.LOCAL_TYPE: Option (OPT)",
  ["OPTEXER"] = "INSTR.LOCAL_TYPE: Option exercise (OPTEXER)",
  ["PS"] = "INSTR.LOCAL_TYPE: Preferred stock (PS)",
  ["SECLOAN"] = "INSTR.LOCAL_TYPE: Security loan (SECLOAN)",
}

ice_icedataservices_corereference_csv_v2026_10_12.instrlocal_type.display = function(value)
  return ice_icedataservices_corereference_csv_v2026_10_12.instrlocal_type.labels[value] or "INSTR.LOCAL_TYPE: Unknown("..value..")"
end

-- Dissect: INSTR.LOCAL_TYPE
ice_icedataservices_corereference_csv_v2026_10_12.instrlocal_type.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before INSTR.LOCAL_TYPE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.instrlocal_type.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.instrlocal_type.quote)
    if length == nil then
      return nil, "INSTR.LOCAL_TYPE " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.instrlocal_type.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.instrlocal_type, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.instrlocal_type.display(text))
  end
  return index
end

-- INSTR.LOCAL_TYPE2
ice_icedataservices_corereference_csv_v2026_10_12.instrlocal_type2 = {}

-- INSTR.LOCAL_TYPE2 ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.instrlocal_type2.delimiter = "|"
-- INSTR.LOCAL_TYPE2 is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.instrlocal_type2.quote = "\""
-- INSTR.LOCAL_TYPE2 is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.instrlocal_type2.encoding = ENC_ASCII

-- Display: INSTR.LOCAL_TYPE2
ice_icedataservices_corereference_csv_v2026_10_12.instrlocal_type2.labels = {
  ["4"] = "INSTR.LOCAL_TYPE2: FX spot (4)",
  ["10"] = "INSTR.LOCAL_TYPE2: Gold (10)",
  ["20"] = "INSTR.LOCAL_TYPE2: Index (20)",
  ["30"] = "INSTR.LOCAL_TYPE2: Interest rate (30)",
  ["40"] = "INSTR.LOCAL_TYPE2: FX rate (40)",
  ["50"] = "INSTR.LOCAL_TYPE2: Foreign debt (50)",
  ["60"] = "INSTR.LOCAL_TYPE2: Agricultural (60)",
  ["70"] = "INSTR.LOCAL_TYPE2: Energy (70)",
  ["80"] = "INSTR.LOCAL_TYPE2: Economic Indicator (80)",
  ["90"] = "INSTR.LOCAL_TYPE2: Strategy (90)",
  ["91"] = "INSTR.LOCAL_TYPE2: Strategy Spot Dollar (91)",
  ["100"] = "INSTR.LOCAL_TYPE2: Future-style Option (100)",
  ["110"] = "INSTR.LOCAL_TYPE2: Volatility (110)",
  ["120"] = "INSTR.LOCAL_TYPE2: Swap (120)",
  ["130"] = "INSTR.LOCAL_TYPE2: MiniContract (130)",
  ["140"] = "INSTR.LOCAL_TYPE2: Financial RollOver (140)",
  ["141"] = "INSTR.LOCAL_TYPE2: Agricultural RollOver (141)",
  ["190"] = "INSTR.LOCAL_TYPE2: Carbon credit (190)",
  ["1135"] = "INSTR.LOCAL_TYPE2: Tradable ETF Real Estate (1135)",
  ["1136"] = "INSTR.LOCAL_TYPE2: Non Tradable ETF Real Estate (1136)",
  ["0"] = "INSTR.LOCAL_TYPE2: Unknown (0)",
  ["1001"] = "INSTR.LOCAL_TYPE2: Ordinary rights (do) (1001)",
  ["1002"] = "INSTR.LOCAL_TYPE2: Preferred rights (dp) (1002)",
  ["1003"] = "INSTR.LOCAL_TYPE2: Common shares (on) (1003)",
  ["1004"] = "INSTR.LOCAL_TYPE2: Preferred shares (pn) (1004)",
  ["1005"] = "INSTR.LOCAL_TYPE2: Class A preferred shares (pna) (1005)",
  ["1006"] = "INSTR.LOCAL_TYPE2: Class B preferred shares (pnb) (1006)",
  ["1007"] = "INSTR.LOCAL_TYPE2: Class C preferred shares (pnc) (1007)",
  ["1008"] = "INSTR.LOCAL_TYPE2: Class D preferred shares (pnd) (1008)",
  ["1009"] = "INSTR.LOCAL_TYPE2: Ordinary receipts (on rec) (1009)",
  ["1010"] = "INSTR.LOCAL_TYPE2: Preferred receipts (pn rec) (1010)",
  ["1100"] = "INSTR.LOCAL_TYPE2: Common forward (1100)",
  ["1101"] = "INSTR.LOCAL_TYPE2: Flexible forward (1101)",
  ["1102"] = "INSTR.LOCAL_TYPE2: Dollar forward (1102)",
  ["1103"] = "INSTR.LOCAL_TYPE2: Index points forward (1103)",
  ["1104"] = "INSTR.LOCAL_TYPE2: Non-tradable ETF index (1104)",
  ["1105"] = "INSTR.LOCAL_TYPE2: Predefined covered spread (1105)",
  ["1106"] = "INSTR.LOCAL_TYPE2: Tradable ETF (1106)",
  ["1107"] = "INSTR.LOCAL_TYPE2: Non-tradable index (1107)",
  ["1108"] = "INSTR.LOCAL_TYPE2: User defined spread (1108)",
  ["1109"] = "INSTR.LOCAL_TYPE2: Exchange defined spread (1109)",
  ["1110"] = "INSTR.LOCAL_TYPE2: Security loan (1110)",
  ["1111"] = "INSTR.LOCAL_TYPE2: Tradable index (1111)",
  ["1112"] = "INSTR.LOCAL_TYPE2: Brazilian depositary receipt (1112)",
  ["1113"] = "INSTR.LOCAL_TYPE2: Fund (1113)",
  ["1114"] = "INSTR.LOCAL_TYPE2: Other receipt (1114)",
  ["1115"] = "INSTR.LOCAL_TYPE2: Other right (1115)",
  ["1116"] = "INSTR.LOCAL_TYPE2: Unit (1116)",
  ["1117"] = "INSTR.LOCAL_TYPE2: class e preferred share (pne) (1117)",
  ["1118"] = "INSTR.LOCAL_TYPE2: Class F preferred share (pnf) (1118)",
  ["1119"] = "INSTR.LOCAL_TYPE2: Class G preferred share (png) (1119)",
  ["1120"] = "INSTR.LOCAL_TYPE2: Warrant (1120)",
  ["1122"] = "INSTR.LOCAL_TYPE2: Non-tradable security lending (1122)",
  ["1123"] = "INSTR.LOCAL_TYPE2: Foreign index ETF (1123)",
  ["1125"] = "INSTR.LOCAL_TYPE2: Government ETF (1125)",
  ["1126"] = "INSTR.LOCAL_TYPE2: IPO or follow on (1126)",
  ["1127"] = "INSTR.LOCAL_TYPE2: Gross auction (1127)",
  ["1128"] = "INSTR.LOCAL_TYPE2: Net auction (1128)",
  ["1129"] = "INSTR.LOCAL_TYPE2: Tradable index in partnership (1129)",
  ["1130"] = "INSTR.LOCAL_TYPE2: Nontradable index in partnership (1130)",
  ["1999"] = "INSTR.LOCAL_TYPE2: Others (1999)",
  ["1124"] = "INSTR.LOCAL_TYPE2: Fixed income ETF (1124)",
  ["1131"] = "INSTR.LOCAL_TYPE2: Non-tradable fixed income ETF (1131)",
  ["1300"] = "INSTR.LOCAL_TYPE2: Outright purchase (1300)",
  ["1301"] = "INSTR.LOCAL_TYPE2: Specific collateral repo (1301)",
  ["1302"] = "INSTR.LOCAL_TYPE2: Debenture (1302)",
  ["1303"] = "INSTR.LOCAL_TYPE2: Real state receivable certificate (1303)",
  ["1304"] = "INSTR.LOCAL_TYPE2: Agribusiness receivable certificate (1304)",
  ["1305"] = "INSTR.LOCAL_TYPE2: Promissory note (1305)",
  ["1306"] = "INSTR.LOCAL_TYPE2: Letra financeira (1306)",
  ["1307"] = "INSTR.LOCAL_TYPE2: American depositary receipt (1307)",
  ["1308"] = "INSTR.LOCAL_TYPE2: Unit investment fund (1308)",
  ["1309"] = "INSTR.LOCAL_TYPE2: Receivable investment (1309)",
  ["1310"] = "INSTR.LOCAL_TYPE2: Outright T+1 (1310)",
  ["1311"] = "INSTR.LOCAL_TYPE2: Repo T+1 (1311)",
  ["1312"] = "INSTR.LOCAL_TYPE2: Non-tradable gross settlement (1312)",
  ["1313"] = "INSTR.LOCAL_TYPE2: Non-tradable net settlement (1313)",
  ["1314"] = "INSTR.LOCAL_TYPE2: ETF primary market (1314)",
  ["1316"] = "INSTR.LOCAL_TYPE2: Shares primary market (1316)",
  ["1317"] = "INSTR.LOCAL_TYPE2: Rights primary market (1317)",
  ["1318"] = "INSTR.LOCAL_TYPE2: Unit primary market (1318)",
  ["1319"] = "INSTR.LOCAL_TYPE2: Fund primary market (1319)",
  ["1320"] = "INSTR.LOCAL_TYPE2: Foreign index ETF primary (1320)",
  ["1321"] = "INSTR.LOCAL_TYPE2: Warrant primary market (1321)",
  ["1322"] = "INSTR.LOCAL_TYPE2: Receipt primary market (1322)",
  ["2002"] = "INSTR.LOCAL_TYPE2: German public debts (2002)",
}

ice_icedataservices_corereference_csv_v2026_10_12.instrlocal_type2.display = function(value)
  return ice_icedataservices_corereference_csv_v2026_10_12.instrlocal_type2.labels[value] or "INSTR.LOCAL_TYPE2: Unknown("..value..")"
end

-- Dissect: INSTR.LOCAL_TYPE2
ice_icedataservices_corereference_csv_v2026_10_12.instrlocal_type2.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before INSTR.LOCAL_TYPE2"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.instrlocal_type2.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.instrlocal_type2.quote)
    if length == nil then
      return nil, "INSTR.LOCAL_TYPE2 " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.instrlocal_type2.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.instrlocal_type2, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.instrlocal_type2.display(text))
  end
  return index
end

-- INSTR.LOCAL_TYPE3
ice_icedataservices_corereference_csv_v2026_10_12.instrlocal_type3 = {}

-- INSTR.LOCAL_TYPE3 ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.instrlocal_type3.delimiter = "|"
-- INSTR.LOCAL_TYPE3 is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.instrlocal_type3.quote = "\""
-- INSTR.LOCAL_TYPE3 is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.instrlocal_type3.encoding = ENC_ASCII

-- Display: INSTR.LOCAL_TYPE3
ice_icedataservices_corereference_csv_v2026_10_12.instrlocal_type3.labels = {
  ["2"] = "INSTR.LOCAL_TYPE3: Commodity (2)",
  ["3"] = "INSTR.LOCAL_TYPE3: Corporate (3)",
  ["4"] = "INSTR.LOCAL_TYPE3: FX spot (4)",
  ["5"] = "INSTR.LOCAL_TYPE3: Equity (5)",
  ["6"] = "INSTR.LOCAL_TYPE3: Government (6)",
  ["7"] = "INSTR.LOCAL_TYPE3: Index (7)",
  ["15"] = "INSTR.LOCAL_TYPE3: Economic Indicator (15)",
  ["16"] = "INSTR.LOCAL_TYPE3: Multileg (16)",
  ["0"] = "INSTR.LOCAL_TYPE3: Unknown (0)",
  ["10"] = "INSTR.LOCAL_TYPE3: Gold (10)",
  ["20"] = "INSTR.LOCAL_TYPE3: Index (20)",
  ["30"] = "INSTR.LOCAL_TYPE3: Interest rate (30)",
  ["40"] = "INSTR.LOCAL_TYPE3: FX rate (40)",
  ["50"] = "INSTR.LOCAL_TYPE3: Foreign debt (50)",
  ["60"] = "INSTR.LOCAL_TYPE3: Agricultural (60)",
  ["70"] = "INSTR.LOCAL_TYPE3: Energy (70)",
  ["80"] = "INSTR.LOCAL_TYPE3: Economic indicator (80)",
  ["90"] = "INSTR.LOCAL_TYPE3: Strategy (90)",
  ["100"] = "INSTR.LOCAL_TYPE3: Future-style option (100)",
  ["110"] = "INSTR.LOCAL_TYPE3: Volatility (110)",
  ["120"] = "INSTR.LOCAL_TYPE3: Swap (120)",
  ["130"] = "INSTR.LOCAL_TYPE3: Minicontract (130)",
  ["140"] = "INSTR.LOCAL_TYPE3: Financial rollover (140)",
  ["141"] = "INSTR.LOCAL_TYPE3: Agricultural rollover (141)",
  ["190"] = "INSTR.LOCAL_TYPE3: Carbon credit (190)",
  ["1001"] = "INSTR.LOCAL_TYPE3: Ordinary rights (do) (1001)",
  ["1002"] = "INSTR.LOCAL_TYPE3: Preferred rights (dp) (1002)",
  ["1003"] = "INSTR.LOCAL_TYPE3: Common shares (on) (1003)",
  ["1004"] = "INSTR.LOCAL_TYPE3: Preferred shares (pn) (1004)",
  ["1005"] = "INSTR.LOCAL_TYPE3: Class a preferred shares (pna) (1005)",
  ["1006"] = "INSTR.LOCAL_TYPE3: Class b preferred shares (pnb) (1006)",
  ["1007"] = "INSTR.LOCAL_TYPE3: Class c preferred shares (pnc) (1007)",
  ["1008"] = "INSTR.LOCAL_TYPE3: Class d preferred shares (pnd) (1008)",
  ["1009"] = "INSTR.LOCAL_TYPE3: Ordinary receipts (on rec) (1009)",
  ["1010"] = "INSTR.LOCAL_TYPE3: Preferred receipts (pn rec) (1010)",
  ["1100"] = "INSTR.LOCAL_TYPE3: Common forward (1100)",
  ["1101"] = "INSTR.LOCAL_TYPE3: Flexible forward (1101)",
  ["1102"] = "INSTR.LOCAL_TYPE3: Dollar forward (1102)",
  ["1103"] = "INSTR.LOCAL_TYPE3: Index points forward (1103)",
  ["1104"] = "INSTR.LOCAL_TYPE3: Non-tradable etf index (1104)",
  ["1105"] = "INSTR.LOCAL_TYPE3: Predefined covered spread (1105)",
  ["1106"] = "INSTR.LOCAL_TYPE3: Tradable ETF (1106)",
  ["1107"] = "INSTR.LOCAL_TYPE3: Nontradable index (1107)",
  ["1108"] = "INSTR.LOCAL_TYPE3: User defined spread (1108)",
  ["1109"] = "INSTR.LOCAL_TYPE3: Exchange defined spread (1109)",
  ["1110"] = "INSTR.LOCAL_TYPE3: Security loan (1110)",
  ["1111"] = "INSTR.LOCAL_TYPE3: Tradable index (1111)",
  ["1112"] = "INSTR.LOCAL_TYPE3: Brazilian depositary receipt (1112)",
  ["1113"] = "INSTR.LOCAL_TYPE3: Fund (1113)",
  ["1114"] = "INSTR.LOCAL_TYPE3: Other receipt (1114)",
  ["1115"] = "INSTR.LOCAL_TYPE3: Other right (1115)",
  ["1116"] = "INSTR.LOCAL_TYPE3: Unit (1116)",
  ["1117"] = "INSTR.LOCAL_TYPE3: Class e preferred share (pne) (1117)",
  ["1118"] = "INSTR.LOCAL_TYPE3: Class f preferred share (pnf) (1118)",
  ["1119"] = "INSTR.LOCAL_TYPE3: Class g preferred share (png) (1119)",
  ["1120"] = "INSTR.LOCAL_TYPE3: Warrant (1120)",
  ["1122"] = "INSTR.LOCAL_TYPE3: Non-tradable security lending (1122)",
  ["1123"] = "INSTR.LOCAL_TYPE3: Foreign index ETF (1123)",
  ["1125"] = "INSTR.LOCAL_TYPE3: Government ETF (1125)",
  ["1126"] = "INSTR.LOCAL_TYPE3: IPO or follow on (1126)",
  ["1127"] = "INSTR.LOCAL_TYPE3: Gross auction (1127)",
  ["1128"] = "INSTR.LOCAL_TYPE3: Net auction (1128)",
  ["1129"] = "INSTR.LOCAL_TYPE3: Tradable index in partnership (1129)",
  ["1130"] = "INSTR.LOCAL_TYPE3: Nontradable index in partnership (1130)",
  ["1999"] = "INSTR.LOCAL_TYPE3: Others (1999)",
  ["1124"] = "INSTR.LOCAL_TYPE3: Fixed income ETF (1124)",
  ["1131"] = "INSTR.LOCAL_TYPE3: Nontradable fixed income ETF (1131)",
  ["1300"] = "INSTR.LOCAL_TYPE3: Outright purchase (1300)",
  ["1301"] = "INSTR.LOCAL_TYPE3: Specific collateral repo (1301)",
  ["1302"] = "INSTR.LOCAL_TYPE3: Debenture (1302)",
  ["1303"] = "INSTR.LOCAL_TYPE3: Real state receivable certificate (1303)",
  ["1304"] = "INSTR.LOCAL_TYPE3: Agribusiness receivable certificate (1304)",
  ["1305"] = "INSTR.LOCAL_TYPE3: Promissory note (1305)",
  ["1306"] = "INSTR.LOCAL_TYPE3: Letra financeira (1306)",
  ["1307"] = "INSTR.LOCAL_TYPE3: American depositary receipt (1307)",
  ["1308"] = "INSTR.LOCAL_TYPE3: Unit investment fund (1308)",
  ["1309"] = "INSTR.LOCAL_TYPE3: Receivable investment (1309)",
  ["1310"] = "INSTR.LOCAL_TYPE3: Outright t+1 (1310)",
  ["1311"] = "INSTR.LOCAL_TYPE3: Repo t+1 (1311)",
  ["1312"] = "INSTR.LOCAL_TYPE3: Non-tradable gross settlement (1312)",
  ["1313"] = "INSTR.LOCAL_TYPE3: Non-tradable net settlement (1313)",
  ["1314"] = "INSTR.LOCAL_TYPE3: ETF primary market (1314)",
  ["1316"] = "INSTR.LOCAL_TYPE3: Shares primary market (1316)",
  ["1317"] = "INSTR.LOCAL_TYPE3: Rights primary market (1317)",
  ["1318"] = "INSTR.LOCAL_TYPE3: Unit primary market (1318)",
  ["1319"] = "INSTR.LOCAL_TYPE3: Fund primary market (1319)",
  ["1320"] = "INSTR.LOCAL_TYPE3: Foreign index ETF primary (1320)",
  ["1321"] = "INSTR.LOCAL_TYPE3: Warrant primary market (1321)",
  ["1322"] = "INSTR.LOCAL_TYPE3: Receipt primary market (1322)",
  ["2002"] = "INSTR.LOCAL_TYPE3: German public debts (2002)",
}

ice_icedataservices_corereference_csv_v2026_10_12.instrlocal_type3.display = function(value)
  return ice_icedataservices_corereference_csv_v2026_10_12.instrlocal_type3.labels[value] or "INSTR.LOCAL_TYPE3: Unknown("..value..")"
end

-- Dissect: INSTR.LOCAL_TYPE3
ice_icedataservices_corereference_csv_v2026_10_12.instrlocal_type3.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before INSTR.LOCAL_TYPE3"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.instrlocal_type3.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.instrlocal_type3.quote)
    if length == nil then
      return nil, "INSTR.LOCAL_TYPE3 " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.instrlocal_type3.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.instrlocal_type3, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.instrlocal_type3.display(text))
  end
  return index
end

-- UNDERLYING.INSTR.TYPE
ice_icedataservices_corereference_csv_v2026_10_12.underlyinginstrtype = {}

-- UNDERLYING.INSTR.TYPE ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.underlyinginstrtype.delimiter = "|"
-- UNDERLYING.INSTR.TYPE is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.underlyinginstrtype.quote = "\""
-- UNDERLYING.INSTR.TYPE is a signed integer

-- Display: UNDERLYING.INSTR.TYPE
ice_icedataservices_corereference_csv_v2026_10_12.underlyinginstrtype.display = function(value)
  return "UNDERLYING.INSTR.TYPE: "..value
end

-- Dissect: UNDERLYING.INSTR.TYPE
ice_icedataservices_corereference_csv_v2026_10_12.underlyinginstrtype.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before UNDERLYING.INSTR.TYPE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.underlyinginstrtype.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.underlyinginstrtype.quote)
    if length == nil then
      return nil, "UNDERLYING.INSTR.TYPE " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.underlyinginstrtype.quote)
  local value, failure = ice_icedataservices_corereference_csv_v2026_10_12.lines.signed(text)
  if value == nil then
    return nil, "UNDERLYING.INSTR.TYPE \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.underlyinginstrtype, buffer(offset, length), value, ice_icedataservices_corereference_csv_v2026_10_12.underlyinginstrtype.display(tostring(value)))
  end
  return index
end

-- CFI_CODE
ice_icedataservices_corereference_csv_v2026_10_12.cfi_code = {}

-- CFI_CODE ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.cfi_code.delimiter = "|"
-- CFI_CODE is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.cfi_code.quote = "\""
-- CFI_CODE is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.cfi_code.encoding = ENC_ASCII

-- Display: CFI_CODE
ice_icedataservices_corereference_csv_v2026_10_12.cfi_code.display = function(value)
  return "CFI_CODE: "..value
end

-- Dissect: CFI_CODE
ice_icedataservices_corereference_csv_v2026_10_12.cfi_code.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before CFI_CODE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.cfi_code.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.cfi_code.quote)
    if length == nil then
      return nil, "CFI_CODE " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.cfi_code.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.cfi_code, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.cfi_code.display(text))
  end
  return index
end

-- BLOOMBERG.EXCH.CODE
ice_icedataservices_corereference_csv_v2026_10_12.bloombergexchcode = {}

-- BLOOMBERG.EXCH.CODE ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.bloombergexchcode.delimiter = "|"
-- BLOOMBERG.EXCH.CODE is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.bloombergexchcode.quote = "\""
-- BLOOMBERG.EXCH.CODE is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.bloombergexchcode.encoding = ENC_ASCII

-- Display: BLOOMBERG.EXCH.CODE
ice_icedataservices_corereference_csv_v2026_10_12.bloombergexchcode.display = function(value)
  return "BLOOMBERG.EXCH.CODE: "..value
end

-- Dissect: BLOOMBERG.EXCH.CODE
ice_icedataservices_corereference_csv_v2026_10_12.bloombergexchcode.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before BLOOMBERG.EXCH.CODE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.bloombergexchcode.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.bloombergexchcode.quote)
    if length == nil then
      return nil, "BLOOMBERG.EXCH.CODE " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.bloombergexchcode.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.bloombergexchcode, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.bloombergexchcode.display(text))
  end
  return index
end

-- BLOOMBERG.FEED.SRC
ice_icedataservices_corereference_csv_v2026_10_12.bloombergfeedsrc = {}

-- BLOOMBERG.FEED.SRC ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.bloombergfeedsrc.delimiter = "|"
-- BLOOMBERG.FEED.SRC is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.bloombergfeedsrc.quote = "\""
-- BLOOMBERG.FEED.SRC is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.bloombergfeedsrc.encoding = ENC_ASCII

-- Display: BLOOMBERG.FEED.SRC
ice_icedataservices_corereference_csv_v2026_10_12.bloombergfeedsrc.display = function(value)
  return "BLOOMBERG.FEED.SRC: "..value
end

-- Dissect: BLOOMBERG.FEED.SRC
ice_icedataservices_corereference_csv_v2026_10_12.bloombergfeedsrc.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before BLOOMBERG.FEED.SRC"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.bloombergfeedsrc.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.bloombergfeedsrc.quote)
    if length == nil then
      return nil, "BLOOMBERG.FEED.SRC " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.bloombergfeedsrc.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.bloombergfeedsrc, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.bloombergfeedsrc.display(text))
  end
  return index
end

-- BLOOMBERG.SEC.NUM.DES
ice_icedataservices_corereference_csv_v2026_10_12.bloombergsecnumdes = {}

-- BLOOMBERG.SEC.NUM.DES ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.bloombergsecnumdes.delimiter = "|"
-- BLOOMBERG.SEC.NUM.DES is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.bloombergsecnumdes.quote = "\""
-- BLOOMBERG.SEC.NUM.DES is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.bloombergsecnumdes.encoding = ENC_ASCII

-- Display: BLOOMBERG.SEC.NUM.DES
ice_icedataservices_corereference_csv_v2026_10_12.bloombergsecnumdes.display = function(value)
  return "BLOOMBERG.SEC.NUM.DES: "..value
end

-- Dissect: BLOOMBERG.SEC.NUM.DES
ice_icedataservices_corereference_csv_v2026_10_12.bloombergsecnumdes.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before BLOOMBERG.SEC.NUM.DES"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.bloombergsecnumdes.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.bloombergsecnumdes.quote)
    if length == nil then
      return nil, "BLOOMBERG.SEC.NUM.DES " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.bloombergsecnumdes.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.bloombergsecnumdes, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.bloombergsecnumdes.display(text))
  end
  return index
end

-- ENUM.BLOOMBERG.SECTOR.DESC
ice_icedataservices_corereference_csv_v2026_10_12.enumbloombergsectordesc = {}

-- ENUM.BLOOMBERG.SECTOR.DESC ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.enumbloombergsectordesc.delimiter = "|"
-- ENUM.BLOOMBERG.SECTOR.DESC is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.enumbloombergsectordesc.quote = "\""
-- ENUM.BLOOMBERG.SECTOR.DESC is a signed integer

-- Display: ENUM.BLOOMBERG.SECTOR.DESC
ice_icedataservices_corereference_csv_v2026_10_12.enumbloombergsectordesc.display = function(value)
  return "ENUM.BLOOMBERG.SECTOR.DESC: "..value
end

-- Dissect: ENUM.BLOOMBERG.SECTOR.DESC
ice_icedataservices_corereference_csv_v2026_10_12.enumbloombergsectordesc.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before ENUM.BLOOMBERG.SECTOR.DESC"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.enumbloombergsectordesc.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.enumbloombergsectordesc.quote)
    if length == nil then
      return nil, "ENUM.BLOOMBERG.SECTOR.DESC " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.enumbloombergsectordesc.quote)
  local value, failure = ice_icedataservices_corereference_csv_v2026_10_12.lines.signed(text)
  if value == nil then
    return nil, "ENUM.BLOOMBERG.SECTOR.DESC \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.enumbloombergsectordesc, buffer(offset, length), value, ice_icedataservices_corereference_csv_v2026_10_12.enumbloombergsectordesc.display(tostring(value)))
  end
  return index
end

-- ENUM.BLOOMBERG.SECURITY.TYPE
ice_icedataservices_corereference_csv_v2026_10_12.enumbloombergsecuritytype = {}

-- ENUM.BLOOMBERG.SECURITY.TYPE ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.enumbloombergsecuritytype.delimiter = "|"
-- ENUM.BLOOMBERG.SECURITY.TYPE is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.enumbloombergsecuritytype.quote = "\""
-- ENUM.BLOOMBERG.SECURITY.TYPE is a signed integer

-- Display: ENUM.BLOOMBERG.SECURITY.TYPE
ice_icedataservices_corereference_csv_v2026_10_12.enumbloombergsecuritytype.display = function(value)
  return "ENUM.BLOOMBERG.SECURITY.TYPE: "..value
end

-- Dissect: ENUM.BLOOMBERG.SECURITY.TYPE
ice_icedataservices_corereference_csv_v2026_10_12.enumbloombergsecuritytype.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before ENUM.BLOOMBERG.SECURITY.TYPE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.enumbloombergsecuritytype.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.enumbloombergsecuritytype.quote)
    if length == nil then
      return nil, "ENUM.BLOOMBERG.SECURITY.TYPE " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.enumbloombergsecuritytype.quote)
  local value, failure = ice_icedataservices_corereference_csv_v2026_10_12.lines.signed(text)
  if value == nil then
    return nil, "ENUM.BLOOMBERG.SECURITY.TYPE \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.enumbloombergsecuritytype, buffer(offset, length), value, ice_icedataservices_corereference_csv_v2026_10_12.enumbloombergsecuritytype.display(tostring(value)))
  end
  return index
end

-- CITY.CODE
ice_icedataservices_corereference_csv_v2026_10_12.citycode = {}

-- CITY.CODE ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.citycode.delimiter = "|"
-- CITY.CODE is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.citycode.quote = "\""
-- CITY.CODE is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.citycode.encoding = ENC_ASCII

-- Display: CITY.CODE
ice_icedataservices_corereference_csv_v2026_10_12.citycode.display = function(value)
  return "CITY.CODE: "..value
end

-- Dissect: CITY.CODE
ice_icedataservices_corereference_csv_v2026_10_12.citycode.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before CITY.CODE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.citycode.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.citycode.quote)
    if length == nil then
      return nil, "CITY.CODE " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.citycode.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.citycode, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.citycode.display(text))
  end
  return index
end

-- COUNTRY.CODE
ice_icedataservices_corereference_csv_v2026_10_12.countrycode = {}

-- COUNTRY.CODE ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.countrycode.delimiter = "|"
-- COUNTRY.CODE is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.countrycode.quote = "\""
-- COUNTRY.CODE is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.countrycode.encoding = ENC_ASCII

-- Display: COUNTRY.CODE
ice_icedataservices_corereference_csv_v2026_10_12.countrycode.display = function(value)
  return "COUNTRY.CODE: "..value
end

-- Dissect: COUNTRY.CODE
ice_icedataservices_corereference_csv_v2026_10_12.countrycode.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before COUNTRY.CODE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.countrycode.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.countrycode.quote)
    if length == nil then
      return nil, "COUNTRY.CODE " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.countrycode.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.countrycode, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.countrycode.display(text))
  end
  return index
end

-- ENUM.REGION.NAME
ice_icedataservices_corereference_csv_v2026_10_12.enumregionname = {}

-- ENUM.REGION.NAME ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.enumregionname.delimiter = "|"
-- ENUM.REGION.NAME is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.enumregionname.quote = "\""
-- ENUM.REGION.NAME is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.enumregionname.encoding = ENC_ASCII

-- Display: ENUM.REGION.NAME
ice_icedataservices_corereference_csv_v2026_10_12.enumregionname.display = function(value)
  return "ENUM.REGION.NAME: "..value
end

-- Dissect: ENUM.REGION.NAME
ice_icedataservices_corereference_csv_v2026_10_12.enumregionname.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before ENUM.REGION.NAME"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.enumregionname.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.enumregionname.quote)
    if length == nil then
      return nil, "ENUM.REGION.NAME " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.enumregionname.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.enumregionname, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.enumregionname.display(text))
  end
  return index
end

-- REGION.CODE
ice_icedataservices_corereference_csv_v2026_10_12.regioncode = {}

-- REGION.CODE ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.regioncode.delimiter = "|"
-- REGION.CODE is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.regioncode.quote = "\""
-- REGION.CODE is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.regioncode.encoding = ENC_ASCII

-- Display: REGION.CODE
ice_icedataservices_corereference_csv_v2026_10_12.regioncode.display = function(value)
  return "REGION.CODE: "..value
end

-- Dissect: REGION.CODE
ice_icedataservices_corereference_csv_v2026_10_12.regioncode.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before REGION.CODE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.regioncode.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.regioncode.quote)
    if length == nil then
      return nil, "REGION.CODE " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.regioncode.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.regioncode, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.regioncode.display(text))
  end
  return index
end

-- INCORPORATION.COUNTRY
ice_icedataservices_corereference_csv_v2026_10_12.incorporationcountry = {}

-- INCORPORATION.COUNTRY ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.incorporationcountry.delimiter = "|"
-- INCORPORATION.COUNTRY is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.incorporationcountry.quote = "\""
-- INCORPORATION.COUNTRY is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.incorporationcountry.encoding = ENC_ASCII

-- Display: INCORPORATION.COUNTRY
ice_icedataservices_corereference_csv_v2026_10_12.incorporationcountry.display = function(value)
  return "INCORPORATION.COUNTRY: "..value
end

-- Dissect: INCORPORATION.COUNTRY
ice_icedataservices_corereference_csv_v2026_10_12.incorporationcountry.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before INCORPORATION.COUNTRY"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.incorporationcountry.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.incorporationcountry.quote)
    if length == nil then
      return nil, "INCORPORATION.COUNTRY " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.incorporationcountry.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.incorporationcountry, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.incorporationcountry.display(text))
  end
  return index
end

-- RTS.SUB_MARKET.TYPE
ice_icedataservices_corereference_csv_v2026_10_12.rtssub_markettype = {}

-- RTS.SUB_MARKET.TYPE ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.rtssub_markettype.delimiter = "|"
-- RTS.SUB_MARKET.TYPE is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.rtssub_markettype.quote = "\""
-- RTS.SUB_MARKET.TYPE is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.rtssub_markettype.encoding = ENC_ASCII

-- Display: RTS.SUB_MARKET.TYPE
ice_icedataservices_corereference_csv_v2026_10_12.rtssub_markettype.labels = {
  ["F"] = "RTS.SUB_MARKET.TYPE: Forward (F)",
  ["L"] = "RTS.SUB_MARKET.TYPE: Block Trades for B3 (L)",
  ["M"] = "RTS.SUB_MARKET.TYPE: Main Market (M)",
  ["MP"] = "RTS.SUB_MARKET.TYPE: Midpoint Order Book. Allows clients to trade blocks in the Midpoint price (average of the bid and ask price) (MP)",
  ["O"] = "RTS.SUB_MARKET.TYPE: Odd Lot Market (O)",
  ["RQ"] = "RTS.SUB_MARKET.TYPE: Request for Quote. RFQ is a solution apart from PUMA that allows clients to send request of quotes to buy or sell securities, making the process of price discovery more efficient. Trade/quote values can be disseminated on RFQ instruments. (RQ)",
  ["SA"] = "RTS.SUB_MARKET.TYPE: Special Auction (SA)",
}

ice_icedataservices_corereference_csv_v2026_10_12.rtssub_markettype.display = function(value)
  return ice_icedataservices_corereference_csv_v2026_10_12.rtssub_markettype.labels[value] or "RTS.SUB_MARKET.TYPE: Unknown("..value..")"
end

-- Dissect: RTS.SUB_MARKET.TYPE
ice_icedataservices_corereference_csv_v2026_10_12.rtssub_markettype.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before RTS.SUB_MARKET.TYPE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.rtssub_markettype.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.rtssub_markettype.quote)
    if length == nil then
      return nil, "RTS.SUB_MARKET.TYPE " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.rtssub_markettype.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.rtssub_markettype, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.rtssub_markettype.display(text))
  end
  return index
end

-- BOND.TYPE
ice_icedataservices_corereference_csv_v2026_10_12.bondtype = {}

-- BOND.TYPE ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.bondtype.delimiter = "|"
-- BOND.TYPE is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.bondtype.quote = "\""
-- BOND.TYPE is a signed integer

-- Display: BOND.TYPE
ice_icedataservices_corereference_csv_v2026_10_12.bondtype.display = function(value)
  return "BOND.TYPE: "..value
end

-- Dissect: BOND.TYPE
ice_icedataservices_corereference_csv_v2026_10_12.bondtype.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before BOND.TYPE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.bondtype.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.bondtype.quote)
    if length == nil then
      return nil, "BOND.TYPE " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.bondtype.quote)
  local value, failure = ice_icedataservices_corereference_csv_v2026_10_12.lines.signed(text)
  if value == nil then
    return nil, "BOND.TYPE \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.bondtype, buffer(offset, length), value, ice_icedataservices_corereference_csv_v2026_10_12.bondtype.display(tostring(value)))
  end
  return index
end

-- ENUM.MARKET.SECTOR.IDC
ice_icedataservices_corereference_csv_v2026_10_12.enummarketsectoridc = {}

-- ENUM.MARKET.SECTOR.IDC ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.enummarketsectoridc.delimiter = "|"
-- ENUM.MARKET.SECTOR.IDC is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.enummarketsectoridc.quote = "\""
-- ENUM.MARKET.SECTOR.IDC is a signed integer

-- Display: ENUM.MARKET.SECTOR.IDC
ice_icedataservices_corereference_csv_v2026_10_12.enummarketsectoridc.display = function(value)
  return "ENUM.MARKET.SECTOR.IDC: "..value
end

-- Dissect: ENUM.MARKET.SECTOR.IDC
ice_icedataservices_corereference_csv_v2026_10_12.enummarketsectoridc.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before ENUM.MARKET.SECTOR.IDC"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.enummarketsectoridc.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.enummarketsectoridc.quote)
    if length == nil then
      return nil, "ENUM.MARKET.SECTOR.IDC " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.enummarketsectoridc.quote)
  local value, failure = ice_icedataservices_corereference_csv_v2026_10_12.lines.signed(text)
  if value == nil then
    return nil, "ENUM.MARKET.SECTOR.IDC \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.enummarketsectoridc, buffer(offset, length), value, ice_icedataservices_corereference_csv_v2026_10_12.enummarketsectoridc.display(tostring(value)))
  end
  return index
end

-- FUND.INDEX_MEMBERSHIP
ice_icedataservices_corereference_csv_v2026_10_12.fundindex_membership = {}

-- FUND.INDEX_MEMBERSHIP ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.fundindex_membership.delimiter = "|"
-- FUND.INDEX_MEMBERSHIP is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.fundindex_membership.quote = "\""
-- FUND.INDEX_MEMBERSHIP is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.fundindex_membership.encoding = ENC_ASCII

-- Display: FUND.INDEX_MEMBERSHIP
ice_icedataservices_corereference_csv_v2026_10_12.fundindex_membership.display = function(value)
  return "FUND.INDEX_MEMBERSHIP: "..value
end

-- Dissect: FUND.INDEX_MEMBERSHIP
ice_icedataservices_corereference_csv_v2026_10_12.fundindex_membership.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before FUND.INDEX_MEMBERSHIP"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.fundindex_membership.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.fundindex_membership.quote)
    if length == nil then
      return nil, "FUND.INDEX_MEMBERSHIP " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.fundindex_membership.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.fundindex_membership, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.fundindex_membership.display(text))
  end
  return index
end

-- ENUM.MARKET.SUB_SECTOR.IDC
ice_icedataservices_corereference_csv_v2026_10_12.enummarketsub_sectoridc = {}

-- ENUM.MARKET.SUB_SECTOR.IDC ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.enummarketsub_sectoridc.delimiter = "|"
-- ENUM.MARKET.SUB_SECTOR.IDC is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.enummarketsub_sectoridc.quote = "\""
-- ENUM.MARKET.SUB_SECTOR.IDC is a signed integer

-- Display: ENUM.MARKET.SUB_SECTOR.IDC
ice_icedataservices_corereference_csv_v2026_10_12.enummarketsub_sectoridc.display = function(value)
  return "ENUM.MARKET.SUB_SECTOR.IDC: "..value
end

-- Dissect: ENUM.MARKET.SUB_SECTOR.IDC
ice_icedataservices_corereference_csv_v2026_10_12.enummarketsub_sectoridc.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before ENUM.MARKET.SUB_SECTOR.IDC"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.enummarketsub_sectoridc.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.enummarketsub_sectoridc.quote)
    if length == nil then
      return nil, "ENUM.MARKET.SUB_SECTOR.IDC " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.enummarketsub_sectoridc.quote)
  local value, failure = ice_icedataservices_corereference_csv_v2026_10_12.lines.signed(text)
  if value == nil then
    return nil, "ENUM.MARKET.SUB_SECTOR.IDC \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.enummarketsub_sectoridc, buffer(offset, length), value, ice_icedataservices_corereference_csv_v2026_10_12.enummarketsub_sectoridc.display(tostring(value)))
  end
  return index
end

-- FUND.LOCAL_IND_SECTOR
ice_icedataservices_corereference_csv_v2026_10_12.fundlocal_ind_sector = {}

-- FUND.LOCAL_IND_SECTOR ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.fundlocal_ind_sector.delimiter = "|"
-- FUND.LOCAL_IND_SECTOR is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.fundlocal_ind_sector.quote = "\""
-- FUND.LOCAL_IND_SECTOR is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.fundlocal_ind_sector.encoding = ENC_ASCII

-- Display: FUND.LOCAL_IND_SECTOR
ice_icedataservices_corereference_csv_v2026_10_12.fundlocal_ind_sector.labels = {
  ["OV"] = "FUND.LOCAL_IND_SECTOR: Put Option (OV)",
  ["OC"] = "FUND.LOCAL_IND_SECTOR: Call Option (OC)",
  ["BF"] = "FUND.LOCAL_IND_SECTOR: Equity & Fixed Income [OddLotSymbol] (BF)",
  ["BV"] = "FUND.LOCAL_IND_SECTOR: Equity & Fixed Income [Except OddLotSymbol] (BV)",
  ["BT"] = "FUND.LOCAL_IND_SECTOR: Forward (BT)",
  ["I"] = "FUND.LOCAL_IND_SECTOR: Index (I)",
}

ice_icedataservices_corereference_csv_v2026_10_12.fundlocal_ind_sector.display = function(value)
  return ice_icedataservices_corereference_csv_v2026_10_12.fundlocal_ind_sector.labels[value] or "FUND.LOCAL_IND_SECTOR: Unknown("..value..")"
end

-- Dissect: FUND.LOCAL_IND_SECTOR
ice_icedataservices_corereference_csv_v2026_10_12.fundlocal_ind_sector.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before FUND.LOCAL_IND_SECTOR"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.fundlocal_ind_sector.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.fundlocal_ind_sector.quote)
    if length == nil then
      return nil, "FUND.LOCAL_IND_SECTOR " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.fundlocal_ind_sector.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.fundlocal_ind_sector, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.fundlocal_ind_sector.display(text))
  end
  return index
end

-- ISSUER.NAME
ice_icedataservices_corereference_csv_v2026_10_12.issuername = {}

-- ISSUER.NAME ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.issuername.delimiter = "|"
-- ISSUER.NAME is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.issuername.quote = "\""
-- ISSUER.NAME is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.issuername.encoding = ENC_ASCII

-- Display: ISSUER.NAME
ice_icedataservices_corereference_csv_v2026_10_12.issuername.display = function(value)
  return "ISSUER.NAME: "..value
end

-- Dissect: ISSUER.NAME
ice_icedataservices_corereference_csv_v2026_10_12.issuername.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before ISSUER.NAME"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.issuername.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.issuername.quote)
    if length == nil then
      return nil, "ISSUER.NAME " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.issuername.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.issuername, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.issuername.display(text))
  end
  return index
end

-- ISSUER.SYMBOL
ice_icedataservices_corereference_csv_v2026_10_12.issuersymbol = {}

-- ISSUER.SYMBOL ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.issuersymbol.delimiter = "|"
-- ISSUER.SYMBOL is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.issuersymbol.quote = "\""
-- ISSUER.SYMBOL is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.issuersymbol.encoding = ENC_ASCII

-- Display: ISSUER.SYMBOL
ice_icedataservices_corereference_csv_v2026_10_12.issuersymbol.display = function(value)
  return "ISSUER.SYMBOL: "..value
end

-- Dissect: ISSUER.SYMBOL
ice_icedataservices_corereference_csv_v2026_10_12.issuersymbol.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before ISSUER.SYMBOL"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.issuersymbol.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.issuersymbol.quote)
    if length == nil then
      return nil, "ISSUER.SYMBOL " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.issuersymbol.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.issuersymbol, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.issuersymbol.display(text))
  end
  return index
end

-- REFERENCE.INSTRUMENT.INDICATOR
ice_icedataservices_corereference_csv_v2026_10_12.referenceinstrumentindicator = {}

-- REFERENCE.INSTRUMENT.INDICATOR ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.referenceinstrumentindicator.delimiter = "|"
-- REFERENCE.INSTRUMENT.INDICATOR is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.referenceinstrumentindicator.quote = "\""
-- REFERENCE.INSTRUMENT.INDICATOR is a signed integer

-- Display: REFERENCE.INSTRUMENT.INDICATOR
ice_icedataservices_corereference_csv_v2026_10_12.referenceinstrumentindicator.display = function(value)
  return "REFERENCE.INSTRUMENT.INDICATOR: "..value
end

-- Dissect: REFERENCE.INSTRUMENT.INDICATOR
ice_icedataservices_corereference_csv_v2026_10_12.referenceinstrumentindicator.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before REFERENCE.INSTRUMENT.INDICATOR"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.referenceinstrumentindicator.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.referenceinstrumentindicator.quote)
    if length == nil then
      return nil, "REFERENCE.INSTRUMENT.INDICATOR " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.referenceinstrumentindicator.quote)
  local value, failure = ice_icedataservices_corereference_csv_v2026_10_12.lines.signed(text)
  if value == nil then
    return nil, "REFERENCE.INSTRUMENT.INDICATOR \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.referenceinstrumentindicator, buffer(offset, length), value, ice_icedataservices_corereference_csv_v2026_10_12.referenceinstrumentindicator.display(tostring(value)))
  end
  return index
end

-- SHARIA.IND
ice_icedataservices_corereference_csv_v2026_10_12.shariaind = {}

-- SHARIA.IND ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.shariaind.delimiter = "|"
-- SHARIA.IND is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.shariaind.quote = "\""
-- SHARIA.IND is a signed integer

-- Display: SHARIA.IND
ice_icedataservices_corereference_csv_v2026_10_12.shariaind.display = function(value)
  return "SHARIA.IND: "..value
end

-- Dissect: SHARIA.IND
ice_icedataservices_corereference_csv_v2026_10_12.shariaind.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before SHARIA.IND"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.shariaind.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.shariaind.quote)
    if length == nil then
      return nil, "SHARIA.IND " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.shariaind.quote)
  local value, failure = ice_icedataservices_corereference_csv_v2026_10_12.lines.signed(text)
  if value == nil then
    return nil, "SHARIA.IND \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.shariaind, buffer(offset, length), value, ice_icedataservices_corereference_csv_v2026_10_12.shariaind.display(tostring(value)))
  end
  return index
end

-- STOCK.TYPE
ice_icedataservices_corereference_csv_v2026_10_12.stocktype = {}

-- STOCK.TYPE ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.stocktype.delimiter = "|"
-- STOCK.TYPE is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.stocktype.quote = "\""
-- STOCK.TYPE is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.stocktype.encoding = ENC_ASCII

-- Display: STOCK.TYPE
ice_icedataservices_corereference_csv_v2026_10_12.stocktype.display = function(value)
  return "STOCK.TYPE: "..value
end

-- Dissect: STOCK.TYPE
ice_icedataservices_corereference_csv_v2026_10_12.stocktype.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before STOCK.TYPE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.stocktype.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.stocktype.quote)
    if length == nil then
      return nil, "STOCK.TYPE " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.stocktype.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.stocktype, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.stocktype.display(text))
  end
  return index
end

-- USER.DEFINED.INSTRUMENT
ice_icedataservices_corereference_csv_v2026_10_12.userdefinedinstrument = {}

-- USER.DEFINED.INSTRUMENT ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.userdefinedinstrument.delimiter = "|"
-- USER.DEFINED.INSTRUMENT is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.userdefinedinstrument.quote = "\""
-- USER.DEFINED.INSTRUMENT is a signed integer

-- Display: USER.DEFINED.INSTRUMENT
ice_icedataservices_corereference_csv_v2026_10_12.userdefinedinstrument.display = function(value)
  return "USER.DEFINED.INSTRUMENT: "..value
end

-- Dissect: USER.DEFINED.INSTRUMENT
ice_icedataservices_corereference_csv_v2026_10_12.userdefinedinstrument.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before USER.DEFINED.INSTRUMENT"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.userdefinedinstrument.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.userdefinedinstrument.quote)
    if length == nil then
      return nil, "USER.DEFINED.INSTRUMENT " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.userdefinedinstrument.quote)
  local value, failure = ice_icedataservices_corereference_csv_v2026_10_12.lines.signed(text)
  if value == nil then
    return nil, "USER.DEFINED.INSTRUMENT \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.userdefinedinstrument, buffer(offset, length), value, ice_icedataservices_corereference_csv_v2026_10_12.userdefinedinstrument.display(tostring(value)))
  end
  return index
end

-- BLOCK.TRADE.PRECISION
ice_icedataservices_corereference_csv_v2026_10_12.blocktradeprecision = {}

-- BLOCK.TRADE.PRECISION ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.blocktradeprecision.delimiter = "|"
-- BLOCK.TRADE.PRECISION is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.blocktradeprecision.quote = "\""
-- BLOCK.TRADE.PRECISION is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.blocktradeprecision.encoding = ENC_ASCII

-- Display: BLOCK.TRADE.PRECISION
ice_icedataservices_corereference_csv_v2026_10_12.blocktradeprecision.display = function(value)
  return "BLOCK.TRADE.PRECISION: "..value
end

-- Dissect: BLOCK.TRADE.PRECISION
ice_icedataservices_corereference_csv_v2026_10_12.blocktradeprecision.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before BLOCK.TRADE.PRECISION"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.blocktradeprecision.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.blocktradeprecision.quote)
    if length == nil then
      return nil, "BLOCK.TRADE.PRECISION " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.blocktradeprecision.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.blocktradeprecision, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.blocktradeprecision.display(text))
  end
  return index
end

-- DISPLAY.PRECISION
ice_icedataservices_corereference_csv_v2026_10_12.displayprecision = {}

-- DISPLAY.PRECISION ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.displayprecision.delimiter = "|"
-- DISPLAY.PRECISION is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.displayprecision.quote = "\""
-- DISPLAY.PRECISION is a signed integer

-- Display: DISPLAY.PRECISION
ice_icedataservices_corereference_csv_v2026_10_12.displayprecision.display = function(value)
  return "DISPLAY.PRECISION: "..value
end

-- Dissect: DISPLAY.PRECISION
ice_icedataservices_corereference_csv_v2026_10_12.displayprecision.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before DISPLAY.PRECISION"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.displayprecision.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.displayprecision.quote)
    if length == nil then
      return nil, "DISPLAY.PRECISION " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.displayprecision.quote)
  local value, failure = ice_icedataservices_corereference_csv_v2026_10_12.lines.signed(text)
  if value == nil then
    return nil, "DISPLAY.PRECISION \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.displayprecision, buffer(offset, length), value, ice_icedataservices_corereference_csv_v2026_10_12.displayprecision.display(tostring(value)))
  end
  return index
end

-- RECORD.PRECISION
ice_icedataservices_corereference_csv_v2026_10_12.recordprecision = {}

-- RECORD.PRECISION ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.recordprecision.delimiter = "|"
-- RECORD.PRECISION is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.recordprecision.quote = "\""
-- RECORD.PRECISION is a signed integer

-- Display: RECORD.PRECISION
ice_icedataservices_corereference_csv_v2026_10_12.recordprecision.display = function(value)
  return "RECORD.PRECISION: "..value
end

-- Dissect: RECORD.PRECISION
ice_icedataservices_corereference_csv_v2026_10_12.recordprecision.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before RECORD.PRECISION"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.recordprecision.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.recordprecision.quote)
    if length == nil then
      return nil, "RECORD.PRECISION " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.recordprecision.quote)
  local value, failure = ice_icedataservices_corereference_csv_v2026_10_12.lines.signed(text)
  if value == nil then
    return nil, "RECORD.PRECISION \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.recordprecision, buffer(offset, length), value, ice_icedataservices_corereference_csv_v2026_10_12.recordprecision.display(tostring(value)))
  end
  return index
end

-- ABRV.CURRENCY
ice_icedataservices_corereference_csv_v2026_10_12.abrvcurrency = {}

-- ABRV.CURRENCY ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.abrvcurrency.delimiter = "|"
-- ABRV.CURRENCY is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.abrvcurrency.quote = "\""
-- ABRV.CURRENCY is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.abrvcurrency.encoding = ENC_ASCII

-- Display: ABRV.CURRENCY
ice_icedataservices_corereference_csv_v2026_10_12.abrvcurrency.display = function(value)
  return "ABRV.CURRENCY: "..value
end

-- Dissect: ABRV.CURRENCY
ice_icedataservices_corereference_csv_v2026_10_12.abrvcurrency.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before ABRV.CURRENCY"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.abrvcurrency.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.abrvcurrency.quote)
    if length == nil then
      return nil, "ABRV.CURRENCY " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.abrvcurrency.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.abrvcurrency, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.abrvcurrency.display(text))
  end
  return index
end

-- CALCULATION.CURRENCY
ice_icedataservices_corereference_csv_v2026_10_12.calculationcurrency = {}

-- CALCULATION.CURRENCY ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.calculationcurrency.delimiter = "|"
-- CALCULATION.CURRENCY is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.calculationcurrency.quote = "\""
-- CALCULATION.CURRENCY is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.calculationcurrency.encoding = ENC_ASCII

-- Display: CALCULATION.CURRENCY
ice_icedataservices_corereference_csv_v2026_10_12.calculationcurrency.display = function(value)
  return "CALCULATION.CURRENCY: "..value
end

-- Dissect: CALCULATION.CURRENCY
ice_icedataservices_corereference_csv_v2026_10_12.calculationcurrency.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before CALCULATION.CURRENCY"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.calculationcurrency.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.calculationcurrency.quote)
    if length == nil then
      return nil, "CALCULATION.CURRENCY " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.calculationcurrency.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.calculationcurrency, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.calculationcurrency.display(text))
  end
  return index
end

-- CURRENCY
ice_icedataservices_corereference_csv_v2026_10_12.currency = {}

-- CURRENCY ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.currency.delimiter = "|"
-- CURRENCY is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.currency.quote = "\""
-- CURRENCY is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.currency.encoding = ENC_ASCII

-- Display: CURRENCY
ice_icedataservices_corereference_csv_v2026_10_12.currency.display = function(value)
  return "CURRENCY: "..value
end

-- Dissect: CURRENCY
ice_icedataservices_corereference_csv_v2026_10_12.currency.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before CURRENCY"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.currency.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.currency.quote)
    if length == nil then
      return nil, "CURRENCY " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.currency.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.currency, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.currency.display(text))
  end
  return index
end

-- CURRENCY.STRING
ice_icedataservices_corereference_csv_v2026_10_12.currencystring = {}

-- CURRENCY.STRING ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.currencystring.delimiter = "|"
-- CURRENCY.STRING is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.currencystring.quote = "\""
-- CURRENCY.STRING is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.currencystring.encoding = ENC_ASCII

-- Display: CURRENCY.STRING
ice_icedataservices_corereference_csv_v2026_10_12.currencystring.display = function(value)
  return "CURRENCY.STRING: "..value
end

-- Dissect: CURRENCY.STRING
ice_icedataservices_corereference_csv_v2026_10_12.currencystring.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before CURRENCY.STRING"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.currencystring.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.currencystring.quote)
    if length == nil then
      return nil, "CURRENCY.STRING " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.currencystring.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.currencystring, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.currencystring.display(text))
  end
  return index
end

-- ENUM.CURRENCY
ice_icedataservices_corereference_csv_v2026_10_12.enumcurrency = {}

-- ENUM.CURRENCY ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.enumcurrency.delimiter = "|"
-- ENUM.CURRENCY is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.enumcurrency.quote = "\""
-- ENUM.CURRENCY is a signed integer

-- Display: ENUM.CURRENCY
ice_icedataservices_corereference_csv_v2026_10_12.enumcurrency.display = function(value)
  return "ENUM.CURRENCY: "..value
end

-- Dissect: ENUM.CURRENCY
ice_icedataservices_corereference_csv_v2026_10_12.enumcurrency.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before ENUM.CURRENCY"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.enumcurrency.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.enumcurrency.quote)
    if length == nil then
      return nil, "ENUM.CURRENCY " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.enumcurrency.quote)
  local value, failure = ice_icedataservices_corereference_csv_v2026_10_12.lines.signed(text)
  if value == nil then
    return nil, "ENUM.CURRENCY \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.enumcurrency, buffer(offset, length), value, ice_icedataservices_corereference_csv_v2026_10_12.enumcurrency.display(tostring(value)))
  end
  return index
end

-- FUND.RECORD.STATUS
ice_icedataservices_corereference_csv_v2026_10_12.fundrecordstatus = {}

-- FUND.RECORD.STATUS ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.fundrecordstatus.delimiter = "|"
-- FUND.RECORD.STATUS is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.fundrecordstatus.quote = "\""
-- FUND.RECORD.STATUS is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.fundrecordstatus.encoding = ENC_ASCII

-- Display: FUND.RECORD.STATUS
ice_icedataservices_corereference_csv_v2026_10_12.fundrecordstatus.display = function(value)
  return "FUND.RECORD.STATUS: "..value
end

-- Dissect: FUND.RECORD.STATUS
ice_icedataservices_corereference_csv_v2026_10_12.fundrecordstatus.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before FUND.RECORD.STATUS"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.fundrecordstatus.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.fundrecordstatus.quote)
    if length == nil then
      return nil, "FUND.RECORD.STATUS " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.fundrecordstatus.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.fundrecordstatus, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.fundrecordstatus.display(text))
  end
  return index
end

-- PRODUCT.ROOT
ice_icedataservices_corereference_csv_v2026_10_12.productroot = {}

-- PRODUCT.ROOT ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.productroot.delimiter = "|"
-- PRODUCT.ROOT is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.productroot.quote = "\""
-- PRODUCT.ROOT is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.productroot.encoding = ENC_ASCII

-- Display: PRODUCT.ROOT
ice_icedataservices_corereference_csv_v2026_10_12.productroot.display = function(value)
  return "PRODUCT.ROOT: "..value
end

-- Dissect: PRODUCT.ROOT
ice_icedataservices_corereference_csv_v2026_10_12.productroot.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before PRODUCT.ROOT"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.productroot.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.productroot.quote)
    if length == nil then
      return nil, "PRODUCT.ROOT " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.productroot.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.productroot, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.productroot.display(text))
  end
  return index
end

-- PRODUCT.ROOT_2
ice_icedataservices_corereference_csv_v2026_10_12.productroot_2 = {}

-- PRODUCT.ROOT_2 ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.productroot_2.delimiter = "|"
-- PRODUCT.ROOT_2 is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.productroot_2.quote = "\""
-- PRODUCT.ROOT_2 is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.productroot_2.encoding = ENC_ASCII

-- Display: PRODUCT.ROOT_2
ice_icedataservices_corereference_csv_v2026_10_12.productroot_2.display = function(value)
  return "PRODUCT.ROOT_2: "..value
end

-- Dissect: PRODUCT.ROOT_2
ice_icedataservices_corereference_csv_v2026_10_12.productroot_2.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before PRODUCT.ROOT_2"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.productroot_2.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.productroot_2.quote)
    if length == nil then
      return nil, "PRODUCT.ROOT_2 " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.productroot_2.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.productroot_2, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.productroot_2.display(text))
  end
  return index
end

-- PRODUCT.ROOT_3
ice_icedataservices_corereference_csv_v2026_10_12.productroot_3 = {}

-- PRODUCT.ROOT_3 ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.productroot_3.delimiter = "|"
-- PRODUCT.ROOT_3 is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.productroot_3.quote = "\""
-- PRODUCT.ROOT_3 is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.productroot_3.encoding = ENC_ASCII

-- Display: PRODUCT.ROOT_3
ice_icedataservices_corereference_csv_v2026_10_12.productroot_3.display = function(value)
  return "PRODUCT.ROOT_3: "..value
end

-- Dissect: PRODUCT.ROOT_3
ice_icedataservices_corereference_csv_v2026_10_12.productroot_3.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before PRODUCT.ROOT_3"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.productroot_3.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.productroot_3.quote)
    if length == nil then
      return nil, "PRODUCT.ROOT_3 " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.productroot_3.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.productroot_3, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.productroot_3.display(text))
  end
  return index
end

-- EXCH.PRODUCT.ROOT
ice_icedataservices_corereference_csv_v2026_10_12.exchproductroot = {}

-- EXCH.PRODUCT.ROOT ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.exchproductroot.delimiter = "|"
-- EXCH.PRODUCT.ROOT is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.exchproductroot.quote = "\""
-- EXCH.PRODUCT.ROOT is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.exchproductroot.encoding = ENC_ASCII

-- Display: EXCH.PRODUCT.ROOT
ice_icedataservices_corereference_csv_v2026_10_12.exchproductroot.display = function(value)
  return "EXCH.PRODUCT.ROOT: "..value
end

-- Dissect: EXCH.PRODUCT.ROOT
ice_icedataservices_corereference_csv_v2026_10_12.exchproductroot.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before EXCH.PRODUCT.ROOT"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.exchproductroot.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.exchproductroot.quote)
    if length == nil then
      return nil, "EXCH.PRODUCT.ROOT " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.exchproductroot.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.exchproductroot, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.exchproductroot.display(text))
  end
  return index
end

-- EXCH.PRODUCT.ROOT_2
ice_icedataservices_corereference_csv_v2026_10_12.exchproductroot_2 = {}

-- EXCH.PRODUCT.ROOT_2 ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.exchproductroot_2.delimiter = "|"
-- EXCH.PRODUCT.ROOT_2 is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.exchproductroot_2.quote = "\""
-- EXCH.PRODUCT.ROOT_2 is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.exchproductroot_2.encoding = ENC_ASCII

-- Display: EXCH.PRODUCT.ROOT_2
ice_icedataservices_corereference_csv_v2026_10_12.exchproductroot_2.display = function(value)
  return "EXCH.PRODUCT.ROOT_2: "..value
end

-- Dissect: EXCH.PRODUCT.ROOT_2
ice_icedataservices_corereference_csv_v2026_10_12.exchproductroot_2.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before EXCH.PRODUCT.ROOT_2"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.exchproductroot_2.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.exchproductroot_2.quote)
    if length == nil then
      return nil, "EXCH.PRODUCT.ROOT_2 " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.exchproductroot_2.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.exchproductroot_2, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.exchproductroot_2.display(text))
  end
  return index
end

-- EXCH.PRODUCT.ROOT_3
ice_icedataservices_corereference_csv_v2026_10_12.exchproductroot_3 = {}

-- EXCH.PRODUCT.ROOT_3 ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.exchproductroot_3.delimiter = "|"
-- EXCH.PRODUCT.ROOT_3 is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.exchproductroot_3.quote = "\""
-- EXCH.PRODUCT.ROOT_3 is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.exchproductroot_3.encoding = ENC_ASCII

-- Display: EXCH.PRODUCT.ROOT_3
ice_icedataservices_corereference_csv_v2026_10_12.exchproductroot_3.display = function(value)
  return "EXCH.PRODUCT.ROOT_3: "..value
end

-- Dissect: EXCH.PRODUCT.ROOT_3
ice_icedataservices_corereference_csv_v2026_10_12.exchproductroot_3.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before EXCH.PRODUCT.ROOT_3"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.exchproductroot_3.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.exchproductroot_3.quote)
    if length == nil then
      return nil, "EXCH.PRODUCT.ROOT_3 " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.exchproductroot_3.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.exchproductroot_3, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.exchproductroot_3.display(text))
  end
  return index
end

-- CLEARING.CODE.ROOT
ice_icedataservices_corereference_csv_v2026_10_12.clearingcoderoot = {}

-- CLEARING.CODE.ROOT ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.clearingcoderoot.delimiter = "|"
-- CLEARING.CODE.ROOT is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.clearingcoderoot.quote = "\""
-- CLEARING.CODE.ROOT is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.clearingcoderoot.encoding = ENC_ASCII

-- Display: CLEARING.CODE.ROOT
ice_icedataservices_corereference_csv_v2026_10_12.clearingcoderoot.display = function(value)
  return "CLEARING.CODE.ROOT: "..value
end

-- Dissect: CLEARING.CODE.ROOT
ice_icedataservices_corereference_csv_v2026_10_12.clearingcoderoot.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before CLEARING.CODE.ROOT"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.clearingcoderoot.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.clearingcoderoot.quote)
    if length == nil then
      return nil, "CLEARING.CODE.ROOT " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.clearingcoderoot.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.clearingcoderoot, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.clearingcoderoot.display(text))
  end
  return index
end

-- EXCH.PRODUCT.CODE
ice_icedataservices_corereference_csv_v2026_10_12.exchproductcode = {}

-- EXCH.PRODUCT.CODE ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.exchproductcode.delimiter = "|"
-- EXCH.PRODUCT.CODE is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.exchproductcode.quote = "\""
-- EXCH.PRODUCT.CODE is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.exchproductcode.encoding = ENC_ASCII

-- Display: EXCH.PRODUCT.CODE
ice_icedataservices_corereference_csv_v2026_10_12.exchproductcode.display = function(value)
  return "EXCH.PRODUCT.CODE: "..value
end

-- Dissect: EXCH.PRODUCT.CODE
ice_icedataservices_corereference_csv_v2026_10_12.exchproductcode.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before EXCH.PRODUCT.CODE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.exchproductcode.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.exchproductcode.quote)
    if length == nil then
      return nil, "EXCH.PRODUCT.CODE " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.exchproductcode.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.exchproductcode, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.exchproductcode.display(text))
  end
  return index
end

-- SYMBOL.EXCH.TICKER.REFERENCE.SESSION_1
ice_icedataservices_corereference_csv_v2026_10_12.symbolexchtickerreferencesession_1 = {}

-- SYMBOL.EXCH.TICKER.REFERENCE.SESSION_1 ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.symbolexchtickerreferencesession_1.delimiter = "|"
-- SYMBOL.EXCH.TICKER.REFERENCE.SESSION_1 is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.symbolexchtickerreferencesession_1.quote = "\""
-- SYMBOL.EXCH.TICKER.REFERENCE.SESSION_1 is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.symbolexchtickerreferencesession_1.encoding = ENC_ASCII

-- Display: SYMBOL.EXCH.TICKER.REFERENCE.SESSION_1
ice_icedataservices_corereference_csv_v2026_10_12.symbolexchtickerreferencesession_1.display = function(value)
  return "SYMBOL.EXCH.TICKER.REFERENCE.SESSION_1: "..value
end

-- Dissect: SYMBOL.EXCH.TICKER.REFERENCE.SESSION_1
ice_icedataservices_corereference_csv_v2026_10_12.symbolexchtickerreferencesession_1.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before SYMBOL.EXCH.TICKER.REFERENCE.SESSION_1"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.symbolexchtickerreferencesession_1.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.symbolexchtickerreferencesession_1.quote)
    if length == nil then
      return nil, "SYMBOL.EXCH.TICKER.REFERENCE.SESSION_1 " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.symbolexchtickerreferencesession_1.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.symbolexchtickerreferencesession_1, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.symbolexchtickerreferencesession_1.display(text))
  end
  return index
end

-- SYMBOL.EXCH.TICKER.REFERENCE.SESSION_2
ice_icedataservices_corereference_csv_v2026_10_12.symbolexchtickerreferencesession_2 = {}

-- SYMBOL.EXCH.TICKER.REFERENCE.SESSION_2 ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.symbolexchtickerreferencesession_2.delimiter = "|"
-- SYMBOL.EXCH.TICKER.REFERENCE.SESSION_2 is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.symbolexchtickerreferencesession_2.quote = "\""
-- SYMBOL.EXCH.TICKER.REFERENCE.SESSION_2 is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.symbolexchtickerreferencesession_2.encoding = ENC_ASCII

-- Display: SYMBOL.EXCH.TICKER.REFERENCE.SESSION_2
ice_icedataservices_corereference_csv_v2026_10_12.symbolexchtickerreferencesession_2.display = function(value)
  return "SYMBOL.EXCH.TICKER.REFERENCE.SESSION_2: "..value
end

-- Dissect: SYMBOL.EXCH.TICKER.REFERENCE.SESSION_2
ice_icedataservices_corereference_csv_v2026_10_12.symbolexchtickerreferencesession_2.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before SYMBOL.EXCH.TICKER.REFERENCE.SESSION_2"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.symbolexchtickerreferencesession_2.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.symbolexchtickerreferencesession_2.quote)
    if length == nil then
      return nil, "SYMBOL.EXCH.TICKER.REFERENCE.SESSION_2 " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.symbolexchtickerreferencesession_2.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.symbolexchtickerreferencesession_2, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.symbolexchtickerreferencesession_2.display(text))
  end
  return index
end

-- FIRST.TRADING.DATE
ice_icedataservices_corereference_csv_v2026_10_12.firsttradingdate = {}

-- FIRST.TRADING.DATE ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.firsttradingdate.delimiter = "|"
-- FIRST.TRADING.DATE is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.firsttradingdate.quote = "\""
-- FIRST.TRADING.DATE is a signed integer

-- Display: FIRST.TRADING.DATE
ice_icedataservices_corereference_csv_v2026_10_12.firsttradingdate.display = function(value)
  return "FIRST.TRADING.DATE: "..value
end

-- Dissect: FIRST.TRADING.DATE
ice_icedataservices_corereference_csv_v2026_10_12.firsttradingdate.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before FIRST.TRADING.DATE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.firsttradingdate.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.firsttradingdate.quote)
    if length == nil then
      return nil, "FIRST.TRADING.DATE " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.firsttradingdate.quote)
  local value, failure = ice_icedataservices_corereference_csv_v2026_10_12.lines.signed(text)
  if value == nil then
    return nil, "FIRST.TRADING.DATE \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.firsttradingdate, buffer(offset, length), value, ice_icedataservices_corereference_csv_v2026_10_12.firsttradingdate.display(tostring(value)))
  end
  return index
end

-- TS.FIRST.TRADING.DATE
ice_icedataservices_corereference_csv_v2026_10_12.tsfirsttradingdate = {}

-- TS.FIRST.TRADING.DATE ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.tsfirsttradingdate.delimiter = "|"
-- TS.FIRST.TRADING.DATE is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.tsfirsttradingdate.quote = "\""
-- TS.FIRST.TRADING.DATE is a signed integer

-- Display: TS.FIRST.TRADING.DATE
ice_icedataservices_corereference_csv_v2026_10_12.tsfirsttradingdate.display = function(value)
  return "TS.FIRST.TRADING.DATE: "..value
end

-- Dissect: TS.FIRST.TRADING.DATE
ice_icedataservices_corereference_csv_v2026_10_12.tsfirsttradingdate.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before TS.FIRST.TRADING.DATE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.tsfirsttradingdate.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.tsfirsttradingdate.quote)
    if length == nil then
      return nil, "TS.FIRST.TRADING.DATE " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.tsfirsttradingdate.quote)
  local value, failure = ice_icedataservices_corereference_csv_v2026_10_12.lines.signed(text)
  if value == nil then
    return nil, "TS.FIRST.TRADING.DATE \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.tsfirsttradingdate, buffer(offset, length), value, ice_icedataservices_corereference_csv_v2026_10_12.tsfirsttradingdate.display(tostring(value)))
  end
  return index
end

-- LAST.TRADING.DATE
ice_icedataservices_corereference_csv_v2026_10_12.lasttradingdate = {}

-- LAST.TRADING.DATE ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.lasttradingdate.delimiter = "|"
-- LAST.TRADING.DATE is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.lasttradingdate.quote = "\""
-- LAST.TRADING.DATE is a date, yyyymmdd

-- Display: LAST.TRADING.DATE
ice_icedataservices_corereference_csv_v2026_10_12.lasttradingdate.display = function(value)
  return "LAST.TRADING.DATE: "..value
end

-- Dissect: LAST.TRADING.DATE
ice_icedataservices_corereference_csv_v2026_10_12.lasttradingdate.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before LAST.TRADING.DATE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.lasttradingdate.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.lasttradingdate.quote)
    if length == nil then
      return nil, "LAST.TRADING.DATE " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.lasttradingdate.quote)
  if ice_icedataservices_corereference_csv_v2026_10_12.lines.days(text) == nil then
    return nil, "LAST.TRADING.DATE \"" .. text .. "\" is not a yyyymmdd date"
  end
  if parent ~= nil then
    local value = string.sub(text, 1, 4) .. "-" .. string.sub(text, 5, 6) .. "-" .. string.sub(text, 7, 8)
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.lasttradingdate, buffer(offset, length), value, ice_icedataservices_corereference_csv_v2026_10_12.lasttradingdate.display(value))
  end
  return index
end

-- TS.LAST.TRADING.DATE
ice_icedataservices_corereference_csv_v2026_10_12.tslasttradingdate = {}

-- TS.LAST.TRADING.DATE ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.tslasttradingdate.delimiter = "|"
-- TS.LAST.TRADING.DATE is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.tslasttradingdate.quote = "\""
-- TS.LAST.TRADING.DATE is a signed integer

-- Display: TS.LAST.TRADING.DATE
ice_icedataservices_corereference_csv_v2026_10_12.tslasttradingdate.display = function(value)
  return "TS.LAST.TRADING.DATE: "..value
end

-- Dissect: TS.LAST.TRADING.DATE
ice_icedataservices_corereference_csv_v2026_10_12.tslasttradingdate.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before TS.LAST.TRADING.DATE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.tslasttradingdate.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.tslasttradingdate.quote)
    if length == nil then
      return nil, "TS.LAST.TRADING.DATE " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.tslasttradingdate.quote)
  local value, failure = ice_icedataservices_corereference_csv_v2026_10_12.lines.signed(text)
  if value == nil then
    return nil, "TS.LAST.TRADING.DATE \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.tslasttradingdate, buffer(offset, length), value, ice_icedataservices_corereference_csv_v2026_10_12.tslasttradingdate.display(tostring(value)))
  end
  return index
end

-- EXPIRATION.DATE
ice_icedataservices_corereference_csv_v2026_10_12.expirationdate = {}

-- EXPIRATION.DATE ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.expirationdate.delimiter = "|"
-- EXPIRATION.DATE is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.expirationdate.quote = "\""
-- EXPIRATION.DATE is a date, yyyymmdd

-- Display: EXPIRATION.DATE
ice_icedataservices_corereference_csv_v2026_10_12.expirationdate.display = function(value)
  return "EXPIRATION.DATE: "..value
end

-- Dissect: EXPIRATION.DATE
ice_icedataservices_corereference_csv_v2026_10_12.expirationdate.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before EXPIRATION.DATE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.expirationdate.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.expirationdate.quote)
    if length == nil then
      return nil, "EXPIRATION.DATE " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.expirationdate.quote)
  if text == "99991231" then
    if parent ~= nil then
      parent:add(buffer(offset, length), "EXPIRATION.DATE: No Expiry")
    end
    return index
  end
  if ice_icedataservices_corereference_csv_v2026_10_12.lines.days(text) == nil then
    return nil, "EXPIRATION.DATE \"" .. text .. "\" is not a yyyymmdd date"
  end
  if parent ~= nil then
    local value = string.sub(text, 1, 4) .. "-" .. string.sub(text, 5, 6) .. "-" .. string.sub(text, 7, 8)
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.expirationdate, buffer(offset, length), value, ice_icedataservices_corereference_csv_v2026_10_12.expirationdate.display(value))
  end
  return index
end

-- SYMBOL.TICKER.REFERENCE.COMPOSITE
ice_icedataservices_corereference_csv_v2026_10_12.symboltickerreferencecomposite = {}

-- SYMBOL.TICKER.REFERENCE.COMPOSITE ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.symboltickerreferencecomposite.delimiter = "|"
-- SYMBOL.TICKER.REFERENCE.COMPOSITE is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.symboltickerreferencecomposite.quote = "\""
-- SYMBOL.TICKER.REFERENCE.COMPOSITE is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.symboltickerreferencecomposite.encoding = ENC_ASCII

-- Display: SYMBOL.TICKER.REFERENCE.COMPOSITE
ice_icedataservices_corereference_csv_v2026_10_12.symboltickerreferencecomposite.display = function(value)
  return "SYMBOL.TICKER.REFERENCE.COMPOSITE: "..value
end

-- Dissect: SYMBOL.TICKER.REFERENCE.COMPOSITE
ice_icedataservices_corereference_csv_v2026_10_12.symboltickerreferencecomposite.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before SYMBOL.TICKER.REFERENCE.COMPOSITE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.symboltickerreferencecomposite.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.symboltickerreferencecomposite.quote)
    if length == nil then
      return nil, "SYMBOL.TICKER.REFERENCE.COMPOSITE " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.symboltickerreferencecomposite.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.symboltickerreferencecomposite, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.symboltickerreferencecomposite.display(text))
  end
  return index
end

-- SYMBOL.TICKER.REFERENCE.SESSION_1
ice_icedataservices_corereference_csv_v2026_10_12.symboltickerreferencesession_1 = {}

-- SYMBOL.TICKER.REFERENCE.SESSION_1 ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.symboltickerreferencesession_1.delimiter = "|"
-- SYMBOL.TICKER.REFERENCE.SESSION_1 is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.symboltickerreferencesession_1.quote = "\""
-- SYMBOL.TICKER.REFERENCE.SESSION_1 is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.symboltickerreferencesession_1.encoding = ENC_ASCII

-- Display: SYMBOL.TICKER.REFERENCE.SESSION_1
ice_icedataservices_corereference_csv_v2026_10_12.symboltickerreferencesession_1.display = function(value)
  return "SYMBOL.TICKER.REFERENCE.SESSION_1: "..value
end

-- Dissect: SYMBOL.TICKER.REFERENCE.SESSION_1
ice_icedataservices_corereference_csv_v2026_10_12.symboltickerreferencesession_1.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before SYMBOL.TICKER.REFERENCE.SESSION_1"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.symboltickerreferencesession_1.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.symboltickerreferencesession_1.quote)
    if length == nil then
      return nil, "SYMBOL.TICKER.REFERENCE.SESSION_1 " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.symboltickerreferencesession_1.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.symboltickerreferencesession_1, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.symboltickerreferencesession_1.display(text))
  end
  return index
end

-- SYMBOL.TICKER.REFERENCE.SESSION_2
ice_icedataservices_corereference_csv_v2026_10_12.symboltickerreferencesession_2 = {}

-- SYMBOL.TICKER.REFERENCE.SESSION_2 ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.symboltickerreferencesession_2.delimiter = "|"
-- SYMBOL.TICKER.REFERENCE.SESSION_2 is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.symboltickerreferencesession_2.quote = "\""
-- SYMBOL.TICKER.REFERENCE.SESSION_2 is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.symboltickerreferencesession_2.encoding = ENC_ASCII

-- Display: SYMBOL.TICKER.REFERENCE.SESSION_2
ice_icedataservices_corereference_csv_v2026_10_12.symboltickerreferencesession_2.display = function(value)
  return "SYMBOL.TICKER.REFERENCE.SESSION_2: "..value
end

-- Dissect: SYMBOL.TICKER.REFERENCE.SESSION_2
ice_icedataservices_corereference_csv_v2026_10_12.symboltickerreferencesession_2.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before SYMBOL.TICKER.REFERENCE.SESSION_2"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.symboltickerreferencesession_2.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.symboltickerreferencesession_2.quote)
    if length == nil then
      return nil, "SYMBOL.TICKER.REFERENCE.SESSION_2 " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.symboltickerreferencesession_2.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.symboltickerreferencesession_2, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.symboltickerreferencesession_2.display(text))
  end
  return index
end

-- SETTLEMENT.CURRENCY
ice_icedataservices_corereference_csv_v2026_10_12.settlementcurrency = {}

-- SETTLEMENT.CURRENCY ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.settlementcurrency.delimiter = "|"
-- SETTLEMENT.CURRENCY is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.settlementcurrency.quote = "\""
-- SETTLEMENT.CURRENCY is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.settlementcurrency.encoding = ENC_ASCII

-- Display: SETTLEMENT.CURRENCY
ice_icedataservices_corereference_csv_v2026_10_12.settlementcurrency.display = function(value)
  return "SETTLEMENT.CURRENCY: "..value
end

-- Dissect: SETTLEMENT.CURRENCY
ice_icedataservices_corereference_csv_v2026_10_12.settlementcurrency.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before SETTLEMENT.CURRENCY"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.settlementcurrency.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.settlementcurrency.quote)
    if length == nil then
      return nil, "SETTLEMENT.CURRENCY " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.settlementcurrency.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.settlementcurrency, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.settlementcurrency.display(text))
  end
  return index
end

-- ENUM.SRC.UNDERLYING.ID
ice_icedataservices_corereference_csv_v2026_10_12.enumsrcunderlyingid = {}

-- ENUM.SRC.UNDERLYING.ID ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.enumsrcunderlyingid.delimiter = "|"
-- ENUM.SRC.UNDERLYING.ID is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.enumsrcunderlyingid.quote = "\""
-- ENUM.SRC.UNDERLYING.ID is a signed integer

-- Display: ENUM.SRC.UNDERLYING.ID
ice_icedataservices_corereference_csv_v2026_10_12.enumsrcunderlyingid.display = function(value)
  return "ENUM.SRC.UNDERLYING.ID: "..value
end

-- Dissect: ENUM.SRC.UNDERLYING.ID
ice_icedataservices_corereference_csv_v2026_10_12.enumsrcunderlyingid.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before ENUM.SRC.UNDERLYING.ID"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.enumsrcunderlyingid.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.enumsrcunderlyingid.quote)
    if length == nil then
      return nil, "ENUM.SRC.UNDERLYING.ID " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.enumsrcunderlyingid.quote)
  local value, failure = ice_icedataservices_corereference_csv_v2026_10_12.lines.signed(text)
  if value == nil then
    return nil, "ENUM.SRC.UNDERLYING.ID \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.enumsrcunderlyingid, buffer(offset, length), value, ice_icedataservices_corereference_csv_v2026_10_12.enumsrcunderlyingid.display(tostring(value)))
  end
  return index
end

-- SYMBOL.UNDERLYING.TICKER
ice_icedataservices_corereference_csv_v2026_10_12.symbolunderlyingticker = {}

-- SYMBOL.UNDERLYING.TICKER ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.symbolunderlyingticker.delimiter = "|"
-- SYMBOL.UNDERLYING.TICKER is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.symbolunderlyingticker.quote = "\""
-- SYMBOL.UNDERLYING.TICKER is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.symbolunderlyingticker.encoding = ENC_ASCII

-- Display: SYMBOL.UNDERLYING.TICKER
ice_icedataservices_corereference_csv_v2026_10_12.symbolunderlyingticker.display = function(value)
  return "SYMBOL.UNDERLYING.TICKER: "..value
end

-- Dissect: SYMBOL.UNDERLYING.TICKER
ice_icedataservices_corereference_csv_v2026_10_12.symbolunderlyingticker.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before SYMBOL.UNDERLYING.TICKER"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.symbolunderlyingticker.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.symbolunderlyingticker.quote)
    if length == nil then
      return nil, "SYMBOL.UNDERLYING.TICKER " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.symbolunderlyingticker.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.symbolunderlyingticker, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.symbolunderlyingticker.display(text))
  end
  return index
end

-- SYMBOL.UNDERLYING.EXCH.TICKER
ice_icedataservices_corereference_csv_v2026_10_12.symbolunderlyingexchticker = {}

-- SYMBOL.UNDERLYING.EXCH.TICKER ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.symbolunderlyingexchticker.delimiter = "|"
-- SYMBOL.UNDERLYING.EXCH.TICKER is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.symbolunderlyingexchticker.quote = "\""
-- SYMBOL.UNDERLYING.EXCH.TICKER is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.symbolunderlyingexchticker.encoding = ENC_ASCII

-- Display: SYMBOL.UNDERLYING.EXCH.TICKER
ice_icedataservices_corereference_csv_v2026_10_12.symbolunderlyingexchticker.display = function(value)
  return "SYMBOL.UNDERLYING.EXCH.TICKER: "..value
end

-- Dissect: SYMBOL.UNDERLYING.EXCH.TICKER
ice_icedataservices_corereference_csv_v2026_10_12.symbolunderlyingexchticker.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before SYMBOL.UNDERLYING.EXCH.TICKER"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.symbolunderlyingexchticker.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.symbolunderlyingexchticker.quote)
    if length == nil then
      return nil, "SYMBOL.UNDERLYING.EXCH.TICKER " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.symbolunderlyingexchticker.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.symbolunderlyingexchticker, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.symbolunderlyingexchticker.display(text))
  end
  return index
end

-- LOCAL.UNDERLYING.CODE
ice_icedataservices_corereference_csv_v2026_10_12.localunderlyingcode = {}

-- LOCAL.UNDERLYING.CODE ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.localunderlyingcode.delimiter = "|"
-- LOCAL.UNDERLYING.CODE is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.localunderlyingcode.quote = "\""
-- LOCAL.UNDERLYING.CODE is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.localunderlyingcode.encoding = ENC_ASCII

-- Display: LOCAL.UNDERLYING.CODE
ice_icedataservices_corereference_csv_v2026_10_12.localunderlyingcode.display = function(value)
  return "LOCAL.UNDERLYING.CODE: "..value
end

-- Dissect: LOCAL.UNDERLYING.CODE
ice_icedataservices_corereference_csv_v2026_10_12.localunderlyingcode.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before LOCAL.UNDERLYING.CODE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.localunderlyingcode.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.localunderlyingcode.quote)
    if length == nil then
      return nil, "LOCAL.UNDERLYING.CODE " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.localunderlyingcode.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.localunderlyingcode, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.localunderlyingcode.display(text))
  end
  return index
end

-- UNDERLYING.SOURCE.INSTRUMENT.CODE
ice_icedataservices_corereference_csv_v2026_10_12.underlyingsourceinstrumentcode = {}

-- UNDERLYING.SOURCE.INSTRUMENT.CODE ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.underlyingsourceinstrumentcode.delimiter = "|"
-- UNDERLYING.SOURCE.INSTRUMENT.CODE is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.underlyingsourceinstrumentcode.quote = "\""
-- UNDERLYING.SOURCE.INSTRUMENT.CODE is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.underlyingsourceinstrumentcode.encoding = ENC_ASCII

-- Display: UNDERLYING.SOURCE.INSTRUMENT.CODE
ice_icedataservices_corereference_csv_v2026_10_12.underlyingsourceinstrumentcode.display = function(value)
  return "UNDERLYING.SOURCE.INSTRUMENT.CODE: "..value
end

-- Dissect: UNDERLYING.SOURCE.INSTRUMENT.CODE
ice_icedataservices_corereference_csv_v2026_10_12.underlyingsourceinstrumentcode.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before UNDERLYING.SOURCE.INSTRUMENT.CODE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.underlyingsourceinstrumentcode.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.underlyingsourceinstrumentcode.quote)
    if length == nil then
      return nil, "UNDERLYING.SOURCE.INSTRUMENT.CODE " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.underlyingsourceinstrumentcode.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.underlyingsourceinstrumentcode, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.underlyingsourceinstrumentcode.display(text))
  end
  return index
end

-- TRADABLE.FUTURE
ice_icedataservices_corereference_csv_v2026_10_12.tradablefuture = {}

-- TRADABLE.FUTURE ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.tradablefuture.delimiter = "|"
-- TRADABLE.FUTURE is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.tradablefuture.quote = "\""
-- TRADABLE.FUTURE is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.tradablefuture.encoding = ENC_ASCII

-- Display: TRADABLE.FUTURE
ice_icedataservices_corereference_csv_v2026_10_12.tradablefuture.display = function(value)
  return "TRADABLE.FUTURE: "..value
end

-- Dissect: TRADABLE.FUTURE
ice_icedataservices_corereference_csv_v2026_10_12.tradablefuture.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before TRADABLE.FUTURE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.tradablefuture.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.tradablefuture.quote)
    if length == nil then
      return nil, "TRADABLE.FUTURE " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.tradablefuture.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.tradablefuture, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.tradablefuture.display(text))
  end
  return index
end

-- CONTRACT.VERSION
ice_icedataservices_corereference_csv_v2026_10_12.contractversion = {}

-- CONTRACT.VERSION ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.contractversion.delimiter = "|"
-- CONTRACT.VERSION is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.contractversion.quote = "\""
-- CONTRACT.VERSION is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.contractversion.encoding = ENC_ASCII

-- Display: CONTRACT.VERSION
ice_icedataservices_corereference_csv_v2026_10_12.contractversion.display = function(value)
  return "CONTRACT.VERSION: "..value
end

-- Dissect: CONTRACT.VERSION
ice_icedataservices_corereference_csv_v2026_10_12.contractversion.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before CONTRACT.VERSION"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.contractversion.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.contractversion.quote)
    if length == nil then
      return nil, "CONTRACT.VERSION " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.contractversion.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.contractversion, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.contractversion.display(text))
  end
  return index
end

-- LOCAL.CONTRACT.VERSION
ice_icedataservices_corereference_csv_v2026_10_12.localcontractversion = {}

-- LOCAL.CONTRACT.VERSION ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.localcontractversion.delimiter = "|"
-- LOCAL.CONTRACT.VERSION is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.localcontractversion.quote = "\""
-- LOCAL.CONTRACT.VERSION is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.localcontractversion.encoding = ENC_ASCII

-- Display: LOCAL.CONTRACT.VERSION
ice_icedataservices_corereference_csv_v2026_10_12.localcontractversion.display = function(value)
  return "LOCAL.CONTRACT.VERSION: "..value
end

-- Dissect: LOCAL.CONTRACT.VERSION
ice_icedataservices_corereference_csv_v2026_10_12.localcontractversion.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before LOCAL.CONTRACT.VERSION"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.localcontractversion.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.localcontractversion.quote)
    if length == nil then
      return nil, "LOCAL.CONTRACT.VERSION " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.localcontractversion.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.localcontractversion, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.localcontractversion.display(text))
  end
  return index
end

-- STRIKE.PRICE
ice_icedataservices_corereference_csv_v2026_10_12.strikeprice = {}

-- STRIKE.PRICE ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.strikeprice.delimiter = "|"
-- STRIKE.PRICE is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.strikeprice.quote = "\""
-- STRIKE.PRICE is a decimal that states no Scale: shown as its text, its places the line's

-- Display: STRIKE.PRICE
ice_icedataservices_corereference_csv_v2026_10_12.strikeprice.display = function(value)
  return "STRIKE.PRICE: "..value
end

-- Dissect: STRIKE.PRICE
ice_icedataservices_corereference_csv_v2026_10_12.strikeprice.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before STRIKE.PRICE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.strikeprice.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.strikeprice.quote)
    if length == nil then
      return nil, "STRIKE.PRICE " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.strikeprice.quote)
  -- its text, exactly: it states no places to read it to
  local exact, failure = ice_icedataservices_corereference_csv_v2026_10_12.lines.decimal(text)
  if exact == nil then
    return nil, "STRIKE.PRICE \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.strikeprice, buffer(offset, length), tonumber(text), ice_icedataservices_corereference_csv_v2026_10_12.strikeprice.display(exact))
  end
  return index
end

-- STRIKE.DISPLAY.PRECISION
ice_icedataservices_corereference_csv_v2026_10_12.strikedisplayprecision = {}

-- STRIKE.DISPLAY.PRECISION ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.strikedisplayprecision.delimiter = "|"
-- STRIKE.DISPLAY.PRECISION is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.strikedisplayprecision.quote = "\""
-- STRIKE.DISPLAY.PRECISION is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.strikedisplayprecision.encoding = ENC_ASCII

-- Display: STRIKE.DISPLAY.PRECISION
ice_icedataservices_corereference_csv_v2026_10_12.strikedisplayprecision.display = function(value)
  return "STRIKE.DISPLAY.PRECISION: "..value
end

-- Dissect: STRIKE.DISPLAY.PRECISION
ice_icedataservices_corereference_csv_v2026_10_12.strikedisplayprecision.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before STRIKE.DISPLAY.PRECISION"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.strikedisplayprecision.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.strikedisplayprecision.quote)
    if length == nil then
      return nil, "STRIKE.DISPLAY.PRECISION " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.strikedisplayprecision.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.strikedisplayprecision, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.strikedisplayprecision.display(text))
  end
  return index
end

-- STRIKE.DIVISOR
ice_icedataservices_corereference_csv_v2026_10_12.strikedivisor = {}

-- STRIKE.DIVISOR ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.strikedivisor.delimiter = "|"
-- STRIKE.DIVISOR is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.strikedivisor.quote = "\""
-- STRIKE.DIVISOR is a signed integer

-- Display: STRIKE.DIVISOR
ice_icedataservices_corereference_csv_v2026_10_12.strikedivisor.display = function(value)
  return "STRIKE.DIVISOR: "..value
end

-- Dissect: STRIKE.DIVISOR
ice_icedataservices_corereference_csv_v2026_10_12.strikedivisor.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before STRIKE.DIVISOR"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.strikedivisor.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.strikedivisor.quote)
    if length == nil then
      return nil, "STRIKE.DIVISOR " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.strikedivisor.quote)
  local value, failure = ice_icedataservices_corereference_csv_v2026_10_12.lines.signed(text)
  if value == nil then
    return nil, "STRIKE.DIVISOR \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.strikedivisor, buffer(offset, length), value, ice_icedataservices_corereference_csv_v2026_10_12.strikedivisor.display(tostring(value)))
  end
  return index
end

-- STRIKE.FRACTIONAL.IND
ice_icedataservices_corereference_csv_v2026_10_12.strikefractionalind = {}

-- STRIKE.FRACTIONAL.IND ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.strikefractionalind.delimiter = "|"
-- STRIKE.FRACTIONAL.IND is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.strikefractionalind.quote = "\""
-- STRIKE.FRACTIONAL.IND is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.strikefractionalind.encoding = ENC_ASCII

-- Display: STRIKE.FRACTIONAL.IND
ice_icedataservices_corereference_csv_v2026_10_12.strikefractionalind.display = function(value)
  return "STRIKE.FRACTIONAL.IND: "..value
end

-- Dissect: STRIKE.FRACTIONAL.IND
ice_icedataservices_corereference_csv_v2026_10_12.strikefractionalind.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before STRIKE.FRACTIONAL.IND"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.strikefractionalind.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.strikefractionalind.quote)
    if length == nil then
      return nil, "STRIKE.FRACTIONAL.IND " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.strikefractionalind.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.strikefractionalind, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.strikefractionalind.display(text))
  end
  return index
end

-- STRIKE.MIN.TICK
ice_icedataservices_corereference_csv_v2026_10_12.strikemintick = {}

-- STRIKE.MIN.TICK ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.strikemintick.delimiter = "|"
-- STRIKE.MIN.TICK is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.strikemintick.quote = "\""
-- STRIKE.MIN.TICK is a decimal that states no Scale: shown as its text, its places the line's

-- Display: STRIKE.MIN.TICK
ice_icedataservices_corereference_csv_v2026_10_12.strikemintick.display = function(value)
  return "STRIKE.MIN.TICK: "..value
end

-- Dissect: STRIKE.MIN.TICK
ice_icedataservices_corereference_csv_v2026_10_12.strikemintick.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before STRIKE.MIN.TICK"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.strikemintick.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.strikemintick.quote)
    if length == nil then
      return nil, "STRIKE.MIN.TICK " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.strikemintick.quote)
  -- its text, exactly: it states no places to read it to
  local exact, failure = ice_icedataservices_corereference_csv_v2026_10_12.lines.decimal(text)
  if exact == nil then
    return nil, "STRIKE.MIN.TICK \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.strikemintick, buffer(offset, length), tonumber(text), ice_icedataservices_corereference_csv_v2026_10_12.strikemintick.display(exact))
  end
  return index
end

-- OPTION.EXPIRY.TYPE
ice_icedataservices_corereference_csv_v2026_10_12.optionexpirytype = {}

-- OPTION.EXPIRY.TYPE ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.optionexpirytype.delimiter = "|"
-- OPTION.EXPIRY.TYPE is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.optionexpirytype.quote = "\""
-- OPTION.EXPIRY.TYPE is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.optionexpirytype.encoding = ENC_ASCII

-- Display: OPTION.EXPIRY.TYPE
ice_icedataservices_corereference_csv_v2026_10_12.optionexpirytype.display = function(value)
  return "OPTION.EXPIRY.TYPE: "..value
end

-- Dissect: OPTION.EXPIRY.TYPE
ice_icedataservices_corereference_csv_v2026_10_12.optionexpirytype.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before OPTION.EXPIRY.TYPE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.optionexpirytype.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.optionexpirytype.quote)
    if length == nil then
      return nil, "OPTION.EXPIRY.TYPE " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.optionexpirytype.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.optionexpirytype, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.optionexpirytype.display(text))
  end
  return index
end

-- PUT.CALL.IND
ice_icedataservices_corereference_csv_v2026_10_12.putcallind = {}

-- PUT.CALL.IND ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.putcallind.delimiter = "|"
-- PUT.CALL.IND is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.putcallind.quote = "\""
-- PUT.CALL.IND is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.putcallind.encoding = ENC_ASCII

-- Display: PUT.CALL.IND
ice_icedataservices_corereference_csv_v2026_10_12.putcallind.display = function(value)
  return "PUT.CALL.IND: "..value
end

-- Dissect: PUT.CALL.IND
ice_icedataservices_corereference_csv_v2026_10_12.putcallind.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before PUT.CALL.IND"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.putcallind.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.putcallind.quote)
    if length == nil then
      return nil, "PUT.CALL.IND " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.putcallind.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.putcallind, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.putcallind.display(text))
  end
  return index
end

-- CASH.COMPONENT
ice_icedataservices_corereference_csv_v2026_10_12.cashcomponent = {}

-- CASH.COMPONENT ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.cashcomponent.delimiter = "|"
-- CASH.COMPONENT is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.cashcomponent.quote = "\""
-- CASH.COMPONENT is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.cashcomponent.encoding = ENC_ASCII

-- Display: CASH.COMPONENT
ice_icedataservices_corereference_csv_v2026_10_12.cashcomponent.display = function(value)
  return "CASH.COMPONENT: "..value
end

-- Dissect: CASH.COMPONENT
ice_icedataservices_corereference_csv_v2026_10_12.cashcomponent.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before CASH.COMPONENT"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.cashcomponent.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.cashcomponent.quote)
    if length == nil then
      return nil, "CASH.COMPONENT " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.cashcomponent.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.cashcomponent, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.cashcomponent.display(text))
  end
  return index
end

-- ENUM.EXPIRATION.CYCLE
ice_icedataservices_corereference_csv_v2026_10_12.enumexpirationcycle = {}

-- ENUM.EXPIRATION.CYCLE ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.enumexpirationcycle.delimiter = "|"
-- ENUM.EXPIRATION.CYCLE is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.enumexpirationcycle.quote = "\""
-- ENUM.EXPIRATION.CYCLE is a signed integer

-- Display: ENUM.EXPIRATION.CYCLE
ice_icedataservices_corereference_csv_v2026_10_12.enumexpirationcycle.display = function(value)
  return "ENUM.EXPIRATION.CYCLE: "..value
end

-- Dissect: ENUM.EXPIRATION.CYCLE
ice_icedataservices_corereference_csv_v2026_10_12.enumexpirationcycle.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before ENUM.EXPIRATION.CYCLE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.enumexpirationcycle.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.enumexpirationcycle.quote)
    if length == nil then
      return nil, "ENUM.EXPIRATION.CYCLE " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.enumexpirationcycle.quote)
  local value, failure = ice_icedataservices_corereference_csv_v2026_10_12.lines.signed(text)
  if value == nil then
    return nil, "ENUM.EXPIRATION.CYCLE \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.enumexpirationcycle, buffer(offset, length), value, ice_icedataservices_corereference_csv_v2026_10_12.enumexpirationcycle.display(tostring(value)))
  end
  return index
end

-- EXER.DATE.EARLIEST
ice_icedataservices_corereference_csv_v2026_10_12.exerdateearliest = {}

-- EXER.DATE.EARLIEST ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.exerdateearliest.delimiter = "|"
-- EXER.DATE.EARLIEST is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.exerdateearliest.quote = "\""
-- EXER.DATE.EARLIEST is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.exerdateearliest.encoding = ENC_ASCII

-- Display: EXER.DATE.EARLIEST
ice_icedataservices_corereference_csv_v2026_10_12.exerdateearliest.display = function(value)
  return "EXER.DATE.EARLIEST: "..value
end

-- Dissect: EXER.DATE.EARLIEST
ice_icedataservices_corereference_csv_v2026_10_12.exerdateearliest.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before EXER.DATE.EARLIEST"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.exerdateearliest.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.exerdateearliest.quote)
    if length == nil then
      return nil, "EXER.DATE.EARLIEST " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.exerdateearliest.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.exerdateearliest, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.exerdateearliest.display(text))
  end
  return index
end

-- EXER.WARRANT.PRICE
ice_icedataservices_corereference_csv_v2026_10_12.exerwarrantprice = {}

-- EXER.WARRANT.PRICE ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.exerwarrantprice.delimiter = "|"
-- EXER.WARRANT.PRICE is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.exerwarrantprice.quote = "\""
-- EXER.WARRANT.PRICE is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.exerwarrantprice.encoding = ENC_ASCII

-- Display: EXER.WARRANT.PRICE
ice_icedataservices_corereference_csv_v2026_10_12.exerwarrantprice.display = function(value)
  return "EXER.WARRANT.PRICE: "..value
end

-- Dissect: EXER.WARRANT.PRICE
ice_icedataservices_corereference_csv_v2026_10_12.exerwarrantprice.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before EXER.WARRANT.PRICE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.exerwarrantprice.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.exerwarrantprice.quote)
    if length == nil then
      return nil, "EXER.WARRANT.PRICE " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.exerwarrantprice.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.exerwarrantprice, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.exerwarrantprice.display(text))
  end
  return index
end

-- FLEX.INDICATOR
ice_icedataservices_corereference_csv_v2026_10_12.flexindicator = {}

-- FLEX.INDICATOR ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.flexindicator.delimiter = "|"
-- FLEX.INDICATOR is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.flexindicator.quote = "\""
-- FLEX.INDICATOR is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.flexindicator.encoding = ENC_ASCII

-- Display: FLEX.INDICATOR
ice_icedataservices_corereference_csv_v2026_10_12.flexindicator.display = function(value)
  return "FLEX.INDICATOR: "..value
end

-- Dissect: FLEX.INDICATOR
ice_icedataservices_corereference_csv_v2026_10_12.flexindicator.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before FLEX.INDICATOR"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.flexindicator.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.flexindicator.quote)
    if length == nil then
      return nil, "FLEX.INDICATOR " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.flexindicator.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.flexindicator, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.flexindicator.display(text))
  end
  return index
end

-- EXER.STYLE
ice_icedataservices_corereference_csv_v2026_10_12.exerstyle = {}

-- EXER.STYLE ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.exerstyle.delimiter = "|"
-- EXER.STYLE is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.exerstyle.quote = "\""
-- EXER.STYLE is a signed integer

-- Display: EXER.STYLE
ice_icedataservices_corereference_csv_v2026_10_12.exerstyle.display = function(value)
  return "EXER.STYLE: "..value
end

-- Dissect: EXER.STYLE
ice_icedataservices_corereference_csv_v2026_10_12.exerstyle.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before EXER.STYLE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.exerstyle.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.exerstyle.quote)
    if length == nil then
      return nil, "EXER.STYLE " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.exerstyle.quote)
  local value, failure = ice_icedataservices_corereference_csv_v2026_10_12.lines.signed(text)
  if value == nil then
    return nil, "EXER.STYLE \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.exerstyle, buffer(offset, length), value, ice_icedataservices_corereference_csv_v2026_10_12.exerstyle.display(tostring(value)))
  end
  return index
end

-- EXERCISE.TYPE
ice_icedataservices_corereference_csv_v2026_10_12.exercisetype = {}

-- EXERCISE.TYPE ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.exercisetype.delimiter = "|"
-- EXERCISE.TYPE is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.exercisetype.quote = "\""
-- EXERCISE.TYPE is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.exercisetype.encoding = ENC_ASCII

-- Display: EXERCISE.TYPE
ice_icedataservices_corereference_csv_v2026_10_12.exercisetype.display = function(value)
  return "EXERCISE.TYPE: "..value
end

-- Dissect: EXERCISE.TYPE
ice_icedataservices_corereference_csv_v2026_10_12.exercisetype.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before EXERCISE.TYPE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.exercisetype.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.exercisetype.quote)
    if length == nil then
      return nil, "EXERCISE.TYPE " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.exercisetype.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.exercisetype, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.exercisetype.display(text))
  end
  return index
end

-- STRATEGY.LEG.COUNT
ice_icedataservices_corereference_csv_v2026_10_12.strategylegcount = {}

-- STRATEGY.LEG.COUNT ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.strategylegcount.delimiter = "|"
-- STRATEGY.LEG.COUNT is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.strategylegcount.quote = "\""
-- STRATEGY.LEG.COUNT is a signed integer

-- Display: STRATEGY.LEG.COUNT
ice_icedataservices_corereference_csv_v2026_10_12.strategylegcount.display = function(value)
  return "STRATEGY.LEG.COUNT: "..value
end

-- Dissect: STRATEGY.LEG.COUNT
ice_icedataservices_corereference_csv_v2026_10_12.strategylegcount.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before STRATEGY.LEG.COUNT"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.strategylegcount.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.strategylegcount.quote)
    if length == nil then
      return nil, "STRATEGY.LEG.COUNT " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.strategylegcount.quote)
  local value, failure = ice_icedataservices_corereference_csv_v2026_10_12.lines.signed(text)
  if value == nil then
    return nil, "STRATEGY.LEG.COUNT \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.strategylegcount, buffer(offset, length), value, ice_icedataservices_corereference_csv_v2026_10_12.strategylegcount.display(tostring(value)))
  end
  return index
end

-- STRATEGY.LEG.PRICES
ice_icedataservices_corereference_csv_v2026_10_12.strategylegprices = {}

-- STRATEGY.LEG.PRICES ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.strategylegprices.delimiter = "|"
-- STRATEGY.LEG.PRICES is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.strategylegprices.quote = "\""
-- STRATEGY.LEG.PRICES is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.strategylegprices.encoding = ENC_ASCII

-- Display: STRATEGY.LEG.PRICES
ice_icedataservices_corereference_csv_v2026_10_12.strategylegprices.display = function(value)
  return "STRATEGY.LEG.PRICES: "..value
end

-- Dissect: STRATEGY.LEG.PRICES
ice_icedataservices_corereference_csv_v2026_10_12.strategylegprices.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before STRATEGY.LEG.PRICES"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.strategylegprices.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.strategylegprices.quote)
    if length == nil then
      return nil, "STRATEGY.LEG.PRICES " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.strategylegprices.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.strategylegprices, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.strategylegprices.display(text))
  end
  return index
end

-- STRATEGY.LEG.SIDES
ice_icedataservices_corereference_csv_v2026_10_12.strategylegsides = {}

-- STRATEGY.LEG.SIDES ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.strategylegsides.delimiter = "|"
-- STRATEGY.LEG.SIDES is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.strategylegsides.quote = "\""
-- STRATEGY.LEG.SIDES is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.strategylegsides.encoding = ENC_ASCII

-- Display: STRATEGY.LEG.SIDES
ice_icedataservices_corereference_csv_v2026_10_12.strategylegsides.display = function(value)
  return "STRATEGY.LEG.SIDES: "..value
end

-- Dissect: STRATEGY.LEG.SIDES
ice_icedataservices_corereference_csv_v2026_10_12.strategylegsides.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before STRATEGY.LEG.SIDES"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.strategylegsides.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.strategylegsides.quote)
    if length == nil then
      return nil, "STRATEGY.LEG.SIDES " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.strategylegsides.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.strategylegsides, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.strategylegsides.display(text))
  end
  return index
end

-- STRATEGY.LEG.TYPES
ice_icedataservices_corereference_csv_v2026_10_12.strategylegtypes = {}

-- STRATEGY.LEG.TYPES ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.strategylegtypes.delimiter = "|"
-- STRATEGY.LEG.TYPES is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.strategylegtypes.quote = "\""
-- STRATEGY.LEG.TYPES is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.strategylegtypes.encoding = ENC_ASCII

-- Display: STRATEGY.LEG.TYPES
ice_icedataservices_corereference_csv_v2026_10_12.strategylegtypes.labels = {
  ["CORP"] = "STRATEGY.LEG.TYPES: Corporate Fixed Income (CORP)",
  ["ETF"] = "STRATEGY.LEG.TYPES: Exchange Traded Fund (ETF)",
  ["FUT"] = "STRATEGY.LEG.TYPES: Futures (FUT)",
  ["SPOT"] = "STRATEGY.LEG.TYPES: Spot Market (SPOT)",
  ["SOPT"] = "STRATEGY.LEG.TYPES: Spot Options (SOPT)",
  ["FOPT"] = "STRATEGY.LEG.TYPES: Future Options (FOPT)",
  ["DTERM"] = "STRATEGY.LEG.TYPES: Derivative Forward Markets (DTERM)",
  ["CS"] = "STRATEGY.LEG.TYPES: Common Stock (CS)",
  ["PS"] = "STRATEGY.LEG.TYPES: Preferred Stock (PS)",
  ["CASH"] = "STRATEGY.LEG.TYPES: Rights, etc. (CASH)",
  ["FORWARD"] = "STRATEGY.LEG.TYPES: Equity Forward (FORWARD)",
  ["OPT"] = "STRATEGY.LEG.TYPES: Option (OPT)",
  ["INDEX"] = "STRATEGY.LEG.TYPES: Non Tradable Index (INDEX)",
  ["OPTEXER"] = "STRATEGY.LEG.TYPES: Option Exercise (OPTEXER)",
  ["MLEG"] = "STRATEGY.LEG.TYPES: Multileg Instrument (MLEG)",
  ["SECLOAN"] = "STRATEGY.LEG.TYPES: Security Loan (SECLOAN)",
  ["INDEXOPT"] = "STRATEGY.LEG.TYPES: Option on Index (INDEXOPT)",
}

ice_icedataservices_corereference_csv_v2026_10_12.strategylegtypes.display = function(value)
  return ice_icedataservices_corereference_csv_v2026_10_12.strategylegtypes.labels[value] or "STRATEGY.LEG.TYPES: Unknown("..value..")"
end

-- Dissect: STRATEGY.LEG.TYPES
ice_icedataservices_corereference_csv_v2026_10_12.strategylegtypes.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before STRATEGY.LEG.TYPES"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.strategylegtypes.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.strategylegtypes.quote)
    if length == nil then
      return nil, "STRATEGY.LEG.TYPES " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.strategylegtypes.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.strategylegtypes, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.strategylegtypes.display(text))
  end
  return index
end

-- STRATEGY.LEGS
ice_icedataservices_corereference_csv_v2026_10_12.strategylegs = {}

-- STRATEGY.LEGS ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.strategylegs.delimiter = "|"
-- STRATEGY.LEGS is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.strategylegs.quote = "\""
-- STRATEGY.LEGS is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.strategylegs.encoding = ENC_ASCII

-- Display: STRATEGY.LEGS
ice_icedataservices_corereference_csv_v2026_10_12.strategylegs.display = function(value)
  return "STRATEGY.LEGS: "..value
end

-- Dissect: STRATEGY.LEGS
ice_icedataservices_corereference_csv_v2026_10_12.strategylegs.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before STRATEGY.LEGS"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.strategylegs.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.strategylegs.quote)
    if length == nil then
      return nil, "STRATEGY.LEGS " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.strategylegs.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.strategylegs, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.strategylegs.display(text))
  end
  return index
end

-- STRATEGY.RATIO
ice_icedataservices_corereference_csv_v2026_10_12.strategyratio = {}

-- STRATEGY.RATIO ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.strategyratio.delimiter = "|"
-- STRATEGY.RATIO is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.strategyratio.quote = "\""
-- STRATEGY.RATIO is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.strategyratio.encoding = ENC_ASCII

-- Display: STRATEGY.RATIO
ice_icedataservices_corereference_csv_v2026_10_12.strategyratio.display = function(value)
  return "STRATEGY.RATIO: "..value
end

-- Dissect: STRATEGY.RATIO
ice_icedataservices_corereference_csv_v2026_10_12.strategyratio.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before STRATEGY.RATIO"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.strategyratio.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.strategyratio.quote)
    if length == nil then
      return nil, "STRATEGY.RATIO " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.strategyratio.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.strategyratio, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.strategyratio.display(text))
  end
  return index
end

-- ACCRUED.INTEREST.STYLE
ice_icedataservices_corereference_csv_v2026_10_12.accruedintereststyle = {}

-- ACCRUED.INTEREST.STYLE ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.accruedintereststyle.delimiter = "|"
-- ACCRUED.INTEREST.STYLE is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.accruedintereststyle.quote = "\""
-- ACCRUED.INTEREST.STYLE is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.accruedintereststyle.encoding = ENC_ASCII

-- Display: ACCRUED.INTEREST.STYLE
ice_icedataservices_corereference_csv_v2026_10_12.accruedintereststyle.display = function(value)
  return "ACCRUED.INTEREST.STYLE: "..value
end

-- Dissect: ACCRUED.INTEREST.STYLE
ice_icedataservices_corereference_csv_v2026_10_12.accruedintereststyle.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before ACCRUED.INTEREST.STYLE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.accruedintereststyle.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.accruedintereststyle.quote)
    if length == nil then
      return nil, "ACCRUED.INTEREST.STYLE " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.accruedintereststyle.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.accruedintereststyle, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.accruedintereststyle.display(text))
  end
  return index
end

-- BENCHMARK.REF.INDEX
ice_icedataservices_corereference_csv_v2026_10_12.benchmarkrefindex = {}

-- BENCHMARK.REF.INDEX ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.benchmarkrefindex.delimiter = "|"
-- BENCHMARK.REF.INDEX is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.benchmarkrefindex.quote = "\""
-- BENCHMARK.REF.INDEX is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.benchmarkrefindex.encoding = ENC_ASCII

-- Display: BENCHMARK.REF.INDEX
ice_icedataservices_corereference_csv_v2026_10_12.benchmarkrefindex.display = function(value)
  return "BENCHMARK.REF.INDEX: "..value
end

-- Dissect: BENCHMARK.REF.INDEX
ice_icedataservices_corereference_csv_v2026_10_12.benchmarkrefindex.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before BENCHMARK.REF.INDEX"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.benchmarkrefindex.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.benchmarkrefindex.quote)
    if length == nil then
      return nil, "BENCHMARK.REF.INDEX " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.benchmarkrefindex.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.benchmarkrefindex, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.benchmarkrefindex.display(text))
  end
  return index
end

-- BENCHMARK.SECURITY.ID
ice_icedataservices_corereference_csv_v2026_10_12.benchmarksecurityid = {}

-- BENCHMARK.SECURITY.ID ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.benchmarksecurityid.delimiter = "|"
-- BENCHMARK.SECURITY.ID is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.benchmarksecurityid.quote = "\""
-- BENCHMARK.SECURITY.ID is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.benchmarksecurityid.encoding = ENC_ASCII

-- Display: BENCHMARK.SECURITY.ID
ice_icedataservices_corereference_csv_v2026_10_12.benchmarksecurityid.display = function(value)
  return "BENCHMARK.SECURITY.ID: "..value
end

-- Dissect: BENCHMARK.SECURITY.ID
ice_icedataservices_corereference_csv_v2026_10_12.benchmarksecurityid.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before BENCHMARK.SECURITY.ID"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.benchmarksecurityid.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.benchmarksecurityid.quote)
    if length == nil then
      return nil, "BENCHMARK.SECURITY.ID " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.benchmarksecurityid.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.benchmarksecurityid, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.benchmarksecurityid.display(text))
  end
  return index
end

-- BOND.SENIORITY
ice_icedataservices_corereference_csv_v2026_10_12.bondseniority = {}

-- BOND.SENIORITY ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.bondseniority.delimiter = "|"
-- BOND.SENIORITY is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.bondseniority.quote = "\""
-- BOND.SENIORITY is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.bondseniority.encoding = ENC_ASCII

-- Display: BOND.SENIORITY
ice_icedataservices_corereference_csv_v2026_10_12.bondseniority.display = function(value)
  return "BOND.SENIORITY: "..value
end

-- Dissect: BOND.SENIORITY
ice_icedataservices_corereference_csv_v2026_10_12.bondseniority.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before BOND.SENIORITY"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.bondseniority.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.bondseniority.quote)
    if length == nil then
      return nil, "BOND.SENIORITY " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.bondseniority.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.bondseniority, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.bondseniority.display(text))
  end
  return index
end

-- CONVERSION.RATIO
ice_icedataservices_corereference_csv_v2026_10_12.conversionratio = {}

-- CONVERSION.RATIO ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.conversionratio.delimiter = "|"
-- CONVERSION.RATIO is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.conversionratio.quote = "\""
-- CONVERSION.RATIO is a decimal that states no Scale: shown as its text, its places the line's

-- Display: CONVERSION.RATIO
ice_icedataservices_corereference_csv_v2026_10_12.conversionratio.display = function(value)
  return "CONVERSION.RATIO: "..value
end

-- Dissect: CONVERSION.RATIO
ice_icedataservices_corereference_csv_v2026_10_12.conversionratio.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before CONVERSION.RATIO"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.conversionratio.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.conversionratio.quote)
    if length == nil then
      return nil, "CONVERSION.RATIO " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.conversionratio.quote)
  -- its text, exactly: it states no places to read it to
  local exact, failure = ice_icedataservices_corereference_csv_v2026_10_12.lines.decimal(text)
  if exact == nil then
    return nil, "CONVERSION.RATIO \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.conversionratio, buffer(offset, length), tonumber(text), ice_icedataservices_corereference_csv_v2026_10_12.conversionratio.display(exact))
  end
  return index
end

-- COUPON.DATE
ice_icedataservices_corereference_csv_v2026_10_12.coupondate = {}

-- COUPON.DATE ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.coupondate.delimiter = "|"
-- COUPON.DATE is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.coupondate.quote = "\""
-- COUPON.DATE is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.coupondate.encoding = ENC_ASCII

-- Display: COUPON.DATE
ice_icedataservices_corereference_csv_v2026_10_12.coupondate.display = function(value)
  return "COUPON.DATE: "..value
end

-- Dissect: COUPON.DATE
ice_icedataservices_corereference_csv_v2026_10_12.coupondate.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before COUPON.DATE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.coupondate.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.coupondate.quote)
    if length == nil then
      return nil, "COUPON.DATE " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.coupondate.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.coupondate, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.coupondate.display(text))
  end
  return index
end

-- COUPON.RATE
ice_icedataservices_corereference_csv_v2026_10_12.couponrate = {}

-- COUPON.RATE ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.couponrate.delimiter = "|"
-- COUPON.RATE is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.couponrate.quote = "\""
-- COUPON.RATE is a decimal that states no Scale: shown as its text, its places the line's

-- Display: COUPON.RATE
ice_icedataservices_corereference_csv_v2026_10_12.couponrate.display = function(value)
  return "COUPON.RATE: "..value
end

-- Dissect: COUPON.RATE
ice_icedataservices_corereference_csv_v2026_10_12.couponrate.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before COUPON.RATE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.couponrate.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.couponrate.quote)
    if length == nil then
      return nil, "COUPON.RATE " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.couponrate.quote)
  -- its text, exactly: it states no places to read it to
  local exact, failure = ice_icedataservices_corereference_csv_v2026_10_12.lines.decimal(text)
  if exact == nil then
    return nil, "COUPON.RATE \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.couponrate, buffer(offset, length), tonumber(text), ice_icedataservices_corereference_csv_v2026_10_12.couponrate.display(exact))
  end
  return index
end

-- COUPON.VALUE
ice_icedataservices_corereference_csv_v2026_10_12.couponvalue = {}

-- COUPON.VALUE ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.couponvalue.delimiter = "|"
-- COUPON.VALUE is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.couponvalue.quote = "\""
-- COUPON.VALUE is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.couponvalue.encoding = ENC_ASCII

-- Display: COUPON.VALUE
ice_icedataservices_corereference_csv_v2026_10_12.couponvalue.display = function(value)
  return "COUPON.VALUE: "..value
end

-- Dissect: COUPON.VALUE
ice_icedataservices_corereference_csv_v2026_10_12.couponvalue.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before COUPON.VALUE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.couponvalue.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.couponvalue.quote)
    if length == nil then
      return nil, "COUPON.VALUE " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.couponvalue.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.couponvalue, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.couponvalue.display(text))
  end
  return index
end

-- CURVE.IDENTIFIER
ice_icedataservices_corereference_csv_v2026_10_12.curveidentifier = {}

-- CURVE.IDENTIFIER ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.curveidentifier.delimiter = "|"
-- CURVE.IDENTIFIER is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.curveidentifier.quote = "\""
-- CURVE.IDENTIFIER is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.curveidentifier.encoding = ENC_ASCII

-- Display: CURVE.IDENTIFIER
ice_icedataservices_corereference_csv_v2026_10_12.curveidentifier.display = function(value)
  return "CURVE.IDENTIFIER: "..value
end

-- Dissect: CURVE.IDENTIFIER
ice_icedataservices_corereference_csv_v2026_10_12.curveidentifier.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before CURVE.IDENTIFIER"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.curveidentifier.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.curveidentifier.quote)
    if length == nil then
      return nil, "CURVE.IDENTIFIER " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.curveidentifier.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.curveidentifier, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.curveidentifier.display(text))
  end
  return index
end

-- ISSUE.DATE
ice_icedataservices_corereference_csv_v2026_10_12.issuedate = {}

-- ISSUE.DATE ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.issuedate.delimiter = "|"
-- ISSUE.DATE is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.issuedate.quote = "\""
-- ISSUE.DATE is a signed integer

-- Display: ISSUE.DATE
ice_icedataservices_corereference_csv_v2026_10_12.issuedate.display = function(value)
  return "ISSUE.DATE: "..value
end

-- Dissect: ISSUE.DATE
ice_icedataservices_corereference_csv_v2026_10_12.issuedate.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before ISSUE.DATE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.issuedate.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.issuedate.quote)
    if length == nil then
      return nil, "ISSUE.DATE " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.issuedate.quote)
  local value, failure = ice_icedataservices_corereference_csv_v2026_10_12.lines.signed(text)
  if value == nil then
    return nil, "ISSUE.DATE \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.issuedate, buffer(offset, length), value, ice_icedataservices_corereference_csv_v2026_10_12.issuedate.display(tostring(value)))
  end
  return index
end

-- MATURITY.DATE
ice_icedataservices_corereference_csv_v2026_10_12.maturitydate = {}

-- MATURITY.DATE ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.maturitydate.delimiter = "|"
-- MATURITY.DATE is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.maturitydate.quote = "\""
-- MATURITY.DATE is a signed integer

-- Display: MATURITY.DATE
ice_icedataservices_corereference_csv_v2026_10_12.maturitydate.display = function(value)
  return "MATURITY.DATE: "..value
end

-- Dissect: MATURITY.DATE
ice_icedataservices_corereference_csv_v2026_10_12.maturitydate.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before MATURITY.DATE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.maturitydate.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.maturitydate.quote)
    if length == nil then
      return nil, "MATURITY.DATE " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.maturitydate.quote)
  local value, failure = ice_icedataservices_corereference_csv_v2026_10_12.lines.signed(text)
  if value == nil then
    return nil, "MATURITY.DATE \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.maturitydate, buffer(offset, length), value, ice_icedataservices_corereference_csv_v2026_10_12.maturitydate.display(tostring(value)))
  end
  return index
end

-- PURCHASE.RE.DATE
ice_icedataservices_corereference_csv_v2026_10_12.purchaseredate = {}

-- PURCHASE.RE.DATE ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.purchaseredate.delimiter = "|"
-- PURCHASE.RE.DATE is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.purchaseredate.quote = "\""
-- PURCHASE.RE.DATE is a signed integer

-- Display: PURCHASE.RE.DATE
ice_icedataservices_corereference_csv_v2026_10_12.purchaseredate.display = function(value)
  return "PURCHASE.RE.DATE: "..value
end

-- Dissect: PURCHASE.RE.DATE
ice_icedataservices_corereference_csv_v2026_10_12.purchaseredate.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before PURCHASE.RE.DATE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.purchaseredate.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.purchaseredate.quote)
    if length == nil then
      return nil, "PURCHASE.RE.DATE " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.purchaseredate.quote)
  local value, failure = ice_icedataservices_corereference_csv_v2026_10_12.lines.signed(text)
  if value == nil then
    return nil, "PURCHASE.RE.DATE \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.purchaseredate, buffer(offset, length), value, ice_icedataservices_corereference_csv_v2026_10_12.purchaseredate.display(tostring(value)))
  end
  return index
end

-- RATE.TYPE
ice_icedataservices_corereference_csv_v2026_10_12.ratetype = {}

-- RATE.TYPE ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.ratetype.delimiter = "|"
-- RATE.TYPE is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.ratetype.quote = "\""
-- RATE.TYPE is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.ratetype.encoding = ENC_ASCII

-- Display: RATE.TYPE
ice_icedataservices_corereference_csv_v2026_10_12.ratetype.display = function(value)
  return "RATE.TYPE: "..value
end

-- Dissect: RATE.TYPE
ice_icedataservices_corereference_csv_v2026_10_12.ratetype.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before RATE.TYPE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.ratetype.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.ratetype.quote)
    if length == nil then
      return nil, "RATE.TYPE " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.ratetype.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.ratetype, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.ratetype.display(text))
  end
  return index
end

-- REDEMPTION.DATE
ice_icedataservices_corereference_csv_v2026_10_12.redemptiondate = {}

-- REDEMPTION.DATE ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.redemptiondate.delimiter = "|"
-- REDEMPTION.DATE is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.redemptiondate.quote = "\""
-- REDEMPTION.DATE is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.redemptiondate.encoding = ENC_ASCII

-- Display: REDEMPTION.DATE
ice_icedataservices_corereference_csv_v2026_10_12.redemptiondate.display = function(value)
  return "REDEMPTION.DATE: "..value
end

-- Dissect: REDEMPTION.DATE
ice_icedataservices_corereference_csv_v2026_10_12.redemptiondate.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before REDEMPTION.DATE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.redemptiondate.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.redemptiondate.quote)
    if length == nil then
      return nil, "REDEMPTION.DATE " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.redemptiondate.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.redemptiondate, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.redemptiondate.display(text))
  end
  return index
end

-- ISSUER.SIGN
ice_icedataservices_corereference_csv_v2026_10_12.issuersign = {}

-- ISSUER.SIGN ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.issuersign.delimiter = "|"
-- ISSUER.SIGN is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.issuersign.quote = "\""
-- ISSUER.SIGN is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.issuersign.encoding = ENC_ASCII

-- Display: ISSUER.SIGN
ice_icedataservices_corereference_csv_v2026_10_12.issuersign.display = function(value)
  return "ISSUER.SIGN: "..value
end

-- Dissect: ISSUER.SIGN
ice_icedataservices_corereference_csv_v2026_10_12.issuersign.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before ISSUER.SIGN"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.issuersign.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.issuersign.quote)
    if length == nil then
      return nil, "ISSUER.SIGN " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.issuersign.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.issuersign, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.issuersign.display(text))
  end
  return index
end

-- CURRENCY.LIST
ice_icedataservices_corereference_csv_v2026_10_12.currencylist = {}

-- CURRENCY.LIST ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.currencylist.delimiter = "|"
-- CURRENCY.LIST is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.currencylist.quote = "\""
-- CURRENCY.LIST is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.currencylist.encoding = ENC_ASCII

-- Display: CURRENCY.LIST
ice_icedataservices_corereference_csv_v2026_10_12.currencylist.display = function(value)
  return "CURRENCY.LIST: "..value
end

-- Dissect: CURRENCY.LIST
ice_icedataservices_corereference_csv_v2026_10_12.currencylist.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before CURRENCY.LIST"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.currencylist.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.currencylist.quote)
    if length == nil then
      return nil, "CURRENCY.LIST " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.currencylist.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.currencylist, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.currencylist.display(text))
  end
  return index
end

-- PARALLEL.TRADING.IND
ice_icedataservices_corereference_csv_v2026_10_12.paralleltradingind = {}

-- PARALLEL.TRADING.IND ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.paralleltradingind.delimiter = "|"
-- PARALLEL.TRADING.IND is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.paralleltradingind.quote = "\""
-- PARALLEL.TRADING.IND is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.paralleltradingind.encoding = ENC_ASCII

-- Display: PARALLEL.TRADING.IND
ice_icedataservices_corereference_csv_v2026_10_12.paralleltradingind.display = function(value)
  return "PARALLEL.TRADING.IND: "..value
end

-- Dissect: PARALLEL.TRADING.IND
ice_icedataservices_corereference_csv_v2026_10_12.paralleltradingind.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before PARALLEL.TRADING.IND"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.paralleltradingind.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.paralleltradingind.quote)
    if length == nil then
      return nil, "PARALLEL.TRADING.IND " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.paralleltradingind.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.paralleltradingind, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.paralleltradingind.display(text))
  end
  return index
end

-- SYMBOL.TEMPORARY.FLAG
ice_icedataservices_corereference_csv_v2026_10_12.symboltemporaryflag = {}

-- SYMBOL.TEMPORARY.FLAG ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.symboltemporaryflag.delimiter = "|"
-- SYMBOL.TEMPORARY.FLAG is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.symboltemporaryflag.quote = "\""
-- SYMBOL.TEMPORARY.FLAG is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.symboltemporaryflag.encoding = ENC_ASCII

-- Display: SYMBOL.TEMPORARY.FLAG
ice_icedataservices_corereference_csv_v2026_10_12.symboltemporaryflag.display = function(value)
  return "SYMBOL.TEMPORARY.FLAG: "..value
end

-- Dissect: SYMBOL.TEMPORARY.FLAG
ice_icedataservices_corereference_csv_v2026_10_12.symboltemporaryflag.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before SYMBOL.TEMPORARY.FLAG"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.symboltemporaryflag.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.symboltemporaryflag.quote)
    if length == nil then
      return nil, "SYMBOL.TEMPORARY.FLAG " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.symboltemporaryflag.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.symboltemporaryflag, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.symboltemporaryflag.display(text))
  end
  return index
end

-- MIC.CODE
ice_icedataservices_corereference_csv_v2026_10_12.miccode = {}

-- MIC.CODE ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.miccode.delimiter = "|"
-- MIC.CODE is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.miccode.quote = "\""
-- MIC.CODE is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.miccode.encoding = ENC_ASCII

-- Display: MIC.CODE
ice_icedataservices_corereference_csv_v2026_10_12.miccode.display = function(value)
  return "MIC.CODE: "..value
end

-- Dissect: MIC.CODE
ice_icedataservices_corereference_csv_v2026_10_12.miccode.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before MIC.CODE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.miccode.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.miccode.quote)
    if length == nil then
      return nil, "MIC.CODE " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.miccode.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.miccode, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.miccode.display(text))
  end
  return index
end

-- OPERATING.MIC
ice_icedataservices_corereference_csv_v2026_10_12.operatingmic = {}

-- OPERATING.MIC ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.operatingmic.delimiter = "|"
-- OPERATING.MIC is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.operatingmic.quote = "\""
-- OPERATING.MIC is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.operatingmic.encoding = ENC_ASCII

-- Display: OPERATING.MIC
ice_icedataservices_corereference_csv_v2026_10_12.operatingmic.labels = {
  ["BVMF"] = "OPERATING.MIC: Brazilian Mercantile and Futures Exchange (BVMF)",
}

ice_icedataservices_corereference_csv_v2026_10_12.operatingmic.display = function(value)
  return ice_icedataservices_corereference_csv_v2026_10_12.operatingmic.labels[value] or "OPERATING.MIC: Unknown("..value..")"
end

-- Dissect: OPERATING.MIC
ice_icedataservices_corereference_csv_v2026_10_12.operatingmic.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before OPERATING.MIC"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.operatingmic.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.operatingmic.quote)
    if length == nil then
      return nil, "OPERATING.MIC " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.operatingmic.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.operatingmic, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.operatingmic.display(text))
  end
  return index
end

-- MIC.CODE_REF.MKT
ice_icedataservices_corereference_csv_v2026_10_12.miccode_refmkt = {}

-- MIC.CODE_REF.MKT ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.miccode_refmkt.delimiter = "|"
-- MIC.CODE_REF.MKT is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.miccode_refmkt.quote = "\""
-- MIC.CODE_REF.MKT is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.miccode_refmkt.encoding = ENC_ASCII

-- Display: MIC.CODE_REF.MKT
ice_icedataservices_corereference_csv_v2026_10_12.miccode_refmkt.display = function(value)
  return "MIC.CODE_REF.MKT: "..value
end

-- Dissect: MIC.CODE_REF.MKT
ice_icedataservices_corereference_csv_v2026_10_12.miccode_refmkt.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before MIC.CODE_REF.MKT"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.miccode_refmkt.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.miccode_refmkt.quote)
    if length == nil then
      return nil, "MIC.CODE_REF.MKT " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.miccode_refmkt.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.miccode_refmkt, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.miccode_refmkt.display(text))
  end
  return index
end

-- ALT.MIC
ice_icedataservices_corereference_csv_v2026_10_12.altmic = {}

-- ALT.MIC ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.altmic.delimiter = "|"
-- ALT.MIC is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.altmic.quote = "\""
-- ALT.MIC is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.altmic.encoding = ENC_ASCII

-- Display: ALT.MIC
ice_icedataservices_corereference_csv_v2026_10_12.altmic.display = function(value)
  return "ALT.MIC: "..value
end

-- Dissect: ALT.MIC
ice_icedataservices_corereference_csv_v2026_10_12.altmic.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before ALT.MIC"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.altmic.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.altmic.quote)
    if length == nil then
      return nil, "ALT.MIC " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.altmic.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.altmic, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.altmic.display(text))
  end
  return index
end

-- MKT.SEGMENT
ice_icedataservices_corereference_csv_v2026_10_12.mktsegment = {}

-- MKT.SEGMENT ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.mktsegment.delimiter = "|"
-- MKT.SEGMENT is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.mktsegment.quote = "\""
-- MKT.SEGMENT is a signed integer

-- Display: MKT.SEGMENT
ice_icedataservices_corereference_csv_v2026_10_12.mktsegment.display = function(value)
  return "MKT.SEGMENT: "..value
end

-- Dissect: MKT.SEGMENT
ice_icedataservices_corereference_csv_v2026_10_12.mktsegment.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before MKT.SEGMENT"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.mktsegment.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.mktsegment.quote)
    if length == nil then
      return nil, "MKT.SEGMENT " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.mktsegment.quote)
  local value, failure = ice_icedataservices_corereference_csv_v2026_10_12.lines.signed(text)
  if value == nil then
    return nil, "MKT.SEGMENT \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.mktsegment, buffer(offset, length), value, ice_icedataservices_corereference_csv_v2026_10_12.mktsegment.display(tostring(value)))
  end
  return index
end

-- MKT.SEGMENT.STRING
ice_icedataservices_corereference_csv_v2026_10_12.mktsegmentstring = {}

-- MKT.SEGMENT.STRING ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.mktsegmentstring.delimiter = "|"
-- MKT.SEGMENT.STRING is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.mktsegmentstring.quote = "\""
-- MKT.SEGMENT.STRING is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.mktsegmentstring.encoding = ENC_ASCII

-- Display: MKT.SEGMENT.STRING
ice_icedataservices_corereference_csv_v2026_10_12.mktsegmentstring.display = function(value)
  return "MKT.SEGMENT.STRING: "..value
end

-- Dissect: MKT.SEGMENT.STRING
ice_icedataservices_corereference_csv_v2026_10_12.mktsegmentstring.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before MKT.SEGMENT.STRING"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.mktsegmentstring.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.mktsegmentstring.quote)
    if length == nil then
      return nil, "MKT.SEGMENT.STRING " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.mktsegmentstring.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.mktsegmentstring, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.mktsegmentstring.display(text))
  end
  return index
end

-- MKT.SEGMENT.SECTOR
ice_icedataservices_corereference_csv_v2026_10_12.mktsegmentsector = {}

-- MKT.SEGMENT.SECTOR ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.mktsegmentsector.delimiter = "|"
-- MKT.SEGMENT.SECTOR is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.mktsegmentsector.quote = "\""
-- MKT.SEGMENT.SECTOR is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.mktsegmentsector.encoding = ENC_ASCII

-- Display: MKT.SEGMENT.SECTOR
ice_icedataservices_corereference_csv_v2026_10_12.mktsegmentsector.display = function(value)
  return "MKT.SEGMENT.SECTOR: "..value
end

-- Dissect: MKT.SEGMENT.SECTOR
ice_icedataservices_corereference_csv_v2026_10_12.mktsegmentsector.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before MKT.SEGMENT.SECTOR"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.mktsegmentsector.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.mktsegmentsector.quote)
    if length == nil then
      return nil, "MKT.SEGMENT.SECTOR " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.mktsegmentsector.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.mktsegmentsector, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.mktsegmentsector.display(text))
  end
  return index
end

-- MKT.SECTOR
ice_icedataservices_corereference_csv_v2026_10_12.mktsector = {}

-- MKT.SECTOR ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.mktsector.delimiter = "|"
-- MKT.SECTOR is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.mktsector.quote = "\""
-- MKT.SECTOR is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.mktsector.encoding = ENC_ASCII

-- Display: MKT.SECTOR
ice_icedataservices_corereference_csv_v2026_10_12.mktsector.display = function(value)
  return "MKT.SECTOR: "..value
end

-- Dissect: MKT.SECTOR
ice_icedataservices_corereference_csv_v2026_10_12.mktsector.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before MKT.SECTOR"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.mktsector.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.mktsector.quote)
    if length == nil then
      return nil, "MKT.SECTOR " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.mktsector.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.mktsector, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.mktsector.display(text))
  end
  return index
end

-- MARKET.ID
ice_icedataservices_corereference_csv_v2026_10_12.marketid = {}

-- MARKET.ID ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.marketid.delimiter = "|"
-- MARKET.ID is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.marketid.quote = "\""
-- MARKET.ID is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.marketid.encoding = ENC_ASCII

-- Display: MARKET.ID
ice_icedataservices_corereference_csv_v2026_10_12.marketid.display = function(value)
  return "MARKET.ID: "..value
end

-- Dissect: MARKET.ID
ice_icedataservices_corereference_csv_v2026_10_12.marketid.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before MARKET.ID"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.marketid.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.marketid.quote)
    if length == nil then
      return nil, "MARKET.ID " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.marketid.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.marketid, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.marketid.display(text))
  end
  return index
end

-- MARKET.ID.CODE
ice_icedataservices_corereference_csv_v2026_10_12.marketidcode = {}

-- MARKET.ID.CODE ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.marketidcode.delimiter = "|"
-- MARKET.ID.CODE is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.marketidcode.quote = "\""
-- MARKET.ID.CODE is a signed integer

-- Display: MARKET.ID.CODE
ice_icedataservices_corereference_csv_v2026_10_12.marketidcode.display = function(value)
  return "MARKET.ID.CODE: "..value
end

-- Dissect: MARKET.ID.CODE
ice_icedataservices_corereference_csv_v2026_10_12.marketidcode.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before MARKET.ID.CODE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.marketidcode.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.marketidcode.quote)
    if length == nil then
      return nil, "MARKET.ID.CODE " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.marketidcode.quote)
  local value, failure = ice_icedataservices_corereference_csv_v2026_10_12.lines.signed(text)
  if value == nil then
    return nil, "MARKET.ID.CODE \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.marketidcode, buffer(offset, length), value, ice_icedataservices_corereference_csv_v2026_10_12.marketidcode.display(tostring(value)))
  end
  return index
end

-- DATA.SOURCE
ice_icedataservices_corereference_csv_v2026_10_12.datasource = {}

-- DATA.SOURCE ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.datasource.delimiter = "|"
-- DATA.SOURCE is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.datasource.quote = "\""
-- DATA.SOURCE is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.datasource.encoding = ENC_ASCII

-- Display: DATA.SOURCE
ice_icedataservices_corereference_csv_v2026_10_12.datasource.display = function(value)
  return "DATA.SOURCE: "..value
end

-- Dissect: DATA.SOURCE
ice_icedataservices_corereference_csv_v2026_10_12.datasource.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before DATA.SOURCE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.datasource.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.datasource.quote)
    if length == nil then
      return nil, "DATA.SOURCE " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.datasource.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.datasource, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.datasource.display(text))
  end
  return index
end

-- ENUM.SRC.PRIMARY.ID
ice_icedataservices_corereference_csv_v2026_10_12.enumsrcprimaryid = {}

-- ENUM.SRC.PRIMARY.ID ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.enumsrcprimaryid.delimiter = "|"
-- ENUM.SRC.PRIMARY.ID is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.enumsrcprimaryid.quote = "\""
-- ENUM.SRC.PRIMARY.ID is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.enumsrcprimaryid.encoding = ENC_ASCII

-- Display: ENUM.SRC.PRIMARY.ID
ice_icedataservices_corereference_csv_v2026_10_12.enumsrcprimaryid.display = function(value)
  return "ENUM.SRC.PRIMARY.ID: "..value
end

-- Dissect: ENUM.SRC.PRIMARY.ID
ice_icedataservices_corereference_csv_v2026_10_12.enumsrcprimaryid.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before ENUM.SRC.PRIMARY.ID"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.enumsrcprimaryid.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.enumsrcprimaryid.quote)
    if length == nil then
      return nil, "ENUM.SRC.PRIMARY.ID " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.enumsrcprimaryid.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.enumsrcprimaryid, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.enumsrcprimaryid.display(text))
  end
  return index
end

-- ENUM.MKT.SUB.ID
ice_icedataservices_corereference_csv_v2026_10_12.enummktsubid = {}

-- ENUM.MKT.SUB.ID ends at "|"
ice_icedataservices_corereference_csv_v2026_10_12.enummktsubid.delimiter = "|"
-- ENUM.MKT.SUB.ID is quoted by """ where it holds its delimiter
ice_icedataservices_corereference_csv_v2026_10_12.enummktsubid.quote = "\""
-- ENUM.MKT.SUB.ID is text in Ascii
ice_icedataservices_corereference_csv_v2026_10_12.enummktsubid.encoding = ENC_ASCII

-- Display: ENUM.MKT.SUB.ID
ice_icedataservices_corereference_csv_v2026_10_12.enummktsubid.display = function(value)
  return "ENUM.MKT.SUB.ID: "..value
end

-- Dissect: ENUM.MKT.SUB.ID
ice_icedataservices_corereference_csv_v2026_10_12.enummktsubid.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before ENUM.MKT.SUB.ID"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_corereference_csv_v2026_10_12.enummktsubid.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.enummktsubid.quote)
    if length == nil then
      return nil, "ENUM.MKT.SUB.ID " .. index
    end
  end
  local text = ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_corereference_csv_v2026_10_12.enummktsubid.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.enummktsubid, buffer(offset, length), text, ice_icedataservices_corereference_csv_v2026_10_12.enummktsubid.display(text))
  end
  return index
end


-----------------------------------------------------------------------
-- Protocol Records
-----------------------------------------------------------------------

-- Record DC
ice_icedataservices_corereference_csv_v2026_10_12.record_record_dc = {}

-- The record type DC selects Record DC, which a line of it is shown as
ice_icedataservices_corereference_csv_v2026_10_12.record_record_dc.name = "Record DC"

-- Dissect Fields: Record DC
-- Readers: the fields of Record DC end at their own delimiters ("|") or are quoted, so each reads from where the last ended
ice_icedataservices_corereference_csv_v2026_10_12.record_record_dc.fields = function(buffer, offset, packet, parent)
  local index = offset
  local failure = nil

  -- Record Type: field 1
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.record_type.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- ENUM.SRC.ID: field 2
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.enumsrcid.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- SYMBOL.TICKER: field 3
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.symbolticker.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- INSTR_NAME2: field 4
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.instr_name2.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- INSTR_NAME.LOCAL: field 5
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.instr_namelocal.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- INSTR_NAME.LOCAL.LANG: field 6
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.instr_namelocallang.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- INSTR_NAME.SIMPLIFIED.CHINESE: field 7
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.instr_namesimplifiedchinese.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- ENUM.INSTR.TYPE: field 8
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.enuminstrtype.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- INSTR.LOCAL_TYPE: field 9
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.instrlocal_type.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- INSTR.LOCAL_TYPE2: field 10
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.instrlocal_type2.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- INSTR.LOCAL_TYPE3: field 11
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.instrlocal_type3.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- UNDERLYING.INSTR.TYPE: field 12
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.underlyinginstrtype.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- CFI_CODE: field 13
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.cfi_code.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- BLOOMBERG.EXCH.CODE: field 14
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.bloombergexchcode.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- BLOOMBERG.FEED.SRC: field 15
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.bloombergfeedsrc.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- BLOOMBERG.SEC.NUM.DES: field 16
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.bloombergsecnumdes.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- ENUM.BLOOMBERG.SECTOR.DESC: field 17
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.enumbloombergsectordesc.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- ENUM.BLOOMBERG.SECURITY.TYPE: field 18
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.enumbloombergsecuritytype.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- CITY.CODE: field 19
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.citycode.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- COUNTRY.CODE: field 20
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.countrycode.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- ENUM.REGION.NAME: field 21
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.enumregionname.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- REGION.CODE: field 22
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.regioncode.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- INCORPORATION.COUNTRY: field 23
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.incorporationcountry.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- RTS.SUB_MARKET.TYPE: field 24
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.rtssub_markettype.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- BOND.TYPE: field 25
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.bondtype.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- ENUM.MARKET.SECTOR.IDC: field 26
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.enummarketsectoridc.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- FUND.INDEX_MEMBERSHIP: field 27
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.fundindex_membership.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- ENUM.MARKET.SUB_SECTOR.IDC: field 28
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.enummarketsub_sectoridc.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- FUND.LOCAL_IND_SECTOR: field 29
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.fundlocal_ind_sector.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- ISSUER.NAME: field 30
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.issuername.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- ISSUER.SYMBOL: field 31
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.issuersymbol.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- REFERENCE.INSTRUMENT.INDICATOR: field 32
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.referenceinstrumentindicator.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- SHARIA.IND: field 33
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.shariaind.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- STOCK.TYPE: field 34
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.stocktype.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- USER.DEFINED.INSTRUMENT: field 35
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.userdefinedinstrument.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- BLOCK.TRADE.PRECISION: field 36
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.blocktradeprecision.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- DISPLAY.PRECISION: field 37
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.displayprecision.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- RECORD.PRECISION: field 38
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.recordprecision.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- ABRV.CURRENCY: field 39
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.abrvcurrency.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- CALCULATION.CURRENCY: field 40
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.calculationcurrency.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- CURRENCY: field 41
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.currency.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- CURRENCY.STRING: field 42
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.currencystring.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- ENUM.CURRENCY: field 43
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.enumcurrency.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- FUND.RECORD.STATUS: field 44
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.fundrecordstatus.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- nothing follows its last field
  if index ~= nil and index <= #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "Record DC: the line has more fields than its layout's 44"
  end
  return index
end

-- Dissect: Record DC
ice_icedataservices_corereference_csv_v2026_10_12.record_record_dc.dissect = function(buffer, offset, packet, parent)
  local element = parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.record_record_dc, buffer(), "Record DC", "Record DC")
  return ice_icedataservices_corereference_csv_v2026_10_12.record_record_dc.fields(buffer, offset, packet, element)
end

-- Record ASRD
ice_icedataservices_corereference_csv_v2026_10_12.record_record_asrd = {}

-- The record type ASRD selects Record ASRD, which a line of it is shown as
ice_icedataservices_corereference_csv_v2026_10_12.record_record_asrd.name = "Record ASRD"

-- Dissect Fields: Record ASRD
-- Readers: the fields of Record ASRD end at their own delimiters ("|") or are quoted, so each reads from where the last ended
ice_icedataservices_corereference_csv_v2026_10_12.record_record_asrd.fields = function(buffer, offset, packet, parent)
  local index = offset
  local failure = nil

  -- Record Type: field 1
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.record_type.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- ENUM.SRC.ID: field 2
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.enumsrcid.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- SYMBOL.TICKER: field 3
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.symbolticker.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- PRODUCT.ROOT: field 4
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.productroot.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- PRODUCT.ROOT_2: field 5
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.productroot_2.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- PRODUCT.ROOT_3: field 6
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.productroot_3.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- EXCH.PRODUCT.ROOT: field 7
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.exchproductroot.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- EXCH.PRODUCT.ROOT_2: field 8
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.exchproductroot_2.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- EXCH.PRODUCT.ROOT_3: field 9
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.exchproductroot_3.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- CLEARING.CODE.ROOT: field 10
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.clearingcoderoot.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- EXCH.PRODUCT.CODE: field 11
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.exchproductcode.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- SYMBOL.EXCH.TICKER.REFERENCE.SESSION_1: field 12
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.symbolexchtickerreferencesession_1.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- SYMBOL.EXCH.TICKER.REFERENCE.SESSION_2: field 13
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.symbolexchtickerreferencesession_2.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- FIRST.TRADING.DATE: field 14
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.firsttradingdate.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- TS.FIRST.TRADING.DATE: field 15
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.tsfirsttradingdate.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- LAST.TRADING.DATE: field 16
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.lasttradingdate.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- TS.LAST.TRADING.DATE: field 17
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.tslasttradingdate.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- EXPIRATION.DATE: field 18
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.expirationdate.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- SYMBOL.TICKER.REFERENCE.COMPOSITE: field 19
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.symboltickerreferencecomposite.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- SYMBOL.TICKER.REFERENCE.SESSION_1: field 20
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.symboltickerreferencesession_1.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- SYMBOL.TICKER.REFERENCE.SESSION_2: field 21
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.symboltickerreferencesession_2.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- SETTLEMENT.CURRENCY: field 22
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.settlementcurrency.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- ENUM.SRC.UNDERLYING.ID: field 23
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.enumsrcunderlyingid.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- SYMBOL.UNDERLYING.TICKER: field 24
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.symbolunderlyingticker.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- SYMBOL.UNDERLYING.EXCH.TICKER: field 25
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.symbolunderlyingexchticker.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- LOCAL.UNDERLYING.CODE: field 26
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.localunderlyingcode.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- UNDERLYING.SOURCE.INSTRUMENT.CODE: field 27
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.underlyingsourceinstrumentcode.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- TRADABLE.FUTURE: field 28
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.tradablefuture.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- CONTRACT.VERSION: field 29
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.contractversion.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- LOCAL.CONTRACT.VERSION: field 30
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.localcontractversion.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- STRIKE.PRICE: field 31
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.strikeprice.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- STRIKE.DISPLAY.PRECISION: field 32
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.strikedisplayprecision.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- STRIKE.DIVISOR: field 33
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.strikedivisor.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- STRIKE.FRACTIONAL.IND: field 34
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.strikefractionalind.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- STRIKE.MIN.TICK: field 35
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.strikemintick.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- OPTION.EXPIRY.TYPE: field 36
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.optionexpirytype.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- PUT.CALL.IND: field 37
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.putcallind.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- CASH.COMPONENT: field 38
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.cashcomponent.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- ENUM.EXPIRATION.CYCLE: field 39
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.enumexpirationcycle.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- EXER.DATE.EARLIEST: field 40
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.exerdateearliest.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- EXER.WARRANT.PRICE: field 41
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.exerwarrantprice.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- FLEX.INDICATOR: field 42
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.flexindicator.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- EXER.STYLE: field 43
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.exerstyle.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- EXERCISE.TYPE: field 44
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.exercisetype.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- STRATEGY.LEG.COUNT: field 45
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.strategylegcount.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- STRATEGY.LEG.PRICES: field 46
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.strategylegprices.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- STRATEGY.LEG.SIDES: field 47
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.strategylegsides.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- STRATEGY.LEG.TYPES: field 48
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.strategylegtypes.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- STRATEGY.LEGS: field 49
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.strategylegs.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- STRATEGY.RATIO: field 50
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.strategyratio.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- ACCRUED.INTEREST.STYLE: field 51
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.accruedintereststyle.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- BENCHMARK.REF.INDEX: field 52
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.benchmarkrefindex.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- BENCHMARK.SECURITY.ID: field 53
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.benchmarksecurityid.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- BOND.SENIORITY: field 54
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.bondseniority.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- CONVERSION.RATIO: field 55
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.conversionratio.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- COUPON.DATE: field 56
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.coupondate.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- COUPON.RATE: field 57
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.couponrate.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- COUPON.VALUE: field 58
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.couponvalue.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- CURVE.IDENTIFIER: field 59
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.curveidentifier.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- ISSUE.DATE: field 60
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.issuedate.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- MATURITY.DATE: field 61
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.maturitydate.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- PURCHASE.RE.DATE: field 62
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.purchaseredate.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- RATE.TYPE: field 63
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.ratetype.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- REDEMPTION.DATE: field 64
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.redemptiondate.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- ISSUER.SIGN: field 65
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.issuersign.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- CURRENCY.LIST: field 66
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.currencylist.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- PARALLEL.TRADING.IND: field 67
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.paralleltradingind.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- SYMBOL.TEMPORARY.FLAG: field 68
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.symboltemporaryflag.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- nothing follows its last field
  if index ~= nil and index <= #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "Record ASRD: the line has more fields than its layout's 68"
  end
  return index
end

-- Dissect: Record ASRD
ice_icedataservices_corereference_csv_v2026_10_12.record_record_asrd.dissect = function(buffer, offset, packet, parent)
  local element = parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.record_record_asrd, buffer(), "Record ASRD", "Record ASRD")
  return ice_icedataservices_corereference_csv_v2026_10_12.record_record_asrd.fields(buffer, offset, packet, element)
end

-- Record MKTP
ice_icedataservices_corereference_csv_v2026_10_12.record_record_mktp = {}

-- The record type MKTP selects Record MKTP, which a line of it is shown as
ice_icedataservices_corereference_csv_v2026_10_12.record_record_mktp.name = "Record MKTP"

-- Dissect Fields: Record MKTP
-- Readers: the fields of Record MKTP end at their own delimiters ("|") or are quoted, so each reads from where the last ended
ice_icedataservices_corereference_csv_v2026_10_12.record_record_mktp.fields = function(buffer, offset, packet, parent)
  local index = offset
  local failure = nil

  -- Record Type: field 1
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.record_type.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- ENUM.SRC.ID: field 2
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.enumsrcid.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- SYMBOL.TICKER: field 3
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.symbolticker.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- MIC.CODE: field 4
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.miccode.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- OPERATING.MIC: field 5
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.operatingmic.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- MIC.CODE_REF.MKT: field 6
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.miccode_refmkt.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- ALT.MIC: field 7
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.altmic.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- MKT.SEGMENT: field 8
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.mktsegment.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- MKT.SEGMENT.STRING: field 9
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.mktsegmentstring.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- MKT.SEGMENT.SECTOR: field 10
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.mktsegmentsector.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- MKT.SECTOR: field 11
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.mktsector.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- MARKET.ID: field 12
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.marketid.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- MARKET.ID.CODE: field 13
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.marketidcode.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- DATA.SOURCE: field 14
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.datasource.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- ENUM.SRC.PRIMARY.ID: field 15
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.enumsrcprimaryid.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- ENUM.MKT.SUB.ID: field 16
  index, failure = ice_icedataservices_corereference_csv_v2026_10_12.enummktsubid.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- nothing follows its last field
  if index ~= nil and index <= #ice_icedataservices_corereference_csv_v2026_10_12.lines.current then
    return nil, "Record MKTP: the line has more fields than its layout's 16"
  end
  return index
end

-- Dissect: Record MKTP
ice_icedataservices_corereference_csv_v2026_10_12.record_record_mktp.dissect = function(buffer, offset, packet, parent)
  local element = parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.record_record_mktp, buffer(), "Record MKTP", "Record MKTP")
  return ice_icedataservices_corereference_csv_v2026_10_12.record_record_mktp.fields(buffer, offset, packet, element)
end

-- The record each record type selects: a line's first field, Record Type
ice_icedataservices_corereference_csv_v2026_10_12.records = {
  ["DC"] = ice_icedataservices_corereference_csv_v2026_10_12.record_record_dc,
  ["ASRD"] = ice_icedataservices_corereference_csv_v2026_10_12.record_record_asrd,
  ["MKTP"] = ice_icedataservices_corereference_csv_v2026_10_12.record_record_mktp,
}


-----------------------------------------------------------------------
-- Protocol Lines
-----------------------------------------------------------------------

-- The text between a line's fields, its Packet rule's Delimiter: "|"
ice_icedataservices_corereference_csv_v2026_10_12.delimiter = "|"

-- The character ending a line, its Packet rule's Terminator: 10
ice_icedataservices_corereference_csv_v2026_10_12.terminator = "\010"

-- A layout header line, its header record named: the record type it lays out, then each field its
-- lines hold, the line split at its delimiter after its prefix
ice_icedataservices_corereference_csv_v2026_10_12.layout = function(buffer, packet, parent, header)
  packet.cols.info = header.name
  local item = parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.layout, buffer(), header.name, header.name)
  local starts, lengths = ice_icedataservices_corereference_csv_v2026_10_12.lines.split(#header.prefix, header.delimiter)
  item:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.layout_letter, buffer(starts[1], lengths[1]))
  for index = 2, #starts do
    local range = buffer(starts[index], lengths[index])
    item:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.layout_column, range, range:string(ENC_ASCII), "Field " .. index .. ": " .. range:string(ENC_ASCII))
  end
end
-- The layouts a file states in its header, in model order: each header line, the header record it is,
-- the prefix and delimiter it is split at, and how it is shown
ice_icedataservices_corereference_csv_v2026_10_12.variants = {
  {
    name = "CoreReference.v2026.10.12",
    headers = {
      { text = "DC|ENUM.SRC.ID|SYMBOL.TICKER|INSTR_NAME2|INSTR_NAME.LOCAL|INSTR_NAME.LOCAL.LANG|INSTR_NAME.SIMPLIFIED.CHINESE|ENUM.INSTR.TYPE|INSTR.LOCAL_TYPE|INSTR.LOCAL_TYPE2|INSTR.LOCAL_TYPE3|UNDERLYING.INSTR.TYPE|CFI_CODE|BLOOMBERG.EXCH.CODE|BLOOMBERG.FEED.SRC|BLOOMBERG.SEC.NUM.DES|ENUM.BLOOMBERG.SECTOR.DESC|ENUM.BLOOMBERG.SECURITY.TYPE|CITY.CODE|COUNTRY.CODE|ENUM.REGION.NAME|REGION.CODE|INCORPORATION.COUNTRY|RTS.SUB_MARKET.TYPE|BOND.TYPE|ENUM.MARKET.SECTOR.IDC|FUND.INDEX_MEMBERSHIP|ENUM.MARKET.SUB_SECTOR.IDC|FUND.LOCAL_IND_SECTOR|ISSUER.NAME|ISSUER.SYMBOL|REFERENCE.INSTRUMENT.INDICATOR|SHARIA.IND|STOCK.TYPE|USER.DEFINED.INSTRUMENT|BLOCK.TRADE.PRECISION|DISPLAY.PRECISION|RECORD.PRECISION|ABRV.CURRENCY|CALCULATION.CURRENCY|CURRENCY|CURRENCY.STRING|ENUM.CURRENCY|FUND.RECORD.STATUS", name = "Layout DC", prefix = "", delimiter = "|", show = ice_icedataservices_corereference_csv_v2026_10_12.layout },
      { text = "ASRD|ENUM.SRC.ID|SYMBOL.TICKER|PRODUCT.ROOT|PRODUCT.ROOT_2|PRODUCT.ROOT_3|EXCH.PRODUCT.ROOT|EXCH.PRODUCT.ROOT_2|EXCH.PRODUCT.ROOT_3|CLEARING.CODE.ROOT|EXCH.PRODUCT.CODE|SYMBOL.EXCH.TICKER.REFERENCE.SESSION_1|SYMBOL.EXCH.TICKER.REFERENCE.SESSION_2|FIRST.TRADING.DATE|TS.FIRST.TRADING.DATE|LAST.TRADING.DATE|TS.LAST.TRADING.DATE|EXPIRATION.DATE|SYMBOL.TICKER.REFERENCE.COMPOSITE|SYMBOL.TICKER.REFERENCE.SESSION_1|SYMBOL.TICKER.REFERENCE.SESSION_2|SETTLEMENT.CURRENCY|ENUM.SRC.UNDERLYING.ID|SYMBOL.UNDERLYING.TICKER|SYMBOL.UNDERLYING.EXCH.TICKER|LOCAL.UNDERLYING.CODE|UNDERLYING.SOURCE.INSTRUMENT.CODE|TRADABLE.FUTURE|CONTRACT.VERSION|LOCAL.CONTRACT.VERSION|STRIKE.PRICE|STRIKE.DISPLAY.PRECISION|STRIKE.DIVISOR|STRIKE.FRACTIONAL.IND|STRIKE.MIN.TICK|OPTION.EXPIRY.TYPE|PUT.CALL.IND|CASH.COMPONENT|ENUM.EXPIRATION.CYCLE|EXER.DATE.EARLIEST|EXER.WARRANT.PRICE|FLEX.INDICATOR|EXER.STYLE|EXERCISE.TYPE|STRATEGY.LEG.COUNT|STRATEGY.LEG.PRICES|STRATEGY.LEG.SIDES|STRATEGY.LEG.TYPES|STRATEGY.LEGS|STRATEGY.RATIO|ACCRUED.INTEREST.STYLE|BENCHMARK.REF.INDEX|BENCHMARK.SECURITY.ID|BOND.SENIORITY|CONVERSION.RATIO|COUPON.DATE|COUPON.RATE|COUPON.VALUE|CURVE.IDENTIFIER|ISSUE.DATE|MATURITY.DATE|PURCHASE.RE.DATE|RATE.TYPE|REDEMPTION.DATE|ISSUER.SIGN|CURRENCY.LIST|PARALLEL.TRADING.IND|SYMBOL.TEMPORARY.FLAG", name = "Layout ASRD", prefix = "", delimiter = "|", show = ice_icedataservices_corereference_csv_v2026_10_12.layout },
      { text = "MKTP|ENUM.SRC.ID|SYMBOL.TICKER|MIC.CODE|OPERATING.MIC|MIC.CODE_REF.MKT|ALT.MIC|MKT.SEGMENT|MKT.SEGMENT.STRING|MKT.SEGMENT.SECTOR|MKT.SECTOR|MARKET.ID|MARKET.ID.CODE|DATA.SOURCE|ENUM.SRC.PRIMARY.ID|ENUM.MKT.SUB.ID", name = "Layout MKTP", prefix = "", delimiter = "|", show = ice_icedataservices_corereference_csv_v2026_10_12.layout },
    },
  },
}

-- The layout the file's lines are read by: the one its file handler found, the first where none did
ice_icedataservices_corereference_csv_v2026_10_12.variant = function()
  if ice_icedataservices_corereference_csv_v2026_10_12.file == nil or ice_icedataservices_corereference_csv_v2026_10_12.file.variant == nil then
    return 1
  end
  return ice_icedataservices_corereference_csv_v2026_10_12.file.variant
end

-- A line the layout does not read, and why: its fields, as they are
ice_icedataservices_corereference_csv_v2026_10_12.outside = function(buffer, packet, parent, reason)
  packet.cols.info = "Line Outside Layout"
  local item = parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12.fields.line_outside_layout, buffer(), reason, "Line Outside Layout: " .. reason)
  item:add_proto_expert_info(omi_ice_icedataservices_corereference_csv_v2026_10_12.experts.line_outside_layout, reason)
  local starts, lengths = ice_icedataservices_corereference_csv_v2026_10_12.lines.split(0, ice_icedataservices_corereference_csv_v2026_10_12.delimiter)
  for index = 1, #starts do
    local range = buffer(starts[index], lengths[index])
    item:add(range, "Field " .. index .. ": " .. range:string(ENC_ASCII))
  end
end

-- The header line of the layout a line is, nil for a line that is none
ice_icedataservices_corereference_csv_v2026_10_12.headed = function(line, variant)
  for index, header in ipairs(ice_icedataservices_corereference_csv_v2026_10_12.variants[variant].headers) do
    if line == header.text then
      return header
    end
  end
  return nil
end

-- A line's record type: its first field, Record Type, to its delimiter, unquoted; none where its quote is not closed
ice_icedataservices_corereference_csv_v2026_10_12.typed = function()
  local length = ice_icedataservices_corereference_csv_v2026_10_12.lines.quoted(0, ice_icedataservices_corereference_csv_v2026_10_12.record_type.delimiter, ice_icedataservices_corereference_csv_v2026_10_12.record_type.quote)
  if length == nil then
    return ""
  end
  return ice_icedataservices_corereference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_corereference_csv_v2026_10_12.lines.current, 1, length), ice_icedataservices_corereference_csv_v2026_10_12.record_type.quote)
end

-- Dissect a line: a header line, or the record its record type selects, or a line outside the layout
ice_icedataservices_corereference_csv_v2026_10_12.line = function(buffer, packet, parent)
  local line = buffer:raw()
  ice_icedataservices_corereference_csv_v2026_10_12.lines.current = line
  local header = ice_icedataservices_corereference_csv_v2026_10_12.headed(line, ice_icedataservices_corereference_csv_v2026_10_12.variant())
  if header ~= nil then
    return header.show(buffer, packet, parent, header)
  end

  local recordtype = ice_icedataservices_corereference_csv_v2026_10_12.typed()
  local record = ice_icedataservices_corereference_csv_v2026_10_12.records[recordtype]
  if record == nil then
    return ice_icedataservices_corereference_csv_v2026_10_12.outside(buffer, packet, parent, "Record Type \"" .. recordtype .. "\" selects no record")
  end

  -- read first with no tree, so a line its record does not read is shown whole
  local index, failure = record.fields(buffer, 0, packet, nil)
  if failure ~= nil then
    return ice_icedataservices_corereference_csv_v2026_10_12.outside(buffer, packet, parent, failure)
  end

  packet.cols.info = record.name
  record.dissect(buffer, 0, packet, parent)
end
-- Dissect Ice IceDataServices CoreReference Csv 2026.10.12
function omi_ice_icedataservices_corereference_csv_v2026_10_12.dissector(buffer, packet, parent)
  packet.cols.protocol = omi_ice_icedataservices_corereference_csv_v2026_10_12.name

  local protocol = parent:add(omi_ice_icedataservices_corereference_csv_v2026_10_12, buffer(), omi_ice_icedataservices_corereference_csv_v2026_10_12.description, "(" .. buffer:len() .. " Bytes)")
  return ice_icedataservices_corereference_csv_v2026_10_12.line(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- File Lines
-----------------------------------------------------------------------

-- A file's line, the one at an offset or with none the next, to the terminator: its offset, its text,
-- and its frame's time. The file is read a block at a time, the block kept in the capture's private
-- table; a line read again reads a block of its own
ice_icedataservices_corereference_csv_v2026_10_12.read = function(file, capture, offset)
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
    local ends = string.find(block.data, ice_icedataservices_corereference_csv_v2026_10_12.terminator, block.at, true)
    if ends ~= nil then
      start = block.offset + block.at - 1
      line = string.sub(block.data, block.at, ends - 1)
      block.at = ends + #ice_icedataservices_corereference_csv_v2026_10_12.terminator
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
ice_icedataservices_corereference_csv_v2026_10_12.file = {}

-- Exported pdu tags each frame starts with: the dissector it is for, then the end of the tags
ice_icedataservices_corereference_csv_v2026_10_12.file.prefix = "\000\012\000\056omi.ice.icedataservices.corereference.csv.v2026.10.12\000\000\000\000\000\000\000"

-- The text a file of each layout starts with
ice_icedataservices_corereference_csv_v2026_10_12.file.signatures = {
  "DC|ENUM.SRC.ID|SYMBOL.TICKER|INSTR_NAME2|INSTR_NAME.LOCAL|INSTR_NAME.LOCAL.LANG|INSTR_NAME.SIMPLIFIED.CHINESE|ENUM.INSTR.TYPE|INSTR.LOCAL_TYPE|INSTR.LOCAL_TYPE2|INSTR.LOCAL_TYPE3|UNDERLYING.INSTR.TYPE|CFI_CODE|BLOOMBERG.EXCH.CODE|BLOOMBERG.FEED.SRC|BLOOMBERG.SEC.NUM.DES|ENUM.BLOOMBERG.SECTOR.DESC|ENUM.BLOOMBERG.SECURITY.TYPE|CITY.CODE|COUNTRY.CODE|ENUM.REGION.NAME|REGION.CODE|INCORPORATION.COUNTRY|RTS.SUB_MARKET.TYPE|BOND.TYPE|ENUM.MARKET.SECTOR.IDC|FUND.INDEX_MEMBERSHIP|ENUM.MARKET.SUB_SECTOR.IDC|FUND.LOCAL_IND_SECTOR|ISSUER.NAME|ISSUER.SYMBOL|REFERENCE.INSTRUMENT.INDICATOR|SHARIA.IND|STOCK.TYPE|USER.DEFINED.INSTRUMENT|BLOCK.TRADE.PRECISION|DISPLAY.PRECISION|RECORD.PRECISION|ABRV.CURRENCY|CALCULATION.CURRENCY|CURRENCY|CURRENCY.STRING|ENUM.CURRENCY|FUND.RECORD.STATUS\010ASRD|ENUM.SRC.ID|SYMBOL.TICKER|PRODUCT.ROOT|PRODUCT.ROOT_2|PRODUCT.ROOT_3|EXCH.PRODUCT.ROOT|EXCH.PRODUCT.ROOT_2|EXCH.PRODUCT.ROOT_3|CLEARING.CODE.ROOT|EXCH.PRODUCT.CODE|SYMBOL.EXCH.TICKER.REFERENCE.SESSION_1|SYMBOL.EXCH.TICKER.REFERENCE.SESSION_2|FIRST.TRADING.DATE|TS.FIRST.TRADING.DATE|LAST.TRADING.DATE|TS.LAST.TRADING.DATE|EXPIRATION.DATE|SYMBOL.TICKER.REFERENCE.COMPOSITE|SYMBOL.TICKER.REFERENCE.SESSION_1|SYMBOL.TICKER.REFERENCE.SESSION_2|SETTLEMENT.CURRENCY|ENUM.SRC.UNDERLYING.ID|SYMBOL.UNDERLYING.TICKER|SYMBOL.UNDERLYING.EXCH.TICKER|LOCAL.UNDERLYING.CODE|UNDERLYING.SOURCE.INSTRUMENT.CODE|TRADABLE.FUTURE|CONTRACT.VERSION|LOCAL.CONTRACT.VERSION|STRIKE.PRICE|STRIKE.DISPLAY.PRECISION|STRIKE.DIVISOR|STRIKE.FRACTIONAL.IND|STRIKE.MIN.TICK|OPTION.EXPIRY.TYPE|PUT.CALL.IND|CASH.COMPONENT|ENUM.EXPIRATION.CYCLE|EXER.DATE.EARLIEST|EXER.WARRANT.PRICE|FLEX.INDICATOR|EXER.STYLE|EXERCISE.TYPE|STRATEGY.LEG.COUNT|STRATEGY.LEG.PRICES|STRATEGY.LEG.SIDES|STRATEGY.LEG.TYPES|STRATEGY.LEGS|STRATEGY.RATIO|ACCRUED.INTEREST.STYLE|BENCHMARK.REF.INDEX|BENCHMARK.SECURITY.ID|BOND.SENIORITY|CONVERSION.RATIO|COUPON.DATE|COUPON.RATE|COUPON.VALUE|CURVE.IDENTIFIER|ISSUE.DATE|MATURITY.DATE|PURCHASE.RE.DATE|RATE.TYPE|REDEMPTION.DATE|ISSUER.SIGN|CURRENCY.LIST|PARALLEL.TRADING.IND|SYMBOL.TEMPORARY.FLAG\010MKTP|ENUM.SRC.ID|SYMBOL.TICKER|MIC.CODE|OPERATING.MIC|MIC.CODE_REF.MKT|ALT.MIC|MKT.SEGMENT|MKT.SEGMENT.STRING|MKT.SEGMENT.SECTOR|MKT.SECTOR|MARKET.ID|MARKET.ID.CODE|DATA.SOURCE|ENUM.SRC.PRIMARY.ID|ENUM.MKT.SUB.ID\010",
}

-- The layout a file's first bytes are the signature of, or nil for a file of no layout
ice_icedataservices_corereference_csv_v2026_10_12.file.layout = function(file)
  local first = file:read(2278)
  if first == nil then
    return nil
  end
  for index, signature in ipairs(ice_icedataservices_corereference_csv_v2026_10_12.file.signatures) do
    if first:sub(1, #signature) == signature then
      return index
    end
  end
  return nil
end

-- A record read into a frame, the one at an offset or with none the next: its offset, nil at the end of the file
ice_icedataservices_corereference_csv_v2026_10_12.file.frame = function(file, capture, frame, offset)
  local at, data, seconds, nanoseconds = ice_icedataservices_corereference_csv_v2026_10_12.read(file, capture, offset)
  if at == nil then
    return nil
  end
  data = ice_icedataservices_corereference_csv_v2026_10_12.file.prefix .. data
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

-- Ice IceDataServices CoreReference Csv 2026.10.12 (Omi) file handler: a magic number reader, its signatures the magic
ice_icedataservices_corereference_csv_v2026_10_12.file.handler = FileHandler.new("Ice IceDataServices CoreReference Csv 2026.10.12 (Omi)", "omi_ice_icedataservices_corereference_csv_v2026_10_12", "Ice IceDataServices CoreReference Csv 2026.10.12 (Omi) file", "rm")

-- A file of a layout is this protocol's; read from its start, so its first line is the first frame
ice_icedataservices_corereference_csv_v2026_10_12.file.handler.read_open = function(file, capture)
  local layout = ice_icedataservices_corereference_csv_v2026_10_12.file.layout(file)
  if layout == nil then
    return false
  end
  ice_icedataservices_corereference_csv_v2026_10_12.file.variant = layout
  file:seek("set", 0)
  capture.private_table = {}
  capture.encap = wtap_encaps.WIRESHARK_UPPER_PDU
  capture.time_precision = wtap_tsprecs.NSEC
  return true
end

-- The next record, returning its offset in the file
ice_icedataservices_corereference_csv_v2026_10_12.file.handler.read = function(file, capture, frame)
  local offset = ice_icedataservices_corereference_csv_v2026_10_12.file.frame(file, capture, frame, nil)
  if offset == nil then
    return false
  end
  return offset
end

-- The record at an offset read before
ice_icedataservices_corereference_csv_v2026_10_12.file.handler.seek_read = function(file, capture, frame, offset)
  return ice_icedataservices_corereference_csv_v2026_10_12.file.frame(file, capture, frame, offset) ~= nil
end

-- Nothing is held open beyond the file Wireshark closes
ice_icedataservices_corereference_csv_v2026_10_12.file.handler.read_close = function(file, capture)
  return true
end

ice_icedataservices_corereference_csv_v2026_10_12.file.handler.seq_read_close = function(file, capture)
  return true
end

-- Register Ice IceDataServices CoreReference Csv 2026.10.12 (Omi) files
register_filehandler(ice_icedataservices_corereference_csv_v2026_10_12.file.handler)
