-----------------------------------------------------------------------
-- NseIndia NseCm Security Csv v6.9 Lua Wireshark Dissector
--
-- Protocol:
--   Organization: National Stock Exchange of India Ltd
--   Version: 6.9
--   Publication: Saturday, December 19, 2026
--   Model: NseIndia.NseCm.Security.Csv.v6.9
--   Specification: TP_CM_Trimmed_NNF_PROTOCOL_6.9_20261204154806.pdf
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

-- NseIndia NseCm Security Csv 6.9 Protocol
local omi_nseindia_nsecm_security_csv_v6_9 = Proto("Omi.NseIndia.NseCm.Security.Csv.v6.9", "NseIndia NseCm Security Csv 6.9")

-- Protocol table
local nseindia_nsecm_security_csv_v6_9 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- NseIndia NseCm Security Csv 6.9 Fields
omi_nseindia_nsecm_security_csv_v6_9.fields.record_security_file_header = ProtoField.new("Security File Header", "nseindia.nsecm.security.csv.v6.9.record.securityfileheader", ftypes.STRING, nil, nil, nil, "The file's first line, which holds values of its own")
omi_nseindia_nsecm_security_csv_v6_9.fields.record_security = ProtoField.new("Security", "nseindia.nsecm.security.csv.v6.9.record.security", ftypes.STRING, nil, nil)
omi_nseindia_nsecm_security_csv_v6_9.fields.market_string = ProtoField.new("Market String", "nseindia.nsecm.security.csv.v6.9.marketstring", ftypes.STRING, nil, nil, nil, "The text the file opens with")
omi_nseindia_nsecm_security_csv_v6_9.fields.version_number = ProtoField.new("Version Number", "nseindia.nsecm.security.csv.v6.9.versionnumber", ftypes.STRING, nil, nil, nil, "The trading system's version the file is of")
omi_nseindia_nsecm_security_csv_v6_9.fields.date = ProtoField.new("Date", "nseindia.nsecm.security.csv.v6.9.date", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "When the file was made")
omi_nseindia_nsecm_security_csv_v6_9.fields.token = ProtoField.new("Token", "nseindia.nsecm.security.csv.v6.9.token", ftypes.UINT64, nil, nil, nil, "The number the security is known by")
omi_nseindia_nsecm_security_csv_v6_9.fields.symbol = ProtoField.new("Symbol", "nseindia.nsecm.security.csv.v6.9.symbol", ftypes.STRING, nil, nil, nil, "The security's symbol")
omi_nseindia_nsecm_security_csv_v6_9.fields.series = ProtoField.new("Series", "nseindia.nsecm.security.csv.v6.9.series", ftypes.STRING, nil, nil, nil, "The security's series")
omi_nseindia_nsecm_security_csv_v6_9.fields.instrument_type = ProtoField.new("Instrument Type", "nseindia.nsecm.security.csv.v6.9.instrumenttype", ftypes.UINT64, nil, nil, nil, "What kind of security it is")
omi_nseindia_nsecm_security_csv_v6_9.fields.issued_capital = ProtoField.new("Issued Capital", "nseindia.nsecm.security.csv.v6.9.issuedcapital", ftypes.DOUBLE, nil, nil, nil, "Issue size")
omi_nseindia_nsecm_security_csv_v6_9.fields.permitted_to_trade = ProtoField.new("Permitted To Trade", "nseindia.nsecm.security.csv.v6.9.permittedtotrade", ftypes.UINT64, nil, nil, nil, "Whether the security may trade")
omi_nseindia_nsecm_security_csv_v6_9.fields.credit_rating = ProtoField.new("Credit Rating", "nseindia.nsecm.security.csv.v6.9.creditrating", ftypes.STRING, nil, nil, nil, "The security's daily price range, as the protocol describes the field")
omi_nseindia_nsecm_security_csv_v6_9.fields.market_1_status = ProtoField.new("Market 1 Status", "nseindia.nsecm.security.csv.v6.9.market1status", ftypes.UINT64, nil, nil, nil, "The security's status in the normal market")
omi_nseindia_nsecm_security_csv_v6_9.fields.market_1_eligibility = ProtoField.new("Market 1 Eligibility", "nseindia.nsecm.security.csv.v6.9.market1eligibility", ftypes.STRING, nil, nil, nil, "Whether the security may trade in the normal market")
omi_nseindia_nsecm_security_csv_v6_9.fields.market_2_status = ProtoField.new("Market 2 Status", "nseindia.nsecm.security.csv.v6.9.market2status", ftypes.UINT64, nil, nil, nil, "The security's status in the odd lot market")
omi_nseindia_nsecm_security_csv_v6_9.fields.market_2_eligibility = ProtoField.new("Market 2 Eligibility", "nseindia.nsecm.security.csv.v6.9.market2eligibility", ftypes.STRING, nil, nil, nil, "Whether the security may trade in the odd lot market")
omi_nseindia_nsecm_security_csv_v6_9.fields.market_3_status = ProtoField.new("Market 3 Status", "nseindia.nsecm.security.csv.v6.9.market3status", ftypes.UINT64, nil, nil, nil, "The security's status in the spot market")
omi_nseindia_nsecm_security_csv_v6_9.fields.market_3_eligibility = ProtoField.new("Market 3 Eligibility", "nseindia.nsecm.security.csv.v6.9.market3eligibility", ftypes.STRING, nil, nil, nil, "Whether the security may trade in the spot market")
omi_nseindia_nsecm_security_csv_v6_9.fields.market_4_status = ProtoField.new("Market 4 Status", "nseindia.nsecm.security.csv.v6.9.market4status", ftypes.UINT64, nil, nil, nil, "The security's status in the auction market")
omi_nseindia_nsecm_security_csv_v6_9.fields.market_4_eligibility = ProtoField.new("Market 4 Eligibility", "nseindia.nsecm.security.csv.v6.9.market4eligibility", ftypes.STRING, nil, nil, nil, "Whether the security may trade in the auction market")
omi_nseindia_nsecm_security_csv_v6_9.fields.market_5_status = ProtoField.new("Market 5 Status", "nseindia.nsecm.security.csv.v6.9.market5status", ftypes.UINT64, nil, nil, nil, "The security's status in the call auction 1 market")
omi_nseindia_nsecm_security_csv_v6_9.fields.market_5_eligibility = ProtoField.new("Market 5 Eligibility", "nseindia.nsecm.security.csv.v6.9.market5eligibility", ftypes.STRING, nil, nil, nil, "Whether the security may trade in the call auction 1 market")
omi_nseindia_nsecm_security_csv_v6_9.fields.market_6_status = ProtoField.new("Market 6 Status", "nseindia.nsecm.security.csv.v6.9.market6status", ftypes.UINT64, nil, nil, nil, "The security's status in the call auction 2 market")
omi_nseindia_nsecm_security_csv_v6_9.fields.market_6_eligibility = ProtoField.new("Market 6 Eligibility", "nseindia.nsecm.security.csv.v6.9.market6eligibility", ftypes.STRING, nil, nil, nil, "Whether the security may trade in the call auction 2 market")
omi_nseindia_nsecm_security_csv_v6_9.fields.board_lot_quantity = ProtoField.new("Board Lot Quantity", "nseindia.nsecm.security.csv.v6.9.boardlotquantity", ftypes.UINT64, nil, nil, nil, "The regular lot")
omi_nseindia_nsecm_security_csv_v6_9.fields.tick_size = ProtoField.new("Tick Size", "nseindia.nsecm.security.csv.v6.9.ticksize", ftypes.INT64, nil, nil, nil, "The least price step, in paise")
omi_nseindia_nsecm_security_csv_v6_9.fields.name = ProtoField.new("Name", "nseindia.nsecm.security.csv.v6.9.name", ftypes.STRING, nil, nil, nil, "The security's name")
omi_nseindia_nsecm_security_csv_v6_9.fields.surv_ind = ProtoField.new("Surv Ind", "nseindia.nsecm.security.csv.v6.9.survind", ftypes.UINT64, nil, nil, nil, "Whether the security is under a surveillance measure")
omi_nseindia_nsecm_security_csv_v6_9.fields.issue_start_date = ProtoField.new("Issue Start Date", "nseindia.nsecm.security.csv.v6.9.issuestartdate", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date of issue")
omi_nseindia_nsecm_security_csv_v6_9.fields.issue_ip_date = ProtoField.new("Issue IP Date", "nseindia.nsecm.security.csv.v6.9.issueipdate", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Interest payment date")
omi_nseindia_nsecm_security_csv_v6_9.fields.maturity_date = ProtoField.new("Maturity Date", "nseindia.nsecm.security.csv.v6.9.maturitydate", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Maturity date")
omi_nseindia_nsecm_security_csv_v6_9.fields.freeze_percent = ProtoField.new("Freeze Percent", "nseindia.nsecm.security.csv.v6.9.freezepercent", ftypes.UINT64, nil, nil, nil, "The volume freeze as a percentage of issued capital, in ten-thousandths of a percent")
omi_nseindia_nsecm_security_csv_v6_9.fields.listing_date = ProtoField.new("Listing Date", "nseindia.nsecm.security.csv.v6.9.listingdate", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date of listing")
omi_nseindia_nsecm_security_csv_v6_9.fields.expulsion_date = ProtoField.new("Expulsion Date", "nseindia.nsecm.security.csv.v6.9.expulsiondate", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date of expulsion")
omi_nseindia_nsecm_security_csv_v6_9.fields.readmission_date = ProtoField.new("Readmission Date", "nseindia.nsecm.security.csv.v6.9.readmissiondate", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date of readmission")
omi_nseindia_nsecm_security_csv_v6_9.fields.ex_date = ProtoField.new("Ex Date", "nseindia.nsecm.security.csv.v6.9.exdate", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Last date of trading before any corporate action")
omi_nseindia_nsecm_security_csv_v6_9.fields.record_date = ProtoField.new("Record Date", "nseindia.nsecm.security.csv.v6.9.recorddate", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Record date")
omi_nseindia_nsecm_security_csv_v6_9.fields.no_delivery_start_date = ProtoField.new("No Delivery Start Date", "nseindia.nsecm.security.csv.v6.9.nodeliverystartdate", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date from when delivery is stopped for book closure")
omi_nseindia_nsecm_security_csv_v6_9.fields.no_delivery_end_date = ProtoField.new("No Delivery End Date", "nseindia.nsecm.security.csv.v6.9.nodeliveryenddate", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date delivery is stopped until")
omi_nseindia_nsecm_security_csv_v6_9.fields.participant_in_market_index = ProtoField.new("Participant In Market Index", "nseindia.nsecm.security.csv.v6.9.participantinmarketindex", ftypes.STRING, nil, nil, nil, "Whether the security is in the NIFTY index")
omi_nseindia_nsecm_security_csv_v6_9.fields.aon = ProtoField.new("AON", "nseindia.nsecm.security.csv.v6.9.aon", ftypes.STRING, nil, nil, nil, "Whether all or none orders are allowed")
omi_nseindia_nsecm_security_csv_v6_9.fields.mf = ProtoField.new("MF", "nseindia.nsecm.security.csv.v6.9.mf", ftypes.STRING, nil, nil, nil, "Whether minimum fill orders are allowed")
omi_nseindia_nsecm_security_csv_v6_9.fields.settlement_type = ProtoField.new("Settlement Type", "nseindia.nsecm.security.csv.v6.9.settlementtype", ftypes.UINT64, nil, nil, nil, "The settlement period")
omi_nseindia_nsecm_security_csv_v6_9.fields.book_closure_start_date = ProtoField.new("Book Closure Start Date", "nseindia.nsecm.security.csv.v6.9.bookclosurestartdate", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date the record books start closing")
omi_nseindia_nsecm_security_csv_v6_9.fields.book_closure_end_date = ProtoField.new("Book Closure End Date", "nseindia.nsecm.security.csv.v6.9.bookclosureenddate", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date the record books end closing")
omi_nseindia_nsecm_security_csv_v6_9.fields.dividend = ProtoField.new("Dividend", "nseindia.nsecm.security.csv.v6.9.dividend", ftypes.STRING, nil, nil, nil, "Whether there is a dividend")
omi_nseindia_nsecm_security_csv_v6_9.fields.rights = ProtoField.new("Rights", "nseindia.nsecm.security.csv.v6.9.rights", ftypes.STRING, nil, nil, nil, "Whether there is a rights issue")
omi_nseindia_nsecm_security_csv_v6_9.fields.bonus = ProtoField.new("Bonus", "nseindia.nsecm.security.csv.v6.9.bonus", ftypes.STRING, nil, nil, nil, "Whether there is a bonus issue")
omi_nseindia_nsecm_security_csv_v6_9.fields.interest = ProtoField.new("Interest", "nseindia.nsecm.security.csv.v6.9.interest", ftypes.STRING, nil, nil, nil, "Whether there is interest")
omi_nseindia_nsecm_security_csv_v6_9.fields.agm = ProtoField.new("AGM", "nseindia.nsecm.security.csv.v6.9.agm", ftypes.STRING, nil, nil, nil, "Whether there is an AGM")
omi_nseindia_nsecm_security_csv_v6_9.fields.egm = ProtoField.new("EGM", "nseindia.nsecm.security.csv.v6.9.egm", ftypes.STRING, nil, nil, nil, "Whether there is an EGM")
omi_nseindia_nsecm_security_csv_v6_9.fields.mm_spread = ProtoField.new("MM Spread", "nseindia.nsecm.security.csv.v6.9.mmspread", ftypes.UINT64, nil, nil, nil, "The market maker spread")
omi_nseindia_nsecm_security_csv_v6_9.fields.mm_min_qty = ProtoField.new("MM Min Qty", "nseindia.nsecm.security.csv.v6.9.mmminqty", ftypes.UINT64, nil, nil, nil, "The least quantity of a market maker order")
omi_nseindia_nsecm_security_csv_v6_9.fields.ssec = ProtoField.new("SSEC", "nseindia.nsecm.security.csv.v6.9.ssec", ftypes.UINT64, nil, nil, nil, "The market sessions the security is for")
omi_nseindia_nsecm_security_csv_v6_9.fields.remarks = ProtoField.new("Remarks", "nseindia.nsecm.security.csv.v6.9.remarks", ftypes.STRING, nil, nil, nil, "Remarks")
omi_nseindia_nsecm_security_csv_v6_9.fields.local_db_update_date_time = ProtoField.new("Local DB Update Date Time", "nseindia.nsecm.security.csv.v6.9.localdbupdatedatetime", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "When the local database was updated")
omi_nseindia_nsecm_security_csv_v6_9.fields.delete_flag = ProtoField.new("Delete Flag", "nseindia.nsecm.security.csv.v6.9.deleteflag", ftypes.STRING, nil, nil, nil, "Whether the security is deleted")
omi_nseindia_nsecm_security_csv_v6_9.fields.face_value = ProtoField.new("Face Value", "nseindia.nsecm.security.csv.v6.9.facevalue", ftypes.UINT64, nil, nil, nil, "The security's face value")
omi_nseindia_nsecm_security_csv_v6_9.fields.isin_number = ProtoField.new("ISIN Number", "nseindia.nsecm.security.csv.v6.9.isinnumber", ftypes.STRING, nil, nil, nil, "The security's ISIN")
omi_nseindia_nsecm_security_csv_v6_9.fields.header_row = ProtoField.new("Header Row", "nseindia.nsecm.security.csv.v6.9.headerrow", ftypes.STRING, nil, nil, nil, "The line naming a file's columns, which states the layout its lines are read in")
omi_nseindia_nsecm_security_csv_v6_9.fields.line_outside_layout = ProtoField.new("Line Outside Layout", "nseindia.nsecm.security.csv.v6.9.lineoutsidelayout", ftypes.STRING, nil, nil, nil, "A line the layout does not read: no header row, and not the record")

-----------------------------------------------------------------------
-- Declare Dissection Experts
-----------------------------------------------------------------------

-- A line the layout does not read
omi_nseindia_nsecm_security_csv_v6_9.experts.line_outside_layout = ProtoExpert.new("nseindia.nsecm.security.csv.v6.9.lineoutsidelayout.expert", "Line Outside Layout", expert.group.MALFORMED, expert.severity.WARN)

-----------------------------------------------------------------------
-- Protocol Primitives
-----------------------------------------------------------------------

-- The readings a field calls with its own traits, and the line being dissected
nseindia_nsecm_security_csv_v6_9.lines = {}

-- A line split at a delimiter, from an offset: where each field starts, and its length
nseindia_nsecm_security_csv_v6_9.lines.split = function(offset, delimiter)
  local line = nseindia_nsecm_security_csv_v6_9.lines.current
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
nseindia_nsecm_security_csv_v6_9.lines.scan = function(offset, delimiter)
  local line = nseindia_nsecm_security_csv_v6_9.lines.current
  local at = string.find(line, delimiter, offset + 1, true)
  if at == nil then
    return #line - offset, #line + 1
  end
  return at - 1 - offset, at - 1 + #delimiter
end
-- A Unix timestamp's text, a count of its unit with up to a count of digits of a fraction of it after a
-- point (seconds to the nanosecond: 9): its seconds and nanoseconds since 1970-01-01 UTC, exactly, the
-- count read as digits so no double rounds it; nil and why where it is not one
nseindia_nsecm_security_csv_v6_9.lines.unix = function(text, digits)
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
nseindia_nsecm_security_csv_v6_9.lines.exponent = function(text)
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
nseindia_nsecm_security_csv_v6_9.lines.places = function(text, places)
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
nseindia_nsecm_security_csv_v6_9.lines.unsigned = function(text)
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
nseindia_nsecm_security_csv_v6_9.lines.signed = function(text)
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
nseindia_nsecm_security_csv_v6_9.lines.reading = function(zone, days)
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
nseindia_nsecm_security_csv_v6_9.lines.utc = function(reading, wall)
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
nseindia_nsecm_security_csv_v6_9.lines.dos = function(text, digits, signed)
  local negative = false
  if signed and string.sub(text, 1, 1) == "-" then
    negative = true
    text = string.sub(text, 2)
  end
  local seconds, nanoseconds = nseindia_nsecm_security_csv_v6_9.lines.unix(text, digits)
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
nseindia_nsecm_security_csv_v6_9.lines.instant = function(zone, wall)
  if wall < zone.from or wall >= zone.to then
    return nil
  end
  return nseindia_nsecm_security_csv_v6_9.lines.utc(nseindia_nsecm_security_csv_v6_9.lines.reading(zone, math.floor(wall / 86400)), wall)
end

-----------------------------------------------------------------------
-- Protocol Zones
-----------------------------------------------------------------------

-- The zones Dos counts are read in: seconds east of UTC from 1990, then each change (its UTC second, the offset after it), to 2100
nseindia_nsecm_security_csv_v6_9.zones = {}

-- Asia/Kolkata
nseindia_nsecm_security_csv_v6_9.zones["Asia/Kolkata"] = {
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
nseindia_nsecm_security_csv_v6_9.market_string = {}

-- Market String ends at "|"
nseindia_nsecm_security_csv_v6_9.market_string.delimiter = "|"
-- Market String is text in Ascii
nseindia_nsecm_security_csv_v6_9.market_string.encoding = ENC_ASCII

-- Display: Market String
nseindia_nsecm_security_csv_v6_9.market_string.display = function(value)
  return "Market String: "..value
end

-- Dissect: Market String
nseindia_nsecm_security_csv_v6_9.market_string.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecm_security_csv_v6_9.lines.current then
    return nil, "the line stops before Market String"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecm_security_csv_v6_9.lines.scan(offset, nseindia_nsecm_security_csv_v6_9.market_string.delimiter)
  end
  local text = string.sub(nseindia_nsecm_security_csv_v6_9.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.market_string, buffer(offset, length), text, nseindia_nsecm_security_csv_v6_9.market_string.display(text))
  end
  return index
end

-- Version Number
nseindia_nsecm_security_csv_v6_9.version_number = {}

-- Version Number ends at "|"
nseindia_nsecm_security_csv_v6_9.version_number.delimiter = "|"
-- Version Number is text in Ascii
nseindia_nsecm_security_csv_v6_9.version_number.encoding = ENC_ASCII

-- Display: Version Number
nseindia_nsecm_security_csv_v6_9.version_number.display = function(value)
  return "Version Number: "..value
end

-- Dissect: Version Number
nseindia_nsecm_security_csv_v6_9.version_number.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecm_security_csv_v6_9.lines.current then
    return nil, "the line stops before Version Number"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecm_security_csv_v6_9.lines.scan(offset, nseindia_nsecm_security_csv_v6_9.version_number.delimiter)
  end
  local text = string.sub(nseindia_nsecm_security_csv_v6_9.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.version_number, buffer(offset, length), text, nseindia_nsecm_security_csv_v6_9.version_number.display(text))
  end
  return index
end

-- Date
nseindia_nsecm_security_csv_v6_9.date = {}

-- Date ends at "|"
nseindia_nsecm_security_csv_v6_9.date.delimiter = "|"
-- Date is a timestamp: Unit Seconds, Epoch Dos, on the clock of Asia/Kolkata, 9 digits of a fraction of its unit
nseindia_nsecm_security_csv_v6_9.date.digits = 9
nseindia_nsecm_security_csv_v6_9.date.signed = true
nseindia_nsecm_security_csv_v6_9.date.zone = nseindia_nsecm_security_csv_v6_9.zones["Asia/Kolkata"]

-- Display: Date
nseindia_nsecm_security_csv_v6_9.date.display = function(value)
  return "Date: "..value
end

-- Dissect: Date
nseindia_nsecm_security_csv_v6_9.date.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecm_security_csv_v6_9.lines.current then
    return nil, "the line stops before Date"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecm_security_csv_v6_9.lines.scan(offset, nseindia_nsecm_security_csv_v6_9.date.delimiter)
  end
  local text = string.sub(nseindia_nsecm_security_csv_v6_9.lines.current, offset + 1, offset + length)
  local wall, nanoseconds = nseindia_nsecm_security_csv_v6_9.lines.dos(text, nseindia_nsecm_security_csv_v6_9.date.digits, nseindia_nsecm_security_csv_v6_9.date.signed)
  if wall == nil then
    return nil, "Date \"" .. text .. "\" " .. nanoseconds
  end
  if parent ~= nil then
    local range = buffer(offset, length)
    -- its reading on the clock of Asia/Kolkata, and the UTC instant it is
    local value = os.date("!%Y-%m-%d %H:%M:%S", wall)
    if nanoseconds ~= 0 then
      value = value .. string.format(".%09d", nanoseconds)
    end
    value = value .. " Asia/Kolkata"
    local utc = nseindia_nsecm_security_csv_v6_9.lines.instant(nseindia_nsecm_security_csv_v6_9.date.zone, wall)
    if utc == nil then
      parent:add(range, "Date: " .. value .. ", outside the years its zone's offsets are written for")
    end
    if utc ~= nil then
      parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.date, range, NSTime(utc, nanoseconds), nseindia_nsecm_security_csv_v6_9.date.display(value))
    end
  end
  return index
end

-- Token
nseindia_nsecm_security_csv_v6_9.token = {}

-- Token ends at "|"
nseindia_nsecm_security_csv_v6_9.token.delimiter = "|"
-- Token is an unsigned integer

-- Display: Token
nseindia_nsecm_security_csv_v6_9.token.display = function(value)
  return "Token: "..value
end

-- Dissect: Token
nseindia_nsecm_security_csv_v6_9.token.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecm_security_csv_v6_9.lines.current then
    return nil, "the line stops before Token"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecm_security_csv_v6_9.lines.scan(offset, nseindia_nsecm_security_csv_v6_9.token.delimiter)
  end
  local text = string.sub(nseindia_nsecm_security_csv_v6_9.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsecm_security_csv_v6_9.lines.unsigned(text)
  if value == nil then
    return nil, "Token \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.token, buffer(offset, length), value, nseindia_nsecm_security_csv_v6_9.token.display(tostring(value)))
  end
  return index
end

-- Symbol
nseindia_nsecm_security_csv_v6_9.symbol = {}

-- Symbol ends at "|"
nseindia_nsecm_security_csv_v6_9.symbol.delimiter = "|"
-- Symbol is text in Ascii
nseindia_nsecm_security_csv_v6_9.symbol.encoding = ENC_ASCII

-- Display: Symbol
nseindia_nsecm_security_csv_v6_9.symbol.display = function(value)
  return "Symbol: "..value
end

-- Dissect: Symbol
nseindia_nsecm_security_csv_v6_9.symbol.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecm_security_csv_v6_9.lines.current then
    return nil, "the line stops before Symbol"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecm_security_csv_v6_9.lines.scan(offset, nseindia_nsecm_security_csv_v6_9.symbol.delimiter)
  end
  local text = string.sub(nseindia_nsecm_security_csv_v6_9.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.symbol, buffer(offset, length), text, nseindia_nsecm_security_csv_v6_9.symbol.display(text))
  end
  return index
end

-- Series
nseindia_nsecm_security_csv_v6_9.series = {}

-- Series ends at "|"
nseindia_nsecm_security_csv_v6_9.series.delimiter = "|"
-- Series is text in Ascii
nseindia_nsecm_security_csv_v6_9.series.encoding = ENC_ASCII

-- Display: Series
nseindia_nsecm_security_csv_v6_9.series.display = function(value)
  return "Series: "..value
end

-- Dissect: Series
nseindia_nsecm_security_csv_v6_9.series.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecm_security_csv_v6_9.lines.current then
    return nil, "the line stops before Series"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecm_security_csv_v6_9.lines.scan(offset, nseindia_nsecm_security_csv_v6_9.series.delimiter)
  end
  local text = string.sub(nseindia_nsecm_security_csv_v6_9.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.series, buffer(offset, length), text, nseindia_nsecm_security_csv_v6_9.series.display(text))
  end
  return index
end

-- Instrument Type
nseindia_nsecm_security_csv_v6_9.instrument_type = {}

-- Instrument Type ends at "|"
nseindia_nsecm_security_csv_v6_9.instrument_type.delimiter = "|"
-- Instrument Type is an unsigned integer

-- Display: Instrument Type
nseindia_nsecm_security_csv_v6_9.instrument_type.labels = {
  ["0"] = "Instrument Type: Equities (0)",
  ["1"] = "Instrument Type: Preference Shares (1)",
  ["2"] = "Instrument Type: Debentures (2)",
  ["3"] = "Instrument Type: Warrants (3)",
  ["4"] = "Instrument Type: Miscellaneous (4)",
}

nseindia_nsecm_security_csv_v6_9.instrument_type.display = function(value)
  return nseindia_nsecm_security_csv_v6_9.instrument_type.labels[value] or "Instrument Type: Unknown("..value..")"
end

-- Dissect: Instrument Type
nseindia_nsecm_security_csv_v6_9.instrument_type.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecm_security_csv_v6_9.lines.current then
    return nil, "the line stops before Instrument Type"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecm_security_csv_v6_9.lines.scan(offset, nseindia_nsecm_security_csv_v6_9.instrument_type.delimiter)
  end
  local text = string.sub(nseindia_nsecm_security_csv_v6_9.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsecm_security_csv_v6_9.lines.unsigned(text)
  if value == nil then
    return nil, "Instrument Type \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.instrument_type, buffer(offset, length), value, nseindia_nsecm_security_csv_v6_9.instrument_type.display(text))
  end
  return index
end

-- Issued Capital
nseindia_nsecm_security_csv_v6_9.issued_capital = {}

-- Issued Capital ends at "|"
nseindia_nsecm_security_csv_v6_9.issued_capital.delimiter = "|"
-- Issued Capital is a decimal of Scale -0: 0 places, written with a power of ten
nseindia_nsecm_security_csv_v6_9.issued_capital.places = 0

-- Display: Issued Capital
nseindia_nsecm_security_csv_v6_9.issued_capital.display = function(value)
  return "Issued Capital: "..value
end

-- Dissect: Issued Capital
nseindia_nsecm_security_csv_v6_9.issued_capital.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecm_security_csv_v6_9.lines.current then
    return nil, "the line stops before Issued Capital"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecm_security_csv_v6_9.lines.scan(offset, nseindia_nsecm_security_csv_v6_9.issued_capital.delimiter)
  end
  local text = string.sub(nseindia_nsecm_security_csv_v6_9.lines.current, offset + 1, offset + length)
  local plain, unwritten = nseindia_nsecm_security_csv_v6_9.lines.exponent(text)
  if plain == nil then
    return nil, "Issued Capital \"" .. text .. "\" " .. unwritten
  end
  local exact, failure = nseindia_nsecm_security_csv_v6_9.lines.places(plain, nseindia_nsecm_security_csv_v6_9.issued_capital.places)
  if exact == nil then
    return nil, "Issued Capital \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.issued_capital, buffer(offset, length), tonumber(text), nseindia_nsecm_security_csv_v6_9.issued_capital.display(exact))
  end
  return index
end

-- Permitted To Trade
nseindia_nsecm_security_csv_v6_9.permitted_to_trade = {}

-- Permitted To Trade ends at "|"
nseindia_nsecm_security_csv_v6_9.permitted_to_trade.delimiter = "|"
-- Permitted To Trade is an unsigned integer

-- Display: Permitted To Trade
nseindia_nsecm_security_csv_v6_9.permitted_to_trade.labels = {
  ["0"] = "Permitted To Trade: Listed (0)",
  ["1"] = "Permitted To Trade: Permitted (1)",
  ["2"] = "Permitted To Trade: Bse Listed (2)",
}

nseindia_nsecm_security_csv_v6_9.permitted_to_trade.display = function(value)
  return nseindia_nsecm_security_csv_v6_9.permitted_to_trade.labels[value] or "Permitted To Trade: Unknown("..value..")"
end

-- Dissect: Permitted To Trade
nseindia_nsecm_security_csv_v6_9.permitted_to_trade.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecm_security_csv_v6_9.lines.current then
    return nil, "the line stops before Permitted To Trade"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecm_security_csv_v6_9.lines.scan(offset, nseindia_nsecm_security_csv_v6_9.permitted_to_trade.delimiter)
  end
  local text = string.sub(nseindia_nsecm_security_csv_v6_9.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsecm_security_csv_v6_9.lines.unsigned(text)
  if value == nil then
    return nil, "Permitted To Trade \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.permitted_to_trade, buffer(offset, length), value, nseindia_nsecm_security_csv_v6_9.permitted_to_trade.display(text))
  end
  return index
end

-- Credit Rating
nseindia_nsecm_security_csv_v6_9.credit_rating = {}

-- Credit Rating ends at "|"
nseindia_nsecm_security_csv_v6_9.credit_rating.delimiter = "|"
-- Credit Rating is text in Ascii
nseindia_nsecm_security_csv_v6_9.credit_rating.encoding = ENC_ASCII

-- Display: Credit Rating
nseindia_nsecm_security_csv_v6_9.credit_rating.display = function(value)
  return "Credit Rating: "..value
end

-- Dissect: Credit Rating
nseindia_nsecm_security_csv_v6_9.credit_rating.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecm_security_csv_v6_9.lines.current then
    return nil, "the line stops before Credit Rating"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecm_security_csv_v6_9.lines.scan(offset, nseindia_nsecm_security_csv_v6_9.credit_rating.delimiter)
  end
  local text = string.sub(nseindia_nsecm_security_csv_v6_9.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.credit_rating, buffer(offset, length), text, nseindia_nsecm_security_csv_v6_9.credit_rating.display(text))
  end
  return index
end

-- Market 1 Status
nseindia_nsecm_security_csv_v6_9.market_1_status = {}

-- Market 1 Status ends at "|"
nseindia_nsecm_security_csv_v6_9.market_1_status.delimiter = "|"
-- Market 1 Status is an unsigned integer

-- Display: Market 1 Status
nseindia_nsecm_security_csv_v6_9.market_1_status.labels = {
  ["1"] = "Market 1 Status: Preopen (1)",
  ["2"] = "Market 1 Status: Open (2)",
  ["3"] = "Market 1 Status: Suspended (3)",
  ["4"] = "Market 1 Status: Preopen Extended (4)",
  ["5"] = "Market 1 Status: Open With Market (5)",
  ["6"] = "Market 1 Status: Price Discovery (6)",
}

nseindia_nsecm_security_csv_v6_9.market_1_status.display = function(value)
  return nseindia_nsecm_security_csv_v6_9.market_1_status.labels[value] or "Market 1 Status: Unknown("..value..")"
end

-- Dissect: Market 1 Status
nseindia_nsecm_security_csv_v6_9.market_1_status.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecm_security_csv_v6_9.lines.current then
    return nil, "the line stops before Market 1 Status"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecm_security_csv_v6_9.lines.scan(offset, nseindia_nsecm_security_csv_v6_9.market_1_status.delimiter)
  end
  local text = string.sub(nseindia_nsecm_security_csv_v6_9.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsecm_security_csv_v6_9.lines.unsigned(text)
  if value == nil then
    return nil, "Market 1 Status \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.market_1_status, buffer(offset, length), value, nseindia_nsecm_security_csv_v6_9.market_1_status.display(text))
  end
  return index
end

-- Market 1 Eligibility
nseindia_nsecm_security_csv_v6_9.market_1_eligibility = {}

-- Market 1 Eligibility ends at "|"
nseindia_nsecm_security_csv_v6_9.market_1_eligibility.delimiter = "|"
-- Market 1 Eligibility is text in Ascii
nseindia_nsecm_security_csv_v6_9.market_1_eligibility.encoding = ENC_ASCII

-- Display: Market 1 Eligibility
nseindia_nsecm_security_csv_v6_9.market_1_eligibility.labels = {
  ["1"] = "Market 1 Eligibility: Eligible (1)",
  ["0"] = "Market 1 Eligibility: Not Eligible (0)",
}

nseindia_nsecm_security_csv_v6_9.market_1_eligibility.display = function(value)
  return nseindia_nsecm_security_csv_v6_9.market_1_eligibility.labels[value] or "Market 1 Eligibility: Unknown("..value..")"
end

-- Dissect: Market 1 Eligibility
nseindia_nsecm_security_csv_v6_9.market_1_eligibility.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecm_security_csv_v6_9.lines.current then
    return nil, "the line stops before Market 1 Eligibility"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecm_security_csv_v6_9.lines.scan(offset, nseindia_nsecm_security_csv_v6_9.market_1_eligibility.delimiter)
  end
  local text = string.sub(nseindia_nsecm_security_csv_v6_9.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.market_1_eligibility, buffer(offset, length), text, nseindia_nsecm_security_csv_v6_9.market_1_eligibility.display(text))
  end
  return index
end

-- Market 2 Status
nseindia_nsecm_security_csv_v6_9.market_2_status = {}

-- Market 2 Status ends at "|"
nseindia_nsecm_security_csv_v6_9.market_2_status.delimiter = "|"
-- Market 2 Status is an unsigned integer

-- Display: Market 2 Status
nseindia_nsecm_security_csv_v6_9.market_2_status.labels = {
  ["1"] = "Market 2 Status: Preopen (1)",
  ["2"] = "Market 2 Status: Open (2)",
  ["3"] = "Market 2 Status: Suspended (3)",
  ["4"] = "Market 2 Status: Preopen Extended (4)",
  ["5"] = "Market 2 Status: Open With Market (5)",
  ["6"] = "Market 2 Status: Price Discovery (6)",
}

nseindia_nsecm_security_csv_v6_9.market_2_status.display = function(value)
  return nseindia_nsecm_security_csv_v6_9.market_2_status.labels[value] or "Market 2 Status: Unknown("..value..")"
end

-- Dissect: Market 2 Status
nseindia_nsecm_security_csv_v6_9.market_2_status.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecm_security_csv_v6_9.lines.current then
    return nil, "the line stops before Market 2 Status"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecm_security_csv_v6_9.lines.scan(offset, nseindia_nsecm_security_csv_v6_9.market_2_status.delimiter)
  end
  local text = string.sub(nseindia_nsecm_security_csv_v6_9.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsecm_security_csv_v6_9.lines.unsigned(text)
  if value == nil then
    return nil, "Market 2 Status \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.market_2_status, buffer(offset, length), value, nseindia_nsecm_security_csv_v6_9.market_2_status.display(text))
  end
  return index
end

-- Market 2 Eligibility
nseindia_nsecm_security_csv_v6_9.market_2_eligibility = {}

-- Market 2 Eligibility ends at "|"
nseindia_nsecm_security_csv_v6_9.market_2_eligibility.delimiter = "|"
-- Market 2 Eligibility is text in Ascii
nseindia_nsecm_security_csv_v6_9.market_2_eligibility.encoding = ENC_ASCII

-- Display: Market 2 Eligibility
nseindia_nsecm_security_csv_v6_9.market_2_eligibility.labels = {
  ["1"] = "Market 2 Eligibility: Eligible (1)",
  ["0"] = "Market 2 Eligibility: Not Eligible (0)",
}

nseindia_nsecm_security_csv_v6_9.market_2_eligibility.display = function(value)
  return nseindia_nsecm_security_csv_v6_9.market_2_eligibility.labels[value] or "Market 2 Eligibility: Unknown("..value..")"
end

-- Dissect: Market 2 Eligibility
nseindia_nsecm_security_csv_v6_9.market_2_eligibility.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecm_security_csv_v6_9.lines.current then
    return nil, "the line stops before Market 2 Eligibility"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecm_security_csv_v6_9.lines.scan(offset, nseindia_nsecm_security_csv_v6_9.market_2_eligibility.delimiter)
  end
  local text = string.sub(nseindia_nsecm_security_csv_v6_9.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.market_2_eligibility, buffer(offset, length), text, nseindia_nsecm_security_csv_v6_9.market_2_eligibility.display(text))
  end
  return index
end

-- Market 3 Status
nseindia_nsecm_security_csv_v6_9.market_3_status = {}

-- Market 3 Status ends at "|"
nseindia_nsecm_security_csv_v6_9.market_3_status.delimiter = "|"
-- Market 3 Status is an unsigned integer

-- Display: Market 3 Status
nseindia_nsecm_security_csv_v6_9.market_3_status.labels = {
  ["1"] = "Market 3 Status: Preopen (1)",
  ["2"] = "Market 3 Status: Open (2)",
  ["3"] = "Market 3 Status: Suspended (3)",
  ["4"] = "Market 3 Status: Preopen Extended (4)",
  ["5"] = "Market 3 Status: Open With Market (5)",
  ["6"] = "Market 3 Status: Price Discovery (6)",
}

nseindia_nsecm_security_csv_v6_9.market_3_status.display = function(value)
  return nseindia_nsecm_security_csv_v6_9.market_3_status.labels[value] or "Market 3 Status: Unknown("..value..")"
end

-- Dissect: Market 3 Status
nseindia_nsecm_security_csv_v6_9.market_3_status.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecm_security_csv_v6_9.lines.current then
    return nil, "the line stops before Market 3 Status"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecm_security_csv_v6_9.lines.scan(offset, nseindia_nsecm_security_csv_v6_9.market_3_status.delimiter)
  end
  local text = string.sub(nseindia_nsecm_security_csv_v6_9.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsecm_security_csv_v6_9.lines.unsigned(text)
  if value == nil then
    return nil, "Market 3 Status \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.market_3_status, buffer(offset, length), value, nseindia_nsecm_security_csv_v6_9.market_3_status.display(text))
  end
  return index
end

-- Market 3 Eligibility
nseindia_nsecm_security_csv_v6_9.market_3_eligibility = {}

-- Market 3 Eligibility ends at "|"
nseindia_nsecm_security_csv_v6_9.market_3_eligibility.delimiter = "|"
-- Market 3 Eligibility is text in Ascii
nseindia_nsecm_security_csv_v6_9.market_3_eligibility.encoding = ENC_ASCII

-- Display: Market 3 Eligibility
nseindia_nsecm_security_csv_v6_9.market_3_eligibility.labels = {
  ["1"] = "Market 3 Eligibility: Eligible (1)",
  ["0"] = "Market 3 Eligibility: Not Eligible (0)",
}

nseindia_nsecm_security_csv_v6_9.market_3_eligibility.display = function(value)
  return nseindia_nsecm_security_csv_v6_9.market_3_eligibility.labels[value] or "Market 3 Eligibility: Unknown("..value..")"
end

-- Dissect: Market 3 Eligibility
nseindia_nsecm_security_csv_v6_9.market_3_eligibility.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecm_security_csv_v6_9.lines.current then
    return nil, "the line stops before Market 3 Eligibility"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecm_security_csv_v6_9.lines.scan(offset, nseindia_nsecm_security_csv_v6_9.market_3_eligibility.delimiter)
  end
  local text = string.sub(nseindia_nsecm_security_csv_v6_9.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.market_3_eligibility, buffer(offset, length), text, nseindia_nsecm_security_csv_v6_9.market_3_eligibility.display(text))
  end
  return index
end

-- Market 4 Status
nseindia_nsecm_security_csv_v6_9.market_4_status = {}

-- Market 4 Status ends at "|"
nseindia_nsecm_security_csv_v6_9.market_4_status.delimiter = "|"
-- Market 4 Status is an unsigned integer

-- Display: Market 4 Status
nseindia_nsecm_security_csv_v6_9.market_4_status.labels = {
  ["1"] = "Market 4 Status: Preopen (1)",
  ["2"] = "Market 4 Status: Open (2)",
  ["3"] = "Market 4 Status: Suspended (3)",
  ["4"] = "Market 4 Status: Preopen Extended (4)",
  ["5"] = "Market 4 Status: Open With Market (5)",
  ["6"] = "Market 4 Status: Price Discovery (6)",
}

nseindia_nsecm_security_csv_v6_9.market_4_status.display = function(value)
  return nseindia_nsecm_security_csv_v6_9.market_4_status.labels[value] or "Market 4 Status: Unknown("..value..")"
end

-- Dissect: Market 4 Status
nseindia_nsecm_security_csv_v6_9.market_4_status.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecm_security_csv_v6_9.lines.current then
    return nil, "the line stops before Market 4 Status"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecm_security_csv_v6_9.lines.scan(offset, nseindia_nsecm_security_csv_v6_9.market_4_status.delimiter)
  end
  local text = string.sub(nseindia_nsecm_security_csv_v6_9.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsecm_security_csv_v6_9.lines.unsigned(text)
  if value == nil then
    return nil, "Market 4 Status \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.market_4_status, buffer(offset, length), value, nseindia_nsecm_security_csv_v6_9.market_4_status.display(text))
  end
  return index
end

-- Market 4 Eligibility
nseindia_nsecm_security_csv_v6_9.market_4_eligibility = {}

-- Market 4 Eligibility ends at "|"
nseindia_nsecm_security_csv_v6_9.market_4_eligibility.delimiter = "|"
-- Market 4 Eligibility is text in Ascii
nseindia_nsecm_security_csv_v6_9.market_4_eligibility.encoding = ENC_ASCII

-- Display: Market 4 Eligibility
nseindia_nsecm_security_csv_v6_9.market_4_eligibility.labels = {
  ["1"] = "Market 4 Eligibility: Eligible (1)",
  ["0"] = "Market 4 Eligibility: Not Eligible (0)",
}

nseindia_nsecm_security_csv_v6_9.market_4_eligibility.display = function(value)
  return nseindia_nsecm_security_csv_v6_9.market_4_eligibility.labels[value] or "Market 4 Eligibility: Unknown("..value..")"
end

-- Dissect: Market 4 Eligibility
nseindia_nsecm_security_csv_v6_9.market_4_eligibility.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecm_security_csv_v6_9.lines.current then
    return nil, "the line stops before Market 4 Eligibility"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecm_security_csv_v6_9.lines.scan(offset, nseindia_nsecm_security_csv_v6_9.market_4_eligibility.delimiter)
  end
  local text = string.sub(nseindia_nsecm_security_csv_v6_9.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.market_4_eligibility, buffer(offset, length), text, nseindia_nsecm_security_csv_v6_9.market_4_eligibility.display(text))
  end
  return index
end

-- Market 5 Status
nseindia_nsecm_security_csv_v6_9.market_5_status = {}

-- Market 5 Status ends at "|"
nseindia_nsecm_security_csv_v6_9.market_5_status.delimiter = "|"
-- Market 5 Status is an unsigned integer

-- Display: Market 5 Status
nseindia_nsecm_security_csv_v6_9.market_5_status.labels = {
  ["1"] = "Market 5 Status: Preopen (1)",
  ["2"] = "Market 5 Status: Open (2)",
  ["3"] = "Market 5 Status: Suspended (3)",
  ["4"] = "Market 5 Status: Preopen Extended (4)",
  ["5"] = "Market 5 Status: Open With Market (5)",
  ["6"] = "Market 5 Status: Price Discovery (6)",
}

nseindia_nsecm_security_csv_v6_9.market_5_status.display = function(value)
  return nseindia_nsecm_security_csv_v6_9.market_5_status.labels[value] or "Market 5 Status: Unknown("..value..")"
end

-- Dissect: Market 5 Status
nseindia_nsecm_security_csv_v6_9.market_5_status.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecm_security_csv_v6_9.lines.current then
    return nil, "the line stops before Market 5 Status"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecm_security_csv_v6_9.lines.scan(offset, nseindia_nsecm_security_csv_v6_9.market_5_status.delimiter)
  end
  local text = string.sub(nseindia_nsecm_security_csv_v6_9.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsecm_security_csv_v6_9.lines.unsigned(text)
  if value == nil then
    return nil, "Market 5 Status \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.market_5_status, buffer(offset, length), value, nseindia_nsecm_security_csv_v6_9.market_5_status.display(text))
  end
  return index
end

-- Market 5 Eligibility
nseindia_nsecm_security_csv_v6_9.market_5_eligibility = {}

-- Market 5 Eligibility ends at "|"
nseindia_nsecm_security_csv_v6_9.market_5_eligibility.delimiter = "|"
-- Market 5 Eligibility is text in Ascii
nseindia_nsecm_security_csv_v6_9.market_5_eligibility.encoding = ENC_ASCII

-- Display: Market 5 Eligibility
nseindia_nsecm_security_csv_v6_9.market_5_eligibility.labels = {
  ["1"] = "Market 5 Eligibility: Eligible (1)",
  ["0"] = "Market 5 Eligibility: Not Eligible (0)",
}

nseindia_nsecm_security_csv_v6_9.market_5_eligibility.display = function(value)
  return nseindia_nsecm_security_csv_v6_9.market_5_eligibility.labels[value] or "Market 5 Eligibility: Unknown("..value..")"
end

-- Dissect: Market 5 Eligibility
nseindia_nsecm_security_csv_v6_9.market_5_eligibility.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecm_security_csv_v6_9.lines.current then
    return nil, "the line stops before Market 5 Eligibility"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecm_security_csv_v6_9.lines.scan(offset, nseindia_nsecm_security_csv_v6_9.market_5_eligibility.delimiter)
  end
  local text = string.sub(nseindia_nsecm_security_csv_v6_9.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.market_5_eligibility, buffer(offset, length), text, nseindia_nsecm_security_csv_v6_9.market_5_eligibility.display(text))
  end
  return index
end

-- Market 6 Status
nseindia_nsecm_security_csv_v6_9.market_6_status = {}

-- Market 6 Status ends at "|"
nseindia_nsecm_security_csv_v6_9.market_6_status.delimiter = "|"
-- Market 6 Status is an unsigned integer

-- Display: Market 6 Status
nseindia_nsecm_security_csv_v6_9.market_6_status.labels = {
  ["1"] = "Market 6 Status: Preopen (1)",
  ["2"] = "Market 6 Status: Open (2)",
  ["3"] = "Market 6 Status: Suspended (3)",
  ["4"] = "Market 6 Status: Preopen Extended (4)",
  ["5"] = "Market 6 Status: Open With Market (5)",
  ["6"] = "Market 6 Status: Price Discovery (6)",
}

nseindia_nsecm_security_csv_v6_9.market_6_status.display = function(value)
  return nseindia_nsecm_security_csv_v6_9.market_6_status.labels[value] or "Market 6 Status: Unknown("..value..")"
end

-- Dissect: Market 6 Status
nseindia_nsecm_security_csv_v6_9.market_6_status.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecm_security_csv_v6_9.lines.current then
    return nil, "the line stops before Market 6 Status"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecm_security_csv_v6_9.lines.scan(offset, nseindia_nsecm_security_csv_v6_9.market_6_status.delimiter)
  end
  local text = string.sub(nseindia_nsecm_security_csv_v6_9.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsecm_security_csv_v6_9.lines.unsigned(text)
  if value == nil then
    return nil, "Market 6 Status \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.market_6_status, buffer(offset, length), value, nseindia_nsecm_security_csv_v6_9.market_6_status.display(text))
  end
  return index
end

-- Market 6 Eligibility
nseindia_nsecm_security_csv_v6_9.market_6_eligibility = {}

-- Market 6 Eligibility ends at "|"
nseindia_nsecm_security_csv_v6_9.market_6_eligibility.delimiter = "|"
-- Market 6 Eligibility is text in Ascii
nseindia_nsecm_security_csv_v6_9.market_6_eligibility.encoding = ENC_ASCII

-- Display: Market 6 Eligibility
nseindia_nsecm_security_csv_v6_9.market_6_eligibility.labels = {
  ["1"] = "Market 6 Eligibility: Eligible (1)",
  ["0"] = "Market 6 Eligibility: Not Eligible (0)",
}

nseindia_nsecm_security_csv_v6_9.market_6_eligibility.display = function(value)
  return nseindia_nsecm_security_csv_v6_9.market_6_eligibility.labels[value] or "Market 6 Eligibility: Unknown("..value..")"
end

-- Dissect: Market 6 Eligibility
nseindia_nsecm_security_csv_v6_9.market_6_eligibility.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecm_security_csv_v6_9.lines.current then
    return nil, "the line stops before Market 6 Eligibility"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecm_security_csv_v6_9.lines.scan(offset, nseindia_nsecm_security_csv_v6_9.market_6_eligibility.delimiter)
  end
  local text = string.sub(nseindia_nsecm_security_csv_v6_9.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.market_6_eligibility, buffer(offset, length), text, nseindia_nsecm_security_csv_v6_9.market_6_eligibility.display(text))
  end
  return index
end

-- Board Lot Quantity
nseindia_nsecm_security_csv_v6_9.board_lot_quantity = {}

-- Board Lot Quantity ends at "|"
nseindia_nsecm_security_csv_v6_9.board_lot_quantity.delimiter = "|"
-- Board Lot Quantity is an unsigned integer

-- Display: Board Lot Quantity
nseindia_nsecm_security_csv_v6_9.board_lot_quantity.display = function(value)
  return "Board Lot Quantity: "..value
end

-- Dissect: Board Lot Quantity
nseindia_nsecm_security_csv_v6_9.board_lot_quantity.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecm_security_csv_v6_9.lines.current then
    return nil, "the line stops before Board Lot Quantity"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecm_security_csv_v6_9.lines.scan(offset, nseindia_nsecm_security_csv_v6_9.board_lot_quantity.delimiter)
  end
  local text = string.sub(nseindia_nsecm_security_csv_v6_9.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsecm_security_csv_v6_9.lines.unsigned(text)
  if value == nil then
    return nil, "Board Lot Quantity \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.board_lot_quantity, buffer(offset, length), value, nseindia_nsecm_security_csv_v6_9.board_lot_quantity.display(tostring(value)))
  end
  return index
end

-- Tick Size
nseindia_nsecm_security_csv_v6_9.tick_size = {}

-- Tick Size ends at "|"
nseindia_nsecm_security_csv_v6_9.tick_size.delimiter = "|"
-- Tick Size is a signed integer

-- Display: Tick Size
nseindia_nsecm_security_csv_v6_9.tick_size.display = function(value)
  return "Tick Size: "..value
end

-- Dissect: Tick Size
nseindia_nsecm_security_csv_v6_9.tick_size.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecm_security_csv_v6_9.lines.current then
    return nil, "the line stops before Tick Size"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecm_security_csv_v6_9.lines.scan(offset, nseindia_nsecm_security_csv_v6_9.tick_size.delimiter)
  end
  local text = string.sub(nseindia_nsecm_security_csv_v6_9.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsecm_security_csv_v6_9.lines.signed(text)
  if value == nil then
    return nil, "Tick Size \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.tick_size, buffer(offset, length), value, nseindia_nsecm_security_csv_v6_9.tick_size.display(tostring(value)))
  end
  return index
end

-- Name
nseindia_nsecm_security_csv_v6_9.name = {}

-- Name ends at "|"
nseindia_nsecm_security_csv_v6_9.name.delimiter = "|"
-- Name is text in Ascii
nseindia_nsecm_security_csv_v6_9.name.encoding = ENC_ASCII

-- Display: Name
nseindia_nsecm_security_csv_v6_9.name.display = function(value)
  return "Name: "..value
end

-- Dissect: Name
nseindia_nsecm_security_csv_v6_9.name.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecm_security_csv_v6_9.lines.current then
    return nil, "the line stops before Name"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecm_security_csv_v6_9.lines.scan(offset, nseindia_nsecm_security_csv_v6_9.name.delimiter)
  end
  local text = string.sub(nseindia_nsecm_security_csv_v6_9.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.name, buffer(offset, length), text, nseindia_nsecm_security_csv_v6_9.name.display(text))
  end
  return index
end

-- Surv Ind
nseindia_nsecm_security_csv_v6_9.surv_ind = {}

-- Surv Ind ends at "|"
nseindia_nsecm_security_csv_v6_9.surv_ind.delimiter = "|"
-- Surv Ind is an unsigned integer

-- Display: Surv Ind
nseindia_nsecm_security_csv_v6_9.surv_ind.display = function(value)
  return "Surv Ind: "..value
end

-- Dissect: Surv Ind
nseindia_nsecm_security_csv_v6_9.surv_ind.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecm_security_csv_v6_9.lines.current then
    return nil, "the line stops before Surv Ind"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecm_security_csv_v6_9.lines.scan(offset, nseindia_nsecm_security_csv_v6_9.surv_ind.delimiter)
  end
  local text = string.sub(nseindia_nsecm_security_csv_v6_9.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsecm_security_csv_v6_9.lines.unsigned(text)
  if value == nil then
    return nil, "Surv Ind \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.surv_ind, buffer(offset, length), value, nseindia_nsecm_security_csv_v6_9.surv_ind.display(tostring(value)))
  end
  return index
end

-- Issue Start Date
nseindia_nsecm_security_csv_v6_9.issue_start_date = {}

-- Issue Start Date ends at "|"
nseindia_nsecm_security_csv_v6_9.issue_start_date.delimiter = "|"
-- Issue Start Date is a timestamp: Unit Seconds, Epoch Dos, on the clock of Asia/Kolkata, 9 digits of a fraction of its unit
nseindia_nsecm_security_csv_v6_9.issue_start_date.digits = 9
nseindia_nsecm_security_csv_v6_9.issue_start_date.signed = true
nseindia_nsecm_security_csv_v6_9.issue_start_date.zone = nseindia_nsecm_security_csv_v6_9.zones["Asia/Kolkata"]

-- Display: Issue Start Date
nseindia_nsecm_security_csv_v6_9.issue_start_date.display = function(value)
  return "Issue Start Date: "..value
end

-- Dissect: Issue Start Date
nseindia_nsecm_security_csv_v6_9.issue_start_date.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecm_security_csv_v6_9.lines.current then
    return nil, "the line stops before Issue Start Date"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecm_security_csv_v6_9.lines.scan(offset, nseindia_nsecm_security_csv_v6_9.issue_start_date.delimiter)
  end
  local text = string.sub(nseindia_nsecm_security_csv_v6_9.lines.current, offset + 1, offset + length)
  if text == "0" then
    if parent ~= nil then
      parent:add(buffer(offset, length), "Issue Start Date: No Date")
    end
    return index
  end
  local wall, nanoseconds = nseindia_nsecm_security_csv_v6_9.lines.dos(text, nseindia_nsecm_security_csv_v6_9.issue_start_date.digits, nseindia_nsecm_security_csv_v6_9.issue_start_date.signed)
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
    local utc = nseindia_nsecm_security_csv_v6_9.lines.instant(nseindia_nsecm_security_csv_v6_9.issue_start_date.zone, wall)
    if utc == nil then
      parent:add(range, "Issue Start Date: " .. value .. ", outside the years its zone's offsets are written for")
    end
    if utc ~= nil then
      parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.issue_start_date, range, NSTime(utc, nanoseconds), nseindia_nsecm_security_csv_v6_9.issue_start_date.display(value))
    end
  end
  return index
end

-- Issue IP Date
nseindia_nsecm_security_csv_v6_9.issue_ip_date = {}

-- Issue IP Date ends at "|"
nseindia_nsecm_security_csv_v6_9.issue_ip_date.delimiter = "|"
-- Issue IP Date is a timestamp: Unit Seconds, Epoch Dos, on the clock of Asia/Kolkata, 9 digits of a fraction of its unit
nseindia_nsecm_security_csv_v6_9.issue_ip_date.digits = 9
nseindia_nsecm_security_csv_v6_9.issue_ip_date.signed = true
nseindia_nsecm_security_csv_v6_9.issue_ip_date.zone = nseindia_nsecm_security_csv_v6_9.zones["Asia/Kolkata"]

-- Display: Issue IP Date
nseindia_nsecm_security_csv_v6_9.issue_ip_date.display = function(value)
  return "Issue IP Date: "..value
end

-- Dissect: Issue IP Date
nseindia_nsecm_security_csv_v6_9.issue_ip_date.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecm_security_csv_v6_9.lines.current then
    return nil, "the line stops before Issue IP Date"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecm_security_csv_v6_9.lines.scan(offset, nseindia_nsecm_security_csv_v6_9.issue_ip_date.delimiter)
  end
  local text = string.sub(nseindia_nsecm_security_csv_v6_9.lines.current, offset + 1, offset + length)
  if text == "0" then
    if parent ~= nil then
      parent:add(buffer(offset, length), "Issue IP Date: No Date")
    end
    return index
  end
  local wall, nanoseconds = nseindia_nsecm_security_csv_v6_9.lines.dos(text, nseindia_nsecm_security_csv_v6_9.issue_ip_date.digits, nseindia_nsecm_security_csv_v6_9.issue_ip_date.signed)
  if wall == nil then
    return nil, "Issue IP Date \"" .. text .. "\" " .. nanoseconds
  end
  if parent ~= nil then
    local range = buffer(offset, length)
    -- its reading on the clock of Asia/Kolkata, and the UTC instant it is
    local value = os.date("!%Y-%m-%d %H:%M:%S", wall)
    if nanoseconds ~= 0 then
      value = value .. string.format(".%09d", nanoseconds)
    end
    value = value .. " Asia/Kolkata"
    local utc = nseindia_nsecm_security_csv_v6_9.lines.instant(nseindia_nsecm_security_csv_v6_9.issue_ip_date.zone, wall)
    if utc == nil then
      parent:add(range, "Issue IP Date: " .. value .. ", outside the years its zone's offsets are written for")
    end
    if utc ~= nil then
      parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.issue_ip_date, range, NSTime(utc, nanoseconds), nseindia_nsecm_security_csv_v6_9.issue_ip_date.display(value))
    end
  end
  return index
end

-- Maturity Date
nseindia_nsecm_security_csv_v6_9.maturity_date = {}

-- Maturity Date ends at "|"
nseindia_nsecm_security_csv_v6_9.maturity_date.delimiter = "|"
-- Maturity Date is a timestamp: Unit Seconds, Epoch Dos, on the clock of Asia/Kolkata, 9 digits of a fraction of its unit
nseindia_nsecm_security_csv_v6_9.maturity_date.digits = 9
nseindia_nsecm_security_csv_v6_9.maturity_date.signed = true
nseindia_nsecm_security_csv_v6_9.maturity_date.zone = nseindia_nsecm_security_csv_v6_9.zones["Asia/Kolkata"]

-- Display: Maturity Date
nseindia_nsecm_security_csv_v6_9.maturity_date.display = function(value)
  return "Maturity Date: "..value
end

-- Dissect: Maturity Date
nseindia_nsecm_security_csv_v6_9.maturity_date.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecm_security_csv_v6_9.lines.current then
    return nil, "the line stops before Maturity Date"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecm_security_csv_v6_9.lines.scan(offset, nseindia_nsecm_security_csv_v6_9.maturity_date.delimiter)
  end
  local text = string.sub(nseindia_nsecm_security_csv_v6_9.lines.current, offset + 1, offset + length)
  if text == "0" then
    if parent ~= nil then
      parent:add(buffer(offset, length), "Maturity Date: No Date")
    end
    return index
  end
  local wall, nanoseconds = nseindia_nsecm_security_csv_v6_9.lines.dos(text, nseindia_nsecm_security_csv_v6_9.maturity_date.digits, nseindia_nsecm_security_csv_v6_9.maturity_date.signed)
  if wall == nil then
    return nil, "Maturity Date \"" .. text .. "\" " .. nanoseconds
  end
  if parent ~= nil then
    local range = buffer(offset, length)
    -- its reading on the clock of Asia/Kolkata, and the UTC instant it is
    local value = os.date("!%Y-%m-%d %H:%M:%S", wall)
    if nanoseconds ~= 0 then
      value = value .. string.format(".%09d", nanoseconds)
    end
    value = value .. " Asia/Kolkata"
    local utc = nseindia_nsecm_security_csv_v6_9.lines.instant(nseindia_nsecm_security_csv_v6_9.maturity_date.zone, wall)
    if utc == nil then
      parent:add(range, "Maturity Date: " .. value .. ", outside the years its zone's offsets are written for")
    end
    if utc ~= nil then
      parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.maturity_date, range, NSTime(utc, nanoseconds), nseindia_nsecm_security_csv_v6_9.maturity_date.display(value))
    end
  end
  return index
end

-- Freeze Percent
nseindia_nsecm_security_csv_v6_9.freeze_percent = {}

-- Freeze Percent ends at "|"
nseindia_nsecm_security_csv_v6_9.freeze_percent.delimiter = "|"
-- Freeze Percent is an unsigned integer

-- Display: Freeze Percent
nseindia_nsecm_security_csv_v6_9.freeze_percent.display = function(value)
  return "Freeze Percent: "..value
end

-- Dissect: Freeze Percent
nseindia_nsecm_security_csv_v6_9.freeze_percent.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecm_security_csv_v6_9.lines.current then
    return nil, "the line stops before Freeze Percent"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecm_security_csv_v6_9.lines.scan(offset, nseindia_nsecm_security_csv_v6_9.freeze_percent.delimiter)
  end
  local text = string.sub(nseindia_nsecm_security_csv_v6_9.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsecm_security_csv_v6_9.lines.unsigned(text)
  if value == nil then
    return nil, "Freeze Percent \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.freeze_percent, buffer(offset, length), value, nseindia_nsecm_security_csv_v6_9.freeze_percent.display(tostring(value)))
  end
  return index
end

-- Listing Date
nseindia_nsecm_security_csv_v6_9.listing_date = {}

-- Listing Date ends at "|"
nseindia_nsecm_security_csv_v6_9.listing_date.delimiter = "|"
-- Listing Date is a timestamp: Unit Seconds, Epoch Dos, on the clock of Asia/Kolkata, 9 digits of a fraction of its unit
nseindia_nsecm_security_csv_v6_9.listing_date.digits = 9
nseindia_nsecm_security_csv_v6_9.listing_date.signed = true
nseindia_nsecm_security_csv_v6_9.listing_date.zone = nseindia_nsecm_security_csv_v6_9.zones["Asia/Kolkata"]

-- Display: Listing Date
nseindia_nsecm_security_csv_v6_9.listing_date.display = function(value)
  return "Listing Date: "..value
end

-- Dissect: Listing Date
nseindia_nsecm_security_csv_v6_9.listing_date.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecm_security_csv_v6_9.lines.current then
    return nil, "the line stops before Listing Date"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecm_security_csv_v6_9.lines.scan(offset, nseindia_nsecm_security_csv_v6_9.listing_date.delimiter)
  end
  local text = string.sub(nseindia_nsecm_security_csv_v6_9.lines.current, offset + 1, offset + length)
  if text == "0" then
    if parent ~= nil then
      parent:add(buffer(offset, length), "Listing Date: No Date")
    end
    return index
  end
  local wall, nanoseconds = nseindia_nsecm_security_csv_v6_9.lines.dos(text, nseindia_nsecm_security_csv_v6_9.listing_date.digits, nseindia_nsecm_security_csv_v6_9.listing_date.signed)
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
    local utc = nseindia_nsecm_security_csv_v6_9.lines.instant(nseindia_nsecm_security_csv_v6_9.listing_date.zone, wall)
    if utc == nil then
      parent:add(range, "Listing Date: " .. value .. ", outside the years its zone's offsets are written for")
    end
    if utc ~= nil then
      parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.listing_date, range, NSTime(utc, nanoseconds), nseindia_nsecm_security_csv_v6_9.listing_date.display(value))
    end
  end
  return index
end

-- Expulsion Date
nseindia_nsecm_security_csv_v6_9.expulsion_date = {}

-- Expulsion Date ends at "|"
nseindia_nsecm_security_csv_v6_9.expulsion_date.delimiter = "|"
-- Expulsion Date is a timestamp: Unit Seconds, Epoch Dos, on the clock of Asia/Kolkata, 9 digits of a fraction of its unit
nseindia_nsecm_security_csv_v6_9.expulsion_date.digits = 9
nseindia_nsecm_security_csv_v6_9.expulsion_date.signed = true
nseindia_nsecm_security_csv_v6_9.expulsion_date.zone = nseindia_nsecm_security_csv_v6_9.zones["Asia/Kolkata"]

-- Display: Expulsion Date
nseindia_nsecm_security_csv_v6_9.expulsion_date.display = function(value)
  return "Expulsion Date: "..value
end

-- Dissect: Expulsion Date
nseindia_nsecm_security_csv_v6_9.expulsion_date.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecm_security_csv_v6_9.lines.current then
    return nil, "the line stops before Expulsion Date"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecm_security_csv_v6_9.lines.scan(offset, nseindia_nsecm_security_csv_v6_9.expulsion_date.delimiter)
  end
  local text = string.sub(nseindia_nsecm_security_csv_v6_9.lines.current, offset + 1, offset + length)
  if text == "0" then
    if parent ~= nil then
      parent:add(buffer(offset, length), "Expulsion Date: No Date")
    end
    return index
  end
  local wall, nanoseconds = nseindia_nsecm_security_csv_v6_9.lines.dos(text, nseindia_nsecm_security_csv_v6_9.expulsion_date.digits, nseindia_nsecm_security_csv_v6_9.expulsion_date.signed)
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
    local utc = nseindia_nsecm_security_csv_v6_9.lines.instant(nseindia_nsecm_security_csv_v6_9.expulsion_date.zone, wall)
    if utc == nil then
      parent:add(range, "Expulsion Date: " .. value .. ", outside the years its zone's offsets are written for")
    end
    if utc ~= nil then
      parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.expulsion_date, range, NSTime(utc, nanoseconds), nseindia_nsecm_security_csv_v6_9.expulsion_date.display(value))
    end
  end
  return index
end

-- Readmission Date
nseindia_nsecm_security_csv_v6_9.readmission_date = {}

-- Readmission Date ends at "|"
nseindia_nsecm_security_csv_v6_9.readmission_date.delimiter = "|"
-- Readmission Date is a timestamp: Unit Seconds, Epoch Dos, on the clock of Asia/Kolkata, 9 digits of a fraction of its unit
nseindia_nsecm_security_csv_v6_9.readmission_date.digits = 9
nseindia_nsecm_security_csv_v6_9.readmission_date.signed = true
nseindia_nsecm_security_csv_v6_9.readmission_date.zone = nseindia_nsecm_security_csv_v6_9.zones["Asia/Kolkata"]

-- Display: Readmission Date
nseindia_nsecm_security_csv_v6_9.readmission_date.display = function(value)
  return "Readmission Date: "..value
end

-- Dissect: Readmission Date
nseindia_nsecm_security_csv_v6_9.readmission_date.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecm_security_csv_v6_9.lines.current then
    return nil, "the line stops before Readmission Date"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecm_security_csv_v6_9.lines.scan(offset, nseindia_nsecm_security_csv_v6_9.readmission_date.delimiter)
  end
  local text = string.sub(nseindia_nsecm_security_csv_v6_9.lines.current, offset + 1, offset + length)
  if text == "0" then
    if parent ~= nil then
      parent:add(buffer(offset, length), "Readmission Date: No Date")
    end
    return index
  end
  local wall, nanoseconds = nseindia_nsecm_security_csv_v6_9.lines.dos(text, nseindia_nsecm_security_csv_v6_9.readmission_date.digits, nseindia_nsecm_security_csv_v6_9.readmission_date.signed)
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
    local utc = nseindia_nsecm_security_csv_v6_9.lines.instant(nseindia_nsecm_security_csv_v6_9.readmission_date.zone, wall)
    if utc == nil then
      parent:add(range, "Readmission Date: " .. value .. ", outside the years its zone's offsets are written for")
    end
    if utc ~= nil then
      parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.readmission_date, range, NSTime(utc, nanoseconds), nseindia_nsecm_security_csv_v6_9.readmission_date.display(value))
    end
  end
  return index
end

-- Ex Date
nseindia_nsecm_security_csv_v6_9.ex_date = {}

-- Ex Date ends at "|"
nseindia_nsecm_security_csv_v6_9.ex_date.delimiter = "|"
-- Ex Date is a timestamp: Unit Seconds, Epoch Dos, on the clock of Asia/Kolkata, 9 digits of a fraction of its unit
nseindia_nsecm_security_csv_v6_9.ex_date.digits = 9
nseindia_nsecm_security_csv_v6_9.ex_date.signed = true
nseindia_nsecm_security_csv_v6_9.ex_date.zone = nseindia_nsecm_security_csv_v6_9.zones["Asia/Kolkata"]

-- Display: Ex Date
nseindia_nsecm_security_csv_v6_9.ex_date.display = function(value)
  return "Ex Date: "..value
end

-- Dissect: Ex Date
nseindia_nsecm_security_csv_v6_9.ex_date.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecm_security_csv_v6_9.lines.current then
    return nil, "the line stops before Ex Date"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecm_security_csv_v6_9.lines.scan(offset, nseindia_nsecm_security_csv_v6_9.ex_date.delimiter)
  end
  local text = string.sub(nseindia_nsecm_security_csv_v6_9.lines.current, offset + 1, offset + length)
  if text == "0" then
    if parent ~= nil then
      parent:add(buffer(offset, length), "Ex Date: No Date")
    end
    return index
  end
  local wall, nanoseconds = nseindia_nsecm_security_csv_v6_9.lines.dos(text, nseindia_nsecm_security_csv_v6_9.ex_date.digits, nseindia_nsecm_security_csv_v6_9.ex_date.signed)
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
    local utc = nseindia_nsecm_security_csv_v6_9.lines.instant(nseindia_nsecm_security_csv_v6_9.ex_date.zone, wall)
    if utc == nil then
      parent:add(range, "Ex Date: " .. value .. ", outside the years its zone's offsets are written for")
    end
    if utc ~= nil then
      parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.ex_date, range, NSTime(utc, nanoseconds), nseindia_nsecm_security_csv_v6_9.ex_date.display(value))
    end
  end
  return index
end

-- Record Date
nseindia_nsecm_security_csv_v6_9.record_date = {}

-- Record Date ends at "|"
nseindia_nsecm_security_csv_v6_9.record_date.delimiter = "|"
-- Record Date is a timestamp: Unit Seconds, Epoch Dos, on the clock of Asia/Kolkata, 9 digits of a fraction of its unit
nseindia_nsecm_security_csv_v6_9.record_date.digits = 9
nseindia_nsecm_security_csv_v6_9.record_date.signed = true
nseindia_nsecm_security_csv_v6_9.record_date.zone = nseindia_nsecm_security_csv_v6_9.zones["Asia/Kolkata"]

-- Display: Record Date
nseindia_nsecm_security_csv_v6_9.record_date.display = function(value)
  return "Record Date: "..value
end

-- Dissect: Record Date
nseindia_nsecm_security_csv_v6_9.record_date.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecm_security_csv_v6_9.lines.current then
    return nil, "the line stops before Record Date"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecm_security_csv_v6_9.lines.scan(offset, nseindia_nsecm_security_csv_v6_9.record_date.delimiter)
  end
  local text = string.sub(nseindia_nsecm_security_csv_v6_9.lines.current, offset + 1, offset + length)
  if text == "0" then
    if parent ~= nil then
      parent:add(buffer(offset, length), "Record Date: No Date")
    end
    return index
  end
  local wall, nanoseconds = nseindia_nsecm_security_csv_v6_9.lines.dos(text, nseindia_nsecm_security_csv_v6_9.record_date.digits, nseindia_nsecm_security_csv_v6_9.record_date.signed)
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
    local utc = nseindia_nsecm_security_csv_v6_9.lines.instant(nseindia_nsecm_security_csv_v6_9.record_date.zone, wall)
    if utc == nil then
      parent:add(range, "Record Date: " .. value .. ", outside the years its zone's offsets are written for")
    end
    if utc ~= nil then
      parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.record_date, range, NSTime(utc, nanoseconds), nseindia_nsecm_security_csv_v6_9.record_date.display(value))
    end
  end
  return index
end

-- No Delivery Start Date
nseindia_nsecm_security_csv_v6_9.no_delivery_start_date = {}

-- No Delivery Start Date ends at "|"
nseindia_nsecm_security_csv_v6_9.no_delivery_start_date.delimiter = "|"
-- No Delivery Start Date is a timestamp: Unit Seconds, Epoch Dos, on the clock of Asia/Kolkata, 9 digits of a fraction of its unit
nseindia_nsecm_security_csv_v6_9.no_delivery_start_date.digits = 9
nseindia_nsecm_security_csv_v6_9.no_delivery_start_date.signed = true
nseindia_nsecm_security_csv_v6_9.no_delivery_start_date.zone = nseindia_nsecm_security_csv_v6_9.zones["Asia/Kolkata"]

-- Display: No Delivery Start Date
nseindia_nsecm_security_csv_v6_9.no_delivery_start_date.display = function(value)
  return "No Delivery Start Date: "..value
end

-- Dissect: No Delivery Start Date
nseindia_nsecm_security_csv_v6_9.no_delivery_start_date.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecm_security_csv_v6_9.lines.current then
    return nil, "the line stops before No Delivery Start Date"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecm_security_csv_v6_9.lines.scan(offset, nseindia_nsecm_security_csv_v6_9.no_delivery_start_date.delimiter)
  end
  local text = string.sub(nseindia_nsecm_security_csv_v6_9.lines.current, offset + 1, offset + length)
  if text == "0" then
    if parent ~= nil then
      parent:add(buffer(offset, length), "No Delivery Start Date: No Date")
    end
    return index
  end
  local wall, nanoseconds = nseindia_nsecm_security_csv_v6_9.lines.dos(text, nseindia_nsecm_security_csv_v6_9.no_delivery_start_date.digits, nseindia_nsecm_security_csv_v6_9.no_delivery_start_date.signed)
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
    local utc = nseindia_nsecm_security_csv_v6_9.lines.instant(nseindia_nsecm_security_csv_v6_9.no_delivery_start_date.zone, wall)
    if utc == nil then
      parent:add(range, "No Delivery Start Date: " .. value .. ", outside the years its zone's offsets are written for")
    end
    if utc ~= nil then
      parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.no_delivery_start_date, range, NSTime(utc, nanoseconds), nseindia_nsecm_security_csv_v6_9.no_delivery_start_date.display(value))
    end
  end
  return index
end

-- No Delivery End Date
nseindia_nsecm_security_csv_v6_9.no_delivery_end_date = {}

-- No Delivery End Date ends at "|"
nseindia_nsecm_security_csv_v6_9.no_delivery_end_date.delimiter = "|"
-- No Delivery End Date is a timestamp: Unit Seconds, Epoch Dos, on the clock of Asia/Kolkata, 9 digits of a fraction of its unit
nseindia_nsecm_security_csv_v6_9.no_delivery_end_date.digits = 9
nseindia_nsecm_security_csv_v6_9.no_delivery_end_date.signed = true
nseindia_nsecm_security_csv_v6_9.no_delivery_end_date.zone = nseindia_nsecm_security_csv_v6_9.zones["Asia/Kolkata"]

-- Display: No Delivery End Date
nseindia_nsecm_security_csv_v6_9.no_delivery_end_date.display = function(value)
  return "No Delivery End Date: "..value
end

-- Dissect: No Delivery End Date
nseindia_nsecm_security_csv_v6_9.no_delivery_end_date.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecm_security_csv_v6_9.lines.current then
    return nil, "the line stops before No Delivery End Date"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecm_security_csv_v6_9.lines.scan(offset, nseindia_nsecm_security_csv_v6_9.no_delivery_end_date.delimiter)
  end
  local text = string.sub(nseindia_nsecm_security_csv_v6_9.lines.current, offset + 1, offset + length)
  if text == "0" then
    if parent ~= nil then
      parent:add(buffer(offset, length), "No Delivery End Date: No Date")
    end
    return index
  end
  local wall, nanoseconds = nseindia_nsecm_security_csv_v6_9.lines.dos(text, nseindia_nsecm_security_csv_v6_9.no_delivery_end_date.digits, nseindia_nsecm_security_csv_v6_9.no_delivery_end_date.signed)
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
    local utc = nseindia_nsecm_security_csv_v6_9.lines.instant(nseindia_nsecm_security_csv_v6_9.no_delivery_end_date.zone, wall)
    if utc == nil then
      parent:add(range, "No Delivery End Date: " .. value .. ", outside the years its zone's offsets are written for")
    end
    if utc ~= nil then
      parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.no_delivery_end_date, range, NSTime(utc, nanoseconds), nseindia_nsecm_security_csv_v6_9.no_delivery_end_date.display(value))
    end
  end
  return index
end

-- Participant In Market Index
nseindia_nsecm_security_csv_v6_9.participant_in_market_index = {}

-- Participant In Market Index ends at "|"
nseindia_nsecm_security_csv_v6_9.participant_in_market_index.delimiter = "|"
-- Participant In Market Index is text in Ascii
nseindia_nsecm_security_csv_v6_9.participant_in_market_index.encoding = ENC_ASCII

-- Display: Participant In Market Index
nseindia_nsecm_security_csv_v6_9.participant_in_market_index.labels = {
  ["1"] = "Participant In Market Index: Yes (1)",
  ["0"] = "Participant In Market Index: No (0)",
}

nseindia_nsecm_security_csv_v6_9.participant_in_market_index.display = function(value)
  return nseindia_nsecm_security_csv_v6_9.participant_in_market_index.labels[value] or "Participant In Market Index: Unknown("..value..")"
end

-- Dissect: Participant In Market Index
nseindia_nsecm_security_csv_v6_9.participant_in_market_index.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecm_security_csv_v6_9.lines.current then
    return nil, "the line stops before Participant In Market Index"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecm_security_csv_v6_9.lines.scan(offset, nseindia_nsecm_security_csv_v6_9.participant_in_market_index.delimiter)
  end
  local text = string.sub(nseindia_nsecm_security_csv_v6_9.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.participant_in_market_index, buffer(offset, length), text, nseindia_nsecm_security_csv_v6_9.participant_in_market_index.display(text))
  end
  return index
end

-- AON
nseindia_nsecm_security_csv_v6_9.aon = {}

-- AON ends at "|"
nseindia_nsecm_security_csv_v6_9.aon.delimiter = "|"
-- AON is text in Ascii
nseindia_nsecm_security_csv_v6_9.aon.encoding = ENC_ASCII

-- Display: AON
nseindia_nsecm_security_csv_v6_9.aon.labels = {
  ["1"] = "AON: Yes (1)",
  ["0"] = "AON: No (0)",
}

nseindia_nsecm_security_csv_v6_9.aon.display = function(value)
  return nseindia_nsecm_security_csv_v6_9.aon.labels[value] or "AON: Unknown("..value..")"
end

-- Dissect: AON
nseindia_nsecm_security_csv_v6_9.aon.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecm_security_csv_v6_9.lines.current then
    return nil, "the line stops before AON"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecm_security_csv_v6_9.lines.scan(offset, nseindia_nsecm_security_csv_v6_9.aon.delimiter)
  end
  local text = string.sub(nseindia_nsecm_security_csv_v6_9.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.aon, buffer(offset, length), text, nseindia_nsecm_security_csv_v6_9.aon.display(text))
  end
  return index
end

-- MF
nseindia_nsecm_security_csv_v6_9.mf = {}

-- MF ends at "|"
nseindia_nsecm_security_csv_v6_9.mf.delimiter = "|"
-- MF is text in Ascii
nseindia_nsecm_security_csv_v6_9.mf.encoding = ENC_ASCII

-- Display: MF
nseindia_nsecm_security_csv_v6_9.mf.labels = {
  ["1"] = "MF: Yes (1)",
  ["0"] = "MF: No (0)",
}

nseindia_nsecm_security_csv_v6_9.mf.display = function(value)
  return nseindia_nsecm_security_csv_v6_9.mf.labels[value] or "MF: Unknown("..value..")"
end

-- Dissect: MF
nseindia_nsecm_security_csv_v6_9.mf.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecm_security_csv_v6_9.lines.current then
    return nil, "the line stops before MF"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecm_security_csv_v6_9.lines.scan(offset, nseindia_nsecm_security_csv_v6_9.mf.delimiter)
  end
  local text = string.sub(nseindia_nsecm_security_csv_v6_9.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.mf, buffer(offset, length), text, nseindia_nsecm_security_csv_v6_9.mf.display(text))
  end
  return index
end

-- Settlement Type
nseindia_nsecm_security_csv_v6_9.settlement_type = {}

-- Settlement Type ends at "|"
nseindia_nsecm_security_csv_v6_9.settlement_type.delimiter = "|"
-- Settlement Type is an unsigned integer

-- Display: Settlement Type
nseindia_nsecm_security_csv_v6_9.settlement_type.labels = {
  ["0"] = "Settlement Type: T Plus 0 (0)",
  ["1"] = "Settlement Type: T Plus 1 (1)",
}

nseindia_nsecm_security_csv_v6_9.settlement_type.display = function(value)
  return nseindia_nsecm_security_csv_v6_9.settlement_type.labels[value] or "Settlement Type: Unknown("..value..")"
end

-- Dissect: Settlement Type
nseindia_nsecm_security_csv_v6_9.settlement_type.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecm_security_csv_v6_9.lines.current then
    return nil, "the line stops before Settlement Type"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecm_security_csv_v6_9.lines.scan(offset, nseindia_nsecm_security_csv_v6_9.settlement_type.delimiter)
  end
  local text = string.sub(nseindia_nsecm_security_csv_v6_9.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsecm_security_csv_v6_9.lines.unsigned(text)
  if value == nil then
    return nil, "Settlement Type \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.settlement_type, buffer(offset, length), value, nseindia_nsecm_security_csv_v6_9.settlement_type.display(text))
  end
  return index
end

-- Book Closure Start Date
nseindia_nsecm_security_csv_v6_9.book_closure_start_date = {}

-- Book Closure Start Date ends at "|"
nseindia_nsecm_security_csv_v6_9.book_closure_start_date.delimiter = "|"
-- Book Closure Start Date is a timestamp: Unit Seconds, Epoch Dos, on the clock of Asia/Kolkata, 9 digits of a fraction of its unit
nseindia_nsecm_security_csv_v6_9.book_closure_start_date.digits = 9
nseindia_nsecm_security_csv_v6_9.book_closure_start_date.signed = true
nseindia_nsecm_security_csv_v6_9.book_closure_start_date.zone = nseindia_nsecm_security_csv_v6_9.zones["Asia/Kolkata"]

-- Display: Book Closure Start Date
nseindia_nsecm_security_csv_v6_9.book_closure_start_date.display = function(value)
  return "Book Closure Start Date: "..value
end

-- Dissect: Book Closure Start Date
nseindia_nsecm_security_csv_v6_9.book_closure_start_date.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecm_security_csv_v6_9.lines.current then
    return nil, "the line stops before Book Closure Start Date"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecm_security_csv_v6_9.lines.scan(offset, nseindia_nsecm_security_csv_v6_9.book_closure_start_date.delimiter)
  end
  local text = string.sub(nseindia_nsecm_security_csv_v6_9.lines.current, offset + 1, offset + length)
  if text == "0" then
    if parent ~= nil then
      parent:add(buffer(offset, length), "Book Closure Start Date: No Date")
    end
    return index
  end
  local wall, nanoseconds = nseindia_nsecm_security_csv_v6_9.lines.dos(text, nseindia_nsecm_security_csv_v6_9.book_closure_start_date.digits, nseindia_nsecm_security_csv_v6_9.book_closure_start_date.signed)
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
    local utc = nseindia_nsecm_security_csv_v6_9.lines.instant(nseindia_nsecm_security_csv_v6_9.book_closure_start_date.zone, wall)
    if utc == nil then
      parent:add(range, "Book Closure Start Date: " .. value .. ", outside the years its zone's offsets are written for")
    end
    if utc ~= nil then
      parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.book_closure_start_date, range, NSTime(utc, nanoseconds), nseindia_nsecm_security_csv_v6_9.book_closure_start_date.display(value))
    end
  end
  return index
end

-- Book Closure End Date
nseindia_nsecm_security_csv_v6_9.book_closure_end_date = {}

-- Book Closure End Date ends at "|"
nseindia_nsecm_security_csv_v6_9.book_closure_end_date.delimiter = "|"
-- Book Closure End Date is a timestamp: Unit Seconds, Epoch Dos, on the clock of Asia/Kolkata, 9 digits of a fraction of its unit
nseindia_nsecm_security_csv_v6_9.book_closure_end_date.digits = 9
nseindia_nsecm_security_csv_v6_9.book_closure_end_date.signed = true
nseindia_nsecm_security_csv_v6_9.book_closure_end_date.zone = nseindia_nsecm_security_csv_v6_9.zones["Asia/Kolkata"]

-- Display: Book Closure End Date
nseindia_nsecm_security_csv_v6_9.book_closure_end_date.display = function(value)
  return "Book Closure End Date: "..value
end

-- Dissect: Book Closure End Date
nseindia_nsecm_security_csv_v6_9.book_closure_end_date.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecm_security_csv_v6_9.lines.current then
    return nil, "the line stops before Book Closure End Date"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecm_security_csv_v6_9.lines.scan(offset, nseindia_nsecm_security_csv_v6_9.book_closure_end_date.delimiter)
  end
  local text = string.sub(nseindia_nsecm_security_csv_v6_9.lines.current, offset + 1, offset + length)
  if text == "0" then
    if parent ~= nil then
      parent:add(buffer(offset, length), "Book Closure End Date: No Date")
    end
    return index
  end
  local wall, nanoseconds = nseindia_nsecm_security_csv_v6_9.lines.dos(text, nseindia_nsecm_security_csv_v6_9.book_closure_end_date.digits, nseindia_nsecm_security_csv_v6_9.book_closure_end_date.signed)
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
    local utc = nseindia_nsecm_security_csv_v6_9.lines.instant(nseindia_nsecm_security_csv_v6_9.book_closure_end_date.zone, wall)
    if utc == nil then
      parent:add(range, "Book Closure End Date: " .. value .. ", outside the years its zone's offsets are written for")
    end
    if utc ~= nil then
      parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.book_closure_end_date, range, NSTime(utc, nanoseconds), nseindia_nsecm_security_csv_v6_9.book_closure_end_date.display(value))
    end
  end
  return index
end

-- Dividend
nseindia_nsecm_security_csv_v6_9.dividend = {}

-- Dividend ends at "|"
nseindia_nsecm_security_csv_v6_9.dividend.delimiter = "|"
-- Dividend is text in Ascii
nseindia_nsecm_security_csv_v6_9.dividend.encoding = ENC_ASCII

-- Display: Dividend
nseindia_nsecm_security_csv_v6_9.dividend.labels = {
  ["1"] = "Dividend: Yes (1)",
  ["0"] = "Dividend: No (0)",
}

nseindia_nsecm_security_csv_v6_9.dividend.display = function(value)
  return nseindia_nsecm_security_csv_v6_9.dividend.labels[value] or "Dividend: Unknown("..value..")"
end

-- Dissect: Dividend
nseindia_nsecm_security_csv_v6_9.dividend.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecm_security_csv_v6_9.lines.current then
    return nil, "the line stops before Dividend"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecm_security_csv_v6_9.lines.scan(offset, nseindia_nsecm_security_csv_v6_9.dividend.delimiter)
  end
  local text = string.sub(nseindia_nsecm_security_csv_v6_9.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.dividend, buffer(offset, length), text, nseindia_nsecm_security_csv_v6_9.dividend.display(text))
  end
  return index
end

-- Rights
nseindia_nsecm_security_csv_v6_9.rights = {}

-- Rights ends at "|"
nseindia_nsecm_security_csv_v6_9.rights.delimiter = "|"
-- Rights is text in Ascii
nseindia_nsecm_security_csv_v6_9.rights.encoding = ENC_ASCII

-- Display: Rights
nseindia_nsecm_security_csv_v6_9.rights.labels = {
  ["1"] = "Rights: Yes (1)",
  ["0"] = "Rights: No (0)",
}

nseindia_nsecm_security_csv_v6_9.rights.display = function(value)
  return nseindia_nsecm_security_csv_v6_9.rights.labels[value] or "Rights: Unknown("..value..")"
end

-- Dissect: Rights
nseindia_nsecm_security_csv_v6_9.rights.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecm_security_csv_v6_9.lines.current then
    return nil, "the line stops before Rights"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecm_security_csv_v6_9.lines.scan(offset, nseindia_nsecm_security_csv_v6_9.rights.delimiter)
  end
  local text = string.sub(nseindia_nsecm_security_csv_v6_9.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.rights, buffer(offset, length), text, nseindia_nsecm_security_csv_v6_9.rights.display(text))
  end
  return index
end

-- Bonus
nseindia_nsecm_security_csv_v6_9.bonus = {}

-- Bonus ends at "|"
nseindia_nsecm_security_csv_v6_9.bonus.delimiter = "|"
-- Bonus is text in Ascii
nseindia_nsecm_security_csv_v6_9.bonus.encoding = ENC_ASCII

-- Display: Bonus
nseindia_nsecm_security_csv_v6_9.bonus.labels = {
  ["1"] = "Bonus: Yes (1)",
  ["0"] = "Bonus: No (0)",
}

nseindia_nsecm_security_csv_v6_9.bonus.display = function(value)
  return nseindia_nsecm_security_csv_v6_9.bonus.labels[value] or "Bonus: Unknown("..value..")"
end

-- Dissect: Bonus
nseindia_nsecm_security_csv_v6_9.bonus.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecm_security_csv_v6_9.lines.current then
    return nil, "the line stops before Bonus"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecm_security_csv_v6_9.lines.scan(offset, nseindia_nsecm_security_csv_v6_9.bonus.delimiter)
  end
  local text = string.sub(nseindia_nsecm_security_csv_v6_9.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.bonus, buffer(offset, length), text, nseindia_nsecm_security_csv_v6_9.bonus.display(text))
  end
  return index
end

-- Interest
nseindia_nsecm_security_csv_v6_9.interest = {}

-- Interest ends at "|"
nseindia_nsecm_security_csv_v6_9.interest.delimiter = "|"
-- Interest is text in Ascii
nseindia_nsecm_security_csv_v6_9.interest.encoding = ENC_ASCII

-- Display: Interest
nseindia_nsecm_security_csv_v6_9.interest.labels = {
  ["1"] = "Interest: Yes (1)",
  ["0"] = "Interest: No (0)",
}

nseindia_nsecm_security_csv_v6_9.interest.display = function(value)
  return nseindia_nsecm_security_csv_v6_9.interest.labels[value] or "Interest: Unknown("..value..")"
end

-- Dissect: Interest
nseindia_nsecm_security_csv_v6_9.interest.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecm_security_csv_v6_9.lines.current then
    return nil, "the line stops before Interest"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecm_security_csv_v6_9.lines.scan(offset, nseindia_nsecm_security_csv_v6_9.interest.delimiter)
  end
  local text = string.sub(nseindia_nsecm_security_csv_v6_9.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.interest, buffer(offset, length), text, nseindia_nsecm_security_csv_v6_9.interest.display(text))
  end
  return index
end

-- AGM
nseindia_nsecm_security_csv_v6_9.agm = {}

-- AGM ends at "|"
nseindia_nsecm_security_csv_v6_9.agm.delimiter = "|"
-- AGM is text in Ascii
nseindia_nsecm_security_csv_v6_9.agm.encoding = ENC_ASCII

-- Display: AGM
nseindia_nsecm_security_csv_v6_9.agm.labels = {
  ["1"] = "AGM: Yes (1)",
  ["0"] = "AGM: No (0)",
}

nseindia_nsecm_security_csv_v6_9.agm.display = function(value)
  return nseindia_nsecm_security_csv_v6_9.agm.labels[value] or "AGM: Unknown("..value..")"
end

-- Dissect: AGM
nseindia_nsecm_security_csv_v6_9.agm.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecm_security_csv_v6_9.lines.current then
    return nil, "the line stops before AGM"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecm_security_csv_v6_9.lines.scan(offset, nseindia_nsecm_security_csv_v6_9.agm.delimiter)
  end
  local text = string.sub(nseindia_nsecm_security_csv_v6_9.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.agm, buffer(offset, length), text, nseindia_nsecm_security_csv_v6_9.agm.display(text))
  end
  return index
end

-- EGM
nseindia_nsecm_security_csv_v6_9.egm = {}

-- EGM ends at "|"
nseindia_nsecm_security_csv_v6_9.egm.delimiter = "|"
-- EGM is text in Ascii
nseindia_nsecm_security_csv_v6_9.egm.encoding = ENC_ASCII

-- Display: EGM
nseindia_nsecm_security_csv_v6_9.egm.labels = {
  ["1"] = "EGM: Yes (1)",
  ["0"] = "EGM: No (0)",
}

nseindia_nsecm_security_csv_v6_9.egm.display = function(value)
  return nseindia_nsecm_security_csv_v6_9.egm.labels[value] or "EGM: Unknown("..value..")"
end

-- Dissect: EGM
nseindia_nsecm_security_csv_v6_9.egm.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecm_security_csv_v6_9.lines.current then
    return nil, "the line stops before EGM"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecm_security_csv_v6_9.lines.scan(offset, nseindia_nsecm_security_csv_v6_9.egm.delimiter)
  end
  local text = string.sub(nseindia_nsecm_security_csv_v6_9.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.egm, buffer(offset, length), text, nseindia_nsecm_security_csv_v6_9.egm.display(text))
  end
  return index
end

-- MM Spread
nseindia_nsecm_security_csv_v6_9.mm_spread = {}

-- MM Spread ends at "|"
nseindia_nsecm_security_csv_v6_9.mm_spread.delimiter = "|"
-- MM Spread is an unsigned integer

-- Display: MM Spread
nseindia_nsecm_security_csv_v6_9.mm_spread.display = function(value)
  return "MM Spread: "..value
end

-- Dissect: MM Spread
nseindia_nsecm_security_csv_v6_9.mm_spread.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecm_security_csv_v6_9.lines.current then
    return nil, "the line stops before MM Spread"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecm_security_csv_v6_9.lines.scan(offset, nseindia_nsecm_security_csv_v6_9.mm_spread.delimiter)
  end
  local text = string.sub(nseindia_nsecm_security_csv_v6_9.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsecm_security_csv_v6_9.lines.unsigned(text)
  if value == nil then
    return nil, "MM Spread \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.mm_spread, buffer(offset, length), value, nseindia_nsecm_security_csv_v6_9.mm_spread.display(tostring(value)))
  end
  return index
end

-- MM Min Qty
nseindia_nsecm_security_csv_v6_9.mm_min_qty = {}

-- MM Min Qty ends at "|"
nseindia_nsecm_security_csv_v6_9.mm_min_qty.delimiter = "|"
-- MM Min Qty is an unsigned integer

-- Display: MM Min Qty
nseindia_nsecm_security_csv_v6_9.mm_min_qty.display = function(value)
  return "MM Min Qty: "..value
end

-- Dissect: MM Min Qty
nseindia_nsecm_security_csv_v6_9.mm_min_qty.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecm_security_csv_v6_9.lines.current then
    return nil, "the line stops before MM Min Qty"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecm_security_csv_v6_9.lines.scan(offset, nseindia_nsecm_security_csv_v6_9.mm_min_qty.delimiter)
  end
  local text = string.sub(nseindia_nsecm_security_csv_v6_9.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsecm_security_csv_v6_9.lines.unsigned(text)
  if value == nil then
    return nil, "MM Min Qty \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.mm_min_qty, buffer(offset, length), value, nseindia_nsecm_security_csv_v6_9.mm_min_qty.display(tostring(value)))
  end
  return index
end

-- SSEC
nseindia_nsecm_security_csv_v6_9.ssec = {}

-- SSEC ends at "|"
nseindia_nsecm_security_csv_v6_9.ssec.delimiter = "|"
-- SSEC is an unsigned integer

-- Display: SSEC
nseindia_nsecm_security_csv_v6_9.ssec.labels = {
  ["1"] = "SSEC: Normal (1)",
  ["2"] = "SSEC: Ipo Session (2)",
  ["3"] = "SSEC: Relist Session (3)",
  ["4"] = "SSEC: Call Auction 2 (4)",
  ["5"] = "SSEC: Sme Normal (5)",
}

nseindia_nsecm_security_csv_v6_9.ssec.display = function(value)
  return nseindia_nsecm_security_csv_v6_9.ssec.labels[value] or "SSEC: Unknown("..value..")"
end

-- Dissect: SSEC
nseindia_nsecm_security_csv_v6_9.ssec.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecm_security_csv_v6_9.lines.current then
    return nil, "the line stops before SSEC"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecm_security_csv_v6_9.lines.scan(offset, nseindia_nsecm_security_csv_v6_9.ssec.delimiter)
  end
  local text = string.sub(nseindia_nsecm_security_csv_v6_9.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsecm_security_csv_v6_9.lines.unsigned(text)
  if value == nil then
    return nil, "SSEC \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.ssec, buffer(offset, length), value, nseindia_nsecm_security_csv_v6_9.ssec.display(text))
  end
  return index
end

-- Remarks
nseindia_nsecm_security_csv_v6_9.remarks = {}

-- Remarks ends at "|"
nseindia_nsecm_security_csv_v6_9.remarks.delimiter = "|"
-- Remarks is text in Ascii
nseindia_nsecm_security_csv_v6_9.remarks.encoding = ENC_ASCII

-- Display: Remarks
nseindia_nsecm_security_csv_v6_9.remarks.display = function(value)
  return "Remarks: "..value
end

-- Dissect: Remarks
nseindia_nsecm_security_csv_v6_9.remarks.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecm_security_csv_v6_9.lines.current then
    return nil, "the line stops before Remarks"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecm_security_csv_v6_9.lines.scan(offset, nseindia_nsecm_security_csv_v6_9.remarks.delimiter)
  end
  local text = string.sub(nseindia_nsecm_security_csv_v6_9.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.remarks, buffer(offset, length), text, nseindia_nsecm_security_csv_v6_9.remarks.display(text))
  end
  return index
end

-- Local DB Update Date Time
nseindia_nsecm_security_csv_v6_9.local_db_update_date_time = {}

-- Local DB Update Date Time ends at "|"
nseindia_nsecm_security_csv_v6_9.local_db_update_date_time.delimiter = "|"
-- Local DB Update Date Time is a timestamp: Unit Seconds, Epoch Dos, on the clock of Asia/Kolkata, 9 digits of a fraction of its unit
nseindia_nsecm_security_csv_v6_9.local_db_update_date_time.digits = 9
nseindia_nsecm_security_csv_v6_9.local_db_update_date_time.signed = true
nseindia_nsecm_security_csv_v6_9.local_db_update_date_time.zone = nseindia_nsecm_security_csv_v6_9.zones["Asia/Kolkata"]

-- Display: Local DB Update Date Time
nseindia_nsecm_security_csv_v6_9.local_db_update_date_time.display = function(value)
  return "Local DB Update Date Time: "..value
end

-- Dissect: Local DB Update Date Time
nseindia_nsecm_security_csv_v6_9.local_db_update_date_time.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecm_security_csv_v6_9.lines.current then
    return nil, "the line stops before Local DB Update Date Time"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecm_security_csv_v6_9.lines.scan(offset, nseindia_nsecm_security_csv_v6_9.local_db_update_date_time.delimiter)
  end
  local text = string.sub(nseindia_nsecm_security_csv_v6_9.lines.current, offset + 1, offset + length)
  local wall, nanoseconds = nseindia_nsecm_security_csv_v6_9.lines.dos(text, nseindia_nsecm_security_csv_v6_9.local_db_update_date_time.digits, nseindia_nsecm_security_csv_v6_9.local_db_update_date_time.signed)
  if wall == nil then
    return nil, "Local DB Update Date Time \"" .. text .. "\" " .. nanoseconds
  end
  if parent ~= nil then
    local range = buffer(offset, length)
    -- its reading on the clock of Asia/Kolkata, and the UTC instant it is
    local value = os.date("!%Y-%m-%d %H:%M:%S", wall)
    if nanoseconds ~= 0 then
      value = value .. string.format(".%09d", nanoseconds)
    end
    value = value .. " Asia/Kolkata"
    local utc = nseindia_nsecm_security_csv_v6_9.lines.instant(nseindia_nsecm_security_csv_v6_9.local_db_update_date_time.zone, wall)
    if utc == nil then
      parent:add(range, "Local DB Update Date Time: " .. value .. ", outside the years its zone's offsets are written for")
    end
    if utc ~= nil then
      parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.local_db_update_date_time, range, NSTime(utc, nanoseconds), nseindia_nsecm_security_csv_v6_9.local_db_update_date_time.display(value))
    end
  end
  return index
end

-- Delete Flag
nseindia_nsecm_security_csv_v6_9.delete_flag = {}

-- Delete Flag ends at "|"
nseindia_nsecm_security_csv_v6_9.delete_flag.delimiter = "|"
-- Delete Flag is text in Ascii
nseindia_nsecm_security_csv_v6_9.delete_flag.encoding = ENC_ASCII

-- Display: Delete Flag
nseindia_nsecm_security_csv_v6_9.delete_flag.labels = {
  ["N"] = "Delete Flag: Active (N)",
  ["Y"] = "Delete Flag: Deleted (Y)",
}

nseindia_nsecm_security_csv_v6_9.delete_flag.display = function(value)
  return nseindia_nsecm_security_csv_v6_9.delete_flag.labels[value] or "Delete Flag: Unknown("..value..")"
end

-- Dissect: Delete Flag
nseindia_nsecm_security_csv_v6_9.delete_flag.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecm_security_csv_v6_9.lines.current then
    return nil, "the line stops before Delete Flag"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecm_security_csv_v6_9.lines.scan(offset, nseindia_nsecm_security_csv_v6_9.delete_flag.delimiter)
  end
  local text = string.sub(nseindia_nsecm_security_csv_v6_9.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.delete_flag, buffer(offset, length), text, nseindia_nsecm_security_csv_v6_9.delete_flag.display(text))
  end
  return index
end

-- Face Value
nseindia_nsecm_security_csv_v6_9.face_value = {}

-- Face Value ends at "|"
nseindia_nsecm_security_csv_v6_9.face_value.delimiter = "|"
-- Face Value is an unsigned integer

-- Display: Face Value
nseindia_nsecm_security_csv_v6_9.face_value.display = function(value)
  return "Face Value: "..value
end

-- Dissect: Face Value
nseindia_nsecm_security_csv_v6_9.face_value.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecm_security_csv_v6_9.lines.current then
    return nil, "the line stops before Face Value"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecm_security_csv_v6_9.lines.scan(offset, nseindia_nsecm_security_csv_v6_9.face_value.delimiter)
  end
  local text = string.sub(nseindia_nsecm_security_csv_v6_9.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsecm_security_csv_v6_9.lines.unsigned(text)
  if value == nil then
    return nil, "Face Value \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.face_value, buffer(offset, length), value, nseindia_nsecm_security_csv_v6_9.face_value.display(tostring(value)))
  end
  return index
end

-- ISIN Number
nseindia_nsecm_security_csv_v6_9.isin_number = {}

-- ISIN Number ends at "|"
nseindia_nsecm_security_csv_v6_9.isin_number.delimiter = "|"
-- ISIN Number is text in Ascii
nseindia_nsecm_security_csv_v6_9.isin_number.encoding = ENC_ASCII

-- Display: ISIN Number
nseindia_nsecm_security_csv_v6_9.isin_number.display = function(value)
  return "ISIN Number: "..value
end

-- Dissect: ISIN Number
nseindia_nsecm_security_csv_v6_9.isin_number.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecm_security_csv_v6_9.lines.current then
    return nil, "the line stops before ISIN Number"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecm_security_csv_v6_9.lines.scan(offset, nseindia_nsecm_security_csv_v6_9.isin_number.delimiter)
  end
  local text = string.sub(nseindia_nsecm_security_csv_v6_9.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.isin_number, buffer(offset, length), text, nseindia_nsecm_security_csv_v6_9.isin_number.display(text))
  end
  return index
end


-----------------------------------------------------------------------
-- Protocol Records
-----------------------------------------------------------------------

-- Security File Header
nseindia_nsecm_security_csv_v6_9.record_security_file_header = {}

-- The delimiter every field of Security File Header ends at, which its line is split at
nseindia_nsecm_security_csv_v6_9.record_security_file_header.delimiter = "|"

-- Dissect Fields: Security File Header
-- Split: every field of Security File Header ends at "|" and none is quoted, so its line is split once and each field handed its range
nseindia_nsecm_security_csv_v6_9.record_security_file_header.fields = function(buffer, offset, packet, parent)
  local starts, lengths = nseindia_nsecm_security_csv_v6_9.lines.split(offset, nseindia_nsecm_security_csv_v6_9.record_security_file_header.delimiter)
  if #starts > 3 then
    return nil, "Security File Header: the line has " .. #starts .. " fields, its layout 3"
  end
  local index = nil
  local failure = nil

  -- Market String: field 1
  index, failure = nseindia_nsecm_security_csv_v6_9.market_string.dissect(buffer, starts[1], packet, parent, lengths[1])
  if failure ~= nil then
    return nil, failure
  end

  -- Version Number: field 2
  index, failure = nseindia_nsecm_security_csv_v6_9.version_number.dissect(buffer, starts[2], packet, parent, lengths[2])
  if failure ~= nil then
    return nil, failure
  end

  -- Date: field 3
  index, failure = nseindia_nsecm_security_csv_v6_9.date.dissect(buffer, starts[3], packet, parent, lengths[3])
  if failure ~= nil then
    return nil, failure
  end

  return #nseindia_nsecm_security_csv_v6_9.lines.current + 1
end

-- Dissect: Security File Header
nseindia_nsecm_security_csv_v6_9.record_security_file_header.dissect = function(buffer, offset, packet, parent)
  local element = parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.record_security_file_header, buffer(), "Security File Header", "Security File Header")
  return nseindia_nsecm_security_csv_v6_9.record_security_file_header.fields(buffer, offset, packet, element)
end

-- Security
nseindia_nsecm_security_csv_v6_9.record_security = {}

-- The delimiter every field of Security ends at, which its line is split at
nseindia_nsecm_security_csv_v6_9.record_security.delimiter = "|"

-- Dissect Fields: Security
-- Split: every field of Security ends at "|" and none is quoted, so its line is split once and each field handed its range
nseindia_nsecm_security_csv_v6_9.record_security.fields = function(buffer, offset, packet, parent)
  local starts, lengths = nseindia_nsecm_security_csv_v6_9.lines.split(offset, nseindia_nsecm_security_csv_v6_9.record_security.delimiter)
  if #starts > 54 then
    return nil, "Security: the line has " .. #starts .. " fields, its layout 54"
  end
  local index = nil
  local failure = nil

  -- Token: field 1
  index, failure = nseindia_nsecm_security_csv_v6_9.token.dissect(buffer, starts[1], packet, parent, lengths[1])
  if failure ~= nil then
    return nil, failure
  end

  -- Symbol: field 2
  index, failure = nseindia_nsecm_security_csv_v6_9.symbol.dissect(buffer, starts[2], packet, parent, lengths[2])
  if failure ~= nil then
    return nil, failure
  end

  -- Series: field 3
  index, failure = nseindia_nsecm_security_csv_v6_9.series.dissect(buffer, starts[3], packet, parent, lengths[3])
  if failure ~= nil then
    return nil, failure
  end

  -- Instrument Type: field 4
  index, failure = nseindia_nsecm_security_csv_v6_9.instrument_type.dissect(buffer, starts[4], packet, parent, lengths[4])
  if failure ~= nil then
    return nil, failure
  end

  -- Issued Capital: field 5
  index, failure = nseindia_nsecm_security_csv_v6_9.issued_capital.dissect(buffer, starts[5], packet, parent, lengths[5])
  if failure ~= nil then
    return nil, failure
  end

  -- Permitted To Trade: field 6
  index, failure = nseindia_nsecm_security_csv_v6_9.permitted_to_trade.dissect(buffer, starts[6], packet, parent, lengths[6])
  if failure ~= nil then
    return nil, failure
  end

  -- Credit Rating: field 7
  index, failure = nseindia_nsecm_security_csv_v6_9.credit_rating.dissect(buffer, starts[7], packet, parent, lengths[7])
  if failure ~= nil then
    return nil, failure
  end

  -- Market 1 Status: field 8
  index, failure = nseindia_nsecm_security_csv_v6_9.market_1_status.dissect(buffer, starts[8], packet, parent, lengths[8])
  if failure ~= nil then
    return nil, failure
  end

  -- Market 1 Eligibility: field 9
  index, failure = nseindia_nsecm_security_csv_v6_9.market_1_eligibility.dissect(buffer, starts[9], packet, parent, lengths[9])
  if failure ~= nil then
    return nil, failure
  end

  -- Market 2 Status: field 10
  index, failure = nseindia_nsecm_security_csv_v6_9.market_2_status.dissect(buffer, starts[10], packet, parent, lengths[10])
  if failure ~= nil then
    return nil, failure
  end

  -- Market 2 Eligibility: field 11
  index, failure = nseindia_nsecm_security_csv_v6_9.market_2_eligibility.dissect(buffer, starts[11], packet, parent, lengths[11])
  if failure ~= nil then
    return nil, failure
  end

  -- Market 3 Status: field 12
  index, failure = nseindia_nsecm_security_csv_v6_9.market_3_status.dissect(buffer, starts[12], packet, parent, lengths[12])
  if failure ~= nil then
    return nil, failure
  end

  -- Market 3 Eligibility: field 13
  index, failure = nseindia_nsecm_security_csv_v6_9.market_3_eligibility.dissect(buffer, starts[13], packet, parent, lengths[13])
  if failure ~= nil then
    return nil, failure
  end

  -- Market 4 Status: field 14
  index, failure = nseindia_nsecm_security_csv_v6_9.market_4_status.dissect(buffer, starts[14], packet, parent, lengths[14])
  if failure ~= nil then
    return nil, failure
  end

  -- Market 4 Eligibility: field 15
  index, failure = nseindia_nsecm_security_csv_v6_9.market_4_eligibility.dissect(buffer, starts[15], packet, parent, lengths[15])
  if failure ~= nil then
    return nil, failure
  end

  -- Market 5 Status: field 16
  index, failure = nseindia_nsecm_security_csv_v6_9.market_5_status.dissect(buffer, starts[16], packet, parent, lengths[16])
  if failure ~= nil then
    return nil, failure
  end

  -- Market 5 Eligibility: field 17
  index, failure = nseindia_nsecm_security_csv_v6_9.market_5_eligibility.dissect(buffer, starts[17], packet, parent, lengths[17])
  if failure ~= nil then
    return nil, failure
  end

  -- Market 6 Status: field 18
  index, failure = nseindia_nsecm_security_csv_v6_9.market_6_status.dissect(buffer, starts[18], packet, parent, lengths[18])
  if failure ~= nil then
    return nil, failure
  end

  -- Market 6 Eligibility: field 19
  index, failure = nseindia_nsecm_security_csv_v6_9.market_6_eligibility.dissect(buffer, starts[19], packet, parent, lengths[19])
  if failure ~= nil then
    return nil, failure
  end

  -- Board Lot Quantity: field 20
  index, failure = nseindia_nsecm_security_csv_v6_9.board_lot_quantity.dissect(buffer, starts[20], packet, parent, lengths[20])
  if failure ~= nil then
    return nil, failure
  end

  -- Tick Size: field 21
  index, failure = nseindia_nsecm_security_csv_v6_9.tick_size.dissect(buffer, starts[21], packet, parent, lengths[21])
  if failure ~= nil then
    return nil, failure
  end

  -- Name: field 22
  index, failure = nseindia_nsecm_security_csv_v6_9.name.dissect(buffer, starts[22], packet, parent, lengths[22])
  if failure ~= nil then
    return nil, failure
  end

  -- Surv Ind: field 23
  index, failure = nseindia_nsecm_security_csv_v6_9.surv_ind.dissect(buffer, starts[23], packet, parent, lengths[23])
  if failure ~= nil then
    return nil, failure
  end

  -- Issue Start Date: field 24
  index, failure = nseindia_nsecm_security_csv_v6_9.issue_start_date.dissect(buffer, starts[24], packet, parent, lengths[24])
  if failure ~= nil then
    return nil, failure
  end

  -- Issue IP Date: field 25
  index, failure = nseindia_nsecm_security_csv_v6_9.issue_ip_date.dissect(buffer, starts[25], packet, parent, lengths[25])
  if failure ~= nil then
    return nil, failure
  end

  -- Maturity Date: field 26
  index, failure = nseindia_nsecm_security_csv_v6_9.maturity_date.dissect(buffer, starts[26], packet, parent, lengths[26])
  if failure ~= nil then
    return nil, failure
  end

  -- Freeze Percent: field 27
  index, failure = nseindia_nsecm_security_csv_v6_9.freeze_percent.dissect(buffer, starts[27], packet, parent, lengths[27])
  if failure ~= nil then
    return nil, failure
  end

  -- Listing Date: field 28
  index, failure = nseindia_nsecm_security_csv_v6_9.listing_date.dissect(buffer, starts[28], packet, parent, lengths[28])
  if failure ~= nil then
    return nil, failure
  end

  -- Expulsion Date: field 29
  index, failure = nseindia_nsecm_security_csv_v6_9.expulsion_date.dissect(buffer, starts[29], packet, parent, lengths[29])
  if failure ~= nil then
    return nil, failure
  end

  -- Readmission Date: field 30
  index, failure = nseindia_nsecm_security_csv_v6_9.readmission_date.dissect(buffer, starts[30], packet, parent, lengths[30])
  if failure ~= nil then
    return nil, failure
  end

  -- Ex Date: field 31
  index, failure = nseindia_nsecm_security_csv_v6_9.ex_date.dissect(buffer, starts[31], packet, parent, lengths[31])
  if failure ~= nil then
    return nil, failure
  end

  -- Record Date: field 32
  index, failure = nseindia_nsecm_security_csv_v6_9.record_date.dissect(buffer, starts[32], packet, parent, lengths[32])
  if failure ~= nil then
    return nil, failure
  end

  -- No Delivery Start Date: field 33
  index, failure = nseindia_nsecm_security_csv_v6_9.no_delivery_start_date.dissect(buffer, starts[33], packet, parent, lengths[33])
  if failure ~= nil then
    return nil, failure
  end

  -- No Delivery End Date: field 34
  index, failure = nseindia_nsecm_security_csv_v6_9.no_delivery_end_date.dissect(buffer, starts[34], packet, parent, lengths[34])
  if failure ~= nil then
    return nil, failure
  end

  -- Participant In Market Index: field 35
  index, failure = nseindia_nsecm_security_csv_v6_9.participant_in_market_index.dissect(buffer, starts[35], packet, parent, lengths[35])
  if failure ~= nil then
    return nil, failure
  end

  -- AON: field 36
  index, failure = nseindia_nsecm_security_csv_v6_9.aon.dissect(buffer, starts[36], packet, parent, lengths[36])
  if failure ~= nil then
    return nil, failure
  end

  -- MF: field 37
  index, failure = nseindia_nsecm_security_csv_v6_9.mf.dissect(buffer, starts[37], packet, parent, lengths[37])
  if failure ~= nil then
    return nil, failure
  end

  -- Settlement Type: field 38
  index, failure = nseindia_nsecm_security_csv_v6_9.settlement_type.dissect(buffer, starts[38], packet, parent, lengths[38])
  if failure ~= nil then
    return nil, failure
  end

  -- Book Closure Start Date: field 39
  index, failure = nseindia_nsecm_security_csv_v6_9.book_closure_start_date.dissect(buffer, starts[39], packet, parent, lengths[39])
  if failure ~= nil then
    return nil, failure
  end

  -- Book Closure End Date: field 40
  index, failure = nseindia_nsecm_security_csv_v6_9.book_closure_end_date.dissect(buffer, starts[40], packet, parent, lengths[40])
  if failure ~= nil then
    return nil, failure
  end

  -- Dividend: field 41
  index, failure = nseindia_nsecm_security_csv_v6_9.dividend.dissect(buffer, starts[41], packet, parent, lengths[41])
  if failure ~= nil then
    return nil, failure
  end

  -- Rights: field 42
  index, failure = nseindia_nsecm_security_csv_v6_9.rights.dissect(buffer, starts[42], packet, parent, lengths[42])
  if failure ~= nil then
    return nil, failure
  end

  -- Bonus: field 43
  index, failure = nseindia_nsecm_security_csv_v6_9.bonus.dissect(buffer, starts[43], packet, parent, lengths[43])
  if failure ~= nil then
    return nil, failure
  end

  -- Interest: field 44
  index, failure = nseindia_nsecm_security_csv_v6_9.interest.dissect(buffer, starts[44], packet, parent, lengths[44])
  if failure ~= nil then
    return nil, failure
  end

  -- AGM: field 45
  index, failure = nseindia_nsecm_security_csv_v6_9.agm.dissect(buffer, starts[45], packet, parent, lengths[45])
  if failure ~= nil then
    return nil, failure
  end

  -- EGM: field 46
  index, failure = nseindia_nsecm_security_csv_v6_9.egm.dissect(buffer, starts[46], packet, parent, lengths[46])
  if failure ~= nil then
    return nil, failure
  end

  -- MM Spread: field 47
  index, failure = nseindia_nsecm_security_csv_v6_9.mm_spread.dissect(buffer, starts[47], packet, parent, lengths[47])
  if failure ~= nil then
    return nil, failure
  end

  -- MM Min Qty: field 48
  index, failure = nseindia_nsecm_security_csv_v6_9.mm_min_qty.dissect(buffer, starts[48], packet, parent, lengths[48])
  if failure ~= nil then
    return nil, failure
  end

  -- SSEC: field 49
  index, failure = nseindia_nsecm_security_csv_v6_9.ssec.dissect(buffer, starts[49], packet, parent, lengths[49])
  if failure ~= nil then
    return nil, failure
  end

  -- Remarks: field 50
  index, failure = nseindia_nsecm_security_csv_v6_9.remarks.dissect(buffer, starts[50], packet, parent, lengths[50])
  if failure ~= nil then
    return nil, failure
  end

  -- Local DB Update Date Time: field 51
  index, failure = nseindia_nsecm_security_csv_v6_9.local_db_update_date_time.dissect(buffer, starts[51], packet, parent, lengths[51])
  if failure ~= nil then
    return nil, failure
  end

  -- Delete Flag: field 52
  index, failure = nseindia_nsecm_security_csv_v6_9.delete_flag.dissect(buffer, starts[52], packet, parent, lengths[52])
  if failure ~= nil then
    return nil, failure
  end

  -- Face Value: field 53
  index, failure = nseindia_nsecm_security_csv_v6_9.face_value.dissect(buffer, starts[53], packet, parent, lengths[53])
  if failure ~= nil then
    return nil, failure
  end

  -- ISIN Number: field 54
  index, failure = nseindia_nsecm_security_csv_v6_9.isin_number.dissect(buffer, starts[54], packet, parent, lengths[54])
  if failure ~= nil then
    return nil, failure
  end

  return #nseindia_nsecm_security_csv_v6_9.lines.current + 1
end

-- Dissect: Security
nseindia_nsecm_security_csv_v6_9.record_security.dissect = function(buffer, offset, packet, parent)
  local element = parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.record_security, buffer(), "Security", "Security")
  return nseindia_nsecm_security_csv_v6_9.record_security.fields(buffer, offset, packet, element)
end


-----------------------------------------------------------------------
-- Protocol Lines
-----------------------------------------------------------------------

-- The text between a line's fields, its Packet rule's Delimiter: "|"
nseindia_nsecm_security_csv_v6_9.delimiter = "|"

-- The character ending a line, its Packet rule's Terminator: 10
nseindia_nsecm_security_csv_v6_9.terminator = "\010"

-- The layouts a file states in its header, in model order: the header lines each states
nseindia_nsecm_security_csv_v6_9.variants = {
  {
    name = "",
    headers = {  },
  },
}

-- The file's first line, Security File Header: values of its own, not its layout. A line of its fields, each
-- constant as itself, is that line
nseindia_nsecm_security_csv_v6_9.opening = { pattern = "^NEATCM%|[^%|]*%|[^%|]*$" }

-- Dissect the file's first line, Security File Header, or a line outside the layout
nseindia_nsecm_security_csv_v6_9.opening.line = function(buffer, packet, parent)
  local index, failure = nseindia_nsecm_security_csv_v6_9.record_security_file_header.fields(buffer, 0, packet, nil)
  if failure ~= nil then
    return nseindia_nsecm_security_csv_v6_9.outside(buffer, packet, parent, failure)
  end
  packet.cols.info = "Security File Header"
  nseindia_nsecm_security_csv_v6_9.record_security_file_header.dissect(buffer, 0, packet, parent)
end

-- The layout the file's lines are read by: the one its file handler found, the first where none did
nseindia_nsecm_security_csv_v6_9.variant = function()
  if nseindia_nsecm_security_csv_v6_9.file == nil or nseindia_nsecm_security_csv_v6_9.file.variant == nil then
    return 1
  end
  return nseindia_nsecm_security_csv_v6_9.file.variant
end

-- A header line: its layout, and its columns
nseindia_nsecm_security_csv_v6_9.header = function(buffer, packet, parent, variant)
  packet.cols.info = "Header Row"
  local name = nseindia_nsecm_security_csv_v6_9.variants[variant].name
  local item = parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.header_row, buffer(), name, "Header Row: " .. name)
  local starts, lengths = nseindia_nsecm_security_csv_v6_9.lines.split(0, nseindia_nsecm_security_csv_v6_9.delimiter)
  for index = 1, #starts do
    local range = buffer(starts[index], lengths[index])
    item:add(range, "Column " .. index .. ": " .. range:string(ENC_ASCII))
  end
end

-- A line the layout does not read, and why: its fields, as they are
nseindia_nsecm_security_csv_v6_9.outside = function(buffer, packet, parent, reason)
  packet.cols.info = "Line Outside Layout"
  local item = parent:add(omi_nseindia_nsecm_security_csv_v6_9.fields.line_outside_layout, buffer(), reason, "Line Outside Layout: " .. reason)
  item:add_proto_expert_info(omi_nseindia_nsecm_security_csv_v6_9.experts.line_outside_layout, reason)
  local starts, lengths = nseindia_nsecm_security_csv_v6_9.lines.split(0, nseindia_nsecm_security_csv_v6_9.delimiter)
  for index = 1, #starts do
    local range = buffer(starts[index], lengths[index])
    item:add(range, "Field " .. index .. ": " .. range:string(ENC_ASCII))
  end
end

-- Is a line one of the layout's header lines?
nseindia_nsecm_security_csv_v6_9.headed = function(line, variant)
  for index, header in ipairs(nseindia_nsecm_security_csv_v6_9.variants[variant].headers) do
    if line == header then
      return true
    end
  end
  return false
end

-- Does a line read as the layout's: a header line, or Security?
nseindia_nsecm_security_csv_v6_9.reads = function(buffer, packet, line)
  nseindia_nsecm_security_csv_v6_9.lines.current = line
  local variant = nseindia_nsecm_security_csv_v6_9.variant()
  if nseindia_nsecm_security_csv_v6_9.headed(line, variant) then
    return true
  end
  if string.find(line, nseindia_nsecm_security_csv_v6_9.opening.pattern) ~= nil then
    return true
  end
  local index, failure = nseindia_nsecm_security_csv_v6_9.record_security.fields(buffer, 0, packet, nil)
  return failure == nil
end

-- Dissect a line: a header line, or Security, or a line outside the layout
nseindia_nsecm_security_csv_v6_9.line = function(buffer, packet, parent)
  local line = buffer:raw()
  nseindia_nsecm_security_csv_v6_9.lines.current = line
  local variant = nseindia_nsecm_security_csv_v6_9.variant()
  if nseindia_nsecm_security_csv_v6_9.headed(line, variant) then
    return nseindia_nsecm_security_csv_v6_9.header(buffer, packet, parent, variant)
  end
  if string.find(line, nseindia_nsecm_security_csv_v6_9.opening.pattern) ~= nil then
    return nseindia_nsecm_security_csv_v6_9.opening.line(buffer, packet, parent)
  end

  -- read first with no tree, so a line the layout does not read is shown whole
  local index, failure = nseindia_nsecm_security_csv_v6_9.record_security.fields(buffer, 0, packet, nil)
  if failure ~= nil then
    return nseindia_nsecm_security_csv_v6_9.outside(buffer, packet, parent, failure)
  end

  packet.cols.info = "Security"
  nseindia_nsecm_security_csv_v6_9.record_security.dissect(buffer, 0, packet, parent)
end
-- Dissect NseIndia NseCm Security Csv 6.9
function omi_nseindia_nsecm_security_csv_v6_9.dissector(buffer, packet, parent)
  packet.cols.protocol = omi_nseindia_nsecm_security_csv_v6_9.name

  local protocol = parent:add(omi_nseindia_nsecm_security_csv_v6_9, buffer(), omi_nseindia_nsecm_security_csv_v6_9.description, "(" .. buffer:len() .. " Bytes)")
  return nseindia_nsecm_security_csv_v6_9.line(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- File Lines
-----------------------------------------------------------------------

-- A file's line, the one at an offset or with none the next, to the terminator: its offset, its text,
-- and its frame's time. The file is read a block at a time, the block kept in the capture's private
-- table; a line read again reads a block of its own
nseindia_nsecm_security_csv_v6_9.read = function(file, capture, offset)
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
    local ends = string.find(block.data, nseindia_nsecm_security_csv_v6_9.terminator, block.at, true)
    if ends ~= nil then
      start = block.offset + block.at - 1
      line = string.sub(block.data, block.at, ends - 1)
      block.at = ends + #nseindia_nsecm_security_csv_v6_9.terminator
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
-- The layout a file is of: its one where its first line is Security File Header, each constant as itself; nil for
-- any other file
nseindia_nsecm_security_csv_v6_9.recognize = function(file)
  local first = file:read("*l")
  if first == nil then
    return nil
  end
  if string.find(first, "^NEATCM%|[^%|]*%|[^%|]*$") ~= nil then
    return 1
  end
  return nil
end


-----------------------------------------------------------------------
-- File Handler
-----------------------------------------------------------------------

-- File handler state
nseindia_nsecm_security_csv_v6_9.file = {}

-- Exported pdu tags each frame starts with: the dissector it is for, then the end of the tags
nseindia_nsecm_security_csv_v6_9.file.prefix = "\000\012\000\036omi.nseindia.nsecm.security.csv.v6.9\000\000\000\000"

-- The layout a file is of, or nil for a file of no layout
nseindia_nsecm_security_csv_v6_9.file.layout = nseindia_nsecm_security_csv_v6_9.recognize

-- A record read into a frame, the one at an offset or with none the next: its offset, nil at the end of the file
nseindia_nsecm_security_csv_v6_9.file.frame = function(file, capture, frame, offset)
  local at, data, seconds, nanoseconds = nseindia_nsecm_security_csv_v6_9.read(file, capture, offset)
  if at == nil then
    return nil
  end
  data = nseindia_nsecm_security_csv_v6_9.file.prefix .. data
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

-- NseIndia NseCm Security Csv 6.9 (Omi) file handler: a magic number reader, its signatures the magic
nseindia_nsecm_security_csv_v6_9.file.handler = FileHandler.new("NseIndia NseCm Security Csv 6.9 (Omi)", "omi_nseindia_nsecm_security_csv_v6_9", "NseIndia NseCm Security Csv 6.9 (Omi) file", "rm")

-- A file of a layout is this protocol's; read from its start, so its first line is the first frame
nseindia_nsecm_security_csv_v6_9.file.handler.read_open = function(file, capture)
  local layout = nseindia_nsecm_security_csv_v6_9.file.layout(file)
  if layout == nil then
    return false
  end
  nseindia_nsecm_security_csv_v6_9.file.variant = layout
  file:seek("set", 0)
  capture.private_table = {}
  capture.encap = wtap_encaps.WIRESHARK_UPPER_PDU
  capture.time_precision = wtap_tsprecs.NSEC
  return true
end

-- The next record, returning its offset in the file
nseindia_nsecm_security_csv_v6_9.file.handler.read = function(file, capture, frame)
  local offset = nseindia_nsecm_security_csv_v6_9.file.frame(file, capture, frame, nil)
  if offset == nil then
    return false
  end
  return offset
end

-- The record at an offset read before
nseindia_nsecm_security_csv_v6_9.file.handler.seek_read = function(file, capture, frame, offset)
  return nseindia_nsecm_security_csv_v6_9.file.frame(file, capture, frame, offset) ~= nil
end

-- Nothing is held open beyond the file Wireshark closes
nseindia_nsecm_security_csv_v6_9.file.handler.read_close = function(file, capture)
  return true
end

nseindia_nsecm_security_csv_v6_9.file.handler.seq_read_close = function(file, capture)
  return true
end

-- Register NseIndia NseCm Security Csv 6.9 (Omi) files
register_filehandler(nseindia_nsecm_security_csv_v6_9.file.handler)
