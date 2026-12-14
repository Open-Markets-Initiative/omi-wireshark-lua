-----------------------------------------------------------------------
-- Hkex HkexSecurities CombinedRetrans Omd v1.48 Lua Wireshark Dissector
--
-- Protocol:
--   Organization: Hong Kong Exchanges and Clearing
--   Version: 1.48
--   Date: Thursday, December 10, 2026
--   Model: "Hkex.HkexSecurities.CombinedRetrans.Omd.v1.48"
--   Specification: HKEX_OMDC_Binary_Interface_Specifications_v1.48.pdf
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
-- Protocol Compiler technologies used to produce this file are
-- the subject of patents owned by Scaled Sources LLC.  Those patent
-- rights are retained and are not transferred by this contribution:
--   https://patents.google.com/patent/US12101388B2/en
--   https://patents.google.com/patent/US20240419416A1/en
--   https://patents.google.com/patent/US20260368281A1/en
--
-----------------------------------------------------------------------

-- Hkex HkexSecurities CombinedRetrans Omd 1.48 Protocol
local omi_hkex_hkexsecurities_combinedretrans_omd_v1_48 = Proto("Omi.Hkex.HkexSecurities.CombinedRetrans.Omd.v1.48", "Hkex HkexSecurities CombinedRetrans Omd 1.48")

-- Protocol table
local hkex_hkexsecurities_combinedretrans_omd_v1_48 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Hkex HkexSecurities CombinedRetrans Omd 1.48 Fields
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.accrued_interest = ProtoField.new("Accrued Interest", "hkex.hkexsecurities.combinedretrans.omd.v1.48.accruedinterest", ftypes.DOUBLE, nil, nil, nil, "Accrued interest of the security. 3 implied decimal places.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.aggregate_quantity = ProtoField.new("Aggregate Quantity", "hkex.hkexsecurities.combinedretrans.omd.v1.48.aggregatequantity", ftypes.UINT64, nil, nil, nil, "IEV.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.begin_seq_num = ProtoField.new("Begin Seq Num", "hkex.hkexsecurities.combinedretrans.omd.v1.48.beginseqnum", ftypes.UINT32, nil, nil, nil, "Beginning of sequence.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.bond_maturity_date = ProtoField.new("Bond Maturity Date", "hkex.hkexsecurities.combinedretrans.omd.v1.48.bondmaturitydate", ftypes.UINT32, nil, nil, nil, "Date of maturity of a bond security. YYYYMMDD.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.book_entry = ProtoField.new("Book Entry", "hkex.hkexsecurities.combinedretrans.omd.v1.48.bookentry", ftypes.STRING, nil, nil, nil, "Aggregate order book entry repeating group.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.bq_item = ProtoField.new("Bq Item", "hkex.hkexsecurities.combinedretrans.omd.v1.48.bqitem", ftypes.STRING, nil, nil, nil, "Broker queue repeating item.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.bq_more_flag = ProtoField.new("Bq More Flag", "hkex.hkexsecurities.combinedretrans.omd.v1.48.bqmoreflag", ftypes.STRING, nil, nil, nil, "Flag indicating if there are more broker numbers in the queue.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.broker_id = ProtoField.new("Broker Id", "hkex.hkexsecurities.combinedretrans.omd.v1.48.brokerid", ftypes.UINT16, nil, nil, nil, "Integer identifier uniquely identifying the Broker.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.broker_side = ProtoField.new("Broker Side", "hkex.hkexsecurities.combinedretrans.omd.v1.48.brokerside", ftypes.UINT16, nil, nil, nil, "Side of the order (PDF field \"Side\"; renamed to BQSide to disambiguate from the Bid/Offer Side used in other order-book messages).")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.buy_sell_turnover = ProtoField.new("Buy Sell Turnover", "hkex.hkexsecurities.combinedretrans.omd.v1.48.buysellturnover", ftypes.INT64, nil, nil, nil, "Sum of BuyTurnover and SellTurnover, rounded down to integer. RMB for Northbound, HKD for Southbound.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.buy_turnover = ProtoField.new("Buy Turnover", "hkex.hkexsecurities.combinedretrans.omd.v1.48.buyturnover", ftypes.INT64, nil, nil, nil, "Total turnover of Buy trades from Southbound trading, rounded down to integer. HKD for Southbound; Null for Northbound.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.call_price = ProtoField.new("Call Price", "hkex.hkexsecurities.combinedretrans.omd.v1.48.callprice", ftypes.INT32, nil, nil, nil, "Call price for CBBC. See DecimalsInCallPrice for the number of decimal places. 0 means Not available.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.call_price_composite = ProtoField.new("Call Price Composite", "hkex.hkexsecurities.combinedretrans.omd.v1.48.callpricecomposite", ftypes.STRING, nil, nil, nil, "CBBC call price scaled at runtime by DecimalsInCallPrice. 0 mantissa means Not available.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.call_put_flag = ProtoField.new("Call Put Flag", "hkex.hkexsecurities.combinedretrans.omd.v1.48.callputflag", ftypes.STRING, nil, nil, nil, "Indicator of whether the warrant or structured product is a call or put option.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.cancel_flag = ProtoField.new("Cancel Flag", "hkex.hkexsecurities.combinedretrans.omd.v1.48.cancelflag", ftypes.STRING, nil, nil, nil, "Indicator of whether previously released exchange news (identified by NewsType and NewsID) has been cancelled.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.cas_flag = ProtoField.new("Cas Flag", "hkex.hkexsecurities.combinedretrans.omd.v1.48.casflag", ftypes.STRING, nil, nil, nil, "Indicates whether Closing Auction Session (CAS) is applicable to the security.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.ccass_flag = ProtoField.new("Ccass Flag", "hkex.hkexsecurities.combinedretrans.omd.v1.48.ccassflag", ftypes.STRING, nil, nil, nil, "Indicates whether or not the security is a CCASS security.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.channel_id = ProtoField.new("Channel Id", "hkex.hkexsecurities.combinedretrans.omd.v1.48.channelid", ftypes.UINT16, nil, nil, nil, "Multicast Channel ID with which the retransmission relates.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.closing_price = ProtoField.new("Closing Price", "hkex.hkexsecurities.combinedretrans.omd.v1.48.closingprice", ftypes.DOUBLE, nil, nil, nil, "Current Day Closing Price. 3 implied decimal places.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.closing_value = ProtoField.new("Closing Value", "hkex.hkexsecurities.combinedretrans.omd.v1.48.closingvalue", ftypes.DOUBLE, nil, nil, nil, "Last value for an index. 4 implied decimal places.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.conversion_ratio = ProtoField.new("Conversion Ratio", "hkex.hkexsecurities.combinedretrans.omd.v1.48.conversionratio", ftypes.DOUBLE, nil, nil, nil, "Conversion ratio for Structured Product. 3 implied decimal places. 0 means Not available.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.cooling_off_end_time_utc = ProtoField.new("Cooling Off End Time", "hkex.hkexsecurities.combinedretrans.omd.v1.48.coolingoffendtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time when the cooling off period ends. Nanoseconds since Unix epoch UTC, precision to the nearest second.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.cooling_off_end_time = ProtoField.new("Cooling Off End Time", "hkex.hkexsecurities.combinedretrans.omd.v1.48.coolingoffendtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time when the cooling off period ends. Nanoseconds since Unix epoch UTC, precision to the nearest second.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.cooling_off_start_time_utc = ProtoField.new("Cooling Off Start Time", "hkex.hkexsecurities.combinedretrans.omd.v1.48.coolingoffstarttime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time when the cooling off period starts. Nanoseconds since Unix epoch UTC, precision to the nearest second.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.cooling_off_start_time = ProtoField.new("Cooling Off Start Time", "hkex.hkexsecurities.combinedretrans.omd.v1.48.coolingoffstarttime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time when the cooling off period starts. Nanoseconds since Unix epoch UTC, precision to the nearest second.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.coupon_rate = ProtoField.new("Coupon Rate", "hkex.hkexsecurities.combinedretrans.omd.v1.48.couponrate", ftypes.DOUBLE, nil, nil, nil, "Coupon rate of a bond security. 3 implied decimal places.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.currency_code = ProtoField.new("Currency Code", "hkex.hkexsecurities.combinedretrans.omd.v1.48.currencycode", ftypes.STRING, nil, nil, nil, "Currency code of Index Turnover. Can be blank if not defined by third party index compilers.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.currency_factor = ProtoField.new("Currency Factor", "hkex.hkexsecurities.combinedretrans.omd.v1.48.currencyfactor", ftypes.UINT16, nil, nil, nil, "Currency factor conversion. A non-zero value n means all price fields for this security should be interpreted as a value equal to the price multiplied by 10^n.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.currency_rate = ProtoField.new("Currency Rate", "hkex.hkexsecurities.combinedretrans.omd.v1.48.currencyrate", ftypes.DOUBLE, nil, nil, nil, "Rate, expressed in HKD for one foreign currency unit. 4 decimals implied.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.daily_quota_balance = ProtoField.new("Daily Quota Balance", "hkex.hkexsecurities.combinedretrans.omd.v1.48.dailyquotabalance", ftypes.INT64, nil, nil, nil, "Northbound Daily Quota Balance (DQB) value for specified Stock Connect Program. DQB in Renminbi (RMB). NULL when DQB is above/equal 30% of the daily quota; actual value when below 30%; 0 when quota is used up.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.daily_quota_balance_time_utc = ProtoField.new("Daily Quota Balance Time", "hkex.hkexsecurities.combinedretrans.omd.v1.48.dailyquotabalancetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time of DailyQuotaBalance. Nanoseconds since Unix epoch UTC, precision to the nearest second.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.daily_quota_balance_time = ProtoField.new("Daily Quota Balance Time", "hkex.hkexsecurities.combinedretrans.omd.v1.48.dailyquotabalancetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time of DailyQuotaBalance. Nanoseconds since Unix epoch UTC, precision to the nearest second.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.decimals_in_call_price = ProtoField.new("Decimals In Call Price", "hkex.hkexsecurities.combinedretrans.omd.v1.48.decimalsincallprice", ftypes.UINT8, nil, nil, nil, "Number of decimal places in CallPrice. Not applicable if CallPrice = 0.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.decimals_in_entitlement = ProtoField.new("Decimals In Entitlement", "hkex.hkexsecurities.combinedretrans.omd.v1.48.decimalsinentitlement", ftypes.UINT8, nil, nil, nil, "Number of decimal places in Entitlement. Not applicable if Entitlement = 0.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.decimals_in_face_value = ProtoField.new("Decimals In Face Value", "hkex.hkexsecurities.combinedretrans.omd.v1.48.decimalsinfacevalue", ftypes.UINT8, nil, nil, nil, "Number of decimal places in FaceValue. Not applicable if FaceValue = 0.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.delisting_date = ProtoField.new("Delisting Date", "hkex.hkexsecurities.combinedretrans.omd.v1.48.delistingdate", ftypes.UINT32, nil, nil, nil, "Date of security delisting. YYYYMMDD. Value is 0 if no date exists.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.domain_stmt_security_code = ProtoField.new("Domain Stmt Security Code", "hkex.hkexsecurities.combinedretrans.omd.v1.48.domainstmtsecuritycode", ftypes.UINT32, nil, nil, nil, "Security code of the corresponding Domain Settlement Counter. Value is 0 if the security itself is already the domain settlement counter.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.dr_status = ProtoField.new("Dr Status", "hkex.hkexsecurities.combinedretrans.omd.v1.48.drstatus", ftypes.UINT32, nil, nil, nil, "Status during site failover.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.dummy_security_flag = ProtoField.new("Dummy Security Flag", "hkex.hkexsecurities.combinedretrans.omd.v1.48.dummysecurityflag", ftypes.STRING, nil, nil, nil, "Dummy Security Flag.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.eas_value = ProtoField.new("Eas Value", "hkex.hkexsecurities.combinedretrans.omd.v1.48.easvalue", ftypes.DOUBLE, nil, nil, nil, "Estimated Average Settlement Value. 2 implied decimal places.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.efn_flag = ProtoField.new("Efn Flag", "hkex.hkexsecurities.combinedretrans.omd.v1.48.efnflag", ftypes.STRING, nil, nil, nil, "EFN Indicator (Bonds Specific Data).")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.end_date_time_utc = ProtoField.new("End Date Time", "hkex.hkexsecurities.combinedretrans.omd.v1.48.enddatetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "End time of the trading status. Nanoseconds since Unix epoch UTC, precision to the nearest second. 0 if no time is available.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.end_date_time = ProtoField.new("End Date Time", "hkex.hkexsecurities.combinedretrans.omd.v1.48.enddatetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "End time of the trading status. Nanoseconds since Unix epoch UTC, precision to the nearest second. 0 if no time is available.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.end_seq_num = ProtoField.new("End Seq Num", "hkex.hkexsecurities.combinedretrans.omd.v1.48.endseqnum", ftypes.UINT32, nil, nil, nil, "Message sequence number of last message in range to be resent.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.entitlement = ProtoField.new("Entitlement", "hkex.hkexsecurities.combinedretrans.omd.v1.48.entitlement", ftypes.INT32, nil, nil, nil, "Entitlement of the warrant. See DecimalsInEntitlement for the number of decimal places. 0 means Not available.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.entitlement_composite = ProtoField.new("Entitlement Composite", "hkex.hkexsecurities.combinedretrans.omd.v1.48.entitlementcomposite", ftypes.STRING, nil, nil, nil, "Warrant entitlement scaled at runtime by DecimalsInEntitlement. 0 mantissa means Not available.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.exception = ProtoField.new("Exception", "hkex.hkexsecurities.combinedretrans.omd.v1.48.exception", ftypes.STRING, nil, nil, nil, "Exception indicator.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.face_value = ProtoField.new("Face Value", "hkex.hkexsecurities.combinedretrans.omd.v1.48.facevalue", ftypes.UINT64, nil, nil, nil, "Face value of a bond security. See DecimalsInFaceValue for the number of decimal places. 0 means Not available.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.face_value_composite = ProtoField.new("Face Value Composite", "hkex.hkexsecurities.combinedretrans.omd.v1.48.facevaluecomposite", ftypes.STRING, nil, nil, nil, "Bond face value scaled at runtime by DecimalsInFaceValue. 0 mantissa means Not available.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.face_value_currency = ProtoField.new("Face Value Currency", "hkex.hkexsecurities.combinedretrans.omd.v1.48.facevaluecurrency", ftypes.STRING, nil, nil, nil, "Currency code of Face Value.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.filler = ProtoField.new("Filler", "hkex.hkexsecurities.combinedretrans.omd.v1.48.filler", ftypes.BYTES, nil, nil, nil, "Reserved filler byte (OMD does not use payload compression)")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.filler_1 = ProtoField.new("Filler 1", "hkex.hkexsecurities.combinedretrans.omd.v1.48.filler1", ftypes.BYTES, nil, nil, nil, "Padding.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.filler_2 = ProtoField.new("Filler 2", "hkex.hkexsecurities.combinedretrans.omd.v1.48.filler2", ftypes.BYTES, nil, nil, nil, "Padding.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.filler_3 = ProtoField.new("Filler 3", "hkex.hkexsecurities.combinedretrans.omd.v1.48.filler3", ftypes.BYTES, nil, nil, nil, "Padding.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.filler_37 = ProtoField.new("Filler 37", "hkex.hkexsecurities.combinedretrans.omd.v1.48.filler37", ftypes.BYTES, nil, nil, nil, "Padding.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.filler_4 = ProtoField.new("Filler 4", "hkex.hkexsecurities.combinedretrans.omd.v1.48.filler4", ftypes.BYTES, nil, nil, nil, "Padding.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.filler_44 = ProtoField.new("Filler 44", "hkex.hkexsecurities.combinedretrans.omd.v1.48.filler44", ftypes.BYTES, nil, nil, nil, "Padding.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.filler_62 = ProtoField.new("Filler 62", "hkex.hkexsecurities.combinedretrans.omd.v1.48.filler62", ftypes.BYTES, nil, nil, nil, "Padding.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.filler_63 = ProtoField.new("Filler 63", "hkex.hkexsecurities.combinedretrans.omd.v1.48.filler63", ftypes.BYTES, nil, nil, nil, "Padding.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.fourth_filler_1 = ProtoField.new("Fourth Filler 1", "hkex.hkexsecurities.combinedretrans.omd.v1.48.fourthfiller1", ftypes.BYTES, nil, nil, nil, "Padding.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.free_text = ProtoField.new("Free Text", "hkex.hkexsecurities.combinedretrans.omd.v1.48.freetext", ftypes.STRING, nil, nil, nil, "Free text associated to the security. When there is no free text, spaces are present instead.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.headline_ascii = ProtoField.new("Headline Ascii", "hkex.hkexsecurities.combinedretrans.omd.v1.48.headlineascii", ftypes.STRING, nil, nil, nil, "News headline. ASCII encoded if NewsType is EXN, Unicode UTF-16LE encoded if NewsType is EXC.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.headline_utf16 = ProtoField.new("Headline Utf16", "hkex.hkexsecurities.combinedretrans.omd.v1.48.headlineutf16", ftypes.BYTES, nil, nil, nil, "News headline. ASCII encoded if NewsType is EXN, Unicode UTF-16LE encoded if NewsType is EXC.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.high_price = ProtoField.new("High Price", "hkex.hkexsecurities.combinedretrans.omd.v1.48.highprice", ftypes.DOUBLE, nil, nil, nil, "Highest trade price currently performed for a security. 3 implied decimal places.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.high_value = ProtoField.new("High Value", "hkex.hkexsecurities.combinedretrans.omd.v1.48.highvalue", ftypes.DOUBLE, nil, nil, nil, "Highest value for an index. 4 implied decimal places.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.index_code = ProtoField.new("Index Code", "hkex.hkexsecurities.combinedretrans.omd.v1.48.indexcode", ftypes.STRING, nil, nil, nil, "Upstream source's index code or market information identifier.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.index_source = ProtoField.new("Index Source", "hkex.hkexsecurities.combinedretrans.omd.v1.48.indexsource", ftypes.STRING, nil, nil, nil, "Index or market information source.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.index_status = ProtoField.new("Index Status", "hkex.hkexsecurities.combinedretrans.omd.v1.48.indexstatus", ftypes.STRING, nil, nil, nil, "Index status. Can be blank if not defined by third party index compilers.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.index_time_utc = ProtoField.new("Index Time", "hkex.hkexsecurities.combinedretrans.omd.v1.48.indextime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Publisher timestamp. Nanoseconds since Unix epoch UTC, precision to the nearest second.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.index_time = ProtoField.new("Index Time", "hkex.hkexsecurities.combinedretrans.omd.v1.48.indextime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Publisher timestamp. Nanoseconds since Unix epoch UTC, precision to the nearest second.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.index_turnover = ProtoField.new("Index Turnover", "hkex.hkexsecurities.combinedretrans.omd.v1.48.indexturnover", ftypes.DOUBLE, nil, nil, nil, "Current turnover of underlying constituents. 4 implied decimal places.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.index_value = ProtoField.new("Index Value", "hkex.hkexsecurities.combinedretrans.omd.v1.48.indexvalue", ftypes.DOUBLE, nil, nil, nil, "Current value of the index. 4 implied decimal places.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.index_volume = ProtoField.new("Index Volume", "hkex.hkexsecurities.combinedretrans.omd.v1.48.indexvolume", ftypes.INT64, nil, nil, nil, "Index volume of underlying constituents. Only applicable for CSI and CES.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.instrument_type = ProtoField.new("Instrument Type", "hkex.hkexsecurities.combinedretrans.omd.v1.48.instrumenttype", ftypes.STRING, nil, nil, nil, "Instrument type of the security.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.investor_type = ProtoField.new("Investor Type", "hkex.hkexsecurities.combinedretrans.omd.v1.48.investortype", ftypes.STRING, nil, nil, nil, "Investor type of a bond security.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.isin_code = ProtoField.new("Isin Code", "hkex.hkexsecurities.combinedretrans.omd.v1.48.isincode", ftypes.STRING, nil, nil, nil, "ISIN code of the security.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.item = ProtoField.new("Item", "hkex.hkexsecurities.combinedretrans.omd.v1.48.item", ftypes.UINT16, nil, nil, nil, "Either the broker number or the number of spreads away from the best price.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.item_count = ProtoField.new("Item Count", "hkex.hkexsecurities.combinedretrans.omd.v1.48.itemcount", ftypes.UINT8, nil, nil, nil, "Number of items in the message. 0 to 40.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.last_fragment = ProtoField.new("Last Fragment", "hkex.hkexsecurities.combinedretrans.omd.v1.48.lastfragment", ftypes.STRING, nil, nil, nil, "Indicates whether this message is the last in a sequence of messages.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.last_price = ProtoField.new("Last Price", "hkex.hkexsecurities.combinedretrans.omd.v1.48.lastprice", ftypes.DOUBLE, nil, nil, nil, "Last trade price for a security. 3 implied decimal places.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.last_seq_num = ProtoField.new("Last Seq Num", "hkex.hkexsecurities.combinedretrans.omd.v1.48.lastseqnum", ftypes.UINT32, nil, nil, nil, "Sequence number with which the refresh is synchronized.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.liquidity_provider = ProtoField.new("Liquidity Provider", "hkex.hkexsecurities.combinedretrans.omd.v1.48.liquidityprovider", ftypes.STRING, nil, nil, nil, "Repeating group of liquidity providers.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.listing_date = ProtoField.new("Listing Date", "hkex.hkexsecurities.combinedretrans.omd.v1.48.listingdate", ftypes.UINT32, nil, nil, nil, "Date of security listing. YYYYMMDD. Value is 19000101 for unknown listing date.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.lot_size = ProtoField.new("Lot Size", "hkex.hkexsecurities.combinedretrans.omd.v1.48.lotsize", ftypes.UINT32, nil, nil, nil, "Board lot size for the security.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.low_price = ProtoField.new("Low Price", "hkex.hkexsecurities.combinedretrans.omd.v1.48.lowprice", ftypes.DOUBLE, nil, nil, nil, "Lowest trade price currently performed for a security. 3 implied decimal places.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.low_value = ProtoField.new("Low Value", "hkex.hkexsecurities.combinedretrans.omd.v1.48.lowvalue", ftypes.DOUBLE, nil, nil, nil, "Lowest value for an index. 4 implied decimal places.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.lower_price = ProtoField.new("Lower Price", "hkex.hkexsecurities.combinedretrans.omd.v1.48.lowerprice", ftypes.DOUBLE, nil, nil, nil, "Lower price limit of at-auction Limit sell order in POS No Cancellation and Random Matching periods, or lower price of the allowed price band in CAS. 3 implied decimal places. 0 means Not available.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.lp_broker_number = ProtoField.new("Lp Broker Number", "hkex.hkexsecurities.combinedretrans.omd.v1.48.lpbrokernumber", ftypes.UINT16, nil, nil, nil, "Broker number of the liquidity provider.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.market_code = ProtoField.new("Market Code", "hkex.hkexsecurities.combinedretrans.omd.v1.48.marketcode", ftypes.STRING, nil, nil, nil, "Market segment identifier.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.market_name = ProtoField.new("Market Name", "hkex.hkexsecurities.combinedretrans.omd.v1.48.marketname", ftypes.STRING, nil, nil, nil, "Market segment name.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.msg_count = ProtoField.new("Msg Count", "hkex.hkexsecurities.combinedretrans.omd.v1.48.msgcount", ftypes.UINT8, nil, nil, nil, "Number of messages included in the packet")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.msg_size = ProtoField.new("Msg Size", "hkex.hkexsecurities.combinedretrans.omd.v1.48.msgsize", ftypes.UINT16, nil, nil, nil, "Length of the message including this field")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.msg_type = ProtoField.new("Msg Type", "hkex.hkexsecurities.combinedretrans.omd.v1.48.msgtype", ftypes.UINT16, nil, nil, nil, "Code identifying this message type")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.net_chg_prev_day = ProtoField.new("Net Chg Prev Day", "hkex.hkexsecurities.combinedretrans.omd.v1.48.netchgprevday", ftypes.DOUBLE, nil, nil, nil, "Net change of IndexValue from the previous close, as provided in index source. 4 implied decimal places.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.net_chg_prev_day_pct = ProtoField.new("Net Chg Prev Day Pct", "hkex.hkexsecurities.combinedretrans.omd.v1.48.netchgprevdaypct", ftypes.DOUBLE, nil, nil, nil, "Percentage change of IndexValue from the previous close. 4 implied decimal places.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.new_seq_no = ProtoField.new("New Seq No", "hkex.hkexsecurities.combinedretrans.omd.v1.48.newseqno", ftypes.UINT32, nil, nil, nil, "New sequence number. Always set to 1.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.news_id = ProtoField.new("News Id", "hkex.hkexsecurities.combinedretrans.omd.v1.48.newsid", ftypes.STRING, nil, nil, nil, "Unique number for the news page within each NewsType.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.news_line_ascii = ProtoField.new("News Line Ascii", "hkex.hkexsecurities.combinedretrans.omd.v1.48.newslineascii", ftypes.STRING, nil, nil, nil, "News line. ASCII encoded if NewsType is EXN, Unicode UTF-16LE encoded if NewsType is EXC.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.news_line_item = ProtoField.new("News Line Item", "hkex.hkexsecurities.combinedretrans.omd.v1.48.newslineitem", ftypes.STRING, nil, nil, nil, "Repeating group of news lines.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.news_line_utf16 = ProtoField.new("News Line Utf16", "hkex.hkexsecurities.combinedretrans.omd.v1.48.newslineutf16", ftypes.BYTES, nil, nil, nil, "News line. ASCII encoded if NewsType is EXN, Unicode UTF-16LE encoded if NewsType is EXC.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.news_market = ProtoField.new("News Market", "hkex.hkexsecurities.combinedretrans.omd.v1.48.newsmarket", ftypes.STRING, nil, nil, nil, "Repeating group of market codes referenced by this news item.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.news_security = ProtoField.new("News Security", "hkex.hkexsecurities.combinedretrans.omd.v1.48.newssecurity", ftypes.STRING, nil, nil, nil, "Repeating group of security codes referenced by this news item.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.news_type = ProtoField.new("News Type", "hkex.hkexsecurities.combinedretrans.omd.v1.48.newstype", ftypes.STRING, nil, nil, nil, "Type of Exchange news.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.no_entries = ProtoField.new("No Entries", "hkex.hkexsecurities.combinedretrans.omd.v1.48.noentries", ftypes.UINT8, nil, nil, nil, "Number of book entries within the message.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.no_liquidity_providers = ProtoField.new("No Liquidity Providers", "hkex.hkexsecurities.combinedretrans.omd.v1.48.noliquidityproviders", ftypes.UINT16, nil, nil, nil, "Number of liquidity providers within this message. 1 to 50.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.no_market_codes = ProtoField.new("No Market Codes", "hkex.hkexsecurities.combinedretrans.omd.v1.48.nomarketcodes", ftypes.UINT16, nil, nil, nil, "Number of Market segment identifiers within this message. 0 to 4.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.no_news_lines = ProtoField.new("No News Lines", "hkex.hkexsecurities.combinedretrans.omd.v1.48.nonewslines", ftypes.UINT16, nil, nil, nil, "Number of news lines. Maximum of 10 lines per news page currently supported.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.no_security_codes = ProtoField.new("No Security Codes", "hkex.hkexsecurities.combinedretrans.omd.v1.48.nosecuritycodes", ftypes.UINT16, nil, nil, nil, "Number of security codes within this message. 0 to 200.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.no_underlying_securities = ProtoField.new("No Underlying Securities", "hkex.hkexsecurities.combinedretrans.omd.v1.48.nounderlyingsecurities", ftypes.UINT16, nil, nil, nil, "Number of underlying securities if the underlying security is defined in Security Definition (11) message. 0 for structured product of which the underlying is not a security defined in Security Definition, 1 for structured product of which the underlying is defined.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.no_warrants_per_entitlement = ProtoField.new("No Warrants Per Entitlement", "hkex.hkexsecurities.combinedretrans.omd.v1.48.nowarrantsperentitlement", ftypes.UINT32, nil, nil, nil, "Number of warrants per entitlement. Not applicable if Entitlement = 0.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.nominal_price = ProtoField.new("Nominal Price", "hkex.hkexsecurities.combinedretrans.omd.v1.48.nominalprice", ftypes.DOUBLE, nil, nil, nil, "Nominal price of a security. 3 implied decimal places. May be 0 in specific cases (e.g. no reference price).")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.number_of_orders = ProtoField.new("Number Of Orders", "hkex.hkexsecurities.combinedretrans.omd.v1.48.numberoforders", ftypes.UINT32, nil, nil, nil, "Number of orders.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.number_of_securities = ProtoField.new("Number Of Securities", "hkex.hkexsecurities.combinedretrans.omd.v1.48.numberofsecurities", ftypes.UINT32, nil, nil, nil, "Number of securities within the market segment.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.number_of_trades = ProtoField.new("Number Of Trades", "hkex.hkexsecurities.combinedretrans.omd.v1.48.numberoftrades", ftypes.UINT32, nil, nil, nil, "Total Number of Trades performed on the given instrument.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.opening_value = ProtoField.new("Opening Value", "hkex.hkexsecurities.combinedretrans.omd.v1.48.openingvalue", ftypes.DOUBLE, nil, nil, nil, "First value for an index. 4 implied decimal places.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.order_book_position = ProtoField.new("Order Book Position", "hkex.hkexsecurities.combinedretrans.omd.v1.48.orderbookposition", ftypes.INT32, nil, nil, nil, "Order rank information for the order position within the order book for each security.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.order_id = ProtoField.new("Order Id", "hkex.hkexsecurities.combinedretrans.omd.v1.48.orderid", ftypes.UINT64, nil, nil, nil, "Unique identifier for each order performed within the trading day.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.order_imbalance_direction = ProtoField.new("Order Imbalance Direction", "hkex.hkexsecurities.combinedretrans.omd.v1.48.orderimbalancedirection", ftypes.STRING, nil, nil, nil, "Indicates the imbalance direction when the matchable buy quantity and sell quantity at IEP are not equal.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.order_imbalance_quantity = ProtoField.new("Order Imbalance Quantity", "hkex.hkexsecurities.combinedretrans.omd.v1.48.orderimbalancequantity", ftypes.UINT64, nil, nil, nil, "The absolute difference between the matchable buy quantity and sell quantity at IEP. Value should be ignored if Order Imbalance Direction is space.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.order_type = ProtoField.new("Order Type", "hkex.hkexsecurities.combinedretrans.omd.v1.48.ordertype", ftypes.STRING, nil, nil, nil, "Order type.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.pkt_size = ProtoField.new("Pkt Size", "hkex.hkexsecurities.combinedretrans.omd.v1.48.pktsize", ftypes.UINT16, nil, nil, nil, "Size of the packet including this field")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.pos_flag = ProtoField.new("Pos Flag", "hkex.hkexsecurities.combinedretrans.omd.v1.48.posflag", ftypes.STRING, nil, nil, nil, "Indicates whether Pre-Opening Session (POS) is applicable to the security.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.pos_lower_limit = ProtoField.new("Pos Lower Limit", "hkex.hkexsecurities.combinedretrans.omd.v1.48.poslowerlimit", ftypes.DOUBLE, nil, nil, nil, "Lower price limit of all orders in POS Order Input period, and At-auction Limit buy order in POS No Cancellation and Random Matching periods. 3 implied decimal places. 0 means Not available.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.pos_upper_limit = ProtoField.new("Pos Upper Limit", "hkex.hkexsecurities.combinedretrans.omd.v1.48.posupperlimit", ftypes.DOUBLE, nil, nil, nil, "Upper price limit of all orders in POS Order Input period, and At-auction Limit sell order in POS No Cancellation and Random Matching periods. 3 implied decimal places. 0 means Not available.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.previous_closing_price = ProtoField.new("Previous Closing Price", "hkex.hkexsecurities.combinedretrans.omd.v1.48.previousclosingprice", ftypes.DOUBLE, nil, nil, nil, "Previous closing price of the security, or NAV published by issuer for ETF or L&I Product on the trading day before its first day listing. 3 implied decimal places.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.previous_ses_close = ProtoField.new("Previous Ses Close", "hkex.hkexsecurities.combinedretrans.omd.v1.48.previoussesclose", ftypes.DOUBLE, nil, nil, nil, "Previous session closing value (previous day for CSI, CES, S&P; previous session for HSI and TR). 4 implied decimal places.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.price = ProtoField.new("Price", "hkex.hkexsecurities.combinedretrans.omd.v1.48.price", ftypes.DOUBLE, nil, nil, nil, "Price. 3 implied decimal places.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.price_level = ProtoField.new("Price Level", "hkex.hkexsecurities.combinedretrans.omd.v1.48.pricelevel", ftypes.UINT8, nil, nil, nil, "Price level.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.product_type = ProtoField.new("Product Type", "hkex.hkexsecurities.combinedretrans.omd.v1.48.producttype", ftypes.UINT8, nil, nil, nil, "Product type of the security.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.quantity = ProtoField.new("Quantity", "hkex.hkexsecurities.combinedretrans.omd.v1.48.quantity", ftypes.UINT32, nil, nil, nil, "Number of shares.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.reference_price = ProtoField.new("Reference Price", "hkex.hkexsecurities.combinedretrans.omd.v1.48.referenceprice", ftypes.DOUBLE, nil, nil, nil, "Reference price of the security for order input in POS and CAS. 3 implied decimal places. 0 if the reference price is not available.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.release_time_utc = ProtoField.new("Release Time", "hkex.hkexsecurities.combinedretrans.omd.v1.48.releasetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Release time of the news. Nanoseconds since Unix epoch UTC, precision to the nearest second.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.release_time = ProtoField.new("Release Time", "hkex.hkexsecurities.combinedretrans.omd.v1.48.releasetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Release time of the news. Nanoseconds since Unix epoch UTC, precision to the nearest second.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.retrans_status = ProtoField.new("Retrans Status", "hkex.hkexsecurities.combinedretrans.omd.v1.48.retransstatus", ftypes.UINT8, nil, nil, nil, "Status of the Retransmission response.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.second_filler_1 = ProtoField.new("Second Filler 1", "hkex.hkexsecurities.combinedretrans.omd.v1.48.secondfiller1", ftypes.BYTES, nil, nil, nil, "Padding.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.second_filler_2 = ProtoField.new("Second Filler 2", "hkex.hkexsecurities.combinedretrans.omd.v1.48.secondfiller2", ftypes.BYTES, nil, nil, nil, "Padding.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.security_code = ProtoField.new("Security Code", "hkex.hkexsecurities.combinedretrans.omd.v1.48.securitycode", ftypes.UINT32, nil, nil, nil, "Uniquely identifies a security available for trading.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.security_name_gb = ProtoField.new("Security Name Gb", "hkex.hkexsecurities.combinedretrans.omd.v1.48.securitynamegb", ftypes.BYTES, nil, nil, nil, "Security name in Simplified Chinese using Unicode UTF-16LE encoding.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.security_name_gccs = ProtoField.new("Security Name Gccs", "hkex.hkexsecurities.combinedretrans.omd.v1.48.securitynamegccs", ftypes.BYTES, nil, nil, nil, "Security name in Traditional Chinese using Unicode UTF-16LE encoding.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.security_short_name = ProtoField.new("Security Short Name", "hkex.hkexsecurities.combinedretrans.omd.v1.48.securityshortname", ftypes.STRING, nil, nil, nil, "Security short name.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.sell_turnover = ProtoField.new("Sell Turnover", "hkex.hkexsecurities.combinedretrans.omd.v1.48.sellturnover", ftypes.INT64, nil, nil, nil, "Total turnover of Sell trades from Southbound trading, rounded down to integer. HKD for Southbound; Null for Northbound.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.send_time_utc = ProtoField.new("Send Time", "hkex.hkexsecurities.combinedretrans.omd.v1.48.sendtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Send time field — set to 0 on Tcp retrans per §3.5")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.send_time = ProtoField.new("Send Time", "hkex.hkexsecurities.combinedretrans.omd.v1.48.sendtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Send time field — set to 0 on Tcp retrans per §3.5")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.seq_num = ProtoField.new("Seq Num", "hkex.hkexsecurities.combinedretrans.omd.v1.48.seqnum", ftypes.UINT32, nil, nil, nil, "Sequence number field — set to 0 on Tcp retrans per §3.5")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.session_status = ProtoField.new("Session Status", "hkex.hkexsecurities.combinedretrans.omd.v1.48.sessionstatus", ftypes.UINT8, nil, nil, nil, "Status of the session.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.shares_traded = ProtoField.new("Shares Traded", "hkex.hkexsecurities.combinedretrans.omd.v1.48.sharestraded", ftypes.UINT64, nil, nil, nil, "Number of shares traded for a security.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.short_sell_flag = ProtoField.new("Short Sell Flag", "hkex.hkexsecurities.combinedretrans.omd.v1.48.shortsellflag", ftypes.STRING, nil, nil, nil, "Indicator for short-sell authorization.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.short_sell_shares_traded = ProtoField.new("Short Sell Shares Traded", "hkex.hkexsecurities.combinedretrans.omd.v1.48.shortsellsharestraded", ftypes.UINT32, nil, nil, nil, "Number of short-sell shares traded for a security.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.short_sell_turnover = ProtoField.new("Short Sell Turnover", "hkex.hkexsecurities.combinedretrans.omd.v1.48.shortsellturnover", ftypes.DOUBLE, nil, nil, nil, "Current short-sell turnover for a security. 3 implied decimal places.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.side = ProtoField.new("Side", "hkex.hkexsecurities.combinedretrans.omd.v1.48.side", ftypes.UINT16, nil, nil, nil, "Side of the order.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.spread_table_code = ProtoField.new("Spread Table Code", "hkex.hkexsecurities.combinedretrans.omd.v1.48.spreadtablecode", ftypes.STRING, nil, nil, nil, "Spread table code of the security.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.stamp_duty_flag = ProtoField.new("Stamp Duty Flag", "hkex.hkexsecurities.combinedretrans.omd.v1.48.stampdutyflag", ftypes.STRING, nil, nil, nil, "Indicator for stamp duty requirement.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.start_date_time_utc = ProtoField.new("Start Date Time", "hkex.hkexsecurities.combinedretrans.omd.v1.48.startdatetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Start time of the trading status. Nanoseconds since Unix epoch UTC, precision to the nearest second. 0 if no time is available.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.start_date_time = ProtoField.new("Start Date Time", "hkex.hkexsecurities.combinedretrans.omd.v1.48.startdatetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Start time of the trading status. Nanoseconds since Unix epoch UTC, precision to the nearest second. 0 if no time is available.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.stock_connect_market = ProtoField.new("Stock Connect Market", "hkex.hkexsecurities.combinedretrans.omd.v1.48.stockconnectmarket", ftypes.STRING, nil, nil, nil, "Markets connected under Stock Connect Program.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.strike_price_1 = ProtoField.new("Strike Price 1", "hkex.hkexsecurities.combinedretrans.omd.v1.48.strikeprice1", ftypes.DOUBLE, nil, nil, nil, "Strike price of the security if it has only one strike price, or Lower strike price of the security if it has lower and upper strike prices. 3 implied decimal places.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.strike_price_2 = ProtoField.new("Strike Price 2", "hkex.hkexsecurities.combinedretrans.omd.v1.48.strikeprice2", ftypes.DOUBLE, nil, nil, nil, "Upper strike price of the security if it has lower and upper strike prices. 3 implied decimal places. Value is 0 if the security has only one strike price.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.style = ProtoField.new("Style", "hkex.hkexsecurities.combinedretrans.omd.v1.48.style", ftypes.STRING, nil, nil, nil, "Style of the warrant.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.suspension_indicator = ProtoField.new("Suspension Indicator", "hkex.hkexsecurities.combinedretrans.omd.v1.48.suspensionindicator", ftypes.UINT8, nil, nil, nil, "Indicate whether the security is currently halted/suspended for trading. 'Resume' means the security is now available for trading.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.third_filler_1 = ProtoField.new("Third Filler 1", "hkex.hkexsecurities.combinedretrans.omd.v1.48.thirdfiller1", ftypes.BYTES, nil, nil, nil, "Padding.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.third_filler_2 = ProtoField.new("Third Filler 2", "hkex.hkexsecurities.combinedretrans.omd.v1.48.thirdfiller2", ftypes.BYTES, nil, nil, nil, "Padding.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.ticker_id = ProtoField.new("Ticker Id", "hkex.hkexsecurities.combinedretrans.omd.v1.48.tickerid", ftypes.UINT32, nil, nil, nil, "Unique identifier per security for each trade ticker generated. Starting from 1, incrementing by 1.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.trade_id = ProtoField.new("Trade Id", "hkex.hkexsecurities.combinedretrans.omd.v1.48.tradeid", ftypes.UINT32, nil, nil, nil, "Unique identifier per security for each trade performed within the trading system. Starting from 1, incrementing by 1. Reset for each trading day.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.trade_time_utc = ProtoField.new("Trade Time", "hkex.hkexsecurities.combinedretrans.omd.v1.48.tradetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time of trade. Nanoseconds since Unix epoch UTC. Precision to microsecond.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.trade_time = ProtoField.new("Trade Time", "hkex.hkexsecurities.combinedretrans.omd.v1.48.tradetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time of trade. Nanoseconds since Unix epoch UTC. Precision to microsecond.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.trading_direction = ProtoField.new("Trading Direction", "hkex.hkexsecurities.combinedretrans.omd.v1.48.tradingdirection", ftypes.STRING, nil, nil, nil, "Trading Direction.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.trading_ses_control_flag = ProtoField.new("Trading Ses Control Flag", "hkex.hkexsecurities.combinedretrans.omd.v1.48.tradingsescontrolflag", ftypes.STRING, nil, nil, nil, "Indicates how control of trading session and sub-session transitions are performed.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.trading_ses_status = ProtoField.new("Trading Ses Status", "hkex.hkexsecurities.combinedretrans.omd.v1.48.tradingsesstatus", ftypes.UINT8, nil, nil, nil, "Status of the current trading session.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.trading_session_sub_id = ProtoField.new("Trading Session Sub Id", "hkex.hkexsecurities.combinedretrans.omd.v1.48.tradingsessionsubid", ftypes.UINT8, nil, nil, nil, "Trading session sub-identifier.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.trd_cancel_flag = ProtoField.new("Trd Cancel Flag", "hkex.hkexsecurities.combinedretrans.omd.v1.48.trdcancelflag", ftypes.STRING, nil, nil, nil, "Indicates that a trade covered in the original Trade Ticker has been cancelled.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.trd_type = ProtoField.new("Trd Type", "hkex.hkexsecurities.combinedretrans.omd.v1.48.trdtype", ftypes.INT16, nil, nil, nil, "Public trade type.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.turnover = ProtoField.new("Turnover", "hkex.hkexsecurities.combinedretrans.omd.v1.48.turnover", ftypes.DOUBLE, nil, nil, nil, "Current turnover. 3 implied decimal places.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.type = ProtoField.new("Type", "hkex.hkexsecurities.combinedretrans.omd.v1.48.type", ftypes.STRING, nil, nil, nil, "Indicates the type of information contained in the item.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.underlying_security = ProtoField.new("Underlying Security", "hkex.hkexsecurities.combinedretrans.omd.v1.48.underlyingsecurity", ftypes.STRING, nil, nil, nil, "Repeating group of underlying security references.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.underlying_security_code = ProtoField.new("Underlying Security Code", "hkex.hkexsecurities.combinedretrans.omd.v1.48.underlyingsecuritycode", ftypes.UINT32, nil, nil, nil, "5-digit code identifying the underlying security.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.update_action = ProtoField.new("Update Action", "hkex.hkexsecurities.combinedretrans.omd.v1.48.updateaction", ftypes.UINT8, nil, nil, nil, "Type of market data update action.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.upper_price = ProtoField.new("Upper Price", "hkex.hkexsecurities.combinedretrans.omd.v1.48.upperprice", ftypes.DOUBLE, nil, nil, nil, "Upper price limit of at-auction Limit buy order in POS No Cancellation and Random Matching periods, or upper price of the allowed price band in CAS. 3 implied decimal places. 0 means Not available.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.username = ProtoField.new("Username", "hkex.hkexsecurities.combinedretrans.omd.v1.48.username", ftypes.STRING, nil, nil, nil, "Username to log on, padded with binary null characters.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.vcm_flag = ProtoField.new("Vcm Flag", "hkex.hkexsecurities.combinedretrans.omd.v1.48.vcmflag", ftypes.STRING, nil, nil, nil, "Indicates whether Volatility Control Mechanism (VCM) is applicable to the security.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.vcm_lower_price = ProtoField.new("Vcm Lower Price", "hkex.hkexsecurities.combinedretrans.omd.v1.48.vcmlowerprice", ftypes.DOUBLE, nil, nil, nil, "Lower price in the price band allowed during the cooling off period. 3 implied decimal places.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.vcm_reference_price = ProtoField.new("Vcm Reference Price", "hkex.hkexsecurities.combinedretrans.omd.v1.48.vcmreferenceprice", ftypes.DOUBLE, nil, nil, nil, "Reference Price for the cooling off period. 3 implied decimal places.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.vcm_upper_price = ProtoField.new("Vcm Upper Price", "hkex.hkexsecurities.combinedretrans.omd.v1.48.vcmupperprice", ftypes.DOUBLE, nil, nil, nil, "Upper price in the price band allowed during the cooling off period. 3 implied decimal places.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.vwap = ProtoField.new("Vwap", "hkex.hkexsecurities.combinedretrans.omd.v1.48.vwap", ftypes.DOUBLE, nil, nil, nil, "Volume-Weighted Average Price. 3 implied decimal places.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.warrant_maturity_date = ProtoField.new("Warrant Maturity Date", "hkex.hkexsecurities.combinedretrans.omd.v1.48.warrantmaturitydate", ftypes.UINT32, nil, nil, nil, "Date of maturity of a bond security. YYYYMMDD.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.warrant_type = ProtoField.new("Warrant Type", "hkex.hkexsecurities.combinedretrans.omd.v1.48.warranttype", ftypes.STRING, nil, nil, nil, "Warrant type of the warrant.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.yield = ProtoField.new("Yield", "hkex.hkexsecurities.combinedretrans.omd.v1.48.yield", ftypes.DOUBLE, nil, nil, nil, "Current yield of the bond security based on its coupon rate and nominal price. 3 implied decimal places. 0 means Not available.")

-- Hkex HkexSecurities CombinedRetrans Omd 1.48 Framing
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.message = ProtoField.new("Message", "hkex.hkexsecurities.combinedretrans.omd.v1.48.message", ftypes.STRING)
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.msg_header = ProtoField.new("Msg Header", "hkex.hkexsecurities.combinedretrans.omd.v1.48.msgheader", ftypes.STRING, nil, nil, nil, "Omd message header")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.packet = ProtoField.new("Packet", "hkex.hkexsecurities.combinedretrans.omd.v1.48.packet", ftypes.STRING, nil, nil, nil, "Omd Tcp Packet")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.packet_header = ProtoField.new("Packet Header", "hkex.hkexsecurities.combinedretrans.omd.v1.48.packetheader", ftypes.STRING, nil, nil, nil, "Omd packet header (byte-identical to the Udp form; SeqNum and SendTime set to 0 on Tcp per §3.5)")

-- Hkex HkexSecurities CombinedRetrans 1.48 Application Messages
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.add_odd_lot_order_message = ProtoField.new("Add Odd Lot Order Message", "hkex.hkexsecurities.combinedretrans.omd.v1.48.addoddlotordermessage", ftypes.STRING, nil, nil, nil, "The Add Odd Lot Order message is generated when a new odd lot order is inserted into the order book.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.add_order_message = ProtoField.new("Add Order Message", "hkex.hkexsecurities.combinedretrans.omd.v1.48.addordermessage", ftypes.STRING, nil, nil, nil, "The Add Order message is generated when a new order is inserted into the order book. The OrderId is unique per security but will not increment consecutively. Note for Securities instruments the OrderBookPosition is always set to zero.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.aggregate_order_book_update_message = ProtoField.new("Aggregate Order Book Update Message", "hkex.hkexsecurities.combinedretrans.omd.v1.48.aggregateorderbookupdatemessage", ftypes.STRING, nil, nil, nil, "The Aggregate Order Book Update message is sent whenever there is an orderbook change. Applies to Board Lots only.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.broker_queue_message = ProtoField.new("Broker Queue Message", "hkex.hkexsecurities.combinedretrans.omd.v1.48.brokerqueuemessage", ftypes.STRING, nil, nil, nil, "The Broker Queue message contains the priority list of the (max) top 40 broker IDs for a given side, and is generated whenever any of the entries in the list are modified. Entries are ordered according to distance away from the best price. Spread level entries are marked with Type set to 'S'.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.closing_price_message = ProtoField.new("Closing Price Message", "hkex.hkexsecurities.combinedretrans.omd.v1.48.closingpricemessage", ftypes.STRING, nil, nil, nil, "The Closing Price message is generated near the end of the business day for each security. If the closing price is not available, ClosingPrice is set to 0. NumberOfTrades is not populated for SS (OMD Securities Standard) clients.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.currency_rate_message = ProtoField.new("Currency Rate Message", "hkex.hkexsecurities.combinedretrans.omd.v1.48.currencyratemessage", ftypes.STRING, nil, nil, nil, "The Currency Rate message provides the foreign exchange conversion rates between various foreign currencies and the Hong Kong dollar.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.delete_odd_lot_order_message = ProtoField.new("Delete Odd Lot Order Message", "hkex.hkexsecurities.combinedretrans.omd.v1.48.deleteoddlotordermessage", ftypes.STRING, nil, nil, nil, "The Delete Odd Lot Order message is generated when an existing odd lot order identified by the OrderId is deleted.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.delete_order_message = ProtoField.new("Delete Order Message", "hkex.hkexsecurities.combinedretrans.omd.v1.48.deleteordermessage", ftypes.STRING, nil, nil, nil, "The Delete Order message is generated when an existing order identified by the OrderId is deleted.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.disaster_recovery_signal_message = ProtoField.new("Disaster Recovery Signal Message", "hkex.hkexsecurities.combinedretrans.omd.v1.48.disasterrecoverysignalmessage", ftypes.STRING, nil, nil, nil, "The Disaster Recovery (DR) Signal message is sent on a dedicated multicast channel whenever a site failover scenario is triggered.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.index_data_message = ProtoField.new("Index Data Message", "hkex.hkexsecurities.combinedretrans.omd.v1.48.indexdatamessage", ftypes.STRING, nil, nil, nil, "The Index Data message contains all the real-time data for a given index. Fields may be populated with null values to indicate when an update is not provided.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.index_definition_message = ProtoField.new("Index Definition Message", "hkex.hkexsecurities.combinedretrans.omd.v1.48.indexdefinitionmessage", ftypes.STRING, nil, nil, nil, "The Index Definition message contains the static referential data for the given index and is generated at the start of the business day. May be re-disseminated during trading hours.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.indicative_equilibrium_price_message = ProtoField.new("Indicative Equilibrium Price Message", "hkex.hkexsecurities.combinedretrans.omd.v1.48.indicativeequilibriumpricemessage", ftypes.STRING, nil, nil, nil, "The Indicative Equilibrium Price (IEP) message is generated whenever there is change of the IEP or Indicative Equilibrium Volume (IEV) during Pre-Opening Session (POS) or Closing Auction Session (CAS). The IEP is 0 when IEP does not exist.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.liquidity_provider_message = ProtoField.new("Liquidity Provider Message", "hkex.hkexsecurities.combinedretrans.omd.v1.48.liquidityprovidermessage", ftypes.STRING, nil, nil, nil, "The Liquidity Provider message is generated at the start of the business day for securities that have at least one liquidity provider.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.logon_message = ProtoField.new("Logon Message", "hkex.hkexsecurities.combinedretrans.omd.v1.48.logonmessage", ftypes.STRING, nil, nil, nil, "The Logon message enables client authentication. Not required for multicast channels; only used for retransmission requests.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.logon_response_message = ProtoField.new("Logon Response Message", "hkex.hkexsecurities.combinedretrans.omd.v1.48.logonresponsemessage", ftypes.STRING, nil, nil, nil, "Response to a Logon request indicating session status.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.market_definition_message = ProtoField.new("Market Definition Message", "hkex.hkexsecurities.combinedretrans.omd.v1.48.marketdefinitionmessage", ftypes.STRING, nil, nil, nil, "The Market Definition message is generated at the start of the business day for each market segment.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.market_turnover_message = ProtoField.new("Market Turnover Message", "hkex.hkexsecurities.combinedretrans.omd.v1.48.marketturnovermessage", ftypes.STRING, nil, nil, nil, "The Market Turnover message contains the total turnover (excluding overseas trades) for all securities on a given market segment for a given trading currency. When CurrencyCode is blank, the turnover represents the total for all trading currencies, expressed in HKD. Updates disseminated around every 2 seconds during trading hours.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.modify_order_message = ProtoField.new("Modify Order Message", "hkex.hkexsecurities.combinedretrans.omd.v1.48.modifyordermessage", ftypes.STRING, nil, nil, nil, "The Modify Order message is generated when an existing order identified by the OrderId is modified. The only attribute that can be modified is the quantity. Note for Securities instruments the OrderBookPosition is always set to zero.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.news_message = ProtoField.new("News Message", "hkex.hkexsecurities.combinedretrans.omd.v1.48.newsmessage", ftypes.STRING, nil, nil, nil, "The News message is generated whenever a news update occurs. The message indicates which markets and/or securities the news applies to. If NoMarketCode and NoSecurityCodes are both zero, the news applies to all markets. News may be fragmented across multiple consecutive messages; LastFragment is 'Y' in the message with the last fragment. Headline is only carried in the first message and blanked from the second message onwards.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.nominal_price_message = ProtoField.new("Nominal Price Message", "hkex.hkexsecurities.combinedretrans.omd.v1.48.nominalpricemessage", ftypes.STRING, nil, nil, nil, "The Nominal message may be generated when an order is added, deleted or modified in a book or when trade or trade cancel is performed. Before the first Nominal Price message, the nominal price should be the same as the previous closing price provided in Security Definition (11).")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.order_imbalance_message = ProtoField.new("Order Imbalance Message", "hkex.hkexsecurities.combinedretrans.omd.v1.48.orderimbalancemessage", ftypes.STRING, nil, nil, nil, "The Order Imbalance message provides order imbalance information at the Indicative Equilibrium Price (IEP) during the Pre-Opening Session (POS) and Closing Auction Session (CAS).")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.reference_price_message = ProtoField.new("Reference Price Message", "hkex.hkexsecurities.combinedretrans.omd.v1.48.referencepricemessage", ftypes.STRING, nil, nil, nil, "Reference price, lower and upper price limits for order input during an applicable auction session (POS or CAS). Sent again when there is any change.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.refresh_complete_message = ProtoField.new("Refresh Complete Message", "hkex.hkexsecurities.combinedretrans.omd.v1.48.refreshcompletemessage", ftypes.STRING, nil, nil, nil, "This message is published to mark the end of a refresh.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.retransmission_request_message = ProtoField.new("Retransmission Request Message", "hkex.hkexsecurities.combinedretrans.omd.v1.48.retransmissionrequestmessage", ftypes.STRING, nil, nil, nil, "Client-initiated request to retransmit a range of messages from a specific multicast channel.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.retransmission_response_message = ProtoField.new("Retransmission Response Message", "hkex.hkexsecurities.combinedretrans.omd.v1.48.retransmissionresponsemessage", ftypes.STRING, nil, nil, nil, "Server response to a Retransmission Request indicating whether the range can be resent.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.security_definition_message = ProtoField.new("Security Definition Message", "hkex.hkexsecurities.combinedretrans.omd.v1.48.securitydefinitionmessage", ftypes.STRING, nil, nil, nil, "The Security Definition message contains all the reference data for a security. Security Definition messages may be received intraday (for example the FreeText field may be updated during the day).")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.security_status_message = ProtoField.new("Security Status Message", "hkex.hkexsecurities.combinedretrans.omd.v1.48.securitystatusmessage", ftypes.STRING, nil, nil, nil, "The Security Status message is generated at the start of the business day if the security is not available for trading, and whenever a security state changes.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.sequence_reset_message = ProtoField.new("Sequence Reset Message", "hkex.hkexsecurities.combinedretrans.omd.v1.48.sequenceresetmessage", ftypes.STRING, nil, nil, nil, "The Sequence Reset message is sent on each multicast channel at start of day. It may also be sent when there is a need for the rectification of stock reference data before market open.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.statistics_message = ProtoField.new("Statistics Message", "hkex.hkexsecurities.combinedretrans.omd.v1.48.statisticsmessage", ftypes.STRING, nil, nil, nil, "The Statistics message provides statistics including volume-weighted average price and turnover. Generated (excluding overseas trades) once after CTS/auction match, manual trade, odd lot trade, or trade cancel. VWAP is not populated for SS (OMD Securities Standard) clients.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.stock_connect_daily_quota_balance_message = ProtoField.new("Stock Connect Daily Quota Balance Message", "hkex.hkexsecurities.combinedretrans.omd.v1.48.stockconnectdailyquotabalancemessage", ftypes.STRING, nil, nil, nil, "Provides updates on the Northbound Daily Quota Balance (DQB) for Shanghai-Hong Kong Stock Connect and Shenzhen-Hong Kong Stock Connect separately. Updates disseminated around every 5 seconds during trading hours.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.stock_connect_market_turnover_message = ProtoField.new("Stock Connect Market Turnover Message", "hkex.hkexsecurities.combinedretrans.omd.v1.48.stockconnectmarketturnovermessage", ftypes.STRING, nil, nil, nil, "Provides aggregate turnover under Shanghai-Hong Kong and Shenzhen-Hong Kong Stock Connect programs. Aggregate turnover provided separately for Northbound and Southbound trading. For Northbound, Buy+Sell Turnover only provided after market close (typically by 16:00). For Southbound, updates disseminated around every minute during trading hours.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.trade_cancel_message = ProtoField.new("Trade Cancel Message", "hkex.hkexsecurities.combinedretrans.omd.v1.48.tradecancelmessage", ftypes.STRING, nil, nil, nil, "The Trade Cancel message is generated when a trade has been cancelled.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.trade_message = ProtoField.new("Trade Message", "hkex.hkexsecurities.combinedretrans.omd.v1.48.trademessage", ftypes.STRING, nil, nil, nil, "The Trade message is generated each time a trade has been performed.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.trade_ticker_message = ProtoField.new("Trade Ticker Message", "hkex.hkexsecurities.combinedretrans.omd.v1.48.tradetickermessage", ftypes.STRING, nil, nil, nil, "The Trade Ticker is an aggregation of several trades into one message, combining quantities of subsequent trades made on a given instrument at a given fixed price.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.trading_session_status_message = ProtoField.new("Trading Session Status Message", "hkex.hkexsecurities.combinedretrans.omd.v1.48.tradingsessionstatusmessage", ftypes.STRING, nil, nil, nil, "The Trading Session Status provides information on the status of a market segment. It is sent whenever there is change of trading session. This message may be sent on a separate multicast channel from order and trade data and therefore may not be synchronized.")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.vcm_trigger_message = ProtoField.new("Vcm Trigger Message", "hkex.hkexsecurities.combinedretrans.omd.v1.48.vcmtriggermessage", ftypes.STRING, nil, nil, nil, "The VCM Trigger message is generated whenever a cooling off period is triggered by Volatility Control Mechanism (VCM).")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.yield_message = ProtoField.new("Yield Message", "hkex.hkexsecurities.combinedretrans.omd.v1.48.yieldmessage", ftypes.STRING, nil, nil, nil, "The Yield message is generated for bond securities when their yield percentage changes.")

-- Hkex HkexSecurities CombinedRetrans Omd 1.48 Generated Fields
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.book_entry_index = ProtoField.new("Book Entry Index", "hkex.hkexsecurities.combinedretrans.omd.v1.48.bookentryindex", ftypes.UINT16)
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.bq_item_index = ProtoField.new("Bq Item Index", "hkex.hkexsecurities.combinedretrans.omd.v1.48.bqitemindex", ftypes.UINT16)
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.liquidity_provider_index = ProtoField.new("Liquidity Provider Index", "hkex.hkexsecurities.combinedretrans.omd.v1.48.liquidityproviderindex", ftypes.UINT16)
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.message_index = ProtoField.new("Message Index", "hkex.hkexsecurities.combinedretrans.omd.v1.48.messageindex", ftypes.UINT16)
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.news_line_item_index = ProtoField.new("News Line Item Index", "hkex.hkexsecurities.combinedretrans.omd.v1.48.newslineitemindex", ftypes.UINT16)
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.news_market_index = ProtoField.new("News Market Index", "hkex.hkexsecurities.combinedretrans.omd.v1.48.newsmarketindex", ftypes.UINT16)
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.news_security_index = ProtoField.new("News Security Index", "hkex.hkexsecurities.combinedretrans.omd.v1.48.newssecurityindex", ftypes.UINT16)
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.underlying_security_index = ProtoField.new("Underlying Security Index", "hkex.hkexsecurities.combinedretrans.omd.v1.48.underlyingsecurityindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.experts.undecoded = ProtoExpert.new("hkex.hkexsecurities.combinedretrans.omd.v1.48.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.experts.trailing_bytes = ProtoExpert.new("hkex.hkexsecurities.combinedretrans.omd.v1.48.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.experts.pkt_size_too_small = ProtoExpert.new("hkex.hkexsecurities.combinedretrans.omd.v1.48.pktsizetoosmall", "Pkt Size too small to reach the end of its Packet Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Hkex HkexSecurities CombinedRetrans Omd 1.48 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
hkex_hkexsecurities_combinedretrans_omd_v1_48.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Hkex HkexSecurities CombinedRetrans Omd 1.48 Element Dissection Options
show.application_messages = true
show.repeating_groups = true
show.structs = true
show.headers = true
show.padding = false
show.indexes = true

-- Register Hkex HkexSecurities CombinedRetrans Omd 1.48 Show Options
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.prefs.show_application_messages then
    show.application_messages = omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.prefs.show_application_messages
  end
  if show.headers ~= omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.prefs.show_headers then
    show.headers = omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.prefs.show_headers
  end
  if show.padding ~= omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.prefs.show_padding then
    show.padding = omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.prefs.show_padding
  end
  if show.repeating_groups ~= omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.prefs.show_repeating_groups then
    show.repeating_groups = omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.prefs.show_repeating_groups
  end
  if show.structs ~= omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.prefs.show_structs then
    show.structs = omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.prefs.show_structs
  end
  if show.indexes ~= omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.prefs.show_indexes then
    show.indexes = omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.prefs.show_indexes
  end
  if hkex_hkexsecurities_combinedretrans_omd_v1_48.timestamp_format ~= omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.prefs.timestamp_format then
    hkex_hkexsecurities_combinedretrans_omd_v1_48.timestamp_format = omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.prefs.timestamp_format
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


-- Mark a sized group whose fields read past its end; raise any other failure as it was
local function undecoded(failure, parent, expert, text)
  if not string.find(tostring(failure), "Range is out of bounds", 1, true) then
    error(failure, 0)
  end

  parent:add_proto_expert_info(expert, text)
end
-----------------------------------------------------------------------
-- Hkex HkexSecurities CombinedRetrans Omd 1.48 Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Accrued Interest: Accrued interest of the security. 3 implied decimal places.

hkex_hkexsecurities_combinedretrans_omd_v1_48.accrued_interest = {}

-- Size: Accrued Interest
hkex_hkexsecurities_combinedretrans_omd_v1_48.accrued_interest.size = 4

-- Parse: Accrued Interest
hkex_hkexsecurities_combinedretrans_omd_v1_48.accrued_interest.parse = TvbRange.le_uint

-- Display: Accrued Interest
hkex_hkexsecurities_combinedretrans_omd_v1_48.accrued_interest.display = function(value)
  return "Accrued Interest: "..value
end

-- Translate: Accrued Interest
hkex_hkexsecurities_combinedretrans_omd_v1_48.accrued_interest.translate = function(raw)
  return raw/1000
end

-- Dissect: Accrued Interest
hkex_hkexsecurities_combinedretrans_omd_v1_48.accrued_interest.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.accrued_interest.size
  local range = buffer(offset, length)
  local raw = hkex_hkexsecurities_combinedretrans_omd_v1_48.accrued_interest.parse(range)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.accrued_interest.translate(raw)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.accrued_interest.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.accrued_interest, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Aggregate Quantity: IEV.

hkex_hkexsecurities_combinedretrans_omd_v1_48.aggregate_quantity = {}

-- Size: Aggregate Quantity
hkex_hkexsecurities_combinedretrans_omd_v1_48.aggregate_quantity.size = 8

-- Parse: Aggregate Quantity
hkex_hkexsecurities_combinedretrans_omd_v1_48.aggregate_quantity.parse = TvbRange.le_uint64

-- Display: Aggregate Quantity
hkex_hkexsecurities_combinedretrans_omd_v1_48.aggregate_quantity.display = function(value)
  return "Aggregate Quantity: "..value
end

-- Dissect: Aggregate Quantity
hkex_hkexsecurities_combinedretrans_omd_v1_48.aggregate_quantity.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.aggregate_quantity.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.aggregate_quantity.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.aggregate_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.aggregate_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Begin Seq Num: Beginning of sequence.

hkex_hkexsecurities_combinedretrans_omd_v1_48.begin_seq_num = {}

-- Size: Begin Seq Num
hkex_hkexsecurities_combinedretrans_omd_v1_48.begin_seq_num.size = 4

-- Parse: Begin Seq Num
hkex_hkexsecurities_combinedretrans_omd_v1_48.begin_seq_num.parse = TvbRange.le_uint

-- Display: Begin Seq Num
hkex_hkexsecurities_combinedretrans_omd_v1_48.begin_seq_num.display = function(value)
  return "Begin Seq Num: "..value
end

-- Dissect: Begin Seq Num
hkex_hkexsecurities_combinedretrans_omd_v1_48.begin_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.begin_seq_num.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.begin_seq_num.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.begin_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.begin_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bond Maturity Date: Date of maturity of a bond security. YYYYMMDD.

hkex_hkexsecurities_combinedretrans_omd_v1_48.bond_maturity_date = {}

-- Size: Bond Maturity Date
hkex_hkexsecurities_combinedretrans_omd_v1_48.bond_maturity_date.size = 4

-- Parse: Bond Maturity Date
hkex_hkexsecurities_combinedretrans_omd_v1_48.bond_maturity_date.parse = TvbRange.le_uint

-- Display: Bond Maturity Date
hkex_hkexsecurities_combinedretrans_omd_v1_48.bond_maturity_date.display = function(value)
  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Bond Maturity Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Bond Maturity Date
hkex_hkexsecurities_combinedretrans_omd_v1_48.bond_maturity_date.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.bond_maturity_date.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.bond_maturity_date.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.bond_maturity_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.bond_maturity_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bq More Flag: Flag indicating if there are more broker numbers in the queue.

hkex_hkexsecurities_combinedretrans_omd_v1_48.bq_more_flag = {}

-- Size: Bq More Flag
hkex_hkexsecurities_combinedretrans_omd_v1_48.bq_more_flag.size = 1

-- Parse: Bq More Flag
hkex_hkexsecurities_combinedretrans_omd_v1_48.bq_more_flag.parse = TvbRange.string

-- Display: Bq More Flag
hkex_hkexsecurities_combinedretrans_omd_v1_48.bq_more_flag.labels = {
  ["Y"] = "Bq More Flag: More Broker Numbers Exist In The Queue (Y)",
  ["N"] = "Bq More Flag: No More Exist (N)",
}

hkex_hkexsecurities_combinedretrans_omd_v1_48.bq_more_flag.display = function(value)
  return hkex_hkexsecurities_combinedretrans_omd_v1_48.bq_more_flag.labels[value] or "Bq More Flag: Unknown("..value..")"
end

-- Dissect: Bq More Flag
hkex_hkexsecurities_combinedretrans_omd_v1_48.bq_more_flag.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.bq_more_flag.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.bq_more_flag.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.bq_more_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.bq_more_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Broker Id: Integer identifier uniquely identifying the Broker.

hkex_hkexsecurities_combinedretrans_omd_v1_48.broker_id = {}

-- Size: Broker Id
hkex_hkexsecurities_combinedretrans_omd_v1_48.broker_id.size = 2

-- Parse: Broker Id
hkex_hkexsecurities_combinedretrans_omd_v1_48.broker_id.parse = TvbRange.le_uint

-- Display: Broker Id
hkex_hkexsecurities_combinedretrans_omd_v1_48.broker_id.display = function(value)
  return "Broker Id: "..value
end

-- Dissect: Broker Id
hkex_hkexsecurities_combinedretrans_omd_v1_48.broker_id.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.broker_id.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.broker_id.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.broker_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.broker_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Broker Side: Side of the order (PDF field "Side"; renamed to BQSide to disambiguate from the
-- Bid/Offer Side used in other order-book messages).

hkex_hkexsecurities_combinedretrans_omd_v1_48.broker_side = {}

-- Size: Broker Side
hkex_hkexsecurities_combinedretrans_omd_v1_48.broker_side.size = 2

-- Parse: Broker Side
hkex_hkexsecurities_combinedretrans_omd_v1_48.broker_side.parse = TvbRange.le_uint

-- Display: Broker Side
hkex_hkexsecurities_combinedretrans_omd_v1_48.broker_side.labels = {
  [1] = "Broker Side: Buy (1)",
  [2] = "Broker Side: Sell (2)",
}

hkex_hkexsecurities_combinedretrans_omd_v1_48.broker_side.display = function(value)
  return hkex_hkexsecurities_combinedretrans_omd_v1_48.broker_side.labels[value] or "Broker Side: Unknown("..value..")"
end

-- Dissect: Broker Side
hkex_hkexsecurities_combinedretrans_omd_v1_48.broker_side.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.broker_side.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.broker_side.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.broker_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.broker_side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Buy Sell Turnover: Sum of BuyTurnover and SellTurnover, rounded down to integer. RMB for
-- Northbound, HKD for Southbound.

hkex_hkexsecurities_combinedretrans_omd_v1_48.buy_sell_turnover = {}

-- Size: Buy Sell Turnover
hkex_hkexsecurities_combinedretrans_omd_v1_48.buy_sell_turnover.size = 8

-- Parse: Buy Sell Turnover
hkex_hkexsecurities_combinedretrans_omd_v1_48.buy_sell_turnover.parse = TvbRange.le_int64

-- Display: Buy Sell Turnover
hkex_hkexsecurities_combinedretrans_omd_v1_48.buy_sell_turnover.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Buy Sell Turnover: No Value"
  end

  return "Buy Sell Turnover: "..value
end

-- Dissect: Buy Sell Turnover
hkex_hkexsecurities_combinedretrans_omd_v1_48.buy_sell_turnover.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.buy_sell_turnover.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.buy_sell_turnover.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.buy_sell_turnover.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.buy_sell_turnover, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Buy Turnover: Total turnover of Buy trades from Southbound trading, rounded down to integer. HKD
-- for Southbound; Null for Northbound.

hkex_hkexsecurities_combinedretrans_omd_v1_48.buy_turnover = {}

-- Size: Buy Turnover
hkex_hkexsecurities_combinedretrans_omd_v1_48.buy_turnover.size = 8

-- Parse: Buy Turnover
hkex_hkexsecurities_combinedretrans_omd_v1_48.buy_turnover.parse = TvbRange.le_int64

-- Display: Buy Turnover
hkex_hkexsecurities_combinedretrans_omd_v1_48.buy_turnover.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Buy Turnover: No Value"
  end

  return "Buy Turnover: "..value
end

-- Dissect: Buy Turnover
hkex_hkexsecurities_combinedretrans_omd_v1_48.buy_turnover.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.buy_turnover.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.buy_turnover.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.buy_turnover.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.buy_turnover, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Call Price: Call price for CBBC. See DecimalsInCallPrice for the number of decimal places. 0
-- means Not available.

hkex_hkexsecurities_combinedretrans_omd_v1_48.call_price = {}

-- Size: Call Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.call_price.size = 4

-- Parse: Call Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.call_price.parse = TvbRange.le_int

-- Display: Call Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.call_price.display = function(value)
  return "Call Price: "..value
end

-- Dissect: Call Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.call_price.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.call_price.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.call_price.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.call_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.call_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Call Put Flag: Indicator of whether the warrant or structured product is a call or put option.

hkex_hkexsecurities_combinedretrans_omd_v1_48.call_put_flag = {}

-- Size: Call Put Flag
hkex_hkexsecurities_combinedretrans_omd_v1_48.call_put_flag.size = 1

-- Parse: Call Put Flag
hkex_hkexsecurities_combinedretrans_omd_v1_48.call_put_flag.parse = TvbRange.string

-- Display: Call Put Flag
hkex_hkexsecurities_combinedretrans_omd_v1_48.call_put_flag.labels = {
  ["C"] = "Call Put Flag: Call Or Bull (C)",
  ["P"] = "Call Put Flag: Put Or Bear Range (P)",
  ["O"] = "Call Put Flag: Others (O)",
}

hkex_hkexsecurities_combinedretrans_omd_v1_48.call_put_flag.display = function(value)
  return hkex_hkexsecurities_combinedretrans_omd_v1_48.call_put_flag.labels[value] or "Call Put Flag: Unknown("..value..")"
end

-- Dissect: Call Put Flag
hkex_hkexsecurities_combinedretrans_omd_v1_48.call_put_flag.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.call_put_flag.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.call_put_flag.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.call_put_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.call_put_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cancel Flag: Indicator of whether previously released exchange news (identified by NewsType and
-- NewsID) has been cancelled.

hkex_hkexsecurities_combinedretrans_omd_v1_48.cancel_flag = {}

-- Size: Cancel Flag
hkex_hkexsecurities_combinedretrans_omd_v1_48.cancel_flag.size = 1

-- Parse: Cancel Flag
hkex_hkexsecurities_combinedretrans_omd_v1_48.cancel_flag.parse = TvbRange.string

-- Display: Cancel Flag
hkex_hkexsecurities_combinedretrans_omd_v1_48.cancel_flag.labels = {
  ["Y"] = "Cancel Flag: Cancelled (Y)",
  ["N"] = "Cancel Flag: Not Cancelled (N)",
}

hkex_hkexsecurities_combinedretrans_omd_v1_48.cancel_flag.display = function(value)
  return hkex_hkexsecurities_combinedretrans_omd_v1_48.cancel_flag.labels[value] or "Cancel Flag: Unknown("..value..")"
end

-- Dissect: Cancel Flag
hkex_hkexsecurities_combinedretrans_omd_v1_48.cancel_flag.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.cancel_flag.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.cancel_flag.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.cancel_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.cancel_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cas Flag: Indicates whether Closing Auction Session (CAS) is applicable to the security.

hkex_hkexsecurities_combinedretrans_omd_v1_48.cas_flag = {}

-- Size: Cas Flag
hkex_hkexsecurities_combinedretrans_omd_v1_48.cas_flag.size = 1

-- Parse: Cas Flag
hkex_hkexsecurities_combinedretrans_omd_v1_48.cas_flag.parse = TvbRange.string

-- Display: Cas Flag
hkex_hkexsecurities_combinedretrans_omd_v1_48.cas_flag.labels = {
  ["Y"] = "Cas Flag: Cas Applicable (Y)",
  ["N"] = "Cas Flag: Cas Not Applicable (N)",
}

hkex_hkexsecurities_combinedretrans_omd_v1_48.cas_flag.display = function(value)
  return hkex_hkexsecurities_combinedretrans_omd_v1_48.cas_flag.labels[value] or "Cas Flag: Unknown("..value..")"
end

-- Dissect: Cas Flag
hkex_hkexsecurities_combinedretrans_omd_v1_48.cas_flag.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.cas_flag.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.cas_flag.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.cas_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.cas_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ccass Flag: Indicates whether or not the security is a CCASS security.

hkex_hkexsecurities_combinedretrans_omd_v1_48.ccass_flag = {}

-- Size: Ccass Flag
hkex_hkexsecurities_combinedretrans_omd_v1_48.ccass_flag.size = 1

-- Parse: Ccass Flag
hkex_hkexsecurities_combinedretrans_omd_v1_48.ccass_flag.parse = TvbRange.string

-- Display: Ccass Flag
hkex_hkexsecurities_combinedretrans_omd_v1_48.ccass_flag.labels = {
  ["Y"] = "Ccass Flag: Ccass Security (Y)",
  ["N"] = "Ccass Flag: Non Ccass Security (N)",
}

hkex_hkexsecurities_combinedretrans_omd_v1_48.ccass_flag.display = function(value)
  return hkex_hkexsecurities_combinedretrans_omd_v1_48.ccass_flag.labels[value] or "Ccass Flag: Unknown("..value..")"
end

-- Dissect: Ccass Flag
hkex_hkexsecurities_combinedretrans_omd_v1_48.ccass_flag.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.ccass_flag.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.ccass_flag.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.ccass_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.ccass_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Channel Id: Multicast Channel ID with which the retransmission relates.

hkex_hkexsecurities_combinedretrans_omd_v1_48.channel_id = {}

-- Size: Channel Id
hkex_hkexsecurities_combinedretrans_omd_v1_48.channel_id.size = 2

-- Parse: Channel Id
hkex_hkexsecurities_combinedretrans_omd_v1_48.channel_id.parse = TvbRange.le_uint

-- Display: Channel Id
hkex_hkexsecurities_combinedretrans_omd_v1_48.channel_id.display = function(value)
  return "Channel Id: "..value
end

-- Dissect: Channel Id
hkex_hkexsecurities_combinedretrans_omd_v1_48.channel_id.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.channel_id.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.channel_id.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.channel_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.channel_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Closing Price: Current Day Closing Price. 3 implied decimal places.

hkex_hkexsecurities_combinedretrans_omd_v1_48.closing_price = {}

-- Size: Closing Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.closing_price.size = 4

-- Parse: Closing Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.closing_price.parse = TvbRange.le_int

-- Display: Closing Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.closing_price.display = function(value)
  return "Closing Price: "..value
end

-- Translate: Closing Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.closing_price.translate = function(raw)
  return raw/1000
end

-- Dissect: Closing Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.closing_price.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.closing_price.size
  local range = buffer(offset, length)
  local raw = hkex_hkexsecurities_combinedretrans_omd_v1_48.closing_price.parse(range)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.closing_price.translate(raw)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.closing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.closing_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Closing Value: Last value for an index. 4 implied decimal places.

hkex_hkexsecurities_combinedretrans_omd_v1_48.closing_value = {}

-- Size: Closing Value
hkex_hkexsecurities_combinedretrans_omd_v1_48.closing_value.size = 8

-- Parse: Closing Value
hkex_hkexsecurities_combinedretrans_omd_v1_48.closing_value.parse = TvbRange.le_int64

-- Display: Closing Value
hkex_hkexsecurities_combinedretrans_omd_v1_48.closing_value.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Closing Value: No Value"
  end

  return "Closing Value: "..value
end

-- Translate: Closing Value
hkex_hkexsecurities_combinedretrans_omd_v1_48.closing_value.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/10000
end

-- Dissect: Closing Value
hkex_hkexsecurities_combinedretrans_omd_v1_48.closing_value.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.closing_value.size
  local range = buffer(offset, length)
  local raw = hkex_hkexsecurities_combinedretrans_omd_v1_48.closing_value.parse(range)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.closing_value.translate(raw)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.closing_value.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.closing_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Conversion Ratio: Conversion ratio for Structured Product. 3 implied decimal places. 0 means Not
-- available.

hkex_hkexsecurities_combinedretrans_omd_v1_48.conversion_ratio = {}

-- Size: Conversion Ratio
hkex_hkexsecurities_combinedretrans_omd_v1_48.conversion_ratio.size = 4

-- Parse: Conversion Ratio
hkex_hkexsecurities_combinedretrans_omd_v1_48.conversion_ratio.parse = TvbRange.le_uint

-- Display: Conversion Ratio
hkex_hkexsecurities_combinedretrans_omd_v1_48.conversion_ratio.display = function(raw, value)
  -- Check null sentinel value
  if raw == 0 then
    return "Conversion Ratio: Not Available"
  end

  return "Conversion Ratio: "..value
end

-- Translate: Conversion Ratio
hkex_hkexsecurities_combinedretrans_omd_v1_48.conversion_ratio.translate = function(raw)
  -- Check null sentinel value
  if raw == 0 then
    return 0/0
  end

  return raw/1000
end

-- Dissect: Conversion Ratio
hkex_hkexsecurities_combinedretrans_omd_v1_48.conversion_ratio.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.conversion_ratio.size
  local range = buffer(offset, length)
  local raw = hkex_hkexsecurities_combinedretrans_omd_v1_48.conversion_ratio.parse(range)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.conversion_ratio.translate(raw)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.conversion_ratio.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.conversion_ratio, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cooling Off End Time: Time when the cooling off period ends. Nanoseconds since Unix epoch UTC,
-- precision to the nearest second.

hkex_hkexsecurities_combinedretrans_omd_v1_48.cooling_off_end_time = {}

-- Size: Cooling Off End Time
hkex_hkexsecurities_combinedretrans_omd_v1_48.cooling_off_end_time.size = 8

-- Parse: Cooling Off End Time
hkex_hkexsecurities_combinedretrans_omd_v1_48.cooling_off_end_time.parse = TvbRange.le_uint64

-- Dissect: Cooling Off End Time
hkex_hkexsecurities_combinedretrans_omd_v1_48.cooling_off_end_time.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.cooling_off_end_time.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.cooling_off_end_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.cooling_off_end_time
  if hkex_hkexsecurities_combinedretrans_omd_v1_48.timestamp_format == 3 then field = omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.cooling_off_end_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cooling Off Start Time: Time when the cooling off period starts. Nanoseconds since Unix epoch
-- UTC, precision to the nearest second.

hkex_hkexsecurities_combinedretrans_omd_v1_48.cooling_off_start_time = {}

-- Size: Cooling Off Start Time
hkex_hkexsecurities_combinedretrans_omd_v1_48.cooling_off_start_time.size = 8

-- Parse: Cooling Off Start Time
hkex_hkexsecurities_combinedretrans_omd_v1_48.cooling_off_start_time.parse = TvbRange.le_uint64

-- Dissect: Cooling Off Start Time
hkex_hkexsecurities_combinedretrans_omd_v1_48.cooling_off_start_time.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.cooling_off_start_time.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.cooling_off_start_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.cooling_off_start_time
  if hkex_hkexsecurities_combinedretrans_omd_v1_48.timestamp_format == 3 then field = omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.cooling_off_start_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Coupon Rate: Coupon rate of a bond security. 3 implied decimal places.

hkex_hkexsecurities_combinedretrans_omd_v1_48.coupon_rate = {}

-- Size: Coupon Rate
hkex_hkexsecurities_combinedretrans_omd_v1_48.coupon_rate.size = 4

-- Parse: Coupon Rate
hkex_hkexsecurities_combinedretrans_omd_v1_48.coupon_rate.parse = TvbRange.le_uint

-- Display: Coupon Rate
hkex_hkexsecurities_combinedretrans_omd_v1_48.coupon_rate.display = function(value)
  return "Coupon Rate: "..value
end

-- Translate: Coupon Rate
hkex_hkexsecurities_combinedretrans_omd_v1_48.coupon_rate.translate = function(raw)
  return raw/1000
end

-- Dissect: Coupon Rate
hkex_hkexsecurities_combinedretrans_omd_v1_48.coupon_rate.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.coupon_rate.size
  local range = buffer(offset, length)
  local raw = hkex_hkexsecurities_combinedretrans_omd_v1_48.coupon_rate.parse(range)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.coupon_rate.translate(raw)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.coupon_rate.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.coupon_rate, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Currency Code: Currency code of Index Turnover. Can be blank if not defined by third party index
-- compilers.

hkex_hkexsecurities_combinedretrans_omd_v1_48.currency_code = {}

-- Size: Currency Code
hkex_hkexsecurities_combinedretrans_omd_v1_48.currency_code.size = 3

-- Display: Currency Code
hkex_hkexsecurities_combinedretrans_omd_v1_48.currency_code.display = function(value)
  return "Currency Code: "..value
end

-- Dissect: Currency Code
hkex_hkexsecurities_combinedretrans_omd_v1_48.currency_code.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.currency_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.currency_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.currency_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Currency Factor: Currency factor conversion. A non-zero value n means all price fields for this
-- security should be interpreted as a value equal to the price multiplied by 10^n.

hkex_hkexsecurities_combinedretrans_omd_v1_48.currency_factor = {}

-- Size: Currency Factor
hkex_hkexsecurities_combinedretrans_omd_v1_48.currency_factor.size = 2

-- Parse: Currency Factor
hkex_hkexsecurities_combinedretrans_omd_v1_48.currency_factor.parse = TvbRange.le_uint

-- Display: Currency Factor
hkex_hkexsecurities_combinedretrans_omd_v1_48.currency_factor.display = function(value)
  return "Currency Factor: "..value
end

-- Dissect: Currency Factor
hkex_hkexsecurities_combinedretrans_omd_v1_48.currency_factor.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.currency_factor.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.currency_factor.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.currency_factor.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.currency_factor, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Currency Rate: Rate, expressed in HKD for one foreign currency unit. 4 decimals implied.

hkex_hkexsecurities_combinedretrans_omd_v1_48.currency_rate = {}

-- Size: Currency Rate
hkex_hkexsecurities_combinedretrans_omd_v1_48.currency_rate.size = 4

-- Parse: Currency Rate
hkex_hkexsecurities_combinedretrans_omd_v1_48.currency_rate.parse = TvbRange.le_uint

-- Display: Currency Rate
hkex_hkexsecurities_combinedretrans_omd_v1_48.currency_rate.display = function(value)
  return "Currency Rate: "..value
end

-- Translate: Currency Rate
hkex_hkexsecurities_combinedretrans_omd_v1_48.currency_rate.translate = function(raw)
  return raw/10000
end

-- Dissect: Currency Rate
hkex_hkexsecurities_combinedretrans_omd_v1_48.currency_rate.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.currency_rate.size
  local range = buffer(offset, length)
  local raw = hkex_hkexsecurities_combinedretrans_omd_v1_48.currency_rate.parse(range)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.currency_rate.translate(raw)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.currency_rate.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.currency_rate, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Daily Quota Balance: Northbound Daily Quota Balance (DQB) value for specified Stock Connect
-- Program. DQB in Renminbi (RMB). NULL when DQB is above/equal 30% of the daily quota; actual value
-- when below 30%; 0 when quota is used up.

hkex_hkexsecurities_combinedretrans_omd_v1_48.daily_quota_balance = {}

-- Size: Daily Quota Balance
hkex_hkexsecurities_combinedretrans_omd_v1_48.daily_quota_balance.size = 8

-- Parse: Daily Quota Balance
hkex_hkexsecurities_combinedretrans_omd_v1_48.daily_quota_balance.parse = TvbRange.le_int64

-- Display: Daily Quota Balance
hkex_hkexsecurities_combinedretrans_omd_v1_48.daily_quota_balance.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Daily Quota Balance: No Value"
  end

  return "Daily Quota Balance: "..value
end

-- Dissect: Daily Quota Balance
hkex_hkexsecurities_combinedretrans_omd_v1_48.daily_quota_balance.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.daily_quota_balance.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.daily_quota_balance.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.daily_quota_balance.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.daily_quota_balance, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Daily Quota Balance Time: Time of DailyQuotaBalance. Nanoseconds since Unix epoch UTC, precision
-- to the nearest second.

hkex_hkexsecurities_combinedretrans_omd_v1_48.daily_quota_balance_time = {}

-- Size: Daily Quota Balance Time
hkex_hkexsecurities_combinedretrans_omd_v1_48.daily_quota_balance_time.size = 8

-- Parse: Daily Quota Balance Time
hkex_hkexsecurities_combinedretrans_omd_v1_48.daily_quota_balance_time.parse = TvbRange.le_uint64

-- Dissect: Daily Quota Balance Time
hkex_hkexsecurities_combinedretrans_omd_v1_48.daily_quota_balance_time.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.daily_quota_balance_time.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.daily_quota_balance_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.daily_quota_balance_time
  if hkex_hkexsecurities_combinedretrans_omd_v1_48.timestamp_format == 3 then field = omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.daily_quota_balance_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Decimals In Call Price: Number of decimal places in CallPrice. Not applicable if CallPrice = 0.

hkex_hkexsecurities_combinedretrans_omd_v1_48.decimals_in_call_price = {}

-- Size: Decimals In Call Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.decimals_in_call_price.size = 1

-- Parse: Decimals In Call Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.decimals_in_call_price.parse = TvbRange.uint

-- Display: Decimals In Call Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.decimals_in_call_price.display = function(value)
  return "Decimals In Call Price: "..value
end

-- Dissect: Decimals In Call Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.decimals_in_call_price.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.decimals_in_call_price.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.decimals_in_call_price.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.decimals_in_call_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.decimals_in_call_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Decimals In Entitlement: Number of decimal places in Entitlement. Not applicable if Entitlement =
-- 0.

hkex_hkexsecurities_combinedretrans_omd_v1_48.decimals_in_entitlement = {}

-- Size: Decimals In Entitlement
hkex_hkexsecurities_combinedretrans_omd_v1_48.decimals_in_entitlement.size = 1

-- Parse: Decimals In Entitlement
hkex_hkexsecurities_combinedretrans_omd_v1_48.decimals_in_entitlement.parse = TvbRange.uint

-- Display: Decimals In Entitlement
hkex_hkexsecurities_combinedretrans_omd_v1_48.decimals_in_entitlement.display = function(value)
  return "Decimals In Entitlement: "..value
end

-- Dissect: Decimals In Entitlement
hkex_hkexsecurities_combinedretrans_omd_v1_48.decimals_in_entitlement.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.decimals_in_entitlement.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.decimals_in_entitlement.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.decimals_in_entitlement.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.decimals_in_entitlement, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Decimals In Face Value: Number of decimal places in FaceValue. Not applicable if FaceValue = 0.

hkex_hkexsecurities_combinedretrans_omd_v1_48.decimals_in_face_value = {}

-- Size: Decimals In Face Value
hkex_hkexsecurities_combinedretrans_omd_v1_48.decimals_in_face_value.size = 1

-- Parse: Decimals In Face Value
hkex_hkexsecurities_combinedretrans_omd_v1_48.decimals_in_face_value.parse = TvbRange.uint

-- Display: Decimals In Face Value
hkex_hkexsecurities_combinedretrans_omd_v1_48.decimals_in_face_value.display = function(value)
  return "Decimals In Face Value: "..value
end

-- Dissect: Decimals In Face Value
hkex_hkexsecurities_combinedretrans_omd_v1_48.decimals_in_face_value.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.decimals_in_face_value.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.decimals_in_face_value.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.decimals_in_face_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.decimals_in_face_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Delisting Date: Date of security delisting. YYYYMMDD. Value is 0 if no date exists.

hkex_hkexsecurities_combinedretrans_omd_v1_48.delisting_date = {}

-- Size: Delisting Date
hkex_hkexsecurities_combinedretrans_omd_v1_48.delisting_date.size = 4

-- Parse: Delisting Date
hkex_hkexsecurities_combinedretrans_omd_v1_48.delisting_date.parse = TvbRange.le_uint

-- Display: Delisting Date
hkex_hkexsecurities_combinedretrans_omd_v1_48.delisting_date.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Delisting Date: No Date"
  end

  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Delisting Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Delisting Date
hkex_hkexsecurities_combinedretrans_omd_v1_48.delisting_date.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.delisting_date.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.delisting_date.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.delisting_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.delisting_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Domain Stmt Security Code: Security code of the corresponding Domain Settlement Counter. Value is
-- 0 if the security itself is already the domain settlement counter.

hkex_hkexsecurities_combinedretrans_omd_v1_48.domain_stmt_security_code = {}

-- Size: Domain Stmt Security Code
hkex_hkexsecurities_combinedretrans_omd_v1_48.domain_stmt_security_code.size = 4

-- Parse: Domain Stmt Security Code
hkex_hkexsecurities_combinedretrans_omd_v1_48.domain_stmt_security_code.parse = TvbRange.le_uint

-- Display: Domain Stmt Security Code
hkex_hkexsecurities_combinedretrans_omd_v1_48.domain_stmt_security_code.display = function(value)
  return "Domain Stmt Security Code: "..value
end

-- Dissect: Domain Stmt Security Code
hkex_hkexsecurities_combinedretrans_omd_v1_48.domain_stmt_security_code.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.domain_stmt_security_code.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.domain_stmt_security_code.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.domain_stmt_security_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.domain_stmt_security_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Dr Status: Status during site failover.

hkex_hkexsecurities_combinedretrans_omd_v1_48.dr_status = {}

-- Size: Dr Status
hkex_hkexsecurities_combinedretrans_omd_v1_48.dr_status.size = 4

-- Parse: Dr Status
hkex_hkexsecurities_combinedretrans_omd_v1_48.dr_status.parse = TvbRange.le_uint

-- Display: Dr Status
hkex_hkexsecurities_combinedretrans_omd_v1_48.dr_status.labels = {
  [1] = "Dr Status: Dr In Progress (1)",
  [2] = "Dr Status: Dr Completed (2)",
}

hkex_hkexsecurities_combinedretrans_omd_v1_48.dr_status.display = function(value)
  return hkex_hkexsecurities_combinedretrans_omd_v1_48.dr_status.labels[value] or "Dr Status: Unknown("..value..")"
end

-- Dissect: Dr Status
hkex_hkexsecurities_combinedretrans_omd_v1_48.dr_status.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.dr_status.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.dr_status.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.dr_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.dr_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Dummy Security Flag: Dummy Security Flag.

hkex_hkexsecurities_combinedretrans_omd_v1_48.dummy_security_flag = {}

-- Size: Dummy Security Flag
hkex_hkexsecurities_combinedretrans_omd_v1_48.dummy_security_flag.size = 1

-- Parse: Dummy Security Flag
hkex_hkexsecurities_combinedretrans_omd_v1_48.dummy_security_flag.parse = TvbRange.string

-- Display: Dummy Security Flag
hkex_hkexsecurities_combinedretrans_omd_v1_48.dummy_security_flag.labels = {
  ["Y"] = "Dummy Security Flag: Dummy Security (Y)",
  ["N"] = "Dummy Security Flag: Normal Security (N)",
}

hkex_hkexsecurities_combinedretrans_omd_v1_48.dummy_security_flag.display = function(value)
  return hkex_hkexsecurities_combinedretrans_omd_v1_48.dummy_security_flag.labels[value] or "Dummy Security Flag: Unknown("..value..")"
end

-- Dissect: Dummy Security Flag
hkex_hkexsecurities_combinedretrans_omd_v1_48.dummy_security_flag.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.dummy_security_flag.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.dummy_security_flag.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.dummy_security_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.dummy_security_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Eas Value: Estimated Average Settlement Value. 2 implied decimal places.

hkex_hkexsecurities_combinedretrans_omd_v1_48.eas_value = {}

-- Size: Eas Value
hkex_hkexsecurities_combinedretrans_omd_v1_48.eas_value.size = 8

-- Parse: Eas Value
hkex_hkexsecurities_combinedretrans_omd_v1_48.eas_value.parse = TvbRange.le_int64

-- Display: Eas Value
hkex_hkexsecurities_combinedretrans_omd_v1_48.eas_value.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Eas Value: No Value"
  end

  return "Eas Value: "..value
end

-- Translate: Eas Value
hkex_hkexsecurities_combinedretrans_omd_v1_48.eas_value.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/100
end

-- Dissect: Eas Value
hkex_hkexsecurities_combinedretrans_omd_v1_48.eas_value.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.eas_value.size
  local range = buffer(offset, length)
  local raw = hkex_hkexsecurities_combinedretrans_omd_v1_48.eas_value.parse(range)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.eas_value.translate(raw)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.eas_value.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.eas_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Efn Flag: EFN Indicator (Bonds Specific Data).

hkex_hkexsecurities_combinedretrans_omd_v1_48.efn_flag = {}

-- Size: Efn Flag
hkex_hkexsecurities_combinedretrans_omd_v1_48.efn_flag.size = 1

-- Parse: Efn Flag
hkex_hkexsecurities_combinedretrans_omd_v1_48.efn_flag.parse = TvbRange.string

-- Display: Efn Flag
hkex_hkexsecurities_combinedretrans_omd_v1_48.efn_flag.labels = {
  ["Y"] = "Efn Flag: Efn (Y)",
  ["N"] = "Efn Flag: Non Efn (N)",
}

hkex_hkexsecurities_combinedretrans_omd_v1_48.efn_flag.display = function(value)
  return hkex_hkexsecurities_combinedretrans_omd_v1_48.efn_flag.labels[value] or "Efn Flag: Unknown("..value..")"
end

-- Dissect: Efn Flag
hkex_hkexsecurities_combinedretrans_omd_v1_48.efn_flag.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.efn_flag.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.efn_flag.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.efn_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.efn_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- End Date Time: End time of the trading status. Nanoseconds since Unix epoch UTC, precision to the
-- nearest second. 0 if no time is available.

hkex_hkexsecurities_combinedretrans_omd_v1_48.end_date_time = {}

-- Size: End Date Time
hkex_hkexsecurities_combinedretrans_omd_v1_48.end_date_time.size = 8

-- Parse: End Date Time
hkex_hkexsecurities_combinedretrans_omd_v1_48.end_date_time.parse = TvbRange.le_uint64

-- Dissect: End Date Time
hkex_hkexsecurities_combinedretrans_omd_v1_48.end_date_time.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.end_date_time.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.end_date_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.end_date_time
  if hkex_hkexsecurities_combinedretrans_omd_v1_48.timestamp_format == 3 then field = omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.end_date_time_utc end

  if value == UInt64(0x00000000, 0x00000000) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("End Date Time: Not Available")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- End Seq Num: Message sequence number of last message in range to be resent.

hkex_hkexsecurities_combinedretrans_omd_v1_48.end_seq_num = {}

-- Size: End Seq Num
hkex_hkexsecurities_combinedretrans_omd_v1_48.end_seq_num.size = 4

-- Parse: End Seq Num
hkex_hkexsecurities_combinedretrans_omd_v1_48.end_seq_num.parse = TvbRange.le_uint

-- Display: End Seq Num
hkex_hkexsecurities_combinedretrans_omd_v1_48.end_seq_num.display = function(value)
  return "End Seq Num: "..value
end

-- Dissect: End Seq Num
hkex_hkexsecurities_combinedretrans_omd_v1_48.end_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.end_seq_num.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.end_seq_num.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.end_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.end_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Entitlement: Entitlement of the warrant. See DecimalsInEntitlement for the number of decimal
-- places. 0 means Not available.

hkex_hkexsecurities_combinedretrans_omd_v1_48.entitlement = {}

-- Size: Entitlement
hkex_hkexsecurities_combinedretrans_omd_v1_48.entitlement.size = 4

-- Parse: Entitlement
hkex_hkexsecurities_combinedretrans_omd_v1_48.entitlement.parse = TvbRange.le_int

-- Display: Entitlement
hkex_hkexsecurities_combinedretrans_omd_v1_48.entitlement.display = function(value)
  return "Entitlement: "..value
end

-- Dissect: Entitlement
hkex_hkexsecurities_combinedretrans_omd_v1_48.entitlement.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.entitlement.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.entitlement.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.entitlement.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.entitlement, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exception: Exception indicator.

hkex_hkexsecurities_combinedretrans_omd_v1_48.exception = {}

-- Size: Exception
hkex_hkexsecurities_combinedretrans_omd_v1_48.exception.size = 1

-- Parse: Exception
hkex_hkexsecurities_combinedretrans_omd_v1_48.exception.parse = TvbRange.string

-- Display: Exception
hkex_hkexsecurities_combinedretrans_omd_v1_48.exception.display = function(value)
  if value == "#" then
    return "Exception: Index With Hsil Defined Exceptional Rule Applied (#)"
  end
  if value == " " then
    return "Exception: Normal Index (<whitespace>)"
  end

  return "Exception: Unknown("..value..")"
end

-- Dissect: Exception
hkex_hkexsecurities_combinedretrans_omd_v1_48.exception.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.exception.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.exception.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.exception.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.exception, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Face Value: Face value of a bond security. See DecimalsInFaceValue for the number of decimal
-- places. 0 means Not available.

hkex_hkexsecurities_combinedretrans_omd_v1_48.face_value = {}

-- Size: Face Value
hkex_hkexsecurities_combinedretrans_omd_v1_48.face_value.size = 8

-- Parse: Face Value
hkex_hkexsecurities_combinedretrans_omd_v1_48.face_value.parse = TvbRange.le_uint64

-- Display: Face Value
hkex_hkexsecurities_combinedretrans_omd_v1_48.face_value.display = function(value)
  return "Face Value: "..value
end

-- Dissect: Face Value
hkex_hkexsecurities_combinedretrans_omd_v1_48.face_value.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.face_value.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.face_value.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.face_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.face_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Face Value Currency: Currency code of Face Value.

hkex_hkexsecurities_combinedretrans_omd_v1_48.face_value_currency = {}

-- Size: Face Value Currency
hkex_hkexsecurities_combinedretrans_omd_v1_48.face_value_currency.size = 3

-- Display: Face Value Currency
hkex_hkexsecurities_combinedretrans_omd_v1_48.face_value_currency.display = function(value)
  return "Face Value Currency: "..value
end

-- Dissect: Face Value Currency
hkex_hkexsecurities_combinedretrans_omd_v1_48.face_value_currency.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.face_value_currency.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.face_value_currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.face_value_currency, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Filler: Reserved filler byte (OMD does not use payload compression)

hkex_hkexsecurities_combinedretrans_omd_v1_48.filler = {}

-- Size: Filler
hkex_hkexsecurities_combinedretrans_omd_v1_48.filler.size = 1

-- Parse: Filler
hkex_hkexsecurities_combinedretrans_omd_v1_48.filler.parse = TvbRange.bytes

-- Display: Filler
hkex_hkexsecurities_combinedretrans_omd_v1_48.filler.display = function(value)
  return "Filler: "..value
end

-- Dissect: Filler
hkex_hkexsecurities_combinedretrans_omd_v1_48.filler.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler.parse(range):tohex(false, " ")
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.filler, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Filler 1: Padding.

hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_1 = {}

-- Size: Filler 1
hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_1.size = 1

-- Parse: Filler 1
hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_1.parse = TvbRange.bytes

-- Display: Filler 1
hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_1.display = function(value)
  return "Filler 1: "..value
end

-- Dissect: Filler 1
hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_1.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_1.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_1.parse(range):tohex(false, " ")
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.filler_1, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Filler 2: Padding.

hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_2 = {}

-- Size: Filler 2
hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_2.size = 2

-- Parse: Filler 2
hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_2.parse = TvbRange.bytes

-- Display: Filler 2
hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_2.display = function(value)
  return "Filler 2: "..value
end

-- Dissect: Filler 2
hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_2.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_2.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_2.parse(range):tohex(false, " ")
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.filler_2, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Filler 3: Padding.

hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_3 = {}

-- Size: Filler 3
hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_3.size = 3

-- Parse: Filler 3
hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_3.parse = TvbRange.bytes

-- Display: Filler 3
hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_3.display = function(value)
  return "Filler 3: "..value
end

-- Dissect: Filler 3
hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_3.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_3.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_3.parse(range):tohex(false, " ")
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.filler_3, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Filler 37: Padding.

hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_37 = {}

-- Size: Filler 37
hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_37.size = 37

-- Parse: Filler 37
hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_37.parse = TvbRange.bytes

-- Display: Filler 37
hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_37.display = function(value)
  return "Filler 37: "..value
end

-- Dissect: Filler 37
hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_37.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_37.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_37.parse(range):tohex(false, " ")
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_37.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.filler_37, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Filler 4: Padding.

hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_4 = {}

-- Size: Filler 4
hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_4.size = 4

-- Parse: Filler 4
hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_4.parse = TvbRange.bytes

-- Display: Filler 4
hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_4.display = function(value)
  return "Filler 4: "..value
end

-- Dissect: Filler 4
hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_4.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_4.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_4.parse(range):tohex(false, " ")
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.filler_4, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Filler 44: Padding.

hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_44 = {}

-- Size: Filler 44
hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_44.size = 44

-- Parse: Filler 44
hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_44.parse = TvbRange.bytes

-- Display: Filler 44
hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_44.display = function(value)
  return "Filler 44: "..value
end

-- Dissect: Filler 44
hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_44.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_44.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_44.parse(range):tohex(false, " ")
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_44.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.filler_44, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Filler 62: Padding.

hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_62 = {}

-- Size: Filler 62
hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_62.size = 62

-- Parse: Filler 62
hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_62.parse = TvbRange.bytes

-- Display: Filler 62
hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_62.display = function(value)
  return "Filler 62: "..value
end

-- Dissect: Filler 62
hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_62.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_62.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_62.parse(range):tohex(false, " ")
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_62.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.filler_62, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Filler 63: Padding.

hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_63 = {}

-- Size: Filler 63
hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_63.size = 63

-- Parse: Filler 63
hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_63.parse = TvbRange.bytes

-- Display: Filler 63
hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_63.display = function(value)
  return "Filler 63: "..value
end

-- Dissect: Filler 63
hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_63.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_63.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_63.parse(range):tohex(false, " ")
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_63.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.filler_63, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fourth Filler 1: Padding.

hkex_hkexsecurities_combinedretrans_omd_v1_48.fourth_filler_1 = {}

-- Size: Fourth Filler 1
hkex_hkexsecurities_combinedretrans_omd_v1_48.fourth_filler_1.size = 1

-- Parse: Fourth Filler 1
hkex_hkexsecurities_combinedretrans_omd_v1_48.fourth_filler_1.parse = TvbRange.bytes

-- Display: Fourth Filler 1
hkex_hkexsecurities_combinedretrans_omd_v1_48.fourth_filler_1.display = function(value)
  return "Fourth Filler 1: "..value
end

-- Dissect: Fourth Filler 1
hkex_hkexsecurities_combinedretrans_omd_v1_48.fourth_filler_1.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.fourth_filler_1.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.fourth_filler_1.parse(range):tohex(false, " ")
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.fourth_filler_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.fourth_filler_1, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Free Text: Free text associated to the security. When there is no free text, spaces are present
-- instead.

hkex_hkexsecurities_combinedretrans_omd_v1_48.free_text = {}

-- Size: Free Text
hkex_hkexsecurities_combinedretrans_omd_v1_48.free_text.size = 38

-- Display: Free Text
hkex_hkexsecurities_combinedretrans_omd_v1_48.free_text.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Free Text: No Value"
  end

  return "Free Text: "..value
end

-- Dissect: Free Text
hkex_hkexsecurities_combinedretrans_omd_v1_48.free_text.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.free_text.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.free_text.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Free Text: No Value"
  end

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.free_text, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Headline Ascii: News headline. ASCII encoded if NewsType is EXN, Unicode UTF-16LE encoded if
-- NewsType is EXC.

hkex_hkexsecurities_combinedretrans_omd_v1_48.headline_ascii = {}

-- Size: Headline Ascii
hkex_hkexsecurities_combinedretrans_omd_v1_48.headline_ascii.size = 320

-- Display: Headline Ascii
hkex_hkexsecurities_combinedretrans_omd_v1_48.headline_ascii.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Headline Ascii: No Value"
  end

  return "Headline Ascii: "..value
end

-- Dissect: Headline Ascii
hkex_hkexsecurities_combinedretrans_omd_v1_48.headline_ascii.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.headline_ascii.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.headline_ascii.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.headline_ascii, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Headline Utf16: News headline. ASCII encoded if NewsType is EXN, Unicode UTF-16LE encoded if
-- NewsType is EXC.

hkex_hkexsecurities_combinedretrans_omd_v1_48.headline_utf16 = {}

-- Size: Headline Utf16
hkex_hkexsecurities_combinedretrans_omd_v1_48.headline_utf16.size = 320

-- Parse: Headline Utf16
hkex_hkexsecurities_combinedretrans_omd_v1_48.headline_utf16.parse = TvbRange.string

-- Display: Headline Utf16
hkex_hkexsecurities_combinedretrans_omd_v1_48.headline_utf16.display = function(value)
  return "Headline Utf16: "..value
end

-- Dissect: Headline Utf16
hkex_hkexsecurities_combinedretrans_omd_v1_48.headline_utf16.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.headline_utf16.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.headline_utf16.parse(range, ENC_UTF_16 + ENC_LITTLE_ENDIAN)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.headline_utf16.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.headline_utf16, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- High Price: Highest trade price currently performed for a security. 3 implied decimal places.

hkex_hkexsecurities_combinedretrans_omd_v1_48.high_price = {}

-- Size: High Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.high_price.size = 4

-- Parse: High Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.high_price.parse = TvbRange.le_int

-- Display: High Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.high_price.display = function(value)
  return "High Price: "..value
end

-- Translate: High Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.high_price.translate = function(raw)
  return raw/1000
end

-- Dissect: High Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.high_price.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.high_price.size
  local range = buffer(offset, length)
  local raw = hkex_hkexsecurities_combinedretrans_omd_v1_48.high_price.parse(range)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.high_price.translate(raw)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.high_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.high_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- High Value: Highest value for an index. 4 implied decimal places.

hkex_hkexsecurities_combinedretrans_omd_v1_48.high_value = {}

-- Size: High Value
hkex_hkexsecurities_combinedretrans_omd_v1_48.high_value.size = 8

-- Parse: High Value
hkex_hkexsecurities_combinedretrans_omd_v1_48.high_value.parse = TvbRange.le_int64

-- Display: High Value
hkex_hkexsecurities_combinedretrans_omd_v1_48.high_value.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "High Value: No Value"
  end

  return "High Value: "..value
end

-- Translate: High Value
hkex_hkexsecurities_combinedretrans_omd_v1_48.high_value.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/10000
end

-- Dissect: High Value
hkex_hkexsecurities_combinedretrans_omd_v1_48.high_value.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.high_value.size
  local range = buffer(offset, length)
  local raw = hkex_hkexsecurities_combinedretrans_omd_v1_48.high_value.parse(range)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.high_value.translate(raw)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.high_value.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.high_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Index Code: Upstream source's index code or market information identifier.

hkex_hkexsecurities_combinedretrans_omd_v1_48.index_code = {}

-- Size: Index Code
hkex_hkexsecurities_combinedretrans_omd_v1_48.index_code.size = 11

-- Display: Index Code
hkex_hkexsecurities_combinedretrans_omd_v1_48.index_code.labels = {
  ["CES120"] = "Index Code: Ces China 120 Index (CES120)",
  ["CESA80"] = "Index Code: Ces China A 80 Index (CESA80)",
  ["CESCPD"] = "Index Code: Ces China Mainland Property Developer Index (CESCPD)",
  ["CESFHY"] = "Index Code: Ces Forecast High Dividend Yield Index (CESFHY)",
  ["CESHKM"] = "Index Code: Ces China Hk Mainland Index (CESHKM)",
  ["CES280"] = "Index Code: Ces China 280 Index (CES280)",
  ["CESG10"] = "Index Code: Ces Gaming Top 10 Index (CESG10)",
  ["CES300"] = "Index Code: Ces Stock Connect 300 Index (CES300)",
  ["CES100"] = "Index Code: Ces Stock Connect Hong Kong Select 100 Index (CES100)",
  ["CESHKB"] = "Index Code: Ces Hk Biotechnology Index (CESHKB)",
  ["CESP50"] = "Index Code: Ces Stock Connect Hong Kong Premier 50 Index (CESP50)",
  ["990001"] = "Index Code: Ces China Semiconductor Chips Index (990001)",
  ["CSI300"] = "Index Code: Csi 300 Index (CSI300)",
  ["000942"] = "Index Code: Csi China Mainland Consumer Index (000942)",
  ["H11123"] = "Index Code: Csi Hong Kong Mainland Enterprises 50 Index (H11123)",
  ["H11100"] = "Index Code: Csi Hong Kong 100 Index (H11100)",
  ["H11140"] = "Index Code: Csi Hong Kong Dividend Index (H11140)",
  ["H11144"] = "Index Code: Csi Hong Kong Listed Tradable Mainland Consumption Index (H11144)",
  ["H11143"] = "Index Code: Csi Hong Kong Connect Mainland Real Estate Industry Index (H11143)",
  ["H11120"] = "Index Code: Csi Hong Kong Middle Cap Select Index (H11120)",
  ["H11152"] = "Index Code: Csi Hong Kong Private Owned Mainland Enterprises Index (H11152)",
  ["H11153"] = "Index Code: Csi Hong Kong State Owned Mainland Enterprises Index (H11153)",
  ["H11110"] = "Index Code: Csi Rafi Hong Kong 50 Index (H11110)",
  ["000016"] = "Index Code: Sse 50 Index (000016)",
  ["000021"] = "Index Code: Sse 180 Governance Index (000021)",
  ["000010"] = "Index Code: Sse 180 Index (000010)",
  ["000009"] = "Index Code: Sse 380 Index (000009)",
  ["000066"] = "Index Code: Sse Commodity Equity Index (000066)",
  ["000001"] = "Index Code: Sse Composite Index (000001)",
  ["000015"] = "Index Code: Sse Dividend Index (000015)",
  ["000043"] = "Index Code: Sse Mega Cap Index (000043)",
  ["000044"] = "Index Code: Sse Mid Cap Index (000044)",
  ["000065"] = "Index Code: Sse Industry Top Index (000065)",
  ["0001500"] = "Index Code: Hang Seng China Affiliated Corporations Index (0001500)",
  ["0001400"] = "Index Code: Hang Seng China Enterprises Index (0001400)",
  ["0000100"] = "Index Code: Hang Seng Index (0000100)",
  ["0000101"] = "Index Code: Hsi Sub Indices Finance (0000101)",
  ["0000102"] = "Index Code: Hsi Sub Indices Utilities (0000102)",
  ["0000103"] = "Index Code: Hsi Sub Indices Property (0000103)",
  ["0000104"] = "Index Code: Hsi Sub Indices Commerce Industry (0000104)",
  ["0105000"] = "Index Code: Hsi Volatility Index Vhsi (0105000)",
  ["0200700"] = "Index Code: Hang Seng Mainland Banks Index (0200700)",
  ["0200800"] = "Index Code: Hang Seng Mainland Properties Index (0200800)",
  ["0201000"] = "Index Code: Hang Seng Mainland Oil And Gas Index (0201000)",
  ["0205000"] = "Index Code: Hsi Esg Index (0205000)",
  ["0205100"] = "Index Code: Hscei Esg Index (0205100)",
  ["0207700"] = "Index Code: Hang Seng Biotech Index (0207700)",
  ["0208300"] = "Index Code: Hang Seng Tech Index (0208300)",
  ["0215000"] = "Index Code: Hsi Esg Enhanced Index (0215000)",
  ["0216200"] = "Index Code: Hang Seng Hkex Stock Connect China Enterprises Index (0216200)",
  ["1006800"] = "Index Code: Hang Seng Index Gross Total Return Index (1006800)",
  ["1006801"] = "Index Code: Hang Seng Finance Sub Index Gross Total Return Index (1006801)",
  ["1006802"] = "Index Code: Hang Seng Utilities Sub Index Gross Total Return Index (1006802)",
  ["1006803"] = "Index Code: Hang Seng Properties Sub Index Gross Total Return Index (1006803)",
  ["1006804"] = "Index Code: Hang Seng Index Commerce Industry Sub Index Gross Total Return Index (1006804)",
  ["1007200"] = "Index Code: Hang Seng China Enterprises Index Gross Total Return Index (1007200)",
  ["2006800"] = "Index Code: Hang Seng Index Net Total Return Index (2006800)",
  ["2006801"] = "Index Code: Hang Seng Finance Sub Index Net Total Return Index (2006801)",
  ["2006802"] = "Index Code: Hang Seng Utilities Sub Index Net Total Return Index (2006802)",
  ["2006803"] = "Index Code: Hang Seng Properties Sub Index Net Total Return Index (2006803)",
  ["2006804"] = "Index Code: Hang Seng Index Commerce Industry Sub Index Net Total Return Index (2006804)",
  ["2007200"] = "Index Code: Hang Seng China Enterprises Index Net Total Return Index (2007200)",
  ["HKEXT100"] = "Index Code: Hkex Tech 100 Index (HKEXT100)",
  ["HKEXTT"] = "Index Code: Hkex Tech 100 Total Return Index (HKEXTT)",
  ["HKEXTN"] = "Index Code: Hkex Tech 100 Net Total Return Index (HKEXTN)",
  ["HKEXTR"] = "Index Code: Hkex Tech 100 Index Cny (HKEXTR)",
  ["HKEXTU"] = "Index Code: Hkex Tech 100 Index Usd (HKEXTU)",
  ["HKEXTTR"] = "Index Code: Hkex Tech 100 Total Return Index Cny (HKEXTTR)",
  ["HKEXTTU"] = "Index Code: Hkex Tech 100 Total Return Index Usd (HKEXTTU)",
  ["HKEXTNR"] = "Index Code: Hkex Tech 100 Net Total Return Index Cny (HKEXTNR)",
  ["HKEXTNU"] = "Index Code: Hkex Tech 100 Net Total Return Index Usd (HKEXTNU)",
  ["HKEXUST"] = "Index Code: Hkex Tech Us Tech 100 Index (HKEXUST)",
  ["HKEXUSU"] = "Index Code: Hkex Tech Us Tech 100 Index Usd (HKEXUSU)",
  ["HKEXUSTT"] = "Index Code: Hkex Tech Us Tech 100 Total Return Index (HKEXUSTT)",
  ["HKEXUSTU"] = "Index Code: Hkex Tech Us Tech 100 Total Return Index Usd (HKEXUSTU)",
  ["HKEXUSTN"] = "Index Code: Hkex Tech Us Tech 100 Net Total Return Index (HKEXUSTN)",
  ["HKEXUSNU"] = "Index Code: Hkex Tech Us Tech 100 Net Total Return Index Usd (HKEXUSNU)",
  ["HKEXBML"] = "Index Code: Hkex Bursa Malaysia Large Cap Index (HKEXBML)",
  ["HKEXBMM"] = "Index Code: Hkex Bursa Malaysia Large Cap Index Myr (HKEXBMM)",
  ["HKEXBMU"] = "Index Code: Hkex Bursa Malaysia Large Cap Index Usd (HKEXBMU)",
  ["HKEXBMLT"] = "Index Code: Hkex Bursa Malaysia Large Cap Total Return Index (HKEXBMLT)",
  ["HKEXBMTM"] = "Index Code: Hkex Bursa Malaysia Large Cap Total Return Index Myr (HKEXBMTM)",
  ["HKEXBMTU"] = "Index Code: Hkex Bursa Malaysia Large Cap Total Return Index Usd (HKEXBMTU)",
  ["HKEXBMLN"] = "Index Code: Hkex Bursa Malaysia Large Cap Net Total Return Index (HKEXBMLN)",
  ["HKEXBMNM"] = "Index Code: Hkex Bursa Malaysia Large Cap Net Total Return Index Myr (HKEXBMNM)",
  ["HKEXBMNU"] = "Index Code: Hkex Bursa Malaysia Large Cap Net Total Return Index Usd (HKEXBMNU)",
  ["HKEXKRXS"] = "Index Code: Hkex Krx Semiconductor Index (HKEXKRXS)",
  ["HKEXKRW"] = "Index Code: Hkex Krx Semiconductor Index Krw (HKEXKRW)",
  ["HKEXKRU"] = "Index Code: Hkex Krx Semiconductor Index Usd (HKEXKRU)",
  ["HKEXKRXT"] = "Index Code: Hkex Krx Semiconductor Total Return Index (HKEXKRXT)",
  ["HKEXKRTW"] = "Index Code: Hkex Krx Semiconductor Total Return Index Krw (HKEXKRTW)",
  ["HKEXKRTU"] = "Index Code: Hkex Krx Semiconductor Total Return Index Usd (HKEXKRTU)",
  ["HKEXKRXN"] = "Index Code: Hkex Krx Semiconductor Net Total Return Index (HKEXKRXN)",
  ["HKEXKRNW"] = "Index Code: Hkex Krx Semiconductor Net Total Return Index Krw (HKEXKRNW)",
  ["HKEXKRNU"] = "Index Code: Hkex Krx Semiconductor Net Total Return Index Usd (HKEXKRNU)",
  ["HKEXAI"] = "Index Code: Hkex Artificial Intelligence Index (HKEXAI)",
  ["HKEXAIR"] = "Index Code: Hkex Artificial Intelligence Index Cny (HKEXAIR)",
  ["HKEXAIU"] = "Index Code: Hkex Artificial Intelligence Index Usd (HKEXAIU)",
  ["HKEXAIT"] = "Index Code: Hkex Artificial Intelligence Total Return Index (HKEXAIT)",
  ["HKEXAITR"] = "Index Code: Hkex Artificial Intelligence Total Return Index Cny (HKEXAITR)",
  ["HKEXAITU"] = "Index Code: Hkex Artificial Intelligence Total Return Index Usd (HKEXAITU)",
  ["HKEXAIN"] = "Index Code: Hkex Artificial Intelligence Net Total Return Index (HKEXAIN)",
  ["HKEXAINR"] = "Index Code: Hkex Artificial Intelligence Net Total Return Index Cny (HKEXAINR)",
  ["HKEXAINU"] = "Index Code: Hkex Artificial Intelligence Net Total Return Index Usd (HKEXAINU)",
  ["HKEXSEMI"] = "Index Code: Hkex Semiconductor Index (HKEXSEMI)",
  ["HKEXSER"] = "Index Code: Hkex Semiconductor Index Cny (HKEXSER)",
  ["HKEXSEU"] = "Index Code: Hkex Semiconductor Index Usd (HKEXSEU)",
  ["HKEXSET"] = "Index Code: Hkex Semiconductor Total Return Index (HKEXSET)",
  ["HKEXSETR"] = "Index Code: Hkex Semiconductor Total Return Index Cny (HKEXSETR)",
  ["HKEXSETU"] = "Index Code: Hkex Semiconductor Total Return Index Usd (HKEXSETU)",
  ["HKEXSEN"] = "Index Code: Hkex Semiconductor Net Total Return Index (HKEXSEN)",
  ["HKEXSENR"] = "Index Code: Hkex Semiconductor Net Total Return Index Cny (HKEXSENR)",
  ["HKEXSENU"] = "Index Code: Hkex Semiconductor Net Total Return Index Usd (HKEXSENU)",
}

hkex_hkexsecurities_combinedretrans_omd_v1_48.index_code.display = function(value)
  return hkex_hkexsecurities_combinedretrans_omd_v1_48.index_code.labels[value] or "Index Code: Unknown("..value..")"
end

-- Dissect: Index Code
hkex_hkexsecurities_combinedretrans_omd_v1_48.index_code.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.index_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.index_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.index_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Index Source: Index or market information source.

hkex_hkexsecurities_combinedretrans_omd_v1_48.index_source = {}

-- Size: Index Source
hkex_hkexsecurities_combinedretrans_omd_v1_48.index_source.size = 1

-- Parse: Index Source
hkex_hkexsecurities_combinedretrans_omd_v1_48.index_source.parse = TvbRange.string

-- Display: Index Source
hkex_hkexsecurities_combinedretrans_omd_v1_48.index_source.labels = {
  ["C"] = "Index Source: Csi And Ces (C)",
  ["H"] = "Index Source: Hsi (H)",
  ["X"] = "Index Source: Hkex (X)",
}

hkex_hkexsecurities_combinedretrans_omd_v1_48.index_source.display = function(value)
  return hkex_hkexsecurities_combinedretrans_omd_v1_48.index_source.labels[value] or "Index Source: Unknown("..value..")"
end

-- Dissect: Index Source
hkex_hkexsecurities_combinedretrans_omd_v1_48.index_source.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.index_source.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.index_source.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.index_source.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.index_source, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Index Status: Index status. Can be blank if not defined by third party index compilers.

hkex_hkexsecurities_combinedretrans_omd_v1_48.index_status = {}

-- Size: Index Status
hkex_hkexsecurities_combinedretrans_omd_v1_48.index_status.size = 1

-- Display: Index Status
hkex_hkexsecurities_combinedretrans_omd_v1_48.index_status.labels = {
  ["C"] = "Index Status: Closing Value (C)",
  ["I"] = "Index Status: Indicative (I)",
  ["O"] = "Index Status: Opening Index (O)",
  ["P"] = "Index Status: Last Close Value Previous Session (P)",
  ["R"] = "Index Status: Preliminary Close (R)",
  ["S"] = "Index Status: Stop Loss Index (S)",
  ["T"] = "Index Status: Real Time Index Value (T)",
}

hkex_hkexsecurities_combinedretrans_omd_v1_48.index_status.display = function(value)
  return hkex_hkexsecurities_combinedretrans_omd_v1_48.index_status.labels[value] or "Index Status: Unknown("..value..")"
end

-- Dissect: Index Status
hkex_hkexsecurities_combinedretrans_omd_v1_48.index_status.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.index_status.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.index_status.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Index Status: No Value"
  end

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.index_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Index Time: Publisher timestamp. Nanoseconds since Unix epoch UTC, precision to the nearest
-- second.

hkex_hkexsecurities_combinedretrans_omd_v1_48.index_time = {}

-- Size: Index Time
hkex_hkexsecurities_combinedretrans_omd_v1_48.index_time.size = 8

-- Parse: Index Time
hkex_hkexsecurities_combinedretrans_omd_v1_48.index_time.parse = TvbRange.le_int64

-- Dissect: Index Time
hkex_hkexsecurities_combinedretrans_omd_v1_48.index_time.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.index_time.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.index_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.index_time
  if hkex_hkexsecurities_combinedretrans_omd_v1_48.timestamp_format == 3 then field = omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.index_time_utc end

  if value == Int64(0x00000000, 0x80000000) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Index Time: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Index Turnover: Current turnover of underlying constituents. 4 implied decimal places.

hkex_hkexsecurities_combinedretrans_omd_v1_48.index_turnover = {}

-- Size: Index Turnover
hkex_hkexsecurities_combinedretrans_omd_v1_48.index_turnover.size = 8

-- Parse: Index Turnover
hkex_hkexsecurities_combinedretrans_omd_v1_48.index_turnover.parse = TvbRange.le_int64

-- Display: Index Turnover
hkex_hkexsecurities_combinedretrans_omd_v1_48.index_turnover.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Index Turnover: No Value"
  end

  return "Index Turnover: "..value
end

-- Translate: Index Turnover
hkex_hkexsecurities_combinedretrans_omd_v1_48.index_turnover.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/10000
end

-- Dissect: Index Turnover
hkex_hkexsecurities_combinedretrans_omd_v1_48.index_turnover.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.index_turnover.size
  local range = buffer(offset, length)
  local raw = hkex_hkexsecurities_combinedretrans_omd_v1_48.index_turnover.parse(range)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.index_turnover.translate(raw)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.index_turnover.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.index_turnover, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Index Value: Current value of the index. 4 implied decimal places.

hkex_hkexsecurities_combinedretrans_omd_v1_48.index_value = {}

-- Size: Index Value
hkex_hkexsecurities_combinedretrans_omd_v1_48.index_value.size = 8

-- Parse: Index Value
hkex_hkexsecurities_combinedretrans_omd_v1_48.index_value.parse = TvbRange.le_int64

-- Display: Index Value
hkex_hkexsecurities_combinedretrans_omd_v1_48.index_value.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Index Value: No Value"
  end

  return "Index Value: "..value
end

-- Translate: Index Value
hkex_hkexsecurities_combinedretrans_omd_v1_48.index_value.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/10000
end

-- Dissect: Index Value
hkex_hkexsecurities_combinedretrans_omd_v1_48.index_value.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.index_value.size
  local range = buffer(offset, length)
  local raw = hkex_hkexsecurities_combinedretrans_omd_v1_48.index_value.parse(range)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.index_value.translate(raw)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.index_value.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.index_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Index Volume: Index volume of underlying constituents. Only applicable for CSI and CES.

hkex_hkexsecurities_combinedretrans_omd_v1_48.index_volume = {}

-- Size: Index Volume
hkex_hkexsecurities_combinedretrans_omd_v1_48.index_volume.size = 8

-- Parse: Index Volume
hkex_hkexsecurities_combinedretrans_omd_v1_48.index_volume.parse = TvbRange.le_int64

-- Display: Index Volume
hkex_hkexsecurities_combinedretrans_omd_v1_48.index_volume.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Index Volume: No Value"
  end

  return "Index Volume: "..value
end

-- Dissect: Index Volume
hkex_hkexsecurities_combinedretrans_omd_v1_48.index_volume.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.index_volume.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.index_volume.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.index_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.index_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instrument Type: Instrument type of the security.

hkex_hkexsecurities_combinedretrans_omd_v1_48.instrument_type = {}

-- Size: Instrument Type
hkex_hkexsecurities_combinedretrans_omd_v1_48.instrument_type.size = 4

-- Display: Instrument Type
hkex_hkexsecurities_combinedretrans_omd_v1_48.instrument_type.labels = {
  ["BOND"] = "Instrument Type: Bonds (BOND)",
  ["EQTY"] = "Instrument Type: Equities (EQTY)",
  ["TRST"] = "Instrument Type: Trusts (TRST)",
  ["WRNT"] = "Instrument Type: Warrants And Structured Products (WRNT)",
}

hkex_hkexsecurities_combinedretrans_omd_v1_48.instrument_type.display = function(value)
  return hkex_hkexsecurities_combinedretrans_omd_v1_48.instrument_type.labels[value] or "Instrument Type: Unknown("..value..")"
end

-- Dissect: Instrument Type
hkex_hkexsecurities_combinedretrans_omd_v1_48.instrument_type.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.instrument_type.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.instrument_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.instrument_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Investor Type: Investor type of a bond security.

hkex_hkexsecurities_combinedretrans_omd_v1_48.investor_type = {}

-- Size: Investor Type
hkex_hkexsecurities_combinedretrans_omd_v1_48.investor_type.size = 1

-- Parse: Investor Type
hkex_hkexsecurities_combinedretrans_omd_v1_48.investor_type.parse = TvbRange.string

-- Display: Investor Type
hkex_hkexsecurities_combinedretrans_omd_v1_48.investor_type.labels = {
  ["R"] = "Investor Type: Retail Investor (R)",
  ["P"] = "Investor Type: Professional Investor (P)",
}

hkex_hkexsecurities_combinedretrans_omd_v1_48.investor_type.display = function(value)
  return hkex_hkexsecurities_combinedretrans_omd_v1_48.investor_type.labels[value] or "Investor Type: Unknown("..value..")"
end

-- Dissect: Investor Type
hkex_hkexsecurities_combinedretrans_omd_v1_48.investor_type.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.investor_type.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.investor_type.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.investor_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.investor_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Isin Code: ISIN code of the security.

hkex_hkexsecurities_combinedretrans_omd_v1_48.isin_code = {}

-- Size: Isin Code
hkex_hkexsecurities_combinedretrans_omd_v1_48.isin_code.size = 12

-- Display: Isin Code
hkex_hkexsecurities_combinedretrans_omd_v1_48.isin_code.display = function(value)
  return "Isin Code: "..value
end

-- Dissect: Isin Code
hkex_hkexsecurities_combinedretrans_omd_v1_48.isin_code.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.isin_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.isin_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.isin_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Item: Either the broker number or the number of spreads away from the best price.

hkex_hkexsecurities_combinedretrans_omd_v1_48.item = {}

-- Size: Item
hkex_hkexsecurities_combinedretrans_omd_v1_48.item.size = 2

-- Parse: Item
hkex_hkexsecurities_combinedretrans_omd_v1_48.item.parse = TvbRange.le_uint

-- Display: Item
hkex_hkexsecurities_combinedretrans_omd_v1_48.item.display = function(value)
  return "Item: "..value
end

-- Dissect: Item
hkex_hkexsecurities_combinedretrans_omd_v1_48.item.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.item.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.item.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.item.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.item, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Item Count: Number of items in the message. 0 to 40.

hkex_hkexsecurities_combinedretrans_omd_v1_48.item_count = {}

-- Size: Item Count
hkex_hkexsecurities_combinedretrans_omd_v1_48.item_count.size = 1

-- Parse: Item Count
hkex_hkexsecurities_combinedretrans_omd_v1_48.item_count.parse = TvbRange.uint

-- Display: Item Count
hkex_hkexsecurities_combinedretrans_omd_v1_48.item_count.display = function(value)
  return "Item Count: "..value
end

-- Dissect: Item Count
hkex_hkexsecurities_combinedretrans_omd_v1_48.item_count.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.item_count.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.item_count.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.item_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.item_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Fragment: Indicates whether this message is the last in a sequence of messages.

hkex_hkexsecurities_combinedretrans_omd_v1_48.last_fragment = {}

-- Size: Last Fragment
hkex_hkexsecurities_combinedretrans_omd_v1_48.last_fragment.size = 1

-- Parse: Last Fragment
hkex_hkexsecurities_combinedretrans_omd_v1_48.last_fragment.parse = TvbRange.string

-- Display: Last Fragment
hkex_hkexsecurities_combinedretrans_omd_v1_48.last_fragment.labels = {
  ["Y"] = "Last Fragment: Complete (Y)",
  ["N"] = "Last Fragment: Not Complete (N)",
}

hkex_hkexsecurities_combinedretrans_omd_v1_48.last_fragment.display = function(value)
  return hkex_hkexsecurities_combinedretrans_omd_v1_48.last_fragment.labels[value] or "Last Fragment: Unknown("..value..")"
end

-- Dissect: Last Fragment
hkex_hkexsecurities_combinedretrans_omd_v1_48.last_fragment.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.last_fragment.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.last_fragment.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.last_fragment.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.last_fragment, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Price: Last trade price for a security. 3 implied decimal places.

hkex_hkexsecurities_combinedretrans_omd_v1_48.last_price = {}

-- Size: Last Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.last_price.size = 4

-- Parse: Last Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.last_price.parse = TvbRange.le_int

-- Display: Last Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.last_price.display = function(value)
  return "Last Price: "..value
end

-- Translate: Last Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.last_price.translate = function(raw)
  return raw/1000
end

-- Dissect: Last Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.last_price.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.last_price.size
  local range = buffer(offset, length)
  local raw = hkex_hkexsecurities_combinedretrans_omd_v1_48.last_price.parse(range)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.last_price.translate(raw)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.last_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.last_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Seq Num: Sequence number with which the refresh is synchronized.

hkex_hkexsecurities_combinedretrans_omd_v1_48.last_seq_num = {}

-- Size: Last Seq Num
hkex_hkexsecurities_combinedretrans_omd_v1_48.last_seq_num.size = 4

-- Parse: Last Seq Num
hkex_hkexsecurities_combinedretrans_omd_v1_48.last_seq_num.parse = TvbRange.le_uint

-- Display: Last Seq Num
hkex_hkexsecurities_combinedretrans_omd_v1_48.last_seq_num.display = function(value)
  return "Last Seq Num: "..value
end

-- Dissect: Last Seq Num
hkex_hkexsecurities_combinedretrans_omd_v1_48.last_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.last_seq_num.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.last_seq_num.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.last_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.last_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Listing Date: Date of security listing. YYYYMMDD. Value is 19000101 for unknown listing date.

hkex_hkexsecurities_combinedretrans_omd_v1_48.listing_date = {}

-- Size: Listing Date
hkex_hkexsecurities_combinedretrans_omd_v1_48.listing_date.size = 4

-- Parse: Listing Date
hkex_hkexsecurities_combinedretrans_omd_v1_48.listing_date.parse = TvbRange.le_uint

-- Display: Listing Date
hkex_hkexsecurities_combinedretrans_omd_v1_48.listing_date.display = function(value)
  -- Check if field has value
  if value == 19000101 then
    return "Listing Date: Unknown"
  end

  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Listing Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Listing Date
hkex_hkexsecurities_combinedretrans_omd_v1_48.listing_date.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.listing_date.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.listing_date.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.listing_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.listing_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lot Size: Board lot size for the security.

hkex_hkexsecurities_combinedretrans_omd_v1_48.lot_size = {}

-- Size: Lot Size
hkex_hkexsecurities_combinedretrans_omd_v1_48.lot_size.size = 4

-- Parse: Lot Size
hkex_hkexsecurities_combinedretrans_omd_v1_48.lot_size.parse = TvbRange.le_uint

-- Display: Lot Size
hkex_hkexsecurities_combinedretrans_omd_v1_48.lot_size.display = function(value)
  return "Lot Size: "..value
end

-- Dissect: Lot Size
hkex_hkexsecurities_combinedretrans_omd_v1_48.lot_size.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.lot_size.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.lot_size.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.lot_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Low Price: Lowest trade price currently performed for a security. 3 implied decimal places.

hkex_hkexsecurities_combinedretrans_omd_v1_48.low_price = {}

-- Size: Low Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.low_price.size = 4

-- Parse: Low Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.low_price.parse = TvbRange.le_int

-- Display: Low Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.low_price.display = function(value)
  return "Low Price: "..value
end

-- Translate: Low Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.low_price.translate = function(raw)
  return raw/1000
end

-- Dissect: Low Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.low_price.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.low_price.size
  local range = buffer(offset, length)
  local raw = hkex_hkexsecurities_combinedretrans_omd_v1_48.low_price.parse(range)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.low_price.translate(raw)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.low_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.low_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Low Value: Lowest value for an index. 4 implied decimal places.

hkex_hkexsecurities_combinedretrans_omd_v1_48.low_value = {}

-- Size: Low Value
hkex_hkexsecurities_combinedretrans_omd_v1_48.low_value.size = 8

-- Parse: Low Value
hkex_hkexsecurities_combinedretrans_omd_v1_48.low_value.parse = TvbRange.le_int64

-- Display: Low Value
hkex_hkexsecurities_combinedretrans_omd_v1_48.low_value.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Low Value: No Value"
  end

  return "Low Value: "..value
end

-- Translate: Low Value
hkex_hkexsecurities_combinedretrans_omd_v1_48.low_value.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/10000
end

-- Dissect: Low Value
hkex_hkexsecurities_combinedretrans_omd_v1_48.low_value.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.low_value.size
  local range = buffer(offset, length)
  local raw = hkex_hkexsecurities_combinedretrans_omd_v1_48.low_value.parse(range)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.low_value.translate(raw)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.low_value.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.low_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lower Price: Lower price limit of at-auction Limit sell order in POS No Cancellation and Random
-- Matching periods, or lower price of the allowed price band in CAS. 3 implied decimal places. 0
-- means Not available.

hkex_hkexsecurities_combinedretrans_omd_v1_48.lower_price = {}

-- Size: Lower Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.lower_price.size = 4

-- Parse: Lower Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.lower_price.parse = TvbRange.le_int

-- Display: Lower Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.lower_price.display = function(value)
  return "Lower Price: "..value
end

-- Translate: Lower Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.lower_price.translate = function(raw)
  return raw/1000
end

-- Dissect: Lower Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.lower_price.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.lower_price.size
  local range = buffer(offset, length)
  local raw = hkex_hkexsecurities_combinedretrans_omd_v1_48.lower_price.parse(range)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.lower_price.translate(raw)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.lower_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.lower_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lp Broker Number: Broker number of the liquidity provider.

hkex_hkexsecurities_combinedretrans_omd_v1_48.lp_broker_number = {}

-- Size: Lp Broker Number
hkex_hkexsecurities_combinedretrans_omd_v1_48.lp_broker_number.size = 2

-- Parse: Lp Broker Number
hkex_hkexsecurities_combinedretrans_omd_v1_48.lp_broker_number.parse = TvbRange.le_uint

-- Display: Lp Broker Number
hkex_hkexsecurities_combinedretrans_omd_v1_48.lp_broker_number.display = function(value)
  return "Lp Broker Number: "..value
end

-- Dissect: Lp Broker Number
hkex_hkexsecurities_combinedretrans_omd_v1_48.lp_broker_number.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.lp_broker_number.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.lp_broker_number.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.lp_broker_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.lp_broker_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Code: Market segment identifier.

hkex_hkexsecurities_combinedretrans_omd_v1_48.market_code = {}

-- Size: Market Code
hkex_hkexsecurities_combinedretrans_omd_v1_48.market_code.size = 4

-- Display: Market Code
hkex_hkexsecurities_combinedretrans_omd_v1_48.market_code.labels = {
  ["MAIN"] = "Market Code: Main Board (MAIN)",
  ["GEM"] = "Market Code: Growth Enterprise Market (GEM)",
  ["NASD"] = "Market Code: Nasdaq Amex Pilot Program (NASD)",
  ["ETS"] = "Market Code: Electronic Trading System (ETS)",
}

hkex_hkexsecurities_combinedretrans_omd_v1_48.market_code.display = function(value)
  return hkex_hkexsecurities_combinedretrans_omd_v1_48.market_code.labels[value] or "Market Code: Unknown("..value..")"
end

-- Dissect: Market Code
hkex_hkexsecurities_combinedretrans_omd_v1_48.market_code.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.market_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.market_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.market_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Name: Market segment name.

hkex_hkexsecurities_combinedretrans_omd_v1_48.market_name = {}

-- Size: Market Name
hkex_hkexsecurities_combinedretrans_omd_v1_48.market_name.size = 25

-- Display: Market Name
hkex_hkexsecurities_combinedretrans_omd_v1_48.market_name.display = function(value)
  return "Market Name: "..value
end

-- Dissect: Market Name
hkex_hkexsecurities_combinedretrans_omd_v1_48.market_name.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.market_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.market_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.market_name, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Msg Count: Number of messages included in the packet

hkex_hkexsecurities_combinedretrans_omd_v1_48.msg_count = {}

-- Size: Msg Count
hkex_hkexsecurities_combinedretrans_omd_v1_48.msg_count.size = 1

-- Parse: Msg Count
hkex_hkexsecurities_combinedretrans_omd_v1_48.msg_count.parse = TvbRange.uint

-- Display: Msg Count
hkex_hkexsecurities_combinedretrans_omd_v1_48.msg_count.display = function(value)
  return "Msg Count: "..value
end

-- Dissect: Msg Count
hkex_hkexsecurities_combinedretrans_omd_v1_48.msg_count.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.msg_count.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.msg_count.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.msg_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.msg_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Msg Size: Length of the message including this field

hkex_hkexsecurities_combinedretrans_omd_v1_48.msg_size = {}

-- Size: Msg Size
hkex_hkexsecurities_combinedretrans_omd_v1_48.msg_size.size = 2

-- Parse: Msg Size
hkex_hkexsecurities_combinedretrans_omd_v1_48.msg_size.parse = TvbRange.le_uint

-- Display: Msg Size
hkex_hkexsecurities_combinedretrans_omd_v1_48.msg_size.display = function(value)
  return "Msg Size: "..value
end

-- Dissect: Msg Size
hkex_hkexsecurities_combinedretrans_omd_v1_48.msg_size.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.msg_size.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.msg_size.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.msg_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.msg_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Msg Type: Code identifying this message type

hkex_hkexsecurities_combinedretrans_omd_v1_48.msg_type = {}

-- Size: Msg Type
hkex_hkexsecurities_combinedretrans_omd_v1_48.msg_type.size = 2

-- Parse: Msg Type
hkex_hkexsecurities_combinedretrans_omd_v1_48.msg_type.parse = TvbRange.le_uint

-- Display: Msg Type
hkex_hkexsecurities_combinedretrans_omd_v1_48.msg_type.labels = {
  [33] = "Msg Type: Add Odd Lot Order Message (33)",
  [30] = "Msg Type: Add Order Message (30)",
  [53] = "Msg Type: Aggregate Order Book Update Message (53)",
  [54] = "Msg Type: Broker Queue Message (54)",
  [62] = "Msg Type: Closing Price Message (62)",
  [100] = "Msg Type: Sequence Reset Message (100)",
  [105] = "Msg Type: Disaster Recovery Signal Message (105)",
  [34] = "Msg Type: Delete Odd Lot Order Message (34)",
  [32] = "Msg Type: Delete Order Message (32)",
  [70] = "Msg Type: Index Definition Message (70)",
  [71] = "Msg Type: Index Data Message (71)",
  [41] = "Msg Type: Indicative Equilibrium Price Message (41)",
  [31] = "Msg Type: Modify Order Message (31)",
  [22] = "Msg Type: News Message (22)",
  [40] = "Msg Type: Nominal Price Message (40)",
  [56] = "Msg Type: Order Imbalance Message (56)",
  [10] = "Msg Type: Market Definition Message (10)",
  [11] = "Msg Type: Security Definition Message (11)",
  [13] = "Msg Type: Liquidity Provider Message (13)",
  [14] = "Msg Type: Currency Rate Message (14)",
  [43] = "Msg Type: Reference Price Message (43)",
  [203] = "Msg Type: Refresh Complete Message (203)",
  [101] = "Msg Type: Logon Message (101)",
  [102] = "Msg Type: Logon Response Message (102)",
  [201] = "Msg Type: Retransmission Request Message (201)",
  [202] = "Msg Type: Retransmission Response Message (202)",
  [60] = "Msg Type: Statistics Message (60)",
  [61] = "Msg Type: Market Turnover Message (61)",
  [44] = "Msg Type: Yield Message (44)",
  [20] = "Msg Type: Trading Session Status Message (20)",
  [21] = "Msg Type: Security Status Message (21)",
  [80] = "Msg Type: Stock Connect Daily Quota Balance Message (80)",
  [81] = "Msg Type: Stock Connect Market Turnover Message (81)",
  [50] = "Msg Type: Trade Message (50)",
  [51] = "Msg Type: Trade Cancel Message (51)",
  [52] = "Msg Type: Trade Ticker Message (52)",
  [23] = "Msg Type: Vcm Trigger Message (23)",
}

hkex_hkexsecurities_combinedretrans_omd_v1_48.msg_type.display = function(value)
  return hkex_hkexsecurities_combinedretrans_omd_v1_48.msg_type.labels[value] or "Msg Type: Unknown("..value..")"
end

-- Dissect: Msg Type
hkex_hkexsecurities_combinedretrans_omd_v1_48.msg_type.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.msg_type.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.msg_type.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.msg_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.msg_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Net Chg Prev Day: Net change of IndexValue from the previous close, as provided in index source.
-- 4 implied decimal places.

hkex_hkexsecurities_combinedretrans_omd_v1_48.net_chg_prev_day = {}

-- Size: Net Chg Prev Day
hkex_hkexsecurities_combinedretrans_omd_v1_48.net_chg_prev_day.size = 8

-- Parse: Net Chg Prev Day
hkex_hkexsecurities_combinedretrans_omd_v1_48.net_chg_prev_day.parse = TvbRange.le_int64

-- Display: Net Chg Prev Day
hkex_hkexsecurities_combinedretrans_omd_v1_48.net_chg_prev_day.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Net Chg Prev Day: No Value"
  end

  return "Net Chg Prev Day: "..value
end

-- Translate: Net Chg Prev Day
hkex_hkexsecurities_combinedretrans_omd_v1_48.net_chg_prev_day.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/10000
end

-- Dissect: Net Chg Prev Day
hkex_hkexsecurities_combinedretrans_omd_v1_48.net_chg_prev_day.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.net_chg_prev_day.size
  local range = buffer(offset, length)
  local raw = hkex_hkexsecurities_combinedretrans_omd_v1_48.net_chg_prev_day.parse(range)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.net_chg_prev_day.translate(raw)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.net_chg_prev_day.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.net_chg_prev_day, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Net Chg Prev Day Pct: Percentage change of IndexValue from the previous close. 4 implied decimal
-- places.

hkex_hkexsecurities_combinedretrans_omd_v1_48.net_chg_prev_day_pct = {}

-- Size: Net Chg Prev Day Pct
hkex_hkexsecurities_combinedretrans_omd_v1_48.net_chg_prev_day_pct.size = 4

-- Parse: Net Chg Prev Day Pct
hkex_hkexsecurities_combinedretrans_omd_v1_48.net_chg_prev_day_pct.parse = TvbRange.le_int

-- Display: Net Chg Prev Day Pct
hkex_hkexsecurities_combinedretrans_omd_v1_48.net_chg_prev_day_pct.display = function(value)
  return "Net Chg Prev Day Pct: "..value
end

-- Translate: Net Chg Prev Day Pct
hkex_hkexsecurities_combinedretrans_omd_v1_48.net_chg_prev_day_pct.translate = function(raw)
  return raw/10000
end

-- Dissect: Net Chg Prev Day Pct
hkex_hkexsecurities_combinedretrans_omd_v1_48.net_chg_prev_day_pct.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.net_chg_prev_day_pct.size
  local range = buffer(offset, length)
  local raw = hkex_hkexsecurities_combinedretrans_omd_v1_48.net_chg_prev_day_pct.parse(range)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.net_chg_prev_day_pct.translate(raw)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.net_chg_prev_day_pct.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.net_chg_prev_day_pct, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- New Seq No: New sequence number. Always set to 1.

hkex_hkexsecurities_combinedretrans_omd_v1_48.new_seq_no = {}

-- Size: New Seq No
hkex_hkexsecurities_combinedretrans_omd_v1_48.new_seq_no.size = 4

-- Parse: New Seq No
hkex_hkexsecurities_combinedretrans_omd_v1_48.new_seq_no.parse = TvbRange.le_uint

-- Display: New Seq No
hkex_hkexsecurities_combinedretrans_omd_v1_48.new_seq_no.display = function(value)
  return "New Seq No: "..value
end

-- Dissect: New Seq No
hkex_hkexsecurities_combinedretrans_omd_v1_48.new_seq_no.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.new_seq_no.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.new_seq_no.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.new_seq_no.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.new_seq_no, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- News Id: Unique number for the news page within each NewsType.

hkex_hkexsecurities_combinedretrans_omd_v1_48.news_id = {}

-- Size: News Id
hkex_hkexsecurities_combinedretrans_omd_v1_48.news_id.size = 3

-- Display: News Id
hkex_hkexsecurities_combinedretrans_omd_v1_48.news_id.display = function(value)
  return "News Id: "..value
end

-- Dissect: News Id
hkex_hkexsecurities_combinedretrans_omd_v1_48.news_id.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.news_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.news_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.news_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- News Line Ascii: News line. ASCII encoded if NewsType is EXN, Unicode UTF-16LE encoded if
-- NewsType is EXC.

hkex_hkexsecurities_combinedretrans_omd_v1_48.news_line_ascii = {}

-- Size: News Line Ascii
hkex_hkexsecurities_combinedretrans_omd_v1_48.news_line_ascii.size = 160

-- Display: News Line Ascii
hkex_hkexsecurities_combinedretrans_omd_v1_48.news_line_ascii.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "News Line Ascii: No Value"
  end

  return "News Line Ascii: "..value
end

-- Dissect: News Line Ascii
hkex_hkexsecurities_combinedretrans_omd_v1_48.news_line_ascii.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.news_line_ascii.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.news_line_ascii.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.news_line_ascii, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- News Line Utf16: News line. ASCII encoded if NewsType is EXN, Unicode UTF-16LE encoded if
-- NewsType is EXC.

hkex_hkexsecurities_combinedretrans_omd_v1_48.news_line_utf16 = {}

-- Size: News Line Utf16
hkex_hkexsecurities_combinedretrans_omd_v1_48.news_line_utf16.size = 160

-- Parse: News Line Utf16
hkex_hkexsecurities_combinedretrans_omd_v1_48.news_line_utf16.parse = TvbRange.string

-- Display: News Line Utf16
hkex_hkexsecurities_combinedretrans_omd_v1_48.news_line_utf16.display = function(value)
  return "News Line Utf16: "..value
end

-- Dissect: News Line Utf16
hkex_hkexsecurities_combinedretrans_omd_v1_48.news_line_utf16.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.news_line_utf16.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.news_line_utf16.parse(range, ENC_UTF_16 + ENC_LITTLE_ENDIAN)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.news_line_utf16.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.news_line_utf16, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- News Type: Type of Exchange news.

hkex_hkexsecurities_combinedretrans_omd_v1_48.news_type = {}

-- Size: News Type
hkex_hkexsecurities_combinedretrans_omd_v1_48.news_type.size = 3

-- Display: News Type
hkex_hkexsecurities_combinedretrans_omd_v1_48.news_type.labels = {
  ["EXN"] = "News Type: Exchange News (EXN)",
  ["EXC"] = "News Type: Chinese Exchange News (EXC)",
}

hkex_hkexsecurities_combinedretrans_omd_v1_48.news_type.display = function(value)
  return hkex_hkexsecurities_combinedretrans_omd_v1_48.news_type.labels[value] or "News Type: Unknown("..value..")"
end

-- Dissect: News Type
hkex_hkexsecurities_combinedretrans_omd_v1_48.news_type.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.news_type.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.news_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.news_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- No Entries: Number of book entries within the message.

hkex_hkexsecurities_combinedretrans_omd_v1_48.no_entries = {}

-- Size: No Entries
hkex_hkexsecurities_combinedretrans_omd_v1_48.no_entries.size = 1

-- Parse: No Entries
hkex_hkexsecurities_combinedretrans_omd_v1_48.no_entries.parse = TvbRange.uint

-- Display: No Entries
hkex_hkexsecurities_combinedretrans_omd_v1_48.no_entries.display = function(value)
  return "No Entries: "..value
end

-- Dissect: No Entries
hkex_hkexsecurities_combinedretrans_omd_v1_48.no_entries.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.no_entries.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.no_entries.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.no_entries.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.no_entries, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- No Liquidity Providers: Number of liquidity providers within this message. 1 to 50.

hkex_hkexsecurities_combinedretrans_omd_v1_48.no_liquidity_providers = {}

-- Size: No Liquidity Providers
hkex_hkexsecurities_combinedretrans_omd_v1_48.no_liquidity_providers.size = 2

-- Parse: No Liquidity Providers
hkex_hkexsecurities_combinedretrans_omd_v1_48.no_liquidity_providers.parse = TvbRange.le_uint

-- Display: No Liquidity Providers
hkex_hkexsecurities_combinedretrans_omd_v1_48.no_liquidity_providers.display = function(value)
  return "No Liquidity Providers: "..value
end

-- Dissect: No Liquidity Providers
hkex_hkexsecurities_combinedretrans_omd_v1_48.no_liquidity_providers.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.no_liquidity_providers.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.no_liquidity_providers.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.no_liquidity_providers.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.no_liquidity_providers, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- No Market Codes: Number of Market segment identifiers within this message. 0 to 4.

hkex_hkexsecurities_combinedretrans_omd_v1_48.no_market_codes = {}

-- Size: No Market Codes
hkex_hkexsecurities_combinedretrans_omd_v1_48.no_market_codes.size = 2

-- Parse: No Market Codes
hkex_hkexsecurities_combinedretrans_omd_v1_48.no_market_codes.parse = TvbRange.le_uint

-- Display: No Market Codes
hkex_hkexsecurities_combinedretrans_omd_v1_48.no_market_codes.display = function(value)
  return "No Market Codes: "..value
end

-- Dissect: No Market Codes
hkex_hkexsecurities_combinedretrans_omd_v1_48.no_market_codes.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.no_market_codes.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.no_market_codes.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.no_market_codes.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.no_market_codes, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- No News Lines: Number of news lines. Maximum of 10 lines per news page currently supported.

hkex_hkexsecurities_combinedretrans_omd_v1_48.no_news_lines = {}

-- Size: No News Lines
hkex_hkexsecurities_combinedretrans_omd_v1_48.no_news_lines.size = 2

-- Parse: No News Lines
hkex_hkexsecurities_combinedretrans_omd_v1_48.no_news_lines.parse = TvbRange.le_uint

-- Display: No News Lines
hkex_hkexsecurities_combinedretrans_omd_v1_48.no_news_lines.display = function(value)
  return "No News Lines: "..value
end

-- Dissect: No News Lines
hkex_hkexsecurities_combinedretrans_omd_v1_48.no_news_lines.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.no_news_lines.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.no_news_lines.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.no_news_lines.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.no_news_lines, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- No Security Codes: Number of security codes within this message. 0 to 200.

hkex_hkexsecurities_combinedretrans_omd_v1_48.no_security_codes = {}

-- Size: No Security Codes
hkex_hkexsecurities_combinedretrans_omd_v1_48.no_security_codes.size = 2

-- Parse: No Security Codes
hkex_hkexsecurities_combinedretrans_omd_v1_48.no_security_codes.parse = TvbRange.le_uint

-- Display: No Security Codes
hkex_hkexsecurities_combinedretrans_omd_v1_48.no_security_codes.display = function(value)
  return "No Security Codes: "..value
end

-- Dissect: No Security Codes
hkex_hkexsecurities_combinedretrans_omd_v1_48.no_security_codes.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.no_security_codes.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.no_security_codes.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.no_security_codes.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.no_security_codes, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- No Underlying Securities: Number of underlying securities if the underlying security is defined
-- in Security Definition (11) message. 0 for structured product of which the underlying is not a
-- security defined in Security Definition, 1 for structured product of which the underlying is
-- defined.

hkex_hkexsecurities_combinedretrans_omd_v1_48.no_underlying_securities = {}

-- Size: No Underlying Securities
hkex_hkexsecurities_combinedretrans_omd_v1_48.no_underlying_securities.size = 2

-- Parse: No Underlying Securities
hkex_hkexsecurities_combinedretrans_omd_v1_48.no_underlying_securities.parse = TvbRange.le_uint

-- Display: No Underlying Securities
hkex_hkexsecurities_combinedretrans_omd_v1_48.no_underlying_securities.display = function(value)
  return "No Underlying Securities: "..value
end

-- Dissect: No Underlying Securities
hkex_hkexsecurities_combinedretrans_omd_v1_48.no_underlying_securities.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.no_underlying_securities.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.no_underlying_securities.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.no_underlying_securities.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.no_underlying_securities, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- No Warrants Per Entitlement: Number of warrants per entitlement. Not applicable if Entitlement =
-- 0.

hkex_hkexsecurities_combinedretrans_omd_v1_48.no_warrants_per_entitlement = {}

-- Size: No Warrants Per Entitlement
hkex_hkexsecurities_combinedretrans_omd_v1_48.no_warrants_per_entitlement.size = 4

-- Parse: No Warrants Per Entitlement
hkex_hkexsecurities_combinedretrans_omd_v1_48.no_warrants_per_entitlement.parse = TvbRange.le_uint

-- Display: No Warrants Per Entitlement
hkex_hkexsecurities_combinedretrans_omd_v1_48.no_warrants_per_entitlement.display = function(value)
  return "No Warrants Per Entitlement: "..value
end

-- Dissect: No Warrants Per Entitlement
hkex_hkexsecurities_combinedretrans_omd_v1_48.no_warrants_per_entitlement.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.no_warrants_per_entitlement.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.no_warrants_per_entitlement.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.no_warrants_per_entitlement.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.no_warrants_per_entitlement, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Nominal Price: Nominal price of a security. 3 implied decimal places. May be 0 in specific cases
-- (e.g. no reference price).

hkex_hkexsecurities_combinedretrans_omd_v1_48.nominal_price = {}

-- Size: Nominal Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.nominal_price.size = 4

-- Parse: Nominal Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.nominal_price.parse = TvbRange.le_int

-- Display: Nominal Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.nominal_price.display = function(value)
  return "Nominal Price: "..value
end

-- Translate: Nominal Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.nominal_price.translate = function(raw)
  return raw/1000
end

-- Dissect: Nominal Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.nominal_price.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.nominal_price.size
  local range = buffer(offset, length)
  local raw = hkex_hkexsecurities_combinedretrans_omd_v1_48.nominal_price.parse(range)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.nominal_price.translate(raw)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.nominal_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.nominal_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Number Of Orders: Number of orders.

hkex_hkexsecurities_combinedretrans_omd_v1_48.number_of_orders = {}

-- Size: Number Of Orders
hkex_hkexsecurities_combinedretrans_omd_v1_48.number_of_orders.size = 4

-- Parse: Number Of Orders
hkex_hkexsecurities_combinedretrans_omd_v1_48.number_of_orders.parse = TvbRange.le_uint

-- Display: Number Of Orders
hkex_hkexsecurities_combinedretrans_omd_v1_48.number_of_orders.display = function(value)
  return "Number Of Orders: "..value
end

-- Dissect: Number Of Orders
hkex_hkexsecurities_combinedretrans_omd_v1_48.number_of_orders.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.number_of_orders.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.number_of_orders.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.number_of_orders.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.number_of_orders, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Number Of Securities: Number of securities within the market segment.

hkex_hkexsecurities_combinedretrans_omd_v1_48.number_of_securities = {}

-- Size: Number Of Securities
hkex_hkexsecurities_combinedretrans_omd_v1_48.number_of_securities.size = 4

-- Parse: Number Of Securities
hkex_hkexsecurities_combinedretrans_omd_v1_48.number_of_securities.parse = TvbRange.le_uint

-- Display: Number Of Securities
hkex_hkexsecurities_combinedretrans_omd_v1_48.number_of_securities.display = function(value)
  return "Number Of Securities: "..value
end

-- Dissect: Number Of Securities
hkex_hkexsecurities_combinedretrans_omd_v1_48.number_of_securities.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.number_of_securities.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.number_of_securities.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.number_of_securities.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.number_of_securities, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Number Of Trades: Total Number of Trades performed on the given instrument.

hkex_hkexsecurities_combinedretrans_omd_v1_48.number_of_trades = {}

-- Size: Number Of Trades
hkex_hkexsecurities_combinedretrans_omd_v1_48.number_of_trades.size = 4

-- Parse: Number Of Trades
hkex_hkexsecurities_combinedretrans_omd_v1_48.number_of_trades.parse = TvbRange.le_uint

-- Display: Number Of Trades
hkex_hkexsecurities_combinedretrans_omd_v1_48.number_of_trades.display = function(value)
  return "Number Of Trades: "..value
end

-- Dissect: Number Of Trades
hkex_hkexsecurities_combinedretrans_omd_v1_48.number_of_trades.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.number_of_trades.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.number_of_trades.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.number_of_trades.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.number_of_trades, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Opening Value: First value for an index. 4 implied decimal places.

hkex_hkexsecurities_combinedretrans_omd_v1_48.opening_value = {}

-- Size: Opening Value
hkex_hkexsecurities_combinedretrans_omd_v1_48.opening_value.size = 8

-- Parse: Opening Value
hkex_hkexsecurities_combinedretrans_omd_v1_48.opening_value.parse = TvbRange.le_int64

-- Display: Opening Value
hkex_hkexsecurities_combinedretrans_omd_v1_48.opening_value.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Opening Value: No Value"
  end

  return "Opening Value: "..value
end

-- Translate: Opening Value
hkex_hkexsecurities_combinedretrans_omd_v1_48.opening_value.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/10000
end

-- Dissect: Opening Value
hkex_hkexsecurities_combinedretrans_omd_v1_48.opening_value.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.opening_value.size
  local range = buffer(offset, length)
  local raw = hkex_hkexsecurities_combinedretrans_omd_v1_48.opening_value.parse(range)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.opening_value.translate(raw)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.opening_value.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.opening_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Book Position: Order rank information for the order position within the order book for each
-- security.

hkex_hkexsecurities_combinedretrans_omd_v1_48.order_book_position = {}

-- Size: Order Book Position
hkex_hkexsecurities_combinedretrans_omd_v1_48.order_book_position.size = 4

-- Parse: Order Book Position
hkex_hkexsecurities_combinedretrans_omd_v1_48.order_book_position.parse = TvbRange.le_int

-- Display: Order Book Position
hkex_hkexsecurities_combinedretrans_omd_v1_48.order_book_position.display = function(value)
  return "Order Book Position: "..value
end

-- Dissect: Order Book Position
hkex_hkexsecurities_combinedretrans_omd_v1_48.order_book_position.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.order_book_position.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.order_book_position.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.order_book_position.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.order_book_position, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Id: Unique identifier for each order performed within the trading day.

hkex_hkexsecurities_combinedretrans_omd_v1_48.order_id = {}

-- Size: Order Id
hkex_hkexsecurities_combinedretrans_omd_v1_48.order_id.size = 8

-- Parse: Order Id
hkex_hkexsecurities_combinedretrans_omd_v1_48.order_id.parse = TvbRange.le_uint64

-- Display: Order Id
hkex_hkexsecurities_combinedretrans_omd_v1_48.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
hkex_hkexsecurities_combinedretrans_omd_v1_48.order_id.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.order_id.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.order_id.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.order_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Imbalance Direction: Indicates the imbalance direction when the matchable buy quantity and
-- sell quantity at IEP are not equal.

hkex_hkexsecurities_combinedretrans_omd_v1_48.order_imbalance_direction = {}

-- Size: Order Imbalance Direction
hkex_hkexsecurities_combinedretrans_omd_v1_48.order_imbalance_direction.size = 1

-- Parse: Order Imbalance Direction
hkex_hkexsecurities_combinedretrans_omd_v1_48.order_imbalance_direction.parse = TvbRange.string

-- Display: Order Imbalance Direction
hkex_hkexsecurities_combinedretrans_omd_v1_48.order_imbalance_direction.display = function(value)
  if value == "N" then
    return "Order Imbalance Direction: Buy Equals Sell (N)"
  end
  if value == "B" then
    return "Order Imbalance Direction: Buy Surplus (B)"
  end
  if value == "S" then
    return "Order Imbalance Direction: Sell Surplus (S)"
  end
  if value == " " then
    return "Order Imbalance Direction: Not Applicable Iep Not Available (<whitespace>)"
  end

  return "Order Imbalance Direction: Unknown("..value..")"
end

-- Dissect: Order Imbalance Direction
hkex_hkexsecurities_combinedretrans_omd_v1_48.order_imbalance_direction.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.order_imbalance_direction.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.order_imbalance_direction.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.order_imbalance_direction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.order_imbalance_direction, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Imbalance Quantity: The absolute difference between the matchable buy quantity and sell
-- quantity at IEP. Value should be ignored if Order Imbalance Direction is space.

hkex_hkexsecurities_combinedretrans_omd_v1_48.order_imbalance_quantity = {}

-- Size: Order Imbalance Quantity
hkex_hkexsecurities_combinedretrans_omd_v1_48.order_imbalance_quantity.size = 8

-- Parse: Order Imbalance Quantity
hkex_hkexsecurities_combinedretrans_omd_v1_48.order_imbalance_quantity.parse = TvbRange.le_uint64

-- Display: Order Imbalance Quantity
hkex_hkexsecurities_combinedretrans_omd_v1_48.order_imbalance_quantity.display = function(value)
  return "Order Imbalance Quantity: "..value
end

-- Dissect: Order Imbalance Quantity
hkex_hkexsecurities_combinedretrans_omd_v1_48.order_imbalance_quantity.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.order_imbalance_quantity.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.order_imbalance_quantity.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.order_imbalance_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.order_imbalance_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Type: Order type.

hkex_hkexsecurities_combinedretrans_omd_v1_48.order_type = {}

-- Size: Order Type
hkex_hkexsecurities_combinedretrans_omd_v1_48.order_type.size = 1

-- Parse: Order Type
hkex_hkexsecurities_combinedretrans_omd_v1_48.order_type.parse = TvbRange.string

-- Display: Order Type
hkex_hkexsecurities_combinedretrans_omd_v1_48.order_type.labels = {
  ["1"] = "Order Type: Market (1)",
  ["2"] = "Order Type: Limit (2)",
}

hkex_hkexsecurities_combinedretrans_omd_v1_48.order_type.display = function(value)
  return hkex_hkexsecurities_combinedretrans_omd_v1_48.order_type.labels[value] or "Order Type: Unknown("..value..")"
end

-- Dissect: Order Type
hkex_hkexsecurities_combinedretrans_omd_v1_48.order_type.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.order_type.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.order_type.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.order_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.order_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Pkt Size: Size of the packet including this field

hkex_hkexsecurities_combinedretrans_omd_v1_48.pkt_size = {}

-- Size: Pkt Size
hkex_hkexsecurities_combinedretrans_omd_v1_48.pkt_size.size = 2

-- Parse: Pkt Size
hkex_hkexsecurities_combinedretrans_omd_v1_48.pkt_size.parse = TvbRange.le_uint

-- Display: Pkt Size
hkex_hkexsecurities_combinedretrans_omd_v1_48.pkt_size.display = function(value)
  return "Pkt Size: "..value
end

-- Dissect: Pkt Size
hkex_hkexsecurities_combinedretrans_omd_v1_48.pkt_size.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.pkt_size.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.pkt_size.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.pkt_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.pkt_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Pos Flag: Indicates whether Pre-Opening Session (POS) is applicable to the security.

hkex_hkexsecurities_combinedretrans_omd_v1_48.pos_flag = {}

-- Size: Pos Flag
hkex_hkexsecurities_combinedretrans_omd_v1_48.pos_flag.size = 1

-- Parse: Pos Flag
hkex_hkexsecurities_combinedretrans_omd_v1_48.pos_flag.parse = TvbRange.string

-- Display: Pos Flag
hkex_hkexsecurities_combinedretrans_omd_v1_48.pos_flag.labels = {
  ["Y"] = "Pos Flag: Pos Applicable (Y)",
  ["N"] = "Pos Flag: Pos Not Applicable (N)",
}

hkex_hkexsecurities_combinedretrans_omd_v1_48.pos_flag.display = function(value)
  return hkex_hkexsecurities_combinedretrans_omd_v1_48.pos_flag.labels[value] or "Pos Flag: Unknown("..value..")"
end

-- Dissect: Pos Flag
hkex_hkexsecurities_combinedretrans_omd_v1_48.pos_flag.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.pos_flag.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.pos_flag.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.pos_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.pos_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Pos Lower Limit: Lower price limit of all orders in POS Order Input period, and At-auction Limit
-- buy order in POS No Cancellation and Random Matching periods. 3 implied decimal places. 0 means
-- Not available.

hkex_hkexsecurities_combinedretrans_omd_v1_48.pos_lower_limit = {}

-- Size: Pos Lower Limit
hkex_hkexsecurities_combinedretrans_omd_v1_48.pos_lower_limit.size = 4

-- Parse: Pos Lower Limit
hkex_hkexsecurities_combinedretrans_omd_v1_48.pos_lower_limit.parse = TvbRange.le_int

-- Display: Pos Lower Limit
hkex_hkexsecurities_combinedretrans_omd_v1_48.pos_lower_limit.display = function(raw, value)
  -- Check null sentinel value
  if raw == 0 then
    return "Pos Lower Limit: Not Available"
  end

  return "Pos Lower Limit: "..value
end

-- Translate: Pos Lower Limit
hkex_hkexsecurities_combinedretrans_omd_v1_48.pos_lower_limit.translate = function(raw)
  -- Check null sentinel value
  if raw == 0 then
    return 0/0
  end

  return raw/1000
end

-- Dissect: Pos Lower Limit
hkex_hkexsecurities_combinedretrans_omd_v1_48.pos_lower_limit.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.pos_lower_limit.size
  local range = buffer(offset, length)
  local raw = hkex_hkexsecurities_combinedretrans_omd_v1_48.pos_lower_limit.parse(range)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.pos_lower_limit.translate(raw)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.pos_lower_limit.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.pos_lower_limit, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Pos Upper Limit: Upper price limit of all orders in POS Order Input period, and At-auction Limit
-- sell order in POS No Cancellation and Random Matching periods. 3 implied decimal places. 0 means
-- Not available.

hkex_hkexsecurities_combinedretrans_omd_v1_48.pos_upper_limit = {}

-- Size: Pos Upper Limit
hkex_hkexsecurities_combinedretrans_omd_v1_48.pos_upper_limit.size = 4

-- Parse: Pos Upper Limit
hkex_hkexsecurities_combinedretrans_omd_v1_48.pos_upper_limit.parse = TvbRange.le_int

-- Display: Pos Upper Limit
hkex_hkexsecurities_combinedretrans_omd_v1_48.pos_upper_limit.display = function(raw, value)
  -- Check null sentinel value
  if raw == 0 then
    return "Pos Upper Limit: Not Available"
  end

  return "Pos Upper Limit: "..value
end

-- Translate: Pos Upper Limit
hkex_hkexsecurities_combinedretrans_omd_v1_48.pos_upper_limit.translate = function(raw)
  -- Check null sentinel value
  if raw == 0 then
    return 0/0
  end

  return raw/1000
end

-- Dissect: Pos Upper Limit
hkex_hkexsecurities_combinedretrans_omd_v1_48.pos_upper_limit.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.pos_upper_limit.size
  local range = buffer(offset, length)
  local raw = hkex_hkexsecurities_combinedretrans_omd_v1_48.pos_upper_limit.parse(range)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.pos_upper_limit.translate(raw)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.pos_upper_limit.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.pos_upper_limit, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Previous Closing Price: Previous closing price of the security, or NAV published by issuer for
-- ETF or L&I Product on the trading day before its first day listing. 3 implied decimal places.

hkex_hkexsecurities_combinedretrans_omd_v1_48.previous_closing_price = {}

-- Size: Previous Closing Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.previous_closing_price.size = 4

-- Parse: Previous Closing Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.previous_closing_price.parse = TvbRange.le_int

-- Display: Previous Closing Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.previous_closing_price.display = function(value)
  return "Previous Closing Price: "..value
end

-- Translate: Previous Closing Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.previous_closing_price.translate = function(raw)
  return raw/1000
end

-- Dissect: Previous Closing Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.previous_closing_price.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.previous_closing_price.size
  local range = buffer(offset, length)
  local raw = hkex_hkexsecurities_combinedretrans_omd_v1_48.previous_closing_price.parse(range)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.previous_closing_price.translate(raw)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.previous_closing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.previous_closing_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Previous Ses Close: Previous session closing value (previous day for CSI, CES, S&P; previous
-- session for HSI and TR). 4 implied decimal places.

hkex_hkexsecurities_combinedretrans_omd_v1_48.previous_ses_close = {}

-- Size: Previous Ses Close
hkex_hkexsecurities_combinedretrans_omd_v1_48.previous_ses_close.size = 8

-- Parse: Previous Ses Close
hkex_hkexsecurities_combinedretrans_omd_v1_48.previous_ses_close.parse = TvbRange.le_int64

-- Display: Previous Ses Close
hkex_hkexsecurities_combinedretrans_omd_v1_48.previous_ses_close.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Previous Ses Close: No Value"
  end

  return "Previous Ses Close: "..value
end

-- Translate: Previous Ses Close
hkex_hkexsecurities_combinedretrans_omd_v1_48.previous_ses_close.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/10000
end

-- Dissect: Previous Ses Close
hkex_hkexsecurities_combinedretrans_omd_v1_48.previous_ses_close.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.previous_ses_close.size
  local range = buffer(offset, length)
  local raw = hkex_hkexsecurities_combinedretrans_omd_v1_48.previous_ses_close.parse(range)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.previous_ses_close.translate(raw)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.previous_ses_close.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.previous_ses_close, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price: Price. 3 implied decimal places.

hkex_hkexsecurities_combinedretrans_omd_v1_48.price = {}

-- Size: Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.price.size = 4

-- Parse: Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.price.parse = TvbRange.le_int

-- Display: Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.price.translate = function(raw)
  return raw/1000
end

-- Dissect: Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.price.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.price.size
  local range = buffer(offset, length)
  local raw = hkex_hkexsecurities_combinedretrans_omd_v1_48.price.parse(range)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.price.translate(raw)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Level: Price level.

hkex_hkexsecurities_combinedretrans_omd_v1_48.price_level = {}

-- Size: Price Level
hkex_hkexsecurities_combinedretrans_omd_v1_48.price_level.size = 1

-- Parse: Price Level
hkex_hkexsecurities_combinedretrans_omd_v1_48.price_level.parse = TvbRange.uint

-- Display: Price Level
hkex_hkexsecurities_combinedretrans_omd_v1_48.price_level.display = function(value)
  return "Price Level: "..value
end

-- Dissect: Price Level
hkex_hkexsecurities_combinedretrans_omd_v1_48.price_level.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.price_level.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.price_level.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.price_level.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.price_level, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Product Type: Product type of the security.

hkex_hkexsecurities_combinedretrans_omd_v1_48.product_type = {}

-- Size: Product Type
hkex_hkexsecurities_combinedretrans_omd_v1_48.product_type.size = 1

-- Parse: Product Type
hkex_hkexsecurities_combinedretrans_omd_v1_48.product_type.parse = TvbRange.uint

-- Display: Product Type
hkex_hkexsecurities_combinedretrans_omd_v1_48.product_type.labels = {
  [1] = "Product Type: Equity Ordinary Shares (1)",
  [2] = "Product Type: Equity Preference Shares (2)",
  [6] = "Product Type: Equity Rights (6)",
  [7] = "Product Type: Equity Depository Receipt Hdr Ordinary Shares (7)",
  [12] = "Product Type: Equity Depository Receipt Hdr Preference Shares (12)",
  [24] = "Product Type: Equity Spac Shares (24)",
  [3] = "Product Type: Warrant Derivative Warrant Dw (3)",
  [11] = "Product Type: Warrant Callable Bull Bear Contract Cbbc (11)",
  [13] = "Product Type: Warrant Equity Warrant (13)",
  [15] = "Product Type: Warrant Inline Warrant (15)",
  [21] = "Product Type: Warrant Spac Warrants (21)",
  [4] = "Product Type: Bond Debt Security (4)",
  [8] = "Product Type: Trust Real Estate Investment Trust Reit (8)",
  [9] = "Product Type: Trust Other Unit Trusts (9)",
  [10] = "Product Type: Trust Leveraged And Inverse Product Lip (10)",
  [16] = "Product Type: Trust Equity Etf (16)",
  [17] = "Product Type: Trust Fixed Income And Money Market Etf (17)",
  [18] = "Product Type: Trust Commodities Etf (18)",
  [99] = "Product Type: Others None Of The Above (99)",
}

hkex_hkexsecurities_combinedretrans_omd_v1_48.product_type.display = function(value)
  return hkex_hkexsecurities_combinedretrans_omd_v1_48.product_type.labels[value] or "Product Type: Unknown("..value..")"
end

-- Dissect: Product Type
hkex_hkexsecurities_combinedretrans_omd_v1_48.product_type.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.product_type.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.product_type.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.product_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.product_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quantity: Number of shares.

hkex_hkexsecurities_combinedretrans_omd_v1_48.quantity = {}

-- Size: Quantity
hkex_hkexsecurities_combinedretrans_omd_v1_48.quantity.size = 4

-- Parse: Quantity
hkex_hkexsecurities_combinedretrans_omd_v1_48.quantity.parse = TvbRange.le_uint

-- Display: Quantity
hkex_hkexsecurities_combinedretrans_omd_v1_48.quantity.display = function(value)
  return "Quantity: "..value
end

-- Dissect: Quantity
hkex_hkexsecurities_combinedretrans_omd_v1_48.quantity.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.quantity.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.quantity.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reference Price: Reference price of the security for order input in POS and CAS. 3 implied
-- decimal places. 0 if the reference price is not available.

hkex_hkexsecurities_combinedretrans_omd_v1_48.reference_price = {}

-- Size: Reference Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.reference_price.size = 4

-- Parse: Reference Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.reference_price.parse = TvbRange.le_int

-- Display: Reference Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.reference_price.display = function(value)
  return "Reference Price: "..value
end

-- Translate: Reference Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.reference_price.translate = function(raw)
  return raw/1000
end

-- Dissect: Reference Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.reference_price.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.reference_price.size
  local range = buffer(offset, length)
  local raw = hkex_hkexsecurities_combinedretrans_omd_v1_48.reference_price.parse(range)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.reference_price.translate(raw)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.reference_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.reference_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Release Time: Release time of the news. Nanoseconds since Unix epoch UTC, precision to the
-- nearest second.

hkex_hkexsecurities_combinedretrans_omd_v1_48.release_time = {}

-- Size: Release Time
hkex_hkexsecurities_combinedretrans_omd_v1_48.release_time.size = 8

-- Parse: Release Time
hkex_hkexsecurities_combinedretrans_omd_v1_48.release_time.parse = TvbRange.le_uint64

-- Dissect: Release Time
hkex_hkexsecurities_combinedretrans_omd_v1_48.release_time.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.release_time.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.release_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.release_time
  if hkex_hkexsecurities_combinedretrans_omd_v1_48.timestamp_format == 3 then field = omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.release_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Retrans Status: Status of the Retransmission response.

hkex_hkexsecurities_combinedretrans_omd_v1_48.retrans_status = {}

-- Size: Retrans Status
hkex_hkexsecurities_combinedretrans_omd_v1_48.retrans_status.size = 1

-- Parse: Retrans Status
hkex_hkexsecurities_combinedretrans_omd_v1_48.retrans_status.parse = TvbRange.uint

-- Display: Retrans Status
hkex_hkexsecurities_combinedretrans_omd_v1_48.retrans_status.labels = {
  [0] = "Retrans Status: Request Accepted (0)",
  [1] = "Retrans Status: Unknown Or Unauthorized Channel Id (1)",
  [2] = "Retrans Status: Messages Not Available (2)",
  [100] = "Retrans Status: Exceeds Maximum Sequence Range (100)",
  [101] = "Retrans Status: Exceeds Maximum Requests In A Day (101)",
}

hkex_hkexsecurities_combinedretrans_omd_v1_48.retrans_status.display = function(value)
  return hkex_hkexsecurities_combinedretrans_omd_v1_48.retrans_status.labels[value] or "Retrans Status: Unknown("..value..")"
end

-- Dissect: Retrans Status
hkex_hkexsecurities_combinedretrans_omd_v1_48.retrans_status.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.retrans_status.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.retrans_status.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.retrans_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.retrans_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Second Filler 1: Padding.

hkex_hkexsecurities_combinedretrans_omd_v1_48.second_filler_1 = {}

-- Size: Second Filler 1
hkex_hkexsecurities_combinedretrans_omd_v1_48.second_filler_1.size = 1

-- Parse: Second Filler 1
hkex_hkexsecurities_combinedretrans_omd_v1_48.second_filler_1.parse = TvbRange.bytes

-- Display: Second Filler 1
hkex_hkexsecurities_combinedretrans_omd_v1_48.second_filler_1.display = function(value)
  return "Second Filler 1: "..value
end

-- Dissect: Second Filler 1
hkex_hkexsecurities_combinedretrans_omd_v1_48.second_filler_1.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.second_filler_1.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.second_filler_1.parse(range):tohex(false, " ")
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.second_filler_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.second_filler_1, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Second Filler 2: Padding.

hkex_hkexsecurities_combinedretrans_omd_v1_48.second_filler_2 = {}

-- Size: Second Filler 2
hkex_hkexsecurities_combinedretrans_omd_v1_48.second_filler_2.size = 2

-- Parse: Second Filler 2
hkex_hkexsecurities_combinedretrans_omd_v1_48.second_filler_2.parse = TvbRange.bytes

-- Display: Second Filler 2
hkex_hkexsecurities_combinedretrans_omd_v1_48.second_filler_2.display = function(value)
  return "Second Filler 2: "..value
end

-- Dissect: Second Filler 2
hkex_hkexsecurities_combinedretrans_omd_v1_48.second_filler_2.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.second_filler_2.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.second_filler_2.parse(range):tohex(false, " ")
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.second_filler_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.second_filler_2, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Security Code: Uniquely identifies a security available for trading.

hkex_hkexsecurities_combinedretrans_omd_v1_48.security_code = {}

-- Size: Security Code
hkex_hkexsecurities_combinedretrans_omd_v1_48.security_code.size = 4

-- Parse: Security Code
hkex_hkexsecurities_combinedretrans_omd_v1_48.security_code.parse = TvbRange.le_uint

-- Display: Security Code
hkex_hkexsecurities_combinedretrans_omd_v1_48.security_code.display = function(value)
  return "Security Code: "..value
end

-- Dissect: Security Code
hkex_hkexsecurities_combinedretrans_omd_v1_48.security_code.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.security_code.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.security_code.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.security_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.security_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Security Name Gb: Security name in Simplified Chinese using Unicode UTF-16LE encoding.

hkex_hkexsecurities_combinedretrans_omd_v1_48.security_name_gb = {}

-- Size: Security Name Gb
hkex_hkexsecurities_combinedretrans_omd_v1_48.security_name_gb.size = 60

-- Parse: Security Name Gb
hkex_hkexsecurities_combinedretrans_omd_v1_48.security_name_gb.parse = TvbRange.string

-- Display: Security Name Gb
hkex_hkexsecurities_combinedretrans_omd_v1_48.security_name_gb.display = function(value)
  return "Security Name Gb: "..value
end

-- Dissect: Security Name Gb
hkex_hkexsecurities_combinedretrans_omd_v1_48.security_name_gb.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.security_name_gb.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.security_name_gb.parse(range, ENC_UTF_16 + ENC_LITTLE_ENDIAN)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.security_name_gb.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.security_name_gb, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Security Name Gccs: Security name in Traditional Chinese using Unicode UTF-16LE encoding.

hkex_hkexsecurities_combinedretrans_omd_v1_48.security_name_gccs = {}

-- Size: Security Name Gccs
hkex_hkexsecurities_combinedretrans_omd_v1_48.security_name_gccs.size = 60

-- Parse: Security Name Gccs
hkex_hkexsecurities_combinedretrans_omd_v1_48.security_name_gccs.parse = TvbRange.string

-- Display: Security Name Gccs
hkex_hkexsecurities_combinedretrans_omd_v1_48.security_name_gccs.display = function(value)
  return "Security Name Gccs: "..value
end

-- Dissect: Security Name Gccs
hkex_hkexsecurities_combinedretrans_omd_v1_48.security_name_gccs.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.security_name_gccs.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.security_name_gccs.parse(range, ENC_UTF_16 + ENC_LITTLE_ENDIAN)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.security_name_gccs.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.security_name_gccs, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Security Short Name: Security short name.

hkex_hkexsecurities_combinedretrans_omd_v1_48.security_short_name = {}

-- Size: Security Short Name
hkex_hkexsecurities_combinedretrans_omd_v1_48.security_short_name.size = 40

-- Display: Security Short Name
hkex_hkexsecurities_combinedretrans_omd_v1_48.security_short_name.display = function(value)
  return "Security Short Name: "..value
end

-- Dissect: Security Short Name
hkex_hkexsecurities_combinedretrans_omd_v1_48.security_short_name.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.security_short_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.security_short_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.security_short_name, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sell Turnover: Total turnover of Sell trades from Southbound trading, rounded down to integer.
-- HKD for Southbound; Null for Northbound.

hkex_hkexsecurities_combinedretrans_omd_v1_48.sell_turnover = {}

-- Size: Sell Turnover
hkex_hkexsecurities_combinedretrans_omd_v1_48.sell_turnover.size = 8

-- Parse: Sell Turnover
hkex_hkexsecurities_combinedretrans_omd_v1_48.sell_turnover.parse = TvbRange.le_int64

-- Display: Sell Turnover
hkex_hkexsecurities_combinedretrans_omd_v1_48.sell_turnover.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Sell Turnover: No Value"
  end

  return "Sell Turnover: "..value
end

-- Dissect: Sell Turnover
hkex_hkexsecurities_combinedretrans_omd_v1_48.sell_turnover.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.sell_turnover.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.sell_turnover.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.sell_turnover.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.sell_turnover, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Send Time: Send time field — set to 0 on Tcp retrans per §3.5

hkex_hkexsecurities_combinedretrans_omd_v1_48.send_time = {}

-- Size: Send Time
hkex_hkexsecurities_combinedretrans_omd_v1_48.send_time.size = 8

-- Parse: Send Time
hkex_hkexsecurities_combinedretrans_omd_v1_48.send_time.parse = TvbRange.le_uint64

-- Dissect: Send Time
hkex_hkexsecurities_combinedretrans_omd_v1_48.send_time.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.send_time.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.send_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.send_time
  if hkex_hkexsecurities_combinedretrans_omd_v1_48.timestamp_format == 3 then field = omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.send_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Seq Num: Sequence number field — set to 0 on Tcp retrans per §3.5

hkex_hkexsecurities_combinedretrans_omd_v1_48.seq_num = {}

-- Size: Seq Num
hkex_hkexsecurities_combinedretrans_omd_v1_48.seq_num.size = 4

-- Parse: Seq Num
hkex_hkexsecurities_combinedretrans_omd_v1_48.seq_num.parse = TvbRange.le_uint

-- Display: Seq Num
hkex_hkexsecurities_combinedretrans_omd_v1_48.seq_num.display = function(value)
  return "Seq Num: "..value
end

-- Dissect: Seq Num
hkex_hkexsecurities_combinedretrans_omd_v1_48.seq_num.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.seq_num.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.seq_num.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Session Status: Status of the session.

hkex_hkexsecurities_combinedretrans_omd_v1_48.session_status = {}

-- Size: Session Status
hkex_hkexsecurities_combinedretrans_omd_v1_48.session_status.size = 1

-- Parse: Session Status
hkex_hkexsecurities_combinedretrans_omd_v1_48.session_status.parse = TvbRange.uint

-- Display: Session Status
hkex_hkexsecurities_combinedretrans_omd_v1_48.session_status.labels = {
  [0] = "Session Status: Session Active (0)",
  [5] = "Session Status: Invalid Username Or Ip Address (5)",
  [100] = "Session Status: User Already Connected (100)",
}

hkex_hkexsecurities_combinedretrans_omd_v1_48.session_status.display = function(value)
  return hkex_hkexsecurities_combinedretrans_omd_v1_48.session_status.labels[value] or "Session Status: Unknown("..value..")"
end

-- Dissect: Session Status
hkex_hkexsecurities_combinedretrans_omd_v1_48.session_status.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.session_status.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.session_status.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.session_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.session_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Shares Traded: Number of shares traded for a security.

hkex_hkexsecurities_combinedretrans_omd_v1_48.shares_traded = {}

-- Size: Shares Traded
hkex_hkexsecurities_combinedretrans_omd_v1_48.shares_traded.size = 8

-- Parse: Shares Traded
hkex_hkexsecurities_combinedretrans_omd_v1_48.shares_traded.parse = TvbRange.le_uint64

-- Display: Shares Traded
hkex_hkexsecurities_combinedretrans_omd_v1_48.shares_traded.display = function(value)
  return "Shares Traded: "..value
end

-- Dissect: Shares Traded
hkex_hkexsecurities_combinedretrans_omd_v1_48.shares_traded.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.shares_traded.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.shares_traded.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.shares_traded.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.shares_traded, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Short Sell Flag: Indicator for short-sell authorization.

hkex_hkexsecurities_combinedretrans_omd_v1_48.short_sell_flag = {}

-- Size: Short Sell Flag
hkex_hkexsecurities_combinedretrans_omd_v1_48.short_sell_flag.size = 1

-- Parse: Short Sell Flag
hkex_hkexsecurities_combinedretrans_omd_v1_48.short_sell_flag.parse = TvbRange.string

-- Display: Short Sell Flag
hkex_hkexsecurities_combinedretrans_omd_v1_48.short_sell_flag.labels = {
  ["Y"] = "Short Sell Flag: Short Sell Allowed (Y)",
  ["N"] = "Short Sell Flag: Short Sell Not Allowed (N)",
}

hkex_hkexsecurities_combinedretrans_omd_v1_48.short_sell_flag.display = function(value)
  return hkex_hkexsecurities_combinedretrans_omd_v1_48.short_sell_flag.labels[value] or "Short Sell Flag: Unknown("..value..")"
end

-- Dissect: Short Sell Flag
hkex_hkexsecurities_combinedretrans_omd_v1_48.short_sell_flag.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.short_sell_flag.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.short_sell_flag.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.short_sell_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.short_sell_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Short Sell Shares Traded: Number of short-sell shares traded for a security.

hkex_hkexsecurities_combinedretrans_omd_v1_48.short_sell_shares_traded = {}

-- Size: Short Sell Shares Traded
hkex_hkexsecurities_combinedretrans_omd_v1_48.short_sell_shares_traded.size = 4

-- Parse: Short Sell Shares Traded
hkex_hkexsecurities_combinedretrans_omd_v1_48.short_sell_shares_traded.parse = TvbRange.le_uint

-- Display: Short Sell Shares Traded
hkex_hkexsecurities_combinedretrans_omd_v1_48.short_sell_shares_traded.display = function(value)
  return "Short Sell Shares Traded: "..value
end

-- Dissect: Short Sell Shares Traded
hkex_hkexsecurities_combinedretrans_omd_v1_48.short_sell_shares_traded.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.short_sell_shares_traded.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.short_sell_shares_traded.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.short_sell_shares_traded.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.short_sell_shares_traded, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Short Sell Turnover: Current short-sell turnover for a security. 3 implied decimal places.

hkex_hkexsecurities_combinedretrans_omd_v1_48.short_sell_turnover = {}

-- Size: Short Sell Turnover
hkex_hkexsecurities_combinedretrans_omd_v1_48.short_sell_turnover.size = 8

-- Parse: Short Sell Turnover
hkex_hkexsecurities_combinedretrans_omd_v1_48.short_sell_turnover.parse = TvbRange.le_int64

-- Display: Short Sell Turnover
hkex_hkexsecurities_combinedretrans_omd_v1_48.short_sell_turnover.display = function(value)
  return "Short Sell Turnover: "..value
end

-- Translate: Short Sell Turnover
hkex_hkexsecurities_combinedretrans_omd_v1_48.short_sell_turnover.translate = function(raw)
  return raw:tonumber()/1000
end

-- Dissect: Short Sell Turnover
hkex_hkexsecurities_combinedretrans_omd_v1_48.short_sell_turnover.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.short_sell_turnover.size
  local range = buffer(offset, length)
  local raw = hkex_hkexsecurities_combinedretrans_omd_v1_48.short_sell_turnover.parse(range)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.short_sell_turnover.translate(raw)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.short_sell_turnover.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.short_sell_turnover, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Side: Side of the order.

hkex_hkexsecurities_combinedretrans_omd_v1_48.side = {}

-- Size: Side
hkex_hkexsecurities_combinedretrans_omd_v1_48.side.size = 2

-- Parse: Side
hkex_hkexsecurities_combinedretrans_omd_v1_48.side.parse = TvbRange.le_uint

-- Display: Side
hkex_hkexsecurities_combinedretrans_omd_v1_48.side.labels = {
  [0] = "Side: Bid (0)",
  [1] = "Side: Offer (1)",
}

hkex_hkexsecurities_combinedretrans_omd_v1_48.side.display = function(value)
  return hkex_hkexsecurities_combinedretrans_omd_v1_48.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
hkex_hkexsecurities_combinedretrans_omd_v1_48.side.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.side.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.side.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Spread Table Code: Spread table code of the security.

hkex_hkexsecurities_combinedretrans_omd_v1_48.spread_table_code = {}

-- Size: Spread Table Code
hkex_hkexsecurities_combinedretrans_omd_v1_48.spread_table_code.size = 2

-- Display: Spread Table Code
hkex_hkexsecurities_combinedretrans_omd_v1_48.spread_table_code.labels = {
  ["01"] = "Spread Table Code: Part A (01)",
  ["03"] = "Spread Table Code: Part B (03)",
  ["04"] = "Spread Table Code: For Inline Warrant Same As Part E Up To And Include Hk 1.00 As Per Sehk (04)",
  ["05"] = "Spread Table Code: Part D (05)",
  ["06"] = "Spread Table Code: Part E (06)",
}

hkex_hkexsecurities_combinedretrans_omd_v1_48.spread_table_code.display = function(value)
  return hkex_hkexsecurities_combinedretrans_omd_v1_48.spread_table_code.labels[value] or "Spread Table Code: Unknown("..value..")"
end

-- Dissect: Spread Table Code
hkex_hkexsecurities_combinedretrans_omd_v1_48.spread_table_code.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.spread_table_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.spread_table_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.spread_table_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Stamp Duty Flag: Indicator for stamp duty requirement.

hkex_hkexsecurities_combinedretrans_omd_v1_48.stamp_duty_flag = {}

-- Size: Stamp Duty Flag
hkex_hkexsecurities_combinedretrans_omd_v1_48.stamp_duty_flag.size = 1

-- Parse: Stamp Duty Flag
hkex_hkexsecurities_combinedretrans_omd_v1_48.stamp_duty_flag.parse = TvbRange.string

-- Display: Stamp Duty Flag
hkex_hkexsecurities_combinedretrans_omd_v1_48.stamp_duty_flag.labels = {
  ["Y"] = "Stamp Duty Flag: Stamp Duty Required (Y)",
  ["N"] = "Stamp Duty Flag: Stamp Duty Not Required (N)",
}

hkex_hkexsecurities_combinedretrans_omd_v1_48.stamp_duty_flag.display = function(value)
  return hkex_hkexsecurities_combinedretrans_omd_v1_48.stamp_duty_flag.labels[value] or "Stamp Duty Flag: Unknown("..value..")"
end

-- Dissect: Stamp Duty Flag
hkex_hkexsecurities_combinedretrans_omd_v1_48.stamp_duty_flag.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.stamp_duty_flag.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.stamp_duty_flag.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.stamp_duty_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.stamp_duty_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Start Date Time: Start time of the trading status. Nanoseconds since Unix epoch UTC, precision to
-- the nearest second. 0 if no time is available.

hkex_hkexsecurities_combinedretrans_omd_v1_48.start_date_time = {}

-- Size: Start Date Time
hkex_hkexsecurities_combinedretrans_omd_v1_48.start_date_time.size = 8

-- Parse: Start Date Time
hkex_hkexsecurities_combinedretrans_omd_v1_48.start_date_time.parse = TvbRange.le_uint64

-- Dissect: Start Date Time
hkex_hkexsecurities_combinedretrans_omd_v1_48.start_date_time.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.start_date_time.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.start_date_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.start_date_time
  if hkex_hkexsecurities_combinedretrans_omd_v1_48.timestamp_format == 3 then field = omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.start_date_time_utc end

  if value == UInt64(0x00000000, 0x00000000) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Start Date Time: Not Available")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Stock Connect Market: Markets connected under Stock Connect Program.

hkex_hkexsecurities_combinedretrans_omd_v1_48.stock_connect_market = {}

-- Size: Stock Connect Market
hkex_hkexsecurities_combinedretrans_omd_v1_48.stock_connect_market.size = 2

-- Display: Stock Connect Market
hkex_hkexsecurities_combinedretrans_omd_v1_48.stock_connect_market.labels = {
  ["SH"] = "Stock Connect Market: Shanghai Stock Exchange (SH)",
  ["SZ"] = "Stock Connect Market: Shen Zhen Stock Exchange (SZ)",
}

hkex_hkexsecurities_combinedretrans_omd_v1_48.stock_connect_market.display = function(value)
  return hkex_hkexsecurities_combinedretrans_omd_v1_48.stock_connect_market.labels[value] or "Stock Connect Market: Unknown("..value..")"
end

-- Dissect: Stock Connect Market
hkex_hkexsecurities_combinedretrans_omd_v1_48.stock_connect_market.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.stock_connect_market.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.stock_connect_market.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.stock_connect_market, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Strike Price 1: Strike price of the security if it has only one strike price, or Lower strike
-- price of the security if it has lower and upper strike prices. 3 implied decimal places.

hkex_hkexsecurities_combinedretrans_omd_v1_48.strike_price_1 = {}

-- Size: Strike Price 1
hkex_hkexsecurities_combinedretrans_omd_v1_48.strike_price_1.size = 4

-- Parse: Strike Price 1
hkex_hkexsecurities_combinedretrans_omd_v1_48.strike_price_1.parse = TvbRange.le_int

-- Display: Strike Price 1
hkex_hkexsecurities_combinedretrans_omd_v1_48.strike_price_1.display = function(value)
  return "Strike Price 1: "..value
end

-- Translate: Strike Price 1
hkex_hkexsecurities_combinedretrans_omd_v1_48.strike_price_1.translate = function(raw)
  return raw/1000
end

-- Dissect: Strike Price 1
hkex_hkexsecurities_combinedretrans_omd_v1_48.strike_price_1.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.strike_price_1.size
  local range = buffer(offset, length)
  local raw = hkex_hkexsecurities_combinedretrans_omd_v1_48.strike_price_1.parse(range)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.strike_price_1.translate(raw)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.strike_price_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.strike_price_1, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Strike Price 2: Upper strike price of the security if it has lower and upper strike prices. 3
-- implied decimal places. Value is 0 if the security has only one strike price.

hkex_hkexsecurities_combinedretrans_omd_v1_48.strike_price_2 = {}

-- Size: Strike Price 2
hkex_hkexsecurities_combinedretrans_omd_v1_48.strike_price_2.size = 4

-- Parse: Strike Price 2
hkex_hkexsecurities_combinedretrans_omd_v1_48.strike_price_2.parse = TvbRange.le_int

-- Display: Strike Price 2
hkex_hkexsecurities_combinedretrans_omd_v1_48.strike_price_2.display = function(value)
  return "Strike Price 2: "..value
end

-- Translate: Strike Price 2
hkex_hkexsecurities_combinedretrans_omd_v1_48.strike_price_2.translate = function(raw)
  return raw/1000
end

-- Dissect: Strike Price 2
hkex_hkexsecurities_combinedretrans_omd_v1_48.strike_price_2.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.strike_price_2.size
  local range = buffer(offset, length)
  local raw = hkex_hkexsecurities_combinedretrans_omd_v1_48.strike_price_2.parse(range)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.strike_price_2.translate(raw)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.strike_price_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.strike_price_2, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Style: Style of the warrant.

hkex_hkexsecurities_combinedretrans_omd_v1_48.style = {}

-- Size: Style
hkex_hkexsecurities_combinedretrans_omd_v1_48.style.size = 1

-- Parse: Style
hkex_hkexsecurities_combinedretrans_omd_v1_48.style.parse = TvbRange.string

-- Display: Style
hkex_hkexsecurities_combinedretrans_omd_v1_48.style.display = function(value)
  if value == "A" then
    return "Style: American Style (A)"
  end
  if value == "E" then
    return "Style: European Style (E)"
  end
  if value == " " then
    return "Style: Other (<whitespace>)"
  end

  return "Style: Unknown("..value..")"
end

-- Dissect: Style
hkex_hkexsecurities_combinedretrans_omd_v1_48.style.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.style.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.style.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.style.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.style, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Suspension Indicator: Indicate whether the security is currently halted/suspended for trading.
-- 'Resume' means the security is now available for trading.

hkex_hkexsecurities_combinedretrans_omd_v1_48.suspension_indicator = {}

-- Size: Suspension Indicator
hkex_hkexsecurities_combinedretrans_omd_v1_48.suspension_indicator.size = 1

-- Parse: Suspension Indicator
hkex_hkexsecurities_combinedretrans_omd_v1_48.suspension_indicator.parse = TvbRange.uint

-- Display: Suspension Indicator
hkex_hkexsecurities_combinedretrans_omd_v1_48.suspension_indicator.labels = {
  [2] = "Suspension Indicator: Trading Halt Or Suspend (2)",
  [3] = "Suspension Indicator: Resume (3)",
}

hkex_hkexsecurities_combinedretrans_omd_v1_48.suspension_indicator.display = function(value)
  return hkex_hkexsecurities_combinedretrans_omd_v1_48.suspension_indicator.labels[value] or "Suspension Indicator: Unknown("..value..")"
end

-- Dissect: Suspension Indicator
hkex_hkexsecurities_combinedretrans_omd_v1_48.suspension_indicator.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.suspension_indicator.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.suspension_indicator.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.suspension_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.suspension_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Third Filler 1: Padding.

hkex_hkexsecurities_combinedretrans_omd_v1_48.third_filler_1 = {}

-- Size: Third Filler 1
hkex_hkexsecurities_combinedretrans_omd_v1_48.third_filler_1.size = 1

-- Parse: Third Filler 1
hkex_hkexsecurities_combinedretrans_omd_v1_48.third_filler_1.parse = TvbRange.bytes

-- Display: Third Filler 1
hkex_hkexsecurities_combinedretrans_omd_v1_48.third_filler_1.display = function(value)
  return "Third Filler 1: "..value
end

-- Dissect: Third Filler 1
hkex_hkexsecurities_combinedretrans_omd_v1_48.third_filler_1.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.third_filler_1.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.third_filler_1.parse(range):tohex(false, " ")
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.third_filler_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.third_filler_1, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Third Filler 2: Padding.

hkex_hkexsecurities_combinedretrans_omd_v1_48.third_filler_2 = {}

-- Size: Third Filler 2
hkex_hkexsecurities_combinedretrans_omd_v1_48.third_filler_2.size = 2

-- Parse: Third Filler 2
hkex_hkexsecurities_combinedretrans_omd_v1_48.third_filler_2.parse = TvbRange.bytes

-- Display: Third Filler 2
hkex_hkexsecurities_combinedretrans_omd_v1_48.third_filler_2.display = function(value)
  return "Third Filler 2: "..value
end

-- Dissect: Third Filler 2
hkex_hkexsecurities_combinedretrans_omd_v1_48.third_filler_2.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.third_filler_2.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.third_filler_2.parse(range):tohex(false, " ")
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.third_filler_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.third_filler_2, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ticker Id: Unique identifier per security for each trade ticker generated. Starting from 1,
-- incrementing by 1.

hkex_hkexsecurities_combinedretrans_omd_v1_48.ticker_id = {}

-- Size: Ticker Id
hkex_hkexsecurities_combinedretrans_omd_v1_48.ticker_id.size = 4

-- Parse: Ticker Id
hkex_hkexsecurities_combinedretrans_omd_v1_48.ticker_id.parse = TvbRange.le_uint

-- Display: Ticker Id
hkex_hkexsecurities_combinedretrans_omd_v1_48.ticker_id.display = function(value)
  return "Ticker Id: "..value
end

-- Dissect: Ticker Id
hkex_hkexsecurities_combinedretrans_omd_v1_48.ticker_id.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.ticker_id.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.ticker_id.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.ticker_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.ticker_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Id: Unique identifier per security for each trade performed within the trading system.
-- Starting from 1, incrementing by 1. Reset for each trading day.

hkex_hkexsecurities_combinedretrans_omd_v1_48.trade_id = {}

-- Size: Trade Id
hkex_hkexsecurities_combinedretrans_omd_v1_48.trade_id.size = 4

-- Parse: Trade Id
hkex_hkexsecurities_combinedretrans_omd_v1_48.trade_id.parse = TvbRange.le_uint

-- Display: Trade Id
hkex_hkexsecurities_combinedretrans_omd_v1_48.trade_id.display = function(value)
  return "Trade Id: "..value
end

-- Dissect: Trade Id
hkex_hkexsecurities_combinedretrans_omd_v1_48.trade_id.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.trade_id.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.trade_id.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.trade_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Time: Time of trade. Nanoseconds since Unix epoch UTC. Precision to microsecond.

hkex_hkexsecurities_combinedretrans_omd_v1_48.trade_time = {}

-- Size: Trade Time
hkex_hkexsecurities_combinedretrans_omd_v1_48.trade_time.size = 8

-- Parse: Trade Time
hkex_hkexsecurities_combinedretrans_omd_v1_48.trade_time.parse = TvbRange.le_uint64

-- Dissect: Trade Time
hkex_hkexsecurities_combinedretrans_omd_v1_48.trade_time.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.trade_time.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.trade_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.trade_time
  if hkex_hkexsecurities_combinedretrans_omd_v1_48.timestamp_format == 3 then field = omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.trade_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Direction: Trading Direction.

hkex_hkexsecurities_combinedretrans_omd_v1_48.trading_direction = {}

-- Size: Trading Direction
hkex_hkexsecurities_combinedretrans_omd_v1_48.trading_direction.size = 2

-- Display: Trading Direction
hkex_hkexsecurities_combinedretrans_omd_v1_48.trading_direction.labels = {
  ["NB"] = "Trading Direction: Northbound Trading (NB)",
  ["SB"] = "Trading Direction: Southbound Trading (SB)",
}

hkex_hkexsecurities_combinedretrans_omd_v1_48.trading_direction.display = function(value)
  return hkex_hkexsecurities_combinedretrans_omd_v1_48.trading_direction.labels[value] or "Trading Direction: Unknown("..value..")"
end

-- Dissect: Trading Direction
hkex_hkexsecurities_combinedretrans_omd_v1_48.trading_direction.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.trading_direction.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.trading_direction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.trading_direction, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Ses Control Flag: Indicates how control of trading session and sub-session transitions
-- are performed.

hkex_hkexsecurities_combinedretrans_omd_v1_48.trading_ses_control_flag = {}

-- Size: Trading Ses Control Flag
hkex_hkexsecurities_combinedretrans_omd_v1_48.trading_ses_control_flag.size = 1

-- Parse: Trading Ses Control Flag
hkex_hkexsecurities_combinedretrans_omd_v1_48.trading_ses_control_flag.parse = TvbRange.string

-- Display: Trading Ses Control Flag
hkex_hkexsecurities_combinedretrans_omd_v1_48.trading_ses_control_flag.labels = {
  ["0"] = "Trading Ses Control Flag: Automatic Default (0)",
  ["1"] = "Trading Ses Control Flag: Manual Invalidates The Normal Schedule For The Day (1)",
}

hkex_hkexsecurities_combinedretrans_omd_v1_48.trading_ses_control_flag.display = function(value)
  return hkex_hkexsecurities_combinedretrans_omd_v1_48.trading_ses_control_flag.labels[value] or "Trading Ses Control Flag: Unknown("..value..")"
end

-- Dissect: Trading Ses Control Flag
hkex_hkexsecurities_combinedretrans_omd_v1_48.trading_ses_control_flag.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.trading_ses_control_flag.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.trading_ses_control_flag.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.trading_ses_control_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.trading_ses_control_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Ses Status: Status of the current trading session.

hkex_hkexsecurities_combinedretrans_omd_v1_48.trading_ses_status = {}

-- Size: Trading Ses Status
hkex_hkexsecurities_combinedretrans_omd_v1_48.trading_ses_status.size = 1

-- Parse: Trading Ses Status
hkex_hkexsecurities_combinedretrans_omd_v1_48.trading_ses_status.parse = TvbRange.uint

-- Display: Trading Ses Status
hkex_hkexsecurities_combinedretrans_omd_v1_48.trading_ses_status.labels = {
  [0] = "Trading Ses Status: Unknown For No (0)",
  [10] = "Trading Ses Status: Halted For Ei (10)",
  [20] = "Trading Ses Status: Pre Open For Pos Oi Nw Rm Ma Bl (20)",
  [30] = "Trading Ses Status: Open For Ct And Oc (30)",
  [40] = "Trading Ses Status: Pre Close For Cas Rp Oi Nw Rc Ma (40)",
  [50] = "Trading Ses Status: Closed For Cl (50)",
  [100] = "Trading Ses Status: Day Closed For Dc (100)",
}

hkex_hkexsecurities_combinedretrans_omd_v1_48.trading_ses_status.display = function(value)
  return hkex_hkexsecurities_combinedretrans_omd_v1_48.trading_ses_status.labels[value] or "Trading Ses Status: Unknown("..value..")"
end

-- Dissect: Trading Ses Status
hkex_hkexsecurities_combinedretrans_omd_v1_48.trading_ses_status.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.trading_ses_status.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.trading_ses_status.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.trading_ses_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.trading_ses_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Session Sub Id: Trading session sub-identifier.

hkex_hkexsecurities_combinedretrans_omd_v1_48.trading_session_sub_id = {}

-- Size: Trading Session Sub Id
hkex_hkexsecurities_combinedretrans_omd_v1_48.trading_session_sub_id.size = 1

-- Parse: Trading Session Sub Id
hkex_hkexsecurities_combinedretrans_omd_v1_48.trading_session_sub_id.parse = TvbRange.uint

-- Display: Trading Session Sub Id
hkex_hkexsecurities_combinedretrans_omd_v1_48.trading_session_sub_id.labels = {
  [100] = "Trading Session Sub Id: Not Yet Open No (100)",
  [1] = "Trading Session Sub Id: Pos Order Input Oi (1)",
  [101] = "Trading Session Sub Id: Pos No Cancellation Nw (101)",
  [108] = "Trading Session Sub Id: Pos Random Matching Rm (108)",
  [2] = "Trading Session Sub Id: Pos Order Matching Ma (2)",
  [7] = "Trading Session Sub Id: Blocking Bl (7)",
  [3] = "Trading Session Sub Id: Continuous Trading Ct (3)",
  [105] = "Trading Session Sub Id: Cas Reference Price Fixing Rp (105)",
  [5] = "Trading Session Sub Id: Cas Order Input Oi (5)",
  [106] = "Trading Session Sub Id: Cas No Cancellation Nw (106)",
  [107] = "Trading Session Sub Id: Cas Random Close Rc (107)",
  [4] = "Trading Session Sub Id: Cas Order Matching Ma (4)",
  [102] = "Trading Session Sub Id: Exchange Intervention Ei (102)",
  [103] = "Trading Session Sub Id: Close Cl (103)",
  [104] = "Trading Session Sub Id: Order Cancel Oc (104)",
  [0] = "Trading Session Sub Id: Day Close Dc (0)",
}

hkex_hkexsecurities_combinedretrans_omd_v1_48.trading_session_sub_id.display = function(value)
  return hkex_hkexsecurities_combinedretrans_omd_v1_48.trading_session_sub_id.labels[value] or "Trading Session Sub Id: Unknown("..value..")"
end

-- Dissect: Trading Session Sub Id
hkex_hkexsecurities_combinedretrans_omd_v1_48.trading_session_sub_id.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.trading_session_sub_id.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.trading_session_sub_id.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.trading_session_sub_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.trading_session_sub_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trd Cancel Flag: Indicates that a trade covered in the original Trade Ticker has been cancelled.

hkex_hkexsecurities_combinedretrans_omd_v1_48.trd_cancel_flag = {}

-- Size: Trd Cancel Flag
hkex_hkexsecurities_combinedretrans_omd_v1_48.trd_cancel_flag.size = 1

-- Parse: Trd Cancel Flag
hkex_hkexsecurities_combinedretrans_omd_v1_48.trd_cancel_flag.parse = TvbRange.string

-- Display: Trd Cancel Flag
hkex_hkexsecurities_combinedretrans_omd_v1_48.trd_cancel_flag.labels = {
  ["Y"] = "Trd Cancel Flag: Cancelled (Y)",
  ["N"] = "Trd Cancel Flag: Not Cancelled (N)",
}

hkex_hkexsecurities_combinedretrans_omd_v1_48.trd_cancel_flag.display = function(value)
  return hkex_hkexsecurities_combinedretrans_omd_v1_48.trd_cancel_flag.labels[value] or "Trd Cancel Flag: Unknown("..value..")"
end

-- Dissect: Trd Cancel Flag
hkex_hkexsecurities_combinedretrans_omd_v1_48.trd_cancel_flag.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.trd_cancel_flag.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.trd_cancel_flag.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.trd_cancel_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.trd_cancel_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trd Type: Public trade type.

hkex_hkexsecurities_combinedretrans_omd_v1_48.trd_type = {}

-- Size: Trd Type
hkex_hkexsecurities_combinedretrans_omd_v1_48.trd_type.size = 2

-- Parse: Trd Type
hkex_hkexsecurities_combinedretrans_omd_v1_48.trd_type.parse = TvbRange.le_int

-- Display: Trd Type
hkex_hkexsecurities_combinedretrans_omd_v1_48.trd_type.labels = {
  [0] = "Trd Type: Automatch Normal Public Trade Type Space (0)",
  [4] = "Trd Type: Late Trade Off Exchange Previous Day Public Trade Type P (4)",
  [22] = "Trd Type: Non Direct Off Exchange Trade Public Trade Type M (22)",
  [100] = "Trd Type: Automatch Internalized Public Trade Type Y (100)",
  [101] = "Trd Type: Direct Off Exchange Trade Public Trade Type X (101)",
  [102] = "Trd Type: Odd Lot Trade Public Trade Type D (102)",
  [103] = "Trd Type: Auction Trade Public Trade Type U (103)",
  [104] = "Trd Type: Overseas Trade (104)",
}

hkex_hkexsecurities_combinedretrans_omd_v1_48.trd_type.display = function(value)
  return hkex_hkexsecurities_combinedretrans_omd_v1_48.trd_type.labels[value] or "Trd Type: Unknown("..value..")"
end

-- Dissect: Trd Type
hkex_hkexsecurities_combinedretrans_omd_v1_48.trd_type.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.trd_type.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.trd_type.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.trd_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.trd_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Turnover: Current turnover. 3 implied decimal places.

hkex_hkexsecurities_combinedretrans_omd_v1_48.turnover = {}

-- Size: Turnover
hkex_hkexsecurities_combinedretrans_omd_v1_48.turnover.size = 8

-- Parse: Turnover
hkex_hkexsecurities_combinedretrans_omd_v1_48.turnover.parse = TvbRange.le_int64

-- Display: Turnover
hkex_hkexsecurities_combinedretrans_omd_v1_48.turnover.display = function(value)
  return "Turnover: "..value
end

-- Translate: Turnover
hkex_hkexsecurities_combinedretrans_omd_v1_48.turnover.translate = function(raw)
  return raw:tonumber()/1000
end

-- Dissect: Turnover
hkex_hkexsecurities_combinedretrans_omd_v1_48.turnover.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.turnover.size
  local range = buffer(offset, length)
  local raw = hkex_hkexsecurities_combinedretrans_omd_v1_48.turnover.parse(range)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.turnover.translate(raw)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.turnover.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.turnover, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Type: Indicates the type of information contained in the item.

hkex_hkexsecurities_combinedretrans_omd_v1_48.type = {}

-- Size: Type
hkex_hkexsecurities_combinedretrans_omd_v1_48.type.size = 1

-- Parse: Type
hkex_hkexsecurities_combinedretrans_omd_v1_48.type.parse = TvbRange.string

-- Display: Type
hkex_hkexsecurities_combinedretrans_omd_v1_48.type.labels = {
  ["B"] = "Type: Broker Number (B)",
  ["S"] = "Type: Number Of Spread (S)",
}

hkex_hkexsecurities_combinedretrans_omd_v1_48.type.display = function(value)
  return hkex_hkexsecurities_combinedretrans_omd_v1_48.type.labels[value] or "Type: Unknown("..value..")"
end

-- Dissect: Type
hkex_hkexsecurities_combinedretrans_omd_v1_48.type.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.type.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.type.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Underlying Security Code: 5-digit code identifying the underlying security.

hkex_hkexsecurities_combinedretrans_omd_v1_48.underlying_security_code = {}

-- Size: Underlying Security Code
hkex_hkexsecurities_combinedretrans_omd_v1_48.underlying_security_code.size = 4

-- Parse: Underlying Security Code
hkex_hkexsecurities_combinedretrans_omd_v1_48.underlying_security_code.parse = TvbRange.le_uint

-- Display: Underlying Security Code
hkex_hkexsecurities_combinedretrans_omd_v1_48.underlying_security_code.display = function(value)
  return "Underlying Security Code: "..value
end

-- Dissect: Underlying Security Code
hkex_hkexsecurities_combinedretrans_omd_v1_48.underlying_security_code.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.underlying_security_code.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.underlying_security_code.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.underlying_security_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.underlying_security_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Update Action: Type of market data update action.

hkex_hkexsecurities_combinedretrans_omd_v1_48.update_action = {}

-- Size: Update Action
hkex_hkexsecurities_combinedretrans_omd_v1_48.update_action.size = 1

-- Parse: Update Action
hkex_hkexsecurities_combinedretrans_omd_v1_48.update_action.parse = TvbRange.uint

-- Display: Update Action
hkex_hkexsecurities_combinedretrans_omd_v1_48.update_action.labels = {
  [0] = "Update Action: New (0)",
  [1] = "Update Action: Change (1)",
  [2] = "Update Action: Delete (2)",
  [74] = "Update Action: Orderbook Clear (74)",
}

hkex_hkexsecurities_combinedretrans_omd_v1_48.update_action.display = function(value)
  return hkex_hkexsecurities_combinedretrans_omd_v1_48.update_action.labels[value] or "Update Action: Unknown("..value..")"
end

-- Dissect: Update Action
hkex_hkexsecurities_combinedretrans_omd_v1_48.update_action.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.update_action.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.update_action.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.update_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.update_action, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Upper Price: Upper price limit of at-auction Limit buy order in POS No Cancellation and Random
-- Matching periods, or upper price of the allowed price band in CAS. 3 implied decimal places. 0
-- means Not available.

hkex_hkexsecurities_combinedretrans_omd_v1_48.upper_price = {}

-- Size: Upper Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.upper_price.size = 4

-- Parse: Upper Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.upper_price.parse = TvbRange.le_int

-- Display: Upper Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.upper_price.display = function(value)
  return "Upper Price: "..value
end

-- Translate: Upper Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.upper_price.translate = function(raw)
  return raw/1000
end

-- Dissect: Upper Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.upper_price.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.upper_price.size
  local range = buffer(offset, length)
  local raw = hkex_hkexsecurities_combinedretrans_omd_v1_48.upper_price.parse(range)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.upper_price.translate(raw)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.upper_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.upper_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Username: Username to log on, padded with binary null characters.

hkex_hkexsecurities_combinedretrans_omd_v1_48.username = {}

-- Size: Username
hkex_hkexsecurities_combinedretrans_omd_v1_48.username.size = 12

-- Display: Username
hkex_hkexsecurities_combinedretrans_omd_v1_48.username.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Username: No Value"
  end

  return "Username: "..value
end

-- Dissect: Username
hkex_hkexsecurities_combinedretrans_omd_v1_48.username.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.username.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.username, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Vcm Flag: Indicates whether Volatility Control Mechanism (VCM) is applicable to the security.

hkex_hkexsecurities_combinedretrans_omd_v1_48.vcm_flag = {}

-- Size: Vcm Flag
hkex_hkexsecurities_combinedretrans_omd_v1_48.vcm_flag.size = 1

-- Parse: Vcm Flag
hkex_hkexsecurities_combinedretrans_omd_v1_48.vcm_flag.parse = TvbRange.string

-- Display: Vcm Flag
hkex_hkexsecurities_combinedretrans_omd_v1_48.vcm_flag.labels = {
  ["Y"] = "Vcm Flag: Vcm Applicable (Y)",
  ["N"] = "Vcm Flag: Vcm Not Applicable (N)",
}

hkex_hkexsecurities_combinedretrans_omd_v1_48.vcm_flag.display = function(value)
  return hkex_hkexsecurities_combinedretrans_omd_v1_48.vcm_flag.labels[value] or "Vcm Flag: Unknown("..value..")"
end

-- Dissect: Vcm Flag
hkex_hkexsecurities_combinedretrans_omd_v1_48.vcm_flag.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.vcm_flag.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.vcm_flag.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.vcm_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.vcm_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Vcm Lower Price: Lower price in the price band allowed during the cooling off period. 3 implied
-- decimal places.

hkex_hkexsecurities_combinedretrans_omd_v1_48.vcm_lower_price = {}

-- Size: Vcm Lower Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.vcm_lower_price.size = 4

-- Parse: Vcm Lower Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.vcm_lower_price.parse = TvbRange.le_int

-- Display: Vcm Lower Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.vcm_lower_price.display = function(value)
  return "Vcm Lower Price: "..value
end

-- Translate: Vcm Lower Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.vcm_lower_price.translate = function(raw)
  return raw/1000
end

-- Dissect: Vcm Lower Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.vcm_lower_price.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.vcm_lower_price.size
  local range = buffer(offset, length)
  local raw = hkex_hkexsecurities_combinedretrans_omd_v1_48.vcm_lower_price.parse(range)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.vcm_lower_price.translate(raw)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.vcm_lower_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.vcm_lower_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Vcm Reference Price: Reference Price for the cooling off period. 3 implied decimal places.

hkex_hkexsecurities_combinedretrans_omd_v1_48.vcm_reference_price = {}

-- Size: Vcm Reference Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.vcm_reference_price.size = 4

-- Parse: Vcm Reference Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.vcm_reference_price.parse = TvbRange.le_int

-- Display: Vcm Reference Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.vcm_reference_price.display = function(value)
  return "Vcm Reference Price: "..value
end

-- Translate: Vcm Reference Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.vcm_reference_price.translate = function(raw)
  return raw/1000
end

-- Dissect: Vcm Reference Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.vcm_reference_price.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.vcm_reference_price.size
  local range = buffer(offset, length)
  local raw = hkex_hkexsecurities_combinedretrans_omd_v1_48.vcm_reference_price.parse(range)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.vcm_reference_price.translate(raw)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.vcm_reference_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.vcm_reference_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Vcm Upper Price: Upper price in the price band allowed during the cooling off period. 3 implied
-- decimal places.

hkex_hkexsecurities_combinedretrans_omd_v1_48.vcm_upper_price = {}

-- Size: Vcm Upper Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.vcm_upper_price.size = 4

-- Parse: Vcm Upper Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.vcm_upper_price.parse = TvbRange.le_int

-- Display: Vcm Upper Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.vcm_upper_price.display = function(value)
  return "Vcm Upper Price: "..value
end

-- Translate: Vcm Upper Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.vcm_upper_price.translate = function(raw)
  return raw/1000
end

-- Dissect: Vcm Upper Price
hkex_hkexsecurities_combinedretrans_omd_v1_48.vcm_upper_price.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.vcm_upper_price.size
  local range = buffer(offset, length)
  local raw = hkex_hkexsecurities_combinedretrans_omd_v1_48.vcm_upper_price.parse(range)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.vcm_upper_price.translate(raw)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.vcm_upper_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.vcm_upper_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Vwap: Volume-Weighted Average Price. 3 implied decimal places.

hkex_hkexsecurities_combinedretrans_omd_v1_48.vwap = {}

-- Size: Vwap
hkex_hkexsecurities_combinedretrans_omd_v1_48.vwap.size = 4

-- Parse: Vwap
hkex_hkexsecurities_combinedretrans_omd_v1_48.vwap.parse = TvbRange.le_int

-- Display: Vwap
hkex_hkexsecurities_combinedretrans_omd_v1_48.vwap.display = function(value)
  return "Vwap: "..value
end

-- Translate: Vwap
hkex_hkexsecurities_combinedretrans_omd_v1_48.vwap.translate = function(raw)
  return raw/1000
end

-- Dissect: Vwap
hkex_hkexsecurities_combinedretrans_omd_v1_48.vwap.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.vwap.size
  local range = buffer(offset, length)
  local raw = hkex_hkexsecurities_combinedretrans_omd_v1_48.vwap.parse(range)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.vwap.translate(raw)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.vwap.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.vwap, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Warrant Maturity Date: Date of maturity of a bond security. YYYYMMDD.

hkex_hkexsecurities_combinedretrans_omd_v1_48.warrant_maturity_date = {}

-- Size: Warrant Maturity Date
hkex_hkexsecurities_combinedretrans_omd_v1_48.warrant_maturity_date.size = 4

-- Parse: Warrant Maturity Date
hkex_hkexsecurities_combinedretrans_omd_v1_48.warrant_maturity_date.parse = TvbRange.le_uint

-- Display: Warrant Maturity Date
hkex_hkexsecurities_combinedretrans_omd_v1_48.warrant_maturity_date.display = function(value)
  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Warrant Maturity Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Warrant Maturity Date
hkex_hkexsecurities_combinedretrans_omd_v1_48.warrant_maturity_date.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.warrant_maturity_date.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.warrant_maturity_date.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.warrant_maturity_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.warrant_maturity_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Warrant Type: Warrant type of the warrant.

hkex_hkexsecurities_combinedretrans_omd_v1_48.warrant_type = {}

-- Size: Warrant Type
hkex_hkexsecurities_combinedretrans_omd_v1_48.warrant_type.size = 1

-- Parse: Warrant Type
hkex_hkexsecurities_combinedretrans_omd_v1_48.warrant_type.parse = TvbRange.string

-- Display: Warrant Type
hkex_hkexsecurities_combinedretrans_omd_v1_48.warrant_type.labels = {
  ["N"] = "Warrant Type: Normal Instrument (N)",
  ["X"] = "Warrant Type: Exotic Instrument (X)",
  ["0"] = "Warrant Type: Not Available (0)",
}

hkex_hkexsecurities_combinedretrans_omd_v1_48.warrant_type.display = function(value)
  return hkex_hkexsecurities_combinedretrans_omd_v1_48.warrant_type.labels[value] or "Warrant Type: Unknown("..value..")"
end

-- Dissect: Warrant Type
hkex_hkexsecurities_combinedretrans_omd_v1_48.warrant_type.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.warrant_type.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.warrant_type.parse(range)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.warrant_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.warrant_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Yield: Current yield of the bond security based on its coupon rate and nominal price. 3 implied
-- decimal places. 0 means Not available.

hkex_hkexsecurities_combinedretrans_omd_v1_48.yield = {}

-- Size: Yield
hkex_hkexsecurities_combinedretrans_omd_v1_48.yield.size = 4

-- Parse: Yield
hkex_hkexsecurities_combinedretrans_omd_v1_48.yield.parse = TvbRange.le_int

-- Display: Yield
hkex_hkexsecurities_combinedretrans_omd_v1_48.yield.display = function(value)
  return "Yield: "..value
end

-- Translate: Yield
hkex_hkexsecurities_combinedretrans_omd_v1_48.yield.translate = function(raw)
  return raw/1000
end

-- Dissect: Yield
hkex_hkexsecurities_combinedretrans_omd_v1_48.yield.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_combinedretrans_omd_v1_48.yield.size
  local range = buffer(offset, length)
  local raw = hkex_hkexsecurities_combinedretrans_omd_v1_48.yield.parse(range)
  local value = hkex_hkexsecurities_combinedretrans_omd_v1_48.yield.translate(raw)
  local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.yield.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.yield, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Hkex HkexSecurities CombinedRetrans Omd 1.48
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Vcm Trigger Message: The VCM Trigger message is generated whenever a cooling off period is
-- triggered by Volatility Control Mechanism (VCM).

hkex_hkexsecurities_combinedretrans_omd_v1_48.vcm_trigger_message = {}

-- Size: Vcm Trigger Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.vcm_trigger_message.size =
  hkex_hkexsecurities_combinedretrans_omd_v1_48.security_code.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.cooling_off_start_time.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.cooling_off_end_time.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.vcm_reference_price.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.vcm_lower_price.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.vcm_upper_price.size

-- Display: Vcm Trigger Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.vcm_trigger_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Vcm Trigger Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.vcm_trigger_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Code: Uint32
  index, security_code = hkex_hkexsecurities_combinedretrans_omd_v1_48.security_code.dissect(buffer, index, packet, parent)

  -- Cooling Off Start Time: Uint64
  index, cooling_off_start_time = hkex_hkexsecurities_combinedretrans_omd_v1_48.cooling_off_start_time.dissect(buffer, index, packet, parent)

  -- Cooling Off End Time: Uint64
  index, cooling_off_end_time = hkex_hkexsecurities_combinedretrans_omd_v1_48.cooling_off_end_time.dissect(buffer, index, packet, parent)

  -- Vcm Reference Price: Int32
  index, vcm_reference_price = hkex_hkexsecurities_combinedretrans_omd_v1_48.vcm_reference_price.dissect(buffer, index, packet, parent)

  -- Vcm Lower Price: Int32
  index, vcm_lower_price = hkex_hkexsecurities_combinedretrans_omd_v1_48.vcm_lower_price.dissect(buffer, index, packet, parent)

  -- Vcm Upper Price: Int32
  index, vcm_upper_price = hkex_hkexsecurities_combinedretrans_omd_v1_48.vcm_upper_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Vcm Trigger Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.vcm_trigger_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.vcm_trigger_message, buffer(offset, 0))
    local index = hkex_hkexsecurities_combinedretrans_omd_v1_48.vcm_trigger_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.vcm_trigger_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexsecurities_combinedretrans_omd_v1_48.vcm_trigger_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trade Ticker Message: The Trade Ticker is an aggregation of several trades into one message,
-- combining quantities of subsequent trades made on a given instrument at a given fixed price.

hkex_hkexsecurities_combinedretrans_omd_v1_48.trade_ticker_message = {}

-- Size: Trade Ticker Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.trade_ticker_message.size =
  hkex_hkexsecurities_combinedretrans_omd_v1_48.security_code.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.ticker_id.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.price.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.aggregate_quantity.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.trade_time.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.trd_type.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.trd_cancel_flag.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_1.size

-- Display: Trade Ticker Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.trade_ticker_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Ticker Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.trade_ticker_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Code: Uint32
  index, security_code = hkex_hkexsecurities_combinedretrans_omd_v1_48.security_code.dissect(buffer, index, packet, parent)

  -- Ticker Id: Uint32
  index, ticker_id = hkex_hkexsecurities_combinedretrans_omd_v1_48.ticker_id.dissect(buffer, index, packet, parent)

  -- Price: Int32
  index, price = hkex_hkexsecurities_combinedretrans_omd_v1_48.price.dissect(buffer, index, packet, parent)

  -- Aggregate Quantity: Uint64
  index, aggregate_quantity = hkex_hkexsecurities_combinedretrans_omd_v1_48.aggregate_quantity.dissect(buffer, index, packet, parent)

  -- Trade Time: Uint64
  index, trade_time = hkex_hkexsecurities_combinedretrans_omd_v1_48.trade_time.dissect(buffer, index, packet, parent)

  -- Trd Type: Int16
  index, trd_type = hkex_hkexsecurities_combinedretrans_omd_v1_48.trd_type.dissect(buffer, index, packet, parent)

  -- Trd Cancel Flag: String
  index, trd_cancel_flag = hkex_hkexsecurities_combinedretrans_omd_v1_48.trd_cancel_flag.dissect(buffer, index, packet, parent)

  -- Filler 1: String
  if show.padding then
    index, filler_1 = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_1.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_1.size
  end

  return index
end

-- Dissect: Trade Ticker Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.trade_ticker_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.trade_ticker_message, buffer(offset, 0))
    local index = hkex_hkexsecurities_combinedretrans_omd_v1_48.trade_ticker_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.trade_ticker_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexsecurities_combinedretrans_omd_v1_48.trade_ticker_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trade Cancel Message: The Trade Cancel message is generated when a trade has been cancelled.

hkex_hkexsecurities_combinedretrans_omd_v1_48.trade_cancel_message = {}

-- Size: Trade Cancel Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.trade_cancel_message.size =
  hkex_hkexsecurities_combinedretrans_omd_v1_48.security_code.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.trade_id.size

-- Display: Trade Cancel Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.trade_cancel_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Cancel Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.trade_cancel_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Code: Uint32
  index, security_code = hkex_hkexsecurities_combinedretrans_omd_v1_48.security_code.dissect(buffer, index, packet, parent)

  -- Trade Id: Uint32
  index, trade_id = hkex_hkexsecurities_combinedretrans_omd_v1_48.trade_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Cancel Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.trade_cancel_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.trade_cancel_message, buffer(offset, 0))
    local index = hkex_hkexsecurities_combinedretrans_omd_v1_48.trade_cancel_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.trade_cancel_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexsecurities_combinedretrans_omd_v1_48.trade_cancel_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trade Message: The Trade message is generated each time a trade has been performed.

hkex_hkexsecurities_combinedretrans_omd_v1_48.trade_message = {}

-- Size: Trade Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.trade_message.size =
  hkex_hkexsecurities_combinedretrans_omd_v1_48.security_code.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.trade_id.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.price.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.quantity.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.trd_type.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_2.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.trade_time.size

-- Display: Trade Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Code: Uint32
  index, security_code = hkex_hkexsecurities_combinedretrans_omd_v1_48.security_code.dissect(buffer, index, packet, parent)

  -- Trade Id: Uint32
  index, trade_id = hkex_hkexsecurities_combinedretrans_omd_v1_48.trade_id.dissect(buffer, index, packet, parent)

  -- Price: Int32
  index, price = hkex_hkexsecurities_combinedretrans_omd_v1_48.price.dissect(buffer, index, packet, parent)

  -- Quantity: Uint32
  index, quantity = hkex_hkexsecurities_combinedretrans_omd_v1_48.quantity.dissect(buffer, index, packet, parent)

  -- Trd Type: Int16
  index, trd_type = hkex_hkexsecurities_combinedretrans_omd_v1_48.trd_type.dissect(buffer, index, packet, parent)

  -- Filler 2: String
  if show.padding then
    index, filler_2 = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_2.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_2.size
  end

  -- Trade Time: Uint64
  index, trade_time = hkex_hkexsecurities_combinedretrans_omd_v1_48.trade_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.trade_message, buffer(offset, 0))
    local index = hkex_hkexsecurities_combinedretrans_omd_v1_48.trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexsecurities_combinedretrans_omd_v1_48.trade_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Stock Connect Market Turnover Message: Provides aggregate turnover under Shanghai-Hong Kong and
-- Shenzhen-Hong Kong Stock Connect programs. Aggregate turnover provided separately for Northbound
-- and Southbound trading. For Northbound, Buy+Sell Turnover only provided after market close
-- (typically by 16:00). For Southbound, updates disseminated around every minute during trading
-- hours.

hkex_hkexsecurities_combinedretrans_omd_v1_48.stock_connect_market_turnover_message = {}

-- Size: Stock Connect Market Turnover Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.stock_connect_market_turnover_message.size =
  hkex_hkexsecurities_combinedretrans_omd_v1_48.stock_connect_market.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.trading_direction.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.buy_turnover.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.sell_turnover.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.buy_sell_turnover.size

-- Display: Stock Connect Market Turnover Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.stock_connect_market_turnover_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stock Connect Market Turnover Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.stock_connect_market_turnover_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stock Connect Market: String
  index, stock_connect_market = hkex_hkexsecurities_combinedretrans_omd_v1_48.stock_connect_market.dissect(buffer, index, packet, parent)

  -- Trading Direction: String
  index, trading_direction = hkex_hkexsecurities_combinedretrans_omd_v1_48.trading_direction.dissect(buffer, index, packet, parent)

  -- Buy Turnover: Int64
  index, buy_turnover = hkex_hkexsecurities_combinedretrans_omd_v1_48.buy_turnover.dissect(buffer, index, packet, parent)

  -- Sell Turnover: Int64
  index, sell_turnover = hkex_hkexsecurities_combinedretrans_omd_v1_48.sell_turnover.dissect(buffer, index, packet, parent)

  -- Buy Sell Turnover: Int64
  index, buy_sell_turnover = hkex_hkexsecurities_combinedretrans_omd_v1_48.buy_sell_turnover.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Stock Connect Market Turnover Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.stock_connect_market_turnover_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.stock_connect_market_turnover_message, buffer(offset, 0))
    local index = hkex_hkexsecurities_combinedretrans_omd_v1_48.stock_connect_market_turnover_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.stock_connect_market_turnover_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexsecurities_combinedretrans_omd_v1_48.stock_connect_market_turnover_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Stock Connect Daily Quota Balance Message: Provides updates on the Northbound Daily Quota Balance
-- (DQB) for Shanghai-Hong Kong Stock Connect and Shenzhen-Hong Kong Stock Connect separately.
-- Updates disseminated around every 5 seconds during trading hours.

hkex_hkexsecurities_combinedretrans_omd_v1_48.stock_connect_daily_quota_balance_message = {}

-- Size: Stock Connect Daily Quota Balance Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.stock_connect_daily_quota_balance_message.size =
  hkex_hkexsecurities_combinedretrans_omd_v1_48.stock_connect_market.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.trading_direction.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.daily_quota_balance.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.daily_quota_balance_time.size

-- Display: Stock Connect Daily Quota Balance Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.stock_connect_daily_quota_balance_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stock Connect Daily Quota Balance Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.stock_connect_daily_quota_balance_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stock Connect Market: String
  index, stock_connect_market = hkex_hkexsecurities_combinedretrans_omd_v1_48.stock_connect_market.dissect(buffer, index, packet, parent)

  -- Trading Direction: String
  index, trading_direction = hkex_hkexsecurities_combinedretrans_omd_v1_48.trading_direction.dissect(buffer, index, packet, parent)

  -- Daily Quota Balance: Int64
  index, daily_quota_balance = hkex_hkexsecurities_combinedretrans_omd_v1_48.daily_quota_balance.dissect(buffer, index, packet, parent)

  -- Daily Quota Balance Time: Uint64
  index, daily_quota_balance_time = hkex_hkexsecurities_combinedretrans_omd_v1_48.daily_quota_balance_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Stock Connect Daily Quota Balance Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.stock_connect_daily_quota_balance_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.stock_connect_daily_quota_balance_message, buffer(offset, 0))
    local index = hkex_hkexsecurities_combinedretrans_omd_v1_48.stock_connect_daily_quota_balance_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.stock_connect_daily_quota_balance_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexsecurities_combinedretrans_omd_v1_48.stock_connect_daily_quota_balance_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Security Status Message: The Security Status message is generated at the start of the business
-- day if the security is not available for trading, and whenever a security state changes.

hkex_hkexsecurities_combinedretrans_omd_v1_48.security_status_message = {}

-- Size: Security Status Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.security_status_message.size =
  hkex_hkexsecurities_combinedretrans_omd_v1_48.security_code.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.suspension_indicator.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_3.size

-- Display: Security Status Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.security_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Status Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.security_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Code: Uint32
  index, security_code = hkex_hkexsecurities_combinedretrans_omd_v1_48.security_code.dissect(buffer, index, packet, parent)

  -- Suspension Indicator: Uint8
  index, suspension_indicator = hkex_hkexsecurities_combinedretrans_omd_v1_48.suspension_indicator.dissect(buffer, index, packet, parent)

  -- Filler 3: String
  if show.padding then
    index, filler_3 = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_3.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_3.size
  end

  return index
end

-- Dissect: Security Status Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.security_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.security_status_message, buffer(offset, 0))
    local index = hkex_hkexsecurities_combinedretrans_omd_v1_48.security_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.security_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexsecurities_combinedretrans_omd_v1_48.security_status_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trading Session Status Message: The Trading Session Status provides information on the status of
-- a market segment. It is sent whenever there is change of trading session. This message may be
-- sent on a separate multicast channel from order and trade data and therefore may not be
-- synchronized.

hkex_hkexsecurities_combinedretrans_omd_v1_48.trading_session_status_message = {}

-- Size: Trading Session Status Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.trading_session_status_message.size =
  hkex_hkexsecurities_combinedretrans_omd_v1_48.market_code.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_1.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.trading_session_sub_id.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.trading_ses_status.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.trading_ses_control_flag.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_4.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.start_date_time.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.end_date_time.size

-- Display: Trading Session Status Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.trading_session_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading Session Status Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.trading_session_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Market Code: String
  index, market_code = hkex_hkexsecurities_combinedretrans_omd_v1_48.market_code.dissect(buffer, index, packet, parent)

  -- Filler 1: String
  if show.padding then
    index, filler_1 = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_1.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_1.size
  end

  -- Trading Session Sub Id: Uint8
  index, trading_session_sub_id = hkex_hkexsecurities_combinedretrans_omd_v1_48.trading_session_sub_id.dissect(buffer, index, packet, parent)

  -- Trading Ses Status: Uint8
  index, trading_ses_status = hkex_hkexsecurities_combinedretrans_omd_v1_48.trading_ses_status.dissect(buffer, index, packet, parent)

  -- Trading Ses Control Flag: String
  index, trading_ses_control_flag = hkex_hkexsecurities_combinedretrans_omd_v1_48.trading_ses_control_flag.dissect(buffer, index, packet, parent)

  -- Filler 4: String
  if show.padding then
    index, filler_4 = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_4.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_4.size
  end

  -- Start Date Time: Uint64
  index, start_date_time = hkex_hkexsecurities_combinedretrans_omd_v1_48.start_date_time.dissect(buffer, index, packet, parent)

  -- End Date Time: Uint64
  index, end_date_time = hkex_hkexsecurities_combinedretrans_omd_v1_48.end_date_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trading Session Status Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.trading_session_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.trading_session_status_message, buffer(offset, 0))
    local index = hkex_hkexsecurities_combinedretrans_omd_v1_48.trading_session_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.trading_session_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexsecurities_combinedretrans_omd_v1_48.trading_session_status_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Yield Message: The Yield message is generated for bond securities when their yield percentage
-- changes.

hkex_hkexsecurities_combinedretrans_omd_v1_48.yield_message = {}

-- Size: Yield Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.yield_message.size =
  hkex_hkexsecurities_combinedretrans_omd_v1_48.security_code.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.yield.size

-- Display: Yield Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.yield_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Yield Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.yield_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Code: Uint32
  index, security_code = hkex_hkexsecurities_combinedretrans_omd_v1_48.security_code.dissect(buffer, index, packet, parent)

  -- Yield: Int32
  index, yield = hkex_hkexsecurities_combinedretrans_omd_v1_48.yield.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Yield Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.yield_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.yield_message, buffer(offset, 0))
    local index = hkex_hkexsecurities_combinedretrans_omd_v1_48.yield_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.yield_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexsecurities_combinedretrans_omd_v1_48.yield_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Market Turnover Message: The Market Turnover message contains the total turnover (excluding
-- overseas trades) for all securities on a given market segment for a given trading currency. When
-- CurrencyCode is blank, the turnover represents the total for all trading currencies, expressed in
-- HKD. Updates disseminated around every 2 seconds during trading hours.

hkex_hkexsecurities_combinedretrans_omd_v1_48.market_turnover_message = {}

-- Size: Market Turnover Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.market_turnover_message.size =
  hkex_hkexsecurities_combinedretrans_omd_v1_48.market_code.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.currency_code.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_1.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.turnover.size

-- Display: Market Turnover Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.market_turnover_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Turnover Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.market_turnover_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Market Code: String
  index, market_code = hkex_hkexsecurities_combinedretrans_omd_v1_48.market_code.dissect(buffer, index, packet, parent)

  -- Currency Code: String
  index, currency_code = hkex_hkexsecurities_combinedretrans_omd_v1_48.currency_code.dissect(buffer, index, packet, parent)

  -- Filler 1: String
  if show.padding then
    index, filler_1 = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_1.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_1.size
  end

  -- Turnover: Int64
  index, turnover = hkex_hkexsecurities_combinedretrans_omd_v1_48.turnover.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Turnover Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.market_turnover_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.market_turnover_message, buffer(offset, 0))
    local index = hkex_hkexsecurities_combinedretrans_omd_v1_48.market_turnover_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.market_turnover_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexsecurities_combinedretrans_omd_v1_48.market_turnover_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Statistics Message: The Statistics message provides statistics including volume-weighted average
-- price and turnover. Generated (excluding overseas trades) once after CTS/auction match, manual
-- trade, odd lot trade, or trade cancel. VWAP is not populated for SS (OMD Securities Standard)
-- clients.

hkex_hkexsecurities_combinedretrans_omd_v1_48.statistics_message = {}

-- Size: Statistics Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.statistics_message.size =
  hkex_hkexsecurities_combinedretrans_omd_v1_48.security_code.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.shares_traded.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.turnover.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.high_price.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.low_price.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.last_price.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.vwap.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.short_sell_shares_traded.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.short_sell_turnover.size

-- Display: Statistics Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.statistics_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Statistics Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.statistics_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Code: Uint32
  index, security_code = hkex_hkexsecurities_combinedretrans_omd_v1_48.security_code.dissect(buffer, index, packet, parent)

  -- Shares Traded: Uint64
  index, shares_traded = hkex_hkexsecurities_combinedretrans_omd_v1_48.shares_traded.dissect(buffer, index, packet, parent)

  -- Turnover: Int64
  index, turnover = hkex_hkexsecurities_combinedretrans_omd_v1_48.turnover.dissect(buffer, index, packet, parent)

  -- High Price: Int32
  index, high_price = hkex_hkexsecurities_combinedretrans_omd_v1_48.high_price.dissect(buffer, index, packet, parent)

  -- Low Price: Int32
  index, low_price = hkex_hkexsecurities_combinedretrans_omd_v1_48.low_price.dissect(buffer, index, packet, parent)

  -- Last Price: Int32
  index, last_price = hkex_hkexsecurities_combinedretrans_omd_v1_48.last_price.dissect(buffer, index, packet, parent)

  -- Vwap: Int32
  index, vwap = hkex_hkexsecurities_combinedretrans_omd_v1_48.vwap.dissect(buffer, index, packet, parent)

  -- Short Sell Shares Traded: Uint32
  index, short_sell_shares_traded = hkex_hkexsecurities_combinedretrans_omd_v1_48.short_sell_shares_traded.dissect(buffer, index, packet, parent)

  -- Short Sell Turnover: Int64
  index, short_sell_turnover = hkex_hkexsecurities_combinedretrans_omd_v1_48.short_sell_turnover.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Statistics Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.statistics_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.statistics_message, buffer(offset, 0))
    local index = hkex_hkexsecurities_combinedretrans_omd_v1_48.statistics_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.statistics_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexsecurities_combinedretrans_omd_v1_48.statistics_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Retransmission Response Message: Server response to a Retransmission Request indicating whether
-- the range can be resent.

hkex_hkexsecurities_combinedretrans_omd_v1_48.retransmission_response_message = {}

-- Size: Retransmission Response Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.retransmission_response_message.size =
  hkex_hkexsecurities_combinedretrans_omd_v1_48.channel_id.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.retrans_status.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_1.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.begin_seq_num.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.end_seq_num.size

-- Display: Retransmission Response Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.retransmission_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Retransmission Response Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.retransmission_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Channel Id: Uint16
  index, channel_id = hkex_hkexsecurities_combinedretrans_omd_v1_48.channel_id.dissect(buffer, index, packet, parent)

  -- Retrans Status: Uint8
  index, retrans_status = hkex_hkexsecurities_combinedretrans_omd_v1_48.retrans_status.dissect(buffer, index, packet, parent)

  -- Filler 1: String
  if show.padding then
    index, filler_1 = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_1.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_1.size
  end

  -- Begin Seq Num: Uint32
  index, begin_seq_num = hkex_hkexsecurities_combinedretrans_omd_v1_48.begin_seq_num.dissect(buffer, index, packet, parent)

  -- End Seq Num: Uint32
  index, end_seq_num = hkex_hkexsecurities_combinedretrans_omd_v1_48.end_seq_num.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Retransmission Response Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.retransmission_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.retransmission_response_message, buffer(offset, 0))
    local index = hkex_hkexsecurities_combinedretrans_omd_v1_48.retransmission_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.retransmission_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexsecurities_combinedretrans_omd_v1_48.retransmission_response_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Retransmission Request Message: Client-initiated request to retransmit a range of messages from a
-- specific multicast channel.

hkex_hkexsecurities_combinedretrans_omd_v1_48.retransmission_request_message = {}

-- Size: Retransmission Request Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.retransmission_request_message.size =
  hkex_hkexsecurities_combinedretrans_omd_v1_48.channel_id.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_2.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.begin_seq_num.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.end_seq_num.size

-- Display: Retransmission Request Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.retransmission_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Retransmission Request Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.retransmission_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Channel Id: Uint16
  index, channel_id = hkex_hkexsecurities_combinedretrans_omd_v1_48.channel_id.dissect(buffer, index, packet, parent)

  -- Filler 2: String
  if show.padding then
    index, filler_2 = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_2.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_2.size
  end

  -- Begin Seq Num: Uint32
  index, begin_seq_num = hkex_hkexsecurities_combinedretrans_omd_v1_48.begin_seq_num.dissect(buffer, index, packet, parent)

  -- End Seq Num: Uint32
  index, end_seq_num = hkex_hkexsecurities_combinedretrans_omd_v1_48.end_seq_num.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Retransmission Request Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.retransmission_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.retransmission_request_message, buffer(offset, 0))
    local index = hkex_hkexsecurities_combinedretrans_omd_v1_48.retransmission_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.retransmission_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexsecurities_combinedretrans_omd_v1_48.retransmission_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Logon Response Message: Response to a Logon request indicating session status.

hkex_hkexsecurities_combinedretrans_omd_v1_48.logon_response_message = {}

-- Size: Logon Response Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.logon_response_message.size =
  hkex_hkexsecurities_combinedretrans_omd_v1_48.session_status.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_3.size

-- Display: Logon Response Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.logon_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logon Response Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.logon_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Status: Uint8
  index, session_status = hkex_hkexsecurities_combinedretrans_omd_v1_48.session_status.dissect(buffer, index, packet, parent)

  -- Filler 3: String
  if show.padding then
    index, filler_3 = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_3.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_3.size
  end

  return index
end

-- Dissect: Logon Response Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.logon_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.logon_response_message, buffer(offset, 0))
    local index = hkex_hkexsecurities_combinedretrans_omd_v1_48.logon_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.logon_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexsecurities_combinedretrans_omd_v1_48.logon_response_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Logon Message: The Logon message enables client authentication. Not required for multicast
-- channels; only used for retransmission requests.

hkex_hkexsecurities_combinedretrans_omd_v1_48.logon_message = {}

-- Size: Logon Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.logon_message.size =
  hkex_hkexsecurities_combinedretrans_omd_v1_48.username.size

-- Display: Logon Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.logon_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logon Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.logon_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Username: String
  index, username = hkex_hkexsecurities_combinedretrans_omd_v1_48.username.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Logon Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.logon_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.logon_message, buffer(offset, 0))
    local index = hkex_hkexsecurities_combinedretrans_omd_v1_48.logon_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.logon_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexsecurities_combinedretrans_omd_v1_48.logon_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Refresh Complete Message: This message is published to mark the end of a refresh.

hkex_hkexsecurities_combinedretrans_omd_v1_48.refresh_complete_message = {}

-- Size: Refresh Complete Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.refresh_complete_message.size =
  hkex_hkexsecurities_combinedretrans_omd_v1_48.last_seq_num.size

-- Display: Refresh Complete Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.refresh_complete_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Refresh Complete Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.refresh_complete_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Last Seq Num: Uint32
  index, last_seq_num = hkex_hkexsecurities_combinedretrans_omd_v1_48.last_seq_num.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Refresh Complete Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.refresh_complete_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.refresh_complete_message, buffer(offset, 0))
    local index = hkex_hkexsecurities_combinedretrans_omd_v1_48.refresh_complete_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.refresh_complete_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexsecurities_combinedretrans_omd_v1_48.refresh_complete_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Reference Price Message: Reference price, lower and upper price limits for order input during an
-- applicable auction session (POS or CAS). Sent again when there is any change.

hkex_hkexsecurities_combinedretrans_omd_v1_48.reference_price_message = {}

-- Size: Reference Price Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.reference_price_message.size =
  hkex_hkexsecurities_combinedretrans_omd_v1_48.security_code.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.reference_price.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.lower_price.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.upper_price.size

-- Display: Reference Price Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.reference_price_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reference Price Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.reference_price_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Code: Uint32
  index, security_code = hkex_hkexsecurities_combinedretrans_omd_v1_48.security_code.dissect(buffer, index, packet, parent)

  -- Reference Price: Int32
  index, reference_price = hkex_hkexsecurities_combinedretrans_omd_v1_48.reference_price.dissect(buffer, index, packet, parent)

  -- Lower Price: Int32
  index, lower_price = hkex_hkexsecurities_combinedretrans_omd_v1_48.lower_price.dissect(buffer, index, packet, parent)

  -- Upper Price: Int32
  index, upper_price = hkex_hkexsecurities_combinedretrans_omd_v1_48.upper_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reference Price Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.reference_price_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.reference_price_message, buffer(offset, 0))
    local index = hkex_hkexsecurities_combinedretrans_omd_v1_48.reference_price_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.reference_price_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexsecurities_combinedretrans_omd_v1_48.reference_price_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Currency Rate Message: The Currency Rate message provides the foreign exchange conversion rates
-- between various foreign currencies and the Hong Kong dollar.

hkex_hkexsecurities_combinedretrans_omd_v1_48.currency_rate_message = {}

-- Size: Currency Rate Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.currency_rate_message.size =
  hkex_hkexsecurities_combinedretrans_omd_v1_48.currency_code.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_1.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.currency_factor.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_2.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.currency_rate.size

-- Display: Currency Rate Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.currency_rate_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Currency Rate Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.currency_rate_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Currency Code: String
  index, currency_code = hkex_hkexsecurities_combinedretrans_omd_v1_48.currency_code.dissect(buffer, index, packet, parent)

  -- Filler 1: String
  if show.padding then
    index, filler_1 = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_1.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_1.size
  end

  -- Currency Factor: Uint16
  index, currency_factor = hkex_hkexsecurities_combinedretrans_omd_v1_48.currency_factor.dissect(buffer, index, packet, parent)

  -- Filler 2: String
  if show.padding then
    index, filler_2 = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_2.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_2.size
  end

  -- Currency Rate: Uint32
  index, currency_rate = hkex_hkexsecurities_combinedretrans_omd_v1_48.currency_rate.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Currency Rate Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.currency_rate_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.currency_rate_message, buffer(offset, 0))
    local index = hkex_hkexsecurities_combinedretrans_omd_v1_48.currency_rate_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.currency_rate_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexsecurities_combinedretrans_omd_v1_48.currency_rate_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Liquidity Provider: Repeating group of liquidity providers.

hkex_hkexsecurities_combinedretrans_omd_v1_48.liquidity_provider = {}

-- Size: Liquidity Provider
hkex_hkexsecurities_combinedretrans_omd_v1_48.liquidity_provider.size =
  hkex_hkexsecurities_combinedretrans_omd_v1_48.lp_broker_number.size

-- Display: Liquidity Provider
hkex_hkexsecurities_combinedretrans_omd_v1_48.liquidity_provider.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Liquidity Provider
hkex_hkexsecurities_combinedretrans_omd_v1_48.liquidity_provider.fields = function(buffer, offset, packet, parent, liquidity_provider_index)
  local index = offset

  -- Implicit Liquidity Provider Index
  if liquidity_provider_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.liquidity_provider_index, liquidity_provider_index)
    tree.set_generated(iteration)
  end

  -- Lp Broker Number: Uint16
  index, lp_broker_number = hkex_hkexsecurities_combinedretrans_omd_v1_48.lp_broker_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Liquidity Provider
hkex_hkexsecurities_combinedretrans_omd_v1_48.liquidity_provider.dissect = function(buffer, offset, packet, parent, liquidity_provider_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.liquidity_provider, buffer(offset, 0))
    local index = hkex_hkexsecurities_combinedretrans_omd_v1_48.liquidity_provider.fields(buffer, offset, packet, parent, liquidity_provider_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.liquidity_provider.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexsecurities_combinedretrans_omd_v1_48.liquidity_provider.fields(buffer, offset, packet, parent, liquidity_provider_index)
  end
end

-----------------------------------------------------------------------
-- Liquidity Provider Message: The Liquidity Provider message is generated at the start of the
-- business day for securities that have at least one liquidity provider.

hkex_hkexsecurities_combinedretrans_omd_v1_48.liquidity_provider_message = {}

-- Calculate size of: Liquidity Provider Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.liquidity_provider_message.size = function(buffer, offset)
  local index = 0

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.security_code.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.no_liquidity_providers.size

  -- Calculate field size from count
  local liquidity_provider_count = buffer(offset + index - 2, 2):le_uint()
  index = index + liquidity_provider_count * 2

  return index
end

-- Display: Liquidity Provider Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.liquidity_provider_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Liquidity Provider Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.liquidity_provider_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Code: Uint32
  index, security_code = hkex_hkexsecurities_combinedretrans_omd_v1_48.security_code.dissect(buffer, index, packet, parent)

  -- No Liquidity Providers: Uint16
  index, no_liquidity_providers = hkex_hkexsecurities_combinedretrans_omd_v1_48.no_liquidity_providers.dissect(buffer, index, packet, parent)

  -- Repeating: Liquidity Provider
  for liquidity_provider_index = 1, no_liquidity_providers do
    index, liquidity_provider = hkex_hkexsecurities_combinedretrans_omd_v1_48.liquidity_provider.dissect(buffer, index, packet, parent, liquidity_provider_index)
  end

  return index
end

-- Dissect: Liquidity Provider Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.liquidity_provider_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.liquidity_provider_message, buffer(offset, 0))
    local index = hkex_hkexsecurities_combinedretrans_omd_v1_48.liquidity_provider_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.liquidity_provider_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexsecurities_combinedretrans_omd_v1_48.liquidity_provider_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Underlying Security: Repeating group of underlying security references.

hkex_hkexsecurities_combinedretrans_omd_v1_48.underlying_security = {}

-- Size: Underlying Security
hkex_hkexsecurities_combinedretrans_omd_v1_48.underlying_security.size =
  hkex_hkexsecurities_combinedretrans_omd_v1_48.underlying_security_code.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_4.size

-- Display: Underlying Security
hkex_hkexsecurities_combinedretrans_omd_v1_48.underlying_security.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Underlying Security
hkex_hkexsecurities_combinedretrans_omd_v1_48.underlying_security.fields = function(buffer, offset, packet, parent, underlying_security_index)
  local index = offset

  -- Implicit Underlying Security Index
  if underlying_security_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.underlying_security_index, underlying_security_index)
    tree.set_generated(iteration)
  end

  -- Underlying Security Code: Uint32
  index, underlying_security_code = hkex_hkexsecurities_combinedretrans_omd_v1_48.underlying_security_code.dissect(buffer, index, packet, parent)

  -- Filler 4: String
  if show.padding then
    index, filler_4 = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_4.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_4.size
  end

  return index
end

-- Dissect: Underlying Security
hkex_hkexsecurities_combinedretrans_omd_v1_48.underlying_security.dissect = function(buffer, offset, packet, parent, underlying_security_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.underlying_security, buffer(offset, 0))
    local index = hkex_hkexsecurities_combinedretrans_omd_v1_48.underlying_security.fields(buffer, offset, packet, parent, underlying_security_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.underlying_security.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexsecurities_combinedretrans_omd_v1_48.underlying_security.fields(buffer, offset, packet, parent, underlying_security_index)
  end
end

-----------------------------------------------------------------------
-- Entitlement Composite: Warrant entitlement scaled at runtime by DecimalsInEntitlement. 0 mantissa
-- means Not available.

hkex_hkexsecurities_combinedretrans_omd_v1_48.entitlement_composite = {}

-- Size: Entitlement Composite
hkex_hkexsecurities_combinedretrans_omd_v1_48.entitlement_composite.size =
  hkex_hkexsecurities_combinedretrans_omd_v1_48.entitlement.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.decimals_in_entitlement.size

-- Display: Entitlement Composite
hkex_hkexsecurities_combinedretrans_omd_v1_48.entitlement_composite.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: Entitlement Composite
hkex_hkexsecurities_combinedretrans_omd_v1_48.entitlement_composite.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Entitlement: Int32
  index, entitlement = hkex_hkexsecurities_combinedretrans_omd_v1_48.entitlement.dissect(buffer, index, packet, parent)

  -- Decimals In Entitlement: Uint8
  index, decimals_in_entitlement = hkex_hkexsecurities_combinedretrans_omd_v1_48.decimals_in_entitlement.dissect(buffer, index, packet, parent)

  -- Composite value
  local entitlement_composite = entitlement / 10 ^ decimals_in_entitlement

  return index, entitlement_composite
end

-- Dissect: Entitlement Composite
hkex_hkexsecurities_combinedretrans_omd_v1_48.entitlement_composite.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.entitlement_composite, buffer(offset, 0))
    local index, value = hkex_hkexsecurities_combinedretrans_omd_v1_48.entitlement_composite.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.entitlement_composite.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexsecurities_combinedretrans_omd_v1_48.entitlement_composite.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Call Price Composite: CBBC call price scaled at runtime by DecimalsInCallPrice. 0 mantissa means
-- Not available.

hkex_hkexsecurities_combinedretrans_omd_v1_48.call_price_composite = {}

-- Size: Call Price Composite
hkex_hkexsecurities_combinedretrans_omd_v1_48.call_price_composite.size =
  hkex_hkexsecurities_combinedretrans_omd_v1_48.call_price.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.decimals_in_call_price.size

-- Display: Call Price Composite
hkex_hkexsecurities_combinedretrans_omd_v1_48.call_price_composite.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: Call Price Composite
hkex_hkexsecurities_combinedretrans_omd_v1_48.call_price_composite.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Call Price: Int32
  index, call_price = hkex_hkexsecurities_combinedretrans_omd_v1_48.call_price.dissect(buffer, index, packet, parent)

  -- Decimals In Call Price: Uint8
  index, decimals_in_call_price = hkex_hkexsecurities_combinedretrans_omd_v1_48.decimals_in_call_price.dissect(buffer, index, packet, parent)

  -- Composite value
  local call_price_composite = call_price / 10 ^ decimals_in_call_price

  return index, call_price_composite
end

-- Dissect: Call Price Composite
hkex_hkexsecurities_combinedretrans_omd_v1_48.call_price_composite.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.call_price_composite, buffer(offset, 0))
    local index, value = hkex_hkexsecurities_combinedretrans_omd_v1_48.call_price_composite.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.call_price_composite.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexsecurities_combinedretrans_omd_v1_48.call_price_composite.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Face Value Composite: Bond face value scaled at runtime by DecimalsInFaceValue. 0 mantissa means
-- Not available.

hkex_hkexsecurities_combinedretrans_omd_v1_48.face_value_composite = {}

-- Size: Face Value Composite
hkex_hkexsecurities_combinedretrans_omd_v1_48.face_value_composite.size =
  hkex_hkexsecurities_combinedretrans_omd_v1_48.face_value.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.decimals_in_face_value.size

-- Display: Face Value Composite
hkex_hkexsecurities_combinedretrans_omd_v1_48.face_value_composite.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: Face Value Composite
hkex_hkexsecurities_combinedretrans_omd_v1_48.face_value_composite.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Face Value: Uint64
  index, face_value = hkex_hkexsecurities_combinedretrans_omd_v1_48.face_value.dissect(buffer, index, packet, parent)

  -- Decimals In Face Value: Uint8
  index, decimals_in_face_value = hkex_hkexsecurities_combinedretrans_omd_v1_48.decimals_in_face_value.dissect(buffer, index, packet, parent)

  -- Composite value
  local face_value_composite = face_value:tonumber() / 10 ^ decimals_in_face_value

  return index, face_value_composite
end

-- Dissect: Face Value Composite
hkex_hkexsecurities_combinedretrans_omd_v1_48.face_value_composite.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.face_value_composite, buffer(offset, 0))
    local index, value = hkex_hkexsecurities_combinedretrans_omd_v1_48.face_value_composite.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.face_value_composite.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexsecurities_combinedretrans_omd_v1_48.face_value_composite.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Security Definition Message: The Security Definition message contains all the reference data for
-- a security. Security Definition messages may be received intraday (for example the FreeText field
-- may be updated during the day).

hkex_hkexsecurities_combinedretrans_omd_v1_48.security_definition_message = {}

-- Calculate size of: Security Definition Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.security_definition_message.size = function(buffer, offset)
  local index = 0

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.security_code.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.market_code.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.isin_code.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.instrument_type.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.product_type.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_1.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.spread_table_code.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.security_short_name.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.currency_code.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.security_name_gccs.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.security_name_gb.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.lot_size.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_4.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.previous_closing_price.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.vcm_flag.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.short_sell_flag.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.cas_flag.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.ccass_flag.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.dummy_security_flag.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.second_filler_1.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.stamp_duty_flag.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.third_filler_1.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.listing_date.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.delisting_date.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.free_text.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_62.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.pos_flag.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.pos_upper_limit.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.pos_lower_limit.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.domain_stmt_security_code.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_37.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.efn_flag.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.accrued_interest.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.coupon_rate.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.fourth_filler_1.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.face_value_composite.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.face_value_currency.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.bond_maturity_date.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.investor_type.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_44.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.conversion_ratio.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.strike_price_1.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.strike_price_2.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.warrant_maturity_date.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.call_put_flag.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.style.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_2.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.warrant_type.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.call_price_composite.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.entitlement_composite.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.no_warrants_per_entitlement.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_63.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.no_underlying_securities.size

  -- Calculate field size from count
  local underlying_security_count = buffer(offset + index - 2, 2):le_uint()
  index = index + underlying_security_count * 8

  return index
end

-- Display: Security Definition Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.security_definition_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Definition Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.security_definition_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Code: Uint32
  index, security_code = hkex_hkexsecurities_combinedretrans_omd_v1_48.security_code.dissect(buffer, index, packet, parent)

  -- Market Code: String
  index, market_code = hkex_hkexsecurities_combinedretrans_omd_v1_48.market_code.dissect(buffer, index, packet, parent)

  -- Isin Code: String
  index, isin_code = hkex_hkexsecurities_combinedretrans_omd_v1_48.isin_code.dissect(buffer, index, packet, parent)

  -- Instrument Type: String
  index, instrument_type = hkex_hkexsecurities_combinedretrans_omd_v1_48.instrument_type.dissect(buffer, index, packet, parent)

  -- Product Type: Uint8
  index, product_type = hkex_hkexsecurities_combinedretrans_omd_v1_48.product_type.dissect(buffer, index, packet, parent)

  -- Filler 1: String
  if show.padding then
    index, filler_1 = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_1.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_1.size
  end

  -- Spread Table Code: String
  index, spread_table_code = hkex_hkexsecurities_combinedretrans_omd_v1_48.spread_table_code.dissect(buffer, index, packet, parent)

  -- Security Short Name: String
  index, security_short_name = hkex_hkexsecurities_combinedretrans_omd_v1_48.security_short_name.dissect(buffer, index, packet, parent)

  -- Currency Code: String
  index, currency_code = hkex_hkexsecurities_combinedretrans_omd_v1_48.currency_code.dissect(buffer, index, packet, parent)

  -- Security Name Gccs: Binary
  index, security_name_gccs = hkex_hkexsecurities_combinedretrans_omd_v1_48.security_name_gccs.dissect(buffer, index, packet, parent)

  -- Security Name Gb: Binary
  index, security_name_gb = hkex_hkexsecurities_combinedretrans_omd_v1_48.security_name_gb.dissect(buffer, index, packet, parent)

  -- Lot Size: Uint32
  index, lot_size = hkex_hkexsecurities_combinedretrans_omd_v1_48.lot_size.dissect(buffer, index, packet, parent)

  -- Filler 4: String
  if show.padding then
    index, filler_4 = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_4.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_4.size
  end

  -- Previous Closing Price: Int32
  index, previous_closing_price = hkex_hkexsecurities_combinedretrans_omd_v1_48.previous_closing_price.dissect(buffer, index, packet, parent)

  -- Vcm Flag: String
  index, vcm_flag = hkex_hkexsecurities_combinedretrans_omd_v1_48.vcm_flag.dissect(buffer, index, packet, parent)

  -- Short Sell Flag: String
  index, short_sell_flag = hkex_hkexsecurities_combinedretrans_omd_v1_48.short_sell_flag.dissect(buffer, index, packet, parent)

  -- Cas Flag: String
  index, cas_flag = hkex_hkexsecurities_combinedretrans_omd_v1_48.cas_flag.dissect(buffer, index, packet, parent)

  -- Ccass Flag: String
  index, ccass_flag = hkex_hkexsecurities_combinedretrans_omd_v1_48.ccass_flag.dissect(buffer, index, packet, parent)

  -- Dummy Security Flag: String
  index, dummy_security_flag = hkex_hkexsecurities_combinedretrans_omd_v1_48.dummy_security_flag.dissect(buffer, index, packet, parent)

  -- Second Filler 1: String
  if show.padding then
    index, second_filler_1 = hkex_hkexsecurities_combinedretrans_omd_v1_48.second_filler_1.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.second_filler_1.size
  end

  -- Stamp Duty Flag: String
  index, stamp_duty_flag = hkex_hkexsecurities_combinedretrans_omd_v1_48.stamp_duty_flag.dissect(buffer, index, packet, parent)

  -- Third Filler 1: String
  if show.padding then
    index, third_filler_1 = hkex_hkexsecurities_combinedretrans_omd_v1_48.third_filler_1.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.third_filler_1.size
  end

  -- Listing Date: Uint32
  index, listing_date = hkex_hkexsecurities_combinedretrans_omd_v1_48.listing_date.dissect(buffer, index, packet, parent)

  -- Delisting Date: Uint32
  index, delisting_date = hkex_hkexsecurities_combinedretrans_omd_v1_48.delisting_date.dissect(buffer, index, packet, parent)

  -- Free Text: String
  index, free_text = hkex_hkexsecurities_combinedretrans_omd_v1_48.free_text.dissect(buffer, index, packet, parent)

  -- Filler 62: String
  if show.padding then
    index, filler_62 = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_62.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_62.size
  end

  -- Pos Flag: String
  index, pos_flag = hkex_hkexsecurities_combinedretrans_omd_v1_48.pos_flag.dissect(buffer, index, packet, parent)

  -- Pos Upper Limit: Int32
  index, pos_upper_limit = hkex_hkexsecurities_combinedretrans_omd_v1_48.pos_upper_limit.dissect(buffer, index, packet, parent)

  -- Pos Lower Limit: Int32
  index, pos_lower_limit = hkex_hkexsecurities_combinedretrans_omd_v1_48.pos_lower_limit.dissect(buffer, index, packet, parent)

  -- Domain Stmt Security Code: Uint32
  index, domain_stmt_security_code = hkex_hkexsecurities_combinedretrans_omd_v1_48.domain_stmt_security_code.dissect(buffer, index, packet, parent)

  -- Filler 37: String
  if show.padding then
    index, filler_37 = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_37.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_37.size
  end

  -- Efn Flag: String
  index, efn_flag = hkex_hkexsecurities_combinedretrans_omd_v1_48.efn_flag.dissect(buffer, index, packet, parent)

  -- Accrued Interest: Uint32
  index, accrued_interest = hkex_hkexsecurities_combinedretrans_omd_v1_48.accrued_interest.dissect(buffer, index, packet, parent)

  -- Coupon Rate: Uint32
  index, coupon_rate = hkex_hkexsecurities_combinedretrans_omd_v1_48.coupon_rate.dissect(buffer, index, packet, parent)

  -- Fourth Filler 1: String
  if show.padding then
    index, fourth_filler_1 = hkex_hkexsecurities_combinedretrans_omd_v1_48.fourth_filler_1.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.fourth_filler_1.size
  end

  -- Face Value Composite: Struct of 2 fields
  index, face_value_composite = hkex_hkexsecurities_combinedretrans_omd_v1_48.face_value_composite.dissect(buffer, index, packet, parent)

  -- Face Value Currency: String
  index, face_value_currency = hkex_hkexsecurities_combinedretrans_omd_v1_48.face_value_currency.dissect(buffer, index, packet, parent)

  -- Bond Maturity Date: Uint32
  index, bond_maturity_date = hkex_hkexsecurities_combinedretrans_omd_v1_48.bond_maturity_date.dissect(buffer, index, packet, parent)

  -- Investor Type: String
  index, investor_type = hkex_hkexsecurities_combinedretrans_omd_v1_48.investor_type.dissect(buffer, index, packet, parent)

  -- Filler 44: String
  if show.padding then
    index, filler_44 = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_44.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_44.size
  end

  -- Conversion Ratio: Uint32
  index, conversion_ratio = hkex_hkexsecurities_combinedretrans_omd_v1_48.conversion_ratio.dissect(buffer, index, packet, parent)

  -- Strike Price 1: Int32
  index, strike_price_1 = hkex_hkexsecurities_combinedretrans_omd_v1_48.strike_price_1.dissect(buffer, index, packet, parent)

  -- Strike Price 2: Int32
  index, strike_price_2 = hkex_hkexsecurities_combinedretrans_omd_v1_48.strike_price_2.dissect(buffer, index, packet, parent)

  -- Warrant Maturity Date: Uint32
  index, warrant_maturity_date = hkex_hkexsecurities_combinedretrans_omd_v1_48.warrant_maturity_date.dissect(buffer, index, packet, parent)

  -- Call Put Flag: String
  index, call_put_flag = hkex_hkexsecurities_combinedretrans_omd_v1_48.call_put_flag.dissect(buffer, index, packet, parent)

  -- Style: String
  index, style = hkex_hkexsecurities_combinedretrans_omd_v1_48.style.dissect(buffer, index, packet, parent)

  -- Filler 2: String
  if show.padding then
    index, filler_2 = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_2.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_2.size
  end

  -- Warrant Type: String
  index, warrant_type = hkex_hkexsecurities_combinedretrans_omd_v1_48.warrant_type.dissect(buffer, index, packet, parent)

  -- Call Price Composite: Struct of 2 fields
  index, call_price_composite = hkex_hkexsecurities_combinedretrans_omd_v1_48.call_price_composite.dissect(buffer, index, packet, parent)

  -- Entitlement Composite: Struct of 2 fields
  index, entitlement_composite = hkex_hkexsecurities_combinedretrans_omd_v1_48.entitlement_composite.dissect(buffer, index, packet, parent)

  -- No Warrants Per Entitlement: Uint32
  index, no_warrants_per_entitlement = hkex_hkexsecurities_combinedretrans_omd_v1_48.no_warrants_per_entitlement.dissect(buffer, index, packet, parent)

  -- Filler 63: String
  if show.padding then
    index, filler_63 = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_63.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_63.size
  end

  -- No Underlying Securities: Uint16
  index, no_underlying_securities = hkex_hkexsecurities_combinedretrans_omd_v1_48.no_underlying_securities.dissect(buffer, index, packet, parent)

  -- Repeating: Underlying Security
  for underlying_security_index = 1, no_underlying_securities do
    index, underlying_security = hkex_hkexsecurities_combinedretrans_omd_v1_48.underlying_security.dissect(buffer, index, packet, parent, underlying_security_index)
  end

  return index
end

-- Dissect: Security Definition Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.security_definition_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.security_definition_message, buffer(offset, 0))
    local index = hkex_hkexsecurities_combinedretrans_omd_v1_48.security_definition_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.security_definition_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexsecurities_combinedretrans_omd_v1_48.security_definition_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Market Definition Message: The Market Definition message is generated at the start of the
-- business day for each market segment.

hkex_hkexsecurities_combinedretrans_omd_v1_48.market_definition_message = {}

-- Size: Market Definition Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.market_definition_message.size =
  hkex_hkexsecurities_combinedretrans_omd_v1_48.market_code.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.market_name.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.currency_code.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.number_of_securities.size

-- Display: Market Definition Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.market_definition_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Definition Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.market_definition_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Market Code: String
  index, market_code = hkex_hkexsecurities_combinedretrans_omd_v1_48.market_code.dissect(buffer, index, packet, parent)

  -- Market Name: String
  index, market_name = hkex_hkexsecurities_combinedretrans_omd_v1_48.market_name.dissect(buffer, index, packet, parent)

  -- Currency Code: String
  index, currency_code = hkex_hkexsecurities_combinedretrans_omd_v1_48.currency_code.dissect(buffer, index, packet, parent)

  -- Number Of Securities: Uint32
  index, number_of_securities = hkex_hkexsecurities_combinedretrans_omd_v1_48.number_of_securities.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Definition Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.market_definition_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.market_definition_message, buffer(offset, 0))
    local index = hkex_hkexsecurities_combinedretrans_omd_v1_48.market_definition_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.market_definition_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexsecurities_combinedretrans_omd_v1_48.market_definition_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Imbalance Message: The Order Imbalance message provides order imbalance information at the
-- Indicative Equilibrium Price (IEP) during the Pre-Opening Session (POS) and Closing Auction
-- Session (CAS).

hkex_hkexsecurities_combinedretrans_omd_v1_48.order_imbalance_message = {}

-- Size: Order Imbalance Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.order_imbalance_message.size =
  hkex_hkexsecurities_combinedretrans_omd_v1_48.security_code.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.order_imbalance_direction.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_1.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.order_imbalance_quantity.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_2.size

-- Display: Order Imbalance Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.order_imbalance_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Imbalance Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.order_imbalance_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Code: Uint32
  index, security_code = hkex_hkexsecurities_combinedretrans_omd_v1_48.security_code.dissect(buffer, index, packet, parent)

  -- Order Imbalance Direction: String
  index, order_imbalance_direction = hkex_hkexsecurities_combinedretrans_omd_v1_48.order_imbalance_direction.dissect(buffer, index, packet, parent)

  -- Filler 1: String
  if show.padding then
    index, filler_1 = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_1.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_1.size
  end

  -- Order Imbalance Quantity: Uint64
  index, order_imbalance_quantity = hkex_hkexsecurities_combinedretrans_omd_v1_48.order_imbalance_quantity.dissect(buffer, index, packet, parent)

  -- Filler 2: String
  if show.padding then
    index, filler_2 = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_2.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_2.size
  end

  return index
end

-- Dissect: Order Imbalance Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.order_imbalance_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.order_imbalance_message, buffer(offset, 0))
    local index = hkex_hkexsecurities_combinedretrans_omd_v1_48.order_imbalance_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.order_imbalance_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexsecurities_combinedretrans_omd_v1_48.order_imbalance_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Nominal Price Message: The Nominal message may be generated when an order is added, deleted or
-- modified in a book or when trade or trade cancel is performed. Before the first Nominal Price
-- message, the nominal price should be the same as the previous closing price provided in Security
-- Definition (11).

hkex_hkexsecurities_combinedretrans_omd_v1_48.nominal_price_message = {}

-- Size: Nominal Price Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.nominal_price_message.size =
  hkex_hkexsecurities_combinedretrans_omd_v1_48.security_code.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.nominal_price.size

-- Display: Nominal Price Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.nominal_price_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Nominal Price Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.nominal_price_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Code: Uint32
  index, security_code = hkex_hkexsecurities_combinedretrans_omd_v1_48.security_code.dissect(buffer, index, packet, parent)

  -- Nominal Price: Int32
  index, nominal_price = hkex_hkexsecurities_combinedretrans_omd_v1_48.nominal_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Nominal Price Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.nominal_price_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.nominal_price_message, buffer(offset, 0))
    local index = hkex_hkexsecurities_combinedretrans_omd_v1_48.nominal_price_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.nominal_price_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexsecurities_combinedretrans_omd_v1_48.nominal_price_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- News Line: News line. ASCII encoded if NewsType is EXN, Unicode UTF-16LE encoded if NewsType is
-- EXC.

hkex_hkexsecurities_combinedretrans_omd_v1_48.news_line = {}

-- Size: News Line
hkex_hkexsecurities_combinedretrans_omd_v1_48.news_line.size = 160

-- Dispatch: News Line
hkex_hkexsecurities_combinedretrans_omd_v1_48.news_line.dispatch = {
  ["EXN"] = hkex_hkexsecurities_combinedretrans_omd_v1_48.news_line_ascii.dissect,
  ["EXC"] = hkex_hkexsecurities_combinedretrans_omd_v1_48.news_line_utf16.dissect,
}

-- Dissect: News Line
hkex_hkexsecurities_combinedretrans_omd_v1_48.news_line.dissect = function(buffer, offset, packet, parent, news_type)
  local dissect = hkex_hkexsecurities_combinedretrans_omd_v1_48.news_line.dispatch[news_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Dissect News Line Utf16
  return hkex_hkexsecurities_combinedretrans_omd_v1_48.news_line_utf16.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- News Line Item: Repeating group of news lines.

hkex_hkexsecurities_combinedretrans_omd_v1_48.news_line_item = {}

-- Size: News Line Item
hkex_hkexsecurities_combinedretrans_omd_v1_48.news_line_item.size =
  hkex_hkexsecurities_combinedretrans_omd_v1_48.news_line.size

-- Display: News Line Item
hkex_hkexsecurities_combinedretrans_omd_v1_48.news_line_item.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: News Line Item
hkex_hkexsecurities_combinedretrans_omd_v1_48.news_line_item.fields = function(buffer, offset, packet, parent, news_line_item_index, news_type)
  local index = offset

  -- Implicit News Line Item Index
  if news_line_item_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.news_line_item_index, news_line_item_index)
    tree.set_generated(iteration)
  end

  -- News Line: Runtime Type with 2 branches
  index = hkex_hkexsecurities_combinedretrans_omd_v1_48.news_line.dissect(buffer, index, packet, parent, news_type)

  return index
end

-- Dissect: News Line Item
hkex_hkexsecurities_combinedretrans_omd_v1_48.news_line_item.dissect = function(buffer, offset, packet, parent, news_line_item_index, news_type)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.news_line_item, buffer(offset, 0))
    local index = hkex_hkexsecurities_combinedretrans_omd_v1_48.news_line_item.fields(buffer, offset, packet, parent, news_line_item_index, news_type)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.news_line_item.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexsecurities_combinedretrans_omd_v1_48.news_line_item.fields(buffer, offset, packet, parent, news_line_item_index, news_type)
  end
end

-----------------------------------------------------------------------
-- News Security: Repeating group of security codes referenced by this news item.

hkex_hkexsecurities_combinedretrans_omd_v1_48.news_security = {}

-- Size: News Security
hkex_hkexsecurities_combinedretrans_omd_v1_48.news_security.size =
  hkex_hkexsecurities_combinedretrans_omd_v1_48.security_code.size

-- Display: News Security
hkex_hkexsecurities_combinedretrans_omd_v1_48.news_security.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: News Security
hkex_hkexsecurities_combinedretrans_omd_v1_48.news_security.fields = function(buffer, offset, packet, parent, news_security_index)
  local index = offset

  -- Implicit News Security Index
  if news_security_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.news_security_index, news_security_index)
    tree.set_generated(iteration)
  end

  -- Security Code: Uint32
  index, security_code = hkex_hkexsecurities_combinedretrans_omd_v1_48.security_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: News Security
hkex_hkexsecurities_combinedretrans_omd_v1_48.news_security.dissect = function(buffer, offset, packet, parent, news_security_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.news_security, buffer(offset, 0))
    local index = hkex_hkexsecurities_combinedretrans_omd_v1_48.news_security.fields(buffer, offset, packet, parent, news_security_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.news_security.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexsecurities_combinedretrans_omd_v1_48.news_security.fields(buffer, offset, packet, parent, news_security_index)
  end
end

-----------------------------------------------------------------------
-- News Market: Repeating group of market codes referenced by this news item.

hkex_hkexsecurities_combinedretrans_omd_v1_48.news_market = {}

-- Size: News Market
hkex_hkexsecurities_combinedretrans_omd_v1_48.news_market.size =
  hkex_hkexsecurities_combinedretrans_omd_v1_48.market_code.size

-- Display: News Market
hkex_hkexsecurities_combinedretrans_omd_v1_48.news_market.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: News Market
hkex_hkexsecurities_combinedretrans_omd_v1_48.news_market.fields = function(buffer, offset, packet, parent, news_market_index)
  local index = offset

  -- Implicit News Market Index
  if news_market_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.news_market_index, news_market_index)
    tree.set_generated(iteration)
  end

  -- Market Code: String
  index, market_code = hkex_hkexsecurities_combinedretrans_omd_v1_48.market_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: News Market
hkex_hkexsecurities_combinedretrans_omd_v1_48.news_market.dissect = function(buffer, offset, packet, parent, news_market_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.news_market, buffer(offset, 0))
    local index = hkex_hkexsecurities_combinedretrans_omd_v1_48.news_market.fields(buffer, offset, packet, parent, news_market_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.news_market.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexsecurities_combinedretrans_omd_v1_48.news_market.fields(buffer, offset, packet, parent, news_market_index)
  end
end

-----------------------------------------------------------------------
-- Headline: News headline. ASCII encoded if NewsType is EXN, Unicode UTF-16LE encoded if NewsType
-- is EXC.

hkex_hkexsecurities_combinedretrans_omd_v1_48.headline = {}

-- Size: Headline
hkex_hkexsecurities_combinedretrans_omd_v1_48.headline.size = 320

-- Dispatch: Headline
hkex_hkexsecurities_combinedretrans_omd_v1_48.headline.dispatch = {
  ["EXN"] = hkex_hkexsecurities_combinedretrans_omd_v1_48.headline_ascii.dissect,
  ["EXC"] = hkex_hkexsecurities_combinedretrans_omd_v1_48.headline_utf16.dissect,
}

-- Dissect: Headline
hkex_hkexsecurities_combinedretrans_omd_v1_48.headline.dissect = function(buffer, offset, packet, parent, news_type)
  local dissect = hkex_hkexsecurities_combinedretrans_omd_v1_48.headline.dispatch[news_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Dissect Headline Utf16
  return hkex_hkexsecurities_combinedretrans_omd_v1_48.headline_utf16.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- News Message: The News message is generated whenever a news update occurs. The message indicates
-- which markets and/or securities the news applies to. If NoMarketCode and NoSecurityCodes are both
-- zero, the news applies to all markets. News may be fragmented across multiple consecutive
-- messages; LastFragment is 'Y' in the message with the last fragment. Headline is only carried in
-- the first message and blanked from the second message onwards.

hkex_hkexsecurities_combinedretrans_omd_v1_48.news_message = {}

-- Calculate size of: News Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.news_message.size = function(buffer, offset)
  local index = 0

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.news_type.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.news_id.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.headline.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.cancel_flag.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.last_fragment.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_4.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.release_time.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_2.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.no_market_codes.size

  -- Calculate field size from count
  local news_market_count = buffer(offset + index - 2, 2):le_uint()
  index = index + news_market_count * 4

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.second_filler_2.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.no_security_codes.size

  -- Calculate field size from count
  local news_security_count = buffer(offset + index - 2, 2):le_uint()
  index = index + news_security_count * 4

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.third_filler_2.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.no_news_lines.size

  -- Calculate field size from count
  local news_line_item_count = buffer(offset + index - 2, 2):le_uint()
  index = index + news_line_item_count * 160

  return index
end

-- Display: News Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.news_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: News Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.news_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- News Type: String
  index, news_type = hkex_hkexsecurities_combinedretrans_omd_v1_48.news_type.dissect(buffer, index, packet, parent)

  -- News Id: String
  index, news_id = hkex_hkexsecurities_combinedretrans_omd_v1_48.news_id.dissect(buffer, index, packet, parent)

  -- Headline: Runtime Type with 2 branches
  index = hkex_hkexsecurities_combinedretrans_omd_v1_48.headline.dissect(buffer, index, packet, parent, news_type)

  -- Cancel Flag: String
  index, cancel_flag = hkex_hkexsecurities_combinedretrans_omd_v1_48.cancel_flag.dissect(buffer, index, packet, parent)

  -- Last Fragment: String
  index, last_fragment = hkex_hkexsecurities_combinedretrans_omd_v1_48.last_fragment.dissect(buffer, index, packet, parent)

  -- Filler 4: String
  if show.padding then
    index, filler_4 = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_4.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_4.size
  end

  -- Release Time: Uint64
  index, release_time = hkex_hkexsecurities_combinedretrans_omd_v1_48.release_time.dissect(buffer, index, packet, parent)

  -- Filler 2: String
  if show.padding then
    index, filler_2 = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_2.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_2.size
  end

  -- No Market Codes: Uint16
  index, no_market_codes = hkex_hkexsecurities_combinedretrans_omd_v1_48.no_market_codes.dissect(buffer, index, packet, parent)

  -- Repeating: News Market
  for news_market_index = 1, no_market_codes do
    index, news_market = hkex_hkexsecurities_combinedretrans_omd_v1_48.news_market.dissect(buffer, index, packet, parent, news_market_index)
  end

  -- Second Filler 2: String
  if show.padding then
    index, second_filler_2 = hkex_hkexsecurities_combinedretrans_omd_v1_48.second_filler_2.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.second_filler_2.size
  end

  -- No Security Codes: Uint16
  index, no_security_codes = hkex_hkexsecurities_combinedretrans_omd_v1_48.no_security_codes.dissect(buffer, index, packet, parent)

  -- Repeating: News Security
  for news_security_index = 1, no_security_codes do
    index, news_security = hkex_hkexsecurities_combinedretrans_omd_v1_48.news_security.dissect(buffer, index, packet, parent, news_security_index)
  end

  -- Third Filler 2: String
  if show.padding then
    index, third_filler_2 = hkex_hkexsecurities_combinedretrans_omd_v1_48.third_filler_2.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.third_filler_2.size
  end

  -- No News Lines: Uint16
  index, no_news_lines = hkex_hkexsecurities_combinedretrans_omd_v1_48.no_news_lines.dissect(buffer, index, packet, parent)

  -- Repeating: News Line Item
  for news_line_item_index = 1, no_news_lines do
    index, news_line_item = hkex_hkexsecurities_combinedretrans_omd_v1_48.news_line_item.dissect(buffer, index, packet, parent, news_line_item_index, news_type)
  end

  return index
end

-- Dissect: News Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.news_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.news_message, buffer(offset, 0))
    local index = hkex_hkexsecurities_combinedretrans_omd_v1_48.news_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.news_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexsecurities_combinedretrans_omd_v1_48.news_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Modify Order Message: The Modify Order message is generated when an existing order identified by
-- the OrderId is modified. The only attribute that can be modified is the quantity. Note for
-- Securities instruments the OrderBookPosition is always set to zero.

hkex_hkexsecurities_combinedretrans_omd_v1_48.modify_order_message = {}

-- Size: Modify Order Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.modify_order_message.size =
  hkex_hkexsecurities_combinedretrans_omd_v1_48.security_code.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.order_id.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.quantity.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.side.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_2.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.order_book_position.size

-- Display: Modify Order Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.modify_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Modify Order Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.modify_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Code: Uint32
  index, security_code = hkex_hkexsecurities_combinedretrans_omd_v1_48.security_code.dissect(buffer, index, packet, parent)

  -- Order Id: Uint64
  index, order_id = hkex_hkexsecurities_combinedretrans_omd_v1_48.order_id.dissect(buffer, index, packet, parent)

  -- Quantity: Uint32
  index, quantity = hkex_hkexsecurities_combinedretrans_omd_v1_48.quantity.dissect(buffer, index, packet, parent)

  -- Side: Uint16
  index, side = hkex_hkexsecurities_combinedretrans_omd_v1_48.side.dissect(buffer, index, packet, parent)

  -- Filler 2: String
  if show.padding then
    index, filler_2 = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_2.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_2.size
  end

  -- Order Book Position: Int32
  index, order_book_position = hkex_hkexsecurities_combinedretrans_omd_v1_48.order_book_position.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Modify Order Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.modify_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.modify_order_message, buffer(offset, 0))
    local index = hkex_hkexsecurities_combinedretrans_omd_v1_48.modify_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.modify_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexsecurities_combinedretrans_omd_v1_48.modify_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Indicative Equilibrium Price Message: The Indicative Equilibrium Price (IEP) message is generated
-- whenever there is change of the IEP or Indicative Equilibrium Volume (IEV) during Pre-Opening
-- Session (POS) or Closing Auction Session (CAS). The IEP is 0 when IEP does not exist.

hkex_hkexsecurities_combinedretrans_omd_v1_48.indicative_equilibrium_price_message = {}

-- Size: Indicative Equilibrium Price Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.indicative_equilibrium_price_message.size =
  hkex_hkexsecurities_combinedretrans_omd_v1_48.security_code.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.price.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.aggregate_quantity.size

-- Display: Indicative Equilibrium Price Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.indicative_equilibrium_price_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Indicative Equilibrium Price Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.indicative_equilibrium_price_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Code: Uint32
  index, security_code = hkex_hkexsecurities_combinedretrans_omd_v1_48.security_code.dissect(buffer, index, packet, parent)

  -- Price: Int32
  index, price = hkex_hkexsecurities_combinedretrans_omd_v1_48.price.dissect(buffer, index, packet, parent)

  -- Aggregate Quantity: Uint64
  index, aggregate_quantity = hkex_hkexsecurities_combinedretrans_omd_v1_48.aggregate_quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Indicative Equilibrium Price Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.indicative_equilibrium_price_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.indicative_equilibrium_price_message, buffer(offset, 0))
    local index = hkex_hkexsecurities_combinedretrans_omd_v1_48.indicative_equilibrium_price_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.indicative_equilibrium_price_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexsecurities_combinedretrans_omd_v1_48.indicative_equilibrium_price_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Index Data Message: The Index Data message contains all the real-time data for a given index.
-- Fields may be populated with null values to indicate when an update is not provided.

hkex_hkexsecurities_combinedretrans_omd_v1_48.index_data_message = {}

-- Size: Index Data Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.index_data_message.size =
  hkex_hkexsecurities_combinedretrans_omd_v1_48.index_code.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.index_status.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.index_time.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.index_value.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.net_chg_prev_day.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.high_value.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.low_value.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.eas_value.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.index_turnover.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.opening_value.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.closing_value.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.previous_ses_close.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.index_volume.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.net_chg_prev_day_pct.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.exception.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_3.size

-- Display: Index Data Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.index_data_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Index Data Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.index_data_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Index Code: String
  index, index_code = hkex_hkexsecurities_combinedretrans_omd_v1_48.index_code.dissect(buffer, index, packet, parent)

  -- Index Status: String
  index, index_status = hkex_hkexsecurities_combinedretrans_omd_v1_48.index_status.dissect(buffer, index, packet, parent)

  -- Index Time: Int64
  index, index_time = hkex_hkexsecurities_combinedretrans_omd_v1_48.index_time.dissect(buffer, index, packet, parent)

  -- Index Value: Int64
  index, index_value = hkex_hkexsecurities_combinedretrans_omd_v1_48.index_value.dissect(buffer, index, packet, parent)

  -- Net Chg Prev Day: Int64
  index, net_chg_prev_day = hkex_hkexsecurities_combinedretrans_omd_v1_48.net_chg_prev_day.dissect(buffer, index, packet, parent)

  -- High Value: Int64
  index, high_value = hkex_hkexsecurities_combinedretrans_omd_v1_48.high_value.dissect(buffer, index, packet, parent)

  -- Low Value: Int64
  index, low_value = hkex_hkexsecurities_combinedretrans_omd_v1_48.low_value.dissect(buffer, index, packet, parent)

  -- Eas Value: Int64
  index, eas_value = hkex_hkexsecurities_combinedretrans_omd_v1_48.eas_value.dissect(buffer, index, packet, parent)

  -- Index Turnover: Int64
  index, index_turnover = hkex_hkexsecurities_combinedretrans_omd_v1_48.index_turnover.dissect(buffer, index, packet, parent)

  -- Opening Value: Int64
  index, opening_value = hkex_hkexsecurities_combinedretrans_omd_v1_48.opening_value.dissect(buffer, index, packet, parent)

  -- Closing Value: Int64
  index, closing_value = hkex_hkexsecurities_combinedretrans_omd_v1_48.closing_value.dissect(buffer, index, packet, parent)

  -- Previous Ses Close: Int64
  index, previous_ses_close = hkex_hkexsecurities_combinedretrans_omd_v1_48.previous_ses_close.dissect(buffer, index, packet, parent)

  -- Index Volume: Int64
  index, index_volume = hkex_hkexsecurities_combinedretrans_omd_v1_48.index_volume.dissect(buffer, index, packet, parent)

  -- Net Chg Prev Day Pct: Int32
  index, net_chg_prev_day_pct = hkex_hkexsecurities_combinedretrans_omd_v1_48.net_chg_prev_day_pct.dissect(buffer, index, packet, parent)

  -- Exception: String
  index, exception = hkex_hkexsecurities_combinedretrans_omd_v1_48.exception.dissect(buffer, index, packet, parent)

  -- Filler 3: String
  if show.padding then
    index, filler_3 = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_3.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_3.size
  end

  return index
end

-- Dissect: Index Data Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.index_data_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.index_data_message, buffer(offset, 0))
    local index = hkex_hkexsecurities_combinedretrans_omd_v1_48.index_data_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.index_data_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexsecurities_combinedretrans_omd_v1_48.index_data_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Index Definition Message: The Index Definition message contains the static referential data for
-- the given index and is generated at the start of the business day. May be re-disseminated during
-- trading hours.

hkex_hkexsecurities_combinedretrans_omd_v1_48.index_definition_message = {}

-- Size: Index Definition Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.index_definition_message.size =
  hkex_hkexsecurities_combinedretrans_omd_v1_48.index_code.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.index_source.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.currency_code.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_1.size

-- Display: Index Definition Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.index_definition_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Index Definition Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.index_definition_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Index Code: String
  index, index_code = hkex_hkexsecurities_combinedretrans_omd_v1_48.index_code.dissect(buffer, index, packet, parent)

  -- Index Source: String
  index, index_source = hkex_hkexsecurities_combinedretrans_omd_v1_48.index_source.dissect(buffer, index, packet, parent)

  -- Currency Code: String
  index, currency_code = hkex_hkexsecurities_combinedretrans_omd_v1_48.currency_code.dissect(buffer, index, packet, parent)

  -- Filler 1: String
  if show.padding then
    index, filler_1 = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_1.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_1.size
  end

  return index
end

-- Dissect: Index Definition Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.index_definition_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.index_definition_message, buffer(offset, 0))
    local index = hkex_hkexsecurities_combinedretrans_omd_v1_48.index_definition_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.index_definition_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexsecurities_combinedretrans_omd_v1_48.index_definition_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Delete Order Message: The Delete Order message is generated when an existing order identified by
-- the OrderId is deleted.

hkex_hkexsecurities_combinedretrans_omd_v1_48.delete_order_message = {}

-- Size: Delete Order Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.delete_order_message.size =
  hkex_hkexsecurities_combinedretrans_omd_v1_48.security_code.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.order_id.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.side.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_2.size

-- Display: Delete Order Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.delete_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Delete Order Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.delete_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Code: Uint32
  index, security_code = hkex_hkexsecurities_combinedretrans_omd_v1_48.security_code.dissect(buffer, index, packet, parent)

  -- Order Id: Uint64
  index, order_id = hkex_hkexsecurities_combinedretrans_omd_v1_48.order_id.dissect(buffer, index, packet, parent)

  -- Side: Uint16
  index, side = hkex_hkexsecurities_combinedretrans_omd_v1_48.side.dissect(buffer, index, packet, parent)

  -- Filler 2: String
  if show.padding then
    index, filler_2 = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_2.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_2.size
  end

  return index
end

-- Dissect: Delete Order Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.delete_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.delete_order_message, buffer(offset, 0))
    local index = hkex_hkexsecurities_combinedretrans_omd_v1_48.delete_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.delete_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexsecurities_combinedretrans_omd_v1_48.delete_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Delete Odd Lot Order Message: The Delete Odd Lot Order message is generated when an existing odd
-- lot order identified by the OrderId is deleted.

hkex_hkexsecurities_combinedretrans_omd_v1_48.delete_odd_lot_order_message = {}

-- Size: Delete Odd Lot Order Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.delete_odd_lot_order_message.size =
  hkex_hkexsecurities_combinedretrans_omd_v1_48.security_code.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.order_id.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.broker_id.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.side.size

-- Display: Delete Odd Lot Order Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.delete_odd_lot_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Delete Odd Lot Order Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.delete_odd_lot_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Code: Uint32
  index, security_code = hkex_hkexsecurities_combinedretrans_omd_v1_48.security_code.dissect(buffer, index, packet, parent)

  -- Order Id: Uint64
  index, order_id = hkex_hkexsecurities_combinedretrans_omd_v1_48.order_id.dissect(buffer, index, packet, parent)

  -- Broker Id: Uint16
  index, broker_id = hkex_hkexsecurities_combinedretrans_omd_v1_48.broker_id.dissect(buffer, index, packet, parent)

  -- Side: Uint16
  index, side = hkex_hkexsecurities_combinedretrans_omd_v1_48.side.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Delete Odd Lot Order Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.delete_odd_lot_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.delete_odd_lot_order_message, buffer(offset, 0))
    local index = hkex_hkexsecurities_combinedretrans_omd_v1_48.delete_odd_lot_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.delete_odd_lot_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexsecurities_combinedretrans_omd_v1_48.delete_odd_lot_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Disaster Recovery Signal Message: The Disaster Recovery (DR) Signal message is sent on a
-- dedicated multicast channel whenever a site failover scenario is triggered.

hkex_hkexsecurities_combinedretrans_omd_v1_48.disaster_recovery_signal_message = {}

-- Size: Disaster Recovery Signal Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.disaster_recovery_signal_message.size =
  hkex_hkexsecurities_combinedretrans_omd_v1_48.dr_status.size

-- Display: Disaster Recovery Signal Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.disaster_recovery_signal_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Disaster Recovery Signal Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.disaster_recovery_signal_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dr Status: Uint32
  index, dr_status = hkex_hkexsecurities_combinedretrans_omd_v1_48.dr_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Disaster Recovery Signal Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.disaster_recovery_signal_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.disaster_recovery_signal_message, buffer(offset, 0))
    local index = hkex_hkexsecurities_combinedretrans_omd_v1_48.disaster_recovery_signal_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.disaster_recovery_signal_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexsecurities_combinedretrans_omd_v1_48.disaster_recovery_signal_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Sequence Reset Message: The Sequence Reset message is sent on each multicast channel at start of
-- day. It may also be sent when there is a need for the rectification of stock reference data
-- before market open.

hkex_hkexsecurities_combinedretrans_omd_v1_48.sequence_reset_message = {}

-- Size: Sequence Reset Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.sequence_reset_message.size =
  hkex_hkexsecurities_combinedretrans_omd_v1_48.new_seq_no.size

-- Display: Sequence Reset Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.sequence_reset_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequence Reset Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.sequence_reset_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- New Seq No: Uint32
  index, new_seq_no = hkex_hkexsecurities_combinedretrans_omd_v1_48.new_seq_no.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sequence Reset Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.sequence_reset_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.sequence_reset_message, buffer(offset, 0))
    local index = hkex_hkexsecurities_combinedretrans_omd_v1_48.sequence_reset_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.sequence_reset_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexsecurities_combinedretrans_omd_v1_48.sequence_reset_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Closing Price Message: The Closing Price message is generated near the end of the business day
-- for each security. If the closing price is not available, ClosingPrice is set to 0.
-- NumberOfTrades is not populated for SS (OMD Securities Standard) clients.

hkex_hkexsecurities_combinedretrans_omd_v1_48.closing_price_message = {}

-- Size: Closing Price Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.closing_price_message.size =
  hkex_hkexsecurities_combinedretrans_omd_v1_48.security_code.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.closing_price.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.number_of_trades.size

-- Display: Closing Price Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.closing_price_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Closing Price Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.closing_price_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Code: Uint32
  index, security_code = hkex_hkexsecurities_combinedretrans_omd_v1_48.security_code.dissect(buffer, index, packet, parent)

  -- Closing Price: Int32
  index, closing_price = hkex_hkexsecurities_combinedretrans_omd_v1_48.closing_price.dissect(buffer, index, packet, parent)

  -- Number Of Trades: Uint32
  index, number_of_trades = hkex_hkexsecurities_combinedretrans_omd_v1_48.number_of_trades.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Closing Price Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.closing_price_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.closing_price_message, buffer(offset, 0))
    local index = hkex_hkexsecurities_combinedretrans_omd_v1_48.closing_price_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.closing_price_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexsecurities_combinedretrans_omd_v1_48.closing_price_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Bq Item: Broker queue repeating item.

hkex_hkexsecurities_combinedretrans_omd_v1_48.bq_item = {}

-- Size: Bq Item
hkex_hkexsecurities_combinedretrans_omd_v1_48.bq_item.size =
  hkex_hkexsecurities_combinedretrans_omd_v1_48.item.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.type.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_1.size

-- Display: Bq Item
hkex_hkexsecurities_combinedretrans_omd_v1_48.bq_item.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Bq Item
hkex_hkexsecurities_combinedretrans_omd_v1_48.bq_item.fields = function(buffer, offset, packet, parent, bq_item_index)
  local index = offset

  -- Implicit Bq Item Index
  if bq_item_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.bq_item_index, bq_item_index)
    tree.set_generated(iteration)
  end

  -- Item: Uint16
  index, item = hkex_hkexsecurities_combinedretrans_omd_v1_48.item.dissect(buffer, index, packet, parent)

  -- Type: String
  index, type = hkex_hkexsecurities_combinedretrans_omd_v1_48.type.dissect(buffer, index, packet, parent)

  -- Filler 1: String
  if show.padding then
    index, filler_1 = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_1.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_1.size
  end

  return index
end

-- Dissect: Bq Item
hkex_hkexsecurities_combinedretrans_omd_v1_48.bq_item.dissect = function(buffer, offset, packet, parent, bq_item_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.bq_item, buffer(offset, 0))
    local index = hkex_hkexsecurities_combinedretrans_omd_v1_48.bq_item.fields(buffer, offset, packet, parent, bq_item_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.bq_item.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexsecurities_combinedretrans_omd_v1_48.bq_item.fields(buffer, offset, packet, parent, bq_item_index)
  end
end

-----------------------------------------------------------------------
-- Broker Queue Message: The Broker Queue message contains the priority list of the (max) top 40
-- broker IDs for a given side, and is generated whenever any of the entries in the list are
-- modified. Entries are ordered according to distance away from the best price. Spread level
-- entries are marked with Type set to 'S'.

hkex_hkexsecurities_combinedretrans_omd_v1_48.broker_queue_message = {}

-- Calculate size of: Broker Queue Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.broker_queue_message.size = function(buffer, offset)
  local index = 0

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.security_code.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.item_count.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.broker_side.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.bq_more_flag.size

  -- Calculate field size from count
  local bq_item_count = buffer(offset + index - 4, 1):uint()
  index = index + bq_item_count * 4

  return index
end

-- Display: Broker Queue Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.broker_queue_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Broker Queue Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.broker_queue_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Code: Uint32
  index, security_code = hkex_hkexsecurities_combinedretrans_omd_v1_48.security_code.dissect(buffer, index, packet, parent)

  -- Item Count: Uint8
  index, item_count = hkex_hkexsecurities_combinedretrans_omd_v1_48.item_count.dissect(buffer, index, packet, parent)

  -- Broker Side: Uint16
  index, broker_side = hkex_hkexsecurities_combinedretrans_omd_v1_48.broker_side.dissect(buffer, index, packet, parent)

  -- Bq More Flag: String
  index, bq_more_flag = hkex_hkexsecurities_combinedretrans_omd_v1_48.bq_more_flag.dissect(buffer, index, packet, parent)

  -- Repeating: Bq Item
  for bq_item_index = 1, item_count do
    index, bq_item = hkex_hkexsecurities_combinedretrans_omd_v1_48.bq_item.dissect(buffer, index, packet, parent, bq_item_index)
  end

  return index
end

-- Dissect: Broker Queue Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.broker_queue_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.broker_queue_message, buffer(offset, 0))
    local index = hkex_hkexsecurities_combinedretrans_omd_v1_48.broker_queue_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.broker_queue_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexsecurities_combinedretrans_omd_v1_48.broker_queue_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Book Entry: Aggregate order book entry repeating group.

hkex_hkexsecurities_combinedretrans_omd_v1_48.book_entry = {}

-- Size: Book Entry
hkex_hkexsecurities_combinedretrans_omd_v1_48.book_entry.size =
  hkex_hkexsecurities_combinedretrans_omd_v1_48.aggregate_quantity.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.price.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.number_of_orders.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.side.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.price_level.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.update_action.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_4.size

-- Display: Book Entry
hkex_hkexsecurities_combinedretrans_omd_v1_48.book_entry.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Book Entry
hkex_hkexsecurities_combinedretrans_omd_v1_48.book_entry.fields = function(buffer, offset, packet, parent, book_entry_index)
  local index = offset

  -- Implicit Book Entry Index
  if book_entry_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.book_entry_index, book_entry_index)
    tree.set_generated(iteration)
  end

  -- Aggregate Quantity: Uint64
  index, aggregate_quantity = hkex_hkexsecurities_combinedretrans_omd_v1_48.aggregate_quantity.dissect(buffer, index, packet, parent)

  -- Price: Int32
  index, price = hkex_hkexsecurities_combinedretrans_omd_v1_48.price.dissect(buffer, index, packet, parent)

  -- Number Of Orders: Uint32
  index, number_of_orders = hkex_hkexsecurities_combinedretrans_omd_v1_48.number_of_orders.dissect(buffer, index, packet, parent)

  -- Side: Uint16
  index, side = hkex_hkexsecurities_combinedretrans_omd_v1_48.side.dissect(buffer, index, packet, parent)

  -- Price Level: Uint8
  index, price_level = hkex_hkexsecurities_combinedretrans_omd_v1_48.price_level.dissect(buffer, index, packet, parent)

  -- Update Action: Uint8
  index, update_action = hkex_hkexsecurities_combinedretrans_omd_v1_48.update_action.dissect(buffer, index, packet, parent)

  -- Filler 4: String
  if show.padding then
    index, filler_4 = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_4.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_4.size
  end

  return index
end

-- Dissect: Book Entry
hkex_hkexsecurities_combinedretrans_omd_v1_48.book_entry.dissect = function(buffer, offset, packet, parent, book_entry_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.book_entry, buffer(offset, 0))
    local index = hkex_hkexsecurities_combinedretrans_omd_v1_48.book_entry.fields(buffer, offset, packet, parent, book_entry_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.book_entry.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexsecurities_combinedretrans_omd_v1_48.book_entry.fields(buffer, offset, packet, parent, book_entry_index)
  end
end

-----------------------------------------------------------------------
-- Aggregate Order Book Update Message: The Aggregate Order Book Update message is sent whenever
-- there is an orderbook change. Applies to Board Lots only.

hkex_hkexsecurities_combinedretrans_omd_v1_48.aggregate_order_book_update_message = {}

-- Calculate size of: Aggregate Order Book Update Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.aggregate_order_book_update_message.size = function(buffer, offset)
  local index = 0

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.security_code.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_3.size

  index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.no_entries.size

  -- Calculate field size from count
  local book_entry_count = buffer(offset + index - 1, 1):uint()
  index = index + book_entry_count * 24

  return index
end

-- Display: Aggregate Order Book Update Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.aggregate_order_book_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Aggregate Order Book Update Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.aggregate_order_book_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Code: Uint32
  index, security_code = hkex_hkexsecurities_combinedretrans_omd_v1_48.security_code.dissect(buffer, index, packet, parent)

  -- Filler 3: String
  if show.padding then
    index, filler_3 = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_3.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_3.size
  end

  -- No Entries: Uint8
  index, no_entries = hkex_hkexsecurities_combinedretrans_omd_v1_48.no_entries.dissect(buffer, index, packet, parent)

  -- Repeating: Book Entry
  for book_entry_index = 1, no_entries do
    index, book_entry = hkex_hkexsecurities_combinedretrans_omd_v1_48.book_entry.dissect(buffer, index, packet, parent, book_entry_index)
  end

  return index
end

-- Dissect: Aggregate Order Book Update Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.aggregate_order_book_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.aggregate_order_book_update_message, buffer(offset, 0))
    local index = hkex_hkexsecurities_combinedretrans_omd_v1_48.aggregate_order_book_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.aggregate_order_book_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexsecurities_combinedretrans_omd_v1_48.aggregate_order_book_update_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Add Order Message: The Add Order message is generated when a new order is inserted into the order
-- book. The OrderId is unique per security but will not increment consecutively. Note for
-- Securities instruments the OrderBookPosition is always set to zero.

hkex_hkexsecurities_combinedretrans_omd_v1_48.add_order_message = {}

-- Size: Add Order Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.add_order_message.size =
  hkex_hkexsecurities_combinedretrans_omd_v1_48.security_code.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.order_id.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.price.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.quantity.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.side.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.order_type.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_1.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.order_book_position.size

-- Display: Add Order Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.add_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.add_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Code: Uint32
  index, security_code = hkex_hkexsecurities_combinedretrans_omd_v1_48.security_code.dissect(buffer, index, packet, parent)

  -- Order Id: Uint64
  index, order_id = hkex_hkexsecurities_combinedretrans_omd_v1_48.order_id.dissect(buffer, index, packet, parent)

  -- Price: Int32
  index, price = hkex_hkexsecurities_combinedretrans_omd_v1_48.price.dissect(buffer, index, packet, parent)

  -- Quantity: Uint32
  index, quantity = hkex_hkexsecurities_combinedretrans_omd_v1_48.quantity.dissect(buffer, index, packet, parent)

  -- Side: Uint16
  index, side = hkex_hkexsecurities_combinedretrans_omd_v1_48.side.dissect(buffer, index, packet, parent)

  -- Order Type: String
  index, order_type = hkex_hkexsecurities_combinedretrans_omd_v1_48.order_type.dissect(buffer, index, packet, parent)

  -- Filler 1: String
  if show.padding then
    index, filler_1 = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_1.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.filler_1.size
  end

  -- Order Book Position: Int32
  index, order_book_position = hkex_hkexsecurities_combinedretrans_omd_v1_48.order_book_position.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.add_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.add_order_message, buffer(offset, 0))
    local index = hkex_hkexsecurities_combinedretrans_omd_v1_48.add_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.add_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexsecurities_combinedretrans_omd_v1_48.add_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Add Odd Lot Order Message: The Add Odd Lot Order message is generated when a new odd lot order is
-- inserted into the order book.

hkex_hkexsecurities_combinedretrans_omd_v1_48.add_odd_lot_order_message = {}

-- Size: Add Odd Lot Order Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.add_odd_lot_order_message.size =
  hkex_hkexsecurities_combinedretrans_omd_v1_48.security_code.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.order_id.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.price.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.quantity.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.broker_id.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.side.size

-- Display: Add Odd Lot Order Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.add_odd_lot_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Odd Lot Order Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.add_odd_lot_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Code: Uint32
  index, security_code = hkex_hkexsecurities_combinedretrans_omd_v1_48.security_code.dissect(buffer, index, packet, parent)

  -- Order Id: Uint64
  index, order_id = hkex_hkexsecurities_combinedretrans_omd_v1_48.order_id.dissect(buffer, index, packet, parent)

  -- Price: Int32
  index, price = hkex_hkexsecurities_combinedretrans_omd_v1_48.price.dissect(buffer, index, packet, parent)

  -- Quantity: Uint32
  index, quantity = hkex_hkexsecurities_combinedretrans_omd_v1_48.quantity.dissect(buffer, index, packet, parent)

  -- Broker Id: Uint16
  index, broker_id = hkex_hkexsecurities_combinedretrans_omd_v1_48.broker_id.dissect(buffer, index, packet, parent)

  -- Side: Uint16
  index, side = hkex_hkexsecurities_combinedretrans_omd_v1_48.side.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Odd Lot Order Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.add_odd_lot_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.add_odd_lot_order_message, buffer(offset, 0))
    local index = hkex_hkexsecurities_combinedretrans_omd_v1_48.add_odd_lot_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.add_odd_lot_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexsecurities_combinedretrans_omd_v1_48.add_odd_lot_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Payload: Branch

hkex_hkexsecurities_combinedretrans_omd_v1_48.payload = {}

-- Dispatch: Payload
hkex_hkexsecurities_combinedretrans_omd_v1_48.payload.dispatch = {
  [33] = hkex_hkexsecurities_combinedretrans_omd_v1_48.add_odd_lot_order_message.dissect,
  [30] = hkex_hkexsecurities_combinedretrans_omd_v1_48.add_order_message.dissect,
  [53] = hkex_hkexsecurities_combinedretrans_omd_v1_48.aggregate_order_book_update_message.dissect,
  [54] = hkex_hkexsecurities_combinedretrans_omd_v1_48.broker_queue_message.dissect,
  [62] = hkex_hkexsecurities_combinedretrans_omd_v1_48.closing_price_message.dissect,
  [100] = hkex_hkexsecurities_combinedretrans_omd_v1_48.sequence_reset_message.dissect,
  [105] = hkex_hkexsecurities_combinedretrans_omd_v1_48.disaster_recovery_signal_message.dissect,
  [34] = hkex_hkexsecurities_combinedretrans_omd_v1_48.delete_odd_lot_order_message.dissect,
  [32] = hkex_hkexsecurities_combinedretrans_omd_v1_48.delete_order_message.dissect,
  [70] = hkex_hkexsecurities_combinedretrans_omd_v1_48.index_definition_message.dissect,
  [71] = hkex_hkexsecurities_combinedretrans_omd_v1_48.index_data_message.dissect,
  [41] = hkex_hkexsecurities_combinedretrans_omd_v1_48.indicative_equilibrium_price_message.dissect,
  [31] = hkex_hkexsecurities_combinedretrans_omd_v1_48.modify_order_message.dissect,
  [22] = hkex_hkexsecurities_combinedretrans_omd_v1_48.news_message.dissect,
  [40] = hkex_hkexsecurities_combinedretrans_omd_v1_48.nominal_price_message.dissect,
  [56] = hkex_hkexsecurities_combinedretrans_omd_v1_48.order_imbalance_message.dissect,
  [10] = hkex_hkexsecurities_combinedretrans_omd_v1_48.market_definition_message.dissect,
  [11] = hkex_hkexsecurities_combinedretrans_omd_v1_48.security_definition_message.dissect,
  [13] = hkex_hkexsecurities_combinedretrans_omd_v1_48.liquidity_provider_message.dissect,
  [14] = hkex_hkexsecurities_combinedretrans_omd_v1_48.currency_rate_message.dissect,
  [43] = hkex_hkexsecurities_combinedretrans_omd_v1_48.reference_price_message.dissect,
  [203] = hkex_hkexsecurities_combinedretrans_omd_v1_48.refresh_complete_message.dissect,
  [101] = hkex_hkexsecurities_combinedretrans_omd_v1_48.logon_message.dissect,
  [102] = hkex_hkexsecurities_combinedretrans_omd_v1_48.logon_response_message.dissect,
  [201] = hkex_hkexsecurities_combinedretrans_omd_v1_48.retransmission_request_message.dissect,
  [202] = hkex_hkexsecurities_combinedretrans_omd_v1_48.retransmission_response_message.dissect,
  [60] = hkex_hkexsecurities_combinedretrans_omd_v1_48.statistics_message.dissect,
  [61] = hkex_hkexsecurities_combinedretrans_omd_v1_48.market_turnover_message.dissect,
  [44] = hkex_hkexsecurities_combinedretrans_omd_v1_48.yield_message.dissect,
  [20] = hkex_hkexsecurities_combinedretrans_omd_v1_48.trading_session_status_message.dissect,
  [21] = hkex_hkexsecurities_combinedretrans_omd_v1_48.security_status_message.dissect,
  [80] = hkex_hkexsecurities_combinedretrans_omd_v1_48.stock_connect_daily_quota_balance_message.dissect,
  [81] = hkex_hkexsecurities_combinedretrans_omd_v1_48.stock_connect_market_turnover_message.dissect,
  [50] = hkex_hkexsecurities_combinedretrans_omd_v1_48.trade_message.dissect,
  [51] = hkex_hkexsecurities_combinedretrans_omd_v1_48.trade_cancel_message.dissect,
  [52] = hkex_hkexsecurities_combinedretrans_omd_v1_48.trade_ticker_message.dissect,
  [23] = hkex_hkexsecurities_combinedretrans_omd_v1_48.vcm_trigger_message.dissect,
}

-- Dissect: Payload
hkex_hkexsecurities_combinedretrans_omd_v1_48.payload.dissect = function(buffer, offset, packet, parent, msg_type)
  local dissect = hkex_hkexsecurities_combinedretrans_omd_v1_48.payload.dispatch[msg_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Msg Header: Omd message header

hkex_hkexsecurities_combinedretrans_omd_v1_48.msg_header = {}

-- Size: Msg Header
hkex_hkexsecurities_combinedretrans_omd_v1_48.msg_header.size =
  hkex_hkexsecurities_combinedretrans_omd_v1_48.msg_size.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.msg_type.size

-- Display: Msg Header
hkex_hkexsecurities_combinedretrans_omd_v1_48.msg_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Msg Header
hkex_hkexsecurities_combinedretrans_omd_v1_48.msg_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Msg Size: 2 Byte Unsigned Fixed Width Integer
  index, msg_size = hkex_hkexsecurities_combinedretrans_omd_v1_48.msg_size.dissect(buffer, index, packet, parent)

  -- Msg Type: 2 Byte Unsigned Fixed Width Integer Enum with 37 values
  index, msg_type = hkex_hkexsecurities_combinedretrans_omd_v1_48.msg_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Msg Header
hkex_hkexsecurities_combinedretrans_omd_v1_48.msg_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.msg_header, buffer(offset, 0))
    local index = hkex_hkexsecurities_combinedretrans_omd_v1_48.msg_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.msg_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexsecurities_combinedretrans_omd_v1_48.msg_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Message

hkex_hkexsecurities_combinedretrans_omd_v1_48.message = {}

-- Display: Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Msg Header: Struct of 2 fields
  index, msg_header = hkex_hkexsecurities_combinedretrans_omd_v1_48.msg_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Msg Type
  local msg_type = buffer(index - 2, 2):le_uint()

  -- Payload: Runtime Type with 37 branches
  index = hkex_hkexsecurities_combinedretrans_omd_v1_48.payload.dissect(buffer, index, packet, parent, msg_type)

  return index
end

-- Dissect: Message
hkex_hkexsecurities_combinedretrans_omd_v1_48.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset + size_of_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.message, buffer(offset, 0))
    local decoded, failure = pcall(hkex_hkexsecurities_combinedretrans_omd_v1_48.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end
    tree.set_len(parent, size_of_message)
    local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(hkex_hkexsecurities_combinedretrans_omd_v1_48.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end

    return index
  end
end

-----------------------------------------------------------------------
-- Packet Header: Omd packet header (byte-identical to the Udp form; SeqNum and SendTime set to 0 on
-- Tcp per §3.5)

hkex_hkexsecurities_combinedretrans_omd_v1_48.packet_header = {}

-- Size: Packet Header
hkex_hkexsecurities_combinedretrans_omd_v1_48.packet_header.size =
  hkex_hkexsecurities_combinedretrans_omd_v1_48.pkt_size.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.msg_count.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.filler.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.seq_num.size + 
  hkex_hkexsecurities_combinedretrans_omd_v1_48.send_time.size

-- Display: Packet Header
hkex_hkexsecurities_combinedretrans_omd_v1_48.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
hkex_hkexsecurities_combinedretrans_omd_v1_48.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Pkt Size: 2 Byte Unsigned Fixed Width Integer
  index, pkt_size = hkex_hkexsecurities_combinedretrans_omd_v1_48.pkt_size.dissect(buffer, index, packet, parent)

  -- Msg Count: 1 Byte Unsigned Fixed Width Integer
  index, msg_count = hkex_hkexsecurities_combinedretrans_omd_v1_48.msg_count.dissect(buffer, index, packet, parent)

  -- Filler: 1 Byte
  if show.padding then
    index, filler = hkex_hkexsecurities_combinedretrans_omd_v1_48.filler.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexsecurities_combinedretrans_omd_v1_48.filler.size
  end

  -- Seq Num: 4 Byte Unsigned Fixed Width Integer
  index, seq_num = hkex_hkexsecurities_combinedretrans_omd_v1_48.seq_num.dissect(buffer, index, packet, parent)

  -- Send Time: 8 Byte Unsigned Fixed Width Integer
  index, send_time = hkex_hkexsecurities_combinedretrans_omd_v1_48.send_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Packet Header
hkex_hkexsecurities_combinedretrans_omd_v1_48.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.fields.packet_header, buffer(offset, 0))
    local index = hkex_hkexsecurities_combinedretrans_omd_v1_48.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexsecurities_combinedretrans_omd_v1_48.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexsecurities_combinedretrans_omd_v1_48.packet_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Packet: Omd Tcp Packet

hkex_hkexsecurities_combinedretrans_omd_v1_48.packet = {}

-- Verify required size of Tcp packet
hkex_hkexsecurities_combinedretrans_omd_v1_48.packet.requiredsize = function(buffer)
  return buffer:len() >= hkex_hkexsecurities_combinedretrans_omd_v1_48.packet_header.size
end

-- Dissect Packet
hkex_hkexsecurities_combinedretrans_omd_v1_48.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Packet Header: Struct of 5 fields
  index, packet_header = hkex_hkexsecurities_combinedretrans_omd_v1_48.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Msg Count
  local msg_count = buffer(index - 14, 1):uint()

  -- Repeating: Message
  for message_index = 1, msg_count do

    -- Dependency element: Msg Size
    local msg_size = buffer(index, 2):le_uint()

    -- Runtime Size Of: Message
    index, message = hkex_hkexsecurities_combinedretrans_omd_v1_48.message.dissect(buffer, index, packet, parent, msg_size, message_index)
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.init()
end

-- Dissector for Hkex HkexSecurities CombinedRetrans Omd 1.48
function omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.name

  local length = buffer:len()
  local index = 0

  -- Dissect each message the segment carries
  while index < length do
    local remaining = length - index

    -- The message length lives in the header: wait for the header before reading it
    if remaining < hkex_hkexsecurities_combinedretrans_omd_v1_48.packet_header.size then
      packet.desegment_offset = index
      packet.desegment_len = DESEGMENT_ONE_MORE_SEGMENT
      return length
    end

    local size = buffer(index, 2):le_uint()
    -- Stop where the size cannot hold what it is read from: no message after it can be found
    if size < 16 then
      parent:add_proto_expert_info(omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.experts.pkt_size_too_small, "Packet of "..size.." bytes ends inside its Packet Header")
      return length
    end

    -- A message split across segments: ask TCP for exactly the bytes still missing
    if remaining < size then
      packet.desegment_offset = index
      packet.desegment_len = size - remaining
      return length
    end

    local protocol = tree.add(parent, omi_hkex_hkexsecurities_combinedretrans_omd_v1_48, buffer(index, size), omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.description, "("..size.." Bytes)")
    hkex_hkexsecurities_combinedretrans_omd_v1_48.packet.dissect(buffer(index, size):tvb(), packet, protocol)
    tree.set_len(protocol, size)
    index = index + size
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
hkex_hkexsecurities_combinedretrans_omd_v1_48.packet.fingerprint = function(buffer)
  if buffer:len() < 20 then
    return false
  end

  local msg_type = buffer(18, 2):le_uint()

  -- Add Odd Lot Order Message
  if msg_type == 33 then
    return true
  end

  -- Add Order Message
  if msg_type == 30 then
    return true
  end

  -- Aggregate Order Book Update Message
  if msg_type == 53 then
    return true
  end

  -- Broker Queue Message
  if msg_type == 54 then
    return true
  end

  -- Closing Price Message
  if msg_type == 62 then
    return true
  end

  -- Sequence Reset Message
  if msg_type == 100 then
    return true
  end

  -- Disaster Recovery Signal Message
  if msg_type == 105 then
    return true
  end

  -- Delete Odd Lot Order Message
  if msg_type == 34 then
    return true
  end

  -- Delete Order Message
  if msg_type == 32 then
    return true
  end

  -- Index Definition Message
  if msg_type == 70 then
    return true
  end

  -- Index Data Message
  if msg_type == 71 then
    return true
  end

  -- Indicative Equilibrium Price Message
  if msg_type == 41 then
    return true
  end

  -- Modify Order Message
  if msg_type == 31 then
    return true
  end

  -- News Message
  if msg_type == 22 then
    return true
  end

  -- Nominal Price Message
  if msg_type == 40 then
    return true
  end

  -- Order Imbalance Message
  if msg_type == 56 then
    return true
  end

  -- Market Definition Message
  if msg_type == 10 then
    return true
  end

  -- Security Definition Message
  if msg_type == 11 then
    return true
  end

  -- Liquidity Provider Message
  if msg_type == 13 then
    return true
  end

  -- Currency Rate Message
  if msg_type == 14 then
    return true
  end

  -- Reference Price Message
  if msg_type == 43 then
    return true
  end

  -- Refresh Complete Message
  if msg_type == 203 then
    return true
  end

  -- Logon Message
  if msg_type == 101 then
    return true
  end

  -- Logon Response Message
  if msg_type == 102 then
    return true
  end

  -- Retransmission Request Message
  if msg_type == 201 then
    return true
  end

  -- Retransmission Response Message
  if msg_type == 202 then
    return true
  end

  -- Statistics Message
  if msg_type == 60 then
    return true
  end

  -- Market Turnover Message
  if msg_type == 61 then
    return true
  end

  -- Yield Message
  if msg_type == 44 then
    return true
  end

  -- Trading Session Status Message
  if msg_type == 20 then
    return true
  end

  -- Security Status Message
  if msg_type == 21 then
    return true
  end

  -- Stock Connect Daily Quota Balance Message
  if msg_type == 80 then
    return true
  end

  -- Stock Connect Market Turnover Message
  if msg_type == 81 then
    return true
  end

  -- Trade Message
  if msg_type == 50 then
    return true
  end

  -- Trade Cancel Message
  if msg_type == 51 then
    return true
  end

  -- Trade Ticker Message
  if msg_type == 52 then
    return true
  end

  -- Vcm Trigger Message
  if msg_type == 23 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Hkex HkexSecurities CombinedRetrans Omd 1.48 (Tcp)
local function omi_hkex_hkexsecurities_combinedretrans_omd_v1_48_tcp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not hkex_hkexsecurities_combinedretrans_omd_v1_48.packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp packet message dispatch
  if not hkex_hkexsecurities_combinedretrans_omd_v1_48.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_hkex_hkexsecurities_combinedretrans_omd_v1_48
  omi_hkex_hkexsecurities_combinedretrans_omd_v1_48.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Hkex HkexSecurities CombinedRetrans Omd 1.48
omi_hkex_hkexsecurities_combinedretrans_omd_v1_48:register_heuristic("tcp", omi_hkex_hkexsecurities_combinedretrans_omd_v1_48_tcp_heuristic)

-- Register Hkex HkexSecurities CombinedRetrans Omd 1.48 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_hkex_hkexsecurities_combinedretrans_omd_v1_48)
