-----------------------------------------------------------------------
-- Koscom MdcsRealtime EquityDerivatives Exture v2.021 Lua Wireshark Dissector
--
-- Protocol:
--   Organization: Koscom Co., Ltd.
--   Version: 2.021
--   Publication: Monday, January 18, 2027
--   Model: Koscom.MdcsRealtime.EquityDerivatives.Exture.v2.021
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

-- Koscom MdcsRealtime EquityDerivatives Exture 2.021 Protocol
local omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021 = Proto("Omi.Koscom.MdcsRealtime.EquityDerivatives.Exture.v2.021", "Koscom MdcsRealtime EquityDerivatives Exture 2.021")

-- Protocol table
local koscom_mdcsrealtime_equityderivatives_exture_v2_021 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Koscom MdcsRealtime EquityDerivatives Exture 2.021 Fields
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.a_designated_number_for_an_issue = ProtoField.new("A Designated Number For An Issue", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.adesignatednumberforanissue", ftypes.UINT24, nil, nil, nil, "A designated number for each issue on a daily basis - Market(Information Product) : KOSPI(Securities A, Securities C), KOSDAQ(Securities B), KONEX(Securities B), Derivatives(DRV A), Spot Gold(Commodit.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.a_price_change_against_the_previous_day = ProtoField.new("A Price Change Against The Previous Day", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.apricechangeagainstthepreviousday", ftypes.DOUBLE, nil, nil, nil, "A Price change against the previous day.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.abbreviated_issue_code = ProtoField.new("Abbreviated Issue Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.abbreviatedissuecode", ftypes.STRING, nil, nil, nil, "Abbreviated Issue Code.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.abbreviated_issue_name = ProtoField.new("Abbreviated Issue Name", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.abbreviatedissuename", ftypes.STRING, nil, nil, nil, "Abbreviated issue Name.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.abbreviated_issue_name_in_en = ProtoField.new("Abbreviated Issue Name In En", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.abbreviatedissuenameinen", ftypes.STRING, nil, nil, nil, "Abbreviated issue Name in EN.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.abnormal_rise = ProtoField.new("Abnormal Rise", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.abnormalrise", ftypes.STRING, nil, nil, nil, "Abnormal Rise.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.accumulated_cash = ProtoField.new("Accumulated Cash", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.accumulatedcash", ftypes.DOUBLE, nil, nil, nil, "Accumulated cash position (26 ASCII digits with 6 implied decimal places).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.accumulated_trading_quantity = ProtoField.new("Accumulated Trading Quantity", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.accumulatedtradingquantity", ftypes.UINT64, nil, nil, nil, "Accumulated trading quantity of treasury stock.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.accumulated_trading_value = ProtoField.new("Accumulated Trading Value", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.accumulatedtradingvalue", ftypes.DOUBLE, nil, nil, nil, "Accumulated trading value of treasury stock.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.accumulated_trading_volume = ProtoField.new("Accumulated Trading Volume", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.accumulatedtradingvolume", ftypes.UINT64, nil, nil, nil, "Accumulated Trading Volume.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.after_market_possibility = ProtoField.new("After Market Possibility", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.aftermarketpossibility", ftypes.STRING, nil, nil, nil, "Y/N to after-market possibility.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.amortization_type_code = ProtoField.new("Amortization Type Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.amortizationtypecode", ftypes.STRING, nil, nil, nil, "Amortization Type Code 1: Level Payment of Principal 2: Level Payment of Principal and Interest 3: Un-level Payment.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.an_abbreviated_name_of_a_market_participant_in_kr = ProtoField.new("An Abbreviated Name Of A Market Participant In Kr", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.anabbreviatednameofamarketparticipantinkr", ftypes.STRING, nil, nil, nil, "Managing an abbreviated name of a market participant in KR.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.an_issue_of_which_base_price_is_settled_with_a_todays_single_price = ProtoField.new("An Issue Of Which Base Price Is Settled With A Todays Single Price", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.anissueofwhichbasepriceissettledwithatodayssingleprice", ftypes.STRING, nil, nil, nil, "Y/N to an Issue of which base price is settled with a today's single price.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.an_obligatory_time_interval_to_place_an_order = ProtoField.new("An Obligatory Time Interval To Place An Order", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.anobligatorytimeintervaltoplaceanorder", ftypes.UINT24, nil, nil, nil, "A time interval that a market maker should obey between placing an bid/ask order. Unit: Sec.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.announcement_of_estimated_trading_price = ProtoField.new("Announcement Of Estimated Trading Price", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.announcementofestimatedtradingprice", ftypes.STRING, nil, nil, nil, "Announcement of Estimated Trading Price.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.appraisal_ratio_of_substitute_price = ProtoField.new("Appraisal Ratio Of Substitute Price", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.appraisalratioofsubstituteprice", ftypes.DOUBLE, nil, nil, nil, "Appraisal ratio of substitute price.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.appraised_price = ProtoField.new("Appraised Price", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.appraisedprice", ftypes.DOUBLE, nil, nil, nil, "An appraised price is a base price of an Issue of which base price is settled with today's single price, and it determines an upper/lower limit price for its opening price.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.average_convexity = ProtoField.new("Average Convexity", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.averageconvexity", ftypes.DOUBLE, nil, nil, nil, "Average convexity across the index constituents (16 ASCII digits with 6 implied decimal places).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.average_coupon_price = ProtoField.new("Average Coupon Price", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.averagecouponprice", ftypes.DOUBLE, nil, nil, nil, "Average coupon price (16 ASCII digits with 6 implied decimal places).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.average_current_yield = ProtoField.new("Average Current Yield", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.averagecurrentyield", ftypes.DOUBLE, nil, nil, nil, "Average current yield (16 ASCII digits with 6 implied decimal places).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.average_duration = ProtoField.new("Average Duration", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.averageduration", ftypes.DOUBLE, nil, nil, nil, "Average duration across the index constituents (16 ASCII digits with 6 implied decimal places).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.average_forward_ytm = ProtoField.new("Average Forward Ytm", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.averageforwardytm", ftypes.DOUBLE, nil, nil, nil, "Average forward yield to maturity (7 ASCII digits with 3 implied decimal places). Unit: percent.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.average_remaining_maturity_price = ProtoField.new("Average Remaining Maturity Price", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.averageremainingmaturityprice", ftypes.DOUBLE, nil, nil, nil, "Average remaining maturity (16 ASCII digits with 6 implied decimal places). Unit: year.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.average_spread = ProtoField.new("Average Spread", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.averagespread", ftypes.DOUBLE, nil, nil, nil, "Magnitude of the average spread (16 ASCII digits with 6 implied decimal places).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.average_spread_sign = ProtoField.new("Average Spread Sign", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.averagespreadsign", ftypes.STRING, nil, nil, nil, "Sign of the average spread. '+' ascended, ' ' unchanged, '-' declined.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.average_yld = ProtoField.new("Average Yld", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.averageyld", ftypes.DOUBLE, nil, nil, nil, "Average yield across the index constituents (16 ASCII digits with 6 implied decimal places). Unit: percent.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.average_ytm = ProtoField.new("Average Ytm", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.averageytm", ftypes.DOUBLE, nil, nil, nil, "Average yield to maturity (7 ASCII digits with 3 implied decimal places). Unit: percent.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.baby_bonds_type_code = ProtoField.new("Baby Bonds Type Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.babybondstypecode", ftypes.STRING, nil, nil, nil, "Baby Bonds Type Code.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.back_door_listing = ProtoField.new("Back Door Listing", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.backdoorlisting", ftypes.STRING, nil, nil, nil, "Y/N to Back-door Listing.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.base_date = ProtoField.new("Base Date", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.basedate", ftypes.STRING, nil, nil, nil, "Base date for the index calculation in YYYYMMDD format.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.base_price = ProtoField.new("Base Price", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.baseprice", ftypes.DOUBLE, nil, nil, nil, "A base price of a day. A base price to calculate a upper/lower price.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.base_price_change = ProtoField.new("Base Price Change", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.basepricechange", ftypes.STRING, nil, nil, nil, "Y/N to change of base price due to par-value change or increase of capital.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.base_time = ProtoField.new("Base Time", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.basetime", ftypes.STRING, nil, nil, nil, "Base time for the index calculation in HHMMSS format.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.basis_price = ProtoField.new("Basis Price", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.basisprice", ftypes.DOUBLE, nil, nil, nil, "Basis price of the constituent (10 ASCII digits with 2 implied decimal places).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.basket_trading_in_the_pre_opening_market = ProtoField.new("Basket Trading In The Pre Opening Market", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.baskettradinginthepreopeningmarket", ftypes.STRING, nil, nil, nil, "Basket Trading in the Pre-opening Market.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.best_favorable_order_permission_type_code = ProtoField.new("Best Favorable Order Permission Type Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.bestfavorableorderpermissiontypecode", ftypes.UINT24, nil, nil, nil, "Bitwise opration 1: FAS (Fill And Stay) 2: FOK (Fill Or Kill) 4: FAK (Fill And Kill) 8: GTS (Good for the Session) 16: GTC (Good Till Cancel) 32: GTD (Good Till Date).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.bid_ask_spread_unit_code = ProtoField.new("Bid Ask Spread Unit Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.bidaskspreadunitcode", ftypes.STRING, nil, nil, nil, "R: Price Ratio Y: Yield Ratio T: Tick.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.block_trading_in_the_pre_opening_market = ProtoField.new("Block Trading In The Pre Opening Market", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.blocktradinginthepreopeningmarket", ftypes.STRING, nil, nil, nil, "Block Trading in the Pre-opening Market.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.board_id = ProtoField.new("Board Id", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.boardid", ftypes.STRING, nil, nil, nil, "The Board ID refers to each Board in which an issue is traded under different trading schedules and rules. Individual issue can be traded on more than two Boards under each Board's schedule and with d.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.bond_category_code = ProtoField.new("Bond Category Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.bondcategorycode", ftypes.STRING, nil, nil, nil, "Category code.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.bond_guaranteed_type_code = ProtoField.new("Bond Guaranteed Type Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.bondguaranteedtypecode", ftypes.STRING, nil, nil, nil, "Bond_Guaranteed Type Code 1:Guaranteed 2:Partial Guaranteed 3:Collateral-backed 4:Non-Guaranteed 5:Government Guaranteed 6:Covered Bond.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.bond_index_id = ProtoField.new("Bond Index Id", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.bondindexid", ftypes.STRING, nil, nil, nil, "Bond index identifier. Examples: BGG01T (KTB Index), BGG03T (KTB 10Y Index).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.bond_issuance_rate = ProtoField.new("Bond Issuance Rate", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.bondissuancerate", ftypes.DOUBLE, nil, nil, nil, "Issuance rate of Bond.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.bond_listing_type_code = ProtoField.new("Bond Listing Type Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.bondlistingtypecode", ftypes.STRING, nil, nil, nil, "Listing type code D:Delisted E: Others I: Pre-Issue N: Not Listed Y:Listed.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.bps = ProtoField.new("Bps", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.bps", ftypes.DOUBLE, nil, nil, nil, "Book-value Per Share.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.bps_calculation = ProtoField.new("Bps Calculation", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.bpscalculation", ftypes.STRING, nil, nil, nil, "BPS Calculation.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.business_date = ProtoField.new("Business Date", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.businessdate", ftypes.STRING, nil, nil, nil, "Business Date.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.buying_volume_block_trading_in_off_hours_session = ProtoField.new("Buying Volume Block Trading In Off Hours Session", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.buyingvolumeblocktradinginoffhourssession", ftypes.UINT64, nil, nil, nil, "An amount of treasury stock that a company plans to buy during off-hours session.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.buying_volume_open_single_price_session = ProtoField.new("Buying Volume Open Single Price Session", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.buyingvolumeopensinglepricesession", ftypes.UINT64, nil, nil, nil, "An amount of treasury stock that a company plans to buy during the opening single price session.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.buying_volume_regular_session = ProtoField.new("Buying Volume Regular Session", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.buyingvolumeregularsession", ftypes.UINT64, nil, nil, nil, "An amount of treasury stock that a company plans to buy during the regular session.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.calculating_date = ProtoField.new("Calculating Date", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.calculatingdate", ftypes.STRING, nil, nil, nil, "Calculation date in YYYYMMDD format.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.calculating_time = ProtoField.new("Calculating Time", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.calculatingtime", ftypes.STRING, nil, nil, nil, "Calculation time in HHMMSS plus two trailing spaces.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.calculation_of_redemption_price_end_date = ProtoField.new("Calculation Of Redemption Price End Date", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.calculationofredemptionpriceenddate", ftypes.STRING, nil, nil, nil, "Calculation of Redemption Price_End Date.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.calculation_of_redemption_price_start_date = ProtoField.new("Calculation Of Redemption Price Start Date", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.calculationofredemptionpricestartdate", ftypes.STRING, nil, nil, nil, "Calculation of Redemption Price_Start Date.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.calculation_time = ProtoField.new("Calculation Time", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.calculationtime", ftypes.STRING, nil, nil, nil, "Index calculation time as HHMMSS, or a session code.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.call_re_investment_index_weight = ProtoField.new("Call Re Investment Index Weight", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.callreinvestmentindexweight", ftypes.DOUBLE, nil, nil, nil, "Weighted call re-investment index value (16 ASCII digits with 6 implied decimal places).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.call_reinvestment_index_krx = ProtoField.new("Call Re-Investment Index Krx", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.callreinvestmentindexkrx", ftypes.DOUBLE, nil, nil, nil, "Call re-investment index value (16 ASCII digits with 6 implied decimal places).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.call_reinvestment_index_ktb = ProtoField.new("Call Re-Investment Index Ktb", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.callreinvestmentindexktb", ftypes.DOUBLE, nil, nil, nil, "Call re-investment index (11 ASCII digits with 4 implied decimal places).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.capital = ProtoField.new("Capital", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.capital", ftypes.DOUBLE, nil, nil, nil, "Capital.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.capital_increase_type_code = ProtoField.new("Capital Increase Type Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.capitalincreasetypecode", ftypes.STRING, nil, nil, nil, "00:N/A 01: Paid In Capital Increase 02: Free Capital Increase 03: Paid In Capital & Free Capital Increase 99: Others.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.cash_inflow = ProtoField.new("Cash Inflow", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.cashinflow", ftypes.DOUBLE, nil, nil, nil, "Cash inflow during the calculation period (26 ASCII digits with 6 implied decimal places).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.clean_price = ProtoField.new("Clean Price", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.cleanprice", ftypes.DOUBLE, nil, nil, nil, "Clean price of the constituent (10 ASCII digits with 2 implied decimal places).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.clean_price_index_krx = ProtoField.new("Clean Price Index Krx", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.cleanpriceindexkrx", ftypes.DOUBLE, nil, nil, nil, "Clean price index value (16 ASCII digits with 6 implied decimal places).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.clean_price_index_ktb = ProtoField.new("Clean Price Index Ktb", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.cleanpriceindexktb", ftypes.DOUBLE, nil, nil, nil, "Clean price index (11 ASCII digits with 4 implied decimal places).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.clean_price_index_weight = ProtoField.new("Clean Price Index Weight", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.cleanpriceindexweight", ftypes.DOUBLE, nil, nil, nil, "Weighted clean price index value (16 ASCII digits with 6 implied decimal places).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.closing_date = ProtoField.new("Closing Date", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.closingdate", ftypes.STRING, nil, nil, nil, "Closing date of a listed company (Dec 31, June 30, Mar 31).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.closing_price_trading_in_the_pre_opening_market = ProtoField.new("Closing Price Trading In The Pre Opening Market", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.closingpricetradinginthepreopeningmarket", ftypes.STRING, nil, nil, nil, "Y/N to a Closing Price Trading in the Pre-opening Market.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.closing_price_trading_possibility_in_the_after_hours = ProtoField.new("Closing Price Trading Possibility In The After Hours", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.closingpricetradingpossibilityintheafterhours", ftypes.STRING, nil, nil, nil, "Closing PriceTrading Possibility in the After Hours.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.closing_price_type_code = ProtoField.new("Closing Price Type Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.closingpricetypecode", ftypes.STRING, nil, nil, nil, "1: Closing price 2: Quotation 3: No Trades 4: Quotation of an Issue of which base price is settled with a today's single price.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.conditioned_order_permission_type_code = ProtoField.new("Conditioned Order Permission Type Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.conditionedorderpermissiontypecode", ftypes.UINT24, nil, nil, nil, "Bitwise opration 1: FAS (Fill And Stay) 2: FOK (Fill Or Kill) 4: FAK (Fill And Kill) 8: GTS (Good for the Session) 16: GTC (Good Till Cancel) 32: GTD (Good Till Date).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.convexity = ProtoField.new("Convexity", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.convexity", ftypes.DOUBLE, nil, nil, nil, "Bond index average convexity (7 ASCII digits with 3 implied decimal places).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.corporate_bonds_related_to_securities_exercise_price = ProtoField.new("Corporate Bonds Related To Securities Exercise Price", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.corporatebondsrelatedtosecuritiesexerciseprice", ftypes.DOUBLE, nil, nil, nil, "Equity-linked Bond Exercise Price.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.country_code = ProtoField.new("Country Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.countrycode", ftypes.STRING, nil, nil, nil, "Country Code.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.coupon_payment_date_type_code = ProtoField.new("Coupon Payment Date Type Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.couponpaymentdatetypecode", ftypes.STRING, nil, nil, nil, "Coupon Payment Date Type Code 1: Based on the date 2: Based on the last date.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.coupon_payment_timing_code = ProtoField.new("Coupon Payment Timing Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.couponpaymenttimingcode", ftypes.STRING, nil, nil, nil, "1: Paid in advance 2: Paid afterwards.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.coupon_payment_type_code = ProtoField.new("Coupon Payment Type Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.couponpaymenttypecode", ftypes.STRING, nil, nil, nil, "11: Fixed Rate_Discount Bond 12: Fixed Rate_Compounding Interest Bond 13: Fixed Rate_Coupon Bond 14: Fixed Rate_Simple Interest Bond 15: Fixed Rate_Compound(5yrs)+Simple(2yrs) 19: Fixed Rate_Others 21.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.coupon_rate = ProtoField.new("Coupon Rate", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.couponrate", ftypes.DOUBLE, nil, nil, nil, "A coupon rate=an amount of yearly interest/A bond's face value.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.credit_order_possibillity = ProtoField.new("Credit Order Possibillity", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.creditorderpossibillity", ftypes.STRING, nil, nil, nil, "Y/N to Credit Order Possibillity.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.currency_code = ProtoField.new("Currency Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.currencycode", ftypes.STRING, nil, nil, nil, "ISO 4217 currency code of the index value.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.currency_iso_code = ProtoField.new("Currency Iso Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.currencyisocode", ftypes.STRING, nil, nil, nil, "Currency Codes (ISO 4217) AUD: Austrailian Dollar EUR: Euro GBP: Pound Sterling HKD: Hong Kong Dollar JPY: Japanese Yen KRW: Korean Won SGD: Singapore Dollar USD: US Dollar CHF: Swiss Franc CAD: Canad.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.current_time = ProtoField.new("Current Time", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.currenttime", ftypes.STRING, nil, nil, nil, "Current time in HHMM format, transmitted at one-minute intervals.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.date_to_end_exercising = ProtoField.new("Date To End Exercising", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.datetoendexercising", ftypes.STRING, nil, nil, nil, "Date to End Exercising.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.date_to_start_exercising = ProtoField.new("Date To Start Exercising", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.datetostartexercising", ftypes.STRING, nil, nil, nil, "Date to Start Exercising.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.decimal_point_of_coupon_type_code = ProtoField.new("Decimal Point Of Coupon Type Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.decimalpointofcoupontypecode", ftypes.STRING, nil, nil, nil, "0: No 1: Floor 2: Ceiling 3: Rounding up.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.delisting_date = ProtoField.new("Delisting Date", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.delistingdate", ftypes.STRING, nil, nil, nil, "Delisting date for Issues (Spot: the next of a last trading date, Derv: the last payment date).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.discrete_time_trading = ProtoField.new("Discrete Time Trading", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.discretetimetrading", ftypes.STRING, nil, nil, nil, "Y/N to discrete-time trading. (Eligibility for periodic discrete-time trading execution).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.distribution_type_code = ProtoField.new("Distribution Type Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.distributiontypecode", ftypes.STRING, nil, nil, nil, "Distribution Type Code 01: Unpaid 02: Paid(indicative value is applied ) 03: Paid(indicative value is not applied) 04: Paid(reinvestment) 05: Paid(others).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.dividend_yield = ProtoField.new("Dividend Yield", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.dividendyield", ftypes.DOUBLE, nil, nil, nil, "The dividend yield is a ratio that how much dividends an investor would receive relative to the amounts of investment.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.dps = ProtoField.new("Dps", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.dps", ftypes.DOUBLE, nil, nil, nil, "Dividend per Share.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.dps_calculation = ProtoField.new("Dps Calculation", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.dpscalculation", ftypes.STRING, nil, nil, nil, "Y/N to DPS Calculation.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.duration = ProtoField.new("Duration", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.duration", ftypes.DOUBLE, nil, nil, nil, "Bond index average duration (7 ASCII digits with 3 implied decimal places).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.end_keyword = ProtoField.new("End Keyword", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.endkeyword", ftypes.UINT8, nil, nil, nil, "End of text sentinel (0xFF).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.eps = ProtoField.new("Eps", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.eps", ftypes.DOUBLE, nil, nil, nil, "EPS.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.eps_calculation = ProtoField.new("Eps Calculation", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.epscalculation", ftypes.STRING, nil, nil, nil, "Y/N to EPS Calculation.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.etf_replication_methods_type_code = ProtoField.new("Etf Replication Methods Type Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.etfreplicationmethodstypecode", ftypes.STRING, nil, nil, nil, "ETF's underlying assets replication methods type code.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.etf_tracking_difference = ProtoField.new("Etf Tracking Difference", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.etftrackingdifference", ftypes.DOUBLE, nil, nil, nil, "ETF Tracking Difference.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.etp_product_type_code = ProtoField.new("Etp Product Type Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.etpproducttypecode", ftypes.STRING, nil, nil, nil, "ETP Product Type Code.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.event_end_date = ProtoField.new("Event End Date", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.eventenddate", ftypes.STRING, nil, nil, nil, "End date of Issue Event.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.event_reason_code = ProtoField.new("Event Reason Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.eventreasoncode", ftypes.STRING, nil, nil, nil, "When Event Type Code is 01(Trading Halt), 02(Oversight Issues), 05(Backdoor Listing), please refer to the below for more details. \"0000\" is N/A. 01: (Designation Alert) Application for restoration pro.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.event_start_date = ProtoField.new("Event Start Date", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.eventstartdate", ftypes.STRING, nil, nil, nil, "Start date of Issue Event.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.event_type_code = ProtoField.new("Event Type Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.eventtypecode", ftypes.STRING, nil, nil, nil, "Event Type Code 01: Trading Halt 02: Oversight Issues 03: Unfaithful Disclosure 04: Liquidation Trade 05: Backdoor Listing 06: Abeyance of Collateralized Security 07: Superior Corporate Governance 08:.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.exercise_price_of_elw_or_bw = ProtoField.new("Exercise Price Of Elw Or Bw", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.exercisepriceofelworbw", ftypes.DOUBLE, nil, nil, nil, "Exercise Price of ELW or BW.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.exercise_ratio = ProtoField.new("Exercise Ratio", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.exerciseratio", ftypes.DOUBLE, nil, nil, nil, "Exercise Ratio.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.exercising_period = ProtoField.new("Exercising Period", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.exercisingperiod", ftypes.STRING, nil, nil, nil, "Exercising Period.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.expiration_date = ProtoField.new("Expiration Date", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.expirationdate", ftypes.STRING, nil, nil, nil, "Expiration Date.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.expiration_date_for_right = ProtoField.new("Expiration Date For Right", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.expirationdateforright", ftypes.STRING, nil, nil, nil, "Expiration Date for Right.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.filler_1 = ProtoField.new("Filler 1", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.filler1", ftypes.BYTES, nil, nil, nil, "Reserved filler. ASCII spaces.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.filler_3 = ProtoField.new("Filler 3", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.filler3", ftypes.BYTES, nil, nil, nil, "Reserved filler. ASCII spaces.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.filler_4 = ProtoField.new("Filler 4", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.filler4", ftypes.BYTES, nil, nil, nil, "Reserved filler. Always 4 ASCII space characters.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.filler_8 = ProtoField.new("Filler 8", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.filler8", ftypes.BYTES, nil, nil, nil, "Filler 8.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.first_best_order_permission_type_code = ProtoField.new("First Best Order Permission Type Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.firstbestorderpermissiontypecode", ftypes.UINT24, nil, nil, nil, "Bitwise opration 1: FAS (Fill And Stay) 2: FOK (Fill Or Kill) 4: FAK (Fill And Kill) 8: GTS (Good for the Session) 16: GTC (Good Till Cancel) 32: GTD (Good Till Date).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.futures_basis_price = ProtoField.new("Futures Basis Price", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.futuresbasisprice", ftypes.DOUBLE, nil, nil, nil, "Futures basis price (10 ASCII digits with 2 implied decimal places).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.group_code = ProtoField.new("Group Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.groupcode", ftypes.STRING, nil, nil, nil, "Bond Prime Index Group Code. JA000 group identifier; check the TR-CODE for the specific group.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.group_number = ProtoField.new("Group Number", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.groupnumber", ftypes.STRING, nil, nil, nil, "Group Number.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.highest_order_price = ProtoField.new("Highest Order Price", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.highestorderprice", ftypes.DOUBLE, nil, nil, nil, "An upper limit price of an issue of which base price is settled with today's single price.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.index = ProtoField.new("Index", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.index", ftypes.DOUBLE, nil, nil, nil, "Current index value (9 ASCII digits with 2 implied decimal places).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.index_accumulated_trading_value = ProtoField.new("Index Accumulated Trading Value", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.indexaccumulatedtradingvalue", ftypes.UINT64, nil, nil, nil, "Accumulated trading value of the index constituents (12 ASCII digits). Unit: Million KRW.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.index_asset_classification_id_1 = ProtoField.new("Index Asset Classification Id 1", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.indexassetclassificationid1", ftypes.STRING, nil, nil, nil, "*Level 1_classification(2 digits) + Level 2_classification(2 digits) + Level 3 classification(2 digits). - '00' is marked in case the value(s) of each classification is(are) omitted. However, the valu.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.index_asset_classification_id_2 = ProtoField.new("Index Asset Classification Id 2", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.indexassetclassificationid2", ftypes.STRING, nil, nil, nil, "*Level 1_classification(2 digits) + Level 2_classification(2 digits) + Level 3 classification(2 digits). - '00' is marked in case the value(s) of each classification is(are) omitted. However, the valu.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.index_calculation_institution_type_code = ProtoField.new("Index Calculation Institution Type Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.indexcalculationinstitutiontypecode", ftypes.STRING, nil, nil, nil, "Index Calculation Institution_Type Code.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.index_change_against_the_previous_day = ProtoField.new("Index Change Against The Previous Day", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.indexchangeagainstthepreviousday", ftypes.DOUBLE, nil, nil, nil, "Magnitude of the index change against the previous day (9 ASCII digits with 2 implied decimal places).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.index_change_sign_against_the_previous_day = ProtoField.new("Index Change Sign Against The Previous Day", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.indexchangesignagainstthepreviousday", ftypes.STRING, nil, nil, nil, "Sign of the index change against the previous day. '+' ascended, ' ' unchanged, '-' declined.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.index_classification_level_1 = ProtoField.new("Index Classification Level 1", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.indexclassificationlevel1", ftypes.STRING, nil, nil, nil, "Index Classification_Level 1(Six digits).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.index_classification_level_2 = ProtoField.new("Index Classification Level 2", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.indexclassificationlevel2", ftypes.STRING, nil, nil, nil, "Index Classification_Level 2(Six digits).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.index_classification_level_3 = ProtoField.new("Index Classification Level 3", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.indexclassificationlevel3", ftypes.STRING, nil, nil, nil, "Index Classification_Level 3(Six digits).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.index_constituent = ProtoField.new("Index Constituent", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.indexconstituent", ftypes.STRING, nil, nil, nil, "Flag identifying whether the security is included in the index. '0' securities are included in the ETF but not in the Index; '1' securities are included in the Index.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.index_id = ProtoField.new("Index Id", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.indexid", ftypes.STRING, nil, nil, nil, "Index ID comprising of 6 digits.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.index_market_capitalization = ProtoField.new("Index Market Capitalization", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.indexmarketcapitalization", ftypes.UINT64, nil, nil, nil, "Total market capitalization of the index constituents (20 ASCII digits). Unit: KRW.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.index_market_classification_id = ProtoField.new("Index Market Classification Id", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.indexmarketclassificationid", ftypes.STRING, nil, nil, nil, "*Level 1_classification(2 digits) + Level 2_classification(2 digits) + Level 3 classification(2 digits). - '00' is marked in case the value(s) of each classification is(are) omitted. However, the valu.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.index_number_of_securities = ProtoField.new("Index Number Of Securities", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.indexnumberofsecurities", ftypes.UINT32, nil, nil, nil, "Number of constituent securities included in the index (8 ASCII digits).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.index_sequence_number = ProtoField.new("Index Sequence Number", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.indexsequencenumber", ftypes.STRING, nil, nil, nil, "Index Sequence Number.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.industry_id = ProtoField.new("Industry Id", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.industryid", ftypes.STRING, nil, nil, nil, "Industry ID.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.installment_repayment_date = ProtoField.new("Installment Repayment Date", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.installmentrepaymentdate", ftypes.STRING, nil, nil, nil, "Redemption at maturity date with level/un-leveled payment.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.interest_payment = ProtoField.new("Interest Payment", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.interestpayment", ftypes.STRING, nil, nil, nil, "1: Issuing date 2: Redemption date.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.investment_caution_bond_type_code = ProtoField.new("Investment Caution Bond Type Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.investmentcautionbondtypecode", ftypes.STRING, nil, nil, nil, "Investment caution Bond Type Code 0: N/A 1: Designation Alert 2: Designation.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.investment_caution_issue = ProtoField.new("Investment Caution Issue", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.investmentcautionissue", ftypes.STRING, nil, nil, nil, "Y/N to whether an issue to be an administrative issue or delisted (only for KOSDAQ).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.investment_institution_type_code = ProtoField.new("Investment Institution Type Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.investmentinstitutiontypecode", ftypes.STRING, nil, nil, nil, "\"0\":N/A, \"1\": stock overhead investment org. \"2\": derivative overhead investment org. \"3\": real-estate overhead investment org. \"4\": spot goods overhead investment org. \"5\": short-term financial overh.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.investment_precaution_issue = ProtoField.new("Investment Precaution Issue", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.investmentprecautionissue", ftypes.STRING, nil, nil, nil, "Investment Precaution Issue.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.ipo_underwriter_member_number = ProtoField.new("Ipo Underwriter Member Number", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.ipounderwritermembernumber", ftypes.STRING, nil, nil, nil, "IPO Underwriter_Member Number.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.isin = ProtoField.new("Isin", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.isin", ftypes.STRING, nil, nil, nil, "ISIN.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.isin_code = ProtoField.new("Isin Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.isincode", ftypes.STRING, nil, nil, nil, "ISIN Code.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.issue_date = ProtoField.new("Issue Date", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.issuedate", ftypes.STRING, nil, nil, nil, "Issue Date.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.issue_for_administration = ProtoField.new("Issue For Administration", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.issueforadministration", ftypes.STRING, nil, nil, nil, "Issue for Administration.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.issued_amount = ProtoField.new("Issued Amount", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.issuedamount", ftypes.UINT64, nil, nil, nil, "Total issued amount across constituents (20 ASCII digits). Unit: KRW.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.issued_amount_weight = ProtoField.new("Issued Amount Weight", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.issuedamountweight", ftypes.DOUBLE, nil, nil, nil, "Weighted issued amount (16 ASCII digits with 6 implied decimal places).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.issuing_amount = ProtoField.new("Issuing Amount", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.issuingamount", ftypes.DOUBLE, nil, nil, nil, "Issuing Amount.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.issuing_price = ProtoField.new("Issuing Price", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.issuingprice", ftypes.DOUBLE, nil, nil, nil, "Issuing price.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.korea_corporate_governance_stock_price_index_kogi = ProtoField.new("Korea Corporate Governance Stock Price Index Kogi", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.koreacorporategovernancestockpriceindexkogi", ftypes.STRING, nil, nil, nil, "Y/N to whether an issuer has a good governance (only for KOSDAQ).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.korea_value_up_index = ProtoField.new("Korea Value Up Index", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.koreavalueupindex", ftypes.STRING, nil, nil, nil, "Y/N (whether an issue is a constituent of Korea Value-up Index).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.kosdaq = ProtoField.new("Kosdaq", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.kosdaq", ftypes.STRING, nil, nil, nil, "Y/N (whether an issue is a constituent of KOSDAQ).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.kosdaq_150 = ProtoField.new("Kosdaq 150", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.kosdaq150", ftypes.STRING, nil, nil, nil, "Y/N (whether an issue is a constituent of KOSDAQ 150).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.kospi = ProtoField.new("Kospi", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.kospi", ftypes.STRING, nil, nil, nil, "Y/N (whether an issue is a constituent of KOSPI).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.kospi_100 = ProtoField.new("Kospi 100", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.kospi100", ftypes.STRING, nil, nil, nil, "Y/N (whether an issue is a constituent of KOSPI 100).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.kospi_200_high_dividend_yield_index = ProtoField.new("Kospi 200 High Dividend Yield Index", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.kospi200highdividendyieldindex", ftypes.STRING, nil, nil, nil, "Y/N (whether an issue is a constituent of KOSPI200 High Dividend Yield Index).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.kospi_200_sector_code_1 = ProtoField.new("Kospi 200 Sector Code 1", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.kospi200sectorcode1", ftypes.STRING, nil, nil, nil, "KOSPI200 Sector Index Industry Code (ST,MF,RT,SC,IF) 0: N/A 1: Constructions 2: Heavy Industries 3: Steels & Materials 4: Energy & Chemicals 5: IT 6: Finances 7: Consumer Staples 8: Consumer Discretio.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.kospi_200_sector_code_2 = ProtoField.new("Kospi 200 Sector Code 2", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.kospi200sectorcode2", ftypes.STRING, nil, nil, nil, "KOSPI200 Sector Index Industry Code (ST,MF,RT,SC,IF) 0: N/A 1: Constructions 2: Heavy Industries 3: Steels & Materials 4: Energy & Chemicals 5: IT 6: Finances 7: Consumer Staples 8: Consumer Discretio.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.kospi_50 = ProtoField.new("Kospi 50", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.kospi50", ftypes.STRING, nil, nil, nil, "Y/N (whether an issue is a constituent of KOSPI 50).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.krx_100 = ProtoField.new("Krx 100", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.krx100", ftypes.STRING, nil, nil, nil, "Y/N (whether an issue is a constituent of KRX100).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.krx_300 = ProtoField.new("Krx 300", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.krx300", ftypes.STRING, nil, nil, nil, "Y/N (whether an issue is a constituent of KRX 300).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.krx_bbig_index = ProtoField.new("Krx Bbig Index", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.krxbbigindex", ftypes.STRING, nil, nil, nil, "Y/N (whether an issue is a constituent of KRX BBIG Index).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.krx_bio_top_10_index = ProtoField.new("Krx Bio Top 10 Index", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.krxbiotop10index", ftypes.STRING, nil, nil, nil, "Y/N (whether an issue is a constituent of KRX Bio TOP 10 Index).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.krx_secondary_battery_top_10_index = ProtoField.new("Krx Secondary Battery Top 10 Index", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.krxsecondarybatterytop10index", ftypes.STRING, nil, nil, nil, "Y/N (whether an issue is a constituent of KRX Secondary Battery TOP 10 Index).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.limit_order_permission_type_code = ProtoField.new("Limit Order Permission Type Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.limitorderpermissiontypecode", ftypes.UINT24, nil, nil, nil, "Bitwise opration 1: FAS (Fill And Stay) 2: FOK (Fill Or Kill) 4: FAK (Fill And Kill) 8: GTS (Good for the Session) 16: GTC (Good Till Cancel) 32: GTD (Good Till Date).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.liquidation_trade = ProtoField.new("Liquidation Trade", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.liquidationtrade", ftypes.STRING, nil, nil, nil, "Liquidation Trade.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.listed_amount = ProtoField.new("Listed Amount", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.listedamount", ftypes.DOUBLE, nil, nil, nil, "Listed Amount.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.listing_date = ProtoField.new("Listing Date", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.listingdate", ftypes.STRING, nil, nil, nil, "Listing Date of derivatives(CLASS) or issues.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.loss_category = ProtoField.new("Loss Category", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.losscategory", ftypes.STRING, nil, nil, nil, "Y/N to Loss(whether a value of EPS is positive or negative).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.lot_size_after_hours_trading = ProtoField.new("Lot Size After Hours Trading", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.lotsizeafterhourstrading", ftypes.UINT64, nil, nil, nil, "Lot Size(After-hours Trading).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.low_liquidity = ProtoField.new("Low Liquidity", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.lowliquidity", ftypes.STRING, nil, nil, nil, "Low Liquidity.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.lower_limit_price = ProtoField.new("Lower Limit Price", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.lowerlimitprice", ftypes.DOUBLE, nil, nil, nil, "A price subtracting the price limit from the base price.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.lowest_order_price = ProtoField.new("Lowest Order Price", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.lowestorderprice", ftypes.DOUBLE, nil, nil, nil, "An lower limit price of an issue of which base price is settled with today's single price.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.lp_end_date = ProtoField.new("Lp End Date", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.lpenddate", ftypes.STRING, nil, nil, nil, "End date of Liquidity Provide.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.lp_order = ProtoField.new("Lp Order", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.lporder", ftypes.STRING, nil, nil, nil, "Y/N to LP Order.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.lp_start_date = ProtoField.new("Lp Start Date", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.lpstartdate", ftypes.STRING, nil, nil, nil, "Start date of Liquidity Provide.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.market_alert = ProtoField.new("Market Alert", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.marketalert", ftypes.STRING, nil, nil, nil, "Market Alert.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.market_alert_type_code = ProtoField.new("Market Alert Type Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.marketalerttypecode", ftypes.STRING, nil, nil, nil, "Market Alert_Type Code 00: N/A (None of items chosen for those may notified market warning) 01: Investment Warning 02: Investment Alert 03: Investment Danger.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.market_capitalization_type_code = ProtoField.new("Market Capitalization Type Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.marketcapitalizationtypecode", ftypes.STRING, nil, nil, nil, "Market Capitalization Type Code KOSPI(0: N/A, 1: Large, 2: Medium, 3: Small) KOSDAQ(0: N/A, 1: Large, 2: Medium, 3: Small).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.market_capitalization_weight = ProtoField.new("Market Capitalization Weight", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.marketcapitalizationweight", ftypes.DOUBLE, nil, nil, nil, "Weighted market capitalization (16 ASCII digits with 6 implied decimal places).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.market_making_lp_type_code = ProtoField.new("Market Making Lp Type Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.marketmakinglptypecode", ftypes.STRING, nil, nil, nil, "Whether the contract is classified as market making or liquidity provision M: Market making L: Liquidity provision")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.market_making_possibility = ProtoField.new("Market Making Possibility", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.marketmakingpossibility", ftypes.STRING, nil, nil, nil, "Market Making Possibility.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.market_operation_product_id = ProtoField.new("Market Operation Product Id", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.marketoperationproductid", ftypes.STRING, nil, nil, nil, "The ID refers to a group of products that are traded with the same trading schedule control.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.market_participant_number = ProtoField.new("Market Participant Number", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.marketparticipantnumber", ftypes.STRING, nil, nil, nil, "A number given to each market participants. If a participant is a member of more than two exchanges, different numbers to be given by exchanges.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.market_price_index_krx = ProtoField.new("Market Price Index Krx", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.marketpriceindexkrx", ftypes.DOUBLE, nil, nil, nil, "Market price index value (16 ASCII digits with 6 implied decimal places).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.market_price_index_ktb = ProtoField.new("Market Price Index Ktb", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.marketpriceindexktb", ftypes.DOUBLE, nil, nil, nil, "Market price index (11 ASCII digits with 4 implied decimal places).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.market_price_index_weight = ProtoField.new("Market Price Index Weight", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.marketpriceindexweight", ftypes.DOUBLE, nil, nil, nil, "Weighted market price index value (16 ASCII digits with 6 implied decimal places).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.market_price_order_permission_type_code = ProtoField.new("Market Price Order Permission Type Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.marketpriceorderpermissiontypecode", ftypes.UINT24, nil, nil, nil, "Bitwise opration 1: FAS (Fill And Stay) 2: FOK (Fill Or Kill) 4: FAK (Fill And Kill) 8: GTS (Good for the Session) 16: GTC (Good Till Cancel) 32: GTD (Good Till Date).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.market_value = ProtoField.new("Market Value", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.marketvalue", ftypes.DOUBLE, nil, nil, nil, "Market Value.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.maturity_code = ProtoField.new("Maturity Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.maturitycode", ftypes.STRING, nil, nil, nil, "Bond Prime Index Maturity Code. JA000 maturity identifier; check the TR-CODE for the specific maturity bucket.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.maturity_date = ProtoField.new("Maturity Date", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.maturitydate", ftypes.STRING, nil, nil, nil, "Maturity date of Mutual Fund, REITs, Shipbuilding Company.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.maximum_bid_price = ProtoField.new("Maximum Bid Price", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.maximumbidprice", ftypes.DOUBLE, nil, nil, nil, "LP_Maximum bid price.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.maximum_order_price = ProtoField.new("Maximum Order Price", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.maximumorderprice", ftypes.DOUBLE, nil, nil, nil, "Maximum Order Price.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.maximum_volume_of_multiple_order = ProtoField.new("Maximum Volume Of Multiple Order", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.maximumvolumeofmultipleorder", ftypes.UINT64, nil, nil, nil, "Maximum number of trading unit for LP/MM placing an order.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.messagesequencenumber", ftypes.UINT32, nil, nil, nil, "A message sequence number given by Market data team - Market data: seq number is given by instruments and boards (※ only for high-bandwidth service) - Batch Data: seq number is given by Information Ca.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.mid_price_order_permission_type_code = ProtoField.new("Mid Price Order Permission Type Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.midpriceorderpermissiontypecode", ftypes.UINT24, nil, nil, nil, "Bitwise opration 1: FAS (Fill And Stay) 2: FOK (Fill Or Kill) 4: FAK (Fill And Kill) 8: GTS (Good for the Session) 16: GTC (Good Till Cancel) 32: GTD (Good Till Date).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.minimum_ask_price = ProtoField.new("Minimum Ask Price", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.minimumaskprice", ftypes.DOUBLE, nil, nil, nil, "LP_Minimum ask price.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.minimum_order_price = ProtoField.new("Minimum Order Price", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.minimumorderprice", ftypes.DOUBLE, nil, nil, nil, "A minimum order price for Block/Basket Trading. (Block: 100 million KRW, Basket: more than 1 billion KRW).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.minimum_order_volume = ProtoField.new("Minimum Order Volume", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.minimumordervolume", ftypes.UINT64, nil, nil, nil, "Minimum number of trading unit for LP/MM placing an order Eg) If the value is 10 and trading_x000D_ unit is 10 shares, LP/MM Quote should be_x000D_ more than 100 shares (Contract).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.monthly_cycle_of_coupon_payment = ProtoField.new("Monthly Cycle Of Coupon Payment", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.monthlycycleofcouponpayment", ftypes.UINT16, nil, nil, nil, "0: Irregular 0: Coupon Bond, Compound Interest Bond and others are not transmitted.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.name_of_a_market_participant_in_en = ProtoField.new("Name Of A Market Participant In En", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.nameofamarketparticipantinen", ftypes.STRING, nil, nil, nil, "Name of a Market Participant in EN.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.name_of_a_market_participant_in_kr = ProtoField.new("Name Of A Market Participant In Kr", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.nameofamarketparticipantinkr", ftypes.STRING, nil, nil, nil, "Name of a Market Participant in KR.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.national_stock = ProtoField.new("National Stock", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.nationalstock", ftypes.STRING, nil, nil, nil, "National Stock (only for KOSPI).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.next_coupon_payment_date = ProtoField.new("Next Coupon Payment Date", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.nextcouponpaymentdate", ftypes.STRING, nil, nil, nil, "Next Coupon Payment Date.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.number_of_amortization = ProtoField.new("Number Of Amortization", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.numberofamortization", ftypes.UINT24, nil, nil, nil, "Number of Amortization.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.number_of_listed_shares = ProtoField.new("Number Of Listed Shares", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.numberoflistedshares", ftypes.UINT64, nil, nil, nil, "Number of listed shares.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.number_of_months_for_grace = ProtoField.new("Number Of Months For Grace", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.numberofmonthsforgrace", ftypes.UINT16, nil, nil, nil, "Number of Months for Grace.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.number_of_repo_trade_periods = ProtoField.new("Number Of Repo Trade Periods", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.numberofrepotradeperiods", ftypes.UINT16, nil, nil, nil, "Acutal number of Repo trade periods in Spec.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.opening_price = ProtoField.new("Opening Price", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.openingprice", ftypes.DOUBLE, nil, nil, nil, "The first price that a security traded upon the opening of the regular session.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.other_stock_type_code = ProtoField.new("Other Stock Type Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.otherstocktypecode", ftypes.STRING, nil, nil, nil, "0: N/A(Common Stock) 1: Old Preferred Stock 2: New Preferred Stock 9: Other types of Stocks.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.par_value = ProtoField.new("Par Value", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.parvalue", ftypes.DOUBLE, nil, nil, nil, "Par Value.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.par_value_type_code = ProtoField.new("Par Value Type Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.parvaluetypecode", ftypes.STRING, nil, nil, nil, "00: N/A 01: Split at par value 02: Consolidation at par value 03: Stock split 04: Reverse stock split 99: Others.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.pbr = ProtoField.new("Pbr", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.pbr", ftypes.DOUBLE, nil, nil, nil, "Price-to-book Ratio.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.per = ProtoField.new("Per", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.per", ftypes.DOUBLE, nil, nil, nil, "PER.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.perpetual_bond_maturity_structure_status = ProtoField.new("Perpetual Bond Maturity Structure Status", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.perpetualbondmaturitystructurestatus", ftypes.STRING, nil, nil, nil, "Perpetual Bond_Maturity Structure Status Y: Applicable N: Not Applicable.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.pre_issue_sale_coupon_payment_type_code = ProtoField.new("Pre Issue Sale Coupon Payment Type Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.preissuesalecouponpaymenttypecode", ftypes.STRING, nil, nil, nil, "A method of paying an interest during the period from sale date to issue date when pre-sale occurs before issue date. 1: At sales 2: At 1st coupon payment 3. At maturity 4. At sales (KTB Types).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.pre_market_possibility = ProtoField.new("Pre Market Possibility", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.premarketpossibility", ftypes.STRING, nil, nil, nil, "Y/N to pre-market possibility.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.preferred_stocks_with_lesser_shares = ProtoField.new("Preferred Stocks With Lesser Shares", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.preferredstockswithlessershares", ftypes.STRING, nil, nil, nil, "Y/N to possibility of lack of listed shares on a certain time compared to the standard.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.price_change_against_previous_day = ProtoField.new("Price Change Against Previous Day", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.pricechangeagainstpreviousday", ftypes.STRING, nil, nil, nil, "0: Mark Impossible 1:high limit 2:ascended 3:unchanged 4:low limit 5:declined.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.prior_coupon_payment_date = ProtoField.new("Prior Coupon Payment Date", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.priorcouponpaymentdate", ftypes.STRING, nil, nil, nil, "Prior Coupon Payment Date.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.random_end_trigger_code = ProtoField.new("Random End Trigger Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.randomendtriggercode", ftypes.STRING, nil, nil, nil, "In case of trigger and conditional trigger(2) of random end in single price session, random end will be triggered if price requirements defined in the random end rules are met. ##Code Values## 0: No t.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.record_date_of_dividend_payout = ProtoField.new("Record Date Of Dividend Payout", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.recorddateofdividendpayout", ftypes.STRING, nil, nil, nil, "Record date of dividend payout 1: Exercise day 2: Last day of previous year 3: Last day of current year.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.redemption_date = ProtoField.new("Redemption Date", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.redemptiondate", ftypes.STRING, nil, nil, nil, "Redemption Date.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.redemption_ratio_at_maturity = ProtoField.new("Redemption Ratio At Maturity", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.redemptionratioatmaturity", ftypes.DOUBLE, nil, nil, nil, "Redemption Ratio at Maturity.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.reevaluation_reason_code = ProtoField.new("Reevaluation Reason Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.reevaluationreasoncode", ftypes.STRING, nil, nil, nil, "Re-evaluation Reason Code 00: N/A 01: Split-off 02: Reduction of capital 03: Long term-Business stop 04: Excessive dividends 05: Large-scale dividends 06: Split-merger 07: Consolidation or Split-up of.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.reference_index_leverage_inverse_type_code = ProtoField.new("Reference Index Leverage Inverse Type Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.referenceindexleverageinversetypecode", ftypes.STRING, nil, nil, nil, "Reference Index Leverage/Inverse Type Code.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.regs = ProtoField.new("Regs", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.regs", ftypes.STRING, nil, nil, nil, "Y/N to REGS.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.rei_ts_type_code = ProtoField.new("Rei Ts Type Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.reitstypecode", ftypes.STRING, nil, nil, nil, "1: General REITs 2: CRV REITs.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.reinvest_call_cash = ProtoField.new("Reinvest Call Cash", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.reinvestcallcash", ftypes.DOUBLE, nil, nil, nil, "Reinvested call cash during the calculation period (26 ASCII digits with 6 implied decimal places).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.repo_classification_code = ProtoField.new("Repo Classification Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.repoclassificationcode", ftypes.STRING, nil, nil, nil, "REPO Classification Code.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.repo_classification_name = ProtoField.new("Repo Classification Name", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.repoclassificationname", ftypes.STRING, nil, nil, nil, "REPO Classification Name.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.repo_trade_period_1 = ProtoField.new("Repo Trade Period 1", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.repotradeperiod1", ftypes.UINT16, nil, nil, nil, "Duration of Term Repo (such as 1 day, 3 days, 5 days, 7 days).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.repo_trade_period_10 = ProtoField.new("Repo Trade Period 10", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.repotradeperiod10", ftypes.UINT16, nil, nil, nil, "Duration of Term Repo (such as 1 day, 3 days, 5 days, 7 days).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.repo_trade_period_2 = ProtoField.new("Repo Trade Period 2", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.repotradeperiod2", ftypes.UINT16, nil, nil, nil, "Duration of Term Repo (such as 1 day, 3 days, 5 days, 7 days).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.repo_trade_period_3 = ProtoField.new("Repo Trade Period 3", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.repotradeperiod3", ftypes.UINT16, nil, nil, nil, "Duration of Term Repo (such as 1 day, 3 days, 5 days, 7 days).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.repo_trade_period_4 = ProtoField.new("Repo Trade Period 4", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.repotradeperiod4", ftypes.UINT16, nil, nil, nil, "Duration of Term Repo (such as 1 day, 3 days, 5 days, 7 days).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.repo_trade_period_5 = ProtoField.new("Repo Trade Period 5", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.repotradeperiod5", ftypes.UINT16, nil, nil, nil, "Duration of Term Repo (such as 1 day, 3 days, 5 days, 7 days).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.repo_trade_period_6 = ProtoField.new("Repo Trade Period 6", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.repotradeperiod6", ftypes.UINT16, nil, nil, nil, "Duration of Term Repo (such as 1 day, 3 days, 5 days, 7 days).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.repo_trade_period_7 = ProtoField.new("Repo Trade Period 7", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.repotradeperiod7", ftypes.UINT16, nil, nil, nil, "Duration of Term Repo (such as 1 day, 3 days, 5 days, 7 days).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.repo_trade_period_8 = ProtoField.new("Repo Trade Period 8", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.repotradeperiod8", ftypes.UINT16, nil, nil, nil, "Duration of Term Repo (such as 1 day, 3 days, 5 days, 7 days).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.repo_trade_period_9 = ProtoField.new("Repo Trade Period 9", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.repotradeperiod9", ftypes.UINT16, nil, nil, nil, "Duration of Term Repo (such as 1 day, 3 days, 5 days, 7 days).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.retail_bond_category_name = ProtoField.new("Retail Bond Category Name", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.retailbondcategoryname", ftypes.STRING, nil, nil, nil, "Retail Bond_Category Name.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.retail_bond_category_name_in_en = ProtoField.new("Retail Bond Category Name In En", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.retailbondcategorynameinen", ftypes.STRING, nil, nil, nil, "Retail Bond_Category Name in EN.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.retail_bond_generated_quotes = ProtoField.new("Retail Bond Generated Quotes", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.retailbondgeneratedquotes", ftypes.STRING, nil, nil, nil, "Y/N to Generated Quotes.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.retail_bond_type_code = ProtoField.new("Retail Bond Type Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.retailbondtypecode", ftypes.STRING, nil, nil, nil, "BA: Financial Bonds CA: Corporate Bonds ET: Municipal Bonds EC: Others GA: KTB MA: MSB.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.rights_type_code = ProtoField.new("Rights Type Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.rightstypecode", ftypes.STRING, nil, nil, nil, "Rights Type Code (spot) is the same as adjustment code (derivatives) 00: N/A 01: Ex-rights 02: Ex-dividends 03: Ex-distribution 04: Ex-rights and Ex-dividends 05: Interim(quarterly) ex-dividend 06: In.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.sale_date = ProtoField.new("Sale Date", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.saledate", ftypes.STRING, nil, nil, nil, "Sale Date.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.section_type_code = ProtoField.new("Section Type Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.sectiontypecode", ftypes.STRING, nil, nil, nil, "1: KOSDAQ Prime 2: KOSDAQ Venture 3: KOSDAQ Standard 4: KOSDAQ Growth A: Foreign Company(No Section Type) B: Investment Company(No Section Type) C: SPAC(No Section Type) D: ETF(No Section Type) E: Adm.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.security_group_id = ProtoField.new("Security Group Id", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.securitygroupid", ftypes.STRING, nil, nil, nil, "Security Group ID (Equities, Investment firms, ETF, ELW, Futures, Options etc.).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.segment_type_code = ProtoField.new("Segment Type Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.segmenttypecode", ftypes.STRING, nil, nil, nil, "KOSDAQ Market Segment type code.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.session_id = ProtoField.new("Session Id", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.sessionid", ftypes.STRING, nil, nil, nil, "A Session is a subordinate concept of a Board and each session follows different trading methods and rules.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.short_selling = ProtoField.new("Short Selling", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.shortselling", ftypes.STRING, nil, nil, nil, "Y/N to Short Selling.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.short_term_overheat_issue_type_code = ProtoField.new("Short Term Overheat Issue Type Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.shorttermoverheatissuetypecode", ftypes.STRING, nil, nil, nil, "0: N/A 1: Designation Alert 2: Designation 3: Extension of Designation(Delay in lifting).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.small_medium_sized_business = ProtoField.new("Small Medium Sized Business", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.smallmediumsizedbusiness", ftypes.STRING, nil, nil, nil, "Small & Medium Sized Business (only for KOSDAQ).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.spac = ProtoField.new("Spac", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.spac", ftypes.STRING, nil, nil, nil, "Y/N to SPAC (Special Purpose Acquisition Company).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.spac_merger = ProtoField.new("Spac Merger", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.spacmerger", ftypes.STRING, nil, nil, nil, "Y/N.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.spread_multiple_for_market_holidays = ProtoField.new("Spread Multiple For Market Holidays", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.spreadmultipleformarketholidays", ftypes.UINT64, nil, nil, nil, "In case the underlying assets for Derivatives, ELW, ETF are indices or issues of foreign market, when the present value of tracking assets is unable to be judged because of the holiday, pre-hours sess.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.stop_limit_price_order_permission_type_code = ProtoField.new("Stop Limit Price Order Permission Type Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.stoplimitpriceorderpermissiontypecode", ftypes.UINT24, nil, nil, nil, "Bitwise opration 1: FAS (Fill And Stay) 2: FOK (Fill Or Kill) 4: FAK (Fill And Kill) 8: GTS (Good for the Session) 16: GTC (Good Till Cancel) 32: GTD (Good Till Date).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.strip_bond_type_code = ProtoField.new("Strip Bond Type Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.stripbondtypecode", ftypes.STRING, nil, nil, nil, "Strip Bond Type Code 1: General bond 2: Separation of Principal 3: Separation of Interest.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.substitute_price_of_securities = ProtoField.new("Substitute Price Of Securities", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.substitutepriceofsecurities", ftypes.DOUBLE, nil, nil, nil, "Substitute price of securities as a consignment guarantee money.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.target_stock_isin_code = ProtoField.new("Target Stock Isin Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.targetstockisincode", ftypes.STRING, nil, nil, nil, "Target Stock_ISIN Code.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.tax_type_code = ProtoField.new("Tax Type Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.taxtypecode", ftypes.STRING, nil, nil, nil, "Dividend Income Tax, Securities Transaction Tax, etc.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.the_best_ask = ProtoField.new("The Best Ask", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.thebestask", ftypes.DOUBLE, nil, nil, nil, "The lowest offer price.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.the_best_bid = ProtoField.new("The Best Bid", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.thebestbid", ftypes.DOUBLE, nil, nil, nil, "The highest quoted bid.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.the_establishment_date = ProtoField.new("The Establishment Date", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.theestablishmentdate", ftypes.STRING, nil, nil, nil, "The establishment date of an investment company, REITs, the ship investment corporation.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.todays_high = ProtoField.new("Todays High", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.todayshigh", ftypes.DOUBLE, nil, nil, nil, "The highest price at which an issue traded during the course of the trading day. Also, the record high of a year refers to the highest price of a year.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.todays_low = ProtoField.new("Todays Low", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.todayslow", ftypes.DOUBLE, nil, nil, nil, "The lowest price or index at which an issue traded during the course of a day, week, month or year.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.total_earnings_index = ProtoField.new("Total Earnings Index", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.totalearningsindex", ftypes.DOUBLE, nil, nil, nil, "Total earnings index value (16 ASCII digits with 6 implied decimal places).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.total_earnings_index_weight = ProtoField.new("Total Earnings Index Weight", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.totalearningsindexweight", ftypes.DOUBLE, nil, nil, nil, "Weighted total earnings index value (16 ASCII digits with 6 implied decimal places).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.total_number_of_instruments_of_the_contract = ProtoField.new("Total Number Of Instruments Of The Contract", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.totalnumberofinstrumentsofthecontract", ftypes.UINT24, nil, nil, nil, "- Total number of instruments per each Information Category.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.total_profit_index = ProtoField.new("Total Profit Index", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.totalprofitindex", ftypes.DOUBLE, nil, nil, nil, "Total profit index (11 ASCII digits with 4 implied decimal places).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.tr_code = ProtoField.new("Tr Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.trcode", ftypes.STRING, nil, nil, nil, "Five-character ASCII TR-CODE identifying the disseminated market data record. Formed by concatenating a 2-character Data Category (message family, e.g. \"IA\" Krx Index, \"B6\" Quote, \"C4\" Negotiated Trade, \"A7\" Market Operation TS) with a 3-character Information Category (market/product variant, typically 2-digit information code plus 1-character market code, e.g. \"01S\" = Equities/KOSPI, \"01F\" = Derivatives, \"000\" = All Market).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.tracking_index_leverage_inverse_type_code = ProtoField.new("Tracking Index Leverage Inverse Type Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.trackingindexleverageinversetypecode", ftypes.STRING, nil, nil, nil, "Tracking Index Leverage/Inverse Type Code.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.trading_halt = ProtoField.new("Trading Halt", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.tradinghalt", ftypes.STRING, nil, nil, nil, "Y/N to Trading Halt.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.trading_price = ProtoField.new("Trading Price", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.tradingprice", ftypes.DOUBLE, nil, nil, nil, "The price at which a security is currently selling in the market.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.transmission_time = ProtoField.new("Transmission Time", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.transmissiontime", ftypes.STRING, nil, nil, nil, "Transmission time in HHMMSSMM format (8 ASCII digits).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.trearsury_stock_trading_method_type_code = ProtoField.new("Trearsury Stock Trading Method Type Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.trearsurystocktradingmethodtypecode", ftypes.STRING, nil, nil, nil, "Trading Method Type Code 0: N/A 1: Treasury Stocks in General 2: Treasury Stocks including Bank of Korea 3.Treasury Stocks including Government *2,3: The trade is only available with block trading in .")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.treasury_stock_application_date = ProtoField.new("Treasury Stock Application Date", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.treasurystockapplicationdate", ftypes.STRING, nil, nil, nil, "A date to submit a bid price for treasury stock.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.treasury_stock_ask_bid_type_code = ProtoField.new("Treasury Stock Ask Bid Type Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.treasurystockaskbidtypecode", ftypes.STRING, nil, nil, nil, "Ask/Bid_Type Code 1. Ask 2. Bid 3. Ask + Bid.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.treasury_stock_report_id = ProtoField.new("Treasury Stock Report Id", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.treasurystockreportid", ftypes.STRING, nil, nil, nil, "0: N/A N: Treasury Stock_direct_general S: Treasury Stock_direct_stock options 1 - 99999 Treasury Stock_Trust(report sequence number).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.treasury_stock_trading_end_date = ProtoField.new("Treasury Stock Trading End Date", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.treasurystocktradingenddate", ftypes.STRING, nil, nil, nil, "End date of buying treasury stock.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.treasury_stock_trading_start_date = ProtoField.new("Treasury Stock Trading Start Date", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.treasurystocktradingstartdate", ftypes.STRING, nil, nil, nil, "Start date of buying treasury stock.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.unfaithful_disclosure = ProtoField.new("Unfaithful Disclosure", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.unfaithfuldisclosure", ftypes.STRING, nil, nil, nil, "Y/N to Unfaithful Disclosure.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.unit_of_volume_in_main_board = ProtoField.new("Unit Of Volume In Main Board", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.unitofvolumeinmainboard", ftypes.UINT64, nil, nil, nil, "Unit of Volume in Main Board.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.upper_limit_of_bid_ask_spread = ProtoField.new("Upper Limit Of Bid Ask Spread", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.upperlimitofbidaskspread", ftypes.DOUBLE, nil, nil, nil, "Upper limit of bid-ask spread. A trade can be made within a fixed upper limit of bid-ask spread.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.upper_limit_price = ProtoField.new("Upper Limit Price", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.upperlimitprice", ftypes.DOUBLE, nil, nil, nil, "A price adding up the price limit to the base price.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.upper_limit_quantity = ProtoField.new("Upper Limit Quantity", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.upperlimitquantity", ftypes.DOUBLE, nil, nil, nil, "Upper Limit Quantity.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.weight_of_call_re_investment_index_value_for_integrity_index_weight = ProtoField.new("Weight Of Call Re Investment Index Value For Integrity Index Weight", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.weightofcallreinvestmentindexvalueforintegrityindexweight", ftypes.DOUBLE, nil, nil, nil, "Integrity-index weight for the call re-investment index value (16 ASCII digits with 6 implied decimal places).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.weight_of_clean_index_value_for_integrity_index_weight = ProtoField.new("Weight Of Clean Index Value For Integrity Index Weight", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.weightofcleanindexvalueforintegrityindexweight", ftypes.DOUBLE, nil, nil, nil, "Integrity-index weight for the clean index value (16 ASCII digits with 6 implied decimal places).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.weight_of_sum_index_value_for_integrity_index_weight = ProtoField.new("Weight Of Sum Index Value For Integrity Index Weight", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.weightofsumindexvalueforintegrityindexweight", ftypes.DOUBLE, nil, nil, nil, "Integrity-index weight for the sum index value (16 ASCII digits with 6 implied decimal places).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.weight_of_zero_re_investment_index_value_for_integrity_index_weight = ProtoField.new("Weight Of Zero Re Investment Index Value For Integrity Index Weight", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.weightofzeroreinvestmentindexvalueforintegrityindexweight", ftypes.DOUBLE, nil, nil, nil, "Integrity-index weight for the zero re-investment index value (16 ASCII digits with 6 implied decimal places).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.yesterdays_accumulated_trading_amount = ProtoField.new("Yesterdays Accumulated Trading Amount", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.yesterdaysaccumulatedtradingamount", ftypes.UINT64, nil, nil, nil, "Yesterday's Accumulated Trading Amount.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.yesterdays_accumulated_trading_value = ProtoField.new("Yesterdays Accumulated Trading Value", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.yesterdaysaccumulatedtradingvalue", ftypes.DOUBLE, nil, nil, nil, "Yesterday's Accumulated Trading Value.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.yesterdays_closing_price = ProtoField.new("Yesterdays Closing Price", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.yesterdaysclosingprice", ftypes.DOUBLE, nil, nil, nil, "Yesterday's Closing Price.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.yesterdays_closing_price_type_code = ProtoField.new("Yesterdays Closing Price Type Code", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.yesterdaysclosingpricetypecode", ftypes.STRING, nil, nil, nil, "1: Regular closing price 2: Quotation 3: No Trades 4: Quotation of an Issue of which base price is settled with a today's single price.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.yield_to_maturity = ProtoField.new("Yield To Maturity", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.yieldtomaturity", ftypes.DOUBLE, nil, nil, nil, "Yield to Maturity.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.zero_re_investment_index_weight = ProtoField.new("Zero Re Investment Index Weight", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.zeroreinvestmentindexweight", ftypes.DOUBLE, nil, nil, nil, "Weighted zero re-investment index value (16 ASCII digits with 6 implied decimal places).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.zero_reinvestment_index_krx = ProtoField.new("Zero Re-Investment Index Krx", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.zeroreinvestmentindexkrx", ftypes.DOUBLE, nil, nil, nil, "Zero re-investment index value (16 ASCII digits with 6 implied decimal places).")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.zero_reinvestment_index_ktb = ProtoField.new("Zero Re-Investment Index Ktb", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.zeroreinvestmentindexktb", ftypes.DOUBLE, nil, nil, nil, "Zero re-investment index (11 ASCII digits with 4 implied decimal places).")

-- Koscom MdcsRealtime EquityDerivatives Exture 2.021 Framing
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.packet = ProtoField.new("Packet", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.packet", ftypes.STRING, nil, nil, nil, "Koscom MDCS Exture Udp Packet")

-- Koscom MdcsRealtime EquityDerivatives 2.021 Application Messages
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.bond_index_krx_message = ProtoField.new("Bond Index Krx Message", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.bondindexkrxmessage", ftypes.STRING, nil, nil, nil, "KRX Aggregate Bond Index (AA- or higher) end-of-day index data. Reports clean-price, total-earnings, market-price, and re-investment indices, their weighted variants, integrity-index weights, average duration, convexity, yield, coupon, remaining maturity, spread, market capitalization, and accumulated cash flows for one Bond Index ID.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.bond_ktb_index_message = ProtoField.new("Bond Ktb Index Message", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.bondktbindexmessage", ftypes.STRING, nil, nil, nil, "Bond KTB Index intraday calculation. Reports total profit, clean price, market price, call and zero re-investment indices, futures basis price, duration, convexity, and YTM for one KTB-based Bond Index ID.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.bond_ktb_index_term_structure_message = ProtoField.new("Bond Ktb Index Term Structure Message", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.bondktbindextermstructuremessage", ftypes.STRING, nil, nil, nil, "Bond KTB Index TermStructure. One record per ISIN constituent of a KTB Index showing its basis price, clean price, YTM, and the Index Constituent flag.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.bond_prime_index_message = ProtoField.new("Bond Prime Index Message", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.bondprimeindexmessage", ftypes.STRING, nil, nil, nil, "Bond Prime Index intraday calculation. Reports clean and total-earnings index values plus their weighted variants and average duration / convexity / yield for one Group Code and Maturity Code pair.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.bonds_batch_data_message = ProtoField.new("Bonds Batch Data Message", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.bondsbatchdatamessage", ftypes.STRING, nil, nil, nil, "Bonds Batch Data. Per-issue reference data dumped at start-of-day for General Bonds, KTB, and Baby Bonds.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.corporate_bonds_reference_message = ProtoField.new("Corporate Bonds Reference Message", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.corporatebondsreferencemessage", ftypes.STRING, nil, nil, nil, "Corporate Bonds related to Securities and Baby Bonds Issue reference data.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.equity_derivatives_underlying_snapshot_kosdaq_message = ProtoField.new("Equity Derivatives Underlying Snapshot Kosdaq Message", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.equityderivativesunderlyingsnapshotkosdaqmessage", ftypes.STRING, nil, nil, nil, "Equity Derivatives Underlying Asset Snapshot for KOSDAQ underlying. Identical wire shape to the KOSPI variant.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.equity_derivatives_underlying_snapshot_kospi_message = ProtoField.new("Equity Derivatives Underlying Snapshot Kospi Message", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.equityderivativesunderlyingsnapshotkospimessage", ftypes.STRING, nil, nil, nil, "Equity Derivatives Underlying Asset Snapshot for KOSPI underlying. Periodic snapshot of underlying-asset state for equity-derivatives reference.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.equity_derivatives_underlying_snapshot_kospi_mm_lp_included_message = ProtoField.new("Equity Derivatives Underlying Snapshot Kospi Mm Lp Included Message", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.equityderivativesunderlyingsnapshotkospimmlpincludedmessage", ftypes.STRING, nil, nil, nil, "Equity Derivatives Underlying Asset Snapshot for KOSPI underlying with MM/LP included. Identical wire shape.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.global_index_message = ProtoField.new("Global Index Message", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.globalindexmessage", ftypes.STRING, nil, nil, nil, "Global Index real-time message. Reports the current value of a foreign index referenced by KRX (e.g. Korea-Taiwan IT Premier, Korea-China Index) in the index's native currency.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.issue_event_message = ProtoField.new("Issue Event Message", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.issueeventmessage", ftypes.STRING, nil, nil, nil, "Issue Event. Per-issue lifecycle event log.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.krx_estimated_index_message = ProtoField.new("Krx Estimated Index Message", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.krxestimatedindexmessage", ftypes.STRING, nil, nil, nil, "Krx Estimated Index real-time message. Reports the estimated index value during the pre-opening simultaneous-trading window or during regular session estimation. Identical field layout to the Krx Index Message.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.krx_index_message = ProtoField.new("Krx Index Message", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.krxindexmessage", ftypes.STRING, nil, nil, nil, "Krx Index real-time message. Reports current index value, change against previous day, accumulated trading volume, and accumulated trading value for one index. The Index ID field identifies which index group (KRX Index Group 1/2/3, Sector A/B, Gold Spot, or Equity Derivatives) this record belongs to.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.regular_bonds_installment_repayment_date_message = ProtoField.new("Regular Bonds Installment Repayment Date Message", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.regularbondsinstallmentrepaymentdatemessage", ftypes.STRING, nil, nil, nil, "Regular Bonds installment repayment date.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.repo_batch_data_message = ProtoField.new("Repo Batch Data Message", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.repobatchdatamessage", ftypes.STRING, nil, nil, nil, "REPO Batch Data. Per-issue reference data dumped at start-of-day for REPO instruments.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.repo_classification_data_message = ProtoField.new("Repo Classification Data Message", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.repoclassificationdatamessage", ftypes.STRING, nil, nil, nil, "REPO Classification Data.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.repo_trade_availability_per_term_message = ProtoField.new("Repo Trade Availability Per Term Message", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.repotradeavailabilitypertermmessage", ftypes.STRING, nil, nil, nil, "REPO Trade Availability per Term.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.retail_bonds_type_code_message = ProtoField.new("Retail Bonds Type Code Message", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.retailbondstypecodemessage", ftypes.STRING, nil, nil, nil, "Retail Bonds Type Code reference (IFMSBTD0018) — Bonds A BND variant.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.securities_closing_date_message = ProtoField.new("Securities Closing Date Message", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.securitiesclosingdatemessage", ftypes.STRING, nil, nil, nil, "Closing Date reference. Per-issue closing date assignments.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.securities_dividend_yield_per_industry_message = ProtoField.new("Securities Dividend Yield Per Industry Message", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.securitiesdividendyieldperindustrymessage", ftypes.STRING, nil, nil, nil, "Dividend Yield per Industry reference (IFMSBTD0003) — KOSPI variant.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.securities_equities_batch_data_message = ProtoField.new("Securities Equities Batch Data Message", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.securitiesequitiesbatchdatamessage", ftypes.STRING, nil, nil, nil, "Equities Batch Data. Comprehensive per-issue reference data dumped at start-of-day for KOSPI/KOSDAQ/KONEX equities.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.securities_equity_index_indicator_message = ProtoField.new("Securities Equity Index Indicator Message", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.securitiesequityindexindicatormessage", ftypes.STRING, nil, nil, nil, "Equity Index Indicator. Real-time index value indicators for equity-derivatives underlying.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.securities_member_information_message = ProtoField.new("Securities Member Information Message", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.securitiesmemberinformationmessage", ftypes.STRING, nil, nil, nil, "Member firm information reference data (IFMSBTD0012) — Securities C STK variant.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.securities_mm_lp_information_message = ProtoField.new("Securities Mm Lp Information Message", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.securitiesmmlpinformationmessage", ftypes.STRING, nil, nil, nil, "MM/LP Information. Market maker and liquidity provider assignments per issue.")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.securities_treasury_stocks_batch_message = ProtoField.new("Securities Treasury Stocks Batch Message", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.securitiestreasurystocksbatchmessage", ftypes.STRING, nil, nil, nil, "Treasury Stocks Batch reference data.")

-- Koscom MdcsRealtime EquityDerivatives 2.021 Session Messages
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.polling_data_message = ProtoField.new("Polling Data Message", "koscom.mdcsrealtime.equityderivatives.exture.v2.021.pollingdatamessage", ftypes.STRING, nil, nil, nil, "Polling data transmitted at one-minute intervals on every market data feed. Carries Current Time as a heartbeat.")

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number = ProtoExpert.new("koscom.mdcsrealtime.equityderivatives.exture.v2.021.notanumber", "Ascii digits field holding no number", expert.group.PROTOCOL, expert.severity.WARN)

-----------------------------------------------------------------------
-- Koscom MdcsRealtime EquityDerivatives Exture 2.021 Formatting
-----------------------------------------------------------------------

-- Text field character encoding (Wireshark ENC_ constant)
koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding = ENC_EUC_KR


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Koscom MdcsRealtime EquityDerivatives Exture 2.021 Element Dissection Options
show.application_messages = true
show.structs = true
show.session_messages = true
show.padding = false

-- Register Koscom MdcsRealtime EquityDerivatives Exture 2.021 Show Options
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.prefs.show_session_messages = Pref.bool("Show Session Messages", show.session_messages, "Parse and add Session Messages to protocol tree")
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")

-- Handle changed preferences
function omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.prefs.show_application_messages then
    show.application_messages = omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.prefs.show_application_messages
  end
  if show.padding ~= omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.prefs.show_padding then
    show.padding = omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.prefs.show_padding
  end
  if show.session_messages ~= omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.prefs.show_session_messages then
    show.session_messages = omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.prefs.show_session_messages
  end
  if show.structs ~= omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.prefs.show_structs then
    show.structs = omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.prefs.show_structs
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

-- trim leading spaces
trim_left_spaces = function(str)
  local start = 1

  while start <= str:len() and str:byte(start) == 0x20 do
    start = start + 1
  end

  return str:sub(start)
end

-- trim leading zeros
trim_left_zeros = function(str)
  local start = 1

  while start < str:len() and str:byte(start) == 0x30 do
    start = start + 1
  end

  return str:sub(start)
end

-- the number a decimal writing its own point spells
format_decimal_text = function(str)
  local text = trim_left_spaces(str)

  if text == "" then
    return nil
  end

  local sign = ""
  local first = text:sub(1, 1)

  if first == "-" or first == "+" then
    sign = first
    text = text:sub(2)
  end

  text = trim_left_zeros(text)

  if text:sub(1, 1) == "." then
    text = "0"..text
  end

  return sign..text
end

-- ascii digits as an unsigned 64 bit value, nil when the run is no number
ascii_to_uint64 = function(str)
  -- UInt64.new reads a leading zero as octal, so "0045296" would read as 298
  local significant = str:match("^%s*0*(%d+)%s*$")

  if significant == nil then
    return nil
  end

  local value = UInt64.new(significant)

  -- UInt64.new stops at its maximum rather than failing, so a wider run is read back
  if #significant > 19 and tostring(value) ~= significant then
    return nil
  end

  return value
end


-----------------------------------------------------------------------
-- Koscom MdcsRealtime EquityDerivatives Exture 2.021 Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- A Designated Number For An Issue: A designated number for each issue on a daily basis -
-- Market(Information Product) : KOSPI(Securities A, Securities C), KOSDAQ(Securities B),
-- KONEX(Securities B), Derivatives(DRV A), Spot Gold(Commodit.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.a_designated_number_for_an_issue = {}

-- Size: A Designated Number For An Issue
koscom_mdcsrealtime_equityderivatives_exture_v2_021.a_designated_number_for_an_issue.size = 6

-- Display: A Designated Number For An Issue
koscom_mdcsrealtime_equityderivatives_exture_v2_021.a_designated_number_for_an_issue.display = function(value)
  return "A Designated Number For An Issue: "..value
end

-- Dissect: A Designated Number For An Issue
koscom_mdcsrealtime_equityderivatives_exture_v2_021.a_designated_number_for_an_issue.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.a_designated_number_for_an_issue.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.a_designated_number_for_an_issue, range, value, "A Designated Number For An Issue: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "A Designated Number For An Issue is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.a_designated_number_for_an_issue.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.a_designated_number_for_an_issue, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- A Price Change Against The Previous Day: A Price change against the previous day.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.a_price_change_against_the_previous_day = {}

-- Size: A Price Change Against The Previous Day
koscom_mdcsrealtime_equityderivatives_exture_v2_021.a_price_change_against_the_previous_day.size = 11

-- Display: A Price Change Against The Previous Day
koscom_mdcsrealtime_equityderivatives_exture_v2_021.a_price_change_against_the_previous_day.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.a_price_change_against_the_previous_day.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "A Price Change Against The Previous Day: No Value"
  end

  return "A Price Change Against The Previous Day: "..text
end

-- Dissect: A Price Change Against The Previous Day
koscom_mdcsrealtime_equityderivatives_exture_v2_021.a_price_change_against_the_previous_day.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.a_price_change_against_the_previous_day.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.a_price_change_against_the_previous_day, range, value, "A Price Change Against The Previous Day: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "A Price Change Against The Previous Day is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.a_price_change_against_the_previous_day.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.a_price_change_against_the_previous_day, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Abbreviated Issue Code: Abbreviated Issue Code.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.abbreviated_issue_code = {}

-- Size: Abbreviated Issue Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.abbreviated_issue_code.size = 9

-- Display: Abbreviated Issue Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.abbreviated_issue_code.display = function(value)
  return "Abbreviated Issue Code: "..value
end

-- Dissect: Abbreviated Issue Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.abbreviated_issue_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.abbreviated_issue_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.abbreviated_issue_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.abbreviated_issue_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Abbreviated Issue Name: Abbreviated issue Name.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.abbreviated_issue_name = {}

-- Size: Abbreviated Issue Name
koscom_mdcsrealtime_equityderivatives_exture_v2_021.abbreviated_issue_name.size = 40

-- Display: Abbreviated Issue Name
koscom_mdcsrealtime_equityderivatives_exture_v2_021.abbreviated_issue_name.display = function(value)
  return "Abbreviated Issue Name: "..value
end

-- Dissect: Abbreviated Issue Name
koscom_mdcsrealtime_equityderivatives_exture_v2_021.abbreviated_issue_name.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.abbreviated_issue_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.abbreviated_issue_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.abbreviated_issue_name, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Abbreviated Issue Name In En: Abbreviated issue Name in EN.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.abbreviated_issue_name_in_en = {}

-- Size: Abbreviated Issue Name In En
koscom_mdcsrealtime_equityderivatives_exture_v2_021.abbreviated_issue_name_in_en.size = 40

-- Display: Abbreviated Issue Name In En
koscom_mdcsrealtime_equityderivatives_exture_v2_021.abbreviated_issue_name_in_en.display = function(value)
  return "Abbreviated Issue Name In En: "..value
end

-- Dissect: Abbreviated Issue Name In En
koscom_mdcsrealtime_equityderivatives_exture_v2_021.abbreviated_issue_name_in_en.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.abbreviated_issue_name_in_en.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.abbreviated_issue_name_in_en.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.abbreviated_issue_name_in_en, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Abnormal Rise: Abnormal Rise.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.abnormal_rise = {}

-- Size: Abnormal Rise
koscom_mdcsrealtime_equityderivatives_exture_v2_021.abnormal_rise.size = 1

-- Parse: Abnormal Rise
koscom_mdcsrealtime_equityderivatives_exture_v2_021.abnormal_rise.parse = TvbRange.string

-- Display: Abnormal Rise
koscom_mdcsrealtime_equityderivatives_exture_v2_021.abnormal_rise.labels = {
  ["Y"] = "Abnormal Rise: Yes (Y)",
  ["N"] = "Abnormal Rise: No (N)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.abnormal_rise.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.abnormal_rise.labels[value] or "Abnormal Rise: Unknown("..value..")"
end

-- Dissect: Abnormal Rise
koscom_mdcsrealtime_equityderivatives_exture_v2_021.abnormal_rise.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.abnormal_rise.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.abnormal_rise.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.abnormal_rise.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.abnormal_rise, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Accumulated Cash: Accumulated cash position (26 ASCII digits with 6 implied decimal places).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.accumulated_cash = {}

-- Size: Accumulated Cash
koscom_mdcsrealtime_equityderivatives_exture_v2_021.accumulated_cash.size = 26

-- Display: Accumulated Cash
koscom_mdcsrealtime_equityderivatives_exture_v2_021.accumulated_cash.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.accumulated_cash.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Accumulated Cash: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 6 then
    return "Accumulated Cash: "..text.." (expected 6 places)"
  end

  return "Accumulated Cash: "..text
end

-- Dissect: Accumulated Cash
koscom_mdcsrealtime_equityderivatives_exture_v2_021.accumulated_cash.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.accumulated_cash.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.accumulated_cash, range, value, "Accumulated Cash: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Accumulated Cash is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.accumulated_cash.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.accumulated_cash, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Accumulated Trading Quantity: Accumulated trading quantity of treasury stock.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.accumulated_trading_quantity = {}

-- Size: Accumulated Trading Quantity
koscom_mdcsrealtime_equityderivatives_exture_v2_021.accumulated_trading_quantity.size = 15

-- Display: Accumulated Trading Quantity
koscom_mdcsrealtime_equityderivatives_exture_v2_021.accumulated_trading_quantity.display = function(value)
  return "Accumulated Trading Quantity: "..value
end

-- Dissect: Accumulated Trading Quantity
koscom_mdcsrealtime_equityderivatives_exture_v2_021.accumulated_trading_quantity.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.accumulated_trading_quantity.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.accumulated_trading_quantity, range, value, "Accumulated Trading Quantity: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Accumulated Trading Quantity is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.accumulated_trading_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.accumulated_trading_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Accumulated Trading Value: Accumulated trading value of treasury stock.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.accumulated_trading_value = {}

-- Size: Accumulated Trading Value
koscom_mdcsrealtime_equityderivatives_exture_v2_021.accumulated_trading_value.size = 22

-- Display: Accumulated Trading Value
koscom_mdcsrealtime_equityderivatives_exture_v2_021.accumulated_trading_value.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.accumulated_trading_value.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Accumulated Trading Value: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 3 then
    return "Accumulated Trading Value: "..text.." (expected 3 places)"
  end

  return "Accumulated Trading Value: "..text
end

-- Dissect: Accumulated Trading Value
koscom_mdcsrealtime_equityderivatives_exture_v2_021.accumulated_trading_value.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.accumulated_trading_value.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.accumulated_trading_value, range, value, "Accumulated Trading Value: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Accumulated Trading Value is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.accumulated_trading_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.accumulated_trading_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Accumulated Trading Volume: Accumulated Trading Volume.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.accumulated_trading_volume = {}

-- Size: Accumulated Trading Volume
koscom_mdcsrealtime_equityderivatives_exture_v2_021.accumulated_trading_volume.size = 12

-- Display: Accumulated Trading Volume
koscom_mdcsrealtime_equityderivatives_exture_v2_021.accumulated_trading_volume.display = function(value)
  return "Accumulated Trading Volume: "..value
end

-- Dissect: Accumulated Trading Volume
koscom_mdcsrealtime_equityderivatives_exture_v2_021.accumulated_trading_volume.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.accumulated_trading_volume.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.accumulated_trading_volume, range, value, "Accumulated Trading Volume: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Accumulated Trading Volume is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.accumulated_trading_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.accumulated_trading_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- After Market Possibility: Y/N to after-market possibility.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.after_market_possibility = {}

-- Size: After Market Possibility
koscom_mdcsrealtime_equityderivatives_exture_v2_021.after_market_possibility.size = 1

-- Parse: After Market Possibility
koscom_mdcsrealtime_equityderivatives_exture_v2_021.after_market_possibility.parse = TvbRange.string

-- Display: After Market Possibility
koscom_mdcsrealtime_equityderivatives_exture_v2_021.after_market_possibility.labels = {
  ["Y"] = "After Market Possibility: Yes (Y)",
  ["N"] = "After Market Possibility: No (N)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.after_market_possibility.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.after_market_possibility.labels[value] or "After Market Possibility: Unknown("..value..")"
end

-- Dissect: After Market Possibility
koscom_mdcsrealtime_equityderivatives_exture_v2_021.after_market_possibility.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.after_market_possibility.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.after_market_possibility.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.after_market_possibility.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.after_market_possibility, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Amortization Type Code: Amortization Type Code 1: Level Payment of Principal 2: Level Payment of
-- Principal and Interest 3: Un-level Payment.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.amortization_type_code = {}

-- Size: Amortization Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.amortization_type_code.size = 1

-- Parse: Amortization Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.amortization_type_code.parse = TvbRange.string

-- Display: Amortization Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.amortization_type_code.labels = {
  ["1"] = "Amortization Type Code: Level Payment Of Principal (1)",
  ["2"] = "Amortization Type Code: Level Payment Of Principal And Interest (2)",
  ["3"] = "Amortization Type Code: Un Level Payment (3)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.amortization_type_code.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.amortization_type_code.labels[value] or "Amortization Type Code: Unknown("..value..")"
end

-- Dissect: Amortization Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.amortization_type_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.amortization_type_code.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.amortization_type_code.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.amortization_type_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.amortization_type_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- An Abbreviated Name Of A Market Participant In Kr: Managing an abbreviated name of a market
-- participant in KR.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.an_abbreviated_name_of_a_market_participant_in_kr = {}

-- Size: An Abbreviated Name Of A Market Participant In Kr
koscom_mdcsrealtime_equityderivatives_exture_v2_021.an_abbreviated_name_of_a_market_participant_in_kr.size = 20

-- Display: An Abbreviated Name Of A Market Participant In Kr
koscom_mdcsrealtime_equityderivatives_exture_v2_021.an_abbreviated_name_of_a_market_participant_in_kr.display = function(value)
  return "An Abbreviated Name Of A Market Participant In Kr: "..value
end

-- Dissect: An Abbreviated Name Of A Market Participant In Kr
koscom_mdcsrealtime_equityderivatives_exture_v2_021.an_abbreviated_name_of_a_market_participant_in_kr.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.an_abbreviated_name_of_a_market_participant_in_kr.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.an_abbreviated_name_of_a_market_participant_in_kr.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.an_abbreviated_name_of_a_market_participant_in_kr, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- An Issue Of Which Base Price Is Settled With A Todays Single Price: Y/N to an Issue of which base
-- price is settled with a today's single price.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.an_issue_of_which_base_price_is_settled_with_a_todays_single_price = {}

-- Size: An Issue Of Which Base Price Is Settled With A Todays Single Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.an_issue_of_which_base_price_is_settled_with_a_todays_single_price.size = 1

-- Parse: An Issue Of Which Base Price Is Settled With A Todays Single Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.an_issue_of_which_base_price_is_settled_with_a_todays_single_price.parse = TvbRange.string

-- Display: An Issue Of Which Base Price Is Settled With A Todays Single Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.an_issue_of_which_base_price_is_settled_with_a_todays_single_price.labels = {
  ["Y"] = "An Issue Of Which Base Price Is Settled With A Todays Single Price: Yes (Y)",
  ["N"] = "An Issue Of Which Base Price Is Settled With A Todays Single Price: No (N)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.an_issue_of_which_base_price_is_settled_with_a_todays_single_price.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.an_issue_of_which_base_price_is_settled_with_a_todays_single_price.labels[value] or "An Issue Of Which Base Price Is Settled With A Todays Single Price: Unknown("..value..")"
end

-- Dissect: An Issue Of Which Base Price Is Settled With A Todays Single Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.an_issue_of_which_base_price_is_settled_with_a_todays_single_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.an_issue_of_which_base_price_is_settled_with_a_todays_single_price.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.an_issue_of_which_base_price_is_settled_with_a_todays_single_price.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.an_issue_of_which_base_price_is_settled_with_a_todays_single_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.an_issue_of_which_base_price_is_settled_with_a_todays_single_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- An Obligatory Time Interval To Place An Order: A time interval that a market maker should obey
-- between placing an bid/ask order. Unit: Sec.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.an_obligatory_time_interval_to_place_an_order = {}

-- Size: An Obligatory Time Interval To Place An Order
koscom_mdcsrealtime_equityderivatives_exture_v2_021.an_obligatory_time_interval_to_place_an_order.size = 6

-- Display: An Obligatory Time Interval To Place An Order
koscom_mdcsrealtime_equityderivatives_exture_v2_021.an_obligatory_time_interval_to_place_an_order.display = function(value)
  return "An Obligatory Time Interval To Place An Order: "..value
end

-- Dissect: An Obligatory Time Interval To Place An Order
koscom_mdcsrealtime_equityderivatives_exture_v2_021.an_obligatory_time_interval_to_place_an_order.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.an_obligatory_time_interval_to_place_an_order.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.an_obligatory_time_interval_to_place_an_order, range, value, "An Obligatory Time Interval To Place An Order: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "An Obligatory Time Interval To Place An Order is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.an_obligatory_time_interval_to_place_an_order.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.an_obligatory_time_interval_to_place_an_order, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Announcement Of Estimated Trading Price: Announcement of Estimated Trading Price.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.announcement_of_estimated_trading_price = {}

-- Size: Announcement Of Estimated Trading Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.announcement_of_estimated_trading_price.size = 1

-- Parse: Announcement Of Estimated Trading Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.announcement_of_estimated_trading_price.parse = TvbRange.string

-- Display: Announcement Of Estimated Trading Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.announcement_of_estimated_trading_price.labels = {
  ["Y"] = "Announcement Of Estimated Trading Price: Yes (Y)",
  ["N"] = "Announcement Of Estimated Trading Price: No (N)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.announcement_of_estimated_trading_price.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.announcement_of_estimated_trading_price.labels[value] or "Announcement Of Estimated Trading Price: Unknown("..value..")"
end

-- Dissect: Announcement Of Estimated Trading Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.announcement_of_estimated_trading_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.announcement_of_estimated_trading_price.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.announcement_of_estimated_trading_price.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.announcement_of_estimated_trading_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.announcement_of_estimated_trading_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Appraisal Ratio Of Substitute Price: Appraisal ratio of substitute price.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.appraisal_ratio_of_substitute_price = {}

-- Size: Appraisal Ratio Of Substitute Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.appraisal_ratio_of_substitute_price.size = 13

-- Display: Appraisal Ratio Of Substitute Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.appraisal_ratio_of_substitute_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.appraisal_ratio_of_substitute_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Appraisal Ratio Of Substitute Price: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 6 then
    return "Appraisal Ratio Of Substitute Price: "..text.." (expected 6 places)"
  end

  return "Appraisal Ratio Of Substitute Price: "..text
end

-- Dissect: Appraisal Ratio Of Substitute Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.appraisal_ratio_of_substitute_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.appraisal_ratio_of_substitute_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.appraisal_ratio_of_substitute_price, range, value, "Appraisal Ratio Of Substitute Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Appraisal Ratio Of Substitute Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.appraisal_ratio_of_substitute_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.appraisal_ratio_of_substitute_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Appraised Price: An appraised price is a base price of an Issue of which base price is settled
-- with today's single price, and it determines an upper/lower limit price for its opening price.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.appraised_price = {}

-- Size: Appraised Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.appraised_price.size = 11

-- Display: Appraised Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.appraised_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.appraised_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Appraised Price: No Value"
  end

  return "Appraised Price: "..text
end

-- Dissect: Appraised Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.appraised_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.appraised_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.appraised_price, range, value, "Appraised Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Appraised Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.appraised_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.appraised_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Average Convexity: Average convexity across the index constituents (16 ASCII digits with 6
-- implied decimal places).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_convexity = {}

-- Size: Average Convexity
koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_convexity.size = 16

-- Display: Average Convexity
koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_convexity.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_convexity.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Average Convexity: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 6 then
    return "Average Convexity: "..text.." (expected 6 places)"
  end

  return "Average Convexity: "..text
end

-- Dissect: Average Convexity
koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_convexity.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_convexity.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.average_convexity, range, value, "Average Convexity: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Average Convexity is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_convexity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.average_convexity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Average Coupon Price: Average coupon price (16 ASCII digits with 6 implied decimal places).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_coupon_price = {}

-- Size: Average Coupon Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_coupon_price.size = 16

-- Display: Average Coupon Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_coupon_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_coupon_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Average Coupon Price: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 6 then
    return "Average Coupon Price: "..text.." (expected 6 places)"
  end

  return "Average Coupon Price: "..text
end

-- Dissect: Average Coupon Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_coupon_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_coupon_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.average_coupon_price, range, value, "Average Coupon Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Average Coupon Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_coupon_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.average_coupon_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Average Current Yield: Average current yield (16 ASCII digits with 6 implied decimal places).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_current_yield = {}

-- Size: Average Current Yield
koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_current_yield.size = 16

-- Display: Average Current Yield
koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_current_yield.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_current_yield.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Average Current Yield: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 6 then
    return "Average Current Yield: "..text.." (expected 6 places)"
  end

  return "Average Current Yield: "..text
end

-- Dissect: Average Current Yield
koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_current_yield.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_current_yield.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.average_current_yield, range, value, "Average Current Yield: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Average Current Yield is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_current_yield.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.average_current_yield, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Average Duration: Average duration across the index constituents (16 ASCII digits with 6 implied
-- decimal places).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_duration = {}

-- Size: Average Duration
koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_duration.size = 16

-- Display: Average Duration
koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_duration.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_duration.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Average Duration: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 6 then
    return "Average Duration: "..text.." (expected 6 places)"
  end

  return "Average Duration: "..text
end

-- Dissect: Average Duration
koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_duration.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_duration.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.average_duration, range, value, "Average Duration: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Average Duration is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_duration.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.average_duration, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Average Forward Ytm: Average forward yield to maturity (7 ASCII digits with 3 implied decimal
-- places). Unit: percent.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_forward_ytm = {}

-- Size: Average Forward Ytm
koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_forward_ytm.size = 7

-- Display: Average Forward Ytm
koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_forward_ytm.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_forward_ytm.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Average Forward Ytm: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 3 then
    return "Average Forward Ytm: "..text.." (expected 3 places)"
  end

  return "Average Forward Ytm: "..text
end

-- Dissect: Average Forward Ytm
koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_forward_ytm.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_forward_ytm.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.average_forward_ytm, range, value, "Average Forward Ytm: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Average Forward Ytm is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_forward_ytm.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.average_forward_ytm, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Average Remaining Maturity Price: Average remaining maturity (16 ASCII digits with 6 implied
-- decimal places). Unit: year.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_remaining_maturity_price = {}

-- Size: Average Remaining Maturity Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_remaining_maturity_price.size = 16

-- Display: Average Remaining Maturity Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_remaining_maturity_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_remaining_maturity_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Average Remaining Maturity Price: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 6 then
    return "Average Remaining Maturity Price: "..text.." (expected 6 places)"
  end

  return "Average Remaining Maturity Price: "..text
end

-- Dissect: Average Remaining Maturity Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_remaining_maturity_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_remaining_maturity_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.average_remaining_maturity_price, range, value, "Average Remaining Maturity Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Average Remaining Maturity Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_remaining_maturity_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.average_remaining_maturity_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Average Spread: Magnitude of the average spread (16 ASCII digits with 6 implied decimal places).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_spread = {}

-- Size: Average Spread
koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_spread.size = 16

-- Display: Average Spread
koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_spread.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_spread.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Average Spread: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 6 then
    return "Average Spread: "..text.." (expected 6 places)"
  end

  return "Average Spread: "..text
end

-- Dissect: Average Spread
koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_spread.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_spread.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.average_spread, range, value, "Average Spread: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Average Spread is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_spread.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.average_spread, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Average Spread Sign: Sign of the average spread. '+' ascended, ' ' unchanged, '-' declined.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_spread_sign = {}

-- Size: Average Spread Sign
koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_spread_sign.size = 1

-- Parse: Average Spread Sign
koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_spread_sign.parse = TvbRange.string

-- Display: Average Spread Sign
koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_spread_sign.display = function(value)
  if value == "+" then
    return "Average Spread Sign: Ascended (+)"
  end
  if value == " " then
    return "Average Spread Sign: Unchanged (<whitespace>)"
  end
  if value == "-" then
    return "Average Spread Sign: Declined (-)"
  end

  return "Average Spread Sign: Unknown("..value..")"
end

-- Dissect: Average Spread Sign
koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_spread_sign.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_spread_sign.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_spread_sign.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_spread_sign.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.average_spread_sign, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Average Yld: Average yield across the index constituents (16 ASCII digits with 6 implied decimal
-- places). Unit: percent.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_yld = {}

-- Size: Average Yld
koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_yld.size = 16

-- Display: Average Yld
koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_yld.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_yld.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Average Yld: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 6 then
    return "Average Yld: "..text.." (expected 6 places)"
  end

  return "Average Yld: "..text
end

-- Dissect: Average Yld
koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_yld.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_yld.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.average_yld, range, value, "Average Yld: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Average Yld is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_yld.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.average_yld, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Average Ytm: Average yield to maturity (7 ASCII digits with 3 implied decimal places). Unit:
-- percent.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_ytm = {}

-- Size: Average Ytm
koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_ytm.size = 7

-- Display: Average Ytm
koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_ytm.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_ytm.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Average Ytm: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 3 then
    return "Average Ytm: "..text.." (expected 3 places)"
  end

  return "Average Ytm: "..text
end

-- Dissect: Average Ytm
koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_ytm.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_ytm.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.average_ytm, range, value, "Average Ytm: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Average Ytm is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_ytm.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.average_ytm, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Baby Bonds Type Code: Baby Bonds Type Code.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.baby_bonds_type_code = {}

-- Size: Baby Bonds Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.baby_bonds_type_code.size = 3

-- Display: Baby Bonds Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.baby_bonds_type_code.labels = {
  ["L11"] = "Baby Bonds Type Code: Seoul Metropolitan City Subway Current Month Contract (L11)",
  ["L12"] = "Baby Bonds Type Code: Seoul Metropolitan City Subway Previous Month Contract (L12)",
  ["L31"] = "Baby Bonds Type Code: Municipal Subway Current Month Contract (L31)",
  ["L32"] = "Baby Bonds Type Code: Municipal Subway Previous Month Contract (L32)",
  ["L41"] = "Baby Bonds Type Code: Provincial Development Bond Current Month Contract (L41)",
  ["L42"] = "Baby Bonds Type Code: Provincial Development Bond Previous Month Contract (L42)",
  ["L51"] = "Baby Bonds Type Code: Provincial Development Bond I Current Month Contract Coupon Rate 1 Point 5 Percent (L51)",
  ["L52"] = "Baby Bonds Type Code: Provincial Development Bond I Previous Month Contract Coupon Rate 1 Point 5 Percent (L52)",
  ["L61"] = "Baby Bonds Type Code: Municipal Subway Current Month Contract Coupon Rate 1 Point 5 Percent (L61)",
  ["L62"] = "Baby Bonds Type Code: Municipal Subway Previous Month Contract Coupon Rate 1 Point 5 Percent (L62)",
  ["L71"] = "Baby Bonds Type Code: Provincial Development Bond Current Month Contract Coupon Rate 1 Point 25 Percent (L71)",
  ["L72"] = "Baby Bonds Type Code: Provincial Development Bond Previous Month Contract Coupon Rate 1 Point 25 Percent (L72)",
  ["L81"] = "Baby Bonds Type Code: Provincial Development I Spot Month Contract (L81)",
  ["L82"] = "Baby Bonds Type Code: Provincial Development I Previous Month Contract (L82)",
  ["L91"] = "Baby Bonds Type Code: Provincial Development Spot Month Contract (L91)",
  ["L92"] = "Baby Bonds Type Code: Provincial Development Previous Month Contract (L92)",
  ["N11"] = "Baby Bonds Type Code: Korea National Housing Bond Current Month Contract (N11)",
  ["N12"] = "Baby Bonds Type Code: Korea National Housing Bond Previous Month Contract (N12)",
  ["N21"] = "Baby Bonds Type Code: Korea National Housing Bond 75 Current Month Contract Coupon Rate 1 Point 75 Percent (N21)",
  ["N22"] = "Baby Bonds Type Code: Korea National Housing Bond 75 Previous Month Contract Coupon Rate 1 Point 75 Percent (N22)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.baby_bonds_type_code.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.baby_bonds_type_code.labels[value] or "Baby Bonds Type Code: Unknown("..value..")"
end

-- Dissect: Baby Bonds Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.baby_bonds_type_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.baby_bonds_type_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.baby_bonds_type_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.baby_bonds_type_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Back Door Listing: Y/N to Back-door Listing.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.back_door_listing = {}

-- Size: Back Door Listing
koscom_mdcsrealtime_equityderivatives_exture_v2_021.back_door_listing.size = 1

-- Parse: Back Door Listing
koscom_mdcsrealtime_equityderivatives_exture_v2_021.back_door_listing.parse = TvbRange.string

-- Display: Back Door Listing
koscom_mdcsrealtime_equityderivatives_exture_v2_021.back_door_listing.labels = {
  ["Y"] = "Back Door Listing: Yes (Y)",
  ["N"] = "Back Door Listing: No (N)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.back_door_listing.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.back_door_listing.labels[value] or "Back Door Listing: Unknown("..value..")"
end

-- Dissect: Back Door Listing
koscom_mdcsrealtime_equityderivatives_exture_v2_021.back_door_listing.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.back_door_listing.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.back_door_listing.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.back_door_listing.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.back_door_listing, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Base Date: Base date for the index calculation in YYYYMMDD format.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.base_date = {}

-- Size: Base Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.base_date.size = 8

-- Display: Base Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.base_date.display = function(value)
  if #value < 8 then
    return "Base Date: "..value
  end

  return "Base Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Base Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.base_date.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.base_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.base_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.base_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Base Price: A base price of a day. A base price to calculate a upper/lower price.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.base_price = {}

-- Size: Base Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.base_price.size = 11

-- Display: Base Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.base_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.base_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Base Price: No Value"
  end

  return "Base Price: "..text
end

-- Dissect: Base Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.base_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.base_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.base_price, range, value, "Base Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Base Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.base_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.base_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Base Price Change: Y/N to change of base price due to par-value change or increase of capital.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.base_price_change = {}

-- Size: Base Price Change
koscom_mdcsrealtime_equityderivatives_exture_v2_021.base_price_change.size = 1

-- Parse: Base Price Change
koscom_mdcsrealtime_equityderivatives_exture_v2_021.base_price_change.parse = TvbRange.string

-- Display: Base Price Change
koscom_mdcsrealtime_equityderivatives_exture_v2_021.base_price_change.labels = {
  ["Y"] = "Base Price Change: Yes (Y)",
  ["N"] = "Base Price Change: No (N)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.base_price_change.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.base_price_change.labels[value] or "Base Price Change: Unknown("..value..")"
end

-- Dissect: Base Price Change
koscom_mdcsrealtime_equityderivatives_exture_v2_021.base_price_change.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.base_price_change.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.base_price_change.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.base_price_change.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.base_price_change, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Base Time: Base time for the index calculation in HHMMSS format.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.base_time = {}

-- Size: Base Time
koscom_mdcsrealtime_equityderivatives_exture_v2_021.base_time.size = 6

-- Parse: Base Time
koscom_mdcsrealtime_equityderivatives_exture_v2_021.base_time.parse = TvbRange.string

-- Display: Base Time
koscom_mdcsrealtime_equityderivatives_exture_v2_021.base_time.display = function(value)
  if #value < 6 then
    return "Base Time: "..value
  end

  return "Base Time: "..value:sub(1, 2)..":"..value:sub(3, 4)..":"..value:sub(5, 6)
end

-- Dissect: Base Time
koscom_mdcsrealtime_equityderivatives_exture_v2_021.base_time.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.base_time.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.base_time.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.base_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.base_time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Basis Price: Basis price of the constituent (10 ASCII digits with 2 implied decimal places).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.basis_price = {}

-- Size: Basis Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.basis_price.size = 10

-- Display: Basis Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.basis_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.basis_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Basis Price: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 2 then
    return "Basis Price: "..text.." (expected 2 places)"
  end

  return "Basis Price: "..text
end

-- Dissect: Basis Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.basis_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.basis_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.basis_price, range, value, "Basis Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Basis Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.basis_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.basis_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Basket Trading In The Pre Opening Market: Basket Trading in the Pre-opening Market.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.basket_trading_in_the_pre_opening_market = {}

-- Size: Basket Trading In The Pre Opening Market
koscom_mdcsrealtime_equityderivatives_exture_v2_021.basket_trading_in_the_pre_opening_market.size = 1

-- Parse: Basket Trading In The Pre Opening Market
koscom_mdcsrealtime_equityderivatives_exture_v2_021.basket_trading_in_the_pre_opening_market.parse = TvbRange.string

-- Display: Basket Trading In The Pre Opening Market
koscom_mdcsrealtime_equityderivatives_exture_v2_021.basket_trading_in_the_pre_opening_market.labels = {
  ["Y"] = "Basket Trading In The Pre Opening Market: Yes (Y)",
  ["N"] = "Basket Trading In The Pre Opening Market: No (N)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.basket_trading_in_the_pre_opening_market.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.basket_trading_in_the_pre_opening_market.labels[value] or "Basket Trading In The Pre Opening Market: Unknown("..value..")"
end

-- Dissect: Basket Trading In The Pre Opening Market
koscom_mdcsrealtime_equityderivatives_exture_v2_021.basket_trading_in_the_pre_opening_market.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.basket_trading_in_the_pre_opening_market.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.basket_trading_in_the_pre_opening_market.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.basket_trading_in_the_pre_opening_market.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.basket_trading_in_the_pre_opening_market, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Best Favorable Order Permission Type Code: Bitwise opration 1: FAS (Fill And Stay) 2: FOK (Fill
-- Or Kill) 4: FAK (Fill And Kill) 8: GTS (Good for the Session) 16: GTC (Good Till Cancel) 32: GTD
-- (Good Till Date).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.best_favorable_order_permission_type_code = {}

-- Size: Best Favorable Order Permission Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.best_favorable_order_permission_type_code.size = 5

-- Display: Best Favorable Order Permission Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.best_favorable_order_permission_type_code.display = function(value)
  return "Best Favorable Order Permission Type Code: "..value
end

-- Dissect: Best Favorable Order Permission Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.best_favorable_order_permission_type_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.best_favorable_order_permission_type_code.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.best_favorable_order_permission_type_code, range, value, "Best Favorable Order Permission Type Code: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Best Favorable Order Permission Type Code is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.best_favorable_order_permission_type_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.best_favorable_order_permission_type_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Ask Spread Unit Code: R: Price Ratio Y: Yield Ratio T: Tick.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.bid_ask_spread_unit_code = {}

-- Size: Bid Ask Spread Unit Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.bid_ask_spread_unit_code.size = 1

-- Parse: Bid Ask Spread Unit Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.bid_ask_spread_unit_code.parse = TvbRange.string

-- Display: Bid Ask Spread Unit Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.bid_ask_spread_unit_code.labels = {
  ["R"] = "Bid Ask Spread Unit Code: Price Ratio (R)",
  ["Y"] = "Bid Ask Spread Unit Code: Yield Ratio (Y)",
  ["T"] = "Bid Ask Spread Unit Code: Tick (T)",
  ["A"] = "Bid Ask Spread Unit Code: Absolute Value (A)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.bid_ask_spread_unit_code.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.bid_ask_spread_unit_code.labels[value] or "Bid Ask Spread Unit Code: Unknown("..value..")"
end

-- Dissect: Bid Ask Spread Unit Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.bid_ask_spread_unit_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.bid_ask_spread_unit_code.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.bid_ask_spread_unit_code.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.bid_ask_spread_unit_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.bid_ask_spread_unit_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Block Trading In The Pre Opening Market: Block Trading in the Pre-opening Market.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.block_trading_in_the_pre_opening_market = {}

-- Size: Block Trading In The Pre Opening Market
koscom_mdcsrealtime_equityderivatives_exture_v2_021.block_trading_in_the_pre_opening_market.size = 1

-- Parse: Block Trading In The Pre Opening Market
koscom_mdcsrealtime_equityderivatives_exture_v2_021.block_trading_in_the_pre_opening_market.parse = TvbRange.string

-- Display: Block Trading In The Pre Opening Market
koscom_mdcsrealtime_equityderivatives_exture_v2_021.block_trading_in_the_pre_opening_market.labels = {
  ["Y"] = "Block Trading In The Pre Opening Market: Yes (Y)",
  ["N"] = "Block Trading In The Pre Opening Market: No (N)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.block_trading_in_the_pre_opening_market.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.block_trading_in_the_pre_opening_market.labels[value] or "Block Trading In The Pre Opening Market: Unknown("..value..")"
end

-- Dissect: Block Trading In The Pre Opening Market
koscom_mdcsrealtime_equityderivatives_exture_v2_021.block_trading_in_the_pre_opening_market.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.block_trading_in_the_pre_opening_market.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.block_trading_in_the_pre_opening_market.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.block_trading_in_the_pre_opening_market.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.block_trading_in_the_pre_opening_market, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Board Id: The Board ID refers to each Board in which an issue is traded under different trading
-- schedules and rules. Individual issue can be traded on more than two Boards under each Board's
-- schedule and with d.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.board_id = {}

-- Size: Board Id
koscom_mdcsrealtime_equityderivatives_exture_v2_021.board_id.size = 2

-- Display: Board Id
koscom_mdcsrealtime_equityderivatives_exture_v2_021.board_id.labels = {
  ["G1"] = "Board Id: Regular Session (G1)",
  ["G2"] = "Board Id: Closing Price Trade In Pre Off Hours Session (G2)",
  ["G3"] = "Board Id: Closing Price Trade In Post Off Hours Session (G3)",
  ["G4"] = "Board Id: After Market (G4)",
  ["G5"] = "Board Id: One Way Auction Trade In Pre Off Hours Session (G5)",
  ["G7"] = "Board Id: Regular Buy In (G7)",
  ["G8"] = "Board Id: Same Day Buy In (G8)",
  ["I1"] = "Board Id: A Blox Trade In Regular Session (I1)",
  ["I2"] = "Board Id: A Blox Trade In Pre Off Hours Session (I2)",
  ["B1"] = "Board Id: K Blox Trade In Regular Session (B1)",
  ["B2"] = "Board Id: K Blox Trade In Pre Off Hours Session (B2)",
  ["B3"] = "Board Id: K Blox Trade In Post Off Hours Session (B3)",
  ["K1"] = "Board Id: Basket Trade In Regular Session (K1)",
  ["K2"] = "Board Id: Basket Trade In Pre Off Hours Session (K2)",
  ["K3"] = "Board Id: Basket Trade In Post Off Hours Session (K3)",
  ["N1"] = "Board Id: Negotiated Block Trade In Regular Session (N1)",
  ["N2"] = "Board Id: Negotiated Block Trade In Pre Off Hours Session (N2)",
  ["N3"] = "Board Id: Negotiated Block Trade In Post Off Hours Session (N3)",
  ["E1"] = "Board Id: Efp Trade In Regular Session (E1)",
  ["F1"] = "Board Id: Flex Trade In Regular Session (F1)",
  ["S1"] = "Board Id: Report Trading In Regular Session (S1)",
  ["SA"] = "Board Id: Ktb Financial Report Trading In Regular Session (SA)",
  ["SB"] = "Board Id: Government Repo Trade In Regular Session (SB)",
  ["WS"] = "Board Id: Wit Report Trading In Regular Session (WS)",
  ["R1"] = "Board Id: Rfq Trade In Regular Session (R1)",
  ["G6"] = "Board Id: One Way Auction Trade (G6)",
  ["AL"] = "Board Id: All Boards (AL)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.board_id.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.board_id.labels[value] or "Board Id: Unknown("..value..")"
end

-- Dissect: Board Id
koscom_mdcsrealtime_equityderivatives_exture_v2_021.board_id.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.board_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.board_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.board_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bond Category Code: Category code.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_category_code = {}

-- Size: Bond Category Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_category_code.size = 6

-- Display: Bond Category Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_category_code.labels = {
  ["0"] = "Bond Category Code: Non Categorized Bond (0)",
  ["111100"] = "Bond Category Code: Korea Treasury Bond (111100)",
  ["111200"] = "Bond Category Code: Korea National Housing I (111200)",
  ["111300"] = "Bond Category Code: Korea National Housing Ii (111300)",
  ["111350"] = "Bond Category Code: Korea National Housing Iii (111350)",
  ["111400"] = "Bond Category Code: Grain Bond (111400)",
  ["111500"] = "Bond Category Code: Foreign Exchange Stabilization Bond (111500)",
  ["111600"] = "Bond Category Code: Treasury Bond Bill (111600)",
  ["111700"] = "Bond Category Code: Ex Bond To Compensate Public Land (111700)",
  ["111800"] = "Bond Category Code: Railway Bond To Compensate Public Land (111800)",
  ["111900"] = "Bond Category Code: Other Government Bond (111900)",
  ["112100"] = "Bond Category Code: Seoul Metropolitan City Subway (112100)",
  ["112310"] = "Bond Category Code: Daejeon Metropolitan City Subway (112310)",
  ["112320"] = "Bond Category Code: Incheon Metropolitan City Subway (112320)",
  ["112330"] = "Bond Category Code: Gwangju Metropolitan City Subway (112330)",
  ["112340"] = "Bond Category Code: Daegu Metropolitan City Subway (112340)",
  ["112350"] = "Bond Category Code: Busan Metropolitan City Subway (112350)",
  ["112360"] = "Bond Category Code: Jeonnam Gwangju Metropolitan City Subway (112360)",
  ["112501"] = "Bond Category Code: Daejeon Provincial Development (112501)",
  ["112503"] = "Bond Category Code: Incheon Provincial Development (112503)",
  ["112505"] = "Bond Category Code: Gwangju Provincial Development (112505)",
  ["112507"] = "Bond Category Code: Busan Provincial Development (112507)",
  ["112509"] = "Bond Category Code: Daegu Provincial Development (112509)",
  ["112511"] = "Bond Category Code: Ulsan Provincial Development (112511)",
  ["112551"] = "Bond Category Code: Gangwon Provincial Development (112551)",
  ["112553"] = "Bond Category Code: Chungnam Provincial Development (112553)",
  ["112555"] = "Bond Category Code: Chungbuk Provincial Development (112555)",
  ["112557"] = "Bond Category Code: Gyeonggi Provincial Development (112557)",
  ["112559"] = "Bond Category Code: Jeonbuk Provincial Development (112559)",
  ["112561"] = "Bond Category Code: Jeonnam Provincial Development (112561)",
  ["112563"] = "Bond Category Code: Gyeongbuk Provincial Development (112563)",
  ["112565"] = "Bond Category Code: Gyeongnam Provincial Development (112565)",
  ["112567"] = "Bond Category Code: Jeju Provincial Development (112567)",
  ["112569"] = "Bond Category Code: Seoul Provincial Development (112569)",
  ["112571"] = "Bond Category Code: Changwon Provincial Development (112571)",
  ["112573"] = "Bond Category Code: Sejong Provincial Development (112573)",
  ["112575"] = "Bond Category Code: Jeonnam Gwangju Provincial Development (112575)",
  ["112700"] = "Bond Category Code: Public Offered Municipal Bond (112700)",
  ["112900"] = "Bond Category Code: Other Municipal Bond (112900)",
  ["113100"] = "Bond Category Code: Msb (113100)",
  ["113312"] = "Bond Category Code: Special Bank Bond (113312)",
  ["113501"] = "Bond Category Code: Kepco Bond (113501)",
  ["113503"] = "Bond Category Code: Seoul Metro Bond (113503)",
  ["113505"] = "Bond Category Code: Kt Bond (113505)",
  ["113507"] = "Bond Category Code: Land Development Bond (113507)",
  ["113509"] = "Bond Category Code: Korea Expressway Corp Expressway Development (113509)",
  ["113511"] = "Bond Category Code: Korea National Housing Corp Bond (113511)",
  ["113513"] = "Bond Category Code: Kamco Bond (113513)",
  ["113515"] = "Bond Category Code: Deposit Insurance Fund (113515)",
  ["113519"] = "Bond Category Code: Busan Traffic Bond (113519)",
  ["113520"] = "Bond Category Code: Land And Housing Bond (113520)",
  ["113590"] = "Bond Category Code: Other Non Financial Special Bond (113590)",
  ["113600"] = "Bond Category Code: Local Public Company Bond 113600 (113600)",
  ["116100"] = "Bond Category Code: Average Corporate Bond (116100)",
  ["116210"] = "Bond Category Code: Average Bank Bond (116210)",
  ["116220"] = "Bond Category Code: Card Bond (116220)",
  ["116230"] = "Bond Category Code: Lease Bond (116230)",
  ["116240"] = "Bond Category Code: Merchant Bank Bond (116240)",
  ["116250"] = "Bond Category Code: Installment Bond (116250)",
  ["116260"] = "Bond Category Code: Securities Bond (116260)",
  ["116290"] = "Bond Category Code: Other Financial Bond (116290)",
  ["116300"] = "Bond Category Code: Local Public Company Bond 116300 (116300)",
  ["116510"] = "Bond Category Code: Convertible Bond (116510)",
  ["116520"] = "Bond Category Code: Bond With Warrant (116520)",
  ["116530"] = "Bond Category Code: Exchangeable Bond (116530)",
  ["116540"] = "Bond Category Code: Participation Bond (116540)",
  ["116600"] = "Bond Category Code: Els Elb (116600)",
  ["116700"] = "Bond Category Code: Dls Dlb (116700)",
  ["130000"] = "Bond Category Code: Foreign Bond (130000)",
  ["310000"] = "Bond Category Code: Usd Denominated Bond (310000)",
  ["320000"] = "Bond Category Code: Jpy Denominated Bond (320000)",
  ["330000"] = "Bond Category Code: Euro Denominated Bond (330000)",
  ["411000"] = "Bond Category Code: Ktb Strip (411000)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_category_code.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_category_code.labels[value] or "Bond Category Code: Unknown("..value..")"
end

-- Dissect: Bond Category Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_category_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_category_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_category_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.bond_category_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bond Guaranteed Type Code: Bond_Guaranteed Type Code 1:Guaranteed 2:Partial Guaranteed
-- 3:Collateral-backed 4:Non-Guaranteed 5:Government Guaranteed 6:Covered Bond.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_guaranteed_type_code = {}

-- Size: Bond Guaranteed Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_guaranteed_type_code.size = 1

-- Display: Bond Guaranteed Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_guaranteed_type_code.display = function(value)
  if value == "1" then
    return "Bond Guaranteed Type Code: Guaranteed (1)"
  end
  if value == "2" then
    return "Bond Guaranteed Type Code: Partial Guaranteed (2)"
  end
  if value == "3" then
    return "Bond Guaranteed Type Code: Collateral Backed (3)"
  end
  if value == "4" then
    return "Bond Guaranteed Type Code: Non Guaranteed (4)"
  end
  if value == "5" then
    return "Bond Guaranteed Type Code: Government Guaranteed (5)"
  end
  if value == "6" then
    return "Bond Guaranteed Type Code: Covered Bond (6)"
  end
  if value == " " then
    return "Bond Guaranteed Type Code: No Value (<whitespace>)"
  end

  return "Bond Guaranteed Type Code: Unknown("..value..")"
end

-- Dissect: Bond Guaranteed Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_guaranteed_type_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_guaranteed_type_code.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_guaranteed_type_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.bond_guaranteed_type_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bond Index Id: Bond index identifier. Examples: BGG01T (KTB Index), BGG03T (KTB 10Y Index).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_index_id = {}

-- Size: Bond Index Id
koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_index_id.size = 6

-- Display: Bond Index Id
koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_index_id.labels = {
  ["BGG01T"] = "Bond Index Id: Ktb Index (BGG01T)",
  ["BGG03T"] = "Bond Index Id: Ktb 10y Index (BGG03T)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_index_id.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_index_id.labels[value] or "Bond Index Id: Unknown("..value..")"
end

-- Dissect: Bond Index Id
koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_index_id.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_index_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_index_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.bond_index_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bond Issuance Rate: Issuance rate of Bond.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_issuance_rate = {}

-- Size: Bond Issuance Rate
koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_issuance_rate.size = 13

-- Display: Bond Issuance Rate
koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_issuance_rate.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_issuance_rate.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Bond Issuance Rate: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 6 then
    return "Bond Issuance Rate: "..text.." (expected 6 places)"
  end

  return "Bond Issuance Rate: "..text
end

-- Dissect: Bond Issuance Rate
koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_issuance_rate.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_issuance_rate.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.bond_issuance_rate, range, value, "Bond Issuance Rate: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Bond Issuance Rate is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_issuance_rate.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.bond_issuance_rate, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bond Listing Type Code: Listing type code D:Delisted E: Others I: Pre-Issue N: Not Listed
-- Y:Listed.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_listing_type_code = {}

-- Size: Bond Listing Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_listing_type_code.size = 1

-- Parse: Bond Listing Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_listing_type_code.parse = TvbRange.string

-- Display: Bond Listing Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_listing_type_code.labels = {
  ["D"] = "Bond Listing Type Code: Delisted (D)",
  ["E"] = "Bond Listing Type Code: Others (E)",
  ["I"] = "Bond Listing Type Code: Pre Issue (I)",
  ["N"] = "Bond Listing Type Code: Not Listed (N)",
  ["Y"] = "Bond Listing Type Code: Listed (Y)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_listing_type_code.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_listing_type_code.labels[value] or "Bond Listing Type Code: Unknown("..value..")"
end

-- Dissect: Bond Listing Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_listing_type_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_listing_type_code.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_listing_type_code.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_listing_type_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.bond_listing_type_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bps: Book-value Per Share.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.bps = {}

-- Size: Bps
koscom_mdcsrealtime_equityderivatives_exture_v2_021.bps.size = 22

-- Display: Bps
koscom_mdcsrealtime_equityderivatives_exture_v2_021.bps.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.bps.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Bps: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 3 then
    return "Bps: "..text.." (expected 3 places)"
  end

  return "Bps: "..text
end

-- Dissect: Bps
koscom_mdcsrealtime_equityderivatives_exture_v2_021.bps.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.bps.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.bps, range, value, "Bps: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Bps is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.bps.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.bps, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bps Calculation: BPS Calculation.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.bps_calculation = {}

-- Size: Bps Calculation
koscom_mdcsrealtime_equityderivatives_exture_v2_021.bps_calculation.size = 1

-- Display: Bps Calculation
koscom_mdcsrealtime_equityderivatives_exture_v2_021.bps_calculation.labels = {
  ["Y"] = "Bps Calculation: Yes (Y)",
  ["N"] = "Bps Calculation: No (N)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.bps_calculation.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.bps_calculation.labels[value] or "Bps Calculation: Unknown("..value..")"
end

-- Dissect: Bps Calculation
koscom_mdcsrealtime_equityderivatives_exture_v2_021.bps_calculation.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.bps_calculation.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.bps_calculation.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Bps Calculation: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.bps_calculation, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Business Date: Business Date.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.business_date = {}

-- Size: Business Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.business_date.size = 8

-- Display: Business Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.business_date.display = function(value)
  if #value < 8 then
    return "Business Date: "..value
  end

  return "Business Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Business Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.business_date.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.business_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.business_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.business_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Buying Volume Block Trading In Off Hours Session: An amount of treasury stock that a company
-- plans to buy during off-hours session.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.buying_volume_block_trading_in_off_hours_session = {}

-- Size: Buying Volume Block Trading In Off Hours Session
koscom_mdcsrealtime_equityderivatives_exture_v2_021.buying_volume_block_trading_in_off_hours_session.size = 12

-- Display: Buying Volume Block Trading In Off Hours Session
koscom_mdcsrealtime_equityderivatives_exture_v2_021.buying_volume_block_trading_in_off_hours_session.display = function(value)
  return "Buying Volume Block Trading In Off Hours Session: "..value
end

-- Dissect: Buying Volume Block Trading In Off Hours Session
koscom_mdcsrealtime_equityderivatives_exture_v2_021.buying_volume_block_trading_in_off_hours_session.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.buying_volume_block_trading_in_off_hours_session.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.buying_volume_block_trading_in_off_hours_session, range, value, "Buying Volume Block Trading In Off Hours Session: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Buying Volume Block Trading In Off Hours Session is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.buying_volume_block_trading_in_off_hours_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.buying_volume_block_trading_in_off_hours_session, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Buying Volume Open Single Price Session: An amount of treasury stock that a company plans to buy
-- during the opening single price session.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.buying_volume_open_single_price_session = {}

-- Size: Buying Volume Open Single Price Session
koscom_mdcsrealtime_equityderivatives_exture_v2_021.buying_volume_open_single_price_session.size = 12

-- Display: Buying Volume Open Single Price Session
koscom_mdcsrealtime_equityderivatives_exture_v2_021.buying_volume_open_single_price_session.display = function(value)
  return "Buying Volume Open Single Price Session: "..value
end

-- Dissect: Buying Volume Open Single Price Session
koscom_mdcsrealtime_equityderivatives_exture_v2_021.buying_volume_open_single_price_session.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.buying_volume_open_single_price_session.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.buying_volume_open_single_price_session, range, value, "Buying Volume Open Single Price Session: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Buying Volume Open Single Price Session is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.buying_volume_open_single_price_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.buying_volume_open_single_price_session, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Buying Volume Regular Session: An amount of treasury stock that a company plans to buy during the
-- regular session.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.buying_volume_regular_session = {}

-- Size: Buying Volume Regular Session
koscom_mdcsrealtime_equityderivatives_exture_v2_021.buying_volume_regular_session.size = 12

-- Display: Buying Volume Regular Session
koscom_mdcsrealtime_equityderivatives_exture_v2_021.buying_volume_regular_session.display = function(value)
  return "Buying Volume Regular Session: "..value
end

-- Dissect: Buying Volume Regular Session
koscom_mdcsrealtime_equityderivatives_exture_v2_021.buying_volume_regular_session.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.buying_volume_regular_session.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.buying_volume_regular_session, range, value, "Buying Volume Regular Session: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Buying Volume Regular Session is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.buying_volume_regular_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.buying_volume_regular_session, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Calculating Date: Calculation date in YYYYMMDD format.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.calculating_date = {}

-- Size: Calculating Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.calculating_date.size = 8

-- Display: Calculating Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.calculating_date.display = function(value)
  if #value < 8 then
    return "Calculating Date: "..value
  end

  return "Calculating Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Calculating Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.calculating_date.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.calculating_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.calculating_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.calculating_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Calculating Time: Calculation time in HHMMSS plus two trailing spaces.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.calculating_time = {}

-- Size: Calculating Time
koscom_mdcsrealtime_equityderivatives_exture_v2_021.calculating_time.size = 8

-- Display: Calculating Time
koscom_mdcsrealtime_equityderivatives_exture_v2_021.calculating_time.display = function(value)
  if #value < 6 then
    return "Calculating Time: "..value
  end

  return "Calculating Time: "..value:sub(1, 2)..":"..value:sub(3, 4)..":"..value:sub(5, 6)
end

-- Dissect: Calculating Time
koscom_mdcsrealtime_equityderivatives_exture_v2_021.calculating_time.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.calculating_time.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.calculating_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.calculating_time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Calculation Of Redemption Price End Date: Calculation of Redemption Price_End Date.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.calculation_of_redemption_price_end_date = {}

-- Size: Calculation Of Redemption Price End Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.calculation_of_redemption_price_end_date.size = 8

-- Display: Calculation Of Redemption Price End Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.calculation_of_redemption_price_end_date.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Calculation Of Redemption Price End Date: No Value"
  end

  if #value < 8 then
    return "Calculation Of Redemption Price End Date: "..value
  end

  return "Calculation Of Redemption Price End Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Calculation Of Redemption Price End Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.calculation_of_redemption_price_end_date.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.calculation_of_redemption_price_end_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.calculation_of_redemption_price_end_date.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Calculation Of Redemption Price End Date: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.calculation_of_redemption_price_end_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Calculation Of Redemption Price Start Date: Calculation of Redemption Price_Start Date.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.calculation_of_redemption_price_start_date = {}

-- Size: Calculation Of Redemption Price Start Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.calculation_of_redemption_price_start_date.size = 8

-- Display: Calculation Of Redemption Price Start Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.calculation_of_redemption_price_start_date.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Calculation Of Redemption Price Start Date: No Value"
  end

  if #value < 8 then
    return "Calculation Of Redemption Price Start Date: "..value
  end

  return "Calculation Of Redemption Price Start Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Calculation Of Redemption Price Start Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.calculation_of_redemption_price_start_date.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.calculation_of_redemption_price_start_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.calculation_of_redemption_price_start_date.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Calculation Of Redemption Price Start Date: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.calculation_of_redemption_price_start_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Calculation Time: Index calculation time as HHMMSS, or a session code.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.calculation_time = {}

-- Size: Calculation Time
koscom_mdcsrealtime_equityderivatives_exture_v2_021.calculation_time.size = 6

-- Parse: Calculation Time
koscom_mdcsrealtime_equityderivatives_exture_v2_021.calculation_time.parse = TvbRange.string

-- Display: Calculation Time
koscom_mdcsrealtime_equityderivatives_exture_v2_021.calculation_time.labels = {
  ["PREJJJ"] = "Calculation Time: Pre-Opening (PREJJJ)",
  ["JUNJJJ"] = "Calculation Time: Market Close (JUNJJJ)",
  ["EXTJJJ"] = "Calculation Time: Off-Hours Close (EXTJJJ)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.calculation_time.display = function(value)
  local label = koscom_mdcsrealtime_equityderivatives_exture_v2_021.calculation_time.labels[value]
  if label then
    return label
  end

  if #value < 6 then
    return "Calculation Time: "..value
  end

  return "Calculation Time: "..value:sub(1, 2)..":"..value:sub(3, 4)..":"..value:sub(5, 6)
end

-- Dissect: Calculation Time
koscom_mdcsrealtime_equityderivatives_exture_v2_021.calculation_time.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.calculation_time.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.calculation_time.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.calculation_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.calculation_time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Call Re Investment Index Weight: Weighted call re-investment index value (16 ASCII digits with 6
-- implied decimal places).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.call_re_investment_index_weight = {}

-- Size: Call Re Investment Index Weight
koscom_mdcsrealtime_equityderivatives_exture_v2_021.call_re_investment_index_weight.size = 16

-- Display: Call Re Investment Index Weight
koscom_mdcsrealtime_equityderivatives_exture_v2_021.call_re_investment_index_weight.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.call_re_investment_index_weight.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Call Re Investment Index Weight: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 6 then
    return "Call Re Investment Index Weight: "..text.." (expected 6 places)"
  end

  return "Call Re Investment Index Weight: "..text
end

-- Dissect: Call Re Investment Index Weight
koscom_mdcsrealtime_equityderivatives_exture_v2_021.call_re_investment_index_weight.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.call_re_investment_index_weight.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.call_re_investment_index_weight, range, value, "Call Re Investment Index Weight: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Call Re Investment Index Weight is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.call_re_investment_index_weight.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.call_re_investment_index_weight, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Call Re-Investment Index Krx: Call re-investment index value (16 ASCII digits with 6 implied
-- decimal places).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.call_reinvestment_index_krx = {}

-- Size: Call Re-Investment Index Krx
koscom_mdcsrealtime_equityderivatives_exture_v2_021.call_reinvestment_index_krx.size = 16

-- Display: Call Re-Investment Index Krx
koscom_mdcsrealtime_equityderivatives_exture_v2_021.call_reinvestment_index_krx.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.call_reinvestment_index_krx.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Call Re-Investment Index Krx: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 6 then
    return "Call Re-Investment Index Krx: "..text.." (expected 6 places)"
  end

  return "Call Re-Investment Index Krx: "..text
end

-- Dissect: Call Re-Investment Index Krx
koscom_mdcsrealtime_equityderivatives_exture_v2_021.call_reinvestment_index_krx.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.call_reinvestment_index_krx.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.call_reinvestment_index_krx, range, value, "Call Re-Investment Index Krx: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Call Re-Investment Index Krx is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.call_reinvestment_index_krx.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.call_reinvestment_index_krx, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Call Re-Investment Index Ktb: Call re-investment index (11 ASCII digits with 4 implied decimal
-- places).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.call_reinvestment_index_ktb = {}

-- Size: Call Re-Investment Index Ktb
koscom_mdcsrealtime_equityderivatives_exture_v2_021.call_reinvestment_index_ktb.size = 11

-- Display: Call Re-Investment Index Ktb
koscom_mdcsrealtime_equityderivatives_exture_v2_021.call_reinvestment_index_ktb.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.call_reinvestment_index_ktb.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Call Re-Investment Index Ktb: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 4 then
    return "Call Re-Investment Index Ktb: "..text.." (expected 4 places)"
  end

  return "Call Re-Investment Index Ktb: "..text
end

-- Dissect: Call Re-Investment Index Ktb
koscom_mdcsrealtime_equityderivatives_exture_v2_021.call_reinvestment_index_ktb.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.call_reinvestment_index_ktb.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.call_reinvestment_index_ktb, range, value, "Call Re-Investment Index Ktb: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Call Re-Investment Index Ktb is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.call_reinvestment_index_ktb.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.call_reinvestment_index_ktb, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Capital: Capital.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.capital = {}

-- Size: Capital
koscom_mdcsrealtime_equityderivatives_exture_v2_021.capital.size = 22

-- Display: Capital
koscom_mdcsrealtime_equityderivatives_exture_v2_021.capital.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.capital.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Capital: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 3 then
    return "Capital: "..text.." (expected 3 places)"
  end

  return "Capital: "..text
end

-- Dissect: Capital
koscom_mdcsrealtime_equityderivatives_exture_v2_021.capital.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.capital.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.capital, range, value, "Capital: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Capital is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.capital.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.capital, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Capital Increase Type Code: 00:N/A 01: Paid In Capital Increase 02: Free Capital Increase 03:
-- Paid In Capital & Free Capital Increase 99: Others.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.capital_increase_type_code = {}

-- Size: Capital Increase Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.capital_increase_type_code.size = 2

-- Display: Capital Increase Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.capital_increase_type_code.labels = {
  ["00"] = "Capital Increase Type Code: Not Applicable (00)",
  ["01"] = "Capital Increase Type Code: Paid In Capital Increase (01)",
  ["02"] = "Capital Increase Type Code: Free Capital Increase (02)",
  ["03"] = "Capital Increase Type Code: Paid In Capital And Free Capital Increase (03)",
  ["99"] = "Capital Increase Type Code: Others (99)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.capital_increase_type_code.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.capital_increase_type_code.labels[value] or "Capital Increase Type Code: Unknown("..value..")"
end

-- Dissect: Capital Increase Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.capital_increase_type_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.capital_increase_type_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.capital_increase_type_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.capital_increase_type_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cash Inflow: Cash inflow during the calculation period (26 ASCII digits with 6 implied decimal
-- places).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.cash_inflow = {}

-- Size: Cash Inflow
koscom_mdcsrealtime_equityderivatives_exture_v2_021.cash_inflow.size = 26

-- Display: Cash Inflow
koscom_mdcsrealtime_equityderivatives_exture_v2_021.cash_inflow.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.cash_inflow.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Cash Inflow: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 6 then
    return "Cash Inflow: "..text.." (expected 6 places)"
  end

  return "Cash Inflow: "..text
end

-- Dissect: Cash Inflow
koscom_mdcsrealtime_equityderivatives_exture_v2_021.cash_inflow.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.cash_inflow.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.cash_inflow, range, value, "Cash Inflow: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Cash Inflow is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.cash_inflow.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.cash_inflow, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Clean Price: Clean price of the constituent (10 ASCII digits with 2 implied decimal places).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.clean_price = {}

-- Size: Clean Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.clean_price.size = 10

-- Display: Clean Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.clean_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.clean_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Clean Price: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 2 then
    return "Clean Price: "..text.." (expected 2 places)"
  end

  return "Clean Price: "..text
end

-- Dissect: Clean Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.clean_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.clean_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.clean_price, range, value, "Clean Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Clean Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.clean_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.clean_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Clean Price Index Krx: Clean price index value (16 ASCII digits with 6 implied decimal places).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.clean_price_index_krx = {}

-- Size: Clean Price Index Krx
koscom_mdcsrealtime_equityderivatives_exture_v2_021.clean_price_index_krx.size = 16

-- Display: Clean Price Index Krx
koscom_mdcsrealtime_equityderivatives_exture_v2_021.clean_price_index_krx.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.clean_price_index_krx.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Clean Price Index Krx: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 6 then
    return "Clean Price Index Krx: "..text.." (expected 6 places)"
  end

  return "Clean Price Index Krx: "..text
end

-- Dissect: Clean Price Index Krx
koscom_mdcsrealtime_equityderivatives_exture_v2_021.clean_price_index_krx.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.clean_price_index_krx.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.clean_price_index_krx, range, value, "Clean Price Index Krx: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Clean Price Index Krx is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.clean_price_index_krx.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.clean_price_index_krx, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Clean Price Index Ktb: Clean price index (11 ASCII digits with 4 implied decimal places).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.clean_price_index_ktb = {}

-- Size: Clean Price Index Ktb
koscom_mdcsrealtime_equityderivatives_exture_v2_021.clean_price_index_ktb.size = 11

-- Display: Clean Price Index Ktb
koscom_mdcsrealtime_equityderivatives_exture_v2_021.clean_price_index_ktb.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.clean_price_index_ktb.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Clean Price Index Ktb: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 4 then
    return "Clean Price Index Ktb: "..text.." (expected 4 places)"
  end

  return "Clean Price Index Ktb: "..text
end

-- Dissect: Clean Price Index Ktb
koscom_mdcsrealtime_equityderivatives_exture_v2_021.clean_price_index_ktb.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.clean_price_index_ktb.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.clean_price_index_ktb, range, value, "Clean Price Index Ktb: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Clean Price Index Ktb is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.clean_price_index_ktb.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.clean_price_index_ktb, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Clean Price Index Weight: Weighted clean price index value (16 ASCII digits with 6 implied
-- decimal places).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.clean_price_index_weight = {}

-- Size: Clean Price Index Weight
koscom_mdcsrealtime_equityderivatives_exture_v2_021.clean_price_index_weight.size = 16

-- Display: Clean Price Index Weight
koscom_mdcsrealtime_equityderivatives_exture_v2_021.clean_price_index_weight.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.clean_price_index_weight.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Clean Price Index Weight: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 6 then
    return "Clean Price Index Weight: "..text.." (expected 6 places)"
  end

  return "Clean Price Index Weight: "..text
end

-- Dissect: Clean Price Index Weight
koscom_mdcsrealtime_equityderivatives_exture_v2_021.clean_price_index_weight.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.clean_price_index_weight.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.clean_price_index_weight, range, value, "Clean Price Index Weight: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Clean Price Index Weight is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.clean_price_index_weight.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.clean_price_index_weight, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Closing Date: Closing date of a listed company (Dec 31, June 30, Mar 31).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.closing_date = {}

-- Size: Closing Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.closing_date.size = 4

-- Display: Closing Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.closing_date.display = function(value)
  return "Closing Date: "..value
end

-- Dissect: Closing Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.closing_date.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.closing_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.closing_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.closing_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Closing Price Trading In The Pre Opening Market: Y/N to a Closing Price Trading in the
-- Pre-opening Market.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.closing_price_trading_in_the_pre_opening_market = {}

-- Size: Closing Price Trading In The Pre Opening Market
koscom_mdcsrealtime_equityderivatives_exture_v2_021.closing_price_trading_in_the_pre_opening_market.size = 1

-- Parse: Closing Price Trading In The Pre Opening Market
koscom_mdcsrealtime_equityderivatives_exture_v2_021.closing_price_trading_in_the_pre_opening_market.parse = TvbRange.string

-- Display: Closing Price Trading In The Pre Opening Market
koscom_mdcsrealtime_equityderivatives_exture_v2_021.closing_price_trading_in_the_pre_opening_market.labels = {
  ["Y"] = "Closing Price Trading In The Pre Opening Market: Yes (Y)",
  ["N"] = "Closing Price Trading In The Pre Opening Market: No (N)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.closing_price_trading_in_the_pre_opening_market.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.closing_price_trading_in_the_pre_opening_market.labels[value] or "Closing Price Trading In The Pre Opening Market: Unknown("..value..")"
end

-- Dissect: Closing Price Trading In The Pre Opening Market
koscom_mdcsrealtime_equityderivatives_exture_v2_021.closing_price_trading_in_the_pre_opening_market.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.closing_price_trading_in_the_pre_opening_market.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.closing_price_trading_in_the_pre_opening_market.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.closing_price_trading_in_the_pre_opening_market.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.closing_price_trading_in_the_pre_opening_market, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Closing Price Trading Possibility In The After Hours: Closing PriceTrading Possibility in the
-- After Hours.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.closing_price_trading_possibility_in_the_after_hours = {}

-- Size: Closing Price Trading Possibility In The After Hours
koscom_mdcsrealtime_equityderivatives_exture_v2_021.closing_price_trading_possibility_in_the_after_hours.size = 1

-- Parse: Closing Price Trading Possibility In The After Hours
koscom_mdcsrealtime_equityderivatives_exture_v2_021.closing_price_trading_possibility_in_the_after_hours.parse = TvbRange.string

-- Display: Closing Price Trading Possibility In The After Hours
koscom_mdcsrealtime_equityderivatives_exture_v2_021.closing_price_trading_possibility_in_the_after_hours.labels = {
  ["Y"] = "Closing Price Trading Possibility In The After Hours: Yes (Y)",
  ["N"] = "Closing Price Trading Possibility In The After Hours: No (N)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.closing_price_trading_possibility_in_the_after_hours.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.closing_price_trading_possibility_in_the_after_hours.labels[value] or "Closing Price Trading Possibility In The After Hours: Unknown("..value..")"
end

-- Dissect: Closing Price Trading Possibility In The After Hours
koscom_mdcsrealtime_equityderivatives_exture_v2_021.closing_price_trading_possibility_in_the_after_hours.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.closing_price_trading_possibility_in_the_after_hours.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.closing_price_trading_possibility_in_the_after_hours.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.closing_price_trading_possibility_in_the_after_hours.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.closing_price_trading_possibility_in_the_after_hours, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Closing Price Type Code: 1: Closing price 2: Quotation 3: No Trades 4: Quotation of an Issue of
-- which base price is settled with a today's single price.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.closing_price_type_code = {}

-- Size: Closing Price Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.closing_price_type_code.size = 1

-- Display: Closing Price Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.closing_price_type_code.display = function(value)
  if value == "1" then
    return "Closing Price Type Code: Closing Price (1)"
  end
  if value == "2" then
    return "Closing Price Type Code: Quotation (2)"
  end
  if value == "3" then
    return "Closing Price Type Code: No Trades (3)"
  end
  if value == "4" then
    return "Closing Price Type Code: Quotation With Todays Single Price As Base Price (4)"
  end
  if value == "0" then
    return "Closing Price Type Code: Not Applicable (0)"
  end
  if value == " " then
    return "Closing Price Type Code: No Value (<whitespace>)"
  end

  return "Closing Price Type Code: Unknown("..value..")"
end

-- Dissect: Closing Price Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.closing_price_type_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.closing_price_type_code.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.closing_price_type_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.closing_price_type_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Conditioned Order Permission Type Code: Bitwise opration 1: FAS (Fill And Stay) 2: FOK (Fill Or
-- Kill) 4: FAK (Fill And Kill) 8: GTS (Good for the Session) 16: GTC (Good Till Cancel) 32: GTD
-- (Good Till Date).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.conditioned_order_permission_type_code = {}

-- Size: Conditioned Order Permission Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.conditioned_order_permission_type_code.size = 5

-- Display: Conditioned Order Permission Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.conditioned_order_permission_type_code.display = function(value)
  return "Conditioned Order Permission Type Code: "..value
end

-- Dissect: Conditioned Order Permission Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.conditioned_order_permission_type_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.conditioned_order_permission_type_code.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.conditioned_order_permission_type_code, range, value, "Conditioned Order Permission Type Code: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Conditioned Order Permission Type Code is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.conditioned_order_permission_type_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.conditioned_order_permission_type_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Convexity: Bond index average convexity (7 ASCII digits with 3 implied decimal places).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.convexity = {}

-- Size: Convexity
koscom_mdcsrealtime_equityderivatives_exture_v2_021.convexity.size = 7

-- Display: Convexity
koscom_mdcsrealtime_equityderivatives_exture_v2_021.convexity.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.convexity.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Convexity: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 3 then
    return "Convexity: "..text.." (expected 3 places)"
  end

  return "Convexity: "..text
end

-- Dissect: Convexity
koscom_mdcsrealtime_equityderivatives_exture_v2_021.convexity.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.convexity.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.convexity, range, value, "Convexity: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Convexity is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.convexity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.convexity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Corporate Bonds Related To Securities Exercise Price: Equity-linked Bond Exercise Price.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.corporate_bonds_related_to_securities_exercise_price = {}

-- Size: Corporate Bonds Related To Securities Exercise Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.corporate_bonds_related_to_securities_exercise_price.size = 11

-- Display: Corporate Bonds Related To Securities Exercise Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.corporate_bonds_related_to_securities_exercise_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.corporate_bonds_related_to_securities_exercise_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Corporate Bonds Related To Securities Exercise Price: No Value"
  end

  return "Corporate Bonds Related To Securities Exercise Price: "..text
end

-- Dissect: Corporate Bonds Related To Securities Exercise Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.corporate_bonds_related_to_securities_exercise_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.corporate_bonds_related_to_securities_exercise_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.corporate_bonds_related_to_securities_exercise_price, range, value, "Corporate Bonds Related To Securities Exercise Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Corporate Bonds Related To Securities Exercise Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.corporate_bonds_related_to_securities_exercise_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.corporate_bonds_related_to_securities_exercise_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Country Code: Country Code.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.country_code = {}

-- Size: Country Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.country_code.size = 3

-- Display: Country Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.country_code.labels = {
  ["004"] = "Country Code: Afghanistan (004)",
  ["008"] = "Country Code: Albania (008)",
  ["010"] = "Country Code: Antarctic (010)",
  ["012"] = "Country Code: Algerie (012)",
  ["016"] = "Country Code: American Samoa (016)",
  ["020"] = "Country Code: Andorra (020)",
  ["024"] = "Country Code: Angola (024)",
  ["028"] = "Country Code: Antigua And Barbuda (028)",
  ["031"] = "Country Code: Azerbaijan (031)",
  ["032"] = "Country Code: Argentina (032)",
  ["036"] = "Country Code: Australia (036)",
  ["040"] = "Country Code: Austria (040)",
  ["044"] = "Country Code: Bahamas (044)",
  ["048"] = "Country Code: Bahrain (048)",
  ["050"] = "Country Code: Bangladesh (050)",
  ["051"] = "Country Code: Armenia (051)",
  ["052"] = "Country Code: Barbados (052)",
  ["056"] = "Country Code: Belgium (056)",
  ["060"] = "Country Code: Bermuda (060)",
  ["064"] = "Country Code: Bhutan (064)",
  ["068"] = "Country Code: Bolivia (068)",
  ["070"] = "Country Code: Bosnia Herzegovina (070)",
  ["072"] = "Country Code: Botswana (072)",
  ["074"] = "Country Code: Bouvet Island (074)",
  ["076"] = "Country Code: Brazil (076)",
  ["084"] = "Country Code: Belize (084)",
  ["086"] = "Country Code: British Indian Ocean Territory (086)",
  ["090"] = "Country Code: Solomon Islands (090)",
  ["092"] = "Country Code: British Virgin Islands (092)",
  ["096"] = "Country Code: Brunei (096)",
  ["116"] = "Country Code: Cambodia (116)",
  ["120"] = "Country Code: Cameroon (120)",
  ["124"] = "Country Code: Canada (124)",
  ["132"] = "Country Code: Cabo Verde (132)",
  ["136"] = "Country Code: Cayman Islands (136)",
  ["140"] = "Country Code: Central African Republic (140)",
  ["144"] = "Country Code: Sri Lanka (144)",
  ["148"] = "Country Code: Chad (148)",
  ["152"] = "Country Code: Chile (152)",
  ["156"] = "Country Code: China (156)",
  ["158"] = "Country Code: Taiwan (158)",
  ["162"] = "Country Code: Christmas Island (162)",
  ["166"] = "Country Code: Cocos Islands (166)",
  ["170"] = "Country Code: Colombia (170)",
  ["174"] = "Country Code: Comoros (174)",
  ["175"] = "Country Code: Mayotte (175)",
  ["178"] = "Country Code: Republic Of Congo (178)",
  ["180"] = "Country Code: Democratic Republic Of Congo (180)",
  ["184"] = "Country Code: Cook Islands (184)",
  ["188"] = "Country Code: Costa Rica (188)",
  ["191"] = "Country Code: Croaita (191)",
  ["192"] = "Country Code: Cuba (192)",
  ["196"] = "Country Code: Kypros (196)",
  ["203"] = "Country Code: Czech (203)",
  ["204"] = "Country Code: Benin (204)",
  ["208"] = "Country Code: Denmark (208)",
  ["212"] = "Country Code: Cammon Wealth Of Dominica (212)",
  ["214"] = "Country Code: Dominican Republic (214)",
  ["218"] = "Country Code: Ecuador (218)",
  ["222"] = "Country Code: El Salvador (222)",
  ["226"] = "Country Code: Equatorial Guinea (226)",
  ["231"] = "Country Code: Ethiopia (231)",
  ["232"] = "Country Code: Eritrea (232)",
  ["233"] = "Country Code: Estonia (233)",
  ["234"] = "Country Code: Faeroes Islands (234)",
  ["238"] = "Country Code: Falkland Islands (238)",
  ["239"] = "Country Code: South Georgia And The South Sandwich Islands (239)",
  ["242"] = "Country Code: Fiji (242)",
  ["246"] = "Country Code: Finland (246)",
  ["248"] = "Country Code: Aland Islands (248)",
  ["250"] = "Country Code: France (250)",
  ["254"] = "Country Code: French Guiana (254)",
  ["258"] = "Country Code: French Polynesia (258)",
  ["260"] = "Country Code: French Southern Territories (260)",
  ["262"] = "Country Code: Djibouti (262)",
  ["266"] = "Country Code: Gabon (266)",
  ["268"] = "Country Code: Georgia (268)",
  ["270"] = "Country Code: Gambia (270)",
  ["275"] = "Country Code: Palestine (275)",
  ["276"] = "Country Code: Germany (276)",
  ["288"] = "Country Code: Ghana (288)",
  ["292"] = "Country Code: Gibraltar (292)",
  ["296"] = "Country Code: Kiribati (296)",
  ["300"] = "Country Code: Greece (300)",
  ["324"] = "Country Code: Guinea (324)",
  ["328"] = "Country Code: Guyana (328)",
  ["332"] = "Country Code: Haiti (332)",
  ["334"] = "Country Code: Heard And Mc Donald Islands (334)",
  ["336"] = "Country Code: Vatican (336)",
  ["340"] = "Country Code: Honduras (340)",
  ["344"] = "Country Code: Hong Kong (344)",
  ["348"] = "Country Code: Hungary (348)",
  ["352"] = "Country Code: Iceland (352)",
  ["356"] = "Country Code: India (356)",
  ["360"] = "Country Code: Indonesia (360)",
  ["364"] = "Country Code: Iran (364)",
  ["368"] = "Country Code: Iraq (368)",
  ["372"] = "Country Code: Ireland (372)",
  ["376"] = "Country Code: Israel (376)",
  ["380"] = "Country Code: Italy (380)",
  ["384"] = "Country Code: Cote Dlvoire (384)",
  ["388"] = "Country Code: Jameica (388)",
  ["392"] = "Country Code: Japan (392)",
  ["398"] = "Country Code: Kazakhstan (398)",
  ["400"] = "Country Code: Jordan (400)",
  ["404"] = "Country Code: Kenya (404)",
  ["408"] = "Country Code: Democratic Peoples Republic Of Korea (408)",
  ["410"] = "Country Code: South Korea (410)",
  ["414"] = "Country Code: Kuwait (414)",
  ["417"] = "Country Code: Kyrgyzstan (417)",
  ["418"] = "Country Code: Laos (418)",
  ["422"] = "Country Code: Lebanon (422)",
  ["426"] = "Country Code: Lesotho (426)",
  ["428"] = "Country Code: Latvia (428)",
  ["430"] = "Country Code: Liberia (430)",
  ["434"] = "Country Code: Libya (434)",
  ["438"] = "Country Code: Liechtenstein (438)",
  ["440"] = "Country Code: Lituania (440)",
  ["442"] = "Country Code: Luxemburg (442)",
  ["446"] = "Country Code: Macao (446)",
  ["450"] = "Country Code: Madagascar (450)",
  ["454"] = "Country Code: Malawi (454)",
  ["458"] = "Country Code: Malaysia (458)",
  ["462"] = "Country Code: Maldives (462)",
  ["466"] = "Country Code: Mali (466)",
  ["470"] = "Country Code: Malta (470)",
  ["474"] = "Country Code: Martinique (474)",
  ["478"] = "Country Code: Mauritanie (478)",
  ["480"] = "Country Code: Mauritius (480)",
  ["484"] = "Country Code: Mexico (484)",
  ["492"] = "Country Code: Monaco (492)",
  ["496"] = "Country Code: Mongolia (496)",
  ["498"] = "Country Code: Moldova (498)",
  ["500"] = "Country Code: Montserrat (500)",
  ["508"] = "Country Code: Mozambique (508)",
  ["512"] = "Country Code: Oman (512)",
  ["516"] = "Country Code: Namibia (516)",
  ["520"] = "Country Code: Nauru (520)",
  ["524"] = "Country Code: Nepal (524)",
  ["528"] = "Country Code: Netherlands (528)",
  ["530"] = "Country Code: Netherlands Antilles (530)",
  ["533"] = "Country Code: Aruba Island (533)",
  ["540"] = "Country Code: New Caledonia (540)",
  ["548"] = "Country Code: Vanuatu (548)",
  ["554"] = "Country Code: New Zealand (554)",
  ["558"] = "Country Code: Nicaragua (558)",
  ["562"] = "Country Code: Niger (562)",
  ["566"] = "Country Code: Nigeria (566)",
  ["570"] = "Country Code: Niue (570)",
  ["574"] = "Country Code: Nofolk Island (574)",
  ["578"] = "Country Code: Norway (578)",
  ["580"] = "Country Code: Northern Mariana Islands (580)",
  ["581"] = "Country Code: United States Minor Outlying Islands (581)",
  ["583"] = "Country Code: Micronesia (583)",
  ["584"] = "Country Code: Marchall Islands (584)",
  ["585"] = "Country Code: Palau (585)",
  ["586"] = "Country Code: Pakistan (586)",
  ["591"] = "Country Code: Panama (591)",
  ["598"] = "Country Code: Papua New Guinea (598)",
  ["600"] = "Country Code: Paraguay (600)",
  ["604"] = "Country Code: Peru (604)",
  ["608"] = "Country Code: Philippines (608)",
  ["612"] = "Country Code: Pitcairn Island (612)",
  ["616"] = "Country Code: Poland (616)",
  ["620"] = "Country Code: Portugal (620)",
  ["624"] = "Country Code: Buinea Bissau (624)",
  ["626"] = "Country Code: East Timor (626)",
  ["630"] = "Country Code: Puerto Rico (630)",
  ["634"] = "Country Code: Qatar (634)",
  ["638"] = "Country Code: Reunion (638)",
  ["642"] = "Country Code: Rumania (642)",
  ["643"] = "Country Code: Russia (643)",
  ["646"] = "Country Code: Rwanda (646)",
  ["654"] = "Country Code: Saint Helena Island (654)",
  ["659"] = "Country Code: Saint Kitts And Nevis (659)",
  ["660"] = "Country Code: Anguilla Island (660)",
  ["662"] = "Country Code: Saint Lucia (662)",
  ["666"] = "Country Code: Saint Pierre And Miquelon (666)",
  ["670"] = "Country Code: Saint Vincent And The Grenadines (670)",
  ["674"] = "Country Code: San Marino (674)",
  ["678"] = "Country Code: Sao Tome And Principe (678)",
  ["682"] = "Country Code: Saudi Arabia (682)",
  ["686"] = "Country Code: Senegal (686)",
  ["690"] = "Country Code: Seychelles (690)",
  ["694"] = "Country Code: Sierra Leone (694)",
  ["702"] = "Country Code: Singapore (702)",
  ["703"] = "Country Code: Slovakia (703)",
  ["704"] = "Country Code: Vietnam (704)",
  ["705"] = "Country Code: Slovenia (705)",
  ["706"] = "Country Code: Somalia (706)",
  ["710"] = "Country Code: Republic Of South Africa (710)",
  ["716"] = "Country Code: Zimbabwe (716)",
  ["724"] = "Country Code: Espanol (724)",
  ["732"] = "Country Code: Western Sahara (732)",
  ["736"] = "Country Code: Sudan (736)",
  ["740"] = "Country Code: Surinam (740)",
  ["744"] = "Country Code: Svalbard Islands And Jan Mayen Island (744)",
  ["748"] = "Country Code: Swaziland (748)",
  ["752"] = "Country Code: Sweden (752)",
  ["756"] = "Country Code: Switzerland (756)",
  ["760"] = "Country Code: Syria (760)",
  ["762"] = "Country Code: Tadzhikistan (762)",
  ["764"] = "Country Code: Thailand (764)",
  ["768"] = "Country Code: Togo (768)",
  ["772"] = "Country Code: Kokelau Islands (772)",
  ["776"] = "Country Code: Tonga (776)",
  ["780"] = "Country Code: Trinidad And Tobago (780)",
  ["784"] = "Country Code: United Arab Emirates (784)",
  ["788"] = "Country Code: Tunisie (788)",
  ["792"] = "Country Code: Turkey (792)",
  ["795"] = "Country Code: Turkmenistan (795)",
  ["796"] = "Country Code: Turks And Caicos Islands (796)",
  ["798"] = "Country Code: Tuvalu (798)",
  ["800"] = "Country Code: Uganda (800)",
  ["804"] = "Country Code: Ukraina (804)",
  ["807"] = "Country Code: Macedonia (807)",
  ["818"] = "Country Code: Egypt (818)",
  ["826"] = "Country Code: United Kingdom (826)",
  ["831"] = "Country Code: Guernsey (831)",
  ["832"] = "Country Code: Jersey (832)",
  ["833"] = "Country Code: Isle Of Man (833)",
  ["834"] = "Country Code: Tanzania (834)",
  ["840"] = "Country Code: United States Of America (840)",
  ["850"] = "Country Code: United States Virgin Islands (850)",
  ["854"] = "Country Code: Burkina Faso (854)",
  ["858"] = "Country Code: Uruguay (858)",
  ["860"] = "Country Code: Uzbekistan (860)",
  ["862"] = "Country Code: Venezuela (862)",
  ["876"] = "Country Code: Wallis And Futuna (876)",
  ["882"] = "Country Code: Samoa (882)",
  ["887"] = "Country Code: Yemen (887)",
  ["891"] = "Country Code: Serbia And Montenegro (891)",
  ["894"] = "Country Code: Zambia (894)",
  ["991"] = "Country Code: Malaysia Labuan (991)",
  ["992"] = "Country Code: Channel Islands (992)",
  ["997"] = "Country Code: Overseas Country Permanent Resident (997)",
  ["998"] = "Country Code: International Organization (998)",
  ["999"] = "Country Code: Others (999)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.country_code.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.country_code.labels[value] or "Country Code: Unknown("..value..")"
end

-- Dissect: Country Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.country_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.country_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.country_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.country_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Coupon Payment Date Type Code: Coupon Payment Date Type Code 1: Based on the date 2: Based on the
-- last date.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.coupon_payment_date_type_code = {}

-- Size: Coupon Payment Date Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.coupon_payment_date_type_code.size = 1

-- Display: Coupon Payment Date Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.coupon_payment_date_type_code.display = function(value)
  if value == "1" then
    return "Coupon Payment Date Type Code: Based On The Date (1)"
  end
  if value == "2" then
    return "Coupon Payment Date Type Code: Based On The Last Date (2)"
  end
  if value == " " then
    return "Coupon Payment Date Type Code: No Value (<whitespace>)"
  end

  return "Coupon Payment Date Type Code: Unknown("..value..")"
end

-- Dissect: Coupon Payment Date Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.coupon_payment_date_type_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.coupon_payment_date_type_code.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.coupon_payment_date_type_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.coupon_payment_date_type_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Coupon Payment Timing Code: 1: Paid in advance 2: Paid afterwards.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.coupon_payment_timing_code = {}

-- Size: Coupon Payment Timing Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.coupon_payment_timing_code.size = 1

-- Display: Coupon Payment Timing Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.coupon_payment_timing_code.display = function(value)
  if value == " " then
    return "Coupon Payment Timing Code: No Value (<whitespace>)"
  end
  if value == "1" then
    return "Coupon Payment Timing Code: Paid In Advance (1)"
  end
  if value == "2" then
    return "Coupon Payment Timing Code: Paid Afterwards (2)"
  end

  return "Coupon Payment Timing Code: Unknown("..value..")"
end

-- Dissect: Coupon Payment Timing Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.coupon_payment_timing_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.coupon_payment_timing_code.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.coupon_payment_timing_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.coupon_payment_timing_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Coupon Payment Type Code: 11: Fixed Rate_Discount Bond 12: Fixed Rate_Compounding Interest Bond
-- 13: Fixed Rate_Coupon Bond 14: Fixed Rate_Simple Interest Bond 15: Fixed
-- Rate_Compound(5yrs)+Simple(2yrs) 19: Fixed Rate_Others 21.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.coupon_payment_type_code = {}

-- Size: Coupon Payment Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.coupon_payment_type_code.size = 2

-- Display: Coupon Payment Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.coupon_payment_type_code.display = function(value)
  if value == "" then
    return "Coupon Payment Type Code: No Value (<whitespace>)"
  end
  if value == "11" then
    return "Coupon Payment Type Code: Fixed Rate Discount Bond (11)"
  end
  if value == "12" then
    return "Coupon Payment Type Code: Fixed Rate Compounding Interest Bond (12)"
  end
  if value == "13" then
    return "Coupon Payment Type Code: Fixed Rate Coupon Bond (13)"
  end
  if value == "14" then
    return "Coupon Payment Type Code: Fixed Rate Simple Interest Bond (14)"
  end
  if value == "15" then
    return "Coupon Payment Type Code: Fixed Rate Compound And Simple (15)"
  end
  if value == "19" then
    return "Coupon Payment Type Code: Fixed Rate Others (19)"
  end
  if value == "21" then
    return "Coupon Payment Type Code: Variable Rate Coupon Bond (21)"
  end
  if value == "22" then
    return "Coupon Payment Type Code: Variable Rate Compounding Interest Bond (22)"
  end
  if value == "23" then
    return "Coupon Payment Type Code: Variable Rate Simple Interest Bond (23)"
  end
  if value == "29" then
    return "Coupon Payment Type Code: Variable Rate Others (29)"
  end

  -- Check if field has value
  if value == nil or value == '' then
    return "Coupon Payment Type Code: No Value"
  end

  return "Coupon Payment Type Code: Unknown("..value..")"
end

-- Dissect: Coupon Payment Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.coupon_payment_type_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.coupon_payment_type_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.coupon_payment_type_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.coupon_payment_type_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Coupon Rate: A coupon rate=an amount of yearly interest/A bond's face value.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.coupon_rate = {}

-- Size: Coupon Rate
koscom_mdcsrealtime_equityderivatives_exture_v2_021.coupon_rate.size = 14

-- Display: Coupon Rate
koscom_mdcsrealtime_equityderivatives_exture_v2_021.coupon_rate.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.coupon_rate.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Coupon Rate: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 5 then
    return "Coupon Rate: "..text.." (expected 5 places)"
  end

  return "Coupon Rate: "..text
end

-- Dissect: Coupon Rate
koscom_mdcsrealtime_equityderivatives_exture_v2_021.coupon_rate.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.coupon_rate.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.coupon_rate, range, value, "Coupon Rate: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Coupon Rate is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.coupon_rate.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.coupon_rate, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Credit Order Possibillity: Y/N to Credit Order Possibillity.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.credit_order_possibillity = {}

-- Size: Credit Order Possibillity
koscom_mdcsrealtime_equityderivatives_exture_v2_021.credit_order_possibillity.size = 1

-- Parse: Credit Order Possibillity
koscom_mdcsrealtime_equityderivatives_exture_v2_021.credit_order_possibillity.parse = TvbRange.string

-- Display: Credit Order Possibillity
koscom_mdcsrealtime_equityderivatives_exture_v2_021.credit_order_possibillity.labels = {
  ["Y"] = "Credit Order Possibillity: Yes (Y)",
  ["N"] = "Credit Order Possibillity: No (N)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.credit_order_possibillity.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.credit_order_possibillity.labels[value] or "Credit Order Possibillity: Unknown("..value..")"
end

-- Dissect: Credit Order Possibillity
koscom_mdcsrealtime_equityderivatives_exture_v2_021.credit_order_possibillity.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.credit_order_possibillity.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.credit_order_possibillity.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.credit_order_possibillity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.credit_order_possibillity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Currency Code: ISO 4217 currency code of the index value.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.currency_code = {}

-- Size: Currency Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.currency_code.size = 3

-- Display: Currency Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.currency_code.labels = {
  ["KRW"] = "Currency Code: Korean Won (KRW)",
  ["JPY"] = "Currency Code: Japanese Yen (JPY)",
  ["USD"] = "Currency Code: Us Dollar (USD)",
  ["HKD"] = "Currency Code: Hong Kong Dollar (HKD)",
  ["CNY"] = "Currency Code: Chinese Yuan (CNY)",
  ["EUR"] = "Currency Code: Euro (EUR)",
  ["GBP"] = "Currency Code: British Pound (GBP)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.currency_code.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.currency_code.labels[value] or "Currency Code: Unknown("..value..")"
end

-- Dissect: Currency Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.currency_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.currency_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.currency_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.currency_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Currency Iso Code: Currency Codes (ISO 4217) AUD: Austrailian Dollar EUR: Euro GBP: Pound
-- Sterling HKD: Hong Kong Dollar JPY: Japanese Yen KRW: Korean Won SGD: Singapore Dollar USD: US
-- Dollar CHF: Swiss Franc CAD: Canad.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.currency_iso_code = {}

-- Size: Currency Iso Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.currency_iso_code.size = 3

-- Display: Currency Iso Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.currency_iso_code.labels = {
  ["AUD"] = "Currency Iso Code: Australian Dollar (AUD)",
  ["CAD"] = "Currency Iso Code: Canadian Dollar (CAD)",
  ["CHF"] = "Currency Iso Code: Swiss Franc (CHF)",
  ["CNY"] = "Currency Iso Code: Yuan Renminbi (CNY)",
  ["EUR"] = "Currency Iso Code: Euro (EUR)",
  ["GBP"] = "Currency Iso Code: British Pound (GBP)",
  ["HKD"] = "Currency Iso Code: Hong Kong Dollar (HKD)",
  ["JPY"] = "Currency Iso Code: Japanese Yen (JPY)",
  ["KRW"] = "Currency Iso Code: Korean Won (KRW)",
  ["SGD"] = "Currency Iso Code: Singapore Dollar (SGD)",
  ["USD"] = "Currency Iso Code: American Dollar (USD)",
  ["USC"] = "Currency Iso Code: American Cent (USC)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.currency_iso_code.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.currency_iso_code.labels[value] or "Currency Iso Code: Unknown("..value..")"
end

-- Dissect: Currency Iso Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.currency_iso_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.currency_iso_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.currency_iso_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.currency_iso_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Current Time: Current time in HHMM format, transmitted at one-minute intervals.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.current_time = {}

-- Size: Current Time
koscom_mdcsrealtime_equityderivatives_exture_v2_021.current_time.size = 4

-- Parse: Current Time
koscom_mdcsrealtime_equityderivatives_exture_v2_021.current_time.parse = TvbRange.string

-- Display: Current Time
koscom_mdcsrealtime_equityderivatives_exture_v2_021.current_time.display = function(value)
  if #value < 4 then
    return "Current Time: "..value
  end

  local hour = value:sub(1, 2)
  local minute = value:sub(3, 4)

  if minute:match("^%s*$") then
    return "Current Time: "..hour
  end

  return "Current Time: "..hour..":"..minute
end

-- Dissect: Current Time
koscom_mdcsrealtime_equityderivatives_exture_v2_021.current_time.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.current_time.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.current_time.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.current_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.current_time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Date To End Exercising: Date to End Exercising.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.date_to_end_exercising = {}

-- Size: Date To End Exercising
koscom_mdcsrealtime_equityderivatives_exture_v2_021.date_to_end_exercising.size = 8

-- Display: Date To End Exercising
koscom_mdcsrealtime_equityderivatives_exture_v2_021.date_to_end_exercising.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Date To End Exercising: No Value"
  end

  if #value < 8 then
    return "Date To End Exercising: "..value
  end

  return "Date To End Exercising: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Date To End Exercising
koscom_mdcsrealtime_equityderivatives_exture_v2_021.date_to_end_exercising.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.date_to_end_exercising.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.date_to_end_exercising.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Date To End Exercising: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.date_to_end_exercising, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Date To Start Exercising: Date to Start Exercising.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.date_to_start_exercising = {}

-- Size: Date To Start Exercising
koscom_mdcsrealtime_equityderivatives_exture_v2_021.date_to_start_exercising.size = 8

-- Display: Date To Start Exercising
koscom_mdcsrealtime_equityderivatives_exture_v2_021.date_to_start_exercising.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Date To Start Exercising: No Value"
  end

  if #value < 8 then
    return "Date To Start Exercising: "..value
  end

  return "Date To Start Exercising: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Date To Start Exercising
koscom_mdcsrealtime_equityderivatives_exture_v2_021.date_to_start_exercising.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.date_to_start_exercising.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.date_to_start_exercising.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Date To Start Exercising: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.date_to_start_exercising, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Decimal Point Of Coupon Type Code: 0: No 1: Floor 2: Ceiling 3: Rounding up.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.decimal_point_of_coupon_type_code = {}

-- Size: Decimal Point Of Coupon Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.decimal_point_of_coupon_type_code.size = 1

-- Display: Decimal Point Of Coupon Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.decimal_point_of_coupon_type_code.display = function(value)
  if value == "0" then
    return "Decimal Point Of Coupon Type Code: No Rounding (0)"
  end
  if value == "1" then
    return "Decimal Point Of Coupon Type Code: Floor (1)"
  end
  if value == "2" then
    return "Decimal Point Of Coupon Type Code: Ceiling (2)"
  end
  if value == "3" then
    return "Decimal Point Of Coupon Type Code: Rounding Up (3)"
  end
  if value == " " then
    return "Decimal Point Of Coupon Type Code: No Value (<whitespace>)"
  end

  return "Decimal Point Of Coupon Type Code: Unknown("..value..")"
end

-- Dissect: Decimal Point Of Coupon Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.decimal_point_of_coupon_type_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.decimal_point_of_coupon_type_code.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.decimal_point_of_coupon_type_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.decimal_point_of_coupon_type_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Delisting Date: Delisting date for Issues (Spot: the next of a last trading date, Derv: the last
-- payment date).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.delisting_date = {}

-- Size: Delisting Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.delisting_date.size = 8

-- Display: Delisting Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.delisting_date.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Delisting Date: No Value"
  end

  if #value < 8 then
    return "Delisting Date: "..value
  end

  return "Delisting Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Delisting Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.delisting_date.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.delisting_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.delisting_date.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Delisting Date: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.delisting_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Discrete Time Trading: Y/N to discrete-time trading. (Eligibility for periodic discrete-time
-- trading execution).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.discrete_time_trading = {}

-- Size: Discrete Time Trading
koscom_mdcsrealtime_equityderivatives_exture_v2_021.discrete_time_trading.size = 1

-- Parse: Discrete Time Trading
koscom_mdcsrealtime_equityderivatives_exture_v2_021.discrete_time_trading.parse = TvbRange.string

-- Display: Discrete Time Trading
koscom_mdcsrealtime_equityderivatives_exture_v2_021.discrete_time_trading.labels = {
  ["Y"] = "Discrete Time Trading: Yes (Y)",
  ["N"] = "Discrete Time Trading: No (N)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.discrete_time_trading.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.discrete_time_trading.labels[value] or "Discrete Time Trading: Unknown("..value..")"
end

-- Dissect: Discrete Time Trading
koscom_mdcsrealtime_equityderivatives_exture_v2_021.discrete_time_trading.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.discrete_time_trading.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.discrete_time_trading.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.discrete_time_trading.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.discrete_time_trading, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Distribution Type Code: Distribution Type Code 01: Unpaid 02: Paid(indicative value is applied )
-- 03: Paid(indicative value is not applied) 04: Paid(reinvestment) 05: Paid(others).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.distribution_type_code = {}

-- Size: Distribution Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.distribution_type_code.size = 2

-- Display: Distribution Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.distribution_type_code.display = function(value)
  if value == "01" then
    return "Distribution Type Code: Unpaid (01)"
  end
  if value == "02" then
    return "Distribution Type Code: Paid Indicative Value Is Applied (02)"
  end
  if value == "03" then
    return "Distribution Type Code: Paid Indicative Value Is Not Applied (03)"
  end
  if value == "04" then
    return "Distribution Type Code: Paid Reinvestment (04)"
  end
  if value == "05" then
    return "Distribution Type Code: Paid Others (05)"
  end

  -- Check if field has value
  if value == nil or value == '' then
    return "Distribution Type Code: No Value"
  end

  return "Distribution Type Code: Unknown("..value..")"
end

-- Dissect: Distribution Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.distribution_type_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.distribution_type_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.distribution_type_code.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Distribution Type Code: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.distribution_type_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Dividend Yield: The dividend yield is a ratio that how much dividends an investor would receive
-- relative to the amounts of investment.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.dividend_yield = {}

-- Size: Dividend Yield
koscom_mdcsrealtime_equityderivatives_exture_v2_021.dividend_yield.size = 13

-- Display: Dividend Yield
koscom_mdcsrealtime_equityderivatives_exture_v2_021.dividend_yield.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.dividend_yield.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Dividend Yield: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 6 then
    return "Dividend Yield: "..text.." (expected 6 places)"
  end

  return "Dividend Yield: "..text
end

-- Dissect: Dividend Yield
koscom_mdcsrealtime_equityderivatives_exture_v2_021.dividend_yield.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.dividend_yield.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.dividend_yield, range, value, "Dividend Yield: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Dividend Yield is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.dividend_yield.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.dividend_yield, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Dps: Dividend per Share.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.dps = {}

-- Size: Dps
koscom_mdcsrealtime_equityderivatives_exture_v2_021.dps.size = 22

-- Display: Dps
koscom_mdcsrealtime_equityderivatives_exture_v2_021.dps.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.dps.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Dps: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 3 then
    return "Dps: "..text.." (expected 3 places)"
  end

  return "Dps: "..text
end

-- Dissect: Dps
koscom_mdcsrealtime_equityderivatives_exture_v2_021.dps.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.dps.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.dps, range, value, "Dps: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Dps is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.dps.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.dps, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Dps Calculation: Y/N to DPS Calculation.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.dps_calculation = {}

-- Size: Dps Calculation
koscom_mdcsrealtime_equityderivatives_exture_v2_021.dps_calculation.size = 1

-- Display: Dps Calculation
koscom_mdcsrealtime_equityderivatives_exture_v2_021.dps_calculation.labels = {
  ["Y"] = "Dps Calculation: Yes (Y)",
  ["N"] = "Dps Calculation: No (N)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.dps_calculation.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.dps_calculation.labels[value] or "Dps Calculation: Unknown("..value..")"
end

-- Dissect: Dps Calculation
koscom_mdcsrealtime_equityderivatives_exture_v2_021.dps_calculation.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.dps_calculation.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.dps_calculation.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Dps Calculation: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.dps_calculation, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Duration: Bond index average duration (7 ASCII digits with 3 implied decimal places).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.duration = {}

-- Size: Duration
koscom_mdcsrealtime_equityderivatives_exture_v2_021.duration.size = 7

-- Display: Duration
koscom_mdcsrealtime_equityderivatives_exture_v2_021.duration.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.duration.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Duration: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 3 then
    return "Duration: "..text.." (expected 3 places)"
  end

  return "Duration: "..text
end

-- Dissect: Duration
koscom_mdcsrealtime_equityderivatives_exture_v2_021.duration.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.duration.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.duration, range, value, "Duration: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Duration is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.duration.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.duration, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- End Keyword: End of text sentinel (0xFF).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword = {}

-- Size: End Keyword
koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.size = 1

-- Parse: End Keyword
koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.parse = TvbRange.uint

-- Display: End Keyword
koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.labels = {
  [255] = "End Keyword: End Of Message (255)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.labels[value] or "End Keyword: Unknown("..value..")"
end

-- Dissect: End Keyword
koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.parse(range)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.end_keyword, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Eps: EPS.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.eps = {}

-- Size: Eps
koscom_mdcsrealtime_equityderivatives_exture_v2_021.eps.size = 22

-- Display: Eps
koscom_mdcsrealtime_equityderivatives_exture_v2_021.eps.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.eps.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Eps: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 3 then
    return "Eps: "..text.." (expected 3 places)"
  end

  return "Eps: "..text
end

-- Dissect: Eps
koscom_mdcsrealtime_equityderivatives_exture_v2_021.eps.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.eps.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.eps, range, value, "Eps: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Eps is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.eps.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.eps, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Eps Calculation: Y/N to EPS Calculation.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.eps_calculation = {}

-- Size: Eps Calculation
koscom_mdcsrealtime_equityderivatives_exture_v2_021.eps_calculation.size = 1

-- Display: Eps Calculation
koscom_mdcsrealtime_equityderivatives_exture_v2_021.eps_calculation.labels = {
  ["Y"] = "Eps Calculation: Yes (Y)",
  ["N"] = "Eps Calculation: No (N)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.eps_calculation.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.eps_calculation.labels[value] or "Eps Calculation: Unknown("..value..")"
end

-- Dissect: Eps Calculation
koscom_mdcsrealtime_equityderivatives_exture_v2_021.eps_calculation.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.eps_calculation.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.eps_calculation.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Eps Calculation: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.eps_calculation, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Etf Replication Methods Type Code: ETF's underlying assets replication methods type code.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.etf_replication_methods_type_code = {}

-- Size: Etf Replication Methods Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.etf_replication_methods_type_code.size = 1

-- Display: Etf Replication Methods Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.etf_replication_methods_type_code.labels = {
  ["P"] = "Etf Replication Methods Type Code: Physical Passive (P)",
  ["S"] = "Etf Replication Methods Type Code: Synthetic Passive (S)",
  ["A"] = "Etf Replication Methods Type Code: Physical Active (A)",
  ["T"] = "Etf Replication Methods Type Code: Synthetic Active (T)",
  ["N"] = "Etf Replication Methods Type Code: Pof Listed Class (N)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.etf_replication_methods_type_code.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.etf_replication_methods_type_code.labels[value] or "Etf Replication Methods Type Code: Unknown("..value..")"
end

-- Dissect: Etf Replication Methods Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.etf_replication_methods_type_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.etf_replication_methods_type_code.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.etf_replication_methods_type_code.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Etf Replication Methods Type Code: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.etf_replication_methods_type_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Etf Tracking Difference: ETF Tracking Difference.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.etf_tracking_difference = {}

-- Size: Etf Tracking Difference
koscom_mdcsrealtime_equityderivatives_exture_v2_021.etf_tracking_difference.size = 13

-- Display: Etf Tracking Difference
koscom_mdcsrealtime_equityderivatives_exture_v2_021.etf_tracking_difference.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.etf_tracking_difference.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Etf Tracking Difference: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 6 then
    return "Etf Tracking Difference: "..text.." (expected 6 places)"
  end

  return "Etf Tracking Difference: "..text
end

-- Dissect: Etf Tracking Difference
koscom_mdcsrealtime_equityderivatives_exture_v2_021.etf_tracking_difference.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.etf_tracking_difference.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.etf_tracking_difference, range, value, "Etf Tracking Difference: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Etf Tracking Difference is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.etf_tracking_difference.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.etf_tracking_difference, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Etp Product Type Code: ETP Product Type Code.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.etp_product_type_code = {}

-- Size: Etp Product Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.etp_product_type_code.size = 1

-- Display: Etp Product Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.etp_product_type_code.labels = {
  ["1"] = "Etp Product Type Code: Etf Investment Company Type (1)",
  ["2"] = "Etp Product Type Code: Etf Beneficiary Fund Type (2)",
  ["3"] = "Etp Product Type Code: Etn (3)",
  ["4"] = "Etp Product Type Code: Loss Protection Etn (4)",
  ["5"] = "Etp Product Type Code: Pof Listed Class (5)",
  ["8"] = "Etp Product Type Code: Single Stock Etf (8)",
  ["9"] = "Etp Product Type Code: Single Stock Etn (9)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.etp_product_type_code.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.etp_product_type_code.labels[value] or "Etp Product Type Code: Unknown("..value..")"
end

-- Dissect: Etp Product Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.etp_product_type_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.etp_product_type_code.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.etp_product_type_code.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Etp Product Type Code: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.etp_product_type_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Event End Date: End date of Issue Event.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.event_end_date = {}

-- Size: Event End Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.event_end_date.size = 8

-- Display: Event End Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.event_end_date.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Event End Date: No Value"
  end

  if #value < 8 then
    return "Event End Date: "..value
  end

  return "Event End Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Event End Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.event_end_date.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.event_end_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.event_end_date.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Event End Date: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.event_end_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Event Reason Code: When Event Type Code is 01(Trading Halt), 02(Oversight Issues), 05(Backdoor
-- Listing), please refer to the below for more details. "0000" is N/A. 01: (Designation Alert)
-- Application for restoration pro.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.event_reason_code = {}

-- Size: Event Reason Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.event_reason_code.size = 4

-- Display: Event Reason Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.event_reason_code.labels = {
  ["0000"] = "Event Reason Code: Not Applicable (0000)",
  ["101"] = "Event Reason Code: Abrupt Movements Of Stock Prices And Trading Quantity By Rumor (101)",
  ["102"] = "Event Reason Code: Heavy Trading Volume (102)",
  ["103"] = "Event Reason Code: Market Control (103)",
  ["104"] = "Event Reason Code: Unfaithful Disclosure Corporate Designated (104)",
  ["105"] = "Event Reason Code: Designated As Unfaithful Disclosure Corporate By A Violation Of Disclosure Upon Inquiry (105)",
  ["106"] = "Event Reason Code: Designated As Unfaithful Disclosure Corporate By A Reversal Of Notices (106)",
  ["107"] = "Event Reason Code: Designated As Unfaithful Disclosure Corporate By Changes Of Important Issues (107)",
  ["108"] = "Event Reason Code: Dishonor And Suspension Of Bank Transaction Issued Elw And Issued Etn Included (108)",
  ["109"] = "Event Reason Code: Halt Of Major Business Activities (109)",
  ["110"] = "Event Reason Code: Application Conclusion Nullification For Legal Management (110)",
  ["111"] = "Event Reason Code: Merger Divestiture Transfer And Takeover On Business (111)",
  ["112"] = "Event Reason Code: Occurrence Of Reason Causing Break Up Such As Bankruptcy (112)",
  ["114"] = "Event Reason Code: Bonus Issue (114)",
  ["115"] = "Event Reason Code: Stock Dividend (115)",
  ["116"] = "Event Reason Code: Reduction Of Capital Shares Retirement (116)",
  ["117"] = "Event Reason Code: Business Activity Stop Issued Elw And Issued Etn Included (117)",
  ["118"] = "Event Reason Code: Lack Of Requisites For Trading Quantity (118)",
  ["119"] = "Event Reason Code: Restrictive Limit Of Auditing Opinion (119)",
  ["120"] = "Event Reason Code: Restriction On Stock Transfer (120)",
  ["121"] = "Event Reason Code: Lack Of Number Of Outside Directors 121 (121)",
  ["122"] = "Event Reason Code: Business A Half Term Or Quarterly Reports Have Not Submitted (122)",
  ["123"] = "Event Reason Code: Inappropriate Audit Opinion (123)",
  ["124"] = "Event Reason Code: Refusal To Audit Opinion Issued Elw And Issued Etn Included (124)",
  ["125"] = "Event Reason Code: All Capital Impaired 125 (125)",
  ["126"] = "Event Reason Code: Lack Of Requisites For Status Of Stock Distribution (126)",
  ["127"] = "Event Reason Code: Violation Of Disclosure Obligation (127)",
  ["128"] = "Event Reason Code: Other Public Benefit And Protection Of Investors And Market Control (128)",
  ["130"] = "Event Reason Code: Change Or Cancellation Of Electronic Registration Such As Reverse Stock Split Stock Split Etc 130 (130)",
  ["131"] = "Event Reason Code: End Of Delisting Suspension (131)",
  ["132"] = "Event Reason Code: Protection Of Investors Other Public Interest (132)",
  ["133"] = "Event Reason Code: Safeguard Deposit Excluding Common Stock (133)",
  ["134"] = "Event Reason Code: Expiration Of Subscription Right Exercising Period (134)",
  ["135"] = "Event Reason Code: Inappropriate Opinion About A Half Term Review (135)",
  ["136"] = "Event Reason Code: Refusal To Opinion About A Half Term Review (136)",
  ["137"] = "Event Reason Code: Shortage Of Total Sales (137)",
  ["138"] = "Event Reason Code: Shortage Of Stock Level (138)",
  ["139"] = "Event Reason Code: Shortage Of Market Cap (139)",
  ["140"] = "Event Reason Code: Less Than Krw 300 Million Of Trusted Capital (140)",
  ["141"] = "Event Reason Code: Maturity Of Trust Period Or Redemption Prior To Maturity (141)",
  ["144"] = "Event Reason Code: As A Result Of Backdoor Listing Assessment Followed By Merge Report Submission It Is Not Applicable To Backdoor Listing (144)",
  ["145"] = "Event Reason Code: As A Result Of Backdoor Listing Assessment Followed By Merge Report Submission It Is Applicable To Backdoor Listing But Meets The Requirements For Backdoor Listing (145)",
  ["146"] = "Event Reason Code: Designation Of Administrative Issue 146 (146)",
  ["147"] = "Event Reason Code: Application For Restoration Procedure Issued Elw And Issued Etn Included (147)",
  ["148"] = "Event Reason Code: Dismission Of Application For Restoration Procedure (148)",
  ["150"] = "Event Reason Code: Applicable To Designation Of Administration Issue Of Underlying Asset (150)",
  ["151"] = "Event Reason Code: Applicable To Delisting Standard Of Underlying Asset (151)",
  ["153"] = "Event Reason Code: Other Public Benefit And Protection Of Investors And Market Control Elw (153)",
  ["154"] = "Event Reason Code: Abrupt Movements Of Stock Prices And Trading Quantity By Rumor Important Issued Elw And Issued Etn Included (154)",
  ["155"] = "Event Reason Code: Disqualified Listing Corporation Lack Of Financial Conditions Such As Net Capital Ratio Elw (155)",
  ["156"] = "Event Reason Code: Completion Of Exercising Right Etc (156)",
  ["157"] = "Event Reason Code: Possession Of Issuers All El Ws (157)",
  ["158"] = "Event Reason Code: No Conclusion Of Lp Contract Etc (158)",
  ["159"] = "Event Reason Code: Possession Of Liquidity Providers All El Ws (159)",
  ["160"] = "Event Reason Code: No Settlement And A Possibility To Occur (160)",
  ["161"] = "Event Reason Code: Abrupt Movements Of Stock Prices And Trading Quantity By Rumor Financial Conditions Elw Etn (161)",
  ["162"] = "Event Reason Code: Bank Account Stop (162)",
  ["163"] = "Event Reason Code: Impaired Capital (163)",
  ["164"] = "Event Reason Code: Other Market Control 164 (164)",
  ["165"] = "Event Reason Code: Incorporation Of Holding Company Into Fully Owned Subsidiary (165)",
  ["166"] = "Event Reason Code: Operation Stop (166)",
  ["167"] = "Event Reason Code: Lack Of Asset Components Size And Liquidity (167)",
  ["168"] = "Event Reason Code: Lack Of Requisites For Asset Components Rei Ts (168)",
  ["169"] = "Event Reason Code: Lack Of Requisites For Dividends Ship Investment Company And Rei Ts (169)",
  ["171"] = "Event Reason Code: Calculations For Target Price And Index Are Temporarily Suspended Or Not Allowed (171)",
  ["172"] = "Event Reason Code: Intentional Negligent Habitual Violations Of Disclosure (172)",
  ["173"] = "Event Reason Code: No Change Of Liquidity Provider (173)",
  ["174"] = "Event Reason Code: Lack Of Derivatives Trade Counterpartys Credit Rating (174)",
  ["175"] = "Event Reason Code: Operating Report Or Closing Document Is Not Submitted (175)",
  ["176"] = "Event Reason Code: Business Is Suspended (176)",
  ["177"] = "Event Reason Code: Meet The Delisting Criteria For The Foreign Exchanges In Which The Instrument Is Listed (177)",
  ["178"] = "Event Reason Code: Others Contrary To Public Interest And Investor Protection (178)",
  ["179"] = "Event Reason Code: Spac Merger Listing Eligibility Examination Is Required 179 (179)",
  ["180"] = "Event Reason Code: Spac Merger Listing Eligibility Examination Is Not Required 180 (180)",
  ["181"] = "Event Reason Code: Spac Merger Boards Decision 181 (181)",
  ["182"] = "Event Reason Code: Spac Merger Cancel Or Deny After It Is Decided 182 (182)",
  ["183"] = "Event Reason Code: Spac Merger Decision Of General Meeting Of Stockholders When Violations Are Found 183 (183)",
  ["185"] = "Event Reason Code: Bankruptcy Petition (185)",
  ["186"] = "Event Reason Code: Designation Of Short Term Feverish Instrument 186 (186)",
  ["187"] = "Event Reason Code: Lack Of Requisites For No Of Shareholders For Class Share 187 (187)",
  ["188"] = "Event Reason Code: Lack Of Requisites For No Of Listed Class Shares 188 (188)",
  ["189"] = "Event Reason Code: Lack Of Requisites For Trading Quantity Of Class Share 189 (189)",
  ["190"] = "Event Reason Code: Lack Of Requisites For Market Cap Of Class Share (190)",
  ["191"] = "Event Reason Code: Other Market Control Right Warrant Excluded Issued Elw Included And Issued Etn (191)",
  ["192"] = "Event Reason Code: Other Market Control Right Warrant Issued Elw Excluded (192)",
  ["193"] = "Event Reason Code: Dismission Of Application For Restoration Procedure Etc (193)",
  ["194"] = "Event Reason Code: Temporary Halt Of Stock Price Index Calculation As Underlying Asset (194)",
  ["195"] = "Event Reason Code: Unfair Audit Opinion Refusal To Audit Opinion (195)",
  ["196"] = "Event Reason Code: Disqualified Listing Corporation Reason To Break Up By Act Of Law Elw Etn (196)",
  ["197"] = "Event Reason Code: Disqualified Listing Corporation Dishonor And Suspension Of Bank Transaction Elw Etn (197)",
  ["198"] = "Event Reason Code: Disqualification From Other Listed Corporation (198)",
  ["199"] = "Event Reason Code: Trouble With Individual Instrument 199 (199)",
  ["200"] = "Event Reason Code: Incapability Of Calculating Stock Price Index As Underlying Asset (200)",
  ["201"] = "Event Reason Code: Violations Of Disclosure For Listed Corporation (201)",
  ["202"] = "Event Reason Code: Others Contrary To Public Interest Investor Protection And Market Control (202)",
  ["203"] = "Event Reason Code: Issue Or Otc Derivatives Product Trading Business Approval Cancellation (203)",
  ["204"] = "Event Reason Code: Less Than 500 Billion Won Of Equity Capital (204)",
  ["205"] = "Event Reason Code: Credit Rating Is Less Than Investment Qualified Level (205)",
  ["206"] = "Event Reason Code: Disqualification From Issue Corporation Lack Of Financial Conditions Such As Net Capital Ratio Etn (206)",
  ["207"] = "Event Reason Code: Calculation Of Base Index Isnt Allowed Or Calculation Base Is Changed (207)",
  ["210"] = "Event Reason Code: Disqualification From Issue Corporation Business Activity Stop Elw Etn (210)",
  ["211"] = "Event Reason Code: Investment Warning And Risk (211)",
  ["212"] = "Event Reason Code: Occurrence Of Early Closing (212)",
  ["301"] = "Event Reason Code: Investment Warning And Risk Rise Of Stock Price After Designating An Risky Issue To Invest (301)",
  ["302"] = "Event Reason Code: Investment Precaution Issue (302)",
  ["303"] = "Event Reason Code: Consolidation Or Split Up Of Etn Stocks (303)",
  ["304"] = "Event Reason Code: Early Redemption Of Etn (304)",
  ["401"] = "Event Reason Code: Financial Reports Have Not Submitted (401)",
  ["402"] = "Event Reason Code: Inappropriate Or Refusal To Audit Opinion (402)",
  ["403"] = "Event Reason Code: Disqualification From Issue Corporation Reason To Break Up By Act Of Law New Securities (403)",
  ["404"] = "Event Reason Code: Disqualification From Issue Corporation Dishonor And Suspension Of Bank Transaction New Securities (404)",
  ["405"] = "Event Reason Code: Disqualification From Issue Corporation Business Activity Stop New Securities (405)",
  ["406"] = "Event Reason Code: Application For Restoration Procedure Or Bankruptcy Petition (406)",
  ["407"] = "Event Reason Code: Disqualification From Issue Corporation All Capital Impaired New Securities (407)",
  ["408"] = "Event Reason Code: Disqualification From Issue Corporation Other Public Benefit And Protection Of Investors New Securities (408)",
  ["409"] = "Event Reason Code: Restriction On Securities Transfer (409)",
  ["410"] = "Event Reason Code: Early Redemption Of Securities (410)",
  ["411"] = "Event Reason Code: Absence Of The Designated Counsellor (411)",
  ["412"] = "Event Reason Code: Termination Of Trust Contract (412)",
  ["413"] = "Event Reason Code: Failure Of Asset Protection From Bankruptcy (413)",
  ["414"] = "Event Reason Code: Shortage Of Listed Number Of Securities (414)",
  ["415"] = "Event Reason Code: New Securities Lack Of Requisites For Securities Dispersion (415)",
  ["416"] = "Event Reason Code: Request For Explanation Disclosure (416)",
  ["417"] = "Event Reason Code: Change Or Cancellation Of Electronic Registration (417)",
  ["418"] = "Event Reason Code: New Securities Other Public Benefit And Protection Of Investors (418)",
  ["419"] = "Event Reason Code: Multiple Class Fund X Class Beneficiary Certificate Occurrence Of Delisting Reason (419)",
  ["420"] = "Event Reason Code: Other Public Interest Investor Protection And Market Manangement (420)",
  ["421"] = "Event Reason Code: Significant Premium Discount (421)",
  ["422"] = "Event Reason Code: Investor Protection And Market Stability Required Due To Sudden Market Changes (422)",
  ["423"] = "Event Reason Code: Trading Volume Spike (423)",
  ["424"] = "Event Reason Code: Investment Caution Stock (424)",
  ["601"] = "Event Reason Code: Regarding News Report Or Rumor (601)",
  ["602"] = "Event Reason Code: Concerns Regarding Unfairness On Trade (602)",
  ["609"] = "Event Reason Code: Extraordinary Quotes Occur (609)",
  ["610"] = "Event Reason Code: Designation Of An Unfaithful Disclosure Company (610)",
  ["611"] = "Event Reason Code: Change Or Cancellation Of Electronic Registration Such As Reverse Stock Split Stock Split Etc 611 (611)",
  ["612"] = "Event Reason Code: Application For Restoration Procedure Issued Elw Included (612)",
  ["613"] = "Event Reason Code: Occurrence Of Reason To Designate Administration Issue (613)",
  ["614"] = "Event Reason Code: Occurrence Of Reason To Delist (614)",
  ["615"] = "Event Reason Code: No Submitted Regular Report (615)",
  ["616"] = "Event Reason Code: Investor Protection (616)",
  ["622"] = "Event Reason Code: Backdoor Listing Y N And Confirmationof The Requisites (622)",
  ["623"] = "Event Reason Code: Violation Of Declaration Period Of Inquiry Disclosure 623 (623)",
  ["624"] = "Event Reason Code: Investment Warning And Danger Rise Of Stock Price After Designating An Risky Issue To Invest (624)",
  ["625"] = "Event Reason Code: Target Of Comprehensive Review Of Listing Eligibility (625)",
  ["626"] = "Event Reason Code: Application For Bankruptcy (626)",
  ["627"] = "Event Reason Code: Resolution Of Investment Company For Open Type Business (627)",
  ["628"] = "Event Reason Code: Expiration Of Pre Emptive Right (628)",
  ["630"] = "Event Reason Code: Spac Merger Listing Eligibility Examination Is Required 630 (630)",
  ["631"] = "Event Reason Code: Spac Merger Listing Eligibility Examination Is Not Required 631 (631)",
  ["632"] = "Event Reason Code: Application For Voluntary Delisting (632)",
  ["633"] = "Event Reason Code: Other Market Control 633 (633)",
  ["634"] = "Event Reason Code: Lack Of Requisites For Trading Quantity Capital Reduction Consolidation At Par Value Etc (634)",
  ["651"] = "Event Reason Code: Bank Administration (651)",
  ["652"] = "Event Reason Code: Merger 652 (652)",
  ["653"] = "Event Reason Code: Split Ups (653)",
  ["654"] = "Event Reason Code: Business Transfer (654)",
  ["655"] = "Event Reason Code: Free Capital Increase (655)",
  ["656"] = "Event Reason Code: Capital Decrease (656)",
  ["657"] = "Event Reason Code: Profits Retirement (657)",
  ["658"] = "Event Reason Code: Stock Dividends (658)",
  ["659"] = "Event Reason Code: Stock Exchange Transfer (659)",
  ["660"] = "Event Reason Code: Others 660 (660)",
  ["666"] = "Event Reason Code: Collective Action Related To Securities (666)",
  ["672"] = "Event Reason Code: Violation Of Accounting Standard (672)",
  ["673"] = "Event Reason Code: Administrative Issue Designation Is Being Concerned (673)",
  ["674"] = "Event Reason Code: Contract For Sales Or Supply (674)",
  ["675"] = "Event Reason Code: Business Suspension For Critical Cause (675)",
  ["680"] = "Event Reason Code: Spac Merger Boards Decision 680 (680)",
  ["681"] = "Event Reason Code: Spac Merger Cancel Or Deny After It Is Decided 681 (681)",
  ["682"] = "Event Reason Code: Spac Merger Decision Of General Meeting Of Stockholders When Violations Are Found 682 (682)",
  ["683"] = "Event Reason Code: Designation Of Short Term Feverish Instrument 683 (683)",
  ["684"] = "Event Reason Code: Occurrence Of Reason To Designate Administration Issue For Class Share (684)",
  ["685"] = "Event Reason Code: Trouble With Individual Instrument 685 (685)",
  ["686"] = "Event Reason Code: Bdc Modified Audit Opinion (686)",
  ["687"] = "Event Reason Code: Bdc Occurrence Of A Delisting Event (687)",
  ["701"] = "Event Reason Code: Contract Termination Of The Designated Counselor (701)",
  ["702"] = "Event Reason Code: Occurrence Of Reason To Delist Konex Stock (702)",
  ["703"] = "Event Reason Code: Other Investor Protection (703)",
  ["B10"] = "Event Reason Code: Inquiry Disclosure Such As Rumor (B10)",
  ["B11"] = "Event Reason Code: No Submitted Business A Half Term Quarterly Report (B11)",
  ["B21"] = "Event Reason Code: Fail To Meet 0 Point 5 B Krw Of Capital (B21)",
  ["B23"] = "Event Reason Code: Audit Opinion Unfair Opinion Of Review (B23)",
  ["B24"] = "Event Reason Code: All Capital Impaired B 24 (B24)",
  ["B25"] = "Event Reason Code: Break Up (B25)",
  ["B26"] = "Event Reason Code: Dishonor Suspension Of Bank Transaction B 26 (B26)",
  ["B27"] = "Event Reason Code: Suspension Of Main Business (B27)",
  ["B28"] = "Event Reason Code: Disqualification Of The Investigation For Delisting Stock Rejection Of The Application Cancellation Of Decision On Commencement Disallowance Of Rehabilitation Plan And Decision On Abolition After The Application For Revival Procedure (B28)",
  ["B29"] = "Event Reason Code: False Entry Or Omission In The Examination Document For Listing (B29)",
  ["B30"] = "Event Reason Code: Material Breach Of Domestic Accounting Standard (B30)",
  ["B31"] = "Event Reason Code: Delisting For Making Other Public Benefit And Protection Of Investors (B31)",
  ["B40"] = "Event Reason Code: Designation Of Administrative Issue B 40 (B40)",
  ["B41"] = "Event Reason Code: Violation Of Declaration Period Of Inquiry Disclosure B 41 (B41)",
  ["B60"] = "Event Reason Code: Forgery Falsification Of Listed Securities (B60)",
  ["B70"] = "Event Reason Code: Regarding Commencement Of Restoration Procedure (B70)",
  ["B71"] = "Event Reason Code: Conversion Of Part Of Contingent Convertible Bond Into Stock Or Exemption Of Principal And Interest Payment Obligation (B71)",
  ["B80"] = "Event Reason Code: Dishonor Of Guarantee Organization Suspension Of Business (B80)",
  ["B90"] = "Event Reason Code: Others B 90 (B90)",
  ["B91"] = "Event Reason Code: Designation As Investment Precaution Bond (B91)",
  ["B99"] = "Event Reason Code: Arrival Of Maturity Date For Holiday (B99)",
  ["R01"] = "Event Reason Code: Partial Redemption (R01)",
  ["R02"] = "Event Reason Code: Redemption In Full (R02)",
  ["R03"] = "Event Reason Code: Delisting (R03)",
  ["R04"] = "Event Reason Code: Less Than Aa Of Rating (R04)",
  ["R05"] = "Event Reason Code: Exchange (R05)",
  ["R06"] = "Event Reason Code: Designation Of The Exchange (R06)",
  ["1100"] = "Event Reason Code: Report Has Not Submitted (1100)",
  ["1101"] = "Event Reason Code: Report Has Not Submitted Business Report (1101)",
  ["1102"] = "Event Reason Code: Report Has Not Submitted A Half Term Report (1102)",
  ["1103"] = "Event Reason Code: Report Has Not Submitted Quarterly Report (1103)",
  ["1200"] = "Event Reason Code: Audit Opinion (1200)",
  ["1201"] = "Event Reason Code: Unfair Audit Opinion For Three Consecutive Years (1201)",
  ["1202"] = "Event Reason Code: Refusal To Audit Opinion For Three Consecutive Years (1202)",
  ["1203"] = "Event Reason Code: Unfair Audit Opinion (1203)",
  ["1204"] = "Event Reason Code: Refusal To Audit Opinion (1204)",
  ["1205"] = "Event Reason Code: Restrictive Auditing Opinion Due To Limit Of Auditing Scope (1205)",
  ["1206"] = "Event Reason Code: Unfair Opinion Of A Half Term Review (1206)",
  ["1207"] = "Event Reason Code: Refusal To Opinion Of A Half Term Review (1207)",
  ["1300"] = "Event Reason Code: Business Activity Operation Stop Winding Up (1300)",
  ["1301"] = "Event Reason Code: Business Activity Stop (1301)",
  ["1302"] = "Event Reason Code: Suspension Of All Operations (1302)",
  ["1303"] = "Event Reason Code: Business License Cancellation (1303)",
  ["1304"] = "Event Reason Code: Suspension Of Operation For Six Months (1304)",
  ["1305"] = "Event Reason Code: Merger 1305 (1305)",
  ["1306"] = "Event Reason Code: Petition For Bankruptch Bankruptch (1306)",
  ["1307"] = "Event Reason Code: Court Order To Break Up Judgement (1307)",
  ["1308"] = "Event Reason Code: Resolution To Break Up (1308)",
  ["1309"] = "Event Reason Code: Occurrence Of Reason To Break Up In Prospectus (1309)",
  ["1400"] = "Event Reason Code: Dishonor Suspension Of Bank Transaction 1400 (1400)",
  ["1401"] = "Event Reason Code: Dishonor And Suspension Of Bank Transaction (1401)",
  ["1402"] = "Event Reason Code: Application For Corporate Reorganization Procedure And Dishonor (1402)",
  ["1403"] = "Event Reason Code: Application For Composition Procedure Dishonor (1403)",
  ["1500"] = "Event Reason Code: Imparied Capital (1500)",
  ["1501"] = "Event Reason Code: All Capital Impaired For Three Consecutive Years (1501)",
  ["1502"] = "Event Reason Code: All Capital Impaired 1502 (1502)",
  ["1503"] = "Event Reason Code: Imparied Capital More Than 50 Percent (1503)",
  ["1600"] = "Event Reason Code: Conditions Of Stock Distribution (1600)",
  ["1601"] = "Event Reason Code: Ratio Of Small Shareholders Is Less Than 10 Percent (1601)",
  ["1602"] = "Event Reason Code: Lack Of Requisites For Stock Distribution Less Than 200 Of Small Shareholders (1602)",
  ["1603"] = "Event Reason Code: Lack Of Requisites For Stock Distribution A Number Of Small Shareholdersstock Is Less Than 10 Percent (1603)",
  ["1604"] = "Event Reason Code: Lack Of Requisites For Stock Distribution Lack Of A Number Of Small Shareholders Securities (1604)",
  ["1605"] = "Event Reason Code: Largest Shareholders Of Shares More Than 80100 Lack Of Requisites For Stock Distribution (1605)",
  ["1700"] = "Event Reason Code: Requisities For Trading Quantity (1700)",
  ["1701"] = "Event Reason Code: Lack Of Requisites For Trading Quantity Average Monthly Trading Quantity Is Less Than 1 Percent (1701)",
  ["1702"] = "Event Reason Code: Lack Of Requisites For Trading Quantity Less Than 10b Krw Of Capital Less Than 2 Percent Of Trading Quantity (1702)",
  ["1703"] = "Event Reason Code: Lack Of Requisites For Trading Quantity More Than 10 B Krw Of Capital Less Than 1 Percent Of Trading Quantity (1703)",
  ["1800"] = "Event Reason Code: Company Liqudiation Composition (1800)",
  ["1801"] = "Event Reason Code: Application For Commencement Of Liquidation Procedure (1801)",
  ["1802"] = "Event Reason Code: Refusal Of Application For Commencement Of Liquidation Procedure (1802)",
  ["1803"] = "Event Reason Code: Withdrawal Cancellation Of Application For Commencement Of Liquidation Procedure (1803)",
  ["1804"] = "Event Reason Code: Rejection Of Application For Commencement Of Liquidation Procedure (1804)",
  ["1805"] = "Event Reason Code: Decided To Commence Liquidation Procedure (1805)",
  ["1806"] = "Event Reason Code: Decided To Approve A Liquidation Plan (1806)",
  ["1807"] = "Event Reason Code: Decided To Ablish Liquidation Procedure (1807)",
  ["1808"] = "Event Reason Code: Commencement Of Liquidation De Facto (1808)",
  ["1809"] = "Event Reason Code: Application For Commencement Of Composition Procedure (1809)",
  ["1810"] = "Event Reason Code: Rejection Of Application For Commencement Of Composition Procedure (1810)",
  ["1811"] = "Event Reason Code: Withdrawal Cancellation Of Application For Commencement Of Composition Procedure (1811)",
  ["1812"] = "Event Reason Code: Decided To Reject Application For Commencement Of Composition Procedure (1812)",
  ["1813"] = "Event Reason Code: Decided To Commence Composition Procedure (1813)",
  ["1814"] = "Event Reason Code: Decided To Abolish Composition Procedure (1814)",
  ["1815"] = "Event Reason Code: Composition Approval (1815)",
  ["1900"] = "Event Reason Code: Outside Director Audit Committee (1900)",
  ["1901"] = "Event Reason Code: Lack Of The Number Of Outside Directors (1901)",
  ["1902"] = "Event Reason Code: Lack Of Number Of Outside Directors Shortage In The First General Meeting (1902)",
  ["1903"] = "Event Reason Code: No Establishment Of Audit Committee (1903)",
  ["1904"] = "Event Reason Code: Lack Of Requisites For Audit Committee In Business Report (1904)",
  ["1905"] = "Event Reason Code: Lack Of Requisites For Audit Committee Shortage In The First General Meeting (1905)",
  ["2000"] = "Event Reason Code: Sales Stock Price Market Cap (2000)",
  ["2002"] = "Event Reason Code: Lack Of Stock Price Level (2002)",
  ["2003"] = "Event Reason Code: Lack Of Market Cap (2003)",
  ["2004"] = "Event Reason Code: Market Capitalization Shortfall (2004)",
  ["2005"] = "Event Reason Code: Insufficient Sales Less Than 10 Billion Won (2005)",
  ["2006"] = "Event Reason Code: Insufficient Sales Less Than 20 Billion Won (2006)",
  ["2007"] = "Event Reason Code: Insufficient Sales Less Than 30 Billion Won (2007)",
  ["2008"] = "Event Reason Code: Below Minimum Share Price Penny Stock 2008 (2008)",
  ["2100"] = "Event Reason Code: Others 2100 (2100)",
  ["2200"] = "Event Reason Code: Real Estate Investment Company (2200)",
  ["2201"] = "Event Reason Code: Lack Of Requisites For Asset Components (2201)",
  ["2202"] = "Event Reason Code: Lack Of Requisites For Dividends (2202)",
  ["2300"] = "Event Reason Code: Ship Investment Company (2300)",
  ["2301"] = "Event Reason Code: Lack Of Conditions For Income Distribution (2301)",
  ["2400"] = "Event Reason Code: Violation Of Disclosure Duty 2400 (2400)",
  ["2401"] = "Event Reason Code: Violation Of Disclosure Duty 2401 (2401)",
  ["2500"] = "Event Reason Code: Spac (2500)",
  ["2501"] = "Event Reason Code: Spac Disqualification Of The Executive 2501 (2501)",
  ["2502"] = "Event Reason Code: Spac Breach Of Placement Of Funds 2502 (2502)",
  ["2503"] = "Event Reason Code: Spac Violate Limits On Financing Activities 2503 (2503)",
  ["2504"] = "Event Reason Code: Spac Fail To Submit Application For Listing Eligibility Examination 2504 (2504)",
  ["2505"] = "Event Reason Code: Spac Fail To Meet The Issue Amount Of Stocks Etc Held By Financial Investment Company 2505 (2505)",
  ["4000"] = "Event Reason Code: Application For Revival Procedure (4000)",
  ["5100"] = "Event Reason Code: Designation Of Administrative Issue For Class Share (5100)",
  ["5101"] = "Event Reason Code: Lack Of Requisites For Stock Distribution Of Class Share (5101)",
  ["5102"] = "Event Reason Code: Lack Of Requisites For No Of Listed Class Shares Less Than 50000 Shares (5102)",
  ["5103"] = "Event Reason Code: Lack Of Requisites For Trading Quantity Of Class Share Average Monthly Trading Quantity Is Less Than 10000 Shares (5103)",
  ["5104"] = "Event Reason Code: Lack Of Market Cap Of Class Share Price Less Than 500 Million Krw For The Consecutive 30 Days 5104 (5104)",
  ["5200"] = "Event Reason Code: Etf Administrative Issue Designation (5200)",
  ["5201"] = "Event Reason Code: Less Than Krw 5 Billion Of Etf Trusted Capital And Total Net Asset (5201)",
  ["5202"] = "Event Reason Code: Less Than Krw 5 Million Of Etf Daily Average Trading Value During 6 Months (5202)",
  ["5300"] = "Event Reason Code: Etn Administrative Issue Designation (5300)",
  ["5301"] = "Event Reason Code: Less Than Krw 5 Billion Of Etn Issue Scale (5301)",
  ["5302"] = "Event Reason Code: Less Than Krw 5 Million Of Etn Daily Average Trading Value During 6 Months (5302)",
  ["5303"] = "Event Reason Code: Etn Other Investor Protection (5303)",
  ["5401"] = "Event Reason Code: Occurrence Of Delisting Reason (5401)",
  ["5500"] = "Event Reason Code: New Securities Designation Of Instruments For Monitoring (5500)",
  ["5501"] = "Event Reason Code: New Securities Non Submission Of Final Accounts Report (5501)",
  ["5502"] = "Event Reason Code: New Securities Non Submission Of Semiannual Final Accounts Report (5502)",
  ["5503"] = "Event Reason Code: New Securities Semiannual Adverse Opinion (5503)",
  ["5504"] = "Event Reason Code: New Securities Semiannaul Disclaimer Of Opinion (5504)",
  ["5505"] = "Event Reason Code: New Securities Qualified Opinion Due To Audit Limitation (5505)",
  ["5506"] = "Event Reason Code: New Securities Capital Impairment (5506)",
  ["5507"] = "Event Reason Code: New Securities Termination Of A Contract Of Designated Counsellor (5507)",
  ["5508"] = "Event Reason Code: New Securities Termination Of Contracts Related To Asset Protection From Bankrupcy (5508)",
  ["5509"] = "Event Reason Code: New Securities Lacking Requirement Of Stock Distribution Status (5509)",
  ["5510"] = "Event Reason Code: New Securities Shortfall Of Listing Instruments (5510)",
  ["5511"] = "Event Reason Code: New Securities Not Implement Requests To Rectify By The Exchange For The Violation On The Duty To Report (5511)",
  ["5512"] = "Event Reason Code: New Securities Managing Other Markets (5512)",
  ["5600"] = "Event Reason Code: Designation Of Multiple Class Fund X Class Beneficiary Certificate For Monitoring (5600)",
  ["5601"] = "Event Reason Code: The Trust Principal And Total Net Asset Value Of Multiple Class Fund X Class Beneficiary Certificate Are Less Than 5 Billion Krw (5601)",
  ["5602"] = "Event Reason Code: In Case Of Receiving A Corrective Order From The Innovative Financial Services (5602)",
  ["5603"] = "Event Reason Code: In Case Of Withrawal Of Designation Requested By The Innovative Financial Services (5603)",
  ["5604"] = "Event Reason Code: In Case Of Suspension Order From The Innovative Financial Services (5604)",
  ["6023"] = "Event Reason Code: Fail To Meet Three Billion Krw Of Sales (6023)",
  ["6024"] = "Event Reason Code: During The Third Quarter Excess 50 Percent Of The Second Quarter Equity Capital Occur Loss Of Before Corporate Tax Continued Business (6024)",
  ["6027"] = "Event Reason Code: Less Than 1 Billion Krw Of Equity Capital (6027)",
  ["6028"] = "Event Reason Code: No Review Report Within 10 Days Has Been Declared Since Following Date Of Legal Submit Period Of A Half Term Report (6028)",
  ["6034"] = "Event Reason Code: Poor Trading Performance (6034)",
  ["6035"] = "Event Reason Code: Unfaithful Disclosure (6035)",
  ["6036"] = "Event Reason Code: Lack Of Requisites For Securities Dispersion (6036)",
  ["6037"] = "Event Reason Code: No Submitted Business Report (6037)",
  ["6038"] = "Event Reason Code: No Submitted A Half Term Report (6038)",
  ["6039"] = "Event Reason Code: No Submitted Quarterly Report (6039)",
  ["6040"] = "Event Reason Code: Lack Of Number Of Outside Directors 6040 (6040)",
  ["6041"] = "Event Reason Code: Lack Of Requisites For Constitution Or No Constituted Audit Committee (6041)",
  ["6042"] = "Event Reason Code: No Regular General Meeting Or No Approval Of Financial Statement (6042)",
  ["6043"] = "Event Reason Code: Violation To Financial Management Standard (6043)",
  ["6044"] = "Event Reason Code: Application For Commencement Of Restoration Procedure (6044)",
  ["6045"] = "Event Reason Code: Less Than 4 Billion Krw Of Market Cap For Thirty Consecutive Days (6045)",
  ["6046"] = "Event Reason Code: Consecutive Loss Occurred During The 4 Th Quarter (6046)",
  ["6047"] = "Event Reason Code: Petition For Bankruptcy (6047)",
  ["6048"] = "Event Reason Code: Spac Disqualification Of The Executive 6048 (6048)",
  ["6049"] = "Event Reason Code: Spac Breach Of Placement Of Funds 6049 (6049)",
  ["6050"] = "Event Reason Code: Spac Violate Limits On Financing Activities 6050 (6050)",
  ["6051"] = "Event Reason Code: Spac Fail To Submit Application For Listing Eligibility Examination 6051 (6051)",
  ["6052"] = "Event Reason Code: Spac Fail To Meet The Issue Amount Of Stocks Etc Held By Financial Investment Company 6052 (6052)",
  ["6053"] = "Event Reason Code: Foreign Companys Accounting Standards Changes (6053)",
  ["6054"] = "Event Reason Code: Foreign Companys Violation Of Obligation To Designate An Auditor Appointment 6054 (6054)",
  ["6060"] = "Event Reason Code: Below Minimum Share Price Penny Stock 6060 (6060)",
  ["6101"] = "Event Reason Code: Designation Of Administrative Issue For Common Stock (6101)",
  ["6102"] = "Event Reason Code: Lack Of Requisites For No Of Listed Class Shares 6102 (6102)",
  ["6103"] = "Event Reason Code: Lack Of Requisites For Trading Quantity Of Class Share 6103 (6103)",
  ["6104"] = "Event Reason Code: Lack Of Requisites For No Of Shareholders For Class Share 6104 (6104)",
  ["6105"] = "Event Reason Code: Lack Of Market Cap Of Class Share Price Less Than 500 Million Krw For The Consecutive 30 Days 6105 (6105)",
  ["6106"] = "Event Reason Code: Bdc Investment Company Less Than 5 Billion Won Of Equity Capital (6106)",
  ["6107"] = "Event Reason Code: Bdc Investment Company Exceeding The Permitted Number Of Disclosure Violations (6107)",
  ["6108"] = "Event Reason Code: Bdc Investment Company Measures Imposed By The Financial Services Commission Due To Non Compliance With Investment Ratio Requirements And Violations Of Operational Regulations (6108)",
  ["6109"] = "Event Reason Code: Bdc Investment Company Modified Audit Opinion (6109)",
  ["6110"] = "Event Reason Code: Bdc Investment Company Disposal Of Locked Up Shares (6110)",
  ["6111"] = "Event Reason Code: Bdc Beneficiary Certificate Less Than 5 Billion Won Of The Trust Principal (6111)",
  ["6112"] = "Event Reason Code: Bdc Beneficiary Certificate Exceeding The Permitted Number Of Disclosure Violations (6112)",
  ["6113"] = "Event Reason Code: Bdc Beneficiary Certificate Measures Imposed By The Financial Services Commission Due To Non Compliance With Investment Ratio Requirements And Violations Of Operational Regulations (6113)",
  ["6114"] = "Event Reason Code: Bdc Beneficiary Certificate Modified Audit Opinion (6114)",
  ["6115"] = "Event Reason Code: Bdc Beneficiary Certificate Disposal Of Locked Up Shares (6115)",
  ["1"] = "Event Reason Code: Merger 1 (1)",
  ["2"] = "Event Reason Code: Share Exchange (2)",
  ["3"] = "Event Reason Code: Swap (3)",
  ["4"] = "Event Reason Code: Business Acquisition (4)",
  ["00"] = "Event Reason Code: Not Applicable 00 (00)",
  ["6016"] = "Event Reason Code: Qualified By Going Concern Uncertainty (6016)",
  ["6017"] = "Event Reason Code: Foreign Companys Violation Of Obligation To Designate An Auditor Appointment 6017 (6017)",
  ["6019"] = "Event Reason Code: Semiannual More Than 50 Percent Capital Impaired (6019)",
  ["6020"] = "Event Reason Code: Semiannual Less Than A Billion Won Of Equity Capital (6020)",
  ["6021"] = "Event Reason Code: Adverse Opinion In Semiannual Audit (6021)",
  ["1002"] = "Event Reason Code: Investment Warning Issue (1002)",
  ["1003"] = "Event Reason Code: Investment Danger Issue (1003)",
  ["3001"] = "Event Reason Code: Disparate Ratio (3001)",
  ["04"] = "Event Reason Code: Resolution Of Meeting Of Bondholders (04)",
  ["05"] = "Event Reason Code: Concerns Regarding Credit Of Corporate Bond And Surge Plunge In Prices (05)",
  ["06"] = "Event Reason Code: Designation Alert Others (06)",
  ["99"] = "Event Reason Code: Designation (99)",
  ["11"] = "Event Reason Code: Designation All Capital Impaired (11)",
  ["12"] = "Event Reason Code: Designation No Submitted Regular Report (12)",
  ["13"] = "Event Reason Code: No Submitted Quarterly A Half Term Report (13)",
  ["14"] = "Event Reason Code: Denial Or Inappropriate Opinion About A Review (14)",
  ["15"] = "Event Reason Code: Denial Or Inappropriate Auditing Opinion (15)",
  ["16"] = "Event Reason Code: Restrictive Limit Of Scope Of Auditing Opinion (16)",
  ["17"] = "Event Reason Code: Restrictive Limit Of Scope Of Auditing Opinion For Two Consecutive Years (17)",
  ["18"] = "Event Reason Code: Designation Others (18)",
  ["1000"] = "Event Reason Code: Single Price Auction (1000)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.event_reason_code.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.event_reason_code.labels[value] or "Event Reason Code: Unknown("..value..")"
end

-- Dissect: Event Reason Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.event_reason_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.event_reason_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.event_reason_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.event_reason_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Event Start Date: Start date of Issue Event.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.event_start_date = {}

-- Size: Event Start Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.event_start_date.size = 8

-- Display: Event Start Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.event_start_date.display = function(value)
  if #value < 8 then
    return "Event Start Date: "..value
  end

  return "Event Start Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Event Start Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.event_start_date.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.event_start_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.event_start_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.event_start_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Event Type Code: Event Type Code 01: Trading Halt 02: Oversight Issues 03: Unfaithful Disclosure
-- 04: Liquidation Trade 05: Backdoor Listing 06: Abeyance of Collateralized Security 07: Superior
-- Corporate Governance 08:.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.event_type_code = {}

-- Size: Event Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.event_type_code.size = 2

-- Display: Event Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.event_type_code.labels = {
  ["01"] = "Event Type Code: Trading Halt (01)",
  ["02"] = "Event Type Code: Administrative Issues (02)",
  ["03"] = "Event Type Code: Unfaithful Disclosure (03)",
  ["04"] = "Event Type Code: Liquidation Trade (04)",
  ["05"] = "Event Type Code: Backdoor Listing (05)",
  ["06"] = "Event Type Code: Abeyance Of Collateralized Security (06)",
  ["07"] = "Event Type Code: Superior Corporate Governance (07)",
  ["08"] = "Event Type Code: Covered Short Selling Not Allowed (08)",
  ["09"] = "Event Type Code: Regulation S (09)",
  ["10"] = "Event Type Code: Venture Company Designation (10)",
  ["11"] = "Event Type Code: Investment Caution Issues (11)",
  ["12"] = "Event Type Code: Short Term Feverish Issues (12)",
  ["13"] = "Event Type Code: Trading Closure (13)",
  ["14"] = "Event Type Code: Super Low Liquidity Issues (14)",
  ["15"] = "Event Type Code: Investment Precaution Bond (15)",
  ["16"] = "Event Type Code: Abnormal Rise Issues (16)",
  ["17"] = "Event Type Code: Overheated Short Selling Issues (17)",
  ["18"] = "Event Type Code: Optional Lp System (18)",
  ["19"] = "Event Type Code: Investment Precaution (19)",
  ["20"] = "Event Type Code: Preferred Stocks With Lesser Shares (20)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.event_type_code.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.event_type_code.labels[value] or "Event Type Code: Unknown("..value..")"
end

-- Dissect: Event Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.event_type_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.event_type_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.event_type_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.event_type_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exercise Price Of Elw Or Bw: Exercise Price of ELW or BW.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.exercise_price_of_elw_or_bw = {}

-- Size: Exercise Price Of Elw Or Bw
koscom_mdcsrealtime_equityderivatives_exture_v2_021.exercise_price_of_elw_or_bw.size = 13

-- Display: Exercise Price Of Elw Or Bw
koscom_mdcsrealtime_equityderivatives_exture_v2_021.exercise_price_of_elw_or_bw.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.exercise_price_of_elw_or_bw.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Exercise Price Of Elw Or Bw: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 3 then
    return "Exercise Price Of Elw Or Bw: "..text.." (expected 3 places)"
  end

  return "Exercise Price Of Elw Or Bw: "..text
end

-- Dissect: Exercise Price Of Elw Or Bw
koscom_mdcsrealtime_equityderivatives_exture_v2_021.exercise_price_of_elw_or_bw.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.exercise_price_of_elw_or_bw.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.exercise_price_of_elw_or_bw, range, value, "Exercise Price Of Elw Or Bw: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Exercise Price Of Elw Or Bw is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.exercise_price_of_elw_or_bw.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.exercise_price_of_elw_or_bw, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exercise Ratio: Exercise Ratio.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.exercise_ratio = {}

-- Size: Exercise Ratio
koscom_mdcsrealtime_equityderivatives_exture_v2_021.exercise_ratio.size = 7

-- Display: Exercise Ratio
koscom_mdcsrealtime_equityderivatives_exture_v2_021.exercise_ratio.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.exercise_ratio.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Exercise Ratio: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 2 then
    return "Exercise Ratio: "..text.." (expected 2 places)"
  end

  return "Exercise Ratio: "..text
end

-- Dissect: Exercise Ratio
koscom_mdcsrealtime_equityderivatives_exture_v2_021.exercise_ratio.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.exercise_ratio.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.exercise_ratio, range, value, "Exercise Ratio: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Exercise Ratio is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.exercise_ratio.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.exercise_ratio, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exercising Period: Exercising Period.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.exercising_period = {}

-- Size: Exercising Period
koscom_mdcsrealtime_equityderivatives_exture_v2_021.exercising_period.size = 8

-- Display: Exercising Period
koscom_mdcsrealtime_equityderivatives_exture_v2_021.exercising_period.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Exercising Period: No Value"
  end

  if #value < 8 then
    return "Exercising Period: "..value
  end

  return "Exercising Period: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Exercising Period
koscom_mdcsrealtime_equityderivatives_exture_v2_021.exercising_period.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.exercising_period.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.exercising_period.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Exercising Period: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.exercising_period, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Expiration Date: Expiration Date.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.expiration_date = {}

-- Size: Expiration Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.expiration_date.size = 8

-- Display: Expiration Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.expiration_date.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Expiration Date: No Value"
  end

  if #value < 8 then
    return "Expiration Date: "..value
  end

  return "Expiration Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Expiration Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.expiration_date.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.expiration_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.expiration_date.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Expiration Date: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.expiration_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Expiration Date For Right: Expiration Date for Right.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.expiration_date_for_right = {}

-- Size: Expiration Date For Right
koscom_mdcsrealtime_equityderivatives_exture_v2_021.expiration_date_for_right.size = 8

-- Display: Expiration Date For Right
koscom_mdcsrealtime_equityderivatives_exture_v2_021.expiration_date_for_right.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Expiration Date For Right: No Value"
  end

  if #value < 8 then
    return "Expiration Date For Right: "..value
  end

  return "Expiration Date For Right: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Expiration Date For Right
koscom_mdcsrealtime_equityderivatives_exture_v2_021.expiration_date_for_right.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.expiration_date_for_right.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.expiration_date_for_right.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Expiration Date For Right: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.expiration_date_for_right, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Filler 1: Reserved filler. ASCII spaces.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.filler_1 = {}

-- Size: Filler 1
koscom_mdcsrealtime_equityderivatives_exture_v2_021.filler_1.size = 1

-- Parse: Filler 1
koscom_mdcsrealtime_equityderivatives_exture_v2_021.filler_1.parse = TvbRange.bytes

-- Display: Filler 1
koscom_mdcsrealtime_equityderivatives_exture_v2_021.filler_1.display = function(value)
  return "Filler 1: "..value
end

-- Dissect: Filler 1
koscom_mdcsrealtime_equityderivatives_exture_v2_021.filler_1.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.filler_1.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.filler_1.parse(range):tohex(false, " ")
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.filler_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.filler_1, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Filler 3: Reserved filler. ASCII spaces.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.filler_3 = {}

-- Size: Filler 3
koscom_mdcsrealtime_equityderivatives_exture_v2_021.filler_3.size = 3

-- Parse: Filler 3
koscom_mdcsrealtime_equityderivatives_exture_v2_021.filler_3.parse = TvbRange.bytes

-- Display: Filler 3
koscom_mdcsrealtime_equityderivatives_exture_v2_021.filler_3.display = function(value)
  return "Filler 3: "..value
end

-- Dissect: Filler 3
koscom_mdcsrealtime_equityderivatives_exture_v2_021.filler_3.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.filler_3.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.filler_3.parse(range):tohex(false, " ")
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.filler_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.filler_3, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Filler 4: Reserved filler. Always 4 ASCII space characters.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.filler_4 = {}

-- Size: Filler 4
koscom_mdcsrealtime_equityderivatives_exture_v2_021.filler_4.size = 4

-- Parse: Filler 4
koscom_mdcsrealtime_equityderivatives_exture_v2_021.filler_4.parse = TvbRange.bytes

-- Display: Filler 4
koscom_mdcsrealtime_equityderivatives_exture_v2_021.filler_4.display = function(value)
  return "Filler 4: "..value
end

-- Dissect: Filler 4
koscom_mdcsrealtime_equityderivatives_exture_v2_021.filler_4.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.filler_4.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.filler_4.parse(range):tohex(false, " ")
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.filler_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.filler_4, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Filler 8: Filler 8.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.filler_8 = {}

-- Size: Filler 8
koscom_mdcsrealtime_equityderivatives_exture_v2_021.filler_8.size = 8

-- Parse: Filler 8
koscom_mdcsrealtime_equityderivatives_exture_v2_021.filler_8.parse = TvbRange.bytes

-- Display: Filler 8
koscom_mdcsrealtime_equityderivatives_exture_v2_021.filler_8.display = function(value)
  return "Filler 8: "..value
end

-- Dissect: Filler 8
koscom_mdcsrealtime_equityderivatives_exture_v2_021.filler_8.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.filler_8.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.filler_8.parse(range):tohex(false, " ")
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.filler_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.filler_8, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- First Best Order Permission Type Code: Bitwise opration 1: FAS (Fill And Stay) 2: FOK (Fill Or
-- Kill) 4: FAK (Fill And Kill) 8: GTS (Good for the Session) 16: GTC (Good Till Cancel) 32: GTD
-- (Good Till Date).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.first_best_order_permission_type_code = {}

-- Size: First Best Order Permission Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.first_best_order_permission_type_code.size = 5

-- Display: First Best Order Permission Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.first_best_order_permission_type_code.display = function(value)
  return "First Best Order Permission Type Code: "..value
end

-- Dissect: First Best Order Permission Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.first_best_order_permission_type_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.first_best_order_permission_type_code.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.first_best_order_permission_type_code, range, value, "First Best Order Permission Type Code: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "First Best Order Permission Type Code is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.first_best_order_permission_type_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.first_best_order_permission_type_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Futures Basis Price: Futures basis price (10 ASCII digits with 2 implied decimal places).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.futures_basis_price = {}

-- Size: Futures Basis Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.futures_basis_price.size = 10

-- Display: Futures Basis Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.futures_basis_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.futures_basis_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Futures Basis Price: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 2 then
    return "Futures Basis Price: "..text.." (expected 2 places)"
  end

  return "Futures Basis Price: "..text
end

-- Dissect: Futures Basis Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.futures_basis_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.futures_basis_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.futures_basis_price, range, value, "Futures Basis Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Futures Basis Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.futures_basis_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.futures_basis_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Group Code: Bond Prime Index Group Code. JA000 group identifier; check the TR-CODE for the
-- specific group.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.group_code = {}

-- Size: Group Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.group_code.size = 5

-- Display: Group Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.group_code.labels = {
  ["00000"] = "Group Code: Composite Index (00000)",
  ["10000"] = "Group Code: Ktb (10000)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.group_code.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.group_code.labels[value] or "Group Code: Unknown("..value..")"
end

-- Dissect: Group Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.group_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.group_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.group_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.group_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Group Number: Group Number.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.group_number = {}

-- Size: Group Number
koscom_mdcsrealtime_equityderivatives_exture_v2_021.group_number.size = 5

-- Display: Group Number
koscom_mdcsrealtime_equityderivatives_exture_v2_021.group_number.display = function(value)
  return "Group Number: "..value
end

-- Dissect: Group Number
koscom_mdcsrealtime_equityderivatives_exture_v2_021.group_number.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.group_number.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.group_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.group_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Highest Order Price: An upper limit price of an issue of which base price is settled with today's
-- single price.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.highest_order_price = {}

-- Size: Highest Order Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.highest_order_price.size = 11

-- Display: Highest Order Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.highest_order_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.highest_order_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Highest Order Price: No Value"
  end

  return "Highest Order Price: "..text
end

-- Dissect: Highest Order Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.highest_order_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.highest_order_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.highest_order_price, range, value, "Highest Order Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Highest Order Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.highest_order_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.highest_order_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Index: Current index value (9 ASCII digits with 2 implied decimal places).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.index = {}

-- Size: Index
koscom_mdcsrealtime_equityderivatives_exture_v2_021.index.size = 9

-- Display: Index
koscom_mdcsrealtime_equityderivatives_exture_v2_021.index.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.index.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Index: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 2 then
    return "Index: "..text.." (expected 2 places)"
  end

  return "Index: "..text
end

-- Dissect: Index
koscom_mdcsrealtime_equityderivatives_exture_v2_021.index.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.index, range, value, "Index: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Index is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.index, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Index Accumulated Trading Value: Accumulated trading value of the index constituents (12 ASCII
-- digits). Unit: Million KRW.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_accumulated_trading_value = {}

-- Size: Index Accumulated Trading Value
koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_accumulated_trading_value.size = 12

-- Display: Index Accumulated Trading Value
koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_accumulated_trading_value.display = function(value)
  return "Index Accumulated Trading Value: "..value
end

-- Dissect: Index Accumulated Trading Value
koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_accumulated_trading_value.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_accumulated_trading_value.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.index_accumulated_trading_value, range, value, "Index Accumulated Trading Value: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Index Accumulated Trading Value is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_accumulated_trading_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.index_accumulated_trading_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Index Asset Classification Id 1: *Level 1_classification(2 digits) + Level 2_classification(2
-- digits) + Level 3 classification(2 digits). - '00' is marked in case the value(s) of each
-- classification is(are) omitted. However, the valu.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_asset_classification_id_1 = {}

-- Size: Index Asset Classification Id 1
koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_asset_classification_id_1.size = 6

-- Display: Index Asset Classification Id 1
koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_asset_classification_id_1.display = function(value)
  if value == "010000" then
    return "Index Asset Classification Id 1: Stock (010000)"
  end
  if value == "010100" then
    return "Index Asset Classification Id 1: Stock Market Representative (010100)"
  end
  if value == "010200" then
    return "Index Asset Classification Id 1: Stock Industrial Sector (010200)"
  end
  if value == "010201" then
    return "Index Asset Classification Id 1: Stock Industrial Sector Construction (010201)"
  end
  if value == "010202" then
    return "Index Asset Classification Id 1: Stock Industrial Sector Heavy Industries (010202)"
  end
  if value == "010203" then
    return "Index Asset Classification Id 1: Stock Industrial Sector Industrials (010203)"
  end
  if value == "010204" then
    return "Index Asset Classification Id 1: Stock Industrial Sector Financials (010204)"
  end
  if value == "010205" then
    return "Index Asset Classification Id 1: Stock Industrial Sector Energy And Chemicals (010205)"
  end
  if value == "010206" then
    return "Index Asset Classification Id 1: Stock Industrial Sector Consumer Discretionary 010206 (010206)"
  end
  if value == "010207" then
    return "Index Asset Classification Id 1: Stock Industrial Sector Consumer Staples (010207)"
  end
  if value == "010208" then
    return "Index Asset Classification Id 1: Stock Industrial Sector Health Care (010208)"
  end
  if value == "010209" then
    return "Index Asset Classification Id 1: Stock Industrial Sector It (010209)"
  end
  if value == "010210" then
    return "Index Asset Classification Id 1: Stock Industrial Sector Steels And Materials (010210)"
  end
  if value == "010211" then
    return "Index Asset Classification Id 1: Stock Industrial Sector Industry Theme (010211)"
  end
  if value == "010212" then
    return "Index Asset Classification Id 1: Stock Industrial Sector Consumer Discretionary 010212 (010212)"
  end
  if value == "010213" then
    return "Index Asset Classification Id 1: Stock Industrial Sector Communication Service (010213)"
  end
  if value == "010300" then
    return "Index Asset Classification Id 1: Stock Strategy (010300)"
  end
  if value == "010301" then
    return "Index Asset Classification Id 1: Stock Strategy Value (010301)"
  end
  if value == "010302" then
    return "Index Asset Classification Id 1: Stock Strategy Growth (010302)"
  end
  if value == "010303" then
    return "Index Asset Classification Id 1: Stock Strategy Dividend (010303)"
  end
  if value == "010304" then
    return "Index Asset Classification Id 1: Stock Strategy Volatility (010304)"
  end
  if value == "010305" then
    return "Index Asset Classification Id 1: Stock Strategy Structuralization (010305)"
  end
  if value == "010306" then
    return "Index Asset Classification Id 1: Stock Strategy Corporate Group (010306)"
  end
  if value == "010307" then
    return "Index Asset Classification Id 1: Stock Strategy Strategy Theme (010307)"
  end
  if value == "010308" then
    return "Index Asset Classification Id 1: Stock Strategy Balanced Quantitative (010308)"
  end
  if value == "010400" then
    return "Index Asset Classification Id 1: Stock Size (010400)"
  end
  if value == "010401" then
    return "Index Asset Classification Id 1: Stock Size Large Cap (010401)"
  end
  if value == "010402" then
    return "Index Asset Classification Id 1: Stock Size Mid Cap (010402)"
  end
  if value == "010403" then
    return "Index Asset Classification Id 1: Stock Size Small Cap (010403)"
  end
  if value == "010500" then
    return "Index Asset Classification Id 1: Stock Single Stock (010500)"
  end
  if value == "020000" then
    return "Index Asset Classification Id 1: Bond (020000)"
  end
  if value == "020100" then
    return "Index Asset Classification Id 1: Bond Balanced (020100)"
  end
  if value == "020101" then
    return "Index Asset Classification Id 1: Bond Balanced Short Term (020101)"
  end
  if value == "020102" then
    return "Index Asset Classification Id 1: Bond Balanced Mid Term (020102)"
  end
  if value == "020103" then
    return "Index Asset Classification Id 1: Bond Balanced Long Term (020103)"
  end
  if value == "020200" then
    return "Index Asset Classification Id 1: Bond Public Bond (020200)"
  end
  if value == "020201" then
    return "Index Asset Classification Id 1: Bond Public Bond Short Term (020201)"
  end
  if value == "020202" then
    return "Index Asset Classification Id 1: Bond Public Bond Mid Term (020202)"
  end
  if value == "020203" then
    return "Index Asset Classification Id 1: Bond Public Bond Long Term (020203)"
  end
  if value == "020300" then
    return "Index Asset Classification Id 1: Bond Corporate Bond (020300)"
  end
  if value == "020301" then
    return "Index Asset Classification Id 1: Bond Corporate Bond Short Term (020301)"
  end
  if value == "020302" then
    return "Index Asset Classification Id 1: Bond Corporate Bond Mid Term (020302)"
  end
  if value == "020303" then
    return "Index Asset Classification Id 1: Bond Corporate Bond Long Term (020303)"
  end
  if value == "030000" then
    return "Index Asset Classification Id 1: Raw Materials (030000)"
  end
  if value == "030100" then
    return "Index Asset Classification Id 1: Raw Materials Mixed (030100)"
  end
  if value == "030200" then
    return "Index Asset Classification Id 1: Raw Materials Metal (030200)"
  end
  if value == "030201" then
    return "Index Asset Classification Id 1: Raw Materials Metal Mixed (030201)"
  end
  if value == "030202" then
    return "Index Asset Classification Id 1: Raw Materials Metal Gold (030202)"
  end
  if value == "030203" then
    return "Index Asset Classification Id 1: Raw Materials Metal Silver (030203)"
  end
  if value == "030204" then
    return "Index Asset Classification Id 1: Raw Materials Metal Copper (030204)"
  end
  if value == "030205" then
    return "Index Asset Classification Id 1: Raw Materials Metal Palladium (030205)"
  end
  if value == "030300" then
    return "Index Asset Classification Id 1: Raw Materials Energy (030300)"
  end
  if value == "030301" then
    return "Index Asset Classification Id 1: Raw Materials Energy Mixed (030301)"
  end
  if value == "030302" then
    return "Index Asset Classification Id 1: Raw Materials Energy Crude Oil (030302)"
  end
  if value == "030303" then
    return "Index Asset Classification Id 1: Raw Materials Energy Natural Gas (030303)"
  end
  if value == "030400" then
    return "Index Asset Classification Id 1: Raw Materials Agricultural Product (030400)"
  end
  if value == "030401" then
    return "Index Asset Classification Id 1: Raw Materials Agricultural Product Mixed (030401)"
  end
  if value == "030402" then
    return "Index Asset Classification Id 1: Raw Materials Agricultural Product Soybean (030402)"
  end
  if value == "030403" then
    return "Index Asset Classification Id 1: Raw Materials Agricultural Product Corn (030403)"
  end
  if value == "030404" then
    return "Index Asset Classification Id 1: Raw Materials Agricultural Product Wheat (030404)"
  end
  if value == "040000" then
    return "Index Asset Classification Id 1: Real Estate (040000)"
  end
  if value == "040100" then
    return "Index Asset Classification Id 1: Real Estate Rei Ts (040100)"
  end
  if value == "050000" then
    return "Index Asset Classification Id 1: Currency (050000)"
  end
  if value == "050100" then
    return "Index Asset Classification Id 1: Currency Usd (050100)"
  end
  if value == "050200" then
    return "Index Asset Classification Id 1: Currency Cnh (050200)"
  end
  if value == "050300" then
    return "Index Asset Classification Id 1: Currency Jpy (050300)"
  end
  if value == "050400" then
    return "Index Asset Classification Id 1: Currency Euro (050400)"
  end
  if value == "050500" then
    return "Index Asset Classification Id 1: Currency Mxn (050500)"
  end
  if value == "050600" then
    return "Index Asset Classification Id 1: Currency Inr (050600)"
  end
  if value == "060000" then
    return "Index Asset Classification Id 1: Balanced Asset (060000)"
  end
  if value == "060100" then
    return "Index Asset Classification Id 1: Balanced Asset Equity And Bond (060100)"
  end
  if value == "060200" then
    return "Index Asset Classification Id 1: Balanced Asset Equity And Currency (060200)"
  end
  if value == "060300" then
    return "Index Asset Classification Id 1: Balanced Asset Bond And Rei Ts (060300)"
  end
  if value == "070000" then
    return "Index Asset Classification Id 1: Volatility (070000)"
  end
  if value == "070100" then
    return "Index Asset Classification Id 1: Volatility Vix (070100)"
  end
  if value == "080000" then
    return "Index Asset Classification Id 1: Others (080000)"
  end

  -- Check if field has value
  if value == nil or value == '' then
    return "Index Asset Classification Id 1: No Value"
  end

  return "Index Asset Classification Id 1: Unknown("..value..")"
end

-- Dissect: Index Asset Classification Id 1
koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_asset_classification_id_1.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_asset_classification_id_1.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_asset_classification_id_1.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Index Asset Classification Id 1: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.index_asset_classification_id_1, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Index Asset Classification Id 2: *Level 1_classification(2 digits) + Level 2_classification(2
-- digits) + Level 3 classification(2 digits). - '00' is marked in case the value(s) of each
-- classification is(are) omitted. However, the valu.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_asset_classification_id_2 = {}

-- Size: Index Asset Classification Id 2
koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_asset_classification_id_2.size = 6

-- Display: Index Asset Classification Id 2
koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_asset_classification_id_2.display = function(value)
  if value == "010000" then
    return "Index Asset Classification Id 2: Stock (010000)"
  end
  if value == "010100" then
    return "Index Asset Classification Id 2: Stock Market Representative (010100)"
  end
  if value == "010200" then
    return "Index Asset Classification Id 2: Stock Industrial Sector (010200)"
  end
  if value == "010201" then
    return "Index Asset Classification Id 2: Stock Industrial Sector Construction (010201)"
  end
  if value == "010202" then
    return "Index Asset Classification Id 2: Stock Industrial Sector Heavy Industries (010202)"
  end
  if value == "010203" then
    return "Index Asset Classification Id 2: Stock Industrial Sector Industrials (010203)"
  end
  if value == "010204" then
    return "Index Asset Classification Id 2: Stock Industrial Sector Financials (010204)"
  end
  if value == "010205" then
    return "Index Asset Classification Id 2: Stock Industrial Sector Energy And Chemicals (010205)"
  end
  if value == "010206" then
    return "Index Asset Classification Id 2: Stock Industrial Sector Consumer Discretionary 010206 (010206)"
  end
  if value == "010207" then
    return "Index Asset Classification Id 2: Stock Industrial Sector Consumer Staples (010207)"
  end
  if value == "010208" then
    return "Index Asset Classification Id 2: Stock Industrial Sector Health Care (010208)"
  end
  if value == "010209" then
    return "Index Asset Classification Id 2: Stock Industrial Sector It (010209)"
  end
  if value == "010210" then
    return "Index Asset Classification Id 2: Stock Industrial Sector Steels And Materials (010210)"
  end
  if value == "010211" then
    return "Index Asset Classification Id 2: Stock Industrial Sector Industry Theme (010211)"
  end
  if value == "010212" then
    return "Index Asset Classification Id 2: Stock Industrial Sector Consumer Discretionary 010212 (010212)"
  end
  if value == "010213" then
    return "Index Asset Classification Id 2: Stock Industrial Sector Communication Service (010213)"
  end
  if value == "010300" then
    return "Index Asset Classification Id 2: Stock Strategy (010300)"
  end
  if value == "010301" then
    return "Index Asset Classification Id 2: Stock Strategy Value (010301)"
  end
  if value == "010302" then
    return "Index Asset Classification Id 2: Stock Strategy Growth (010302)"
  end
  if value == "010303" then
    return "Index Asset Classification Id 2: Stock Strategy Dividend (010303)"
  end
  if value == "010304" then
    return "Index Asset Classification Id 2: Stock Strategy Volatility (010304)"
  end
  if value == "010305" then
    return "Index Asset Classification Id 2: Stock Strategy Structuralization (010305)"
  end
  if value == "010306" then
    return "Index Asset Classification Id 2: Stock Strategy Corporate Group (010306)"
  end
  if value == "010307" then
    return "Index Asset Classification Id 2: Stock Strategy Strategy Theme (010307)"
  end
  if value == "010308" then
    return "Index Asset Classification Id 2: Stock Strategy Balanced Quantitative (010308)"
  end
  if value == "010400" then
    return "Index Asset Classification Id 2: Stock Size (010400)"
  end
  if value == "010401" then
    return "Index Asset Classification Id 2: Stock Size Large Cap (010401)"
  end
  if value == "010402" then
    return "Index Asset Classification Id 2: Stock Size Mid Cap (010402)"
  end
  if value == "010403" then
    return "Index Asset Classification Id 2: Stock Size Small Cap (010403)"
  end
  if value == "010500" then
    return "Index Asset Classification Id 2: Stock Single Stock (010500)"
  end
  if value == "020000" then
    return "Index Asset Classification Id 2: Bond (020000)"
  end
  if value == "020100" then
    return "Index Asset Classification Id 2: Bond Balanced (020100)"
  end
  if value == "020101" then
    return "Index Asset Classification Id 2: Bond Balanced Short Term (020101)"
  end
  if value == "020102" then
    return "Index Asset Classification Id 2: Bond Balanced Mid Term (020102)"
  end
  if value == "020103" then
    return "Index Asset Classification Id 2: Bond Balanced Long Term (020103)"
  end
  if value == "020200" then
    return "Index Asset Classification Id 2: Bond Public Bond (020200)"
  end
  if value == "020201" then
    return "Index Asset Classification Id 2: Bond Public Bond Short Term (020201)"
  end
  if value == "020202" then
    return "Index Asset Classification Id 2: Bond Public Bond Mid Term (020202)"
  end
  if value == "020203" then
    return "Index Asset Classification Id 2: Bond Public Bond Long Term (020203)"
  end
  if value == "020300" then
    return "Index Asset Classification Id 2: Bond Corporate Bond (020300)"
  end
  if value == "020301" then
    return "Index Asset Classification Id 2: Bond Corporate Bond Short Term (020301)"
  end
  if value == "020302" then
    return "Index Asset Classification Id 2: Bond Corporate Bond Mid Term (020302)"
  end
  if value == "020303" then
    return "Index Asset Classification Id 2: Bond Corporate Bond Long Term (020303)"
  end
  if value == "030000" then
    return "Index Asset Classification Id 2: Raw Materials (030000)"
  end
  if value == "030100" then
    return "Index Asset Classification Id 2: Raw Materials Mixed (030100)"
  end
  if value == "030200" then
    return "Index Asset Classification Id 2: Raw Materials Metal (030200)"
  end
  if value == "030201" then
    return "Index Asset Classification Id 2: Raw Materials Metal Mixed (030201)"
  end
  if value == "030202" then
    return "Index Asset Classification Id 2: Raw Materials Metal Gold (030202)"
  end
  if value == "030203" then
    return "Index Asset Classification Id 2: Raw Materials Metal Silver (030203)"
  end
  if value == "030204" then
    return "Index Asset Classification Id 2: Raw Materials Metal Copper (030204)"
  end
  if value == "030205" then
    return "Index Asset Classification Id 2: Raw Materials Metal Palladium (030205)"
  end
  if value == "030300" then
    return "Index Asset Classification Id 2: Raw Materials Energy (030300)"
  end
  if value == "030301" then
    return "Index Asset Classification Id 2: Raw Materials Energy Mixed (030301)"
  end
  if value == "030302" then
    return "Index Asset Classification Id 2: Raw Materials Energy Crude Oil (030302)"
  end
  if value == "030303" then
    return "Index Asset Classification Id 2: Raw Materials Energy Natural Gas (030303)"
  end
  if value == "030400" then
    return "Index Asset Classification Id 2: Raw Materials Agricultural Product (030400)"
  end
  if value == "030401" then
    return "Index Asset Classification Id 2: Raw Materials Agricultural Product Mixed (030401)"
  end
  if value == "030402" then
    return "Index Asset Classification Id 2: Raw Materials Agricultural Product Soybean (030402)"
  end
  if value == "030403" then
    return "Index Asset Classification Id 2: Raw Materials Agricultural Product Corn (030403)"
  end
  if value == "030404" then
    return "Index Asset Classification Id 2: Raw Materials Agricultural Product Wheat (030404)"
  end
  if value == "040000" then
    return "Index Asset Classification Id 2: Real Estate (040000)"
  end
  if value == "040100" then
    return "Index Asset Classification Id 2: Real Estate Rei Ts (040100)"
  end
  if value == "050000" then
    return "Index Asset Classification Id 2: Currency (050000)"
  end
  if value == "050100" then
    return "Index Asset Classification Id 2: Currency Usd (050100)"
  end
  if value == "050200" then
    return "Index Asset Classification Id 2: Currency Cnh (050200)"
  end
  if value == "050300" then
    return "Index Asset Classification Id 2: Currency Jpy (050300)"
  end
  if value == "050400" then
    return "Index Asset Classification Id 2: Currency Euro (050400)"
  end
  if value == "050500" then
    return "Index Asset Classification Id 2: Currency Mxn (050500)"
  end
  if value == "050600" then
    return "Index Asset Classification Id 2: Currency Inr (050600)"
  end
  if value == "060000" then
    return "Index Asset Classification Id 2: Balanced Asset (060000)"
  end
  if value == "060100" then
    return "Index Asset Classification Id 2: Balanced Asset Equity And Bond (060100)"
  end
  if value == "060200" then
    return "Index Asset Classification Id 2: Balanced Asset Equity And Currency (060200)"
  end
  if value == "060300" then
    return "Index Asset Classification Id 2: Balanced Asset Bond And Rei Ts (060300)"
  end
  if value == "070000" then
    return "Index Asset Classification Id 2: Volatility (070000)"
  end
  if value == "070100" then
    return "Index Asset Classification Id 2: Volatility Vix (070100)"
  end
  if value == "080000" then
    return "Index Asset Classification Id 2: Others (080000)"
  end

  -- Check if field has value
  if value == nil or value == '' then
    return "Index Asset Classification Id 2: No Value"
  end

  return "Index Asset Classification Id 2: Unknown("..value..")"
end

-- Dissect: Index Asset Classification Id 2
koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_asset_classification_id_2.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_asset_classification_id_2.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_asset_classification_id_2.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Index Asset Classification Id 2: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.index_asset_classification_id_2, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Index Calculation Institution Type Code: Index Calculation Institution_Type Code.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_calculation_institution_type_code = {}

-- Size: Index Calculation Institution Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_calculation_institution_type_code.size = 2

-- Display: Index Calculation Institution Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_calculation_institution_type_code.display = function(value)
  if value == "01" then
    return "Index Calculation Institution Type Code: Krx (01)"
  end
  if value == "02" then
    return "Index Calculation Institution Type Code: Fn Guide (02)"
  end
  if value == "03" then
    return "Index Calculation Institution Type Code: S And P (03)"
  end
  if value == "04" then
    return "Index Calculation Institution Type Code: Kis Pricing (04)"
  end
  if value == "05" then
    return "Index Calculation Institution Type Code: Msci (05)"
  end
  if value == "06" then
    return "Index Calculation Institution Type Code: Csi (06)"
  end
  if value == "07" then
    return "Index Calculation Institution Type Code: Korea Asset Pricing (07)"
  end
  if value == "08" then
    return "Index Calculation Institution Type Code: Wise Fn (08)"
  end
  if value == "09" then
    return "Index Calculation Institution Type Code: Hang Seng (09)"
  end
  if value == "10" then
    return "Index Calculation Institution Type Code: Tse (10)"
  end
  if value == "11" then
    return "Index Calculation Institution Type Code: Markit (11)"
  end
  if value == "12" then
    return "Index Calculation Institution Type Code: Stoxx (12)"
  end
  if value == "13" then
    return "Index Calculation Institution Type Code: Nasdaq (13)"
  end
  if value == "14" then
    return "Index Calculation Institution Type Code: Ftse (14)"
  end
  if value == "15" then
    return "Index Calculation Institution Type Code: Iisl (15)"
  end
  if value == "16" then
    return "Index Calculation Institution Type Code: Bny Mellon (16)"
  end
  if value == "17" then
    return "Index Calculation Institution Type Code: Bnp Paribas (17)"
  end
  if value == "18" then
    return "Index Calculation Institution Type Code: Lbma (18)"
  end
  if value == "19" then
    return "Index Calculation Institution Type Code: Ssi (19)"
  end
  if value == "20" then
    return "Index Calculation Institution Type Code: Nikkei (20)"
  end
  if value == "21" then
    return "Index Calculation Institution Type Code: Solactive (21)"
  end
  if value == "22" then
    return "Index Calculation Institution Type Code: Hose (22)"
  end
  if value == "23" then
    return "Index Calculation Institution Type Code: Sgx (23)"
  end
  if value == "24" then
    return "Index Calculation Institution Type Code: Tip (24)"
  end
  if value == "25" then
    return "Index Calculation Institution Type Code: Gkd Index Partners (25)"
  end
  if value == "26" then
    return "Index Calculation Institution Type Code: Swank Capital (26)"
  end
  if value == "27" then
    return "Index Calculation Institution Type Code: Morning Star (27)"
  end
  if value == "28" then
    return "Index Calculation Institution Type Code: Robo Global (28)"
  end
  if value == "29" then
    return "Index Calculation Institution Type Code: Ice Data Indices Llc (29)"
  end
  if value == "30" then
    return "Index Calculation Institution Type Code: Ssga (30)"
  end
  if value == "31" then
    return "Index Calculation Institution Type Code: Bloomberg (31)"
  end
  if value == "32" then
    return "Index Calculation Institution Type Code: Cboe (32)"
  end
  if value == "33" then
    return "Index Calculation Institution Type Code: Nh Investment And Securities (33)"
  end
  if value == "34" then
    return "Index Calculation Institution Type Code: Indxx (34)"
  end
  if value == "35" then
    return "Index Calculation Institution Type Code: Mvis (35)"
  end
  if value == "36" then
    return "Index Calculation Institution Type Code: Factset (36)"
  end
  if value == "37" then
    return "Index Calculation Institution Type Code: Moorgate (37)"
  end
  if value == "38" then
    return "Index Calculation Institution Type Code: Qontigo (38)"
  end
  if value == "39" then
    return "Index Calculation Institution Type Code: The Korea Economic Daily Hankyung (39)"
  end
  if value == "40" then
    return "Index Calculation Institution Type Code: Korea Securities Depository (40)"
  end
  if value == "41" then
    return "Index Calculation Institution Type Code: Deep Search (41)"
  end
  if value == "42" then
    return "Index Calculation Institution Type Code: Mirae Asset Global Indices (42)"
  end
  if value == "43" then
    return "Index Calculation Institution Type Code: Nice P And I (43)"
  end
  if value == "44" then
    return "Index Calculation Institution Type Code: Wisdom Tree (44)"
  end

  -- Check if field has value
  if value == nil or value == '' then
    return "Index Calculation Institution Type Code: No Value"
  end

  return "Index Calculation Institution Type Code: Unknown("..value..")"
end

-- Dissect: Index Calculation Institution Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_calculation_institution_type_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_calculation_institution_type_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_calculation_institution_type_code.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Index Calculation Institution Type Code: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.index_calculation_institution_type_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Index Change Against The Previous Day: Magnitude of the index change against the previous day (9
-- ASCII digits with 2 implied decimal places).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_change_against_the_previous_day = {}

-- Size: Index Change Against The Previous Day
koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_change_against_the_previous_day.size = 9

-- Display: Index Change Against The Previous Day
koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_change_against_the_previous_day.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_change_against_the_previous_day.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Index Change Against The Previous Day: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 2 then
    return "Index Change Against The Previous Day: "..text.." (expected 2 places)"
  end

  return "Index Change Against The Previous Day: "..text
end

-- Dissect: Index Change Against The Previous Day
koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_change_against_the_previous_day.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_change_against_the_previous_day.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.index_change_against_the_previous_day, range, value, "Index Change Against The Previous Day: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Index Change Against The Previous Day is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_change_against_the_previous_day.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.index_change_against_the_previous_day, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Index Change Sign Against The Previous Day: Sign of the index change against the previous day.
-- '+' ascended, ' ' unchanged, '-' declined.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_change_sign_against_the_previous_day = {}

-- Size: Index Change Sign Against The Previous Day
koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_change_sign_against_the_previous_day.size = 1

-- Parse: Index Change Sign Against The Previous Day
koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_change_sign_against_the_previous_day.parse = TvbRange.string

-- Display: Index Change Sign Against The Previous Day
koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_change_sign_against_the_previous_day.display = function(value)
  if value == "+" then
    return "Index Change Sign Against The Previous Day: Ascended (+)"
  end
  if value == " " then
    return "Index Change Sign Against The Previous Day: Unchanged (<whitespace>)"
  end
  if value == "-" then
    return "Index Change Sign Against The Previous Day: Declined (-)"
  end

  return "Index Change Sign Against The Previous Day: Unknown("..value..")"
end

-- Dissect: Index Change Sign Against The Previous Day
koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_change_sign_against_the_previous_day.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_change_sign_against_the_previous_day.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_change_sign_against_the_previous_day.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_change_sign_against_the_previous_day.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.index_change_sign_against_the_previous_day, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Index Classification Level 1: Index Classification_Level 1(Six digits).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_classification_level_1 = {}

-- Size: Index Classification Level 1
koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_classification_level_1.size = 6

-- Display: Index Classification Level 1
koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_classification_level_1.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Index Classification Level 1: No Value"
  end

  return "Index Classification Level 1: "..value
end

-- Dissect: Index Classification Level 1
koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_classification_level_1.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_classification_level_1.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_classification_level_1.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Index Classification Level 1: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.index_classification_level_1, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Index Classification Level 2: Index Classification_Level 2(Six digits).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_classification_level_2 = {}

-- Size: Index Classification Level 2
koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_classification_level_2.size = 6

-- Display: Index Classification Level 2
koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_classification_level_2.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Index Classification Level 2: No Value"
  end

  return "Index Classification Level 2: "..value
end

-- Dissect: Index Classification Level 2
koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_classification_level_2.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_classification_level_2.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_classification_level_2.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Index Classification Level 2: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.index_classification_level_2, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Index Classification Level 3: Index Classification_Level 3(Six digits).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_classification_level_3 = {}

-- Size: Index Classification Level 3
koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_classification_level_3.size = 6

-- Display: Index Classification Level 3
koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_classification_level_3.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Index Classification Level 3: No Value"
  end

  return "Index Classification Level 3: "..value
end

-- Dissect: Index Classification Level 3
koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_classification_level_3.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_classification_level_3.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_classification_level_3.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Index Classification Level 3: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.index_classification_level_3, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Index Constituent: Flag identifying whether the security is included in the index. '0' securities
-- are included in the ETF but not in the Index; '1' securities are included in the Index.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_constituent = {}

-- Size: Index Constituent
koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_constituent.size = 1

-- Parse: Index Constituent
koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_constituent.parse = TvbRange.string

-- Display: Index Constituent
koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_constituent.labels = {
  ["0"] = "Index Constituent: Included In Etf Not In Index (0)",
  ["1"] = "Index Constituent: Included In Index (1)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_constituent.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_constituent.labels[value] or "Index Constituent: Unknown("..value..")"
end

-- Dissect: Index Constituent
koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_constituent.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_constituent.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_constituent.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_constituent.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.index_constituent, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Index Id: Index ID comprising of 6 digits.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_id = {}

-- Size: Index Id
koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_id.size = 6

-- Display: Index Id
koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_id.display = function(value)
  return "Index Id: "..value
end

-- Dissect: Index Id
koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_id.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.index_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Index Market Capitalization: Total market capitalization of the index constituents (20 ASCII
-- digits). Unit: KRW.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_market_capitalization = {}

-- Size: Index Market Capitalization
koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_market_capitalization.size = 20

-- Display: Index Market Capitalization
koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_market_capitalization.display = function(value)
  return "Index Market Capitalization: "..value
end

-- Dissect: Index Market Capitalization
koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_market_capitalization.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_market_capitalization.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.index_market_capitalization, range, value, "Index Market Capitalization: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Index Market Capitalization is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_market_capitalization.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.index_market_capitalization, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Index Market Classification Id: *Level 1_classification(2 digits) + Level 2_classification(2
-- digits) + Level 3 classification(2 digits). - '00' is marked in case the value(s) of each
-- classification is(are) omitted. However, the valu.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_market_classification_id = {}

-- Size: Index Market Classification Id
koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_market_classification_id.size = 6

-- Display: Index Market Classification Id
koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_market_classification_id.display = function(value)
  if value == "010000" then
    return "Index Market Classification Id: Domestic (010000)"
  end
  if value == "010100" then
    return "Index Market Classification Id: Domestic Kospi (010100)"
  end
  if value == "010200" then
    return "Index Market Classification Id: Domestic Kosdaq (010200)"
  end
  if value == "010300" then
    return "Index Market Classification Id: Domestic Kospi And Kosdaq (010300)"
  end
  if value == "010400" then
    return "Index Market Classification Id: Domestic Other Than Stock (010400)"
  end
  if value == "020000" then
    return "Index Market Classification Id: Overseas (020000)"
  end
  if value == "020100" then
    return "Index Market Classification Id: Overseas Global (020100)"
  end
  if value == "020200" then
    return "Index Market Classification Id: Overseas Advanced Country (020200)"
  end
  if value == "020300" then
    return "Index Market Classification Id: Overseas Emerging Country (020300)"
  end
  if value == "020400" then
    return "Index Market Classification Id: Overseas Frontier (020400)"
  end
  if value == "020500" then
    return "Index Market Classification Id: Overseas Asia (020500)"
  end
  if value == "020501" then
    return "Index Market Classification Id: Overseas Asia China (020501)"
  end
  if value == "020502" then
    return "Index Market Classification Id: Overseas Asia Hong Kong (020502)"
  end
  if value == "020503" then
    return "Index Market Classification Id: Overseas Asia Japan (020503)"
  end
  if value == "020504" then
    return "Index Market Classification Id: Overseas Asia India (020504)"
  end
  if value == "020600" then
    return "Index Market Classification Id: Overseas North America (020600)"
  end
  if value == "020601" then
    return "Index Market Classification Id: Overseas North America Us (020601)"
  end
  if value == "020700" then
    return "Index Market Classification Id: Overseas South America (020700)"
  end
  if value == "020701" then
    return "Index Market Classification Id: Overseas South America Brazil (020701)"
  end
  if value == "020800" then
    return "Index Market Classification Id: Overseas Europe (020800)"
  end
  if value == "020801" then
    return "Index Market Classification Id: Overseas Europe Uk (020801)"
  end
  if value == "020802" then
    return "Index Market Classification Id: Overseas Europe Germany (020802)"
  end
  if value == "030000" then
    return "Index Market Classification Id: Domestic And Overseas (030000)"
  end
  if value == "020505" then
    return "Index Market Classification Id: Overseas Asia Vietnam (020505)"
  end
  if value == "020803" then
    return "Index Market Classification Id: Overseas Europe Russia (020803)"
  end
  if value == "020506" then
    return "Index Market Classification Id: Overseas Asia Australia (020506)"
  end
  if value == "020507" then
    return "Index Market Classification Id: Overseas Asia Taiwan (020507)"
  end
  if value == "020508" then
    return "Index Market Classification Id: Overseas Asia Indonesia (020508)"
  end
  if value == "010500" then
    return "Index Market Classification Id: Domestic Equity Balanced (010500)"
  end
  if value == "020509" then
    return "Index Market Classification Id: Overseas Asia Philippines (020509)"
  end
  if value == "020702" then
    return "Index Market Classification Id: Overseas South America Mexico (020702)"
  end

  -- Check if field has value
  if value == nil or value == '' then
    return "Index Market Classification Id: No Value"
  end

  return "Index Market Classification Id: Unknown("..value..")"
end

-- Dissect: Index Market Classification Id
koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_market_classification_id.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_market_classification_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_market_classification_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Index Market Classification Id: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.index_market_classification_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Index Number Of Securities: Number of constituent securities included in the index (8 ASCII
-- digits).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_number_of_securities = {}

-- Size: Index Number Of Securities
koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_number_of_securities.size = 8

-- Display: Index Number Of Securities
koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_number_of_securities.display = function(value)
  return "Index Number Of Securities: "..value
end

-- Dissect: Index Number Of Securities
koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_number_of_securities.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_number_of_securities.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.index_number_of_securities, range, value, "Index Number Of Securities: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Index Number Of Securities is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_number_of_securities.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.index_number_of_securities, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Index Sequence Number: Index Sequence Number.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_sequence_number = {}

-- Size: Index Sequence Number
koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_sequence_number.size = 3

-- Display: Index Sequence Number
koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_sequence_number.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Index Sequence Number: No Value"
  end

  return "Index Sequence Number: "..value
end

-- Dissect: Index Sequence Number
koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_sequence_number.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_sequence_number.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Index Sequence Number: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.index_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Industry Id: Industry ID.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.industry_id = {}

-- Size: Industry Id
koscom_mdcsrealtime_equityderivatives_exture_v2_021.industry_id.size = 10

-- Display: Industry Id
koscom_mdcsrealtime_equityderivatives_exture_v2_021.industry_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Industry Id: No Value"
  end

  return "Industry Id: "..value
end

-- Dissect: Industry Id
koscom_mdcsrealtime_equityderivatives_exture_v2_021.industry_id.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.industry_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.industry_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Industry Id: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.industry_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Installment Repayment Date: Redemption at maturity date with level/un-leveled payment.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.installment_repayment_date = {}

-- Size: Installment Repayment Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.installment_repayment_date.size = 8

-- Display: Installment Repayment Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.installment_repayment_date.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Installment Repayment Date: No Value"
  end

  if #value < 8 then
    return "Installment Repayment Date: "..value
  end

  return "Installment Repayment Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Installment Repayment Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.installment_repayment_date.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.installment_repayment_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.installment_repayment_date.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Installment Repayment Date: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.installment_repayment_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Interest Payment: 1: Issuing date 2: Redemption date.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.interest_payment = {}

-- Size: Interest Payment
koscom_mdcsrealtime_equityderivatives_exture_v2_021.interest_payment.size = 1

-- Display: Interest Payment
koscom_mdcsrealtime_equityderivatives_exture_v2_021.interest_payment.display = function(value)
  if value == "1" then
    return "Interest Payment: Issuing Date (1)"
  end
  if value == "2" then
    return "Interest Payment: Redemption Date (2)"
  end
  if value == " " then
    return "Interest Payment: No Value (<whitespace>)"
  end

  return "Interest Payment: Unknown("..value..")"
end

-- Dissect: Interest Payment
koscom_mdcsrealtime_equityderivatives_exture_v2_021.interest_payment.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.interest_payment.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.interest_payment.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.interest_payment, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Investment Caution Bond Type Code: Investment caution Bond Type Code 0: N/A 1: Designation Alert
-- 2: Designation.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.investment_caution_bond_type_code = {}

-- Size: Investment Caution Bond Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.investment_caution_bond_type_code.size = 1

-- Parse: Investment Caution Bond Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.investment_caution_bond_type_code.parse = TvbRange.string

-- Display: Investment Caution Bond Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.investment_caution_bond_type_code.labels = {
  ["0"] = "Investment Caution Bond Type Code: Not Applicable (0)",
  ["1"] = "Investment Caution Bond Type Code: Designation Alert (1)",
  ["2"] = "Investment Caution Bond Type Code: Designation (2)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.investment_caution_bond_type_code.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.investment_caution_bond_type_code.labels[value] or "Investment Caution Bond Type Code: Unknown("..value..")"
end

-- Dissect: Investment Caution Bond Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.investment_caution_bond_type_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.investment_caution_bond_type_code.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.investment_caution_bond_type_code.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.investment_caution_bond_type_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.investment_caution_bond_type_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Investment Caution Issue: Y/N to whether an issue to be an administrative issue or delisted (only
-- for KOSDAQ).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.investment_caution_issue = {}

-- Size: Investment Caution Issue
koscom_mdcsrealtime_equityderivatives_exture_v2_021.investment_caution_issue.size = 1

-- Parse: Investment Caution Issue
koscom_mdcsrealtime_equityderivatives_exture_v2_021.investment_caution_issue.parse = TvbRange.string

-- Display: Investment Caution Issue
koscom_mdcsrealtime_equityderivatives_exture_v2_021.investment_caution_issue.labels = {
  ["Y"] = "Investment Caution Issue: Yes (Y)",
  ["N"] = "Investment Caution Issue: No (N)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.investment_caution_issue.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.investment_caution_issue.labels[value] or "Investment Caution Issue: Unknown("..value..")"
end

-- Dissect: Investment Caution Issue
koscom_mdcsrealtime_equityderivatives_exture_v2_021.investment_caution_issue.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.investment_caution_issue.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.investment_caution_issue.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.investment_caution_issue.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.investment_caution_issue, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Investment Institution Type Code: "0":N/A, "1": stock overhead investment org. "2": derivative
-- overhead investment org. "3": real-estate overhead investment org. "4": spot goods overhead
-- investment org. "5": short-term financial overh.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.investment_institution_type_code = {}

-- Size: Investment Institution Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.investment_institution_type_code.size = 1

-- Parse: Investment Institution Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.investment_institution_type_code.parse = TvbRange.string

-- Display: Investment Institution Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.investment_institution_type_code.labels = {
  ["0"] = "Investment Institution Type Code: Not Applicable (0)",
  ["1"] = "Investment Institution Type Code: Stock Overhead Investment Org (1)",
  ["2"] = "Investment Institution Type Code: Derivative Overhead Investment Org (2)",
  ["3"] = "Investment Institution Type Code: Real Estate Overhead Investment Org (3)",
  ["4"] = "Investment Institution Type Code: Spot Goods Overhead Investment Org (4)",
  ["5"] = "Investment Institution Type Code: Short Term Financial Overhead Investment Org (5)",
  ["6"] = "Investment Institution Type Code: Recycling Overhead Investment Org (6)",
  ["7"] = "Investment Institution Type Code: Special Assets Overhead Investment Org (7)",
  ["8"] = "Investment Institution Type Code: Bdc Investment Company (8)",
  ["9"] = "Investment Institution Type Code: Bdc Beneficiary Certificate (9)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.investment_institution_type_code.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.investment_institution_type_code.labels[value] or "Investment Institution Type Code: Unknown("..value..")"
end

-- Dissect: Investment Institution Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.investment_institution_type_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.investment_institution_type_code.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.investment_institution_type_code.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.investment_institution_type_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.investment_institution_type_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Investment Precaution Issue: Investment Precaution Issue.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.investment_precaution_issue = {}

-- Size: Investment Precaution Issue
koscom_mdcsrealtime_equityderivatives_exture_v2_021.investment_precaution_issue.size = 1

-- Parse: Investment Precaution Issue
koscom_mdcsrealtime_equityderivatives_exture_v2_021.investment_precaution_issue.parse = TvbRange.string

-- Display: Investment Precaution Issue
koscom_mdcsrealtime_equityderivatives_exture_v2_021.investment_precaution_issue.labels = {
  ["Y"] = "Investment Precaution Issue: Yes (Y)",
  ["N"] = "Investment Precaution Issue: No (N)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.investment_precaution_issue.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.investment_precaution_issue.labels[value] or "Investment Precaution Issue: Unknown("..value..")"
end

-- Dissect: Investment Precaution Issue
koscom_mdcsrealtime_equityderivatives_exture_v2_021.investment_precaution_issue.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.investment_precaution_issue.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.investment_precaution_issue.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.investment_precaution_issue.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.investment_precaution_issue, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ipo Underwriter Member Number: IPO Underwriter_Member Number.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.ipo_underwriter_member_number = {}

-- Size: Ipo Underwriter Member Number
koscom_mdcsrealtime_equityderivatives_exture_v2_021.ipo_underwriter_member_number.size = 5

-- Display: Ipo Underwriter Member Number
koscom_mdcsrealtime_equityderivatives_exture_v2_021.ipo_underwriter_member_number.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Ipo Underwriter Member Number: No Value"
  end

  return "Ipo Underwriter Member Number: "..value
end

-- Dissect: Ipo Underwriter Member Number
koscom_mdcsrealtime_equityderivatives_exture_v2_021.ipo_underwriter_member_number.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.ipo_underwriter_member_number.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.ipo_underwriter_member_number.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Ipo Underwriter Member Number: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.ipo_underwriter_member_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Isin: ISIN.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.isin = {}

-- Size: Isin
koscom_mdcsrealtime_equityderivatives_exture_v2_021.isin.size = 12

-- Display: Isin
koscom_mdcsrealtime_equityderivatives_exture_v2_021.isin.display = function(value)
  return "Isin: "..value
end

-- Dissect: Isin
koscom_mdcsrealtime_equityderivatives_exture_v2_021.isin.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.isin.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.isin.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.isin, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Isin Code: ISIN Code.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.isin_code = {}

-- Size: Isin Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.isin_code.size = 12

-- Display: Isin Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.isin_code.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Isin Code: No Value"
  end

  return "Isin Code: "..value
end

-- Dissect: Isin Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.isin_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.isin_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.isin_code.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Isin Code: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.isin_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Issue Date: Issue Date.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.issue_date = {}

-- Size: Issue Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.issue_date.size = 8

-- Display: Issue Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.issue_date.display = function(value)
  if #value < 8 then
    return "Issue Date: "..value
  end

  return "Issue Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Issue Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.issue_date.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.issue_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.issue_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.issue_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Issue For Administration: Issue for Administration.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.issue_for_administration = {}

-- Size: Issue For Administration
koscom_mdcsrealtime_equityderivatives_exture_v2_021.issue_for_administration.size = 1

-- Parse: Issue For Administration
koscom_mdcsrealtime_equityderivatives_exture_v2_021.issue_for_administration.parse = TvbRange.string

-- Display: Issue For Administration
koscom_mdcsrealtime_equityderivatives_exture_v2_021.issue_for_administration.labels = {
  ["Y"] = "Issue For Administration: Yes (Y)",
  ["N"] = "Issue For Administration: No (N)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.issue_for_administration.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.issue_for_administration.labels[value] or "Issue For Administration: Unknown("..value..")"
end

-- Dissect: Issue For Administration
koscom_mdcsrealtime_equityderivatives_exture_v2_021.issue_for_administration.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.issue_for_administration.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.issue_for_administration.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.issue_for_administration.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.issue_for_administration, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Issued Amount: Total issued amount across constituents (20 ASCII digits). Unit: KRW.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.issued_amount = {}

-- Size: Issued Amount
koscom_mdcsrealtime_equityderivatives_exture_v2_021.issued_amount.size = 20

-- Display: Issued Amount
koscom_mdcsrealtime_equityderivatives_exture_v2_021.issued_amount.display = function(value)
  return "Issued Amount: "..value
end

-- Dissect: Issued Amount
koscom_mdcsrealtime_equityderivatives_exture_v2_021.issued_amount.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.issued_amount.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.issued_amount, range, value, "Issued Amount: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Issued Amount is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.issued_amount.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.issued_amount, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Issued Amount Weight: Weighted issued amount (16 ASCII digits with 6 implied decimal places).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.issued_amount_weight = {}

-- Size: Issued Amount Weight
koscom_mdcsrealtime_equityderivatives_exture_v2_021.issued_amount_weight.size = 16

-- Display: Issued Amount Weight
koscom_mdcsrealtime_equityderivatives_exture_v2_021.issued_amount_weight.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.issued_amount_weight.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Issued Amount Weight: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 6 then
    return "Issued Amount Weight: "..text.." (expected 6 places)"
  end

  return "Issued Amount Weight: "..text
end

-- Dissect: Issued Amount Weight
koscom_mdcsrealtime_equityderivatives_exture_v2_021.issued_amount_weight.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.issued_amount_weight.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.issued_amount_weight, range, value, "Issued Amount Weight: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Issued Amount Weight is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.issued_amount_weight.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.issued_amount_weight, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Issuing Amount: Issuing Amount.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.issuing_amount = {}

-- Size: Issuing Amount
koscom_mdcsrealtime_equityderivatives_exture_v2_021.issuing_amount.size = 22

-- Display: Issuing Amount
koscom_mdcsrealtime_equityderivatives_exture_v2_021.issuing_amount.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.issuing_amount.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Issuing Amount: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 3 then
    return "Issuing Amount: "..text.." (expected 3 places)"
  end

  return "Issuing Amount: "..text
end

-- Dissect: Issuing Amount
koscom_mdcsrealtime_equityderivatives_exture_v2_021.issuing_amount.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.issuing_amount.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.issuing_amount, range, value, "Issuing Amount: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Issuing Amount is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.issuing_amount.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.issuing_amount, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Issuing Price: Issuing price.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.issuing_price = {}

-- Size: Issuing Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.issuing_price.size = 11

-- Display: Issuing Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.issuing_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.issuing_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Issuing Price: No Value"
  end

  return "Issuing Price: "..text
end

-- Dissect: Issuing Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.issuing_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.issuing_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.issuing_price, range, value, "Issuing Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Issuing Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.issuing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.issuing_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Korea Corporate Governance Stock Price Index Kogi: Y/N to whether an issuer has a good governance
-- (only for KOSDAQ).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.korea_corporate_governance_stock_price_index_kogi = {}

-- Size: Korea Corporate Governance Stock Price Index Kogi
koscom_mdcsrealtime_equityderivatives_exture_v2_021.korea_corporate_governance_stock_price_index_kogi.size = 1

-- Parse: Korea Corporate Governance Stock Price Index Kogi
koscom_mdcsrealtime_equityderivatives_exture_v2_021.korea_corporate_governance_stock_price_index_kogi.parse = TvbRange.string

-- Display: Korea Corporate Governance Stock Price Index Kogi
koscom_mdcsrealtime_equityderivatives_exture_v2_021.korea_corporate_governance_stock_price_index_kogi.labels = {
  ["Y"] = "Korea Corporate Governance Stock Price Index Kogi: Yes (Y)",
  ["N"] = "Korea Corporate Governance Stock Price Index Kogi: No (N)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.korea_corporate_governance_stock_price_index_kogi.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.korea_corporate_governance_stock_price_index_kogi.labels[value] or "Korea Corporate Governance Stock Price Index Kogi: Unknown("..value..")"
end

-- Dissect: Korea Corporate Governance Stock Price Index Kogi
koscom_mdcsrealtime_equityderivatives_exture_v2_021.korea_corporate_governance_stock_price_index_kogi.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.korea_corporate_governance_stock_price_index_kogi.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.korea_corporate_governance_stock_price_index_kogi.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.korea_corporate_governance_stock_price_index_kogi.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.korea_corporate_governance_stock_price_index_kogi, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Korea Value Up Index: Y/N (whether an issue is a constituent of Korea Value-up Index).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.korea_value_up_index = {}

-- Size: Korea Value Up Index
koscom_mdcsrealtime_equityderivatives_exture_v2_021.korea_value_up_index.size = 1

-- Parse: Korea Value Up Index
koscom_mdcsrealtime_equityderivatives_exture_v2_021.korea_value_up_index.parse = TvbRange.string

-- Display: Korea Value Up Index
koscom_mdcsrealtime_equityderivatives_exture_v2_021.korea_value_up_index.labels = {
  ["Y"] = "Korea Value Up Index: Yes (Y)",
  ["N"] = "Korea Value Up Index: No (N)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.korea_value_up_index.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.korea_value_up_index.labels[value] or "Korea Value Up Index: Unknown("..value..")"
end

-- Dissect: Korea Value Up Index
koscom_mdcsrealtime_equityderivatives_exture_v2_021.korea_value_up_index.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.korea_value_up_index.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.korea_value_up_index.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.korea_value_up_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.korea_value_up_index, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Kosdaq: Y/N (whether an issue is a constituent of KOSDAQ).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.kosdaq = {}

-- Size: Kosdaq
koscom_mdcsrealtime_equityderivatives_exture_v2_021.kosdaq.size = 1

-- Parse: Kosdaq
koscom_mdcsrealtime_equityderivatives_exture_v2_021.kosdaq.parse = TvbRange.string

-- Display: Kosdaq
koscom_mdcsrealtime_equityderivatives_exture_v2_021.kosdaq.labels = {
  ["Y"] = "Kosdaq: Yes (Y)",
  ["N"] = "Kosdaq: No (N)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.kosdaq.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.kosdaq.labels[value] or "Kosdaq: Unknown("..value..")"
end

-- Dissect: Kosdaq
koscom_mdcsrealtime_equityderivatives_exture_v2_021.kosdaq.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.kosdaq.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.kosdaq.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.kosdaq.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.kosdaq, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Kosdaq 150: Y/N (whether an issue is a constituent of KOSDAQ 150).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.kosdaq_150 = {}

-- Size: Kosdaq 150
koscom_mdcsrealtime_equityderivatives_exture_v2_021.kosdaq_150.size = 1

-- Parse: Kosdaq 150
koscom_mdcsrealtime_equityderivatives_exture_v2_021.kosdaq_150.parse = TvbRange.string

-- Display: Kosdaq 150
koscom_mdcsrealtime_equityderivatives_exture_v2_021.kosdaq_150.labels = {
  ["Y"] = "Kosdaq 150: Yes (Y)",
  ["N"] = "Kosdaq 150: No (N)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.kosdaq_150.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.kosdaq_150.labels[value] or "Kosdaq 150: Unknown("..value..")"
end

-- Dissect: Kosdaq 150
koscom_mdcsrealtime_equityderivatives_exture_v2_021.kosdaq_150.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.kosdaq_150.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.kosdaq_150.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.kosdaq_150.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.kosdaq_150, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Kospi: Y/N (whether an issue is a constituent of KOSPI).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi = {}

-- Size: Kospi
koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi.size = 1

-- Parse: Kospi
koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi.parse = TvbRange.string

-- Display: Kospi
koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi.labels = {
  ["Y"] = "Kospi: Yes (Y)",
  ["N"] = "Kospi: No (N)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi.labels[value] or "Kospi: Unknown("..value..")"
end

-- Dissect: Kospi
koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.kospi, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Kospi 100: Y/N (whether an issue is a constituent of KOSPI 100).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_100 = {}

-- Size: Kospi 100
koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_100.size = 1

-- Parse: Kospi 100
koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_100.parse = TvbRange.string

-- Display: Kospi 100
koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_100.labels = {
  ["Y"] = "Kospi 100: Yes (Y)",
  ["N"] = "Kospi 100: No (N)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_100.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_100.labels[value] or "Kospi 100: Unknown("..value..")"
end

-- Dissect: Kospi 100
koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_100.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_100.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_100.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_100.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.kospi_100, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Kospi 200 High Dividend Yield Index: Y/N (whether an issue is a constituent of KOSPI200 High
-- Dividend Yield Index).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_200_high_dividend_yield_index = {}

-- Size: Kospi 200 High Dividend Yield Index
koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_200_high_dividend_yield_index.size = 1

-- Parse: Kospi 200 High Dividend Yield Index
koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_200_high_dividend_yield_index.parse = TvbRange.string

-- Display: Kospi 200 High Dividend Yield Index
koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_200_high_dividend_yield_index.labels = {
  ["Y"] = "Kospi 200 High Dividend Yield Index: Yes (Y)",
  ["N"] = "Kospi 200 High Dividend Yield Index: No (N)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_200_high_dividend_yield_index.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_200_high_dividend_yield_index.labels[value] or "Kospi 200 High Dividend Yield Index: Unknown("..value..")"
end

-- Dissect: Kospi 200 High Dividend Yield Index
koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_200_high_dividend_yield_index.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_200_high_dividend_yield_index.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_200_high_dividend_yield_index.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_200_high_dividend_yield_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.kospi_200_high_dividend_yield_index, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Kospi 200 Sector Code 1: KOSPI200 Sector Index Industry Code (ST,MF,RT,SC,IF) 0: N/A 1:
-- Constructions 2: Heavy Industries 3: Steels & Materials 4: Energy & Chemicals 5: IT 6: Finances
-- 7: Consumer Staples 8: Consumer Discretio.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_200_sector_code_1 = {}

-- Size: Kospi 200 Sector Code 1
koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_200_sector_code_1.size = 1

-- Parse: Kospi 200 Sector Code 1
koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_200_sector_code_1.parse = TvbRange.string

-- Display: Kospi 200 Sector Code 1
koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_200_sector_code_1.labels = {
  ["0"] = "Kospi 200 Sector Code 1: Not Applicable (0)",
  ["1"] = "Kospi 200 Sector Code 1: Constructions (1)",
  ["2"] = "Kospi 200 Sector Code 1: Heavy Industries (2)",
  ["3"] = "Kospi 200 Sector Code 1: Steels And Materials (3)",
  ["4"] = "Kospi 200 Sector Code 1: Energy And Chemicals (4)",
  ["5"] = "Kospi 200 Sector Code 1: It (5)",
  ["6"] = "Kospi 200 Sector Code 1: Finances (6)",
  ["7"] = "Kospi 200 Sector Code 1: Consumer Staples (7)",
  ["8"] = "Kospi 200 Sector Code 1: Consumer Discretionary (8)",
  ["9"] = "Kospi 200 Sector Code 1: Industrials (9)",
  ["A"] = "Kospi 200 Sector Code 1: Health Care (A)",
  ["B"] = "Kospi 200 Sector Code 1: Communication Service (B)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_200_sector_code_1.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_200_sector_code_1.labels[value] or "Kospi 200 Sector Code 1: Unknown("..value..")"
end

-- Dissect: Kospi 200 Sector Code 1
koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_200_sector_code_1.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_200_sector_code_1.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_200_sector_code_1.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_200_sector_code_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.kospi_200_sector_code_1, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Kospi 200 Sector Code 2: KOSPI200 Sector Index Industry Code (ST,MF,RT,SC,IF) 0: N/A 1:
-- Constructions 2: Heavy Industries 3: Steels & Materials 4: Energy & Chemicals 5: IT 6: Finances
-- 7: Consumer Staples 8: Consumer Discretio.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_200_sector_code_2 = {}

-- Size: Kospi 200 Sector Code 2
koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_200_sector_code_2.size = 1

-- Parse: Kospi 200 Sector Code 2
koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_200_sector_code_2.parse = TvbRange.string

-- Display: Kospi 200 Sector Code 2
koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_200_sector_code_2.labels = {
  ["0"] = "Kospi 200 Sector Code 2: Not Applicable (0)",
  ["1"] = "Kospi 200 Sector Code 2: Constructions (1)",
  ["2"] = "Kospi 200 Sector Code 2: Heavy Industries (2)",
  ["3"] = "Kospi 200 Sector Code 2: Steels And Materials (3)",
  ["4"] = "Kospi 200 Sector Code 2: Energy And Chemicals (4)",
  ["5"] = "Kospi 200 Sector Code 2: It (5)",
  ["6"] = "Kospi 200 Sector Code 2: Finances (6)",
  ["7"] = "Kospi 200 Sector Code 2: Consumer Staples (7)",
  ["8"] = "Kospi 200 Sector Code 2: Consumer Discretionary (8)",
  ["9"] = "Kospi 200 Sector Code 2: Industrials (9)",
  ["A"] = "Kospi 200 Sector Code 2: Health Care (A)",
  ["B"] = "Kospi 200 Sector Code 2: Communication Service (B)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_200_sector_code_2.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_200_sector_code_2.labels[value] or "Kospi 200 Sector Code 2: Unknown("..value..")"
end

-- Dissect: Kospi 200 Sector Code 2
koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_200_sector_code_2.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_200_sector_code_2.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_200_sector_code_2.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_200_sector_code_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.kospi_200_sector_code_2, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Kospi 50: Y/N (whether an issue is a constituent of KOSPI 50).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_50 = {}

-- Size: Kospi 50
koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_50.size = 1

-- Parse: Kospi 50
koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_50.parse = TvbRange.string

-- Display: Kospi 50
koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_50.labels = {
  ["Y"] = "Kospi 50: Yes (Y)",
  ["N"] = "Kospi 50: No (N)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_50.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_50.labels[value] or "Kospi 50: Unknown("..value..")"
end

-- Dissect: Kospi 50
koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_50.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_50.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_50.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_50.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.kospi_50, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Krx 100: Y/N (whether an issue is a constituent of KRX100).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_100 = {}

-- Size: Krx 100
koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_100.size = 1

-- Parse: Krx 100
koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_100.parse = TvbRange.string

-- Display: Krx 100
koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_100.labels = {
  ["Y"] = "Krx 100: Yes (Y)",
  ["N"] = "Krx 100: No (N)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_100.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_100.labels[value] or "Krx 100: Unknown("..value..")"
end

-- Dissect: Krx 100
koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_100.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_100.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_100.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_100.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.krx_100, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Krx 300: Y/N (whether an issue is a constituent of KRX 300).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_300 = {}

-- Size: Krx 300
koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_300.size = 1

-- Parse: Krx 300
koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_300.parse = TvbRange.string

-- Display: Krx 300
koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_300.labels = {
  ["Y"] = "Krx 300: Yes (Y)",
  ["N"] = "Krx 300: No (N)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_300.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_300.labels[value] or "Krx 300: Unknown("..value..")"
end

-- Dissect: Krx 300
koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_300.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_300.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_300.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_300.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.krx_300, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Krx Bbig Index: Y/N (whether an issue is a constituent of KRX BBIG Index).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_bbig_index = {}

-- Size: Krx Bbig Index
koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_bbig_index.size = 1

-- Parse: Krx Bbig Index
koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_bbig_index.parse = TvbRange.string

-- Display: Krx Bbig Index
koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_bbig_index.labels = {
  ["Y"] = "Krx Bbig Index: Yes (Y)",
  ["N"] = "Krx Bbig Index: No (N)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_bbig_index.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_bbig_index.labels[value] or "Krx Bbig Index: Unknown("..value..")"
end

-- Dissect: Krx Bbig Index
koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_bbig_index.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_bbig_index.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_bbig_index.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_bbig_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.krx_bbig_index, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Krx Bio Top 10 Index: Y/N (whether an issue is a constituent of KRX Bio TOP 10 Index).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_bio_top_10_index = {}

-- Size: Krx Bio Top 10 Index
koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_bio_top_10_index.size = 1

-- Parse: Krx Bio Top 10 Index
koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_bio_top_10_index.parse = TvbRange.string

-- Display: Krx Bio Top 10 Index
koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_bio_top_10_index.labels = {
  ["Y"] = "Krx Bio Top 10 Index: Yes (Y)",
  ["N"] = "Krx Bio Top 10 Index: No (N)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_bio_top_10_index.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_bio_top_10_index.labels[value] or "Krx Bio Top 10 Index: Unknown("..value..")"
end

-- Dissect: Krx Bio Top 10 Index
koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_bio_top_10_index.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_bio_top_10_index.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_bio_top_10_index.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_bio_top_10_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.krx_bio_top_10_index, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Krx Secondary Battery Top 10 Index: Y/N (whether an issue is a constituent of KRX Secondary
-- Battery TOP 10 Index).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_secondary_battery_top_10_index = {}

-- Size: Krx Secondary Battery Top 10 Index
koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_secondary_battery_top_10_index.size = 1

-- Parse: Krx Secondary Battery Top 10 Index
koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_secondary_battery_top_10_index.parse = TvbRange.string

-- Display: Krx Secondary Battery Top 10 Index
koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_secondary_battery_top_10_index.labels = {
  ["Y"] = "Krx Secondary Battery Top 10 Index: Yes (Y)",
  ["N"] = "Krx Secondary Battery Top 10 Index: No (N)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_secondary_battery_top_10_index.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_secondary_battery_top_10_index.labels[value] or "Krx Secondary Battery Top 10 Index: Unknown("..value..")"
end

-- Dissect: Krx Secondary Battery Top 10 Index
koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_secondary_battery_top_10_index.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_secondary_battery_top_10_index.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_secondary_battery_top_10_index.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_secondary_battery_top_10_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.krx_secondary_battery_top_10_index, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Limit Order Permission Type Code: Bitwise opration 1: FAS (Fill And Stay) 2: FOK (Fill Or Kill)
-- 4: FAK (Fill And Kill) 8: GTS (Good for the Session) 16: GTC (Good Till Cancel) 32: GTD (Good
-- Till Date).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.limit_order_permission_type_code = {}

-- Size: Limit Order Permission Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.limit_order_permission_type_code.size = 5

-- Display: Limit Order Permission Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.limit_order_permission_type_code.display = function(value)
  return "Limit Order Permission Type Code: "..value
end

-- Dissect: Limit Order Permission Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.limit_order_permission_type_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.limit_order_permission_type_code.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.limit_order_permission_type_code, range, value, "Limit Order Permission Type Code: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Limit Order Permission Type Code is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.limit_order_permission_type_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.limit_order_permission_type_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Liquidation Trade: Liquidation Trade.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.liquidation_trade = {}

-- Size: Liquidation Trade
koscom_mdcsrealtime_equityderivatives_exture_v2_021.liquidation_trade.size = 1

-- Parse: Liquidation Trade
koscom_mdcsrealtime_equityderivatives_exture_v2_021.liquidation_trade.parse = TvbRange.string

-- Display: Liquidation Trade
koscom_mdcsrealtime_equityderivatives_exture_v2_021.liquidation_trade.labels = {
  ["Y"] = "Liquidation Trade: Yes (Y)",
  ["N"] = "Liquidation Trade: No (N)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.liquidation_trade.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.liquidation_trade.labels[value] or "Liquidation Trade: Unknown("..value..")"
end

-- Dissect: Liquidation Trade
koscom_mdcsrealtime_equityderivatives_exture_v2_021.liquidation_trade.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.liquidation_trade.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.liquidation_trade.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.liquidation_trade.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.liquidation_trade, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Listed Amount: Listed Amount.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.listed_amount = {}

-- Size: Listed Amount
koscom_mdcsrealtime_equityderivatives_exture_v2_021.listed_amount.size = 22

-- Display: Listed Amount
koscom_mdcsrealtime_equityderivatives_exture_v2_021.listed_amount.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.listed_amount.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Listed Amount: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 3 then
    return "Listed Amount: "..text.." (expected 3 places)"
  end

  return "Listed Amount: "..text
end

-- Dissect: Listed Amount
koscom_mdcsrealtime_equityderivatives_exture_v2_021.listed_amount.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.listed_amount.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.listed_amount, range, value, "Listed Amount: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Listed Amount is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.listed_amount.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.listed_amount, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Listing Date: Listing Date of derivatives(CLASS) or issues.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.listing_date = {}

-- Size: Listing Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.listing_date.size = 8

-- Display: Listing Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.listing_date.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Listing Date: No Value"
  end

  if #value < 8 then
    return "Listing Date: "..value
  end

  return "Listing Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Listing Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.listing_date.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.listing_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.listing_date.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Listing Date: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.listing_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Loss Category: Y/N to Loss(whether a value of EPS is positive or negative).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.loss_category = {}

-- Size: Loss Category
koscom_mdcsrealtime_equityderivatives_exture_v2_021.loss_category.size = 1

-- Display: Loss Category
koscom_mdcsrealtime_equityderivatives_exture_v2_021.loss_category.labels = {
  ["Y"] = "Loss Category: Yes (Y)",
  ["N"] = "Loss Category: No (N)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.loss_category.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.loss_category.labels[value] or "Loss Category: Unknown("..value..")"
end

-- Dissect: Loss Category
koscom_mdcsrealtime_equityderivatives_exture_v2_021.loss_category.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.loss_category.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.loss_category.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Loss Category: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.loss_category, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lot Size After Hours Trading: Lot Size(After-hours Trading).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.lot_size_after_hours_trading = {}

-- Size: Lot Size After Hours Trading
koscom_mdcsrealtime_equityderivatives_exture_v2_021.lot_size_after_hours_trading.size = 11

-- Display: Lot Size After Hours Trading
koscom_mdcsrealtime_equityderivatives_exture_v2_021.lot_size_after_hours_trading.display = function(value)
  return "Lot Size After Hours Trading: "..value
end

-- Dissect: Lot Size After Hours Trading
koscom_mdcsrealtime_equityderivatives_exture_v2_021.lot_size_after_hours_trading.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.lot_size_after_hours_trading.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.lot_size_after_hours_trading, range, value, "Lot Size After Hours Trading: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Lot Size After Hours Trading is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.lot_size_after_hours_trading.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.lot_size_after_hours_trading, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Low Liquidity: Low Liquidity.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.low_liquidity = {}

-- Size: Low Liquidity
koscom_mdcsrealtime_equityderivatives_exture_v2_021.low_liquidity.size = 1

-- Parse: Low Liquidity
koscom_mdcsrealtime_equityderivatives_exture_v2_021.low_liquidity.parse = TvbRange.string

-- Display: Low Liquidity
koscom_mdcsrealtime_equityderivatives_exture_v2_021.low_liquidity.labels = {
  ["Y"] = "Low Liquidity: Yes (Y)",
  ["N"] = "Low Liquidity: No (N)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.low_liquidity.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.low_liquidity.labels[value] or "Low Liquidity: Unknown("..value..")"
end

-- Dissect: Low Liquidity
koscom_mdcsrealtime_equityderivatives_exture_v2_021.low_liquidity.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.low_liquidity.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.low_liquidity.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.low_liquidity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.low_liquidity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lower Limit Price: A price subtracting the price limit from the base price.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.lower_limit_price = {}

-- Size: Lower Limit Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.lower_limit_price.size = 11

-- Display: Lower Limit Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.lower_limit_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.lower_limit_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Lower Limit Price: No Value"
  end

  return "Lower Limit Price: "..text
end

-- Dissect: Lower Limit Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.lower_limit_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.lower_limit_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.lower_limit_price, range, value, "Lower Limit Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Lower Limit Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.lower_limit_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.lower_limit_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lowest Order Price: An lower limit price of an issue of which base price is settled with today's
-- single price.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.lowest_order_price = {}

-- Size: Lowest Order Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.lowest_order_price.size = 11

-- Display: Lowest Order Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.lowest_order_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.lowest_order_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Lowest Order Price: No Value"
  end

  return "Lowest Order Price: "..text
end

-- Dissect: Lowest Order Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.lowest_order_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.lowest_order_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.lowest_order_price, range, value, "Lowest Order Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Lowest Order Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.lowest_order_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.lowest_order_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lp End Date: End date of Liquidity Provide.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.lp_end_date = {}

-- Size: Lp End Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.lp_end_date.size = 8

-- Display: Lp End Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.lp_end_date.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Lp End Date: No Value"
  end

  if #value < 8 then
    return "Lp End Date: "..value
  end

  return "Lp End Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Lp End Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.lp_end_date.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.lp_end_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.lp_end_date.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Lp End Date: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.lp_end_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lp Order: Y/N to LP Order.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.lp_order = {}

-- Size: Lp Order
koscom_mdcsrealtime_equityderivatives_exture_v2_021.lp_order.size = 1

-- Parse: Lp Order
koscom_mdcsrealtime_equityderivatives_exture_v2_021.lp_order.parse = TvbRange.string

-- Display: Lp Order
koscom_mdcsrealtime_equityderivatives_exture_v2_021.lp_order.labels = {
  ["Y"] = "Lp Order: Yes (Y)",
  ["N"] = "Lp Order: No (N)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.lp_order.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.lp_order.labels[value] or "Lp Order: Unknown("..value..")"
end

-- Dissect: Lp Order
koscom_mdcsrealtime_equityderivatives_exture_v2_021.lp_order.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.lp_order.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.lp_order.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.lp_order.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.lp_order, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lp Start Date: Start date of Liquidity Provide.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.lp_start_date = {}

-- Size: Lp Start Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.lp_start_date.size = 8

-- Display: Lp Start Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.lp_start_date.display = function(value)
  if #value < 8 then
    return "Lp Start Date: "..value
  end

  return "Lp Start Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Lp Start Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.lp_start_date.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.lp_start_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.lp_start_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.lp_start_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Alert: Market Alert.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_alert = {}

-- Size: Market Alert
koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_alert.size = 1

-- Parse: Market Alert
koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_alert.parse = TvbRange.string

-- Display: Market Alert
koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_alert.labels = {
  ["Y"] = "Market Alert: Yes (Y)",
  ["N"] = "Market Alert: No (N)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_alert.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_alert.labels[value] or "Market Alert: Unknown("..value..")"
end

-- Dissect: Market Alert
koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_alert.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_alert.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_alert.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_alert.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.market_alert, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Alert Type Code: Market Alert_Type Code 00: N/A (None of items chosen for those may
-- notified market warning) 01: Investment Warning 02: Investment Alert 03: Investment Danger.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_alert_type_code = {}

-- Size: Market Alert Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_alert_type_code.size = 2

-- Display: Market Alert Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_alert_type_code.labels = {
  ["00"] = "Market Alert Type Code: Not Applicable (00)",
  ["01"] = "Market Alert Type Code: Investment Warning (01)",
  ["02"] = "Market Alert Type Code: Investment Alert (02)",
  ["03"] = "Market Alert Type Code: Investment Danger (03)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_alert_type_code.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_alert_type_code.labels[value] or "Market Alert Type Code: Unknown("..value..")"
end

-- Dissect: Market Alert Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_alert_type_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_alert_type_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_alert_type_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.market_alert_type_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Capitalization Type Code: Market Capitalization Type Code KOSPI(0: N/A, 1: Large, 2:
-- Medium, 3: Small) KOSDAQ(0: N/A, 1: Large, 2: Medium, 3: Small).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_capitalization_type_code = {}

-- Size: Market Capitalization Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_capitalization_type_code.size = 1

-- Parse: Market Capitalization Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_capitalization_type_code.parse = TvbRange.string

-- Display: Market Capitalization Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_capitalization_type_code.labels = {
  ["0"] = "Market Capitalization Type Code: Not Applicable (0)",
  ["1"] = "Market Capitalization Type Code: Large (1)",
  ["2"] = "Market Capitalization Type Code: Medium (2)",
  ["3"] = "Market Capitalization Type Code: Small (3)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_capitalization_type_code.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_capitalization_type_code.labels[value] or "Market Capitalization Type Code: Unknown("..value..")"
end

-- Dissect: Market Capitalization Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_capitalization_type_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_capitalization_type_code.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_capitalization_type_code.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_capitalization_type_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.market_capitalization_type_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Capitalization Weight: Weighted market capitalization (16 ASCII digits with 6 implied
-- decimal places).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_capitalization_weight = {}

-- Size: Market Capitalization Weight
koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_capitalization_weight.size = 16

-- Display: Market Capitalization Weight
koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_capitalization_weight.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_capitalization_weight.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Market Capitalization Weight: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 6 then
    return "Market Capitalization Weight: "..text.." (expected 6 places)"
  end

  return "Market Capitalization Weight: "..text
end

-- Dissect: Market Capitalization Weight
koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_capitalization_weight.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_capitalization_weight.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.market_capitalization_weight, range, value, "Market Capitalization Weight: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Market Capitalization Weight is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_capitalization_weight.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.market_capitalization_weight, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Making Lp Type Code: Whether the contract is classified as market making or liquidity
-- provision M: Market making L: Liquidity provision

koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_making_lp_type_code = {}

-- Size: Market Making Lp Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_making_lp_type_code.size = 1

-- Parse: Market Making Lp Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_making_lp_type_code.parse = TvbRange.string

-- Display: Market Making Lp Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_making_lp_type_code.labels = {
  ["M"] = "Market Making Lp Type Code: Market Making (M)",
  ["L"] = "Market Making Lp Type Code: Liquidity Provision (L)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_making_lp_type_code.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_making_lp_type_code.labels[value] or "Market Making Lp Type Code: Unknown("..value..")"
end

-- Dissect: Market Making Lp Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_making_lp_type_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_making_lp_type_code.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_making_lp_type_code.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_making_lp_type_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.market_making_lp_type_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Making Possibility: Market Making Possibility.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_making_possibility = {}

-- Size: Market Making Possibility
koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_making_possibility.size = 1

-- Parse: Market Making Possibility
koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_making_possibility.parse = TvbRange.string

-- Display: Market Making Possibility
koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_making_possibility.labels = {
  ["Y"] = "Market Making Possibility: Yes (Y)",
  ["N"] = "Market Making Possibility: No (N)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_making_possibility.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_making_possibility.labels[value] or "Market Making Possibility: Unknown("..value..")"
end

-- Dissect: Market Making Possibility
koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_making_possibility.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_making_possibility.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_making_possibility.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_making_possibility.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.market_making_possibility, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Operation Product Id: The ID refers to a group of products that are traded with the same
-- trading schedule control.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_operation_product_id = {}

-- Size: Market Operation Product Id
koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_operation_product_id.size = 3

-- Display: Market Operation Product Id
koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_operation_product_id.labels = {
  ["STK"] = "Market Operation Product Id: Kospi (STK)",
  ["KSQ"] = "Market Operation Product Id: Kosdaq (KSQ)",
  ["KNX"] = "Market Operation Product Id: Konex (KNX)",
  ["BND"] = "Market Operation Product Id: General Bond (BND)",
  ["SMB"] = "Market Operation Product Id: Small Bond (SMB)",
  ["KTS"] = "Market Operation Product Id: Korea Treasury Bond (KTS)",
  ["RPO"] = "Market Operation Product Id: Repo (RPO)",
  ["ETS"] = "Market Operation Product Id: Emissions (ETS)",
  ["CMD"] = "Market Operation Product Id: Gold (CMD)",
  ["FA0"] = "Market Operation Product Id: Energy And Chemicals Futures (FA0)",
  ["FA1"] = "Market Operation Product Id: Information Technology Futures (FA1)",
  ["FA2"] = "Market Operation Product Id: Financials Futures (FA2)",
  ["FA3"] = "Market Operation Product Id: Consumer Discretionary Futures (FA3)",
  ["FA4"] = "Market Operation Product Id: High Dividend Yield 50 (FA4)",
  ["FA5"] = "Market Operation Product Id: Growth Dividend Yield 50 (FA5)",
  ["FA6"] = "Market Operation Product Id: Constructions Futures (FA6)",
  ["FA7"] = "Market Operation Product Id: Heavy Industries Futures (FA7)",
  ["FA8"] = "Market Operation Product Id: Health Care Futures (FA8)",
  ["FA9"] = "Market Operation Product Id: Steels And Materials Futures (FA9)",
  ["FAA"] = "Market Operation Product Id: Consumer Staples Futures (FAA)",
  ["FAB"] = "Market Operation Product Id: Industrials Futures (FAB)",
  ["FAC"] = "Market Operation Product Id: Derivatives Bbig K New Deal Futures (FAC)",
  ["FAD"] = "Market Operation Product Id: Derivatives Secondary Battery K New Deal Futures (FAD)",
  ["FAE"] = "Market Operation Product Id: Derivatives Bio K New Deal Futures (FAE)",
  ["FAH"] = "Market Operation Product Id: Korea Value Up Index Futures (FAH)",
  ["FAL"] = "Market Operation Product Id: Krx Semicon Index Futures (FAL)",
  ["FB3"] = "Market Operation Product Id: Ktb Futures 3 Year (FB3)",
  ["FB5"] = "Market Operation Product Id: Ktb Futures 5 Year (FB5)",
  ["FBA"] = "Market Operation Product Id: Ktb Futures 10 Year (FBA)",
  ["FBL"] = "Market Operation Product Id: Ktb Futures 30 Year (FBL)",
  ["FBC"] = "Market Operation Product Id: Derivatives Futures 310 Y Ktb Futures Spread (FBC)",
  ["FCN"] = "Market Operation Product Id: Cnh Futures (FCN)",
  ["FEU"] = "Market Operation Product Id: Euro Futures (FEU)",
  ["FKG"] = "Market Operation Product Id: Gold Futures (FKG)",
  ["FKI"] = "Market Operation Product Id: Kospi 200 Futures (FKI)",
  ["FKQ"] = "Market Operation Product Id: Kosdaq Equity Futures (FKQ)",
  ["FLH"] = "Market Operation Product Id: Lean Hog Futures (FLH)",
  ["FMK"] = "Market Operation Product Id: Mini Kospi 200 Futures (FMK)",
  ["FQG"] = "Market Operation Product Id: Kosdaq Global Index Futures (FQG)",
  ["FSI"] = "Market Operation Product Id: Kosdaq 150 Futures (FSI)",
  ["FST"] = "Market Operation Product Id: Equity Futures (FST)",
  ["FUD"] = "Market Operation Product Id: Usd Futures (FUD)",
  ["FVK"] = "Market Operation Product Id: Volatility Index Futures (FVK)",
  ["FX3"] = "Market Operation Product Id: Krx 300 Futures (FX3)",
  ["FYN"] = "Market Operation Product Id: Jpy Futures (FYN)",
  ["OKI"] = "Market Operation Product Id: Kospi 200 Options (OKI)",
  ["OKQ"] = "Market Operation Product Id: Kosdaq Equity Options (OKQ)",
  ["OMK"] = "Market Operation Product Id: Mini Kospi 200 Options (OMK)",
  ["OQI"] = "Market Operation Product Id: Kosdaq 150 Options (OQI)",
  ["OST"] = "Market Operation Product Id: Equity Options (OST)",
  ["OUD"] = "Market Operation Product Id: Usd Options (OUD)",
  ["OWK"] = "Market Operation Product Id: Kospi 200 Weekly Options (OWK)",
  ["OWQ"] = "Market Operation Product Id: Kosdaq 150 Weekly Options (OWQ)",
  ["OWS"] = "Market Operation Product Id: Weekly Stock Options (OWS)",
  ["XUD"] = "Market Operation Product Id: Usd Flex Futures (XUD)",
  ["FRF"] = "Market Operation Product Id: Three Months Rfr Futures (FRF)",
  ["NFK"] = "Market Operation Product Id: Night Kospi 200 Futures (NFK)",
  ["NFM"] = "Market Operation Product Id: Night Mini Kospi 200 Futures (NFM)",
  ["NFQ"] = "Market Operation Product Id: Night Kosdaq 150 Futures (NFQ)",
  ["NOK"] = "Market Operation Product Id: Night Kospi 200 Options (NOK)",
  ["NOM"] = "Market Operation Product Id: Night Mini Kospi 200 Options (NOM)",
  ["NOW"] = "Market Operation Product Id: Night Kospi 200 Weekly Options (NOW)",
  ["NOQ"] = "Market Operation Product Id: Night Kosdaq 150 Options (NOQ)",
  ["NF3"] = "Market Operation Product Id: Night 3 Year Ktb Futures (NF3)",
  ["NFA"] = "Market Operation Product Id: Night 10 Year Ktb Futures (NFA)",
  ["NFU"] = "Market Operation Product Id: Night Usd Futures (NFU)",
  ["NWQ"] = "Market Operation Product Id: Night Kosdaq 150 Weekly Options (NWQ)",
  ["ALL"] = "Market Operation Product Id: All (ALL)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_operation_product_id.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_operation_product_id.labels[value] or "Market Operation Product Id: Unknown("..value..")"
end

-- Dissect: Market Operation Product Id
koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_operation_product_id.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_operation_product_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_operation_product_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.market_operation_product_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Participant Number: A number given to each market participants. If a participant is a
-- member of more than two exchanges, different numbers to be given by exchanges.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_participant_number = {}

-- Size: Market Participant Number
koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_participant_number.size = 5

-- Display: Market Participant Number
koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_participant_number.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Market Participant Number: No Value"
  end

  return "Market Participant Number: "..value
end

-- Dissect: Market Participant Number
koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_participant_number.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_participant_number.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_participant_number.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Market Participant Number: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.market_participant_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Price Index Krx: Market price index value (16 ASCII digits with 6 implied decimal places).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_price_index_krx = {}

-- Size: Market Price Index Krx
koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_price_index_krx.size = 16

-- Display: Market Price Index Krx
koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_price_index_krx.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_price_index_krx.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Market Price Index Krx: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 6 then
    return "Market Price Index Krx: "..text.." (expected 6 places)"
  end

  return "Market Price Index Krx: "..text
end

-- Dissect: Market Price Index Krx
koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_price_index_krx.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_price_index_krx.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.market_price_index_krx, range, value, "Market Price Index Krx: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Market Price Index Krx is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_price_index_krx.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.market_price_index_krx, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Price Index Ktb: Market price index (11 ASCII digits with 4 implied decimal places).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_price_index_ktb = {}

-- Size: Market Price Index Ktb
koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_price_index_ktb.size = 11

-- Display: Market Price Index Ktb
koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_price_index_ktb.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_price_index_ktb.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Market Price Index Ktb: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 4 then
    return "Market Price Index Ktb: "..text.." (expected 4 places)"
  end

  return "Market Price Index Ktb: "..text
end

-- Dissect: Market Price Index Ktb
koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_price_index_ktb.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_price_index_ktb.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.market_price_index_ktb, range, value, "Market Price Index Ktb: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Market Price Index Ktb is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_price_index_ktb.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.market_price_index_ktb, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Price Index Weight: Weighted market price index value (16 ASCII digits with 6 implied
-- decimal places).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_price_index_weight = {}

-- Size: Market Price Index Weight
koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_price_index_weight.size = 16

-- Display: Market Price Index Weight
koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_price_index_weight.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_price_index_weight.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Market Price Index Weight: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 6 then
    return "Market Price Index Weight: "..text.." (expected 6 places)"
  end

  return "Market Price Index Weight: "..text
end

-- Dissect: Market Price Index Weight
koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_price_index_weight.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_price_index_weight.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.market_price_index_weight, range, value, "Market Price Index Weight: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Market Price Index Weight is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_price_index_weight.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.market_price_index_weight, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Price Order Permission Type Code: Bitwise opration 1: FAS (Fill And Stay) 2: FOK (Fill Or
-- Kill) 4: FAK (Fill And Kill) 8: GTS (Good for the Session) 16: GTC (Good Till Cancel) 32: GTD
-- (Good Till Date).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_price_order_permission_type_code = {}

-- Size: Market Price Order Permission Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_price_order_permission_type_code.size = 5

-- Display: Market Price Order Permission Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_price_order_permission_type_code.display = function(value)
  return "Market Price Order Permission Type Code: "..value
end

-- Dissect: Market Price Order Permission Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_price_order_permission_type_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_price_order_permission_type_code.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.market_price_order_permission_type_code, range, value, "Market Price Order Permission Type Code: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Market Price Order Permission Type Code is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_price_order_permission_type_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.market_price_order_permission_type_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Value: Market Value.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_value = {}

-- Size: Market Value
koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_value.size = 11

-- Display: Market Value
koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_value.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_value.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Market Value: No Value"
  end

  return "Market Value: "..text
end

-- Dissect: Market Value
koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_value.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_value.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.market_value, range, value, "Market Value: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Market Value is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.market_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Maturity Code: Bond Prime Index Maturity Code. JA000 maturity identifier; check the TR-CODE for
-- the specific maturity bucket.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.maturity_code = {}

-- Size: Maturity Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.maturity_code.size = 3

-- Display: Maturity Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.maturity_code.labels = {
  ["000"] = "Maturity Code: Overall (000)",
  ["100"] = "Maturity Code: 3 Years (100)",
  ["110"] = "Maturity Code: 3 Years Prompt Contract (110)",
  ["120"] = "Maturity Code: 3 Years Front Contract (120)",
  ["200"] = "Maturity Code: 5 Years (200)",
  ["210"] = "Maturity Code: 5 Years Prompt Contract (210)",
  ["220"] = "Maturity Code: 5 Years Front Contract (220)",
  ["300"] = "Maturity Code: 10 Years (300)",
  ["310"] = "Maturity Code: 10 Years Prompt Contract (310)",
  ["320"] = "Maturity Code: 10 Years Front Contract (320)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.maturity_code.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.maturity_code.labels[value] or "Maturity Code: Unknown("..value..")"
end

-- Dissect: Maturity Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.maturity_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.maturity_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.maturity_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.maturity_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Maturity Date: Maturity date of Mutual Fund, REITs, Shipbuilding Company.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.maturity_date = {}

-- Size: Maturity Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.maturity_date.size = 8

-- Display: Maturity Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.maturity_date.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Maturity Date: No Value"
  end

  if #value < 8 then
    return "Maturity Date: "..value
  end

  return "Maturity Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Maturity Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.maturity_date.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.maturity_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.maturity_date.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Maturity Date: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.maturity_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Maximum Bid Price: LP_Maximum bid price.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.maximum_bid_price = {}

-- Size: Maximum Bid Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.maximum_bid_price.size = 22

-- Display: Maximum Bid Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.maximum_bid_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.maximum_bid_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Maximum Bid Price: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 3 then
    return "Maximum Bid Price: "..text.." (expected 3 places)"
  end

  return "Maximum Bid Price: "..text
end

-- Dissect: Maximum Bid Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.maximum_bid_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.maximum_bid_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.maximum_bid_price, range, value, "Maximum Bid Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Maximum Bid Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.maximum_bid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.maximum_bid_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Maximum Order Price: Maximum Order Price.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.maximum_order_price = {}

-- Size: Maximum Order Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.maximum_order_price.size = 22

-- Display: Maximum Order Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.maximum_order_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.maximum_order_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Maximum Order Price: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 3 then
    return "Maximum Order Price: "..text.." (expected 3 places)"
  end

  return "Maximum Order Price: "..text
end

-- Dissect: Maximum Order Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.maximum_order_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.maximum_order_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.maximum_order_price, range, value, "Maximum Order Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Maximum Order Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.maximum_order_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.maximum_order_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Maximum Volume Of Multiple Order: Maximum number of trading unit for LP/MM placing an order.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.maximum_volume_of_multiple_order = {}

-- Size: Maximum Volume Of Multiple Order
koscom_mdcsrealtime_equityderivatives_exture_v2_021.maximum_volume_of_multiple_order.size = 11

-- Display: Maximum Volume Of Multiple Order
koscom_mdcsrealtime_equityderivatives_exture_v2_021.maximum_volume_of_multiple_order.display = function(value)
  return "Maximum Volume Of Multiple Order: "..value
end

-- Dissect: Maximum Volume Of Multiple Order
koscom_mdcsrealtime_equityderivatives_exture_v2_021.maximum_volume_of_multiple_order.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.maximum_volume_of_multiple_order.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.maximum_volume_of_multiple_order, range, value, "Maximum Volume Of Multiple Order: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Maximum Volume Of Multiple Order is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.maximum_volume_of_multiple_order.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.maximum_volume_of_multiple_order, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Sequence Number: A message sequence number given by Market data team - Market data: seq
-- number is given by instruments and boards (※ only for high-bandwidth service) - Batch Data: seq
-- number is given by Information Ca.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.message_sequence_number = {}

-- Size: Message Sequence Number
koscom_mdcsrealtime_equityderivatives_exture_v2_021.message_sequence_number.size = 8

-- Display: Message Sequence Number
koscom_mdcsrealtime_equityderivatives_exture_v2_021.message_sequence_number.display = function(value)
  return "Message Sequence Number: "..value
end

-- Dissect: Message Sequence Number
koscom_mdcsrealtime_equityderivatives_exture_v2_021.message_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.message_sequence_number.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Holds no value when every byte is a space
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.message_sequence_number, range, value, "Message Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.message_sequence_number, range, value, "Message Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Message Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.message_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.message_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mid Price Order Permission Type Code: Bitwise opration 1: FAS (Fill And Stay) 2: FOK (Fill Or
-- Kill) 4: FAK (Fill And Kill) 8: GTS (Good for the Session) 16: GTC (Good Till Cancel) 32: GTD
-- (Good Till Date).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.mid_price_order_permission_type_code = {}

-- Size: Mid Price Order Permission Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.mid_price_order_permission_type_code.size = 5

-- Display: Mid Price Order Permission Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.mid_price_order_permission_type_code.display = function(value)
  return "Mid Price Order Permission Type Code: "..value
end

-- Dissect: Mid Price Order Permission Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.mid_price_order_permission_type_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.mid_price_order_permission_type_code.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.mid_price_order_permission_type_code, range, value, "Mid Price Order Permission Type Code: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Mid Price Order Permission Type Code is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.mid_price_order_permission_type_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.mid_price_order_permission_type_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Minimum Ask Price: LP_Minimum ask price.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.minimum_ask_price = {}

-- Size: Minimum Ask Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.minimum_ask_price.size = 22

-- Display: Minimum Ask Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.minimum_ask_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.minimum_ask_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Minimum Ask Price: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 3 then
    return "Minimum Ask Price: "..text.." (expected 3 places)"
  end

  return "Minimum Ask Price: "..text
end

-- Dissect: Minimum Ask Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.minimum_ask_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.minimum_ask_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.minimum_ask_price, range, value, "Minimum Ask Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Minimum Ask Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.minimum_ask_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.minimum_ask_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Minimum Order Price: A minimum order price for Block/Basket Trading. (Block: 100 million KRW,
-- Basket: more than 1 billion KRW).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.minimum_order_price = {}

-- Size: Minimum Order Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.minimum_order_price.size = 22

-- Display: Minimum Order Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.minimum_order_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.minimum_order_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Minimum Order Price: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 3 then
    return "Minimum Order Price: "..text.." (expected 3 places)"
  end

  return "Minimum Order Price: "..text
end

-- Dissect: Minimum Order Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.minimum_order_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.minimum_order_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.minimum_order_price, range, value, "Minimum Order Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Minimum Order Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.minimum_order_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.minimum_order_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Minimum Order Volume: Minimum number of trading unit for LP/MM placing an order Eg) If the value
-- is 10 and trading_x000D_ unit is 10 shares, LP/MM Quote should be_x000D_ more than 100 shares
-- (Contract).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.minimum_order_volume = {}

-- Size: Minimum Order Volume
koscom_mdcsrealtime_equityderivatives_exture_v2_021.minimum_order_volume.size = 11

-- Display: Minimum Order Volume
koscom_mdcsrealtime_equityderivatives_exture_v2_021.minimum_order_volume.display = function(value)
  return "Minimum Order Volume: "..value
end

-- Dissect: Minimum Order Volume
koscom_mdcsrealtime_equityderivatives_exture_v2_021.minimum_order_volume.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.minimum_order_volume.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.minimum_order_volume, range, value, "Minimum Order Volume: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Minimum Order Volume is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.minimum_order_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.minimum_order_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Monthly Cycle Of Coupon Payment: 0: Irregular 0: Coupon Bond, Compound Interest Bond and others
-- are not transmitted.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.monthly_cycle_of_coupon_payment = {}

-- Size: Monthly Cycle Of Coupon Payment
koscom_mdcsrealtime_equityderivatives_exture_v2_021.monthly_cycle_of_coupon_payment.size = 4

-- Display: Monthly Cycle Of Coupon Payment
koscom_mdcsrealtime_equityderivatives_exture_v2_021.monthly_cycle_of_coupon_payment.display = function(value)
  return "Monthly Cycle Of Coupon Payment: "..value
end

-- Dissect: Monthly Cycle Of Coupon Payment
koscom_mdcsrealtime_equityderivatives_exture_v2_021.monthly_cycle_of_coupon_payment.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.monthly_cycle_of_coupon_payment.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.monthly_cycle_of_coupon_payment, range, value, "Monthly Cycle Of Coupon Payment: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Monthly Cycle Of Coupon Payment is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.monthly_cycle_of_coupon_payment.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.monthly_cycle_of_coupon_payment, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Name Of A Market Participant In En: Name of a Market Participant in EN.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.name_of_a_market_participant_in_en = {}

-- Size: Name Of A Market Participant In En
koscom_mdcsrealtime_equityderivatives_exture_v2_021.name_of_a_market_participant_in_en.size = 80

-- Display: Name Of A Market Participant In En
koscom_mdcsrealtime_equityderivatives_exture_v2_021.name_of_a_market_participant_in_en.display = function(value)
  return "Name Of A Market Participant In En: "..value
end

-- Dissect: Name Of A Market Participant In En
koscom_mdcsrealtime_equityderivatives_exture_v2_021.name_of_a_market_participant_in_en.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.name_of_a_market_participant_in_en.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.name_of_a_market_participant_in_en.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.name_of_a_market_participant_in_en, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Name Of A Market Participant In Kr: Name of a Market Participant in KR.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.name_of_a_market_participant_in_kr = {}

-- Size: Name Of A Market Participant In Kr
koscom_mdcsrealtime_equityderivatives_exture_v2_021.name_of_a_market_participant_in_kr.size = 80

-- Display: Name Of A Market Participant In Kr
koscom_mdcsrealtime_equityderivatives_exture_v2_021.name_of_a_market_participant_in_kr.display = function(value)
  return "Name Of A Market Participant In Kr: "..value
end

-- Dissect: Name Of A Market Participant In Kr
koscom_mdcsrealtime_equityderivatives_exture_v2_021.name_of_a_market_participant_in_kr.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.name_of_a_market_participant_in_kr.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.name_of_a_market_participant_in_kr.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.name_of_a_market_participant_in_kr, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- National Stock: National Stock (only for KOSPI).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.national_stock = {}

-- Size: National Stock
koscom_mdcsrealtime_equityderivatives_exture_v2_021.national_stock.size = 1

-- Parse: National Stock
koscom_mdcsrealtime_equityderivatives_exture_v2_021.national_stock.parse = TvbRange.string

-- Display: National Stock
koscom_mdcsrealtime_equityderivatives_exture_v2_021.national_stock.labels = {
  ["Y"] = "National Stock: Yes (Y)",
  ["N"] = "National Stock: No (N)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.national_stock.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.national_stock.labels[value] or "National Stock: Unknown("..value..")"
end

-- Dissect: National Stock
koscom_mdcsrealtime_equityderivatives_exture_v2_021.national_stock.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.national_stock.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.national_stock.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.national_stock.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.national_stock, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Next Coupon Payment Date: Next Coupon Payment Date.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.next_coupon_payment_date = {}

-- Size: Next Coupon Payment Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.next_coupon_payment_date.size = 8

-- Display: Next Coupon Payment Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.next_coupon_payment_date.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Next Coupon Payment Date: No Value"
  end

  if #value < 8 then
    return "Next Coupon Payment Date: "..value
  end

  return "Next Coupon Payment Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Next Coupon Payment Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.next_coupon_payment_date.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.next_coupon_payment_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.next_coupon_payment_date.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Next Coupon Payment Date: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.next_coupon_payment_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Number Of Amortization: Number of Amortization.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.number_of_amortization = {}

-- Size: Number Of Amortization
koscom_mdcsrealtime_equityderivatives_exture_v2_021.number_of_amortization.size = 5

-- Display: Number Of Amortization
koscom_mdcsrealtime_equityderivatives_exture_v2_021.number_of_amortization.display = function(value)
  return "Number Of Amortization: "..value
end

-- Dissect: Number Of Amortization
koscom_mdcsrealtime_equityderivatives_exture_v2_021.number_of_amortization.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.number_of_amortization.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.number_of_amortization, range, value, "Number Of Amortization: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Number Of Amortization is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.number_of_amortization.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.number_of_amortization, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Number Of Listed Shares: Number of listed shares.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.number_of_listed_shares = {}

-- Size: Number Of Listed Shares
koscom_mdcsrealtime_equityderivatives_exture_v2_021.number_of_listed_shares.size = 16

-- Display: Number Of Listed Shares
koscom_mdcsrealtime_equityderivatives_exture_v2_021.number_of_listed_shares.display = function(value)
  return "Number Of Listed Shares: "..value
end

-- Dissect: Number Of Listed Shares
koscom_mdcsrealtime_equityderivatives_exture_v2_021.number_of_listed_shares.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.number_of_listed_shares.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.number_of_listed_shares, range, value, "Number Of Listed Shares: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Number Of Listed Shares is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.number_of_listed_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.number_of_listed_shares, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Number Of Months For Grace: Number of Months for Grace.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.number_of_months_for_grace = {}

-- Size: Number Of Months For Grace
koscom_mdcsrealtime_equityderivatives_exture_v2_021.number_of_months_for_grace.size = 4

-- Display: Number Of Months For Grace
koscom_mdcsrealtime_equityderivatives_exture_v2_021.number_of_months_for_grace.display = function(value)
  return "Number Of Months For Grace: "..value
end

-- Dissect: Number Of Months For Grace
koscom_mdcsrealtime_equityderivatives_exture_v2_021.number_of_months_for_grace.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.number_of_months_for_grace.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.number_of_months_for_grace, range, value, "Number Of Months For Grace: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Number Of Months For Grace is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.number_of_months_for_grace.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.number_of_months_for_grace, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Number Of Repo Trade Periods: Acutal number of Repo trade periods in Spec.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.number_of_repo_trade_periods = {}

-- Size: Number Of Repo Trade Periods
koscom_mdcsrealtime_equityderivatives_exture_v2_021.number_of_repo_trade_periods.size = 3

-- Display: Number Of Repo Trade Periods
koscom_mdcsrealtime_equityderivatives_exture_v2_021.number_of_repo_trade_periods.display = function(value)
  return "Number Of Repo Trade Periods: "..value
end

-- Dissect: Number Of Repo Trade Periods
koscom_mdcsrealtime_equityderivatives_exture_v2_021.number_of_repo_trade_periods.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.number_of_repo_trade_periods.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.number_of_repo_trade_periods, range, value, "Number Of Repo Trade Periods: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Number Of Repo Trade Periods is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.number_of_repo_trade_periods.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.number_of_repo_trade_periods, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Opening Price: The first price that a security traded upon the opening of the regular session.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.opening_price = {}

-- Size: Opening Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.opening_price.size = 11

-- Display: Opening Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.opening_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.opening_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Opening Price: No Value"
  end

  return "Opening Price: "..text
end

-- Dissect: Opening Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.opening_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.opening_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.opening_price, range, value, "Opening Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Opening Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.opening_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.opening_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Other Stock Type Code: 0: N/A(Common Stock) 1: Old Preferred Stock 2: New Preferred Stock 9:
-- Other types of Stocks.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.other_stock_type_code = {}

-- Size: Other Stock Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.other_stock_type_code.size = 1

-- Parse: Other Stock Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.other_stock_type_code.parse = TvbRange.string

-- Display: Other Stock Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.other_stock_type_code.labels = {
  ["0"] = "Other Stock Type Code: Common Stock (0)",
  ["1"] = "Other Stock Type Code: Old Preferred Stock (1)",
  ["2"] = "Other Stock Type Code: New Preferred Stock (2)",
  ["9"] = "Other Stock Type Code: Other Types Of Stocks (9)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.other_stock_type_code.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.other_stock_type_code.labels[value] or "Other Stock Type Code: Unknown("..value..")"
end

-- Dissect: Other Stock Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.other_stock_type_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.other_stock_type_code.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.other_stock_type_code.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.other_stock_type_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.other_stock_type_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Par Value: Par Value.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.par_value = {}

-- Size: Par Value
koscom_mdcsrealtime_equityderivatives_exture_v2_021.par_value.size = 11

-- Display: Par Value
koscom_mdcsrealtime_equityderivatives_exture_v2_021.par_value.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.par_value.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Par Value: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 3 then
    return "Par Value: "..text.." (expected 3 places)"
  end

  return "Par Value: "..text
end

-- Dissect: Par Value
koscom_mdcsrealtime_equityderivatives_exture_v2_021.par_value.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.par_value.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.par_value, range, value, "Par Value: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Par Value is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.par_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.par_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Par Value Type Code: 00: N/A 01: Split at par value 02: Consolidation at par value 03: Stock
-- split 04: Reverse stock split 99: Others.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.par_value_type_code = {}

-- Size: Par Value Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.par_value_type_code.size = 2

-- Display: Par Value Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.par_value_type_code.labels = {
  ["00"] = "Par Value Type Code: Not Applicable (00)",
  ["01"] = "Par Value Type Code: Split At Par Value (01)",
  ["02"] = "Par Value Type Code: Consolidation At Par Value (02)",
  ["03"] = "Par Value Type Code: Stock Split (03)",
  ["04"] = "Par Value Type Code: Reverse Stock Split (04)",
  ["99"] = "Par Value Type Code: Others (99)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.par_value_type_code.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.par_value_type_code.labels[value] or "Par Value Type Code: Unknown("..value..")"
end

-- Dissect: Par Value Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.par_value_type_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.par_value_type_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.par_value_type_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.par_value_type_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Pbr: Price-to-book Ratio.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.pbr = {}

-- Size: Pbr
koscom_mdcsrealtime_equityderivatives_exture_v2_021.pbr.size = 13

-- Display: Pbr
koscom_mdcsrealtime_equityderivatives_exture_v2_021.pbr.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.pbr.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Pbr: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 6 then
    return "Pbr: "..text.." (expected 6 places)"
  end

  return "Pbr: "..text
end

-- Dissect: Pbr
koscom_mdcsrealtime_equityderivatives_exture_v2_021.pbr.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.pbr.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.pbr, range, value, "Pbr: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Pbr is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.pbr.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.pbr, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Per: PER.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.per = {}

-- Size: Per
koscom_mdcsrealtime_equityderivatives_exture_v2_021.per.size = 13

-- Display: Per
koscom_mdcsrealtime_equityderivatives_exture_v2_021.per.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.per.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Per: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 6 then
    return "Per: "..text.." (expected 6 places)"
  end

  return "Per: "..text
end

-- Dissect: Per
koscom_mdcsrealtime_equityderivatives_exture_v2_021.per.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.per.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.per, range, value, "Per: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Per is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.per.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.per, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Perpetual Bond Maturity Structure Status: Perpetual Bond_Maturity Structure Status Y: Applicable
-- N: Not Applicable.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.perpetual_bond_maturity_structure_status = {}

-- Size: Perpetual Bond Maturity Structure Status
koscom_mdcsrealtime_equityderivatives_exture_v2_021.perpetual_bond_maturity_structure_status.size = 1

-- Parse: Perpetual Bond Maturity Structure Status
koscom_mdcsrealtime_equityderivatives_exture_v2_021.perpetual_bond_maturity_structure_status.parse = TvbRange.string

-- Display: Perpetual Bond Maturity Structure Status
koscom_mdcsrealtime_equityderivatives_exture_v2_021.perpetual_bond_maturity_structure_status.labels = {
  ["Y"] = "Perpetual Bond Maturity Structure Status: Applicable (Y)",
  ["N"] = "Perpetual Bond Maturity Structure Status: Not Applicable (N)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.perpetual_bond_maturity_structure_status.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.perpetual_bond_maturity_structure_status.labels[value] or "Perpetual Bond Maturity Structure Status: Unknown("..value..")"
end

-- Dissect: Perpetual Bond Maturity Structure Status
koscom_mdcsrealtime_equityderivatives_exture_v2_021.perpetual_bond_maturity_structure_status.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.perpetual_bond_maturity_structure_status.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.perpetual_bond_maturity_structure_status.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.perpetual_bond_maturity_structure_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.perpetual_bond_maturity_structure_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Pre Issue Sale Coupon Payment Type Code: A method of paying an interest during the period from
-- sale date to issue date when pre-sale occurs before issue date. 1: At sales 2: At 1st coupon
-- payment 3. At maturity 4. At sales (KTB Types).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.pre_issue_sale_coupon_payment_type_code = {}

-- Size: Pre Issue Sale Coupon Payment Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.pre_issue_sale_coupon_payment_type_code.size = 1

-- Display: Pre Issue Sale Coupon Payment Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.pre_issue_sale_coupon_payment_type_code.display = function(value)
  if value == "1" then
    return "Pre Issue Sale Coupon Payment Type Code: At Sales (1)"
  end
  if value == "2" then
    return "Pre Issue Sale Coupon Payment Type Code: At 1 St Coupon Payment (2)"
  end
  if value == "3" then
    return "Pre Issue Sale Coupon Payment Type Code: At Maturity (3)"
  end
  if value == "4" then
    return "Pre Issue Sale Coupon Payment Type Code: At Sales Ktb Types (4)"
  end
  if value == " " then
    return "Pre Issue Sale Coupon Payment Type Code: No Value (<whitespace>)"
  end

  return "Pre Issue Sale Coupon Payment Type Code: Unknown("..value..")"
end

-- Dissect: Pre Issue Sale Coupon Payment Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.pre_issue_sale_coupon_payment_type_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.pre_issue_sale_coupon_payment_type_code.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.pre_issue_sale_coupon_payment_type_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.pre_issue_sale_coupon_payment_type_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Pre Market Possibility: Y/N to pre-market possibility.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.pre_market_possibility = {}

-- Size: Pre Market Possibility
koscom_mdcsrealtime_equityderivatives_exture_v2_021.pre_market_possibility.size = 1

-- Parse: Pre Market Possibility
koscom_mdcsrealtime_equityderivatives_exture_v2_021.pre_market_possibility.parse = TvbRange.string

-- Display: Pre Market Possibility
koscom_mdcsrealtime_equityderivatives_exture_v2_021.pre_market_possibility.labels = {
  ["Y"] = "Pre Market Possibility: Yes (Y)",
  ["N"] = "Pre Market Possibility: No (N)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.pre_market_possibility.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.pre_market_possibility.labels[value] or "Pre Market Possibility: Unknown("..value..")"
end

-- Dissect: Pre Market Possibility
koscom_mdcsrealtime_equityderivatives_exture_v2_021.pre_market_possibility.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.pre_market_possibility.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.pre_market_possibility.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.pre_market_possibility.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.pre_market_possibility, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Preferred Stocks With Lesser Shares: Y/N to possibility of lack of listed shares on a certain
-- time compared to the standard.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.preferred_stocks_with_lesser_shares = {}

-- Size: Preferred Stocks With Lesser Shares
koscom_mdcsrealtime_equityderivatives_exture_v2_021.preferred_stocks_with_lesser_shares.size = 1

-- Parse: Preferred Stocks With Lesser Shares
koscom_mdcsrealtime_equityderivatives_exture_v2_021.preferred_stocks_with_lesser_shares.parse = TvbRange.string

-- Display: Preferred Stocks With Lesser Shares
koscom_mdcsrealtime_equityderivatives_exture_v2_021.preferred_stocks_with_lesser_shares.labels = {
  ["Y"] = "Preferred Stocks With Lesser Shares: Yes (Y)",
  ["N"] = "Preferred Stocks With Lesser Shares: No (N)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.preferred_stocks_with_lesser_shares.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.preferred_stocks_with_lesser_shares.labels[value] or "Preferred Stocks With Lesser Shares: Unknown("..value..")"
end

-- Dissect: Preferred Stocks With Lesser Shares
koscom_mdcsrealtime_equityderivatives_exture_v2_021.preferred_stocks_with_lesser_shares.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.preferred_stocks_with_lesser_shares.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.preferred_stocks_with_lesser_shares.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.preferred_stocks_with_lesser_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.preferred_stocks_with_lesser_shares, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Change Against Previous Day: 0: Mark Impossible 1:high limit 2:ascended 3:unchanged 4:low
-- limit 5:declined.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.price_change_against_previous_day = {}

-- Size: Price Change Against Previous Day
koscom_mdcsrealtime_equityderivatives_exture_v2_021.price_change_against_previous_day.size = 1

-- Parse: Price Change Against Previous Day
koscom_mdcsrealtime_equityderivatives_exture_v2_021.price_change_against_previous_day.parse = TvbRange.string

-- Display: Price Change Against Previous Day
koscom_mdcsrealtime_equityderivatives_exture_v2_021.price_change_against_previous_day.labels = {
  ["0"] = "Price Change Against Previous Day: Mark Impossible (0)",
  ["1"] = "Price Change Against Previous Day: High Limit (1)",
  ["2"] = "Price Change Against Previous Day: Ascended (2)",
  ["3"] = "Price Change Against Previous Day: Unchanged (3)",
  ["4"] = "Price Change Against Previous Day: Low Limit (4)",
  ["5"] = "Price Change Against Previous Day: Declined (5)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.price_change_against_previous_day.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.price_change_against_previous_day.labels[value] or "Price Change Against Previous Day: Unknown("..value..")"
end

-- Dissect: Price Change Against Previous Day
koscom_mdcsrealtime_equityderivatives_exture_v2_021.price_change_against_previous_day.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.price_change_against_previous_day.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.price_change_against_previous_day.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.price_change_against_previous_day.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.price_change_against_previous_day, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Prior Coupon Payment Date: Prior Coupon Payment Date.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.prior_coupon_payment_date = {}

-- Size: Prior Coupon Payment Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.prior_coupon_payment_date.size = 8

-- Display: Prior Coupon Payment Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.prior_coupon_payment_date.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Prior Coupon Payment Date: No Value"
  end

  if #value < 8 then
    return "Prior Coupon Payment Date: "..value
  end

  return "Prior Coupon Payment Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Prior Coupon Payment Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.prior_coupon_payment_date.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.prior_coupon_payment_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.prior_coupon_payment_date.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Prior Coupon Payment Date: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.prior_coupon_payment_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Random End Trigger Code: In case of trigger and conditional trigger(2) of random end in single
-- price session, random end will be triggered if price requirements defined in the random end rules
-- are met. ##Code Values## 0: No t.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.random_end_trigger_code = {}

-- Size: Random End Trigger Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.random_end_trigger_code.size = 1

-- Parse: Random End Trigger Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.random_end_trigger_code.parse = TvbRange.string

-- Display: Random End Trigger Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.random_end_trigger_code.labels = {
  ["0"] = "Random End Trigger Code: No Trigger (0)",
  ["1"] = "Random End Trigger Code: Trigger (1)",
  ["2"] = "Random End Trigger Code: Conditional Trigger (2)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.random_end_trigger_code.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.random_end_trigger_code.labels[value] or "Random End Trigger Code: Unknown("..value..")"
end

-- Dissect: Random End Trigger Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.random_end_trigger_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.random_end_trigger_code.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.random_end_trigger_code.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.random_end_trigger_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.random_end_trigger_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Record Date Of Dividend Payout: Record date of dividend payout 1: Exercise day 2: Last day of
-- previous year 3: Last day of current year.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.record_date_of_dividend_payout = {}

-- Size: Record Date Of Dividend Payout
koscom_mdcsrealtime_equityderivatives_exture_v2_021.record_date_of_dividend_payout.size = 1

-- Parse: Record Date Of Dividend Payout
koscom_mdcsrealtime_equityderivatives_exture_v2_021.record_date_of_dividend_payout.parse = TvbRange.string

-- Display: Record Date Of Dividend Payout
koscom_mdcsrealtime_equityderivatives_exture_v2_021.record_date_of_dividend_payout.labels = {
  ["1"] = "Record Date Of Dividend Payout: Exercise Day (1)",
  ["2"] = "Record Date Of Dividend Payout: Last Day Of Previous Year (2)",
  ["3"] = "Record Date Of Dividend Payout: Last Day Of Current Year (3)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.record_date_of_dividend_payout.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.record_date_of_dividend_payout.labels[value] or "Record Date Of Dividend Payout: Unknown("..value..")"
end

-- Dissect: Record Date Of Dividend Payout
koscom_mdcsrealtime_equityderivatives_exture_v2_021.record_date_of_dividend_payout.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.record_date_of_dividend_payout.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.record_date_of_dividend_payout.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.record_date_of_dividend_payout.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.record_date_of_dividend_payout, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Redemption Date: Redemption Date.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.redemption_date = {}

-- Size: Redemption Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.redemption_date.size = 8

-- Display: Redemption Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.redemption_date.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Redemption Date: No Value"
  end

  if #value < 8 then
    return "Redemption Date: "..value
  end

  return "Redemption Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Redemption Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.redemption_date.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.redemption_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.redemption_date.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Redemption Date: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.redemption_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Redemption Ratio At Maturity: Redemption Ratio at Maturity.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.redemption_ratio_at_maturity = {}

-- Size: Redemption Ratio At Maturity
koscom_mdcsrealtime_equityderivatives_exture_v2_021.redemption_ratio_at_maturity.size = 13

-- Display: Redemption Ratio At Maturity
koscom_mdcsrealtime_equityderivatives_exture_v2_021.redemption_ratio_at_maturity.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.redemption_ratio_at_maturity.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Redemption Ratio At Maturity: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 6 then
    return "Redemption Ratio At Maturity: "..text.." (expected 6 places)"
  end

  return "Redemption Ratio At Maturity: "..text
end

-- Dissect: Redemption Ratio At Maturity
koscom_mdcsrealtime_equityderivatives_exture_v2_021.redemption_ratio_at_maturity.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.redemption_ratio_at_maturity.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.redemption_ratio_at_maturity, range, value, "Redemption Ratio At Maturity: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Redemption Ratio At Maturity is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.redemption_ratio_at_maturity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.redemption_ratio_at_maturity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reevaluation Reason Code: Re-evaluation Reason Code 00: N/A 01: Split-off 02: Reduction of
-- capital 03: Long term-Business stop 04: Excessive dividends 05: Large-scale dividends 06:
-- Split-merger 07: Consolidation or Split-up of.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.reevaluation_reason_code = {}

-- Size: Reevaluation Reason Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.reevaluation_reason_code.size = 2

-- Display: Reevaluation Reason Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.reevaluation_reason_code.labels = {
  ["00"] = "Reevaluation Reason Code: Not Applicable (00)",
  ["01"] = "Reevaluation Reason Code: Split Off (01)",
  ["02"] = "Reevaluation Reason Code: Reduction Of Capital (02)",
  ["03"] = "Reevaluation Reason Code: Long Term Business Stop (03)",
  ["04"] = "Reevaluation Reason Code: Excessive Dividends (04)",
  ["05"] = "Reevaluation Reason Code: Large Scale Dividends (05)",
  ["06"] = "Reevaluation Reason Code: Split Merger (06)",
  ["07"] = "Reevaluation Reason Code: Consolidation Or Split Up Of Etn Stocks (07)",
  ["08"] = "Reevaluation Reason Code: Adjustment In Quotation Movement Of New Securities (08)",
  ["99"] = "Reevaluation Reason Code: Others (99)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.reevaluation_reason_code.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.reevaluation_reason_code.labels[value] or "Reevaluation Reason Code: Unknown("..value..")"
end

-- Dissect: Reevaluation Reason Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.reevaluation_reason_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.reevaluation_reason_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.reevaluation_reason_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.reevaluation_reason_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reference Index Leverage Inverse Type Code: Reference Index Leverage/Inverse Type Code.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.reference_index_leverage_inverse_type_code = {}

-- Size: Reference Index Leverage Inverse Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.reference_index_leverage_inverse_type_code.size = 2

-- Display: Reference Index Leverage Inverse Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.reference_index_leverage_inverse_type_code.display = function(value)
  if value == "P1" then
    return "Reference Index Leverage Inverse Type Code: General (P1)"
  end
  if value == "P2" then
    return "Reference Index Leverage Inverse Type Code: Leverage 2 X (P2)"
  end
  if value == "P3" then
    return "Reference Index Leverage Inverse Type Code: Leverage 3 X (P3)"
  end
  if value == "PA" then
    return "Reference Index Leverage Inverse Type Code: Leverage 0 Point 5 X (PA)"
  end
  if value == "PB" then
    return "Reference Index Leverage Inverse Type Code: Leverage 1 Point 5 X (PB)"
  end
  if value == "PC" then
    return "Reference Index Leverage Inverse Type Code: Leverage 2 Point 5 X (PC)"
  end
  if value == "N1" then
    return "Reference Index Leverage Inverse Type Code: Inverse 1 X (N1)"
  end
  if value == "N2" then
    return "Reference Index Leverage Inverse Type Code: Inverse 2 X (N2)"
  end
  if value == "N3" then
    return "Reference Index Leverage Inverse Type Code: Inverse 3 X (N3)"
  end
  if value == "NA" then
    return "Reference Index Leverage Inverse Type Code: Inverse 0 Point 5 X (NA)"
  end
  if value == "NB" then
    return "Reference Index Leverage Inverse Type Code: Inverse 1 Point 5 X (NB)"
  end
  if value == "NC" then
    return "Reference Index Leverage Inverse Type Code: Inverse 2 Point 5 X (NC)"
  end

  -- Check if field has value
  if value == nil or value == '' then
    return "Reference Index Leverage Inverse Type Code: No Value"
  end

  return "Reference Index Leverage Inverse Type Code: Unknown("..value..")"
end

-- Dissect: Reference Index Leverage Inverse Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.reference_index_leverage_inverse_type_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.reference_index_leverage_inverse_type_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.reference_index_leverage_inverse_type_code.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Reference Index Leverage Inverse Type Code: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.reference_index_leverage_inverse_type_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Regs: Y/N to REGS.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.regs = {}

-- Size: Regs
koscom_mdcsrealtime_equityderivatives_exture_v2_021.regs.size = 1

-- Parse: Regs
koscom_mdcsrealtime_equityderivatives_exture_v2_021.regs.parse = TvbRange.string

-- Display: Regs
koscom_mdcsrealtime_equityderivatives_exture_v2_021.regs.labels = {
  ["Y"] = "Regs: Yes (Y)",
  ["N"] = "Regs: No (N)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.regs.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.regs.labels[value] or "Regs: Unknown("..value..")"
end

-- Dissect: Regs
koscom_mdcsrealtime_equityderivatives_exture_v2_021.regs.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.regs.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.regs.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.regs.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.regs, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Rei Ts Type Code: 1: General REITs 2: CRV REITs.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.rei_ts_type_code = {}

-- Size: Rei Ts Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.rei_ts_type_code.size = 1

-- Display: Rei Ts Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.rei_ts_type_code.labels = {
  ["1"] = "Rei Ts Type Code: General Rei Ts (1)",
  ["2"] = "Rei Ts Type Code: Crv Rei Ts (2)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.rei_ts_type_code.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.rei_ts_type_code.labels[value] or "Rei Ts Type Code: Unknown("..value..")"
end

-- Dissect: Rei Ts Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.rei_ts_type_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.rei_ts_type_code.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.rei_ts_type_code.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Rei Ts Type Code: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.rei_ts_type_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reinvest Call Cash: Reinvested call cash during the calculation period (26 ASCII digits with 6
-- implied decimal places).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.reinvest_call_cash = {}

-- Size: Reinvest Call Cash
koscom_mdcsrealtime_equityderivatives_exture_v2_021.reinvest_call_cash.size = 26

-- Display: Reinvest Call Cash
koscom_mdcsrealtime_equityderivatives_exture_v2_021.reinvest_call_cash.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.reinvest_call_cash.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Reinvest Call Cash: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 6 then
    return "Reinvest Call Cash: "..text.." (expected 6 places)"
  end

  return "Reinvest Call Cash: "..text
end

-- Dissect: Reinvest Call Cash
koscom_mdcsrealtime_equityderivatives_exture_v2_021.reinvest_call_cash.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.reinvest_call_cash.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.reinvest_call_cash, range, value, "Reinvest Call Cash: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Reinvest Call Cash is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.reinvest_call_cash.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.reinvest_call_cash, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Repo Classification Code: REPO Classification Code.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_classification_code = {}

-- Size: Repo Classification Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_classification_code.size = 2

-- Display: Repo Classification Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_classification_code.display = function(value)
  return "Repo Classification Code: "..value
end

-- Dissect: Repo Classification Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_classification_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_classification_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_classification_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.repo_classification_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Repo Classification Name: REPO Classification Name.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_classification_name = {}

-- Size: Repo Classification Name
koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_classification_name.size = 20

-- Display: Repo Classification Name
koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_classification_name.display = function(value)
  return "Repo Classification Name: "..value
end

-- Dissect: Repo Classification Name
koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_classification_name.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_classification_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_classification_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.repo_classification_name, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Repo Trade Period 1: Duration of Term Repo (such as 1 day, 3 days, 5 days, 7 days).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_1 = {}

-- Size: Repo Trade Period 1
koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_1.size = 3

-- Display: Repo Trade Period 1
koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_1.display = function(value)
  return "Repo Trade Period 1: "..value
end

-- Dissect: Repo Trade Period 1
koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_1.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_1.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.repo_trade_period_1, range, value, "Repo Trade Period 1: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Repo Trade Period 1 is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.repo_trade_period_1, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Repo Trade Period 10: Duration of Term Repo (such as 1 day, 3 days, 5 days, 7 days).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_10 = {}

-- Size: Repo Trade Period 10
koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_10.size = 3

-- Display: Repo Trade Period 10
koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_10.display = function(value)
  return "Repo Trade Period 10: "..value
end

-- Dissect: Repo Trade Period 10
koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_10.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_10.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.repo_trade_period_10, range, value, "Repo Trade Period 10: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Repo Trade Period 10 is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_10.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.repo_trade_period_10, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Repo Trade Period 2: Duration of Term Repo (such as 1 day, 3 days, 5 days, 7 days).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_2 = {}

-- Size: Repo Trade Period 2
koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_2.size = 3

-- Display: Repo Trade Period 2
koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_2.display = function(value)
  return "Repo Trade Period 2: "..value
end

-- Dissect: Repo Trade Period 2
koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_2.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_2.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.repo_trade_period_2, range, value, "Repo Trade Period 2: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Repo Trade Period 2 is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.repo_trade_period_2, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Repo Trade Period 3: Duration of Term Repo (such as 1 day, 3 days, 5 days, 7 days).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_3 = {}

-- Size: Repo Trade Period 3
koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_3.size = 3

-- Display: Repo Trade Period 3
koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_3.display = function(value)
  return "Repo Trade Period 3: "..value
end

-- Dissect: Repo Trade Period 3
koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_3.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_3.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.repo_trade_period_3, range, value, "Repo Trade Period 3: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Repo Trade Period 3 is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.repo_trade_period_3, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Repo Trade Period 4: Duration of Term Repo (such as 1 day, 3 days, 5 days, 7 days).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_4 = {}

-- Size: Repo Trade Period 4
koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_4.size = 3

-- Display: Repo Trade Period 4
koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_4.display = function(value)
  return "Repo Trade Period 4: "..value
end

-- Dissect: Repo Trade Period 4
koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_4.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_4.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.repo_trade_period_4, range, value, "Repo Trade Period 4: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Repo Trade Period 4 is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.repo_trade_period_4, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Repo Trade Period 5: Duration of Term Repo (such as 1 day, 3 days, 5 days, 7 days).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_5 = {}

-- Size: Repo Trade Period 5
koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_5.size = 3

-- Display: Repo Trade Period 5
koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_5.display = function(value)
  return "Repo Trade Period 5: "..value
end

-- Dissect: Repo Trade Period 5
koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_5.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_5.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.repo_trade_period_5, range, value, "Repo Trade Period 5: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Repo Trade Period 5 is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_5.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.repo_trade_period_5, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Repo Trade Period 6: Duration of Term Repo (such as 1 day, 3 days, 5 days, 7 days).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_6 = {}

-- Size: Repo Trade Period 6
koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_6.size = 3

-- Display: Repo Trade Period 6
koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_6.display = function(value)
  return "Repo Trade Period 6: "..value
end

-- Dissect: Repo Trade Period 6
koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_6.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_6.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.repo_trade_period_6, range, value, "Repo Trade Period 6: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Repo Trade Period 6 is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_6.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.repo_trade_period_6, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Repo Trade Period 7: Duration of Term Repo (such as 1 day, 3 days, 5 days, 7 days).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_7 = {}

-- Size: Repo Trade Period 7
koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_7.size = 3

-- Display: Repo Trade Period 7
koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_7.display = function(value)
  return "Repo Trade Period 7: "..value
end

-- Dissect: Repo Trade Period 7
koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_7.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_7.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.repo_trade_period_7, range, value, "Repo Trade Period 7: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Repo Trade Period 7 is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_7.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.repo_trade_period_7, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Repo Trade Period 8: Duration of Term Repo (such as 1 day, 3 days, 5 days, 7 days).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_8 = {}

-- Size: Repo Trade Period 8
koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_8.size = 3

-- Display: Repo Trade Period 8
koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_8.display = function(value)
  return "Repo Trade Period 8: "..value
end

-- Dissect: Repo Trade Period 8
koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_8.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_8.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.repo_trade_period_8, range, value, "Repo Trade Period 8: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Repo Trade Period 8 is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.repo_trade_period_8, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Repo Trade Period 9: Duration of Term Repo (such as 1 day, 3 days, 5 days, 7 days).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_9 = {}

-- Size: Repo Trade Period 9
koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_9.size = 3

-- Display: Repo Trade Period 9
koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_9.display = function(value)
  return "Repo Trade Period 9: "..value
end

-- Dissect: Repo Trade Period 9
koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_9.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_9.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.repo_trade_period_9, range, value, "Repo Trade Period 9: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Repo Trade Period 9 is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_9.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.repo_trade_period_9, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Retail Bond Category Name: Retail Bond_Category Name.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.retail_bond_category_name = {}

-- Size: Retail Bond Category Name
koscom_mdcsrealtime_equityderivatives_exture_v2_021.retail_bond_category_name.size = 20

-- Display: Retail Bond Category Name
koscom_mdcsrealtime_equityderivatives_exture_v2_021.retail_bond_category_name.display = function(value)
  return "Retail Bond Category Name: "..value
end

-- Dissect: Retail Bond Category Name
koscom_mdcsrealtime_equityderivatives_exture_v2_021.retail_bond_category_name.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.retail_bond_category_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.retail_bond_category_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.retail_bond_category_name, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Retail Bond Category Name In En: Retail Bond_Category Name in EN.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.retail_bond_category_name_in_en = {}

-- Size: Retail Bond Category Name In En
koscom_mdcsrealtime_equityderivatives_exture_v2_021.retail_bond_category_name_in_en.size = 20

-- Display: Retail Bond Category Name In En
koscom_mdcsrealtime_equityderivatives_exture_v2_021.retail_bond_category_name_in_en.display = function(value)
  return "Retail Bond Category Name In En: "..value
end

-- Dissect: Retail Bond Category Name In En
koscom_mdcsrealtime_equityderivatives_exture_v2_021.retail_bond_category_name_in_en.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.retail_bond_category_name_in_en.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.retail_bond_category_name_in_en.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.retail_bond_category_name_in_en, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Retail Bond Generated Quotes: Y/N to Generated Quotes.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.retail_bond_generated_quotes = {}

-- Size: Retail Bond Generated Quotes
koscom_mdcsrealtime_equityderivatives_exture_v2_021.retail_bond_generated_quotes.size = 1

-- Parse: Retail Bond Generated Quotes
koscom_mdcsrealtime_equityderivatives_exture_v2_021.retail_bond_generated_quotes.parse = TvbRange.string

-- Display: Retail Bond Generated Quotes
koscom_mdcsrealtime_equityderivatives_exture_v2_021.retail_bond_generated_quotes.labels = {
  ["Y"] = "Retail Bond Generated Quotes: Yes (Y)",
  ["N"] = "Retail Bond Generated Quotes: No (N)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.retail_bond_generated_quotes.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.retail_bond_generated_quotes.labels[value] or "Retail Bond Generated Quotes: Unknown("..value..")"
end

-- Dissect: Retail Bond Generated Quotes
koscom_mdcsrealtime_equityderivatives_exture_v2_021.retail_bond_generated_quotes.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.retail_bond_generated_quotes.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.retail_bond_generated_quotes.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.retail_bond_generated_quotes.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.retail_bond_generated_quotes, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Retail Bond Type Code: BA: Financial Bonds CA: Corporate Bonds ET: Municipal Bonds EC: Others GA:
-- KTB MA: MSB.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.retail_bond_type_code = {}

-- Size: Retail Bond Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.retail_bond_type_code.size = 2

-- Display: Retail Bond Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.retail_bond_type_code.labels = {
  ["BA"] = "Retail Bond Type Code: Financial Bonds (BA)",
  ["CA"] = "Retail Bond Type Code: Corporate Bonds (CA)",
  ["ET"] = "Retail Bond Type Code: Municipal Bonds (ET)",
  ["EC"] = "Retail Bond Type Code: Others (EC)",
  ["GA"] = "Retail Bond Type Code: Ktb (GA)",
  ["MA"] = "Retail Bond Type Code: Msb (MA)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.retail_bond_type_code.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.retail_bond_type_code.labels[value] or "Retail Bond Type Code: Unknown("..value..")"
end

-- Dissect: Retail Bond Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.retail_bond_type_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.retail_bond_type_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.retail_bond_type_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.retail_bond_type_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Rights Type Code: Rights Type Code (spot) is the same as adjustment code (derivatives) 00: N/A
-- 01: Ex-rights 02: Ex-dividends 03: Ex-distribution 04: Ex-rights and Ex-dividends 05:
-- Interim(quarterly) ex-dividend 06: In.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.rights_type_code = {}

-- Size: Rights Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.rights_type_code.size = 2

-- Display: Rights Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.rights_type_code.display = function(value)
  if value == "00" then
    return "Rights Type Code: Not Applicable (00)"
  end
  if value == "01" then
    return "Rights Type Code: Ex Rights (01)"
  end
  if value == "02" then
    return "Rights Type Code: Ex Dividends (02)"
  end
  if value == "03" then
    return "Rights Type Code: Ex Distribution (03)"
  end
  if value == "04" then
    return "Rights Type Code: Ex Rights And Ex Dividends (04)"
  end
  if value == "05" then
    return "Rights Type Code: Interim Ex Dividend (05)"
  end
  if value == "06" then
    return "Rights Type Code: Interim Ex Rights And Dividends (06)"
  end
  if value == "07" then
    return "Rights Type Code: Quarterly Ex Rights And Dividends (07)"
  end
  if value == "99" then
    return "Rights Type Code: Others (99)"
  end
  if value == "" then
    return "Rights Type Code: No Value (<whitespace>)"
  end

  -- Check if field has value
  if value == nil or value == '' then
    return "Rights Type Code: No Value"
  end

  return "Rights Type Code: Unknown("..value..")"
end

-- Dissect: Rights Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.rights_type_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.rights_type_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.rights_type_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.rights_type_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sale Date: Sale Date.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.sale_date = {}

-- Size: Sale Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.sale_date.size = 8

-- Display: Sale Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.sale_date.display = function(value)
  if #value < 8 then
    return "Sale Date: "..value
  end

  return "Sale Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Sale Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.sale_date.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.sale_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.sale_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.sale_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Section Type Code: 1: KOSDAQ Prime 2: KOSDAQ Venture 3: KOSDAQ Standard 4: KOSDAQ Growth A:
-- Foreign Company(No Section Type) B: Investment Company(No Section Type) C: SPAC(No Section Type)
-- D: ETF(No Section Type) E: Adm.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.section_type_code = {}

-- Size: Section Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.section_type_code.size = 1

-- Display: Section Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.section_type_code.labels = {
  ["1"] = "Section Type Code: Kosdaq Prime (1)",
  ["2"] = "Section Type Code: Kosdaq Venture (2)",
  ["3"] = "Section Type Code: Kosdaq Standard (3)",
  ["4"] = "Section Type Code: Kosdaq Growth (4)",
  ["A"] = "Section Type Code: Foreign Company (A)",
  ["B"] = "Section Type Code: Investment Company (B)",
  ["C"] = "Section Type Code: Spac (C)",
  ["D"] = "Section Type Code: Etf (D)",
  ["E"] = "Section Type Code: Administrative Issues (E)",
  ["F"] = "Section Type Code: Investment Caution Attention Issue (F)",
  ["Z"] = "Section Type Code: Others (Z)",
  ["X"] = "Section Type Code: General Company (X)",
  ["Y"] = "Section Type Code: Start Up Company (Y)",
  ["W"] = "Section Type Code: Crowdfunding Company (W)",
  ["T"] = "Section Type Code: Market Transfer Company Division (T)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.section_type_code.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.section_type_code.labels[value] or "Section Type Code: Unknown("..value..")"
end

-- Dissect: Section Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.section_type_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.section_type_code.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.section_type_code.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Section Type Code: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.section_type_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Security Group Id: Security Group ID (Equities, Investment firms, ETF, ELW, Futures, Options
-- etc.).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.security_group_id = {}

-- Size: Security Group Id
koscom_mdcsrealtime_equityderivatives_exture_v2_021.security_group_id.size = 2

-- Display: Security Group Id
koscom_mdcsrealtime_equityderivatives_exture_v2_021.security_group_id.labels = {
  ["BB"] = "Security Group Id: Bdc Beneficiary Certificate (BB)",
  ["BC"] = "Security Group Id: Beneficiary Certificates (BC)",
  ["BN"] = "Security Group Id: General Bond (BN)",
  ["BI"] = "Security Group Id: Bdc Investment Company (BI)",
  ["BS"] = "Security Group Id: Bonds Related To Stocks (BS)",
  ["DI"] = "Security Group Id: Diesel (DI)",
  ["DR"] = "Security Group Id: Depository Receipt (DR)",
  ["EC"] = "Security Group Id: Asset Backed Short Term Bond (EC)",
  ["EF"] = "Security Group Id: Etf (EF)",
  ["EN"] = "Security Group Id: Etn (EN)",
  ["EW"] = "Security Group Id: Elw (EW)",
  ["FE"] = "Security Group Id: Foreign Etf (FE)",
  ["FO"] = "Security Group Id: Futures Options (FO)",
  ["FS"] = "Security Group Id: Foreign Securities (FS)",
  ["FU"] = "Security Group Id: Futures (FU)",
  ["FX"] = "Security Group Id: Flex Futures (FX)",
  ["GA"] = "Security Group Id: Gasoline (GA)",
  ["GD"] = "Security Group Id: Gold (GD)",
  ["GE"] = "Security Group Id: Greenhouse Emissions (GE)",
  ["IC"] = "Security Group Id: Investment Contract Securities (IC)",
  ["IF"] = "Security Group Id: Infrastructure Fund (IF)",
  ["KE"] = "Security Group Id: Kerosene (KE)",
  ["MF"] = "Security Group Id: Investment Company (MF)",
  ["OP"] = "Security Group Id: Options (OP)",
  ["PF"] = "Security Group Id: Pof Listed Class (PF)",
  ["RB"] = "Security Group Id: Bonds Repo (RB)",
  ["RT"] = "Security Group Id: Rei Ts (RT)",
  ["SC"] = "Security Group Id: Ship Investment Corporation (SC)",
  ["SR"] = "Security Group Id: Preemptive Right Certificate (SR)",
  ["ST"] = "Security Group Id: Securities (ST)",
  ["SW"] = "Security Group Id: Company Warrant (SW)",
  ["TC"] = "Security Group Id: Trust Beneficiary Certificate Securities (TC)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.security_group_id.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.security_group_id.labels[value] or "Security Group Id: Unknown("..value..")"
end

-- Dissect: Security Group Id
koscom_mdcsrealtime_equityderivatives_exture_v2_021.security_group_id.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.security_group_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.security_group_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.security_group_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Segment Type Code: KOSDAQ Market Segment type code.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.segment_type_code = {}

-- Size: Segment Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.segment_type_code.size = 1

-- Display: Segment Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.segment_type_code.labels = {
  ["1"] = "Segment Type Code: Kosdaq Global (1)",
  ["2"] = "Segment Type Code: General (2)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.segment_type_code.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.segment_type_code.labels[value] or "Segment Type Code: Unknown("..value..")"
end

-- Dissect: Segment Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.segment_type_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.segment_type_code.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.segment_type_code.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Segment Type Code: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.segment_type_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Session Id: A Session is a subordinate concept of a Board and each session follows different
-- trading methods and rules.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.session_id = {}

-- Size: Session Id
koscom_mdcsrealtime_equityderivatives_exture_v2_021.session_id.size = 2

-- Display: Session Id
koscom_mdcsrealtime_equityderivatives_exture_v2_021.session_id.display = function(value)
  if value == "00" then
    return "Session Id: Before Market Open (00)"
  end
  if value == "10" then
    return "Session Id: Opening Single Price (10)"
  end
  if value == "11" then
    return "Session Id: Opening Single Price Extension (11)"
  end
  if value == "20" then
    return "Session Id: Single Price During Regular Session (20)"
  end
  if value == "21" then
    return "Session Id: Single Price Extension During Regular Session (21)"
  end
  if value == "30" then
    return "Session Id: Closing Single Price (30)"
  end
  if value == "40" then
    return "Session Id: Continuous (40)"
  end
  if value == "50" then
    return "Session Id: Vi Single Price During Regular Session (50)"
  end
  if value == "51" then
    return "Session Id: Vi Single Price Extension During Regular Session (51)"
  end
  if value == "52" then
    return "Session Id: Opening Vi Single Price (52)"
  end
  if value == "53" then
    return "Session Id: Opening Vi Single Price Extension (53)"
  end
  if value == "54" then
    return "Session Id: Closing Vi Single Price (54)"
  end
  if value == "60" then
    return "Session Id: Closing Price Start After Market Closing (60)"
  end
  if value == "61" then
    return "Session Id: Receiving Bid Order For Auction (61)"
  end
  if value == "62" then
    return "Session Id: Receiving Ask Order For Auction (62)"
  end
  if value == "80" then
    return "Session Id: Discrete Time Trading (80)"
  end
  if value == "90" then
    return "Session Id: Trading Halt (90)"
  end
  if value == "98" then
    return "Session Id: Shutdown (98)"
  end
  if value == "99" then
    return "Session Id: Market Closing (99)"
  end

  -- Check if field has value
  if value == nil or value == '' then
    return "Session Id: No Value"
  end

  return "Session Id: Unknown("..value..")"
end

-- Dissect: Session Id
koscom_mdcsrealtime_equityderivatives_exture_v2_021.session_id.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.session_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.session_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Session Id: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.session_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Short Selling: Y/N to Short Selling.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.short_selling = {}

-- Size: Short Selling
koscom_mdcsrealtime_equityderivatives_exture_v2_021.short_selling.size = 1

-- Parse: Short Selling
koscom_mdcsrealtime_equityderivatives_exture_v2_021.short_selling.parse = TvbRange.string

-- Display: Short Selling
koscom_mdcsrealtime_equityderivatives_exture_v2_021.short_selling.labels = {
  ["Y"] = "Short Selling: Yes (Y)",
  ["N"] = "Short Selling: No (N)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.short_selling.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.short_selling.labels[value] or "Short Selling: Unknown("..value..")"
end

-- Dissect: Short Selling
koscom_mdcsrealtime_equityderivatives_exture_v2_021.short_selling.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.short_selling.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.short_selling.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.short_selling.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.short_selling, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Short Term Overheat Issue Type Code: 0: N/A 1: Designation Alert 2: Designation 3: Extension of
-- Designation(Delay in lifting).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.short_term_overheat_issue_type_code = {}

-- Size: Short Term Overheat Issue Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.short_term_overheat_issue_type_code.size = 1

-- Parse: Short Term Overheat Issue Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.short_term_overheat_issue_type_code.parse = TvbRange.string

-- Display: Short Term Overheat Issue Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.short_term_overheat_issue_type_code.labels = {
  ["0"] = "Short Term Overheat Issue Type Code: Not Applicable (0)",
  ["1"] = "Short Term Overheat Issue Type Code: Designation Alert (1)",
  ["2"] = "Short Term Overheat Issue Type Code: Designation (2)",
  ["3"] = "Short Term Overheat Issue Type Code: Extension Of Designation (3)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.short_term_overheat_issue_type_code.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.short_term_overheat_issue_type_code.labels[value] or "Short Term Overheat Issue Type Code: Unknown("..value..")"
end

-- Dissect: Short Term Overheat Issue Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.short_term_overheat_issue_type_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.short_term_overheat_issue_type_code.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.short_term_overheat_issue_type_code.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.short_term_overheat_issue_type_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.short_term_overheat_issue_type_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Small Medium Sized Business: Small & Medium Sized Business (only for KOSDAQ).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.small_medium_sized_business = {}

-- Size: Small Medium Sized Business
koscom_mdcsrealtime_equityderivatives_exture_v2_021.small_medium_sized_business.size = 1

-- Parse: Small Medium Sized Business
koscom_mdcsrealtime_equityderivatives_exture_v2_021.small_medium_sized_business.parse = TvbRange.string

-- Display: Small Medium Sized Business
koscom_mdcsrealtime_equityderivatives_exture_v2_021.small_medium_sized_business.labels = {
  ["Y"] = "Small Medium Sized Business: Yes (Y)",
  ["N"] = "Small Medium Sized Business: No (N)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.small_medium_sized_business.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.small_medium_sized_business.labels[value] or "Small Medium Sized Business: Unknown("..value..")"
end

-- Dissect: Small Medium Sized Business
koscom_mdcsrealtime_equityderivatives_exture_v2_021.small_medium_sized_business.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.small_medium_sized_business.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.small_medium_sized_business.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.small_medium_sized_business.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.small_medium_sized_business, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Spac: Y/N to SPAC (Special Purpose Acquisition Company).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.spac = {}

-- Size: Spac
koscom_mdcsrealtime_equityderivatives_exture_v2_021.spac.size = 1

-- Parse: Spac
koscom_mdcsrealtime_equityderivatives_exture_v2_021.spac.parse = TvbRange.string

-- Display: Spac
koscom_mdcsrealtime_equityderivatives_exture_v2_021.spac.labels = {
  ["Y"] = "Spac: Yes (Y)",
  ["N"] = "Spac: No (N)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.spac.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.spac.labels[value] or "Spac: Unknown("..value..")"
end

-- Dissect: Spac
koscom_mdcsrealtime_equityderivatives_exture_v2_021.spac.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.spac.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.spac.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.spac.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.spac, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Spac Merger: Y/N.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.spac_merger = {}

-- Size: Spac Merger
koscom_mdcsrealtime_equityderivatives_exture_v2_021.spac_merger.size = 1

-- Parse: Spac Merger
koscom_mdcsrealtime_equityderivatives_exture_v2_021.spac_merger.parse = TvbRange.string

-- Display: Spac Merger
koscom_mdcsrealtime_equityderivatives_exture_v2_021.spac_merger.labels = {
  ["Y"] = "Spac Merger: Yes (Y)",
  ["N"] = "Spac Merger: No (N)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.spac_merger.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.spac_merger.labels[value] or "Spac Merger: Unknown("..value..")"
end

-- Dissect: Spac Merger
koscom_mdcsrealtime_equityderivatives_exture_v2_021.spac_merger.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.spac_merger.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.spac_merger.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.spac_merger.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.spac_merger, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Spread Multiple For Market Holidays: In case the underlying assets for Derivatives, ELW, ETF are
-- indices or issues of foreign market, when the present value of tracking assets is unable to be
-- judged because of the holiday, pre-hours sess.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.spread_multiple_for_market_holidays = {}

-- Size: Spread Multiple For Market Holidays
koscom_mdcsrealtime_equityderivatives_exture_v2_021.spread_multiple_for_market_holidays.size = 11

-- Display: Spread Multiple For Market Holidays
koscom_mdcsrealtime_equityderivatives_exture_v2_021.spread_multiple_for_market_holidays.display = function(value)
  return "Spread Multiple For Market Holidays: "..value
end

-- Dissect: Spread Multiple For Market Holidays
koscom_mdcsrealtime_equityderivatives_exture_v2_021.spread_multiple_for_market_holidays.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.spread_multiple_for_market_holidays.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.spread_multiple_for_market_holidays, range, value, "Spread Multiple For Market Holidays: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Spread Multiple For Market Holidays is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.spread_multiple_for_market_holidays.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.spread_multiple_for_market_holidays, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Stop Limit Price Order Permission Type Code: Bitwise opration 1: FAS (Fill And Stay) 2: FOK (Fill
-- Or Kill) 4: FAK (Fill And Kill) 8: GTS (Good for the Session) 16: GTC (Good Till Cancel) 32: GTD
-- (Good Till Date).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.stop_limit_price_order_permission_type_code = {}

-- Size: Stop Limit Price Order Permission Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.stop_limit_price_order_permission_type_code.size = 5

-- Display: Stop Limit Price Order Permission Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.stop_limit_price_order_permission_type_code.display = function(value)
  return "Stop Limit Price Order Permission Type Code: "..value
end

-- Dissect: Stop Limit Price Order Permission Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.stop_limit_price_order_permission_type_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.stop_limit_price_order_permission_type_code.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.stop_limit_price_order_permission_type_code, range, value, "Stop Limit Price Order Permission Type Code: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Stop Limit Price Order Permission Type Code is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.stop_limit_price_order_permission_type_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.stop_limit_price_order_permission_type_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Strip Bond Type Code: Strip Bond Type Code 1: General bond 2: Separation of Principal 3:
-- Separation of Interest.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.strip_bond_type_code = {}

-- Size: Strip Bond Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.strip_bond_type_code.size = 1

-- Display: Strip Bond Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.strip_bond_type_code.display = function(value)
  if value == "1" then
    return "Strip Bond Type Code: General Bond (1)"
  end
  if value == "2" then
    return "Strip Bond Type Code: Separation Of Principal (2)"
  end
  if value == "3" then
    return "Strip Bond Type Code: Separation Of Interest (3)"
  end
  if value == " " then
    return "Strip Bond Type Code: No Value (<whitespace>)"
  end

  return "Strip Bond Type Code: Unknown("..value..")"
end

-- Dissect: Strip Bond Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.strip_bond_type_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.strip_bond_type_code.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.strip_bond_type_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.strip_bond_type_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Substitute Price Of Securities: Substitute price of securities as a consignment guarantee money.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.substitute_price_of_securities = {}

-- Size: Substitute Price Of Securities
koscom_mdcsrealtime_equityderivatives_exture_v2_021.substitute_price_of_securities.size = 11

-- Display: Substitute Price Of Securities
koscom_mdcsrealtime_equityderivatives_exture_v2_021.substitute_price_of_securities.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.substitute_price_of_securities.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Substitute Price Of Securities: No Value"
  end

  return "Substitute Price Of Securities: "..text
end

-- Dissect: Substitute Price Of Securities
koscom_mdcsrealtime_equityderivatives_exture_v2_021.substitute_price_of_securities.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.substitute_price_of_securities.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.substitute_price_of_securities, range, value, "Substitute Price Of Securities: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Substitute Price Of Securities is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.substitute_price_of_securities.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.substitute_price_of_securities, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Target Stock Isin Code: Target Stock_ISIN Code.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.target_stock_isin_code = {}

-- Size: Target Stock Isin Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.target_stock_isin_code.size = 12

-- Display: Target Stock Isin Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.target_stock_isin_code.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Target Stock Isin Code: No Value"
  end

  return "Target Stock Isin Code: "..value
end

-- Dissect: Target Stock Isin Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.target_stock_isin_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.target_stock_isin_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.target_stock_isin_code.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Target Stock Isin Code: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.target_stock_isin_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Tax Type Code: Dividend Income Tax, Securities Transaction Tax, etc.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.tax_type_code = {}

-- Size: Tax Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.tax_type_code.size = 1

-- Parse: Tax Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.tax_type_code.parse = TvbRange.string

-- Display: Tax Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.tax_type_code.labels = {
  ["0"] = "Tax Type Code: Not Applicable (0)",
  ["1"] = "Tax Type Code: Non Taxation (1)",
  ["2"] = "Tax Type Code: Dividend Income Tax Holding Period Tax (2)",
  ["3"] = "Tax Type Code: Securities Transaction Tax Corporate Type Etf (3)",
  ["4"] = "Tax Type Code: Dividend Income Tax Foreign Stock Investment Etf (4)",
  ["5"] = "Tax Type Code: Dividend Income Tax Separate Taxation Real Estate Etf (5)",
  ["6"] = "Tax Type Code: Securities Transaction Tax Bdc Investment Company (6)",
  ["7"] = "Tax Type Code: Dividend Income Tax Bdc Beneficiary Certificate (7)",
  ["8"] = "Tax Type Code: Non Taxation Separate Taxation On Real Estate Etf (8)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.tax_type_code.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.tax_type_code.labels[value] or "Tax Type Code: Unknown("..value..")"
end

-- Dissect: Tax Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.tax_type_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.tax_type_code.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.tax_type_code.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.tax_type_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.tax_type_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- The Best Ask: The lowest offer price.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.the_best_ask = {}

-- Size: The Best Ask
koscom_mdcsrealtime_equityderivatives_exture_v2_021.the_best_ask.size = 11

-- Display: The Best Ask
koscom_mdcsrealtime_equityderivatives_exture_v2_021.the_best_ask.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.the_best_ask.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "The Best Ask: No Value"
  end

  return "The Best Ask: "..text
end

-- Dissect: The Best Ask
koscom_mdcsrealtime_equityderivatives_exture_v2_021.the_best_ask.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.the_best_ask.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.the_best_ask, range, value, "The Best Ask: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "The Best Ask is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.the_best_ask.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.the_best_ask, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- The Best Bid: The highest quoted bid.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.the_best_bid = {}

-- Size: The Best Bid
koscom_mdcsrealtime_equityderivatives_exture_v2_021.the_best_bid.size = 11

-- Display: The Best Bid
koscom_mdcsrealtime_equityderivatives_exture_v2_021.the_best_bid.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.the_best_bid.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "The Best Bid: No Value"
  end

  return "The Best Bid: "..text
end

-- Dissect: The Best Bid
koscom_mdcsrealtime_equityderivatives_exture_v2_021.the_best_bid.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.the_best_bid.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.the_best_bid, range, value, "The Best Bid: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "The Best Bid is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.the_best_bid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.the_best_bid, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- The Establishment Date: The establishment date of an investment company, REITs, the ship
-- investment corporation.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.the_establishment_date = {}

-- Size: The Establishment Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.the_establishment_date.size = 8

-- Display: The Establishment Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.the_establishment_date.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "The Establishment Date: No Value"
  end

  if #value < 8 then
    return "The Establishment Date: "..value
  end

  return "The Establishment Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: The Establishment Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.the_establishment_date.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.the_establishment_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.the_establishment_date.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "The Establishment Date: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.the_establishment_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Todays High: The highest price at which an issue traded during the course of the trading day.
-- Also, the record high of a year refers to the highest price of a year.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.todays_high = {}

-- Size: Todays High
koscom_mdcsrealtime_equityderivatives_exture_v2_021.todays_high.size = 11

-- Display: Todays High
koscom_mdcsrealtime_equityderivatives_exture_v2_021.todays_high.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.todays_high.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Todays High: No Value"
  end

  return "Todays High: "..text
end

-- Dissect: Todays High
koscom_mdcsrealtime_equityderivatives_exture_v2_021.todays_high.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.todays_high.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.todays_high, range, value, "Todays High: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Todays High is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.todays_high.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.todays_high, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Todays Low: The lowest price or index at which an issue traded during the course of a day, week,
-- month or year.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.todays_low = {}

-- Size: Todays Low
koscom_mdcsrealtime_equityderivatives_exture_v2_021.todays_low.size = 11

-- Display: Todays Low
koscom_mdcsrealtime_equityderivatives_exture_v2_021.todays_low.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.todays_low.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Todays Low: No Value"
  end

  return "Todays Low: "..text
end

-- Dissect: Todays Low
koscom_mdcsrealtime_equityderivatives_exture_v2_021.todays_low.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.todays_low.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.todays_low, range, value, "Todays Low: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Todays Low is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.todays_low.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.todays_low, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Earnings Index: Total earnings index value (16 ASCII digits with 6 implied decimal places).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.total_earnings_index = {}

-- Size: Total Earnings Index
koscom_mdcsrealtime_equityderivatives_exture_v2_021.total_earnings_index.size = 16

-- Display: Total Earnings Index
koscom_mdcsrealtime_equityderivatives_exture_v2_021.total_earnings_index.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.total_earnings_index.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Total Earnings Index: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 6 then
    return "Total Earnings Index: "..text.." (expected 6 places)"
  end

  return "Total Earnings Index: "..text
end

-- Dissect: Total Earnings Index
koscom_mdcsrealtime_equityderivatives_exture_v2_021.total_earnings_index.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.total_earnings_index.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.total_earnings_index, range, value, "Total Earnings Index: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Total Earnings Index is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.total_earnings_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.total_earnings_index, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Earnings Index Weight: Weighted total earnings index value (16 ASCII digits with 6 implied
-- decimal places).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.total_earnings_index_weight = {}

-- Size: Total Earnings Index Weight
koscom_mdcsrealtime_equityderivatives_exture_v2_021.total_earnings_index_weight.size = 16

-- Display: Total Earnings Index Weight
koscom_mdcsrealtime_equityderivatives_exture_v2_021.total_earnings_index_weight.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.total_earnings_index_weight.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Total Earnings Index Weight: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 6 then
    return "Total Earnings Index Weight: "..text.." (expected 6 places)"
  end

  return "Total Earnings Index Weight: "..text
end

-- Dissect: Total Earnings Index Weight
koscom_mdcsrealtime_equityderivatives_exture_v2_021.total_earnings_index_weight.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.total_earnings_index_weight.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.total_earnings_index_weight, range, value, "Total Earnings Index Weight: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Total Earnings Index Weight is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.total_earnings_index_weight.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.total_earnings_index_weight, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Number Of Instruments Of The Contract: - Total number of instruments per each Information
-- Category.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.total_number_of_instruments_of_the_contract = {}

-- Size: Total Number Of Instruments Of The Contract
koscom_mdcsrealtime_equityderivatives_exture_v2_021.total_number_of_instruments_of_the_contract.size = 6

-- Display: Total Number Of Instruments Of The Contract
koscom_mdcsrealtime_equityderivatives_exture_v2_021.total_number_of_instruments_of_the_contract.display = function(value)
  return "Total Number Of Instruments Of The Contract: "..value
end

-- Dissect: Total Number Of Instruments Of The Contract
koscom_mdcsrealtime_equityderivatives_exture_v2_021.total_number_of_instruments_of_the_contract.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.total_number_of_instruments_of_the_contract.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.total_number_of_instruments_of_the_contract, range, value, "Total Number Of Instruments Of The Contract: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Total Number Of Instruments Of The Contract is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.total_number_of_instruments_of_the_contract.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.total_number_of_instruments_of_the_contract, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Profit Index: Total profit index (11 ASCII digits with 4 implied decimal places).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.total_profit_index = {}

-- Size: Total Profit Index
koscom_mdcsrealtime_equityderivatives_exture_v2_021.total_profit_index.size = 11

-- Display: Total Profit Index
koscom_mdcsrealtime_equityderivatives_exture_v2_021.total_profit_index.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.total_profit_index.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Total Profit Index: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 4 then
    return "Total Profit Index: "..text.." (expected 4 places)"
  end

  return "Total Profit Index: "..text
end

-- Dissect: Total Profit Index
koscom_mdcsrealtime_equityderivatives_exture_v2_021.total_profit_index.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.total_profit_index.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.total_profit_index, range, value, "Total Profit Index: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Total Profit Index is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.total_profit_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.total_profit_index, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Tr Code: Five-character ASCII TR-CODE identifying the disseminated market data record. Formed by
-- concatenating a 2-character Data Category (message family, e.g. "IA" Krx Index, "B6" Quote, "C4"
-- Negotiated Trade, "A7" Market Operation TS) with a 3-character Information Category
-- (market/product variant, typically 2-digit information code plus 1-character market code, e.g.
-- "01S" = Equities/KOSPI, "01F" = Derivatives, "000" = All Market).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.tr_code = {}

-- Size: Tr Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.tr_code.size = 5

-- Display: Tr Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.tr_code.labels = {
  ["I2000"] = "Tr Code: Polling Data Message (I2000)",
  ["IA000"] = "Tr Code: Krx Index Message (IA000)",
  ["IB000"] = "Tr Code: Krx Estimated Index Message (IB000)",
  ["J2000"] = "Tr Code: Global Index Message (J2000)",
  ["J4000"] = "Tr Code: Bond Prime Index Message (J4000)",
  ["K1000"] = "Tr Code: Bond Ktb Index Message (K1000)",
  ["K8000"] = "Tr Code: Bond Ktb Index Term Structure Message (K8000)",
  ["IG000"] = "Tr Code: Bond Index Krx Message (IG000)",
  ["B201S"] = "Tr Code: Equity Derivatives Underlying Snapshot Kospi Message (B201S)",
  ["B201Q"] = "Tr Code: Equity Derivatives Underlying Snapshot Kosdaq Message (B201Q)",
  ["B203S"] = "Tr Code: Equity Derivatives Underlying Snapshot Kospi Mm Lp Included Message (B203S)",
  ["A001S"] = "Tr Code: Securities Equities Batch Data Message (A001S)",
  ["A002S"] = "Tr Code: Securities Equities Batch Data Message (A002S)",
  ["A003S"] = "Tr Code: Securities Equities Batch Data Message (A003S)",
  ["A004S"] = "Tr Code: Securities Equities Batch Data Message (A004S)",
  ["A005S"] = "Tr Code: Securities Equities Batch Data Message (A005S)",
  ["A001Q"] = "Tr Code: Securities Equities Batch Data Message (A001Q)",
  ["A001X"] = "Tr Code: Securities Equities Batch Data Message (A001X)",
  ["I501S"] = "Tr Code: Securities Closing Date Message (I501S)",
  ["I501Q"] = "Tr Code: Securities Closing Date Message (I501Q)",
  ["I501X"] = "Tr Code: Securities Closing Date Message (I501X)",
  ["I701S"] = "Tr Code: Securities Mm Lp Information Message (I701S)",
  ["I702S"] = "Tr Code: Securities Mm Lp Information Message (I702S)",
  ["I703S"] = "Tr Code: Securities Mm Lp Information Message (I703S)",
  ["I704S"] = "Tr Code: Securities Mm Lp Information Message (I704S)",
  ["I705S"] = "Tr Code: Securities Mm Lp Information Message (I705S)",
  ["I701Q"] = "Tr Code: Securities Mm Lp Information Message (I701Q)",
  ["I701X"] = "Tr Code: Securities Mm Lp Information Message (I701X)",
  ["M900S"] = "Tr Code: Securities Member Information Message (M900S)",
  ["M900Q"] = "Tr Code: Securities Member Information Message (M900Q)",
  ["M900X"] = "Tr Code: Securities Member Information Message (M900X)",
  ["A901S"] = "Tr Code: Securities Treasury Stocks Batch Message (A901S)",
  ["A901Q"] = "Tr Code: Securities Treasury Stocks Batch Message (A901Q)",
  ["A901X"] = "Tr Code: Securities Treasury Stocks Batch Message (A901X)",
  ["CA01S"] = "Tr Code: Securities Equity Index Indicator Message (CA01S)",
  ["CA01Q"] = "Tr Code: Securities Equity Index Indicator Message (CA01Q)",
  ["P200S"] = "Tr Code: Securities Dividend Yield Per Industry Message (P200S)",
  ["P200Q"] = "Tr Code: Securities Dividend Yield Per Industry Message (P200Q)",
  ["A001B"] = "Tr Code: Bonds Batch Data Message (A001B)",
  ["A001R"] = "Tr Code: Repo Batch Data Message (A001R)",
  ["I601S"] = "Tr Code: Issue Event Message (I601S)",
  ["I602S"] = "Tr Code: Issue Event Message (I602S)",
  ["I603S"] = "Tr Code: Issue Event Message (I603S)",
  ["I604S"] = "Tr Code: Issue Event Message (I604S)",
  ["I605S"] = "Tr Code: Issue Event Message (I605S)",
  ["I601Q"] = "Tr Code: Issue Event Message (I601Q)",
  ["I601X"] = "Tr Code: Issue Event Message (I601X)",
  ["I601B"] = "Tr Code: Issue Event Message (I601B)",
  ["I601M"] = "Tr Code: Issue Event Message (I601M)",
  ["I601K"] = "Tr Code: Issue Event Message (I601K)",
  ["I601R"] = "Tr Code: Issue Event Message (I601R)",
  ["F901B"] = "Tr Code: Corporate Bonds Reference Message (F901B)",
  ["F901M"] = "Tr Code: Corporate Bonds Reference Message (F901M)",
  ["BN01B"] = "Tr Code: Regular Bonds Installment Repayment Date Message (BN01B)",
  ["CB01R"] = "Tr Code: Repo Classification Data Message (CB01R)",
  ["S001R"] = "Tr Code: Repo Trade Availability Per Term Message (S001R)",
  ["G300B"] = "Tr Code: Retail Bonds Type Code Message (G300B)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.tr_code.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.tr_code.labels[value] or "Tr Code: Unknown("..value..")"
end

-- Dissect: Tr Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.tr_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.tr_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.tr_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.tr_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Tracking Index Leverage Inverse Type Code: Tracking Index Leverage/Inverse Type Code.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.tracking_index_leverage_inverse_type_code = {}

-- Size: Tracking Index Leverage Inverse Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.tracking_index_leverage_inverse_type_code.size = 2

-- Display: Tracking Index Leverage Inverse Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.tracking_index_leverage_inverse_type_code.display = function(value)
  if value == "P1" then
    return "Tracking Index Leverage Inverse Type Code: General (P1)"
  end
  if value == "P2" then
    return "Tracking Index Leverage Inverse Type Code: Leverage 2 X (P2)"
  end
  if value == "P3" then
    return "Tracking Index Leverage Inverse Type Code: Leverage 3 X (P3)"
  end
  if value == "PA" then
    return "Tracking Index Leverage Inverse Type Code: Leverage 0 Point 5 X (PA)"
  end
  if value == "PB" then
    return "Tracking Index Leverage Inverse Type Code: Leverage 1 Point 5 X (PB)"
  end
  if value == "PC" then
    return "Tracking Index Leverage Inverse Type Code: Leverage 2 Point 5 X (PC)"
  end
  if value == "N1" then
    return "Tracking Index Leverage Inverse Type Code: Inverse 1 X (N1)"
  end
  if value == "N2" then
    return "Tracking Index Leverage Inverse Type Code: Inverse 2 X (N2)"
  end
  if value == "N3" then
    return "Tracking Index Leverage Inverse Type Code: Inverse 3 X (N3)"
  end
  if value == "NA" then
    return "Tracking Index Leverage Inverse Type Code: Inverse 0 Point 5 X (NA)"
  end
  if value == "NB" then
    return "Tracking Index Leverage Inverse Type Code: Inverse 1 Point 5 X (NB)"
  end
  if value == "NC" then
    return "Tracking Index Leverage Inverse Type Code: Inverse 2 Point 5 X (NC)"
  end

  -- Check if field has value
  if value == nil or value == '' then
    return "Tracking Index Leverage Inverse Type Code: No Value"
  end

  return "Tracking Index Leverage Inverse Type Code: Unknown("..value..")"
end

-- Dissect: Tracking Index Leverage Inverse Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.tracking_index_leverage_inverse_type_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.tracking_index_leverage_inverse_type_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.tracking_index_leverage_inverse_type_code.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Tracking Index Leverage Inverse Type Code: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.tracking_index_leverage_inverse_type_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Halt: Y/N to Trading Halt.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.trading_halt = {}

-- Size: Trading Halt
koscom_mdcsrealtime_equityderivatives_exture_v2_021.trading_halt.size = 1

-- Parse: Trading Halt
koscom_mdcsrealtime_equityderivatives_exture_v2_021.trading_halt.parse = TvbRange.string

-- Display: Trading Halt
koscom_mdcsrealtime_equityderivatives_exture_v2_021.trading_halt.labels = {
  ["Y"] = "Trading Halt: Yes (Y)",
  ["N"] = "Trading Halt: No (N)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.trading_halt.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.trading_halt.labels[value] or "Trading Halt: Unknown("..value..")"
end

-- Dissect: Trading Halt
koscom_mdcsrealtime_equityderivatives_exture_v2_021.trading_halt.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.trading_halt.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.trading_halt.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.trading_halt.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.trading_halt, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Price: The price at which a security is currently selling in the market.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.trading_price = {}

-- Size: Trading Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.trading_price.size = 11

-- Display: Trading Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.trading_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.trading_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Trading Price: No Value"
  end

  return "Trading Price: "..text
end

-- Dissect: Trading Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.trading_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.trading_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.trading_price, range, value, "Trading Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Trading Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.trading_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.trading_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Transmission Time: Transmission time in HHMMSSMM format (8 ASCII digits).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.transmission_time = {}

-- Size: Transmission Time
koscom_mdcsrealtime_equityderivatives_exture_v2_021.transmission_time.size = 8

-- Parse: Transmission Time
koscom_mdcsrealtime_equityderivatives_exture_v2_021.transmission_time.parse = TvbRange.string

-- Display: Transmission Time
koscom_mdcsrealtime_equityderivatives_exture_v2_021.transmission_time.display = function(value)
  if #value < 8 then
    return "Transmission Time: "..value
  end

  return "Transmission Time: "..value:sub(1, 2)..":"..value:sub(3, 4)..":"..value:sub(5, 6).."."..value:sub(7, 8)
end

-- Dissect: Transmission Time
koscom_mdcsrealtime_equityderivatives_exture_v2_021.transmission_time.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.transmission_time.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.transmission_time.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.transmission_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.transmission_time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trearsury Stock Trading Method Type Code: Trading Method Type Code 0: N/A 1: Treasury Stocks in
-- General 2: Treasury Stocks including Bank of Korea 3.Treasury Stocks including Government *2,3:
-- The trade is only available with block trading in .

koscom_mdcsrealtime_equityderivatives_exture_v2_021.trearsury_stock_trading_method_type_code = {}

-- Size: Trearsury Stock Trading Method Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.trearsury_stock_trading_method_type_code.size = 1

-- Parse: Trearsury Stock Trading Method Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.trearsury_stock_trading_method_type_code.parse = TvbRange.string

-- Display: Trearsury Stock Trading Method Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.trearsury_stock_trading_method_type_code.labels = {
  ["0"] = "Trearsury Stock Trading Method Type Code: Not Applicable (0)",
  ["1"] = "Trearsury Stock Trading Method Type Code: Treasury Stocks In General (1)",
  ["2"] = "Trearsury Stock Trading Method Type Code: Treasury Stocks Including Bank Of Korea (2)",
  ["3"] = "Trearsury Stock Trading Method Type Code: Treasury Stocks Including Government (3)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.trearsury_stock_trading_method_type_code.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.trearsury_stock_trading_method_type_code.labels[value] or "Trearsury Stock Trading Method Type Code: Unknown("..value..")"
end

-- Dissect: Trearsury Stock Trading Method Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.trearsury_stock_trading_method_type_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.trearsury_stock_trading_method_type_code.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.trearsury_stock_trading_method_type_code.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.trearsury_stock_trading_method_type_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.trearsury_stock_trading_method_type_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Treasury Stock Application Date: A date to submit a bid price for treasury stock.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.treasury_stock_application_date = {}

-- Size: Treasury Stock Application Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.treasury_stock_application_date.size = 8

-- Display: Treasury Stock Application Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.treasury_stock_application_date.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Treasury Stock Application Date: No Value"
  end

  if #value < 8 then
    return "Treasury Stock Application Date: "..value
  end

  return "Treasury Stock Application Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Treasury Stock Application Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.treasury_stock_application_date.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.treasury_stock_application_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.treasury_stock_application_date.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Treasury Stock Application Date: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.treasury_stock_application_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Treasury Stock Ask Bid Type Code: Ask/Bid_Type Code 1. Ask 2. Bid 3. Ask + Bid.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.treasury_stock_ask_bid_type_code = {}

-- Size: Treasury Stock Ask Bid Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.treasury_stock_ask_bid_type_code.size = 1

-- Parse: Treasury Stock Ask Bid Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.treasury_stock_ask_bid_type_code.parse = TvbRange.string

-- Display: Treasury Stock Ask Bid Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.treasury_stock_ask_bid_type_code.labels = {
  ["1"] = "Treasury Stock Ask Bid Type Code: Ask (1)",
  ["2"] = "Treasury Stock Ask Bid Type Code: Bid (2)",
  ["3"] = "Treasury Stock Ask Bid Type Code: Ask And Bid (3)",
  ["0"] = "Treasury Stock Ask Bid Type Code: Trust (0)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.treasury_stock_ask_bid_type_code.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.treasury_stock_ask_bid_type_code.labels[value] or "Treasury Stock Ask Bid Type Code: Unknown("..value..")"
end

-- Dissect: Treasury Stock Ask Bid Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.treasury_stock_ask_bid_type_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.treasury_stock_ask_bid_type_code.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.treasury_stock_ask_bid_type_code.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.treasury_stock_ask_bid_type_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.treasury_stock_ask_bid_type_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Treasury Stock Report Id: 0: N/A N: Treasury Stock_direct_general S: Treasury Stock_direct_stock
-- options 1 - 99999 Treasury Stock_Trust(report sequence number).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.treasury_stock_report_id = {}

-- Size: Treasury Stock Report Id
koscom_mdcsrealtime_equityderivatives_exture_v2_021.treasury_stock_report_id.size = 5

-- Display: Treasury Stock Report Id
koscom_mdcsrealtime_equityderivatives_exture_v2_021.treasury_stock_report_id.labels = {
  ["0"] = "Treasury Stock Report Id: Not Applicable (0)",
  ["N"] = "Treasury Stock Report Id: Treasury Stock Direct General (N)",
  ["S"] = "Treasury Stock Report Id: Treasury Stock Direct Stock Options (S)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.treasury_stock_report_id.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.treasury_stock_report_id.labels[value] or "Treasury Stock Report Id: Unknown("..value..")"
end

-- Dissect: Treasury Stock Report Id
koscom_mdcsrealtime_equityderivatives_exture_v2_021.treasury_stock_report_id.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.treasury_stock_report_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.treasury_stock_report_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.treasury_stock_report_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Treasury Stock Trading End Date: End date of buying treasury stock.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.treasury_stock_trading_end_date = {}

-- Size: Treasury Stock Trading End Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.treasury_stock_trading_end_date.size = 8

-- Display: Treasury Stock Trading End Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.treasury_stock_trading_end_date.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Treasury Stock Trading End Date: No Value"
  end

  if #value < 8 then
    return "Treasury Stock Trading End Date: "..value
  end

  return "Treasury Stock Trading End Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Treasury Stock Trading End Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.treasury_stock_trading_end_date.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.treasury_stock_trading_end_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.treasury_stock_trading_end_date.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Treasury Stock Trading End Date: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.treasury_stock_trading_end_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Treasury Stock Trading Start Date: Start date of buying treasury stock.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.treasury_stock_trading_start_date = {}

-- Size: Treasury Stock Trading Start Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.treasury_stock_trading_start_date.size = 8

-- Display: Treasury Stock Trading Start Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.treasury_stock_trading_start_date.display = function(value)
  if #value < 8 then
    return "Treasury Stock Trading Start Date: "..value
  end

  return "Treasury Stock Trading Start Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Treasury Stock Trading Start Date
koscom_mdcsrealtime_equityderivatives_exture_v2_021.treasury_stock_trading_start_date.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.treasury_stock_trading_start_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.treasury_stock_trading_start_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.treasury_stock_trading_start_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Unfaithful Disclosure: Y/N to Unfaithful Disclosure.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.unfaithful_disclosure = {}

-- Size: Unfaithful Disclosure
koscom_mdcsrealtime_equityderivatives_exture_v2_021.unfaithful_disclosure.size = 1

-- Parse: Unfaithful Disclosure
koscom_mdcsrealtime_equityderivatives_exture_v2_021.unfaithful_disclosure.parse = TvbRange.string

-- Display: Unfaithful Disclosure
koscom_mdcsrealtime_equityderivatives_exture_v2_021.unfaithful_disclosure.labels = {
  ["Y"] = "Unfaithful Disclosure: Yes (Y)",
  ["N"] = "Unfaithful Disclosure: No (N)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.unfaithful_disclosure.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.unfaithful_disclosure.labels[value] or "Unfaithful Disclosure: Unknown("..value..")"
end

-- Dissect: Unfaithful Disclosure
koscom_mdcsrealtime_equityderivatives_exture_v2_021.unfaithful_disclosure.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.unfaithful_disclosure.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.unfaithful_disclosure.parse(range, koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.unfaithful_disclosure.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.unfaithful_disclosure, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Unit Of Volume In Main Board: Unit of Volume in Main Board.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.unit_of_volume_in_main_board = {}

-- Size: Unit Of Volume In Main Board
koscom_mdcsrealtime_equityderivatives_exture_v2_021.unit_of_volume_in_main_board.size = 11

-- Display: Unit Of Volume In Main Board
koscom_mdcsrealtime_equityderivatives_exture_v2_021.unit_of_volume_in_main_board.display = function(value)
  return "Unit Of Volume In Main Board: "..value
end

-- Dissect: Unit Of Volume In Main Board
koscom_mdcsrealtime_equityderivatives_exture_v2_021.unit_of_volume_in_main_board.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.unit_of_volume_in_main_board.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.unit_of_volume_in_main_board, range, value, "Unit Of Volume In Main Board: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Unit Of Volume In Main Board is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.unit_of_volume_in_main_board.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.unit_of_volume_in_main_board, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Upper Limit Of Bid Ask Spread: Upper limit of bid-ask spread. A trade can be made within a fixed
-- upper limit of bid-ask spread.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.upper_limit_of_bid_ask_spread = {}

-- Size: Upper Limit Of Bid Ask Spread
koscom_mdcsrealtime_equityderivatives_exture_v2_021.upper_limit_of_bid_ask_spread.size = 22

-- Display: Upper Limit Of Bid Ask Spread
koscom_mdcsrealtime_equityderivatives_exture_v2_021.upper_limit_of_bid_ask_spread.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.upper_limit_of_bid_ask_spread.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Upper Limit Of Bid Ask Spread: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 8 then
    return "Upper Limit Of Bid Ask Spread: "..text.." (expected 8 places)"
  end

  return "Upper Limit Of Bid Ask Spread: "..text
end

-- Dissect: Upper Limit Of Bid Ask Spread
koscom_mdcsrealtime_equityderivatives_exture_v2_021.upper_limit_of_bid_ask_spread.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.upper_limit_of_bid_ask_spread.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.upper_limit_of_bid_ask_spread, range, value, "Upper Limit Of Bid Ask Spread: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Upper Limit Of Bid Ask Spread is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.upper_limit_of_bid_ask_spread.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.upper_limit_of_bid_ask_spread, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Upper Limit Price: A price adding up the price limit to the base price.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.upper_limit_price = {}

-- Size: Upper Limit Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.upper_limit_price.size = 11

-- Display: Upper Limit Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.upper_limit_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.upper_limit_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Upper Limit Price: No Value"
  end

  return "Upper Limit Price: "..text
end

-- Dissect: Upper Limit Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.upper_limit_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.upper_limit_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.upper_limit_price, range, value, "Upper Limit Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Upper Limit Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.upper_limit_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.upper_limit_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Upper Limit Quantity: Upper Limit Quantity.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.upper_limit_quantity = {}

-- Size: Upper Limit Quantity
koscom_mdcsrealtime_equityderivatives_exture_v2_021.upper_limit_quantity.size = 23

-- Display: Upper Limit Quantity
koscom_mdcsrealtime_equityderivatives_exture_v2_021.upper_limit_quantity.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.upper_limit_quantity.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Upper Limit Quantity: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 3 then
    return "Upper Limit Quantity: "..text.." (expected 3 places)"
  end

  return "Upper Limit Quantity: "..text
end

-- Dissect: Upper Limit Quantity
koscom_mdcsrealtime_equityderivatives_exture_v2_021.upper_limit_quantity.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.upper_limit_quantity.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.upper_limit_quantity, range, value, "Upper Limit Quantity: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Upper Limit Quantity is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.upper_limit_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.upper_limit_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Weight Of Call Re Investment Index Value For Integrity Index Weight: Integrity-index weight for
-- the call re-investment index value (16 ASCII digits with 6 implied decimal places).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.weight_of_call_re_investment_index_value_for_integrity_index_weight = {}

-- Size: Weight Of Call Re Investment Index Value For Integrity Index Weight
koscom_mdcsrealtime_equityderivatives_exture_v2_021.weight_of_call_re_investment_index_value_for_integrity_index_weight.size = 16

-- Display: Weight Of Call Re Investment Index Value For Integrity Index Weight
koscom_mdcsrealtime_equityderivatives_exture_v2_021.weight_of_call_re_investment_index_value_for_integrity_index_weight.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.weight_of_call_re_investment_index_value_for_integrity_index_weight.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Weight Of Call Re Investment Index Value For Integrity Index Weight: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 6 then
    return "Weight Of Call Re Investment Index Value For Integrity Index Weight: "..text.." (expected 6 places)"
  end

  return "Weight Of Call Re Investment Index Value For Integrity Index Weight: "..text
end

-- Dissect: Weight Of Call Re Investment Index Value For Integrity Index Weight
koscom_mdcsrealtime_equityderivatives_exture_v2_021.weight_of_call_re_investment_index_value_for_integrity_index_weight.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.weight_of_call_re_investment_index_value_for_integrity_index_weight.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.weight_of_call_re_investment_index_value_for_integrity_index_weight, range, value, "Weight Of Call Re Investment Index Value For Integrity Index Weight: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Weight Of Call Re Investment Index Value For Integrity Index Weight is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.weight_of_call_re_investment_index_value_for_integrity_index_weight.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.weight_of_call_re_investment_index_value_for_integrity_index_weight, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Weight Of Clean Index Value For Integrity Index Weight: Integrity-index weight for the clean
-- index value (16 ASCII digits with 6 implied decimal places).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.weight_of_clean_index_value_for_integrity_index_weight = {}

-- Size: Weight Of Clean Index Value For Integrity Index Weight
koscom_mdcsrealtime_equityderivatives_exture_v2_021.weight_of_clean_index_value_for_integrity_index_weight.size = 16

-- Display: Weight Of Clean Index Value For Integrity Index Weight
koscom_mdcsrealtime_equityderivatives_exture_v2_021.weight_of_clean_index_value_for_integrity_index_weight.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.weight_of_clean_index_value_for_integrity_index_weight.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Weight Of Clean Index Value For Integrity Index Weight: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 6 then
    return "Weight Of Clean Index Value For Integrity Index Weight: "..text.." (expected 6 places)"
  end

  return "Weight Of Clean Index Value For Integrity Index Weight: "..text
end

-- Dissect: Weight Of Clean Index Value For Integrity Index Weight
koscom_mdcsrealtime_equityderivatives_exture_v2_021.weight_of_clean_index_value_for_integrity_index_weight.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.weight_of_clean_index_value_for_integrity_index_weight.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.weight_of_clean_index_value_for_integrity_index_weight, range, value, "Weight Of Clean Index Value For Integrity Index Weight: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Weight Of Clean Index Value For Integrity Index Weight is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.weight_of_clean_index_value_for_integrity_index_weight.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.weight_of_clean_index_value_for_integrity_index_weight, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Weight Of Sum Index Value For Integrity Index Weight: Integrity-index weight for the sum index
-- value (16 ASCII digits with 6 implied decimal places).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.weight_of_sum_index_value_for_integrity_index_weight = {}

-- Size: Weight Of Sum Index Value For Integrity Index Weight
koscom_mdcsrealtime_equityderivatives_exture_v2_021.weight_of_sum_index_value_for_integrity_index_weight.size = 16

-- Display: Weight Of Sum Index Value For Integrity Index Weight
koscom_mdcsrealtime_equityderivatives_exture_v2_021.weight_of_sum_index_value_for_integrity_index_weight.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.weight_of_sum_index_value_for_integrity_index_weight.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Weight Of Sum Index Value For Integrity Index Weight: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 6 then
    return "Weight Of Sum Index Value For Integrity Index Weight: "..text.." (expected 6 places)"
  end

  return "Weight Of Sum Index Value For Integrity Index Weight: "..text
end

-- Dissect: Weight Of Sum Index Value For Integrity Index Weight
koscom_mdcsrealtime_equityderivatives_exture_v2_021.weight_of_sum_index_value_for_integrity_index_weight.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.weight_of_sum_index_value_for_integrity_index_weight.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.weight_of_sum_index_value_for_integrity_index_weight, range, value, "Weight Of Sum Index Value For Integrity Index Weight: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Weight Of Sum Index Value For Integrity Index Weight is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.weight_of_sum_index_value_for_integrity_index_weight.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.weight_of_sum_index_value_for_integrity_index_weight, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Weight Of Zero Re Investment Index Value For Integrity Index Weight: Integrity-index weight for
-- the zero re-investment index value (16 ASCII digits with 6 implied decimal places).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.weight_of_zero_re_investment_index_value_for_integrity_index_weight = {}

-- Size: Weight Of Zero Re Investment Index Value For Integrity Index Weight
koscom_mdcsrealtime_equityderivatives_exture_v2_021.weight_of_zero_re_investment_index_value_for_integrity_index_weight.size = 16

-- Display: Weight Of Zero Re Investment Index Value For Integrity Index Weight
koscom_mdcsrealtime_equityderivatives_exture_v2_021.weight_of_zero_re_investment_index_value_for_integrity_index_weight.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.weight_of_zero_re_investment_index_value_for_integrity_index_weight.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Weight Of Zero Re Investment Index Value For Integrity Index Weight: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 6 then
    return "Weight Of Zero Re Investment Index Value For Integrity Index Weight: "..text.." (expected 6 places)"
  end

  return "Weight Of Zero Re Investment Index Value For Integrity Index Weight: "..text
end

-- Dissect: Weight Of Zero Re Investment Index Value For Integrity Index Weight
koscom_mdcsrealtime_equityderivatives_exture_v2_021.weight_of_zero_re_investment_index_value_for_integrity_index_weight.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.weight_of_zero_re_investment_index_value_for_integrity_index_weight.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.weight_of_zero_re_investment_index_value_for_integrity_index_weight, range, value, "Weight Of Zero Re Investment Index Value For Integrity Index Weight: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Weight Of Zero Re Investment Index Value For Integrity Index Weight is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.weight_of_zero_re_investment_index_value_for_integrity_index_weight.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.weight_of_zero_re_investment_index_value_for_integrity_index_weight, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Yesterdays Accumulated Trading Amount: Yesterday's Accumulated Trading Amount.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.yesterdays_accumulated_trading_amount = {}

-- Size: Yesterdays Accumulated Trading Amount
koscom_mdcsrealtime_equityderivatives_exture_v2_021.yesterdays_accumulated_trading_amount.size = 12

-- Display: Yesterdays Accumulated Trading Amount
koscom_mdcsrealtime_equityderivatives_exture_v2_021.yesterdays_accumulated_trading_amount.display = function(value)
  return "Yesterdays Accumulated Trading Amount: "..value
end

-- Dissect: Yesterdays Accumulated Trading Amount
koscom_mdcsrealtime_equityderivatives_exture_v2_021.yesterdays_accumulated_trading_amount.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.yesterdays_accumulated_trading_amount.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.yesterdays_accumulated_trading_amount, range, value, "Yesterdays Accumulated Trading Amount: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Yesterdays Accumulated Trading Amount is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.yesterdays_accumulated_trading_amount.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.yesterdays_accumulated_trading_amount, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Yesterdays Accumulated Trading Value: Yesterday's Accumulated Trading Value.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.yesterdays_accumulated_trading_value = {}

-- Size: Yesterdays Accumulated Trading Value
koscom_mdcsrealtime_equityderivatives_exture_v2_021.yesterdays_accumulated_trading_value.size = 22

-- Display: Yesterdays Accumulated Trading Value
koscom_mdcsrealtime_equityderivatives_exture_v2_021.yesterdays_accumulated_trading_value.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.yesterdays_accumulated_trading_value.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Yesterdays Accumulated Trading Value: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 3 then
    return "Yesterdays Accumulated Trading Value: "..text.." (expected 3 places)"
  end

  return "Yesterdays Accumulated Trading Value: "..text
end

-- Dissect: Yesterdays Accumulated Trading Value
koscom_mdcsrealtime_equityderivatives_exture_v2_021.yesterdays_accumulated_trading_value.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.yesterdays_accumulated_trading_value.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.yesterdays_accumulated_trading_value, range, value, "Yesterdays Accumulated Trading Value: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Yesterdays Accumulated Trading Value is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.yesterdays_accumulated_trading_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.yesterdays_accumulated_trading_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Yesterdays Closing Price: Yesterday's Closing Price.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.yesterdays_closing_price = {}

-- Size: Yesterdays Closing Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.yesterdays_closing_price.size = 11

-- Display: Yesterdays Closing Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.yesterdays_closing_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.yesterdays_closing_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Yesterdays Closing Price: No Value"
  end

  return "Yesterdays Closing Price: "..text
end

-- Dissect: Yesterdays Closing Price
koscom_mdcsrealtime_equityderivatives_exture_v2_021.yesterdays_closing_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.yesterdays_closing_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.yesterdays_closing_price, range, value, "Yesterdays Closing Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Yesterdays Closing Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.yesterdays_closing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.yesterdays_closing_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Yesterdays Closing Price Type Code: 1: Regular closing price 2: Quotation 3: No Trades 4:
-- Quotation of an Issue of which base price is settled with a today's single price.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.yesterdays_closing_price_type_code = {}

-- Size: Yesterdays Closing Price Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.yesterdays_closing_price_type_code.size = 1

-- Display: Yesterdays Closing Price Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.yesterdays_closing_price_type_code.labels = {
  ["1"] = "Yesterdays Closing Price Type Code: Regular Closing Price (1)",
  ["2"] = "Yesterdays Closing Price Type Code: Quotation (2)",
  ["3"] = "Yesterdays Closing Price Type Code: No Trades (3)",
  ["4"] = "Yesterdays Closing Price Type Code: Quotation With Todays Single Price As Base Price (4)",
}

koscom_mdcsrealtime_equityderivatives_exture_v2_021.yesterdays_closing_price_type_code.display = function(value)
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.yesterdays_closing_price_type_code.labels[value] or "Yesterdays Closing Price Type Code: Unknown("..value..")"
end

-- Dissect: Yesterdays Closing Price Type Code
koscom_mdcsrealtime_equityderivatives_exture_v2_021.yesterdays_closing_price_type_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.yesterdays_closing_price_type_code.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(koscom_mdcsrealtime_equityderivatives_exture_v2_021.text_encoding)
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.yesterdays_closing_price_type_code.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Yesterdays Closing Price Type Code: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.yesterdays_closing_price_type_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Yield To Maturity: Yield to Maturity.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.yield_to_maturity = {}

-- Size: Yield To Maturity
koscom_mdcsrealtime_equityderivatives_exture_v2_021.yield_to_maturity.size = 13

-- Display: Yield To Maturity
koscom_mdcsrealtime_equityderivatives_exture_v2_021.yield_to_maturity.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.yield_to_maturity.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Yield To Maturity: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 6 then
    return "Yield To Maturity: "..text.." (expected 6 places)"
  end

  return "Yield To Maturity: "..text
end

-- Dissect: Yield To Maturity
koscom_mdcsrealtime_equityderivatives_exture_v2_021.yield_to_maturity.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.yield_to_maturity.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.yield_to_maturity, range, value, "Yield To Maturity: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Yield To Maturity is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.yield_to_maturity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.yield_to_maturity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Zero Re Investment Index Weight: Weighted zero re-investment index value (16 ASCII digits with 6
-- implied decimal places).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.zero_re_investment_index_weight = {}

-- Size: Zero Re Investment Index Weight
koscom_mdcsrealtime_equityderivatives_exture_v2_021.zero_re_investment_index_weight.size = 16

-- Display: Zero Re Investment Index Weight
koscom_mdcsrealtime_equityderivatives_exture_v2_021.zero_re_investment_index_weight.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.zero_re_investment_index_weight.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Zero Re Investment Index Weight: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 6 then
    return "Zero Re Investment Index Weight: "..text.." (expected 6 places)"
  end

  return "Zero Re Investment Index Weight: "..text
end

-- Dissect: Zero Re Investment Index Weight
koscom_mdcsrealtime_equityderivatives_exture_v2_021.zero_re_investment_index_weight.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.zero_re_investment_index_weight.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.zero_re_investment_index_weight, range, value, "Zero Re Investment Index Weight: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Zero Re Investment Index Weight is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.zero_re_investment_index_weight.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.zero_re_investment_index_weight, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Zero Re-Investment Index Krx: Zero re-investment index value (16 ASCII digits with 6 implied
-- decimal places).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.zero_reinvestment_index_krx = {}

-- Size: Zero Re-Investment Index Krx
koscom_mdcsrealtime_equityderivatives_exture_v2_021.zero_reinvestment_index_krx.size = 16

-- Display: Zero Re-Investment Index Krx
koscom_mdcsrealtime_equityderivatives_exture_v2_021.zero_reinvestment_index_krx.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.zero_reinvestment_index_krx.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Zero Re-Investment Index Krx: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 6 then
    return "Zero Re-Investment Index Krx: "..text.." (expected 6 places)"
  end

  return "Zero Re-Investment Index Krx: "..text
end

-- Dissect: Zero Re-Investment Index Krx
koscom_mdcsrealtime_equityderivatives_exture_v2_021.zero_reinvestment_index_krx.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.zero_reinvestment_index_krx.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.zero_reinvestment_index_krx, range, value, "Zero Re-Investment Index Krx: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Zero Re-Investment Index Krx is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.zero_reinvestment_index_krx.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.zero_reinvestment_index_krx, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Zero Re-Investment Index Ktb: Zero re-investment index (11 ASCII digits with 4 implied decimal
-- places).

koscom_mdcsrealtime_equityderivatives_exture_v2_021.zero_reinvestment_index_ktb = {}

-- Size: Zero Re-Investment Index Ktb
koscom_mdcsrealtime_equityderivatives_exture_v2_021.zero_reinvestment_index_ktb.size = 11

-- Display: Zero Re-Investment Index Ktb
koscom_mdcsrealtime_equityderivatives_exture_v2_021.zero_reinvestment_index_ktb.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_equityderivatives_exture_v2_021.zero_reinvestment_index_ktb.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Zero Re-Investment Index Ktb: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 4 then
    return "Zero Re-Investment Index Ktb: "..text.." (expected 4 places)"
  end

  return "Zero Re-Investment Index Ktb: "..text
end

-- Dissect: Zero Re-Investment Index Ktb
koscom_mdcsrealtime_equityderivatives_exture_v2_021.zero_reinvestment_index_ktb.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_equityderivatives_exture_v2_021.zero_reinvestment_index_ktb.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.zero_reinvestment_index_ktb, range, value, "Zero Re-Investment Index Ktb: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.experts.not_a_number, "Zero Re-Investment Index Ktb is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.zero_reinvestment_index_ktb.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.zero_reinvestment_index_ktb, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Koscom MdcsRealtime EquityDerivatives Exture 2.021
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Retail Bonds Type Code Message: Retail Bonds Type Code reference (IFMSBTD0018) — Bonds A BND
-- variant.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.retail_bonds_type_code_message = {}

-- Size: Retail Bonds Type Code Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.retail_bonds_type_code_message.size =
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.message_sequence_number.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.retail_bond_type_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.retail_bond_category_name.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.retail_bond_category_name_in_en.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.retail_bond_generated_quotes.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.size

-- Display: Retail Bonds Type Code Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.retail_bonds_type_code_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Retail Bonds Type Code Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.retail_bonds_type_code_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Sequence Number: Int
  index, message_sequence_number = koscom_mdcsrealtime_equityderivatives_exture_v2_021.message_sequence_number.dissect(buffer, index, packet, parent)

  -- Retail Bond Type Code: String
  index, retail_bond_type_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.retail_bond_type_code.dissect(buffer, index, packet, parent)

  -- Retail Bond Category Name: String
  index, retail_bond_category_name = koscom_mdcsrealtime_equityderivatives_exture_v2_021.retail_bond_category_name.dissect(buffer, index, packet, parent)

  -- Retail Bond Category Name In En: String
  index, retail_bond_category_name_in_en = koscom_mdcsrealtime_equityderivatives_exture_v2_021.retail_bond_category_name_in_en.dissect(buffer, index, packet, parent)

  -- Retail Bond Generated Quotes: String
  index, retail_bond_generated_quotes = koscom_mdcsrealtime_equityderivatives_exture_v2_021.retail_bond_generated_quotes.dissect(buffer, index, packet, parent)

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Retail Bonds Type Code Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.retail_bonds_type_code_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.retail_bonds_type_code_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_equityderivatives_exture_v2_021.retail_bonds_type_code_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.retail_bonds_type_code_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_equityderivatives_exture_v2_021.retail_bonds_type_code_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Repo Trade Availability Per Term Message: REPO Trade Availability per Term.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_availability_per_term_message = {}

-- Size: Repo Trade Availability Per Term Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_availability_per_term_message.size =
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.message_sequence_number.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.isin_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.number_of_repo_trade_periods.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_1.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_2.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_3.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_4.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_5.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_6.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_7.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_8.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_9.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_10.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.size

-- Display: Repo Trade Availability Per Term Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_availability_per_term_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Repo Trade Availability Per Term Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_availability_per_term_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Sequence Number: Int
  index, message_sequence_number = koscom_mdcsrealtime_equityderivatives_exture_v2_021.message_sequence_number.dissect(buffer, index, packet, parent)

  -- Isin Code: String
  index, isin_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.isin_code.dissect(buffer, index, packet, parent)

  -- Number Of Repo Trade Periods: Int
  index, number_of_repo_trade_periods = koscom_mdcsrealtime_equityderivatives_exture_v2_021.number_of_repo_trade_periods.dissect(buffer, index, packet, parent)

  -- Repo Trade Period 1: Int
  index, repo_trade_period_1 = koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_1.dissect(buffer, index, packet, parent)

  -- Repo Trade Period 2: Int
  index, repo_trade_period_2 = koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_2.dissect(buffer, index, packet, parent)

  -- Repo Trade Period 3: Int
  index, repo_trade_period_3 = koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_3.dissect(buffer, index, packet, parent)

  -- Repo Trade Period 4: Int
  index, repo_trade_period_4 = koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_4.dissect(buffer, index, packet, parent)

  -- Repo Trade Period 5: Int
  index, repo_trade_period_5 = koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_5.dissect(buffer, index, packet, parent)

  -- Repo Trade Period 6: Int
  index, repo_trade_period_6 = koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_6.dissect(buffer, index, packet, parent)

  -- Repo Trade Period 7: Int
  index, repo_trade_period_7 = koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_7.dissect(buffer, index, packet, parent)

  -- Repo Trade Period 8: Int
  index, repo_trade_period_8 = koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_8.dissect(buffer, index, packet, parent)

  -- Repo Trade Period 9: Int
  index, repo_trade_period_9 = koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_9.dissect(buffer, index, packet, parent)

  -- Repo Trade Period 10: Int
  index, repo_trade_period_10 = koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_period_10.dissect(buffer, index, packet, parent)

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Repo Trade Availability Per Term Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_availability_per_term_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.repo_trade_availability_per_term_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_availability_per_term_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_availability_per_term_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_availability_per_term_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Repo Classification Data Message: REPO Classification Data.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_classification_data_message = {}

-- Size: Repo Classification Data Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_classification_data_message.size =
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.message_sequence_number.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.business_date.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_classification_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_classification_name.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.size

-- Display: Repo Classification Data Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_classification_data_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Repo Classification Data Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_classification_data_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Sequence Number: Int
  index, message_sequence_number = koscom_mdcsrealtime_equityderivatives_exture_v2_021.message_sequence_number.dissect(buffer, index, packet, parent)

  -- Business Date: String
  index, business_date = koscom_mdcsrealtime_equityderivatives_exture_v2_021.business_date.dissect(buffer, index, packet, parent)

  -- Repo Classification Code: String
  index, repo_classification_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_classification_code.dissect(buffer, index, packet, parent)

  -- Repo Classification Name: String
  index, repo_classification_name = koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_classification_name.dissect(buffer, index, packet, parent)

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Repo Classification Data Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_classification_data_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.repo_classification_data_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_classification_data_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_classification_data_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_classification_data_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Regular Bonds Installment Repayment Date Message: Regular Bonds installment repayment date.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.regular_bonds_installment_repayment_date_message = {}

-- Size: Regular Bonds Installment Repayment Date Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.regular_bonds_installment_repayment_date_message.size =
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.message_sequence_number.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.isin_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.installment_repayment_date.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.size

-- Display: Regular Bonds Installment Repayment Date Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.regular_bonds_installment_repayment_date_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Regular Bonds Installment Repayment Date Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.regular_bonds_installment_repayment_date_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Sequence Number: Int
  index, message_sequence_number = koscom_mdcsrealtime_equityderivatives_exture_v2_021.message_sequence_number.dissect(buffer, index, packet, parent)

  -- Isin Code: String
  index, isin_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.isin_code.dissect(buffer, index, packet, parent)

  -- Installment Repayment Date: String
  index, installment_repayment_date = koscom_mdcsrealtime_equityderivatives_exture_v2_021.installment_repayment_date.dissect(buffer, index, packet, parent)

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Regular Bonds Installment Repayment Date Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.regular_bonds_installment_repayment_date_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.regular_bonds_installment_repayment_date_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_equityderivatives_exture_v2_021.regular_bonds_installment_repayment_date_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.regular_bonds_installment_repayment_date_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_equityderivatives_exture_v2_021.regular_bonds_installment_repayment_date_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Corporate Bonds Reference Message: Corporate Bonds related to Securities and Baby Bonds Issue
-- reference data.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.corporate_bonds_reference_message = {}

-- Size: Corporate Bonds Reference Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.corporate_bonds_reference_message.size =
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.message_sequence_number.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.isin_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.abbreviated_issue_name.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.issue_date.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.redemption_date.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.listing_date.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.coupon_payment_type_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.issuing_amount.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.listed_amount.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.coupon_payment_timing_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.number_of_months_for_grace.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.number_of_amortization.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.interest_payment.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.coupon_payment_date_type_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.coupon_rate.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.substitute_price_of_securities.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.isin.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.date_to_start_exercising.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.date_to_end_exercising.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.record_date_of_dividend_payout.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.exercise_ratio.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.yield_to_maturity.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.corporate_bonds_related_to_securities_exercise_price.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.abbreviated_issue_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.baby_bonds_type_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.size

-- Display: Corporate Bonds Reference Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.corporate_bonds_reference_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Corporate Bonds Reference Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.corporate_bonds_reference_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Sequence Number: Int
  index, message_sequence_number = koscom_mdcsrealtime_equityderivatives_exture_v2_021.message_sequence_number.dissect(buffer, index, packet, parent)

  -- Isin Code: String
  index, isin_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.isin_code.dissect(buffer, index, packet, parent)

  -- Abbreviated Issue Name: String
  index, abbreviated_issue_name = koscom_mdcsrealtime_equityderivatives_exture_v2_021.abbreviated_issue_name.dissect(buffer, index, packet, parent)

  -- Issue Date: String
  index, issue_date = koscom_mdcsrealtime_equityderivatives_exture_v2_021.issue_date.dissect(buffer, index, packet, parent)

  -- Redemption Date: String
  index, redemption_date = koscom_mdcsrealtime_equityderivatives_exture_v2_021.redemption_date.dissect(buffer, index, packet, parent)

  -- Listing Date: String
  index, listing_date = koscom_mdcsrealtime_equityderivatives_exture_v2_021.listing_date.dissect(buffer, index, packet, parent)

  -- Coupon Payment Type Code: String
  index, coupon_payment_type_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.coupon_payment_type_code.dissect(buffer, index, packet, parent)

  -- Issuing Amount: FLOAT128
  index, issuing_amount = koscom_mdcsrealtime_equityderivatives_exture_v2_021.issuing_amount.dissect(buffer, index, packet, parent)

  -- Listed Amount: FLOAT128
  index, listed_amount = koscom_mdcsrealtime_equityderivatives_exture_v2_021.listed_amount.dissect(buffer, index, packet, parent)

  -- Coupon Payment Timing Code: String
  index, coupon_payment_timing_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.coupon_payment_timing_code.dissect(buffer, index, packet, parent)

  -- Number Of Months For Grace: Int
  index, number_of_months_for_grace = koscom_mdcsrealtime_equityderivatives_exture_v2_021.number_of_months_for_grace.dissect(buffer, index, packet, parent)

  -- Number Of Amortization: Int
  index, number_of_amortization = koscom_mdcsrealtime_equityderivatives_exture_v2_021.number_of_amortization.dissect(buffer, index, packet, parent)

  -- Interest Payment: String
  index, interest_payment = koscom_mdcsrealtime_equityderivatives_exture_v2_021.interest_payment.dissect(buffer, index, packet, parent)

  -- Coupon Payment Date Type Code: String
  index, coupon_payment_date_type_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.coupon_payment_date_type_code.dissect(buffer, index, packet, parent)

  -- Coupon Rate: Double
  index, coupon_rate = koscom_mdcsrealtime_equityderivatives_exture_v2_021.coupon_rate.dissect(buffer, index, packet, parent)

  -- Substitute Price Of Securities: Double
  index, substitute_price_of_securities = koscom_mdcsrealtime_equityderivatives_exture_v2_021.substitute_price_of_securities.dissect(buffer, index, packet, parent)

  -- Isin: String
  index, isin = koscom_mdcsrealtime_equityderivatives_exture_v2_021.isin.dissect(buffer, index, packet, parent)

  -- Date To Start Exercising: String
  index, date_to_start_exercising = koscom_mdcsrealtime_equityderivatives_exture_v2_021.date_to_start_exercising.dissect(buffer, index, packet, parent)

  -- Date To End Exercising: String
  index, date_to_end_exercising = koscom_mdcsrealtime_equityderivatives_exture_v2_021.date_to_end_exercising.dissect(buffer, index, packet, parent)

  -- Record Date Of Dividend Payout: String
  index, record_date_of_dividend_payout = koscom_mdcsrealtime_equityderivatives_exture_v2_021.record_date_of_dividend_payout.dissect(buffer, index, packet, parent)

  -- Exercise Ratio: Double
  index, exercise_ratio = koscom_mdcsrealtime_equityderivatives_exture_v2_021.exercise_ratio.dissect(buffer, index, packet, parent)

  -- Yield To Maturity: Double
  index, yield_to_maturity = koscom_mdcsrealtime_equityderivatives_exture_v2_021.yield_to_maturity.dissect(buffer, index, packet, parent)

  -- Corporate Bonds Related To Securities Exercise Price: Double
  index, corporate_bonds_related_to_securities_exercise_price = koscom_mdcsrealtime_equityderivatives_exture_v2_021.corporate_bonds_related_to_securities_exercise_price.dissect(buffer, index, packet, parent)

  -- Abbreviated Issue Code: String
  index, abbreviated_issue_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.abbreviated_issue_code.dissect(buffer, index, packet, parent)

  -- Baby Bonds Type Code: String
  index, baby_bonds_type_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.baby_bonds_type_code.dissect(buffer, index, packet, parent)

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Corporate Bonds Reference Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.corporate_bonds_reference_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.corporate_bonds_reference_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_equityderivatives_exture_v2_021.corporate_bonds_reference_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.corporate_bonds_reference_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_equityderivatives_exture_v2_021.corporate_bonds_reference_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Issue Event Message: Issue Event. Per-issue lifecycle event log.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.issue_event_message = {}

-- Size: Issue Event Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.issue_event_message.size =
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.message_sequence_number.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.isin_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.event_type_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.event_reason_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.event_start_date.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.event_end_date.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.size

-- Display: Issue Event Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.issue_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Issue Event Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.issue_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Sequence Number: Int
  index, message_sequence_number = koscom_mdcsrealtime_equityderivatives_exture_v2_021.message_sequence_number.dissect(buffer, index, packet, parent)

  -- Isin Code: String
  index, isin_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.isin_code.dissect(buffer, index, packet, parent)

  -- Event Type Code: String
  index, event_type_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.event_type_code.dissect(buffer, index, packet, parent)

  -- Event Reason Code: String
  index, event_reason_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.event_reason_code.dissect(buffer, index, packet, parent)

  -- Event Start Date: String
  index, event_start_date = koscom_mdcsrealtime_equityderivatives_exture_v2_021.event_start_date.dissect(buffer, index, packet, parent)

  -- Event End Date: String
  index, event_end_date = koscom_mdcsrealtime_equityderivatives_exture_v2_021.event_end_date.dissect(buffer, index, packet, parent)

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Issue Event Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.issue_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.issue_event_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_equityderivatives_exture_v2_021.issue_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.issue_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_equityderivatives_exture_v2_021.issue_event_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Repo Batch Data Message: REPO Batch Data. Per-issue reference data dumped at start-of-day for
-- REPO instruments.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_batch_data_message = {}

-- Size: Repo Batch Data Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_batch_data_message.size =
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.message_sequence_number.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.total_number_of_instruments_of_the_contract.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.business_date.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.isin_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.a_designated_number_for_an_issue.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_operation_product_id.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.abbreviated_issue_name.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_value.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.size

-- Display: Repo Batch Data Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_batch_data_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Repo Batch Data Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_batch_data_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Sequence Number: Int
  index, message_sequence_number = koscom_mdcsrealtime_equityderivatives_exture_v2_021.message_sequence_number.dissect(buffer, index, packet, parent)

  -- Total Number Of Instruments Of The Contract: Int
  index, total_number_of_instruments_of_the_contract = koscom_mdcsrealtime_equityderivatives_exture_v2_021.total_number_of_instruments_of_the_contract.dissect(buffer, index, packet, parent)

  -- Business Date: String
  index, business_date = koscom_mdcsrealtime_equityderivatives_exture_v2_021.business_date.dissect(buffer, index, packet, parent)

  -- Isin Code: String
  index, isin_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.isin_code.dissect(buffer, index, packet, parent)

  -- A Designated Number For An Issue: Int
  index, a_designated_number_for_an_issue = koscom_mdcsrealtime_equityderivatives_exture_v2_021.a_designated_number_for_an_issue.dissect(buffer, index, packet, parent)

  -- Market Operation Product Id: String
  index, market_operation_product_id = koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_operation_product_id.dissect(buffer, index, packet, parent)

  -- Abbreviated Issue Name: String
  index, abbreviated_issue_name = koscom_mdcsrealtime_equityderivatives_exture_v2_021.abbreviated_issue_name.dissect(buffer, index, packet, parent)

  -- Market Value: Double
  index, market_value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_value.dissect(buffer, index, packet, parent)

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Repo Batch Data Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_batch_data_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.repo_batch_data_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_batch_data_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_batch_data_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_batch_data_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Bonds Batch Data Message: Bonds Batch Data. Per-issue reference data dumped at start-of-day for
-- General Bonds, KTB, and Baby Bonds.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.bonds_batch_data_message = {}

-- Size: Bonds Batch Data Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.bonds_batch_data_message.size =
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.message_sequence_number.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.total_number_of_instruments_of_the_contract.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.business_date.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.isin_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.a_designated_number_for_an_issue.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.retail_bond_type_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.abbreviated_issue_name.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.abbreviated_issue_name_in_en.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_operation_product_id.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_listing_type_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_category_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_guaranteed_type_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.coupon_payment_type_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.listing_date.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.issue_date.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.redemption_date.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.sale_date.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_issuance_rate.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.coupon_rate.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.monthly_cycle_of_coupon_payment.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.coupon_payment_timing_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.interest_payment.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.coupon_payment_date_type_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.decimal_point_of_coupon_type_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.pre_issue_sale_coupon_payment_type_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.issuing_amount.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.listed_amount.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.redemption_ratio_at_maturity.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.amortization_type_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.number_of_months_for_grace.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.number_of_amortization.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.trading_halt.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.prior_coupon_payment_date.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.next_coupon_payment_date.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.perpetual_bond_maturity_structure_status.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.strip_bond_type_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.base_price.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.liquidation_trade.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.investment_caution_bond_type_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.size

-- Display: Bonds Batch Data Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.bonds_batch_data_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Bonds Batch Data Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.bonds_batch_data_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Sequence Number: Int
  index, message_sequence_number = koscom_mdcsrealtime_equityderivatives_exture_v2_021.message_sequence_number.dissect(buffer, index, packet, parent)

  -- Total Number Of Instruments Of The Contract: Int
  index, total_number_of_instruments_of_the_contract = koscom_mdcsrealtime_equityderivatives_exture_v2_021.total_number_of_instruments_of_the_contract.dissect(buffer, index, packet, parent)

  -- Business Date: String
  index, business_date = koscom_mdcsrealtime_equityderivatives_exture_v2_021.business_date.dissect(buffer, index, packet, parent)

  -- Isin Code: String
  index, isin_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.isin_code.dissect(buffer, index, packet, parent)

  -- A Designated Number For An Issue: Int
  index, a_designated_number_for_an_issue = koscom_mdcsrealtime_equityderivatives_exture_v2_021.a_designated_number_for_an_issue.dissect(buffer, index, packet, parent)

  -- Retail Bond Type Code: String
  index, retail_bond_type_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.retail_bond_type_code.dissect(buffer, index, packet, parent)

  -- Abbreviated Issue Name: String
  index, abbreviated_issue_name = koscom_mdcsrealtime_equityderivatives_exture_v2_021.abbreviated_issue_name.dissect(buffer, index, packet, parent)

  -- Abbreviated Issue Name In En: String
  index, abbreviated_issue_name_in_en = koscom_mdcsrealtime_equityderivatives_exture_v2_021.abbreviated_issue_name_in_en.dissect(buffer, index, packet, parent)

  -- Market Operation Product Id: String
  index, market_operation_product_id = koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_operation_product_id.dissect(buffer, index, packet, parent)

  -- Bond Listing Type Code: String
  index, bond_listing_type_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_listing_type_code.dissect(buffer, index, packet, parent)

  -- Bond Category Code: String
  index, bond_category_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_category_code.dissect(buffer, index, packet, parent)

  -- Bond Guaranteed Type Code: String
  index, bond_guaranteed_type_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_guaranteed_type_code.dissect(buffer, index, packet, parent)

  -- Coupon Payment Type Code: String
  index, coupon_payment_type_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.coupon_payment_type_code.dissect(buffer, index, packet, parent)

  -- Listing Date: String
  index, listing_date = koscom_mdcsrealtime_equityderivatives_exture_v2_021.listing_date.dissect(buffer, index, packet, parent)

  -- Issue Date: String
  index, issue_date = koscom_mdcsrealtime_equityderivatives_exture_v2_021.issue_date.dissect(buffer, index, packet, parent)

  -- Redemption Date: String
  index, redemption_date = koscom_mdcsrealtime_equityderivatives_exture_v2_021.redemption_date.dissect(buffer, index, packet, parent)

  -- Sale Date: String
  index, sale_date = koscom_mdcsrealtime_equityderivatives_exture_v2_021.sale_date.dissect(buffer, index, packet, parent)

  -- Bond Issuance Rate: Double
  index, bond_issuance_rate = koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_issuance_rate.dissect(buffer, index, packet, parent)

  -- Coupon Rate: Double
  index, coupon_rate = koscom_mdcsrealtime_equityderivatives_exture_v2_021.coupon_rate.dissect(buffer, index, packet, parent)

  -- Monthly Cycle Of Coupon Payment: Int
  index, monthly_cycle_of_coupon_payment = koscom_mdcsrealtime_equityderivatives_exture_v2_021.monthly_cycle_of_coupon_payment.dissect(buffer, index, packet, parent)

  -- Coupon Payment Timing Code: String
  index, coupon_payment_timing_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.coupon_payment_timing_code.dissect(buffer, index, packet, parent)

  -- Interest Payment: String
  index, interest_payment = koscom_mdcsrealtime_equityderivatives_exture_v2_021.interest_payment.dissect(buffer, index, packet, parent)

  -- Coupon Payment Date Type Code: String
  index, coupon_payment_date_type_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.coupon_payment_date_type_code.dissect(buffer, index, packet, parent)

  -- Decimal Point Of Coupon Type Code: String
  index, decimal_point_of_coupon_type_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.decimal_point_of_coupon_type_code.dissect(buffer, index, packet, parent)

  -- Pre Issue Sale Coupon Payment Type Code: String
  index, pre_issue_sale_coupon_payment_type_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.pre_issue_sale_coupon_payment_type_code.dissect(buffer, index, packet, parent)

  -- Issuing Amount: FLOAT128
  index, issuing_amount = koscom_mdcsrealtime_equityderivatives_exture_v2_021.issuing_amount.dissect(buffer, index, packet, parent)

  -- Listed Amount: FLOAT128
  index, listed_amount = koscom_mdcsrealtime_equityderivatives_exture_v2_021.listed_amount.dissect(buffer, index, packet, parent)

  -- Redemption Ratio At Maturity: Double
  index, redemption_ratio_at_maturity = koscom_mdcsrealtime_equityderivatives_exture_v2_021.redemption_ratio_at_maturity.dissect(buffer, index, packet, parent)

  -- Amortization Type Code: String
  index, amortization_type_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.amortization_type_code.dissect(buffer, index, packet, parent)

  -- Number Of Months For Grace: Int
  index, number_of_months_for_grace = koscom_mdcsrealtime_equityderivatives_exture_v2_021.number_of_months_for_grace.dissect(buffer, index, packet, parent)

  -- Number Of Amortization: Int
  index, number_of_amortization = koscom_mdcsrealtime_equityderivatives_exture_v2_021.number_of_amortization.dissect(buffer, index, packet, parent)

  -- Trading Halt: String
  index, trading_halt = koscom_mdcsrealtime_equityderivatives_exture_v2_021.trading_halt.dissect(buffer, index, packet, parent)

  -- Prior Coupon Payment Date: String
  index, prior_coupon_payment_date = koscom_mdcsrealtime_equityderivatives_exture_v2_021.prior_coupon_payment_date.dissect(buffer, index, packet, parent)

  -- Next Coupon Payment Date: String
  index, next_coupon_payment_date = koscom_mdcsrealtime_equityderivatives_exture_v2_021.next_coupon_payment_date.dissect(buffer, index, packet, parent)

  -- Perpetual Bond Maturity Structure Status: String
  index, perpetual_bond_maturity_structure_status = koscom_mdcsrealtime_equityderivatives_exture_v2_021.perpetual_bond_maturity_structure_status.dissect(buffer, index, packet, parent)

  -- Strip Bond Type Code: String
  index, strip_bond_type_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.strip_bond_type_code.dissect(buffer, index, packet, parent)

  -- Base Price: Double
  index, base_price = koscom_mdcsrealtime_equityderivatives_exture_v2_021.base_price.dissect(buffer, index, packet, parent)

  -- Liquidation Trade: String
  index, liquidation_trade = koscom_mdcsrealtime_equityderivatives_exture_v2_021.liquidation_trade.dissect(buffer, index, packet, parent)

  -- Investment Caution Bond Type Code: String
  index, investment_caution_bond_type_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.investment_caution_bond_type_code.dissect(buffer, index, packet, parent)

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Bonds Batch Data Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.bonds_batch_data_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.bonds_batch_data_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_equityderivatives_exture_v2_021.bonds_batch_data_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.bonds_batch_data_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_equityderivatives_exture_v2_021.bonds_batch_data_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Securities Dividend Yield Per Industry Message: Dividend Yield per Industry reference
-- (IFMSBTD0003) — KOSPI variant.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_dividend_yield_per_industry_message = {}

-- Size: Securities Dividend Yield Per Industry Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_dividend_yield_per_industry_message.size =
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.message_sequence_number.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_id.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.dividend_yield.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.filler_3.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.size

-- Display: Securities Dividend Yield Per Industry Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_dividend_yield_per_industry_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Securities Dividend Yield Per Industry Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_dividend_yield_per_industry_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Sequence Number: Int
  index, message_sequence_number = koscom_mdcsrealtime_equityderivatives_exture_v2_021.message_sequence_number.dissect(buffer, index, packet, parent)

  -- Index Id: String
  index, index_id = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_id.dissect(buffer, index, packet, parent)

  -- Dividend Yield: Double
  index, dividend_yield = koscom_mdcsrealtime_equityderivatives_exture_v2_021.dividend_yield.dissect(buffer, index, packet, parent)

  -- Filler 3: String
  if show.padding then
    index, filler_3 = koscom_mdcsrealtime_equityderivatives_exture_v2_021.filler_3.dissect(buffer, index, packet, parent)
  else
    index = index + koscom_mdcsrealtime_equityderivatives_exture_v2_021.filler_3.size
  end

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Securities Dividend Yield Per Industry Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_dividend_yield_per_industry_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.securities_dividend_yield_per_industry_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_dividend_yield_per_industry_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_dividend_yield_per_industry_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_dividend_yield_per_industry_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Securities Equity Index Indicator Message: Equity Index Indicator. Real-time index value
-- indicators for equity-derivatives underlying.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_equity_index_indicator_message = {}

-- Size: Securities Equity Index Indicator Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_equity_index_indicator_message.size =
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.message_sequence_number.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.isin_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.a_designated_number_for_an_issue.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.security_group_id.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.eps_calculation.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.eps.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.loss_category.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.per.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.bps_calculation.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.bps.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.pbr.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.dps_calculation.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.dps.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.dividend_yield.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_capitalization_type_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.filler_1.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_classification_level_1.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_classification_level_2.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_classification_level_3.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_200_sector_code_1.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_200_sector_code_2.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.kosdaq.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_100.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_50.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.kosdaq_150.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_100.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_300.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_200_high_dividend_yield_index.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_bbig_index.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_secondary_battery_top_10_index.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_bio_top_10_index.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.korea_value_up_index.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.filler_8.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.size

-- Display: Securities Equity Index Indicator Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_equity_index_indicator_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Securities Equity Index Indicator Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_equity_index_indicator_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Sequence Number: Int
  index, message_sequence_number = koscom_mdcsrealtime_equityderivatives_exture_v2_021.message_sequence_number.dissect(buffer, index, packet, parent)

  -- Isin Code: String
  index, isin_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.isin_code.dissect(buffer, index, packet, parent)

  -- A Designated Number For An Issue: Int
  index, a_designated_number_for_an_issue = koscom_mdcsrealtime_equityderivatives_exture_v2_021.a_designated_number_for_an_issue.dissect(buffer, index, packet, parent)

  -- Security Group Id: String
  index, security_group_id = koscom_mdcsrealtime_equityderivatives_exture_v2_021.security_group_id.dissect(buffer, index, packet, parent)

  -- Eps Calculation: String
  index, eps_calculation = koscom_mdcsrealtime_equityderivatives_exture_v2_021.eps_calculation.dissect(buffer, index, packet, parent)

  -- Eps: FLOAT128
  index, eps = koscom_mdcsrealtime_equityderivatives_exture_v2_021.eps.dissect(buffer, index, packet, parent)

  -- Loss Category: String
  index, loss_category = koscom_mdcsrealtime_equityderivatives_exture_v2_021.loss_category.dissect(buffer, index, packet, parent)

  -- Per: Double
  index, per = koscom_mdcsrealtime_equityderivatives_exture_v2_021.per.dissect(buffer, index, packet, parent)

  -- Bps Calculation: String
  index, bps_calculation = koscom_mdcsrealtime_equityderivatives_exture_v2_021.bps_calculation.dissect(buffer, index, packet, parent)

  -- Bps: FLOAT128
  index, bps = koscom_mdcsrealtime_equityderivatives_exture_v2_021.bps.dissect(buffer, index, packet, parent)

  -- Pbr: Double
  index, pbr = koscom_mdcsrealtime_equityderivatives_exture_v2_021.pbr.dissect(buffer, index, packet, parent)

  -- Dps Calculation: String
  index, dps_calculation = koscom_mdcsrealtime_equityderivatives_exture_v2_021.dps_calculation.dissect(buffer, index, packet, parent)

  -- Dps: FLOAT128
  index, dps = koscom_mdcsrealtime_equityderivatives_exture_v2_021.dps.dissect(buffer, index, packet, parent)

  -- Dividend Yield: Double
  index, dividend_yield = koscom_mdcsrealtime_equityderivatives_exture_v2_021.dividend_yield.dissect(buffer, index, packet, parent)

  -- Market Capitalization Type Code: String
  index, market_capitalization_type_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_capitalization_type_code.dissect(buffer, index, packet, parent)

  -- Filler 1: String
  if show.padding then
    index, filler_1 = koscom_mdcsrealtime_equityderivatives_exture_v2_021.filler_1.dissect(buffer, index, packet, parent)
  else
    index = index + koscom_mdcsrealtime_equityderivatives_exture_v2_021.filler_1.size
  end

  -- Index Classification Level 1: String
  index, index_classification_level_1 = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_classification_level_1.dissect(buffer, index, packet, parent)

  -- Index Classification Level 2: String
  index, index_classification_level_2 = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_classification_level_2.dissect(buffer, index, packet, parent)

  -- Index Classification Level 3: String
  index, index_classification_level_3 = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_classification_level_3.dissect(buffer, index, packet, parent)

  -- Kospi 200 Sector Code 1: String
  index, kospi_200_sector_code_1 = koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_200_sector_code_1.dissect(buffer, index, packet, parent)

  -- Kospi 200 Sector Code 2: String
  index, kospi_200_sector_code_2 = koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_200_sector_code_2.dissect(buffer, index, packet, parent)

  -- Kospi: String
  index, kospi = koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi.dissect(buffer, index, packet, parent)

  -- Kosdaq: String
  index, kosdaq = koscom_mdcsrealtime_equityderivatives_exture_v2_021.kosdaq.dissect(buffer, index, packet, parent)

  -- Kospi 100: String
  index, kospi_100 = koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_100.dissect(buffer, index, packet, parent)

  -- Kospi 50: String
  index, kospi_50 = koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_50.dissect(buffer, index, packet, parent)

  -- Kosdaq 150: String
  index, kosdaq_150 = koscom_mdcsrealtime_equityderivatives_exture_v2_021.kosdaq_150.dissect(buffer, index, packet, parent)

  -- Krx 100: String
  index, krx_100 = koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_100.dissect(buffer, index, packet, parent)

  -- Krx 300: String
  index, krx_300 = koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_300.dissect(buffer, index, packet, parent)

  -- Kospi 200 High Dividend Yield Index: String
  index, kospi_200_high_dividend_yield_index = koscom_mdcsrealtime_equityderivatives_exture_v2_021.kospi_200_high_dividend_yield_index.dissect(buffer, index, packet, parent)

  -- Krx Bbig Index: String
  index, krx_bbig_index = koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_bbig_index.dissect(buffer, index, packet, parent)

  -- Krx Secondary Battery Top 10 Index: String
  index, krx_secondary_battery_top_10_index = koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_secondary_battery_top_10_index.dissect(buffer, index, packet, parent)

  -- Krx Bio Top 10 Index: String
  index, krx_bio_top_10_index = koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_bio_top_10_index.dissect(buffer, index, packet, parent)

  -- Korea Value Up Index: String
  index, korea_value_up_index = koscom_mdcsrealtime_equityderivatives_exture_v2_021.korea_value_up_index.dissect(buffer, index, packet, parent)

  -- Filler 8: String
  if show.padding then
    index, filler_8 = koscom_mdcsrealtime_equityderivatives_exture_v2_021.filler_8.dissect(buffer, index, packet, parent)
  else
    index = index + koscom_mdcsrealtime_equityderivatives_exture_v2_021.filler_8.size
  end

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Securities Equity Index Indicator Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_equity_index_indicator_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.securities_equity_index_indicator_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_equity_index_indicator_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_equity_index_indicator_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_equity_index_indicator_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Securities Treasury Stocks Batch Message: Treasury Stocks Batch reference data.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_treasury_stocks_batch_message = {}

-- Size: Securities Treasury Stocks Batch Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_treasury_stocks_batch_message.size =
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.message_sequence_number.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.isin_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.treasury_stock_report_id.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.treasury_stock_ask_bid_type_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.treasury_stock_application_date.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.treasury_stock_trading_start_date.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.treasury_stock_trading_end_date.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.trearsury_stock_trading_method_type_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_participant_number.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.buying_volume_open_single_price_session.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.buying_volume_regular_session.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.buying_volume_block_trading_in_off_hours_session.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.accumulated_trading_quantity.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.accumulated_trading_value.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.size

-- Display: Securities Treasury Stocks Batch Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_treasury_stocks_batch_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Securities Treasury Stocks Batch Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_treasury_stocks_batch_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Sequence Number: Int
  index, message_sequence_number = koscom_mdcsrealtime_equityderivatives_exture_v2_021.message_sequence_number.dissect(buffer, index, packet, parent)

  -- Isin Code: String
  index, isin_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.isin_code.dissect(buffer, index, packet, parent)

  -- Treasury Stock Report Id: String
  index, treasury_stock_report_id = koscom_mdcsrealtime_equityderivatives_exture_v2_021.treasury_stock_report_id.dissect(buffer, index, packet, parent)

  -- Treasury Stock Ask Bid Type Code: String
  index, treasury_stock_ask_bid_type_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.treasury_stock_ask_bid_type_code.dissect(buffer, index, packet, parent)

  -- Treasury Stock Application Date: String
  index, treasury_stock_application_date = koscom_mdcsrealtime_equityderivatives_exture_v2_021.treasury_stock_application_date.dissect(buffer, index, packet, parent)

  -- Treasury Stock Trading Start Date: String
  index, treasury_stock_trading_start_date = koscom_mdcsrealtime_equityderivatives_exture_v2_021.treasury_stock_trading_start_date.dissect(buffer, index, packet, parent)

  -- Treasury Stock Trading End Date: String
  index, treasury_stock_trading_end_date = koscom_mdcsrealtime_equityderivatives_exture_v2_021.treasury_stock_trading_end_date.dissect(buffer, index, packet, parent)

  -- Trearsury Stock Trading Method Type Code: String
  index, trearsury_stock_trading_method_type_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.trearsury_stock_trading_method_type_code.dissect(buffer, index, packet, parent)

  -- Market Participant Number: String
  index, market_participant_number = koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_participant_number.dissect(buffer, index, packet, parent)

  -- Buying Volume Open Single Price Session: Long
  index, buying_volume_open_single_price_session = koscom_mdcsrealtime_equityderivatives_exture_v2_021.buying_volume_open_single_price_session.dissect(buffer, index, packet, parent)

  -- Buying Volume Regular Session: Long
  index, buying_volume_regular_session = koscom_mdcsrealtime_equityderivatives_exture_v2_021.buying_volume_regular_session.dissect(buffer, index, packet, parent)

  -- Buying Volume Block Trading In Off Hours Session: Long
  index, buying_volume_block_trading_in_off_hours_session = koscom_mdcsrealtime_equityderivatives_exture_v2_021.buying_volume_block_trading_in_off_hours_session.dissect(buffer, index, packet, parent)

  -- Accumulated Trading Quantity: Long
  index, accumulated_trading_quantity = koscom_mdcsrealtime_equityderivatives_exture_v2_021.accumulated_trading_quantity.dissect(buffer, index, packet, parent)

  -- Accumulated Trading Value: FLOAT128
  index, accumulated_trading_value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.accumulated_trading_value.dissect(buffer, index, packet, parent)

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Securities Treasury Stocks Batch Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_treasury_stocks_batch_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.securities_treasury_stocks_batch_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_treasury_stocks_batch_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_treasury_stocks_batch_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_treasury_stocks_batch_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Securities Member Information Message: Member firm information reference data (IFMSBTD0012) —
-- Securities C STK variant.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_member_information_message = {}

-- Size: Securities Member Information Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_member_information_message.size =
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.message_sequence_number.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.business_date.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_participant_number.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.name_of_a_market_participant_in_kr.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.name_of_a_market_participant_in_en.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.an_abbreviated_name_of_a_market_participant_in_kr.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.size

-- Display: Securities Member Information Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_member_information_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Securities Member Information Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_member_information_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Sequence Number: Int
  index, message_sequence_number = koscom_mdcsrealtime_equityderivatives_exture_v2_021.message_sequence_number.dissect(buffer, index, packet, parent)

  -- Business Date: String
  index, business_date = koscom_mdcsrealtime_equityderivatives_exture_v2_021.business_date.dissect(buffer, index, packet, parent)

  -- Market Participant Number: String
  index, market_participant_number = koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_participant_number.dissect(buffer, index, packet, parent)

  -- Name Of A Market Participant In Kr: String
  index, name_of_a_market_participant_in_kr = koscom_mdcsrealtime_equityderivatives_exture_v2_021.name_of_a_market_participant_in_kr.dissect(buffer, index, packet, parent)

  -- Name Of A Market Participant In En: String
  index, name_of_a_market_participant_in_en = koscom_mdcsrealtime_equityderivatives_exture_v2_021.name_of_a_market_participant_in_en.dissect(buffer, index, packet, parent)

  -- An Abbreviated Name Of A Market Participant In Kr: String
  index, an_abbreviated_name_of_a_market_participant_in_kr = koscom_mdcsrealtime_equityderivatives_exture_v2_021.an_abbreviated_name_of_a_market_participant_in_kr.dissect(buffer, index, packet, parent)

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Securities Member Information Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_member_information_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.securities_member_information_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_member_information_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_member_information_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_member_information_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Securities Mm Lp Information Message: MM/LP Information. Market maker and liquidity provider
-- assignments per issue.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_mm_lp_information_message = {}

-- Size: Securities Mm Lp Information Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_mm_lp_information_message.size =
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.message_sequence_number.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.isin_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_participant_number.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.board_id.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_making_lp_type_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.lp_start_date.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.lp_end_date.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.minimum_order_volume.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.maximum_volume_of_multiple_order.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.bid_ask_spread_unit_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.upper_limit_of_bid_ask_spread.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.spread_multiple_for_market_holidays.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.an_obligatory_time_interval_to_place_an_order.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.minimum_ask_price.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.maximum_bid_price.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.minimum_order_price.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.maximum_order_price.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.size

-- Display: Securities Mm Lp Information Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_mm_lp_information_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Securities Mm Lp Information Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_mm_lp_information_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Sequence Number: Int
  index, message_sequence_number = koscom_mdcsrealtime_equityderivatives_exture_v2_021.message_sequence_number.dissect(buffer, index, packet, parent)

  -- Isin Code: String
  index, isin_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.isin_code.dissect(buffer, index, packet, parent)

  -- Market Participant Number: String
  index, market_participant_number = koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_participant_number.dissect(buffer, index, packet, parent)

  -- Board Id: String
  index, board_id = koscom_mdcsrealtime_equityderivatives_exture_v2_021.board_id.dissect(buffer, index, packet, parent)

  -- Market Making Lp Type Code: String
  index, market_making_lp_type_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_making_lp_type_code.dissect(buffer, index, packet, parent)

  -- Lp Start Date: String
  index, lp_start_date = koscom_mdcsrealtime_equityderivatives_exture_v2_021.lp_start_date.dissect(buffer, index, packet, parent)

  -- Lp End Date: String
  index, lp_end_date = koscom_mdcsrealtime_equityderivatives_exture_v2_021.lp_end_date.dissect(buffer, index, packet, parent)

  -- Minimum Order Volume: Long
  index, minimum_order_volume = koscom_mdcsrealtime_equityderivatives_exture_v2_021.minimum_order_volume.dissect(buffer, index, packet, parent)

  -- Maximum Volume Of Multiple Order: Long
  index, maximum_volume_of_multiple_order = koscom_mdcsrealtime_equityderivatives_exture_v2_021.maximum_volume_of_multiple_order.dissect(buffer, index, packet, parent)

  -- Bid Ask Spread Unit Code: String
  index, bid_ask_spread_unit_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.bid_ask_spread_unit_code.dissect(buffer, index, packet, parent)

  -- Upper Limit Of Bid Ask Spread: FLOAT128
  index, upper_limit_of_bid_ask_spread = koscom_mdcsrealtime_equityderivatives_exture_v2_021.upper_limit_of_bid_ask_spread.dissect(buffer, index, packet, parent)

  -- Spread Multiple For Market Holidays: Long
  index, spread_multiple_for_market_holidays = koscom_mdcsrealtime_equityderivatives_exture_v2_021.spread_multiple_for_market_holidays.dissect(buffer, index, packet, parent)

  -- An Obligatory Time Interval To Place An Order: Int
  index, an_obligatory_time_interval_to_place_an_order = koscom_mdcsrealtime_equityderivatives_exture_v2_021.an_obligatory_time_interval_to_place_an_order.dissect(buffer, index, packet, parent)

  -- Minimum Ask Price: FLOAT128
  index, minimum_ask_price = koscom_mdcsrealtime_equityderivatives_exture_v2_021.minimum_ask_price.dissect(buffer, index, packet, parent)

  -- Maximum Bid Price: FLOAT128
  index, maximum_bid_price = koscom_mdcsrealtime_equityderivatives_exture_v2_021.maximum_bid_price.dissect(buffer, index, packet, parent)

  -- Minimum Order Price: FLOAT128
  index, minimum_order_price = koscom_mdcsrealtime_equityderivatives_exture_v2_021.minimum_order_price.dissect(buffer, index, packet, parent)

  -- Maximum Order Price: FLOAT128
  index, maximum_order_price = koscom_mdcsrealtime_equityderivatives_exture_v2_021.maximum_order_price.dissect(buffer, index, packet, parent)

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Securities Mm Lp Information Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_mm_lp_information_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.securities_mm_lp_information_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_mm_lp_information_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_mm_lp_information_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_mm_lp_information_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Securities Closing Date Message: Closing Date reference. Per-issue closing date assignments.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_closing_date_message = {}

-- Size: Securities Closing Date Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_closing_date_message.size =
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.message_sequence_number.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.isin_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.closing_date.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.size

-- Display: Securities Closing Date Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_closing_date_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Securities Closing Date Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_closing_date_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Sequence Number: Int
  index, message_sequence_number = koscom_mdcsrealtime_equityderivatives_exture_v2_021.message_sequence_number.dissect(buffer, index, packet, parent)

  -- Isin Code: String
  index, isin_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.isin_code.dissect(buffer, index, packet, parent)

  -- Closing Date: String
  index, closing_date = koscom_mdcsrealtime_equityderivatives_exture_v2_021.closing_date.dissect(buffer, index, packet, parent)

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Securities Closing Date Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_closing_date_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.securities_closing_date_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_closing_date_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_closing_date_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_closing_date_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Securities Equities Batch Data Message: Equities Batch Data. Comprehensive per-issue reference
-- data dumped at start-of-day for KOSPI/KOSDAQ/KONEX equities.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_equities_batch_data_message = {}

-- Size: Securities Equities Batch Data Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_equities_batch_data_message.size =
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.message_sequence_number.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.total_number_of_instruments_of_the_contract.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.business_date.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.isin_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.a_designated_number_for_an_issue.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.abbreviated_issue_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.abbreviated_issue_name.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.abbreviated_issue_name_in_en.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.group_number.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_operation_product_id.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.security_group_id.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.discrete_time_trading.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.rights_type_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.par_value_type_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.an_issue_of_which_base_price_is_settled_with_a_todays_single_price.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.reevaluation_reason_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.base_price_change.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.random_end_trigger_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_alert.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_alert_type_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.korea_corporate_governance_stock_price_index_kogi.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.issue_for_administration.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.unfaithful_disclosure.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.back_door_listing.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.trading_halt.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.industry_id.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.small_medium_sized_business.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.section_type_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.investment_institution_type_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.base_price.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.yesterdays_closing_price_type_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.yesterdays_closing_price.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.yesterdays_accumulated_trading_amount.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.yesterdays_accumulated_trading_value.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.upper_limit_price.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.lower_limit_price.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.substitute_price_of_securities.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.par_value.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.issuing_price.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.listing_date.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.number_of_listed_shares.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.liquidation_trade.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.the_establishment_date.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.maturity_date.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.exercising_period.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.expiration_date_for_right.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.exercise_price_of_elw_or_bw.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.capital.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.credit_order_possibillity.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.limit_order_permission_type_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_price_order_permission_type_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.conditioned_order_permission_type_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.best_favorable_order_permission_type_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.first_best_order_permission_type_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.mid_price_order_permission_type_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.stop_limit_price_order_permission_type_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.capital_increase_type_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.other_stock_type_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.national_stock.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.appraised_price.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.lowest_order_price.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.highest_order_price.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.unit_of_volume_in_main_board.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.lot_size_after_hours_trading.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.rei_ts_type_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.target_stock_isin_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.currency_iso_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.country_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_making_possibility.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.closing_price_trading_possibility_in_the_after_hours.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.closing_price_trading_in_the_pre_opening_market.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.block_trading_in_the_pre_opening_market.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.basket_trading_in_the_pre_opening_market.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.announcement_of_estimated_trading_price.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.short_selling.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.etf_tracking_difference.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.regs.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.spac.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.tax_type_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.appraisal_ratio_of_substitute_price.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.investment_caution_issue.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.delisting_date.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.short_term_overheat_issue_type_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.etf_replication_methods_type_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.expiration_date.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.distribution_type_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.calculation_of_redemption_price_start_date.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.calculation_of_redemption_price_end_date.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.etp_product_type_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_calculation_institution_type_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_market_classification_id.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_sequence_number.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.tracking_index_leverage_inverse_type_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.reference_index_leverage_inverse_type_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_asset_classification_id_1.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_asset_classification_id_2.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.ipo_underwriter_member_number.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.lp_order.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.low_liquidity.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.abnormal_rise.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.upper_limit_quantity.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.investment_precaution_issue.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.preferred_stocks_with_lesser_shares.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.spac_merger.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.segment_type_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.after_market_possibility.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.pre_market_possibility.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.size

-- Display: Securities Equities Batch Data Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_equities_batch_data_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Securities Equities Batch Data Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_equities_batch_data_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Sequence Number: Int
  index, message_sequence_number = koscom_mdcsrealtime_equityderivatives_exture_v2_021.message_sequence_number.dissect(buffer, index, packet, parent)

  -- Total Number Of Instruments Of The Contract: Int
  index, total_number_of_instruments_of_the_contract = koscom_mdcsrealtime_equityderivatives_exture_v2_021.total_number_of_instruments_of_the_contract.dissect(buffer, index, packet, parent)

  -- Business Date: String
  index, business_date = koscom_mdcsrealtime_equityderivatives_exture_v2_021.business_date.dissect(buffer, index, packet, parent)

  -- Isin Code: String
  index, isin_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.isin_code.dissect(buffer, index, packet, parent)

  -- A Designated Number For An Issue: Int
  index, a_designated_number_for_an_issue = koscom_mdcsrealtime_equityderivatives_exture_v2_021.a_designated_number_for_an_issue.dissect(buffer, index, packet, parent)

  -- Abbreviated Issue Code: String
  index, abbreviated_issue_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.abbreviated_issue_code.dissect(buffer, index, packet, parent)

  -- Abbreviated Issue Name: String
  index, abbreviated_issue_name = koscom_mdcsrealtime_equityderivatives_exture_v2_021.abbreviated_issue_name.dissect(buffer, index, packet, parent)

  -- Abbreviated Issue Name In En: String
  index, abbreviated_issue_name_in_en = koscom_mdcsrealtime_equityderivatives_exture_v2_021.abbreviated_issue_name_in_en.dissect(buffer, index, packet, parent)

  -- Group Number: String
  index, group_number = koscom_mdcsrealtime_equityderivatives_exture_v2_021.group_number.dissect(buffer, index, packet, parent)

  -- Market Operation Product Id: String
  index, market_operation_product_id = koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_operation_product_id.dissect(buffer, index, packet, parent)

  -- Security Group Id: String
  index, security_group_id = koscom_mdcsrealtime_equityderivatives_exture_v2_021.security_group_id.dissect(buffer, index, packet, parent)

  -- Discrete Time Trading: String
  index, discrete_time_trading = koscom_mdcsrealtime_equityderivatives_exture_v2_021.discrete_time_trading.dissect(buffer, index, packet, parent)

  -- Rights Type Code: String
  index, rights_type_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.rights_type_code.dissect(buffer, index, packet, parent)

  -- Par Value Type Code: String
  index, par_value_type_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.par_value_type_code.dissect(buffer, index, packet, parent)

  -- An Issue Of Which Base Price Is Settled With A Todays Single Price: String
  index, an_issue_of_which_base_price_is_settled_with_a_todays_single_price = koscom_mdcsrealtime_equityderivatives_exture_v2_021.an_issue_of_which_base_price_is_settled_with_a_todays_single_price.dissect(buffer, index, packet, parent)

  -- Reevaluation Reason Code: String
  index, reevaluation_reason_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.reevaluation_reason_code.dissect(buffer, index, packet, parent)

  -- Base Price Change: String
  index, base_price_change = koscom_mdcsrealtime_equityderivatives_exture_v2_021.base_price_change.dissect(buffer, index, packet, parent)

  -- Random End Trigger Code: String
  index, random_end_trigger_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.random_end_trigger_code.dissect(buffer, index, packet, parent)

  -- Market Alert: String
  index, market_alert = koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_alert.dissect(buffer, index, packet, parent)

  -- Market Alert Type Code: String
  index, market_alert_type_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_alert_type_code.dissect(buffer, index, packet, parent)

  -- Korea Corporate Governance Stock Price Index Kogi: String
  index, korea_corporate_governance_stock_price_index_kogi = koscom_mdcsrealtime_equityderivatives_exture_v2_021.korea_corporate_governance_stock_price_index_kogi.dissect(buffer, index, packet, parent)

  -- Issue For Administration: String
  index, issue_for_administration = koscom_mdcsrealtime_equityderivatives_exture_v2_021.issue_for_administration.dissect(buffer, index, packet, parent)

  -- Unfaithful Disclosure: String
  index, unfaithful_disclosure = koscom_mdcsrealtime_equityderivatives_exture_v2_021.unfaithful_disclosure.dissect(buffer, index, packet, parent)

  -- Back Door Listing: String
  index, back_door_listing = koscom_mdcsrealtime_equityderivatives_exture_v2_021.back_door_listing.dissect(buffer, index, packet, parent)

  -- Trading Halt: String
  index, trading_halt = koscom_mdcsrealtime_equityderivatives_exture_v2_021.trading_halt.dissect(buffer, index, packet, parent)

  -- Industry Id: String
  index, industry_id = koscom_mdcsrealtime_equityderivatives_exture_v2_021.industry_id.dissect(buffer, index, packet, parent)

  -- Small Medium Sized Business: String
  index, small_medium_sized_business = koscom_mdcsrealtime_equityderivatives_exture_v2_021.small_medium_sized_business.dissect(buffer, index, packet, parent)

  -- Section Type Code: String
  index, section_type_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.section_type_code.dissect(buffer, index, packet, parent)

  -- Investment Institution Type Code: String
  index, investment_institution_type_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.investment_institution_type_code.dissect(buffer, index, packet, parent)

  -- Base Price: Double
  index, base_price = koscom_mdcsrealtime_equityderivatives_exture_v2_021.base_price.dissect(buffer, index, packet, parent)

  -- Yesterdays Closing Price Type Code: String
  index, yesterdays_closing_price_type_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.yesterdays_closing_price_type_code.dissect(buffer, index, packet, parent)

  -- Yesterdays Closing Price: Double
  index, yesterdays_closing_price = koscom_mdcsrealtime_equityderivatives_exture_v2_021.yesterdays_closing_price.dissect(buffer, index, packet, parent)

  -- Yesterdays Accumulated Trading Amount: Long
  index, yesterdays_accumulated_trading_amount = koscom_mdcsrealtime_equityderivatives_exture_v2_021.yesterdays_accumulated_trading_amount.dissect(buffer, index, packet, parent)

  -- Yesterdays Accumulated Trading Value: FLOAT128
  index, yesterdays_accumulated_trading_value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.yesterdays_accumulated_trading_value.dissect(buffer, index, packet, parent)

  -- Upper Limit Price: Double
  index, upper_limit_price = koscom_mdcsrealtime_equityderivatives_exture_v2_021.upper_limit_price.dissect(buffer, index, packet, parent)

  -- Lower Limit Price: Double
  index, lower_limit_price = koscom_mdcsrealtime_equityderivatives_exture_v2_021.lower_limit_price.dissect(buffer, index, packet, parent)

  -- Substitute Price Of Securities: Double
  index, substitute_price_of_securities = koscom_mdcsrealtime_equityderivatives_exture_v2_021.substitute_price_of_securities.dissect(buffer, index, packet, parent)

  -- Par Value: Double
  index, par_value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.par_value.dissect(buffer, index, packet, parent)

  -- Issuing Price: Double
  index, issuing_price = koscom_mdcsrealtime_equityderivatives_exture_v2_021.issuing_price.dissect(buffer, index, packet, parent)

  -- Listing Date: String
  index, listing_date = koscom_mdcsrealtime_equityderivatives_exture_v2_021.listing_date.dissect(buffer, index, packet, parent)

  -- Number Of Listed Shares: Long
  index, number_of_listed_shares = koscom_mdcsrealtime_equityderivatives_exture_v2_021.number_of_listed_shares.dissect(buffer, index, packet, parent)

  -- Liquidation Trade: String
  index, liquidation_trade = koscom_mdcsrealtime_equityderivatives_exture_v2_021.liquidation_trade.dissect(buffer, index, packet, parent)

  -- The Establishment Date: String
  index, the_establishment_date = koscom_mdcsrealtime_equityderivatives_exture_v2_021.the_establishment_date.dissect(buffer, index, packet, parent)

  -- Maturity Date: String
  index, maturity_date = koscom_mdcsrealtime_equityderivatives_exture_v2_021.maturity_date.dissect(buffer, index, packet, parent)

  -- Exercising Period: String
  index, exercising_period = koscom_mdcsrealtime_equityderivatives_exture_v2_021.exercising_period.dissect(buffer, index, packet, parent)

  -- Expiration Date For Right: String
  index, expiration_date_for_right = koscom_mdcsrealtime_equityderivatives_exture_v2_021.expiration_date_for_right.dissect(buffer, index, packet, parent)

  -- Exercise Price Of Elw Or Bw: Double
  index, exercise_price_of_elw_or_bw = koscom_mdcsrealtime_equityderivatives_exture_v2_021.exercise_price_of_elw_or_bw.dissect(buffer, index, packet, parent)

  -- Capital: FLOAT128
  index, capital = koscom_mdcsrealtime_equityderivatives_exture_v2_021.capital.dissect(buffer, index, packet, parent)

  -- Credit Order Possibillity: String
  index, credit_order_possibillity = koscom_mdcsrealtime_equityderivatives_exture_v2_021.credit_order_possibillity.dissect(buffer, index, packet, parent)

  -- Limit Order Permission Type Code: Int
  index, limit_order_permission_type_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.limit_order_permission_type_code.dissect(buffer, index, packet, parent)

  -- Market Price Order Permission Type Code: Int
  index, market_price_order_permission_type_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_price_order_permission_type_code.dissect(buffer, index, packet, parent)

  -- Conditioned Order Permission Type Code: Int
  index, conditioned_order_permission_type_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.conditioned_order_permission_type_code.dissect(buffer, index, packet, parent)

  -- Best Favorable Order Permission Type Code: Int
  index, best_favorable_order_permission_type_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.best_favorable_order_permission_type_code.dissect(buffer, index, packet, parent)

  -- First Best Order Permission Type Code: Int
  index, first_best_order_permission_type_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.first_best_order_permission_type_code.dissect(buffer, index, packet, parent)

  -- Mid Price Order Permission Type Code: Int
  index, mid_price_order_permission_type_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.mid_price_order_permission_type_code.dissect(buffer, index, packet, parent)

  -- Stop Limit Price Order Permission Type Code: Int
  index, stop_limit_price_order_permission_type_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.stop_limit_price_order_permission_type_code.dissect(buffer, index, packet, parent)

  -- Capital Increase Type Code: String
  index, capital_increase_type_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.capital_increase_type_code.dissect(buffer, index, packet, parent)

  -- Other Stock Type Code: String
  index, other_stock_type_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.other_stock_type_code.dissect(buffer, index, packet, parent)

  -- National Stock: String
  index, national_stock = koscom_mdcsrealtime_equityderivatives_exture_v2_021.national_stock.dissect(buffer, index, packet, parent)

  -- Appraised Price: Double
  index, appraised_price = koscom_mdcsrealtime_equityderivatives_exture_v2_021.appraised_price.dissect(buffer, index, packet, parent)

  -- Lowest Order Price: Double
  index, lowest_order_price = koscom_mdcsrealtime_equityderivatives_exture_v2_021.lowest_order_price.dissect(buffer, index, packet, parent)

  -- Highest Order Price: Double
  index, highest_order_price = koscom_mdcsrealtime_equityderivatives_exture_v2_021.highest_order_price.dissect(buffer, index, packet, parent)

  -- Unit Of Volume In Main Board: Long
  index, unit_of_volume_in_main_board = koscom_mdcsrealtime_equityderivatives_exture_v2_021.unit_of_volume_in_main_board.dissect(buffer, index, packet, parent)

  -- Lot Size After Hours Trading: Long
  index, lot_size_after_hours_trading = koscom_mdcsrealtime_equityderivatives_exture_v2_021.lot_size_after_hours_trading.dissect(buffer, index, packet, parent)

  -- Rei Ts Type Code: String
  index, rei_ts_type_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.rei_ts_type_code.dissect(buffer, index, packet, parent)

  -- Target Stock Isin Code: String
  index, target_stock_isin_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.target_stock_isin_code.dissect(buffer, index, packet, parent)

  -- Currency Iso Code: String
  index, currency_iso_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.currency_iso_code.dissect(buffer, index, packet, parent)

  -- Country Code: String
  index, country_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.country_code.dissect(buffer, index, packet, parent)

  -- Market Making Possibility: String
  index, market_making_possibility = koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_making_possibility.dissect(buffer, index, packet, parent)

  -- Closing Price Trading Possibility In The After Hours: String
  index, closing_price_trading_possibility_in_the_after_hours = koscom_mdcsrealtime_equityderivatives_exture_v2_021.closing_price_trading_possibility_in_the_after_hours.dissect(buffer, index, packet, parent)

  -- Closing Price Trading In The Pre Opening Market: String
  index, closing_price_trading_in_the_pre_opening_market = koscom_mdcsrealtime_equityderivatives_exture_v2_021.closing_price_trading_in_the_pre_opening_market.dissect(buffer, index, packet, parent)

  -- Block Trading In The Pre Opening Market: String
  index, block_trading_in_the_pre_opening_market = koscom_mdcsrealtime_equityderivatives_exture_v2_021.block_trading_in_the_pre_opening_market.dissect(buffer, index, packet, parent)

  -- Basket Trading In The Pre Opening Market: String
  index, basket_trading_in_the_pre_opening_market = koscom_mdcsrealtime_equityderivatives_exture_v2_021.basket_trading_in_the_pre_opening_market.dissect(buffer, index, packet, parent)

  -- Announcement Of Estimated Trading Price: String
  index, announcement_of_estimated_trading_price = koscom_mdcsrealtime_equityderivatives_exture_v2_021.announcement_of_estimated_trading_price.dissect(buffer, index, packet, parent)

  -- Short Selling: String
  index, short_selling = koscom_mdcsrealtime_equityderivatives_exture_v2_021.short_selling.dissect(buffer, index, packet, parent)

  -- Etf Tracking Difference: Double
  index, etf_tracking_difference = koscom_mdcsrealtime_equityderivatives_exture_v2_021.etf_tracking_difference.dissect(buffer, index, packet, parent)

  -- Regs: String
  index, regs = koscom_mdcsrealtime_equityderivatives_exture_v2_021.regs.dissect(buffer, index, packet, parent)

  -- Spac: String
  index, spac = koscom_mdcsrealtime_equityderivatives_exture_v2_021.spac.dissect(buffer, index, packet, parent)

  -- Tax Type Code: String
  index, tax_type_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.tax_type_code.dissect(buffer, index, packet, parent)

  -- Appraisal Ratio Of Substitute Price: Double
  index, appraisal_ratio_of_substitute_price = koscom_mdcsrealtime_equityderivatives_exture_v2_021.appraisal_ratio_of_substitute_price.dissect(buffer, index, packet, parent)

  -- Investment Caution Issue: String
  index, investment_caution_issue = koscom_mdcsrealtime_equityderivatives_exture_v2_021.investment_caution_issue.dissect(buffer, index, packet, parent)

  -- Delisting Date: String
  index, delisting_date = koscom_mdcsrealtime_equityderivatives_exture_v2_021.delisting_date.dissect(buffer, index, packet, parent)

  -- Short Term Overheat Issue Type Code: String
  index, short_term_overheat_issue_type_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.short_term_overheat_issue_type_code.dissect(buffer, index, packet, parent)

  -- Etf Replication Methods Type Code: String
  index, etf_replication_methods_type_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.etf_replication_methods_type_code.dissect(buffer, index, packet, parent)

  -- Expiration Date: String
  index, expiration_date = koscom_mdcsrealtime_equityderivatives_exture_v2_021.expiration_date.dissect(buffer, index, packet, parent)

  -- Distribution Type Code: String
  index, distribution_type_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.distribution_type_code.dissect(buffer, index, packet, parent)

  -- Calculation Of Redemption Price Start Date: String
  index, calculation_of_redemption_price_start_date = koscom_mdcsrealtime_equityderivatives_exture_v2_021.calculation_of_redemption_price_start_date.dissect(buffer, index, packet, parent)

  -- Calculation Of Redemption Price End Date: String
  index, calculation_of_redemption_price_end_date = koscom_mdcsrealtime_equityderivatives_exture_v2_021.calculation_of_redemption_price_end_date.dissect(buffer, index, packet, parent)

  -- Etp Product Type Code: String
  index, etp_product_type_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.etp_product_type_code.dissect(buffer, index, packet, parent)

  -- Index Calculation Institution Type Code: String
  index, index_calculation_institution_type_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_calculation_institution_type_code.dissect(buffer, index, packet, parent)

  -- Index Market Classification Id: String
  index, index_market_classification_id = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_market_classification_id.dissect(buffer, index, packet, parent)

  -- Index Sequence Number: String
  index, index_sequence_number = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_sequence_number.dissect(buffer, index, packet, parent)

  -- Tracking Index Leverage Inverse Type Code: String
  index, tracking_index_leverage_inverse_type_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.tracking_index_leverage_inverse_type_code.dissect(buffer, index, packet, parent)

  -- Reference Index Leverage Inverse Type Code: String
  index, reference_index_leverage_inverse_type_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.reference_index_leverage_inverse_type_code.dissect(buffer, index, packet, parent)

  -- Index Asset Classification Id 1: String
  index, index_asset_classification_id_1 = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_asset_classification_id_1.dissect(buffer, index, packet, parent)

  -- Index Asset Classification Id 2: String
  index, index_asset_classification_id_2 = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_asset_classification_id_2.dissect(buffer, index, packet, parent)

  -- Ipo Underwriter Member Number: String
  index, ipo_underwriter_member_number = koscom_mdcsrealtime_equityderivatives_exture_v2_021.ipo_underwriter_member_number.dissect(buffer, index, packet, parent)

  -- Lp Order: String
  index, lp_order = koscom_mdcsrealtime_equityderivatives_exture_v2_021.lp_order.dissect(buffer, index, packet, parent)

  -- Low Liquidity: String
  index, low_liquidity = koscom_mdcsrealtime_equityderivatives_exture_v2_021.low_liquidity.dissect(buffer, index, packet, parent)

  -- Abnormal Rise: String
  index, abnormal_rise = koscom_mdcsrealtime_equityderivatives_exture_v2_021.abnormal_rise.dissect(buffer, index, packet, parent)

  -- Upper Limit Quantity: FLOAT128
  index, upper_limit_quantity = koscom_mdcsrealtime_equityderivatives_exture_v2_021.upper_limit_quantity.dissect(buffer, index, packet, parent)

  -- Investment Precaution Issue: String
  index, investment_precaution_issue = koscom_mdcsrealtime_equityderivatives_exture_v2_021.investment_precaution_issue.dissect(buffer, index, packet, parent)

  -- Preferred Stocks With Lesser Shares: String
  index, preferred_stocks_with_lesser_shares = koscom_mdcsrealtime_equityderivatives_exture_v2_021.preferred_stocks_with_lesser_shares.dissect(buffer, index, packet, parent)

  -- Spac Merger: String
  index, spac_merger = koscom_mdcsrealtime_equityderivatives_exture_v2_021.spac_merger.dissect(buffer, index, packet, parent)

  -- Segment Type Code: String
  index, segment_type_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.segment_type_code.dissect(buffer, index, packet, parent)

  -- After Market Possibility: String
  index, after_market_possibility = koscom_mdcsrealtime_equityderivatives_exture_v2_021.after_market_possibility.dissect(buffer, index, packet, parent)

  -- Pre Market Possibility: String
  index, pre_market_possibility = koscom_mdcsrealtime_equityderivatives_exture_v2_021.pre_market_possibility.dissect(buffer, index, packet, parent)

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Securities Equities Batch Data Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_equities_batch_data_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.securities_equities_batch_data_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_equities_batch_data_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_equities_batch_data_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_equities_batch_data_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Equity Derivatives Underlying Snapshot Kospi Mm Lp Included Message: Equity Derivatives
-- Underlying Asset Snapshot for KOSPI underlying with MM/LP included. Identical wire shape.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.equity_derivatives_underlying_snapshot_kospi_mm_lp_included_message = {}

-- Size: Equity Derivatives Underlying Snapshot Kospi Mm Lp Included Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.equity_derivatives_underlying_snapshot_kospi_mm_lp_included_message.size =
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.board_id.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.session_id.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.isin_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.price_change_against_previous_day.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.a_price_change_against_the_previous_day.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.trading_price.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.opening_price.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.todays_high.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.todays_low.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.closing_price_type_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.accumulated_trading_volume.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.accumulated_trading_value.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.trading_halt.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.the_best_ask.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.the_best_bid.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.size

-- Display: Equity Derivatives Underlying Snapshot Kospi Mm Lp Included Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.equity_derivatives_underlying_snapshot_kospi_mm_lp_included_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Equity Derivatives Underlying Snapshot Kospi Mm Lp Included Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.equity_derivatives_underlying_snapshot_kospi_mm_lp_included_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Board Id: String
  index, board_id = koscom_mdcsrealtime_equityderivatives_exture_v2_021.board_id.dissect(buffer, index, packet, parent)

  -- Session Id: String
  index, session_id = koscom_mdcsrealtime_equityderivatives_exture_v2_021.session_id.dissect(buffer, index, packet, parent)

  -- Isin Code: String
  index, isin_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.isin_code.dissect(buffer, index, packet, parent)

  -- Price Change Against Previous Day: String
  index, price_change_against_previous_day = koscom_mdcsrealtime_equityderivatives_exture_v2_021.price_change_against_previous_day.dissect(buffer, index, packet, parent)

  -- A Price Change Against The Previous Day: Double
  index, a_price_change_against_the_previous_day = koscom_mdcsrealtime_equityderivatives_exture_v2_021.a_price_change_against_the_previous_day.dissect(buffer, index, packet, parent)

  -- Trading Price: Double
  index, trading_price = koscom_mdcsrealtime_equityderivatives_exture_v2_021.trading_price.dissect(buffer, index, packet, parent)

  -- Opening Price: Double
  index, opening_price = koscom_mdcsrealtime_equityderivatives_exture_v2_021.opening_price.dissect(buffer, index, packet, parent)

  -- Todays High: Double
  index, todays_high = koscom_mdcsrealtime_equityderivatives_exture_v2_021.todays_high.dissect(buffer, index, packet, parent)

  -- Todays Low: Double
  index, todays_low = koscom_mdcsrealtime_equityderivatives_exture_v2_021.todays_low.dissect(buffer, index, packet, parent)

  -- Closing Price Type Code: String
  index, closing_price_type_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.closing_price_type_code.dissect(buffer, index, packet, parent)

  -- Accumulated Trading Volume: Long
  index, accumulated_trading_volume = koscom_mdcsrealtime_equityderivatives_exture_v2_021.accumulated_trading_volume.dissect(buffer, index, packet, parent)

  -- Accumulated Trading Value: FLOAT128
  index, accumulated_trading_value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.accumulated_trading_value.dissect(buffer, index, packet, parent)

  -- Trading Halt: String
  index, trading_halt = koscom_mdcsrealtime_equityderivatives_exture_v2_021.trading_halt.dissect(buffer, index, packet, parent)

  -- The Best Ask: Double
  index, the_best_ask = koscom_mdcsrealtime_equityderivatives_exture_v2_021.the_best_ask.dissect(buffer, index, packet, parent)

  -- The Best Bid: Double
  index, the_best_bid = koscom_mdcsrealtime_equityderivatives_exture_v2_021.the_best_bid.dissect(buffer, index, packet, parent)

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Equity Derivatives Underlying Snapshot Kospi Mm Lp Included Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.equity_derivatives_underlying_snapshot_kospi_mm_lp_included_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.equity_derivatives_underlying_snapshot_kospi_mm_lp_included_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_equityderivatives_exture_v2_021.equity_derivatives_underlying_snapshot_kospi_mm_lp_included_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.equity_derivatives_underlying_snapshot_kospi_mm_lp_included_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_equityderivatives_exture_v2_021.equity_derivatives_underlying_snapshot_kospi_mm_lp_included_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Equity Derivatives Underlying Snapshot Kosdaq Message: Equity Derivatives Underlying Asset
-- Snapshot for KOSDAQ underlying. Identical wire shape to the KOSPI variant.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.equity_derivatives_underlying_snapshot_kosdaq_message = {}

-- Size: Equity Derivatives Underlying Snapshot Kosdaq Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.equity_derivatives_underlying_snapshot_kosdaq_message.size =
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.board_id.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.session_id.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.isin_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.price_change_against_previous_day.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.a_price_change_against_the_previous_day.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.trading_price.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.opening_price.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.todays_high.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.todays_low.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.closing_price_type_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.accumulated_trading_volume.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.accumulated_trading_value.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.trading_halt.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.the_best_ask.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.the_best_bid.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.size

-- Display: Equity Derivatives Underlying Snapshot Kosdaq Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.equity_derivatives_underlying_snapshot_kosdaq_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Equity Derivatives Underlying Snapshot Kosdaq Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.equity_derivatives_underlying_snapshot_kosdaq_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Board Id: String
  index, board_id = koscom_mdcsrealtime_equityderivatives_exture_v2_021.board_id.dissect(buffer, index, packet, parent)

  -- Session Id: String
  index, session_id = koscom_mdcsrealtime_equityderivatives_exture_v2_021.session_id.dissect(buffer, index, packet, parent)

  -- Isin Code: String
  index, isin_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.isin_code.dissect(buffer, index, packet, parent)

  -- Price Change Against Previous Day: String
  index, price_change_against_previous_day = koscom_mdcsrealtime_equityderivatives_exture_v2_021.price_change_against_previous_day.dissect(buffer, index, packet, parent)

  -- A Price Change Against The Previous Day: Double
  index, a_price_change_against_the_previous_day = koscom_mdcsrealtime_equityderivatives_exture_v2_021.a_price_change_against_the_previous_day.dissect(buffer, index, packet, parent)

  -- Trading Price: Double
  index, trading_price = koscom_mdcsrealtime_equityderivatives_exture_v2_021.trading_price.dissect(buffer, index, packet, parent)

  -- Opening Price: Double
  index, opening_price = koscom_mdcsrealtime_equityderivatives_exture_v2_021.opening_price.dissect(buffer, index, packet, parent)

  -- Todays High: Double
  index, todays_high = koscom_mdcsrealtime_equityderivatives_exture_v2_021.todays_high.dissect(buffer, index, packet, parent)

  -- Todays Low: Double
  index, todays_low = koscom_mdcsrealtime_equityderivatives_exture_v2_021.todays_low.dissect(buffer, index, packet, parent)

  -- Closing Price Type Code: String
  index, closing_price_type_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.closing_price_type_code.dissect(buffer, index, packet, parent)

  -- Accumulated Trading Volume: Long
  index, accumulated_trading_volume = koscom_mdcsrealtime_equityderivatives_exture_v2_021.accumulated_trading_volume.dissect(buffer, index, packet, parent)

  -- Accumulated Trading Value: FLOAT128
  index, accumulated_trading_value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.accumulated_trading_value.dissect(buffer, index, packet, parent)

  -- Trading Halt: String
  index, trading_halt = koscom_mdcsrealtime_equityderivatives_exture_v2_021.trading_halt.dissect(buffer, index, packet, parent)

  -- The Best Ask: Double
  index, the_best_ask = koscom_mdcsrealtime_equityderivatives_exture_v2_021.the_best_ask.dissect(buffer, index, packet, parent)

  -- The Best Bid: Double
  index, the_best_bid = koscom_mdcsrealtime_equityderivatives_exture_v2_021.the_best_bid.dissect(buffer, index, packet, parent)

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Equity Derivatives Underlying Snapshot Kosdaq Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.equity_derivatives_underlying_snapshot_kosdaq_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.equity_derivatives_underlying_snapshot_kosdaq_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_equityderivatives_exture_v2_021.equity_derivatives_underlying_snapshot_kosdaq_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.equity_derivatives_underlying_snapshot_kosdaq_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_equityderivatives_exture_v2_021.equity_derivatives_underlying_snapshot_kosdaq_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Equity Derivatives Underlying Snapshot Kospi Message: Equity Derivatives Underlying Asset
-- Snapshot for KOSPI underlying. Periodic snapshot of underlying-asset state for equity-derivatives
-- reference.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.equity_derivatives_underlying_snapshot_kospi_message = {}

-- Size: Equity Derivatives Underlying Snapshot Kospi Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.equity_derivatives_underlying_snapshot_kospi_message.size =
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.board_id.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.session_id.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.isin_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.price_change_against_previous_day.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.a_price_change_against_the_previous_day.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.trading_price.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.opening_price.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.todays_high.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.todays_low.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.closing_price_type_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.accumulated_trading_volume.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.accumulated_trading_value.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.trading_halt.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.the_best_ask.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.the_best_bid.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.size

-- Display: Equity Derivatives Underlying Snapshot Kospi Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.equity_derivatives_underlying_snapshot_kospi_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Equity Derivatives Underlying Snapshot Kospi Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.equity_derivatives_underlying_snapshot_kospi_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Board Id: String
  index, board_id = koscom_mdcsrealtime_equityderivatives_exture_v2_021.board_id.dissect(buffer, index, packet, parent)

  -- Session Id: String
  index, session_id = koscom_mdcsrealtime_equityderivatives_exture_v2_021.session_id.dissect(buffer, index, packet, parent)

  -- Isin Code: String
  index, isin_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.isin_code.dissect(buffer, index, packet, parent)

  -- Price Change Against Previous Day: String
  index, price_change_against_previous_day = koscom_mdcsrealtime_equityderivatives_exture_v2_021.price_change_against_previous_day.dissect(buffer, index, packet, parent)

  -- A Price Change Against The Previous Day: Double
  index, a_price_change_against_the_previous_day = koscom_mdcsrealtime_equityderivatives_exture_v2_021.a_price_change_against_the_previous_day.dissect(buffer, index, packet, parent)

  -- Trading Price: Double
  index, trading_price = koscom_mdcsrealtime_equityderivatives_exture_v2_021.trading_price.dissect(buffer, index, packet, parent)

  -- Opening Price: Double
  index, opening_price = koscom_mdcsrealtime_equityderivatives_exture_v2_021.opening_price.dissect(buffer, index, packet, parent)

  -- Todays High: Double
  index, todays_high = koscom_mdcsrealtime_equityderivatives_exture_v2_021.todays_high.dissect(buffer, index, packet, parent)

  -- Todays Low: Double
  index, todays_low = koscom_mdcsrealtime_equityderivatives_exture_v2_021.todays_low.dissect(buffer, index, packet, parent)

  -- Closing Price Type Code: String
  index, closing_price_type_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.closing_price_type_code.dissect(buffer, index, packet, parent)

  -- Accumulated Trading Volume: Long
  index, accumulated_trading_volume = koscom_mdcsrealtime_equityderivatives_exture_v2_021.accumulated_trading_volume.dissect(buffer, index, packet, parent)

  -- Accumulated Trading Value: FLOAT128
  index, accumulated_trading_value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.accumulated_trading_value.dissect(buffer, index, packet, parent)

  -- Trading Halt: String
  index, trading_halt = koscom_mdcsrealtime_equityderivatives_exture_v2_021.trading_halt.dissect(buffer, index, packet, parent)

  -- The Best Ask: Double
  index, the_best_ask = koscom_mdcsrealtime_equityderivatives_exture_v2_021.the_best_ask.dissect(buffer, index, packet, parent)

  -- The Best Bid: Double
  index, the_best_bid = koscom_mdcsrealtime_equityderivatives_exture_v2_021.the_best_bid.dissect(buffer, index, packet, parent)

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Equity Derivatives Underlying Snapshot Kospi Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.equity_derivatives_underlying_snapshot_kospi_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.equity_derivatives_underlying_snapshot_kospi_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_equityderivatives_exture_v2_021.equity_derivatives_underlying_snapshot_kospi_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.equity_derivatives_underlying_snapshot_kospi_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_equityderivatives_exture_v2_021.equity_derivatives_underlying_snapshot_kospi_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Bond Index Krx Message: KRX Aggregate Bond Index (AA- or higher) end-of-day index data. Reports
-- clean-price, total-earnings, market-price, and re-investment indices, their weighted variants,
-- integrity-index weights, average duration, convexity, yield, coupon, remaining maturity, spread,
-- market capitalization, and accumulated cash flows for one Bond Index ID.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_index_krx_message = {}

-- Size: Bond Index Krx Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_index_krx_message.size =
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.message_sequence_number.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.calculating_date.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_id.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.clean_price_index_krx.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.total_earnings_index.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_price_index_krx.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.zero_reinvestment_index_krx.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.call_reinvestment_index_krx.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.clean_price_index_weight.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.total_earnings_index_weight.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_price_index_weight.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.zero_re_investment_index_weight.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.call_re_investment_index_weight.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.weight_of_clean_index_value_for_integrity_index_weight.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.weight_of_sum_index_value_for_integrity_index_weight.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.weight_of_zero_re_investment_index_value_for_integrity_index_weight.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.weight_of_call_re_investment_index_value_for_integrity_index_weight.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_duration.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_convexity.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_yld.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_coupon_price.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_remaining_maturity_price.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_current_yield.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_spread_sign.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_spread.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_number_of_securities.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.issued_amount.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.issued_amount_weight.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_market_capitalization.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_capitalization_weight.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.accumulated_cash.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.cash_inflow.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.reinvest_call_cash.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.size

-- Display: Bond Index Krx Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_index_krx_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Bond Index Krx Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_index_krx_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Sequence Number: Int
  index, message_sequence_number = koscom_mdcsrealtime_equityderivatives_exture_v2_021.message_sequence_number.dissect(buffer, index, packet, parent)

  -- Calculating Date: String
  index, calculating_date = koscom_mdcsrealtime_equityderivatives_exture_v2_021.calculating_date.dissect(buffer, index, packet, parent)

  -- Index Id: String
  index, index_id = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_id.dissect(buffer, index, packet, parent)

  -- Clean Price Index Krx: FLOAT128
  index, clean_price_index_krx = koscom_mdcsrealtime_equityderivatives_exture_v2_021.clean_price_index_krx.dissect(buffer, index, packet, parent)

  -- Total Earnings Index: FLOAT128
  index, total_earnings_index = koscom_mdcsrealtime_equityderivatives_exture_v2_021.total_earnings_index.dissect(buffer, index, packet, parent)

  -- Market Price Index Krx: FLOAT128
  index, market_price_index_krx = koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_price_index_krx.dissect(buffer, index, packet, parent)

  -- Zero Re-Investment Index Krx: FLOAT128
  index, zero_reinvestment_index_krx = koscom_mdcsrealtime_equityderivatives_exture_v2_021.zero_reinvestment_index_krx.dissect(buffer, index, packet, parent)

  -- Call Re-Investment Index Krx: FLOAT128
  index, call_reinvestment_index_krx = koscom_mdcsrealtime_equityderivatives_exture_v2_021.call_reinvestment_index_krx.dissect(buffer, index, packet, parent)

  -- Clean Price Index Weight: FLOAT128
  index, clean_price_index_weight = koscom_mdcsrealtime_equityderivatives_exture_v2_021.clean_price_index_weight.dissect(buffer, index, packet, parent)

  -- Total Earnings Index Weight: FLOAT128
  index, total_earnings_index_weight = koscom_mdcsrealtime_equityderivatives_exture_v2_021.total_earnings_index_weight.dissect(buffer, index, packet, parent)

  -- Market Price Index Weight: FLOAT128
  index, market_price_index_weight = koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_price_index_weight.dissect(buffer, index, packet, parent)

  -- Zero Re Investment Index Weight: FLOAT128
  index, zero_re_investment_index_weight = koscom_mdcsrealtime_equityderivatives_exture_v2_021.zero_re_investment_index_weight.dissect(buffer, index, packet, parent)

  -- Call Re Investment Index Weight: FLOAT128
  index, call_re_investment_index_weight = koscom_mdcsrealtime_equityderivatives_exture_v2_021.call_re_investment_index_weight.dissect(buffer, index, packet, parent)

  -- Weight Of Clean Index Value For Integrity Index Weight: FLOAT128
  index, weight_of_clean_index_value_for_integrity_index_weight = koscom_mdcsrealtime_equityderivatives_exture_v2_021.weight_of_clean_index_value_for_integrity_index_weight.dissect(buffer, index, packet, parent)

  -- Weight Of Sum Index Value For Integrity Index Weight: FLOAT128
  index, weight_of_sum_index_value_for_integrity_index_weight = koscom_mdcsrealtime_equityderivatives_exture_v2_021.weight_of_sum_index_value_for_integrity_index_weight.dissect(buffer, index, packet, parent)

  -- Weight Of Zero Re Investment Index Value For Integrity Index Weight: FLOAT128
  index, weight_of_zero_re_investment_index_value_for_integrity_index_weight = koscom_mdcsrealtime_equityderivatives_exture_v2_021.weight_of_zero_re_investment_index_value_for_integrity_index_weight.dissect(buffer, index, packet, parent)

  -- Weight Of Call Re Investment Index Value For Integrity Index Weight: FLOAT128
  index, weight_of_call_re_investment_index_value_for_integrity_index_weight = koscom_mdcsrealtime_equityderivatives_exture_v2_021.weight_of_call_re_investment_index_value_for_integrity_index_weight.dissect(buffer, index, packet, parent)

  -- Average Duration: FLOAT128
  index, average_duration = koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_duration.dissect(buffer, index, packet, parent)

  -- Average Convexity: FLOAT128
  index, average_convexity = koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_convexity.dissect(buffer, index, packet, parent)

  -- Average Yld: FLOAT128
  index, average_yld = koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_yld.dissect(buffer, index, packet, parent)

  -- Average Coupon Price: FLOAT128
  index, average_coupon_price = koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_coupon_price.dissect(buffer, index, packet, parent)

  -- Average Remaining Maturity Price: FLOAT128
  index, average_remaining_maturity_price = koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_remaining_maturity_price.dissect(buffer, index, packet, parent)

  -- Average Current Yield: FLOAT128
  index, average_current_yield = koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_current_yield.dissect(buffer, index, packet, parent)

  -- Average Spread Sign: String
  index, average_spread_sign = koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_spread_sign.dissect(buffer, index, packet, parent)

  -- Average Spread: FLOAT128
  index, average_spread = koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_spread.dissect(buffer, index, packet, parent)

  -- Index Number Of Securities: Int
  index, index_number_of_securities = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_number_of_securities.dissect(buffer, index, packet, parent)

  -- Issued Amount: Long
  index, issued_amount = koscom_mdcsrealtime_equityderivatives_exture_v2_021.issued_amount.dissect(buffer, index, packet, parent)

  -- Issued Amount Weight: FLOAT128
  index, issued_amount_weight = koscom_mdcsrealtime_equityderivatives_exture_v2_021.issued_amount_weight.dissect(buffer, index, packet, parent)

  -- Index Market Capitalization: Long
  index, index_market_capitalization = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_market_capitalization.dissect(buffer, index, packet, parent)

  -- Market Capitalization Weight: FLOAT128
  index, market_capitalization_weight = koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_capitalization_weight.dissect(buffer, index, packet, parent)

  -- Accumulated Cash: FLOAT128
  index, accumulated_cash = koscom_mdcsrealtime_equityderivatives_exture_v2_021.accumulated_cash.dissect(buffer, index, packet, parent)

  -- Cash Inflow: FLOAT128
  index, cash_inflow = koscom_mdcsrealtime_equityderivatives_exture_v2_021.cash_inflow.dissect(buffer, index, packet, parent)

  -- Reinvest Call Cash: FLOAT128
  index, reinvest_call_cash = koscom_mdcsrealtime_equityderivatives_exture_v2_021.reinvest_call_cash.dissect(buffer, index, packet, parent)

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Bond Index Krx Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_index_krx_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.bond_index_krx_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_index_krx_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_index_krx_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_index_krx_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Bond Ktb Index Term Structure Message: Bond KTB Index TermStructure. One record per ISIN
-- constituent of a KTB Index showing its basis price, clean price, YTM, and the Index Constituent
-- flag.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_ktb_index_term_structure_message = {}

-- Size: Bond Ktb Index Term Structure Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_ktb_index_term_structure_message.size =
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_index_id.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.base_date.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.base_time.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.isin_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.basis_price.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.clean_price.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_ytm.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_constituent.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.size

-- Display: Bond Ktb Index Term Structure Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_ktb_index_term_structure_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Bond Ktb Index Term Structure Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_ktb_index_term_structure_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Bond Index Id: String
  index, bond_index_id = koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_index_id.dissect(buffer, index, packet, parent)

  -- Base Date: String
  index, base_date = koscom_mdcsrealtime_equityderivatives_exture_v2_021.base_date.dissect(buffer, index, packet, parent)

  -- Base Time: String
  index, base_time = koscom_mdcsrealtime_equityderivatives_exture_v2_021.base_time.dissect(buffer, index, packet, parent)

  -- Isin Code: String
  index, isin_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.isin_code.dissect(buffer, index, packet, parent)

  -- Basis Price: Double
  index, basis_price = koscom_mdcsrealtime_equityderivatives_exture_v2_021.basis_price.dissect(buffer, index, packet, parent)

  -- Clean Price: Double
  index, clean_price = koscom_mdcsrealtime_equityderivatives_exture_v2_021.clean_price.dissect(buffer, index, packet, parent)

  -- Average Ytm: Double
  index, average_ytm = koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_ytm.dissect(buffer, index, packet, parent)

  -- Index Constituent: String
  index, index_constituent = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_constituent.dissect(buffer, index, packet, parent)

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Bond Ktb Index Term Structure Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_ktb_index_term_structure_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.bond_ktb_index_term_structure_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_ktb_index_term_structure_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_ktb_index_term_structure_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_ktb_index_term_structure_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Bond Ktb Index Message: Bond KTB Index intraday calculation. Reports total profit, clean price,
-- market price, call and zero re-investment indices, futures basis price, duration, convexity, and
-- YTM for one KTB-based Bond Index ID.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_ktb_index_message = {}

-- Size: Bond Ktb Index Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_ktb_index_message.size =
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_index_id.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.base_date.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.base_time.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.total_profit_index.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.clean_price_index_ktb.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_price_index_ktb.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.call_reinvestment_index_ktb.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.zero_reinvestment_index_ktb.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.futures_basis_price.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.duration.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.convexity.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_ytm.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_forward_ytm.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.size

-- Display: Bond Ktb Index Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_ktb_index_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Bond Ktb Index Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_ktb_index_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Bond Index Id: String
  index, bond_index_id = koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_index_id.dissect(buffer, index, packet, parent)

  -- Base Date: String
  index, base_date = koscom_mdcsrealtime_equityderivatives_exture_v2_021.base_date.dissect(buffer, index, packet, parent)

  -- Base Time: String
  index, base_time = koscom_mdcsrealtime_equityderivatives_exture_v2_021.base_time.dissect(buffer, index, packet, parent)

  -- Total Profit Index: Double
  index, total_profit_index = koscom_mdcsrealtime_equityderivatives_exture_v2_021.total_profit_index.dissect(buffer, index, packet, parent)

  -- Clean Price Index Ktb: Double
  index, clean_price_index_ktb = koscom_mdcsrealtime_equityderivatives_exture_v2_021.clean_price_index_ktb.dissect(buffer, index, packet, parent)

  -- Market Price Index Ktb: Double
  index, market_price_index_ktb = koscom_mdcsrealtime_equityderivatives_exture_v2_021.market_price_index_ktb.dissect(buffer, index, packet, parent)

  -- Call Re-Investment Index Ktb: Double
  index, call_reinvestment_index_ktb = koscom_mdcsrealtime_equityderivatives_exture_v2_021.call_reinvestment_index_ktb.dissect(buffer, index, packet, parent)

  -- Zero Re-Investment Index Ktb: Double
  index, zero_reinvestment_index_ktb = koscom_mdcsrealtime_equityderivatives_exture_v2_021.zero_reinvestment_index_ktb.dissect(buffer, index, packet, parent)

  -- Futures Basis Price: Double
  index, futures_basis_price = koscom_mdcsrealtime_equityderivatives_exture_v2_021.futures_basis_price.dissect(buffer, index, packet, parent)

  -- Duration: Double
  index, duration = koscom_mdcsrealtime_equityderivatives_exture_v2_021.duration.dissect(buffer, index, packet, parent)

  -- Convexity: Double
  index, convexity = koscom_mdcsrealtime_equityderivatives_exture_v2_021.convexity.dissect(buffer, index, packet, parent)

  -- Average Ytm: Double
  index, average_ytm = koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_ytm.dissect(buffer, index, packet, parent)

  -- Average Forward Ytm: Double
  index, average_forward_ytm = koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_forward_ytm.dissect(buffer, index, packet, parent)

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Bond Ktb Index Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_ktb_index_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.bond_ktb_index_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_ktb_index_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_ktb_index_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_ktb_index_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Bond Prime Index Message: Bond Prime Index intraday calculation. Reports clean and total-earnings
-- index values plus their weighted variants and average duration / convexity / yield for one Group
-- Code and Maturity Code pair.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_prime_index_message = {}

-- Size: Bond Prime Index Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_prime_index_message.size =
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.calculating_date.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.calculating_time.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.group_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.maturity_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.clean_price_index_krx.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.total_earnings_index.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.clean_price_index_weight.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.total_earnings_index_weight.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.weight_of_clean_index_value_for_integrity_index_weight.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.weight_of_sum_index_value_for_integrity_index_weight.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_duration.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_convexity.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_yld.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.transmission_time.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.size

-- Display: Bond Prime Index Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_prime_index_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Bond Prime Index Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_prime_index_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Calculating Date: String
  index, calculating_date = koscom_mdcsrealtime_equityderivatives_exture_v2_021.calculating_date.dissect(buffer, index, packet, parent)

  -- Calculating Time: String
  index, calculating_time = koscom_mdcsrealtime_equityderivatives_exture_v2_021.calculating_time.dissect(buffer, index, packet, parent)

  -- Group Code: String
  index, group_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.group_code.dissect(buffer, index, packet, parent)

  -- Maturity Code: String
  index, maturity_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.maturity_code.dissect(buffer, index, packet, parent)

  -- Clean Price Index Krx: FLOAT128
  index, clean_price_index_krx = koscom_mdcsrealtime_equityderivatives_exture_v2_021.clean_price_index_krx.dissect(buffer, index, packet, parent)

  -- Total Earnings Index: FLOAT128
  index, total_earnings_index = koscom_mdcsrealtime_equityderivatives_exture_v2_021.total_earnings_index.dissect(buffer, index, packet, parent)

  -- Clean Price Index Weight: FLOAT128
  index, clean_price_index_weight = koscom_mdcsrealtime_equityderivatives_exture_v2_021.clean_price_index_weight.dissect(buffer, index, packet, parent)

  -- Total Earnings Index Weight: FLOAT128
  index, total_earnings_index_weight = koscom_mdcsrealtime_equityderivatives_exture_v2_021.total_earnings_index_weight.dissect(buffer, index, packet, parent)

  -- Weight Of Clean Index Value For Integrity Index Weight: FLOAT128
  index, weight_of_clean_index_value_for_integrity_index_weight = koscom_mdcsrealtime_equityderivatives_exture_v2_021.weight_of_clean_index_value_for_integrity_index_weight.dissect(buffer, index, packet, parent)

  -- Weight Of Sum Index Value For Integrity Index Weight: FLOAT128
  index, weight_of_sum_index_value_for_integrity_index_weight = koscom_mdcsrealtime_equityderivatives_exture_v2_021.weight_of_sum_index_value_for_integrity_index_weight.dissect(buffer, index, packet, parent)

  -- Average Duration: FLOAT128
  index, average_duration = koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_duration.dissect(buffer, index, packet, parent)

  -- Average Convexity: FLOAT128
  index, average_convexity = koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_convexity.dissect(buffer, index, packet, parent)

  -- Average Yld: FLOAT128
  index, average_yld = koscom_mdcsrealtime_equityderivatives_exture_v2_021.average_yld.dissect(buffer, index, packet, parent)

  -- Transmission Time: String
  index, transmission_time = koscom_mdcsrealtime_equityderivatives_exture_v2_021.transmission_time.dissect(buffer, index, packet, parent)

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Bond Prime Index Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_prime_index_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.bond_prime_index_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_prime_index_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_prime_index_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_prime_index_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Global Index Message: Global Index real-time message. Reports the current value of a foreign
-- index referenced by KRX (e.g. Korea-Taiwan IT Premier, Korea-China Index) in the index's native
-- currency.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.global_index_message = {}

-- Size: Global Index Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.global_index_message.size =
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_id.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.isin_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.business_date.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.calculation_time.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.index.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_change_sign_against_the_previous_day.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_change_against_the_previous_day.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.currency_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.filler_4.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.size

-- Display: Global Index Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.global_index_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Global Index Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.global_index_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Index Id: String
  index, index_id = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_id.dissect(buffer, index, packet, parent)

  -- Isin Code: String
  index, isin_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.isin_code.dissect(buffer, index, packet, parent)

  -- Business Date: String
  index, business_date = koscom_mdcsrealtime_equityderivatives_exture_v2_021.business_date.dissect(buffer, index, packet, parent)

  -- Calculation Time: String
  index, calculation_time = koscom_mdcsrealtime_equityderivatives_exture_v2_021.calculation_time.dissect(buffer, index, packet, parent)

  -- Index: Double
  index, index = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index.dissect(buffer, index, packet, parent)

  -- Index Change Sign Against The Previous Day: String
  index, index_change_sign_against_the_previous_day = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_change_sign_against_the_previous_day.dissect(buffer, index, packet, parent)

  -- Index Change Against The Previous Day: Double
  index, index_change_against_the_previous_day = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_change_against_the_previous_day.dissect(buffer, index, packet, parent)

  -- Currency Code: String
  index, currency_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.currency_code.dissect(buffer, index, packet, parent)

  -- Filler 4: String
  if show.padding then
    index, filler_4 = koscom_mdcsrealtime_equityderivatives_exture_v2_021.filler_4.dissect(buffer, index, packet, parent)
  else
    index = index + koscom_mdcsrealtime_equityderivatives_exture_v2_021.filler_4.size
  end

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Global Index Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.global_index_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.global_index_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_equityderivatives_exture_v2_021.global_index_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.global_index_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_equityderivatives_exture_v2_021.global_index_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Krx Estimated Index Message: Krx Estimated Index real-time message. Reports the estimated index
-- value during the pre-opening simultaneous-trading window or during regular session estimation.
-- Identical field layout to the Krx Index Message.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_estimated_index_message = {}

-- Size: Krx Estimated Index Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_estimated_index_message.size =
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_id.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.isin_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.calculation_time.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.index.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_change_sign_against_the_previous_day.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_change_against_the_previous_day.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.accumulated_trading_volume.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_accumulated_trading_value.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.filler_4.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.size

-- Display: Krx Estimated Index Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_estimated_index_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Krx Estimated Index Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_estimated_index_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Index Id: String
  index, index_id = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_id.dissect(buffer, index, packet, parent)

  -- Isin Code: String
  index, isin_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.isin_code.dissect(buffer, index, packet, parent)

  -- Calculation Time: String
  index, calculation_time = koscom_mdcsrealtime_equityderivatives_exture_v2_021.calculation_time.dissect(buffer, index, packet, parent)

  -- Index: Double
  index, index = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index.dissect(buffer, index, packet, parent)

  -- Index Change Sign Against The Previous Day: String
  index, index_change_sign_against_the_previous_day = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_change_sign_against_the_previous_day.dissect(buffer, index, packet, parent)

  -- Index Change Against The Previous Day: Double
  index, index_change_against_the_previous_day = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_change_against_the_previous_day.dissect(buffer, index, packet, parent)

  -- Accumulated Trading Volume: Long
  index, accumulated_trading_volume = koscom_mdcsrealtime_equityderivatives_exture_v2_021.accumulated_trading_volume.dissect(buffer, index, packet, parent)

  -- Index Accumulated Trading Value: Long
  index, index_accumulated_trading_value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_accumulated_trading_value.dissect(buffer, index, packet, parent)

  -- Filler 4: String
  if show.padding then
    index, filler_4 = koscom_mdcsrealtime_equityderivatives_exture_v2_021.filler_4.dissect(buffer, index, packet, parent)
  else
    index = index + koscom_mdcsrealtime_equityderivatives_exture_v2_021.filler_4.size
  end

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Krx Estimated Index Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_estimated_index_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.krx_estimated_index_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_estimated_index_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_estimated_index_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_estimated_index_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Krx Index Message: Krx Index real-time message. Reports current index value, change against
-- previous day, accumulated trading volume, and accumulated trading value for one index. The Index
-- ID field identifies which index group (KRX Index Group 1/2/3, Sector A/B, Gold Spot, or Equity
-- Derivatives) this record belongs to.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_index_message = {}

-- Size: Krx Index Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_index_message.size =
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_id.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.isin_code.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.calculation_time.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.index.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_change_sign_against_the_previous_day.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_change_against_the_previous_day.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.accumulated_trading_volume.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_accumulated_trading_value.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.filler_4.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.size

-- Display: Krx Index Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_index_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Krx Index Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_index_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Index Id: String
  index, index_id = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_id.dissect(buffer, index, packet, parent)

  -- Isin Code: String
  index, isin_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.isin_code.dissect(buffer, index, packet, parent)

  -- Calculation Time: String
  index, calculation_time = koscom_mdcsrealtime_equityderivatives_exture_v2_021.calculation_time.dissect(buffer, index, packet, parent)

  -- Index: Double
  index, index = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index.dissect(buffer, index, packet, parent)

  -- Index Change Sign Against The Previous Day: String
  index, index_change_sign_against_the_previous_day = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_change_sign_against_the_previous_day.dissect(buffer, index, packet, parent)

  -- Index Change Against The Previous Day: Double
  index, index_change_against_the_previous_day = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_change_against_the_previous_day.dissect(buffer, index, packet, parent)

  -- Accumulated Trading Volume: Long
  index, accumulated_trading_volume = koscom_mdcsrealtime_equityderivatives_exture_v2_021.accumulated_trading_volume.dissect(buffer, index, packet, parent)

  -- Index Accumulated Trading Value: Long
  index, index_accumulated_trading_value = koscom_mdcsrealtime_equityderivatives_exture_v2_021.index_accumulated_trading_value.dissect(buffer, index, packet, parent)

  -- Filler 4: String
  if show.padding then
    index, filler_4 = koscom_mdcsrealtime_equityderivatives_exture_v2_021.filler_4.dissect(buffer, index, packet, parent)
  else
    index = index + koscom_mdcsrealtime_equityderivatives_exture_v2_021.filler_4.size
  end

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Krx Index Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_index_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.krx_index_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_index_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_index_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_index_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Polling Data Message: Polling data transmitted at one-minute intervals on every market data feed.
-- Carries Current Time as a heartbeat.

koscom_mdcsrealtime_equityderivatives_exture_v2_021.polling_data_message = {}

-- Size: Polling Data Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.polling_data_message.size =
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.current_time.size + 
  koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.size

-- Display: Polling Data Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.polling_data_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Polling Data Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.polling_data_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Current Time: String
  index, current_time = koscom_mdcsrealtime_equityderivatives_exture_v2_021.current_time.dissect(buffer, index, packet, parent)

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_equityderivatives_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Polling Data Message
koscom_mdcsrealtime_equityderivatives_exture_v2_021.polling_data_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.fields.polling_data_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_equityderivatives_exture_v2_021.polling_data_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_equityderivatives_exture_v2_021.polling_data_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_equityderivatives_exture_v2_021.polling_data_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Payload: Branch

koscom_mdcsrealtime_equityderivatives_exture_v2_021.payload = {}

-- Dispatch: Payload
koscom_mdcsrealtime_equityderivatives_exture_v2_021.payload.dispatch = {
  ["I2000"] = koscom_mdcsrealtime_equityderivatives_exture_v2_021.polling_data_message.dissect,
  ["IA000"] = koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_index_message.dissect,
  ["IB000"] = koscom_mdcsrealtime_equityderivatives_exture_v2_021.krx_estimated_index_message.dissect,
  ["J2000"] = koscom_mdcsrealtime_equityderivatives_exture_v2_021.global_index_message.dissect,
  ["J4000"] = koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_prime_index_message.dissect,
  ["K1000"] = koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_ktb_index_message.dissect,
  ["K8000"] = koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_ktb_index_term_structure_message.dissect,
  ["IG000"] = koscom_mdcsrealtime_equityderivatives_exture_v2_021.bond_index_krx_message.dissect,
  ["B201S"] = koscom_mdcsrealtime_equityderivatives_exture_v2_021.equity_derivatives_underlying_snapshot_kospi_message.dissect,
  ["B201Q"] = koscom_mdcsrealtime_equityderivatives_exture_v2_021.equity_derivatives_underlying_snapshot_kosdaq_message.dissect,
  ["B203S"] = koscom_mdcsrealtime_equityderivatives_exture_v2_021.equity_derivatives_underlying_snapshot_kospi_mm_lp_included_message.dissect,
  ["A001S"] = koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_equities_batch_data_message.dissect,
  ["A002S"] = koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_equities_batch_data_message.dissect,
  ["A003S"] = koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_equities_batch_data_message.dissect,
  ["A004S"] = koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_equities_batch_data_message.dissect,
  ["A005S"] = koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_equities_batch_data_message.dissect,
  ["A001Q"] = koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_equities_batch_data_message.dissect,
  ["A001X"] = koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_equities_batch_data_message.dissect,
  ["I501S"] = koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_closing_date_message.dissect,
  ["I501Q"] = koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_closing_date_message.dissect,
  ["I501X"] = koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_closing_date_message.dissect,
  ["I701S"] = koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_mm_lp_information_message.dissect,
  ["I702S"] = koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_mm_lp_information_message.dissect,
  ["I703S"] = koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_mm_lp_information_message.dissect,
  ["I704S"] = koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_mm_lp_information_message.dissect,
  ["I705S"] = koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_mm_lp_information_message.dissect,
  ["I701Q"] = koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_mm_lp_information_message.dissect,
  ["I701X"] = koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_mm_lp_information_message.dissect,
  ["M900S"] = koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_member_information_message.dissect,
  ["M900Q"] = koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_member_information_message.dissect,
  ["M900X"] = koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_member_information_message.dissect,
  ["A901S"] = koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_treasury_stocks_batch_message.dissect,
  ["A901Q"] = koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_treasury_stocks_batch_message.dissect,
  ["A901X"] = koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_treasury_stocks_batch_message.dissect,
  ["CA01S"] = koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_equity_index_indicator_message.dissect,
  ["CA01Q"] = koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_equity_index_indicator_message.dissect,
  ["P200S"] = koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_dividend_yield_per_industry_message.dissect,
  ["P200Q"] = koscom_mdcsrealtime_equityderivatives_exture_v2_021.securities_dividend_yield_per_industry_message.dissect,
  ["A001B"] = koscom_mdcsrealtime_equityderivatives_exture_v2_021.bonds_batch_data_message.dissect,
  ["A001R"] = koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_batch_data_message.dissect,
  ["I601S"] = koscom_mdcsrealtime_equityderivatives_exture_v2_021.issue_event_message.dissect,
  ["I602S"] = koscom_mdcsrealtime_equityderivatives_exture_v2_021.issue_event_message.dissect,
  ["I603S"] = koscom_mdcsrealtime_equityderivatives_exture_v2_021.issue_event_message.dissect,
  ["I604S"] = koscom_mdcsrealtime_equityderivatives_exture_v2_021.issue_event_message.dissect,
  ["I605S"] = koscom_mdcsrealtime_equityderivatives_exture_v2_021.issue_event_message.dissect,
  ["I601Q"] = koscom_mdcsrealtime_equityderivatives_exture_v2_021.issue_event_message.dissect,
  ["I601X"] = koscom_mdcsrealtime_equityderivatives_exture_v2_021.issue_event_message.dissect,
  ["I601B"] = koscom_mdcsrealtime_equityderivatives_exture_v2_021.issue_event_message.dissect,
  ["I601M"] = koscom_mdcsrealtime_equityderivatives_exture_v2_021.issue_event_message.dissect,
  ["I601K"] = koscom_mdcsrealtime_equityderivatives_exture_v2_021.issue_event_message.dissect,
  ["I601R"] = koscom_mdcsrealtime_equityderivatives_exture_v2_021.issue_event_message.dissect,
  ["F901B"] = koscom_mdcsrealtime_equityderivatives_exture_v2_021.corporate_bonds_reference_message.dissect,
  ["F901M"] = koscom_mdcsrealtime_equityderivatives_exture_v2_021.corporate_bonds_reference_message.dissect,
  ["BN01B"] = koscom_mdcsrealtime_equityderivatives_exture_v2_021.regular_bonds_installment_repayment_date_message.dissect,
  ["CB01R"] = koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_classification_data_message.dissect,
  ["S001R"] = koscom_mdcsrealtime_equityderivatives_exture_v2_021.repo_trade_availability_per_term_message.dissect,
  ["G300B"] = koscom_mdcsrealtime_equityderivatives_exture_v2_021.retail_bonds_type_code_message.dissect,
}

-- Dissect: Payload
koscom_mdcsrealtime_equityderivatives_exture_v2_021.payload.dissect = function(buffer, offset, packet, parent, tr_code)
  local dissect = koscom_mdcsrealtime_equityderivatives_exture_v2_021.payload.dispatch[tr_code]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Packet: Koscom MDCS Exture Udp Packet

koscom_mdcsrealtime_equityderivatives_exture_v2_021.packet = {}

-- Verify required size of Udp packet
koscom_mdcsrealtime_equityderivatives_exture_v2_021.packet.requiredsize = function(buffer)
  return buffer:len() >= koscom_mdcsrealtime_equityderivatives_exture_v2_021.tr_code.size
end

-- Dissect Packet
koscom_mdcsrealtime_equityderivatives_exture_v2_021.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Packet
  local end_of_payload = buffer:len()

  while index < end_of_payload do

    -- Tr Code: String
    index, tr_code = koscom_mdcsrealtime_equityderivatives_exture_v2_021.tr_code.dissect(buffer, index, packet, parent)

    -- Payload: Runtime Type with 26 branches
    index = koscom_mdcsrealtime_equityderivatives_exture_v2_021.payload.dissect(buffer, index, packet, parent, tr_code)
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.init()
end

-- Dissector for Koscom MdcsRealtime EquityDerivatives Exture 2.021
function omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021, buffer(), omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.description, "("..buffer:len().." Bytes)")
  return koscom_mdcsrealtime_equityderivatives_exture_v2_021.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Koscom MdcsRealtime EquityDerivatives Exture 2.021 (Udp)
local function omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not koscom_mdcsrealtime_equityderivatives_exture_v2_021.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021
  omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Koscom MdcsRealtime EquityDerivatives Exture 2.021
omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021:register_heuristic("udp", omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021_udp_heuristic)

-- Register Koscom MdcsRealtime EquityDerivatives Exture 2.021 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_koscom_mdcsrealtime_equityderivatives_exture_v2_021)
