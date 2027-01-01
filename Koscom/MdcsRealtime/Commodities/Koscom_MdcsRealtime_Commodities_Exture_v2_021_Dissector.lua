-----------------------------------------------------------------------
-- Koscom MdcsRealtime Commodities Exture v2.021 Lua Wireshark Dissector
--
-- Protocol:
--   Organization: Koscom Co., Ltd.
--   Version: 2.021
--   Publication: Monday, January 18, 2027
--   Model: Koscom.MdcsRealtime.Commodities.Exture.v2.021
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

-- Koscom MdcsRealtime Commodities Exture 2.021 Protocol
local omi_koscom_mdcsrealtime_commodities_exture_v2_021 = Proto("Omi.Koscom.MdcsRealtime.Commodities.Exture.v2.021", "Koscom MdcsRealtime Commodities Exture 2.021")

-- Protocol table
local koscom_mdcsrealtime_commodities_exture_v2_021 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Koscom MdcsRealtime Commodities Exture 2.021 Fields
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.a_designated_number_for_an_issue = ProtoField.new("A Designated Number For An Issue", "koscom.mdcsrealtime.commodities.exture.v2.021.adesignatednumberforanissue", ftypes.UINT24, nil, nil, nil, "A designated number for each issue on a daily basis - Market(Information Product) : KOSPI(Securities A, Securities C), KOSDAQ(Securities B), KONEX(Securities B), Derivatives(DRV A), Spot Gold(Commodit.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.a_representative_issue_to_calculate_base_price = ProtoField.new("A Representative Issue To Calculate Base Price", "koscom.mdcsrealtime.commodities.exture.v2.021.arepresentativeissuetocalculatebaseprice", ftypes.STRING, nil, nil, nil, "A Representative Issue to Calculate Base Price.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.abbreviated_issue_code = ProtoField.new("Abbreviated Issue Code", "koscom.mdcsrealtime.commodities.exture.v2.021.abbreviatedissuecode", ftypes.STRING, nil, nil, nil, "Abbreviated Issue Code.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.abbreviated_issue_name = ProtoField.new("Abbreviated Issue Name", "koscom.mdcsrealtime.commodities.exture.v2.021.abbreviatedissuename", ftypes.STRING, nil, nil, nil, "Abbreviated issue Name.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.abbreviated_issue_name_in_en = ProtoField.new("Abbreviated Issue Name In En", "koscom.mdcsrealtime.commodities.exture.v2.021.abbreviatedissuenameinen", ftypes.STRING, nil, nil, nil, "Abbreviated issue Name in EN.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.accumulated_cash = ProtoField.new("Accumulated Cash", "koscom.mdcsrealtime.commodities.exture.v2.021.accumulatedcash", ftypes.DOUBLE, nil, nil, nil, "Accumulated cash position (26 ASCII digits with 6 implied decimal places).")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.accumulated_trading_value_long = ProtoField.new("Accumulated Trading Value Long", "koscom.mdcsrealtime.commodities.exture.v2.021.accumulatedtradingvaluelong", ftypes.DOUBLE, nil, nil, nil, "Accumulated trading value Trading value=trading amount*trading price.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.accumulated_trading_value_short = ProtoField.new("Accumulated Trading Value Short", "koscom.mdcsrealtime.commodities.exture.v2.021.accumulatedtradingvalueshort", ftypes.UINT64, nil, nil, nil, "Accumulated trading value of the index constituents (12 ASCII digits). Unit: Million KRW.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.accumulated_trading_volume = ProtoField.new("Accumulated Trading Volume", "koscom.mdcsrealtime.commodities.exture.v2.021.accumulatedtradingvolume", ftypes.UINT64, nil, nil, nil, "Accumulated Trading Volume.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.allowance_offset_type_code = ProtoField.new("Allowance Offset Type Code", "koscom.mdcsrealtime.commodities.exture.v2.021.allowanceoffsettypecode", ftypes.STRING, nil, nil, nil, "Allowance Offset Type Code.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.an_issue_of_which_base_price_is_settled_with_a_todays_single_price = ProtoField.new("An Issue Of Which Base Price Is Settled With A Todays Single Price", "koscom.mdcsrealtime.commodities.exture.v2.021.anissueofwhichbasepriceissettledwithatodayssingleprice", ftypes.STRING, nil, nil, nil, "Y/N to an Issue of which base price is settled with a today's single price.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.appraisal_ratio_of_substitute_price = ProtoField.new("Appraisal Ratio Of Substitute Price", "koscom.mdcsrealtime.commodities.exture.v2.021.appraisalratioofsubstituteprice", ftypes.DOUBLE, nil, nil, nil, "Appraisal ratio of substitute price.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_1_price = ProtoField.new("Ask Level 1 Price", "koscom.mdcsrealtime.commodities.exture.v2.021.asklevel1price", ftypes.DOUBLE, nil, nil, nil, "The best ask.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_1_volume = ProtoField.new("Ask Level 1 Volume", "koscom.mdcsrealtime.commodities.exture.v2.021.asklevel1volume", ftypes.UINT64, nil, nil, nil, "The best ask volume.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_10_price = ProtoField.new("Ask Level 10 Price", "koscom.mdcsrealtime.commodities.exture.v2.021.asklevel10price", ftypes.DOUBLE, nil, nil, nil, "The tenth highest ask price.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_10_volume = ProtoField.new("Ask Level 10 Volume", "koscom.mdcsrealtime.commodities.exture.v2.021.asklevel10volume", ftypes.UINT64, nil, nil, nil, "The tenth highest ask volume.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_2_price = ProtoField.new("Ask Level 2 Price", "koscom.mdcsrealtime.commodities.exture.v2.021.asklevel2price", ftypes.DOUBLE, nil, nil, nil, "The second highest ask price.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_2_volume = ProtoField.new("Ask Level 2 Volume", "koscom.mdcsrealtime.commodities.exture.v2.021.asklevel2volume", ftypes.UINT64, nil, nil, nil, "The second highest ask volume.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_3_price = ProtoField.new("Ask Level 3 Price", "koscom.mdcsrealtime.commodities.exture.v2.021.asklevel3price", ftypes.DOUBLE, nil, nil, nil, "The third highest ask price.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_3_volume = ProtoField.new("Ask Level 3 Volume", "koscom.mdcsrealtime.commodities.exture.v2.021.asklevel3volume", ftypes.UINT64, nil, nil, nil, "The third highest ask volume.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_4_price = ProtoField.new("Ask Level 4 Price", "koscom.mdcsrealtime.commodities.exture.v2.021.asklevel4price", ftypes.DOUBLE, nil, nil, nil, "The fourth highest ask price.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_4_volume = ProtoField.new("Ask Level 4 Volume", "koscom.mdcsrealtime.commodities.exture.v2.021.asklevel4volume", ftypes.UINT64, nil, nil, nil, "The fourth highest ask volume.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_5_price = ProtoField.new("Ask Level 5 Price", "koscom.mdcsrealtime.commodities.exture.v2.021.asklevel5price", ftypes.DOUBLE, nil, nil, nil, "The fifth highest ask price.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_5_volume = ProtoField.new("Ask Level 5 Volume", "koscom.mdcsrealtime.commodities.exture.v2.021.asklevel5volume", ftypes.UINT64, nil, nil, nil, "The fifth highest ask volume.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_6_price = ProtoField.new("Ask Level 6 Price", "koscom.mdcsrealtime.commodities.exture.v2.021.asklevel6price", ftypes.DOUBLE, nil, nil, nil, "The sixth highest ask price.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_6_volume = ProtoField.new("Ask Level 6 Volume", "koscom.mdcsrealtime.commodities.exture.v2.021.asklevel6volume", ftypes.UINT64, nil, nil, nil, "The sixth highest ask volume.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_7_price = ProtoField.new("Ask Level 7 Price", "koscom.mdcsrealtime.commodities.exture.v2.021.asklevel7price", ftypes.DOUBLE, nil, nil, nil, "The seventh highest ask price.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_7_volume = ProtoField.new("Ask Level 7 Volume", "koscom.mdcsrealtime.commodities.exture.v2.021.asklevel7volume", ftypes.UINT64, nil, nil, nil, "The seventh highest ask volume.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_8_price = ProtoField.new("Ask Level 8 Price", "koscom.mdcsrealtime.commodities.exture.v2.021.asklevel8price", ftypes.DOUBLE, nil, nil, nil, "The eighth highest ask price.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_8_volume = ProtoField.new("Ask Level 8 Volume", "koscom.mdcsrealtime.commodities.exture.v2.021.asklevel8volume", ftypes.UINT64, nil, nil, nil, "The eighth highest ask volume.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_9_price = ProtoField.new("Ask Level 9 Price", "koscom.mdcsrealtime.commodities.exture.v2.021.asklevel9price", ftypes.DOUBLE, nil, nil, nil, "The ninth highest ask price.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_9_volume = ProtoField.new("Ask Level 9 Volume", "koscom.mdcsrealtime.commodities.exture.v2.021.asklevel9volume", ftypes.UINT64, nil, nil, nil, "The ninth highest ask volume.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_quote = ProtoField.new("Ask Quote", "koscom.mdcsrealtime.commodities.exture.v2.021.askquote", ftypes.DOUBLE, nil, nil, nil, "999999V999 ex) : \" 1209855\".")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.auction_bid_volume = ProtoField.new("Auction Bid Volume", "koscom.mdcsrealtime.commodities.exture.v2.021.auctionbidvolume", ftypes.UINT64, nil, nil, nil, "Auction_Bid Volume.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.auction_price = ProtoField.new("Auction Price", "koscom.mdcsrealtime.commodities.exture.v2.021.auctionprice", ftypes.DOUBLE, nil, nil, nil, "Auction Price.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.auction_volume = ProtoField.new("Auction Volume", "koscom.mdcsrealtime.commodities.exture.v2.021.auctionvolume", ftypes.UINT64, nil, nil, nil, "Auction Volume.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.average_convexity = ProtoField.new("Average Convexity", "koscom.mdcsrealtime.commodities.exture.v2.021.averageconvexity", ftypes.DOUBLE, nil, nil, nil, "Average convexity across the index constituents (16 ASCII digits with 6 implied decimal places).")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.average_coupon_price = ProtoField.new("Average Coupon Price", "koscom.mdcsrealtime.commodities.exture.v2.021.averagecouponprice", ftypes.DOUBLE, nil, nil, nil, "Average coupon price (16 ASCII digits with 6 implied decimal places).")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.average_current_yield = ProtoField.new("Average Current Yield", "koscom.mdcsrealtime.commodities.exture.v2.021.averagecurrentyield", ftypes.DOUBLE, nil, nil, nil, "Average current yield (16 ASCII digits with 6 implied decimal places).")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.average_duration = ProtoField.new("Average Duration", "koscom.mdcsrealtime.commodities.exture.v2.021.averageduration", ftypes.DOUBLE, nil, nil, nil, "Average duration across the index constituents (16 ASCII digits with 6 implied decimal places).")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.average_forward_ytm = ProtoField.new("Average Forward Ytm", "koscom.mdcsrealtime.commodities.exture.v2.021.averageforwardytm", ftypes.DOUBLE, nil, nil, nil, "Average forward yield to maturity (7 ASCII digits with 3 implied decimal places). Unit: percent.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.average_remaining_maturity_price = ProtoField.new("Average Remaining Maturity Price", "koscom.mdcsrealtime.commodities.exture.v2.021.averageremainingmaturityprice", ftypes.DOUBLE, nil, nil, nil, "Average remaining maturity (16 ASCII digits with 6 implied decimal places). Unit: year.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.average_spread = ProtoField.new("Average Spread", "koscom.mdcsrealtime.commodities.exture.v2.021.averagespread", ftypes.DOUBLE, nil, nil, nil, "Magnitude of the average spread (16 ASCII digits with 6 implied decimal places).")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.average_spread_sign = ProtoField.new("Average Spread Sign", "koscom.mdcsrealtime.commodities.exture.v2.021.averagespreadsign", ftypes.STRING, nil, nil, nil, "Sign of the average spread. '+' ascended, ' ' unchanged, '-' declined.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.average_yld = ProtoField.new("Average Yld", "koscom.mdcsrealtime.commodities.exture.v2.021.averageyld", ftypes.DOUBLE, nil, nil, nil, "Average yield across the index constituents (16 ASCII digits with 6 implied decimal places). Unit: percent.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.average_ytm = ProtoField.new("Average Ytm", "koscom.mdcsrealtime.commodities.exture.v2.021.averageytm", ftypes.DOUBLE, nil, nil, nil, "Average yield to maturity (7 ASCII digits with 3 implied decimal places). Unit: percent.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.base_date = ProtoField.new("Base Date", "koscom.mdcsrealtime.commodities.exture.v2.021.basedate", ftypes.STRING, nil, nil, nil, "Base date for the index calculation in YYYYMMDD format.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.base_price = ProtoField.new("Base Price", "koscom.mdcsrealtime.commodities.exture.v2.021.baseprice", ftypes.DOUBLE, nil, nil, nil, "A base price of a day. A base price to calculate a upper/lower price.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.base_time = ProtoField.new("Base Time", "koscom.mdcsrealtime.commodities.exture.v2.021.basetime", ftypes.STRING, nil, nil, nil, "Base time for the index calculation in HHMMSS format.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.basis_price = ProtoField.new("Basis Price", "koscom.mdcsrealtime.commodities.exture.v2.021.basisprice", ftypes.DOUBLE, nil, nil, nil, "Basis price of the constituent (10 ASCII digits with 2 implied decimal places).")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_1_price = ProtoField.new("Bid Level 1 Price", "koscom.mdcsrealtime.commodities.exture.v2.021.bidlevel1price", ftypes.DOUBLE, nil, nil, nil, "The best bid.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_1_volume = ProtoField.new("Bid Level 1 Volume", "koscom.mdcsrealtime.commodities.exture.v2.021.bidlevel1volume", ftypes.UINT64, nil, nil, nil, "The best bid volume.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_10_price = ProtoField.new("Bid Level 10 Price", "koscom.mdcsrealtime.commodities.exture.v2.021.bidlevel10price", ftypes.DOUBLE, nil, nil, nil, "The tenth lowest bid price.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_10_volume = ProtoField.new("Bid Level 10 Volume", "koscom.mdcsrealtime.commodities.exture.v2.021.bidlevel10volume", ftypes.UINT64, nil, nil, nil, "The tenth lowest bid volume.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_2_price = ProtoField.new("Bid Level 2 Price", "koscom.mdcsrealtime.commodities.exture.v2.021.bidlevel2price", ftypes.DOUBLE, nil, nil, nil, "The second lowest bid price.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_2_volume = ProtoField.new("Bid Level 2 Volume", "koscom.mdcsrealtime.commodities.exture.v2.021.bidlevel2volume", ftypes.UINT64, nil, nil, nil, "The second lowest bid volume.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_3_price = ProtoField.new("Bid Level 3 Price", "koscom.mdcsrealtime.commodities.exture.v2.021.bidlevel3price", ftypes.DOUBLE, nil, nil, nil, "The third lowest bid price.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_3_volume = ProtoField.new("Bid Level 3 Volume", "koscom.mdcsrealtime.commodities.exture.v2.021.bidlevel3volume", ftypes.UINT64, nil, nil, nil, "The third lowest bid volume.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_4_price = ProtoField.new("Bid Level 4 Price", "koscom.mdcsrealtime.commodities.exture.v2.021.bidlevel4price", ftypes.DOUBLE, nil, nil, nil, "The fourth lowest bid price.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_4_volume = ProtoField.new("Bid Level 4 Volume", "koscom.mdcsrealtime.commodities.exture.v2.021.bidlevel4volume", ftypes.UINT64, nil, nil, nil, "The fourth lowest bid volume.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_5_price = ProtoField.new("Bid Level 5 Price", "koscom.mdcsrealtime.commodities.exture.v2.021.bidlevel5price", ftypes.DOUBLE, nil, nil, nil, "The fifth lowest bid price.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_5_volume = ProtoField.new("Bid Level 5 Volume", "koscom.mdcsrealtime.commodities.exture.v2.021.bidlevel5volume", ftypes.UINT64, nil, nil, nil, "The fifth lowest bid volume.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_6_price = ProtoField.new("Bid Level 6 Price", "koscom.mdcsrealtime.commodities.exture.v2.021.bidlevel6price", ftypes.DOUBLE, nil, nil, nil, "The sixth lowest bid price.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_6_volume = ProtoField.new("Bid Level 6 Volume", "koscom.mdcsrealtime.commodities.exture.v2.021.bidlevel6volume", ftypes.UINT64, nil, nil, nil, "The sixth lowest bid volume.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_7_price = ProtoField.new("Bid Level 7 Price", "koscom.mdcsrealtime.commodities.exture.v2.021.bidlevel7price", ftypes.DOUBLE, nil, nil, nil, "The seventh lowest bid price.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_7_volume = ProtoField.new("Bid Level 7 Volume", "koscom.mdcsrealtime.commodities.exture.v2.021.bidlevel7volume", ftypes.UINT64, nil, nil, nil, "The seventh lowest bid volume.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_8_price = ProtoField.new("Bid Level 8 Price", "koscom.mdcsrealtime.commodities.exture.v2.021.bidlevel8price", ftypes.DOUBLE, nil, nil, nil, "The eighth lowest bid price.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_8_volume = ProtoField.new("Bid Level 8 Volume", "koscom.mdcsrealtime.commodities.exture.v2.021.bidlevel8volume", ftypes.UINT64, nil, nil, nil, "The eighth lowest bid volume.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_9_price = ProtoField.new("Bid Level 9 Price", "koscom.mdcsrealtime.commodities.exture.v2.021.bidlevel9price", ftypes.DOUBLE, nil, nil, nil, "The ninth lowest bid price.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_9_volume = ProtoField.new("Bid Level 9 Volume", "koscom.mdcsrealtime.commodities.exture.v2.021.bidlevel9volume", ftypes.UINT64, nil, nil, nil, "The ninth lowest bid volume.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_quote = ProtoField.new("Bid Quote", "koscom.mdcsrealtime.commodities.exture.v2.021.bidquote", ftypes.DOUBLE, nil, nil, nil, "999999V999 ex) : \" 1209855\".")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_to_cover_ratio = ProtoField.new("Bid To Cover Ratio", "koscom.mdcsrealtime.commodities.exture.v2.021.bidtocoverratio", ftypes.DOUBLE, nil, nil, nil, "Bid-to-cover Ratio.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.block_trading_lower_limit_price = ProtoField.new("Block Trading Lower Limit Price", "koscom.mdcsrealtime.commodities.exture.v2.021.blocktradinglowerlimitprice", ftypes.DOUBLE, nil, nil, nil, "Lower Limit Price of Block Trading After hours.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.block_trading_upper_limit_price = ProtoField.new("Block Trading Upper Limit Price", "koscom.mdcsrealtime.commodities.exture.v2.021.blocktradingupperlimitprice", ftypes.DOUBLE, nil, nil, nil, "Upper Limit Price of Block Trading After hours.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.board_event_group_code = ProtoField.new("Board Event Group Code", "koscom.mdcsrealtime.commodities.exture.v2.021.boardeventgroupcode", ftypes.UINT24, nil, nil, nil, "Board Event Group Code (Bitwise operation) ▦▦ Code ▦▦ 1: A regular Issue (Not an issue on the last trading day) 2: An issue on the Last trading day 4: A regular issue (Not a discrete-time traded issue.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.board_event_id = ProtoField.new("Board Event Id", "koscom.mdcsrealtime.commodities.exture.v2.021.boardeventid", ftypes.STRING, nil, nil, nil, "An ID indicates an event that occurs on a Board in a designated time.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.board_id = ProtoField.new("Board Id", "koscom.mdcsrealtime.commodities.exture.v2.021.boardid", ftypes.STRING, nil, nil, nil, "The Board ID refers to each Board in which an issue is traded under different trading schedules and rules. Individual issue can be traded on more than two Boards under each Board's schedule and with d.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bond_index_id = ProtoField.new("Bond Index Id", "koscom.mdcsrealtime.commodities.exture.v2.021.bondindexid", ftypes.STRING, nil, nil, nil, "Bond index identifier. Examples: BGG01T (KTB Index), BGG03T (KTB 10Y Index).")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.business_date = ProtoField.new("Business Date", "koscom.mdcsrealtime.commodities.exture.v2.021.businessdate", ftypes.STRING, nil, nil, nil, "Business Date.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.calculating_date = ProtoField.new("Calculating Date", "koscom.mdcsrealtime.commodities.exture.v2.021.calculatingdate", ftypes.STRING, nil, nil, nil, "Calculation date in YYYYMMDD format.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.calculating_time = ProtoField.new("Calculating Time", "koscom.mdcsrealtime.commodities.exture.v2.021.calculatingtime", ftypes.STRING, nil, nil, nil, "Calculation time in HHMMSS plus two trailing spaces.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.calculation_time = ProtoField.new("Calculation Time", "koscom.mdcsrealtime.commodities.exture.v2.021.calculationtime", ftypes.STRING, nil, nil, nil, "Index calculation time as HHMMSS, or a session code.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.call_re_investment_index_weight = ProtoField.new("Call Re Investment Index Weight", "koscom.mdcsrealtime.commodities.exture.v2.021.callreinvestmentindexweight", ftypes.DOUBLE, nil, nil, nil, "Weighted call re-investment index value (16 ASCII digits with 6 implied decimal places).")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.call_reinvestment_index_krx = ProtoField.new("Call Re-Investment Index Krx", "koscom.mdcsrealtime.commodities.exture.v2.021.callreinvestmentindexkrx", ftypes.DOUBLE, nil, nil, nil, "Call re-investment index value (16 ASCII digits with 6 implied decimal places).")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.call_reinvestment_index_ktb = ProtoField.new("Call Re-Investment Index Ktb", "koscom.mdcsrealtime.commodities.exture.v2.021.callreinvestmentindexktb", ftypes.DOUBLE, nil, nil, nil, "Call re-investment index (11 ASCII digits with 4 implied decimal places).")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.cash_inflow = ProtoField.new("Cash Inflow", "koscom.mdcsrealtime.commodities.exture.v2.021.cashinflow", ftypes.DOUBLE, nil, nil, nil, "Cash inflow during the calculation period (26 ASCII digits with 6 implied decimal places).")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.change_from_previous_day = ProtoField.new("Change From Previous Day", "koscom.mdcsrealtime.commodities.exture.v2.021.changefrompreviousday", ftypes.DOUBLE, nil, nil, nil, "999999V99 ex) : \" 1471\".")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.change_from_previous_day_sign = ProtoField.new("Change From Previous Day Sign", "koscom.mdcsrealtime.commodities.exture.v2.021.changefrompreviousdaysign", ftypes.STRING, nil, nil, nil, "+' : up ' ' : steady '-' : down.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.clean_price = ProtoField.new("Clean Price", "koscom.mdcsrealtime.commodities.exture.v2.021.cleanprice", ftypes.DOUBLE, nil, nil, nil, "Clean price of the constituent (10 ASCII digits with 2 implied decimal places).")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.clean_price_index_krx = ProtoField.new("Clean Price Index Krx", "koscom.mdcsrealtime.commodities.exture.v2.021.cleanpriceindexkrx", ftypes.DOUBLE, nil, nil, nil, "Clean price index value (16 ASCII digits with 6 implied decimal places).")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.clean_price_index_ktb = ProtoField.new("Clean Price Index Ktb", "koscom.mdcsrealtime.commodities.exture.v2.021.cleanpriceindexktb", ftypes.DOUBLE, nil, nil, nil, "Clean price index (11 ASCII digits with 4 implied decimal places).")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.clean_price_index_weight = ProtoField.new("Clean Price Index Weight", "koscom.mdcsrealtime.commodities.exture.v2.021.cleanpriceindexweight", ftypes.DOUBLE, nil, nil, nil, "Weighted clean price index value (16 ASCII digits with 6 implied decimal places).")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.closing_price_base_price_of_buy_in = ProtoField.new("Closing Price Base Price Of Buy In", "koscom.mdcsrealtime.commodities.exture.v2.021.closingpricebasepriceofbuyin", ftypes.DOUBLE, nil, nil, nil, "Closing Price_Base Price of Buy-In.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.closing_price_long = ProtoField.new("Closing Price Long", "koscom.mdcsrealtime.commodities.exture.v2.021.closingpricelong", ftypes.DOUBLE, nil, nil, nil, "Closing price on the day's regular session.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.closing_price_lower_limit_of_buy_in = ProtoField.new("Closing Price Lower Limit Of Buy In", "koscom.mdcsrealtime.commodities.exture.v2.021.closingpricelowerlimitofbuyin", ftypes.DOUBLE, nil, nil, nil, "Closing Price_Lower Limit of Buy-In.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.closing_price_short = ProtoField.new("Closing Price Short", "koscom.mdcsrealtime.commodities.exture.v2.021.closingpriceshort", ftypes.DOUBLE, nil, nil, nil, "Average Price of Bid/Ask Quote 999999V999 ex) : \" 1209855\".")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.closing_price_type_code = ProtoField.new("Closing Price Type Code", "koscom.mdcsrealtime.commodities.exture.v2.021.closingpricetypecode", ftypes.STRING, nil, nil, nil, "1: Closing price 2: Quotation 3: No Trades 4: Quotation of an Issue of which base price is settled with a today's single price.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.closing_price_upper_limit_of_buy_in = ProtoField.new("Closing Price Upper Limit Of Buy In", "koscom.mdcsrealtime.commodities.exture.v2.021.closingpriceupperlimitofbuyin", ftypes.DOUBLE, nil, nil, nil, "Closing Price_Upper Limit of Buy-In.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.closing_price_weighted_stock_price_average = ProtoField.new("Closing Price Weighted Stock Price Average", "koscom.mdcsrealtime.commodities.exture.v2.021.closingpriceweightedstockpriceaverage", ftypes.DOUBLE, nil, nil, nil, "- Weighted Average is calculated by adding up an issue's aggregated market value, which is part of a certain index or markets, and dividing it with the total shares listed. - Weighted Stock Price Aver.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.conversion_basic_exchange_rate = ProtoField.new("Conversion Basic Exchange Rate", "koscom.mdcsrealtime.commodities.exture.v2.021.conversionbasicexchangerate", ftypes.DOUBLE, nil, nil, nil, "Provided only in case of \"USDKRW\" - GOLDKRWGR ex) : \" 1209855\".")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.convexity = ProtoField.new("Convexity", "koscom.mdcsrealtime.commodities.exture.v2.021.convexity", ftypes.DOUBLE, nil, nil, nil, "Bond index average convexity (7 ASCII digits with 3 implied decimal places).")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.currency_code_long = ProtoField.new("Currency Code Long", "koscom.mdcsrealtime.commodities.exture.v2.021.currencycodelong", ftypes.STRING, nil, nil, nil, "Provided only in case of \"USDKRW\" - GOLDKRWGR.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.currency_code_short = ProtoField.new("Currency Code Short", "koscom.mdcsrealtime.commodities.exture.v2.021.currencycodeshort", ftypes.STRING, nil, nil, nil, "ISO 4217 currency code of the index value.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.current_price = ProtoField.new("Current Price", "koscom.mdcsrealtime.commodities.exture.v2.021.currentprice", ftypes.DOUBLE, nil, nil, nil, "The last traded price at the current page.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.current_time = ProtoField.new("Current Time", "koscom.mdcsrealtime.commodities.exture.v2.021.currenttime", ftypes.STRING, nil, nil, nil, "Current time in HHMM format, transmitted at one-minute intervals.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.data_type = ProtoField.new("Data Type", "koscom.mdcsrealtime.commodities.exture.v2.021.datatype", ftypes.STRING, nil, nil, nil, "1 : Real-Time 2 : Closing price.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.delisting_date = ProtoField.new("Delisting Date", "koscom.mdcsrealtime.commodities.exture.v2.021.delistingdate", ftypes.STRING, nil, nil, nil, "Delisting date for Issues (Spot: the next of a last trading date, Derv: the last payment date).")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.duration = ProtoField.new("Duration", "koscom.mdcsrealtime.commodities.exture.v2.021.duration", ftypes.DOUBLE, nil, nil, nil, "Bond index average duration (7 ASCII digits with 3 implied decimal places).")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.end_keyword = ProtoField.new("End Keyword", "koscom.mdcsrealtime.commodities.exture.v2.021.endkeyword", ftypes.UINT8, nil, nil, nil, "End of text sentinel (0xFF).")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.english_issue_name = ProtoField.new("English Issue Name", "koscom.mdcsrealtime.commodities.exture.v2.021.englishissuename", ftypes.STRING, nil, nil, nil, "English Issue Name.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.estimated_trading_price = ProtoField.new("Estimated Trading Price", "koscom.mdcsrealtime.commodities.exture.v2.021.estimatedtradingprice", ftypes.DOUBLE, nil, nil, nil, "An estimated trading price before the single price trade session.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.estimated_trading_volume = ProtoField.new("Estimated Trading Volume", "koscom.mdcsrealtime.commodities.exture.v2.021.estimatedtradingvolume", ftypes.UINT64, nil, nil, nil, "An estimated trading volume before the single price trade session.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.expected_time_of_expanding_price_limit_range = ProtoField.new("Expected Time Of Expanding Price Limit Range", "koscom.mdcsrealtime.commodities.exture.v2.021.expectedtimeofexpandingpricelimitrange", ftypes.STRING, nil, nil, nil, "Expected Time of Expanding Price Limit Range.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.filler_11 = ProtoField.new("Filler 11", "koscom.mdcsrealtime.commodities.exture.v2.021.filler11", ftypes.BYTES, nil, nil, nil, "Upper Limit Price on the Single Price Trade in the Off-Hours Session.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.filler_4 = ProtoField.new("Filler 4", "koscom.mdcsrealtime.commodities.exture.v2.021.filler4", ftypes.BYTES, nil, nil, nil, "Reserved filler. Always 4 ASCII space characters.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.final_ask_bid_type_code = ProtoField.new("Final Ask Bid Type Code", "koscom.mdcsrealtime.commodities.exture.v2.021.finalaskbidtypecode", ftypes.STRING, nil, nil, nil, "Ask/Bid Type Code space: order filled with single price 0: N/A 1: ASK 2: BID.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.fluctuating_rate = ProtoField.new("Fluctuating Rate", "koscom.mdcsrealtime.commodities.exture.v2.021.fluctuatingrate", ftypes.DOUBLE, nil, nil, nil, "+999999V99 ex1) +1% = \" +100\" ex2) : -1% = \" -100\" ex3) : 0% = \" 0\".")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.futures_basis_price = ProtoField.new("Futures Basis Price", "koscom.mdcsrealtime.commodities.exture.v2.021.futuresbasisprice", ftypes.DOUBLE, nil, nil, nil, "Futures basis price (10 ASCII digits with 2 implied decimal places).")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.group_code = ProtoField.new("Group Code", "koscom.mdcsrealtime.commodities.exture.v2.021.groupcode", ftypes.STRING, nil, nil, nil, "Bond Prime Index Group Code. JA000 group identifier; check the TR-CODE for the specific group.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.high_price = ProtoField.new("High Price", "koscom.mdcsrealtime.commodities.exture.v2.021.highprice", ftypes.DOUBLE, nil, nil, nil, "999999V999 ex) : \" 1209855\".")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.index = ProtoField.new("Index", "koscom.mdcsrealtime.commodities.exture.v2.021.index", ftypes.DOUBLE, nil, nil, nil, "Current index value (9 ASCII digits with 2 implied decimal places).")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.index_change_against_the_previous_day = ProtoField.new("Index Change Against The Previous Day", "koscom.mdcsrealtime.commodities.exture.v2.021.indexchangeagainstthepreviousday", ftypes.DOUBLE, nil, nil, nil, "Magnitude of the index change against the previous day (9 ASCII digits with 2 implied decimal places).")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.index_change_sign_against_the_previous_day = ProtoField.new("Index Change Sign Against The Previous Day", "koscom.mdcsrealtime.commodities.exture.v2.021.indexchangesignagainstthepreviousday", ftypes.STRING, nil, nil, nil, "Sign of the index change against the previous day. '+' ascended, ' ' unchanged, '-' declined.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.index_constituent = ProtoField.new("Index Constituent", "koscom.mdcsrealtime.commodities.exture.v2.021.indexconstituent", ftypes.STRING, nil, nil, nil, "Flag identifying whether the security is included in the index. '0' securities are included in the ETF but not in the Index; '1' securities are included in the Index.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.index_id = ProtoField.new("Index Id", "koscom.mdcsrealtime.commodities.exture.v2.021.indexid", ftypes.STRING, nil, nil, nil, "Index identifier. Refer to Code Table sheet \"Index List by Contracts (Real-Time)\".")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.index_market_capitalization = ProtoField.new("Index Market Capitalization", "koscom.mdcsrealtime.commodities.exture.v2.021.indexmarketcapitalization", ftypes.UINT64, nil, nil, nil, "Total market capitalization of the index constituents (20 ASCII digits). Unit: KRW.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.index_number_of_securities = ProtoField.new("Index Number Of Securities", "koscom.mdcsrealtime.commodities.exture.v2.021.indexnumberofsecurities", ftypes.UINT32, nil, nil, nil, "Number of constituent securities included in the index (8 ASCII digits).")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.isin_code = ProtoField.new("Isin Code", "koscom.mdcsrealtime.commodities.exture.v2.021.isincode", ftypes.STRING, nil, nil, nil, "ISIN Code.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.isin_code_of_a_common_stock = ProtoField.new("Isin Code Of A Common Stock", "koscom.mdcsrealtime.commodities.exture.v2.021.isincodeofacommonstock", ftypes.STRING, nil, nil, nil, "ISIN code of a Common Stock.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.issue_name = ProtoField.new("Issue Name", "koscom.mdcsrealtime.commodities.exture.v2.021.issuename", ftypes.STRING, nil, nil, nil, "Issue Name.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.issued_amount = ProtoField.new("Issued Amount", "koscom.mdcsrealtime.commodities.exture.v2.021.issuedamount", ftypes.UINT64, nil, nil, nil, "Total issued amount across constituents (20 ASCII digits). Unit: KRW.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.issued_amount_weight = ProtoField.new("Issued Amount Weight", "koscom.mdcsrealtime.commodities.exture.v2.021.issuedamountweight", ftypes.DOUBLE, nil, nil, nil, "Weighted issued amount (16 ASCII digits with 6 implied decimal places).")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.job_code_symbol = ProtoField.new("Job Code Symbol", "koscom.mdcsrealtime.commodities.exture.v2.021.jobcodesymbol", ftypes.STRING, nil, nil, nil, "\"GOLDUSDOZ \" or \"GOLDKRWGR \".")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.listing_date = ProtoField.new("Listing Date", "koscom.mdcsrealtime.commodities.exture.v2.021.listingdate", ftypes.STRING, nil, nil, nil, "Listing Date of derivatives(CLASS) or issues.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.low_price = ProtoField.new("Low Price", "koscom.mdcsrealtime.commodities.exture.v2.021.lowprice", ftypes.DOUBLE, nil, nil, nil, "999999V999 ex) : \" 1209855\".")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lower_limit_of_base_price = ProtoField.new("Lower Limit Of Base Price", "koscom.mdcsrealtime.commodities.exture.v2.021.lowerlimitofbaseprice", ftypes.DOUBLE, nil, nil, nil, "Lower Price of Base Price.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lower_limit_price = ProtoField.new("Lower Limit Price", "koscom.mdcsrealtime.commodities.exture.v2.021.lowerlimitprice", ftypes.DOUBLE, nil, nil, nil, "A price subtracting the price limit from the base price.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_ask_level_1_volume = ProtoField.new("Lp Ask Level 1 Volume", "koscom.mdcsrealtime.commodities.exture.v2.021.lpasklevel1volume", ftypes.UINT64, nil, nil, nil, "LP_The best ask volume.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_ask_level_10_volume = ProtoField.new("Lp Ask Level 10 Volume", "koscom.mdcsrealtime.commodities.exture.v2.021.lpasklevel10volume", ftypes.UINT64, nil, nil, nil, "LP_The tenth highest ask volume.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_ask_level_2_volume = ProtoField.new("Lp Ask Level 2 Volume", "koscom.mdcsrealtime.commodities.exture.v2.021.lpasklevel2volume", ftypes.UINT64, nil, nil, nil, "LP_The second highest ask volume.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_ask_level_3_volume = ProtoField.new("Lp Ask Level 3 Volume", "koscom.mdcsrealtime.commodities.exture.v2.021.lpasklevel3volume", ftypes.UINT64, nil, nil, nil, "LP_The third highest ask volume.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_ask_level_4_volume = ProtoField.new("Lp Ask Level 4 Volume", "koscom.mdcsrealtime.commodities.exture.v2.021.lpasklevel4volume", ftypes.UINT64, nil, nil, nil, "LP_The fourth highest ask volume.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_ask_level_5_volume = ProtoField.new("Lp Ask Level 5 Volume", "koscom.mdcsrealtime.commodities.exture.v2.021.lpasklevel5volume", ftypes.UINT64, nil, nil, nil, "LP_The fifth highest ask volume.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_ask_level_6_volume = ProtoField.new("Lp Ask Level 6 Volume", "koscom.mdcsrealtime.commodities.exture.v2.021.lpasklevel6volume", ftypes.UINT64, nil, nil, nil, "LP_The sixth highest ask volume.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_ask_level_7_volume = ProtoField.new("Lp Ask Level 7 Volume", "koscom.mdcsrealtime.commodities.exture.v2.021.lpasklevel7volume", ftypes.UINT64, nil, nil, nil, "LP_The seventh highest ask volume.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_ask_level_8_volume = ProtoField.new("Lp Ask Level 8 Volume", "koscom.mdcsrealtime.commodities.exture.v2.021.lpasklevel8volume", ftypes.UINT64, nil, nil, nil, "LP_The eighth highest ask volume.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_ask_level_9_volume = ProtoField.new("Lp Ask Level 9 Volume", "koscom.mdcsrealtime.commodities.exture.v2.021.lpasklevel9volume", ftypes.UINT64, nil, nil, nil, "LP_The ninth highest ask volume.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_bid_level_1_volume = ProtoField.new("Lp Bid Level 1 Volume", "koscom.mdcsrealtime.commodities.exture.v2.021.lpbidlevel1volume", ftypes.UINT64, nil, nil, nil, "LP_The best bid volume.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_bid_level_10_volume = ProtoField.new("Lp Bid Level 10 Volume", "koscom.mdcsrealtime.commodities.exture.v2.021.lpbidlevel10volume", ftypes.UINT64, nil, nil, nil, "LP_The tenth lowest bid volume.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_bid_level_2_volume = ProtoField.new("Lp Bid Level 2 Volume", "koscom.mdcsrealtime.commodities.exture.v2.021.lpbidlevel2volume", ftypes.UINT64, nil, nil, nil, "LP_The second lowest bid volume.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_bid_level_3_volume = ProtoField.new("Lp Bid Level 3 Volume", "koscom.mdcsrealtime.commodities.exture.v2.021.lpbidlevel3volume", ftypes.UINT64, nil, nil, nil, "LP_The third lowest bid volume.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_bid_level_4_volume = ProtoField.new("Lp Bid Level 4 Volume", "koscom.mdcsrealtime.commodities.exture.v2.021.lpbidlevel4volume", ftypes.UINT64, nil, nil, nil, "LP_The fourth lowest bid volume.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_bid_level_5_volume = ProtoField.new("Lp Bid Level 5 Volume", "koscom.mdcsrealtime.commodities.exture.v2.021.lpbidlevel5volume", ftypes.UINT64, nil, nil, nil, "LP_The fifth lowest bid volume.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_bid_level_6_volume = ProtoField.new("Lp Bid Level 6 Volume", "koscom.mdcsrealtime.commodities.exture.v2.021.lpbidlevel6volume", ftypes.UINT64, nil, nil, nil, "LP_The sixth lowest bid volume.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_bid_level_7_volume = ProtoField.new("Lp Bid Level 7 Volume", "koscom.mdcsrealtime.commodities.exture.v2.021.lpbidlevel7volume", ftypes.UINT64, nil, nil, nil, "LP_The seventh lowest bid volume.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_bid_level_8_volume = ProtoField.new("Lp Bid Level 8 Volume", "koscom.mdcsrealtime.commodities.exture.v2.021.lpbidlevel8volume", ftypes.UINT64, nil, nil, nil, "LP_The eighth lowest bid volume.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_bid_level_9_volume = ProtoField.new("Lp Bid Level 9 Volume", "koscom.mdcsrealtime.commodities.exture.v2.021.lpbidlevel9volume", ftypes.UINT64, nil, nil, nil, "LP_The ninth lowest bid volume.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_holding_quantity = ProtoField.new("Lp Holding Quantity", "koscom.mdcsrealtime.commodities.exture.v2.021.lpholdingquantity", ftypes.INT64, nil, nil, nil, "LP holding quantity per each account.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.market_capitalization_weight = ProtoField.new("Market Capitalization Weight", "koscom.mdcsrealtime.commodities.exture.v2.021.marketcapitalizationweight", ftypes.DOUBLE, nil, nil, nil, "Weighted market capitalization (16 ASCII digits with 6 implied decimal places).")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.market_id = ProtoField.new("Market Id", "koscom.mdcsrealtime.commodities.exture.v2.021.marketid", ftypes.STRING, nil, nil, nil, "Market ID (KOSPI, KOSDAQ, Index Derivatives, Equities Derivatives, Bonds Derivatives etc.).")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.market_operation_product_id = ProtoField.new("Market Operation Product Id", "koscom.mdcsrealtime.commodities.exture.v2.021.marketoperationproductid", ftypes.STRING, nil, nil, nil, "The ID refers to a group of products that are traded with the same trading schedule control.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.market_price_index_krx = ProtoField.new("Market Price Index Krx", "koscom.mdcsrealtime.commodities.exture.v2.021.marketpriceindexkrx", ftypes.DOUBLE, nil, nil, nil, "Market price index value (16 ASCII digits with 6 implied decimal places).")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.market_price_index_ktb = ProtoField.new("Market Price Index Ktb", "koscom.mdcsrealtime.commodities.exture.v2.021.marketpriceindexktb", ftypes.DOUBLE, nil, nil, nil, "Market price index (11 ASCII digits with 4 implied decimal places).")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.market_price_index_weight = ProtoField.new("Market Price Index Weight", "koscom.mdcsrealtime.commodities.exture.v2.021.marketpriceindexweight", ftypes.DOUBLE, nil, nil, nil, "Weighted market price index value (16 ASCII digits with 6 implied decimal places).")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.maturity_code = ProtoField.new("Maturity Code", "koscom.mdcsrealtime.commodities.exture.v2.021.maturitycode", ftypes.STRING, nil, nil, nil, "Bond Prime Index Maturity Code. JA000 maturity identifier; check the TR-CODE for the specific maturity bucket.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "koscom.mdcsrealtime.commodities.exture.v2.021.messagesequencenumber", ftypes.UINT32, nil, nil, nil, "A message sequence number given by Market data team - Market data: seq number is given by instruments and boards (※ only for high-bandwidth service) - Batch Data: seq number is given by Information Ca.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.negotiated_block_trade_trading_value = ProtoField.new("Negotiated Block Trade Trading Value", "koscom.mdcsrealtime.commodities.exture.v2.021.negotiatedblocktradetradingvalue", ftypes.DOUBLE, nil, nil, nil, "Negotiated Block Trade_Trading Value.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.negotiated_block_trade_trading_volume = ProtoField.new("Negotiated Block Trade Trading Volume", "koscom.mdcsrealtime.commodities.exture.v2.021.negotiatedblocktradetradingvolume", ftypes.UINT64, nil, nil, nil, "Negotiated Block Trade_Trading Volume.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.negotiated_trade_accumulated_trading_value = ProtoField.new("Negotiated Trade Accumulated Trading Value", "koscom.mdcsrealtime.commodities.exture.v2.021.negotiatedtradeaccumulatedtradingvalue", ftypes.DOUBLE, nil, nil, nil, "Negotiated Trade_Accumulated Trading value.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.negotiated_trade_accumulated_trading_volume = ProtoField.new("Negotiated Trade Accumulated Trading Volume", "koscom.mdcsrealtime.commodities.exture.v2.021.negotiatedtradeaccumulatedtradingvolume", ftypes.UINT64, nil, nil, nil, "Negotiated Trade_Accumulated Trading volume.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.number_of_bidders = ProtoField.new("Number Of Bidders", "koscom.mdcsrealtime.commodities.exture.v2.021.numberofbidders", ftypes.UINT64, nil, nil, nil, "Number of Bidders.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.opening_price_long = ProtoField.new("Opening Price Long", "koscom.mdcsrealtime.commodities.exture.v2.021.openingpricelong", ftypes.DOUBLE, nil, nil, nil, "The first price that a security traded upon the opening of the regular session.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.opening_price_short = ProtoField.new("Opening Price Short", "koscom.mdcsrealtime.commodities.exture.v2.021.openingpriceshort", ftypes.DOUBLE, nil, nil, nil, "999999V999 ex) : \" 1209855\".")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.previous_price = ProtoField.new("Previous Price", "koscom.mdcsrealtime.commodities.exture.v2.021.previousprice", ftypes.DOUBLE, nil, nil, nil, "A trading price made right before the final trading price as of now but with a differenct value. E.g.) 10 am: 90 KRW, 10:10 a.m: 100 KRW, 10:20 a.m (now): 100 -> the previous price is 90 KRW.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.price_limit_range_expansion_for_base_issue_type_code = ProtoField.new("Price Limit Range Expansion For Base Issue Type Code", "koscom.mdcsrealtime.commodities.exture.v2.021.pricelimitrangeexpansionforbaseissuetypecode", ftypes.STRING, nil, nil, nil, "A code to expand price limit range for Base Issue D: descending U: Up X: N/A.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.processing_time_of_trading_system = ProtoField.new("Processing Time Of Trading System", "koscom.mdcsrealtime.commodities.exture.v2.021.processingtimeoftradingsystem", ftypes.STRING, nil, nil, nil, "HHMMSSuuuuuu.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.product_id = ProtoField.new("Product Id", "koscom.mdcsrealtime.commodities.exture.v2.021.productid", ftypes.STRING, nil, nil, nil, "Product ID.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.random_end_event_trigger_code = ProtoField.new("Random End Event Trigger Code", "koscom.mdcsrealtime.commodities.exture.v2.021.randomendeventtriggercode", ftypes.STRING, nil, nil, nil, "1: Trigger of Random End in the opening single price session 2: Removal of Random End in the opening single price session 3: Trigger of Random End in the closing single price session 4: Removal of Ran.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.random_end_trigger_code = ProtoField.new("Random End Trigger Code", "koscom.mdcsrealtime.commodities.exture.v2.021.randomendtriggercode", ftypes.STRING, nil, nil, nil, "In case of trigger and conditional trigger(2) of random end in single price session, random end will be triggered if price requirements defined in the random end rules are met. ##Code Values## 0: No t.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.reinvest_call_cash = ProtoField.new("Reinvest Call Cash", "koscom.mdcsrealtime.commodities.exture.v2.021.reinvestcallcash", ftypes.DOUBLE, nil, nil, nil, "Reinvested call cash during the calculation period (26 ASCII digits with 6 implied decimal places).")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.second_filler_11 = ProtoField.new("Second Filler 11", "koscom.mdcsrealtime.commodities.exture.v2.021.secondfiller11", ftypes.BYTES, nil, nil, nil, "Upper Limit Price on the Single Price Trade in the Off-Hours Session.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.security_group_id = ProtoField.new("Security Group Id", "koscom.mdcsrealtime.commodities.exture.v2.021.securitygroupid", ftypes.STRING, nil, nil, nil, "Security Group ID (Equities, Investment firms, ETF, ELW, Futures, Options etc.).")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.session_id = ProtoField.new("Session Id", "koscom.mdcsrealtime.commodities.exture.v2.021.sessionid", ftypes.STRING, nil, nil, nil, "A Session is a subordinate concept of a Board and each session follows different trading methods and rules.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.session_start_end_code = ProtoField.new("Session Start End Code", "koscom.mdcsrealtime.commodities.exture.v2.021.sessionstartendcode", ftypes.STRING, nil, nil, nil, "A code refers to the start/end of session. Board will end when the last session ends. BS: Board Start BE: Board End SS: Session Start SE: Session End SH: Session Halt SR: Session Resumption.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.start_time_of_a_board_event = ProtoField.new("Start Time Of A Board Event", "koscom.mdcsrealtime.commodities.exture.v2.021.starttimeofaboardevent", ftypes.STRING, nil, nil, nil, "The time when a Board Event occurs.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.step_applied = ProtoField.new("Step Applied", "koscom.mdcsrealtime.commodities.exture.v2.021.stepapplied", ftypes.UINT8, nil, nil, nil, "Managing steps to be applied.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.substitute_price_of_securities = ProtoField.new("Substitute Price Of Securities", "koscom.mdcsrealtime.commodities.exture.v2.021.substitutepriceofsecurities", ftypes.DOUBLE, nil, nil, nil, "Substitute price of securities as a consignment guarantee money.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.todays_high = ProtoField.new("Todays High", "koscom.mdcsrealtime.commodities.exture.v2.021.todayshigh", ftypes.DOUBLE, nil, nil, nil, "The highest price at which an issue traded during the course of the trading day. Also, the record high of a year refers to the highest price of a year.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.todays_low = ProtoField.new("Todays Low", "koscom.mdcsrealtime.commodities.exture.v2.021.todayslow", ftypes.DOUBLE, nil, nil, nil, "The lowest price or index at which an issue traded during the course of a day, week, month or year.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.total_accumulated_trading_value = ProtoField.new("Total Accumulated Trading Value", "koscom.mdcsrealtime.commodities.exture.v2.021.totalaccumulatedtradingvalue", ftypes.DOUBLE, nil, nil, nil, "Total Accumulated Trading Value.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.total_accumulated_trading_volume = ProtoField.new("Total Accumulated Trading Volume", "koscom.mdcsrealtime.commodities.exture.v2.021.totalaccumulatedtradingvolume", ftypes.UINT64, nil, nil, nil, "Total Accumulated Trading volume.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.total_ask_volume = ProtoField.new("Total Ask Volume", "koscom.mdcsrealtime.commodities.exture.v2.021.totalaskvolume", ftypes.UINT64, nil, nil, nil, "Total ask volume.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.total_bid_volume = ProtoField.new("Total Bid Volume", "koscom.mdcsrealtime.commodities.exture.v2.021.totalbidvolume", ftypes.UINT64, nil, nil, nil, "Total bid volume.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.total_earnings_index = ProtoField.new("Total Earnings Index", "koscom.mdcsrealtime.commodities.exture.v2.021.totalearningsindex", ftypes.DOUBLE, nil, nil, nil, "Total earnings index value (16 ASCII digits with 6 implied decimal places).")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.total_earnings_index_weight = ProtoField.new("Total Earnings Index Weight", "koscom.mdcsrealtime.commodities.exture.v2.021.totalearningsindexweight", ftypes.DOUBLE, nil, nil, nil, "Weighted total earnings index value (16 ASCII digits with 6 implied decimal places).")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.total_number_of_instruments_of_the_contract = ProtoField.new("Total Number Of Instruments Of The Contract", "koscom.mdcsrealtime.commodities.exture.v2.021.totalnumberofinstrumentsofthecontract", ftypes.UINT24, nil, nil, nil, "- Total number of instruments per each Information Category.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.total_profit_index = ProtoField.new("Total Profit Index", "koscom.mdcsrealtime.commodities.exture.v2.021.totalprofitindex", ftypes.DOUBLE, nil, nil, nil, "Total profit index (11 ASCII digits with 4 implied decimal places).")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.tr_code = ProtoField.new("Tr Code", "koscom.mdcsrealtime.commodities.exture.v2.021.trcode", ftypes.STRING, nil, nil, nil, "Five-character ASCII TR-CODE identifying the disseminated market data record. Formed by concatenating a 2-character Data Category (message family, e.g. \"IA\" Krx Index, \"B6\" Quote, \"C4\" Negotiated Trade, \"A7\" Market Operation TS) with a 3-character Information Category (market/product variant, typically 2-digit information code plus 1-character market code, e.g. \"01S\" = Equities/KOSPI, \"01F\" = Derivatives, \"000\" = All Market).")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.trading_date = ProtoField.new("Trading Date", "koscom.mdcsrealtime.commodities.exture.v2.021.tradingdate", ftypes.STRING, nil, nil, nil, "YYYYMMDD.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.trading_halt = ProtoField.new("Trading Halt", "koscom.mdcsrealtime.commodities.exture.v2.021.tradinghalt", ftypes.STRING, nil, nil, nil, "Y/N to Trading Halt.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.trading_halt_reason_code = ProtoField.new("Trading Halt Reason Code", "koscom.mdcsrealtime.commodities.exture.v2.021.tradinghaltreasoncode", ftypes.STRING, nil, nil, nil, "Trading Halt Reason Code 1XX~301: KOSPI 6XX: KOSDAQ + KONEX 7XX: KONEX BXX: Bond RXX: REPO.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.trading_halt_type_code = ProtoField.new("Trading Halt Type Code", "koscom.mdcsrealtime.commodities.exture.v2.021.tradinghalttypecode", ftypes.STRING, nil, nil, nil, "1: Treasury Stock 2: Warrant 3: Right 4: Underlying Asset ELW 5: Issue ELW 6: Listed Company 7: Underlying Asset Applied Market 8: Index(not using) 9: Issue ETN D: Issue (New securities).")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.trading_price = ProtoField.new("Trading Price", "koscom.mdcsrealtime.commodities.exture.v2.021.tradingprice", ftypes.DOUBLE, nil, nil, nil, "The price at which a security is currently selling in the market.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.trading_time = ProtoField.new("Trading Time", "koscom.mdcsrealtime.commodities.exture.v2.021.tradingtime", ftypes.STRING, nil, nil, nil, "HHMMSS.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.trading_volume = ProtoField.new("Trading Volume", "koscom.mdcsrealtime.commodities.exture.v2.021.tradingvolume", ftypes.UINT64, nil, nil, nil, "Trading volume.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.transmission_time = ProtoField.new("Transmission Time", "koscom.mdcsrealtime.commodities.exture.v2.021.transmissiontime", ftypes.STRING, nil, nil, nil, "Transmission time in HHMMSSMM format (8 ASCII digits).")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.unit_of_volume_in_main_board = ProtoField.new("Unit Of Volume In Main Board", "koscom.mdcsrealtime.commodities.exture.v2.021.unitofvolumeinmainboard", ftypes.UINT64, nil, nil, nil, "Unit of Volume in Main Board.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.upper_limit_of_base_price = ProtoField.new("Upper Limit Of Base Price", "koscom.mdcsrealtime.commodities.exture.v2.021.upperlimitofbaseprice", ftypes.DOUBLE, nil, nil, nil, "Upper Price of Base Price.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.upper_limit_price = ProtoField.new("Upper Limit Price", "koscom.mdcsrealtime.commodities.exture.v2.021.upperlimitprice", ftypes.DOUBLE, nil, nil, nil, "A price adding up the price limit to the base price.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.volume_in_the_bid_invitation = ProtoField.new("Volume In The Bid Invitation", "koscom.mdcsrealtime.commodities.exture.v2.021.volumeinthebidinvitation", ftypes.UINT64, nil, nil, nil, "Volume in the Bid Invitation.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.weight_of_call_re_investment_index_value_for_integrity_index_weight = ProtoField.new("Weight Of Call Re Investment Index Value For Integrity Index Weight", "koscom.mdcsrealtime.commodities.exture.v2.021.weightofcallreinvestmentindexvalueforintegrityindexweight", ftypes.DOUBLE, nil, nil, nil, "Integrity-index weight for the call re-investment index value (16 ASCII digits with 6 implied decimal places).")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.weight_of_clean_index_value_for_integrity_index_weight = ProtoField.new("Weight Of Clean Index Value For Integrity Index Weight", "koscom.mdcsrealtime.commodities.exture.v2.021.weightofcleanindexvalueforintegrityindexweight", ftypes.DOUBLE, nil, nil, nil, "Integrity-index weight for the clean index value (16 ASCII digits with 6 implied decimal places).")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.weight_of_sum_index_value_for_integrity_index_weight = ProtoField.new("Weight Of Sum Index Value For Integrity Index Weight", "koscom.mdcsrealtime.commodities.exture.v2.021.weightofsumindexvalueforintegrityindexweight", ftypes.DOUBLE, nil, nil, nil, "Integrity-index weight for the sum index value (16 ASCII digits with 6 implied decimal places).")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.weight_of_zero_re_investment_index_value_for_integrity_index_weight = ProtoField.new("Weight Of Zero Re Investment Index Value For Integrity Index Weight", "koscom.mdcsrealtime.commodities.exture.v2.021.weightofzeroreinvestmentindexvalueforintegrityindexweight", ftypes.DOUBLE, nil, nil, nil, "Integrity-index weight for the zero re-investment index value (16 ASCII digits with 6 implied decimal places).")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.yesterdays_closing_price = ProtoField.new("Yesterdays Closing Price", "koscom.mdcsrealtime.commodities.exture.v2.021.yesterdaysclosingprice", ftypes.DOUBLE, nil, nil, nil, "Yesterday's Closing Price.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.yesterdays_closing_price_type_code = ProtoField.new("Yesterdays Closing Price Type Code", "koscom.mdcsrealtime.commodities.exture.v2.021.yesterdaysclosingpricetypecode", ftypes.STRING, nil, nil, nil, "1: Regular closing price 2: Quotation 3: No Trades 4: Quotation of an Issue of which base price is settled with a today's single price.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.zero_re_investment_index_weight = ProtoField.new("Zero Re Investment Index Weight", "koscom.mdcsrealtime.commodities.exture.v2.021.zeroreinvestmentindexweight", ftypes.DOUBLE, nil, nil, nil, "Weighted zero re-investment index value (16 ASCII digits with 6 implied decimal places).")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.zero_reinvestment_index_krx = ProtoField.new("Zero Re-Investment Index Krx", "koscom.mdcsrealtime.commodities.exture.v2.021.zeroreinvestmentindexkrx", ftypes.DOUBLE, nil, nil, nil, "Zero re-investment index value (16 ASCII digits with 6 implied decimal places).")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.zero_reinvestment_index_ktb = ProtoField.new("Zero Re-Investment Index Ktb", "koscom.mdcsrealtime.commodities.exture.v2.021.zeroreinvestmentindexktb", ftypes.DOUBLE, nil, nil, nil, "Zero re-investment index (11 ASCII digits with 4 implied decimal places).")

-- Koscom MdcsRealtime Commodities Exture 2.021 Framing
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.packet = ProtoField.new("Packet", "koscom.mdcsrealtime.commodities.exture.v2.021.packet", ftypes.STRING, nil, nil, nil, "Koscom MDCS Exture Udp Packet")

-- Koscom MdcsRealtime Commodities 2.021 Application Messages
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bond_index_krx_message = ProtoField.new("Bond Index Krx Message", "koscom.mdcsrealtime.commodities.exture.v2.021.bondindexkrxmessage", ftypes.STRING, nil, nil, nil, "KRX Aggregate Bond Index (AA- or higher) end-of-day index data. Reports clean-price, total-earnings, market-price, and re-investment indices, their weighted variants, integrity-index weights, average duration, convexity, yield, coupon, remaining maturity, spread, market capitalization, and accumulated cash flows for one Bond Index ID.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bond_ktb_index_message = ProtoField.new("Bond Ktb Index Message", "koscom.mdcsrealtime.commodities.exture.v2.021.bondktbindexmessage", ftypes.STRING, nil, nil, nil, "Bond KTB Index intraday calculation. Reports total profit, clean price, market price, call and zero re-investment indices, futures basis price, duration, convexity, and YTM for one KTB-based Bond Index ID.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bond_ktb_index_term_structure_message = ProtoField.new("Bond Ktb Index Term Structure Message", "koscom.mdcsrealtime.commodities.exture.v2.021.bondktbindextermstructuremessage", ftypes.STRING, nil, nil, nil, "Bond KTB Index TermStructure. One record per ISIN constituent of a KTB Index showing its basis price, clean price, YTM, and the Index Constituent flag.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bond_prime_index_message = ProtoField.new("Bond Prime Index Message", "koscom.mdcsrealtime.commodities.exture.v2.021.bondprimeindexmessage", ftypes.STRING, nil, nil, nil, "Bond Prime Index intraday calculation. Reports clean and total-earnings index values plus their weighted variants and average duration / convexity / yield for one Group Code and Maturity Code pair.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.emissions_auction_results_message = ProtoField.new("Emissions Auction Results Message", "koscom.mdcsrealtime.commodities.exture.v2.021.emissionsauctionresultsmessage", ftypes.STRING, nil, nil, nil, "Emissions Auction Results per Issue.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.emissions_batch_data_message = ProtoField.new("Emissions Batch Data Message", "koscom.mdcsrealtime.commodities.exture.v2.021.emissionsbatchdatamessage", ftypes.STRING, nil, nil, nil, "Emissions Batch Data. Per-issue reference data dumped at start-of-day.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.emissions_determination_of_base_price_message = ProtoField.new("Emissions Determination Of Base Price Message", "koscom.mdcsrealtime.commodities.exture.v2.021.emissionsdeterminationofbasepricemessage", ftypes.STRING, nil, nil, nil, "Emissions Determination of Base Price. Per-issue base price assignment.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.emissions_issue_closing_message = ProtoField.new("Emissions Issue Closing Message", "koscom.mdcsrealtime.commodities.exture.v2.021.emissionsissueclosingmessage", ftypes.STRING, nil, nil, nil, "Emissions Issue Closing.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.emissions_market_operation_schedule_message = ProtoField.new("Emissions Market Operation Schedule Message", "koscom.mdcsrealtime.commodities.exture.v2.021.emissionsmarketoperationschedulemessage", ftypes.STRING, nil, nil, nil, "Emissions Market Operation Schedule.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.emissions_market_operation_ts_message = ProtoField.new("Emissions Market Operation Ts Message", "koscom.mdcsrealtime.commodities.exture.v2.021.emissionsmarketoperationtsmessage", ftypes.STRING, nil, nil, nil, "Emissions Market Operation TS.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.emissions_market_operation_ts_plus_quote_message = ProtoField.new("Emissions Market Operation Ts Plus Quote Message", "koscom.mdcsrealtime.commodities.exture.v2.021.emissionsmarketoperationtsplusquotemessage", ftypes.STRING, nil, nil, nil, "Emissions Market Operation TS plus Quote. Session-state event followed by full quote state.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.emissions_negotiated_trade_message = ProtoField.new("Emissions Negotiated Trade Message", "koscom.mdcsrealtime.commodities.exture.v2.021.emissionsnegotiatedtrademessage", ftypes.STRING, nil, nil, nil, "Emissions Negotiated Trade Data.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.emissions_order_filled_message = ProtoField.new("Emissions Order Filled Message", "koscom.mdcsrealtime.commodities.exture.v2.021.emissionsorderfilledmessage", ftypes.STRING, nil, nil, nil, "Emissions Order Filled. Real-time trade prints with running totals.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.emissions_order_filled_plus_quote_message = ProtoField.new("Emissions Order Filled Plus Quote Message", "koscom.mdcsrealtime.commodities.exture.v2.021.emissionsorderfilledplusquotemessage", ftypes.STRING, nil, nil, nil, "Emissions Order Filled plus Quote. Trade print followed by full quote state.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.emissions_quote_message = ProtoField.new("Emissions Quote Message", "koscom.mdcsrealtime.commodities.exture.v2.021.emissionsquotemessage", ftypes.STRING, nil, nil, nil, "Emissions Quote. Multi-level bid/ask quotes for Emissions.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.emissions_snapshot_message = ProtoField.new("Emissions Snapshot Message", "koscom.mdcsrealtime.commodities.exture.v2.021.emissionssnapshotmessage", ftypes.STRING, nil, nil, nil, "Emissions Market Data Snapshot. Periodic full state snapshot.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.external_gold_spot_closing_price_message = ProtoField.new("External Gold Spot Closing Price Message", "koscom.mdcsrealtime.commodities.exture.v2.021.externalgoldspotclosingpricemessage", ftypes.STRING, nil, nil, nil, "External Gold Spot (Closing Price) (IFMSRID0036) — Commodities A CMD variant. NESTED-BRANCH NOTE: TR-CODE M200G is shared with the Real-time variant (IFMSRID0035); the Data Type field (field 3) discriminates between Closing Price and Real-time. The loader will need an inner Branch on Data Type once the nested-Branch shape is settled. Real-time variant deferred.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.global_index_message = ProtoField.new("Global Index Message", "koscom.mdcsrealtime.commodities.exture.v2.021.globalindexmessage", ftypes.STRING, nil, nil, nil, "Global Index real-time message. Reports the current value of a foreign index referenced by KRX (e.g. Korea-Taiwan IT Premier, Korea-China Index) in the index's native currency.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.krx_estimated_index_message = ProtoField.new("Krx Estimated Index Message", "koscom.mdcsrealtime.commodities.exture.v2.021.krxestimatedindexmessage", ftypes.STRING, nil, nil, nil, "Krx Estimated Index real-time message. Reports the estimated index value during the pre-opening simultaneous-trading window or during regular session estimation. Identical field layout to the Krx Index Message.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.krx_index_message = ProtoField.new("Krx Index Message", "koscom.mdcsrealtime.commodities.exture.v2.021.krxindexmessage", ftypes.STRING, nil, nil, nil, "Krx Index real-time message. Reports current index value, change against previous day, accumulated trading volume, and accumulated trading value for one index. The Index ID field identifies which index group (KRX Index Group 1/2/3, Sector A/B, Gold Spot, or Equity Derivatives) this record belongs to.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.spot_gold_batch_data_message = ProtoField.new("Spot Gold Batch Data Message", "koscom.mdcsrealtime.commodities.exture.v2.021.spotgoldbatchdatamessage", ftypes.STRING, nil, nil, nil, "Spot Gold Batch Data. Per-issue reference data dumped at start-of-day.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.spot_gold_issue_closing_message = ProtoField.new("Spot Gold Issue Closing Message", "koscom.mdcsrealtime.commodities.exture.v2.021.spotgoldissueclosingmessage", ftypes.STRING, nil, nil, nil, "Spot Gold Issue Closing.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.spot_gold_market_operation_schedule_message = ProtoField.new("Spot Gold Market Operation Schedule Message", "koscom.mdcsrealtime.commodities.exture.v2.021.spotgoldmarketoperationschedulemessage", ftypes.STRING, nil, nil, nil, "Spot Gold Market Operation Schedule.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.spot_gold_market_operation_ts_message = ProtoField.new("Spot Gold Market Operation Ts Message", "koscom.mdcsrealtime.commodities.exture.v2.021.spotgoldmarketoperationtsmessage", ftypes.STRING, nil, nil, nil, "Spot Gold Market Operation TS.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.spot_gold_market_operation_ts_plus_quote_message = ProtoField.new("Spot Gold Market Operation Ts Plus Quote Message", "koscom.mdcsrealtime.commodities.exture.v2.021.spotgoldmarketoperationtsplusquotemessage", ftypes.STRING, nil, nil, nil, "Spot Gold Market Operation TS plus Quote. Session-state event followed by full quote state.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.spot_gold_negotiated_trade_message = ProtoField.new("Spot Gold Negotiated Trade Message", "koscom.mdcsrealtime.commodities.exture.v2.021.spotgoldnegotiatedtrademessage", ftypes.STRING, nil, nil, nil, "Spot Gold Negotiated Trade Data.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.spot_gold_order_filled_message = ProtoField.new("Spot Gold Order Filled Message", "koscom.mdcsrealtime.commodities.exture.v2.021.spotgoldorderfilledmessage", ftypes.STRING, nil, nil, nil, "Spot Gold Order Filled. Real-time trade prints with running totals.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.spot_gold_order_filled_plus_quote_message = ProtoField.new("Spot Gold Order Filled Plus Quote Message", "koscom.mdcsrealtime.commodities.exture.v2.021.spotgoldorderfilledplusquotemessage", ftypes.STRING, nil, nil, nil, "Spot Gold Order Filled plus Quote. Trade print followed by full quote state.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.spot_gold_quote_message = ProtoField.new("Spot Gold Quote Message", "koscom.mdcsrealtime.commodities.exture.v2.021.spotgoldquotemessage", ftypes.STRING, nil, nil, nil, "Spot Gold Quote. Multi-level bid/ask quotes for Spot Gold.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.spot_gold_random_end_message = ProtoField.new("Spot Gold Random End Message", "koscom.mdcsrealtime.commodities.exture.v2.021.spotgoldrandomendmessage", ftypes.STRING, nil, nil, nil, "Spot Gold Random End. Reports random extension of the call auction window when conditional random-end is triggered.")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.spot_gold_snapshot_message = ProtoField.new("Spot Gold Snapshot Message", "koscom.mdcsrealtime.commodities.exture.v2.021.spotgoldsnapshotmessage", ftypes.STRING, nil, nil, nil, "Spot Gold Market Data Snapshot. Periodic full state snapshot.")

-- Koscom MdcsRealtime Commodities 2.021 Session Messages
omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.polling_data_message = ProtoField.new("Polling Data Message", "koscom.mdcsrealtime.commodities.exture.v2.021.pollingdatamessage", ftypes.STRING, nil, nil, nil, "Polling data transmitted at one-minute intervals on every market data feed. Carries Current Time as a heartbeat.")

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number = ProtoExpert.new("koscom.mdcsrealtime.commodities.exture.v2.021.notanumber", "Ascii digits field holding no number", expert.group.PROTOCOL, expert.severity.WARN)

-----------------------------------------------------------------------
-- Koscom MdcsRealtime Commodities Exture 2.021 Formatting
-----------------------------------------------------------------------

-- Text field character encoding (Wireshark ENC_ constant)
koscom_mdcsrealtime_commodities_exture_v2_021.text_encoding = ENC_EUC_KR


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Koscom MdcsRealtime Commodities Exture 2.021 Element Dissection Options
show.application_messages = true
show.structs = true
show.session_messages = true
show.padding = false

-- Register Koscom MdcsRealtime Commodities Exture 2.021 Show Options
omi_koscom_mdcsrealtime_commodities_exture_v2_021.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.prefs.show_session_messages = Pref.bool("Show Session Messages", show.session_messages, "Parse and add Session Messages to protocol tree")
omi_koscom_mdcsrealtime_commodities_exture_v2_021.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")

-- Handle changed preferences
function omi_koscom_mdcsrealtime_commodities_exture_v2_021.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_koscom_mdcsrealtime_commodities_exture_v2_021.prefs.show_application_messages then
    show.application_messages = omi_koscom_mdcsrealtime_commodities_exture_v2_021.prefs.show_application_messages
  end
  if show.padding ~= omi_koscom_mdcsrealtime_commodities_exture_v2_021.prefs.show_padding then
    show.padding = omi_koscom_mdcsrealtime_commodities_exture_v2_021.prefs.show_padding
  end
  if show.session_messages ~= omi_koscom_mdcsrealtime_commodities_exture_v2_021.prefs.show_session_messages then
    show.session_messages = omi_koscom_mdcsrealtime_commodities_exture_v2_021.prefs.show_session_messages
  end
  if show.structs ~= omi_koscom_mdcsrealtime_commodities_exture_v2_021.prefs.show_structs then
    show.structs = omi_koscom_mdcsrealtime_commodities_exture_v2_021.prefs.show_structs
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

-- is every character a digit
is_digits = function(str)
  if str:len() == 0 then
    return false
  end

  for index = 1, str:len() do
    local byte = str:byte(index)

    if byte < 0x30 or byte > 0x39 then
      return false
    end
  end

  return true
end

-- the number a digit run of implied decimal places spells
format_implied_decimal_text = function(str, places)
  local digits = trim_left_spaces(str)
  local sign = ""
  local first = digits:sub(1, 1)

  if first == "-" or first == "+" then
    sign = first
    digits = digits:sub(2)
  end

  if not is_digits(digits) then
    return nil
  end

  digits = trim_left_zeros(digits)

  while digits:len() <= places do
    digits = "0"..digits
  end

  return sign..digits:sub(1, digits:len() - places).."."..digits:sub(-places)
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

-- ascii digits as a signed 64 bit value, nil when the run is no number
ascii_to_int64 = function(str)
  -- One pattern for the padding, the sign and the leading zeros
  local sign, significant = str:match("^%s*(%-?)0*(%d+)%s*$")

  if significant == nil then
    return nil
  end

  local value = Int64.new(sign..significant)

  -- Int64.new stops at its limit rather than failing, so a wider run is read back
  if #significant > 18 and tostring(value) ~= sign..significant then
    return nil
  end

  return value
end


-----------------------------------------------------------------------
-- Koscom MdcsRealtime Commodities Exture 2.021 Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- A Designated Number For An Issue: A designated number for each issue on a daily basis -
-- Market(Information Product) : KOSPI(Securities A, Securities C), KOSDAQ(Securities B),
-- KONEX(Securities B), Derivatives(DRV A), Spot Gold(Commodit.

koscom_mdcsrealtime_commodities_exture_v2_021.a_designated_number_for_an_issue = {}

-- Size: A Designated Number For An Issue
koscom_mdcsrealtime_commodities_exture_v2_021.a_designated_number_for_an_issue.size = 6

-- Display: A Designated Number For An Issue
koscom_mdcsrealtime_commodities_exture_v2_021.a_designated_number_for_an_issue.display = function(value)
  return "A Designated Number For An Issue: "..value
end

-- Dissect: A Designated Number For An Issue
koscom_mdcsrealtime_commodities_exture_v2_021.a_designated_number_for_an_issue.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.a_designated_number_for_an_issue.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.a_designated_number_for_an_issue, range, value, "A Designated Number For An Issue: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "A Designated Number For An Issue is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.a_designated_number_for_an_issue.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.a_designated_number_for_an_issue, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- A Representative Issue To Calculate Base Price: A Representative Issue to Calculate Base Price.

koscom_mdcsrealtime_commodities_exture_v2_021.a_representative_issue_to_calculate_base_price = {}

-- Size: A Representative Issue To Calculate Base Price
koscom_mdcsrealtime_commodities_exture_v2_021.a_representative_issue_to_calculate_base_price.size = 12

-- Display: A Representative Issue To Calculate Base Price
koscom_mdcsrealtime_commodities_exture_v2_021.a_representative_issue_to_calculate_base_price.display = function(value)
  return "A Representative Issue To Calculate Base Price: "..value
end

-- Dissect: A Representative Issue To Calculate Base Price
koscom_mdcsrealtime_commodities_exture_v2_021.a_representative_issue_to_calculate_base_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.a_representative_issue_to_calculate_base_price.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_commodities_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_commodities_exture_v2_021.a_representative_issue_to_calculate_base_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.a_representative_issue_to_calculate_base_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Abbreviated Issue Code: Abbreviated Issue Code.

koscom_mdcsrealtime_commodities_exture_v2_021.abbreviated_issue_code = {}

-- Size: Abbreviated Issue Code
koscom_mdcsrealtime_commodities_exture_v2_021.abbreviated_issue_code.size = 9

-- Display: Abbreviated Issue Code
koscom_mdcsrealtime_commodities_exture_v2_021.abbreviated_issue_code.display = function(value)
  return "Abbreviated Issue Code: "..value
end

-- Dissect: Abbreviated Issue Code
koscom_mdcsrealtime_commodities_exture_v2_021.abbreviated_issue_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.abbreviated_issue_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_commodities_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_commodities_exture_v2_021.abbreviated_issue_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.abbreviated_issue_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Abbreviated Issue Name: Abbreviated issue Name.

koscom_mdcsrealtime_commodities_exture_v2_021.abbreviated_issue_name = {}

-- Size: Abbreviated Issue Name
koscom_mdcsrealtime_commodities_exture_v2_021.abbreviated_issue_name.size = 40

-- Display: Abbreviated Issue Name
koscom_mdcsrealtime_commodities_exture_v2_021.abbreviated_issue_name.display = function(value)
  return "Abbreviated Issue Name: "..value
end

-- Dissect: Abbreviated Issue Name
koscom_mdcsrealtime_commodities_exture_v2_021.abbreviated_issue_name.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.abbreviated_issue_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_commodities_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_commodities_exture_v2_021.abbreviated_issue_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.abbreviated_issue_name, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Abbreviated Issue Name In En: Abbreviated issue Name in EN.

koscom_mdcsrealtime_commodities_exture_v2_021.abbreviated_issue_name_in_en = {}

-- Size: Abbreviated Issue Name In En
koscom_mdcsrealtime_commodities_exture_v2_021.abbreviated_issue_name_in_en.size = 40

-- Display: Abbreviated Issue Name In En
koscom_mdcsrealtime_commodities_exture_v2_021.abbreviated_issue_name_in_en.display = function(value)
  return "Abbreviated Issue Name In En: "..value
end

-- Dissect: Abbreviated Issue Name In En
koscom_mdcsrealtime_commodities_exture_v2_021.abbreviated_issue_name_in_en.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.abbreviated_issue_name_in_en.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_commodities_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_commodities_exture_v2_021.abbreviated_issue_name_in_en.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.abbreviated_issue_name_in_en, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Accumulated Cash: Accumulated cash position (26 ASCII digits with 6 implied decimal places).

koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_cash = {}

-- Size: Accumulated Cash
koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_cash.size = 26

-- Display: Accumulated Cash
koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_cash.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_cash.size):string()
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
koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_cash.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_cash.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.accumulated_cash, range, value, "Accumulated Cash: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Accumulated Cash is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_cash.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.accumulated_cash, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Accumulated Trading Value Long: Accumulated trading value Trading value=trading amount*trading
-- price.

koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_trading_value_long = {}

-- Size: Accumulated Trading Value Long
koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_trading_value_long.size = 22

-- Display: Accumulated Trading Value Long
koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_trading_value_long.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_trading_value_long.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Accumulated Trading Value Long: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 3 then
    return "Accumulated Trading Value Long: "..text.." (expected 3 places)"
  end

  return "Accumulated Trading Value Long: "..text
end

-- Dissect: Accumulated Trading Value Long
koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_trading_value_long.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_trading_value_long.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.accumulated_trading_value_long, range, value, "Accumulated Trading Value Long: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Accumulated Trading Value Long is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_trading_value_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.accumulated_trading_value_long, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Accumulated Trading Value Short: Accumulated trading value of the index constituents (12 ASCII
-- digits). Unit: Million KRW.

koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_trading_value_short = {}

-- Size: Accumulated Trading Value Short
koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_trading_value_short.size = 12

-- Display: Accumulated Trading Value Short
koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_trading_value_short.display = function(value)
  return "Accumulated Trading Value Short: "..value
end

-- Dissect: Accumulated Trading Value Short
koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_trading_value_short.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_trading_value_short.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.accumulated_trading_value_short, range, value, "Accumulated Trading Value Short: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Accumulated Trading Value Short is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_trading_value_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.accumulated_trading_value_short, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Accumulated Trading Volume: Accumulated Trading Volume.

koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_trading_volume = {}

-- Size: Accumulated Trading Volume
koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_trading_volume.size = 12

-- Display: Accumulated Trading Volume
koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_trading_volume.display = function(value)
  return "Accumulated Trading Volume: "..value
end

-- Dissect: Accumulated Trading Volume
koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_trading_volume.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_trading_volume.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.accumulated_trading_volume, range, value, "Accumulated Trading Volume: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Accumulated Trading Volume is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_trading_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.accumulated_trading_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Allowance Offset Type Code: Allowance Offset Type Code.

koscom_mdcsrealtime_commodities_exture_v2_021.allowance_offset_type_code = {}

-- Size: Allowance Offset Type Code
koscom_mdcsrealtime_commodities_exture_v2_021.allowance_offset_type_code.size = 1

-- Parse: Allowance Offset Type Code
koscom_mdcsrealtime_commodities_exture_v2_021.allowance_offset_type_code.parse = TvbRange.string

-- Display: Allowance Offset Type Code
koscom_mdcsrealtime_commodities_exture_v2_021.allowance_offset_type_code.display = function(value)
  return "Allowance Offset Type Code: "..value
end

-- Dissect: Allowance Offset Type Code
koscom_mdcsrealtime_commodities_exture_v2_021.allowance_offset_type_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.allowance_offset_type_code.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_commodities_exture_v2_021.allowance_offset_type_code.parse(range, koscom_mdcsrealtime_commodities_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_commodities_exture_v2_021.allowance_offset_type_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.allowance_offset_type_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- An Issue Of Which Base Price Is Settled With A Todays Single Price: Y/N to an Issue of which base
-- price is settled with a today's single price.

koscom_mdcsrealtime_commodities_exture_v2_021.an_issue_of_which_base_price_is_settled_with_a_todays_single_price = {}

-- Size: An Issue Of Which Base Price Is Settled With A Todays Single Price
koscom_mdcsrealtime_commodities_exture_v2_021.an_issue_of_which_base_price_is_settled_with_a_todays_single_price.size = 1

-- Parse: An Issue Of Which Base Price Is Settled With A Todays Single Price
koscom_mdcsrealtime_commodities_exture_v2_021.an_issue_of_which_base_price_is_settled_with_a_todays_single_price.parse = TvbRange.string

-- Display: An Issue Of Which Base Price Is Settled With A Todays Single Price
koscom_mdcsrealtime_commodities_exture_v2_021.an_issue_of_which_base_price_is_settled_with_a_todays_single_price.labels = {
  ["Y"] = "An Issue Of Which Base Price Is Settled With A Todays Single Price: Yes (Y)",
  ["N"] = "An Issue Of Which Base Price Is Settled With A Todays Single Price: No (N)",
}

koscom_mdcsrealtime_commodities_exture_v2_021.an_issue_of_which_base_price_is_settled_with_a_todays_single_price.display = function(value)
  return koscom_mdcsrealtime_commodities_exture_v2_021.an_issue_of_which_base_price_is_settled_with_a_todays_single_price.labels[value] or "An Issue Of Which Base Price Is Settled With A Todays Single Price: Unknown("..value..")"
end

-- Dissect: An Issue Of Which Base Price Is Settled With A Todays Single Price
koscom_mdcsrealtime_commodities_exture_v2_021.an_issue_of_which_base_price_is_settled_with_a_todays_single_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.an_issue_of_which_base_price_is_settled_with_a_todays_single_price.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_commodities_exture_v2_021.an_issue_of_which_base_price_is_settled_with_a_todays_single_price.parse(range, koscom_mdcsrealtime_commodities_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_commodities_exture_v2_021.an_issue_of_which_base_price_is_settled_with_a_todays_single_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.an_issue_of_which_base_price_is_settled_with_a_todays_single_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Appraisal Ratio Of Substitute Price: Appraisal ratio of substitute price.

koscom_mdcsrealtime_commodities_exture_v2_021.appraisal_ratio_of_substitute_price = {}

-- Size: Appraisal Ratio Of Substitute Price
koscom_mdcsrealtime_commodities_exture_v2_021.appraisal_ratio_of_substitute_price.size = 13

-- Display: Appraisal Ratio Of Substitute Price
koscom_mdcsrealtime_commodities_exture_v2_021.appraisal_ratio_of_substitute_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.appraisal_ratio_of_substitute_price.size):string()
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
koscom_mdcsrealtime_commodities_exture_v2_021.appraisal_ratio_of_substitute_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.appraisal_ratio_of_substitute_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.appraisal_ratio_of_substitute_price, range, value, "Appraisal Ratio Of Substitute Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Appraisal Ratio Of Substitute Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.appraisal_ratio_of_substitute_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.appraisal_ratio_of_substitute_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ask Level 1 Price: The best ask.

koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_1_price = {}

-- Size: Ask Level 1 Price
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_1_price.size = 11

-- Display: Ask Level 1 Price
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_1_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_1_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Ask Level 1 Price: No Value"
  end

  return "Ask Level 1 Price: "..text
end

-- Dissect: Ask Level 1 Price
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_1_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_1_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_1_price, range, value, "Ask Level 1 Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Ask Level 1 Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_1_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_1_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ask Level 1 Volume: The best ask volume.

koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_1_volume = {}

-- Size: Ask Level 1 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_1_volume.size = 12

-- Display: Ask Level 1 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_1_volume.display = function(value)
  return "Ask Level 1 Volume: "..value
end

-- Dissect: Ask Level 1 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_1_volume.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_1_volume.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_1_volume, range, value, "Ask Level 1 Volume: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Ask Level 1 Volume is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_1_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_1_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ask Level 10 Price: The tenth highest ask price.

koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_10_price = {}

-- Size: Ask Level 10 Price
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_10_price.size = 11

-- Display: Ask Level 10 Price
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_10_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_10_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Ask Level 10 Price: No Value"
  end

  return "Ask Level 10 Price: "..text
end

-- Dissect: Ask Level 10 Price
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_10_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_10_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_10_price, range, value, "Ask Level 10 Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Ask Level 10 Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_10_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_10_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ask Level 10 Volume: The tenth highest ask volume.

koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_10_volume = {}

-- Size: Ask Level 10 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_10_volume.size = 12

-- Display: Ask Level 10 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_10_volume.display = function(value)
  return "Ask Level 10 Volume: "..value
end

-- Dissect: Ask Level 10 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_10_volume.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_10_volume.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_10_volume, range, value, "Ask Level 10 Volume: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Ask Level 10 Volume is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_10_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_10_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ask Level 2 Price: The second highest ask price.

koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_2_price = {}

-- Size: Ask Level 2 Price
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_2_price.size = 11

-- Display: Ask Level 2 Price
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_2_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_2_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Ask Level 2 Price: No Value"
  end

  return "Ask Level 2 Price: "..text
end

-- Dissect: Ask Level 2 Price
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_2_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_2_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_2_price, range, value, "Ask Level 2 Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Ask Level 2 Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_2_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_2_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ask Level 2 Volume: The second highest ask volume.

koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_2_volume = {}

-- Size: Ask Level 2 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_2_volume.size = 12

-- Display: Ask Level 2 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_2_volume.display = function(value)
  return "Ask Level 2 Volume: "..value
end

-- Dissect: Ask Level 2 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_2_volume.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_2_volume.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_2_volume, range, value, "Ask Level 2 Volume: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Ask Level 2 Volume is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_2_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_2_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ask Level 3 Price: The third highest ask price.

koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_3_price = {}

-- Size: Ask Level 3 Price
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_3_price.size = 11

-- Display: Ask Level 3 Price
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_3_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_3_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Ask Level 3 Price: No Value"
  end

  return "Ask Level 3 Price: "..text
end

-- Dissect: Ask Level 3 Price
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_3_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_3_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_3_price, range, value, "Ask Level 3 Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Ask Level 3 Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_3_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_3_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ask Level 3 Volume: The third highest ask volume.

koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_3_volume = {}

-- Size: Ask Level 3 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_3_volume.size = 12

-- Display: Ask Level 3 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_3_volume.display = function(value)
  return "Ask Level 3 Volume: "..value
end

-- Dissect: Ask Level 3 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_3_volume.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_3_volume.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_3_volume, range, value, "Ask Level 3 Volume: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Ask Level 3 Volume is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_3_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_3_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ask Level 4 Price: The fourth highest ask price.

koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_4_price = {}

-- Size: Ask Level 4 Price
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_4_price.size = 11

-- Display: Ask Level 4 Price
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_4_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_4_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Ask Level 4 Price: No Value"
  end

  return "Ask Level 4 Price: "..text
end

-- Dissect: Ask Level 4 Price
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_4_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_4_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_4_price, range, value, "Ask Level 4 Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Ask Level 4 Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_4_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_4_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ask Level 4 Volume: The fourth highest ask volume.

koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_4_volume = {}

-- Size: Ask Level 4 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_4_volume.size = 12

-- Display: Ask Level 4 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_4_volume.display = function(value)
  return "Ask Level 4 Volume: "..value
end

-- Dissect: Ask Level 4 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_4_volume.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_4_volume.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_4_volume, range, value, "Ask Level 4 Volume: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Ask Level 4 Volume is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_4_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_4_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ask Level 5 Price: The fifth highest ask price.

koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_5_price = {}

-- Size: Ask Level 5 Price
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_5_price.size = 11

-- Display: Ask Level 5 Price
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_5_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_5_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Ask Level 5 Price: No Value"
  end

  return "Ask Level 5 Price: "..text
end

-- Dissect: Ask Level 5 Price
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_5_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_5_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_5_price, range, value, "Ask Level 5 Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Ask Level 5 Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_5_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_5_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ask Level 5 Volume: The fifth highest ask volume.

koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_5_volume = {}

-- Size: Ask Level 5 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_5_volume.size = 12

-- Display: Ask Level 5 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_5_volume.display = function(value)
  return "Ask Level 5 Volume: "..value
end

-- Dissect: Ask Level 5 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_5_volume.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_5_volume.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_5_volume, range, value, "Ask Level 5 Volume: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Ask Level 5 Volume is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_5_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_5_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ask Level 6 Price: The sixth highest ask price.

koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_6_price = {}

-- Size: Ask Level 6 Price
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_6_price.size = 11

-- Display: Ask Level 6 Price
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_6_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_6_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Ask Level 6 Price: No Value"
  end

  return "Ask Level 6 Price: "..text
end

-- Dissect: Ask Level 6 Price
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_6_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_6_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_6_price, range, value, "Ask Level 6 Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Ask Level 6 Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_6_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_6_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ask Level 6 Volume: The sixth highest ask volume.

koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_6_volume = {}

-- Size: Ask Level 6 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_6_volume.size = 12

-- Display: Ask Level 6 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_6_volume.display = function(value)
  return "Ask Level 6 Volume: "..value
end

-- Dissect: Ask Level 6 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_6_volume.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_6_volume.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_6_volume, range, value, "Ask Level 6 Volume: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Ask Level 6 Volume is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_6_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_6_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ask Level 7 Price: The seventh highest ask price.

koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_7_price = {}

-- Size: Ask Level 7 Price
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_7_price.size = 11

-- Display: Ask Level 7 Price
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_7_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_7_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Ask Level 7 Price: No Value"
  end

  return "Ask Level 7 Price: "..text
end

-- Dissect: Ask Level 7 Price
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_7_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_7_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_7_price, range, value, "Ask Level 7 Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Ask Level 7 Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_7_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_7_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ask Level 7 Volume: The seventh highest ask volume.

koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_7_volume = {}

-- Size: Ask Level 7 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_7_volume.size = 12

-- Display: Ask Level 7 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_7_volume.display = function(value)
  return "Ask Level 7 Volume: "..value
end

-- Dissect: Ask Level 7 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_7_volume.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_7_volume.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_7_volume, range, value, "Ask Level 7 Volume: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Ask Level 7 Volume is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_7_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_7_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ask Level 8 Price: The eighth highest ask price.

koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_8_price = {}

-- Size: Ask Level 8 Price
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_8_price.size = 11

-- Display: Ask Level 8 Price
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_8_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_8_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Ask Level 8 Price: No Value"
  end

  return "Ask Level 8 Price: "..text
end

-- Dissect: Ask Level 8 Price
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_8_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_8_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_8_price, range, value, "Ask Level 8 Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Ask Level 8 Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_8_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_8_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ask Level 8 Volume: The eighth highest ask volume.

koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_8_volume = {}

-- Size: Ask Level 8 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_8_volume.size = 12

-- Display: Ask Level 8 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_8_volume.display = function(value)
  return "Ask Level 8 Volume: "..value
end

-- Dissect: Ask Level 8 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_8_volume.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_8_volume.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_8_volume, range, value, "Ask Level 8 Volume: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Ask Level 8 Volume is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_8_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_8_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ask Level 9 Price: The ninth highest ask price.

koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_9_price = {}

-- Size: Ask Level 9 Price
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_9_price.size = 11

-- Display: Ask Level 9 Price
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_9_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_9_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Ask Level 9 Price: No Value"
  end

  return "Ask Level 9 Price: "..text
end

-- Dissect: Ask Level 9 Price
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_9_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_9_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_9_price, range, value, "Ask Level 9 Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Ask Level 9 Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_9_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_9_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ask Level 9 Volume: The ninth highest ask volume.

koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_9_volume = {}

-- Size: Ask Level 9 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_9_volume.size = 12

-- Display: Ask Level 9 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_9_volume.display = function(value)
  return "Ask Level 9 Volume: "..value
end

-- Dissect: Ask Level 9 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_9_volume.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_9_volume.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_9_volume, range, value, "Ask Level 9 Volume: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Ask Level 9 Volume is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_9_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_level_9_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ask Quote: 999999V999 ex) : " 1209855".

koscom_mdcsrealtime_commodities_exture_v2_021.ask_quote = {}

-- Size: Ask Quote
koscom_mdcsrealtime_commodities_exture_v2_021.ask_quote.size = 9

-- Display: Ask Quote
koscom_mdcsrealtime_commodities_exture_v2_021.ask_quote.display = function(value, buffer, offset, packet, parent)
  local text = format_implied_decimal_text(buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.ask_quote.size):string(), 3)

  if text == nil then
    return "Ask Quote: "..tostring(value)
  end

  return "Ask Quote: "..text
end

-- Dissect: Ask Quote
koscom_mdcsrealtime_commodities_exture_v2_021.ask_quote.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.ask_quote.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_quote, range, value, "Ask Quote: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Ask Quote is not a number: '"..range:string().."'")
    return offset + length, value
  end
  value = value/1000

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.ask_quote.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.ask_quote, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Auction Bid Volume: Auction_Bid Volume.

koscom_mdcsrealtime_commodities_exture_v2_021.auction_bid_volume = {}

-- Size: Auction Bid Volume
koscom_mdcsrealtime_commodities_exture_v2_021.auction_bid_volume.size = 12

-- Display: Auction Bid Volume
koscom_mdcsrealtime_commodities_exture_v2_021.auction_bid_volume.display = function(value)
  return "Auction Bid Volume: "..value
end

-- Dissect: Auction Bid Volume
koscom_mdcsrealtime_commodities_exture_v2_021.auction_bid_volume.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.auction_bid_volume.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.auction_bid_volume, range, value, "Auction Bid Volume: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Auction Bid Volume is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.auction_bid_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.auction_bid_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Auction Price: Auction Price.

koscom_mdcsrealtime_commodities_exture_v2_021.auction_price = {}

-- Size: Auction Price
koscom_mdcsrealtime_commodities_exture_v2_021.auction_price.size = 11

-- Display: Auction Price
koscom_mdcsrealtime_commodities_exture_v2_021.auction_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.auction_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Auction Price: No Value"
  end

  return "Auction Price: "..text
end

-- Dissect: Auction Price
koscom_mdcsrealtime_commodities_exture_v2_021.auction_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.auction_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.auction_price, range, value, "Auction Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Auction Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.auction_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.auction_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Auction Volume: Auction Volume.

koscom_mdcsrealtime_commodities_exture_v2_021.auction_volume = {}

-- Size: Auction Volume
koscom_mdcsrealtime_commodities_exture_v2_021.auction_volume.size = 12

-- Display: Auction Volume
koscom_mdcsrealtime_commodities_exture_v2_021.auction_volume.display = function(value)
  return "Auction Volume: "..value
end

-- Dissect: Auction Volume
koscom_mdcsrealtime_commodities_exture_v2_021.auction_volume.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.auction_volume.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.auction_volume, range, value, "Auction Volume: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Auction Volume is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.auction_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.auction_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Average Convexity: Average convexity across the index constituents (16 ASCII digits with 6
-- implied decimal places).

koscom_mdcsrealtime_commodities_exture_v2_021.average_convexity = {}

-- Size: Average Convexity
koscom_mdcsrealtime_commodities_exture_v2_021.average_convexity.size = 16

-- Display: Average Convexity
koscom_mdcsrealtime_commodities_exture_v2_021.average_convexity.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.average_convexity.size):string()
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
koscom_mdcsrealtime_commodities_exture_v2_021.average_convexity.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.average_convexity.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.average_convexity, range, value, "Average Convexity: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Average Convexity is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.average_convexity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.average_convexity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Average Coupon Price: Average coupon price (16 ASCII digits with 6 implied decimal places).

koscom_mdcsrealtime_commodities_exture_v2_021.average_coupon_price = {}

-- Size: Average Coupon Price
koscom_mdcsrealtime_commodities_exture_v2_021.average_coupon_price.size = 16

-- Display: Average Coupon Price
koscom_mdcsrealtime_commodities_exture_v2_021.average_coupon_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.average_coupon_price.size):string()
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
koscom_mdcsrealtime_commodities_exture_v2_021.average_coupon_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.average_coupon_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.average_coupon_price, range, value, "Average Coupon Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Average Coupon Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.average_coupon_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.average_coupon_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Average Current Yield: Average current yield (16 ASCII digits with 6 implied decimal places).

koscom_mdcsrealtime_commodities_exture_v2_021.average_current_yield = {}

-- Size: Average Current Yield
koscom_mdcsrealtime_commodities_exture_v2_021.average_current_yield.size = 16

-- Display: Average Current Yield
koscom_mdcsrealtime_commodities_exture_v2_021.average_current_yield.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.average_current_yield.size):string()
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
koscom_mdcsrealtime_commodities_exture_v2_021.average_current_yield.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.average_current_yield.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.average_current_yield, range, value, "Average Current Yield: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Average Current Yield is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.average_current_yield.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.average_current_yield, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Average Duration: Average duration across the index constituents (16 ASCII digits with 6 implied
-- decimal places).

koscom_mdcsrealtime_commodities_exture_v2_021.average_duration = {}

-- Size: Average Duration
koscom_mdcsrealtime_commodities_exture_v2_021.average_duration.size = 16

-- Display: Average Duration
koscom_mdcsrealtime_commodities_exture_v2_021.average_duration.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.average_duration.size):string()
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
koscom_mdcsrealtime_commodities_exture_v2_021.average_duration.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.average_duration.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.average_duration, range, value, "Average Duration: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Average Duration is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.average_duration.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.average_duration, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Average Forward Ytm: Average forward yield to maturity (7 ASCII digits with 3 implied decimal
-- places). Unit: percent.

koscom_mdcsrealtime_commodities_exture_v2_021.average_forward_ytm = {}

-- Size: Average Forward Ytm
koscom_mdcsrealtime_commodities_exture_v2_021.average_forward_ytm.size = 7

-- Display: Average Forward Ytm
koscom_mdcsrealtime_commodities_exture_v2_021.average_forward_ytm.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.average_forward_ytm.size):string()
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
koscom_mdcsrealtime_commodities_exture_v2_021.average_forward_ytm.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.average_forward_ytm.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.average_forward_ytm, range, value, "Average Forward Ytm: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Average Forward Ytm is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.average_forward_ytm.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.average_forward_ytm, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Average Remaining Maturity Price: Average remaining maturity (16 ASCII digits with 6 implied
-- decimal places). Unit: year.

koscom_mdcsrealtime_commodities_exture_v2_021.average_remaining_maturity_price = {}

-- Size: Average Remaining Maturity Price
koscom_mdcsrealtime_commodities_exture_v2_021.average_remaining_maturity_price.size = 16

-- Display: Average Remaining Maturity Price
koscom_mdcsrealtime_commodities_exture_v2_021.average_remaining_maturity_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.average_remaining_maturity_price.size):string()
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
koscom_mdcsrealtime_commodities_exture_v2_021.average_remaining_maturity_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.average_remaining_maturity_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.average_remaining_maturity_price, range, value, "Average Remaining Maturity Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Average Remaining Maturity Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.average_remaining_maturity_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.average_remaining_maturity_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Average Spread: Magnitude of the average spread (16 ASCII digits with 6 implied decimal places).

koscom_mdcsrealtime_commodities_exture_v2_021.average_spread = {}

-- Size: Average Spread
koscom_mdcsrealtime_commodities_exture_v2_021.average_spread.size = 16

-- Display: Average Spread
koscom_mdcsrealtime_commodities_exture_v2_021.average_spread.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.average_spread.size):string()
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
koscom_mdcsrealtime_commodities_exture_v2_021.average_spread.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.average_spread.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.average_spread, range, value, "Average Spread: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Average Spread is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.average_spread.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.average_spread, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Average Spread Sign: Sign of the average spread. '+' ascended, ' ' unchanged, '-' declined.

koscom_mdcsrealtime_commodities_exture_v2_021.average_spread_sign = {}

-- Size: Average Spread Sign
koscom_mdcsrealtime_commodities_exture_v2_021.average_spread_sign.size = 1

-- Parse: Average Spread Sign
koscom_mdcsrealtime_commodities_exture_v2_021.average_spread_sign.parse = TvbRange.string

-- Display: Average Spread Sign
koscom_mdcsrealtime_commodities_exture_v2_021.average_spread_sign.display = function(value)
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
koscom_mdcsrealtime_commodities_exture_v2_021.average_spread_sign.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.average_spread_sign.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_commodities_exture_v2_021.average_spread_sign.parse(range, koscom_mdcsrealtime_commodities_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_commodities_exture_v2_021.average_spread_sign.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.average_spread_sign, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Average Yld: Average yield across the index constituents (16 ASCII digits with 6 implied decimal
-- places). Unit: percent.

koscom_mdcsrealtime_commodities_exture_v2_021.average_yld = {}

-- Size: Average Yld
koscom_mdcsrealtime_commodities_exture_v2_021.average_yld.size = 16

-- Display: Average Yld
koscom_mdcsrealtime_commodities_exture_v2_021.average_yld.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.average_yld.size):string()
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
koscom_mdcsrealtime_commodities_exture_v2_021.average_yld.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.average_yld.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.average_yld, range, value, "Average Yld: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Average Yld is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.average_yld.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.average_yld, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Average Ytm: Average yield to maturity (7 ASCII digits with 3 implied decimal places). Unit:
-- percent.

koscom_mdcsrealtime_commodities_exture_v2_021.average_ytm = {}

-- Size: Average Ytm
koscom_mdcsrealtime_commodities_exture_v2_021.average_ytm.size = 7

-- Display: Average Ytm
koscom_mdcsrealtime_commodities_exture_v2_021.average_ytm.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.average_ytm.size):string()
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
koscom_mdcsrealtime_commodities_exture_v2_021.average_ytm.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.average_ytm.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.average_ytm, range, value, "Average Ytm: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Average Ytm is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.average_ytm.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.average_ytm, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Base Date: Base date for the index calculation in YYYYMMDD format.

koscom_mdcsrealtime_commodities_exture_v2_021.base_date = {}

-- Size: Base Date
koscom_mdcsrealtime_commodities_exture_v2_021.base_date.size = 8

-- Display: Base Date
koscom_mdcsrealtime_commodities_exture_v2_021.base_date.display = function(value)
  if #value < 8 then
    return "Base Date: "..value
  end

  return "Base Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Base Date
koscom_mdcsrealtime_commodities_exture_v2_021.base_date.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.base_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_commodities_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_commodities_exture_v2_021.base_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.base_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Base Price: A base price of a day. A base price to calculate a upper/lower price.

koscom_mdcsrealtime_commodities_exture_v2_021.base_price = {}

-- Size: Base Price
koscom_mdcsrealtime_commodities_exture_v2_021.base_price.size = 11

-- Display: Base Price
koscom_mdcsrealtime_commodities_exture_v2_021.base_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.base_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Base Price: No Value"
  end

  return "Base Price: "..text
end

-- Dissect: Base Price
koscom_mdcsrealtime_commodities_exture_v2_021.base_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.base_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.base_price, range, value, "Base Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Base Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.base_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.base_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Base Time: Base time for the index calculation in HHMMSS format.

koscom_mdcsrealtime_commodities_exture_v2_021.base_time = {}

-- Size: Base Time
koscom_mdcsrealtime_commodities_exture_v2_021.base_time.size = 6

-- Parse: Base Time
koscom_mdcsrealtime_commodities_exture_v2_021.base_time.parse = TvbRange.string

-- Display: Base Time
koscom_mdcsrealtime_commodities_exture_v2_021.base_time.display = function(value)
  if #value < 6 then
    return "Base Time: "..value
  end

  return "Base Time: "..value:sub(1, 2)..":"..value:sub(3, 4)..":"..value:sub(5, 6)
end

-- Dissect: Base Time
koscom_mdcsrealtime_commodities_exture_v2_021.base_time.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.base_time.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_commodities_exture_v2_021.base_time.parse(range, koscom_mdcsrealtime_commodities_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_commodities_exture_v2_021.base_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.base_time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Basis Price: Basis price of the constituent (10 ASCII digits with 2 implied decimal places).

koscom_mdcsrealtime_commodities_exture_v2_021.basis_price = {}

-- Size: Basis Price
koscom_mdcsrealtime_commodities_exture_v2_021.basis_price.size = 10

-- Display: Basis Price
koscom_mdcsrealtime_commodities_exture_v2_021.basis_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.basis_price.size):string()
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
koscom_mdcsrealtime_commodities_exture_v2_021.basis_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.basis_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.basis_price, range, value, "Basis Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Basis Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.basis_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.basis_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Level 1 Price: The best bid.

koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_1_price = {}

-- Size: Bid Level 1 Price
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_1_price.size = 11

-- Display: Bid Level 1 Price
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_1_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_1_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Bid Level 1 Price: No Value"
  end

  return "Bid Level 1 Price: "..text
end

-- Dissect: Bid Level 1 Price
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_1_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_1_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_1_price, range, value, "Bid Level 1 Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Bid Level 1 Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_1_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_1_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Level 1 Volume: The best bid volume.

koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_1_volume = {}

-- Size: Bid Level 1 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_1_volume.size = 12

-- Display: Bid Level 1 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_1_volume.display = function(value)
  return "Bid Level 1 Volume: "..value
end

-- Dissect: Bid Level 1 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_1_volume.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_1_volume.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_1_volume, range, value, "Bid Level 1 Volume: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Bid Level 1 Volume is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_1_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_1_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Level 10 Price: The tenth lowest bid price.

koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_10_price = {}

-- Size: Bid Level 10 Price
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_10_price.size = 11

-- Display: Bid Level 10 Price
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_10_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_10_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Bid Level 10 Price: No Value"
  end

  return "Bid Level 10 Price: "..text
end

-- Dissect: Bid Level 10 Price
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_10_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_10_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_10_price, range, value, "Bid Level 10 Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Bid Level 10 Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_10_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_10_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Level 10 Volume: The tenth lowest bid volume.

koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_10_volume = {}

-- Size: Bid Level 10 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_10_volume.size = 12

-- Display: Bid Level 10 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_10_volume.display = function(value)
  return "Bid Level 10 Volume: "..value
end

-- Dissect: Bid Level 10 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_10_volume.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_10_volume.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_10_volume, range, value, "Bid Level 10 Volume: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Bid Level 10 Volume is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_10_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_10_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Level 2 Price: The second lowest bid price.

koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_2_price = {}

-- Size: Bid Level 2 Price
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_2_price.size = 11

-- Display: Bid Level 2 Price
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_2_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_2_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Bid Level 2 Price: No Value"
  end

  return "Bid Level 2 Price: "..text
end

-- Dissect: Bid Level 2 Price
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_2_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_2_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_2_price, range, value, "Bid Level 2 Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Bid Level 2 Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_2_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_2_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Level 2 Volume: The second lowest bid volume.

koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_2_volume = {}

-- Size: Bid Level 2 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_2_volume.size = 12

-- Display: Bid Level 2 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_2_volume.display = function(value)
  return "Bid Level 2 Volume: "..value
end

-- Dissect: Bid Level 2 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_2_volume.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_2_volume.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_2_volume, range, value, "Bid Level 2 Volume: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Bid Level 2 Volume is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_2_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_2_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Level 3 Price: The third lowest bid price.

koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_3_price = {}

-- Size: Bid Level 3 Price
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_3_price.size = 11

-- Display: Bid Level 3 Price
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_3_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_3_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Bid Level 3 Price: No Value"
  end

  return "Bid Level 3 Price: "..text
end

-- Dissect: Bid Level 3 Price
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_3_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_3_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_3_price, range, value, "Bid Level 3 Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Bid Level 3 Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_3_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_3_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Level 3 Volume: The third lowest bid volume.

koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_3_volume = {}

-- Size: Bid Level 3 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_3_volume.size = 12

-- Display: Bid Level 3 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_3_volume.display = function(value)
  return "Bid Level 3 Volume: "..value
end

-- Dissect: Bid Level 3 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_3_volume.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_3_volume.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_3_volume, range, value, "Bid Level 3 Volume: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Bid Level 3 Volume is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_3_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_3_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Level 4 Price: The fourth lowest bid price.

koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_4_price = {}

-- Size: Bid Level 4 Price
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_4_price.size = 11

-- Display: Bid Level 4 Price
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_4_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_4_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Bid Level 4 Price: No Value"
  end

  return "Bid Level 4 Price: "..text
end

-- Dissect: Bid Level 4 Price
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_4_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_4_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_4_price, range, value, "Bid Level 4 Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Bid Level 4 Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_4_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_4_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Level 4 Volume: The fourth lowest bid volume.

koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_4_volume = {}

-- Size: Bid Level 4 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_4_volume.size = 12

-- Display: Bid Level 4 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_4_volume.display = function(value)
  return "Bid Level 4 Volume: "..value
end

-- Dissect: Bid Level 4 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_4_volume.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_4_volume.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_4_volume, range, value, "Bid Level 4 Volume: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Bid Level 4 Volume is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_4_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_4_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Level 5 Price: The fifth lowest bid price.

koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_5_price = {}

-- Size: Bid Level 5 Price
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_5_price.size = 11

-- Display: Bid Level 5 Price
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_5_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_5_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Bid Level 5 Price: No Value"
  end

  return "Bid Level 5 Price: "..text
end

-- Dissect: Bid Level 5 Price
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_5_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_5_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_5_price, range, value, "Bid Level 5 Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Bid Level 5 Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_5_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_5_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Level 5 Volume: The fifth lowest bid volume.

koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_5_volume = {}

-- Size: Bid Level 5 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_5_volume.size = 12

-- Display: Bid Level 5 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_5_volume.display = function(value)
  return "Bid Level 5 Volume: "..value
end

-- Dissect: Bid Level 5 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_5_volume.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_5_volume.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_5_volume, range, value, "Bid Level 5 Volume: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Bid Level 5 Volume is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_5_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_5_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Level 6 Price: The sixth lowest bid price.

koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_6_price = {}

-- Size: Bid Level 6 Price
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_6_price.size = 11

-- Display: Bid Level 6 Price
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_6_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_6_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Bid Level 6 Price: No Value"
  end

  return "Bid Level 6 Price: "..text
end

-- Dissect: Bid Level 6 Price
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_6_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_6_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_6_price, range, value, "Bid Level 6 Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Bid Level 6 Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_6_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_6_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Level 6 Volume: The sixth lowest bid volume.

koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_6_volume = {}

-- Size: Bid Level 6 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_6_volume.size = 12

-- Display: Bid Level 6 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_6_volume.display = function(value)
  return "Bid Level 6 Volume: "..value
end

-- Dissect: Bid Level 6 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_6_volume.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_6_volume.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_6_volume, range, value, "Bid Level 6 Volume: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Bid Level 6 Volume is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_6_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_6_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Level 7 Price: The seventh lowest bid price.

koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_7_price = {}

-- Size: Bid Level 7 Price
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_7_price.size = 11

-- Display: Bid Level 7 Price
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_7_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_7_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Bid Level 7 Price: No Value"
  end

  return "Bid Level 7 Price: "..text
end

-- Dissect: Bid Level 7 Price
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_7_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_7_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_7_price, range, value, "Bid Level 7 Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Bid Level 7 Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_7_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_7_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Level 7 Volume: The seventh lowest bid volume.

koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_7_volume = {}

-- Size: Bid Level 7 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_7_volume.size = 12

-- Display: Bid Level 7 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_7_volume.display = function(value)
  return "Bid Level 7 Volume: "..value
end

-- Dissect: Bid Level 7 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_7_volume.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_7_volume.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_7_volume, range, value, "Bid Level 7 Volume: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Bid Level 7 Volume is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_7_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_7_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Level 8 Price: The eighth lowest bid price.

koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_8_price = {}

-- Size: Bid Level 8 Price
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_8_price.size = 11

-- Display: Bid Level 8 Price
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_8_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_8_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Bid Level 8 Price: No Value"
  end

  return "Bid Level 8 Price: "..text
end

-- Dissect: Bid Level 8 Price
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_8_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_8_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_8_price, range, value, "Bid Level 8 Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Bid Level 8 Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_8_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_8_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Level 8 Volume: The eighth lowest bid volume.

koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_8_volume = {}

-- Size: Bid Level 8 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_8_volume.size = 12

-- Display: Bid Level 8 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_8_volume.display = function(value)
  return "Bid Level 8 Volume: "..value
end

-- Dissect: Bid Level 8 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_8_volume.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_8_volume.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_8_volume, range, value, "Bid Level 8 Volume: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Bid Level 8 Volume is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_8_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_8_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Level 9 Price: The ninth lowest bid price.

koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_9_price = {}

-- Size: Bid Level 9 Price
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_9_price.size = 11

-- Display: Bid Level 9 Price
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_9_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_9_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Bid Level 9 Price: No Value"
  end

  return "Bid Level 9 Price: "..text
end

-- Dissect: Bid Level 9 Price
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_9_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_9_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_9_price, range, value, "Bid Level 9 Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Bid Level 9 Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_9_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_9_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Level 9 Volume: The ninth lowest bid volume.

koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_9_volume = {}

-- Size: Bid Level 9 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_9_volume.size = 12

-- Display: Bid Level 9 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_9_volume.display = function(value)
  return "Bid Level 9 Volume: "..value
end

-- Dissect: Bid Level 9 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_9_volume.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_9_volume.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_9_volume, range, value, "Bid Level 9 Volume: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Bid Level 9 Volume is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_9_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_level_9_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Quote: 999999V999 ex) : " 1209855".

koscom_mdcsrealtime_commodities_exture_v2_021.bid_quote = {}

-- Size: Bid Quote
koscom_mdcsrealtime_commodities_exture_v2_021.bid_quote.size = 9

-- Display: Bid Quote
koscom_mdcsrealtime_commodities_exture_v2_021.bid_quote.display = function(value, buffer, offset, packet, parent)
  local text = format_implied_decimal_text(buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.bid_quote.size):string(), 3)

  if text == nil then
    return "Bid Quote: "..tostring(value)
  end

  return "Bid Quote: "..text
end

-- Dissect: Bid Quote
koscom_mdcsrealtime_commodities_exture_v2_021.bid_quote.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.bid_quote.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_quote, range, value, "Bid Quote: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Bid Quote is not a number: '"..range:string().."'")
    return offset + length, value
  end
  value = value/1000

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.bid_quote.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_quote, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid To Cover Ratio: Bid-to-cover Ratio.

koscom_mdcsrealtime_commodities_exture_v2_021.bid_to_cover_ratio = {}

-- Size: Bid To Cover Ratio
koscom_mdcsrealtime_commodities_exture_v2_021.bid_to_cover_ratio.size = 11

-- Display: Bid To Cover Ratio
koscom_mdcsrealtime_commodities_exture_v2_021.bid_to_cover_ratio.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.bid_to_cover_ratio.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Bid To Cover Ratio: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 2 then
    return "Bid To Cover Ratio: "..text.." (expected 2 places)"
  end

  return "Bid To Cover Ratio: "..text
end

-- Dissect: Bid To Cover Ratio
koscom_mdcsrealtime_commodities_exture_v2_021.bid_to_cover_ratio.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.bid_to_cover_ratio.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_to_cover_ratio, range, value, "Bid To Cover Ratio: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Bid To Cover Ratio is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.bid_to_cover_ratio.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bid_to_cover_ratio, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Block Trading Lower Limit Price: Lower Limit Price of Block Trading After hours.

koscom_mdcsrealtime_commodities_exture_v2_021.block_trading_lower_limit_price = {}

-- Size: Block Trading Lower Limit Price
koscom_mdcsrealtime_commodities_exture_v2_021.block_trading_lower_limit_price.size = 11

-- Display: Block Trading Lower Limit Price
koscom_mdcsrealtime_commodities_exture_v2_021.block_trading_lower_limit_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.block_trading_lower_limit_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Block Trading Lower Limit Price: No Value"
  end

  return "Block Trading Lower Limit Price: "..text
end

-- Dissect: Block Trading Lower Limit Price
koscom_mdcsrealtime_commodities_exture_v2_021.block_trading_lower_limit_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.block_trading_lower_limit_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.block_trading_lower_limit_price, range, value, "Block Trading Lower Limit Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Block Trading Lower Limit Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.block_trading_lower_limit_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.block_trading_lower_limit_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Block Trading Upper Limit Price: Upper Limit Price of Block Trading After hours.

koscom_mdcsrealtime_commodities_exture_v2_021.block_trading_upper_limit_price = {}

-- Size: Block Trading Upper Limit Price
koscom_mdcsrealtime_commodities_exture_v2_021.block_trading_upper_limit_price.size = 11

-- Display: Block Trading Upper Limit Price
koscom_mdcsrealtime_commodities_exture_v2_021.block_trading_upper_limit_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.block_trading_upper_limit_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Block Trading Upper Limit Price: No Value"
  end

  return "Block Trading Upper Limit Price: "..text
end

-- Dissect: Block Trading Upper Limit Price
koscom_mdcsrealtime_commodities_exture_v2_021.block_trading_upper_limit_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.block_trading_upper_limit_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.block_trading_upper_limit_price, range, value, "Block Trading Upper Limit Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Block Trading Upper Limit Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.block_trading_upper_limit_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.block_trading_upper_limit_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Board Event Group Code: Board Event Group Code (Bitwise operation) ▦▦ Code ▦▦ 1: A regular Issue
-- (Not an issue on the last trading day) 2: An issue on the Last trading day 4: A regular issue
-- (Not a discrete-time traded issue.

koscom_mdcsrealtime_commodities_exture_v2_021.board_event_group_code = {}

-- Size: Board Event Group Code
koscom_mdcsrealtime_commodities_exture_v2_021.board_event_group_code.size = 5

-- Display: Board Event Group Code
koscom_mdcsrealtime_commodities_exture_v2_021.board_event_group_code.display = function(value)
  return "Board Event Group Code: "..value
end

-- Dissect: Board Event Group Code
koscom_mdcsrealtime_commodities_exture_v2_021.board_event_group_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.board_event_group_code.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.board_event_group_code, range, value, "Board Event Group Code: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Board Event Group Code is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.board_event_group_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.board_event_group_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Board Event Id: An ID indicates an event that occurs on a Board in a designated time.

koscom_mdcsrealtime_commodities_exture_v2_021.board_event_id = {}

-- Size: Board Event Id
koscom_mdcsrealtime_commodities_exture_v2_021.board_event_id.size = 3

-- Display: Board Event Id
koscom_mdcsrealtime_commodities_exture_v2_021.board_event_id.labels = {
  ["AA1"] = "Board Event Id: Start Of Opening Single Price Session (AA1)",
  ["AB1"] = "Board Event Id: Start Of Trading Ab 1 (AB1)",
  ["AB2"] = "Board Event Id: End Of Trading Ab 2 (AB2)",
  ["AC2"] = "Board Event Id: End Of Closing Single Price Session (AC2)",
  ["AD1"] = "Board Event Id: Start Of Order Reception (AD1)",
  ["AD2"] = "Board Event Id: End Of Single Price Session (AD2)",
  ["AD3"] = "Board Event Id: Single Price Session Trading Execution Command (AD3)",
  ["AE1"] = "Board Event Id: Resumption After Temporary Halt (AE1)",
  ["AE8"] = "Board Event Id: Market Temporary Halt (AE8)",
  ["AF1"] = "Board Event Id: Resumption After Stocks Cb (AF1)",
  ["AF6"] = "Board Event Id: Warning Of Stocks Cb (AF6)",
  ["AF7"] = "Board Event Id: Releasing A Warning Of Stocks Cb (AF7)",
  ["AF8"] = "Board Event Id: Halting Stocks Cb (AF8)",
  ["AG1"] = "Board Event Id: Resumption After Futures Cb (AG1)",
  ["AG6"] = "Board Event Id: Warning Of Futures Cb (AG6)",
  ["AG7"] = "Board Event Id: Releasing A Warning Of Futures Cb (AG7)",
  ["AG8"] = "Board Event Id: Halting Futures Cb (AG8)",
  ["AH8"] = "Board Event Id: Order Reception Halt (AH8)",
  ["AH9"] = "Board Event Id: Order Reception Resumption (AH9)",
  ["AJ3"] = "Board Event Id: Random End Execution (AJ3)",
  ["AL4"] = "Board Event Id: Program Trading Pre Disclosure Closing (AL4)",
  ["AL5"] = "Board Event Id: Program Trading Post Disclosure Closing (AL5)",
  ["ALA"] = "Board Event Id: Allowance Of Post Disclosure Program Trading Sell Order (ALA)",
  ["ALB"] = "Board Event Id: Allowance Post Disclosure Program Trading Buy Order (ALB)",
  ["AM2"] = "Board Event Id: End Of Treasury Stock Order (AM2)",
  ["AN6"] = "Board Event Id: Warning Of Sidecar Sell (AN6)",
  ["AN7"] = "Board Event Id: Removal Of Sidecar Sell Warning (AN7)",
  ["AN8"] = "Board Event Id: Sidecar Sell Triggering (AN8)",
  ["AN9"] = "Board Event Id: Release Sidecar Sell Triggering (AN9)",
  ["AO6"] = "Board Event Id: Warning Of Sidecar Buy (AO6)",
  ["AO7"] = "Board Event Id: Removal Of Sidecar Buy Warning (AO7)",
  ["AO8"] = "Board Event Id: Sidecar Buy Triggering (AO8)",
  ["AO9"] = "Board Event Id: Release Sidecar Buy Triggering (AO9)",
  ["AQ3"] = "Board Event Id: Market Closing (AQ3)",
  ["AS8"] = "Board Event Id: Shutdown Trigger (AS8)",
  ["AT6"] = "Board Event Id: Price Limit Range Expansion Notice (AT6)",
  ["BB1"] = "Board Event Id: Start Of Trading Bb 1 (BB1)",
  ["BC1"] = "Board Event Id: Start Of Closing Single Price Session (BC1)",
  ["BD3"] = "Board Event Id: Regular Single Price Execution Command (BD3)",
  ["BE9"] = "Board Event Id: Resumption Of Continuous Trading After Temporary Market Halt (BE9)",
  ["BF9"] = "Board Event Id: Resumption Of Trading After Circuit Breaker (BF9)",
  ["BG9"] = "Board Event Id: Resumption Of Trading After Circuit Breaker Futures (BG9)",
  ["CC1"] = "Board Event Id: Start Of Closing Price Discrete Time Trading 30 Mins (CC1)",
  ["CD1"] = "Board Event Id: Start Of Discrete Time Trading (CD1)",
  ["CD3"] = "Board Event Id: Discrete Time Trading 30 Mins (CD3)",
  ["DB2"] = "Board Event Id: Last Trading Day (DB2)",
  ["DC1"] = "Board Event Id: Start Of Last Trading Day Closing Price Session (DC1)",
  ["DC2"] = "Board Event Id: End Of Last Trading Day Session (DC2)",
  ["EC1"] = "Board Event Id: Resumption Of Auction By Closing Single Price After Trading Halt (EC1)",
  ["EH8"] = "Board Event Id: Order Reception Halt Issue Wide (EH8)",
  ["EH9"] = "Board Event Id: Order Reception Resumption Issue Wide (EH9)",
  ["EI1"] = "Board Event Id: Resumption After Trading Halt (EI1)",
  ["EI8"] = "Board Event Id: Trading Halt (EI8)",
  ["EI9"] = "Board Event Id: Resumption Of Auction After Trading Halt (EI9)",
  ["EP2"] = "Board Event Id: Knock Out Trading Halt (EP2)",
  ["FH8"] = "Board Event Id: Group Order Acceptance Halt (FH8)",
  ["FH9"] = "Board Event Id: Group Order Acceptance Release (FH9)",
  ["GC1"] = "Board Event Id: Start Of Closing Price Discrete Time Trading 10 Mins (GC1)",
  ["GD1"] = "Board Event Id: Start Of Discrete Time Trading 10 Mins (GD1)",
  ["GD3"] = "Board Event Id: Discrete Time Trading 10 Mins (GD3)",
  ["GT1"] = "Board Event Id: Gt Order Calculation (GT1)",
  ["N01"] = "Board Event Id: Start Of Trading N 01 (N01)",
  ["N02"] = "Board Event Id: End Of Refusal Of Consignment (N02)",
  ["N03"] = "Board Event Id: End Of Trading N 03 (N03)",
}

koscom_mdcsrealtime_commodities_exture_v2_021.board_event_id.display = function(value)
  return koscom_mdcsrealtime_commodities_exture_v2_021.board_event_id.labels[value] or "Board Event Id: Unknown("..value..")"
end

-- Dissect: Board Event Id
koscom_mdcsrealtime_commodities_exture_v2_021.board_event_id.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.board_event_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_commodities_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_commodities_exture_v2_021.board_event_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.board_event_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Board Id: The Board ID refers to each Board in which an issue is traded under different trading
-- schedules and rules. Individual issue can be traded on more than two Boards under each Board's
-- schedule and with d.

koscom_mdcsrealtime_commodities_exture_v2_021.board_id = {}

-- Size: Board Id
koscom_mdcsrealtime_commodities_exture_v2_021.board_id.size = 2

-- Display: Board Id
koscom_mdcsrealtime_commodities_exture_v2_021.board_id.labels = {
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

koscom_mdcsrealtime_commodities_exture_v2_021.board_id.display = function(value)
  return koscom_mdcsrealtime_commodities_exture_v2_021.board_id.labels[value] or "Board Id: Unknown("..value..")"
end

-- Dissect: Board Id
koscom_mdcsrealtime_commodities_exture_v2_021.board_id.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.board_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_commodities_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_commodities_exture_v2_021.board_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.board_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bond Index Id: Bond index identifier. Examples: BGG01T (KTB Index), BGG03T (KTB 10Y Index).

koscom_mdcsrealtime_commodities_exture_v2_021.bond_index_id = {}

-- Size: Bond Index Id
koscom_mdcsrealtime_commodities_exture_v2_021.bond_index_id.size = 6

-- Display: Bond Index Id
koscom_mdcsrealtime_commodities_exture_v2_021.bond_index_id.labels = {
  ["BGG01T"] = "Bond Index Id: Ktb Index (BGG01T)",
  ["BGG03T"] = "Bond Index Id: Ktb 10y Index (BGG03T)",
}

koscom_mdcsrealtime_commodities_exture_v2_021.bond_index_id.display = function(value)
  return koscom_mdcsrealtime_commodities_exture_v2_021.bond_index_id.labels[value] or "Bond Index Id: Unknown("..value..")"
end

-- Dissect: Bond Index Id
koscom_mdcsrealtime_commodities_exture_v2_021.bond_index_id.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.bond_index_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_commodities_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_commodities_exture_v2_021.bond_index_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bond_index_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Business Date: Business Date.

koscom_mdcsrealtime_commodities_exture_v2_021.business_date = {}

-- Size: Business Date
koscom_mdcsrealtime_commodities_exture_v2_021.business_date.size = 8

-- Display: Business Date
koscom_mdcsrealtime_commodities_exture_v2_021.business_date.display = function(value)
  if #value < 8 then
    return "Business Date: "..value
  end

  return "Business Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Business Date
koscom_mdcsrealtime_commodities_exture_v2_021.business_date.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.business_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_commodities_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_commodities_exture_v2_021.business_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.business_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Calculating Date: Calculation date in YYYYMMDD format.

koscom_mdcsrealtime_commodities_exture_v2_021.calculating_date = {}

-- Size: Calculating Date
koscom_mdcsrealtime_commodities_exture_v2_021.calculating_date.size = 8

-- Display: Calculating Date
koscom_mdcsrealtime_commodities_exture_v2_021.calculating_date.display = function(value)
  if #value < 8 then
    return "Calculating Date: "..value
  end

  return "Calculating Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Calculating Date
koscom_mdcsrealtime_commodities_exture_v2_021.calculating_date.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.calculating_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_commodities_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_commodities_exture_v2_021.calculating_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.calculating_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Calculating Time: Calculation time in HHMMSS plus two trailing spaces.

koscom_mdcsrealtime_commodities_exture_v2_021.calculating_time = {}

-- Size: Calculating Time
koscom_mdcsrealtime_commodities_exture_v2_021.calculating_time.size = 8

-- Display: Calculating Time
koscom_mdcsrealtime_commodities_exture_v2_021.calculating_time.display = function(value)
  if #value < 6 then
    return "Calculating Time: "..value
  end

  return "Calculating Time: "..value:sub(1, 2)..":"..value:sub(3, 4)..":"..value:sub(5, 6)
end

-- Dissect: Calculating Time
koscom_mdcsrealtime_commodities_exture_v2_021.calculating_time.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.calculating_time.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_commodities_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_commodities_exture_v2_021.calculating_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.calculating_time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Calculation Time: Index calculation time as HHMMSS, or a session code.

koscom_mdcsrealtime_commodities_exture_v2_021.calculation_time = {}

-- Size: Calculation Time
koscom_mdcsrealtime_commodities_exture_v2_021.calculation_time.size = 6

-- Parse: Calculation Time
koscom_mdcsrealtime_commodities_exture_v2_021.calculation_time.parse = TvbRange.string

-- Display: Calculation Time
koscom_mdcsrealtime_commodities_exture_v2_021.calculation_time.labels = {
  ["PREJJJ"] = "Calculation Time: Pre-Opening (PREJJJ)",
  ["JUNJJJ"] = "Calculation Time: Market Close (JUNJJJ)",
  ["EXTJJJ"] = "Calculation Time: Off-Hours Close (EXTJJJ)",
}

koscom_mdcsrealtime_commodities_exture_v2_021.calculation_time.display = function(value)
  local label = koscom_mdcsrealtime_commodities_exture_v2_021.calculation_time.labels[value]
  if label then
    return label
  end

  if #value < 6 then
    return "Calculation Time: "..value
  end

  return "Calculation Time: "..value:sub(1, 2)..":"..value:sub(3, 4)..":"..value:sub(5, 6)
end

-- Dissect: Calculation Time
koscom_mdcsrealtime_commodities_exture_v2_021.calculation_time.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.calculation_time.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_commodities_exture_v2_021.calculation_time.parse(range, koscom_mdcsrealtime_commodities_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_commodities_exture_v2_021.calculation_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.calculation_time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Call Re Investment Index Weight: Weighted call re-investment index value (16 ASCII digits with 6
-- implied decimal places).

koscom_mdcsrealtime_commodities_exture_v2_021.call_re_investment_index_weight = {}

-- Size: Call Re Investment Index Weight
koscom_mdcsrealtime_commodities_exture_v2_021.call_re_investment_index_weight.size = 16

-- Display: Call Re Investment Index Weight
koscom_mdcsrealtime_commodities_exture_v2_021.call_re_investment_index_weight.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.call_re_investment_index_weight.size):string()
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
koscom_mdcsrealtime_commodities_exture_v2_021.call_re_investment_index_weight.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.call_re_investment_index_weight.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.call_re_investment_index_weight, range, value, "Call Re Investment Index Weight: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Call Re Investment Index Weight is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.call_re_investment_index_weight.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.call_re_investment_index_weight, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Call Re-Investment Index Krx: Call re-investment index value (16 ASCII digits with 6 implied
-- decimal places).

koscom_mdcsrealtime_commodities_exture_v2_021.call_reinvestment_index_krx = {}

-- Size: Call Re-Investment Index Krx
koscom_mdcsrealtime_commodities_exture_v2_021.call_reinvestment_index_krx.size = 16

-- Display: Call Re-Investment Index Krx
koscom_mdcsrealtime_commodities_exture_v2_021.call_reinvestment_index_krx.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.call_reinvestment_index_krx.size):string()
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
koscom_mdcsrealtime_commodities_exture_v2_021.call_reinvestment_index_krx.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.call_reinvestment_index_krx.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.call_reinvestment_index_krx, range, value, "Call Re-Investment Index Krx: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Call Re-Investment Index Krx is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.call_reinvestment_index_krx.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.call_reinvestment_index_krx, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Call Re-Investment Index Ktb: Call re-investment index (11 ASCII digits with 4 implied decimal
-- places).

koscom_mdcsrealtime_commodities_exture_v2_021.call_reinvestment_index_ktb = {}

-- Size: Call Re-Investment Index Ktb
koscom_mdcsrealtime_commodities_exture_v2_021.call_reinvestment_index_ktb.size = 11

-- Display: Call Re-Investment Index Ktb
koscom_mdcsrealtime_commodities_exture_v2_021.call_reinvestment_index_ktb.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.call_reinvestment_index_ktb.size):string()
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
koscom_mdcsrealtime_commodities_exture_v2_021.call_reinvestment_index_ktb.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.call_reinvestment_index_ktb.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.call_reinvestment_index_ktb, range, value, "Call Re-Investment Index Ktb: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Call Re-Investment Index Ktb is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.call_reinvestment_index_ktb.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.call_reinvestment_index_ktb, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cash Inflow: Cash inflow during the calculation period (26 ASCII digits with 6 implied decimal
-- places).

koscom_mdcsrealtime_commodities_exture_v2_021.cash_inflow = {}

-- Size: Cash Inflow
koscom_mdcsrealtime_commodities_exture_v2_021.cash_inflow.size = 26

-- Display: Cash Inflow
koscom_mdcsrealtime_commodities_exture_v2_021.cash_inflow.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.cash_inflow.size):string()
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
koscom_mdcsrealtime_commodities_exture_v2_021.cash_inflow.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.cash_inflow.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.cash_inflow, range, value, "Cash Inflow: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Cash Inflow is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.cash_inflow.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.cash_inflow, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Change From Previous Day: 999999V99 ex) : " 1471".

koscom_mdcsrealtime_commodities_exture_v2_021.change_from_previous_day = {}

-- Size: Change From Previous Day
koscom_mdcsrealtime_commodities_exture_v2_021.change_from_previous_day.size = 9

-- Display: Change From Previous Day
koscom_mdcsrealtime_commodities_exture_v2_021.change_from_previous_day.display = function(value, buffer, offset, packet, parent)
  local text = format_implied_decimal_text(buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.change_from_previous_day.size):string(), 2)

  if text == nil then
    return "Change From Previous Day: "..tostring(value)
  end

  return "Change From Previous Day: "..text
end

-- Dissect: Change From Previous Day
koscom_mdcsrealtime_commodities_exture_v2_021.change_from_previous_day.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.change_from_previous_day.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.change_from_previous_day, range, value, "Change From Previous Day: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Change From Previous Day is not a number: '"..range:string().."'")
    return offset + length, value
  end
  value = value/100

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.change_from_previous_day.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.change_from_previous_day, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Change From Previous Day Sign: +' : up ' ' : steady '-' : down.

koscom_mdcsrealtime_commodities_exture_v2_021.change_from_previous_day_sign = {}

-- Size: Change From Previous Day Sign
koscom_mdcsrealtime_commodities_exture_v2_021.change_from_previous_day_sign.size = 1

-- Parse: Change From Previous Day Sign
koscom_mdcsrealtime_commodities_exture_v2_021.change_from_previous_day_sign.parse = TvbRange.string

-- Display: Change From Previous Day Sign
koscom_mdcsrealtime_commodities_exture_v2_021.change_from_previous_day_sign.display = function(value)
  if value == "+" then
    return "Change From Previous Day Sign: Up (+)"
  end
  if value == " " then
    return "Change From Previous Day Sign: Steady (<whitespace>)"
  end
  if value == "-" then
    return "Change From Previous Day Sign: Down (-)"
  end

  return "Change From Previous Day Sign: Unknown("..value..")"
end

-- Dissect: Change From Previous Day Sign
koscom_mdcsrealtime_commodities_exture_v2_021.change_from_previous_day_sign.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.change_from_previous_day_sign.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_commodities_exture_v2_021.change_from_previous_day_sign.parse(range, koscom_mdcsrealtime_commodities_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_commodities_exture_v2_021.change_from_previous_day_sign.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.change_from_previous_day_sign, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Clean Price: Clean price of the constituent (10 ASCII digits with 2 implied decimal places).

koscom_mdcsrealtime_commodities_exture_v2_021.clean_price = {}

-- Size: Clean Price
koscom_mdcsrealtime_commodities_exture_v2_021.clean_price.size = 10

-- Display: Clean Price
koscom_mdcsrealtime_commodities_exture_v2_021.clean_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.clean_price.size):string()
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
koscom_mdcsrealtime_commodities_exture_v2_021.clean_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.clean_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.clean_price, range, value, "Clean Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Clean Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.clean_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.clean_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Clean Price Index Krx: Clean price index value (16 ASCII digits with 6 implied decimal places).

koscom_mdcsrealtime_commodities_exture_v2_021.clean_price_index_krx = {}

-- Size: Clean Price Index Krx
koscom_mdcsrealtime_commodities_exture_v2_021.clean_price_index_krx.size = 16

-- Display: Clean Price Index Krx
koscom_mdcsrealtime_commodities_exture_v2_021.clean_price_index_krx.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.clean_price_index_krx.size):string()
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
koscom_mdcsrealtime_commodities_exture_v2_021.clean_price_index_krx.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.clean_price_index_krx.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.clean_price_index_krx, range, value, "Clean Price Index Krx: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Clean Price Index Krx is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.clean_price_index_krx.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.clean_price_index_krx, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Clean Price Index Ktb: Clean price index (11 ASCII digits with 4 implied decimal places).

koscom_mdcsrealtime_commodities_exture_v2_021.clean_price_index_ktb = {}

-- Size: Clean Price Index Ktb
koscom_mdcsrealtime_commodities_exture_v2_021.clean_price_index_ktb.size = 11

-- Display: Clean Price Index Ktb
koscom_mdcsrealtime_commodities_exture_v2_021.clean_price_index_ktb.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.clean_price_index_ktb.size):string()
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
koscom_mdcsrealtime_commodities_exture_v2_021.clean_price_index_ktb.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.clean_price_index_ktb.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.clean_price_index_ktb, range, value, "Clean Price Index Ktb: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Clean Price Index Ktb is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.clean_price_index_ktb.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.clean_price_index_ktb, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Clean Price Index Weight: Weighted clean price index value (16 ASCII digits with 6 implied
-- decimal places).

koscom_mdcsrealtime_commodities_exture_v2_021.clean_price_index_weight = {}

-- Size: Clean Price Index Weight
koscom_mdcsrealtime_commodities_exture_v2_021.clean_price_index_weight.size = 16

-- Display: Clean Price Index Weight
koscom_mdcsrealtime_commodities_exture_v2_021.clean_price_index_weight.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.clean_price_index_weight.size):string()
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
koscom_mdcsrealtime_commodities_exture_v2_021.clean_price_index_weight.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.clean_price_index_weight.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.clean_price_index_weight, range, value, "Clean Price Index Weight: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Clean Price Index Weight is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.clean_price_index_weight.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.clean_price_index_weight, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Closing Price Base Price Of Buy In: Closing Price_Base Price of Buy-In.

koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_base_price_of_buy_in = {}

-- Size: Closing Price Base Price Of Buy In
koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_base_price_of_buy_in.size = 11

-- Display: Closing Price Base Price Of Buy In
koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_base_price_of_buy_in.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_base_price_of_buy_in.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Closing Price Base Price Of Buy In: No Value"
  end

  return "Closing Price Base Price Of Buy In: "..text
end

-- Dissect: Closing Price Base Price Of Buy In
koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_base_price_of_buy_in.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_base_price_of_buy_in.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.closing_price_base_price_of_buy_in, range, value, "Closing Price Base Price Of Buy In: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Closing Price Base Price Of Buy In is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_base_price_of_buy_in.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.closing_price_base_price_of_buy_in, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Closing Price Long: Closing price on the day's regular session.

koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_long = {}

-- Size: Closing Price Long
koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_long.size = 11

-- Display: Closing Price Long
koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_long.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_long.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Closing Price Long: No Value"
  end

  return "Closing Price Long: "..text
end

-- Dissect: Closing Price Long
koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_long.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_long.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.closing_price_long, range, value, "Closing Price Long: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Closing Price Long is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.closing_price_long, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Closing Price Lower Limit Of Buy In: Closing Price_Lower Limit of Buy-In.

koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_lower_limit_of_buy_in = {}

-- Size: Closing Price Lower Limit Of Buy In
koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_lower_limit_of_buy_in.size = 11

-- Display: Closing Price Lower Limit Of Buy In
koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_lower_limit_of_buy_in.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_lower_limit_of_buy_in.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Closing Price Lower Limit Of Buy In: No Value"
  end

  return "Closing Price Lower Limit Of Buy In: "..text
end

-- Dissect: Closing Price Lower Limit Of Buy In
koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_lower_limit_of_buy_in.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_lower_limit_of_buy_in.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.closing_price_lower_limit_of_buy_in, range, value, "Closing Price Lower Limit Of Buy In: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Closing Price Lower Limit Of Buy In is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_lower_limit_of_buy_in.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.closing_price_lower_limit_of_buy_in, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Closing Price Short: Average Price of Bid/Ask Quote 999999V999 ex) : " 1209855".

koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_short = {}

-- Size: Closing Price Short
koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_short.size = 9

-- Display: Closing Price Short
koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_short.display = function(value, buffer, offset, packet, parent)
  local text = format_implied_decimal_text(buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_short.size):string(), 3)

  if text == nil then
    return "Closing Price Short: "..tostring(value)
  end

  return "Closing Price Short: "..text
end

-- Dissect: Closing Price Short
koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_short.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_short.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.closing_price_short, range, value, "Closing Price Short: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Closing Price Short is not a number: '"..range:string().."'")
    return offset + length, value
  end
  value = value/1000

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.closing_price_short, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Closing Price Type Code: 1: Closing price 2: Quotation 3: No Trades 4: Quotation of an Issue of
-- which base price is settled with a today's single price.

koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_type_code = {}

-- Size: Closing Price Type Code
koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_type_code.size = 1

-- Display: Closing Price Type Code
koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_type_code.display = function(value)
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
koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_type_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_type_code.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(koscom_mdcsrealtime_commodities_exture_v2_021.text_encoding)
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_type_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.closing_price_type_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Closing Price Upper Limit Of Buy In: Closing Price_Upper Limit of Buy-In.

koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_upper_limit_of_buy_in = {}

-- Size: Closing Price Upper Limit Of Buy In
koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_upper_limit_of_buy_in.size = 11

-- Display: Closing Price Upper Limit Of Buy In
koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_upper_limit_of_buy_in.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_upper_limit_of_buy_in.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Closing Price Upper Limit Of Buy In: No Value"
  end

  return "Closing Price Upper Limit Of Buy In: "..text
end

-- Dissect: Closing Price Upper Limit Of Buy In
koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_upper_limit_of_buy_in.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_upper_limit_of_buy_in.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.closing_price_upper_limit_of_buy_in, range, value, "Closing Price Upper Limit Of Buy In: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Closing Price Upper Limit Of Buy In is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_upper_limit_of_buy_in.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.closing_price_upper_limit_of_buy_in, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Closing Price Weighted Stock Price Average: - Weighted Average is calculated by adding up an
-- issue's aggregated market value, which is part of a certain index or markets, and dividing it
-- with the total shares listed. - Weighted Stock Price Aver.

koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_weighted_stock_price_average = {}

-- Size: Closing Price Weighted Stock Price Average
koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_weighted_stock_price_average.size = 11

-- Display: Closing Price Weighted Stock Price Average
koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_weighted_stock_price_average.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_weighted_stock_price_average.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Closing Price Weighted Stock Price Average: No Value"
  end

  return "Closing Price Weighted Stock Price Average: "..text
end

-- Dissect: Closing Price Weighted Stock Price Average
koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_weighted_stock_price_average.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_weighted_stock_price_average.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.closing_price_weighted_stock_price_average, range, value, "Closing Price Weighted Stock Price Average: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Closing Price Weighted Stock Price Average is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_weighted_stock_price_average.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.closing_price_weighted_stock_price_average, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Conversion Basic Exchange Rate: Provided only in case of "USDKRW" - GOLDKRWGR ex) : " 1209855".

koscom_mdcsrealtime_commodities_exture_v2_021.conversion_basic_exchange_rate = {}

-- Size: Conversion Basic Exchange Rate
koscom_mdcsrealtime_commodities_exture_v2_021.conversion_basic_exchange_rate.size = 9

-- Display: Conversion Basic Exchange Rate
koscom_mdcsrealtime_commodities_exture_v2_021.conversion_basic_exchange_rate.display = function(value)
  return "Conversion Basic Exchange Rate: "..value
end

-- Dissect: Conversion Basic Exchange Rate
koscom_mdcsrealtime_commodities_exture_v2_021.conversion_basic_exchange_rate.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.conversion_basic_exchange_rate.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Holds no value when every byte is a space
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.conversion_basic_exchange_rate, range, value, "Conversion Basic Exchange Rate: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.conversion_basic_exchange_rate, range, value, "Conversion Basic Exchange Rate: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Conversion Basic Exchange Rate is not a number: '"..range:string().."'")
    return offset + length, value
  end
  value = value/1000

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.conversion_basic_exchange_rate.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.conversion_basic_exchange_rate, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Convexity: Bond index average convexity (7 ASCII digits with 3 implied decimal places).

koscom_mdcsrealtime_commodities_exture_v2_021.convexity = {}

-- Size: Convexity
koscom_mdcsrealtime_commodities_exture_v2_021.convexity.size = 7

-- Display: Convexity
koscom_mdcsrealtime_commodities_exture_v2_021.convexity.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.convexity.size):string()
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
koscom_mdcsrealtime_commodities_exture_v2_021.convexity.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.convexity.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.convexity, range, value, "Convexity: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Convexity is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.convexity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.convexity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Currency Code Long: Provided only in case of "USDKRW" - GOLDKRWGR.

koscom_mdcsrealtime_commodities_exture_v2_021.currency_code_long = {}

-- Size: Currency Code Long
koscom_mdcsrealtime_commodities_exture_v2_021.currency_code_long.size = 6

-- Display: Currency Code Long
koscom_mdcsrealtime_commodities_exture_v2_021.currency_code_long.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Currency Code Long: No Value"
  end

  return "Currency Code Long: "..value
end

-- Dissect: Currency Code Long
koscom_mdcsrealtime_commodities_exture_v2_021.currency_code_long.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.currency_code_long.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_commodities_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_commodities_exture_v2_021.currency_code_long.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Currency Code Long: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.currency_code_long, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Currency Code Short: ISO 4217 currency code of the index value.

koscom_mdcsrealtime_commodities_exture_v2_021.currency_code_short = {}

-- Size: Currency Code Short
koscom_mdcsrealtime_commodities_exture_v2_021.currency_code_short.size = 3

-- Display: Currency Code Short
koscom_mdcsrealtime_commodities_exture_v2_021.currency_code_short.labels = {
  ["KRW"] = "Currency Code Short: Korean Won (KRW)",
  ["JPY"] = "Currency Code Short: Japanese Yen (JPY)",
  ["USD"] = "Currency Code Short: Us Dollar (USD)",
  ["HKD"] = "Currency Code Short: Hong Kong Dollar (HKD)",
  ["CNY"] = "Currency Code Short: Chinese Yuan (CNY)",
  ["EUR"] = "Currency Code Short: Euro (EUR)",
  ["GBP"] = "Currency Code Short: British Pound (GBP)",
}

koscom_mdcsrealtime_commodities_exture_v2_021.currency_code_short.display = function(value)
  return koscom_mdcsrealtime_commodities_exture_v2_021.currency_code_short.labels[value] or "Currency Code Short: Unknown("..value..")"
end

-- Dissect: Currency Code Short
koscom_mdcsrealtime_commodities_exture_v2_021.currency_code_short.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.currency_code_short.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_commodities_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_commodities_exture_v2_021.currency_code_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.currency_code_short, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Current Price: The last traded price at the current page.

koscom_mdcsrealtime_commodities_exture_v2_021.current_price = {}

-- Size: Current Price
koscom_mdcsrealtime_commodities_exture_v2_021.current_price.size = 11

-- Display: Current Price
koscom_mdcsrealtime_commodities_exture_v2_021.current_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.current_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Current Price: No Value"
  end

  return "Current Price: "..text
end

-- Dissect: Current Price
koscom_mdcsrealtime_commodities_exture_v2_021.current_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.current_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.current_price, range, value, "Current Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Current Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.current_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.current_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Current Time: Current time in HHMM format, transmitted at one-minute intervals.

koscom_mdcsrealtime_commodities_exture_v2_021.current_time = {}

-- Size: Current Time
koscom_mdcsrealtime_commodities_exture_v2_021.current_time.size = 4

-- Parse: Current Time
koscom_mdcsrealtime_commodities_exture_v2_021.current_time.parse = TvbRange.string

-- Display: Current Time
koscom_mdcsrealtime_commodities_exture_v2_021.current_time.display = function(value)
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
koscom_mdcsrealtime_commodities_exture_v2_021.current_time.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.current_time.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_commodities_exture_v2_021.current_time.parse(range, koscom_mdcsrealtime_commodities_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_commodities_exture_v2_021.current_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.current_time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Data Type: 1 : Real-Time 2 : Closing price.

koscom_mdcsrealtime_commodities_exture_v2_021.data_type = {}

-- Size: Data Type
koscom_mdcsrealtime_commodities_exture_v2_021.data_type.size = 1

-- Parse: Data Type
koscom_mdcsrealtime_commodities_exture_v2_021.data_type.parse = TvbRange.string

-- Display: Data Type
koscom_mdcsrealtime_commodities_exture_v2_021.data_type.labels = {
  ["1"] = "Data Type: Real Time (1)",
  ["2"] = "Data Type: Closing Price (2)",
}

koscom_mdcsrealtime_commodities_exture_v2_021.data_type.display = function(value)
  return koscom_mdcsrealtime_commodities_exture_v2_021.data_type.labels[value] or "Data Type: Unknown("..value..")"
end

-- Dissect: Data Type
koscom_mdcsrealtime_commodities_exture_v2_021.data_type.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.data_type.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_commodities_exture_v2_021.data_type.parse(range, koscom_mdcsrealtime_commodities_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_commodities_exture_v2_021.data_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.data_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Delisting Date: Delisting date for Issues (Spot: the next of a last trading date, Derv: the last
-- payment date).

koscom_mdcsrealtime_commodities_exture_v2_021.delisting_date = {}

-- Size: Delisting Date
koscom_mdcsrealtime_commodities_exture_v2_021.delisting_date.size = 8

-- Display: Delisting Date
koscom_mdcsrealtime_commodities_exture_v2_021.delisting_date.display = function(value)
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
koscom_mdcsrealtime_commodities_exture_v2_021.delisting_date.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.delisting_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_commodities_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_commodities_exture_v2_021.delisting_date.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Delisting Date: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.delisting_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Duration: Bond index average duration (7 ASCII digits with 3 implied decimal places).

koscom_mdcsrealtime_commodities_exture_v2_021.duration = {}

-- Size: Duration
koscom_mdcsrealtime_commodities_exture_v2_021.duration.size = 7

-- Display: Duration
koscom_mdcsrealtime_commodities_exture_v2_021.duration.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.duration.size):string()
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
koscom_mdcsrealtime_commodities_exture_v2_021.duration.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.duration.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.duration, range, value, "Duration: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Duration is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.duration.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.duration, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- End Keyword: End of text sentinel (0xFF).

koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword = {}

-- Size: End Keyword
koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.size = 1

-- Parse: End Keyword
koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.parse = TvbRange.uint

-- Display: End Keyword
koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.labels = {
  [255] = "End Keyword: End Of Message (255)",
}

koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.display = function(value)
  return koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.labels[value] or "End Keyword: Unknown("..value..")"
end

-- Dissect: End Keyword
koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.parse(range)
  local display = koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.end_keyword, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- English Issue Name: English Issue Name.

koscom_mdcsrealtime_commodities_exture_v2_021.english_issue_name = {}

-- Size: English Issue Name
koscom_mdcsrealtime_commodities_exture_v2_021.english_issue_name.size = 80

-- Display: English Issue Name
koscom_mdcsrealtime_commodities_exture_v2_021.english_issue_name.display = function(value)
  return "English Issue Name: "..value
end

-- Dissect: English Issue Name
koscom_mdcsrealtime_commodities_exture_v2_021.english_issue_name.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.english_issue_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_commodities_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_commodities_exture_v2_021.english_issue_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.english_issue_name, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Estimated Trading Price: An estimated trading price before the single price trade session.

koscom_mdcsrealtime_commodities_exture_v2_021.estimated_trading_price = {}

-- Size: Estimated Trading Price
koscom_mdcsrealtime_commodities_exture_v2_021.estimated_trading_price.size = 11

-- Display: Estimated Trading Price
koscom_mdcsrealtime_commodities_exture_v2_021.estimated_trading_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.estimated_trading_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Estimated Trading Price: No Value"
  end

  return "Estimated Trading Price: "..text
end

-- Dissect: Estimated Trading Price
koscom_mdcsrealtime_commodities_exture_v2_021.estimated_trading_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.estimated_trading_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.estimated_trading_price, range, value, "Estimated Trading Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Estimated Trading Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.estimated_trading_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.estimated_trading_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Estimated Trading Volume: An estimated trading volume before the single price trade session.

koscom_mdcsrealtime_commodities_exture_v2_021.estimated_trading_volume = {}

-- Size: Estimated Trading Volume
koscom_mdcsrealtime_commodities_exture_v2_021.estimated_trading_volume.size = 12

-- Display: Estimated Trading Volume
koscom_mdcsrealtime_commodities_exture_v2_021.estimated_trading_volume.display = function(value)
  return "Estimated Trading Volume: "..value
end

-- Dissect: Estimated Trading Volume
koscom_mdcsrealtime_commodities_exture_v2_021.estimated_trading_volume.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.estimated_trading_volume.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.estimated_trading_volume, range, value, "Estimated Trading Volume: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Estimated Trading Volume is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.estimated_trading_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.estimated_trading_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Expected Time Of Expanding Price Limit Range: Expected Time of Expanding Price Limit Range.

koscom_mdcsrealtime_commodities_exture_v2_021.expected_time_of_expanding_price_limit_range = {}

-- Size: Expected Time Of Expanding Price Limit Range
koscom_mdcsrealtime_commodities_exture_v2_021.expected_time_of_expanding_price_limit_range.size = 9

-- Display: Expected Time Of Expanding Price Limit Range
koscom_mdcsrealtime_commodities_exture_v2_021.expected_time_of_expanding_price_limit_range.display = function(value)
  if #value < 9 then
    return "Expected Time Of Expanding Price Limit Range: "..value
  end

  return "Expected Time Of Expanding Price Limit Range: "..value:sub(1, 2)..":"..value:sub(3, 4)..":"..value:sub(5, 6).."."..value:sub(7, 9)
end

-- Dissect: Expected Time Of Expanding Price Limit Range
koscom_mdcsrealtime_commodities_exture_v2_021.expected_time_of_expanding_price_limit_range.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.expected_time_of_expanding_price_limit_range.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_commodities_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_commodities_exture_v2_021.expected_time_of_expanding_price_limit_range.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.expected_time_of_expanding_price_limit_range, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Filler 11: Upper Limit Price on the Single Price Trade in the Off-Hours Session.

koscom_mdcsrealtime_commodities_exture_v2_021.filler_11 = {}

-- Size: Filler 11
koscom_mdcsrealtime_commodities_exture_v2_021.filler_11.size = 11

-- Parse: Filler 11
koscom_mdcsrealtime_commodities_exture_v2_021.filler_11.parse = TvbRange.bytes

-- Display: Filler 11
koscom_mdcsrealtime_commodities_exture_v2_021.filler_11.display = function(value)
  return "Filler 11: "..value
end

-- Dissect: Filler 11
koscom_mdcsrealtime_commodities_exture_v2_021.filler_11.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.filler_11.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_commodities_exture_v2_021.filler_11.parse(range):tohex(false, " ")
  local display = koscom_mdcsrealtime_commodities_exture_v2_021.filler_11.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.filler_11, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Filler 4: Reserved filler. Always 4 ASCII space characters.

koscom_mdcsrealtime_commodities_exture_v2_021.filler_4 = {}

-- Size: Filler 4
koscom_mdcsrealtime_commodities_exture_v2_021.filler_4.size = 4

-- Parse: Filler 4
koscom_mdcsrealtime_commodities_exture_v2_021.filler_4.parse = TvbRange.bytes

-- Display: Filler 4
koscom_mdcsrealtime_commodities_exture_v2_021.filler_4.display = function(value)
  return "Filler 4: "..value
end

-- Dissect: Filler 4
koscom_mdcsrealtime_commodities_exture_v2_021.filler_4.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.filler_4.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_commodities_exture_v2_021.filler_4.parse(range):tohex(false, " ")
  local display = koscom_mdcsrealtime_commodities_exture_v2_021.filler_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.filler_4, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Final Ask Bid Type Code: Ask/Bid Type Code space: order filled with single price 0: N/A 1: ASK 2:
-- BID.

koscom_mdcsrealtime_commodities_exture_v2_021.final_ask_bid_type_code = {}

-- Size: Final Ask Bid Type Code
koscom_mdcsrealtime_commodities_exture_v2_021.final_ask_bid_type_code.size = 1

-- Parse: Final Ask Bid Type Code
koscom_mdcsrealtime_commodities_exture_v2_021.final_ask_bid_type_code.parse = TvbRange.string

-- Display: Final Ask Bid Type Code
koscom_mdcsrealtime_commodities_exture_v2_021.final_ask_bid_type_code.display = function(value)
  if value == " " then
    return "Final Ask Bid Type Code: Single Price (<whitespace>)"
  end
  if value == "0" then
    return "Final Ask Bid Type Code: Not Applicable (0)"
  end
  if value == "1" then
    return "Final Ask Bid Type Code: Ask (1)"
  end
  if value == "2" then
    return "Final Ask Bid Type Code: Bid (2)"
  end

  return "Final Ask Bid Type Code: Unknown("..value..")"
end

-- Dissect: Final Ask Bid Type Code
koscom_mdcsrealtime_commodities_exture_v2_021.final_ask_bid_type_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.final_ask_bid_type_code.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_commodities_exture_v2_021.final_ask_bid_type_code.parse(range, koscom_mdcsrealtime_commodities_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_commodities_exture_v2_021.final_ask_bid_type_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.final_ask_bid_type_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fluctuating Rate: +999999V99 ex1) +1% = " +100" ex2) : -1% = " -100" ex3) : 0% = " 0".

koscom_mdcsrealtime_commodities_exture_v2_021.fluctuating_rate = {}

-- Size: Fluctuating Rate
koscom_mdcsrealtime_commodities_exture_v2_021.fluctuating_rate.size = 9

-- Display: Fluctuating Rate
koscom_mdcsrealtime_commodities_exture_v2_021.fluctuating_rate.display = function(value, buffer, offset, packet, parent)
  local text = format_implied_decimal_text(buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.fluctuating_rate.size):string(), 2)

  if text == nil then
    return "Fluctuating Rate: "..tostring(value)
  end

  return "Fluctuating Rate: "..text
end

-- Dissect: Fluctuating Rate
koscom_mdcsrealtime_commodities_exture_v2_021.fluctuating_rate.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.fluctuating_rate.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.fluctuating_rate, range, value, "Fluctuating Rate: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Fluctuating Rate is not a number: '"..range:string().."'")
    return offset + length, value
  end
  value = value/100

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.fluctuating_rate.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.fluctuating_rate, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Futures Basis Price: Futures basis price (10 ASCII digits with 2 implied decimal places).

koscom_mdcsrealtime_commodities_exture_v2_021.futures_basis_price = {}

-- Size: Futures Basis Price
koscom_mdcsrealtime_commodities_exture_v2_021.futures_basis_price.size = 10

-- Display: Futures Basis Price
koscom_mdcsrealtime_commodities_exture_v2_021.futures_basis_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.futures_basis_price.size):string()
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
koscom_mdcsrealtime_commodities_exture_v2_021.futures_basis_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.futures_basis_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.futures_basis_price, range, value, "Futures Basis Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Futures Basis Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.futures_basis_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.futures_basis_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Group Code: Bond Prime Index Group Code. JA000 group identifier; check the TR-CODE for the
-- specific group.

koscom_mdcsrealtime_commodities_exture_v2_021.group_code = {}

-- Size: Group Code
koscom_mdcsrealtime_commodities_exture_v2_021.group_code.size = 5

-- Display: Group Code
koscom_mdcsrealtime_commodities_exture_v2_021.group_code.labels = {
  ["00000"] = "Group Code: Composite Index (00000)",
  ["10000"] = "Group Code: Ktb (10000)",
}

koscom_mdcsrealtime_commodities_exture_v2_021.group_code.display = function(value)
  return koscom_mdcsrealtime_commodities_exture_v2_021.group_code.labels[value] or "Group Code: Unknown("..value..")"
end

-- Dissect: Group Code
koscom_mdcsrealtime_commodities_exture_v2_021.group_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.group_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_commodities_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_commodities_exture_v2_021.group_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.group_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- High Price: 999999V999 ex) : " 1209855".

koscom_mdcsrealtime_commodities_exture_v2_021.high_price = {}

-- Size: High Price
koscom_mdcsrealtime_commodities_exture_v2_021.high_price.size = 9

-- Display: High Price
koscom_mdcsrealtime_commodities_exture_v2_021.high_price.display = function(value, buffer, offset, packet, parent)
  local text = format_implied_decimal_text(buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.high_price.size):string(), 3)

  if text == nil then
    return "High Price: "..tostring(value)
  end

  return "High Price: "..text
end

-- Dissect: High Price
koscom_mdcsrealtime_commodities_exture_v2_021.high_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.high_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.high_price, range, value, "High Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "High Price is not a number: '"..range:string().."'")
    return offset + length, value
  end
  value = value/1000

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.high_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.high_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Index: Current index value (9 ASCII digits with 2 implied decimal places).

koscom_mdcsrealtime_commodities_exture_v2_021.index = {}

-- Size: Index
koscom_mdcsrealtime_commodities_exture_v2_021.index.size = 9

-- Display: Index
koscom_mdcsrealtime_commodities_exture_v2_021.index.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.index.size):string()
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
koscom_mdcsrealtime_commodities_exture_v2_021.index.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.index.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.index, range, value, "Index: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Index is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.index, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Index Change Against The Previous Day: Magnitude of the index change against the previous day (9
-- ASCII digits with 2 implied decimal places).

koscom_mdcsrealtime_commodities_exture_v2_021.index_change_against_the_previous_day = {}

-- Size: Index Change Against The Previous Day
koscom_mdcsrealtime_commodities_exture_v2_021.index_change_against_the_previous_day.size = 9

-- Display: Index Change Against The Previous Day
koscom_mdcsrealtime_commodities_exture_v2_021.index_change_against_the_previous_day.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.index_change_against_the_previous_day.size):string()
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
koscom_mdcsrealtime_commodities_exture_v2_021.index_change_against_the_previous_day.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.index_change_against_the_previous_day.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.index_change_against_the_previous_day, range, value, "Index Change Against The Previous Day: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Index Change Against The Previous Day is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.index_change_against_the_previous_day.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.index_change_against_the_previous_day, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Index Change Sign Against The Previous Day: Sign of the index change against the previous day.
-- '+' ascended, ' ' unchanged, '-' declined.

koscom_mdcsrealtime_commodities_exture_v2_021.index_change_sign_against_the_previous_day = {}

-- Size: Index Change Sign Against The Previous Day
koscom_mdcsrealtime_commodities_exture_v2_021.index_change_sign_against_the_previous_day.size = 1

-- Parse: Index Change Sign Against The Previous Day
koscom_mdcsrealtime_commodities_exture_v2_021.index_change_sign_against_the_previous_day.parse = TvbRange.string

-- Display: Index Change Sign Against The Previous Day
koscom_mdcsrealtime_commodities_exture_v2_021.index_change_sign_against_the_previous_day.display = function(value)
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
koscom_mdcsrealtime_commodities_exture_v2_021.index_change_sign_against_the_previous_day.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.index_change_sign_against_the_previous_day.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_commodities_exture_v2_021.index_change_sign_against_the_previous_day.parse(range, koscom_mdcsrealtime_commodities_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_commodities_exture_v2_021.index_change_sign_against_the_previous_day.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.index_change_sign_against_the_previous_day, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Index Constituent: Flag identifying whether the security is included in the index. '0' securities
-- are included in the ETF but not in the Index; '1' securities are included in the Index.

koscom_mdcsrealtime_commodities_exture_v2_021.index_constituent = {}

-- Size: Index Constituent
koscom_mdcsrealtime_commodities_exture_v2_021.index_constituent.size = 1

-- Parse: Index Constituent
koscom_mdcsrealtime_commodities_exture_v2_021.index_constituent.parse = TvbRange.string

-- Display: Index Constituent
koscom_mdcsrealtime_commodities_exture_v2_021.index_constituent.labels = {
  ["0"] = "Index Constituent: Included In Etf Not In Index (0)",
  ["1"] = "Index Constituent: Included In Index (1)",
}

koscom_mdcsrealtime_commodities_exture_v2_021.index_constituent.display = function(value)
  return koscom_mdcsrealtime_commodities_exture_v2_021.index_constituent.labels[value] or "Index Constituent: Unknown("..value..")"
end

-- Dissect: Index Constituent
koscom_mdcsrealtime_commodities_exture_v2_021.index_constituent.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.index_constituent.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_commodities_exture_v2_021.index_constituent.parse(range, koscom_mdcsrealtime_commodities_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_commodities_exture_v2_021.index_constituent.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.index_constituent, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Index Id: Index identifier. Refer to Code Table sheet "Index List by Contracts (Real-Time)".

koscom_mdcsrealtime_commodities_exture_v2_021.index_id = {}

-- Size: Index Id
koscom_mdcsrealtime_commodities_exture_v2_021.index_id.size = 6

-- Display: Index Id
koscom_mdcsrealtime_commodities_exture_v2_021.index_id.display = function(value)
  return "Index Id: "..value
end

-- Dissect: Index Id
koscom_mdcsrealtime_commodities_exture_v2_021.index_id.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.index_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_commodities_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_commodities_exture_v2_021.index_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.index_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Index Market Capitalization: Total market capitalization of the index constituents (20 ASCII
-- digits). Unit: KRW.

koscom_mdcsrealtime_commodities_exture_v2_021.index_market_capitalization = {}

-- Size: Index Market Capitalization
koscom_mdcsrealtime_commodities_exture_v2_021.index_market_capitalization.size = 20

-- Display: Index Market Capitalization
koscom_mdcsrealtime_commodities_exture_v2_021.index_market_capitalization.display = function(value)
  return "Index Market Capitalization: "..value
end

-- Dissect: Index Market Capitalization
koscom_mdcsrealtime_commodities_exture_v2_021.index_market_capitalization.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.index_market_capitalization.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.index_market_capitalization, range, value, "Index Market Capitalization: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Index Market Capitalization is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.index_market_capitalization.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.index_market_capitalization, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Index Number Of Securities: Number of constituent securities included in the index (8 ASCII
-- digits).

koscom_mdcsrealtime_commodities_exture_v2_021.index_number_of_securities = {}

-- Size: Index Number Of Securities
koscom_mdcsrealtime_commodities_exture_v2_021.index_number_of_securities.size = 8

-- Display: Index Number Of Securities
koscom_mdcsrealtime_commodities_exture_v2_021.index_number_of_securities.display = function(value)
  return "Index Number Of Securities: "..value
end

-- Dissect: Index Number Of Securities
koscom_mdcsrealtime_commodities_exture_v2_021.index_number_of_securities.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.index_number_of_securities.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.index_number_of_securities, range, value, "Index Number Of Securities: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Index Number Of Securities is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.index_number_of_securities.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.index_number_of_securities, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Isin Code: ISIN Code.

koscom_mdcsrealtime_commodities_exture_v2_021.isin_code = {}

-- Size: Isin Code
koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.size = 12

-- Display: Isin Code
koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Isin Code: No Value"
  end

  return "Isin Code: "..value
end

-- Dissect: Isin Code
koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_commodities_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Isin Code: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.isin_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Isin Code Of A Common Stock: ISIN code of a Common Stock.

koscom_mdcsrealtime_commodities_exture_v2_021.isin_code_of_a_common_stock = {}

-- Size: Isin Code Of A Common Stock
koscom_mdcsrealtime_commodities_exture_v2_021.isin_code_of_a_common_stock.size = 12

-- Display: Isin Code Of A Common Stock
koscom_mdcsrealtime_commodities_exture_v2_021.isin_code_of_a_common_stock.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Isin Code Of A Common Stock: No Value"
  end

  return "Isin Code Of A Common Stock: "..value
end

-- Dissect: Isin Code Of A Common Stock
koscom_mdcsrealtime_commodities_exture_v2_021.isin_code_of_a_common_stock.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.isin_code_of_a_common_stock.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_commodities_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_commodities_exture_v2_021.isin_code_of_a_common_stock.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Isin Code Of A Common Stock: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.isin_code_of_a_common_stock, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Issue Name: Issue Name.

koscom_mdcsrealtime_commodities_exture_v2_021.issue_name = {}

-- Size: Issue Name
koscom_mdcsrealtime_commodities_exture_v2_021.issue_name.size = 80

-- Display: Issue Name
koscom_mdcsrealtime_commodities_exture_v2_021.issue_name.display = function(value)
  return "Issue Name: "..value
end

-- Dissect: Issue Name
koscom_mdcsrealtime_commodities_exture_v2_021.issue_name.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.issue_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_commodities_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_commodities_exture_v2_021.issue_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.issue_name, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Issued Amount: Total issued amount across constituents (20 ASCII digits). Unit: KRW.

koscom_mdcsrealtime_commodities_exture_v2_021.issued_amount = {}

-- Size: Issued Amount
koscom_mdcsrealtime_commodities_exture_v2_021.issued_amount.size = 20

-- Display: Issued Amount
koscom_mdcsrealtime_commodities_exture_v2_021.issued_amount.display = function(value)
  return "Issued Amount: "..value
end

-- Dissect: Issued Amount
koscom_mdcsrealtime_commodities_exture_v2_021.issued_amount.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.issued_amount.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.issued_amount, range, value, "Issued Amount: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Issued Amount is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.issued_amount.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.issued_amount, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Issued Amount Weight: Weighted issued amount (16 ASCII digits with 6 implied decimal places).

koscom_mdcsrealtime_commodities_exture_v2_021.issued_amount_weight = {}

-- Size: Issued Amount Weight
koscom_mdcsrealtime_commodities_exture_v2_021.issued_amount_weight.size = 16

-- Display: Issued Amount Weight
koscom_mdcsrealtime_commodities_exture_v2_021.issued_amount_weight.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.issued_amount_weight.size):string()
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
koscom_mdcsrealtime_commodities_exture_v2_021.issued_amount_weight.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.issued_amount_weight.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.issued_amount_weight, range, value, "Issued Amount Weight: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Issued Amount Weight is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.issued_amount_weight.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.issued_amount_weight, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Job Code Symbol: "GOLDUSDOZ " or "GOLDKRWGR ".

koscom_mdcsrealtime_commodities_exture_v2_021.job_code_symbol = {}

-- Size: Job Code Symbol
koscom_mdcsrealtime_commodities_exture_v2_021.job_code_symbol.size = 16

-- Display: Job Code Symbol
koscom_mdcsrealtime_commodities_exture_v2_021.job_code_symbol.labels = {
  ["GOLDUSDOZ"] = "Job Code Symbol: Goldusdoz (GOLDUSDOZ)",
  ["GOLDKRWGR"] = "Job Code Symbol: Goldkrwgr (GOLDKRWGR)",
}

koscom_mdcsrealtime_commodities_exture_v2_021.job_code_symbol.display = function(value)
  return koscom_mdcsrealtime_commodities_exture_v2_021.job_code_symbol.labels[value] or "Job Code Symbol: Unknown("..value..")"
end

-- Dissect: Job Code Symbol
koscom_mdcsrealtime_commodities_exture_v2_021.job_code_symbol.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.job_code_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_commodities_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_commodities_exture_v2_021.job_code_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.job_code_symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Listing Date: Listing Date of derivatives(CLASS) or issues.

koscom_mdcsrealtime_commodities_exture_v2_021.listing_date = {}

-- Size: Listing Date
koscom_mdcsrealtime_commodities_exture_v2_021.listing_date.size = 8

-- Display: Listing Date
koscom_mdcsrealtime_commodities_exture_v2_021.listing_date.display = function(value)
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
koscom_mdcsrealtime_commodities_exture_v2_021.listing_date.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.listing_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_commodities_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_commodities_exture_v2_021.listing_date.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Listing Date: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.listing_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Low Price: 999999V999 ex) : " 1209855".

koscom_mdcsrealtime_commodities_exture_v2_021.low_price = {}

-- Size: Low Price
koscom_mdcsrealtime_commodities_exture_v2_021.low_price.size = 9

-- Display: Low Price
koscom_mdcsrealtime_commodities_exture_v2_021.low_price.display = function(value, buffer, offset, packet, parent)
  local text = format_implied_decimal_text(buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.low_price.size):string(), 3)

  if text == nil then
    return "Low Price: "..tostring(value)
  end

  return "Low Price: "..text
end

-- Dissect: Low Price
koscom_mdcsrealtime_commodities_exture_v2_021.low_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.low_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.low_price, range, value, "Low Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Low Price is not a number: '"..range:string().."'")
    return offset + length, value
  end
  value = value/1000

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.low_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.low_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lower Limit Of Base Price: Lower Price of Base Price.

koscom_mdcsrealtime_commodities_exture_v2_021.lower_limit_of_base_price = {}

-- Size: Lower Limit Of Base Price
koscom_mdcsrealtime_commodities_exture_v2_021.lower_limit_of_base_price.size = 11

-- Display: Lower Limit Of Base Price
koscom_mdcsrealtime_commodities_exture_v2_021.lower_limit_of_base_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.lower_limit_of_base_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Lower Limit Of Base Price: No Value"
  end

  return "Lower Limit Of Base Price: "..text
end

-- Dissect: Lower Limit Of Base Price
koscom_mdcsrealtime_commodities_exture_v2_021.lower_limit_of_base_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.lower_limit_of_base_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lower_limit_of_base_price, range, value, "Lower Limit Of Base Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Lower Limit Of Base Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.lower_limit_of_base_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lower_limit_of_base_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lower Limit Price: A price subtracting the price limit from the base price.

koscom_mdcsrealtime_commodities_exture_v2_021.lower_limit_price = {}

-- Size: Lower Limit Price
koscom_mdcsrealtime_commodities_exture_v2_021.lower_limit_price.size = 11

-- Display: Lower Limit Price
koscom_mdcsrealtime_commodities_exture_v2_021.lower_limit_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.lower_limit_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Lower Limit Price: No Value"
  end

  return "Lower Limit Price: "..text
end

-- Dissect: Lower Limit Price
koscom_mdcsrealtime_commodities_exture_v2_021.lower_limit_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.lower_limit_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lower_limit_price, range, value, "Lower Limit Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Lower Limit Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.lower_limit_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lower_limit_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lp Ask Level 1 Volume: LP_The best ask volume.

koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_1_volume = {}

-- Size: Lp Ask Level 1 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_1_volume.size = 12

-- Display: Lp Ask Level 1 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_1_volume.display = function(value)
  return "Lp Ask Level 1 Volume: "..value
end

-- Dissect: Lp Ask Level 1 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_1_volume.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_1_volume.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_ask_level_1_volume, range, value, "Lp Ask Level 1 Volume: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Lp Ask Level 1 Volume is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_1_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_ask_level_1_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lp Ask Level 10 Volume: LP_The tenth highest ask volume.

koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_10_volume = {}

-- Size: Lp Ask Level 10 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_10_volume.size = 12

-- Display: Lp Ask Level 10 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_10_volume.display = function(value)
  return "Lp Ask Level 10 Volume: "..value
end

-- Dissect: Lp Ask Level 10 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_10_volume.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_10_volume.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_ask_level_10_volume, range, value, "Lp Ask Level 10 Volume: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Lp Ask Level 10 Volume is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_10_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_ask_level_10_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lp Ask Level 2 Volume: LP_The second highest ask volume.

koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_2_volume = {}

-- Size: Lp Ask Level 2 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_2_volume.size = 12

-- Display: Lp Ask Level 2 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_2_volume.display = function(value)
  return "Lp Ask Level 2 Volume: "..value
end

-- Dissect: Lp Ask Level 2 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_2_volume.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_2_volume.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_ask_level_2_volume, range, value, "Lp Ask Level 2 Volume: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Lp Ask Level 2 Volume is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_2_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_ask_level_2_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lp Ask Level 3 Volume: LP_The third highest ask volume.

koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_3_volume = {}

-- Size: Lp Ask Level 3 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_3_volume.size = 12

-- Display: Lp Ask Level 3 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_3_volume.display = function(value)
  return "Lp Ask Level 3 Volume: "..value
end

-- Dissect: Lp Ask Level 3 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_3_volume.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_3_volume.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_ask_level_3_volume, range, value, "Lp Ask Level 3 Volume: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Lp Ask Level 3 Volume is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_3_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_ask_level_3_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lp Ask Level 4 Volume: LP_The fourth highest ask volume.

koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_4_volume = {}

-- Size: Lp Ask Level 4 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_4_volume.size = 12

-- Display: Lp Ask Level 4 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_4_volume.display = function(value)
  return "Lp Ask Level 4 Volume: "..value
end

-- Dissect: Lp Ask Level 4 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_4_volume.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_4_volume.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_ask_level_4_volume, range, value, "Lp Ask Level 4 Volume: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Lp Ask Level 4 Volume is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_4_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_ask_level_4_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lp Ask Level 5 Volume: LP_The fifth highest ask volume.

koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_5_volume = {}

-- Size: Lp Ask Level 5 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_5_volume.size = 12

-- Display: Lp Ask Level 5 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_5_volume.display = function(value)
  return "Lp Ask Level 5 Volume: "..value
end

-- Dissect: Lp Ask Level 5 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_5_volume.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_5_volume.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_ask_level_5_volume, range, value, "Lp Ask Level 5 Volume: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Lp Ask Level 5 Volume is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_5_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_ask_level_5_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lp Ask Level 6 Volume: LP_The sixth highest ask volume.

koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_6_volume = {}

-- Size: Lp Ask Level 6 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_6_volume.size = 12

-- Display: Lp Ask Level 6 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_6_volume.display = function(value)
  return "Lp Ask Level 6 Volume: "..value
end

-- Dissect: Lp Ask Level 6 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_6_volume.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_6_volume.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_ask_level_6_volume, range, value, "Lp Ask Level 6 Volume: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Lp Ask Level 6 Volume is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_6_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_ask_level_6_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lp Ask Level 7 Volume: LP_The seventh highest ask volume.

koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_7_volume = {}

-- Size: Lp Ask Level 7 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_7_volume.size = 12

-- Display: Lp Ask Level 7 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_7_volume.display = function(value)
  return "Lp Ask Level 7 Volume: "..value
end

-- Dissect: Lp Ask Level 7 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_7_volume.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_7_volume.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_ask_level_7_volume, range, value, "Lp Ask Level 7 Volume: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Lp Ask Level 7 Volume is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_7_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_ask_level_7_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lp Ask Level 8 Volume: LP_The eighth highest ask volume.

koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_8_volume = {}

-- Size: Lp Ask Level 8 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_8_volume.size = 12

-- Display: Lp Ask Level 8 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_8_volume.display = function(value)
  return "Lp Ask Level 8 Volume: "..value
end

-- Dissect: Lp Ask Level 8 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_8_volume.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_8_volume.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_ask_level_8_volume, range, value, "Lp Ask Level 8 Volume: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Lp Ask Level 8 Volume is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_8_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_ask_level_8_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lp Ask Level 9 Volume: LP_The ninth highest ask volume.

koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_9_volume = {}

-- Size: Lp Ask Level 9 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_9_volume.size = 12

-- Display: Lp Ask Level 9 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_9_volume.display = function(value)
  return "Lp Ask Level 9 Volume: "..value
end

-- Dissect: Lp Ask Level 9 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_9_volume.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_9_volume.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_ask_level_9_volume, range, value, "Lp Ask Level 9 Volume: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Lp Ask Level 9 Volume is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_9_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_ask_level_9_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lp Bid Level 1 Volume: LP_The best bid volume.

koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_1_volume = {}

-- Size: Lp Bid Level 1 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_1_volume.size = 12

-- Display: Lp Bid Level 1 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_1_volume.display = function(value)
  return "Lp Bid Level 1 Volume: "..value
end

-- Dissect: Lp Bid Level 1 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_1_volume.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_1_volume.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_bid_level_1_volume, range, value, "Lp Bid Level 1 Volume: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Lp Bid Level 1 Volume is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_1_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_bid_level_1_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lp Bid Level 10 Volume: LP_The tenth lowest bid volume.

koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_10_volume = {}

-- Size: Lp Bid Level 10 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_10_volume.size = 12

-- Display: Lp Bid Level 10 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_10_volume.display = function(value)
  return "Lp Bid Level 10 Volume: "..value
end

-- Dissect: Lp Bid Level 10 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_10_volume.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_10_volume.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_bid_level_10_volume, range, value, "Lp Bid Level 10 Volume: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Lp Bid Level 10 Volume is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_10_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_bid_level_10_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lp Bid Level 2 Volume: LP_The second lowest bid volume.

koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_2_volume = {}

-- Size: Lp Bid Level 2 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_2_volume.size = 12

-- Display: Lp Bid Level 2 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_2_volume.display = function(value)
  return "Lp Bid Level 2 Volume: "..value
end

-- Dissect: Lp Bid Level 2 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_2_volume.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_2_volume.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_bid_level_2_volume, range, value, "Lp Bid Level 2 Volume: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Lp Bid Level 2 Volume is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_2_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_bid_level_2_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lp Bid Level 3 Volume: LP_The third lowest bid volume.

koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_3_volume = {}

-- Size: Lp Bid Level 3 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_3_volume.size = 12

-- Display: Lp Bid Level 3 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_3_volume.display = function(value)
  return "Lp Bid Level 3 Volume: "..value
end

-- Dissect: Lp Bid Level 3 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_3_volume.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_3_volume.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_bid_level_3_volume, range, value, "Lp Bid Level 3 Volume: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Lp Bid Level 3 Volume is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_3_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_bid_level_3_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lp Bid Level 4 Volume: LP_The fourth lowest bid volume.

koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_4_volume = {}

-- Size: Lp Bid Level 4 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_4_volume.size = 12

-- Display: Lp Bid Level 4 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_4_volume.display = function(value)
  return "Lp Bid Level 4 Volume: "..value
end

-- Dissect: Lp Bid Level 4 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_4_volume.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_4_volume.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_bid_level_4_volume, range, value, "Lp Bid Level 4 Volume: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Lp Bid Level 4 Volume is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_4_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_bid_level_4_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lp Bid Level 5 Volume: LP_The fifth lowest bid volume.

koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_5_volume = {}

-- Size: Lp Bid Level 5 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_5_volume.size = 12

-- Display: Lp Bid Level 5 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_5_volume.display = function(value)
  return "Lp Bid Level 5 Volume: "..value
end

-- Dissect: Lp Bid Level 5 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_5_volume.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_5_volume.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_bid_level_5_volume, range, value, "Lp Bid Level 5 Volume: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Lp Bid Level 5 Volume is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_5_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_bid_level_5_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lp Bid Level 6 Volume: LP_The sixth lowest bid volume.

koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_6_volume = {}

-- Size: Lp Bid Level 6 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_6_volume.size = 12

-- Display: Lp Bid Level 6 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_6_volume.display = function(value)
  return "Lp Bid Level 6 Volume: "..value
end

-- Dissect: Lp Bid Level 6 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_6_volume.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_6_volume.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_bid_level_6_volume, range, value, "Lp Bid Level 6 Volume: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Lp Bid Level 6 Volume is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_6_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_bid_level_6_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lp Bid Level 7 Volume: LP_The seventh lowest bid volume.

koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_7_volume = {}

-- Size: Lp Bid Level 7 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_7_volume.size = 12

-- Display: Lp Bid Level 7 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_7_volume.display = function(value)
  return "Lp Bid Level 7 Volume: "..value
end

-- Dissect: Lp Bid Level 7 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_7_volume.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_7_volume.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_bid_level_7_volume, range, value, "Lp Bid Level 7 Volume: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Lp Bid Level 7 Volume is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_7_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_bid_level_7_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lp Bid Level 8 Volume: LP_The eighth lowest bid volume.

koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_8_volume = {}

-- Size: Lp Bid Level 8 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_8_volume.size = 12

-- Display: Lp Bid Level 8 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_8_volume.display = function(value)
  return "Lp Bid Level 8 Volume: "..value
end

-- Dissect: Lp Bid Level 8 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_8_volume.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_8_volume.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_bid_level_8_volume, range, value, "Lp Bid Level 8 Volume: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Lp Bid Level 8 Volume is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_8_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_bid_level_8_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lp Bid Level 9 Volume: LP_The ninth lowest bid volume.

koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_9_volume = {}

-- Size: Lp Bid Level 9 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_9_volume.size = 12

-- Display: Lp Bid Level 9 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_9_volume.display = function(value)
  return "Lp Bid Level 9 Volume: "..value
end

-- Dissect: Lp Bid Level 9 Volume
koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_9_volume.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_9_volume.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_bid_level_9_volume, range, value, "Lp Bid Level 9 Volume: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Lp Bid Level 9 Volume is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_9_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_bid_level_9_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lp Holding Quantity: LP holding quantity per each account.

koscom_mdcsrealtime_commodities_exture_v2_021.lp_holding_quantity = {}

-- Size: Lp Holding Quantity
koscom_mdcsrealtime_commodities_exture_v2_021.lp_holding_quantity.size = 15

-- Display: Lp Holding Quantity
koscom_mdcsrealtime_commodities_exture_v2_021.lp_holding_quantity.display = function(value)
  return "Lp Holding Quantity: "..value
end

-- Dissect: Lp Holding Quantity
koscom_mdcsrealtime_commodities_exture_v2_021.lp_holding_quantity.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.lp_holding_quantity.size
  local range = buffer(offset, length)
  local value = ascii_to_int64(range:string())

  if value == nil then
    value = Int64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_holding_quantity, range, value, "Lp Holding Quantity: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Lp Holding Quantity is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.lp_holding_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.lp_holding_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Capitalization Weight: Weighted market capitalization (16 ASCII digits with 6 implied
-- decimal places).

koscom_mdcsrealtime_commodities_exture_v2_021.market_capitalization_weight = {}

-- Size: Market Capitalization Weight
koscom_mdcsrealtime_commodities_exture_v2_021.market_capitalization_weight.size = 16

-- Display: Market Capitalization Weight
koscom_mdcsrealtime_commodities_exture_v2_021.market_capitalization_weight.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.market_capitalization_weight.size):string()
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
koscom_mdcsrealtime_commodities_exture_v2_021.market_capitalization_weight.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.market_capitalization_weight.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.market_capitalization_weight, range, value, "Market Capitalization Weight: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Market Capitalization Weight is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.market_capitalization_weight.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.market_capitalization_weight, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Id: Market ID (KOSPI, KOSDAQ, Index Derivatives, Equities Derivatives, Bonds Derivatives
-- etc.).

koscom_mdcsrealtime_commodities_exture_v2_021.market_id = {}

-- Size: Market Id
koscom_mdcsrealtime_commodities_exture_v2_021.market_id.size = 3

-- Display: Market Id
koscom_mdcsrealtime_commodities_exture_v2_021.market_id.labels = {
  ["BND"] = "Market Id: General Bond (BND)",
  ["CMD"] = "Market Id: Gold Spot (CMD)",
  ["DRV"] = "Market Id: Derivatives (DRV)",
  ["ETS"] = "Market Id: Emissions (ETS)",
  ["GBL"] = "Market Id: Global Market (GBL)",
  ["KNX"] = "Market Id: Konex (KNX)",
  ["KSQ"] = "Market Id: Kosdaq (KSQ)",
  ["KTS"] = "Market Id: Kts (KTS)",
  ["OIL"] = "Market Id: Oil (OIL)",
  ["RPO"] = "Market Id: Repo (RPO)",
  ["SMB"] = "Market Id: Small Bond (SMB)",
  ["STK"] = "Market Id: Kospi (STK)",
  ["NDV"] = "Market Id: Night Derivatives (NDV)",
}

koscom_mdcsrealtime_commodities_exture_v2_021.market_id.display = function(value)
  return koscom_mdcsrealtime_commodities_exture_v2_021.market_id.labels[value] or "Market Id: Unknown("..value..")"
end

-- Dissect: Market Id
koscom_mdcsrealtime_commodities_exture_v2_021.market_id.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.market_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_commodities_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_commodities_exture_v2_021.market_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.market_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Operation Product Id: The ID refers to a group of products that are traded with the same
-- trading schedule control.

koscom_mdcsrealtime_commodities_exture_v2_021.market_operation_product_id = {}

-- Size: Market Operation Product Id
koscom_mdcsrealtime_commodities_exture_v2_021.market_operation_product_id.size = 3

-- Display: Market Operation Product Id
koscom_mdcsrealtime_commodities_exture_v2_021.market_operation_product_id.labels = {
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

koscom_mdcsrealtime_commodities_exture_v2_021.market_operation_product_id.display = function(value)
  return koscom_mdcsrealtime_commodities_exture_v2_021.market_operation_product_id.labels[value] or "Market Operation Product Id: Unknown("..value..")"
end

-- Dissect: Market Operation Product Id
koscom_mdcsrealtime_commodities_exture_v2_021.market_operation_product_id.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.market_operation_product_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_commodities_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_commodities_exture_v2_021.market_operation_product_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.market_operation_product_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Price Index Krx: Market price index value (16 ASCII digits with 6 implied decimal places).

koscom_mdcsrealtime_commodities_exture_v2_021.market_price_index_krx = {}

-- Size: Market Price Index Krx
koscom_mdcsrealtime_commodities_exture_v2_021.market_price_index_krx.size = 16

-- Display: Market Price Index Krx
koscom_mdcsrealtime_commodities_exture_v2_021.market_price_index_krx.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.market_price_index_krx.size):string()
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
koscom_mdcsrealtime_commodities_exture_v2_021.market_price_index_krx.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.market_price_index_krx.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.market_price_index_krx, range, value, "Market Price Index Krx: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Market Price Index Krx is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.market_price_index_krx.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.market_price_index_krx, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Price Index Ktb: Market price index (11 ASCII digits with 4 implied decimal places).

koscom_mdcsrealtime_commodities_exture_v2_021.market_price_index_ktb = {}

-- Size: Market Price Index Ktb
koscom_mdcsrealtime_commodities_exture_v2_021.market_price_index_ktb.size = 11

-- Display: Market Price Index Ktb
koscom_mdcsrealtime_commodities_exture_v2_021.market_price_index_ktb.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.market_price_index_ktb.size):string()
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
koscom_mdcsrealtime_commodities_exture_v2_021.market_price_index_ktb.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.market_price_index_ktb.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.market_price_index_ktb, range, value, "Market Price Index Ktb: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Market Price Index Ktb is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.market_price_index_ktb.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.market_price_index_ktb, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Price Index Weight: Weighted market price index value (16 ASCII digits with 6 implied
-- decimal places).

koscom_mdcsrealtime_commodities_exture_v2_021.market_price_index_weight = {}

-- Size: Market Price Index Weight
koscom_mdcsrealtime_commodities_exture_v2_021.market_price_index_weight.size = 16

-- Display: Market Price Index Weight
koscom_mdcsrealtime_commodities_exture_v2_021.market_price_index_weight.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.market_price_index_weight.size):string()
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
koscom_mdcsrealtime_commodities_exture_v2_021.market_price_index_weight.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.market_price_index_weight.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.market_price_index_weight, range, value, "Market Price Index Weight: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Market Price Index Weight is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.market_price_index_weight.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.market_price_index_weight, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Maturity Code: Bond Prime Index Maturity Code. JA000 maturity identifier; check the TR-CODE for
-- the specific maturity bucket.

koscom_mdcsrealtime_commodities_exture_v2_021.maturity_code = {}

-- Size: Maturity Code
koscom_mdcsrealtime_commodities_exture_v2_021.maturity_code.size = 3

-- Display: Maturity Code
koscom_mdcsrealtime_commodities_exture_v2_021.maturity_code.labels = {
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

koscom_mdcsrealtime_commodities_exture_v2_021.maturity_code.display = function(value)
  return koscom_mdcsrealtime_commodities_exture_v2_021.maturity_code.labels[value] or "Maturity Code: Unknown("..value..")"
end

-- Dissect: Maturity Code
koscom_mdcsrealtime_commodities_exture_v2_021.maturity_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.maturity_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_commodities_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_commodities_exture_v2_021.maturity_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.maturity_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Sequence Number: A message sequence number given by Market data team - Market data: seq
-- number is given by instruments and boards (※ only for high-bandwidth service) - Batch Data: seq
-- number is given by Information Ca.

koscom_mdcsrealtime_commodities_exture_v2_021.message_sequence_number = {}

-- Size: Message Sequence Number
koscom_mdcsrealtime_commodities_exture_v2_021.message_sequence_number.size = 8

-- Display: Message Sequence Number
koscom_mdcsrealtime_commodities_exture_v2_021.message_sequence_number.display = function(value)
  return "Message Sequence Number: "..value
end

-- Dissect: Message Sequence Number
koscom_mdcsrealtime_commodities_exture_v2_021.message_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.message_sequence_number.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Holds no value when every byte is a space
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.message_sequence_number, range, value, "Message Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.message_sequence_number, range, value, "Message Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Message Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.message_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.message_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Negotiated Block Trade Trading Value: Negotiated Block Trade_Trading Value.

koscom_mdcsrealtime_commodities_exture_v2_021.negotiated_block_trade_trading_value = {}

-- Size: Negotiated Block Trade Trading Value
koscom_mdcsrealtime_commodities_exture_v2_021.negotiated_block_trade_trading_value.size = 22

-- Display: Negotiated Block Trade Trading Value
koscom_mdcsrealtime_commodities_exture_v2_021.negotiated_block_trade_trading_value.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.negotiated_block_trade_trading_value.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Negotiated Block Trade Trading Value: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 3 then
    return "Negotiated Block Trade Trading Value: "..text.." (expected 3 places)"
  end

  return "Negotiated Block Trade Trading Value: "..text
end

-- Dissect: Negotiated Block Trade Trading Value
koscom_mdcsrealtime_commodities_exture_v2_021.negotiated_block_trade_trading_value.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.negotiated_block_trade_trading_value.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.negotiated_block_trade_trading_value, range, value, "Negotiated Block Trade Trading Value: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Negotiated Block Trade Trading Value is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.negotiated_block_trade_trading_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.negotiated_block_trade_trading_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Negotiated Block Trade Trading Volume: Negotiated Block Trade_Trading Volume.

koscom_mdcsrealtime_commodities_exture_v2_021.negotiated_block_trade_trading_volume = {}

-- Size: Negotiated Block Trade Trading Volume
koscom_mdcsrealtime_commodities_exture_v2_021.negotiated_block_trade_trading_volume.size = 12

-- Display: Negotiated Block Trade Trading Volume
koscom_mdcsrealtime_commodities_exture_v2_021.negotiated_block_trade_trading_volume.display = function(value)
  return "Negotiated Block Trade Trading Volume: "..value
end

-- Dissect: Negotiated Block Trade Trading Volume
koscom_mdcsrealtime_commodities_exture_v2_021.negotiated_block_trade_trading_volume.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.negotiated_block_trade_trading_volume.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.negotiated_block_trade_trading_volume, range, value, "Negotiated Block Trade Trading Volume: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Negotiated Block Trade Trading Volume is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.negotiated_block_trade_trading_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.negotiated_block_trade_trading_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Negotiated Trade Accumulated Trading Value: Negotiated Trade_Accumulated Trading value.

koscom_mdcsrealtime_commodities_exture_v2_021.negotiated_trade_accumulated_trading_value = {}

-- Size: Negotiated Trade Accumulated Trading Value
koscom_mdcsrealtime_commodities_exture_v2_021.negotiated_trade_accumulated_trading_value.size = 22

-- Display: Negotiated Trade Accumulated Trading Value
koscom_mdcsrealtime_commodities_exture_v2_021.negotiated_trade_accumulated_trading_value.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.negotiated_trade_accumulated_trading_value.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Negotiated Trade Accumulated Trading Value: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 3 then
    return "Negotiated Trade Accumulated Trading Value: "..text.." (expected 3 places)"
  end

  return "Negotiated Trade Accumulated Trading Value: "..text
end

-- Dissect: Negotiated Trade Accumulated Trading Value
koscom_mdcsrealtime_commodities_exture_v2_021.negotiated_trade_accumulated_trading_value.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.negotiated_trade_accumulated_trading_value.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.negotiated_trade_accumulated_trading_value, range, value, "Negotiated Trade Accumulated Trading Value: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Negotiated Trade Accumulated Trading Value is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.negotiated_trade_accumulated_trading_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.negotiated_trade_accumulated_trading_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Negotiated Trade Accumulated Trading Volume: Negotiated Trade_Accumulated Trading volume.

koscom_mdcsrealtime_commodities_exture_v2_021.negotiated_trade_accumulated_trading_volume = {}

-- Size: Negotiated Trade Accumulated Trading Volume
koscom_mdcsrealtime_commodities_exture_v2_021.negotiated_trade_accumulated_trading_volume.size = 15

-- Display: Negotiated Trade Accumulated Trading Volume
koscom_mdcsrealtime_commodities_exture_v2_021.negotiated_trade_accumulated_trading_volume.display = function(value)
  return "Negotiated Trade Accumulated Trading Volume: "..value
end

-- Dissect: Negotiated Trade Accumulated Trading Volume
koscom_mdcsrealtime_commodities_exture_v2_021.negotiated_trade_accumulated_trading_volume.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.negotiated_trade_accumulated_trading_volume.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.negotiated_trade_accumulated_trading_volume, range, value, "Negotiated Trade Accumulated Trading Volume: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Negotiated Trade Accumulated Trading Volume is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.negotiated_trade_accumulated_trading_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.negotiated_trade_accumulated_trading_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Number Of Bidders: Number of Bidders.

koscom_mdcsrealtime_commodities_exture_v2_021.number_of_bidders = {}

-- Size: Number Of Bidders
koscom_mdcsrealtime_commodities_exture_v2_021.number_of_bidders.size = 13

-- Display: Number Of Bidders
koscom_mdcsrealtime_commodities_exture_v2_021.number_of_bidders.display = function(value)
  return "Number Of Bidders: "..value
end

-- Dissect: Number Of Bidders
koscom_mdcsrealtime_commodities_exture_v2_021.number_of_bidders.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.number_of_bidders.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.number_of_bidders, range, value, "Number Of Bidders: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Number Of Bidders is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.number_of_bidders.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.number_of_bidders, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Opening Price Long: The first price that a security traded upon the opening of the regular
-- session.

koscom_mdcsrealtime_commodities_exture_v2_021.opening_price_long = {}

-- Size: Opening Price Long
koscom_mdcsrealtime_commodities_exture_v2_021.opening_price_long.size = 11

-- Display: Opening Price Long
koscom_mdcsrealtime_commodities_exture_v2_021.opening_price_long.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.opening_price_long.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Opening Price Long: No Value"
  end

  return "Opening Price Long: "..text
end

-- Dissect: Opening Price Long
koscom_mdcsrealtime_commodities_exture_v2_021.opening_price_long.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.opening_price_long.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.opening_price_long, range, value, "Opening Price Long: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Opening Price Long is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.opening_price_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.opening_price_long, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Opening Price Short: 999999V999 ex) : " 1209855".

koscom_mdcsrealtime_commodities_exture_v2_021.opening_price_short = {}

-- Size: Opening Price Short
koscom_mdcsrealtime_commodities_exture_v2_021.opening_price_short.size = 9

-- Display: Opening Price Short
koscom_mdcsrealtime_commodities_exture_v2_021.opening_price_short.display = function(value, buffer, offset, packet, parent)
  local text = format_implied_decimal_text(buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.opening_price_short.size):string(), 3)

  if text == nil then
    return "Opening Price Short: "..tostring(value)
  end

  return "Opening Price Short: "..text
end

-- Dissect: Opening Price Short
koscom_mdcsrealtime_commodities_exture_v2_021.opening_price_short.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.opening_price_short.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.opening_price_short, range, value, "Opening Price Short: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Opening Price Short is not a number: '"..range:string().."'")
    return offset + length, value
  end
  value = value/1000

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.opening_price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.opening_price_short, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Previous Price: A trading price made right before the final trading price as of now but with a
-- differenct value. E.g.) 10 am: 90 KRW, 10:10 a.m: 100 KRW, 10:20 a.m (now): 100 -> the previous
-- price is 90 KRW.

koscom_mdcsrealtime_commodities_exture_v2_021.previous_price = {}

-- Size: Previous Price
koscom_mdcsrealtime_commodities_exture_v2_021.previous_price.size = 11

-- Display: Previous Price
koscom_mdcsrealtime_commodities_exture_v2_021.previous_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.previous_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Previous Price: No Value"
  end

  return "Previous Price: "..text
end

-- Dissect: Previous Price
koscom_mdcsrealtime_commodities_exture_v2_021.previous_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.previous_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.previous_price, range, value, "Previous Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Previous Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.previous_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.previous_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Limit Range Expansion For Base Issue Type Code: A code to expand price limit range for Base
-- Issue D: descending U: Up X: N/A.

koscom_mdcsrealtime_commodities_exture_v2_021.price_limit_range_expansion_for_base_issue_type_code = {}

-- Size: Price Limit Range Expansion For Base Issue Type Code
koscom_mdcsrealtime_commodities_exture_v2_021.price_limit_range_expansion_for_base_issue_type_code.size = 1

-- Display: Price Limit Range Expansion For Base Issue Type Code
koscom_mdcsrealtime_commodities_exture_v2_021.price_limit_range_expansion_for_base_issue_type_code.labels = {
  ["D"] = "Price Limit Range Expansion For Base Issue Type Code: Descending (D)",
  ["U"] = "Price Limit Range Expansion For Base Issue Type Code: Up (U)",
  ["X"] = "Price Limit Range Expansion For Base Issue Type Code: Not Applicable (X)",
}

koscom_mdcsrealtime_commodities_exture_v2_021.price_limit_range_expansion_for_base_issue_type_code.display = function(value)
  return koscom_mdcsrealtime_commodities_exture_v2_021.price_limit_range_expansion_for_base_issue_type_code.labels[value] or "Price Limit Range Expansion For Base Issue Type Code: Unknown("..value..")"
end

-- Dissect: Price Limit Range Expansion For Base Issue Type Code
koscom_mdcsrealtime_commodities_exture_v2_021.price_limit_range_expansion_for_base_issue_type_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.price_limit_range_expansion_for_base_issue_type_code.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(koscom_mdcsrealtime_commodities_exture_v2_021.text_encoding)
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.price_limit_range_expansion_for_base_issue_type_code.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Price Limit Range Expansion For Base Issue Type Code: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.price_limit_range_expansion_for_base_issue_type_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Processing Time Of Trading System: HHMMSSuuuuuu.

koscom_mdcsrealtime_commodities_exture_v2_021.processing_time_of_trading_system = {}

-- Size: Processing Time Of Trading System
koscom_mdcsrealtime_commodities_exture_v2_021.processing_time_of_trading_system.size = 12

-- Parse: Processing Time Of Trading System
koscom_mdcsrealtime_commodities_exture_v2_021.processing_time_of_trading_system.parse = TvbRange.string

-- Display: Processing Time Of Trading System
koscom_mdcsrealtime_commodities_exture_v2_021.processing_time_of_trading_system.display = function(value)
  if #value < 12 then
    return "Processing Time Of Trading System: "..value
  end

  return "Processing Time Of Trading System: "..value:sub(1, 2)..":"..value:sub(3, 4)..":"..value:sub(5, 6).."."..value:sub(7, 12)
end

-- Dissect: Processing Time Of Trading System
koscom_mdcsrealtime_commodities_exture_v2_021.processing_time_of_trading_system.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.processing_time_of_trading_system.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_commodities_exture_v2_021.processing_time_of_trading_system.parse(range, koscom_mdcsrealtime_commodities_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_commodities_exture_v2_021.processing_time_of_trading_system.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.processing_time_of_trading_system, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Product Id: Product ID.

koscom_mdcsrealtime_commodities_exture_v2_021.product_id = {}

-- Size: Product Id
koscom_mdcsrealtime_commodities_exture_v2_021.product_id.size = 11

-- Display: Product Id
koscom_mdcsrealtime_commodities_exture_v2_021.product_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Product Id: No Value"
  end

  return "Product Id: "..value
end

-- Dissect: Product Id
koscom_mdcsrealtime_commodities_exture_v2_021.product_id.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.product_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_commodities_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_commodities_exture_v2_021.product_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Product Id: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.product_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Random End Event Trigger Code: 1: Trigger of Random End in the opening single price session 2:
-- Removal of Random End in the opening single price session 3: Trigger of Random End in the closing
-- single price session 4: Removal of Ran.

koscom_mdcsrealtime_commodities_exture_v2_021.random_end_event_trigger_code = {}

-- Size: Random End Event Trigger Code
koscom_mdcsrealtime_commodities_exture_v2_021.random_end_event_trigger_code.size = 1

-- Parse: Random End Event Trigger Code
koscom_mdcsrealtime_commodities_exture_v2_021.random_end_event_trigger_code.parse = TvbRange.string

-- Display: Random End Event Trigger Code
koscom_mdcsrealtime_commodities_exture_v2_021.random_end_event_trigger_code.labels = {
  ["1"] = "Random End Event Trigger Code: Trigger Of Random End In The Opening Single Price Session (1)",
  ["2"] = "Random End Event Trigger Code: Removal Of Random End In The Opening Single Price Session (2)",
  ["3"] = "Random End Event Trigger Code: Trigger Of Random End In The Closing Single Price Session (3)",
  ["4"] = "Random End Event Trigger Code: Removal Of Random End In The Closing Single Price Session (4)",
  ["5"] = "Random End Event Trigger Code: Trigger Of Random End In The Single Price In Off Hours Session (5)",
  ["6"] = "Random End Event Trigger Code: Removal Of Random End In The Single Price In Off Hours Session (6)",
}

koscom_mdcsrealtime_commodities_exture_v2_021.random_end_event_trigger_code.display = function(value)
  return koscom_mdcsrealtime_commodities_exture_v2_021.random_end_event_trigger_code.labels[value] or "Random End Event Trigger Code: Unknown("..value..")"
end

-- Dissect: Random End Event Trigger Code
koscom_mdcsrealtime_commodities_exture_v2_021.random_end_event_trigger_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.random_end_event_trigger_code.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_commodities_exture_v2_021.random_end_event_trigger_code.parse(range, koscom_mdcsrealtime_commodities_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_commodities_exture_v2_021.random_end_event_trigger_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.random_end_event_trigger_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Random End Trigger Code: In case of trigger and conditional trigger(2) of random end in single
-- price session, random end will be triggered if price requirements defined in the random end rules
-- are met. ##Code Values## 0: No t.

koscom_mdcsrealtime_commodities_exture_v2_021.random_end_trigger_code = {}

-- Size: Random End Trigger Code
koscom_mdcsrealtime_commodities_exture_v2_021.random_end_trigger_code.size = 1

-- Parse: Random End Trigger Code
koscom_mdcsrealtime_commodities_exture_v2_021.random_end_trigger_code.parse = TvbRange.string

-- Display: Random End Trigger Code
koscom_mdcsrealtime_commodities_exture_v2_021.random_end_trigger_code.labels = {
  ["0"] = "Random End Trigger Code: No Trigger (0)",
  ["1"] = "Random End Trigger Code: Trigger (1)",
  ["2"] = "Random End Trigger Code: Conditional Trigger (2)",
}

koscom_mdcsrealtime_commodities_exture_v2_021.random_end_trigger_code.display = function(value)
  return koscom_mdcsrealtime_commodities_exture_v2_021.random_end_trigger_code.labels[value] or "Random End Trigger Code: Unknown("..value..")"
end

-- Dissect: Random End Trigger Code
koscom_mdcsrealtime_commodities_exture_v2_021.random_end_trigger_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.random_end_trigger_code.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_commodities_exture_v2_021.random_end_trigger_code.parse(range, koscom_mdcsrealtime_commodities_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_commodities_exture_v2_021.random_end_trigger_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.random_end_trigger_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reinvest Call Cash: Reinvested call cash during the calculation period (26 ASCII digits with 6
-- implied decimal places).

koscom_mdcsrealtime_commodities_exture_v2_021.reinvest_call_cash = {}

-- Size: Reinvest Call Cash
koscom_mdcsrealtime_commodities_exture_v2_021.reinvest_call_cash.size = 26

-- Display: Reinvest Call Cash
koscom_mdcsrealtime_commodities_exture_v2_021.reinvest_call_cash.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.reinvest_call_cash.size):string()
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
koscom_mdcsrealtime_commodities_exture_v2_021.reinvest_call_cash.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.reinvest_call_cash.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.reinvest_call_cash, range, value, "Reinvest Call Cash: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Reinvest Call Cash is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.reinvest_call_cash.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.reinvest_call_cash, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Second Filler 11: Upper Limit Price on the Single Price Trade in the Off-Hours Session.

koscom_mdcsrealtime_commodities_exture_v2_021.second_filler_11 = {}

-- Size: Second Filler 11
koscom_mdcsrealtime_commodities_exture_v2_021.second_filler_11.size = 11

-- Parse: Second Filler 11
koscom_mdcsrealtime_commodities_exture_v2_021.second_filler_11.parse = TvbRange.bytes

-- Display: Second Filler 11
koscom_mdcsrealtime_commodities_exture_v2_021.second_filler_11.display = function(value)
  return "Second Filler 11: "..value
end

-- Dissect: Second Filler 11
koscom_mdcsrealtime_commodities_exture_v2_021.second_filler_11.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.second_filler_11.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_commodities_exture_v2_021.second_filler_11.parse(range):tohex(false, " ")
  local display = koscom_mdcsrealtime_commodities_exture_v2_021.second_filler_11.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.second_filler_11, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Security Group Id: Security Group ID (Equities, Investment firms, ETF, ELW, Futures, Options
-- etc.).

koscom_mdcsrealtime_commodities_exture_v2_021.security_group_id = {}

-- Size: Security Group Id
koscom_mdcsrealtime_commodities_exture_v2_021.security_group_id.size = 2

-- Display: Security Group Id
koscom_mdcsrealtime_commodities_exture_v2_021.security_group_id.labels = {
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

koscom_mdcsrealtime_commodities_exture_v2_021.security_group_id.display = function(value)
  return koscom_mdcsrealtime_commodities_exture_v2_021.security_group_id.labels[value] or "Security Group Id: Unknown("..value..")"
end

-- Dissect: Security Group Id
koscom_mdcsrealtime_commodities_exture_v2_021.security_group_id.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.security_group_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_commodities_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_commodities_exture_v2_021.security_group_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.security_group_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Session Id: A Session is a subordinate concept of a Board and each session follows different
-- trading methods and rules.

koscom_mdcsrealtime_commodities_exture_v2_021.session_id = {}

-- Size: Session Id
koscom_mdcsrealtime_commodities_exture_v2_021.session_id.size = 2

-- Display: Session Id
koscom_mdcsrealtime_commodities_exture_v2_021.session_id.display = function(value)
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
koscom_mdcsrealtime_commodities_exture_v2_021.session_id.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.session_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_commodities_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_commodities_exture_v2_021.session_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Session Id: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.session_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Session Start End Code: A code refers to the start/end of session. Board will end when the last
-- session ends. BS: Board Start BE: Board End SS: Session Start SE: Session End SH: Session Halt
-- SR: Session Resumption.

koscom_mdcsrealtime_commodities_exture_v2_021.session_start_end_code = {}

-- Size: Session Start End Code
koscom_mdcsrealtime_commodities_exture_v2_021.session_start_end_code.size = 2

-- Display: Session Start End Code
koscom_mdcsrealtime_commodities_exture_v2_021.session_start_end_code.display = function(value)
  if value == "BS" then
    return "Session Start End Code: Board Start (BS)"
  end
  if value == "BE" then
    return "Session Start End Code: Board End (BE)"
  end
  if value == "SS" then
    return "Session Start End Code: Session Start (SS)"
  end
  if value == "SE" then
    return "Session Start End Code: Session End (SE)"
  end
  if value == "SH" then
    return "Session Start End Code: Session Halt (SH)"
  end
  if value == "SR" then
    return "Session Start End Code: Session Resumption (SR)"
  end

  -- Check if field has value
  if value == nil or value == '' then
    return "Session Start End Code: No Value"
  end

  return "Session Start End Code: Unknown("..value..")"
end

-- Dissect: Session Start End Code
koscom_mdcsrealtime_commodities_exture_v2_021.session_start_end_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.session_start_end_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_commodities_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_commodities_exture_v2_021.session_start_end_code.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Session Start End Code: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.session_start_end_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Start Time Of A Board Event: The time when a Board Event occurs.

koscom_mdcsrealtime_commodities_exture_v2_021.start_time_of_a_board_event = {}

-- Size: Start Time Of A Board Event
koscom_mdcsrealtime_commodities_exture_v2_021.start_time_of_a_board_event.size = 9

-- Display: Start Time Of A Board Event
koscom_mdcsrealtime_commodities_exture_v2_021.start_time_of_a_board_event.display = function(value)
  if #value < 9 then
    return "Start Time Of A Board Event: "..value
  end

  return "Start Time Of A Board Event: "..value:sub(1, 2)..":"..value:sub(3, 4)..":"..value:sub(5, 6).."."..value:sub(7, 9)
end

-- Dissect: Start Time Of A Board Event
koscom_mdcsrealtime_commodities_exture_v2_021.start_time_of_a_board_event.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.start_time_of_a_board_event.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_commodities_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_commodities_exture_v2_021.start_time_of_a_board_event.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.start_time_of_a_board_event, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Step Applied: Managing steps to be applied.

koscom_mdcsrealtime_commodities_exture_v2_021.step_applied = {}

-- Size: Step Applied
koscom_mdcsrealtime_commodities_exture_v2_021.step_applied.size = 2

-- Display: Step Applied
koscom_mdcsrealtime_commodities_exture_v2_021.step_applied.display = function(value)
  return "Step Applied: "..value
end

-- Dissect: Step Applied
koscom_mdcsrealtime_commodities_exture_v2_021.step_applied.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.step_applied.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.step_applied, range, value, "Step Applied: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Step Applied is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.step_applied.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.step_applied, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Substitute Price Of Securities: Substitute price of securities as a consignment guarantee money.

koscom_mdcsrealtime_commodities_exture_v2_021.substitute_price_of_securities = {}

-- Size: Substitute Price Of Securities
koscom_mdcsrealtime_commodities_exture_v2_021.substitute_price_of_securities.size = 11

-- Display: Substitute Price Of Securities
koscom_mdcsrealtime_commodities_exture_v2_021.substitute_price_of_securities.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.substitute_price_of_securities.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Substitute Price Of Securities: No Value"
  end

  return "Substitute Price Of Securities: "..text
end

-- Dissect: Substitute Price Of Securities
koscom_mdcsrealtime_commodities_exture_v2_021.substitute_price_of_securities.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.substitute_price_of_securities.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.substitute_price_of_securities, range, value, "Substitute Price Of Securities: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Substitute Price Of Securities is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.substitute_price_of_securities.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.substitute_price_of_securities, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Todays High: The highest price at which an issue traded during the course of the trading day.
-- Also, the record high of a year refers to the highest price of a year.

koscom_mdcsrealtime_commodities_exture_v2_021.todays_high = {}

-- Size: Todays High
koscom_mdcsrealtime_commodities_exture_v2_021.todays_high.size = 11

-- Display: Todays High
koscom_mdcsrealtime_commodities_exture_v2_021.todays_high.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.todays_high.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Todays High: No Value"
  end

  return "Todays High: "..text
end

-- Dissect: Todays High
koscom_mdcsrealtime_commodities_exture_v2_021.todays_high.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.todays_high.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.todays_high, range, value, "Todays High: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Todays High is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.todays_high.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.todays_high, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Todays Low: The lowest price or index at which an issue traded during the course of a day, week,
-- month or year.

koscom_mdcsrealtime_commodities_exture_v2_021.todays_low = {}

-- Size: Todays Low
koscom_mdcsrealtime_commodities_exture_v2_021.todays_low.size = 11

-- Display: Todays Low
koscom_mdcsrealtime_commodities_exture_v2_021.todays_low.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.todays_low.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Todays Low: No Value"
  end

  return "Todays Low: "..text
end

-- Dissect: Todays Low
koscom_mdcsrealtime_commodities_exture_v2_021.todays_low.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.todays_low.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.todays_low, range, value, "Todays Low: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Todays Low is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.todays_low.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.todays_low, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Accumulated Trading Value: Total Accumulated Trading Value.

koscom_mdcsrealtime_commodities_exture_v2_021.total_accumulated_trading_value = {}

-- Size: Total Accumulated Trading Value
koscom_mdcsrealtime_commodities_exture_v2_021.total_accumulated_trading_value.size = 22

-- Display: Total Accumulated Trading Value
koscom_mdcsrealtime_commodities_exture_v2_021.total_accumulated_trading_value.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.total_accumulated_trading_value.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Total Accumulated Trading Value: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 3 then
    return "Total Accumulated Trading Value: "..text.." (expected 3 places)"
  end

  return "Total Accumulated Trading Value: "..text
end

-- Dissect: Total Accumulated Trading Value
koscom_mdcsrealtime_commodities_exture_v2_021.total_accumulated_trading_value.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.total_accumulated_trading_value.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.total_accumulated_trading_value, range, value, "Total Accumulated Trading Value: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Total Accumulated Trading Value is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.total_accumulated_trading_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.total_accumulated_trading_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Accumulated Trading Volume: Total Accumulated Trading volume.

koscom_mdcsrealtime_commodities_exture_v2_021.total_accumulated_trading_volume = {}

-- Size: Total Accumulated Trading Volume
koscom_mdcsrealtime_commodities_exture_v2_021.total_accumulated_trading_volume.size = 15

-- Display: Total Accumulated Trading Volume
koscom_mdcsrealtime_commodities_exture_v2_021.total_accumulated_trading_volume.display = function(value)
  return "Total Accumulated Trading Volume: "..value
end

-- Dissect: Total Accumulated Trading Volume
koscom_mdcsrealtime_commodities_exture_v2_021.total_accumulated_trading_volume.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.total_accumulated_trading_volume.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.total_accumulated_trading_volume, range, value, "Total Accumulated Trading Volume: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Total Accumulated Trading Volume is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.total_accumulated_trading_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.total_accumulated_trading_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Ask Volume: Total ask volume.

koscom_mdcsrealtime_commodities_exture_v2_021.total_ask_volume = {}

-- Size: Total Ask Volume
koscom_mdcsrealtime_commodities_exture_v2_021.total_ask_volume.size = 12

-- Display: Total Ask Volume
koscom_mdcsrealtime_commodities_exture_v2_021.total_ask_volume.display = function(value)
  return "Total Ask Volume: "..value
end

-- Dissect: Total Ask Volume
koscom_mdcsrealtime_commodities_exture_v2_021.total_ask_volume.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.total_ask_volume.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.total_ask_volume, range, value, "Total Ask Volume: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Total Ask Volume is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.total_ask_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.total_ask_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Bid Volume: Total bid volume.

koscom_mdcsrealtime_commodities_exture_v2_021.total_bid_volume = {}

-- Size: Total Bid Volume
koscom_mdcsrealtime_commodities_exture_v2_021.total_bid_volume.size = 12

-- Display: Total Bid Volume
koscom_mdcsrealtime_commodities_exture_v2_021.total_bid_volume.display = function(value)
  return "Total Bid Volume: "..value
end

-- Dissect: Total Bid Volume
koscom_mdcsrealtime_commodities_exture_v2_021.total_bid_volume.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.total_bid_volume.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.total_bid_volume, range, value, "Total Bid Volume: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Total Bid Volume is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.total_bid_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.total_bid_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Earnings Index: Total earnings index value (16 ASCII digits with 6 implied decimal places).

koscom_mdcsrealtime_commodities_exture_v2_021.total_earnings_index = {}

-- Size: Total Earnings Index
koscom_mdcsrealtime_commodities_exture_v2_021.total_earnings_index.size = 16

-- Display: Total Earnings Index
koscom_mdcsrealtime_commodities_exture_v2_021.total_earnings_index.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.total_earnings_index.size):string()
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
koscom_mdcsrealtime_commodities_exture_v2_021.total_earnings_index.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.total_earnings_index.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.total_earnings_index, range, value, "Total Earnings Index: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Total Earnings Index is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.total_earnings_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.total_earnings_index, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Earnings Index Weight: Weighted total earnings index value (16 ASCII digits with 6 implied
-- decimal places).

koscom_mdcsrealtime_commodities_exture_v2_021.total_earnings_index_weight = {}

-- Size: Total Earnings Index Weight
koscom_mdcsrealtime_commodities_exture_v2_021.total_earnings_index_weight.size = 16

-- Display: Total Earnings Index Weight
koscom_mdcsrealtime_commodities_exture_v2_021.total_earnings_index_weight.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.total_earnings_index_weight.size):string()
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
koscom_mdcsrealtime_commodities_exture_v2_021.total_earnings_index_weight.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.total_earnings_index_weight.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.total_earnings_index_weight, range, value, "Total Earnings Index Weight: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Total Earnings Index Weight is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.total_earnings_index_weight.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.total_earnings_index_weight, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Number Of Instruments Of The Contract: - Total number of instruments per each Information
-- Category.

koscom_mdcsrealtime_commodities_exture_v2_021.total_number_of_instruments_of_the_contract = {}

-- Size: Total Number Of Instruments Of The Contract
koscom_mdcsrealtime_commodities_exture_v2_021.total_number_of_instruments_of_the_contract.size = 6

-- Display: Total Number Of Instruments Of The Contract
koscom_mdcsrealtime_commodities_exture_v2_021.total_number_of_instruments_of_the_contract.display = function(value)
  return "Total Number Of Instruments Of The Contract: "..value
end

-- Dissect: Total Number Of Instruments Of The Contract
koscom_mdcsrealtime_commodities_exture_v2_021.total_number_of_instruments_of_the_contract.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.total_number_of_instruments_of_the_contract.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.total_number_of_instruments_of_the_contract, range, value, "Total Number Of Instruments Of The Contract: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Total Number Of Instruments Of The Contract is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.total_number_of_instruments_of_the_contract.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.total_number_of_instruments_of_the_contract, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Profit Index: Total profit index (11 ASCII digits with 4 implied decimal places).

koscom_mdcsrealtime_commodities_exture_v2_021.total_profit_index = {}

-- Size: Total Profit Index
koscom_mdcsrealtime_commodities_exture_v2_021.total_profit_index.size = 11

-- Display: Total Profit Index
koscom_mdcsrealtime_commodities_exture_v2_021.total_profit_index.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.total_profit_index.size):string()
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
koscom_mdcsrealtime_commodities_exture_v2_021.total_profit_index.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.total_profit_index.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.total_profit_index, range, value, "Total Profit Index: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Total Profit Index is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.total_profit_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.total_profit_index, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Tr Code: Five-character ASCII TR-CODE identifying the disseminated market data record. Formed by
-- concatenating a 2-character Data Category (message family, e.g. "IA" Krx Index, "B6" Quote, "C4"
-- Negotiated Trade, "A7" Market Operation TS) with a 3-character Information Category
-- (market/product variant, typically 2-digit information code plus 1-character market code, e.g.
-- "01S" = Equities/KOSPI, "01F" = Derivatives, "000" = All Market).

koscom_mdcsrealtime_commodities_exture_v2_021.tr_code = {}

-- Size: Tr Code
koscom_mdcsrealtime_commodities_exture_v2_021.tr_code.size = 5

-- Display: Tr Code
koscom_mdcsrealtime_commodities_exture_v2_021.tr_code.labels = {
  ["I2000"] = "Tr Code: Polling Data Message (I2000)",
  ["IA000"] = "Tr Code: Krx Index Message (IA000)",
  ["IB000"] = "Tr Code: Krx Estimated Index Message (IB000)",
  ["J2000"] = "Tr Code: Global Index Message (J2000)",
  ["J4000"] = "Tr Code: Bond Prime Index Message (J4000)",
  ["K1000"] = "Tr Code: Bond Ktb Index Message (K1000)",
  ["K8000"] = "Tr Code: Bond Ktb Index Term Structure Message (K8000)",
  ["IG000"] = "Tr Code: Bond Index Krx Message (IG000)",
  ["B601G"] = "Tr Code: Spot Gold Quote Message (B601G)",
  ["A301G"] = "Tr Code: Spot Gold Order Filled Message (A301G)",
  ["G701G"] = "Tr Code: Spot Gold Order Filled Plus Quote Message (G701G)",
  ["R101G"] = "Tr Code: Spot Gold Market Operation Ts Plus Quote Message (R101G)",
  ["B201G"] = "Tr Code: Spot Gold Snapshot Message (B201G)",
  ["C401G"] = "Tr Code: Spot Gold Negotiated Trade Message (C401G)",
  ["B601E"] = "Tr Code: Emissions Quote Message (B601E)",
  ["A301E"] = "Tr Code: Emissions Order Filled Message (A301E)",
  ["G701E"] = "Tr Code: Emissions Order Filled Plus Quote Message (G701E)",
  ["R101E"] = "Tr Code: Emissions Market Operation Ts Plus Quote Message (R101E)",
  ["B201E"] = "Tr Code: Emissions Snapshot Message (B201E)",
  ["C401E"] = "Tr Code: Emissions Negotiated Trade Message (C401E)",
  ["A401E"] = "Tr Code: Emissions Determination Of Base Price Message (A401E)",
  ["AC01E"] = "Tr Code: Emissions Auction Results Message (AC01E)",
  ["A001G"] = "Tr Code: Spot Gold Batch Data Message (A001G)",
  ["A001E"] = "Tr Code: Emissions Batch Data Message (A001E)",
  ["M200G"] = "Tr Code: External Gold Spot Closing Price Message (M200G)",
  ["A701G"] = "Tr Code: Spot Gold Market Operation Ts Message (A701G)",
  ["A601G"] = "Tr Code: Spot Gold Issue Closing Message (A601G)",
  ["M401G"] = "Tr Code: Spot Gold Market Operation Schedule Message (M401G)",
  ["A701E"] = "Tr Code: Emissions Market Operation Ts Message (A701E)",
  ["A601E"] = "Tr Code: Emissions Issue Closing Message (A601E)",
  ["M401E"] = "Tr Code: Emissions Market Operation Schedule Message (M401E)",
  ["A501X"] = "Tr Code: Spot Gold Random End Message (A501X)",
  ["A501G"] = "Tr Code: Spot Gold Random End Message (A501G)",
}

koscom_mdcsrealtime_commodities_exture_v2_021.tr_code.display = function(value)
  return koscom_mdcsrealtime_commodities_exture_v2_021.tr_code.labels[value] or "Tr Code: Unknown("..value..")"
end

-- Dissect: Tr Code
koscom_mdcsrealtime_commodities_exture_v2_021.tr_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.tr_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_commodities_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_commodities_exture_v2_021.tr_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.tr_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Date: YYYYMMDD.

koscom_mdcsrealtime_commodities_exture_v2_021.trading_date = {}

-- Size: Trading Date
koscom_mdcsrealtime_commodities_exture_v2_021.trading_date.size = 8

-- Display: Trading Date
koscom_mdcsrealtime_commodities_exture_v2_021.trading_date.display = function(value)
  if #value < 8 then
    return "Trading Date: "..value
  end

  return "Trading Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Trading Date
koscom_mdcsrealtime_commodities_exture_v2_021.trading_date.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.trading_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_commodities_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_commodities_exture_v2_021.trading_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.trading_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Halt: Y/N to Trading Halt.

koscom_mdcsrealtime_commodities_exture_v2_021.trading_halt = {}

-- Size: Trading Halt
koscom_mdcsrealtime_commodities_exture_v2_021.trading_halt.size = 1

-- Parse: Trading Halt
koscom_mdcsrealtime_commodities_exture_v2_021.trading_halt.parse = TvbRange.string

-- Display: Trading Halt
koscom_mdcsrealtime_commodities_exture_v2_021.trading_halt.labels = {
  ["Y"] = "Trading Halt: Yes (Y)",
  ["N"] = "Trading Halt: No (N)",
}

koscom_mdcsrealtime_commodities_exture_v2_021.trading_halt.display = function(value)
  return koscom_mdcsrealtime_commodities_exture_v2_021.trading_halt.labels[value] or "Trading Halt: Unknown("..value..")"
end

-- Dissect: Trading Halt
koscom_mdcsrealtime_commodities_exture_v2_021.trading_halt.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.trading_halt.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_commodities_exture_v2_021.trading_halt.parse(range, koscom_mdcsrealtime_commodities_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_commodities_exture_v2_021.trading_halt.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.trading_halt, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Halt Reason Code: Trading Halt Reason Code 1XX~301: KOSPI 6XX: KOSDAQ + KONEX 7XX: KONEX
-- BXX: Bond RXX: REPO.

koscom_mdcsrealtime_commodities_exture_v2_021.trading_halt_reason_code = {}

-- Size: Trading Halt Reason Code
koscom_mdcsrealtime_commodities_exture_v2_021.trading_halt_reason_code.size = 3

-- Display: Trading Halt Reason Code
koscom_mdcsrealtime_commodities_exture_v2_021.trading_halt_reason_code.display = function(value)
  if value == "101" then
    return "Trading Halt Reason Code: Abrupt Movements Of Stock Prices And Trading Quantity By Rumor (101)"
  end
  if value == "102" then
    return "Trading Halt Reason Code: Heavy Trading Volume (102)"
  end
  if value == "103" then
    return "Trading Halt Reason Code: Market Control (103)"
  end
  if value == "104" then
    return "Trading Halt Reason Code: Unfaithful Disclosure Corporate Designated (104)"
  end
  if value == "105" then
    return "Trading Halt Reason Code: Designated As Unfaithful Disclosure Corporate By A Violation Of Disclosure Upon Inquiry (105)"
  end
  if value == "106" then
    return "Trading Halt Reason Code: Designated As Unfaithful Disclosure Corporate By A Reversal Of Notices (106)"
  end
  if value == "107" then
    return "Trading Halt Reason Code: Designated As Unfaithful Disclosure Corporate By Changes Of Important Issues (107)"
  end
  if value == "108" then
    return "Trading Halt Reason Code: Dishonor And Suspension Of Bank Transaction Issued Elw And Issued Etn Included (108)"
  end
  if value == "109" then
    return "Trading Halt Reason Code: Halt Of Major Business Activities (109)"
  end
  if value == "110" then
    return "Trading Halt Reason Code: Application Conclusion Nullification For Legal Management (110)"
  end
  if value == "111" then
    return "Trading Halt Reason Code: Merger Divestiture Transfer And Takeover On Business (111)"
  end
  if value == "112" then
    return "Trading Halt Reason Code: Occurrence Of Reason Causing Break Up Such As Bankruptcy (112)"
  end
  if value == "114" then
    return "Trading Halt Reason Code: Bonus Issue (114)"
  end
  if value == "115" then
    return "Trading Halt Reason Code: Stock Dividend (115)"
  end
  if value == "116" then
    return "Trading Halt Reason Code: Reduction Of Capital Shares Retirement (116)"
  end
  if value == "117" then
    return "Trading Halt Reason Code: Business Activity Stop Issued Elw And Issued Etn Included (117)"
  end
  if value == "118" then
    return "Trading Halt Reason Code: Lack Of Requisites For Trading Quantity (118)"
  end
  if value == "119" then
    return "Trading Halt Reason Code: Restrictive Limit Of Auditing Opinion (119)"
  end
  if value == "120" then
    return "Trading Halt Reason Code: Restriction On Stock Transfer (120)"
  end
  if value == "121" then
    return "Trading Halt Reason Code: Lack Of Number Of Outside Directors (121)"
  end
  if value == "122" then
    return "Trading Halt Reason Code: Business A Half Term Or Quarterly Reports Have Not Submitted (122)"
  end
  if value == "123" then
    return "Trading Halt Reason Code: Inappropriate Audit Opinion (123)"
  end
  if value == "124" then
    return "Trading Halt Reason Code: Refusal To Audit Opinion (124)"
  end
  if value == "125" then
    return "Trading Halt Reason Code: All Capital Impaired 125 (125)"
  end
  if value == "126" then
    return "Trading Halt Reason Code: Lack Of Requisites For Status Of Stock Distribution (126)"
  end
  if value == "127" then
    return "Trading Halt Reason Code: Violation Of Disclosure Obligation (127)"
  end
  if value == "128" then
    return "Trading Halt Reason Code: Other Public Benefit And Protection Of Investors And Market Control (128)"
  end
  if value == "130" then
    return "Trading Halt Reason Code: Change Or Cancellation Of Electronic Registration Such As Reverse Stock Split Stock Split Etc 130 (130)"
  end
  if value == "131" then
    return "Trading Halt Reason Code: End Of Delisting Suspension (131)"
  end
  if value == "132" then
    return "Trading Halt Reason Code: Protection Of Investors Other Public Interest (132)"
  end
  if value == "133" then
    return "Trading Halt Reason Code: Safeguard Deposit Excluding Common Stock (133)"
  end
  if value == "134" then
    return "Trading Halt Reason Code: Expiration Of Subscription Right Exercising Period (134)"
  end
  if value == "135" then
    return "Trading Halt Reason Code: Inappropriate Opinion About A Half Term Review (135)"
  end
  if value == "136" then
    return "Trading Halt Reason Code: Refusal To Opinion About A Half Term Review (136)"
  end
  if value == "137" then
    return "Trading Halt Reason Code: Shortage Of Total Sales (137)"
  end
  if value == "138" then
    return "Trading Halt Reason Code: Shortage Of Stock Level (138)"
  end
  if value == "139" then
    return "Trading Halt Reason Code: Shortage Of Market Cap (139)"
  end
  if value == "140" then
    return "Trading Halt Reason Code: Less Than Krw 300 Million Of Trusted Capital (140)"
  end
  if value == "141" then
    return "Trading Halt Reason Code: Maturity Of Trust Period Or Redemption Prior To Maturity (141)"
  end
  if value == "144" then
    return "Trading Halt Reason Code: As A Result Of Backdoor Listing Assessment Followed By Merge Report Submission It Is Not Applicable To Backdoor Listing (144)"
  end
  if value == "145" then
    return "Trading Halt Reason Code: As A Result Of Backdoor Listing Assessment Followed By Merge Report Submission It Is Applicable To Backdoor Listing But Meets The Requirements For Backdoor Listing (145)"
  end
  if value == "146" then
    return "Trading Halt Reason Code: Designation Of Administrative Issue 146 (146)"
  end
  if value == "147" then
    return "Trading Halt Reason Code: Application For Restoration Procedure Issued Elw And Issued Etn Included (147)"
  end
  if value == "148" then
    return "Trading Halt Reason Code: Dismission Of Application For Restoration Procedure (148)"
  end
  if value == "150" then
    return "Trading Halt Reason Code: Applicable To Designation Of Administration Issue Of Underlying Asset (150)"
  end
  if value == "151" then
    return "Trading Halt Reason Code: Applicable To Delisting Standard Of Underlying Asset (151)"
  end
  if value == "153" then
    return "Trading Halt Reason Code: Other Public Benefit And Protection Of Investors And Market Control Elw (153)"
  end
  if value == "154" then
    return "Trading Halt Reason Code: Abrupt Movements Of Stock Prices And Trading Quantity By Rumor Important Issued Elw And Issued Etn Included (154)"
  end
  if value == "155" then
    return "Trading Halt Reason Code: Disqualified Listing Corporation Lack Of Financial Conditions Such As Net Capital Ratio Elw (155)"
  end
  if value == "156" then
    return "Trading Halt Reason Code: Completion Of Exercising Right Etc (156)"
  end
  if value == "157" then
    return "Trading Halt Reason Code: Possession Of Issuers All El Ws (157)"
  end
  if value == "158" then
    return "Trading Halt Reason Code: No Conclusion Of Lp Contract Etc (158)"
  end
  if value == "159" then
    return "Trading Halt Reason Code: Possession Of Liquidity Providers All El Ws (159)"
  end
  if value == "160" then
    return "Trading Halt Reason Code: No Settlement And A Possibility To Occur (160)"
  end
  if value == "161" then
    return "Trading Halt Reason Code: Abrupt Movements Of Stock Prices And Trading Quantity By Rumor Financial Conditions Elw Etn (161)"
  end
  if value == "162" then
    return "Trading Halt Reason Code: Bank Account Stop (162)"
  end
  if value == "163" then
    return "Trading Halt Reason Code: Impaired Capital (163)"
  end
  if value == "164" then
    return "Trading Halt Reason Code: Other Market Control 164 (164)"
  end
  if value == "165" then
    return "Trading Halt Reason Code: Incorporation Of Holding Company Into Fully Owned Subsidiary (165)"
  end
  if value == "166" then
    return "Trading Halt Reason Code: Operation Stop (166)"
  end
  if value == "167" then
    return "Trading Halt Reason Code: Lack Of Asset Components Size And Liquidity (167)"
  end
  if value == "168" then
    return "Trading Halt Reason Code: Lack Of Requisites For Asset Components (168)"
  end
  if value == "169" then
    return "Trading Halt Reason Code: Lack Of Requisites For Dividends (169)"
  end
  if value == "171" then
    return "Trading Halt Reason Code: Calculations For Target Price And Index Are Temporarily Suspended Or Not Allowed (171)"
  end
  if value == "172" then
    return "Trading Halt Reason Code: Intentional Negligent Habitual Violations Of Disclosure (172)"
  end
  if value == "173" then
    return "Trading Halt Reason Code: No Change Of Liquidity Provider (173)"
  end
  if value == "174" then
    return "Trading Halt Reason Code: Lack Of Derivatives Trade Counterpartys Credit Rating (174)"
  end
  if value == "175" then
    return "Trading Halt Reason Code: Operating Report Or Closing Document Is Not Submitted (175)"
  end
  if value == "176" then
    return "Trading Halt Reason Code: Business Is Suspended (176)"
  end
  if value == "177" then
    return "Trading Halt Reason Code: Meet The Delisting Criteria For The Foreign Exchanges In Which The Instrument Is Listed (177)"
  end
  if value == "178" then
    return "Trading Halt Reason Code: Others Contrary To Public Interest And Investor Protection (178)"
  end
  if value == "179" then
    return "Trading Halt Reason Code: Spac Merger Listing Eligibility Examination Is Required 179 (179)"
  end
  if value == "180" then
    return "Trading Halt Reason Code: Spac Merger Listing Eligibility Examination Is Not Required 180 (180)"
  end
  if value == "181" then
    return "Trading Halt Reason Code: Spac Merger Boards Decision 181 (181)"
  end
  if value == "182" then
    return "Trading Halt Reason Code: Spac Merger Cancel Or Deny After It Is Decided 182 (182)"
  end
  if value == "183" then
    return "Trading Halt Reason Code: Spac Merger Decision Of General Meeting Of Stockholders When Violations Are Found 183 (183)"
  end
  if value == "185" then
    return "Trading Halt Reason Code: Bankruptcy Petition (185)"
  end
  if value == "186" then
    return "Trading Halt Reason Code: Designation Of Short Term Feverish Instrument 186 (186)"
  end
  if value == "187" then
    return "Trading Halt Reason Code: Lack Of Requisites For No Of Shareholders For Class Share (187)"
  end
  if value == "188" then
    return "Trading Halt Reason Code: Lack Of Requisites For No Of Listed Class Shares (188)"
  end
  if value == "189" then
    return "Trading Halt Reason Code: Lack Of Requisites For Trading Quantity Of Class Share (189)"
  end
  if value == "190" then
    return "Trading Halt Reason Code: Lack Of Requisites For Market Cap Of Class Share (190)"
  end
  if value == "191" then
    return "Trading Halt Reason Code: Other Market Control Right Warrant Excluded Issued Elw Included And Issued Etn (191)"
  end
  if value == "192" then
    return "Trading Halt Reason Code: Other Market Control Right Warrant Issued Elw Excluded (192)"
  end
  if value == "193" then
    return "Trading Halt Reason Code: Dismission Of Application For Restoration Procedure Etc (193)"
  end
  if value == "194" then
    return "Trading Halt Reason Code: Temporary Halt Of Stock Price Index Calculation As Underlying Asset (194)"
  end
  if value == "195" then
    return "Trading Halt Reason Code: Unfair Audit Opinion Refusal To Audit Opinion (195)"
  end
  if value == "196" then
    return "Trading Halt Reason Code: Disqualified Listing Corporation Reason To Break Up By Act Of Law Elw Etn (196)"
  end
  if value == "197" then
    return "Trading Halt Reason Code: Disqualified Listing Corporation Dishonor And Suspension Of Bank Transaction Elw Etn (197)"
  end
  if value == "198" then
    return "Trading Halt Reason Code: Disqualification From Other Listed Corporation (198)"
  end
  if value == "199" then
    return "Trading Halt Reason Code: Trouble With Individual Instrument 199 (199)"
  end
  if value == "200" then
    return "Trading Halt Reason Code: Incapability Of Calculating Stock Price Index As Underlying Asset (200)"
  end
  if value == "201" then
    return "Trading Halt Reason Code: Violations Of Disclosure For Listed Corporation (201)"
  end
  if value == "202" then
    return "Trading Halt Reason Code: Others Contrary To Public Interest Investor Protection And Market Control (202)"
  end
  if value == "203" then
    return "Trading Halt Reason Code: Issue Or Otc Derivatives Product Trading Business Approval Cancellation (203)"
  end
  if value == "204" then
    return "Trading Halt Reason Code: Less Than 500 Billion Won Of Equity Capital (204)"
  end
  if value == "205" then
    return "Trading Halt Reason Code: Credit Rating Is Less Than Investment Qualified Level (205)"
  end
  if value == "206" then
    return "Trading Halt Reason Code: Disqualification From Issue Corporation Lack Of Financial Conditions Such As Net Capital Ratio Etn (206)"
  end
  if value == "207" then
    return "Trading Halt Reason Code: Calculation Of Base Index Isnt Allowed Or Calculation Base Is Changed (207)"
  end
  if value == "210" then
    return "Trading Halt Reason Code: Disqualification From Issue Corporation Business Activity Stop Elw Etn (210)"
  end
  if value == "211" then
    return "Trading Halt Reason Code: Investment Warning And Risk (211)"
  end
  if value == "212" then
    return "Trading Halt Reason Code: Occurrence Of Early Closing (212)"
  end
  if value == "301" then
    return "Trading Halt Reason Code: Investment Warning And Risk Rise Of Stock Price After Designating An Risky Issue To Invest (301)"
  end
  if value == "302" then
    return "Trading Halt Reason Code: Investment Precaution Issue (302)"
  end
  if value == "303" then
    return "Trading Halt Reason Code: Consolidation Or Split Up Of Etn Stocks (303)"
  end
  if value == "304" then
    return "Trading Halt Reason Code: Early Redemption Of Etn (304)"
  end
  if value == "401" then
    return "Trading Halt Reason Code: Financial Reports Have Not Submitted (401)"
  end
  if value == "402" then
    return "Trading Halt Reason Code: Inappropriate Or Refusal To Audit Opinion (402)"
  end
  if value == "403" then
    return "Trading Halt Reason Code: Disqualification From Issue Corporation Reason To Break Up By Act Of Law New Securities (403)"
  end
  if value == "404" then
    return "Trading Halt Reason Code: Disqualification From Issue Corporation Dishonor And Suspension Of Bank Transaction New Securities (404)"
  end
  if value == "405" then
    return "Trading Halt Reason Code: Disqualification From Issue Corporation Business Activity Stop New Securities (405)"
  end
  if value == "406" then
    return "Trading Halt Reason Code: Application For Restoration Procedure Or Bankruptcy Petition (406)"
  end
  if value == "407" then
    return "Trading Halt Reason Code: Disqualification From Issue Corporation All Capital Impaired New Securities (407)"
  end
  if value == "408" then
    return "Trading Halt Reason Code: Disqualification From Issue Corporation Other Public Benefit And Protection Of Investors New Securities (408)"
  end
  if value == "409" then
    return "Trading Halt Reason Code: Restriction On Securities Transfer (409)"
  end
  if value == "410" then
    return "Trading Halt Reason Code: Early Redemption Of Securities (410)"
  end
  if value == "411" then
    return "Trading Halt Reason Code: Absence Of The Designated Counsellor (411)"
  end
  if value == "412" then
    return "Trading Halt Reason Code: Termination Of Trust Contract (412)"
  end
  if value == "413" then
    return "Trading Halt Reason Code: Failure Of Asset Protection From Bankruptcy (413)"
  end
  if value == "414" then
    return "Trading Halt Reason Code: Shortage Of Listed Number Of Securities (414)"
  end
  if value == "415" then
    return "Trading Halt Reason Code: Lack Of Requisites For Securities Dispersion (415)"
  end
  if value == "416" then
    return "Trading Halt Reason Code: Request For Explanation Disclosure (416)"
  end
  if value == "417" then
    return "Trading Halt Reason Code: Change Or Cancellation Of Electronic Registration (417)"
  end
  if value == "418" then
    return "Trading Halt Reason Code: New Securities Other Public Benefit And Protection Of Investors (418)"
  end
  if value == "419" then
    return "Trading Halt Reason Code: Occurrence Of Delisting Reason (419)"
  end
  if value == "420" then
    return "Trading Halt Reason Code: Other Public Interest Investor Protection And Market Manangement (420)"
  end
  if value == "421" then
    return "Trading Halt Reason Code: Significant Premium Discount (421)"
  end
  if value == "422" then
    return "Trading Halt Reason Code: Investor Protection And Market Stability Required Due To Sudden Market Changes (422)"
  end
  if value == "423" then
    return "Trading Halt Reason Code: Trading Volume Spike (423)"
  end
  if value == "424" then
    return "Trading Halt Reason Code: Investment Caution Stock (424)"
  end
  if value == "601" then
    return "Trading Halt Reason Code: Regarding News Report Or Rumor (601)"
  end
  if value == "602" then
    return "Trading Halt Reason Code: Concerns Regarding Unfairness On Trade (602)"
  end
  if value == "609" then
    return "Trading Halt Reason Code: Extraordinary Quotes Occur (609)"
  end
  if value == "610" then
    return "Trading Halt Reason Code: Designation Of An Unfaithful Disclosure Company (610)"
  end
  if value == "611" then
    return "Trading Halt Reason Code: Change Or Cancellation Of Electronic Registration Such As Reverse Stock Split Stock Split Etc 611 (611)"
  end
  if value == "612" then
    return "Trading Halt Reason Code: Application For Restoration Procedure Issued Elw Included (612)"
  end
  if value == "613" then
    return "Trading Halt Reason Code: Occurrence Of Reason To Designate Administration Issue (613)"
  end
  if value == "614" then
    return "Trading Halt Reason Code: Occurrence Of Reason To Delist (614)"
  end
  if value == "615" then
    return "Trading Halt Reason Code: No Submitted Regular Report (615)"
  end
  if value == "616" then
    return "Trading Halt Reason Code: Investor Protection (616)"
  end
  if value == "622" then
    return "Trading Halt Reason Code: Backdoor Listing Y N And Confirmationof The Requisites (622)"
  end
  if value == "623" then
    return "Trading Halt Reason Code: Violation Of Declaration Period Of Inquiry Disclosure 623 (623)"
  end
  if value == "624" then
    return "Trading Halt Reason Code: Investment Warning And Danger Rise Of Stock Price After Designating An Risky Issue To Invest (624)"
  end
  if value == "625" then
    return "Trading Halt Reason Code: Target Of Comprehensive Review Of Listing Eligibility (625)"
  end
  if value == "626" then
    return "Trading Halt Reason Code: Application For Bankruptcy (626)"
  end
  if value == "627" then
    return "Trading Halt Reason Code: Resolution Of Investment Company For Open Type Business (627)"
  end
  if value == "628" then
    return "Trading Halt Reason Code: Expiration Of Pre Emptive Right (628)"
  end
  if value == "630" then
    return "Trading Halt Reason Code: Spac Merger Listing Eligibility Examination Is Required 630 (630)"
  end
  if value == "631" then
    return "Trading Halt Reason Code: Spac Merger Listing Eligibility Examination Is Not Required 631 (631)"
  end
  if value == "632" then
    return "Trading Halt Reason Code: Application For Voluntary Delisting (632)"
  end
  if value == "633" then
    return "Trading Halt Reason Code: Other Market Control 633 (633)"
  end
  if value == "634" then
    return "Trading Halt Reason Code: Lack Of Requisites For Trading Quantity Capital Reduction Consolidation At Par Value Etc (634)"
  end
  if value == "651" then
    return "Trading Halt Reason Code: Bank Administration (651)"
  end
  if value == "652" then
    return "Trading Halt Reason Code: Merger (652)"
  end
  if value == "653" then
    return "Trading Halt Reason Code: Split Ups (653)"
  end
  if value == "654" then
    return "Trading Halt Reason Code: Business Transfer (654)"
  end
  if value == "655" then
    return "Trading Halt Reason Code: Free Capital Increase (655)"
  end
  if value == "656" then
    return "Trading Halt Reason Code: Capital Decrease (656)"
  end
  if value == "657" then
    return "Trading Halt Reason Code: Profits Retirement (657)"
  end
  if value == "658" then
    return "Trading Halt Reason Code: Stock Dividends (658)"
  end
  if value == "659" then
    return "Trading Halt Reason Code: Stock Exchange Transfer (659)"
  end
  if value == "660" then
    return "Trading Halt Reason Code: Others 660 (660)"
  end
  if value == "666" then
    return "Trading Halt Reason Code: Collective Action Related To Securities (666)"
  end
  if value == "672" then
    return "Trading Halt Reason Code: Violation Of Accounting Standard (672)"
  end
  if value == "673" then
    return "Trading Halt Reason Code: Administrative Issue Designation Is Being Concerned (673)"
  end
  if value == "674" then
    return "Trading Halt Reason Code: Contract For Sales Or Supply (674)"
  end
  if value == "675" then
    return "Trading Halt Reason Code: Business Suspension For Critical Cause (675)"
  end
  if value == "680" then
    return "Trading Halt Reason Code: Spac Merger Boards Decision 680 (680)"
  end
  if value == "681" then
    return "Trading Halt Reason Code: Spac Merger Cancel Or Deny After It Is Decided 681 (681)"
  end
  if value == "682" then
    return "Trading Halt Reason Code: Spac Merger Decision Of General Meeting Of Stockholders When Violations Are Found 682 (682)"
  end
  if value == "683" then
    return "Trading Halt Reason Code: Designation Of Short Term Feverish Instrument 683 (683)"
  end
  if value == "684" then
    return "Trading Halt Reason Code: Occurrence Of Reason To Designate Administration Issue For Class Share (684)"
  end
  if value == "685" then
    return "Trading Halt Reason Code: Trouble With Individual Instrument 685 (685)"
  end
  if value == "686" then
    return "Trading Halt Reason Code: Bdc Modified Audit Opinion (686)"
  end
  if value == "687" then
    return "Trading Halt Reason Code: Bdc Occurrence Of A Delisting Event (687)"
  end
  if value == "701" then
    return "Trading Halt Reason Code: Contract Termination Of The Designated Counselor (701)"
  end
  if value == "702" then
    return "Trading Halt Reason Code: Occurrence Of Reason To Delist Konex Stock (702)"
  end
  if value == "703" then
    return "Trading Halt Reason Code: Other Investor Protection (703)"
  end
  if value == "B10" then
    return "Trading Halt Reason Code: Inquiry Disclosure Such As Rumor (B10)"
  end
  if value == "B11" then
    return "Trading Halt Reason Code: No Submitted Business A Half Term Quarterly Report (B11)"
  end
  if value == "B21" then
    return "Trading Halt Reason Code: Fail To Meet 0 Point 5 B Krw Of Capital (B21)"
  end
  if value == "B23" then
    return "Trading Halt Reason Code: Audit Opinion Unfair Opinion Of Review (B23)"
  end
  if value == "B24" then
    return "Trading Halt Reason Code: All Capital Impaired B 24 (B24)"
  end
  if value == "B25" then
    return "Trading Halt Reason Code: Break Up (B25)"
  end
  if value == "B26" then
    return "Trading Halt Reason Code: Dishonor Suspension Of Bank Transaction (B26)"
  end
  if value == "B27" then
    return "Trading Halt Reason Code: Suspension Of Main Business (B27)"
  end
  if value == "B28" then
    return "Trading Halt Reason Code: Disqualification Of The Investigation For Delisting Stock Rejection Of The Application Cancellation Of Decision On Commencement Disallowance Of Rehabilitation Plan And Decision On Abolition After The Application For Revival Procedure (B28)"
  end
  if value == "B29" then
    return "Trading Halt Reason Code: False Entry Or Omission In The Examination Document For Listing (B29)"
  end
  if value == "B30" then
    return "Trading Halt Reason Code: Material Breach Of Domestic Accounting Standard (B30)"
  end
  if value == "B31" then
    return "Trading Halt Reason Code: Delisting For Making Other Public Benefit And Protection Of Investors (B31)"
  end
  if value == "B40" then
    return "Trading Halt Reason Code: Designation Of Administrative Issue B 40 (B40)"
  end
  if value == "B41" then
    return "Trading Halt Reason Code: Violation Of Declaration Period Of Inquiry Disclosure B 41 (B41)"
  end
  if value == "B60" then
    return "Trading Halt Reason Code: Forgery Falsification Of Listed Securities (B60)"
  end
  if value == "B70" then
    return "Trading Halt Reason Code: Regarding Commencement Of Restoration Procedure (B70)"
  end
  if value == "B71" then
    return "Trading Halt Reason Code: Conversion Of Part Of Contingent Convertible Bond Into Stock Or Exemption Of Principal And Interest Payment Obligation (B71)"
  end
  if value == "B80" then
    return "Trading Halt Reason Code: Dishonor Of Guarantee Organization Suspension Of Business (B80)"
  end
  if value == "B90" then
    return "Trading Halt Reason Code: Others B 90 (B90)"
  end
  if value == "B91" then
    return "Trading Halt Reason Code: Designation As Investment Precaution Bond (B91)"
  end
  if value == "B99" then
    return "Trading Halt Reason Code: Arrival Of Maturity Date For Holiday (B99)"
  end
  if value == "R01" then
    return "Trading Halt Reason Code: Partial Redemption (R01)"
  end
  if value == "R02" then
    return "Trading Halt Reason Code: Redemption In Full (R02)"
  end
  if value == "R03" then
    return "Trading Halt Reason Code: Delisting (R03)"
  end
  if value == "R04" then
    return "Trading Halt Reason Code: Less Than Aa Of Rating (R04)"
  end
  if value == "R05" then
    return "Trading Halt Reason Code: Exchange (R05)"
  end
  if value == "R06" then
    return "Trading Halt Reason Code: Designation Of The Exchange (R06)"
  end

  -- Check if field has value
  if value == nil or value == '' then
    return "Trading Halt Reason Code: No Value"
  end

  return "Trading Halt Reason Code: Unknown("..value..")"
end

-- Dissect: Trading Halt Reason Code
koscom_mdcsrealtime_commodities_exture_v2_021.trading_halt_reason_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.trading_halt_reason_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(koscom_mdcsrealtime_commodities_exture_v2_021.text_encoding))
  local display = koscom_mdcsrealtime_commodities_exture_v2_021.trading_halt_reason_code.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Trading Halt Reason Code: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.trading_halt_reason_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Halt Type Code: 1: Treasury Stock 2: Warrant 3: Right 4: Underlying Asset ELW 5: Issue
-- ELW 6: Listed Company 7: Underlying Asset Applied Market 8: Index(not using) 9: Issue ETN D:
-- Issue (New securities).

koscom_mdcsrealtime_commodities_exture_v2_021.trading_halt_type_code = {}

-- Size: Trading Halt Type Code
koscom_mdcsrealtime_commodities_exture_v2_021.trading_halt_type_code.size = 1

-- Display: Trading Halt Type Code
koscom_mdcsrealtime_commodities_exture_v2_021.trading_halt_type_code.labels = {
  ["1"] = "Trading Halt Type Code: Treasury Stock (1)",
  ["2"] = "Trading Halt Type Code: Warrant (2)",
  ["3"] = "Trading Halt Type Code: Right (3)",
  ["4"] = "Trading Halt Type Code: Underlying Asset Elw (4)",
  ["5"] = "Trading Halt Type Code: Issue Elw (5)",
  ["6"] = "Trading Halt Type Code: Listed Company (6)",
  ["7"] = "Trading Halt Type Code: Underlying Asset Applied Market (7)",
  ["8"] = "Trading Halt Type Code: Index (8)",
  ["9"] = "Trading Halt Type Code: Issue Etn (9)",
  ["D"] = "Trading Halt Type Code: Issue (D)",
}

koscom_mdcsrealtime_commodities_exture_v2_021.trading_halt_type_code.display = function(value)
  return koscom_mdcsrealtime_commodities_exture_v2_021.trading_halt_type_code.labels[value] or "Trading Halt Type Code: Unknown("..value..")"
end

-- Dissect: Trading Halt Type Code
koscom_mdcsrealtime_commodities_exture_v2_021.trading_halt_type_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.trading_halt_type_code.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(koscom_mdcsrealtime_commodities_exture_v2_021.text_encoding)
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.trading_halt_type_code.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Trading Halt Type Code: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.trading_halt_type_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Price: The price at which a security is currently selling in the market.

koscom_mdcsrealtime_commodities_exture_v2_021.trading_price = {}

-- Size: Trading Price
koscom_mdcsrealtime_commodities_exture_v2_021.trading_price.size = 11

-- Display: Trading Price
koscom_mdcsrealtime_commodities_exture_v2_021.trading_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.trading_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Trading Price: No Value"
  end

  return "Trading Price: "..text
end

-- Dissect: Trading Price
koscom_mdcsrealtime_commodities_exture_v2_021.trading_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.trading_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.trading_price, range, value, "Trading Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Trading Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.trading_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.trading_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Time: HHMMSS.

koscom_mdcsrealtime_commodities_exture_v2_021.trading_time = {}

-- Size: Trading Time
koscom_mdcsrealtime_commodities_exture_v2_021.trading_time.size = 6

-- Parse: Trading Time
koscom_mdcsrealtime_commodities_exture_v2_021.trading_time.parse = TvbRange.string

-- Display: Trading Time
koscom_mdcsrealtime_commodities_exture_v2_021.trading_time.display = function(value)
  if #value < 6 then
    return "Trading Time: "..value
  end

  return "Trading Time: "..value:sub(1, 2)..":"..value:sub(3, 4)..":"..value:sub(5, 6)
end

-- Dissect: Trading Time
koscom_mdcsrealtime_commodities_exture_v2_021.trading_time.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.trading_time.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_commodities_exture_v2_021.trading_time.parse(range, koscom_mdcsrealtime_commodities_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_commodities_exture_v2_021.trading_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.trading_time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Volume: Trading volume.

koscom_mdcsrealtime_commodities_exture_v2_021.trading_volume = {}

-- Size: Trading Volume
koscom_mdcsrealtime_commodities_exture_v2_021.trading_volume.size = 10

-- Display: Trading Volume
koscom_mdcsrealtime_commodities_exture_v2_021.trading_volume.display = function(value)
  return "Trading Volume: "..value
end

-- Dissect: Trading Volume
koscom_mdcsrealtime_commodities_exture_v2_021.trading_volume.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.trading_volume.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.trading_volume, range, value, "Trading Volume: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Trading Volume is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.trading_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.trading_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Transmission Time: Transmission time in HHMMSSMM format (8 ASCII digits).

koscom_mdcsrealtime_commodities_exture_v2_021.transmission_time = {}

-- Size: Transmission Time
koscom_mdcsrealtime_commodities_exture_v2_021.transmission_time.size = 8

-- Parse: Transmission Time
koscom_mdcsrealtime_commodities_exture_v2_021.transmission_time.parse = TvbRange.string

-- Display: Transmission Time
koscom_mdcsrealtime_commodities_exture_v2_021.transmission_time.display = function(value)
  if #value < 8 then
    return "Transmission Time: "..value
  end

  return "Transmission Time: "..value:sub(1, 2)..":"..value:sub(3, 4)..":"..value:sub(5, 6).."."..value:sub(7, 8)
end

-- Dissect: Transmission Time
koscom_mdcsrealtime_commodities_exture_v2_021.transmission_time.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.transmission_time.size
  local range = buffer(offset, length)
  local value = koscom_mdcsrealtime_commodities_exture_v2_021.transmission_time.parse(range, koscom_mdcsrealtime_commodities_exture_v2_021.text_encoding)
  local display = koscom_mdcsrealtime_commodities_exture_v2_021.transmission_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.transmission_time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Unit Of Volume In Main Board: Unit of Volume in Main Board.

koscom_mdcsrealtime_commodities_exture_v2_021.unit_of_volume_in_main_board = {}

-- Size: Unit Of Volume In Main Board
koscom_mdcsrealtime_commodities_exture_v2_021.unit_of_volume_in_main_board.size = 11

-- Display: Unit Of Volume In Main Board
koscom_mdcsrealtime_commodities_exture_v2_021.unit_of_volume_in_main_board.display = function(value)
  return "Unit Of Volume In Main Board: "..value
end

-- Dissect: Unit Of Volume In Main Board
koscom_mdcsrealtime_commodities_exture_v2_021.unit_of_volume_in_main_board.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.unit_of_volume_in_main_board.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.unit_of_volume_in_main_board, range, value, "Unit Of Volume In Main Board: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Unit Of Volume In Main Board is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.unit_of_volume_in_main_board.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.unit_of_volume_in_main_board, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Upper Limit Of Base Price: Upper Price of Base Price.

koscom_mdcsrealtime_commodities_exture_v2_021.upper_limit_of_base_price = {}

-- Size: Upper Limit Of Base Price
koscom_mdcsrealtime_commodities_exture_v2_021.upper_limit_of_base_price.size = 11

-- Display: Upper Limit Of Base Price
koscom_mdcsrealtime_commodities_exture_v2_021.upper_limit_of_base_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.upper_limit_of_base_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Upper Limit Of Base Price: No Value"
  end

  return "Upper Limit Of Base Price: "..text
end

-- Dissect: Upper Limit Of Base Price
koscom_mdcsrealtime_commodities_exture_v2_021.upper_limit_of_base_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.upper_limit_of_base_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.upper_limit_of_base_price, range, value, "Upper Limit Of Base Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Upper Limit Of Base Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.upper_limit_of_base_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.upper_limit_of_base_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Upper Limit Price: A price adding up the price limit to the base price.

koscom_mdcsrealtime_commodities_exture_v2_021.upper_limit_price = {}

-- Size: Upper Limit Price
koscom_mdcsrealtime_commodities_exture_v2_021.upper_limit_price.size = 11

-- Display: Upper Limit Price
koscom_mdcsrealtime_commodities_exture_v2_021.upper_limit_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.upper_limit_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Upper Limit Price: No Value"
  end

  return "Upper Limit Price: "..text
end

-- Dissect: Upper Limit Price
koscom_mdcsrealtime_commodities_exture_v2_021.upper_limit_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.upper_limit_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.upper_limit_price, range, value, "Upper Limit Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Upper Limit Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.upper_limit_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.upper_limit_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Volume In The Bid Invitation: Volume in the Bid Invitation.

koscom_mdcsrealtime_commodities_exture_v2_021.volume_in_the_bid_invitation = {}

-- Size: Volume In The Bid Invitation
koscom_mdcsrealtime_commodities_exture_v2_021.volume_in_the_bid_invitation.size = 12

-- Display: Volume In The Bid Invitation
koscom_mdcsrealtime_commodities_exture_v2_021.volume_in_the_bid_invitation.display = function(value)
  return "Volume In The Bid Invitation: "..value
end

-- Dissect: Volume In The Bid Invitation
koscom_mdcsrealtime_commodities_exture_v2_021.volume_in_the_bid_invitation.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.volume_in_the_bid_invitation.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.volume_in_the_bid_invitation, range, value, "Volume In The Bid Invitation: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Volume In The Bid Invitation is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.volume_in_the_bid_invitation.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.volume_in_the_bid_invitation, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Weight Of Call Re Investment Index Value For Integrity Index Weight: Integrity-index weight for
-- the call re-investment index value (16 ASCII digits with 6 implied decimal places).

koscom_mdcsrealtime_commodities_exture_v2_021.weight_of_call_re_investment_index_value_for_integrity_index_weight = {}

-- Size: Weight Of Call Re Investment Index Value For Integrity Index Weight
koscom_mdcsrealtime_commodities_exture_v2_021.weight_of_call_re_investment_index_value_for_integrity_index_weight.size = 16

-- Display: Weight Of Call Re Investment Index Value For Integrity Index Weight
koscom_mdcsrealtime_commodities_exture_v2_021.weight_of_call_re_investment_index_value_for_integrity_index_weight.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.weight_of_call_re_investment_index_value_for_integrity_index_weight.size):string()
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
koscom_mdcsrealtime_commodities_exture_v2_021.weight_of_call_re_investment_index_value_for_integrity_index_weight.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.weight_of_call_re_investment_index_value_for_integrity_index_weight.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.weight_of_call_re_investment_index_value_for_integrity_index_weight, range, value, "Weight Of Call Re Investment Index Value For Integrity Index Weight: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Weight Of Call Re Investment Index Value For Integrity Index Weight is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.weight_of_call_re_investment_index_value_for_integrity_index_weight.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.weight_of_call_re_investment_index_value_for_integrity_index_weight, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Weight Of Clean Index Value For Integrity Index Weight: Integrity-index weight for the clean
-- index value (16 ASCII digits with 6 implied decimal places).

koscom_mdcsrealtime_commodities_exture_v2_021.weight_of_clean_index_value_for_integrity_index_weight = {}

-- Size: Weight Of Clean Index Value For Integrity Index Weight
koscom_mdcsrealtime_commodities_exture_v2_021.weight_of_clean_index_value_for_integrity_index_weight.size = 16

-- Display: Weight Of Clean Index Value For Integrity Index Weight
koscom_mdcsrealtime_commodities_exture_v2_021.weight_of_clean_index_value_for_integrity_index_weight.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.weight_of_clean_index_value_for_integrity_index_weight.size):string()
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
koscom_mdcsrealtime_commodities_exture_v2_021.weight_of_clean_index_value_for_integrity_index_weight.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.weight_of_clean_index_value_for_integrity_index_weight.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.weight_of_clean_index_value_for_integrity_index_weight, range, value, "Weight Of Clean Index Value For Integrity Index Weight: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Weight Of Clean Index Value For Integrity Index Weight is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.weight_of_clean_index_value_for_integrity_index_weight.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.weight_of_clean_index_value_for_integrity_index_weight, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Weight Of Sum Index Value For Integrity Index Weight: Integrity-index weight for the sum index
-- value (16 ASCII digits with 6 implied decimal places).

koscom_mdcsrealtime_commodities_exture_v2_021.weight_of_sum_index_value_for_integrity_index_weight = {}

-- Size: Weight Of Sum Index Value For Integrity Index Weight
koscom_mdcsrealtime_commodities_exture_v2_021.weight_of_sum_index_value_for_integrity_index_weight.size = 16

-- Display: Weight Of Sum Index Value For Integrity Index Weight
koscom_mdcsrealtime_commodities_exture_v2_021.weight_of_sum_index_value_for_integrity_index_weight.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.weight_of_sum_index_value_for_integrity_index_weight.size):string()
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
koscom_mdcsrealtime_commodities_exture_v2_021.weight_of_sum_index_value_for_integrity_index_weight.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.weight_of_sum_index_value_for_integrity_index_weight.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.weight_of_sum_index_value_for_integrity_index_weight, range, value, "Weight Of Sum Index Value For Integrity Index Weight: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Weight Of Sum Index Value For Integrity Index Weight is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.weight_of_sum_index_value_for_integrity_index_weight.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.weight_of_sum_index_value_for_integrity_index_weight, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Weight Of Zero Re Investment Index Value For Integrity Index Weight: Integrity-index weight for
-- the zero re-investment index value (16 ASCII digits with 6 implied decimal places).

koscom_mdcsrealtime_commodities_exture_v2_021.weight_of_zero_re_investment_index_value_for_integrity_index_weight = {}

-- Size: Weight Of Zero Re Investment Index Value For Integrity Index Weight
koscom_mdcsrealtime_commodities_exture_v2_021.weight_of_zero_re_investment_index_value_for_integrity_index_weight.size = 16

-- Display: Weight Of Zero Re Investment Index Value For Integrity Index Weight
koscom_mdcsrealtime_commodities_exture_v2_021.weight_of_zero_re_investment_index_value_for_integrity_index_weight.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.weight_of_zero_re_investment_index_value_for_integrity_index_weight.size):string()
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
koscom_mdcsrealtime_commodities_exture_v2_021.weight_of_zero_re_investment_index_value_for_integrity_index_weight.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.weight_of_zero_re_investment_index_value_for_integrity_index_weight.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.weight_of_zero_re_investment_index_value_for_integrity_index_weight, range, value, "Weight Of Zero Re Investment Index Value For Integrity Index Weight: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Weight Of Zero Re Investment Index Value For Integrity Index Weight is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.weight_of_zero_re_investment_index_value_for_integrity_index_weight.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.weight_of_zero_re_investment_index_value_for_integrity_index_weight, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Yesterdays Closing Price: Yesterday's Closing Price.

koscom_mdcsrealtime_commodities_exture_v2_021.yesterdays_closing_price = {}

-- Size: Yesterdays Closing Price
koscom_mdcsrealtime_commodities_exture_v2_021.yesterdays_closing_price.size = 11

-- Display: Yesterdays Closing Price
koscom_mdcsrealtime_commodities_exture_v2_021.yesterdays_closing_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.yesterdays_closing_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Yesterdays Closing Price: No Value"
  end

  return "Yesterdays Closing Price: "..text
end

-- Dissect: Yesterdays Closing Price
koscom_mdcsrealtime_commodities_exture_v2_021.yesterdays_closing_price.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.yesterdays_closing_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.yesterdays_closing_price, range, value, "Yesterdays Closing Price: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Yesterdays Closing Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.yesterdays_closing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.yesterdays_closing_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Yesterdays Closing Price Type Code: 1: Regular closing price 2: Quotation 3: No Trades 4:
-- Quotation of an Issue of which base price is settled with a today's single price.

koscom_mdcsrealtime_commodities_exture_v2_021.yesterdays_closing_price_type_code = {}

-- Size: Yesterdays Closing Price Type Code
koscom_mdcsrealtime_commodities_exture_v2_021.yesterdays_closing_price_type_code.size = 1

-- Display: Yesterdays Closing Price Type Code
koscom_mdcsrealtime_commodities_exture_v2_021.yesterdays_closing_price_type_code.labels = {
  ["1"] = "Yesterdays Closing Price Type Code: Regular Closing Price (1)",
  ["2"] = "Yesterdays Closing Price Type Code: Quotation (2)",
  ["3"] = "Yesterdays Closing Price Type Code: No Trades (3)",
  ["4"] = "Yesterdays Closing Price Type Code: Quotation With Todays Single Price As Base Price (4)",
}

koscom_mdcsrealtime_commodities_exture_v2_021.yesterdays_closing_price_type_code.display = function(value)
  return koscom_mdcsrealtime_commodities_exture_v2_021.yesterdays_closing_price_type_code.labels[value] or "Yesterdays Closing Price Type Code: Unknown("..value..")"
end

-- Dissect: Yesterdays Closing Price Type Code
koscom_mdcsrealtime_commodities_exture_v2_021.yesterdays_closing_price_type_code.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.yesterdays_closing_price_type_code.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(koscom_mdcsrealtime_commodities_exture_v2_021.text_encoding)
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.yesterdays_closing_price_type_code.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Yesterdays Closing Price Type Code: No Value"
  end

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.yesterdays_closing_price_type_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Zero Re Investment Index Weight: Weighted zero re-investment index value (16 ASCII digits with 6
-- implied decimal places).

koscom_mdcsrealtime_commodities_exture_v2_021.zero_re_investment_index_weight = {}

-- Size: Zero Re Investment Index Weight
koscom_mdcsrealtime_commodities_exture_v2_021.zero_re_investment_index_weight.size = 16

-- Display: Zero Re Investment Index Weight
koscom_mdcsrealtime_commodities_exture_v2_021.zero_re_investment_index_weight.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.zero_re_investment_index_weight.size):string()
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
koscom_mdcsrealtime_commodities_exture_v2_021.zero_re_investment_index_weight.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.zero_re_investment_index_weight.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.zero_re_investment_index_weight, range, value, "Zero Re Investment Index Weight: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Zero Re Investment Index Weight is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.zero_re_investment_index_weight.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.zero_re_investment_index_weight, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Zero Re-Investment Index Krx: Zero re-investment index value (16 ASCII digits with 6 implied
-- decimal places).

koscom_mdcsrealtime_commodities_exture_v2_021.zero_reinvestment_index_krx = {}

-- Size: Zero Re-Investment Index Krx
koscom_mdcsrealtime_commodities_exture_v2_021.zero_reinvestment_index_krx.size = 16

-- Display: Zero Re-Investment Index Krx
koscom_mdcsrealtime_commodities_exture_v2_021.zero_reinvestment_index_krx.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.zero_reinvestment_index_krx.size):string()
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
koscom_mdcsrealtime_commodities_exture_v2_021.zero_reinvestment_index_krx.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.zero_reinvestment_index_krx.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.zero_reinvestment_index_krx, range, value, "Zero Re-Investment Index Krx: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Zero Re-Investment Index Krx is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.zero_reinvestment_index_krx.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.zero_reinvestment_index_krx, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Zero Re-Investment Index Ktb: Zero re-investment index (11 ASCII digits with 4 implied decimal
-- places).

koscom_mdcsrealtime_commodities_exture_v2_021.zero_reinvestment_index_ktb = {}

-- Size: Zero Re-Investment Index Ktb
koscom_mdcsrealtime_commodities_exture_v2_021.zero_reinvestment_index_ktb.size = 11

-- Display: Zero Re-Investment Index Ktb
koscom_mdcsrealtime_commodities_exture_v2_021.zero_reinvestment_index_ktb.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, koscom_mdcsrealtime_commodities_exture_v2_021.zero_reinvestment_index_ktb.size):string()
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
koscom_mdcsrealtime_commodities_exture_v2_021.zero_reinvestment_index_ktb.dissect = function(buffer, offset, packet, parent)
  local length = koscom_mdcsrealtime_commodities_exture_v2_021.zero_reinvestment_index_ktb.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.zero_reinvestment_index_ktb, range, value, "Zero Re-Investment Index Ktb: Not Applicable")
    item:add_proto_expert_info(omi_koscom_mdcsrealtime_commodities_exture_v2_021.experts.not_a_number, "Zero Re-Investment Index Ktb is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = koscom_mdcsrealtime_commodities_exture_v2_021.zero_reinvestment_index_ktb.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.zero_reinvestment_index_ktb, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Koscom MdcsRealtime Commodities Exture 2.021
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Spot Gold Random End Message: Spot Gold Random End. Reports random extension of the call auction
-- window when conditional random-end is triggered.

koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_random_end_message = {}

-- Size: Spot Gold Random End Message
koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_random_end_message.size =
  koscom_mdcsrealtime_commodities_exture_v2_021.message_sequence_number.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.board_id.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.a_designated_number_for_an_issue.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.random_end_event_trigger_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.size

-- Display: Spot Gold Random End Message
koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_random_end_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Spot Gold Random End Message
koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_random_end_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Sequence Number: Int
  index, message_sequence_number = koscom_mdcsrealtime_commodities_exture_v2_021.message_sequence_number.dissect(buffer, index, packet, parent)

  -- Board Id: String
  index, board_id = koscom_mdcsrealtime_commodities_exture_v2_021.board_id.dissect(buffer, index, packet, parent)

  -- Isin Code: String
  index, isin_code = koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.dissect(buffer, index, packet, parent)

  -- A Designated Number For An Issue: Int
  index, a_designated_number_for_an_issue = koscom_mdcsrealtime_commodities_exture_v2_021.a_designated_number_for_an_issue.dissect(buffer, index, packet, parent)

  -- Random End Event Trigger Code: String
  index, random_end_event_trigger_code = koscom_mdcsrealtime_commodities_exture_v2_021.random_end_event_trigger_code.dissect(buffer, index, packet, parent)

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Spot Gold Random End Message
koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_random_end_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.spot_gold_random_end_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_random_end_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_random_end_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_random_end_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Emissions Market Operation Schedule Message: Emissions Market Operation Schedule.

koscom_mdcsrealtime_commodities_exture_v2_021.emissions_market_operation_schedule_message = {}

-- Size: Emissions Market Operation Schedule Message
koscom_mdcsrealtime_commodities_exture_v2_021.emissions_market_operation_schedule_message.size =
  koscom_mdcsrealtime_commodities_exture_v2_021.market_operation_product_id.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.board_id.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.board_event_id.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.start_time_of_a_board_event.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.board_event_group_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.session_start_end_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.session_id.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.isin_code_of_a_common_stock.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.product_id.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.trading_halt_reason_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.trading_halt_type_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.step_applied.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.price_limit_range_expansion_for_base_issue_type_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.expected_time_of_expanding_price_limit_range.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.size

-- Display: Emissions Market Operation Schedule Message
koscom_mdcsrealtime_commodities_exture_v2_021.emissions_market_operation_schedule_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Emissions Market Operation Schedule Message
koscom_mdcsrealtime_commodities_exture_v2_021.emissions_market_operation_schedule_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Market Operation Product Id: String
  index, market_operation_product_id = koscom_mdcsrealtime_commodities_exture_v2_021.market_operation_product_id.dissect(buffer, index, packet, parent)

  -- Board Id: String
  index, board_id = koscom_mdcsrealtime_commodities_exture_v2_021.board_id.dissect(buffer, index, packet, parent)

  -- Board Event Id: String
  index, board_event_id = koscom_mdcsrealtime_commodities_exture_v2_021.board_event_id.dissect(buffer, index, packet, parent)

  -- Start Time Of A Board Event: String
  index, start_time_of_a_board_event = koscom_mdcsrealtime_commodities_exture_v2_021.start_time_of_a_board_event.dissect(buffer, index, packet, parent)

  -- Board Event Group Code: Int
  index, board_event_group_code = koscom_mdcsrealtime_commodities_exture_v2_021.board_event_group_code.dissect(buffer, index, packet, parent)

  -- Session Start End Code: String
  index, session_start_end_code = koscom_mdcsrealtime_commodities_exture_v2_021.session_start_end_code.dissect(buffer, index, packet, parent)

  -- Session Id: String
  index, session_id = koscom_mdcsrealtime_commodities_exture_v2_021.session_id.dissect(buffer, index, packet, parent)

  -- Isin Code: String
  index, isin_code = koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.dissect(buffer, index, packet, parent)

  -- Isin Code Of A Common Stock: String
  index, isin_code_of_a_common_stock = koscom_mdcsrealtime_commodities_exture_v2_021.isin_code_of_a_common_stock.dissect(buffer, index, packet, parent)

  -- Product Id: String
  index, product_id = koscom_mdcsrealtime_commodities_exture_v2_021.product_id.dissect(buffer, index, packet, parent)

  -- Trading Halt Reason Code: String
  index, trading_halt_reason_code = koscom_mdcsrealtime_commodities_exture_v2_021.trading_halt_reason_code.dissect(buffer, index, packet, parent)

  -- Trading Halt Type Code: String
  index, trading_halt_type_code = koscom_mdcsrealtime_commodities_exture_v2_021.trading_halt_type_code.dissect(buffer, index, packet, parent)

  -- Step Applied: Int
  index, step_applied = koscom_mdcsrealtime_commodities_exture_v2_021.step_applied.dissect(buffer, index, packet, parent)

  -- Price Limit Range Expansion For Base Issue Type Code: String
  index, price_limit_range_expansion_for_base_issue_type_code = koscom_mdcsrealtime_commodities_exture_v2_021.price_limit_range_expansion_for_base_issue_type_code.dissect(buffer, index, packet, parent)

  -- Expected Time Of Expanding Price Limit Range: String
  index, expected_time_of_expanding_price_limit_range = koscom_mdcsrealtime_commodities_exture_v2_021.expected_time_of_expanding_price_limit_range.dissect(buffer, index, packet, parent)

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Emissions Market Operation Schedule Message
koscom_mdcsrealtime_commodities_exture_v2_021.emissions_market_operation_schedule_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.emissions_market_operation_schedule_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_commodities_exture_v2_021.emissions_market_operation_schedule_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_commodities_exture_v2_021.emissions_market_operation_schedule_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_commodities_exture_v2_021.emissions_market_operation_schedule_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Emissions Issue Closing Message: Emissions Issue Closing.

koscom_mdcsrealtime_commodities_exture_v2_021.emissions_issue_closing_message = {}

-- Size: Emissions Issue Closing Message
koscom_mdcsrealtime_commodities_exture_v2_021.emissions_issue_closing_message.size =
  koscom_mdcsrealtime_commodities_exture_v2_021.message_sequence_number.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.board_id.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.a_designated_number_for_an_issue.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_long.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_type_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.filler_11.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.second_filler_11.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_weighted_stock_price_average.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_base_price_of_buy_in.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_upper_limit_of_buy_in.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_lower_limit_of_buy_in.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.size

-- Display: Emissions Issue Closing Message
koscom_mdcsrealtime_commodities_exture_v2_021.emissions_issue_closing_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Emissions Issue Closing Message
koscom_mdcsrealtime_commodities_exture_v2_021.emissions_issue_closing_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Sequence Number: Int
  index, message_sequence_number = koscom_mdcsrealtime_commodities_exture_v2_021.message_sequence_number.dissect(buffer, index, packet, parent)

  -- Board Id: String
  index, board_id = koscom_mdcsrealtime_commodities_exture_v2_021.board_id.dissect(buffer, index, packet, parent)

  -- Isin Code: String
  index, isin_code = koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.dissect(buffer, index, packet, parent)

  -- A Designated Number For An Issue: Int
  index, a_designated_number_for_an_issue = koscom_mdcsrealtime_commodities_exture_v2_021.a_designated_number_for_an_issue.dissect(buffer, index, packet, parent)

  -- Closing Price Long: Double
  index, closing_price_long = koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_long.dissect(buffer, index, packet, parent)

  -- Closing Price Type Code: String
  index, closing_price_type_code = koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_type_code.dissect(buffer, index, packet, parent)

  -- Filler 11: Double
  if show.padding then
    index, filler_11 = koscom_mdcsrealtime_commodities_exture_v2_021.filler_11.dissect(buffer, index, packet, parent)
  else
    index = index + koscom_mdcsrealtime_commodities_exture_v2_021.filler_11.size
  end

  -- Second Filler 11: Double
  if show.padding then
    index, second_filler_11 = koscom_mdcsrealtime_commodities_exture_v2_021.second_filler_11.dissect(buffer, index, packet, parent)
  else
    index = index + koscom_mdcsrealtime_commodities_exture_v2_021.second_filler_11.size
  end

  -- Closing Price Weighted Stock Price Average: Double
  index, closing_price_weighted_stock_price_average = koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_weighted_stock_price_average.dissect(buffer, index, packet, parent)

  -- Closing Price Base Price Of Buy In: Double
  index, closing_price_base_price_of_buy_in = koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_base_price_of_buy_in.dissect(buffer, index, packet, parent)

  -- Closing Price Upper Limit Of Buy In: Double
  index, closing_price_upper_limit_of_buy_in = koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_upper_limit_of_buy_in.dissect(buffer, index, packet, parent)

  -- Closing Price Lower Limit Of Buy In: Double
  index, closing_price_lower_limit_of_buy_in = koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_lower_limit_of_buy_in.dissect(buffer, index, packet, parent)

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Emissions Issue Closing Message
koscom_mdcsrealtime_commodities_exture_v2_021.emissions_issue_closing_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.emissions_issue_closing_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_commodities_exture_v2_021.emissions_issue_closing_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_commodities_exture_v2_021.emissions_issue_closing_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_commodities_exture_v2_021.emissions_issue_closing_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Emissions Market Operation Ts Message: Emissions Market Operation TS.

koscom_mdcsrealtime_commodities_exture_v2_021.emissions_market_operation_ts_message = {}

-- Size: Emissions Market Operation Ts Message
koscom_mdcsrealtime_commodities_exture_v2_021.emissions_market_operation_ts_message.size =
  koscom_mdcsrealtime_commodities_exture_v2_021.message_sequence_number.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.board_id.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.session_id.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.a_designated_number_for_an_issue.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.processing_time_of_trading_system.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.board_event_id.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.start_time_of_a_board_event.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.board_event_group_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.trading_halt_reason_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.size

-- Display: Emissions Market Operation Ts Message
koscom_mdcsrealtime_commodities_exture_v2_021.emissions_market_operation_ts_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Emissions Market Operation Ts Message
koscom_mdcsrealtime_commodities_exture_v2_021.emissions_market_operation_ts_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Sequence Number: Int
  index, message_sequence_number = koscom_mdcsrealtime_commodities_exture_v2_021.message_sequence_number.dissect(buffer, index, packet, parent)

  -- Board Id: String
  index, board_id = koscom_mdcsrealtime_commodities_exture_v2_021.board_id.dissect(buffer, index, packet, parent)

  -- Session Id: String
  index, session_id = koscom_mdcsrealtime_commodities_exture_v2_021.session_id.dissect(buffer, index, packet, parent)

  -- Isin Code: String
  index, isin_code = koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.dissect(buffer, index, packet, parent)

  -- A Designated Number For An Issue: Int
  index, a_designated_number_for_an_issue = koscom_mdcsrealtime_commodities_exture_v2_021.a_designated_number_for_an_issue.dissect(buffer, index, packet, parent)

  -- Processing Time Of Trading System: String
  index, processing_time_of_trading_system = koscom_mdcsrealtime_commodities_exture_v2_021.processing_time_of_trading_system.dissect(buffer, index, packet, parent)

  -- Board Event Id: String
  index, board_event_id = koscom_mdcsrealtime_commodities_exture_v2_021.board_event_id.dissect(buffer, index, packet, parent)

  -- Start Time Of A Board Event: String
  index, start_time_of_a_board_event = koscom_mdcsrealtime_commodities_exture_v2_021.start_time_of_a_board_event.dissect(buffer, index, packet, parent)

  -- Board Event Group Code: Int
  index, board_event_group_code = koscom_mdcsrealtime_commodities_exture_v2_021.board_event_group_code.dissect(buffer, index, packet, parent)

  -- Trading Halt Reason Code: String
  index, trading_halt_reason_code = koscom_mdcsrealtime_commodities_exture_v2_021.trading_halt_reason_code.dissect(buffer, index, packet, parent)

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Emissions Market Operation Ts Message
koscom_mdcsrealtime_commodities_exture_v2_021.emissions_market_operation_ts_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.emissions_market_operation_ts_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_commodities_exture_v2_021.emissions_market_operation_ts_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_commodities_exture_v2_021.emissions_market_operation_ts_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_commodities_exture_v2_021.emissions_market_operation_ts_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Spot Gold Market Operation Schedule Message: Spot Gold Market Operation Schedule.

koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_market_operation_schedule_message = {}

-- Size: Spot Gold Market Operation Schedule Message
koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_market_operation_schedule_message.size =
  koscom_mdcsrealtime_commodities_exture_v2_021.market_operation_product_id.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.board_id.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.board_event_id.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.start_time_of_a_board_event.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.board_event_group_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.session_start_end_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.session_id.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.isin_code_of_a_common_stock.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.product_id.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.trading_halt_reason_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.trading_halt_type_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.step_applied.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.price_limit_range_expansion_for_base_issue_type_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.expected_time_of_expanding_price_limit_range.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.size

-- Display: Spot Gold Market Operation Schedule Message
koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_market_operation_schedule_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Spot Gold Market Operation Schedule Message
koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_market_operation_schedule_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Market Operation Product Id: String
  index, market_operation_product_id = koscom_mdcsrealtime_commodities_exture_v2_021.market_operation_product_id.dissect(buffer, index, packet, parent)

  -- Board Id: String
  index, board_id = koscom_mdcsrealtime_commodities_exture_v2_021.board_id.dissect(buffer, index, packet, parent)

  -- Board Event Id: String
  index, board_event_id = koscom_mdcsrealtime_commodities_exture_v2_021.board_event_id.dissect(buffer, index, packet, parent)

  -- Start Time Of A Board Event: String
  index, start_time_of_a_board_event = koscom_mdcsrealtime_commodities_exture_v2_021.start_time_of_a_board_event.dissect(buffer, index, packet, parent)

  -- Board Event Group Code: Int
  index, board_event_group_code = koscom_mdcsrealtime_commodities_exture_v2_021.board_event_group_code.dissect(buffer, index, packet, parent)

  -- Session Start End Code: String
  index, session_start_end_code = koscom_mdcsrealtime_commodities_exture_v2_021.session_start_end_code.dissect(buffer, index, packet, parent)

  -- Session Id: String
  index, session_id = koscom_mdcsrealtime_commodities_exture_v2_021.session_id.dissect(buffer, index, packet, parent)

  -- Isin Code: String
  index, isin_code = koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.dissect(buffer, index, packet, parent)

  -- Isin Code Of A Common Stock: String
  index, isin_code_of_a_common_stock = koscom_mdcsrealtime_commodities_exture_v2_021.isin_code_of_a_common_stock.dissect(buffer, index, packet, parent)

  -- Product Id: String
  index, product_id = koscom_mdcsrealtime_commodities_exture_v2_021.product_id.dissect(buffer, index, packet, parent)

  -- Trading Halt Reason Code: String
  index, trading_halt_reason_code = koscom_mdcsrealtime_commodities_exture_v2_021.trading_halt_reason_code.dissect(buffer, index, packet, parent)

  -- Trading Halt Type Code: String
  index, trading_halt_type_code = koscom_mdcsrealtime_commodities_exture_v2_021.trading_halt_type_code.dissect(buffer, index, packet, parent)

  -- Step Applied: Int
  index, step_applied = koscom_mdcsrealtime_commodities_exture_v2_021.step_applied.dissect(buffer, index, packet, parent)

  -- Price Limit Range Expansion For Base Issue Type Code: String
  index, price_limit_range_expansion_for_base_issue_type_code = koscom_mdcsrealtime_commodities_exture_v2_021.price_limit_range_expansion_for_base_issue_type_code.dissect(buffer, index, packet, parent)

  -- Expected Time Of Expanding Price Limit Range: String
  index, expected_time_of_expanding_price_limit_range = koscom_mdcsrealtime_commodities_exture_v2_021.expected_time_of_expanding_price_limit_range.dissect(buffer, index, packet, parent)

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Spot Gold Market Operation Schedule Message
koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_market_operation_schedule_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.spot_gold_market_operation_schedule_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_market_operation_schedule_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_market_operation_schedule_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_market_operation_schedule_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Spot Gold Issue Closing Message: Spot Gold Issue Closing.

koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_issue_closing_message = {}

-- Size: Spot Gold Issue Closing Message
koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_issue_closing_message.size =
  koscom_mdcsrealtime_commodities_exture_v2_021.message_sequence_number.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.board_id.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.a_designated_number_for_an_issue.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_long.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_type_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.filler_11.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.second_filler_11.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_weighted_stock_price_average.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_base_price_of_buy_in.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_upper_limit_of_buy_in.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_lower_limit_of_buy_in.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.size

-- Display: Spot Gold Issue Closing Message
koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_issue_closing_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Spot Gold Issue Closing Message
koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_issue_closing_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Sequence Number: Int
  index, message_sequence_number = koscom_mdcsrealtime_commodities_exture_v2_021.message_sequence_number.dissect(buffer, index, packet, parent)

  -- Board Id: String
  index, board_id = koscom_mdcsrealtime_commodities_exture_v2_021.board_id.dissect(buffer, index, packet, parent)

  -- Isin Code: String
  index, isin_code = koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.dissect(buffer, index, packet, parent)

  -- A Designated Number For An Issue: Int
  index, a_designated_number_for_an_issue = koscom_mdcsrealtime_commodities_exture_v2_021.a_designated_number_for_an_issue.dissect(buffer, index, packet, parent)

  -- Closing Price Long: Double
  index, closing_price_long = koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_long.dissect(buffer, index, packet, parent)

  -- Closing Price Type Code: String
  index, closing_price_type_code = koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_type_code.dissect(buffer, index, packet, parent)

  -- Filler 11: Double
  if show.padding then
    index, filler_11 = koscom_mdcsrealtime_commodities_exture_v2_021.filler_11.dissect(buffer, index, packet, parent)
  else
    index = index + koscom_mdcsrealtime_commodities_exture_v2_021.filler_11.size
  end

  -- Second Filler 11: Double
  if show.padding then
    index, second_filler_11 = koscom_mdcsrealtime_commodities_exture_v2_021.second_filler_11.dissect(buffer, index, packet, parent)
  else
    index = index + koscom_mdcsrealtime_commodities_exture_v2_021.second_filler_11.size
  end

  -- Closing Price Weighted Stock Price Average: Double
  index, closing_price_weighted_stock_price_average = koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_weighted_stock_price_average.dissect(buffer, index, packet, parent)

  -- Closing Price Base Price Of Buy In: Double
  index, closing_price_base_price_of_buy_in = koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_base_price_of_buy_in.dissect(buffer, index, packet, parent)

  -- Closing Price Upper Limit Of Buy In: Double
  index, closing_price_upper_limit_of_buy_in = koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_upper_limit_of_buy_in.dissect(buffer, index, packet, parent)

  -- Closing Price Lower Limit Of Buy In: Double
  index, closing_price_lower_limit_of_buy_in = koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_lower_limit_of_buy_in.dissect(buffer, index, packet, parent)

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Spot Gold Issue Closing Message
koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_issue_closing_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.spot_gold_issue_closing_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_issue_closing_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_issue_closing_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_issue_closing_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Spot Gold Market Operation Ts Message: Spot Gold Market Operation TS.

koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_market_operation_ts_message = {}

-- Size: Spot Gold Market Operation Ts Message
koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_market_operation_ts_message.size =
  koscom_mdcsrealtime_commodities_exture_v2_021.message_sequence_number.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.board_id.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.session_id.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.a_designated_number_for_an_issue.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.processing_time_of_trading_system.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.board_event_id.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.start_time_of_a_board_event.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.board_event_group_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.trading_halt_reason_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.size

-- Display: Spot Gold Market Operation Ts Message
koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_market_operation_ts_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Spot Gold Market Operation Ts Message
koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_market_operation_ts_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Sequence Number: Int
  index, message_sequence_number = koscom_mdcsrealtime_commodities_exture_v2_021.message_sequence_number.dissect(buffer, index, packet, parent)

  -- Board Id: String
  index, board_id = koscom_mdcsrealtime_commodities_exture_v2_021.board_id.dissect(buffer, index, packet, parent)

  -- Session Id: String
  index, session_id = koscom_mdcsrealtime_commodities_exture_v2_021.session_id.dissect(buffer, index, packet, parent)

  -- Isin Code: String
  index, isin_code = koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.dissect(buffer, index, packet, parent)

  -- A Designated Number For An Issue: Int
  index, a_designated_number_for_an_issue = koscom_mdcsrealtime_commodities_exture_v2_021.a_designated_number_for_an_issue.dissect(buffer, index, packet, parent)

  -- Processing Time Of Trading System: String
  index, processing_time_of_trading_system = koscom_mdcsrealtime_commodities_exture_v2_021.processing_time_of_trading_system.dissect(buffer, index, packet, parent)

  -- Board Event Id: String
  index, board_event_id = koscom_mdcsrealtime_commodities_exture_v2_021.board_event_id.dissect(buffer, index, packet, parent)

  -- Start Time Of A Board Event: String
  index, start_time_of_a_board_event = koscom_mdcsrealtime_commodities_exture_v2_021.start_time_of_a_board_event.dissect(buffer, index, packet, parent)

  -- Board Event Group Code: Int
  index, board_event_group_code = koscom_mdcsrealtime_commodities_exture_v2_021.board_event_group_code.dissect(buffer, index, packet, parent)

  -- Trading Halt Reason Code: String
  index, trading_halt_reason_code = koscom_mdcsrealtime_commodities_exture_v2_021.trading_halt_reason_code.dissect(buffer, index, packet, parent)

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Spot Gold Market Operation Ts Message
koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_market_operation_ts_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.spot_gold_market_operation_ts_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_market_operation_ts_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_market_operation_ts_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_market_operation_ts_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- External Gold Spot Closing Price Message: External Gold Spot (Closing Price) (IFMSRID0036) —
-- Commodities A CMD variant. NESTED-BRANCH NOTE: TR-CODE M200G is shared with the Real-time variant
-- (IFMSRID0035); the Data Type field (field 3) discriminates between Closing Price and Real-time.
-- The loader will need an inner Branch on Data Type once the nested-Branch shape is settled.
-- Real-time variant deferred.

koscom_mdcsrealtime_commodities_exture_v2_021.external_gold_spot_closing_price_message = {}

-- Size: External Gold Spot Closing Price Message
koscom_mdcsrealtime_commodities_exture_v2_021.external_gold_spot_closing_price_message.size =
  koscom_mdcsrealtime_commodities_exture_v2_021.data_type.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.job_code_symbol.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.trading_date.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.trading_time.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.opening_price_short.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.high_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.low_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_short.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.change_from_previous_day_sign.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.change_from_previous_day.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.fluctuating_rate.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_quote.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_quote.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.currency_code_long.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.conversion_basic_exchange_rate.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.size

-- Display: External Gold Spot Closing Price Message
koscom_mdcsrealtime_commodities_exture_v2_021.external_gold_spot_closing_price_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: External Gold Spot Closing Price Message
koscom_mdcsrealtime_commodities_exture_v2_021.external_gold_spot_closing_price_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Data Type: String
  index, data_type = koscom_mdcsrealtime_commodities_exture_v2_021.data_type.dissect(buffer, index, packet, parent)

  -- Job Code Symbol: String
  index, job_code_symbol = koscom_mdcsrealtime_commodities_exture_v2_021.job_code_symbol.dissect(buffer, index, packet, parent)

  -- Trading Date: String
  index, trading_date = koscom_mdcsrealtime_commodities_exture_v2_021.trading_date.dissect(buffer, index, packet, parent)

  -- Trading Time: String
  index, trading_time = koscom_mdcsrealtime_commodities_exture_v2_021.trading_time.dissect(buffer, index, packet, parent)

  -- Opening Price Short: String
  index, opening_price_short = koscom_mdcsrealtime_commodities_exture_v2_021.opening_price_short.dissect(buffer, index, packet, parent)

  -- High Price: String
  index, high_price = koscom_mdcsrealtime_commodities_exture_v2_021.high_price.dissect(buffer, index, packet, parent)

  -- Low Price: String
  index, low_price = koscom_mdcsrealtime_commodities_exture_v2_021.low_price.dissect(buffer, index, packet, parent)

  -- Closing Price Short: String
  index, closing_price_short = koscom_mdcsrealtime_commodities_exture_v2_021.closing_price_short.dissect(buffer, index, packet, parent)

  -- Change From Previous Day Sign: String
  index, change_from_previous_day_sign = koscom_mdcsrealtime_commodities_exture_v2_021.change_from_previous_day_sign.dissect(buffer, index, packet, parent)

  -- Change From Previous Day: String
  index, change_from_previous_day = koscom_mdcsrealtime_commodities_exture_v2_021.change_from_previous_day.dissect(buffer, index, packet, parent)

  -- Fluctuating Rate: String
  index, fluctuating_rate = koscom_mdcsrealtime_commodities_exture_v2_021.fluctuating_rate.dissect(buffer, index, packet, parent)

  -- Bid Quote: String
  index, bid_quote = koscom_mdcsrealtime_commodities_exture_v2_021.bid_quote.dissect(buffer, index, packet, parent)

  -- Ask Quote: String
  index, ask_quote = koscom_mdcsrealtime_commodities_exture_v2_021.ask_quote.dissect(buffer, index, packet, parent)

  -- Currency Code Long: String
  index, currency_code_long = koscom_mdcsrealtime_commodities_exture_v2_021.currency_code_long.dissect(buffer, index, packet, parent)

  -- Conversion Basic Exchange Rate: String
  index, conversion_basic_exchange_rate = koscom_mdcsrealtime_commodities_exture_v2_021.conversion_basic_exchange_rate.dissect(buffer, index, packet, parent)

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: External Gold Spot Closing Price Message
koscom_mdcsrealtime_commodities_exture_v2_021.external_gold_spot_closing_price_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.external_gold_spot_closing_price_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_commodities_exture_v2_021.external_gold_spot_closing_price_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_commodities_exture_v2_021.external_gold_spot_closing_price_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_commodities_exture_v2_021.external_gold_spot_closing_price_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Emissions Batch Data Message: Emissions Batch Data. Per-issue reference data dumped at
-- start-of-day.

koscom_mdcsrealtime_commodities_exture_v2_021.emissions_batch_data_message = {}

-- Size: Emissions Batch Data Message
koscom_mdcsrealtime_commodities_exture_v2_021.emissions_batch_data_message.size =
  koscom_mdcsrealtime_commodities_exture_v2_021.message_sequence_number.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.total_number_of_instruments_of_the_contract.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.business_date.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.a_designated_number_for_an_issue.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.abbreviated_issue_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.issue_name.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.abbreviated_issue_name.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.english_issue_name.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.abbreviated_issue_name_in_en.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.market_operation_product_id.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.security_group_id.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.listing_date.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.delisting_date.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.market_id.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.upper_limit_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lower_limit_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.base_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.random_end_trigger_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.trading_halt.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.unit_of_volume_in_main_board.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.yesterdays_closing_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.yesterdays_closing_price_type_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.substitute_price_of_securities.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.appraisal_ratio_of_substitute_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.a_representative_issue_to_calculate_base_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.allowance_offset_type_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.an_issue_of_which_base_price_is_settled_with_a_todays_single_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.size

-- Display: Emissions Batch Data Message
koscom_mdcsrealtime_commodities_exture_v2_021.emissions_batch_data_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Emissions Batch Data Message
koscom_mdcsrealtime_commodities_exture_v2_021.emissions_batch_data_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Sequence Number: Int
  index, message_sequence_number = koscom_mdcsrealtime_commodities_exture_v2_021.message_sequence_number.dissect(buffer, index, packet, parent)

  -- Total Number Of Instruments Of The Contract: Int
  index, total_number_of_instruments_of_the_contract = koscom_mdcsrealtime_commodities_exture_v2_021.total_number_of_instruments_of_the_contract.dissect(buffer, index, packet, parent)

  -- Business Date: String
  index, business_date = koscom_mdcsrealtime_commodities_exture_v2_021.business_date.dissect(buffer, index, packet, parent)

  -- Isin Code: String
  index, isin_code = koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.dissect(buffer, index, packet, parent)

  -- A Designated Number For An Issue: Int
  index, a_designated_number_for_an_issue = koscom_mdcsrealtime_commodities_exture_v2_021.a_designated_number_for_an_issue.dissect(buffer, index, packet, parent)

  -- Abbreviated Issue Code: String
  index, abbreviated_issue_code = koscom_mdcsrealtime_commodities_exture_v2_021.abbreviated_issue_code.dissect(buffer, index, packet, parent)

  -- Issue Name: String
  index, issue_name = koscom_mdcsrealtime_commodities_exture_v2_021.issue_name.dissect(buffer, index, packet, parent)

  -- Abbreviated Issue Name: String
  index, abbreviated_issue_name = koscom_mdcsrealtime_commodities_exture_v2_021.abbreviated_issue_name.dissect(buffer, index, packet, parent)

  -- English Issue Name: String
  index, english_issue_name = koscom_mdcsrealtime_commodities_exture_v2_021.english_issue_name.dissect(buffer, index, packet, parent)

  -- Abbreviated Issue Name In En: String
  index, abbreviated_issue_name_in_en = koscom_mdcsrealtime_commodities_exture_v2_021.abbreviated_issue_name_in_en.dissect(buffer, index, packet, parent)

  -- Market Operation Product Id: String
  index, market_operation_product_id = koscom_mdcsrealtime_commodities_exture_v2_021.market_operation_product_id.dissect(buffer, index, packet, parent)

  -- Security Group Id: String
  index, security_group_id = koscom_mdcsrealtime_commodities_exture_v2_021.security_group_id.dissect(buffer, index, packet, parent)

  -- Listing Date: String
  index, listing_date = koscom_mdcsrealtime_commodities_exture_v2_021.listing_date.dissect(buffer, index, packet, parent)

  -- Delisting Date: String
  index, delisting_date = koscom_mdcsrealtime_commodities_exture_v2_021.delisting_date.dissect(buffer, index, packet, parent)

  -- Market Id: String
  index, market_id = koscom_mdcsrealtime_commodities_exture_v2_021.market_id.dissect(buffer, index, packet, parent)

  -- Upper Limit Price: Double
  index, upper_limit_price = koscom_mdcsrealtime_commodities_exture_v2_021.upper_limit_price.dissect(buffer, index, packet, parent)

  -- Lower Limit Price: Double
  index, lower_limit_price = koscom_mdcsrealtime_commodities_exture_v2_021.lower_limit_price.dissect(buffer, index, packet, parent)

  -- Base Price: Double
  index, base_price = koscom_mdcsrealtime_commodities_exture_v2_021.base_price.dissect(buffer, index, packet, parent)

  -- Random End Trigger Code: String
  index, random_end_trigger_code = koscom_mdcsrealtime_commodities_exture_v2_021.random_end_trigger_code.dissect(buffer, index, packet, parent)

  -- Trading Halt: String
  index, trading_halt = koscom_mdcsrealtime_commodities_exture_v2_021.trading_halt.dissect(buffer, index, packet, parent)

  -- Unit Of Volume In Main Board: Long
  index, unit_of_volume_in_main_board = koscom_mdcsrealtime_commodities_exture_v2_021.unit_of_volume_in_main_board.dissect(buffer, index, packet, parent)

  -- Yesterdays Closing Price: Double
  index, yesterdays_closing_price = koscom_mdcsrealtime_commodities_exture_v2_021.yesterdays_closing_price.dissect(buffer, index, packet, parent)

  -- Yesterdays Closing Price Type Code: String
  index, yesterdays_closing_price_type_code = koscom_mdcsrealtime_commodities_exture_v2_021.yesterdays_closing_price_type_code.dissect(buffer, index, packet, parent)

  -- Substitute Price Of Securities: Double
  index, substitute_price_of_securities = koscom_mdcsrealtime_commodities_exture_v2_021.substitute_price_of_securities.dissect(buffer, index, packet, parent)

  -- Appraisal Ratio Of Substitute Price: Double
  index, appraisal_ratio_of_substitute_price = koscom_mdcsrealtime_commodities_exture_v2_021.appraisal_ratio_of_substitute_price.dissect(buffer, index, packet, parent)

  -- A Representative Issue To Calculate Base Price: String
  index, a_representative_issue_to_calculate_base_price = koscom_mdcsrealtime_commodities_exture_v2_021.a_representative_issue_to_calculate_base_price.dissect(buffer, index, packet, parent)

  -- Allowance Offset Type Code: String
  index, allowance_offset_type_code = koscom_mdcsrealtime_commodities_exture_v2_021.allowance_offset_type_code.dissect(buffer, index, packet, parent)

  -- An Issue Of Which Base Price Is Settled With A Todays Single Price: String
  index, an_issue_of_which_base_price_is_settled_with_a_todays_single_price = koscom_mdcsrealtime_commodities_exture_v2_021.an_issue_of_which_base_price_is_settled_with_a_todays_single_price.dissect(buffer, index, packet, parent)

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Emissions Batch Data Message
koscom_mdcsrealtime_commodities_exture_v2_021.emissions_batch_data_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.emissions_batch_data_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_commodities_exture_v2_021.emissions_batch_data_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_commodities_exture_v2_021.emissions_batch_data_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_commodities_exture_v2_021.emissions_batch_data_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Spot Gold Batch Data Message: Spot Gold Batch Data. Per-issue reference data dumped at
-- start-of-day.

koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_batch_data_message = {}

-- Size: Spot Gold Batch Data Message
koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_batch_data_message.size =
  koscom_mdcsrealtime_commodities_exture_v2_021.message_sequence_number.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.total_number_of_instruments_of_the_contract.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.business_date.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.a_designated_number_for_an_issue.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.abbreviated_issue_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.issue_name.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.abbreviated_issue_name.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.english_issue_name.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.abbreviated_issue_name_in_en.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.market_operation_product_id.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.security_group_id.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.listing_date.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.delisting_date.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.market_id.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.upper_limit_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lower_limit_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.base_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.random_end_trigger_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.trading_halt.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.unit_of_volume_in_main_board.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.yesterdays_closing_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.yesterdays_closing_price_type_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.substitute_price_of_securities.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.appraisal_ratio_of_substitute_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.a_representative_issue_to_calculate_base_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.size

-- Display: Spot Gold Batch Data Message
koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_batch_data_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Spot Gold Batch Data Message
koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_batch_data_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Sequence Number: Int
  index, message_sequence_number = koscom_mdcsrealtime_commodities_exture_v2_021.message_sequence_number.dissect(buffer, index, packet, parent)

  -- Total Number Of Instruments Of The Contract: Int
  index, total_number_of_instruments_of_the_contract = koscom_mdcsrealtime_commodities_exture_v2_021.total_number_of_instruments_of_the_contract.dissect(buffer, index, packet, parent)

  -- Business Date: String
  index, business_date = koscom_mdcsrealtime_commodities_exture_v2_021.business_date.dissect(buffer, index, packet, parent)

  -- Isin Code: String
  index, isin_code = koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.dissect(buffer, index, packet, parent)

  -- A Designated Number For An Issue: Int
  index, a_designated_number_for_an_issue = koscom_mdcsrealtime_commodities_exture_v2_021.a_designated_number_for_an_issue.dissect(buffer, index, packet, parent)

  -- Abbreviated Issue Code: String
  index, abbreviated_issue_code = koscom_mdcsrealtime_commodities_exture_v2_021.abbreviated_issue_code.dissect(buffer, index, packet, parent)

  -- Issue Name: String
  index, issue_name = koscom_mdcsrealtime_commodities_exture_v2_021.issue_name.dissect(buffer, index, packet, parent)

  -- Abbreviated Issue Name: String
  index, abbreviated_issue_name = koscom_mdcsrealtime_commodities_exture_v2_021.abbreviated_issue_name.dissect(buffer, index, packet, parent)

  -- English Issue Name: String
  index, english_issue_name = koscom_mdcsrealtime_commodities_exture_v2_021.english_issue_name.dissect(buffer, index, packet, parent)

  -- Abbreviated Issue Name In En: String
  index, abbreviated_issue_name_in_en = koscom_mdcsrealtime_commodities_exture_v2_021.abbreviated_issue_name_in_en.dissect(buffer, index, packet, parent)

  -- Market Operation Product Id: String
  index, market_operation_product_id = koscom_mdcsrealtime_commodities_exture_v2_021.market_operation_product_id.dissect(buffer, index, packet, parent)

  -- Security Group Id: String
  index, security_group_id = koscom_mdcsrealtime_commodities_exture_v2_021.security_group_id.dissect(buffer, index, packet, parent)

  -- Listing Date: String
  index, listing_date = koscom_mdcsrealtime_commodities_exture_v2_021.listing_date.dissect(buffer, index, packet, parent)

  -- Delisting Date: String
  index, delisting_date = koscom_mdcsrealtime_commodities_exture_v2_021.delisting_date.dissect(buffer, index, packet, parent)

  -- Market Id: String
  index, market_id = koscom_mdcsrealtime_commodities_exture_v2_021.market_id.dissect(buffer, index, packet, parent)

  -- Upper Limit Price: Double
  index, upper_limit_price = koscom_mdcsrealtime_commodities_exture_v2_021.upper_limit_price.dissect(buffer, index, packet, parent)

  -- Lower Limit Price: Double
  index, lower_limit_price = koscom_mdcsrealtime_commodities_exture_v2_021.lower_limit_price.dissect(buffer, index, packet, parent)

  -- Base Price: Double
  index, base_price = koscom_mdcsrealtime_commodities_exture_v2_021.base_price.dissect(buffer, index, packet, parent)

  -- Random End Trigger Code: String
  index, random_end_trigger_code = koscom_mdcsrealtime_commodities_exture_v2_021.random_end_trigger_code.dissect(buffer, index, packet, parent)

  -- Trading Halt: String
  index, trading_halt = koscom_mdcsrealtime_commodities_exture_v2_021.trading_halt.dissect(buffer, index, packet, parent)

  -- Unit Of Volume In Main Board: Long
  index, unit_of_volume_in_main_board = koscom_mdcsrealtime_commodities_exture_v2_021.unit_of_volume_in_main_board.dissect(buffer, index, packet, parent)

  -- Yesterdays Closing Price: Double
  index, yesterdays_closing_price = koscom_mdcsrealtime_commodities_exture_v2_021.yesterdays_closing_price.dissect(buffer, index, packet, parent)

  -- Yesterdays Closing Price Type Code: String
  index, yesterdays_closing_price_type_code = koscom_mdcsrealtime_commodities_exture_v2_021.yesterdays_closing_price_type_code.dissect(buffer, index, packet, parent)

  -- Substitute Price Of Securities: Double
  index, substitute_price_of_securities = koscom_mdcsrealtime_commodities_exture_v2_021.substitute_price_of_securities.dissect(buffer, index, packet, parent)

  -- Appraisal Ratio Of Substitute Price: Double
  index, appraisal_ratio_of_substitute_price = koscom_mdcsrealtime_commodities_exture_v2_021.appraisal_ratio_of_substitute_price.dissect(buffer, index, packet, parent)

  -- A Representative Issue To Calculate Base Price: String
  index, a_representative_issue_to_calculate_base_price = koscom_mdcsrealtime_commodities_exture_v2_021.a_representative_issue_to_calculate_base_price.dissect(buffer, index, packet, parent)

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Spot Gold Batch Data Message
koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_batch_data_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.spot_gold_batch_data_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_batch_data_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_batch_data_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_batch_data_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Emissions Auction Results Message: Emissions Auction Results per Issue.

koscom_mdcsrealtime_commodities_exture_v2_021.emissions_auction_results_message = {}

-- Size: Emissions Auction Results Message
koscom_mdcsrealtime_commodities_exture_v2_021.emissions_auction_results_message.size =
  koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.a_designated_number_for_an_issue.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.auction_bid_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.auction_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.auction_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.volume_in_the_bid_invitation.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.number_of_bidders.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_to_cover_ratio.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.size

-- Display: Emissions Auction Results Message
koscom_mdcsrealtime_commodities_exture_v2_021.emissions_auction_results_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Emissions Auction Results Message
koscom_mdcsrealtime_commodities_exture_v2_021.emissions_auction_results_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Isin Code: String
  index, isin_code = koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.dissect(buffer, index, packet, parent)

  -- A Designated Number For An Issue: Int
  index, a_designated_number_for_an_issue = koscom_mdcsrealtime_commodities_exture_v2_021.a_designated_number_for_an_issue.dissect(buffer, index, packet, parent)

  -- Auction Bid Volume: Long
  index, auction_bid_volume = koscom_mdcsrealtime_commodities_exture_v2_021.auction_bid_volume.dissect(buffer, index, packet, parent)

  -- Auction Price: Double
  index, auction_price = koscom_mdcsrealtime_commodities_exture_v2_021.auction_price.dissect(buffer, index, packet, parent)

  -- Auction Volume: Long
  index, auction_volume = koscom_mdcsrealtime_commodities_exture_v2_021.auction_volume.dissect(buffer, index, packet, parent)

  -- Volume In The Bid Invitation: Long
  index, volume_in_the_bid_invitation = koscom_mdcsrealtime_commodities_exture_v2_021.volume_in_the_bid_invitation.dissect(buffer, index, packet, parent)

  -- Number Of Bidders: Long
  index, number_of_bidders = koscom_mdcsrealtime_commodities_exture_v2_021.number_of_bidders.dissect(buffer, index, packet, parent)

  -- Bid To Cover Ratio: Double
  index, bid_to_cover_ratio = koscom_mdcsrealtime_commodities_exture_v2_021.bid_to_cover_ratio.dissect(buffer, index, packet, parent)

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Emissions Auction Results Message
koscom_mdcsrealtime_commodities_exture_v2_021.emissions_auction_results_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.emissions_auction_results_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_commodities_exture_v2_021.emissions_auction_results_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_commodities_exture_v2_021.emissions_auction_results_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_commodities_exture_v2_021.emissions_auction_results_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Emissions Determination Of Base Price Message: Emissions Determination of Base Price. Per-issue
-- base price assignment.

koscom_mdcsrealtime_commodities_exture_v2_021.emissions_determination_of_base_price_message = {}

-- Size: Emissions Determination Of Base Price Message
koscom_mdcsrealtime_commodities_exture_v2_021.emissions_determination_of_base_price_message.size =
  koscom_mdcsrealtime_commodities_exture_v2_021.message_sequence_number.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.board_id.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.a_designated_number_for_an_issue.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.base_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.upper_limit_of_base_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lower_limit_of_base_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.block_trading_upper_limit_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.block_trading_lower_limit_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.size

-- Display: Emissions Determination Of Base Price Message
koscom_mdcsrealtime_commodities_exture_v2_021.emissions_determination_of_base_price_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Emissions Determination Of Base Price Message
koscom_mdcsrealtime_commodities_exture_v2_021.emissions_determination_of_base_price_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Sequence Number: Int
  index, message_sequence_number = koscom_mdcsrealtime_commodities_exture_v2_021.message_sequence_number.dissect(buffer, index, packet, parent)

  -- Board Id: String
  index, board_id = koscom_mdcsrealtime_commodities_exture_v2_021.board_id.dissect(buffer, index, packet, parent)

  -- Isin Code: String
  index, isin_code = koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.dissect(buffer, index, packet, parent)

  -- A Designated Number For An Issue: Int
  index, a_designated_number_for_an_issue = koscom_mdcsrealtime_commodities_exture_v2_021.a_designated_number_for_an_issue.dissect(buffer, index, packet, parent)

  -- Base Price: Double
  index, base_price = koscom_mdcsrealtime_commodities_exture_v2_021.base_price.dissect(buffer, index, packet, parent)

  -- Upper Limit Of Base Price: Double
  index, upper_limit_of_base_price = koscom_mdcsrealtime_commodities_exture_v2_021.upper_limit_of_base_price.dissect(buffer, index, packet, parent)

  -- Lower Limit Of Base Price: Double
  index, lower_limit_of_base_price = koscom_mdcsrealtime_commodities_exture_v2_021.lower_limit_of_base_price.dissect(buffer, index, packet, parent)

  -- Block Trading Upper Limit Price: Double
  index, block_trading_upper_limit_price = koscom_mdcsrealtime_commodities_exture_v2_021.block_trading_upper_limit_price.dissect(buffer, index, packet, parent)

  -- Block Trading Lower Limit Price: Double
  index, block_trading_lower_limit_price = koscom_mdcsrealtime_commodities_exture_v2_021.block_trading_lower_limit_price.dissect(buffer, index, packet, parent)

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Emissions Determination Of Base Price Message
koscom_mdcsrealtime_commodities_exture_v2_021.emissions_determination_of_base_price_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.emissions_determination_of_base_price_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_commodities_exture_v2_021.emissions_determination_of_base_price_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_commodities_exture_v2_021.emissions_determination_of_base_price_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_commodities_exture_v2_021.emissions_determination_of_base_price_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Emissions Negotiated Trade Message: Emissions Negotiated Trade Data.

koscom_mdcsrealtime_commodities_exture_v2_021.emissions_negotiated_trade_message = {}

-- Size: Emissions Negotiated Trade Message
koscom_mdcsrealtime_commodities_exture_v2_021.emissions_negotiated_trade_message.size =
  koscom_mdcsrealtime_commodities_exture_v2_021.board_id.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.a_designated_number_for_an_issue.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.trading_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.trading_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_trading_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_trading_value_long.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.size

-- Display: Emissions Negotiated Trade Message
koscom_mdcsrealtime_commodities_exture_v2_021.emissions_negotiated_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Emissions Negotiated Trade Message
koscom_mdcsrealtime_commodities_exture_v2_021.emissions_negotiated_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Board Id: String
  index, board_id = koscom_mdcsrealtime_commodities_exture_v2_021.board_id.dissect(buffer, index, packet, parent)

  -- Isin Code: String
  index, isin_code = koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.dissect(buffer, index, packet, parent)

  -- A Designated Number For An Issue: Int
  index, a_designated_number_for_an_issue = koscom_mdcsrealtime_commodities_exture_v2_021.a_designated_number_for_an_issue.dissect(buffer, index, packet, parent)

  -- Trading Price: Double
  index, trading_price = koscom_mdcsrealtime_commodities_exture_v2_021.trading_price.dissect(buffer, index, packet, parent)

  -- Trading Volume: Long
  index, trading_volume = koscom_mdcsrealtime_commodities_exture_v2_021.trading_volume.dissect(buffer, index, packet, parent)

  -- Accumulated Trading Volume: Long
  index, accumulated_trading_volume = koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_trading_volume.dissect(buffer, index, packet, parent)

  -- Accumulated Trading Value Long: FLOAT128
  index, accumulated_trading_value_long = koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_trading_value_long.dissect(buffer, index, packet, parent)

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Emissions Negotiated Trade Message
koscom_mdcsrealtime_commodities_exture_v2_021.emissions_negotiated_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.emissions_negotiated_trade_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_commodities_exture_v2_021.emissions_negotiated_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_commodities_exture_v2_021.emissions_negotiated_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_commodities_exture_v2_021.emissions_negotiated_trade_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Emissions Snapshot Message: Emissions Market Data Snapshot. Periodic full state snapshot.

koscom_mdcsrealtime_commodities_exture_v2_021.emissions_snapshot_message = {}

-- Size: Emissions Snapshot Message
koscom_mdcsrealtime_commodities_exture_v2_021.emissions_snapshot_message.size =
  koscom_mdcsrealtime_commodities_exture_v2_021.board_id.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.session_id.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.a_designated_number_for_an_issue.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.current_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.opening_price_long.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.todays_high.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.todays_low.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_trading_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_trading_value_long.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.negotiated_block_trade_trading_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.negotiated_block_trade_trading_value.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.trading_halt.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_1_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_1_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_1_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_1_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_2_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_2_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_2_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_2_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_3_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_3_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_3_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_3_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_4_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_4_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_4_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_4_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_5_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_5_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_5_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_5_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.total_ask_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.total_bid_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.estimated_trading_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.estimated_trading_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.size

-- Display: Emissions Snapshot Message
koscom_mdcsrealtime_commodities_exture_v2_021.emissions_snapshot_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Emissions Snapshot Message
koscom_mdcsrealtime_commodities_exture_v2_021.emissions_snapshot_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Board Id: String
  index, board_id = koscom_mdcsrealtime_commodities_exture_v2_021.board_id.dissect(buffer, index, packet, parent)

  -- Session Id: String
  index, session_id = koscom_mdcsrealtime_commodities_exture_v2_021.session_id.dissect(buffer, index, packet, parent)

  -- Isin Code: String
  index, isin_code = koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.dissect(buffer, index, packet, parent)

  -- A Designated Number For An Issue: Int
  index, a_designated_number_for_an_issue = koscom_mdcsrealtime_commodities_exture_v2_021.a_designated_number_for_an_issue.dissect(buffer, index, packet, parent)

  -- Current Price: Double
  index, current_price = koscom_mdcsrealtime_commodities_exture_v2_021.current_price.dissect(buffer, index, packet, parent)

  -- Opening Price Long: Double
  index, opening_price_long = koscom_mdcsrealtime_commodities_exture_v2_021.opening_price_long.dissect(buffer, index, packet, parent)

  -- Todays High: Double
  index, todays_high = koscom_mdcsrealtime_commodities_exture_v2_021.todays_high.dissect(buffer, index, packet, parent)

  -- Todays Low: Double
  index, todays_low = koscom_mdcsrealtime_commodities_exture_v2_021.todays_low.dissect(buffer, index, packet, parent)

  -- Accumulated Trading Volume: Long
  index, accumulated_trading_volume = koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_trading_volume.dissect(buffer, index, packet, parent)

  -- Accumulated Trading Value Long: FLOAT128
  index, accumulated_trading_value_long = koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_trading_value_long.dissect(buffer, index, packet, parent)

  -- Negotiated Block Trade Trading Volume: Long
  index, negotiated_block_trade_trading_volume = koscom_mdcsrealtime_commodities_exture_v2_021.negotiated_block_trade_trading_volume.dissect(buffer, index, packet, parent)

  -- Negotiated Block Trade Trading Value: FLOAT128
  index, negotiated_block_trade_trading_value = koscom_mdcsrealtime_commodities_exture_v2_021.negotiated_block_trade_trading_value.dissect(buffer, index, packet, parent)

  -- Trading Halt: String
  index, trading_halt = koscom_mdcsrealtime_commodities_exture_v2_021.trading_halt.dissect(buffer, index, packet, parent)

  -- Ask Level 1 Price: Double
  index, ask_level_1_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_1_price.dissect(buffer, index, packet, parent)

  -- Bid Level 1 Price: Double
  index, bid_level_1_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_1_price.dissect(buffer, index, packet, parent)

  -- Ask Level 1 Volume: Long
  index, ask_level_1_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_1_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 1 Volume: Long
  index, bid_level_1_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_1_volume.dissect(buffer, index, packet, parent)

  -- Ask Level 2 Price: Double
  index, ask_level_2_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_2_price.dissect(buffer, index, packet, parent)

  -- Bid Level 2 Price: Double
  index, bid_level_2_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_2_price.dissect(buffer, index, packet, parent)

  -- Ask Level 2 Volume: Long
  index, ask_level_2_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_2_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 2 Volume: Long
  index, bid_level_2_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_2_volume.dissect(buffer, index, packet, parent)

  -- Ask Level 3 Price: Double
  index, ask_level_3_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_3_price.dissect(buffer, index, packet, parent)

  -- Bid Level 3 Price: Double
  index, bid_level_3_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_3_price.dissect(buffer, index, packet, parent)

  -- Ask Level 3 Volume: Long
  index, ask_level_3_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_3_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 3 Volume: Long
  index, bid_level_3_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_3_volume.dissect(buffer, index, packet, parent)

  -- Ask Level 4 Price: Double
  index, ask_level_4_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_4_price.dissect(buffer, index, packet, parent)

  -- Bid Level 4 Price: Double
  index, bid_level_4_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_4_price.dissect(buffer, index, packet, parent)

  -- Ask Level 4 Volume: Long
  index, ask_level_4_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_4_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 4 Volume: Long
  index, bid_level_4_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_4_volume.dissect(buffer, index, packet, parent)

  -- Ask Level 5 Price: Double
  index, ask_level_5_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_5_price.dissect(buffer, index, packet, parent)

  -- Bid Level 5 Price: Double
  index, bid_level_5_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_5_price.dissect(buffer, index, packet, parent)

  -- Ask Level 5 Volume: Long
  index, ask_level_5_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_5_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 5 Volume: Long
  index, bid_level_5_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_5_volume.dissect(buffer, index, packet, parent)

  -- Total Ask Volume: Long
  index, total_ask_volume = koscom_mdcsrealtime_commodities_exture_v2_021.total_ask_volume.dissect(buffer, index, packet, parent)

  -- Total Bid Volume: Long
  index, total_bid_volume = koscom_mdcsrealtime_commodities_exture_v2_021.total_bid_volume.dissect(buffer, index, packet, parent)

  -- Estimated Trading Price: Double
  index, estimated_trading_price = koscom_mdcsrealtime_commodities_exture_v2_021.estimated_trading_price.dissect(buffer, index, packet, parent)

  -- Estimated Trading Volume: Long
  index, estimated_trading_volume = koscom_mdcsrealtime_commodities_exture_v2_021.estimated_trading_volume.dissect(buffer, index, packet, parent)

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Emissions Snapshot Message
koscom_mdcsrealtime_commodities_exture_v2_021.emissions_snapshot_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.emissions_snapshot_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_commodities_exture_v2_021.emissions_snapshot_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_commodities_exture_v2_021.emissions_snapshot_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_commodities_exture_v2_021.emissions_snapshot_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Emissions Market Operation Ts Plus Quote Message: Emissions Market Operation TS plus Quote.
-- Session-state event followed by full quote state.

koscom_mdcsrealtime_commodities_exture_v2_021.emissions_market_operation_ts_plus_quote_message = {}

-- Size: Emissions Market Operation Ts Plus Quote Message
koscom_mdcsrealtime_commodities_exture_v2_021.emissions_market_operation_ts_plus_quote_message.size =
  koscom_mdcsrealtime_commodities_exture_v2_021.message_sequence_number.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.board_id.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.session_id.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.a_designated_number_for_an_issue.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.processing_time_of_trading_system.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.board_event_id.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.start_time_of_a_board_event.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.board_event_group_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.trading_halt_reason_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_1_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_1_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_1_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_1_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_2_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_2_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_2_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_2_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_3_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_3_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_3_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_3_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_4_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_4_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_4_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_4_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_5_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_5_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_5_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_5_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.total_ask_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.total_bid_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.estimated_trading_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.estimated_trading_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.size

-- Display: Emissions Market Operation Ts Plus Quote Message
koscom_mdcsrealtime_commodities_exture_v2_021.emissions_market_operation_ts_plus_quote_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Emissions Market Operation Ts Plus Quote Message
koscom_mdcsrealtime_commodities_exture_v2_021.emissions_market_operation_ts_plus_quote_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Sequence Number: Int
  index, message_sequence_number = koscom_mdcsrealtime_commodities_exture_v2_021.message_sequence_number.dissect(buffer, index, packet, parent)

  -- Board Id: String
  index, board_id = koscom_mdcsrealtime_commodities_exture_v2_021.board_id.dissect(buffer, index, packet, parent)

  -- Session Id: String
  index, session_id = koscom_mdcsrealtime_commodities_exture_v2_021.session_id.dissect(buffer, index, packet, parent)

  -- Isin Code: String
  index, isin_code = koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.dissect(buffer, index, packet, parent)

  -- A Designated Number For An Issue: Int
  index, a_designated_number_for_an_issue = koscom_mdcsrealtime_commodities_exture_v2_021.a_designated_number_for_an_issue.dissect(buffer, index, packet, parent)

  -- Processing Time Of Trading System: String
  index, processing_time_of_trading_system = koscom_mdcsrealtime_commodities_exture_v2_021.processing_time_of_trading_system.dissect(buffer, index, packet, parent)

  -- Board Event Id: String
  index, board_event_id = koscom_mdcsrealtime_commodities_exture_v2_021.board_event_id.dissect(buffer, index, packet, parent)

  -- Start Time Of A Board Event: String
  index, start_time_of_a_board_event = koscom_mdcsrealtime_commodities_exture_v2_021.start_time_of_a_board_event.dissect(buffer, index, packet, parent)

  -- Board Event Group Code: Int
  index, board_event_group_code = koscom_mdcsrealtime_commodities_exture_v2_021.board_event_group_code.dissect(buffer, index, packet, parent)

  -- Trading Halt Reason Code: String
  index, trading_halt_reason_code = koscom_mdcsrealtime_commodities_exture_v2_021.trading_halt_reason_code.dissect(buffer, index, packet, parent)

  -- Ask Level 1 Price: Double
  index, ask_level_1_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_1_price.dissect(buffer, index, packet, parent)

  -- Bid Level 1 Price: Double
  index, bid_level_1_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_1_price.dissect(buffer, index, packet, parent)

  -- Ask Level 1 Volume: Long
  index, ask_level_1_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_1_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 1 Volume: Long
  index, bid_level_1_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_1_volume.dissect(buffer, index, packet, parent)

  -- Ask Level 2 Price: Double
  index, ask_level_2_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_2_price.dissect(buffer, index, packet, parent)

  -- Bid Level 2 Price: Double
  index, bid_level_2_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_2_price.dissect(buffer, index, packet, parent)

  -- Ask Level 2 Volume: Long
  index, ask_level_2_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_2_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 2 Volume: Long
  index, bid_level_2_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_2_volume.dissect(buffer, index, packet, parent)

  -- Ask Level 3 Price: Double
  index, ask_level_3_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_3_price.dissect(buffer, index, packet, parent)

  -- Bid Level 3 Price: Double
  index, bid_level_3_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_3_price.dissect(buffer, index, packet, parent)

  -- Ask Level 3 Volume: Long
  index, ask_level_3_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_3_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 3 Volume: Long
  index, bid_level_3_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_3_volume.dissect(buffer, index, packet, parent)

  -- Ask Level 4 Price: Double
  index, ask_level_4_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_4_price.dissect(buffer, index, packet, parent)

  -- Bid Level 4 Price: Double
  index, bid_level_4_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_4_price.dissect(buffer, index, packet, parent)

  -- Ask Level 4 Volume: Long
  index, ask_level_4_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_4_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 4 Volume: Long
  index, bid_level_4_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_4_volume.dissect(buffer, index, packet, parent)

  -- Ask Level 5 Price: Double
  index, ask_level_5_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_5_price.dissect(buffer, index, packet, parent)

  -- Bid Level 5 Price: Double
  index, bid_level_5_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_5_price.dissect(buffer, index, packet, parent)

  -- Ask Level 5 Volume: Long
  index, ask_level_5_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_5_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 5 Volume: Long
  index, bid_level_5_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_5_volume.dissect(buffer, index, packet, parent)

  -- Total Ask Volume: Long
  index, total_ask_volume = koscom_mdcsrealtime_commodities_exture_v2_021.total_ask_volume.dissect(buffer, index, packet, parent)

  -- Total Bid Volume: Long
  index, total_bid_volume = koscom_mdcsrealtime_commodities_exture_v2_021.total_bid_volume.dissect(buffer, index, packet, parent)

  -- Estimated Trading Price: Double
  index, estimated_trading_price = koscom_mdcsrealtime_commodities_exture_v2_021.estimated_trading_price.dissect(buffer, index, packet, parent)

  -- Estimated Trading Volume: Long
  index, estimated_trading_volume = koscom_mdcsrealtime_commodities_exture_v2_021.estimated_trading_volume.dissect(buffer, index, packet, parent)

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Emissions Market Operation Ts Plus Quote Message
koscom_mdcsrealtime_commodities_exture_v2_021.emissions_market_operation_ts_plus_quote_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.emissions_market_operation_ts_plus_quote_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_commodities_exture_v2_021.emissions_market_operation_ts_plus_quote_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_commodities_exture_v2_021.emissions_market_operation_ts_plus_quote_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_commodities_exture_v2_021.emissions_market_operation_ts_plus_quote_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Emissions Order Filled Plus Quote Message: Emissions Order Filled plus Quote. Trade print
-- followed by full quote state.

koscom_mdcsrealtime_commodities_exture_v2_021.emissions_order_filled_plus_quote_message = {}

-- Size: Emissions Order Filled Plus Quote Message
koscom_mdcsrealtime_commodities_exture_v2_021.emissions_order_filled_plus_quote_message.size =
  koscom_mdcsrealtime_commodities_exture_v2_021.message_sequence_number.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.board_id.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.session_id.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.a_designated_number_for_an_issue.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.processing_time_of_trading_system.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.trading_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.trading_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.opening_price_long.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.todays_high.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.todays_low.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.previous_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_trading_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_trading_value_long.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.final_ask_bid_type_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_1_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_1_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_1_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_1_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_2_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_2_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_2_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_2_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_3_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_3_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_3_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_3_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_4_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_4_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_4_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_4_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_5_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_5_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_5_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_5_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.total_ask_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.total_bid_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.size

-- Display: Emissions Order Filled Plus Quote Message
koscom_mdcsrealtime_commodities_exture_v2_021.emissions_order_filled_plus_quote_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Emissions Order Filled Plus Quote Message
koscom_mdcsrealtime_commodities_exture_v2_021.emissions_order_filled_plus_quote_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Sequence Number: Int
  index, message_sequence_number = koscom_mdcsrealtime_commodities_exture_v2_021.message_sequence_number.dissect(buffer, index, packet, parent)

  -- Board Id: String
  index, board_id = koscom_mdcsrealtime_commodities_exture_v2_021.board_id.dissect(buffer, index, packet, parent)

  -- Session Id: String
  index, session_id = koscom_mdcsrealtime_commodities_exture_v2_021.session_id.dissect(buffer, index, packet, parent)

  -- Isin Code: String
  index, isin_code = koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.dissect(buffer, index, packet, parent)

  -- A Designated Number For An Issue: Int
  index, a_designated_number_for_an_issue = koscom_mdcsrealtime_commodities_exture_v2_021.a_designated_number_for_an_issue.dissect(buffer, index, packet, parent)

  -- Processing Time Of Trading System: String
  index, processing_time_of_trading_system = koscom_mdcsrealtime_commodities_exture_v2_021.processing_time_of_trading_system.dissect(buffer, index, packet, parent)

  -- Trading Price: Double
  index, trading_price = koscom_mdcsrealtime_commodities_exture_v2_021.trading_price.dissect(buffer, index, packet, parent)

  -- Trading Volume: Long
  index, trading_volume = koscom_mdcsrealtime_commodities_exture_v2_021.trading_volume.dissect(buffer, index, packet, parent)

  -- Opening Price Long: Double
  index, opening_price_long = koscom_mdcsrealtime_commodities_exture_v2_021.opening_price_long.dissect(buffer, index, packet, parent)

  -- Todays High: Double
  index, todays_high = koscom_mdcsrealtime_commodities_exture_v2_021.todays_high.dissect(buffer, index, packet, parent)

  -- Todays Low: Double
  index, todays_low = koscom_mdcsrealtime_commodities_exture_v2_021.todays_low.dissect(buffer, index, packet, parent)

  -- Previous Price: Double
  index, previous_price = koscom_mdcsrealtime_commodities_exture_v2_021.previous_price.dissect(buffer, index, packet, parent)

  -- Accumulated Trading Volume: Long
  index, accumulated_trading_volume = koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_trading_volume.dissect(buffer, index, packet, parent)

  -- Accumulated Trading Value Long: FLOAT128
  index, accumulated_trading_value_long = koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_trading_value_long.dissect(buffer, index, packet, parent)

  -- Final Ask Bid Type Code: String
  index, final_ask_bid_type_code = koscom_mdcsrealtime_commodities_exture_v2_021.final_ask_bid_type_code.dissect(buffer, index, packet, parent)

  -- Ask Level 1 Price: Double
  index, ask_level_1_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_1_price.dissect(buffer, index, packet, parent)

  -- Bid Level 1 Price: Double
  index, bid_level_1_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_1_price.dissect(buffer, index, packet, parent)

  -- Ask Level 1 Volume: Long
  index, ask_level_1_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_1_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 1 Volume: Long
  index, bid_level_1_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_1_volume.dissect(buffer, index, packet, parent)

  -- Ask Level 2 Price: Double
  index, ask_level_2_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_2_price.dissect(buffer, index, packet, parent)

  -- Bid Level 2 Price: Double
  index, bid_level_2_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_2_price.dissect(buffer, index, packet, parent)

  -- Ask Level 2 Volume: Long
  index, ask_level_2_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_2_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 2 Volume: Long
  index, bid_level_2_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_2_volume.dissect(buffer, index, packet, parent)

  -- Ask Level 3 Price: Double
  index, ask_level_3_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_3_price.dissect(buffer, index, packet, parent)

  -- Bid Level 3 Price: Double
  index, bid_level_3_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_3_price.dissect(buffer, index, packet, parent)

  -- Ask Level 3 Volume: Long
  index, ask_level_3_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_3_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 3 Volume: Long
  index, bid_level_3_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_3_volume.dissect(buffer, index, packet, parent)

  -- Ask Level 4 Price: Double
  index, ask_level_4_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_4_price.dissect(buffer, index, packet, parent)

  -- Bid Level 4 Price: Double
  index, bid_level_4_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_4_price.dissect(buffer, index, packet, parent)

  -- Ask Level 4 Volume: Long
  index, ask_level_4_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_4_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 4 Volume: Long
  index, bid_level_4_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_4_volume.dissect(buffer, index, packet, parent)

  -- Ask Level 5 Price: Double
  index, ask_level_5_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_5_price.dissect(buffer, index, packet, parent)

  -- Bid Level 5 Price: Double
  index, bid_level_5_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_5_price.dissect(buffer, index, packet, parent)

  -- Ask Level 5 Volume: Long
  index, ask_level_5_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_5_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 5 Volume: Long
  index, bid_level_5_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_5_volume.dissect(buffer, index, packet, parent)

  -- Total Ask Volume: Long
  index, total_ask_volume = koscom_mdcsrealtime_commodities_exture_v2_021.total_ask_volume.dissect(buffer, index, packet, parent)

  -- Total Bid Volume: Long
  index, total_bid_volume = koscom_mdcsrealtime_commodities_exture_v2_021.total_bid_volume.dissect(buffer, index, packet, parent)

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Emissions Order Filled Plus Quote Message
koscom_mdcsrealtime_commodities_exture_v2_021.emissions_order_filled_plus_quote_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.emissions_order_filled_plus_quote_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_commodities_exture_v2_021.emissions_order_filled_plus_quote_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_commodities_exture_v2_021.emissions_order_filled_plus_quote_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_commodities_exture_v2_021.emissions_order_filled_plus_quote_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Emissions Order Filled Message: Emissions Order Filled. Real-time trade prints with running
-- totals.

koscom_mdcsrealtime_commodities_exture_v2_021.emissions_order_filled_message = {}

-- Size: Emissions Order Filled Message
koscom_mdcsrealtime_commodities_exture_v2_021.emissions_order_filled_message.size =
  koscom_mdcsrealtime_commodities_exture_v2_021.message_sequence_number.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.board_id.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.session_id.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.a_designated_number_for_an_issue.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.processing_time_of_trading_system.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.trading_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.trading_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.opening_price_long.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.todays_high.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.todays_low.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.previous_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_trading_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_trading_value_long.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.final_ask_bid_type_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.size

-- Display: Emissions Order Filled Message
koscom_mdcsrealtime_commodities_exture_v2_021.emissions_order_filled_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Emissions Order Filled Message
koscom_mdcsrealtime_commodities_exture_v2_021.emissions_order_filled_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Sequence Number: Int
  index, message_sequence_number = koscom_mdcsrealtime_commodities_exture_v2_021.message_sequence_number.dissect(buffer, index, packet, parent)

  -- Board Id: String
  index, board_id = koscom_mdcsrealtime_commodities_exture_v2_021.board_id.dissect(buffer, index, packet, parent)

  -- Session Id: String
  index, session_id = koscom_mdcsrealtime_commodities_exture_v2_021.session_id.dissect(buffer, index, packet, parent)

  -- Isin Code: String
  index, isin_code = koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.dissect(buffer, index, packet, parent)

  -- A Designated Number For An Issue: Int
  index, a_designated_number_for_an_issue = koscom_mdcsrealtime_commodities_exture_v2_021.a_designated_number_for_an_issue.dissect(buffer, index, packet, parent)

  -- Processing Time Of Trading System: String
  index, processing_time_of_trading_system = koscom_mdcsrealtime_commodities_exture_v2_021.processing_time_of_trading_system.dissect(buffer, index, packet, parent)

  -- Trading Price: Double
  index, trading_price = koscom_mdcsrealtime_commodities_exture_v2_021.trading_price.dissect(buffer, index, packet, parent)

  -- Trading Volume: Long
  index, trading_volume = koscom_mdcsrealtime_commodities_exture_v2_021.trading_volume.dissect(buffer, index, packet, parent)

  -- Opening Price Long: Double
  index, opening_price_long = koscom_mdcsrealtime_commodities_exture_v2_021.opening_price_long.dissect(buffer, index, packet, parent)

  -- Todays High: Double
  index, todays_high = koscom_mdcsrealtime_commodities_exture_v2_021.todays_high.dissect(buffer, index, packet, parent)

  -- Todays Low: Double
  index, todays_low = koscom_mdcsrealtime_commodities_exture_v2_021.todays_low.dissect(buffer, index, packet, parent)

  -- Previous Price: Double
  index, previous_price = koscom_mdcsrealtime_commodities_exture_v2_021.previous_price.dissect(buffer, index, packet, parent)

  -- Accumulated Trading Volume: Long
  index, accumulated_trading_volume = koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_trading_volume.dissect(buffer, index, packet, parent)

  -- Accumulated Trading Value Long: FLOAT128
  index, accumulated_trading_value_long = koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_trading_value_long.dissect(buffer, index, packet, parent)

  -- Final Ask Bid Type Code: String
  index, final_ask_bid_type_code = koscom_mdcsrealtime_commodities_exture_v2_021.final_ask_bid_type_code.dissect(buffer, index, packet, parent)

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Emissions Order Filled Message
koscom_mdcsrealtime_commodities_exture_v2_021.emissions_order_filled_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.emissions_order_filled_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_commodities_exture_v2_021.emissions_order_filled_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_commodities_exture_v2_021.emissions_order_filled_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_commodities_exture_v2_021.emissions_order_filled_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Emissions Quote Message: Emissions Quote. Multi-level bid/ask quotes for Emissions.

koscom_mdcsrealtime_commodities_exture_v2_021.emissions_quote_message = {}

-- Size: Emissions Quote Message
koscom_mdcsrealtime_commodities_exture_v2_021.emissions_quote_message.size =
  koscom_mdcsrealtime_commodities_exture_v2_021.message_sequence_number.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.board_id.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.session_id.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.a_designated_number_for_an_issue.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.processing_time_of_trading_system.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_1_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_1_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_1_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_1_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_2_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_2_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_2_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_2_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_3_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_3_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_3_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_3_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_4_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_4_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_4_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_4_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_5_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_5_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_5_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_5_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.total_ask_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.total_bid_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.estimated_trading_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.estimated_trading_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.size

-- Display: Emissions Quote Message
koscom_mdcsrealtime_commodities_exture_v2_021.emissions_quote_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Emissions Quote Message
koscom_mdcsrealtime_commodities_exture_v2_021.emissions_quote_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Sequence Number: Int
  index, message_sequence_number = koscom_mdcsrealtime_commodities_exture_v2_021.message_sequence_number.dissect(buffer, index, packet, parent)

  -- Board Id: String
  index, board_id = koscom_mdcsrealtime_commodities_exture_v2_021.board_id.dissect(buffer, index, packet, parent)

  -- Session Id: String
  index, session_id = koscom_mdcsrealtime_commodities_exture_v2_021.session_id.dissect(buffer, index, packet, parent)

  -- Isin Code: String
  index, isin_code = koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.dissect(buffer, index, packet, parent)

  -- A Designated Number For An Issue: Int
  index, a_designated_number_for_an_issue = koscom_mdcsrealtime_commodities_exture_v2_021.a_designated_number_for_an_issue.dissect(buffer, index, packet, parent)

  -- Processing Time Of Trading System: String
  index, processing_time_of_trading_system = koscom_mdcsrealtime_commodities_exture_v2_021.processing_time_of_trading_system.dissect(buffer, index, packet, parent)

  -- Ask Level 1 Price: Double
  index, ask_level_1_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_1_price.dissect(buffer, index, packet, parent)

  -- Bid Level 1 Price: Double
  index, bid_level_1_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_1_price.dissect(buffer, index, packet, parent)

  -- Ask Level 1 Volume: Long
  index, ask_level_1_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_1_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 1 Volume: Long
  index, bid_level_1_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_1_volume.dissect(buffer, index, packet, parent)

  -- Ask Level 2 Price: Double
  index, ask_level_2_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_2_price.dissect(buffer, index, packet, parent)

  -- Bid Level 2 Price: Double
  index, bid_level_2_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_2_price.dissect(buffer, index, packet, parent)

  -- Ask Level 2 Volume: Long
  index, ask_level_2_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_2_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 2 Volume: Long
  index, bid_level_2_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_2_volume.dissect(buffer, index, packet, parent)

  -- Ask Level 3 Price: Double
  index, ask_level_3_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_3_price.dissect(buffer, index, packet, parent)

  -- Bid Level 3 Price: Double
  index, bid_level_3_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_3_price.dissect(buffer, index, packet, parent)

  -- Ask Level 3 Volume: Long
  index, ask_level_3_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_3_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 3 Volume: Long
  index, bid_level_3_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_3_volume.dissect(buffer, index, packet, parent)

  -- Ask Level 4 Price: Double
  index, ask_level_4_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_4_price.dissect(buffer, index, packet, parent)

  -- Bid Level 4 Price: Double
  index, bid_level_4_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_4_price.dissect(buffer, index, packet, parent)

  -- Ask Level 4 Volume: Long
  index, ask_level_4_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_4_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 4 Volume: Long
  index, bid_level_4_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_4_volume.dissect(buffer, index, packet, parent)

  -- Ask Level 5 Price: Double
  index, ask_level_5_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_5_price.dissect(buffer, index, packet, parent)

  -- Bid Level 5 Price: Double
  index, bid_level_5_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_5_price.dissect(buffer, index, packet, parent)

  -- Ask Level 5 Volume: Long
  index, ask_level_5_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_5_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 5 Volume: Long
  index, bid_level_5_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_5_volume.dissect(buffer, index, packet, parent)

  -- Total Ask Volume: Long
  index, total_ask_volume = koscom_mdcsrealtime_commodities_exture_v2_021.total_ask_volume.dissect(buffer, index, packet, parent)

  -- Total Bid Volume: Long
  index, total_bid_volume = koscom_mdcsrealtime_commodities_exture_v2_021.total_bid_volume.dissect(buffer, index, packet, parent)

  -- Estimated Trading Price: Double
  index, estimated_trading_price = koscom_mdcsrealtime_commodities_exture_v2_021.estimated_trading_price.dissect(buffer, index, packet, parent)

  -- Estimated Trading Volume: Long
  index, estimated_trading_volume = koscom_mdcsrealtime_commodities_exture_v2_021.estimated_trading_volume.dissect(buffer, index, packet, parent)

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Emissions Quote Message
koscom_mdcsrealtime_commodities_exture_v2_021.emissions_quote_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.emissions_quote_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_commodities_exture_v2_021.emissions_quote_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_commodities_exture_v2_021.emissions_quote_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_commodities_exture_v2_021.emissions_quote_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Spot Gold Negotiated Trade Message: Spot Gold Negotiated Trade Data.

koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_negotiated_trade_message = {}

-- Size: Spot Gold Negotiated Trade Message
koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_negotiated_trade_message.size =
  koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.a_designated_number_for_an_issue.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.negotiated_trade_accumulated_trading_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.negotiated_trade_accumulated_trading_value.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.total_accumulated_trading_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.total_accumulated_trading_value.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.size

-- Display: Spot Gold Negotiated Trade Message
koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_negotiated_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Spot Gold Negotiated Trade Message
koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_negotiated_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Isin Code: String
  index, isin_code = koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.dissect(buffer, index, packet, parent)

  -- A Designated Number For An Issue: Int
  index, a_designated_number_for_an_issue = koscom_mdcsrealtime_commodities_exture_v2_021.a_designated_number_for_an_issue.dissect(buffer, index, packet, parent)

  -- Negotiated Trade Accumulated Trading Volume: Long
  index, negotiated_trade_accumulated_trading_volume = koscom_mdcsrealtime_commodities_exture_v2_021.negotiated_trade_accumulated_trading_volume.dissect(buffer, index, packet, parent)

  -- Negotiated Trade Accumulated Trading Value: FLOAT128
  index, negotiated_trade_accumulated_trading_value = koscom_mdcsrealtime_commodities_exture_v2_021.negotiated_trade_accumulated_trading_value.dissect(buffer, index, packet, parent)

  -- Total Accumulated Trading Volume: Long
  index, total_accumulated_trading_volume = koscom_mdcsrealtime_commodities_exture_v2_021.total_accumulated_trading_volume.dissect(buffer, index, packet, parent)

  -- Total Accumulated Trading Value: FLOAT128
  index, total_accumulated_trading_value = koscom_mdcsrealtime_commodities_exture_v2_021.total_accumulated_trading_value.dissect(buffer, index, packet, parent)

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Spot Gold Negotiated Trade Message
koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_negotiated_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.spot_gold_negotiated_trade_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_negotiated_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_negotiated_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_negotiated_trade_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Spot Gold Snapshot Message: Spot Gold Market Data Snapshot. Periodic full state snapshot.

koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_snapshot_message = {}

-- Size: Spot Gold Snapshot Message
koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_snapshot_message.size =
  koscom_mdcsrealtime_commodities_exture_v2_021.board_id.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.session_id.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.a_designated_number_for_an_issue.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.current_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.opening_price_long.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.todays_high.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.todays_low.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_trading_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_trading_value_long.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.trading_halt.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_1_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_1_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_1_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_1_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_1_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_1_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_2_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_2_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_2_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_2_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_2_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_2_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_3_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_3_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_3_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_3_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_3_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_3_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_4_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_4_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_4_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_4_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_4_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_4_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_5_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_5_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_5_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_5_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_5_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_5_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_6_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_6_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_6_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_6_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_6_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_6_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_7_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_7_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_7_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_7_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_7_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_7_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_8_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_8_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_8_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_8_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_8_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_8_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_9_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_9_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_9_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_9_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_9_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_9_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_10_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_10_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_10_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_10_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_10_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_10_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.total_ask_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.total_bid_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.estimated_trading_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.estimated_trading_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.size

-- Display: Spot Gold Snapshot Message
koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_snapshot_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Spot Gold Snapshot Message
koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_snapshot_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Board Id: String
  index, board_id = koscom_mdcsrealtime_commodities_exture_v2_021.board_id.dissect(buffer, index, packet, parent)

  -- Session Id: String
  index, session_id = koscom_mdcsrealtime_commodities_exture_v2_021.session_id.dissect(buffer, index, packet, parent)

  -- Isin Code: String
  index, isin_code = koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.dissect(buffer, index, packet, parent)

  -- A Designated Number For An Issue: Int
  index, a_designated_number_for_an_issue = koscom_mdcsrealtime_commodities_exture_v2_021.a_designated_number_for_an_issue.dissect(buffer, index, packet, parent)

  -- Current Price: Double
  index, current_price = koscom_mdcsrealtime_commodities_exture_v2_021.current_price.dissect(buffer, index, packet, parent)

  -- Opening Price Long: Double
  index, opening_price_long = koscom_mdcsrealtime_commodities_exture_v2_021.opening_price_long.dissect(buffer, index, packet, parent)

  -- Todays High: Double
  index, todays_high = koscom_mdcsrealtime_commodities_exture_v2_021.todays_high.dissect(buffer, index, packet, parent)

  -- Todays Low: Double
  index, todays_low = koscom_mdcsrealtime_commodities_exture_v2_021.todays_low.dissect(buffer, index, packet, parent)

  -- Accumulated Trading Volume: Long
  index, accumulated_trading_volume = koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_trading_volume.dissect(buffer, index, packet, parent)

  -- Accumulated Trading Value Long: FLOAT128
  index, accumulated_trading_value_long = koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_trading_value_long.dissect(buffer, index, packet, parent)

  -- Trading Halt: String
  index, trading_halt = koscom_mdcsrealtime_commodities_exture_v2_021.trading_halt.dissect(buffer, index, packet, parent)

  -- Ask Level 1 Price: Double
  index, ask_level_1_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_1_price.dissect(buffer, index, packet, parent)

  -- Bid Level 1 Price: Double
  index, bid_level_1_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_1_price.dissect(buffer, index, packet, parent)

  -- Ask Level 1 Volume: Long
  index, ask_level_1_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_1_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 1 Volume: Long
  index, bid_level_1_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_1_volume.dissect(buffer, index, packet, parent)

  -- Lp Ask Level 1 Volume: Long
  index, lp_ask_level_1_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_1_volume.dissect(buffer, index, packet, parent)

  -- Lp Bid Level 1 Volume: Long
  index, lp_bid_level_1_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_1_volume.dissect(buffer, index, packet, parent)

  -- Ask Level 2 Price: Double
  index, ask_level_2_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_2_price.dissect(buffer, index, packet, parent)

  -- Bid Level 2 Price: Double
  index, bid_level_2_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_2_price.dissect(buffer, index, packet, parent)

  -- Ask Level 2 Volume: Long
  index, ask_level_2_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_2_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 2 Volume: Long
  index, bid_level_2_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_2_volume.dissect(buffer, index, packet, parent)

  -- Lp Ask Level 2 Volume: Long
  index, lp_ask_level_2_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_2_volume.dissect(buffer, index, packet, parent)

  -- Lp Bid Level 2 Volume: Long
  index, lp_bid_level_2_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_2_volume.dissect(buffer, index, packet, parent)

  -- Ask Level 3 Price: Double
  index, ask_level_3_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_3_price.dissect(buffer, index, packet, parent)

  -- Bid Level 3 Price: Double
  index, bid_level_3_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_3_price.dissect(buffer, index, packet, parent)

  -- Ask Level 3 Volume: Long
  index, ask_level_3_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_3_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 3 Volume: Long
  index, bid_level_3_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_3_volume.dissect(buffer, index, packet, parent)

  -- Lp Ask Level 3 Volume: Long
  index, lp_ask_level_3_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_3_volume.dissect(buffer, index, packet, parent)

  -- Lp Bid Level 3 Volume: Long
  index, lp_bid_level_3_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_3_volume.dissect(buffer, index, packet, parent)

  -- Ask Level 4 Price: Double
  index, ask_level_4_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_4_price.dissect(buffer, index, packet, parent)

  -- Bid Level 4 Price: Double
  index, bid_level_4_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_4_price.dissect(buffer, index, packet, parent)

  -- Ask Level 4 Volume: Long
  index, ask_level_4_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_4_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 4 Volume: Long
  index, bid_level_4_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_4_volume.dissect(buffer, index, packet, parent)

  -- Lp Ask Level 4 Volume: Long
  index, lp_ask_level_4_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_4_volume.dissect(buffer, index, packet, parent)

  -- Lp Bid Level 4 Volume: Long
  index, lp_bid_level_4_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_4_volume.dissect(buffer, index, packet, parent)

  -- Ask Level 5 Price: Double
  index, ask_level_5_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_5_price.dissect(buffer, index, packet, parent)

  -- Bid Level 5 Price: Double
  index, bid_level_5_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_5_price.dissect(buffer, index, packet, parent)

  -- Ask Level 5 Volume: Long
  index, ask_level_5_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_5_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 5 Volume: Long
  index, bid_level_5_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_5_volume.dissect(buffer, index, packet, parent)

  -- Lp Ask Level 5 Volume: Long
  index, lp_ask_level_5_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_5_volume.dissect(buffer, index, packet, parent)

  -- Lp Bid Level 5 Volume: Long
  index, lp_bid_level_5_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_5_volume.dissect(buffer, index, packet, parent)

  -- Ask Level 6 Price: Double
  index, ask_level_6_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_6_price.dissect(buffer, index, packet, parent)

  -- Bid Level 6 Price: Double
  index, bid_level_6_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_6_price.dissect(buffer, index, packet, parent)

  -- Ask Level 6 Volume: Long
  index, ask_level_6_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_6_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 6 Volume: Long
  index, bid_level_6_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_6_volume.dissect(buffer, index, packet, parent)

  -- Lp Ask Level 6 Volume: Long
  index, lp_ask_level_6_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_6_volume.dissect(buffer, index, packet, parent)

  -- Lp Bid Level 6 Volume: Long
  index, lp_bid_level_6_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_6_volume.dissect(buffer, index, packet, parent)

  -- Ask Level 7 Price: Double
  index, ask_level_7_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_7_price.dissect(buffer, index, packet, parent)

  -- Bid Level 7 Price: Double
  index, bid_level_7_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_7_price.dissect(buffer, index, packet, parent)

  -- Ask Level 7 Volume: Long
  index, ask_level_7_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_7_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 7 Volume: Long
  index, bid_level_7_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_7_volume.dissect(buffer, index, packet, parent)

  -- Lp Ask Level 7 Volume: Long
  index, lp_ask_level_7_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_7_volume.dissect(buffer, index, packet, parent)

  -- Lp Bid Level 7 Volume: Long
  index, lp_bid_level_7_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_7_volume.dissect(buffer, index, packet, parent)

  -- Ask Level 8 Price: Double
  index, ask_level_8_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_8_price.dissect(buffer, index, packet, parent)

  -- Bid Level 8 Price: Double
  index, bid_level_8_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_8_price.dissect(buffer, index, packet, parent)

  -- Ask Level 8 Volume: Long
  index, ask_level_8_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_8_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 8 Volume: Long
  index, bid_level_8_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_8_volume.dissect(buffer, index, packet, parent)

  -- Lp Ask Level 8 Volume: Long
  index, lp_ask_level_8_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_8_volume.dissect(buffer, index, packet, parent)

  -- Lp Bid Level 8 Volume: Long
  index, lp_bid_level_8_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_8_volume.dissect(buffer, index, packet, parent)

  -- Ask Level 9 Price: Double
  index, ask_level_9_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_9_price.dissect(buffer, index, packet, parent)

  -- Bid Level 9 Price: Double
  index, bid_level_9_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_9_price.dissect(buffer, index, packet, parent)

  -- Ask Level 9 Volume: Long
  index, ask_level_9_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_9_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 9 Volume: Long
  index, bid_level_9_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_9_volume.dissect(buffer, index, packet, parent)

  -- Lp Ask Level 9 Volume: Long
  index, lp_ask_level_9_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_9_volume.dissect(buffer, index, packet, parent)

  -- Lp Bid Level 9 Volume: Long
  index, lp_bid_level_9_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_9_volume.dissect(buffer, index, packet, parent)

  -- Ask Level 10 Price: Double
  index, ask_level_10_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_10_price.dissect(buffer, index, packet, parent)

  -- Bid Level 10 Price: Double
  index, bid_level_10_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_10_price.dissect(buffer, index, packet, parent)

  -- Ask Level 10 Volume: Long
  index, ask_level_10_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_10_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 10 Volume: Long
  index, bid_level_10_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_10_volume.dissect(buffer, index, packet, parent)

  -- Lp Ask Level 10 Volume: Long
  index, lp_ask_level_10_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_10_volume.dissect(buffer, index, packet, parent)

  -- Lp Bid Level 10 Volume: Long
  index, lp_bid_level_10_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_10_volume.dissect(buffer, index, packet, parent)

  -- Total Ask Volume: Long
  index, total_ask_volume = koscom_mdcsrealtime_commodities_exture_v2_021.total_ask_volume.dissect(buffer, index, packet, parent)

  -- Total Bid Volume: Long
  index, total_bid_volume = koscom_mdcsrealtime_commodities_exture_v2_021.total_bid_volume.dissect(buffer, index, packet, parent)

  -- Estimated Trading Price: Double
  index, estimated_trading_price = koscom_mdcsrealtime_commodities_exture_v2_021.estimated_trading_price.dissect(buffer, index, packet, parent)

  -- Estimated Trading Volume: Long
  index, estimated_trading_volume = koscom_mdcsrealtime_commodities_exture_v2_021.estimated_trading_volume.dissect(buffer, index, packet, parent)

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Spot Gold Snapshot Message
koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_snapshot_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.spot_gold_snapshot_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_snapshot_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_snapshot_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_snapshot_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Spot Gold Market Operation Ts Plus Quote Message: Spot Gold Market Operation TS plus Quote.
-- Session-state event followed by full quote state.

koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_market_operation_ts_plus_quote_message = {}

-- Size: Spot Gold Market Operation Ts Plus Quote Message
koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_market_operation_ts_plus_quote_message.size =
  koscom_mdcsrealtime_commodities_exture_v2_021.message_sequence_number.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.board_id.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.session_id.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.a_designated_number_for_an_issue.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.processing_time_of_trading_system.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.board_event_id.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.start_time_of_a_board_event.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.board_event_group_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.trading_halt_reason_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_1_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_1_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_1_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_1_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_1_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_1_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_2_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_2_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_2_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_2_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_2_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_2_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_3_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_3_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_3_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_3_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_3_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_3_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_4_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_4_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_4_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_4_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_4_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_4_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_5_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_5_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_5_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_5_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_5_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_5_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_6_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_6_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_6_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_6_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_6_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_6_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_7_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_7_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_7_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_7_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_7_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_7_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_8_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_8_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_8_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_8_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_8_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_8_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_9_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_9_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_9_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_9_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_9_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_9_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_10_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_10_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_10_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_10_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_10_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_10_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.total_ask_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.total_bid_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.estimated_trading_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.estimated_trading_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.size

-- Display: Spot Gold Market Operation Ts Plus Quote Message
koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_market_operation_ts_plus_quote_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Spot Gold Market Operation Ts Plus Quote Message
koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_market_operation_ts_plus_quote_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Sequence Number: Int
  index, message_sequence_number = koscom_mdcsrealtime_commodities_exture_v2_021.message_sequence_number.dissect(buffer, index, packet, parent)

  -- Board Id: String
  index, board_id = koscom_mdcsrealtime_commodities_exture_v2_021.board_id.dissect(buffer, index, packet, parent)

  -- Session Id: String
  index, session_id = koscom_mdcsrealtime_commodities_exture_v2_021.session_id.dissect(buffer, index, packet, parent)

  -- Isin Code: String
  index, isin_code = koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.dissect(buffer, index, packet, parent)

  -- A Designated Number For An Issue: Int
  index, a_designated_number_for_an_issue = koscom_mdcsrealtime_commodities_exture_v2_021.a_designated_number_for_an_issue.dissect(buffer, index, packet, parent)

  -- Processing Time Of Trading System: String
  index, processing_time_of_trading_system = koscom_mdcsrealtime_commodities_exture_v2_021.processing_time_of_trading_system.dissect(buffer, index, packet, parent)

  -- Board Event Id: String
  index, board_event_id = koscom_mdcsrealtime_commodities_exture_v2_021.board_event_id.dissect(buffer, index, packet, parent)

  -- Start Time Of A Board Event: String
  index, start_time_of_a_board_event = koscom_mdcsrealtime_commodities_exture_v2_021.start_time_of_a_board_event.dissect(buffer, index, packet, parent)

  -- Board Event Group Code: Int
  index, board_event_group_code = koscom_mdcsrealtime_commodities_exture_v2_021.board_event_group_code.dissect(buffer, index, packet, parent)

  -- Trading Halt Reason Code: String
  index, trading_halt_reason_code = koscom_mdcsrealtime_commodities_exture_v2_021.trading_halt_reason_code.dissect(buffer, index, packet, parent)

  -- Ask Level 1 Price: Double
  index, ask_level_1_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_1_price.dissect(buffer, index, packet, parent)

  -- Bid Level 1 Price: Double
  index, bid_level_1_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_1_price.dissect(buffer, index, packet, parent)

  -- Ask Level 1 Volume: Long
  index, ask_level_1_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_1_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 1 Volume: Long
  index, bid_level_1_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_1_volume.dissect(buffer, index, packet, parent)

  -- Lp Ask Level 1 Volume: Long
  index, lp_ask_level_1_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_1_volume.dissect(buffer, index, packet, parent)

  -- Lp Bid Level 1 Volume: Long
  index, lp_bid_level_1_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_1_volume.dissect(buffer, index, packet, parent)

  -- Ask Level 2 Price: Double
  index, ask_level_2_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_2_price.dissect(buffer, index, packet, parent)

  -- Bid Level 2 Price: Double
  index, bid_level_2_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_2_price.dissect(buffer, index, packet, parent)

  -- Ask Level 2 Volume: Long
  index, ask_level_2_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_2_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 2 Volume: Long
  index, bid_level_2_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_2_volume.dissect(buffer, index, packet, parent)

  -- Lp Ask Level 2 Volume: Long
  index, lp_ask_level_2_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_2_volume.dissect(buffer, index, packet, parent)

  -- Lp Bid Level 2 Volume: Long
  index, lp_bid_level_2_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_2_volume.dissect(buffer, index, packet, parent)

  -- Ask Level 3 Price: Double
  index, ask_level_3_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_3_price.dissect(buffer, index, packet, parent)

  -- Bid Level 3 Price: Double
  index, bid_level_3_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_3_price.dissect(buffer, index, packet, parent)

  -- Ask Level 3 Volume: Long
  index, ask_level_3_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_3_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 3 Volume: Long
  index, bid_level_3_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_3_volume.dissect(buffer, index, packet, parent)

  -- Lp Ask Level 3 Volume: Long
  index, lp_ask_level_3_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_3_volume.dissect(buffer, index, packet, parent)

  -- Lp Bid Level 3 Volume: Long
  index, lp_bid_level_3_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_3_volume.dissect(buffer, index, packet, parent)

  -- Ask Level 4 Price: Double
  index, ask_level_4_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_4_price.dissect(buffer, index, packet, parent)

  -- Bid Level 4 Price: Double
  index, bid_level_4_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_4_price.dissect(buffer, index, packet, parent)

  -- Ask Level 4 Volume: Long
  index, ask_level_4_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_4_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 4 Volume: Long
  index, bid_level_4_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_4_volume.dissect(buffer, index, packet, parent)

  -- Lp Ask Level 4 Volume: Long
  index, lp_ask_level_4_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_4_volume.dissect(buffer, index, packet, parent)

  -- Lp Bid Level 4 Volume: Long
  index, lp_bid_level_4_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_4_volume.dissect(buffer, index, packet, parent)

  -- Ask Level 5 Price: Double
  index, ask_level_5_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_5_price.dissect(buffer, index, packet, parent)

  -- Bid Level 5 Price: Double
  index, bid_level_5_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_5_price.dissect(buffer, index, packet, parent)

  -- Ask Level 5 Volume: Long
  index, ask_level_5_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_5_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 5 Volume: Long
  index, bid_level_5_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_5_volume.dissect(buffer, index, packet, parent)

  -- Lp Ask Level 5 Volume: Long
  index, lp_ask_level_5_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_5_volume.dissect(buffer, index, packet, parent)

  -- Lp Bid Level 5 Volume: Long
  index, lp_bid_level_5_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_5_volume.dissect(buffer, index, packet, parent)

  -- Ask Level 6 Price: Double
  index, ask_level_6_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_6_price.dissect(buffer, index, packet, parent)

  -- Bid Level 6 Price: Double
  index, bid_level_6_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_6_price.dissect(buffer, index, packet, parent)

  -- Ask Level 6 Volume: Long
  index, ask_level_6_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_6_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 6 Volume: Long
  index, bid_level_6_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_6_volume.dissect(buffer, index, packet, parent)

  -- Lp Ask Level 6 Volume: Long
  index, lp_ask_level_6_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_6_volume.dissect(buffer, index, packet, parent)

  -- Lp Bid Level 6 Volume: Long
  index, lp_bid_level_6_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_6_volume.dissect(buffer, index, packet, parent)

  -- Ask Level 7 Price: Double
  index, ask_level_7_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_7_price.dissect(buffer, index, packet, parent)

  -- Bid Level 7 Price: Double
  index, bid_level_7_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_7_price.dissect(buffer, index, packet, parent)

  -- Ask Level 7 Volume: Long
  index, ask_level_7_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_7_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 7 Volume: Long
  index, bid_level_7_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_7_volume.dissect(buffer, index, packet, parent)

  -- Lp Ask Level 7 Volume: Long
  index, lp_ask_level_7_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_7_volume.dissect(buffer, index, packet, parent)

  -- Lp Bid Level 7 Volume: Long
  index, lp_bid_level_7_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_7_volume.dissect(buffer, index, packet, parent)

  -- Ask Level 8 Price: Double
  index, ask_level_8_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_8_price.dissect(buffer, index, packet, parent)

  -- Bid Level 8 Price: Double
  index, bid_level_8_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_8_price.dissect(buffer, index, packet, parent)

  -- Ask Level 8 Volume: Long
  index, ask_level_8_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_8_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 8 Volume: Long
  index, bid_level_8_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_8_volume.dissect(buffer, index, packet, parent)

  -- Lp Ask Level 8 Volume: Long
  index, lp_ask_level_8_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_8_volume.dissect(buffer, index, packet, parent)

  -- Lp Bid Level 8 Volume: Long
  index, lp_bid_level_8_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_8_volume.dissect(buffer, index, packet, parent)

  -- Ask Level 9 Price: Double
  index, ask_level_9_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_9_price.dissect(buffer, index, packet, parent)

  -- Bid Level 9 Price: Double
  index, bid_level_9_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_9_price.dissect(buffer, index, packet, parent)

  -- Ask Level 9 Volume: Long
  index, ask_level_9_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_9_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 9 Volume: Long
  index, bid_level_9_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_9_volume.dissect(buffer, index, packet, parent)

  -- Lp Ask Level 9 Volume: Long
  index, lp_ask_level_9_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_9_volume.dissect(buffer, index, packet, parent)

  -- Lp Bid Level 9 Volume: Long
  index, lp_bid_level_9_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_9_volume.dissect(buffer, index, packet, parent)

  -- Ask Level 10 Price: Double
  index, ask_level_10_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_10_price.dissect(buffer, index, packet, parent)

  -- Bid Level 10 Price: Double
  index, bid_level_10_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_10_price.dissect(buffer, index, packet, parent)

  -- Ask Level 10 Volume: Long
  index, ask_level_10_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_10_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 10 Volume: Long
  index, bid_level_10_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_10_volume.dissect(buffer, index, packet, parent)

  -- Lp Ask Level 10 Volume: Long
  index, lp_ask_level_10_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_10_volume.dissect(buffer, index, packet, parent)

  -- Lp Bid Level 10 Volume: Long
  index, lp_bid_level_10_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_10_volume.dissect(buffer, index, packet, parent)

  -- Total Ask Volume: Long
  index, total_ask_volume = koscom_mdcsrealtime_commodities_exture_v2_021.total_ask_volume.dissect(buffer, index, packet, parent)

  -- Total Bid Volume: Long
  index, total_bid_volume = koscom_mdcsrealtime_commodities_exture_v2_021.total_bid_volume.dissect(buffer, index, packet, parent)

  -- Estimated Trading Price: Double
  index, estimated_trading_price = koscom_mdcsrealtime_commodities_exture_v2_021.estimated_trading_price.dissect(buffer, index, packet, parent)

  -- Estimated Trading Volume: Long
  index, estimated_trading_volume = koscom_mdcsrealtime_commodities_exture_v2_021.estimated_trading_volume.dissect(buffer, index, packet, parent)

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Spot Gold Market Operation Ts Plus Quote Message
koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_market_operation_ts_plus_quote_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.spot_gold_market_operation_ts_plus_quote_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_market_operation_ts_plus_quote_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_market_operation_ts_plus_quote_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_market_operation_ts_plus_quote_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Spot Gold Order Filled Plus Quote Message: Spot Gold Order Filled plus Quote. Trade print
-- followed by full quote state.

koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_order_filled_plus_quote_message = {}

-- Size: Spot Gold Order Filled Plus Quote Message
koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_order_filled_plus_quote_message.size =
  koscom_mdcsrealtime_commodities_exture_v2_021.message_sequence_number.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.board_id.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.session_id.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.a_designated_number_for_an_issue.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.processing_time_of_trading_system.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.trading_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.trading_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.opening_price_long.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.todays_high.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.todays_low.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.previous_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_trading_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_trading_value_long.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.final_ask_bid_type_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_holding_quantity.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_1_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_1_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_1_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_1_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_1_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_1_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_2_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_2_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_2_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_2_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_2_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_2_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_3_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_3_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_3_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_3_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_3_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_3_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_4_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_4_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_4_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_4_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_4_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_4_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_5_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_5_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_5_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_5_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_5_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_5_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_6_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_6_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_6_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_6_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_6_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_6_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_7_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_7_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_7_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_7_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_7_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_7_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_8_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_8_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_8_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_8_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_8_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_8_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_9_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_9_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_9_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_9_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_9_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_9_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_10_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_10_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_10_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_10_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_10_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_10_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.total_ask_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.total_bid_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.size

-- Display: Spot Gold Order Filled Plus Quote Message
koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_order_filled_plus_quote_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Spot Gold Order Filled Plus Quote Message
koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_order_filled_plus_quote_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Sequence Number: Int
  index, message_sequence_number = koscom_mdcsrealtime_commodities_exture_v2_021.message_sequence_number.dissect(buffer, index, packet, parent)

  -- Board Id: String
  index, board_id = koscom_mdcsrealtime_commodities_exture_v2_021.board_id.dissect(buffer, index, packet, parent)

  -- Session Id: String
  index, session_id = koscom_mdcsrealtime_commodities_exture_v2_021.session_id.dissect(buffer, index, packet, parent)

  -- Isin Code: String
  index, isin_code = koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.dissect(buffer, index, packet, parent)

  -- A Designated Number For An Issue: Int
  index, a_designated_number_for_an_issue = koscom_mdcsrealtime_commodities_exture_v2_021.a_designated_number_for_an_issue.dissect(buffer, index, packet, parent)

  -- Processing Time Of Trading System: String
  index, processing_time_of_trading_system = koscom_mdcsrealtime_commodities_exture_v2_021.processing_time_of_trading_system.dissect(buffer, index, packet, parent)

  -- Trading Price: Double
  index, trading_price = koscom_mdcsrealtime_commodities_exture_v2_021.trading_price.dissect(buffer, index, packet, parent)

  -- Trading Volume: Long
  index, trading_volume = koscom_mdcsrealtime_commodities_exture_v2_021.trading_volume.dissect(buffer, index, packet, parent)

  -- Opening Price Long: Double
  index, opening_price_long = koscom_mdcsrealtime_commodities_exture_v2_021.opening_price_long.dissect(buffer, index, packet, parent)

  -- Todays High: Double
  index, todays_high = koscom_mdcsrealtime_commodities_exture_v2_021.todays_high.dissect(buffer, index, packet, parent)

  -- Todays Low: Double
  index, todays_low = koscom_mdcsrealtime_commodities_exture_v2_021.todays_low.dissect(buffer, index, packet, parent)

  -- Previous Price: Double
  index, previous_price = koscom_mdcsrealtime_commodities_exture_v2_021.previous_price.dissect(buffer, index, packet, parent)

  -- Accumulated Trading Volume: Long
  index, accumulated_trading_volume = koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_trading_volume.dissect(buffer, index, packet, parent)

  -- Accumulated Trading Value Long: FLOAT128
  index, accumulated_trading_value_long = koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_trading_value_long.dissect(buffer, index, packet, parent)

  -- Final Ask Bid Type Code: String
  index, final_ask_bid_type_code = koscom_mdcsrealtime_commodities_exture_v2_021.final_ask_bid_type_code.dissect(buffer, index, packet, parent)

  -- Lp Holding Quantity: Long
  index, lp_holding_quantity = koscom_mdcsrealtime_commodities_exture_v2_021.lp_holding_quantity.dissect(buffer, index, packet, parent)

  -- Ask Level 1 Price: Double
  index, ask_level_1_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_1_price.dissect(buffer, index, packet, parent)

  -- Bid Level 1 Price: Double
  index, bid_level_1_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_1_price.dissect(buffer, index, packet, parent)

  -- Ask Level 1 Volume: Long
  index, ask_level_1_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_1_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 1 Volume: Long
  index, bid_level_1_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_1_volume.dissect(buffer, index, packet, parent)

  -- Lp Ask Level 1 Volume: Long
  index, lp_ask_level_1_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_1_volume.dissect(buffer, index, packet, parent)

  -- Lp Bid Level 1 Volume: Long
  index, lp_bid_level_1_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_1_volume.dissect(buffer, index, packet, parent)

  -- Ask Level 2 Price: Double
  index, ask_level_2_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_2_price.dissect(buffer, index, packet, parent)

  -- Bid Level 2 Price: Double
  index, bid_level_2_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_2_price.dissect(buffer, index, packet, parent)

  -- Ask Level 2 Volume: Long
  index, ask_level_2_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_2_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 2 Volume: Long
  index, bid_level_2_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_2_volume.dissect(buffer, index, packet, parent)

  -- Lp Ask Level 2 Volume: Long
  index, lp_ask_level_2_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_2_volume.dissect(buffer, index, packet, parent)

  -- Lp Bid Level 2 Volume: Long
  index, lp_bid_level_2_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_2_volume.dissect(buffer, index, packet, parent)

  -- Ask Level 3 Price: Double
  index, ask_level_3_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_3_price.dissect(buffer, index, packet, parent)

  -- Bid Level 3 Price: Double
  index, bid_level_3_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_3_price.dissect(buffer, index, packet, parent)

  -- Ask Level 3 Volume: Long
  index, ask_level_3_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_3_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 3 Volume: Long
  index, bid_level_3_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_3_volume.dissect(buffer, index, packet, parent)

  -- Lp Ask Level 3 Volume: Long
  index, lp_ask_level_3_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_3_volume.dissect(buffer, index, packet, parent)

  -- Lp Bid Level 3 Volume: Long
  index, lp_bid_level_3_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_3_volume.dissect(buffer, index, packet, parent)

  -- Ask Level 4 Price: Double
  index, ask_level_4_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_4_price.dissect(buffer, index, packet, parent)

  -- Bid Level 4 Price: Double
  index, bid_level_4_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_4_price.dissect(buffer, index, packet, parent)

  -- Ask Level 4 Volume: Long
  index, ask_level_4_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_4_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 4 Volume: Long
  index, bid_level_4_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_4_volume.dissect(buffer, index, packet, parent)

  -- Lp Ask Level 4 Volume: Long
  index, lp_ask_level_4_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_4_volume.dissect(buffer, index, packet, parent)

  -- Lp Bid Level 4 Volume: Long
  index, lp_bid_level_4_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_4_volume.dissect(buffer, index, packet, parent)

  -- Ask Level 5 Price: Double
  index, ask_level_5_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_5_price.dissect(buffer, index, packet, parent)

  -- Bid Level 5 Price: Double
  index, bid_level_5_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_5_price.dissect(buffer, index, packet, parent)

  -- Ask Level 5 Volume: Long
  index, ask_level_5_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_5_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 5 Volume: Long
  index, bid_level_5_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_5_volume.dissect(buffer, index, packet, parent)

  -- Lp Ask Level 5 Volume: Long
  index, lp_ask_level_5_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_5_volume.dissect(buffer, index, packet, parent)

  -- Lp Bid Level 5 Volume: Long
  index, lp_bid_level_5_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_5_volume.dissect(buffer, index, packet, parent)

  -- Ask Level 6 Price: Double
  index, ask_level_6_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_6_price.dissect(buffer, index, packet, parent)

  -- Bid Level 6 Price: Double
  index, bid_level_6_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_6_price.dissect(buffer, index, packet, parent)

  -- Ask Level 6 Volume: Long
  index, ask_level_6_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_6_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 6 Volume: Long
  index, bid_level_6_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_6_volume.dissect(buffer, index, packet, parent)

  -- Lp Ask Level 6 Volume: Long
  index, lp_ask_level_6_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_6_volume.dissect(buffer, index, packet, parent)

  -- Lp Bid Level 6 Volume: Long
  index, lp_bid_level_6_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_6_volume.dissect(buffer, index, packet, parent)

  -- Ask Level 7 Price: Double
  index, ask_level_7_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_7_price.dissect(buffer, index, packet, parent)

  -- Bid Level 7 Price: Double
  index, bid_level_7_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_7_price.dissect(buffer, index, packet, parent)

  -- Ask Level 7 Volume: Long
  index, ask_level_7_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_7_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 7 Volume: Long
  index, bid_level_7_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_7_volume.dissect(buffer, index, packet, parent)

  -- Lp Ask Level 7 Volume: Long
  index, lp_ask_level_7_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_7_volume.dissect(buffer, index, packet, parent)

  -- Lp Bid Level 7 Volume: Long
  index, lp_bid_level_7_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_7_volume.dissect(buffer, index, packet, parent)

  -- Ask Level 8 Price: Double
  index, ask_level_8_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_8_price.dissect(buffer, index, packet, parent)

  -- Bid Level 8 Price: Double
  index, bid_level_8_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_8_price.dissect(buffer, index, packet, parent)

  -- Ask Level 8 Volume: Long
  index, ask_level_8_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_8_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 8 Volume: Long
  index, bid_level_8_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_8_volume.dissect(buffer, index, packet, parent)

  -- Lp Ask Level 8 Volume: Long
  index, lp_ask_level_8_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_8_volume.dissect(buffer, index, packet, parent)

  -- Lp Bid Level 8 Volume: Long
  index, lp_bid_level_8_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_8_volume.dissect(buffer, index, packet, parent)

  -- Ask Level 9 Price: Double
  index, ask_level_9_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_9_price.dissect(buffer, index, packet, parent)

  -- Bid Level 9 Price: Double
  index, bid_level_9_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_9_price.dissect(buffer, index, packet, parent)

  -- Ask Level 9 Volume: Long
  index, ask_level_9_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_9_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 9 Volume: Long
  index, bid_level_9_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_9_volume.dissect(buffer, index, packet, parent)

  -- Lp Ask Level 9 Volume: Long
  index, lp_ask_level_9_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_9_volume.dissect(buffer, index, packet, parent)

  -- Lp Bid Level 9 Volume: Long
  index, lp_bid_level_9_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_9_volume.dissect(buffer, index, packet, parent)

  -- Ask Level 10 Price: Double
  index, ask_level_10_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_10_price.dissect(buffer, index, packet, parent)

  -- Bid Level 10 Price: Double
  index, bid_level_10_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_10_price.dissect(buffer, index, packet, parent)

  -- Ask Level 10 Volume: Long
  index, ask_level_10_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_10_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 10 Volume: Long
  index, bid_level_10_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_10_volume.dissect(buffer, index, packet, parent)

  -- Lp Ask Level 10 Volume: Long
  index, lp_ask_level_10_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_10_volume.dissect(buffer, index, packet, parent)

  -- Lp Bid Level 10 Volume: Long
  index, lp_bid_level_10_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_10_volume.dissect(buffer, index, packet, parent)

  -- Total Ask Volume: Long
  index, total_ask_volume = koscom_mdcsrealtime_commodities_exture_v2_021.total_ask_volume.dissect(buffer, index, packet, parent)

  -- Total Bid Volume: Long
  index, total_bid_volume = koscom_mdcsrealtime_commodities_exture_v2_021.total_bid_volume.dissect(buffer, index, packet, parent)

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Spot Gold Order Filled Plus Quote Message
koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_order_filled_plus_quote_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.spot_gold_order_filled_plus_quote_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_order_filled_plus_quote_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_order_filled_plus_quote_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_order_filled_plus_quote_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Spot Gold Order Filled Message: Spot Gold Order Filled. Real-time trade prints with running
-- totals.

koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_order_filled_message = {}

-- Size: Spot Gold Order Filled Message
koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_order_filled_message.size =
  koscom_mdcsrealtime_commodities_exture_v2_021.message_sequence_number.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.board_id.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.session_id.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.a_designated_number_for_an_issue.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.processing_time_of_trading_system.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.trading_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.trading_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.opening_price_long.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.todays_high.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.todays_low.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.previous_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_trading_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_trading_value_long.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.final_ask_bid_type_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_holding_quantity.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.size

-- Display: Spot Gold Order Filled Message
koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_order_filled_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Spot Gold Order Filled Message
koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_order_filled_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Sequence Number: Int
  index, message_sequence_number = koscom_mdcsrealtime_commodities_exture_v2_021.message_sequence_number.dissect(buffer, index, packet, parent)

  -- Board Id: String
  index, board_id = koscom_mdcsrealtime_commodities_exture_v2_021.board_id.dissect(buffer, index, packet, parent)

  -- Session Id: String
  index, session_id = koscom_mdcsrealtime_commodities_exture_v2_021.session_id.dissect(buffer, index, packet, parent)

  -- Isin Code: String
  index, isin_code = koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.dissect(buffer, index, packet, parent)

  -- A Designated Number For An Issue: Int
  index, a_designated_number_for_an_issue = koscom_mdcsrealtime_commodities_exture_v2_021.a_designated_number_for_an_issue.dissect(buffer, index, packet, parent)

  -- Processing Time Of Trading System: String
  index, processing_time_of_trading_system = koscom_mdcsrealtime_commodities_exture_v2_021.processing_time_of_trading_system.dissect(buffer, index, packet, parent)

  -- Trading Price: Double
  index, trading_price = koscom_mdcsrealtime_commodities_exture_v2_021.trading_price.dissect(buffer, index, packet, parent)

  -- Trading Volume: Long
  index, trading_volume = koscom_mdcsrealtime_commodities_exture_v2_021.trading_volume.dissect(buffer, index, packet, parent)

  -- Opening Price Long: Double
  index, opening_price_long = koscom_mdcsrealtime_commodities_exture_v2_021.opening_price_long.dissect(buffer, index, packet, parent)

  -- Todays High: Double
  index, todays_high = koscom_mdcsrealtime_commodities_exture_v2_021.todays_high.dissect(buffer, index, packet, parent)

  -- Todays Low: Double
  index, todays_low = koscom_mdcsrealtime_commodities_exture_v2_021.todays_low.dissect(buffer, index, packet, parent)

  -- Previous Price: Double
  index, previous_price = koscom_mdcsrealtime_commodities_exture_v2_021.previous_price.dissect(buffer, index, packet, parent)

  -- Accumulated Trading Volume: Long
  index, accumulated_trading_volume = koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_trading_volume.dissect(buffer, index, packet, parent)

  -- Accumulated Trading Value Long: FLOAT128
  index, accumulated_trading_value_long = koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_trading_value_long.dissect(buffer, index, packet, parent)

  -- Final Ask Bid Type Code: String
  index, final_ask_bid_type_code = koscom_mdcsrealtime_commodities_exture_v2_021.final_ask_bid_type_code.dissect(buffer, index, packet, parent)

  -- Lp Holding Quantity: Long
  index, lp_holding_quantity = koscom_mdcsrealtime_commodities_exture_v2_021.lp_holding_quantity.dissect(buffer, index, packet, parent)

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Spot Gold Order Filled Message
koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_order_filled_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.spot_gold_order_filled_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_order_filled_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_order_filled_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_order_filled_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Spot Gold Quote Message: Spot Gold Quote. Multi-level bid/ask quotes for Spot Gold.

koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_quote_message = {}

-- Size: Spot Gold Quote Message
koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_quote_message.size =
  koscom_mdcsrealtime_commodities_exture_v2_021.message_sequence_number.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.board_id.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.session_id.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.a_designated_number_for_an_issue.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.processing_time_of_trading_system.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_1_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_1_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_1_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_1_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_1_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_1_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_2_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_2_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_2_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_2_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_2_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_2_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_3_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_3_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_3_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_3_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_3_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_3_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_4_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_4_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_4_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_4_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_4_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_4_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_5_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_5_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_5_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_5_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_5_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_5_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_6_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_6_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_6_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_6_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_6_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_6_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_7_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_7_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_7_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_7_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_7_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_7_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_8_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_8_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_8_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_8_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_8_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_8_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_9_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_9_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_9_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_9_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_9_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_9_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_10_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_10_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_10_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_10_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_10_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_10_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.total_ask_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.total_bid_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.estimated_trading_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.estimated_trading_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.size

-- Display: Spot Gold Quote Message
koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_quote_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Spot Gold Quote Message
koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_quote_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Sequence Number: Int
  index, message_sequence_number = koscom_mdcsrealtime_commodities_exture_v2_021.message_sequence_number.dissect(buffer, index, packet, parent)

  -- Board Id: String
  index, board_id = koscom_mdcsrealtime_commodities_exture_v2_021.board_id.dissect(buffer, index, packet, parent)

  -- Session Id: String
  index, session_id = koscom_mdcsrealtime_commodities_exture_v2_021.session_id.dissect(buffer, index, packet, parent)

  -- Isin Code: String
  index, isin_code = koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.dissect(buffer, index, packet, parent)

  -- A Designated Number For An Issue: Int
  index, a_designated_number_for_an_issue = koscom_mdcsrealtime_commodities_exture_v2_021.a_designated_number_for_an_issue.dissect(buffer, index, packet, parent)

  -- Processing Time Of Trading System: String
  index, processing_time_of_trading_system = koscom_mdcsrealtime_commodities_exture_v2_021.processing_time_of_trading_system.dissect(buffer, index, packet, parent)

  -- Ask Level 1 Price: Double
  index, ask_level_1_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_1_price.dissect(buffer, index, packet, parent)

  -- Bid Level 1 Price: Double
  index, bid_level_1_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_1_price.dissect(buffer, index, packet, parent)

  -- Ask Level 1 Volume: Long
  index, ask_level_1_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_1_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 1 Volume: Long
  index, bid_level_1_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_1_volume.dissect(buffer, index, packet, parent)

  -- Lp Ask Level 1 Volume: Long
  index, lp_ask_level_1_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_1_volume.dissect(buffer, index, packet, parent)

  -- Lp Bid Level 1 Volume: Long
  index, lp_bid_level_1_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_1_volume.dissect(buffer, index, packet, parent)

  -- Ask Level 2 Price: Double
  index, ask_level_2_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_2_price.dissect(buffer, index, packet, parent)

  -- Bid Level 2 Price: Double
  index, bid_level_2_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_2_price.dissect(buffer, index, packet, parent)

  -- Ask Level 2 Volume: Long
  index, ask_level_2_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_2_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 2 Volume: Long
  index, bid_level_2_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_2_volume.dissect(buffer, index, packet, parent)

  -- Lp Ask Level 2 Volume: Long
  index, lp_ask_level_2_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_2_volume.dissect(buffer, index, packet, parent)

  -- Lp Bid Level 2 Volume: Long
  index, lp_bid_level_2_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_2_volume.dissect(buffer, index, packet, parent)

  -- Ask Level 3 Price: Double
  index, ask_level_3_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_3_price.dissect(buffer, index, packet, parent)

  -- Bid Level 3 Price: Double
  index, bid_level_3_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_3_price.dissect(buffer, index, packet, parent)

  -- Ask Level 3 Volume: Long
  index, ask_level_3_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_3_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 3 Volume: Long
  index, bid_level_3_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_3_volume.dissect(buffer, index, packet, parent)

  -- Lp Ask Level 3 Volume: Long
  index, lp_ask_level_3_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_3_volume.dissect(buffer, index, packet, parent)

  -- Lp Bid Level 3 Volume: Long
  index, lp_bid_level_3_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_3_volume.dissect(buffer, index, packet, parent)

  -- Ask Level 4 Price: Double
  index, ask_level_4_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_4_price.dissect(buffer, index, packet, parent)

  -- Bid Level 4 Price: Double
  index, bid_level_4_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_4_price.dissect(buffer, index, packet, parent)

  -- Ask Level 4 Volume: Long
  index, ask_level_4_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_4_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 4 Volume: Long
  index, bid_level_4_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_4_volume.dissect(buffer, index, packet, parent)

  -- Lp Ask Level 4 Volume: Long
  index, lp_ask_level_4_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_4_volume.dissect(buffer, index, packet, parent)

  -- Lp Bid Level 4 Volume: Long
  index, lp_bid_level_4_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_4_volume.dissect(buffer, index, packet, parent)

  -- Ask Level 5 Price: Double
  index, ask_level_5_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_5_price.dissect(buffer, index, packet, parent)

  -- Bid Level 5 Price: Double
  index, bid_level_5_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_5_price.dissect(buffer, index, packet, parent)

  -- Ask Level 5 Volume: Long
  index, ask_level_5_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_5_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 5 Volume: Long
  index, bid_level_5_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_5_volume.dissect(buffer, index, packet, parent)

  -- Lp Ask Level 5 Volume: Long
  index, lp_ask_level_5_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_5_volume.dissect(buffer, index, packet, parent)

  -- Lp Bid Level 5 Volume: Long
  index, lp_bid_level_5_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_5_volume.dissect(buffer, index, packet, parent)

  -- Ask Level 6 Price: Double
  index, ask_level_6_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_6_price.dissect(buffer, index, packet, parent)

  -- Bid Level 6 Price: Double
  index, bid_level_6_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_6_price.dissect(buffer, index, packet, parent)

  -- Ask Level 6 Volume: Long
  index, ask_level_6_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_6_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 6 Volume: Long
  index, bid_level_6_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_6_volume.dissect(buffer, index, packet, parent)

  -- Lp Ask Level 6 Volume: Long
  index, lp_ask_level_6_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_6_volume.dissect(buffer, index, packet, parent)

  -- Lp Bid Level 6 Volume: Long
  index, lp_bid_level_6_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_6_volume.dissect(buffer, index, packet, parent)

  -- Ask Level 7 Price: Double
  index, ask_level_7_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_7_price.dissect(buffer, index, packet, parent)

  -- Bid Level 7 Price: Double
  index, bid_level_7_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_7_price.dissect(buffer, index, packet, parent)

  -- Ask Level 7 Volume: Long
  index, ask_level_7_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_7_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 7 Volume: Long
  index, bid_level_7_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_7_volume.dissect(buffer, index, packet, parent)

  -- Lp Ask Level 7 Volume: Long
  index, lp_ask_level_7_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_7_volume.dissect(buffer, index, packet, parent)

  -- Lp Bid Level 7 Volume: Long
  index, lp_bid_level_7_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_7_volume.dissect(buffer, index, packet, parent)

  -- Ask Level 8 Price: Double
  index, ask_level_8_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_8_price.dissect(buffer, index, packet, parent)

  -- Bid Level 8 Price: Double
  index, bid_level_8_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_8_price.dissect(buffer, index, packet, parent)

  -- Ask Level 8 Volume: Long
  index, ask_level_8_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_8_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 8 Volume: Long
  index, bid_level_8_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_8_volume.dissect(buffer, index, packet, parent)

  -- Lp Ask Level 8 Volume: Long
  index, lp_ask_level_8_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_8_volume.dissect(buffer, index, packet, parent)

  -- Lp Bid Level 8 Volume: Long
  index, lp_bid_level_8_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_8_volume.dissect(buffer, index, packet, parent)

  -- Ask Level 9 Price: Double
  index, ask_level_9_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_9_price.dissect(buffer, index, packet, parent)

  -- Bid Level 9 Price: Double
  index, bid_level_9_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_9_price.dissect(buffer, index, packet, parent)

  -- Ask Level 9 Volume: Long
  index, ask_level_9_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_9_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 9 Volume: Long
  index, bid_level_9_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_9_volume.dissect(buffer, index, packet, parent)

  -- Lp Ask Level 9 Volume: Long
  index, lp_ask_level_9_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_9_volume.dissect(buffer, index, packet, parent)

  -- Lp Bid Level 9 Volume: Long
  index, lp_bid_level_9_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_9_volume.dissect(buffer, index, packet, parent)

  -- Ask Level 10 Price: Double
  index, ask_level_10_price = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_10_price.dissect(buffer, index, packet, parent)

  -- Bid Level 10 Price: Double
  index, bid_level_10_price = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_10_price.dissect(buffer, index, packet, parent)

  -- Ask Level 10 Volume: Long
  index, ask_level_10_volume = koscom_mdcsrealtime_commodities_exture_v2_021.ask_level_10_volume.dissect(buffer, index, packet, parent)

  -- Bid Level 10 Volume: Long
  index, bid_level_10_volume = koscom_mdcsrealtime_commodities_exture_v2_021.bid_level_10_volume.dissect(buffer, index, packet, parent)

  -- Lp Ask Level 10 Volume: Long
  index, lp_ask_level_10_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_ask_level_10_volume.dissect(buffer, index, packet, parent)

  -- Lp Bid Level 10 Volume: Long
  index, lp_bid_level_10_volume = koscom_mdcsrealtime_commodities_exture_v2_021.lp_bid_level_10_volume.dissect(buffer, index, packet, parent)

  -- Total Ask Volume: Long
  index, total_ask_volume = koscom_mdcsrealtime_commodities_exture_v2_021.total_ask_volume.dissect(buffer, index, packet, parent)

  -- Total Bid Volume: Long
  index, total_bid_volume = koscom_mdcsrealtime_commodities_exture_v2_021.total_bid_volume.dissect(buffer, index, packet, parent)

  -- Estimated Trading Price: Double
  index, estimated_trading_price = koscom_mdcsrealtime_commodities_exture_v2_021.estimated_trading_price.dissect(buffer, index, packet, parent)

  -- Estimated Trading Volume: Long
  index, estimated_trading_volume = koscom_mdcsrealtime_commodities_exture_v2_021.estimated_trading_volume.dissect(buffer, index, packet, parent)

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Spot Gold Quote Message
koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_quote_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.spot_gold_quote_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_quote_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_quote_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_quote_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Bond Index Krx Message: KRX Aggregate Bond Index (AA- or higher) end-of-day index data. Reports
-- clean-price, total-earnings, market-price, and re-investment indices, their weighted variants,
-- integrity-index weights, average duration, convexity, yield, coupon, remaining maturity, spread,
-- market capitalization, and accumulated cash flows for one Bond Index ID.

koscom_mdcsrealtime_commodities_exture_v2_021.bond_index_krx_message = {}

-- Size: Bond Index Krx Message
koscom_mdcsrealtime_commodities_exture_v2_021.bond_index_krx_message.size =
  koscom_mdcsrealtime_commodities_exture_v2_021.message_sequence_number.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.calculating_date.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.index_id.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.clean_price_index_krx.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.total_earnings_index.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.market_price_index_krx.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.zero_reinvestment_index_krx.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.call_reinvestment_index_krx.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.clean_price_index_weight.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.total_earnings_index_weight.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.market_price_index_weight.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.zero_re_investment_index_weight.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.call_re_investment_index_weight.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.weight_of_clean_index_value_for_integrity_index_weight.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.weight_of_sum_index_value_for_integrity_index_weight.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.weight_of_zero_re_investment_index_value_for_integrity_index_weight.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.weight_of_call_re_investment_index_value_for_integrity_index_weight.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.average_duration.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.average_convexity.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.average_yld.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.average_coupon_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.average_remaining_maturity_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.average_current_yield.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.average_spread_sign.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.average_spread.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.index_number_of_securities.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.issued_amount.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.issued_amount_weight.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.index_market_capitalization.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.market_capitalization_weight.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_cash.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.cash_inflow.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.reinvest_call_cash.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.size

-- Display: Bond Index Krx Message
koscom_mdcsrealtime_commodities_exture_v2_021.bond_index_krx_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Bond Index Krx Message
koscom_mdcsrealtime_commodities_exture_v2_021.bond_index_krx_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Sequence Number: Int
  index, message_sequence_number = koscom_mdcsrealtime_commodities_exture_v2_021.message_sequence_number.dissect(buffer, index, packet, parent)

  -- Calculating Date: String
  index, calculating_date = koscom_mdcsrealtime_commodities_exture_v2_021.calculating_date.dissect(buffer, index, packet, parent)

  -- Index Id: String
  index, index_id = koscom_mdcsrealtime_commodities_exture_v2_021.index_id.dissect(buffer, index, packet, parent)

  -- Clean Price Index Krx: FLOAT128
  index, clean_price_index_krx = koscom_mdcsrealtime_commodities_exture_v2_021.clean_price_index_krx.dissect(buffer, index, packet, parent)

  -- Total Earnings Index: FLOAT128
  index, total_earnings_index = koscom_mdcsrealtime_commodities_exture_v2_021.total_earnings_index.dissect(buffer, index, packet, parent)

  -- Market Price Index Krx: FLOAT128
  index, market_price_index_krx = koscom_mdcsrealtime_commodities_exture_v2_021.market_price_index_krx.dissect(buffer, index, packet, parent)

  -- Zero Re-Investment Index Krx: FLOAT128
  index, zero_reinvestment_index_krx = koscom_mdcsrealtime_commodities_exture_v2_021.zero_reinvestment_index_krx.dissect(buffer, index, packet, parent)

  -- Call Re-Investment Index Krx: FLOAT128
  index, call_reinvestment_index_krx = koscom_mdcsrealtime_commodities_exture_v2_021.call_reinvestment_index_krx.dissect(buffer, index, packet, parent)

  -- Clean Price Index Weight: FLOAT128
  index, clean_price_index_weight = koscom_mdcsrealtime_commodities_exture_v2_021.clean_price_index_weight.dissect(buffer, index, packet, parent)

  -- Total Earnings Index Weight: FLOAT128
  index, total_earnings_index_weight = koscom_mdcsrealtime_commodities_exture_v2_021.total_earnings_index_weight.dissect(buffer, index, packet, parent)

  -- Market Price Index Weight: FLOAT128
  index, market_price_index_weight = koscom_mdcsrealtime_commodities_exture_v2_021.market_price_index_weight.dissect(buffer, index, packet, parent)

  -- Zero Re Investment Index Weight: FLOAT128
  index, zero_re_investment_index_weight = koscom_mdcsrealtime_commodities_exture_v2_021.zero_re_investment_index_weight.dissect(buffer, index, packet, parent)

  -- Call Re Investment Index Weight: FLOAT128
  index, call_re_investment_index_weight = koscom_mdcsrealtime_commodities_exture_v2_021.call_re_investment_index_weight.dissect(buffer, index, packet, parent)

  -- Weight Of Clean Index Value For Integrity Index Weight: FLOAT128
  index, weight_of_clean_index_value_for_integrity_index_weight = koscom_mdcsrealtime_commodities_exture_v2_021.weight_of_clean_index_value_for_integrity_index_weight.dissect(buffer, index, packet, parent)

  -- Weight Of Sum Index Value For Integrity Index Weight: FLOAT128
  index, weight_of_sum_index_value_for_integrity_index_weight = koscom_mdcsrealtime_commodities_exture_v2_021.weight_of_sum_index_value_for_integrity_index_weight.dissect(buffer, index, packet, parent)

  -- Weight Of Zero Re Investment Index Value For Integrity Index Weight: FLOAT128
  index, weight_of_zero_re_investment_index_value_for_integrity_index_weight = koscom_mdcsrealtime_commodities_exture_v2_021.weight_of_zero_re_investment_index_value_for_integrity_index_weight.dissect(buffer, index, packet, parent)

  -- Weight Of Call Re Investment Index Value For Integrity Index Weight: FLOAT128
  index, weight_of_call_re_investment_index_value_for_integrity_index_weight = koscom_mdcsrealtime_commodities_exture_v2_021.weight_of_call_re_investment_index_value_for_integrity_index_weight.dissect(buffer, index, packet, parent)

  -- Average Duration: FLOAT128
  index, average_duration = koscom_mdcsrealtime_commodities_exture_v2_021.average_duration.dissect(buffer, index, packet, parent)

  -- Average Convexity: FLOAT128
  index, average_convexity = koscom_mdcsrealtime_commodities_exture_v2_021.average_convexity.dissect(buffer, index, packet, parent)

  -- Average Yld: FLOAT128
  index, average_yld = koscom_mdcsrealtime_commodities_exture_v2_021.average_yld.dissect(buffer, index, packet, parent)

  -- Average Coupon Price: FLOAT128
  index, average_coupon_price = koscom_mdcsrealtime_commodities_exture_v2_021.average_coupon_price.dissect(buffer, index, packet, parent)

  -- Average Remaining Maturity Price: FLOAT128
  index, average_remaining_maturity_price = koscom_mdcsrealtime_commodities_exture_v2_021.average_remaining_maturity_price.dissect(buffer, index, packet, parent)

  -- Average Current Yield: FLOAT128
  index, average_current_yield = koscom_mdcsrealtime_commodities_exture_v2_021.average_current_yield.dissect(buffer, index, packet, parent)

  -- Average Spread Sign: String
  index, average_spread_sign = koscom_mdcsrealtime_commodities_exture_v2_021.average_spread_sign.dissect(buffer, index, packet, parent)

  -- Average Spread: FLOAT128
  index, average_spread = koscom_mdcsrealtime_commodities_exture_v2_021.average_spread.dissect(buffer, index, packet, parent)

  -- Index Number Of Securities: Int
  index, index_number_of_securities = koscom_mdcsrealtime_commodities_exture_v2_021.index_number_of_securities.dissect(buffer, index, packet, parent)

  -- Issued Amount: Long
  index, issued_amount = koscom_mdcsrealtime_commodities_exture_v2_021.issued_amount.dissect(buffer, index, packet, parent)

  -- Issued Amount Weight: FLOAT128
  index, issued_amount_weight = koscom_mdcsrealtime_commodities_exture_v2_021.issued_amount_weight.dissect(buffer, index, packet, parent)

  -- Index Market Capitalization: Long
  index, index_market_capitalization = koscom_mdcsrealtime_commodities_exture_v2_021.index_market_capitalization.dissect(buffer, index, packet, parent)

  -- Market Capitalization Weight: FLOAT128
  index, market_capitalization_weight = koscom_mdcsrealtime_commodities_exture_v2_021.market_capitalization_weight.dissect(buffer, index, packet, parent)

  -- Accumulated Cash: FLOAT128
  index, accumulated_cash = koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_cash.dissect(buffer, index, packet, parent)

  -- Cash Inflow: FLOAT128
  index, cash_inflow = koscom_mdcsrealtime_commodities_exture_v2_021.cash_inflow.dissect(buffer, index, packet, parent)

  -- Reinvest Call Cash: FLOAT128
  index, reinvest_call_cash = koscom_mdcsrealtime_commodities_exture_v2_021.reinvest_call_cash.dissect(buffer, index, packet, parent)

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Bond Index Krx Message
koscom_mdcsrealtime_commodities_exture_v2_021.bond_index_krx_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bond_index_krx_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_commodities_exture_v2_021.bond_index_krx_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_commodities_exture_v2_021.bond_index_krx_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_commodities_exture_v2_021.bond_index_krx_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Bond Ktb Index Term Structure Message: Bond KTB Index TermStructure. One record per ISIN
-- constituent of a KTB Index showing its basis price, clean price, YTM, and the Index Constituent
-- flag.

koscom_mdcsrealtime_commodities_exture_v2_021.bond_ktb_index_term_structure_message = {}

-- Size: Bond Ktb Index Term Structure Message
koscom_mdcsrealtime_commodities_exture_v2_021.bond_ktb_index_term_structure_message.size =
  koscom_mdcsrealtime_commodities_exture_v2_021.bond_index_id.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.base_date.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.base_time.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.basis_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.clean_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.average_ytm.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.index_constituent.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.size

-- Display: Bond Ktb Index Term Structure Message
koscom_mdcsrealtime_commodities_exture_v2_021.bond_ktb_index_term_structure_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Bond Ktb Index Term Structure Message
koscom_mdcsrealtime_commodities_exture_v2_021.bond_ktb_index_term_structure_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Bond Index Id: String
  index, bond_index_id = koscom_mdcsrealtime_commodities_exture_v2_021.bond_index_id.dissect(buffer, index, packet, parent)

  -- Base Date: String
  index, base_date = koscom_mdcsrealtime_commodities_exture_v2_021.base_date.dissect(buffer, index, packet, parent)

  -- Base Time: String
  index, base_time = koscom_mdcsrealtime_commodities_exture_v2_021.base_time.dissect(buffer, index, packet, parent)

  -- Isin Code: String
  index, isin_code = koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.dissect(buffer, index, packet, parent)

  -- Basis Price: Double
  index, basis_price = koscom_mdcsrealtime_commodities_exture_v2_021.basis_price.dissect(buffer, index, packet, parent)

  -- Clean Price: Double
  index, clean_price = koscom_mdcsrealtime_commodities_exture_v2_021.clean_price.dissect(buffer, index, packet, parent)

  -- Average Ytm: Double
  index, average_ytm = koscom_mdcsrealtime_commodities_exture_v2_021.average_ytm.dissect(buffer, index, packet, parent)

  -- Index Constituent: String
  index, index_constituent = koscom_mdcsrealtime_commodities_exture_v2_021.index_constituent.dissect(buffer, index, packet, parent)

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Bond Ktb Index Term Structure Message
koscom_mdcsrealtime_commodities_exture_v2_021.bond_ktb_index_term_structure_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bond_ktb_index_term_structure_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_commodities_exture_v2_021.bond_ktb_index_term_structure_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_commodities_exture_v2_021.bond_ktb_index_term_structure_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_commodities_exture_v2_021.bond_ktb_index_term_structure_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Bond Ktb Index Message: Bond KTB Index intraday calculation. Reports total profit, clean price,
-- market price, call and zero re-investment indices, futures basis price, duration, convexity, and
-- YTM for one KTB-based Bond Index ID.

koscom_mdcsrealtime_commodities_exture_v2_021.bond_ktb_index_message = {}

-- Size: Bond Ktb Index Message
koscom_mdcsrealtime_commodities_exture_v2_021.bond_ktb_index_message.size =
  koscom_mdcsrealtime_commodities_exture_v2_021.bond_index_id.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.base_date.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.base_time.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.total_profit_index.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.clean_price_index_ktb.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.market_price_index_ktb.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.call_reinvestment_index_ktb.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.zero_reinvestment_index_ktb.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.futures_basis_price.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.duration.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.convexity.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.average_ytm.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.average_forward_ytm.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.size

-- Display: Bond Ktb Index Message
koscom_mdcsrealtime_commodities_exture_v2_021.bond_ktb_index_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Bond Ktb Index Message
koscom_mdcsrealtime_commodities_exture_v2_021.bond_ktb_index_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Bond Index Id: String
  index, bond_index_id = koscom_mdcsrealtime_commodities_exture_v2_021.bond_index_id.dissect(buffer, index, packet, parent)

  -- Base Date: String
  index, base_date = koscom_mdcsrealtime_commodities_exture_v2_021.base_date.dissect(buffer, index, packet, parent)

  -- Base Time: String
  index, base_time = koscom_mdcsrealtime_commodities_exture_v2_021.base_time.dissect(buffer, index, packet, parent)

  -- Total Profit Index: Double
  index, total_profit_index = koscom_mdcsrealtime_commodities_exture_v2_021.total_profit_index.dissect(buffer, index, packet, parent)

  -- Clean Price Index Ktb: Double
  index, clean_price_index_ktb = koscom_mdcsrealtime_commodities_exture_v2_021.clean_price_index_ktb.dissect(buffer, index, packet, parent)

  -- Market Price Index Ktb: Double
  index, market_price_index_ktb = koscom_mdcsrealtime_commodities_exture_v2_021.market_price_index_ktb.dissect(buffer, index, packet, parent)

  -- Call Re-Investment Index Ktb: Double
  index, call_reinvestment_index_ktb = koscom_mdcsrealtime_commodities_exture_v2_021.call_reinvestment_index_ktb.dissect(buffer, index, packet, parent)

  -- Zero Re-Investment Index Ktb: Double
  index, zero_reinvestment_index_ktb = koscom_mdcsrealtime_commodities_exture_v2_021.zero_reinvestment_index_ktb.dissect(buffer, index, packet, parent)

  -- Futures Basis Price: Double
  index, futures_basis_price = koscom_mdcsrealtime_commodities_exture_v2_021.futures_basis_price.dissect(buffer, index, packet, parent)

  -- Duration: Double
  index, duration = koscom_mdcsrealtime_commodities_exture_v2_021.duration.dissect(buffer, index, packet, parent)

  -- Convexity: Double
  index, convexity = koscom_mdcsrealtime_commodities_exture_v2_021.convexity.dissect(buffer, index, packet, parent)

  -- Average Ytm: Double
  index, average_ytm = koscom_mdcsrealtime_commodities_exture_v2_021.average_ytm.dissect(buffer, index, packet, parent)

  -- Average Forward Ytm: Double
  index, average_forward_ytm = koscom_mdcsrealtime_commodities_exture_v2_021.average_forward_ytm.dissect(buffer, index, packet, parent)

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Bond Ktb Index Message
koscom_mdcsrealtime_commodities_exture_v2_021.bond_ktb_index_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bond_ktb_index_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_commodities_exture_v2_021.bond_ktb_index_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_commodities_exture_v2_021.bond_ktb_index_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_commodities_exture_v2_021.bond_ktb_index_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Bond Prime Index Message: Bond Prime Index intraday calculation. Reports clean and total-earnings
-- index values plus their weighted variants and average duration / convexity / yield for one Group
-- Code and Maturity Code pair.

koscom_mdcsrealtime_commodities_exture_v2_021.bond_prime_index_message = {}

-- Size: Bond Prime Index Message
koscom_mdcsrealtime_commodities_exture_v2_021.bond_prime_index_message.size =
  koscom_mdcsrealtime_commodities_exture_v2_021.calculating_date.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.calculating_time.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.group_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.maturity_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.clean_price_index_krx.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.total_earnings_index.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.clean_price_index_weight.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.total_earnings_index_weight.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.weight_of_clean_index_value_for_integrity_index_weight.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.weight_of_sum_index_value_for_integrity_index_weight.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.average_duration.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.average_convexity.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.average_yld.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.transmission_time.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.size

-- Display: Bond Prime Index Message
koscom_mdcsrealtime_commodities_exture_v2_021.bond_prime_index_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Bond Prime Index Message
koscom_mdcsrealtime_commodities_exture_v2_021.bond_prime_index_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Calculating Date: String
  index, calculating_date = koscom_mdcsrealtime_commodities_exture_v2_021.calculating_date.dissect(buffer, index, packet, parent)

  -- Calculating Time: String
  index, calculating_time = koscom_mdcsrealtime_commodities_exture_v2_021.calculating_time.dissect(buffer, index, packet, parent)

  -- Group Code: String
  index, group_code = koscom_mdcsrealtime_commodities_exture_v2_021.group_code.dissect(buffer, index, packet, parent)

  -- Maturity Code: String
  index, maturity_code = koscom_mdcsrealtime_commodities_exture_v2_021.maturity_code.dissect(buffer, index, packet, parent)

  -- Clean Price Index Krx: FLOAT128
  index, clean_price_index_krx = koscom_mdcsrealtime_commodities_exture_v2_021.clean_price_index_krx.dissect(buffer, index, packet, parent)

  -- Total Earnings Index: FLOAT128
  index, total_earnings_index = koscom_mdcsrealtime_commodities_exture_v2_021.total_earnings_index.dissect(buffer, index, packet, parent)

  -- Clean Price Index Weight: FLOAT128
  index, clean_price_index_weight = koscom_mdcsrealtime_commodities_exture_v2_021.clean_price_index_weight.dissect(buffer, index, packet, parent)

  -- Total Earnings Index Weight: FLOAT128
  index, total_earnings_index_weight = koscom_mdcsrealtime_commodities_exture_v2_021.total_earnings_index_weight.dissect(buffer, index, packet, parent)

  -- Weight Of Clean Index Value For Integrity Index Weight: FLOAT128
  index, weight_of_clean_index_value_for_integrity_index_weight = koscom_mdcsrealtime_commodities_exture_v2_021.weight_of_clean_index_value_for_integrity_index_weight.dissect(buffer, index, packet, parent)

  -- Weight Of Sum Index Value For Integrity Index Weight: FLOAT128
  index, weight_of_sum_index_value_for_integrity_index_weight = koscom_mdcsrealtime_commodities_exture_v2_021.weight_of_sum_index_value_for_integrity_index_weight.dissect(buffer, index, packet, parent)

  -- Average Duration: FLOAT128
  index, average_duration = koscom_mdcsrealtime_commodities_exture_v2_021.average_duration.dissect(buffer, index, packet, parent)

  -- Average Convexity: FLOAT128
  index, average_convexity = koscom_mdcsrealtime_commodities_exture_v2_021.average_convexity.dissect(buffer, index, packet, parent)

  -- Average Yld: FLOAT128
  index, average_yld = koscom_mdcsrealtime_commodities_exture_v2_021.average_yld.dissect(buffer, index, packet, parent)

  -- Transmission Time: String
  index, transmission_time = koscom_mdcsrealtime_commodities_exture_v2_021.transmission_time.dissect(buffer, index, packet, parent)

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Bond Prime Index Message
koscom_mdcsrealtime_commodities_exture_v2_021.bond_prime_index_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.bond_prime_index_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_commodities_exture_v2_021.bond_prime_index_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_commodities_exture_v2_021.bond_prime_index_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_commodities_exture_v2_021.bond_prime_index_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Global Index Message: Global Index real-time message. Reports the current value of a foreign
-- index referenced by KRX (e.g. Korea-Taiwan IT Premier, Korea-China Index) in the index's native
-- currency.

koscom_mdcsrealtime_commodities_exture_v2_021.global_index_message = {}

-- Size: Global Index Message
koscom_mdcsrealtime_commodities_exture_v2_021.global_index_message.size =
  koscom_mdcsrealtime_commodities_exture_v2_021.index_id.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.business_date.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.calculation_time.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.index.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.index_change_sign_against_the_previous_day.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.index_change_against_the_previous_day.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.currency_code_short.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.filler_4.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.size

-- Display: Global Index Message
koscom_mdcsrealtime_commodities_exture_v2_021.global_index_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Global Index Message
koscom_mdcsrealtime_commodities_exture_v2_021.global_index_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Index Id: String
  index, index_id = koscom_mdcsrealtime_commodities_exture_v2_021.index_id.dissect(buffer, index, packet, parent)

  -- Isin Code: String
  index, isin_code = koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.dissect(buffer, index, packet, parent)

  -- Business Date: String
  index, business_date = koscom_mdcsrealtime_commodities_exture_v2_021.business_date.dissect(buffer, index, packet, parent)

  -- Calculation Time: String
  index, calculation_time = koscom_mdcsrealtime_commodities_exture_v2_021.calculation_time.dissect(buffer, index, packet, parent)

  -- Index: Double
  index, index = koscom_mdcsrealtime_commodities_exture_v2_021.index.dissect(buffer, index, packet, parent)

  -- Index Change Sign Against The Previous Day: String
  index, index_change_sign_against_the_previous_day = koscom_mdcsrealtime_commodities_exture_v2_021.index_change_sign_against_the_previous_day.dissect(buffer, index, packet, parent)

  -- Index Change Against The Previous Day: Double
  index, index_change_against_the_previous_day = koscom_mdcsrealtime_commodities_exture_v2_021.index_change_against_the_previous_day.dissect(buffer, index, packet, parent)

  -- Currency Code Short: String
  index, currency_code_short = koscom_mdcsrealtime_commodities_exture_v2_021.currency_code_short.dissect(buffer, index, packet, parent)

  -- Filler 4: String
  if show.padding then
    index, filler_4 = koscom_mdcsrealtime_commodities_exture_v2_021.filler_4.dissect(buffer, index, packet, parent)
  else
    index = index + koscom_mdcsrealtime_commodities_exture_v2_021.filler_4.size
  end

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Global Index Message
koscom_mdcsrealtime_commodities_exture_v2_021.global_index_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.global_index_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_commodities_exture_v2_021.global_index_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_commodities_exture_v2_021.global_index_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_commodities_exture_v2_021.global_index_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Krx Estimated Index Message: Krx Estimated Index real-time message. Reports the estimated index
-- value during the pre-opening simultaneous-trading window or during regular session estimation.
-- Identical field layout to the Krx Index Message.

koscom_mdcsrealtime_commodities_exture_v2_021.krx_estimated_index_message = {}

-- Size: Krx Estimated Index Message
koscom_mdcsrealtime_commodities_exture_v2_021.krx_estimated_index_message.size =
  koscom_mdcsrealtime_commodities_exture_v2_021.index_id.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.calculation_time.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.index.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.index_change_sign_against_the_previous_day.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.index_change_against_the_previous_day.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_trading_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_trading_value_short.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.filler_4.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.size

-- Display: Krx Estimated Index Message
koscom_mdcsrealtime_commodities_exture_v2_021.krx_estimated_index_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Krx Estimated Index Message
koscom_mdcsrealtime_commodities_exture_v2_021.krx_estimated_index_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Index Id: String
  index, index_id = koscom_mdcsrealtime_commodities_exture_v2_021.index_id.dissect(buffer, index, packet, parent)

  -- Isin Code: String
  index, isin_code = koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.dissect(buffer, index, packet, parent)

  -- Calculation Time: String
  index, calculation_time = koscom_mdcsrealtime_commodities_exture_v2_021.calculation_time.dissect(buffer, index, packet, parent)

  -- Index: Double
  index, index = koscom_mdcsrealtime_commodities_exture_v2_021.index.dissect(buffer, index, packet, parent)

  -- Index Change Sign Against The Previous Day: String
  index, index_change_sign_against_the_previous_day = koscom_mdcsrealtime_commodities_exture_v2_021.index_change_sign_against_the_previous_day.dissect(buffer, index, packet, parent)

  -- Index Change Against The Previous Day: Double
  index, index_change_against_the_previous_day = koscom_mdcsrealtime_commodities_exture_v2_021.index_change_against_the_previous_day.dissect(buffer, index, packet, parent)

  -- Accumulated Trading Volume: Long
  index, accumulated_trading_volume = koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_trading_volume.dissect(buffer, index, packet, parent)

  -- Accumulated Trading Value Short: Long
  index, accumulated_trading_value_short = koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_trading_value_short.dissect(buffer, index, packet, parent)

  -- Filler 4: String
  if show.padding then
    index, filler_4 = koscom_mdcsrealtime_commodities_exture_v2_021.filler_4.dissect(buffer, index, packet, parent)
  else
    index = index + koscom_mdcsrealtime_commodities_exture_v2_021.filler_4.size
  end

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Krx Estimated Index Message
koscom_mdcsrealtime_commodities_exture_v2_021.krx_estimated_index_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.krx_estimated_index_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_commodities_exture_v2_021.krx_estimated_index_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_commodities_exture_v2_021.krx_estimated_index_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_commodities_exture_v2_021.krx_estimated_index_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Krx Index Message: Krx Index real-time message. Reports current index value, change against
-- previous day, accumulated trading volume, and accumulated trading value for one index. The Index
-- ID field identifies which index group (KRX Index Group 1/2/3, Sector A/B, Gold Spot, or Equity
-- Derivatives) this record belongs to.

koscom_mdcsrealtime_commodities_exture_v2_021.krx_index_message = {}

-- Size: Krx Index Message
koscom_mdcsrealtime_commodities_exture_v2_021.krx_index_message.size =
  koscom_mdcsrealtime_commodities_exture_v2_021.index_id.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.calculation_time.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.index.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.index_change_sign_against_the_previous_day.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.index_change_against_the_previous_day.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_trading_volume.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_trading_value_short.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.filler_4.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.size

-- Display: Krx Index Message
koscom_mdcsrealtime_commodities_exture_v2_021.krx_index_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Krx Index Message
koscom_mdcsrealtime_commodities_exture_v2_021.krx_index_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Index Id: String
  index, index_id = koscom_mdcsrealtime_commodities_exture_v2_021.index_id.dissect(buffer, index, packet, parent)

  -- Isin Code: String
  index, isin_code = koscom_mdcsrealtime_commodities_exture_v2_021.isin_code.dissect(buffer, index, packet, parent)

  -- Calculation Time: String
  index, calculation_time = koscom_mdcsrealtime_commodities_exture_v2_021.calculation_time.dissect(buffer, index, packet, parent)

  -- Index: Double
  index, index = koscom_mdcsrealtime_commodities_exture_v2_021.index.dissect(buffer, index, packet, parent)

  -- Index Change Sign Against The Previous Day: String
  index, index_change_sign_against_the_previous_day = koscom_mdcsrealtime_commodities_exture_v2_021.index_change_sign_against_the_previous_day.dissect(buffer, index, packet, parent)

  -- Index Change Against The Previous Day: Double
  index, index_change_against_the_previous_day = koscom_mdcsrealtime_commodities_exture_v2_021.index_change_against_the_previous_day.dissect(buffer, index, packet, parent)

  -- Accumulated Trading Volume: Long
  index, accumulated_trading_volume = koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_trading_volume.dissect(buffer, index, packet, parent)

  -- Accumulated Trading Value Short: Long
  index, accumulated_trading_value_short = koscom_mdcsrealtime_commodities_exture_v2_021.accumulated_trading_value_short.dissect(buffer, index, packet, parent)

  -- Filler 4: String
  if show.padding then
    index, filler_4 = koscom_mdcsrealtime_commodities_exture_v2_021.filler_4.dissect(buffer, index, packet, parent)
  else
    index = index + koscom_mdcsrealtime_commodities_exture_v2_021.filler_4.size
  end

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Krx Index Message
koscom_mdcsrealtime_commodities_exture_v2_021.krx_index_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.krx_index_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_commodities_exture_v2_021.krx_index_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_commodities_exture_v2_021.krx_index_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_commodities_exture_v2_021.krx_index_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Polling Data Message: Polling data transmitted at one-minute intervals on every market data feed.
-- Carries Current Time as a heartbeat.

koscom_mdcsrealtime_commodities_exture_v2_021.polling_data_message = {}

-- Size: Polling Data Message
koscom_mdcsrealtime_commodities_exture_v2_021.polling_data_message.size =
  koscom_mdcsrealtime_commodities_exture_v2_021.current_time.size + 
  koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.size

-- Display: Polling Data Message
koscom_mdcsrealtime_commodities_exture_v2_021.polling_data_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Polling Data Message
koscom_mdcsrealtime_commodities_exture_v2_021.polling_data_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Current Time: String
  index, current_time = koscom_mdcsrealtime_commodities_exture_v2_021.current_time.dissect(buffer, index, packet, parent)

  -- End Keyword: String
  index, end_keyword = koscom_mdcsrealtime_commodities_exture_v2_021.end_keyword.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Polling Data Message
koscom_mdcsrealtime_commodities_exture_v2_021.polling_data_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021.fields.polling_data_message, buffer(offset, 0))
    local index = koscom_mdcsrealtime_commodities_exture_v2_021.polling_data_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = koscom_mdcsrealtime_commodities_exture_v2_021.polling_data_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return koscom_mdcsrealtime_commodities_exture_v2_021.polling_data_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Payload: Branch

koscom_mdcsrealtime_commodities_exture_v2_021.payload = {}

-- Dispatch: Payload
koscom_mdcsrealtime_commodities_exture_v2_021.payload.dispatch = {
  ["I2000"] = koscom_mdcsrealtime_commodities_exture_v2_021.polling_data_message.dissect,
  ["IA000"] = koscom_mdcsrealtime_commodities_exture_v2_021.krx_index_message.dissect,
  ["IB000"] = koscom_mdcsrealtime_commodities_exture_v2_021.krx_estimated_index_message.dissect,
  ["J2000"] = koscom_mdcsrealtime_commodities_exture_v2_021.global_index_message.dissect,
  ["J4000"] = koscom_mdcsrealtime_commodities_exture_v2_021.bond_prime_index_message.dissect,
  ["K1000"] = koscom_mdcsrealtime_commodities_exture_v2_021.bond_ktb_index_message.dissect,
  ["K8000"] = koscom_mdcsrealtime_commodities_exture_v2_021.bond_ktb_index_term_structure_message.dissect,
  ["IG000"] = koscom_mdcsrealtime_commodities_exture_v2_021.bond_index_krx_message.dissect,
  ["B601G"] = koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_quote_message.dissect,
  ["A301G"] = koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_order_filled_message.dissect,
  ["G701G"] = koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_order_filled_plus_quote_message.dissect,
  ["R101G"] = koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_market_operation_ts_plus_quote_message.dissect,
  ["B201G"] = koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_snapshot_message.dissect,
  ["C401G"] = koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_negotiated_trade_message.dissect,
  ["B601E"] = koscom_mdcsrealtime_commodities_exture_v2_021.emissions_quote_message.dissect,
  ["A301E"] = koscom_mdcsrealtime_commodities_exture_v2_021.emissions_order_filled_message.dissect,
  ["G701E"] = koscom_mdcsrealtime_commodities_exture_v2_021.emissions_order_filled_plus_quote_message.dissect,
  ["R101E"] = koscom_mdcsrealtime_commodities_exture_v2_021.emissions_market_operation_ts_plus_quote_message.dissect,
  ["B201E"] = koscom_mdcsrealtime_commodities_exture_v2_021.emissions_snapshot_message.dissect,
  ["C401E"] = koscom_mdcsrealtime_commodities_exture_v2_021.emissions_negotiated_trade_message.dissect,
  ["A401E"] = koscom_mdcsrealtime_commodities_exture_v2_021.emissions_determination_of_base_price_message.dissect,
  ["AC01E"] = koscom_mdcsrealtime_commodities_exture_v2_021.emissions_auction_results_message.dissect,
  ["A001G"] = koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_batch_data_message.dissect,
  ["A001E"] = koscom_mdcsrealtime_commodities_exture_v2_021.emissions_batch_data_message.dissect,
  ["M200G"] = koscom_mdcsrealtime_commodities_exture_v2_021.external_gold_spot_closing_price_message.dissect,
  ["A701G"] = koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_market_operation_ts_message.dissect,
  ["A601G"] = koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_issue_closing_message.dissect,
  ["M401G"] = koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_market_operation_schedule_message.dissect,
  ["A701E"] = koscom_mdcsrealtime_commodities_exture_v2_021.emissions_market_operation_ts_message.dissect,
  ["A601E"] = koscom_mdcsrealtime_commodities_exture_v2_021.emissions_issue_closing_message.dissect,
  ["M401E"] = koscom_mdcsrealtime_commodities_exture_v2_021.emissions_market_operation_schedule_message.dissect,
  ["A501X"] = koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_random_end_message.dissect,
  ["A501G"] = koscom_mdcsrealtime_commodities_exture_v2_021.spot_gold_random_end_message.dissect,
}

-- Dissect: Payload
koscom_mdcsrealtime_commodities_exture_v2_021.payload.dissect = function(buffer, offset, packet, parent, tr_code)
  local dissect = koscom_mdcsrealtime_commodities_exture_v2_021.payload.dispatch[tr_code]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Packet: Koscom MDCS Exture Udp Packet

koscom_mdcsrealtime_commodities_exture_v2_021.packet = {}

-- Verify required size of Udp packet
koscom_mdcsrealtime_commodities_exture_v2_021.packet.requiredsize = function(buffer)
  return buffer:len() >= koscom_mdcsrealtime_commodities_exture_v2_021.tr_code.size
end

-- Dissect Packet
koscom_mdcsrealtime_commodities_exture_v2_021.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Packet
  local end_of_payload = buffer:len()

  while index < end_of_payload do

    -- Tr Code: String
    index, tr_code = koscom_mdcsrealtime_commodities_exture_v2_021.tr_code.dissect(buffer, index, packet, parent)

    -- Payload: Runtime Type with 32 branches
    index = koscom_mdcsrealtime_commodities_exture_v2_021.payload.dissect(buffer, index, packet, parent, tr_code)
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_koscom_mdcsrealtime_commodities_exture_v2_021.init()
end

-- Dissector for Koscom MdcsRealtime Commodities Exture 2.021
function omi_koscom_mdcsrealtime_commodities_exture_v2_021.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_koscom_mdcsrealtime_commodities_exture_v2_021.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_koscom_mdcsrealtime_commodities_exture_v2_021, buffer(), omi_koscom_mdcsrealtime_commodities_exture_v2_021.description, "("..buffer:len().." Bytes)")
  return koscom_mdcsrealtime_commodities_exture_v2_021.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Koscom MdcsRealtime Commodities Exture 2.021 (Udp)
local function omi_koscom_mdcsrealtime_commodities_exture_v2_021_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not koscom_mdcsrealtime_commodities_exture_v2_021.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_koscom_mdcsrealtime_commodities_exture_v2_021
  omi_koscom_mdcsrealtime_commodities_exture_v2_021.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Koscom MdcsRealtime Commodities Exture 2.021
omi_koscom_mdcsrealtime_commodities_exture_v2_021:register_heuristic("udp", omi_koscom_mdcsrealtime_commodities_exture_v2_021_udp_heuristic)

-- Register Koscom MdcsRealtime Commodities Exture 2.021 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_koscom_mdcsrealtime_commodities_exture_v2_021)
