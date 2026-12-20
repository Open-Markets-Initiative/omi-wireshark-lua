-----------------------------------------------------------------------
-- NseIndia NseFo Contract Csv v9.51 Lua Wireshark Dissector
--
-- Protocol:
--   Organization: National Stock Exchange of India Ltd
--   Version: 9.51
--   Publication: Wednesday, November 4, 2026
--   Model: NseIndia.NseFo.Contract.Csv.v9.51
--   Specification: TP_FO_Trimmed_NNF_PROTOCOL_9.51_20261104171914.pdf
--   Specification: NSE_MasterData_Technical_Specifications.pdf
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

-- NseIndia NseFo Contract Csv 9.51 Protocol
local omi_nseindia_nsefo_contract_csv_v9_51 = Proto("Omi.NseIndia.NseFo.Contract.Csv.v9.51", "NseIndia NseFo Contract Csv 9.51")

-- Protocol table
local nseindia_nsefo_contract_csv_v9_51 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- NseIndia NseFo Contract Csv 9.51 Fields
omi_nseindia_nsefo_contract_csv_v9_51.fields.record_contract_file_header = ProtoField.new("Contract File Header", "nseindia.nsefo.contract.csv.v9.51.record.contractfileheader", ftypes.STRING, nil, nil, nil, "The file's first line, which holds values of its own")
omi_nseindia_nsefo_contract_csv_v9_51.fields.record_contract = ProtoField.new("Contract", "nseindia.nsefo.contract.csv.v9.51.record.contract", ftypes.STRING, nil, nil)
omi_nseindia_nsefo_contract_csv_v9_51.fields.market_string = ProtoField.new("Market String", "nseindia.nsefo.contract.csv.v9.51.marketstring", ftypes.STRING, nil, nil, nil, "The text the file opens with")
omi_nseindia_nsefo_contract_csv_v9_51.fields.version_number = ProtoField.new("Version Number", "nseindia.nsefo.contract.csv.v9.51.versionnumber", ftypes.STRING, nil, nil, nil, "The trading system's version the file is of")
omi_nseindia_nsefo_contract_csv_v9_51.fields.token = ProtoField.new("Token", "nseindia.nsefo.contract.csv.v9.51.token", ftypes.UINT64, nil, nil, nil, "The number the contract is known by")
omi_nseindia_nsefo_contract_csv_v9_51.fields.asset_token = ProtoField.new("Asset Token", "nseindia.nsefo.contract.csv.v9.51.assettoken", ftypes.UINT64, nil, nil, nil, "The underlying's token")
omi_nseindia_nsefo_contract_csv_v9_51.fields.instrument_name = ProtoField.new("Instrument Name", "nseindia.nsefo.contract.csv.v9.51.instrumentname", ftypes.STRING, nil, nil, nil, "What kind of contract it is")
omi_nseindia_nsefo_contract_csv_v9_51.fields.symbol = ProtoField.new("Symbol", "nseindia.nsefo.contract.csv.v9.51.symbol", ftypes.STRING, nil, nil, nil, "The contract's underlying")
omi_nseindia_nsefo_contract_csv_v9_51.fields.series = ProtoField.new("Series", "nseindia.nsefo.contract.csv.v9.51.series", ftypes.STRING, nil, nil, nil, "The contract's series")
omi_nseindia_nsefo_contract_csv_v9_51.fields.reserved_1 = ProtoField.new("Reserved 1", "nseindia.nsefo.contract.csv.v9.51.reserved1", ftypes.STRING, nil, nil, nil, "Reserved")
omi_nseindia_nsefo_contract_csv_v9_51.fields.expiry_date = ProtoField.new("Expiry Date", "nseindia.nsefo.contract.csv.v9.51.expirydate", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "When the contract expires")
omi_nseindia_nsefo_contract_csv_v9_51.fields.strike_price = ProtoField.new("Strike Price", "nseindia.nsefo.contract.csv.v9.51.strikeprice", ftypes.INT64, nil, nil, nil, "The option's strike price, in paise; -1 where the contract is no option")
omi_nseindia_nsefo_contract_csv_v9_51.fields.option_type = ProtoField.new("Option Type", "nseindia.nsefo.contract.csv.v9.51.optiontype", ftypes.STRING, nil, nil, nil, "Call, put or neither")
omi_nseindia_nsefo_contract_csv_v9_51.fields.category = ProtoField.new("Category", "nseindia.nsefo.contract.csv.v9.51.category", ftypes.STRING, nil, nil, nil, "The market hours the contract trades in")
omi_nseindia_nsefo_contract_csv_v9_51.fields.ca_level = ProtoField.new("CA Level", "nseindia.nsefo.contract.csv.v9.51.calevel", ftypes.UINT64, nil, nil, nil, "The contract's corporate action level")
omi_nseindia_nsefo_contract_csv_v9_51.fields.reserved_identifier = ProtoField.new("Reserved Identifier", "nseindia.nsefo.contract.csv.v9.51.reservedidentifier", ftypes.STRING, nil, nil, nil, "Whether the contract is reserved")
omi_nseindia_nsefo_contract_csv_v9_51.fields.permitted_to_trade = ProtoField.new("Permitted To Trade", "nseindia.nsefo.contract.csv.v9.51.permittedtotrade", ftypes.UINT64, nil, nil, nil, "Whether the contract may trade")
omi_nseindia_nsefo_contract_csv_v9_51.fields.issue_rate = ProtoField.new("Issue Rate", "nseindia.nsefo.contract.csv.v9.51.issuerate", ftypes.UINT64, nil, nil, nil, "Price of the issue")
omi_nseindia_nsefo_contract_csv_v9_51.fields.market_1_status = ProtoField.new("Market 1 Status", "nseindia.nsefo.contract.csv.v9.51.market1status", ftypes.UINT64, nil, nil, nil, "The contract's status in market 1 of the four")
omi_nseindia_nsefo_contract_csv_v9_51.fields.market_1_eligibility = ProtoField.new("Market 1 Eligibility", "nseindia.nsefo.contract.csv.v9.51.market1eligibility", ftypes.STRING, nil, nil, nil, "Whether the contract may trade in market 1 of the four")
omi_nseindia_nsefo_contract_csv_v9_51.fields.market_1_reserved = ProtoField.new("Market 1 Reserved", "nseindia.nsefo.contract.csv.v9.51.market1reserved", ftypes.STRING, nil, nil, nil, "Reserved")
omi_nseindia_nsefo_contract_csv_v9_51.fields.market_2_status = ProtoField.new("Market 2 Status", "nseindia.nsefo.contract.csv.v9.51.market2status", ftypes.UINT64, nil, nil, nil, "The contract's status in market 2 of the four")
omi_nseindia_nsefo_contract_csv_v9_51.fields.market_2_eligibility = ProtoField.new("Market 2 Eligibility", "nseindia.nsefo.contract.csv.v9.51.market2eligibility", ftypes.STRING, nil, nil, nil, "Whether the contract may trade in market 2 of the four")
omi_nseindia_nsefo_contract_csv_v9_51.fields.market_2_reserved = ProtoField.new("Market 2 Reserved", "nseindia.nsefo.contract.csv.v9.51.market2reserved", ftypes.STRING, nil, nil, nil, "Reserved")
omi_nseindia_nsefo_contract_csv_v9_51.fields.market_3_status = ProtoField.new("Market 3 Status", "nseindia.nsefo.contract.csv.v9.51.market3status", ftypes.UINT64, nil, nil, nil, "The contract's status in market 3 of the four")
omi_nseindia_nsefo_contract_csv_v9_51.fields.market_3_eligibility = ProtoField.new("Market 3 Eligibility", "nseindia.nsefo.contract.csv.v9.51.market3eligibility", ftypes.STRING, nil, nil, nil, "Whether the contract may trade in market 3 of the four")
omi_nseindia_nsefo_contract_csv_v9_51.fields.market_3_reserved = ProtoField.new("Market 3 Reserved", "nseindia.nsefo.contract.csv.v9.51.market3reserved", ftypes.STRING, nil, nil, nil, "Reserved")
omi_nseindia_nsefo_contract_csv_v9_51.fields.market_4_status = ProtoField.new("Market 4 Status", "nseindia.nsefo.contract.csv.v9.51.market4status", ftypes.UINT64, nil, nil, nil, "The contract's status in market 4 of the four")
omi_nseindia_nsefo_contract_csv_v9_51.fields.market_4_eligibility = ProtoField.new("Market 4 Eligibility", "nseindia.nsefo.contract.csv.v9.51.market4eligibility", ftypes.STRING, nil, nil, nil, "Whether the contract may trade in market 4 of the four")
omi_nseindia_nsefo_contract_csv_v9_51.fields.market_4_reserved = ProtoField.new("Market 4 Reserved", "nseindia.nsefo.contract.csv.v9.51.market4reserved", ftypes.STRING, nil, nil, nil, "Reserved")
omi_nseindia_nsefo_contract_csv_v9_51.fields.issue_start_date = ProtoField.new("Issue Start Date", "nseindia.nsefo.contract.csv.v9.51.issuestartdate", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date of issue")
omi_nseindia_nsefo_contract_csv_v9_51.fields.interest_payment_date = ProtoField.new("Interest Payment Date", "nseindia.nsefo.contract.csv.v9.51.interestpaymentdate", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Interest payment date")
omi_nseindia_nsefo_contract_csv_v9_51.fields.issue_maturity_date = ProtoField.new("Issue Maturity Date", "nseindia.nsefo.contract.csv.v9.51.issuematuritydate", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Maturity date")
omi_nseindia_nsefo_contract_csv_v9_51.fields.margin_percentage = ProtoField.new("Margin Percentage", "nseindia.nsefo.contract.csv.v9.51.marginpercentage", ftypes.UINT64, nil, nil, nil, "Initial margin percent collected on the contract")
omi_nseindia_nsefo_contract_csv_v9_51.fields.minimum_lot_quantity = ProtoField.new("Minimum Lot Quantity", "nseindia.nsefo.contract.csv.v9.51.minimumlotquantity", ftypes.UINT64, nil, nil, nil, "The least an order may be for")
omi_nseindia_nsefo_contract_csv_v9_51.fields.board_lot_quantity = ProtoField.new("Board Lot Quantity", "nseindia.nsefo.contract.csv.v9.51.boardlotquantity", ftypes.UINT64, nil, nil, nil, "The regular lot")
omi_nseindia_nsefo_contract_csv_v9_51.fields.tick_size = ProtoField.new("Tick Size", "nseindia.nsefo.contract.csv.v9.51.ticksize", ftypes.INT64, nil, nil, nil, "The least price step, in paise")
omi_nseindia_nsefo_contract_csv_v9_51.fields.issued_capital = ProtoField.new("Issued Capital", "nseindia.nsefo.contract.csv.v9.51.issuedcapital", ftypes.DOUBLE, nil, nil, nil, "Issue size")
omi_nseindia_nsefo_contract_csv_v9_51.fields.freeze_quantity = ProtoField.new("Freeze Quantity", "nseindia.nsefo.contract.csv.v9.51.freezequantity", ftypes.DOUBLE, nil, nil, nil, "The quantity above which an order is frozen")
omi_nseindia_nsefo_contract_csv_v9_51.fields.warning_quantity = ProtoField.new("Warning Quantity", "nseindia.nsefo.contract.csv.v9.51.warningquantity", ftypes.UINT64, nil, nil, nil, "Warning quantity")
omi_nseindia_nsefo_contract_csv_v9_51.fields.listing_date = ProtoField.new("Listing Date", "nseindia.nsefo.contract.csv.v9.51.listingdate", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date of listing")
omi_nseindia_nsefo_contract_csv_v9_51.fields.expulsion_date = ProtoField.new("Expulsion Date", "nseindia.nsefo.contract.csv.v9.51.expulsiondate", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date of expulsion")
omi_nseindia_nsefo_contract_csv_v9_51.fields.readmission_date = ProtoField.new("Readmission Date", "nseindia.nsefo.contract.csv.v9.51.readmissiondate", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date of readmission")
omi_nseindia_nsefo_contract_csv_v9_51.fields.record_date = ProtoField.new("Record Date", "nseindia.nsefo.contract.csv.v9.51.recorddate", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Record date")
omi_nseindia_nsefo_contract_csv_v9_51.fields.no_delivery_start_date = ProtoField.new("No Delivery Start Date", "nseindia.nsefo.contract.csv.v9.51.nodeliverystartdate", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date from when delivery is stopped for book closure")
omi_nseindia_nsefo_contract_csv_v9_51.fields.no_delivery_end_date = ProtoField.new("No Delivery End Date", "nseindia.nsefo.contract.csv.v9.51.nodeliveryenddate", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date delivery is stopped until")
omi_nseindia_nsefo_contract_csv_v9_51.fields.low_price_range = ProtoField.new("Low Price Range", "nseindia.nsefo.contract.csv.v9.51.lowpricerange", ftypes.INT64, nil, nil, nil, "The least price an order may have without a price freeze, in paise")
omi_nseindia_nsefo_contract_csv_v9_51.fields.high_price_range = ProtoField.new("High Price Range", "nseindia.nsefo.contract.csv.v9.51.highpricerange", ftypes.INT64, nil, nil, nil, "The highest price an order may have without a price freeze, in paise")
omi_nseindia_nsefo_contract_csv_v9_51.fields.ex_date = ProtoField.new("Ex Date", "nseindia.nsefo.contract.csv.v9.51.exdate", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Last date of trading before any corporate action")
omi_nseindia_nsefo_contract_csv_v9_51.fields.book_closure_start_date = ProtoField.new("Book Closure Start Date", "nseindia.nsefo.contract.csv.v9.51.bookclosurestartdate", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date the record books start closing")
omi_nseindia_nsefo_contract_csv_v9_51.fields.book_closure_end_date = ProtoField.new("Book Closure End Date", "nseindia.nsefo.contract.csv.v9.51.bookclosureenddate", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date the record books end closing")
omi_nseindia_nsefo_contract_csv_v9_51.fields.local_ldb_update_date_time = ProtoField.new("Local LDB Update Date Time", "nseindia.nsefo.contract.csv.v9.51.localldbupdatedatetime", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "When the local database was updated")
omi_nseindia_nsefo_contract_csv_v9_51.fields.exercise_start_date = ProtoField.new("Exercise Start Date", "nseindia.nsefo.contract.csv.v9.51.exercisestartdate", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Starting date for exercise")
omi_nseindia_nsefo_contract_csv_v9_51.fields.exercise_end_date = ProtoField.new("Exercise End Date", "nseindia.nsefo.contract.csv.v9.51.exerciseenddate", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Last date for exercise")
omi_nseindia_nsefo_contract_csv_v9_51.fields.ticker_selection = ProtoField.new("Ticker Selection", "nseindia.nsefo.contract.csv.v9.51.tickerselection", ftypes.UINT64, nil, nil, nil, "Ticker selection")
omi_nseindia_nsefo_contract_csv_v9_51.fields.old_token_number = ProtoField.new("Old Token Number", "nseindia.nsefo.contract.csv.v9.51.oldtokennumber", ftypes.UINT64, nil, nil, nil, "Not used")
omi_nseindia_nsefo_contract_csv_v9_51.fields.credit_rating = ProtoField.new("Credit Rating", "nseindia.nsefo.contract.csv.v9.51.creditrating", ftypes.STRING, nil, nil, nil, "Credit rating")
omi_nseindia_nsefo_contract_csv_v9_51.fields.name = ProtoField.new("Name", "nseindia.nsefo.contract.csv.v9.51.name", ftypes.STRING, nil, nil, nil, "The contract's name")
omi_nseindia_nsefo_contract_csv_v9_51.fields.egm_agm = ProtoField.new("EGM AGM", "nseindia.nsefo.contract.csv.v9.51.egmagm", ftypes.STRING, nil, nil, nil, "General meetings")
omi_nseindia_nsefo_contract_csv_v9_51.fields.interest_dividend = ProtoField.new("Interest Dividend", "nseindia.nsefo.contract.csv.v9.51.interestdividend", ftypes.STRING, nil, nil, nil, "Interest and dividend")
omi_nseindia_nsefo_contract_csv_v9_51.fields.rights_bonus = ProtoField.new("Rights Bonus", "nseindia.nsefo.contract.csv.v9.51.rightsbonus", ftypes.STRING, nil, nil, nil, "Rights and bonus")
omi_nseindia_nsefo_contract_csv_v9_51.fields.mf_aon = ProtoField.new("MF AON", "nseindia.nsefo.contract.csv.v9.51.mfaon", ftypes.STRING, nil, nil, nil, "Whether MF and AON orders are allowed")
omi_nseindia_nsefo_contract_csv_v9_51.fields.remarks = ProtoField.new("Remarks", "nseindia.nsefo.contract.csv.v9.51.remarks", ftypes.STRING, nil, nil, nil, "Remarks")
omi_nseindia_nsefo_contract_csv_v9_51.fields.ex_style = ProtoField.new("Ex Style", "nseindia.nsefo.contract.csv.v9.51.exstyle", ftypes.STRING, nil, nil, nil, "Exercise style")
omi_nseindia_nsefo_contract_csv_v9_51.fields.ex_allowed = ProtoField.new("Ex Allowed", "nseindia.nsefo.contract.csv.v9.51.exallowed", ftypes.STRING, nil, nil, nil, "Whether exercise is allowed")
omi_nseindia_nsefo_contract_csv_v9_51.fields.ex_rejection_allowed = ProtoField.new("Ex Rejection Allowed", "nseindia.nsefo.contract.csv.v9.51.exrejectionallowed", ftypes.STRING, nil, nil, nil, "Whether exercise rejection is allowed")
omi_nseindia_nsefo_contract_csv_v9_51.fields.pl_allowed = ProtoField.new("PL Allowed", "nseindia.nsefo.contract.csv.v9.51.plallowed", ftypes.STRING, nil, nil, nil, "Whether position liquidation is allowed")
omi_nseindia_nsefo_contract_csv_v9_51.fields.settlement_indicator = ProtoField.new("Settlement Indicator", "nseindia.nsefo.contract.csv.v9.51.settlementindicator", ftypes.STRING, nil, nil, nil, "How the contract settles")
omi_nseindia_nsefo_contract_csv_v9_51.fields.is_corporate_adjusted = ProtoField.new("Is Corporate Adjusted", "nseindia.nsefo.contract.csv.v9.51.iscorporateadjusted", ftypes.STRING, nil, nil, nil, "Whether the contract is corporate adjusted")
omi_nseindia_nsefo_contract_csv_v9_51.fields.symbol_for_asset = ProtoField.new("Symbol For Asset", "nseindia.nsefo.contract.csv.v9.51.symbolforasset", ftypes.STRING, nil, nil, nil, "The underlying asset")
omi_nseindia_nsefo_contract_csv_v9_51.fields.instrument_of_asset = ProtoField.new("Instrument Of Asset", "nseindia.nsefo.contract.csv.v9.51.instrumentofasset", ftypes.STRING, nil, nil, nil, "The underlying asset's type")
omi_nseindia_nsefo_contract_csv_v9_51.fields.base_price = ProtoField.new("Base Price", "nseindia.nsefo.contract.csv.v9.51.baseprice", ftypes.INT64, nil, nil, nil, "The base price, in paise")
omi_nseindia_nsefo_contract_csv_v9_51.fields.delete_flag = ProtoField.new("Delete Flag", "nseindia.nsefo.contract.csv.v9.51.deleteflag", ftypes.STRING, nil, nil, nil, "Whether the contract is deleted")
omi_nseindia_nsefo_contract_csv_v9_51.fields.header_row = ProtoField.new("Header Row", "nseindia.nsefo.contract.csv.v9.51.headerrow", ftypes.STRING, nil, nil, nil, "The line naming a file's columns, which states the layout its lines are read in")
omi_nseindia_nsefo_contract_csv_v9_51.fields.line_outside_layout = ProtoField.new("Line Outside Layout", "nseindia.nsefo.contract.csv.v9.51.lineoutsidelayout", ftypes.STRING, nil, nil, nil, "A line the layout does not read: no header row, and not the record")

-----------------------------------------------------------------------
-- Declare Dissection Experts
-----------------------------------------------------------------------

-- A line the layout does not read
omi_nseindia_nsefo_contract_csv_v9_51.experts.line_outside_layout = ProtoExpert.new("nseindia.nsefo.contract.csv.v9.51.lineoutsidelayout.expert", "Line Outside Layout", expert.group.MALFORMED, expert.severity.WARN)

-----------------------------------------------------------------------
-- Protocol Primitives
-----------------------------------------------------------------------

-- The readings a field calls with its own traits, and the line being dissected
nseindia_nsefo_contract_csv_v9_51.lines = {}

-- A line split at a delimiter, from an offset: where each field starts, and its length
nseindia_nsefo_contract_csv_v9_51.lines.split = function(offset, delimiter)
  local line = nseindia_nsefo_contract_csv_v9_51.lines.current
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
nseindia_nsefo_contract_csv_v9_51.lines.scan = function(offset, delimiter)
  local line = nseindia_nsefo_contract_csv_v9_51.lines.current
  local at = string.find(line, delimiter, offset + 1, true)
  if at == nil then
    return #line - offset, #line + 1
  end
  return at - 1 - offset, at - 1 + #delimiter
end
-- A Unix timestamp's text, a count of its unit with up to a count of digits of a fraction of it after a
-- point (seconds to the nanosecond: 9): its seconds and nanoseconds since 1970-01-01 UTC, exactly, the
-- count read as digits so no double rounds it; nil and why where it is not one
nseindia_nsefo_contract_csv_v9_51.lines.unix = function(text, digits)
  local whole, fraction = string.match(text, "^(%d+)%.?(%d*)$")
  if whole == nil then
    return nil, "is not a timestamp"
  end
  fraction = string.match(fraction, "^(.-)0*$")
  if #fraction > digits then
    return nil, "has " .. #fraction .. " digits of a fraction, its unit " .. digits
  end
  -- nanoseconds since the epoch, as digits: the whole count of the unit, then its fraction to the nanosecond
  local count = whole .. fraction .. string.rep("0", digits - #fraction)
  count = string.rep("0", 10 - #count) .. count
  if #count > 19 then
    return nil, "overflows a timestamp"
  end
  return tonumber(string.sub(count, 1, #count - 9)), tonumber(string.sub(count, #count - 8))
end
-- A decimal written as a digit, six places and a power of ten of two digits (1.010000E+02): the decimal
-- it spells (101.0000), as digits so no double rounds it; nil and why where it is not written so
nseindia_nsefo_contract_csv_v9_51.lines.exponent = function(text)
  local sign, first, places, power, count = string.match(text, "^(%-?)(%d)%.(%d%d%d%d%d%d)E([%+%-])(%d%d)$")
  if sign == nil then
    return nil, "is not a decimal like 1.010000E+02"
  end
  local digits = first .. places
  local point = 1 + tonumber(count)
  if power == "-" then
    point = 1 - tonumber(count)
  end
  if point <= 0 then
    return sign .. "0." .. string.rep("0", -point) .. digits
  end
  if point >= #digits then
    return sign .. digits .. string.rep("0", point - #digits)
  end
  return sign .. string.sub(digits, 1, point) .. "." .. string.sub(digits, point + 1)
end
-- A decimal's text to a count of places, exactly, as the decimal it is (131.05); nil and why where it
-- has more places than zeros, or more digits than 64 bits hold
nseindia_nsefo_contract_csv_v9_51.lines.places = function(text, places)
  local sign, whole, fraction = string.match(text, "^(%-?)(%d*)%.?(%d*)$")
  if sign == nil or (whole == "" and fraction == "") then
    return nil, "is not a decimal"
  end
  fraction = string.match(fraction, "^(.-)0*$")
  if #fraction > places then
    return nil, "has " .. #fraction .. " decimal places, its field " .. places
  end
  whole = string.match(whole, "^0*(.*)$")
  local digits = string.match(whole .. fraction .. string.rep("0", places - #fraction), "^0*(.*)$")
  if #digits > 19 or (#digits == 19 and digits > "9223372036854775807") then
    return nil, "overflows its field"
  end
  if whole == "" then
    whole = "0"
  end
  local exact = whole
  if fraction ~= "" then
    exact = whole .. "." .. fraction
  end
  if sign == "-" and digits ~= "" then
    exact = "-" .. exact
  end
  return exact
end
-- An unsigned integer's text, exactly, as a UInt64: a Lua number holds 15 digits exactly, and more are
-- held in two parts; nil and why where it is not one
nseindia_nsefo_contract_csv_v9_51.lines.unsigned = function(text)
  if string.find(text, "^%d+$") == nil then
    return nil, "is not an unsigned integer"
  end
  local digits = string.match(text, "^0*(%d.*)$")
  if #digits <= 15 then
    return UInt64(tonumber(digits))
  end
  if #digits > 20 or (#digits == 20 and digits > "18446744073709551615") then
    return nil, "overflows its field"
  end
  return UInt64(tonumber(string.sub(digits, 1, #digits - 9))) * 1000000000 + tonumber(string.sub(digits, #digits - 8))
end
-- A signed integer's text, exactly, as an Int64: a minus sign first where it is negative; nil and why
-- where it is not one
nseindia_nsefo_contract_csv_v9_51.lines.signed = function(text)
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
-- A zone's clock around a day: the offset in force before it and, where the zone changes offset near
-- the day, the change (UTC seconds) and the offset after it; no zone changes twice in days
nseindia_nsefo_contract_csv_v9_51.lines.reading = function(zone, days)
  local reading = { before = zone.first }
  local from = (days - 2) * 86400
  local to = (days + 3) * 86400
  for index, change in ipairs(zone.changes) do
    if change[1] <= from then
      reading.before = change[2]
    elseif change[1] < to and reading.change == nil then
      reading.change = change[1]
      reading.after = change[2]
    end
  end
  return reading
end

-- The UTC seconds of a wall clock reading (seconds since 1970-01-01 on the zone's clock)
nseindia_nsefo_contract_csv_v9_51.lines.utc = function(reading, wall)
  if reading.change == nil then
    return wall - reading.before
  end
  if wall - reading.before < reading.change or wall - reading.after < reading.change then
    return wall - reading.before
  end
  return wall - reading.after
end

-- A count from the Dos epoch, 1980-01-01 00:00:00 on its zone's clock, a minus first where it is signed and
-- before it: the zone's clock reading it is, as seconds and nanoseconds since 1970-01-01; nil and why where
-- it is not one
nseindia_nsefo_contract_csv_v9_51.lines.dos = function(text, digits, signed)
  local negative = false
  if signed and string.sub(text, 1, 1) == "-" then
    negative = true
    text = string.sub(text, 2)
  end
  local seconds, nanoseconds = nseindia_nsefo_contract_csv_v9_51.lines.unix(text, digits)
  if seconds == nil then
    return nil, nanoseconds
  end
  if negative then
    seconds = -seconds
    if nanoseconds > 0 then
      seconds = seconds - 1
      nanoseconds = 1000000000 - nanoseconds
    end
  end
  return seconds + 315532800, nanoseconds
end

-- The UTC seconds of a zone's clock reading; nil outside the years the zone's changes are written for
nseindia_nsefo_contract_csv_v9_51.lines.instant = function(zone, wall)
  if wall < zone.from or wall >= zone.to then
    return nil
  end
  return nseindia_nsefo_contract_csv_v9_51.lines.utc(nseindia_nsefo_contract_csv_v9_51.lines.reading(zone, math.floor(wall / 86400)), wall)
end

-----------------------------------------------------------------------
-- Protocol Zones
-----------------------------------------------------------------------

-- The zones Dos counts are read in: seconds east of UTC from 1990, then each change (its UTC second, the offset after it), to 2100
nseindia_nsefo_contract_csv_v9_51.zones = {}

-- Asia/Kolkata
nseindia_nsefo_contract_csv_v9_51.zones["Asia/Kolkata"] = {
  from = 631152000,
  to = 4102444800,
  first = 19800,
  changes = {
  },
}

-----------------------------------------------------------------------
-- Protocol Fields
-----------------------------------------------------------------------

-- Market String
nseindia_nsefo_contract_csv_v9_51.market_string = {}

-- Market String ends at "|"
nseindia_nsefo_contract_csv_v9_51.market_string.delimiter = "|"
-- Market String is text in Ascii
nseindia_nsefo_contract_csv_v9_51.market_string.encoding = ENC_ASCII

-- Display: Market String
nseindia_nsefo_contract_csv_v9_51.market_string.display = function(value)
  return "Market String: "..value
end

-- Dissect: Market String
nseindia_nsefo_contract_csv_v9_51.market_string.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Market String"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.market_string.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.market_string, buffer(offset, length), text, nseindia_nsefo_contract_csv_v9_51.market_string.display(text))
  end
  return index
end

-- Version Number
nseindia_nsefo_contract_csv_v9_51.version_number = {}

-- Version Number ends at "|"
nseindia_nsefo_contract_csv_v9_51.version_number.delimiter = "|"
-- Version Number is text in Ascii
nseindia_nsefo_contract_csv_v9_51.version_number.encoding = ENC_ASCII

-- Display: Version Number
nseindia_nsefo_contract_csv_v9_51.version_number.display = function(value)
  return "Version Number: "..value
end

-- Dissect: Version Number
nseindia_nsefo_contract_csv_v9_51.version_number.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Version Number"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.version_number.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.version_number, buffer(offset, length), text, nseindia_nsefo_contract_csv_v9_51.version_number.display(text))
  end
  return index
end

-- Token
nseindia_nsefo_contract_csv_v9_51.token = {}

-- Token ends at "|"
nseindia_nsefo_contract_csv_v9_51.token.delimiter = "|"
-- Token is an unsigned integer

-- Display: Token
nseindia_nsefo_contract_csv_v9_51.token.display = function(value)
  return "Token: "..value
end

-- Dissect: Token
nseindia_nsefo_contract_csv_v9_51.token.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Token"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.token.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsefo_contract_csv_v9_51.lines.unsigned(text)
  if value == nil then
    return nil, "Token \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.token, buffer(offset, length), value, nseindia_nsefo_contract_csv_v9_51.token.display(tostring(value)))
  end
  return index
end

-- Asset Token
nseindia_nsefo_contract_csv_v9_51.asset_token = {}

-- Asset Token ends at "|"
nseindia_nsefo_contract_csv_v9_51.asset_token.delimiter = "|"
-- Asset Token is an unsigned integer

-- Display: Asset Token
nseindia_nsefo_contract_csv_v9_51.asset_token.display = function(value)
  return "Asset Token: "..value
end

-- Dissect: Asset Token
nseindia_nsefo_contract_csv_v9_51.asset_token.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Asset Token"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.asset_token.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsefo_contract_csv_v9_51.lines.unsigned(text)
  if value == nil then
    return nil, "Asset Token \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.asset_token, buffer(offset, length), value, nseindia_nsefo_contract_csv_v9_51.asset_token.display(tostring(value)))
  end
  return index
end

-- Instrument Name
nseindia_nsefo_contract_csv_v9_51.instrument_name = {}

-- Instrument Name ends at "|"
nseindia_nsefo_contract_csv_v9_51.instrument_name.delimiter = "|"
-- Instrument Name is text in Ascii
nseindia_nsefo_contract_csv_v9_51.instrument_name.encoding = ENC_ASCII

-- Display: Instrument Name
nseindia_nsefo_contract_csv_v9_51.instrument_name.display = function(value)
  return "Instrument Name: "..value
end

-- Dissect: Instrument Name
nseindia_nsefo_contract_csv_v9_51.instrument_name.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Instrument Name"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.instrument_name.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.instrument_name, buffer(offset, length), text, nseindia_nsefo_contract_csv_v9_51.instrument_name.display(text))
  end
  return index
end

-- Symbol
nseindia_nsefo_contract_csv_v9_51.symbol = {}

-- Symbol ends at "|"
nseindia_nsefo_contract_csv_v9_51.symbol.delimiter = "|"
-- Symbol is text in Ascii
nseindia_nsefo_contract_csv_v9_51.symbol.encoding = ENC_ASCII

-- Display: Symbol
nseindia_nsefo_contract_csv_v9_51.symbol.display = function(value)
  return "Symbol: "..value
end

-- Dissect: Symbol
nseindia_nsefo_contract_csv_v9_51.symbol.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Symbol"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.symbol.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.symbol, buffer(offset, length), text, nseindia_nsefo_contract_csv_v9_51.symbol.display(text))
  end
  return index
end

-- Series
nseindia_nsefo_contract_csv_v9_51.series = {}

-- Series ends at "|"
nseindia_nsefo_contract_csv_v9_51.series.delimiter = "|"
-- Series is text in Ascii
nseindia_nsefo_contract_csv_v9_51.series.encoding = ENC_ASCII

-- Display: Series
nseindia_nsefo_contract_csv_v9_51.series.display = function(value)
  return "Series: "..value
end

-- Dissect: Series
nseindia_nsefo_contract_csv_v9_51.series.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Series"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.series.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.series, buffer(offset, length), text, nseindia_nsefo_contract_csv_v9_51.series.display(text))
  end
  return index
end

-- Reserved 1
nseindia_nsefo_contract_csv_v9_51.reserved_1 = {}

-- Reserved 1 ends at "|"
nseindia_nsefo_contract_csv_v9_51.reserved_1.delimiter = "|"
-- Reserved 1 is text in Ascii
nseindia_nsefo_contract_csv_v9_51.reserved_1.encoding = ENC_ASCII

-- Display: Reserved 1
nseindia_nsefo_contract_csv_v9_51.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
nseindia_nsefo_contract_csv_v9_51.reserved_1.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Reserved 1"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.reserved_1.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.reserved_1, buffer(offset, length), text, nseindia_nsefo_contract_csv_v9_51.reserved_1.display(text))
  end
  return index
end

-- Expiry Date
nseindia_nsefo_contract_csv_v9_51.expiry_date = {}

-- Expiry Date ends at "|"
nseindia_nsefo_contract_csv_v9_51.expiry_date.delimiter = "|"
-- Expiry Date is a timestamp: Unit Seconds, Epoch Dos, on the clock of Asia/Kolkata, 9 digits of a fraction of its unit
nseindia_nsefo_contract_csv_v9_51.expiry_date.digits = 9
nseindia_nsefo_contract_csv_v9_51.expiry_date.signed = true
nseindia_nsefo_contract_csv_v9_51.expiry_date.zone = nseindia_nsefo_contract_csv_v9_51.zones["Asia/Kolkata"]

-- Display: Expiry Date
nseindia_nsefo_contract_csv_v9_51.expiry_date.display = function(value)
  return "Expiry Date: "..value
end

-- Dissect: Expiry Date
nseindia_nsefo_contract_csv_v9_51.expiry_date.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Expiry Date"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.expiry_date.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  if text == "-1" then
    if parent ~= nil then
      parent:add(buffer(offset, length), "Expiry Date: No Expiry")
    end
    return index
  end
  local wall, nanoseconds = nseindia_nsefo_contract_csv_v9_51.lines.dos(text, nseindia_nsefo_contract_csv_v9_51.expiry_date.digits, nseindia_nsefo_contract_csv_v9_51.expiry_date.signed)
  if wall == nil then
    return nil, "Expiry Date \"" .. text .. "\" " .. nanoseconds
  end
  if parent ~= nil then
    local range = buffer(offset, length)
    -- its reading on the clock of Asia/Kolkata, and the UTC instant it is
    local value = os.date("!%Y-%m-%d %H:%M:%S", wall)
    if nanoseconds ~= 0 then
      value = value .. string.format(".%09d", nanoseconds)
    end
    value = value .. " Asia/Kolkata"
    local utc = nseindia_nsefo_contract_csv_v9_51.lines.instant(nseindia_nsefo_contract_csv_v9_51.expiry_date.zone, wall)
    if utc == nil then
      parent:add(range, "Expiry Date: " .. value .. ", outside the years its zone's offsets are written for")
    end
    if utc ~= nil then
      parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.expiry_date, range, NSTime(utc, nanoseconds), nseindia_nsefo_contract_csv_v9_51.expiry_date.display(value))
    end
  end
  return index
end

-- Strike Price
nseindia_nsefo_contract_csv_v9_51.strike_price = {}

-- Strike Price ends at "|"
nseindia_nsefo_contract_csv_v9_51.strike_price.delimiter = "|"
-- Strike Price is a signed integer

-- Display: Strike Price
nseindia_nsefo_contract_csv_v9_51.strike_price.display = function(value)
  return "Strike Price: "..value
end

-- Dissect: Strike Price
nseindia_nsefo_contract_csv_v9_51.strike_price.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Strike Price"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.strike_price.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  if text == "-1" then
    if parent ~= nil then
      parent:add(buffer(offset, length), "Strike Price: No Strike")
    end
    return index
  end
  local value, failure = nseindia_nsefo_contract_csv_v9_51.lines.signed(text)
  if value == nil then
    return nil, "Strike Price \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.strike_price, buffer(offset, length), value, nseindia_nsefo_contract_csv_v9_51.strike_price.display(tostring(value)))
  end
  return index
end

-- Option Type
nseindia_nsefo_contract_csv_v9_51.option_type = {}

-- Option Type ends at "|"
nseindia_nsefo_contract_csv_v9_51.option_type.delimiter = "|"
-- Option Type is text in Ascii
nseindia_nsefo_contract_csv_v9_51.option_type.encoding = ENC_ASCII

-- Display: Option Type
nseindia_nsefo_contract_csv_v9_51.option_type.labels = {
  ["CE"] = "Option Type: Call (CE)",
  ["PE"] = "Option Type: Put (PE)",
  ["XX"] = "Option Type: None (XX)",
}

nseindia_nsefo_contract_csv_v9_51.option_type.display = function(value)
  return nseindia_nsefo_contract_csv_v9_51.option_type.labels[value] or "Option Type: Unknown("..value..")"
end

-- Dissect: Option Type
nseindia_nsefo_contract_csv_v9_51.option_type.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Option Type"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.option_type.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.option_type, buffer(offset, length), text, nseindia_nsefo_contract_csv_v9_51.option_type.display(text))
  end
  return index
end

-- Category
nseindia_nsefo_contract_csv_v9_51.category = {}

-- Category ends at "|"
nseindia_nsefo_contract_csv_v9_51.category.delimiter = "|"
-- Category is text in Ascii
nseindia_nsefo_contract_csv_v9_51.category.encoding = ENC_ASCII

-- Display: Category
nseindia_nsefo_contract_csv_v9_51.category.labels = {
  ["1"] = "Category: Regular (1)",
  ["2"] = "Category: Extended (2)",
}

nseindia_nsefo_contract_csv_v9_51.category.display = function(value)
  return nseindia_nsefo_contract_csv_v9_51.category.labels[value] or "Category: Unknown("..value..")"
end

-- Dissect: Category
nseindia_nsefo_contract_csv_v9_51.category.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Category"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.category.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.category, buffer(offset, length), text, nseindia_nsefo_contract_csv_v9_51.category.display(text))
  end
  return index
end

-- CA Level
nseindia_nsefo_contract_csv_v9_51.ca_level = {}

-- CA Level ends at "|"
nseindia_nsefo_contract_csv_v9_51.ca_level.delimiter = "|"
-- CA Level is an unsigned integer

-- Display: CA Level
nseindia_nsefo_contract_csv_v9_51.ca_level.display = function(value)
  return "CA Level: "..value
end

-- Dissect: CA Level
nseindia_nsefo_contract_csv_v9_51.ca_level.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before CA Level"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.ca_level.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsefo_contract_csv_v9_51.lines.unsigned(text)
  if value == nil then
    return nil, "CA Level \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.ca_level, buffer(offset, length), value, nseindia_nsefo_contract_csv_v9_51.ca_level.display(tostring(value)))
  end
  return index
end

-- Reserved Identifier
nseindia_nsefo_contract_csv_v9_51.reserved_identifier = {}

-- Reserved Identifier ends at "|"
nseindia_nsefo_contract_csv_v9_51.reserved_identifier.delimiter = "|"
-- Reserved Identifier is text in Ascii
nseindia_nsefo_contract_csv_v9_51.reserved_identifier.encoding = ENC_ASCII

-- Display: Reserved Identifier
nseindia_nsefo_contract_csv_v9_51.reserved_identifier.labels = {
  ["0"] = "Reserved Identifier: Unreserved (0)",
  ["1"] = "Reserved Identifier: Reserved (1)",
}

nseindia_nsefo_contract_csv_v9_51.reserved_identifier.display = function(value)
  return nseindia_nsefo_contract_csv_v9_51.reserved_identifier.labels[value] or "Reserved Identifier: Unknown("..value..")"
end

-- Dissect: Reserved Identifier
nseindia_nsefo_contract_csv_v9_51.reserved_identifier.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    -- the line stops before it: optional, it has no value
    return offset
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.reserved_identifier.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  if text == "" then
    if parent ~= nil then
      parent:add(buffer(offset, length), "Reserved Identifier: Not Stated")
    end
    return index
  end
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.reserved_identifier, buffer(offset, length), text, nseindia_nsefo_contract_csv_v9_51.reserved_identifier.display(text))
  end
  return index
end

-- Permitted To Trade
nseindia_nsefo_contract_csv_v9_51.permitted_to_trade = {}

-- Permitted To Trade ends at "|"
nseindia_nsefo_contract_csv_v9_51.permitted_to_trade.delimiter = "|"
-- Permitted To Trade is an unsigned integer

-- Display: Permitted To Trade
nseindia_nsefo_contract_csv_v9_51.permitted_to_trade.labels = {
  ["0"] = "Permitted To Trade: Listed (0)",
  ["1"] = "Permitted To Trade: Permitted (1)",
  ["2"] = "Permitted To Trade: Bse Listed (2)",
}

nseindia_nsefo_contract_csv_v9_51.permitted_to_trade.display = function(value)
  return nseindia_nsefo_contract_csv_v9_51.permitted_to_trade.labels[value] or "Permitted To Trade: Unknown("..value..")"
end

-- Dissect: Permitted To Trade
nseindia_nsefo_contract_csv_v9_51.permitted_to_trade.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Permitted To Trade"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.permitted_to_trade.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsefo_contract_csv_v9_51.lines.unsigned(text)
  if value == nil then
    return nil, "Permitted To Trade \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.permitted_to_trade, buffer(offset, length), value, nseindia_nsefo_contract_csv_v9_51.permitted_to_trade.display(text))
  end
  return index
end

-- Issue Rate
nseindia_nsefo_contract_csv_v9_51.issue_rate = {}

-- Issue Rate ends at "|"
nseindia_nsefo_contract_csv_v9_51.issue_rate.delimiter = "|"
-- Issue Rate is an unsigned integer

-- Display: Issue Rate
nseindia_nsefo_contract_csv_v9_51.issue_rate.display = function(value)
  return "Issue Rate: "..value
end

-- Dissect: Issue Rate
nseindia_nsefo_contract_csv_v9_51.issue_rate.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Issue Rate"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.issue_rate.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsefo_contract_csv_v9_51.lines.unsigned(text)
  if value == nil then
    return nil, "Issue Rate \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.issue_rate, buffer(offset, length), value, nseindia_nsefo_contract_csv_v9_51.issue_rate.display(tostring(value)))
  end
  return index
end

-- Market 1 Status
nseindia_nsefo_contract_csv_v9_51.market_1_status = {}

-- Market 1 Status ends at "|"
nseindia_nsefo_contract_csv_v9_51.market_1_status.delimiter = "|"
-- Market 1 Status is an unsigned integer

-- Display: Market 1 Status
nseindia_nsefo_contract_csv_v9_51.market_1_status.labels = {
  ["1"] = "Market 1 Status: Preopen (1)",
  ["2"] = "Market 1 Status: Open (2)",
  ["3"] = "Market 1 Status: Suspended (3)",
  ["4"] = "Market 1 Status: Preopen Extended (4)",
  ["5"] = "Market 1 Status: Open With Market (5)",
  ["6"] = "Market 1 Status: Price Discovery (6)",
}

nseindia_nsefo_contract_csv_v9_51.market_1_status.display = function(value)
  return nseindia_nsefo_contract_csv_v9_51.market_1_status.labels[value] or "Market 1 Status: Unknown("..value..")"
end

-- Dissect: Market 1 Status
nseindia_nsefo_contract_csv_v9_51.market_1_status.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Market 1 Status"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.market_1_status.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsefo_contract_csv_v9_51.lines.unsigned(text)
  if value == nil then
    return nil, "Market 1 Status \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.market_1_status, buffer(offset, length), value, nseindia_nsefo_contract_csv_v9_51.market_1_status.display(text))
  end
  return index
end

-- Market 1 Eligibility
nseindia_nsefo_contract_csv_v9_51.market_1_eligibility = {}

-- Market 1 Eligibility ends at "|"
nseindia_nsefo_contract_csv_v9_51.market_1_eligibility.delimiter = "|"
-- Market 1 Eligibility is text in Ascii
nseindia_nsefo_contract_csv_v9_51.market_1_eligibility.encoding = ENC_ASCII

-- Display: Market 1 Eligibility
nseindia_nsefo_contract_csv_v9_51.market_1_eligibility.labels = {
  ["1"] = "Market 1 Eligibility: Eligible (1)",
  ["0"] = "Market 1 Eligibility: Not Eligible (0)",
}

nseindia_nsefo_contract_csv_v9_51.market_1_eligibility.display = function(value)
  return nseindia_nsefo_contract_csv_v9_51.market_1_eligibility.labels[value] or "Market 1 Eligibility: Unknown("..value..")"
end

-- Dissect: Market 1 Eligibility
nseindia_nsefo_contract_csv_v9_51.market_1_eligibility.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Market 1 Eligibility"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.market_1_eligibility.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.market_1_eligibility, buffer(offset, length), text, nseindia_nsefo_contract_csv_v9_51.market_1_eligibility.display(text))
  end
  return index
end

-- Market 1 Reserved
nseindia_nsefo_contract_csv_v9_51.market_1_reserved = {}

-- Market 1 Reserved ends at "|"
nseindia_nsefo_contract_csv_v9_51.market_1_reserved.delimiter = "|"
-- Market 1 Reserved is text in Ascii
nseindia_nsefo_contract_csv_v9_51.market_1_reserved.encoding = ENC_ASCII

-- Display: Market 1 Reserved
nseindia_nsefo_contract_csv_v9_51.market_1_reserved.display = function(value)
  return "Market 1 Reserved: "..value
end

-- Dissect: Market 1 Reserved
nseindia_nsefo_contract_csv_v9_51.market_1_reserved.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Market 1 Reserved"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.market_1_reserved.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.market_1_reserved, buffer(offset, length), text, nseindia_nsefo_contract_csv_v9_51.market_1_reserved.display(text))
  end
  return index
end

-- Market 2 Status
nseindia_nsefo_contract_csv_v9_51.market_2_status = {}

-- Market 2 Status ends at "|"
nseindia_nsefo_contract_csv_v9_51.market_2_status.delimiter = "|"
-- Market 2 Status is an unsigned integer

-- Display: Market 2 Status
nseindia_nsefo_contract_csv_v9_51.market_2_status.labels = {
  ["1"] = "Market 2 Status: Preopen (1)",
  ["2"] = "Market 2 Status: Open (2)",
  ["3"] = "Market 2 Status: Suspended (3)",
  ["4"] = "Market 2 Status: Preopen Extended (4)",
  ["5"] = "Market 2 Status: Open With Market (5)",
  ["6"] = "Market 2 Status: Price Discovery (6)",
}

nseindia_nsefo_contract_csv_v9_51.market_2_status.display = function(value)
  return nseindia_nsefo_contract_csv_v9_51.market_2_status.labels[value] or "Market 2 Status: Unknown("..value..")"
end

-- Dissect: Market 2 Status
nseindia_nsefo_contract_csv_v9_51.market_2_status.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Market 2 Status"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.market_2_status.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsefo_contract_csv_v9_51.lines.unsigned(text)
  if value == nil then
    return nil, "Market 2 Status \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.market_2_status, buffer(offset, length), value, nseindia_nsefo_contract_csv_v9_51.market_2_status.display(text))
  end
  return index
end

-- Market 2 Eligibility
nseindia_nsefo_contract_csv_v9_51.market_2_eligibility = {}

-- Market 2 Eligibility ends at "|"
nseindia_nsefo_contract_csv_v9_51.market_2_eligibility.delimiter = "|"
-- Market 2 Eligibility is text in Ascii
nseindia_nsefo_contract_csv_v9_51.market_2_eligibility.encoding = ENC_ASCII

-- Display: Market 2 Eligibility
nseindia_nsefo_contract_csv_v9_51.market_2_eligibility.labels = {
  ["1"] = "Market 2 Eligibility: Eligible (1)",
  ["0"] = "Market 2 Eligibility: Not Eligible (0)",
}

nseindia_nsefo_contract_csv_v9_51.market_2_eligibility.display = function(value)
  return nseindia_nsefo_contract_csv_v9_51.market_2_eligibility.labels[value] or "Market 2 Eligibility: Unknown("..value..")"
end

-- Dissect: Market 2 Eligibility
nseindia_nsefo_contract_csv_v9_51.market_2_eligibility.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Market 2 Eligibility"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.market_2_eligibility.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.market_2_eligibility, buffer(offset, length), text, nseindia_nsefo_contract_csv_v9_51.market_2_eligibility.display(text))
  end
  return index
end

-- Market 2 Reserved
nseindia_nsefo_contract_csv_v9_51.market_2_reserved = {}

-- Market 2 Reserved ends at "|"
nseindia_nsefo_contract_csv_v9_51.market_2_reserved.delimiter = "|"
-- Market 2 Reserved is text in Ascii
nseindia_nsefo_contract_csv_v9_51.market_2_reserved.encoding = ENC_ASCII

-- Display: Market 2 Reserved
nseindia_nsefo_contract_csv_v9_51.market_2_reserved.display = function(value)
  return "Market 2 Reserved: "..value
end

-- Dissect: Market 2 Reserved
nseindia_nsefo_contract_csv_v9_51.market_2_reserved.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Market 2 Reserved"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.market_2_reserved.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.market_2_reserved, buffer(offset, length), text, nseindia_nsefo_contract_csv_v9_51.market_2_reserved.display(text))
  end
  return index
end

-- Market 3 Status
nseindia_nsefo_contract_csv_v9_51.market_3_status = {}

-- Market 3 Status ends at "|"
nseindia_nsefo_contract_csv_v9_51.market_3_status.delimiter = "|"
-- Market 3 Status is an unsigned integer

-- Display: Market 3 Status
nseindia_nsefo_contract_csv_v9_51.market_3_status.labels = {
  ["1"] = "Market 3 Status: Preopen (1)",
  ["2"] = "Market 3 Status: Open (2)",
  ["3"] = "Market 3 Status: Suspended (3)",
  ["4"] = "Market 3 Status: Preopen Extended (4)",
  ["5"] = "Market 3 Status: Open With Market (5)",
  ["6"] = "Market 3 Status: Price Discovery (6)",
}

nseindia_nsefo_contract_csv_v9_51.market_3_status.display = function(value)
  return nseindia_nsefo_contract_csv_v9_51.market_3_status.labels[value] or "Market 3 Status: Unknown("..value..")"
end

-- Dissect: Market 3 Status
nseindia_nsefo_contract_csv_v9_51.market_3_status.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Market 3 Status"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.market_3_status.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsefo_contract_csv_v9_51.lines.unsigned(text)
  if value == nil then
    return nil, "Market 3 Status \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.market_3_status, buffer(offset, length), value, nseindia_nsefo_contract_csv_v9_51.market_3_status.display(text))
  end
  return index
end

-- Market 3 Eligibility
nseindia_nsefo_contract_csv_v9_51.market_3_eligibility = {}

-- Market 3 Eligibility ends at "|"
nseindia_nsefo_contract_csv_v9_51.market_3_eligibility.delimiter = "|"
-- Market 3 Eligibility is text in Ascii
nseindia_nsefo_contract_csv_v9_51.market_3_eligibility.encoding = ENC_ASCII

-- Display: Market 3 Eligibility
nseindia_nsefo_contract_csv_v9_51.market_3_eligibility.labels = {
  ["1"] = "Market 3 Eligibility: Eligible (1)",
  ["0"] = "Market 3 Eligibility: Not Eligible (0)",
}

nseindia_nsefo_contract_csv_v9_51.market_3_eligibility.display = function(value)
  return nseindia_nsefo_contract_csv_v9_51.market_3_eligibility.labels[value] or "Market 3 Eligibility: Unknown("..value..")"
end

-- Dissect: Market 3 Eligibility
nseindia_nsefo_contract_csv_v9_51.market_3_eligibility.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Market 3 Eligibility"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.market_3_eligibility.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.market_3_eligibility, buffer(offset, length), text, nseindia_nsefo_contract_csv_v9_51.market_3_eligibility.display(text))
  end
  return index
end

-- Market 3 Reserved
nseindia_nsefo_contract_csv_v9_51.market_3_reserved = {}

-- Market 3 Reserved ends at "|"
nseindia_nsefo_contract_csv_v9_51.market_3_reserved.delimiter = "|"
-- Market 3 Reserved is text in Ascii
nseindia_nsefo_contract_csv_v9_51.market_3_reserved.encoding = ENC_ASCII

-- Display: Market 3 Reserved
nseindia_nsefo_contract_csv_v9_51.market_3_reserved.display = function(value)
  return "Market 3 Reserved: "..value
end

-- Dissect: Market 3 Reserved
nseindia_nsefo_contract_csv_v9_51.market_3_reserved.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Market 3 Reserved"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.market_3_reserved.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.market_3_reserved, buffer(offset, length), text, nseindia_nsefo_contract_csv_v9_51.market_3_reserved.display(text))
  end
  return index
end

-- Market 4 Status
nseindia_nsefo_contract_csv_v9_51.market_4_status = {}

-- Market 4 Status ends at "|"
nseindia_nsefo_contract_csv_v9_51.market_4_status.delimiter = "|"
-- Market 4 Status is an unsigned integer

-- Display: Market 4 Status
nseindia_nsefo_contract_csv_v9_51.market_4_status.labels = {
  ["1"] = "Market 4 Status: Preopen (1)",
  ["2"] = "Market 4 Status: Open (2)",
  ["3"] = "Market 4 Status: Suspended (3)",
  ["4"] = "Market 4 Status: Preopen Extended (4)",
  ["5"] = "Market 4 Status: Open With Market (5)",
  ["6"] = "Market 4 Status: Price Discovery (6)",
}

nseindia_nsefo_contract_csv_v9_51.market_4_status.display = function(value)
  return nseindia_nsefo_contract_csv_v9_51.market_4_status.labels[value] or "Market 4 Status: Unknown("..value..")"
end

-- Dissect: Market 4 Status
nseindia_nsefo_contract_csv_v9_51.market_4_status.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Market 4 Status"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.market_4_status.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsefo_contract_csv_v9_51.lines.unsigned(text)
  if value == nil then
    return nil, "Market 4 Status \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.market_4_status, buffer(offset, length), value, nseindia_nsefo_contract_csv_v9_51.market_4_status.display(text))
  end
  return index
end

-- Market 4 Eligibility
nseindia_nsefo_contract_csv_v9_51.market_4_eligibility = {}

-- Market 4 Eligibility ends at "|"
nseindia_nsefo_contract_csv_v9_51.market_4_eligibility.delimiter = "|"
-- Market 4 Eligibility is text in Ascii
nseindia_nsefo_contract_csv_v9_51.market_4_eligibility.encoding = ENC_ASCII

-- Display: Market 4 Eligibility
nseindia_nsefo_contract_csv_v9_51.market_4_eligibility.labels = {
  ["1"] = "Market 4 Eligibility: Eligible (1)",
  ["0"] = "Market 4 Eligibility: Not Eligible (0)",
}

nseindia_nsefo_contract_csv_v9_51.market_4_eligibility.display = function(value)
  return nseindia_nsefo_contract_csv_v9_51.market_4_eligibility.labels[value] or "Market 4 Eligibility: Unknown("..value..")"
end

-- Dissect: Market 4 Eligibility
nseindia_nsefo_contract_csv_v9_51.market_4_eligibility.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Market 4 Eligibility"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.market_4_eligibility.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.market_4_eligibility, buffer(offset, length), text, nseindia_nsefo_contract_csv_v9_51.market_4_eligibility.display(text))
  end
  return index
end

-- Market 4 Reserved
nseindia_nsefo_contract_csv_v9_51.market_4_reserved = {}

-- Market 4 Reserved ends at "|"
nseindia_nsefo_contract_csv_v9_51.market_4_reserved.delimiter = "|"
-- Market 4 Reserved is text in Ascii
nseindia_nsefo_contract_csv_v9_51.market_4_reserved.encoding = ENC_ASCII

-- Display: Market 4 Reserved
nseindia_nsefo_contract_csv_v9_51.market_4_reserved.display = function(value)
  return "Market 4 Reserved: "..value
end

-- Dissect: Market 4 Reserved
nseindia_nsefo_contract_csv_v9_51.market_4_reserved.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Market 4 Reserved"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.market_4_reserved.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.market_4_reserved, buffer(offset, length), text, nseindia_nsefo_contract_csv_v9_51.market_4_reserved.display(text))
  end
  return index
end

-- Issue Start Date
nseindia_nsefo_contract_csv_v9_51.issue_start_date = {}

-- Issue Start Date ends at "|"
nseindia_nsefo_contract_csv_v9_51.issue_start_date.delimiter = "|"
-- Issue Start Date is a timestamp: Unit Seconds, Epoch Dos, on the clock of Asia/Kolkata, 9 digits of a fraction of its unit
nseindia_nsefo_contract_csv_v9_51.issue_start_date.digits = 9
nseindia_nsefo_contract_csv_v9_51.issue_start_date.signed = true
nseindia_nsefo_contract_csv_v9_51.issue_start_date.zone = nseindia_nsefo_contract_csv_v9_51.zones["Asia/Kolkata"]

-- Display: Issue Start Date
nseindia_nsefo_contract_csv_v9_51.issue_start_date.display = function(value)
  return "Issue Start Date: "..value
end

-- Dissect: Issue Start Date
nseindia_nsefo_contract_csv_v9_51.issue_start_date.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Issue Start Date"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.issue_start_date.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  if text == "0" then
    if parent ~= nil then
      parent:add(buffer(offset, length), "Issue Start Date: No Date")
    end
    return index
  end
  local wall, nanoseconds = nseindia_nsefo_contract_csv_v9_51.lines.dos(text, nseindia_nsefo_contract_csv_v9_51.issue_start_date.digits, nseindia_nsefo_contract_csv_v9_51.issue_start_date.signed)
  if wall == nil then
    return nil, "Issue Start Date \"" .. text .. "\" " .. nanoseconds
  end
  if parent ~= nil then
    local range = buffer(offset, length)
    -- its reading on the clock of Asia/Kolkata, and the UTC instant it is
    local value = os.date("!%Y-%m-%d %H:%M:%S", wall)
    if nanoseconds ~= 0 then
      value = value .. string.format(".%09d", nanoseconds)
    end
    value = value .. " Asia/Kolkata"
    local utc = nseindia_nsefo_contract_csv_v9_51.lines.instant(nseindia_nsefo_contract_csv_v9_51.issue_start_date.zone, wall)
    if utc == nil then
      parent:add(range, "Issue Start Date: " .. value .. ", outside the years its zone's offsets are written for")
    end
    if utc ~= nil then
      parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.issue_start_date, range, NSTime(utc, nanoseconds), nseindia_nsefo_contract_csv_v9_51.issue_start_date.display(value))
    end
  end
  return index
end

-- Interest Payment Date
nseindia_nsefo_contract_csv_v9_51.interest_payment_date = {}

-- Interest Payment Date ends at "|"
nseindia_nsefo_contract_csv_v9_51.interest_payment_date.delimiter = "|"
-- Interest Payment Date is a timestamp: Unit Seconds, Epoch Dos, on the clock of Asia/Kolkata, 9 digits of a fraction of its unit
nseindia_nsefo_contract_csv_v9_51.interest_payment_date.digits = 9
nseindia_nsefo_contract_csv_v9_51.interest_payment_date.signed = true
nseindia_nsefo_contract_csv_v9_51.interest_payment_date.zone = nseindia_nsefo_contract_csv_v9_51.zones["Asia/Kolkata"]

-- Display: Interest Payment Date
nseindia_nsefo_contract_csv_v9_51.interest_payment_date.display = function(value)
  return "Interest Payment Date: "..value
end

-- Dissect: Interest Payment Date
nseindia_nsefo_contract_csv_v9_51.interest_payment_date.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Interest Payment Date"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.interest_payment_date.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  if text == "0" then
    if parent ~= nil then
      parent:add(buffer(offset, length), "Interest Payment Date: No Date")
    end
    return index
  end
  local wall, nanoseconds = nseindia_nsefo_contract_csv_v9_51.lines.dos(text, nseindia_nsefo_contract_csv_v9_51.interest_payment_date.digits, nseindia_nsefo_contract_csv_v9_51.interest_payment_date.signed)
  if wall == nil then
    return nil, "Interest Payment Date \"" .. text .. "\" " .. nanoseconds
  end
  if parent ~= nil then
    local range = buffer(offset, length)
    -- its reading on the clock of Asia/Kolkata, and the UTC instant it is
    local value = os.date("!%Y-%m-%d %H:%M:%S", wall)
    if nanoseconds ~= 0 then
      value = value .. string.format(".%09d", nanoseconds)
    end
    value = value .. " Asia/Kolkata"
    local utc = nseindia_nsefo_contract_csv_v9_51.lines.instant(nseindia_nsefo_contract_csv_v9_51.interest_payment_date.zone, wall)
    if utc == nil then
      parent:add(range, "Interest Payment Date: " .. value .. ", outside the years its zone's offsets are written for")
    end
    if utc ~= nil then
      parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.interest_payment_date, range, NSTime(utc, nanoseconds), nseindia_nsefo_contract_csv_v9_51.interest_payment_date.display(value))
    end
  end
  return index
end

-- Issue Maturity Date
nseindia_nsefo_contract_csv_v9_51.issue_maturity_date = {}

-- Issue Maturity Date ends at "|"
nseindia_nsefo_contract_csv_v9_51.issue_maturity_date.delimiter = "|"
-- Issue Maturity Date is a timestamp: Unit Seconds, Epoch Dos, on the clock of Asia/Kolkata, 9 digits of a fraction of its unit
nseindia_nsefo_contract_csv_v9_51.issue_maturity_date.digits = 9
nseindia_nsefo_contract_csv_v9_51.issue_maturity_date.signed = true
nseindia_nsefo_contract_csv_v9_51.issue_maturity_date.zone = nseindia_nsefo_contract_csv_v9_51.zones["Asia/Kolkata"]

-- Display: Issue Maturity Date
nseindia_nsefo_contract_csv_v9_51.issue_maturity_date.display = function(value)
  return "Issue Maturity Date: "..value
end

-- Dissect: Issue Maturity Date
nseindia_nsefo_contract_csv_v9_51.issue_maturity_date.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Issue Maturity Date"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.issue_maturity_date.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  if text == "0" then
    if parent ~= nil then
      parent:add(buffer(offset, length), "Issue Maturity Date: No Date")
    end
    return index
  end
  local wall, nanoseconds = nseindia_nsefo_contract_csv_v9_51.lines.dos(text, nseindia_nsefo_contract_csv_v9_51.issue_maturity_date.digits, nseindia_nsefo_contract_csv_v9_51.issue_maturity_date.signed)
  if wall == nil then
    return nil, "Issue Maturity Date \"" .. text .. "\" " .. nanoseconds
  end
  if parent ~= nil then
    local range = buffer(offset, length)
    -- its reading on the clock of Asia/Kolkata, and the UTC instant it is
    local value = os.date("!%Y-%m-%d %H:%M:%S", wall)
    if nanoseconds ~= 0 then
      value = value .. string.format(".%09d", nanoseconds)
    end
    value = value .. " Asia/Kolkata"
    local utc = nseindia_nsefo_contract_csv_v9_51.lines.instant(nseindia_nsefo_contract_csv_v9_51.issue_maturity_date.zone, wall)
    if utc == nil then
      parent:add(range, "Issue Maturity Date: " .. value .. ", outside the years its zone's offsets are written for")
    end
    if utc ~= nil then
      parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.issue_maturity_date, range, NSTime(utc, nanoseconds), nseindia_nsefo_contract_csv_v9_51.issue_maturity_date.display(value))
    end
  end
  return index
end

-- Margin Percentage
nseindia_nsefo_contract_csv_v9_51.margin_percentage = {}

-- Margin Percentage ends at "|"
nseindia_nsefo_contract_csv_v9_51.margin_percentage.delimiter = "|"
-- Margin Percentage is an unsigned integer

-- Display: Margin Percentage
nseindia_nsefo_contract_csv_v9_51.margin_percentage.display = function(value)
  return "Margin Percentage: "..value
end

-- Dissect: Margin Percentage
nseindia_nsefo_contract_csv_v9_51.margin_percentage.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Margin Percentage"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.margin_percentage.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsefo_contract_csv_v9_51.lines.unsigned(text)
  if value == nil then
    return nil, "Margin Percentage \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.margin_percentage, buffer(offset, length), value, nseindia_nsefo_contract_csv_v9_51.margin_percentage.display(tostring(value)))
  end
  return index
end

-- Minimum Lot Quantity
nseindia_nsefo_contract_csv_v9_51.minimum_lot_quantity = {}

-- Minimum Lot Quantity ends at "|"
nseindia_nsefo_contract_csv_v9_51.minimum_lot_quantity.delimiter = "|"
-- Minimum Lot Quantity is an unsigned integer

-- Display: Minimum Lot Quantity
nseindia_nsefo_contract_csv_v9_51.minimum_lot_quantity.display = function(value)
  return "Minimum Lot Quantity: "..value
end

-- Dissect: Minimum Lot Quantity
nseindia_nsefo_contract_csv_v9_51.minimum_lot_quantity.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Minimum Lot Quantity"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.minimum_lot_quantity.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsefo_contract_csv_v9_51.lines.unsigned(text)
  if value == nil then
    return nil, "Minimum Lot Quantity \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.minimum_lot_quantity, buffer(offset, length), value, nseindia_nsefo_contract_csv_v9_51.minimum_lot_quantity.display(tostring(value)))
  end
  return index
end

-- Board Lot Quantity
nseindia_nsefo_contract_csv_v9_51.board_lot_quantity = {}

-- Board Lot Quantity ends at "|"
nseindia_nsefo_contract_csv_v9_51.board_lot_quantity.delimiter = "|"
-- Board Lot Quantity is an unsigned integer

-- Display: Board Lot Quantity
nseindia_nsefo_contract_csv_v9_51.board_lot_quantity.display = function(value)
  return "Board Lot Quantity: "..value
end

-- Dissect: Board Lot Quantity
nseindia_nsefo_contract_csv_v9_51.board_lot_quantity.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Board Lot Quantity"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.board_lot_quantity.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsefo_contract_csv_v9_51.lines.unsigned(text)
  if value == nil then
    return nil, "Board Lot Quantity \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.board_lot_quantity, buffer(offset, length), value, nseindia_nsefo_contract_csv_v9_51.board_lot_quantity.display(tostring(value)))
  end
  return index
end

-- Tick Size
nseindia_nsefo_contract_csv_v9_51.tick_size = {}

-- Tick Size ends at "|"
nseindia_nsefo_contract_csv_v9_51.tick_size.delimiter = "|"
-- Tick Size is a signed integer

-- Display: Tick Size
nseindia_nsefo_contract_csv_v9_51.tick_size.display = function(value)
  return "Tick Size: "..value
end

-- Dissect: Tick Size
nseindia_nsefo_contract_csv_v9_51.tick_size.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Tick Size"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.tick_size.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsefo_contract_csv_v9_51.lines.signed(text)
  if value == nil then
    return nil, "Tick Size \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.tick_size, buffer(offset, length), value, nseindia_nsefo_contract_csv_v9_51.tick_size.display(tostring(value)))
  end
  return index
end

-- Issued Capital
nseindia_nsefo_contract_csv_v9_51.issued_capital = {}

-- Issued Capital ends at "|"
nseindia_nsefo_contract_csv_v9_51.issued_capital.delimiter = "|"
-- Issued Capital is a decimal of Scale -0: 0 places, written with a power of ten
nseindia_nsefo_contract_csv_v9_51.issued_capital.places = 0

-- Display: Issued Capital
nseindia_nsefo_contract_csv_v9_51.issued_capital.display = function(value)
  return "Issued Capital: "..value
end

-- Dissect: Issued Capital
nseindia_nsefo_contract_csv_v9_51.issued_capital.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Issued Capital"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.issued_capital.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  local plain, unwritten = nseindia_nsefo_contract_csv_v9_51.lines.exponent(text)
  if plain == nil then
    return nil, "Issued Capital \"" .. text .. "\" " .. unwritten
  end
  local exact, failure = nseindia_nsefo_contract_csv_v9_51.lines.places(plain, nseindia_nsefo_contract_csv_v9_51.issued_capital.places)
  if exact == nil then
    return nil, "Issued Capital \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.issued_capital, buffer(offset, length), tonumber(text), nseindia_nsefo_contract_csv_v9_51.issued_capital.display(exact))
  end
  return index
end

-- Freeze Quantity
nseindia_nsefo_contract_csv_v9_51.freeze_quantity = {}

-- Freeze Quantity ends at "|"
nseindia_nsefo_contract_csv_v9_51.freeze_quantity.delimiter = "|"
-- Freeze Quantity is a decimal of Scale -0: 0 places, written with a power of ten
nseindia_nsefo_contract_csv_v9_51.freeze_quantity.places = 0

-- Display: Freeze Quantity
nseindia_nsefo_contract_csv_v9_51.freeze_quantity.display = function(value)
  return "Freeze Quantity: "..value
end

-- Dissect: Freeze Quantity
nseindia_nsefo_contract_csv_v9_51.freeze_quantity.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Freeze Quantity"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.freeze_quantity.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  local plain, unwritten = nseindia_nsefo_contract_csv_v9_51.lines.exponent(text)
  if plain == nil then
    return nil, "Freeze Quantity \"" .. text .. "\" " .. unwritten
  end
  local exact, failure = nseindia_nsefo_contract_csv_v9_51.lines.places(plain, nseindia_nsefo_contract_csv_v9_51.freeze_quantity.places)
  if exact == nil then
    return nil, "Freeze Quantity \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.freeze_quantity, buffer(offset, length), tonumber(text), nseindia_nsefo_contract_csv_v9_51.freeze_quantity.display(exact))
  end
  return index
end

-- Warning Quantity
nseindia_nsefo_contract_csv_v9_51.warning_quantity = {}

-- Warning Quantity ends at "|"
nseindia_nsefo_contract_csv_v9_51.warning_quantity.delimiter = "|"
-- Warning Quantity is an unsigned integer

-- Display: Warning Quantity
nseindia_nsefo_contract_csv_v9_51.warning_quantity.display = function(value)
  return "Warning Quantity: "..value
end

-- Dissect: Warning Quantity
nseindia_nsefo_contract_csv_v9_51.warning_quantity.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Warning Quantity"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.warning_quantity.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsefo_contract_csv_v9_51.lines.unsigned(text)
  if value == nil then
    return nil, "Warning Quantity \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.warning_quantity, buffer(offset, length), value, nseindia_nsefo_contract_csv_v9_51.warning_quantity.display(tostring(value)))
  end
  return index
end

-- Listing Date
nseindia_nsefo_contract_csv_v9_51.listing_date = {}

-- Listing Date ends at "|"
nseindia_nsefo_contract_csv_v9_51.listing_date.delimiter = "|"
-- Listing Date is a timestamp: Unit Seconds, Epoch Dos, on the clock of Asia/Kolkata, 9 digits of a fraction of its unit
nseindia_nsefo_contract_csv_v9_51.listing_date.digits = 9
nseindia_nsefo_contract_csv_v9_51.listing_date.signed = true
nseindia_nsefo_contract_csv_v9_51.listing_date.zone = nseindia_nsefo_contract_csv_v9_51.zones["Asia/Kolkata"]

-- Display: Listing Date
nseindia_nsefo_contract_csv_v9_51.listing_date.display = function(value)
  return "Listing Date: "..value
end

-- Dissect: Listing Date
nseindia_nsefo_contract_csv_v9_51.listing_date.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Listing Date"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.listing_date.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  if text == "0" then
    if parent ~= nil then
      parent:add(buffer(offset, length), "Listing Date: No Date")
    end
    return index
  end
  local wall, nanoseconds = nseindia_nsefo_contract_csv_v9_51.lines.dos(text, nseindia_nsefo_contract_csv_v9_51.listing_date.digits, nseindia_nsefo_contract_csv_v9_51.listing_date.signed)
  if wall == nil then
    return nil, "Listing Date \"" .. text .. "\" " .. nanoseconds
  end
  if parent ~= nil then
    local range = buffer(offset, length)
    -- its reading on the clock of Asia/Kolkata, and the UTC instant it is
    local value = os.date("!%Y-%m-%d %H:%M:%S", wall)
    if nanoseconds ~= 0 then
      value = value .. string.format(".%09d", nanoseconds)
    end
    value = value .. " Asia/Kolkata"
    local utc = nseindia_nsefo_contract_csv_v9_51.lines.instant(nseindia_nsefo_contract_csv_v9_51.listing_date.zone, wall)
    if utc == nil then
      parent:add(range, "Listing Date: " .. value .. ", outside the years its zone's offsets are written for")
    end
    if utc ~= nil then
      parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.listing_date, range, NSTime(utc, nanoseconds), nseindia_nsefo_contract_csv_v9_51.listing_date.display(value))
    end
  end
  return index
end

-- Expulsion Date
nseindia_nsefo_contract_csv_v9_51.expulsion_date = {}

-- Expulsion Date ends at "|"
nseindia_nsefo_contract_csv_v9_51.expulsion_date.delimiter = "|"
-- Expulsion Date is a timestamp: Unit Seconds, Epoch Dos, on the clock of Asia/Kolkata, 9 digits of a fraction of its unit
nseindia_nsefo_contract_csv_v9_51.expulsion_date.digits = 9
nseindia_nsefo_contract_csv_v9_51.expulsion_date.signed = true
nseindia_nsefo_contract_csv_v9_51.expulsion_date.zone = nseindia_nsefo_contract_csv_v9_51.zones["Asia/Kolkata"]

-- Display: Expulsion Date
nseindia_nsefo_contract_csv_v9_51.expulsion_date.display = function(value)
  return "Expulsion Date: "..value
end

-- Dissect: Expulsion Date
nseindia_nsefo_contract_csv_v9_51.expulsion_date.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Expulsion Date"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.expulsion_date.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  if text == "0" then
    if parent ~= nil then
      parent:add(buffer(offset, length), "Expulsion Date: No Date")
    end
    return index
  end
  local wall, nanoseconds = nseindia_nsefo_contract_csv_v9_51.lines.dos(text, nseindia_nsefo_contract_csv_v9_51.expulsion_date.digits, nseindia_nsefo_contract_csv_v9_51.expulsion_date.signed)
  if wall == nil then
    return nil, "Expulsion Date \"" .. text .. "\" " .. nanoseconds
  end
  if parent ~= nil then
    local range = buffer(offset, length)
    -- its reading on the clock of Asia/Kolkata, and the UTC instant it is
    local value = os.date("!%Y-%m-%d %H:%M:%S", wall)
    if nanoseconds ~= 0 then
      value = value .. string.format(".%09d", nanoseconds)
    end
    value = value .. " Asia/Kolkata"
    local utc = nseindia_nsefo_contract_csv_v9_51.lines.instant(nseindia_nsefo_contract_csv_v9_51.expulsion_date.zone, wall)
    if utc == nil then
      parent:add(range, "Expulsion Date: " .. value .. ", outside the years its zone's offsets are written for")
    end
    if utc ~= nil then
      parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.expulsion_date, range, NSTime(utc, nanoseconds), nseindia_nsefo_contract_csv_v9_51.expulsion_date.display(value))
    end
  end
  return index
end

-- Readmission Date
nseindia_nsefo_contract_csv_v9_51.readmission_date = {}

-- Readmission Date ends at "|"
nseindia_nsefo_contract_csv_v9_51.readmission_date.delimiter = "|"
-- Readmission Date is a timestamp: Unit Seconds, Epoch Dos, on the clock of Asia/Kolkata, 9 digits of a fraction of its unit
nseindia_nsefo_contract_csv_v9_51.readmission_date.digits = 9
nseindia_nsefo_contract_csv_v9_51.readmission_date.signed = true
nseindia_nsefo_contract_csv_v9_51.readmission_date.zone = nseindia_nsefo_contract_csv_v9_51.zones["Asia/Kolkata"]

-- Display: Readmission Date
nseindia_nsefo_contract_csv_v9_51.readmission_date.display = function(value)
  return "Readmission Date: "..value
end

-- Dissect: Readmission Date
nseindia_nsefo_contract_csv_v9_51.readmission_date.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Readmission Date"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.readmission_date.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  if text == "0" then
    if parent ~= nil then
      parent:add(buffer(offset, length), "Readmission Date: No Date")
    end
    return index
  end
  local wall, nanoseconds = nseindia_nsefo_contract_csv_v9_51.lines.dos(text, nseindia_nsefo_contract_csv_v9_51.readmission_date.digits, nseindia_nsefo_contract_csv_v9_51.readmission_date.signed)
  if wall == nil then
    return nil, "Readmission Date \"" .. text .. "\" " .. nanoseconds
  end
  if parent ~= nil then
    local range = buffer(offset, length)
    -- its reading on the clock of Asia/Kolkata, and the UTC instant it is
    local value = os.date("!%Y-%m-%d %H:%M:%S", wall)
    if nanoseconds ~= 0 then
      value = value .. string.format(".%09d", nanoseconds)
    end
    value = value .. " Asia/Kolkata"
    local utc = nseindia_nsefo_contract_csv_v9_51.lines.instant(nseindia_nsefo_contract_csv_v9_51.readmission_date.zone, wall)
    if utc == nil then
      parent:add(range, "Readmission Date: " .. value .. ", outside the years its zone's offsets are written for")
    end
    if utc ~= nil then
      parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.readmission_date, range, NSTime(utc, nanoseconds), nseindia_nsefo_contract_csv_v9_51.readmission_date.display(value))
    end
  end
  return index
end

-- Record Date
nseindia_nsefo_contract_csv_v9_51.record_date = {}

-- Record Date ends at "|"
nseindia_nsefo_contract_csv_v9_51.record_date.delimiter = "|"
-- Record Date is a timestamp: Unit Seconds, Epoch Dos, on the clock of Asia/Kolkata, 9 digits of a fraction of its unit
nseindia_nsefo_contract_csv_v9_51.record_date.digits = 9
nseindia_nsefo_contract_csv_v9_51.record_date.signed = true
nseindia_nsefo_contract_csv_v9_51.record_date.zone = nseindia_nsefo_contract_csv_v9_51.zones["Asia/Kolkata"]

-- Display: Record Date
nseindia_nsefo_contract_csv_v9_51.record_date.display = function(value)
  return "Record Date: "..value
end

-- Dissect: Record Date
nseindia_nsefo_contract_csv_v9_51.record_date.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Record Date"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.record_date.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  if text == "0" then
    if parent ~= nil then
      parent:add(buffer(offset, length), "Record Date: No Date")
    end
    return index
  end
  local wall, nanoseconds = nseindia_nsefo_contract_csv_v9_51.lines.dos(text, nseindia_nsefo_contract_csv_v9_51.record_date.digits, nseindia_nsefo_contract_csv_v9_51.record_date.signed)
  if wall == nil then
    return nil, "Record Date \"" .. text .. "\" " .. nanoseconds
  end
  if parent ~= nil then
    local range = buffer(offset, length)
    -- its reading on the clock of Asia/Kolkata, and the UTC instant it is
    local value = os.date("!%Y-%m-%d %H:%M:%S", wall)
    if nanoseconds ~= 0 then
      value = value .. string.format(".%09d", nanoseconds)
    end
    value = value .. " Asia/Kolkata"
    local utc = nseindia_nsefo_contract_csv_v9_51.lines.instant(nseindia_nsefo_contract_csv_v9_51.record_date.zone, wall)
    if utc == nil then
      parent:add(range, "Record Date: " .. value .. ", outside the years its zone's offsets are written for")
    end
    if utc ~= nil then
      parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.record_date, range, NSTime(utc, nanoseconds), nseindia_nsefo_contract_csv_v9_51.record_date.display(value))
    end
  end
  return index
end

-- No Delivery Start Date
nseindia_nsefo_contract_csv_v9_51.no_delivery_start_date = {}

-- No Delivery Start Date ends at "|"
nseindia_nsefo_contract_csv_v9_51.no_delivery_start_date.delimiter = "|"
-- No Delivery Start Date is a timestamp: Unit Seconds, Epoch Dos, on the clock of Asia/Kolkata, 9 digits of a fraction of its unit
nseindia_nsefo_contract_csv_v9_51.no_delivery_start_date.digits = 9
nseindia_nsefo_contract_csv_v9_51.no_delivery_start_date.signed = true
nseindia_nsefo_contract_csv_v9_51.no_delivery_start_date.zone = nseindia_nsefo_contract_csv_v9_51.zones["Asia/Kolkata"]

-- Display: No Delivery Start Date
nseindia_nsefo_contract_csv_v9_51.no_delivery_start_date.display = function(value)
  return "No Delivery Start Date: "..value
end

-- Dissect: No Delivery Start Date
nseindia_nsefo_contract_csv_v9_51.no_delivery_start_date.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before No Delivery Start Date"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.no_delivery_start_date.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  if text == "0" then
    if parent ~= nil then
      parent:add(buffer(offset, length), "No Delivery Start Date: No Date")
    end
    return index
  end
  local wall, nanoseconds = nseindia_nsefo_contract_csv_v9_51.lines.dos(text, nseindia_nsefo_contract_csv_v9_51.no_delivery_start_date.digits, nseindia_nsefo_contract_csv_v9_51.no_delivery_start_date.signed)
  if wall == nil then
    return nil, "No Delivery Start Date \"" .. text .. "\" " .. nanoseconds
  end
  if parent ~= nil then
    local range = buffer(offset, length)
    -- its reading on the clock of Asia/Kolkata, and the UTC instant it is
    local value = os.date("!%Y-%m-%d %H:%M:%S", wall)
    if nanoseconds ~= 0 then
      value = value .. string.format(".%09d", nanoseconds)
    end
    value = value .. " Asia/Kolkata"
    local utc = nseindia_nsefo_contract_csv_v9_51.lines.instant(nseindia_nsefo_contract_csv_v9_51.no_delivery_start_date.zone, wall)
    if utc == nil then
      parent:add(range, "No Delivery Start Date: " .. value .. ", outside the years its zone's offsets are written for")
    end
    if utc ~= nil then
      parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.no_delivery_start_date, range, NSTime(utc, nanoseconds), nseindia_nsefo_contract_csv_v9_51.no_delivery_start_date.display(value))
    end
  end
  return index
end

-- No Delivery End Date
nseindia_nsefo_contract_csv_v9_51.no_delivery_end_date = {}

-- No Delivery End Date ends at "|"
nseindia_nsefo_contract_csv_v9_51.no_delivery_end_date.delimiter = "|"
-- No Delivery End Date is a timestamp: Unit Seconds, Epoch Dos, on the clock of Asia/Kolkata, 9 digits of a fraction of its unit
nseindia_nsefo_contract_csv_v9_51.no_delivery_end_date.digits = 9
nseindia_nsefo_contract_csv_v9_51.no_delivery_end_date.signed = true
nseindia_nsefo_contract_csv_v9_51.no_delivery_end_date.zone = nseindia_nsefo_contract_csv_v9_51.zones["Asia/Kolkata"]

-- Display: No Delivery End Date
nseindia_nsefo_contract_csv_v9_51.no_delivery_end_date.display = function(value)
  return "No Delivery End Date: "..value
end

-- Dissect: No Delivery End Date
nseindia_nsefo_contract_csv_v9_51.no_delivery_end_date.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before No Delivery End Date"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.no_delivery_end_date.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  if text == "0" then
    if parent ~= nil then
      parent:add(buffer(offset, length), "No Delivery End Date: No Date")
    end
    return index
  end
  local wall, nanoseconds = nseindia_nsefo_contract_csv_v9_51.lines.dos(text, nseindia_nsefo_contract_csv_v9_51.no_delivery_end_date.digits, nseindia_nsefo_contract_csv_v9_51.no_delivery_end_date.signed)
  if wall == nil then
    return nil, "No Delivery End Date \"" .. text .. "\" " .. nanoseconds
  end
  if parent ~= nil then
    local range = buffer(offset, length)
    -- its reading on the clock of Asia/Kolkata, and the UTC instant it is
    local value = os.date("!%Y-%m-%d %H:%M:%S", wall)
    if nanoseconds ~= 0 then
      value = value .. string.format(".%09d", nanoseconds)
    end
    value = value .. " Asia/Kolkata"
    local utc = nseindia_nsefo_contract_csv_v9_51.lines.instant(nseindia_nsefo_contract_csv_v9_51.no_delivery_end_date.zone, wall)
    if utc == nil then
      parent:add(range, "No Delivery End Date: " .. value .. ", outside the years its zone's offsets are written for")
    end
    if utc ~= nil then
      parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.no_delivery_end_date, range, NSTime(utc, nanoseconds), nseindia_nsefo_contract_csv_v9_51.no_delivery_end_date.display(value))
    end
  end
  return index
end

-- Low Price Range
nseindia_nsefo_contract_csv_v9_51.low_price_range = {}

-- Low Price Range ends at "|"
nseindia_nsefo_contract_csv_v9_51.low_price_range.delimiter = "|"
-- Low Price Range is a signed integer

-- Display: Low Price Range
nseindia_nsefo_contract_csv_v9_51.low_price_range.display = function(value)
  return "Low Price Range: "..value
end

-- Dissect: Low Price Range
nseindia_nsefo_contract_csv_v9_51.low_price_range.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Low Price Range"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.low_price_range.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsefo_contract_csv_v9_51.lines.signed(text)
  if value == nil then
    return nil, "Low Price Range \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.low_price_range, buffer(offset, length), value, nseindia_nsefo_contract_csv_v9_51.low_price_range.display(tostring(value)))
  end
  return index
end

-- High Price Range
nseindia_nsefo_contract_csv_v9_51.high_price_range = {}

-- High Price Range ends at "|"
nseindia_nsefo_contract_csv_v9_51.high_price_range.delimiter = "|"
-- High Price Range is a signed integer

-- Display: High Price Range
nseindia_nsefo_contract_csv_v9_51.high_price_range.display = function(value)
  return "High Price Range: "..value
end

-- Dissect: High Price Range
nseindia_nsefo_contract_csv_v9_51.high_price_range.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before High Price Range"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.high_price_range.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsefo_contract_csv_v9_51.lines.signed(text)
  if value == nil then
    return nil, "High Price Range \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.high_price_range, buffer(offset, length), value, nseindia_nsefo_contract_csv_v9_51.high_price_range.display(tostring(value)))
  end
  return index
end

-- Ex Date
nseindia_nsefo_contract_csv_v9_51.ex_date = {}

-- Ex Date ends at "|"
nseindia_nsefo_contract_csv_v9_51.ex_date.delimiter = "|"
-- Ex Date is a timestamp: Unit Seconds, Epoch Dos, on the clock of Asia/Kolkata, 9 digits of a fraction of its unit
nseindia_nsefo_contract_csv_v9_51.ex_date.digits = 9
nseindia_nsefo_contract_csv_v9_51.ex_date.signed = true
nseindia_nsefo_contract_csv_v9_51.ex_date.zone = nseindia_nsefo_contract_csv_v9_51.zones["Asia/Kolkata"]

-- Display: Ex Date
nseindia_nsefo_contract_csv_v9_51.ex_date.display = function(value)
  return "Ex Date: "..value
end

-- Dissect: Ex Date
nseindia_nsefo_contract_csv_v9_51.ex_date.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Ex Date"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.ex_date.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  if text == "0" then
    if parent ~= nil then
      parent:add(buffer(offset, length), "Ex Date: No Date")
    end
    return index
  end
  local wall, nanoseconds = nseindia_nsefo_contract_csv_v9_51.lines.dos(text, nseindia_nsefo_contract_csv_v9_51.ex_date.digits, nseindia_nsefo_contract_csv_v9_51.ex_date.signed)
  if wall == nil then
    return nil, "Ex Date \"" .. text .. "\" " .. nanoseconds
  end
  if parent ~= nil then
    local range = buffer(offset, length)
    -- its reading on the clock of Asia/Kolkata, and the UTC instant it is
    local value = os.date("!%Y-%m-%d %H:%M:%S", wall)
    if nanoseconds ~= 0 then
      value = value .. string.format(".%09d", nanoseconds)
    end
    value = value .. " Asia/Kolkata"
    local utc = nseindia_nsefo_contract_csv_v9_51.lines.instant(nseindia_nsefo_contract_csv_v9_51.ex_date.zone, wall)
    if utc == nil then
      parent:add(range, "Ex Date: " .. value .. ", outside the years its zone's offsets are written for")
    end
    if utc ~= nil then
      parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.ex_date, range, NSTime(utc, nanoseconds), nseindia_nsefo_contract_csv_v9_51.ex_date.display(value))
    end
  end
  return index
end

-- Book Closure Start Date
nseindia_nsefo_contract_csv_v9_51.book_closure_start_date = {}

-- Book Closure Start Date ends at "|"
nseindia_nsefo_contract_csv_v9_51.book_closure_start_date.delimiter = "|"
-- Book Closure Start Date is a timestamp: Unit Seconds, Epoch Dos, on the clock of Asia/Kolkata, 9 digits of a fraction of its unit
nseindia_nsefo_contract_csv_v9_51.book_closure_start_date.digits = 9
nseindia_nsefo_contract_csv_v9_51.book_closure_start_date.signed = true
nseindia_nsefo_contract_csv_v9_51.book_closure_start_date.zone = nseindia_nsefo_contract_csv_v9_51.zones["Asia/Kolkata"]

-- Display: Book Closure Start Date
nseindia_nsefo_contract_csv_v9_51.book_closure_start_date.display = function(value)
  return "Book Closure Start Date: "..value
end

-- Dissect: Book Closure Start Date
nseindia_nsefo_contract_csv_v9_51.book_closure_start_date.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Book Closure Start Date"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.book_closure_start_date.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  if text == "0" then
    if parent ~= nil then
      parent:add(buffer(offset, length), "Book Closure Start Date: No Date")
    end
    return index
  end
  local wall, nanoseconds = nseindia_nsefo_contract_csv_v9_51.lines.dos(text, nseindia_nsefo_contract_csv_v9_51.book_closure_start_date.digits, nseindia_nsefo_contract_csv_v9_51.book_closure_start_date.signed)
  if wall == nil then
    return nil, "Book Closure Start Date \"" .. text .. "\" " .. nanoseconds
  end
  if parent ~= nil then
    local range = buffer(offset, length)
    -- its reading on the clock of Asia/Kolkata, and the UTC instant it is
    local value = os.date("!%Y-%m-%d %H:%M:%S", wall)
    if nanoseconds ~= 0 then
      value = value .. string.format(".%09d", nanoseconds)
    end
    value = value .. " Asia/Kolkata"
    local utc = nseindia_nsefo_contract_csv_v9_51.lines.instant(nseindia_nsefo_contract_csv_v9_51.book_closure_start_date.zone, wall)
    if utc == nil then
      parent:add(range, "Book Closure Start Date: " .. value .. ", outside the years its zone's offsets are written for")
    end
    if utc ~= nil then
      parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.book_closure_start_date, range, NSTime(utc, nanoseconds), nseindia_nsefo_contract_csv_v9_51.book_closure_start_date.display(value))
    end
  end
  return index
end

-- Book Closure End Date
nseindia_nsefo_contract_csv_v9_51.book_closure_end_date = {}

-- Book Closure End Date ends at "|"
nseindia_nsefo_contract_csv_v9_51.book_closure_end_date.delimiter = "|"
-- Book Closure End Date is a timestamp: Unit Seconds, Epoch Dos, on the clock of Asia/Kolkata, 9 digits of a fraction of its unit
nseindia_nsefo_contract_csv_v9_51.book_closure_end_date.digits = 9
nseindia_nsefo_contract_csv_v9_51.book_closure_end_date.signed = true
nseindia_nsefo_contract_csv_v9_51.book_closure_end_date.zone = nseindia_nsefo_contract_csv_v9_51.zones["Asia/Kolkata"]

-- Display: Book Closure End Date
nseindia_nsefo_contract_csv_v9_51.book_closure_end_date.display = function(value)
  return "Book Closure End Date: "..value
end

-- Dissect: Book Closure End Date
nseindia_nsefo_contract_csv_v9_51.book_closure_end_date.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Book Closure End Date"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.book_closure_end_date.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  if text == "0" then
    if parent ~= nil then
      parent:add(buffer(offset, length), "Book Closure End Date: No Date")
    end
    return index
  end
  local wall, nanoseconds = nseindia_nsefo_contract_csv_v9_51.lines.dos(text, nseindia_nsefo_contract_csv_v9_51.book_closure_end_date.digits, nseindia_nsefo_contract_csv_v9_51.book_closure_end_date.signed)
  if wall == nil then
    return nil, "Book Closure End Date \"" .. text .. "\" " .. nanoseconds
  end
  if parent ~= nil then
    local range = buffer(offset, length)
    -- its reading on the clock of Asia/Kolkata, and the UTC instant it is
    local value = os.date("!%Y-%m-%d %H:%M:%S", wall)
    if nanoseconds ~= 0 then
      value = value .. string.format(".%09d", nanoseconds)
    end
    value = value .. " Asia/Kolkata"
    local utc = nseindia_nsefo_contract_csv_v9_51.lines.instant(nseindia_nsefo_contract_csv_v9_51.book_closure_end_date.zone, wall)
    if utc == nil then
      parent:add(range, "Book Closure End Date: " .. value .. ", outside the years its zone's offsets are written for")
    end
    if utc ~= nil then
      parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.book_closure_end_date, range, NSTime(utc, nanoseconds), nseindia_nsefo_contract_csv_v9_51.book_closure_end_date.display(value))
    end
  end
  return index
end

-- Local LDB Update Date Time
nseindia_nsefo_contract_csv_v9_51.local_ldb_update_date_time = {}

-- Local LDB Update Date Time ends at "|"
nseindia_nsefo_contract_csv_v9_51.local_ldb_update_date_time.delimiter = "|"
-- Local LDB Update Date Time is a timestamp: Unit Seconds, Epoch Dos, on the clock of Asia/Kolkata, 9 digits of a fraction of its unit
nseindia_nsefo_contract_csv_v9_51.local_ldb_update_date_time.digits = 9
nseindia_nsefo_contract_csv_v9_51.local_ldb_update_date_time.signed = true
nseindia_nsefo_contract_csv_v9_51.local_ldb_update_date_time.zone = nseindia_nsefo_contract_csv_v9_51.zones["Asia/Kolkata"]

-- Display: Local LDB Update Date Time
nseindia_nsefo_contract_csv_v9_51.local_ldb_update_date_time.display = function(value)
  return "Local LDB Update Date Time: "..value
end

-- Dissect: Local LDB Update Date Time
nseindia_nsefo_contract_csv_v9_51.local_ldb_update_date_time.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Local LDB Update Date Time"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.local_ldb_update_date_time.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  local wall, nanoseconds = nseindia_nsefo_contract_csv_v9_51.lines.dos(text, nseindia_nsefo_contract_csv_v9_51.local_ldb_update_date_time.digits, nseindia_nsefo_contract_csv_v9_51.local_ldb_update_date_time.signed)
  if wall == nil then
    return nil, "Local LDB Update Date Time \"" .. text .. "\" " .. nanoseconds
  end
  if parent ~= nil then
    local range = buffer(offset, length)
    -- its reading on the clock of Asia/Kolkata, and the UTC instant it is
    local value = os.date("!%Y-%m-%d %H:%M:%S", wall)
    if nanoseconds ~= 0 then
      value = value .. string.format(".%09d", nanoseconds)
    end
    value = value .. " Asia/Kolkata"
    local utc = nseindia_nsefo_contract_csv_v9_51.lines.instant(nseindia_nsefo_contract_csv_v9_51.local_ldb_update_date_time.zone, wall)
    if utc == nil then
      parent:add(range, "Local LDB Update Date Time: " .. value .. ", outside the years its zone's offsets are written for")
    end
    if utc ~= nil then
      parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.local_ldb_update_date_time, range, NSTime(utc, nanoseconds), nseindia_nsefo_contract_csv_v9_51.local_ldb_update_date_time.display(value))
    end
  end
  return index
end

-- Exercise Start Date
nseindia_nsefo_contract_csv_v9_51.exercise_start_date = {}

-- Exercise Start Date ends at "|"
nseindia_nsefo_contract_csv_v9_51.exercise_start_date.delimiter = "|"
-- Exercise Start Date is a timestamp: Unit Seconds, Epoch Dos, on the clock of Asia/Kolkata, 9 digits of a fraction of its unit
nseindia_nsefo_contract_csv_v9_51.exercise_start_date.digits = 9
nseindia_nsefo_contract_csv_v9_51.exercise_start_date.signed = true
nseindia_nsefo_contract_csv_v9_51.exercise_start_date.zone = nseindia_nsefo_contract_csv_v9_51.zones["Asia/Kolkata"]

-- Display: Exercise Start Date
nseindia_nsefo_contract_csv_v9_51.exercise_start_date.display = function(value)
  return "Exercise Start Date: "..value
end

-- Dissect: Exercise Start Date
nseindia_nsefo_contract_csv_v9_51.exercise_start_date.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Exercise Start Date"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.exercise_start_date.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  if text == "0" then
    if parent ~= nil then
      parent:add(buffer(offset, length), "Exercise Start Date: No Date")
    end
    return index
  end
  local wall, nanoseconds = nseindia_nsefo_contract_csv_v9_51.lines.dos(text, nseindia_nsefo_contract_csv_v9_51.exercise_start_date.digits, nseindia_nsefo_contract_csv_v9_51.exercise_start_date.signed)
  if wall == nil then
    return nil, "Exercise Start Date \"" .. text .. "\" " .. nanoseconds
  end
  if parent ~= nil then
    local range = buffer(offset, length)
    -- its reading on the clock of Asia/Kolkata, and the UTC instant it is
    local value = os.date("!%Y-%m-%d %H:%M:%S", wall)
    if nanoseconds ~= 0 then
      value = value .. string.format(".%09d", nanoseconds)
    end
    value = value .. " Asia/Kolkata"
    local utc = nseindia_nsefo_contract_csv_v9_51.lines.instant(nseindia_nsefo_contract_csv_v9_51.exercise_start_date.zone, wall)
    if utc == nil then
      parent:add(range, "Exercise Start Date: " .. value .. ", outside the years its zone's offsets are written for")
    end
    if utc ~= nil then
      parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.exercise_start_date, range, NSTime(utc, nanoseconds), nseindia_nsefo_contract_csv_v9_51.exercise_start_date.display(value))
    end
  end
  return index
end

-- Exercise End Date
nseindia_nsefo_contract_csv_v9_51.exercise_end_date = {}

-- Exercise End Date ends at "|"
nseindia_nsefo_contract_csv_v9_51.exercise_end_date.delimiter = "|"
-- Exercise End Date is a timestamp: Unit Seconds, Epoch Dos, on the clock of Asia/Kolkata, 9 digits of a fraction of its unit
nseindia_nsefo_contract_csv_v9_51.exercise_end_date.digits = 9
nseindia_nsefo_contract_csv_v9_51.exercise_end_date.signed = true
nseindia_nsefo_contract_csv_v9_51.exercise_end_date.zone = nseindia_nsefo_contract_csv_v9_51.zones["Asia/Kolkata"]

-- Display: Exercise End Date
nseindia_nsefo_contract_csv_v9_51.exercise_end_date.display = function(value)
  return "Exercise End Date: "..value
end

-- Dissect: Exercise End Date
nseindia_nsefo_contract_csv_v9_51.exercise_end_date.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Exercise End Date"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.exercise_end_date.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  if text == "0" then
    if parent ~= nil then
      parent:add(buffer(offset, length), "Exercise End Date: No Date")
    end
    return index
  end
  local wall, nanoseconds = nseindia_nsefo_contract_csv_v9_51.lines.dos(text, nseindia_nsefo_contract_csv_v9_51.exercise_end_date.digits, nseindia_nsefo_contract_csv_v9_51.exercise_end_date.signed)
  if wall == nil then
    return nil, "Exercise End Date \"" .. text .. "\" " .. nanoseconds
  end
  if parent ~= nil then
    local range = buffer(offset, length)
    -- its reading on the clock of Asia/Kolkata, and the UTC instant it is
    local value = os.date("!%Y-%m-%d %H:%M:%S", wall)
    if nanoseconds ~= 0 then
      value = value .. string.format(".%09d", nanoseconds)
    end
    value = value .. " Asia/Kolkata"
    local utc = nseindia_nsefo_contract_csv_v9_51.lines.instant(nseindia_nsefo_contract_csv_v9_51.exercise_end_date.zone, wall)
    if utc == nil then
      parent:add(range, "Exercise End Date: " .. value .. ", outside the years its zone's offsets are written for")
    end
    if utc ~= nil then
      parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.exercise_end_date, range, NSTime(utc, nanoseconds), nseindia_nsefo_contract_csv_v9_51.exercise_end_date.display(value))
    end
  end
  return index
end

-- Ticker Selection
nseindia_nsefo_contract_csv_v9_51.ticker_selection = {}

-- Ticker Selection ends at "|"
nseindia_nsefo_contract_csv_v9_51.ticker_selection.delimiter = "|"
-- Ticker Selection is an unsigned integer

-- Display: Ticker Selection
nseindia_nsefo_contract_csv_v9_51.ticker_selection.display = function(value)
  return "Ticker Selection: "..value
end

-- Dissect: Ticker Selection
nseindia_nsefo_contract_csv_v9_51.ticker_selection.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Ticker Selection"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.ticker_selection.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsefo_contract_csv_v9_51.lines.unsigned(text)
  if value == nil then
    return nil, "Ticker Selection \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.ticker_selection, buffer(offset, length), value, nseindia_nsefo_contract_csv_v9_51.ticker_selection.display(tostring(value)))
  end
  return index
end

-- Old Token Number
nseindia_nsefo_contract_csv_v9_51.old_token_number = {}

-- Old Token Number ends at "|"
nseindia_nsefo_contract_csv_v9_51.old_token_number.delimiter = "|"
-- Old Token Number is an unsigned integer

-- Display: Old Token Number
nseindia_nsefo_contract_csv_v9_51.old_token_number.display = function(value)
  return "Old Token Number: "..value
end

-- Dissect: Old Token Number
nseindia_nsefo_contract_csv_v9_51.old_token_number.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Old Token Number"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.old_token_number.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsefo_contract_csv_v9_51.lines.unsigned(text)
  if value == nil then
    return nil, "Old Token Number \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.old_token_number, buffer(offset, length), value, nseindia_nsefo_contract_csv_v9_51.old_token_number.display(tostring(value)))
  end
  return index
end

-- Credit Rating
nseindia_nsefo_contract_csv_v9_51.credit_rating = {}

-- Credit Rating ends at "|"
nseindia_nsefo_contract_csv_v9_51.credit_rating.delimiter = "|"
-- Credit Rating is text in Ascii
nseindia_nsefo_contract_csv_v9_51.credit_rating.encoding = ENC_ASCII

-- Display: Credit Rating
nseindia_nsefo_contract_csv_v9_51.credit_rating.display = function(value)
  return "Credit Rating: "..value
end

-- Dissect: Credit Rating
nseindia_nsefo_contract_csv_v9_51.credit_rating.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Credit Rating"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.credit_rating.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.credit_rating, buffer(offset, length), text, nseindia_nsefo_contract_csv_v9_51.credit_rating.display(text))
  end
  return index
end

-- Name
nseindia_nsefo_contract_csv_v9_51.name = {}

-- Name ends at "|"
nseindia_nsefo_contract_csv_v9_51.name.delimiter = "|"
-- Name is text in Ascii
nseindia_nsefo_contract_csv_v9_51.name.encoding = ENC_ASCII

-- Display: Name
nseindia_nsefo_contract_csv_v9_51.name.display = function(value)
  return "Name: "..value
end

-- Dissect: Name
nseindia_nsefo_contract_csv_v9_51.name.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Name"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.name.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.name, buffer(offset, length), text, nseindia_nsefo_contract_csv_v9_51.name.display(text))
  end
  return index
end

-- EGM AGM
nseindia_nsefo_contract_csv_v9_51.egm_agm = {}

-- EGM AGM ends at "|"
nseindia_nsefo_contract_csv_v9_51.egm_agm.delimiter = "|"
-- EGM AGM is text in Ascii
nseindia_nsefo_contract_csv_v9_51.egm_agm.encoding = ENC_ASCII

-- Display: EGM AGM
nseindia_nsefo_contract_csv_v9_51.egm_agm.labels = {
  ["0"] = "EGM AGM: None (0)",
  ["1"] = "EGM AGM: Egm (1)",
  ["2"] = "EGM AGM: Agm (2)",
  ["3"] = "EGM AGM: Both (3)",
}

nseindia_nsefo_contract_csv_v9_51.egm_agm.display = function(value)
  return nseindia_nsefo_contract_csv_v9_51.egm_agm.labels[value] or "EGM AGM: Unknown("..value..")"
end

-- Dissect: EGM AGM
nseindia_nsefo_contract_csv_v9_51.egm_agm.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before EGM AGM"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.egm_agm.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.egm_agm, buffer(offset, length), text, nseindia_nsefo_contract_csv_v9_51.egm_agm.display(text))
  end
  return index
end

-- Interest Dividend
nseindia_nsefo_contract_csv_v9_51.interest_dividend = {}

-- Interest Dividend ends at "|"
nseindia_nsefo_contract_csv_v9_51.interest_dividend.delimiter = "|"
-- Interest Dividend is text in Ascii
nseindia_nsefo_contract_csv_v9_51.interest_dividend.encoding = ENC_ASCII

-- Display: Interest Dividend
nseindia_nsefo_contract_csv_v9_51.interest_dividend.labels = {
  ["0"] = "Interest Dividend: None (0)",
  ["1"] = "Interest Dividend: Interest (1)",
  ["2"] = "Interest Dividend: Dividend (2)",
}

nseindia_nsefo_contract_csv_v9_51.interest_dividend.display = function(value)
  return nseindia_nsefo_contract_csv_v9_51.interest_dividend.labels[value] or "Interest Dividend: Unknown("..value..")"
end

-- Dissect: Interest Dividend
nseindia_nsefo_contract_csv_v9_51.interest_dividend.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Interest Dividend"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.interest_dividend.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.interest_dividend, buffer(offset, length), text, nseindia_nsefo_contract_csv_v9_51.interest_dividend.display(text))
  end
  return index
end

-- Rights Bonus
nseindia_nsefo_contract_csv_v9_51.rights_bonus = {}

-- Rights Bonus ends at "|"
nseindia_nsefo_contract_csv_v9_51.rights_bonus.delimiter = "|"
-- Rights Bonus is text in Ascii
nseindia_nsefo_contract_csv_v9_51.rights_bonus.encoding = ENC_ASCII

-- Display: Rights Bonus
nseindia_nsefo_contract_csv_v9_51.rights_bonus.labels = {
  ["0"] = "Rights Bonus: None (0)",
  ["1"] = "Rights Bonus: Rights (1)",
  ["2"] = "Rights Bonus: Bonus (2)",
  ["3"] = "Rights Bonus: Both (3)",
}

nseindia_nsefo_contract_csv_v9_51.rights_bonus.display = function(value)
  return nseindia_nsefo_contract_csv_v9_51.rights_bonus.labels[value] or "Rights Bonus: Unknown("..value..")"
end

-- Dissect: Rights Bonus
nseindia_nsefo_contract_csv_v9_51.rights_bonus.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Rights Bonus"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.rights_bonus.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.rights_bonus, buffer(offset, length), text, nseindia_nsefo_contract_csv_v9_51.rights_bonus.display(text))
  end
  return index
end

-- MF AON
nseindia_nsefo_contract_csv_v9_51.mf_aon = {}

-- MF AON ends at "|"
nseindia_nsefo_contract_csv_v9_51.mf_aon.delimiter = "|"
-- MF AON is text in Ascii
nseindia_nsefo_contract_csv_v9_51.mf_aon.encoding = ENC_ASCII

-- Display: MF AON
nseindia_nsefo_contract_csv_v9_51.mf_aon.labels = {
  ["0"] = "MF AON: Not Allowed (0)",
  ["1"] = "MF AON: Mf (1)",
  ["2"] = "MF AON: Aon (2)",
  ["3"] = "MF AON: Both (3)",
}

nseindia_nsefo_contract_csv_v9_51.mf_aon.display = function(value)
  return nseindia_nsefo_contract_csv_v9_51.mf_aon.labels[value] or "MF AON: Unknown("..value..")"
end

-- Dissect: MF AON
nseindia_nsefo_contract_csv_v9_51.mf_aon.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before MF AON"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.mf_aon.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.mf_aon, buffer(offset, length), text, nseindia_nsefo_contract_csv_v9_51.mf_aon.display(text))
  end
  return index
end

-- Remarks
nseindia_nsefo_contract_csv_v9_51.remarks = {}

-- Remarks ends at "|"
nseindia_nsefo_contract_csv_v9_51.remarks.delimiter = "|"
-- Remarks is text in Ascii
nseindia_nsefo_contract_csv_v9_51.remarks.encoding = ENC_ASCII

-- Display: Remarks
nseindia_nsefo_contract_csv_v9_51.remarks.display = function(value)
  return "Remarks: "..value
end

-- Dissect: Remarks
nseindia_nsefo_contract_csv_v9_51.remarks.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Remarks"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.remarks.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.remarks, buffer(offset, length), text, nseindia_nsefo_contract_csv_v9_51.remarks.display(text))
  end
  return index
end

-- Ex Style
nseindia_nsefo_contract_csv_v9_51.ex_style = {}

-- Ex Style ends at "|"
nseindia_nsefo_contract_csv_v9_51.ex_style.delimiter = "|"
-- Ex Style is text in Ascii
nseindia_nsefo_contract_csv_v9_51.ex_style.encoding = ENC_ASCII

-- Display: Ex Style
nseindia_nsefo_contract_csv_v9_51.ex_style.labels = {
  ["A"] = "Ex Style: American (A)",
  ["E"] = "Ex Style: European (E)",
}

nseindia_nsefo_contract_csv_v9_51.ex_style.display = function(value)
  return nseindia_nsefo_contract_csv_v9_51.ex_style.labels[value] or "Ex Style: Unknown("..value..")"
end

-- Dissect: Ex Style
nseindia_nsefo_contract_csv_v9_51.ex_style.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Ex Style"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.ex_style.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.ex_style, buffer(offset, length), text, nseindia_nsefo_contract_csv_v9_51.ex_style.display(text))
  end
  return index
end

-- Ex Allowed
nseindia_nsefo_contract_csv_v9_51.ex_allowed = {}

-- Ex Allowed ends at "|"
nseindia_nsefo_contract_csv_v9_51.ex_allowed.delimiter = "|"
-- Ex Allowed is text in Ascii
nseindia_nsefo_contract_csv_v9_51.ex_allowed.encoding = ENC_ASCII

-- Display: Ex Allowed
nseindia_nsefo_contract_csv_v9_51.ex_allowed.labels = {
  ["Y"] = "Ex Allowed: Yes (Y)",
  ["N"] = "Ex Allowed: No (N)",
}

nseindia_nsefo_contract_csv_v9_51.ex_allowed.display = function(value)
  return nseindia_nsefo_contract_csv_v9_51.ex_allowed.labels[value] or "Ex Allowed: Unknown("..value..")"
end

-- Dissect: Ex Allowed
nseindia_nsefo_contract_csv_v9_51.ex_allowed.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Ex Allowed"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.ex_allowed.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.ex_allowed, buffer(offset, length), text, nseindia_nsefo_contract_csv_v9_51.ex_allowed.display(text))
  end
  return index
end

-- Ex Rejection Allowed
nseindia_nsefo_contract_csv_v9_51.ex_rejection_allowed = {}

-- Ex Rejection Allowed ends at "|"
nseindia_nsefo_contract_csv_v9_51.ex_rejection_allowed.delimiter = "|"
-- Ex Rejection Allowed is text in Ascii
nseindia_nsefo_contract_csv_v9_51.ex_rejection_allowed.encoding = ENC_ASCII

-- Display: Ex Rejection Allowed
nseindia_nsefo_contract_csv_v9_51.ex_rejection_allowed.labels = {
  ["Y"] = "Ex Rejection Allowed: Yes (Y)",
  ["N"] = "Ex Rejection Allowed: No (N)",
}

nseindia_nsefo_contract_csv_v9_51.ex_rejection_allowed.display = function(value)
  return nseindia_nsefo_contract_csv_v9_51.ex_rejection_allowed.labels[value] or "Ex Rejection Allowed: Unknown("..value..")"
end

-- Dissect: Ex Rejection Allowed
nseindia_nsefo_contract_csv_v9_51.ex_rejection_allowed.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Ex Rejection Allowed"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.ex_rejection_allowed.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.ex_rejection_allowed, buffer(offset, length), text, nseindia_nsefo_contract_csv_v9_51.ex_rejection_allowed.display(text))
  end
  return index
end

-- PL Allowed
nseindia_nsefo_contract_csv_v9_51.pl_allowed = {}

-- PL Allowed ends at "|"
nseindia_nsefo_contract_csv_v9_51.pl_allowed.delimiter = "|"
-- PL Allowed is text in Ascii
nseindia_nsefo_contract_csv_v9_51.pl_allowed.encoding = ENC_ASCII

-- Display: PL Allowed
nseindia_nsefo_contract_csv_v9_51.pl_allowed.labels = {
  ["Y"] = "PL Allowed: Yes (Y)",
  ["N"] = "PL Allowed: No (N)",
}

nseindia_nsefo_contract_csv_v9_51.pl_allowed.display = function(value)
  return nseindia_nsefo_contract_csv_v9_51.pl_allowed.labels[value] or "PL Allowed: Unknown("..value..")"
end

-- Dissect: PL Allowed
nseindia_nsefo_contract_csv_v9_51.pl_allowed.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before PL Allowed"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.pl_allowed.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.pl_allowed, buffer(offset, length), text, nseindia_nsefo_contract_csv_v9_51.pl_allowed.display(text))
  end
  return index
end

-- Settlement Indicator
nseindia_nsefo_contract_csv_v9_51.settlement_indicator = {}

-- Settlement Indicator ends at "|"
nseindia_nsefo_contract_csv_v9_51.settlement_indicator.delimiter = "|"
-- Settlement Indicator is text in Ascii
nseindia_nsefo_contract_csv_v9_51.settlement_indicator.encoding = ENC_ASCII

-- Display: Settlement Indicator
nseindia_nsefo_contract_csv_v9_51.settlement_indicator.labels = {
  ["C"] = "Settlement Indicator: Cash (C)",
  ["P"] = "Settlement Indicator: Physical (P)",
}

nseindia_nsefo_contract_csv_v9_51.settlement_indicator.display = function(value)
  return nseindia_nsefo_contract_csv_v9_51.settlement_indicator.labels[value] or "Settlement Indicator: Unknown("..value..")"
end

-- Dissect: Settlement Indicator
nseindia_nsefo_contract_csv_v9_51.settlement_indicator.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    -- the line stops before it: optional, it has no value
    return offset
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.settlement_indicator.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  if text == "" then
    if parent ~= nil then
      parent:add(buffer(offset, length), "Settlement Indicator: Not Stated")
    end
    return index
  end
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.settlement_indicator, buffer(offset, length), text, nseindia_nsefo_contract_csv_v9_51.settlement_indicator.display(text))
  end
  return index
end

-- Is Corporate Adjusted
nseindia_nsefo_contract_csv_v9_51.is_corporate_adjusted = {}

-- Is Corporate Adjusted ends at "|"
nseindia_nsefo_contract_csv_v9_51.is_corporate_adjusted.delimiter = "|"
-- Is Corporate Adjusted is text in Ascii
nseindia_nsefo_contract_csv_v9_51.is_corporate_adjusted.encoding = ENC_ASCII

-- Display: Is Corporate Adjusted
nseindia_nsefo_contract_csv_v9_51.is_corporate_adjusted.labels = {
  ["Y"] = "Is Corporate Adjusted: Yes (Y)",
  ["N"] = "Is Corporate Adjusted: No (N)",
}

nseindia_nsefo_contract_csv_v9_51.is_corporate_adjusted.display = function(value)
  return nseindia_nsefo_contract_csv_v9_51.is_corporate_adjusted.labels[value] or "Is Corporate Adjusted: Unknown("..value..")"
end

-- Dissect: Is Corporate Adjusted
nseindia_nsefo_contract_csv_v9_51.is_corporate_adjusted.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Is Corporate Adjusted"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.is_corporate_adjusted.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.is_corporate_adjusted, buffer(offset, length), text, nseindia_nsefo_contract_csv_v9_51.is_corporate_adjusted.display(text))
  end
  return index
end

-- Symbol For Asset
nseindia_nsefo_contract_csv_v9_51.symbol_for_asset = {}

-- Symbol For Asset ends at "|"
nseindia_nsefo_contract_csv_v9_51.symbol_for_asset.delimiter = "|"
-- Symbol For Asset is text in Ascii
nseindia_nsefo_contract_csv_v9_51.symbol_for_asset.encoding = ENC_ASCII

-- Display: Symbol For Asset
nseindia_nsefo_contract_csv_v9_51.symbol_for_asset.display = function(value)
  return "Symbol For Asset: "..value
end

-- Dissect: Symbol For Asset
nseindia_nsefo_contract_csv_v9_51.symbol_for_asset.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    -- the line stops before it: optional, it has no value
    return offset
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.symbol_for_asset.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  if text == "" then
    if parent ~= nil then
      parent:add(buffer(offset, length), "Symbol For Asset: No Asset")
    end
    return index
  end
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.symbol_for_asset, buffer(offset, length), text, nseindia_nsefo_contract_csv_v9_51.symbol_for_asset.display(text))
  end
  return index
end

-- Instrument Of Asset
nseindia_nsefo_contract_csv_v9_51.instrument_of_asset = {}

-- Instrument Of Asset ends at "|"
nseindia_nsefo_contract_csv_v9_51.instrument_of_asset.delimiter = "|"
-- Instrument Of Asset is text in Ascii
nseindia_nsefo_contract_csv_v9_51.instrument_of_asset.encoding = ENC_ASCII

-- Display: Instrument Of Asset
nseindia_nsefo_contract_csv_v9_51.instrument_of_asset.display = function(value)
  return "Instrument Of Asset: "..value
end

-- Dissect: Instrument Of Asset
nseindia_nsefo_contract_csv_v9_51.instrument_of_asset.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Instrument Of Asset"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.instrument_of_asset.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.instrument_of_asset, buffer(offset, length), text, nseindia_nsefo_contract_csv_v9_51.instrument_of_asset.display(text))
  end
  return index
end

-- Base Price
nseindia_nsefo_contract_csv_v9_51.base_price = {}

-- Base Price ends at "|"
nseindia_nsefo_contract_csv_v9_51.base_price.delimiter = "|"
-- Base Price is a signed integer

-- Display: Base Price
nseindia_nsefo_contract_csv_v9_51.base_price.display = function(value)
  return "Base Price: "..value
end

-- Dissect: Base Price
nseindia_nsefo_contract_csv_v9_51.base_price.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Base Price"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.base_price.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsefo_contract_csv_v9_51.lines.signed(text)
  if value == nil then
    return nil, "Base Price \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.base_price, buffer(offset, length), value, nseindia_nsefo_contract_csv_v9_51.base_price.display(tostring(value)))
  end
  return index
end

-- Delete Flag
nseindia_nsefo_contract_csv_v9_51.delete_flag = {}

-- Delete Flag ends at "|"
nseindia_nsefo_contract_csv_v9_51.delete_flag.delimiter = "|"
-- Delete Flag is text in Ascii
nseindia_nsefo_contract_csv_v9_51.delete_flag.encoding = ENC_ASCII

-- Display: Delete Flag
nseindia_nsefo_contract_csv_v9_51.delete_flag.labels = {
  ["N"] = "Delete Flag: Active (N)",
  ["Y"] = "Delete Flag: Deleted (Y)",
}

nseindia_nsefo_contract_csv_v9_51.delete_flag.display = function(value)
  return nseindia_nsefo_contract_csv_v9_51.delete_flag.labels[value] or "Delete Flag: Unknown("..value..")"
end

-- Dissect: Delete Flag
nseindia_nsefo_contract_csv_v9_51.delete_flag.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contract_csv_v9_51.lines.current then
    return nil, "the line stops before Delete Flag"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contract_csv_v9_51.lines.scan(offset, nseindia_nsefo_contract_csv_v9_51.delete_flag.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contract_csv_v9_51.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.delete_flag, buffer(offset, length), text, nseindia_nsefo_contract_csv_v9_51.delete_flag.display(text))
  end
  return index
end


-----------------------------------------------------------------------
-- Protocol Records
-----------------------------------------------------------------------

-- Contract File Header
nseindia_nsefo_contract_csv_v9_51.record_contract_file_header = {}

-- The delimiter every field of Contract File Header ends at, which its line is split at
nseindia_nsefo_contract_csv_v9_51.record_contract_file_header.delimiter = "|"

-- Dissect Fields: Contract File Header
-- Split: every field of Contract File Header ends at "|" and none is quoted, so its line is split once and each field handed its range
nseindia_nsefo_contract_csv_v9_51.record_contract_file_header.fields = function(buffer, offset, packet, parent)
  local starts, lengths = nseindia_nsefo_contract_csv_v9_51.lines.split(offset, nseindia_nsefo_contract_csv_v9_51.record_contract_file_header.delimiter)
  -- its line ends with a delimiter after its last field, which splits off an empty field 3
  if #starts ~= 3 or lengths[3] ~= 0 then
    return nil, "Contract File Header: the line has " .. #starts .. " fields, its layout 2 and a delimiter"
  end
  local index = nil
  local failure = nil

  -- Market String: field 1
  index, failure = nseindia_nsefo_contract_csv_v9_51.market_string.dissect(buffer, starts[1], packet, parent, lengths[1])
  if failure ~= nil then
    return nil, failure
  end

  -- Version Number: field 2
  index, failure = nseindia_nsefo_contract_csv_v9_51.version_number.dissect(buffer, starts[2], packet, parent, lengths[2])
  if failure ~= nil then
    return nil, failure
  end

  return #nseindia_nsefo_contract_csv_v9_51.lines.current + 1
end

-- Dissect: Contract File Header
nseindia_nsefo_contract_csv_v9_51.record_contract_file_header.dissect = function(buffer, offset, packet, parent)
  local element = parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.record_contract_file_header, buffer(), "Contract File Header", "Contract File Header")
  return nseindia_nsefo_contract_csv_v9_51.record_contract_file_header.fields(buffer, offset, packet, element)
end

-- Contract
nseindia_nsefo_contract_csv_v9_51.record_contract = {}

-- The delimiter every field of Contract ends at, which its line is split at
nseindia_nsefo_contract_csv_v9_51.record_contract.delimiter = "|"

-- Dissect Fields: Contract
-- Split: every field of Contract ends at "|" and none is quoted, so its line is split once and each field handed its range
nseindia_nsefo_contract_csv_v9_51.record_contract.fields = function(buffer, offset, packet, parent)
  local starts, lengths = nseindia_nsefo_contract_csv_v9_51.lines.split(offset, nseindia_nsefo_contract_csv_v9_51.record_contract.delimiter)
  if #starts > 69 then
    return nil, "Contract: the line has " .. #starts .. " fields, its layout 69"
  end
  local index = nil
  local failure = nil

  -- Token: field 1
  index, failure = nseindia_nsefo_contract_csv_v9_51.token.dissect(buffer, starts[1], packet, parent, lengths[1])
  if failure ~= nil then
    return nil, failure
  end

  -- Asset Token: field 2
  index, failure = nseindia_nsefo_contract_csv_v9_51.asset_token.dissect(buffer, starts[2], packet, parent, lengths[2])
  if failure ~= nil then
    return nil, failure
  end

  -- Instrument Name: field 3
  index, failure = nseindia_nsefo_contract_csv_v9_51.instrument_name.dissect(buffer, starts[3], packet, parent, lengths[3])
  if failure ~= nil then
    return nil, failure
  end

  -- Symbol: field 4
  index, failure = nseindia_nsefo_contract_csv_v9_51.symbol.dissect(buffer, starts[4], packet, parent, lengths[4])
  if failure ~= nil then
    return nil, failure
  end

  -- Series: field 5
  index, failure = nseindia_nsefo_contract_csv_v9_51.series.dissect(buffer, starts[5], packet, parent, lengths[5])
  if failure ~= nil then
    return nil, failure
  end

  -- Reserved 1: field 6
  index, failure = nseindia_nsefo_contract_csv_v9_51.reserved_1.dissect(buffer, starts[6], packet, parent, lengths[6])
  if failure ~= nil then
    return nil, failure
  end

  -- Expiry Date: field 7
  index, failure = nseindia_nsefo_contract_csv_v9_51.expiry_date.dissect(buffer, starts[7], packet, parent, lengths[7])
  if failure ~= nil then
    return nil, failure
  end

  -- Strike Price: field 8
  index, failure = nseindia_nsefo_contract_csv_v9_51.strike_price.dissect(buffer, starts[8], packet, parent, lengths[8])
  if failure ~= nil then
    return nil, failure
  end

  -- Option Type: field 9
  index, failure = nseindia_nsefo_contract_csv_v9_51.option_type.dissect(buffer, starts[9], packet, parent, lengths[9])
  if failure ~= nil then
    return nil, failure
  end

  -- Category: field 10
  index, failure = nseindia_nsefo_contract_csv_v9_51.category.dissect(buffer, starts[10], packet, parent, lengths[10])
  if failure ~= nil then
    return nil, failure
  end

  -- CA Level: field 11
  index, failure = nseindia_nsefo_contract_csv_v9_51.ca_level.dissect(buffer, starts[11], packet, parent, lengths[11])
  if failure ~= nil then
    return nil, failure
  end

  -- Reserved Identifier: field 12
  index, failure = nseindia_nsefo_contract_csv_v9_51.reserved_identifier.dissect(buffer, starts[12], packet, parent, lengths[12])
  if failure ~= nil then
    return nil, failure
  end

  -- Permitted To Trade: field 13
  index, failure = nseindia_nsefo_contract_csv_v9_51.permitted_to_trade.dissect(buffer, starts[13], packet, parent, lengths[13])
  if failure ~= nil then
    return nil, failure
  end

  -- Issue Rate: field 14
  index, failure = nseindia_nsefo_contract_csv_v9_51.issue_rate.dissect(buffer, starts[14], packet, parent, lengths[14])
  if failure ~= nil then
    return nil, failure
  end

  -- Market 1 Status: field 15
  index, failure = nseindia_nsefo_contract_csv_v9_51.market_1_status.dissect(buffer, starts[15], packet, parent, lengths[15])
  if failure ~= nil then
    return nil, failure
  end

  -- Market 1 Eligibility: field 16
  index, failure = nseindia_nsefo_contract_csv_v9_51.market_1_eligibility.dissect(buffer, starts[16], packet, parent, lengths[16])
  if failure ~= nil then
    return nil, failure
  end

  -- Market 1 Reserved: field 17
  index, failure = nseindia_nsefo_contract_csv_v9_51.market_1_reserved.dissect(buffer, starts[17], packet, parent, lengths[17])
  if failure ~= nil then
    return nil, failure
  end

  -- Market 2 Status: field 18
  index, failure = nseindia_nsefo_contract_csv_v9_51.market_2_status.dissect(buffer, starts[18], packet, parent, lengths[18])
  if failure ~= nil then
    return nil, failure
  end

  -- Market 2 Eligibility: field 19
  index, failure = nseindia_nsefo_contract_csv_v9_51.market_2_eligibility.dissect(buffer, starts[19], packet, parent, lengths[19])
  if failure ~= nil then
    return nil, failure
  end

  -- Market 2 Reserved: field 20
  index, failure = nseindia_nsefo_contract_csv_v9_51.market_2_reserved.dissect(buffer, starts[20], packet, parent, lengths[20])
  if failure ~= nil then
    return nil, failure
  end

  -- Market 3 Status: field 21
  index, failure = nseindia_nsefo_contract_csv_v9_51.market_3_status.dissect(buffer, starts[21], packet, parent, lengths[21])
  if failure ~= nil then
    return nil, failure
  end

  -- Market 3 Eligibility: field 22
  index, failure = nseindia_nsefo_contract_csv_v9_51.market_3_eligibility.dissect(buffer, starts[22], packet, parent, lengths[22])
  if failure ~= nil then
    return nil, failure
  end

  -- Market 3 Reserved: field 23
  index, failure = nseindia_nsefo_contract_csv_v9_51.market_3_reserved.dissect(buffer, starts[23], packet, parent, lengths[23])
  if failure ~= nil then
    return nil, failure
  end

  -- Market 4 Status: field 24
  index, failure = nseindia_nsefo_contract_csv_v9_51.market_4_status.dissect(buffer, starts[24], packet, parent, lengths[24])
  if failure ~= nil then
    return nil, failure
  end

  -- Market 4 Eligibility: field 25
  index, failure = nseindia_nsefo_contract_csv_v9_51.market_4_eligibility.dissect(buffer, starts[25], packet, parent, lengths[25])
  if failure ~= nil then
    return nil, failure
  end

  -- Market 4 Reserved: field 26
  index, failure = nseindia_nsefo_contract_csv_v9_51.market_4_reserved.dissect(buffer, starts[26], packet, parent, lengths[26])
  if failure ~= nil then
    return nil, failure
  end

  -- Issue Start Date: field 27
  index, failure = nseindia_nsefo_contract_csv_v9_51.issue_start_date.dissect(buffer, starts[27], packet, parent, lengths[27])
  if failure ~= nil then
    return nil, failure
  end

  -- Interest Payment Date: field 28
  index, failure = nseindia_nsefo_contract_csv_v9_51.interest_payment_date.dissect(buffer, starts[28], packet, parent, lengths[28])
  if failure ~= nil then
    return nil, failure
  end

  -- Issue Maturity Date: field 29
  index, failure = nseindia_nsefo_contract_csv_v9_51.issue_maturity_date.dissect(buffer, starts[29], packet, parent, lengths[29])
  if failure ~= nil then
    return nil, failure
  end

  -- Margin Percentage: field 30
  index, failure = nseindia_nsefo_contract_csv_v9_51.margin_percentage.dissect(buffer, starts[30], packet, parent, lengths[30])
  if failure ~= nil then
    return nil, failure
  end

  -- Minimum Lot Quantity: field 31
  index, failure = nseindia_nsefo_contract_csv_v9_51.minimum_lot_quantity.dissect(buffer, starts[31], packet, parent, lengths[31])
  if failure ~= nil then
    return nil, failure
  end

  -- Board Lot Quantity: field 32
  index, failure = nseindia_nsefo_contract_csv_v9_51.board_lot_quantity.dissect(buffer, starts[32], packet, parent, lengths[32])
  if failure ~= nil then
    return nil, failure
  end

  -- Tick Size: field 33
  index, failure = nseindia_nsefo_contract_csv_v9_51.tick_size.dissect(buffer, starts[33], packet, parent, lengths[33])
  if failure ~= nil then
    return nil, failure
  end

  -- Issued Capital: field 34
  index, failure = nseindia_nsefo_contract_csv_v9_51.issued_capital.dissect(buffer, starts[34], packet, parent, lengths[34])
  if failure ~= nil then
    return nil, failure
  end

  -- Freeze Quantity: field 35
  index, failure = nseindia_nsefo_contract_csv_v9_51.freeze_quantity.dissect(buffer, starts[35], packet, parent, lengths[35])
  if failure ~= nil then
    return nil, failure
  end

  -- Warning Quantity: field 36
  index, failure = nseindia_nsefo_contract_csv_v9_51.warning_quantity.dissect(buffer, starts[36], packet, parent, lengths[36])
  if failure ~= nil then
    return nil, failure
  end

  -- Listing Date: field 37
  index, failure = nseindia_nsefo_contract_csv_v9_51.listing_date.dissect(buffer, starts[37], packet, parent, lengths[37])
  if failure ~= nil then
    return nil, failure
  end

  -- Expulsion Date: field 38
  index, failure = nseindia_nsefo_contract_csv_v9_51.expulsion_date.dissect(buffer, starts[38], packet, parent, lengths[38])
  if failure ~= nil then
    return nil, failure
  end

  -- Readmission Date: field 39
  index, failure = nseindia_nsefo_contract_csv_v9_51.readmission_date.dissect(buffer, starts[39], packet, parent, lengths[39])
  if failure ~= nil then
    return nil, failure
  end

  -- Record Date: field 40
  index, failure = nseindia_nsefo_contract_csv_v9_51.record_date.dissect(buffer, starts[40], packet, parent, lengths[40])
  if failure ~= nil then
    return nil, failure
  end

  -- No Delivery Start Date: field 41
  index, failure = nseindia_nsefo_contract_csv_v9_51.no_delivery_start_date.dissect(buffer, starts[41], packet, parent, lengths[41])
  if failure ~= nil then
    return nil, failure
  end

  -- No Delivery End Date: field 42
  index, failure = nseindia_nsefo_contract_csv_v9_51.no_delivery_end_date.dissect(buffer, starts[42], packet, parent, lengths[42])
  if failure ~= nil then
    return nil, failure
  end

  -- Low Price Range: field 43
  index, failure = nseindia_nsefo_contract_csv_v9_51.low_price_range.dissect(buffer, starts[43], packet, parent, lengths[43])
  if failure ~= nil then
    return nil, failure
  end

  -- High Price Range: field 44
  index, failure = nseindia_nsefo_contract_csv_v9_51.high_price_range.dissect(buffer, starts[44], packet, parent, lengths[44])
  if failure ~= nil then
    return nil, failure
  end

  -- Ex Date: field 45
  index, failure = nseindia_nsefo_contract_csv_v9_51.ex_date.dissect(buffer, starts[45], packet, parent, lengths[45])
  if failure ~= nil then
    return nil, failure
  end

  -- Book Closure Start Date: field 46
  index, failure = nseindia_nsefo_contract_csv_v9_51.book_closure_start_date.dissect(buffer, starts[46], packet, parent, lengths[46])
  if failure ~= nil then
    return nil, failure
  end

  -- Book Closure End Date: field 47
  index, failure = nseindia_nsefo_contract_csv_v9_51.book_closure_end_date.dissect(buffer, starts[47], packet, parent, lengths[47])
  if failure ~= nil then
    return nil, failure
  end

  -- Local LDB Update Date Time: field 48
  index, failure = nseindia_nsefo_contract_csv_v9_51.local_ldb_update_date_time.dissect(buffer, starts[48], packet, parent, lengths[48])
  if failure ~= nil then
    return nil, failure
  end

  -- Exercise Start Date: field 49
  index, failure = nseindia_nsefo_contract_csv_v9_51.exercise_start_date.dissect(buffer, starts[49], packet, parent, lengths[49])
  if failure ~= nil then
    return nil, failure
  end

  -- Exercise End Date: field 50
  index, failure = nseindia_nsefo_contract_csv_v9_51.exercise_end_date.dissect(buffer, starts[50], packet, parent, lengths[50])
  if failure ~= nil then
    return nil, failure
  end

  -- Ticker Selection: field 51
  index, failure = nseindia_nsefo_contract_csv_v9_51.ticker_selection.dissect(buffer, starts[51], packet, parent, lengths[51])
  if failure ~= nil then
    return nil, failure
  end

  -- Old Token Number: field 52
  index, failure = nseindia_nsefo_contract_csv_v9_51.old_token_number.dissect(buffer, starts[52], packet, parent, lengths[52])
  if failure ~= nil then
    return nil, failure
  end

  -- Credit Rating: field 53
  index, failure = nseindia_nsefo_contract_csv_v9_51.credit_rating.dissect(buffer, starts[53], packet, parent, lengths[53])
  if failure ~= nil then
    return nil, failure
  end

  -- Name: field 54
  index, failure = nseindia_nsefo_contract_csv_v9_51.name.dissect(buffer, starts[54], packet, parent, lengths[54])
  if failure ~= nil then
    return nil, failure
  end

  -- EGM AGM: field 55
  index, failure = nseindia_nsefo_contract_csv_v9_51.egm_agm.dissect(buffer, starts[55], packet, parent, lengths[55])
  if failure ~= nil then
    return nil, failure
  end

  -- Interest Dividend: field 56
  index, failure = nseindia_nsefo_contract_csv_v9_51.interest_dividend.dissect(buffer, starts[56], packet, parent, lengths[56])
  if failure ~= nil then
    return nil, failure
  end

  -- Rights Bonus: field 57
  index, failure = nseindia_nsefo_contract_csv_v9_51.rights_bonus.dissect(buffer, starts[57], packet, parent, lengths[57])
  if failure ~= nil then
    return nil, failure
  end

  -- MF AON: field 58
  index, failure = nseindia_nsefo_contract_csv_v9_51.mf_aon.dissect(buffer, starts[58], packet, parent, lengths[58])
  if failure ~= nil then
    return nil, failure
  end

  -- Remarks: field 59
  index, failure = nseindia_nsefo_contract_csv_v9_51.remarks.dissect(buffer, starts[59], packet, parent, lengths[59])
  if failure ~= nil then
    return nil, failure
  end

  -- Ex Style: field 60
  index, failure = nseindia_nsefo_contract_csv_v9_51.ex_style.dissect(buffer, starts[60], packet, parent, lengths[60])
  if failure ~= nil then
    return nil, failure
  end

  -- Ex Allowed: field 61
  index, failure = nseindia_nsefo_contract_csv_v9_51.ex_allowed.dissect(buffer, starts[61], packet, parent, lengths[61])
  if failure ~= nil then
    return nil, failure
  end

  -- Ex Rejection Allowed: field 62
  index, failure = nseindia_nsefo_contract_csv_v9_51.ex_rejection_allowed.dissect(buffer, starts[62], packet, parent, lengths[62])
  if failure ~= nil then
    return nil, failure
  end

  -- PL Allowed: field 63
  index, failure = nseindia_nsefo_contract_csv_v9_51.pl_allowed.dissect(buffer, starts[63], packet, parent, lengths[63])
  if failure ~= nil then
    return nil, failure
  end

  -- Settlement Indicator: field 64
  index, failure = nseindia_nsefo_contract_csv_v9_51.settlement_indicator.dissect(buffer, starts[64], packet, parent, lengths[64])
  if failure ~= nil then
    return nil, failure
  end

  -- Is Corporate Adjusted: field 65
  index, failure = nseindia_nsefo_contract_csv_v9_51.is_corporate_adjusted.dissect(buffer, starts[65], packet, parent, lengths[65])
  if failure ~= nil then
    return nil, failure
  end

  -- Symbol For Asset: field 66
  index, failure = nseindia_nsefo_contract_csv_v9_51.symbol_for_asset.dissect(buffer, starts[66], packet, parent, lengths[66])
  if failure ~= nil then
    return nil, failure
  end

  -- Instrument Of Asset: field 67
  index, failure = nseindia_nsefo_contract_csv_v9_51.instrument_of_asset.dissect(buffer, starts[67], packet, parent, lengths[67])
  if failure ~= nil then
    return nil, failure
  end

  -- Base Price: field 68
  index, failure = nseindia_nsefo_contract_csv_v9_51.base_price.dissect(buffer, starts[68], packet, parent, lengths[68])
  if failure ~= nil then
    return nil, failure
  end

  -- Delete Flag: field 69
  index, failure = nseindia_nsefo_contract_csv_v9_51.delete_flag.dissect(buffer, starts[69], packet, parent, lengths[69])
  if failure ~= nil then
    return nil, failure
  end

  return #nseindia_nsefo_contract_csv_v9_51.lines.current + 1
end

-- Dissect: Contract
nseindia_nsefo_contract_csv_v9_51.record_contract.dissect = function(buffer, offset, packet, parent)
  local element = parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.record_contract, buffer(), "Contract", "Contract")
  return nseindia_nsefo_contract_csv_v9_51.record_contract.fields(buffer, offset, packet, element)
end


-----------------------------------------------------------------------
-- Protocol Lines
-----------------------------------------------------------------------

-- The text between a line's fields, its Packet rule's Delimiter: "|"
nseindia_nsefo_contract_csv_v9_51.delimiter = "|"

-- The character ending a line, its Packet rule's Terminator: 10
nseindia_nsefo_contract_csv_v9_51.terminator = "\010"

-- The layouts a file states in its header, in model order: the header lines each states
nseindia_nsefo_contract_csv_v9_51.variants = {
  {
    name = "",
    headers = {  },
  },
}

-- The file's first line, Contract File Header: values of its own, not its layout. A line of its fields, each
-- constant as itself, is that line
nseindia_nsefo_contract_csv_v9_51.opening = { pattern = "^NEATFO%|[^%|]*%|$" }

-- Dissect the file's first line, Contract File Header, or a line outside the layout
nseindia_nsefo_contract_csv_v9_51.opening.line = function(buffer, packet, parent)
  local index, failure = nseindia_nsefo_contract_csv_v9_51.record_contract_file_header.fields(buffer, 0, packet, nil)
  if failure ~= nil then
    return nseindia_nsefo_contract_csv_v9_51.outside(buffer, packet, parent, failure)
  end
  packet.cols.info = "Contract File Header"
  nseindia_nsefo_contract_csv_v9_51.record_contract_file_header.dissect(buffer, 0, packet, parent)
end

-- The layout the file's lines are read by: the one its file handler found, the first where none did
nseindia_nsefo_contract_csv_v9_51.variant = function()
  if nseindia_nsefo_contract_csv_v9_51.file == nil or nseindia_nsefo_contract_csv_v9_51.file.variant == nil then
    return 1
  end
  return nseindia_nsefo_contract_csv_v9_51.file.variant
end

-- A header line: its layout, and its columns
nseindia_nsefo_contract_csv_v9_51.header = function(buffer, packet, parent, variant)
  packet.cols.info = "Header Row"
  local name = nseindia_nsefo_contract_csv_v9_51.variants[variant].name
  local item = parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.header_row, buffer(), name, "Header Row: " .. name)
  local starts, lengths = nseindia_nsefo_contract_csv_v9_51.lines.split(0, nseindia_nsefo_contract_csv_v9_51.delimiter)
  for index = 1, #starts do
    local range = buffer(starts[index], lengths[index])
    item:add(range, "Column " .. index .. ": " .. range:string(ENC_ASCII))
  end
end

-- A line the layout does not read, and why: its fields, as they are
nseindia_nsefo_contract_csv_v9_51.outside = function(buffer, packet, parent, reason)
  packet.cols.info = "Line Outside Layout"
  local item = parent:add(omi_nseindia_nsefo_contract_csv_v9_51.fields.line_outside_layout, buffer(), reason, "Line Outside Layout: " .. reason)
  item:add_proto_expert_info(omi_nseindia_nsefo_contract_csv_v9_51.experts.line_outside_layout, reason)
  local starts, lengths = nseindia_nsefo_contract_csv_v9_51.lines.split(0, nseindia_nsefo_contract_csv_v9_51.delimiter)
  for index = 1, #starts do
    local range = buffer(starts[index], lengths[index])
    item:add(range, "Field " .. index .. ": " .. range:string(ENC_ASCII))
  end
end

-- Is a line one of the layout's header lines?
nseindia_nsefo_contract_csv_v9_51.headed = function(line, variant)
  for index, header in ipairs(nseindia_nsefo_contract_csv_v9_51.variants[variant].headers) do
    if line == header then
      return true
    end
  end
  return false
end

-- Does a line read as the layout's: a header line, or Contract?
nseindia_nsefo_contract_csv_v9_51.reads = function(buffer, packet, line)
  nseindia_nsefo_contract_csv_v9_51.lines.current = line
  local variant = nseindia_nsefo_contract_csv_v9_51.variant()
  if nseindia_nsefo_contract_csv_v9_51.headed(line, variant) then
    return true
  end
  if string.find(line, nseindia_nsefo_contract_csv_v9_51.opening.pattern) ~= nil then
    return true
  end
  local index, failure = nseindia_nsefo_contract_csv_v9_51.record_contract.fields(buffer, 0, packet, nil)
  return failure == nil
end

-- Dissect a line: a header line, or Contract, or a line outside the layout
nseindia_nsefo_contract_csv_v9_51.line = function(buffer, packet, parent)
  local line = buffer:raw()
  nseindia_nsefo_contract_csv_v9_51.lines.current = line
  local variant = nseindia_nsefo_contract_csv_v9_51.variant()
  if nseindia_nsefo_contract_csv_v9_51.headed(line, variant) then
    return nseindia_nsefo_contract_csv_v9_51.header(buffer, packet, parent, variant)
  end
  if string.find(line, nseindia_nsefo_contract_csv_v9_51.opening.pattern) ~= nil then
    return nseindia_nsefo_contract_csv_v9_51.opening.line(buffer, packet, parent)
  end

  -- read first with no tree, so a line the layout does not read is shown whole
  local index, failure = nseindia_nsefo_contract_csv_v9_51.record_contract.fields(buffer, 0, packet, nil)
  if failure ~= nil then
    return nseindia_nsefo_contract_csv_v9_51.outside(buffer, packet, parent, failure)
  end

  packet.cols.info = "Contract"
  nseindia_nsefo_contract_csv_v9_51.record_contract.dissect(buffer, 0, packet, parent)
end
-- Dissect NseIndia NseFo Contract Csv 9.51
function omi_nseindia_nsefo_contract_csv_v9_51.dissector(buffer, packet, parent)
  packet.cols.protocol = omi_nseindia_nsefo_contract_csv_v9_51.name

  local protocol = parent:add(omi_nseindia_nsefo_contract_csv_v9_51, buffer(), omi_nseindia_nsefo_contract_csv_v9_51.description, "(" .. buffer:len() .. " Bytes)")
  return nseindia_nsefo_contract_csv_v9_51.line(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- File Lines
-----------------------------------------------------------------------

-- A file's line, the one at an offset or with none the next, to the terminator: its offset, its text,
-- and its frame's time. The file is read a block at a time, the block kept in the capture's private
-- table; a line read again reads a block of its own
nseindia_nsefo_contract_csv_v9_51.read = function(file, capture, offset)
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
    local ends = string.find(block.data, nseindia_nsefo_contract_csv_v9_51.terminator, block.at, true)
    if ends ~= nil then
      start = block.offset + block.at - 1
      line = string.sub(block.data, block.at, ends - 1)
      block.at = ends + #nseindia_nsefo_contract_csv_v9_51.terminator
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
-- The layout a file is of: its one where its first line is Contract File Header, each constant as itself; nil for
-- any other file
nseindia_nsefo_contract_csv_v9_51.recognize = function(file)
  local first = file:read("*l")
  if first == nil then
    return nil
  end
  if string.find(first, "^NEATFO%|[^%|]*%|$") ~= nil then
    return 1
  end
  return nil
end


-----------------------------------------------------------------------
-- File Handler
-----------------------------------------------------------------------

-- File handler state
nseindia_nsefo_contract_csv_v9_51.file = {}

-- Exported pdu tags each frame starts with: the dissector it is for, then the end of the tags
nseindia_nsefo_contract_csv_v9_51.file.prefix = "\000\012\000\040omi.nseindia.nsefo.contract.csv.v9.51\000\000\000\000\000\000\000"

-- The layout a file is of, or nil for a file of no layout
nseindia_nsefo_contract_csv_v9_51.file.layout = nseindia_nsefo_contract_csv_v9_51.recognize

-- A record read into a frame, the one at an offset or with none the next: its offset, nil at the end of the file
nseindia_nsefo_contract_csv_v9_51.file.frame = function(file, capture, frame, offset)
  local at, data, seconds, nanoseconds = nseindia_nsefo_contract_csv_v9_51.read(file, capture, offset)
  if at == nil then
    return nil
  end
  data = nseindia_nsefo_contract_csv_v9_51.file.prefix .. data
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

-- NseIndia NseFo Contract Csv 9.51 (Omi) file handler: a magic number reader, its signatures the magic
nseindia_nsefo_contract_csv_v9_51.file.handler = FileHandler.new("NseIndia NseFo Contract Csv 9.51 (Omi)", "omi_nseindia_nsefo_contract_csv_v9_51", "NseIndia NseFo Contract Csv 9.51 (Omi) file", "rm")

-- A file of a layout is this protocol's; read from its start, so its first line is the first frame
nseindia_nsefo_contract_csv_v9_51.file.handler.read_open = function(file, capture)
  local layout = nseindia_nsefo_contract_csv_v9_51.file.layout(file)
  if layout == nil then
    return false
  end
  nseindia_nsefo_contract_csv_v9_51.file.variant = layout
  file:seek("set", 0)
  capture.private_table = {}
  capture.encap = wtap_encaps.WIRESHARK_UPPER_PDU
  capture.time_precision = wtap_tsprecs.NSEC
  return true
end

-- The next record, returning its offset in the file
nseindia_nsefo_contract_csv_v9_51.file.handler.read = function(file, capture, frame)
  local offset = nseindia_nsefo_contract_csv_v9_51.file.frame(file, capture, frame, nil)
  if offset == nil then
    return false
  end
  return offset
end

-- The record at an offset read before
nseindia_nsefo_contract_csv_v9_51.file.handler.seek_read = function(file, capture, frame, offset)
  return nseindia_nsefo_contract_csv_v9_51.file.frame(file, capture, frame, offset) ~= nil
end

-- Nothing is held open beyond the file Wireshark closes
nseindia_nsefo_contract_csv_v9_51.file.handler.read_close = function(file, capture)
  return true
end

nseindia_nsefo_contract_csv_v9_51.file.handler.seq_read_close = function(file, capture)
  return true
end

-- Register NseIndia NseFo Contract Csv 9.51 (Omi) files
register_filehandler(nseindia_nsefo_contract_csv_v9_51.file.handler)
