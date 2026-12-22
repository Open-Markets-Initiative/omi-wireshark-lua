-----------------------------------------------------------------------
-- Finra Trace Btds144A Dfi v3.1 Lua Wireshark Dissector
--
-- Protocol:
--   Organization: Financial Industry Regulatory Authority
--   Version: 3.1
--   Publication: Wednesday, February 4, 2026
--   Model: Finra.Trace.Btds144A.Dfi.v3.1
--   Specification: BTDS-144a_MOLDUDP_v3.1 (2026-02-04).pdf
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

-- Finra Trace Btds144A Dfi 3.1 Protocol
local omi_finra_trace_btds144a_dfi_v3_1 = Proto("Omi.Finra.Trace.Btds144A.Dfi.v3.1", "Finra Trace Btds144A Dfi 3.1")

-- Protocol table
local finra_trace_btds144a_dfi_v3_1 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Finra Trace Btds144A Dfi 3.1 Fields
omi_finra_trace_btds144a_dfi_v3_1.fields.action = ProtoField.new("Action", "finra.trace.btds144a.dfi.v3.1.action", ftypes.STRING, nil, nil, nil, "Describes what event is happening on the specific security")
omi_finra_trace_btds144a_dfi_v3_1.fields.action_datetime = ProtoField.new("Action Datetime", "finra.trace.btds144a.dfi.v3.1.actiondatetime", ftypes.STRING)
omi_finra_trace_btds144a_dfi_v3_1.fields.administrative_message = ProtoField.new("Administrative Message", "finra.trace.btds144a.dfi.v3.1.administrativemessage", ftypes.STRING, nil, nil, nil, "Administrative Messages Header")
omi_finra_trace_btds144a_dfi_v3_1.fields.administrative_message_type = ProtoField.new("Administrative Message Type", "finra.trace.btds144a.dfi.v3.1.administrativemessagetype", ftypes.STRING)
omi_finra_trace_btds144a_dfi_v3_1.fields.advances_all_securities = ProtoField.new("Advances All Securities", "finra.trace.btds144a.dfi.v3.1.advancesallsecurities", ftypes.UINT24, nil, nil, nil, "The total number of issues where the closing price for the day is higher than the prior closing price")
omi_finra_trace_btds144a_dfi_v3_1.fields.advances_convertibles = ProtoField.new("Advances Convertibles", "finra.trace.btds144a.dfi.v3.1.advancesconvertibles", ftypes.UINT24, nil, nil, nil, "The total number of issues where the closing price for the day is higher than the prior closing price")
omi_finra_trace_btds144a_dfi_v3_1.fields.advances_high_yield = ProtoField.new("Advances High Yield", "finra.trace.btds144a.dfi.v3.1.advanceshighyield", ftypes.UINT24, nil, nil, nil, "The total number of issues where the closing price for the day is higher than the prior closing price")
omi_finra_trace_btds144a_dfi_v3_1.fields.advances_investment_grade = ProtoField.new("Advances Investment Grade", "finra.trace.btds144a.dfi.v3.1.advancesinvestmentgrade", ftypes.UINT24, nil, nil, nil, "The total number of issues where the closing price for the day is higher than the prior closing price")
omi_finra_trace_btds144a_dfi_v3_1.fields.allocations = ProtoField.new("Allocations", "finra.trace.btds144a.dfi.v3.1.allocations", ftypes.UINT24, nil, nil, nil, "The reported number of managed accounts to which the trade quantity is allocated, 00000 when none is reported")
omi_finra_trace_btds144a_dfi_v3_1.fields.as_of_indicator = ProtoField.new("As Of Indicator", "finra.trace.btds144a.dfi.v3.1.asofindicator", ftypes.STRING, nil, nil, nil, "Populated if the transaction being reported is an As/Of trade, Reversal, Cancel or Correction from a prior business day")
omi_finra_trace_btds144a_dfi_v3_1.fields.ats_indicator = ProtoField.new("Ats Indicator", "finra.trace.btds144a.dfi.v3.1.atsindicator", ftypes.STRING, nil, nil, nil, "Populated if the transaction being reported is an Ats execution")
omi_finra_trace_btds144a_dfi_v3_1.fields.bsym = ProtoField.new("Bsym", "finra.trace.btds144a.dfi.v3.1.bsym", ftypes.STRING, nil, nil, nil, "The Bloomberg identifier for the specific corporate bond")
omi_finra_trace_btds144a_dfi_v3_1.fields.change_indicator = ProtoField.new("Change Indicator", "finra.trace.btds144a.dfi.v3.1.changeindicator", ftypes.UINT8, nil, nil, nil, "Describes the price change(s) that the transaction caused for the issue traded")
omi_finra_trace_btds144a_dfi_v3_1.fields.close_yield_direction = ProtoField.new("Close Yield Direction", "finra.trace.btds144a.dfi.v3.1.closeyielddirection", ftypes.STRING, nil, nil, nil, "Indicates the yield direction for the Daily Close Yield field")
omi_finra_trace_btds144a_dfi_v3_1.fields.contra_party_type = ProtoField.new("Contra Party Type", "finra.trace.btds144a.dfi.v3.1.contrapartytype", ftypes.STRING, nil, nil, nil, "Identifies the type of contra party which the reported trade was executed against")
omi_finra_trace_btds144a_dfi_v3_1.fields.control_message = ProtoField.new("Control Message", "finra.trace.btds144a.dfi.v3.1.controlmessage", ftypes.STRING, nil, nil, nil, "Control Messages Header")
omi_finra_trace_btds144a_dfi_v3_1.fields.control_message_type = ProtoField.new("Control Message Type", "finra.trace.btds144a.dfi.v3.1.controlmessagetype", ftypes.STRING)
omi_finra_trace_btds144a_dfi_v3_1.fields.correction_trade_information = ProtoField.new("Correction Trade Information", "finra.trace.btds144a.dfi.v3.1.correctiontradeinformation", ftypes.STRING)
omi_finra_trace_btds144a_dfi_v3_1.fields.count = ProtoField.new("Count", "finra.trace.btds144a.dfi.v3.1.count", ftypes.UINT16, nil, nil, nil, "Number of messages to follow this header")
omi_finra_trace_btds144a_dfi_v3_1.fields.cusip = ProtoField.new("Cusip", "finra.trace.btds144a.dfi.v3.1.cusip", ftypes.STRING, nil, nil, nil, "The universal identifier for the specific bond as assigned by the Cusip Service Bureau")
omi_finra_trace_btds144a_dfi_v3_1.fields.daily_close_price = ProtoField.new("Daily Close Price", "finra.trace.btds144a.dfi.v3.1.dailycloseprice", ftypes.DOUBLE, nil, nil, nil, "The closing price reported for the specific bond for the day")
omi_finra_trace_btds144a_dfi_v3_1.fields.daily_close_yield = ProtoField.new("Daily Close Yield", "finra.trace.btds144a.dfi.v3.1.dailycloseyield", ftypes.DOUBLE, nil, nil, nil, "The closing yield associated with the Daily Close Price")
omi_finra_trace_btds144a_dfi_v3_1.fields.daily_high_price = ProtoField.new("Daily High Price", "finra.trace.btds144a.dfi.v3.1.dailyhighprice", ftypes.DOUBLE, nil, nil, nil, "The high price reported for the specific bond for the day")
omi_finra_trace_btds144a_dfi_v3_1.fields.daily_high_yield = ProtoField.new("Daily High Yield", "finra.trace.btds144a.dfi.v3.1.dailyhighyield", ftypes.DOUBLE, nil, nil, nil, "The high yield associated with the Daily High Price")
omi_finra_trace_btds144a_dfi_v3_1.fields.daily_low_price = ProtoField.new("Daily Low Price", "finra.trace.btds144a.dfi.v3.1.dailylowprice", ftypes.DOUBLE, nil, nil, nil, "The low price reported for the specific bond for the day")
omi_finra_trace_btds144a_dfi_v3_1.fields.daily_low_yield = ProtoField.new("Daily Low Yield", "finra.trace.btds144a.dfi.v3.1.dailylowyield", ftypes.DOUBLE, nil, nil, nil, "The low yield associated with the Daily Low Price")
omi_finra_trace_btds144a_dfi_v3_1.fields.datetime = ProtoField.new("Datetime", "finra.trace.btds144a.dfi.v3.1.datetime", ftypes.STRING)
omi_finra_trace_btds144a_dfi_v3_1.fields.day = ProtoField.new("Day", "finra.trace.btds144a.dfi.v3.1.day", ftypes.UINT8, nil, nil, nil, "The day of the month the transaction occurred")
omi_finra_trace_btds144a_dfi_v3_1.fields.declines_all_securities = ProtoField.new("Declines All Securities", "finra.trace.btds144a.dfi.v3.1.declinesallsecurities", ftypes.UINT24, nil, nil, nil, "The total number of issues where the closing price for the day is lower than the prior closing price")
omi_finra_trace_btds144a_dfi_v3_1.fields.declines_convertibles = ProtoField.new("Declines Convertibles", "finra.trace.btds144a.dfi.v3.1.declinesconvertibles", ftypes.UINT24, nil, nil, nil, "The total number of issues where the closing price for the day is lower than the prior closing price")
omi_finra_trace_btds144a_dfi_v3_1.fields.declines_high_yield = ProtoField.new("Declines High Yield", "finra.trace.btds144a.dfi.v3.1.declineshighyield", ftypes.UINT24, nil, nil, nil, "The total number of issues where the closing price for the day is lower than the prior closing price")
omi_finra_trace_btds144a_dfi_v3_1.fields.declines_investment_grade = ProtoField.new("Declines Investment Grade", "finra.trace.btds144a.dfi.v3.1.declinesinvestmentgrade", ftypes.UINT24, nil, nil, nil, "The total number of issues where the closing price for the day is lower than the prior closing price")
omi_finra_trace_btds144a_dfi_v3_1.fields.execution_datetime = ProtoField.new("Execution Datetime", "finra.trace.btds144a.dfi.v3.1.executiondatetime", ftypes.STRING)
omi_finra_trace_btds144a_dfi_v3_1.fields.fifty_two_week_high_all_securities = ProtoField.new("Fifty Two Week High All Securities", "finra.trace.btds144a.dfi.v3.1.fiftytwoweekhighallsecurities", ftypes.UINT24, nil, nil, nil, "The total number of issues where the closing price for the day is higher than a prior closing price within the past 52 business weeks")
omi_finra_trace_btds144a_dfi_v3_1.fields.fifty_two_week_high_convertibles = ProtoField.new("Fifty Two Week High Convertibles", "finra.trace.btds144a.dfi.v3.1.fiftytwoweekhighconvertibles", ftypes.UINT24, nil, nil, nil, "The total number of issues where the closing price for the day is higher than a prior closing price within the past 52 business weeks")
omi_finra_trace_btds144a_dfi_v3_1.fields.fifty_two_week_high_high_yield = ProtoField.new("Fifty Two Week High High Yield", "finra.trace.btds144a.dfi.v3.1.fiftytwoweekhighhighyield", ftypes.UINT24, nil, nil, nil, "The total number of issues where the closing price for the day is higher than a prior closing price within the past 52 business weeks")
omi_finra_trace_btds144a_dfi_v3_1.fields.fifty_two_week_high_investment_grade = ProtoField.new("Fifty Two Week High Investment Grade", "finra.trace.btds144a.dfi.v3.1.fiftytwoweekhighinvestmentgrade", ftypes.UINT24, nil, nil, nil, "The total number of issues where the closing price for the day is higher than a prior closing price within the past 52 business weeks")
omi_finra_trace_btds144a_dfi_v3_1.fields.fifty_two_week_low_all_securities = ProtoField.new("Fifty Two Week Low All Securities", "finra.trace.btds144a.dfi.v3.1.fiftytwoweeklowallsecurities", ftypes.UINT24, nil, nil, nil, "The total number of issues where the closing price for the day is lower than a prior closing price within the past 52 business weeks")
omi_finra_trace_btds144a_dfi_v3_1.fields.fifty_two_week_low_convertibles = ProtoField.new("Fifty Two Week Low Convertibles", "finra.trace.btds144a.dfi.v3.1.fiftytwoweeklowconvertibles", ftypes.UINT24, nil, nil, nil, "The total number of issues where the closing price for the day is lower than a prior closing price within the past 52 business weeks")
omi_finra_trace_btds144a_dfi_v3_1.fields.fifty_two_week_low_high_yield = ProtoField.new("Fifty Two Week Low High Yield", "finra.trace.btds144a.dfi.v3.1.fiftytwoweeklowhighyield", ftypes.UINT24, nil, nil, nil, "The total number of issues where the closing price for the day is lower than a prior closing price within the past 52 business weeks")
omi_finra_trace_btds144a_dfi_v3_1.fields.fifty_two_week_low_investment_grade = ProtoField.new("Fifty Two Week Low Investment Grade", "finra.trace.btds144a.dfi.v3.1.fiftytwoweeklowinvestmentgrade", ftypes.UINT24, nil, nil, nil, "The total number of issues where the closing price for the day is lower than a prior closing price within the past 52 business weeks")
omi_finra_trace_btds144a_dfi_v3_1.fields.future_use = ProtoField.new("Future Use", "finra.trace.btds144a.dfi.v3.1.futureuse", ftypes.STRING, nil, nil, nil, "Reserved for future use")
omi_finra_trace_btds144a_dfi_v3_1.fields.halt_reason = ProtoField.new("Halt Reason", "finra.trace.btds144a.dfi.v3.1.haltreason", ftypes.STRING, nil, nil, nil, "Describes the specific reason for a halt being placed on a bond issue")
omi_finra_trace_btds144a_dfi_v3_1.fields.high_price = ProtoField.new("High Price", "finra.trace.btds144a.dfi.v3.1.highprice", ftypes.DOUBLE, nil, nil, nil, "The current highest price for which the specified bond issue was traded for the current day")
omi_finra_trace_btds144a_dfi_v3_1.fields.high_yield = ProtoField.new("High Yield", "finra.trace.btds144a.dfi.v3.1.highyield", ftypes.DOUBLE, nil, nil, nil, "The yield associated with the high price of the day")
omi_finra_trace_btds144a_dfi_v3_1.fields.high_yield_direction = ProtoField.new("High Yield Direction", "finra.trace.btds144a.dfi.v3.1.highyielddirection", ftypes.STRING, nil, nil, nil, "Indicates the yield direction for the High Price Yield field")
omi_finra_trace_btds144a_dfi_v3_1.fields.hour = ProtoField.new("Hour", "finra.trace.btds144a.dfi.v3.1.hour", ftypes.UINT8, nil, nil, nil, "The hour of the day the transaction occurred in military time")
omi_finra_trace_btds144a_dfi_v3_1.fields.issuer = ProtoField.new("Issuer", "finra.trace.btds144a.dfi.v3.1.issuer", ftypes.STRING, nil, nil, nil, "The name of the corporation or agency that issued the security")
omi_finra_trace_btds144a_dfi_v3_1.fields.label = ProtoField.new("Label", "finra.trace.btds144a.dfi.v3.1.label", ftypes.STRING)
omi_finra_trace_btds144a_dfi_v3_1.fields.last_sale_price = ProtoField.new("Last Sale Price", "finra.trace.btds144a.dfi.v3.1.lastsaleprice", ftypes.DOUBLE, nil, nil, nil, "The last sale price reported for the specific bond for the day")
omi_finra_trace_btds144a_dfi_v3_1.fields.last_sale_yield = ProtoField.new("Last Sale Yield", "finra.trace.btds144a.dfi.v3.1.lastsaleyield", ftypes.DOUBLE, nil, nil, nil, "The yield associated with the last price of the day")
omi_finra_trace_btds144a_dfi_v3_1.fields.last_sale_yield_direction = ProtoField.new("Last Sale Yield Direction", "finra.trace.btds144a.dfi.v3.1.lastsaleyielddirection", ftypes.STRING, nil, nil, nil, "Indicates the yield direction for the Last Sale Yield field")
omi_finra_trace_btds144a_dfi_v3_1.fields.length = ProtoField.new("Length", "finra.trace.btds144a.dfi.v3.1.length", ftypes.UINT16, nil, nil, nil, "Length of data message not including this field")
omi_finra_trace_btds144a_dfi_v3_1.fields.low_price = ProtoField.new("Low Price", "finra.trace.btds144a.dfi.v3.1.lowprice", ftypes.DOUBLE, nil, nil, nil, "The current low price for which the specified bond issue was traded for the day")
omi_finra_trace_btds144a_dfi_v3_1.fields.low_yield = ProtoField.new("Low Yield", "finra.trace.btds144a.dfi.v3.1.lowyield", ftypes.DOUBLE, nil, nil, nil, "The yield associated with the low price of the day")
omi_finra_trace_btds144a_dfi_v3_1.fields.low_yield_direction = ProtoField.new("Low Yield Direction", "finra.trace.btds144a.dfi.v3.1.lowyielddirection", ftypes.STRING, nil, nil, nil, "Indicates the yield direction for the Low Price field")
omi_finra_trace_btds144a_dfi_v3_1.fields.market_breadth_information = ProtoField.new("Market Breadth Information", "finra.trace.btds144a.dfi.v3.1.marketbreadthinformation", ftypes.STRING)
omi_finra_trace_btds144a_dfi_v3_1.fields.market_center_originator_id = ProtoField.new("Market Center Originator Id", "finra.trace.btds144a.dfi.v3.1.marketcenteroriginatorid", ftypes.STRING, nil, nil, nil, "Indicates the market center or exchange that originated the message")
omi_finra_trace_btds144a_dfi_v3_1.fields.market_sentiment_information = ProtoField.new("Market Sentiment Information", "finra.trace.btds144a.dfi.v3.1.marketsentimentinformation", ftypes.STRING)
omi_finra_trace_btds144a_dfi_v3_1.fields.message_category = ProtoField.new("Message Category", "finra.trace.btds144a.dfi.v3.1.messagecategory", ftypes.STRING)
omi_finra_trace_btds144a_dfi_v3_1.fields.message_header = ProtoField.new("Message Header", "finra.trace.btds144a.dfi.v3.1.messageheader", ftypes.STRING)
omi_finra_trace_btds144a_dfi_v3_1.fields.minute = ProtoField.new("Minute", "finra.trace.btds144a.dfi.v3.1.minute", ftypes.UINT8, nil, nil, nil, "The minute of the hour the transaction occurred")
omi_finra_trace_btds144a_dfi_v3_1.fields.month = ProtoField.new("Month", "finra.trace.btds144a.dfi.v3.1.month", ftypes.UINT8, nil, nil, nil, "The month the transaction occurred")
omi_finra_trace_btds144a_dfi_v3_1.fields.original_dissemination_date = ProtoField.new("Original Dissemination Date", "finra.trace.btds144a.dfi.v3.1.originaldisseminationdate", ftypes.STRING)
omi_finra_trace_btds144a_dfi_v3_1.fields.original_trade_identifier = ProtoField.new("Original Trade Identifier", "finra.trace.btds144a.dfi.v3.1.originaltradeidentifier", ftypes.UINT24, nil, nil, nil, "Indicates the id of the original outbound message for the transaction being reversed")
omi_finra_trace_btds144a_dfi_v3_1.fields.original_trade_information = ProtoField.new("Original Trade Information", "finra.trace.btds144a.dfi.v3.1.originaltradeinformation", ftypes.STRING)
omi_finra_trace_btds144a_dfi_v3_1.fields.price = ProtoField.new("Price", "finra.trace.btds144a.dfi.v3.1.price", ftypes.DOUBLE, nil, nil, nil, "The bond price inclusive of any commission, mark-ups, and/or mark-downs reported by the sell-side firm")
omi_finra_trace_btds144a_dfi_v3_1.fields.quantity = ProtoField.new("Quantity", "finra.trace.btds144a.dfi.v3.1.quantity", ftypes.STRING, nil, nil, nil, "The par value volume of the transaction")
omi_finra_trace_btds144a_dfi_v3_1.fields.quantity_indicator = ProtoField.new("Quantity Indicator", "finra.trace.btds144a.dfi.v3.1.quantityindicator", ftypes.STRING, nil, nil, nil, "Indicates if the quantity reported is actual or estimated")
omi_finra_trace_btds144a_dfi_v3_1.fields.remuneration = ProtoField.new("Remuneration", "finra.trace.btds144a.dfi.v3.1.remuneration", ftypes.STRING, nil, nil, nil, "Identifies if the reported trade price includes remuneration")
omi_finra_trace_btds144a_dfi_v3_1.fields.report_function = ProtoField.new("Report Function", "finra.trace.btds144a.dfi.v3.1.reportfunction", ftypes.STRING, nil, nil, nil, "Indicates if the transaction being disseminated is being taken out")
omi_finra_trace_btds144a_dfi_v3_1.fields.reporting_party_type = ProtoField.new("Reporting Party Type", "finra.trace.btds144a.dfi.v3.1.reportingpartytype", ftypes.STRING, nil, nil, nil, "Identifies the type of entity that reported the trade")
omi_finra_trace_btds144a_dfi_v3_1.fields.sale_condition_3 = ProtoField.new("Sale Condition 3", "finra.trace.btds144a.dfi.v3.1.salecondition3", ftypes.STRING, nil, nil, nil, "Indicates if there are any special conditions or modifiers applicable to the trade transaction")
omi_finra_trace_btds144a_dfi_v3_1.fields.sale_condition_4 = ProtoField.new("Sale Condition 4", "finra.trace.btds144a.dfi.v3.1.salecondition4", ftypes.STRING, nil, nil, nil, "Describes a second sale condition that is applicable to the trade")
omi_finra_trace_btds144a_dfi_v3_1.fields.second = ProtoField.new("Second", "finra.trace.btds144a.dfi.v3.1.second", ftypes.UINT8, nil, nil, nil, "The second of the minute the transaction occurred")
omi_finra_trace_btds144a_dfi_v3_1.fields.sequence = ProtoField.new("Sequence", "finra.trace.btds144a.dfi.v3.1.sequence", ftypes.UINT64, nil, nil, nil, "Sequence Number of the first message to follow this header")
omi_finra_trace_btds144a_dfi_v3_1.fields.session = ProtoField.new("Session", "finra.trace.btds144a.dfi.v3.1.session", ftypes.STRING, nil, nil, nil, "Identity of the multicast session the payload relates to")
omi_finra_trace_btds144a_dfi_v3_1.fields.settlement_date = ProtoField.new("Settlement Date", "finra.trace.btds144a.dfi.v3.1.settlementdate", ftypes.STRING)
omi_finra_trace_btds144a_dfi_v3_1.fields.side = ProtoField.new("Side", "finra.trace.btds144a.dfi.v3.1.side", ftypes.STRING, nil, nil, nil, "Identifies the side from the reporting party's perspective")
omi_finra_trace_btds144a_dfi_v3_1.fields.special_price_indicator = ProtoField.new("Special Price Indicator", "finra.trace.btds144a.dfi.v3.1.specialpriceindicator", ftypes.STRING, nil, nil, nil, "Indicates the existence of a special trade condition that impacted the execution price")
omi_finra_trace_btds144a_dfi_v3_1.fields.sub_product_type = ProtoField.new("Sub Product Type", "finra.trace.btds144a.dfi.v3.1.subproducttype", ftypes.STRING, nil, nil, nil, "Identifies the type of debt security traded")
omi_finra_trace_btds144a_dfi_v3_1.fields.symbol = ProtoField.new("Symbol", "finra.trace.btds144a.dfi.v3.1.symbol", ftypes.STRING, nil, nil, nil, "The bond issue symbol as assigned by Finra for Trace trade reporting purposes")
omi_finra_trace_btds144a_dfi_v3_1.fields.text = ProtoField.new("Text", "finra.trace.btds144a.dfi.v3.1.text", ftypes.STRING)
omi_finra_trace_btds144a_dfi_v3_1.fields.total_number_of_transactions_affiliate_buy = ProtoField.new("Total Number Of Transactions Affiliate Buy", "finra.trace.btds144a.dfi.v3.1.totalnumberoftransactionsaffiliatebuy", ftypes.UINT24, nil, nil, nil, "The total number of valid trades reported on the day")
omi_finra_trace_btds144a_dfi_v3_1.fields.total_number_of_transactions_affiliate_sell = ProtoField.new("Total Number Of Transactions Affiliate Sell", "finra.trace.btds144a.dfi.v3.1.totalnumberoftransactionsaffiliatesell", ftypes.UINT24, nil, nil, nil, "The total number of valid trades reported on the day")
omi_finra_trace_btds144a_dfi_v3_1.fields.total_number_of_transactions_all_securities = ProtoField.new("Total Number Of Transactions All Securities", "finra.trace.btds144a.dfi.v3.1.totalnumberoftransactionsallsecurities", ftypes.UINT24, nil, nil, nil, "The total number of valid trades reported on the day")
omi_finra_trace_btds144a_dfi_v3_1.fields.total_number_of_transactions_customer_buy = ProtoField.new("Total Number Of Transactions Customer Buy", "finra.trace.btds144a.dfi.v3.1.totalnumberoftransactionscustomerbuy", ftypes.UINT24, nil, nil, nil, "The total number of valid trades reported on the day")
omi_finra_trace_btds144a_dfi_v3_1.fields.total_number_of_transactions_customer_sell = ProtoField.new("Total Number Of Transactions Customer Sell", "finra.trace.btds144a.dfi.v3.1.totalnumberoftransactionscustomersell", ftypes.UINT24, nil, nil, nil, "The total number of valid trades reported on the day")
omi_finra_trace_btds144a_dfi_v3_1.fields.total_number_of_transactions_inter_dealer = ProtoField.new("Total Number Of Transactions Inter Dealer", "finra.trace.btds144a.dfi.v3.1.totalnumberoftransactionsinterdealer", ftypes.UINT24, nil, nil, nil, "The total number of valid trades reported on the day")
omi_finra_trace_btds144a_dfi_v3_1.fields.total_securities_traded_affiliate_buy = ProtoField.new("Total Securities Traded Affiliate Buy", "finra.trace.btds144a.dfi.v3.1.totalsecuritiestradedaffiliatebuy", ftypes.UINT24, nil, nil, nil, "The total number of issues traded on the day")
omi_finra_trace_btds144a_dfi_v3_1.fields.total_securities_traded_affiliate_sell = ProtoField.new("Total Securities Traded Affiliate Sell", "finra.trace.btds144a.dfi.v3.1.totalsecuritiestradedaffiliatesell", ftypes.UINT24, nil, nil, nil, "The total number of issues traded on the day")
omi_finra_trace_btds144a_dfi_v3_1.fields.total_securities_traded_all_securities = ProtoField.new("Total Securities Traded All Securities", "finra.trace.btds144a.dfi.v3.1.totalsecuritiestradedallsecurities", ftypes.UINT24, nil, nil, nil, "The total number of issues traded on the day")
omi_finra_trace_btds144a_dfi_v3_1.fields.total_securities_traded_convertibles = ProtoField.new("Total Securities Traded Convertibles", "finra.trace.btds144a.dfi.v3.1.totalsecuritiestradedconvertibles", ftypes.UINT24, nil, nil, nil, "The total number of issues traded on the day")
omi_finra_trace_btds144a_dfi_v3_1.fields.total_securities_traded_customer_buy = ProtoField.new("Total Securities Traded Customer Buy", "finra.trace.btds144a.dfi.v3.1.totalsecuritiestradedcustomerbuy", ftypes.UINT24, nil, nil, nil, "The total number of issues traded on the day")
omi_finra_trace_btds144a_dfi_v3_1.fields.total_securities_traded_customer_sell = ProtoField.new("Total Securities Traded Customer Sell", "finra.trace.btds144a.dfi.v3.1.totalsecuritiestradedcustomersell", ftypes.UINT24, nil, nil, nil, "The total number of issues traded on the day")
omi_finra_trace_btds144a_dfi_v3_1.fields.total_securities_traded_high_yield = ProtoField.new("Total Securities Traded High Yield", "finra.trace.btds144a.dfi.v3.1.totalsecuritiestradedhighyield", ftypes.UINT24, nil, nil, nil, "The total number of issues traded on the day")
omi_finra_trace_btds144a_dfi_v3_1.fields.total_securities_traded_inter_dealer = ProtoField.new("Total Securities Traded Inter Dealer", "finra.trace.btds144a.dfi.v3.1.totalsecuritiestradedinterdealer", ftypes.UINT24, nil, nil, nil, "The total number of issues traded on the day")
omi_finra_trace_btds144a_dfi_v3_1.fields.total_securities_traded_investment_grade = ProtoField.new("Total Securities Traded Investment Grade", "finra.trace.btds144a.dfi.v3.1.totalsecuritiestradedinvestmentgrade", ftypes.UINT24, nil, nil, nil, "The total number of issues traded on the day")
omi_finra_trace_btds144a_dfi_v3_1.fields.total_volume_affiliate_buy = ProtoField.new("Total Volume Affiliate Buy", "finra.trace.btds144a.dfi.v3.1.totalvolumeaffiliatebuy", ftypes.DOUBLE, nil, nil, nil, "The current day's total traded par value in millions")
omi_finra_trace_btds144a_dfi_v3_1.fields.total_volume_affiliate_sell = ProtoField.new("Total Volume Affiliate Sell", "finra.trace.btds144a.dfi.v3.1.totalvolumeaffiliatesell", ftypes.DOUBLE, nil, nil, nil, "The current day's total traded par value in millions")
omi_finra_trace_btds144a_dfi_v3_1.fields.total_volume_all_securities = ProtoField.new("Total Volume All Securities", "finra.trace.btds144a.dfi.v3.1.totalvolumeallsecurities", ftypes.DOUBLE, nil, nil, nil, "The current day's total traded par value in millions")
omi_finra_trace_btds144a_dfi_v3_1.fields.total_volume_convertibles = ProtoField.new("Total Volume Convertibles", "finra.trace.btds144a.dfi.v3.1.totalvolumeconvertibles", ftypes.DOUBLE, nil, nil, nil, "The current day's total traded par value in millions")
omi_finra_trace_btds144a_dfi_v3_1.fields.total_volume_customer_buy = ProtoField.new("Total Volume Customer Buy", "finra.trace.btds144a.dfi.v3.1.totalvolumecustomerbuy", ftypes.DOUBLE, nil, nil, nil, "The current day's total traded par value in millions")
omi_finra_trace_btds144a_dfi_v3_1.fields.total_volume_customer_sell = ProtoField.new("Total Volume Customer Sell", "finra.trace.btds144a.dfi.v3.1.totalvolumecustomersell", ftypes.DOUBLE, nil, nil, nil, "The current day's total traded par value in millions")
omi_finra_trace_btds144a_dfi_v3_1.fields.total_volume_high_yield = ProtoField.new("Total Volume High Yield", "finra.trace.btds144a.dfi.v3.1.totalvolumehighyield", ftypes.DOUBLE, nil, nil, nil, "The current day's total traded par value in millions")
omi_finra_trace_btds144a_dfi_v3_1.fields.total_volume_inter_dealer = ProtoField.new("Total Volume Inter Dealer", "finra.trace.btds144a.dfi.v3.1.totalvolumeinterdealer", ftypes.DOUBLE, nil, nil, nil, "The current day's total traded par value in millions")
omi_finra_trace_btds144a_dfi_v3_1.fields.total_volume_investment_grade = ProtoField.new("Total Volume Investment Grade", "finra.trace.btds144a.dfi.v3.1.totalvolumeinvestmentgrade", ftypes.DOUBLE, nil, nil, nil, "The current day's total traded par value in millions")
omi_finra_trace_btds144a_dfi_v3_1.fields.trade_identifier = ProtoField.new("Trade Identifier", "finra.trace.btds144a.dfi.v3.1.tradeidentifier", ftypes.UINT24, nil, nil, nil, "An identifier for tracking trades")
omi_finra_trace_btds144a_dfi_v3_1.fields.trade_information = ProtoField.new("Trade Information", "finra.trace.btds144a.dfi.v3.1.tradeinformation", ftypes.STRING)
omi_finra_trace_btds144a_dfi_v3_1.fields.trade_message = ProtoField.new("Trade Message", "finra.trace.btds144a.dfi.v3.1.trademessage", ftypes.STRING, nil, nil, nil, "Trade Messages Header")
omi_finra_trace_btds144a_dfi_v3_1.fields.trade_message_type = ProtoField.new("Trade Message Type", "finra.trace.btds144a.dfi.v3.1.trademessagetype", ftypes.STRING)
omi_finra_trace_btds144a_dfi_v3_1.fields.trade_summary_information = ProtoField.new("Trade Summary Information", "finra.trace.btds144a.dfi.v3.1.tradesummaryinformation", ftypes.STRING)
omi_finra_trace_btds144a_dfi_v3_1.fields.unchanged_all_securities = ProtoField.new("Unchanged All Securities", "finra.trace.btds144a.dfi.v3.1.unchangedallsecurities", ftypes.UINT24, nil, nil, nil, "The total number of issues where the closing price for the day remains the same as the prior closing price")
omi_finra_trace_btds144a_dfi_v3_1.fields.unchanged_convertibles = ProtoField.new("Unchanged Convertibles", "finra.trace.btds144a.dfi.v3.1.unchangedconvertibles", ftypes.UINT24, nil, nil, nil, "The total number of issues where the closing price for the day remains the same as the prior closing price")
omi_finra_trace_btds144a_dfi_v3_1.fields.unchanged_high_yield = ProtoField.new("Unchanged High Yield", "finra.trace.btds144a.dfi.v3.1.unchangedhighyield", ftypes.UINT24, nil, nil, nil, "The total number of issues where the closing price for the day remains the same as the prior closing price")
omi_finra_trace_btds144a_dfi_v3_1.fields.unchanged_investment_grade = ProtoField.new("Unchanged Investment Grade", "finra.trace.btds144a.dfi.v3.1.unchangedinvestmentgrade", ftypes.UINT24, nil, nil, nil, "The total number of issues where the closing price for the day remains the same as the prior closing price")
omi_finra_trace_btds144a_dfi_v3_1.fields.when_issued_indicator = ProtoField.new("When Issued Indicator", "finra.trace.btds144a.dfi.v3.1.whenissuedindicator", ftypes.STRING, nil, nil, nil, "Indicates if the issue is trading on a when issued basis")
omi_finra_trace_btds144a_dfi_v3_1.fields.year = ProtoField.new("Year", "finra.trace.btds144a.dfi.v3.1.year", ftypes.UINT16, nil, nil, nil, "The year the transaction occurred")
omi_finra_trace_btds144a_dfi_v3_1.fields.yield = ProtoField.new("Yield", "finra.trace.btds144a.dfi.v3.1.yield", ftypes.DOUBLE, nil, nil, nil, "Indicates the effective rate of return earned on a security")
omi_finra_trace_btds144a_dfi_v3_1.fields.yield_direction = ProtoField.new("Yield Direction", "finra.trace.btds144a.dfi.v3.1.yielddirection", ftypes.STRING, nil, nil, nil, "Indicates the yield direction for the subsequent Yield field")

-- Finra Trace Btds144A Dfi 3.1 Framing
omi_finra_trace_btds144a_dfi_v3_1.fields.message = ProtoField.new("Message", "finra.trace.btds144a.dfi.v3.1.message", ftypes.STRING)
omi_finra_trace_btds144a_dfi_v3_1.fields.mold_udp64 = ProtoField.new("Mold Udp64", "finra.trace.btds144a.dfi.v3.1.moldudp64", ftypes.STRING, nil, nil, nil, "Mold Udp64 Dfi Message Header")
omi_finra_trace_btds144a_dfi_v3_1.fields.packet = ProtoField.new("Packet", "finra.trace.btds144a.dfi.v3.1.packet", ftypes.STRING, nil, nil, nil, "Mold Udp64 Dfi Packet")
omi_finra_trace_btds144a_dfi_v3_1.fields.packet_header = ProtoField.new("Packet Header", "finra.trace.btds144a.dfi.v3.1.packetheader", ftypes.STRING)

-- Finra Trace Btds144A 3.1 Application Messages
omi_finra_trace_btds144a_dfi_v3_1.fields.daily_trade_summary_message = ProtoField.new("Daily Trade Summary Message", "finra.trace.btds144a.dfi.v3.1.dailytradesummarymessage", ftypes.STRING, nil, nil, nil, "Price summary message disseminated for each 144A security that traded during the day during the normal trading hours")
omi_finra_trace_btds144a_dfi_v3_1.fields.end_of_day_message = ProtoField.new("End Of Day Message", "finra.trace.btds144a.dfi.v3.1.endofdaymessage", ftypes.STRING, nil, nil, nil, "Signifies the end of each operational cycle")
omi_finra_trace_btds144a_dfi_v3_1.fields.end_of_trade_reporting_message = ProtoField.new("End Of Trade Reporting Message", "finra.trace.btds144a.dfi.v3.1.endoftradereportingmessage", ftypes.STRING, nil, nil, nil, "Signifies the end of the trade reporting session")
omi_finra_trace_btds144a_dfi_v3_1.fields.end_of_transmissions_message = ProtoField.new("End Of Transmissions Message", "finra.trace.btds144a.dfi.v3.1.endoftransmissionsmessage", ftypes.STRING, nil, nil, nil, "Signifies that no further transmissions will be sent for the day")
omi_finra_trace_btds144a_dfi_v3_1.fields.general_administrative_message = ProtoField.new("General Administrative Message", "finra.trace.btds144a.dfi.v3.1.generaladministrativemessage", ftypes.STRING, nil, nil, nil, "Free-form text message format to relay general administrative information")
omi_finra_trace_btds144a_dfi_v3_1.fields.market_breadth_message = ProtoField.new("Market Breadth Message", "finra.trace.btds144a.dfi.v3.1.marketbreadthmessage", ftypes.STRING, nil, nil, nil, "End of day market breadth aggregate data for Trace eligible publicly traded securities")
omi_finra_trace_btds144a_dfi_v3_1.fields.market_sentiment_all_securities_message = ProtoField.new("Market Sentiment All Securities Message", "finra.trace.btds144a.dfi.v3.1.marketsentimentallsecuritiesmessage", ftypes.STRING, nil, nil, nil, "End of day market sentiment aggregate data for all securities")
omi_finra_trace_btds144a_dfi_v3_1.fields.market_sentiment_church_bonds_message = ProtoField.new("Market Sentiment Church Bonds Message", "finra.trace.btds144a.dfi.v3.1.marketsentimentchurchbondsmessage", ftypes.STRING, nil, nil, nil, "End of day market sentiment aggregate data for church bonds")
omi_finra_trace_btds144a_dfi_v3_1.fields.market_sentiment_convertible_bonds_message = ProtoField.new("Market Sentiment Convertible Bonds Message", "finra.trace.btds144a.dfi.v3.1.marketsentimentconvertiblebondsmessage", ftypes.STRING, nil, nil, nil, "End of day market sentiment aggregate data for convertible bonds")
omi_finra_trace_btds144a_dfi_v3_1.fields.market_sentiment_equity_linked_notes_message = ProtoField.new("Market Sentiment Equity Linked Notes Message", "finra.trace.btds144a.dfi.v3.1.marketsentimentequitylinkednotesmessage", ftypes.STRING, nil, nil, nil, "End of day market sentiment aggregate data for equity linked notes")
omi_finra_trace_btds144a_dfi_v3_1.fields.market_sentiment_high_yield_message = ProtoField.new("Market Sentiment High Yield Message", "finra.trace.btds144a.dfi.v3.1.marketsentimenthighyieldmessage", ftypes.STRING, nil, nil, nil, "End of day market sentiment aggregate data for high yield bonds")
omi_finra_trace_btds144a_dfi_v3_1.fields.market_sentiment_investment_grade_message = ProtoField.new("Market Sentiment Investment Grade Message", "finra.trace.btds144a.dfi.v3.1.marketsentimentinvestmentgrademessage", ftypes.STRING, nil, nil, nil, "End of day market sentiment aggregate data for investment grade bonds")
omi_finra_trace_btds144a_dfi_v3_1.fields.market_session_close_message = ProtoField.new("Market Session Close Message", "finra.trace.btds144a.dfi.v3.1.marketsessionclosemessage", ftypes.STRING, nil, nil, nil, "Signifies the closing of the market session")
omi_finra_trace_btds144a_dfi_v3_1.fields.market_session_open_message = ProtoField.new("Market Session Open Message", "finra.trace.btds144a.dfi.v3.1.marketsessionopenmessage", ftypes.STRING, nil, nil, nil, "Signifies the opening of the market session")
omi_finra_trace_btds144a_dfi_v3_1.fields.start_of_day_message = ProtoField.new("Start Of Day Message", "finra.trace.btds144a.dfi.v3.1.startofdaymessage", ftypes.STRING, nil, nil, nil, "Signifies the beginning of each operational cycle")
omi_finra_trace_btds144a_dfi_v3_1.fields.trade_cancel_message = ProtoField.new("Trade Cancel Message", "finra.trace.btds144a.dfi.v3.1.tradecancelmessage", ftypes.STRING, nil, nil, nil, "Used to notify subscribers that a trade report entered during the current business day, or up to the past 19 business days, has been cancelled")
omi_finra_trace_btds144a_dfi_v3_1.fields.trade_correction_message = ProtoField.new("Trade Correction Message", "finra.trace.btds144a.dfi.v3.1.tradecorrectionmessage", ftypes.STRING, nil, nil, nil, "Used to transmit trade correction data from a transaction that was entered either earlier in the day or within the past 19 business days")
omi_finra_trace_btds144a_dfi_v3_1.fields.trade_report_message = ProtoField.new("Trade Report Message", "finra.trace.btds144a.dfi.v3.1.tradereportmessage", ftypes.STRING, nil, nil, nil, "Used to transmit corporate bond, church bond and equity-linked note trade transaction information")
omi_finra_trace_btds144a_dfi_v3_1.fields.trading_halt_message = ProtoField.new("Trading Halt Message", "finra.trace.btds144a.dfi.v3.1.tradinghaltmessage", ftypes.STRING, nil, nil, nil, "Disseminated when a trading halt is instituted or removed for a 144A security")

-- Finra Trace Btds144A Dfi 3.1 Generated Fields
omi_finra_trace_btds144a_dfi_v3_1.fields.message_index = ProtoField.new("Message Index", "finra.trace.btds144a.dfi.v3.1.messageindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number = ProtoExpert.new("finra.trace.btds144a.dfi.v3.1.notanumber", "Ascii digits field holding no number", expert.group.PROTOCOL, expert.severity.WARN)
omi_finra_trace_btds144a_dfi_v3_1.experts.undecoded = ProtoExpert.new("finra.trace.btds144a.dfi.v3.1.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_finra_trace_btds144a_dfi_v3_1.experts.trailing_bytes = ProtoExpert.new("finra.trace.btds144a.dfi.v3.1.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)

-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Finra Trace Btds144A Dfi 3.1 Element Dissection Options
show.structs = true
show.application_messages = true
show.headers = true
show.indexes = true

-- Register Finra Trace Btds144A Dfi 3.1 Show Options
omi_finra_trace_btds144a_dfi_v3_1.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_finra_trace_btds144a_dfi_v3_1.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_finra_trace_btds144a_dfi_v3_1.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_finra_trace_btds144a_dfi_v3_1.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

-- Handle changed preferences
function omi_finra_trace_btds144a_dfi_v3_1.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_finra_trace_btds144a_dfi_v3_1.prefs.show_application_messages then
    show.application_messages = omi_finra_trace_btds144a_dfi_v3_1.prefs.show_application_messages
  end
  if show.headers ~= omi_finra_trace_btds144a_dfi_v3_1.prefs.show_headers then
    show.headers = omi_finra_trace_btds144a_dfi_v3_1.prefs.show_headers
  end
  if show.structs ~= omi_finra_trace_btds144a_dfi_v3_1.prefs.show_structs then
    show.structs = omi_finra_trace_btds144a_dfi_v3_1.prefs.show_structs
  end
  if show.indexes ~= omi_finra_trace_btds144a_dfi_v3_1.prefs.show_indexes then
    show.indexes = omi_finra_trace_btds144a_dfi_v3_1.prefs.show_indexes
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


-- Mark a sized group whose fields read past its end; raise any other failure as it was
local function undecoded(failure, parent, expert, text)
  if not string.find(tostring(failure), "Range is out of bounds", 1, true) then
    error(failure, 0)
  end

  parent:add_proto_expert_info(expert, text)
end
-----------------------------------------------------------------------
-- Finra Trace Btds144A Dfi 3.1 Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Action: Describes what event is happening on the specific security

finra_trace_btds144a_dfi_v3_1.action = {}

-- Size: Action
finra_trace_btds144a_dfi_v3_1.action.size = 1

-- Parse: Action
finra_trace_btds144a_dfi_v3_1.action.parse = TvbRange.string

-- Display: Action
finra_trace_btds144a_dfi_v3_1.action.labels = {
  ["H"] = "Action: Trading Halt (H)",
  ["R"] = "Action: Trading Resumption (R)",
}

finra_trace_btds144a_dfi_v3_1.action.display = function(value)
  return finra_trace_btds144a_dfi_v3_1.action.labels[value] or "Action: Unknown("..value..")"
end

-- Dissect: Action
finra_trace_btds144a_dfi_v3_1.action.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.action.size
  local range = buffer(offset, length)
  local value = finra_trace_btds144a_dfi_v3_1.action.parse(range)
  local display = finra_trace_btds144a_dfi_v3_1.action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.action, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Administrative Message Type

finra_trace_btds144a_dfi_v3_1.administrative_message_type = {}

-- Size: Administrative Message Type
finra_trace_btds144a_dfi_v3_1.administrative_message_type.size = 1

-- Parse: Administrative Message Type
finra_trace_btds144a_dfi_v3_1.administrative_message_type.parse = TvbRange.string

-- Display: Administrative Message Type
finra_trace_btds144a_dfi_v3_1.administrative_message_type.labels = {
  ["E"] = "Administrative Message Type: Daily Trade Summary Message (E)",
  ["H"] = "Administrative Message Type: Trading Halt Message (H)",
  ["A"] = "Administrative Message Type: General Administrative Message (A)",
  ["1"] = "Administrative Message Type: Market Breadth Message (1)",
  ["2"] = "Administrative Message Type: Market Sentiment All Securities Message (2)",
  ["3"] = "Administrative Message Type: Market Sentiment Investment Grade Message (3)",
  ["4"] = "Administrative Message Type: Market Sentiment High Yield Message (4)",
  ["5"] = "Administrative Message Type: Market Sentiment Convertible Bonds Message (5)",
  ["6"] = "Administrative Message Type: Market Sentiment Church Bonds Message (6)",
  ["7"] = "Administrative Message Type: Market Sentiment Equity Linked Notes Message (7)",
}

finra_trace_btds144a_dfi_v3_1.administrative_message_type.display = function(value)
  return finra_trace_btds144a_dfi_v3_1.administrative_message_type.labels[value] or "Administrative Message Type: Unknown("..value..")"
end

-- Dissect: Administrative Message Type
finra_trace_btds144a_dfi_v3_1.administrative_message_type.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.administrative_message_type.size
  local range = buffer(offset, length)
  local value = finra_trace_btds144a_dfi_v3_1.administrative_message_type.parse(range)
  local display = finra_trace_btds144a_dfi_v3_1.administrative_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.administrative_message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Advances All Securities: The total number of issues where the closing price for the day is higher
-- than the prior closing price

finra_trace_btds144a_dfi_v3_1.advances_all_securities = {}

-- Size: Advances All Securities
finra_trace_btds144a_dfi_v3_1.advances_all_securities.size = 6

-- Display: Advances All Securities
finra_trace_btds144a_dfi_v3_1.advances_all_securities.display = function(value)
  return "Advances All Securities: "..value
end

-- Dissect: Advances All Securities
finra_trace_btds144a_dfi_v3_1.advances_all_securities.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.advances_all_securities.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.advances_all_securities, range, value, "Advances All Securities: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.advances_all_securities, range, value, "Advances All Securities: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Advances All Securities is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.advances_all_securities.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.advances_all_securities, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Advances Convertibles: The total number of issues where the closing price for the day is higher
-- than the prior closing price

finra_trace_btds144a_dfi_v3_1.advances_convertibles = {}

-- Size: Advances Convertibles
finra_trace_btds144a_dfi_v3_1.advances_convertibles.size = 6

-- Display: Advances Convertibles
finra_trace_btds144a_dfi_v3_1.advances_convertibles.display = function(value)
  return "Advances Convertibles: "..value
end

-- Dissect: Advances Convertibles
finra_trace_btds144a_dfi_v3_1.advances_convertibles.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.advances_convertibles.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.advances_convertibles, range, value, "Advances Convertibles: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.advances_convertibles, range, value, "Advances Convertibles: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Advances Convertibles is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.advances_convertibles.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.advances_convertibles, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Advances High Yield: The total number of issues where the closing price for the day is higher
-- than the prior closing price

finra_trace_btds144a_dfi_v3_1.advances_high_yield = {}

-- Size: Advances High Yield
finra_trace_btds144a_dfi_v3_1.advances_high_yield.size = 6

-- Display: Advances High Yield
finra_trace_btds144a_dfi_v3_1.advances_high_yield.display = function(value)
  return "Advances High Yield: "..value
end

-- Dissect: Advances High Yield
finra_trace_btds144a_dfi_v3_1.advances_high_yield.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.advances_high_yield.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.advances_high_yield, range, value, "Advances High Yield: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.advances_high_yield, range, value, "Advances High Yield: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Advances High Yield is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.advances_high_yield.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.advances_high_yield, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Advances Investment Grade: The total number of issues where the closing price for the day is
-- higher than the prior closing price

finra_trace_btds144a_dfi_v3_1.advances_investment_grade = {}

-- Size: Advances Investment Grade
finra_trace_btds144a_dfi_v3_1.advances_investment_grade.size = 6

-- Display: Advances Investment Grade
finra_trace_btds144a_dfi_v3_1.advances_investment_grade.display = function(value)
  return "Advances Investment Grade: "..value
end

-- Dissect: Advances Investment Grade
finra_trace_btds144a_dfi_v3_1.advances_investment_grade.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.advances_investment_grade.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.advances_investment_grade, range, value, "Advances Investment Grade: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.advances_investment_grade, range, value, "Advances Investment Grade: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Advances Investment Grade is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.advances_investment_grade.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.advances_investment_grade, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Allocations: The reported number of managed accounts to which the trade quantity is allocated,
-- 00000 when none is reported

finra_trace_btds144a_dfi_v3_1.allocations = {}

-- Size: Allocations
finra_trace_btds144a_dfi_v3_1.allocations.size = 5

-- Display: Allocations
finra_trace_btds144a_dfi_v3_1.allocations.display = function(value)
  return "Allocations: "..value
end

-- Dissect: Allocations
finra_trace_btds144a_dfi_v3_1.allocations.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.allocations.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.allocations, range, value, "Allocations: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.allocations, range, value, "Allocations: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Allocations is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.allocations.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.allocations, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- As Of Indicator: Populated if the transaction being reported is an As/Of trade, Reversal, Cancel
-- or Correction from a prior business day

finra_trace_btds144a_dfi_v3_1.as_of_indicator = {}

-- Size: As Of Indicator
finra_trace_btds144a_dfi_v3_1.as_of_indicator.size = 1

-- Parse: As Of Indicator
finra_trace_btds144a_dfi_v3_1.as_of_indicator.parse = TvbRange.string

-- Display: As Of Indicator
finra_trace_btds144a_dfi_v3_1.as_of_indicator.display = function(value)
  if value == "A" then
    return "As Of Indicator: As Of Trade (A)"
  end
  if value == "R" then
    return "As Of Indicator: Reversal (R)"
  end
  if value == " " then
    return "As Of Indicator: Current Day Trade (<whitespace>)"
  end

  return "As Of Indicator: Unknown("..value..")"
end

-- Dissect: As Of Indicator
finra_trace_btds144a_dfi_v3_1.as_of_indicator.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.as_of_indicator.size
  local range = buffer(offset, length)
  local value = finra_trace_btds144a_dfi_v3_1.as_of_indicator.parse(range)
  local display = finra_trace_btds144a_dfi_v3_1.as_of_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.as_of_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ats Indicator: Populated if the transaction being reported is an Ats execution

finra_trace_btds144a_dfi_v3_1.ats_indicator = {}

-- Size: Ats Indicator
finra_trace_btds144a_dfi_v3_1.ats_indicator.size = 1

-- Parse: Ats Indicator
finra_trace_btds144a_dfi_v3_1.ats_indicator.parse = TvbRange.string

-- Display: Ats Indicator
finra_trace_btds144a_dfi_v3_1.ats_indicator.display = function(value)
  if value == "Y" then
    return "Ats Indicator: Ats Trade (Y)"
  end
  if value == " " then
    return "Ats Indicator: Not An Ats Trade (<whitespace>)"
  end

  return "Ats Indicator: Unknown("..value..")"
end

-- Dissect: Ats Indicator
finra_trace_btds144a_dfi_v3_1.ats_indicator.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.ats_indicator.size
  local range = buffer(offset, length)
  local value = finra_trace_btds144a_dfi_v3_1.ats_indicator.parse(range)
  local display = finra_trace_btds144a_dfi_v3_1.ats_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.ats_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bsym: The Bloomberg identifier for the specific corporate bond

finra_trace_btds144a_dfi_v3_1.bsym = {}

-- Size: Bsym
finra_trace_btds144a_dfi_v3_1.bsym.size = 12

-- Display: Bsym
finra_trace_btds144a_dfi_v3_1.bsym.display = function(value)
  return "Bsym: "..value
end

-- Dissect: Bsym
finra_trace_btds144a_dfi_v3_1.bsym.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.bsym.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = finra_trace_btds144a_dfi_v3_1.bsym.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.bsym, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Change Indicator: Describes the price change(s) that the transaction caused for the issue traded

finra_trace_btds144a_dfi_v3_1.change_indicator = {}

-- Size: Change Indicator
finra_trace_btds144a_dfi_v3_1.change_indicator.size = 1

-- Display: Change Indicator
finra_trace_btds144a_dfi_v3_1.change_indicator.labels = {
  [0] = "Change Indicator: No Price Yield Changed (0)",
  [1] = "Change Indicator: Last Price Yield Changed (1)",
  [2] = "Change Indicator: Low Price Yield Changed (2)",
  [3] = "Change Indicator: Last Price Yield And Low Price Yield Changed (3)",
  [4] = "Change Indicator: High Price Yield Changed (4)",
  [5] = "Change Indicator: Last Price Yield And High Price Yield Changed (5)",
  [6] = "Change Indicator: High Price Yield And Low Price Yield Changed (6)",
  [7] = "Change Indicator: All Prices Yields Changed (7)",
}

finra_trace_btds144a_dfi_v3_1.change_indicator.display = function(value)
  return finra_trace_btds144a_dfi_v3_1.change_indicator.labels[value] or "Change Indicator: Unknown("..value..")"
end

-- Dissect: Change Indicator
finra_trace_btds144a_dfi_v3_1.change_indicator.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.change_indicator.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.change_indicator, range, value, "Change Indicator: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.change_indicator, range, value, "Change Indicator: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Change Indicator is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.change_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.change_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Close Yield Direction: Indicates the yield direction for the Daily Close Yield field

finra_trace_btds144a_dfi_v3_1.close_yield_direction = {}

-- Size: Close Yield Direction
finra_trace_btds144a_dfi_v3_1.close_yield_direction.size = 1

-- Parse: Close Yield Direction
finra_trace_btds144a_dfi_v3_1.close_yield_direction.parse = TvbRange.string

-- Display: Close Yield Direction
finra_trace_btds144a_dfi_v3_1.close_yield_direction.display = function(value)
  if value == "-" then
    return "Close Yield Direction: Negative Yield (-)"
  end
  if value == " " then
    return "Close Yield Direction: Positive Or Zero Yield (<whitespace>)"
  end

  return "Close Yield Direction: Unknown("..value..")"
end

-- Dissect: Close Yield Direction
finra_trace_btds144a_dfi_v3_1.close_yield_direction.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.close_yield_direction.size
  local range = buffer(offset, length)
  local value = finra_trace_btds144a_dfi_v3_1.close_yield_direction.parse(range)
  local display = finra_trace_btds144a_dfi_v3_1.close_yield_direction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.close_yield_direction, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Contra Party Type: Identifies the type of contra party which the reported trade was executed
-- against

finra_trace_btds144a_dfi_v3_1.contra_party_type = {}

-- Size: Contra Party Type
finra_trace_btds144a_dfi_v3_1.contra_party_type.size = 1

-- Parse: Contra Party Type
finra_trace_btds144a_dfi_v3_1.contra_party_type.parse = TvbRange.string

-- Display: Contra Party Type
finra_trace_btds144a_dfi_v3_1.contra_party_type.labels = {
  ["D"] = "Contra Party Type: Contra Party Is A Broker Dealer (D)",
  ["C"] = "Contra Party Type: Contra Party Is A Customer Non Finra Member (C)",
  ["A"] = "Contra Party Type: Contra Party Is A Non Member Affiliate (A)",
  ["T"] = "Contra Party Type: Contra Party Is An Alternative Trading System Ats (T)",
}

finra_trace_btds144a_dfi_v3_1.contra_party_type.display = function(value)
  return finra_trace_btds144a_dfi_v3_1.contra_party_type.labels[value] or "Contra Party Type: Unknown("..value..")"
end

-- Dissect: Contra Party Type
finra_trace_btds144a_dfi_v3_1.contra_party_type.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.contra_party_type.size
  local range = buffer(offset, length)
  local value = finra_trace_btds144a_dfi_v3_1.contra_party_type.parse(range)
  local display = finra_trace_btds144a_dfi_v3_1.contra_party_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.contra_party_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Control Message Type

finra_trace_btds144a_dfi_v3_1.control_message_type = {}

-- Size: Control Message Type
finra_trace_btds144a_dfi_v3_1.control_message_type.size = 1

-- Parse: Control Message Type
finra_trace_btds144a_dfi_v3_1.control_message_type.parse = TvbRange.string

-- Display: Control Message Type
finra_trace_btds144a_dfi_v3_1.control_message_type.labels = {
  ["I"] = "Control Message Type: Start Of Day Message (I)",
  ["J"] = "Control Message Type: End Of Day Message (J)",
  ["O"] = "Control Message Type: Market Session Open Message (O)",
  ["C"] = "Control Message Type: Market Session Close Message (C)",
  ["X"] = "Control Message Type: End Of Trade Reporting Message (X)",
  ["Z"] = "Control Message Type: End Of Transmissions Message (Z)",
}

finra_trace_btds144a_dfi_v3_1.control_message_type.display = function(value)
  return finra_trace_btds144a_dfi_v3_1.control_message_type.labels[value] or "Control Message Type: Unknown("..value..")"
end

-- Dissect: Control Message Type
finra_trace_btds144a_dfi_v3_1.control_message_type.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.control_message_type.size
  local range = buffer(offset, length)
  local value = finra_trace_btds144a_dfi_v3_1.control_message_type.parse(range)
  local display = finra_trace_btds144a_dfi_v3_1.control_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.control_message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Count: Number of messages to follow this header

finra_trace_btds144a_dfi_v3_1.count = {}

-- Size: Count
finra_trace_btds144a_dfi_v3_1.count.size = 2

-- Parse: Count
finra_trace_btds144a_dfi_v3_1.count.parse = TvbRange.uint

-- Display: Count
finra_trace_btds144a_dfi_v3_1.count.display = function(value)
  return "Count: "..value
end

-- Dissect: Count
finra_trace_btds144a_dfi_v3_1.count.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.count.size
  local range = buffer(offset, length)
  local value = finra_trace_btds144a_dfi_v3_1.count.parse(range)
  local display = finra_trace_btds144a_dfi_v3_1.count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cusip: The universal identifier for the specific bond as assigned by the Cusip Service Bureau

finra_trace_btds144a_dfi_v3_1.cusip = {}

-- Size: Cusip
finra_trace_btds144a_dfi_v3_1.cusip.size = 9

-- Display: Cusip
finra_trace_btds144a_dfi_v3_1.cusip.display = function(value)
  return "Cusip: "..value
end

-- Dissect: Cusip
finra_trace_btds144a_dfi_v3_1.cusip.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.cusip.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = finra_trace_btds144a_dfi_v3_1.cusip.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.cusip, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Daily Close Price: The closing price reported for the specific bond for the day

finra_trace_btds144a_dfi_v3_1.daily_close_price = {}

-- Size: Daily Close Price
finra_trace_btds144a_dfi_v3_1.daily_close_price.size = 11

-- Display: Daily Close Price
finra_trace_btds144a_dfi_v3_1.daily_close_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, finra_trace_btds144a_dfi_v3_1.daily_close_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Daily Close Price: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 6 then
    return "Daily Close Price: "..text.." (expected 6 places)"
  end

  return "Daily Close Price: "..text
end

-- Dissect: Daily Close Price
finra_trace_btds144a_dfi_v3_1.daily_close_price.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.daily_close_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.daily_close_price, range, value, "Daily Close Price: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Daily Close Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.daily_close_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.daily_close_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Daily Close Yield: The closing yield associated with the Daily Close Price

finra_trace_btds144a_dfi_v3_1.daily_close_yield = {}

-- Size: Daily Close Yield
finra_trace_btds144a_dfi_v3_1.daily_close_yield.size = 13

-- Display: Daily Close Yield
finra_trace_btds144a_dfi_v3_1.daily_close_yield.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, finra_trace_btds144a_dfi_v3_1.daily_close_yield.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Daily Close Yield: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 6 then
    return "Daily Close Yield: "..text.." (expected 6 places)"
  end

  return "Daily Close Yield: "..text
end

-- Dissect: Daily Close Yield
finra_trace_btds144a_dfi_v3_1.daily_close_yield.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.daily_close_yield.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.daily_close_yield, range, value, "Daily Close Yield: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Daily Close Yield is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.daily_close_yield.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.daily_close_yield, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Daily High Price: The high price reported for the specific bond for the day

finra_trace_btds144a_dfi_v3_1.daily_high_price = {}

-- Size: Daily High Price
finra_trace_btds144a_dfi_v3_1.daily_high_price.size = 11

-- Display: Daily High Price
finra_trace_btds144a_dfi_v3_1.daily_high_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, finra_trace_btds144a_dfi_v3_1.daily_high_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Daily High Price: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 6 then
    return "Daily High Price: "..text.." (expected 6 places)"
  end

  return "Daily High Price: "..text
end

-- Dissect: Daily High Price
finra_trace_btds144a_dfi_v3_1.daily_high_price.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.daily_high_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.daily_high_price, range, value, "Daily High Price: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Daily High Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.daily_high_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.daily_high_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Daily High Yield: The high yield associated with the Daily High Price

finra_trace_btds144a_dfi_v3_1.daily_high_yield = {}

-- Size: Daily High Yield
finra_trace_btds144a_dfi_v3_1.daily_high_yield.size = 13

-- Display: Daily High Yield
finra_trace_btds144a_dfi_v3_1.daily_high_yield.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, finra_trace_btds144a_dfi_v3_1.daily_high_yield.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Daily High Yield: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 6 then
    return "Daily High Yield: "..text.." (expected 6 places)"
  end

  return "Daily High Yield: "..text
end

-- Dissect: Daily High Yield
finra_trace_btds144a_dfi_v3_1.daily_high_yield.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.daily_high_yield.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.daily_high_yield, range, value, "Daily High Yield: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Daily High Yield is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.daily_high_yield.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.daily_high_yield, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Daily Low Price: The low price reported for the specific bond for the day

finra_trace_btds144a_dfi_v3_1.daily_low_price = {}

-- Size: Daily Low Price
finra_trace_btds144a_dfi_v3_1.daily_low_price.size = 11

-- Display: Daily Low Price
finra_trace_btds144a_dfi_v3_1.daily_low_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, finra_trace_btds144a_dfi_v3_1.daily_low_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Daily Low Price: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 6 then
    return "Daily Low Price: "..text.." (expected 6 places)"
  end

  return "Daily Low Price: "..text
end

-- Dissect: Daily Low Price
finra_trace_btds144a_dfi_v3_1.daily_low_price.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.daily_low_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.daily_low_price, range, value, "Daily Low Price: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Daily Low Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.daily_low_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.daily_low_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Daily Low Yield: The low yield associated with the Daily Low Price

finra_trace_btds144a_dfi_v3_1.daily_low_yield = {}

-- Size: Daily Low Yield
finra_trace_btds144a_dfi_v3_1.daily_low_yield.size = 13

-- Display: Daily Low Yield
finra_trace_btds144a_dfi_v3_1.daily_low_yield.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, finra_trace_btds144a_dfi_v3_1.daily_low_yield.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Daily Low Yield: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 6 then
    return "Daily Low Yield: "..text.." (expected 6 places)"
  end

  return "Daily Low Yield: "..text
end

-- Dissect: Daily Low Yield
finra_trace_btds144a_dfi_v3_1.daily_low_yield.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.daily_low_yield.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.daily_low_yield, range, value, "Daily Low Yield: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Daily Low Yield is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.daily_low_yield.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.daily_low_yield, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Day: The day of the month the transaction occurred

finra_trace_btds144a_dfi_v3_1.day = {}

-- Size: Day
finra_trace_btds144a_dfi_v3_1.day.size = 2

-- Display: Day
finra_trace_btds144a_dfi_v3_1.day.display = function(value)
  return "Day: "..value
end

-- Dissect: Day
finra_trace_btds144a_dfi_v3_1.day.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.day.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.day, range, value, "Day: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.day, range, value, "Day: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Day is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.day.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.day, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Declines All Securities: The total number of issues where the closing price for the day is lower
-- than the prior closing price

finra_trace_btds144a_dfi_v3_1.declines_all_securities = {}

-- Size: Declines All Securities
finra_trace_btds144a_dfi_v3_1.declines_all_securities.size = 6

-- Display: Declines All Securities
finra_trace_btds144a_dfi_v3_1.declines_all_securities.display = function(value)
  return "Declines All Securities: "..value
end

-- Dissect: Declines All Securities
finra_trace_btds144a_dfi_v3_1.declines_all_securities.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.declines_all_securities.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.declines_all_securities, range, value, "Declines All Securities: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.declines_all_securities, range, value, "Declines All Securities: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Declines All Securities is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.declines_all_securities.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.declines_all_securities, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Declines Convertibles: The total number of issues where the closing price for the day is lower
-- than the prior closing price

finra_trace_btds144a_dfi_v3_1.declines_convertibles = {}

-- Size: Declines Convertibles
finra_trace_btds144a_dfi_v3_1.declines_convertibles.size = 6

-- Display: Declines Convertibles
finra_trace_btds144a_dfi_v3_1.declines_convertibles.display = function(value)
  return "Declines Convertibles: "..value
end

-- Dissect: Declines Convertibles
finra_trace_btds144a_dfi_v3_1.declines_convertibles.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.declines_convertibles.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.declines_convertibles, range, value, "Declines Convertibles: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.declines_convertibles, range, value, "Declines Convertibles: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Declines Convertibles is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.declines_convertibles.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.declines_convertibles, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Declines High Yield: The total number of issues where the closing price for the day is lower than
-- the prior closing price

finra_trace_btds144a_dfi_v3_1.declines_high_yield = {}

-- Size: Declines High Yield
finra_trace_btds144a_dfi_v3_1.declines_high_yield.size = 6

-- Display: Declines High Yield
finra_trace_btds144a_dfi_v3_1.declines_high_yield.display = function(value)
  return "Declines High Yield: "..value
end

-- Dissect: Declines High Yield
finra_trace_btds144a_dfi_v3_1.declines_high_yield.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.declines_high_yield.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.declines_high_yield, range, value, "Declines High Yield: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.declines_high_yield, range, value, "Declines High Yield: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Declines High Yield is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.declines_high_yield.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.declines_high_yield, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Declines Investment Grade: The total number of issues where the closing price for the day is
-- lower than the prior closing price

finra_trace_btds144a_dfi_v3_1.declines_investment_grade = {}

-- Size: Declines Investment Grade
finra_trace_btds144a_dfi_v3_1.declines_investment_grade.size = 6

-- Display: Declines Investment Grade
finra_trace_btds144a_dfi_v3_1.declines_investment_grade.display = function(value)
  return "Declines Investment Grade: "..value
end

-- Dissect: Declines Investment Grade
finra_trace_btds144a_dfi_v3_1.declines_investment_grade.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.declines_investment_grade.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.declines_investment_grade, range, value, "Declines Investment Grade: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.declines_investment_grade, range, value, "Declines Investment Grade: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Declines Investment Grade is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.declines_investment_grade.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.declines_investment_grade, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fifty Two Week High All Securities: The total number of issues where the closing price for the
-- day is higher than a prior closing price within the past 52 business weeks

finra_trace_btds144a_dfi_v3_1.fifty_two_week_high_all_securities = {}

-- Size: Fifty Two Week High All Securities
finra_trace_btds144a_dfi_v3_1.fifty_two_week_high_all_securities.size = 6

-- Display: Fifty Two Week High All Securities
finra_trace_btds144a_dfi_v3_1.fifty_two_week_high_all_securities.display = function(value)
  return "Fifty Two Week High All Securities: "..value
end

-- Dissect: Fifty Two Week High All Securities
finra_trace_btds144a_dfi_v3_1.fifty_two_week_high_all_securities.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.fifty_two_week_high_all_securities.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.fifty_two_week_high_all_securities, range, value, "Fifty Two Week High All Securities: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.fifty_two_week_high_all_securities, range, value, "Fifty Two Week High All Securities: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Fifty Two Week High All Securities is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.fifty_two_week_high_all_securities.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.fifty_two_week_high_all_securities, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fifty Two Week High Convertibles: The total number of issues where the closing price for the day
-- is higher than a prior closing price within the past 52 business weeks

finra_trace_btds144a_dfi_v3_1.fifty_two_week_high_convertibles = {}

-- Size: Fifty Two Week High Convertibles
finra_trace_btds144a_dfi_v3_1.fifty_two_week_high_convertibles.size = 6

-- Display: Fifty Two Week High Convertibles
finra_trace_btds144a_dfi_v3_1.fifty_two_week_high_convertibles.display = function(value)
  return "Fifty Two Week High Convertibles: "..value
end

-- Dissect: Fifty Two Week High Convertibles
finra_trace_btds144a_dfi_v3_1.fifty_two_week_high_convertibles.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.fifty_two_week_high_convertibles.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.fifty_two_week_high_convertibles, range, value, "Fifty Two Week High Convertibles: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.fifty_two_week_high_convertibles, range, value, "Fifty Two Week High Convertibles: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Fifty Two Week High Convertibles is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.fifty_two_week_high_convertibles.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.fifty_two_week_high_convertibles, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fifty Two Week High High Yield: The total number of issues where the closing price for the day is
-- higher than a prior closing price within the past 52 business weeks

finra_trace_btds144a_dfi_v3_1.fifty_two_week_high_high_yield = {}

-- Size: Fifty Two Week High High Yield
finra_trace_btds144a_dfi_v3_1.fifty_two_week_high_high_yield.size = 6

-- Display: Fifty Two Week High High Yield
finra_trace_btds144a_dfi_v3_1.fifty_two_week_high_high_yield.display = function(value)
  return "Fifty Two Week High High Yield: "..value
end

-- Dissect: Fifty Two Week High High Yield
finra_trace_btds144a_dfi_v3_1.fifty_two_week_high_high_yield.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.fifty_two_week_high_high_yield.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.fifty_two_week_high_high_yield, range, value, "Fifty Two Week High High Yield: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.fifty_two_week_high_high_yield, range, value, "Fifty Two Week High High Yield: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Fifty Two Week High High Yield is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.fifty_two_week_high_high_yield.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.fifty_two_week_high_high_yield, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fifty Two Week High Investment Grade: The total number of issues where the closing price for the
-- day is higher than a prior closing price within the past 52 business weeks

finra_trace_btds144a_dfi_v3_1.fifty_two_week_high_investment_grade = {}

-- Size: Fifty Two Week High Investment Grade
finra_trace_btds144a_dfi_v3_1.fifty_two_week_high_investment_grade.size = 6

-- Display: Fifty Two Week High Investment Grade
finra_trace_btds144a_dfi_v3_1.fifty_two_week_high_investment_grade.display = function(value)
  return "Fifty Two Week High Investment Grade: "..value
end

-- Dissect: Fifty Two Week High Investment Grade
finra_trace_btds144a_dfi_v3_1.fifty_two_week_high_investment_grade.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.fifty_two_week_high_investment_grade.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.fifty_two_week_high_investment_grade, range, value, "Fifty Two Week High Investment Grade: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.fifty_two_week_high_investment_grade, range, value, "Fifty Two Week High Investment Grade: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Fifty Two Week High Investment Grade is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.fifty_two_week_high_investment_grade.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.fifty_two_week_high_investment_grade, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fifty Two Week Low All Securities: The total number of issues where the closing price for the day
-- is lower than a prior closing price within the past 52 business weeks

finra_trace_btds144a_dfi_v3_1.fifty_two_week_low_all_securities = {}

-- Size: Fifty Two Week Low All Securities
finra_trace_btds144a_dfi_v3_1.fifty_two_week_low_all_securities.size = 6

-- Display: Fifty Two Week Low All Securities
finra_trace_btds144a_dfi_v3_1.fifty_two_week_low_all_securities.display = function(value)
  return "Fifty Two Week Low All Securities: "..value
end

-- Dissect: Fifty Two Week Low All Securities
finra_trace_btds144a_dfi_v3_1.fifty_two_week_low_all_securities.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.fifty_two_week_low_all_securities.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.fifty_two_week_low_all_securities, range, value, "Fifty Two Week Low All Securities: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.fifty_two_week_low_all_securities, range, value, "Fifty Two Week Low All Securities: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Fifty Two Week Low All Securities is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.fifty_two_week_low_all_securities.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.fifty_two_week_low_all_securities, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fifty Two Week Low Convertibles: The total number of issues where the closing price for the day
-- is lower than a prior closing price within the past 52 business weeks

finra_trace_btds144a_dfi_v3_1.fifty_two_week_low_convertibles = {}

-- Size: Fifty Two Week Low Convertibles
finra_trace_btds144a_dfi_v3_1.fifty_two_week_low_convertibles.size = 6

-- Display: Fifty Two Week Low Convertibles
finra_trace_btds144a_dfi_v3_1.fifty_two_week_low_convertibles.display = function(value)
  return "Fifty Two Week Low Convertibles: "..value
end

-- Dissect: Fifty Two Week Low Convertibles
finra_trace_btds144a_dfi_v3_1.fifty_two_week_low_convertibles.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.fifty_two_week_low_convertibles.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.fifty_two_week_low_convertibles, range, value, "Fifty Two Week Low Convertibles: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.fifty_two_week_low_convertibles, range, value, "Fifty Two Week Low Convertibles: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Fifty Two Week Low Convertibles is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.fifty_two_week_low_convertibles.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.fifty_two_week_low_convertibles, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fifty Two Week Low High Yield: The total number of issues where the closing price for the day is
-- lower than a prior closing price within the past 52 business weeks

finra_trace_btds144a_dfi_v3_1.fifty_two_week_low_high_yield = {}

-- Size: Fifty Two Week Low High Yield
finra_trace_btds144a_dfi_v3_1.fifty_two_week_low_high_yield.size = 6

-- Display: Fifty Two Week Low High Yield
finra_trace_btds144a_dfi_v3_1.fifty_two_week_low_high_yield.display = function(value)
  return "Fifty Two Week Low High Yield: "..value
end

-- Dissect: Fifty Two Week Low High Yield
finra_trace_btds144a_dfi_v3_1.fifty_two_week_low_high_yield.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.fifty_two_week_low_high_yield.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.fifty_two_week_low_high_yield, range, value, "Fifty Two Week Low High Yield: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.fifty_two_week_low_high_yield, range, value, "Fifty Two Week Low High Yield: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Fifty Two Week Low High Yield is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.fifty_two_week_low_high_yield.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.fifty_two_week_low_high_yield, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fifty Two Week Low Investment Grade: The total number of issues where the closing price for the
-- day is lower than a prior closing price within the past 52 business weeks

finra_trace_btds144a_dfi_v3_1.fifty_two_week_low_investment_grade = {}

-- Size: Fifty Two Week Low Investment Grade
finra_trace_btds144a_dfi_v3_1.fifty_two_week_low_investment_grade.size = 6

-- Display: Fifty Two Week Low Investment Grade
finra_trace_btds144a_dfi_v3_1.fifty_two_week_low_investment_grade.display = function(value)
  return "Fifty Two Week Low Investment Grade: "..value
end

-- Dissect: Fifty Two Week Low Investment Grade
finra_trace_btds144a_dfi_v3_1.fifty_two_week_low_investment_grade.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.fifty_two_week_low_investment_grade.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.fifty_two_week_low_investment_grade, range, value, "Fifty Two Week Low Investment Grade: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.fifty_two_week_low_investment_grade, range, value, "Fifty Two Week Low Investment Grade: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Fifty Two Week Low Investment Grade is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.fifty_two_week_low_investment_grade.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.fifty_two_week_low_investment_grade, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Future Use: Reserved for future use

finra_trace_btds144a_dfi_v3_1.future_use = {}

-- Size: Future Use
finra_trace_btds144a_dfi_v3_1.future_use.size = 2

-- Display: Future Use
finra_trace_btds144a_dfi_v3_1.future_use.display = function(value)
  return "Future Use: "..value
end

-- Dissect: Future Use
finra_trace_btds144a_dfi_v3_1.future_use.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.future_use.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = finra_trace_btds144a_dfi_v3_1.future_use.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.future_use, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Halt Reason: Describes the specific reason for a halt being placed on a bond issue

finra_trace_btds144a_dfi_v3_1.halt_reason = {}

-- Size: Halt Reason
finra_trace_btds144a_dfi_v3_1.halt_reason.size = 4

-- Display: Halt Reason
finra_trace_btds144a_dfi_v3_1.halt_reason.labels = {
  ["T.1"] = "Halt Reason: Halt News Pending (T.1)",
  ["T.2"] = "Halt Reason: Halt News Released (T.2)",
  ["T.3"] = "Halt Reason: Halt News And Resumption Times (T.3)",
  ["T.12"] = "Halt Reason: Halt Additional Information Requested By Finra (T.12)",
  ["H.10"] = "Halt Reason: Halt Sec Trading Suspension (H.10)",
  ["H.11"] = "Halt Reason: Halt Regulatory Concerns (H.11)",
}

finra_trace_btds144a_dfi_v3_1.halt_reason.display = function(value)
  return finra_trace_btds144a_dfi_v3_1.halt_reason.labels[value] or "Halt Reason: Unknown("..value..")"
end

-- Dissect: Halt Reason
finra_trace_btds144a_dfi_v3_1.halt_reason.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.halt_reason.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = finra_trace_btds144a_dfi_v3_1.halt_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.halt_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- High Price: The current highest price for which the specified bond issue was traded for the
-- current day

finra_trace_btds144a_dfi_v3_1.high_price = {}

-- Size: High Price
finra_trace_btds144a_dfi_v3_1.high_price.size = 11

-- Display: High Price
finra_trace_btds144a_dfi_v3_1.high_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, finra_trace_btds144a_dfi_v3_1.high_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "High Price: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 6 then
    return "High Price: "..text.." (expected 6 places)"
  end

  return "High Price: "..text
end

-- Dissect: High Price
finra_trace_btds144a_dfi_v3_1.high_price.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.high_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.high_price, range, value, "High Price: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "High Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.high_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.high_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- High Yield: The yield associated with the high price of the day

finra_trace_btds144a_dfi_v3_1.high_yield = {}

-- Size: High Yield
finra_trace_btds144a_dfi_v3_1.high_yield.size = 13

-- Display: High Yield
finra_trace_btds144a_dfi_v3_1.high_yield.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, finra_trace_btds144a_dfi_v3_1.high_yield.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "High Yield: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 6 then
    return "High Yield: "..text.." (expected 6 places)"
  end

  return "High Yield: "..text
end

-- Dissect: High Yield
finra_trace_btds144a_dfi_v3_1.high_yield.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.high_yield.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.high_yield, range, value, "High Yield: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "High Yield is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.high_yield.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.high_yield, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- High Yield Direction: Indicates the yield direction for the High Price Yield field

finra_trace_btds144a_dfi_v3_1.high_yield_direction = {}

-- Size: High Yield Direction
finra_trace_btds144a_dfi_v3_1.high_yield_direction.size = 1

-- Parse: High Yield Direction
finra_trace_btds144a_dfi_v3_1.high_yield_direction.parse = TvbRange.string

-- Display: High Yield Direction
finra_trace_btds144a_dfi_v3_1.high_yield_direction.display = function(value)
  if value == "-" then
    return "High Yield Direction: Negative Yield (-)"
  end
  if value == " " then
    return "High Yield Direction: Positive Or Zero Yield (<whitespace>)"
  end

  return "High Yield Direction: Unknown("..value..")"
end

-- Dissect: High Yield Direction
finra_trace_btds144a_dfi_v3_1.high_yield_direction.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.high_yield_direction.size
  local range = buffer(offset, length)
  local value = finra_trace_btds144a_dfi_v3_1.high_yield_direction.parse(range)
  local display = finra_trace_btds144a_dfi_v3_1.high_yield_direction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.high_yield_direction, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Hour: The hour of the day the transaction occurred in military time

finra_trace_btds144a_dfi_v3_1.hour = {}

-- Size: Hour
finra_trace_btds144a_dfi_v3_1.hour.size = 2

-- Display: Hour
finra_trace_btds144a_dfi_v3_1.hour.display = function(value)
  return "Hour: "..value
end

-- Dissect: Hour
finra_trace_btds144a_dfi_v3_1.hour.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.hour.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.hour, range, value, "Hour: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.hour, range, value, "Hour: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Hour is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.hour.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.hour, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Issuer: The name of the corporation or agency that issued the security

finra_trace_btds144a_dfi_v3_1.issuer = {}

-- Size: Issuer
finra_trace_btds144a_dfi_v3_1.issuer.size = 30

-- Display: Issuer
finra_trace_btds144a_dfi_v3_1.issuer.display = function(value)
  return "Issuer: "..value
end

-- Dissect: Issuer
finra_trace_btds144a_dfi_v3_1.issuer.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.issuer.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = finra_trace_btds144a_dfi_v3_1.issuer.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.issuer, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Sale Price: The last sale price reported for the specific bond for the day

finra_trace_btds144a_dfi_v3_1.last_sale_price = {}

-- Size: Last Sale Price
finra_trace_btds144a_dfi_v3_1.last_sale_price.size = 11

-- Display: Last Sale Price
finra_trace_btds144a_dfi_v3_1.last_sale_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, finra_trace_btds144a_dfi_v3_1.last_sale_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Last Sale Price: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 6 then
    return "Last Sale Price: "..text.." (expected 6 places)"
  end

  return "Last Sale Price: "..text
end

-- Dissect: Last Sale Price
finra_trace_btds144a_dfi_v3_1.last_sale_price.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.last_sale_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.last_sale_price, range, value, "Last Sale Price: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Last Sale Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.last_sale_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.last_sale_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Sale Yield: The yield associated with the last price of the day

finra_trace_btds144a_dfi_v3_1.last_sale_yield = {}

-- Size: Last Sale Yield
finra_trace_btds144a_dfi_v3_1.last_sale_yield.size = 13

-- Display: Last Sale Yield
finra_trace_btds144a_dfi_v3_1.last_sale_yield.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, finra_trace_btds144a_dfi_v3_1.last_sale_yield.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Last Sale Yield: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 6 then
    return "Last Sale Yield: "..text.." (expected 6 places)"
  end

  return "Last Sale Yield: "..text
end

-- Dissect: Last Sale Yield
finra_trace_btds144a_dfi_v3_1.last_sale_yield.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.last_sale_yield.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.last_sale_yield, range, value, "Last Sale Yield: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Last Sale Yield is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.last_sale_yield.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.last_sale_yield, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Sale Yield Direction: Indicates the yield direction for the Last Sale Yield field

finra_trace_btds144a_dfi_v3_1.last_sale_yield_direction = {}

-- Size: Last Sale Yield Direction
finra_trace_btds144a_dfi_v3_1.last_sale_yield_direction.size = 1

-- Parse: Last Sale Yield Direction
finra_trace_btds144a_dfi_v3_1.last_sale_yield_direction.parse = TvbRange.string

-- Display: Last Sale Yield Direction
finra_trace_btds144a_dfi_v3_1.last_sale_yield_direction.display = function(value)
  if value == "-" then
    return "Last Sale Yield Direction: Negative Yield (-)"
  end
  if value == " " then
    return "Last Sale Yield Direction: Positive Or Zero Yield (<whitespace>)"
  end

  return "Last Sale Yield Direction: Unknown("..value..")"
end

-- Dissect: Last Sale Yield Direction
finra_trace_btds144a_dfi_v3_1.last_sale_yield_direction.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.last_sale_yield_direction.size
  local range = buffer(offset, length)
  local value = finra_trace_btds144a_dfi_v3_1.last_sale_yield_direction.parse(range)
  local display = finra_trace_btds144a_dfi_v3_1.last_sale_yield_direction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.last_sale_yield_direction, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Length: Length of data message not including this field

finra_trace_btds144a_dfi_v3_1.length = {}

-- Size: Length
finra_trace_btds144a_dfi_v3_1.length.size = 2

-- Parse: Length
finra_trace_btds144a_dfi_v3_1.length.parse = TvbRange.uint

-- Display: Length
finra_trace_btds144a_dfi_v3_1.length.display = function(value)
  return "Length: "..value
end

-- Dissect: Length
finra_trace_btds144a_dfi_v3_1.length.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.length.size
  local range = buffer(offset, length)
  local value = finra_trace_btds144a_dfi_v3_1.length.parse(range)
  local display = finra_trace_btds144a_dfi_v3_1.length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Low Price: The current low price for which the specified bond issue was traded for the day

finra_trace_btds144a_dfi_v3_1.low_price = {}

-- Size: Low Price
finra_trace_btds144a_dfi_v3_1.low_price.size = 11

-- Display: Low Price
finra_trace_btds144a_dfi_v3_1.low_price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, finra_trace_btds144a_dfi_v3_1.low_price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Low Price: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 6 then
    return "Low Price: "..text.." (expected 6 places)"
  end

  return "Low Price: "..text
end

-- Dissect: Low Price
finra_trace_btds144a_dfi_v3_1.low_price.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.low_price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.low_price, range, value, "Low Price: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Low Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.low_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.low_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Low Yield: The yield associated with the low price of the day

finra_trace_btds144a_dfi_v3_1.low_yield = {}

-- Size: Low Yield
finra_trace_btds144a_dfi_v3_1.low_yield.size = 13

-- Display: Low Yield
finra_trace_btds144a_dfi_v3_1.low_yield.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, finra_trace_btds144a_dfi_v3_1.low_yield.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Low Yield: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 6 then
    return "Low Yield: "..text.." (expected 6 places)"
  end

  return "Low Yield: "..text
end

-- Dissect: Low Yield
finra_trace_btds144a_dfi_v3_1.low_yield.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.low_yield.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.low_yield, range, value, "Low Yield: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Low Yield is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.low_yield.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.low_yield, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Low Yield Direction: Indicates the yield direction for the Low Price field

finra_trace_btds144a_dfi_v3_1.low_yield_direction = {}

-- Size: Low Yield Direction
finra_trace_btds144a_dfi_v3_1.low_yield_direction.size = 1

-- Parse: Low Yield Direction
finra_trace_btds144a_dfi_v3_1.low_yield_direction.parse = TvbRange.string

-- Display: Low Yield Direction
finra_trace_btds144a_dfi_v3_1.low_yield_direction.display = function(value)
  if value == "-" then
    return "Low Yield Direction: Negative Yield (-)"
  end
  if value == " " then
    return "Low Yield Direction: Positive Or Zero Yield (<whitespace>)"
  end

  return "Low Yield Direction: Unknown("..value..")"
end

-- Dissect: Low Yield Direction
finra_trace_btds144a_dfi_v3_1.low_yield_direction.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.low_yield_direction.size
  local range = buffer(offset, length)
  local value = finra_trace_btds144a_dfi_v3_1.low_yield_direction.parse(range)
  local display = finra_trace_btds144a_dfi_v3_1.low_yield_direction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.low_yield_direction, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Center Originator Id: Indicates the market center or exchange that originated the message

finra_trace_btds144a_dfi_v3_1.market_center_originator_id = {}

-- Size: Market Center Originator Id
finra_trace_btds144a_dfi_v3_1.market_center_originator_id.size = 1

-- Parse: Market Center Originator Id
finra_trace_btds144a_dfi_v3_1.market_center_originator_id.parse = TvbRange.string

-- Display: Market Center Originator Id
finra_trace_btds144a_dfi_v3_1.market_center_originator_id.labels = {
  ["O"] = "Market Center Originator Id: Over The Counter (O)",
}

finra_trace_btds144a_dfi_v3_1.market_center_originator_id.display = function(value)
  return finra_trace_btds144a_dfi_v3_1.market_center_originator_id.labels[value] or "Market Center Originator Id: Unknown("..value..")"
end

-- Dissect: Market Center Originator Id
finra_trace_btds144a_dfi_v3_1.market_center_originator_id.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.market_center_originator_id.size
  local range = buffer(offset, length)
  local value = finra_trace_btds144a_dfi_v3_1.market_center_originator_id.parse(range)
  local display = finra_trace_btds144a_dfi_v3_1.market_center_originator_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.market_center_originator_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Category

finra_trace_btds144a_dfi_v3_1.message_category = {}

-- Size: Message Category
finra_trace_btds144a_dfi_v3_1.message_category.size = 1

-- Parse: Message Category
finra_trace_btds144a_dfi_v3_1.message_category.parse = TvbRange.string

-- Display: Message Category
finra_trace_btds144a_dfi_v3_1.message_category.labels = {
  ["T"] = "Message Category: Trade (T)",
  ["A"] = "Message Category: Administrative (A)",
  ["C"] = "Message Category: Control (C)",
}

finra_trace_btds144a_dfi_v3_1.message_category.display = function(value)
  return finra_trace_btds144a_dfi_v3_1.message_category.labels[value] or "Message Category: Unknown("..value..")"
end

-- Dissect: Message Category
finra_trace_btds144a_dfi_v3_1.message_category.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.message_category.size
  local range = buffer(offset, length)
  local value = finra_trace_btds144a_dfi_v3_1.message_category.parse(range)
  local display = finra_trace_btds144a_dfi_v3_1.message_category.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.message_category, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Minute: The minute of the hour the transaction occurred

finra_trace_btds144a_dfi_v3_1.minute = {}

-- Size: Minute
finra_trace_btds144a_dfi_v3_1.minute.size = 2

-- Display: Minute
finra_trace_btds144a_dfi_v3_1.minute.display = function(value)
  return "Minute: "..value
end

-- Dissect: Minute
finra_trace_btds144a_dfi_v3_1.minute.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.minute.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.minute, range, value, "Minute: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.minute, range, value, "Minute: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Minute is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.minute.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.minute, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Month: The month the transaction occurred

finra_trace_btds144a_dfi_v3_1.month = {}

-- Size: Month
finra_trace_btds144a_dfi_v3_1.month.size = 2

-- Display: Month
finra_trace_btds144a_dfi_v3_1.month.display = function(value)
  return "Month: "..value
end

-- Dissect: Month
finra_trace_btds144a_dfi_v3_1.month.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.month.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.month, range, value, "Month: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.month, range, value, "Month: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Month is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.month.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.month, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Original Trade Identifier: Indicates the id of the original outbound message for the transaction
-- being reversed

finra_trace_btds144a_dfi_v3_1.original_trade_identifier = {}

-- Size: Original Trade Identifier
finra_trace_btds144a_dfi_v3_1.original_trade_identifier.size = 7

-- Display: Original Trade Identifier
finra_trace_btds144a_dfi_v3_1.original_trade_identifier.display = function(value)
  return "Original Trade Identifier: "..value
end

-- Dissect: Original Trade Identifier
finra_trace_btds144a_dfi_v3_1.original_trade_identifier.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.original_trade_identifier.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.original_trade_identifier, range, value, "Original Trade Identifier: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.original_trade_identifier, range, value, "Original Trade Identifier: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Original Trade Identifier is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.original_trade_identifier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.original_trade_identifier, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price: The bond price inclusive of any commission, mark-ups, and/or mark-downs reported by the
-- sell-side firm

finra_trace_btds144a_dfi_v3_1.price = {}

-- Size: Price
finra_trace_btds144a_dfi_v3_1.price.size = 11

-- Display: Price
finra_trace_btds144a_dfi_v3_1.price.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, finra_trace_btds144a_dfi_v3_1.price.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Price: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 6 then
    return "Price: "..text.." (expected 6 places)"
  end

  return "Price: "..text
end

-- Dissect: Price
finra_trace_btds144a_dfi_v3_1.price.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.price, range, value, "Price: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quantity: The par value volume of the transaction

finra_trace_btds144a_dfi_v3_1.quantity = {}

-- Size: Quantity
finra_trace_btds144a_dfi_v3_1.quantity.size = 14

-- Display: Quantity
finra_trace_btds144a_dfi_v3_1.quantity.display = function(value)
  return "Quantity: "..value
end

-- Dissect: Quantity
finra_trace_btds144a_dfi_v3_1.quantity.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.quantity.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = finra_trace_btds144a_dfi_v3_1.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quantity Indicator: Indicates if the quantity reported is actual or estimated

finra_trace_btds144a_dfi_v3_1.quantity_indicator = {}

-- Size: Quantity Indicator
finra_trace_btds144a_dfi_v3_1.quantity_indicator.size = 1

-- Parse: Quantity Indicator
finra_trace_btds144a_dfi_v3_1.quantity_indicator.parse = TvbRange.string

-- Display: Quantity Indicator
finra_trace_btds144a_dfi_v3_1.quantity_indicator.labels = {
  ["A"] = "Quantity Indicator: Actual (A)",
  ["E"] = "Quantity Indicator: Estimated (E)",
}

finra_trace_btds144a_dfi_v3_1.quantity_indicator.display = function(value)
  return finra_trace_btds144a_dfi_v3_1.quantity_indicator.labels[value] or "Quantity Indicator: Unknown("..value..")"
end

-- Dissect: Quantity Indicator
finra_trace_btds144a_dfi_v3_1.quantity_indicator.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.quantity_indicator.size
  local range = buffer(offset, length)
  local value = finra_trace_btds144a_dfi_v3_1.quantity_indicator.parse(range)
  local display = finra_trace_btds144a_dfi_v3_1.quantity_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.quantity_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Remuneration: Identifies if the reported trade price includes remuneration

finra_trace_btds144a_dfi_v3_1.remuneration = {}

-- Size: Remuneration
finra_trace_btds144a_dfi_v3_1.remuneration.size = 1

-- Parse: Remuneration
finra_trace_btds144a_dfi_v3_1.remuneration.parse = TvbRange.string

-- Display: Remuneration
finra_trace_btds144a_dfi_v3_1.remuneration.display = function(value)
  if value == "C" then
    return "Remuneration: Commission Is Included In The Price (C)"
  end
  if value == "M" then
    return "Remuneration: A Markup Or Markdown Is Included In The Price (M)"
  end
  if value == "N" then
    return "Remuneration: No Commission Or Markup Markdown Is Included In The Price (N)"
  end
  if value == " " then
    return "Remuneration: No Value Assigned On Inter Dealer Trades (<whitespace>)"
  end

  return "Remuneration: Unknown("..value..")"
end

-- Dissect: Remuneration
finra_trace_btds144a_dfi_v3_1.remuneration.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.remuneration.size
  local range = buffer(offset, length)
  local value = finra_trace_btds144a_dfi_v3_1.remuneration.parse(range)
  local display = finra_trace_btds144a_dfi_v3_1.remuneration.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.remuneration, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Report Function: Indicates if the transaction being disseminated is being taken out

finra_trace_btds144a_dfi_v3_1.report_function = {}

-- Size: Report Function
finra_trace_btds144a_dfi_v3_1.report_function.size = 1

-- Parse: Report Function
finra_trace_btds144a_dfi_v3_1.report_function.parse = TvbRange.string

-- Display: Report Function
finra_trace_btds144a_dfi_v3_1.report_function.labels = {
  ["C"] = "Report Function: Cancel (C)",
  ["E"] = "Report Function: Error (E)",
  ["N"] = "Report Function: Correction (N)",
}

finra_trace_btds144a_dfi_v3_1.report_function.display = function(value)
  return finra_trace_btds144a_dfi_v3_1.report_function.labels[value] or "Report Function: Unknown("..value..")"
end

-- Dissect: Report Function
finra_trace_btds144a_dfi_v3_1.report_function.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.report_function.size
  local range = buffer(offset, length)
  local value = finra_trace_btds144a_dfi_v3_1.report_function.parse(range)
  local display = finra_trace_btds144a_dfi_v3_1.report_function.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.report_function, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reporting Party Type: Identifies the type of entity that reported the trade

finra_trace_btds144a_dfi_v3_1.reporting_party_type = {}

-- Size: Reporting Party Type
finra_trace_btds144a_dfi_v3_1.reporting_party_type.size = 1

-- Parse: Reporting Party Type
finra_trace_btds144a_dfi_v3_1.reporting_party_type.parse = TvbRange.string

-- Display: Reporting Party Type
finra_trace_btds144a_dfi_v3_1.reporting_party_type.labels = {
  ["D"] = "Reporting Party Type: Reporting Party Is A Broker Dealer (D)",
  ["T"] = "Reporting Party Type: Reporting Party Is An Alternative Trading System Ats (T)",
}

finra_trace_btds144a_dfi_v3_1.reporting_party_type.display = function(value)
  return finra_trace_btds144a_dfi_v3_1.reporting_party_type.labels[value] or "Reporting Party Type: Unknown("..value..")"
end

-- Dissect: Reporting Party Type
finra_trace_btds144a_dfi_v3_1.reporting_party_type.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.reporting_party_type.size
  local range = buffer(offset, length)
  local value = finra_trace_btds144a_dfi_v3_1.reporting_party_type.parse(range)
  local display = finra_trace_btds144a_dfi_v3_1.reporting_party_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.reporting_party_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sale Condition 3: Indicates if there are any special conditions or modifiers applicable to the
-- trade transaction

finra_trace_btds144a_dfi_v3_1.sale_condition_3 = {}

-- Size: Sale Condition 3
finra_trace_btds144a_dfi_v3_1.sale_condition_3.size = 1

-- Parse: Sale Condition 3
finra_trace_btds144a_dfi_v3_1.sale_condition_3.parse = TvbRange.string

-- Display: Sale Condition 3
finra_trace_btds144a_dfi_v3_1.sale_condition_3.display = function(value)
  if value == " " then
    return "Sale Condition 3: No Special Sale Condition (<whitespace>)"
  end
  if value == "Z" then
    return "Sale Condition 3: Trade Reported Late Out Of Sequence (Z)"
  end
  if value == "T" then
    return "Sale Condition 3: Trade Reported After Market Hours (T)"
  end
  if value == "U" then
    return "Sale Condition 3: Trade Reported Late After Market Hours (U)"
  end

  return "Sale Condition 3: Unknown("..value..")"
end

-- Dissect: Sale Condition 3
finra_trace_btds144a_dfi_v3_1.sale_condition_3.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.sale_condition_3.size
  local range = buffer(offset, length)
  local value = finra_trace_btds144a_dfi_v3_1.sale_condition_3.parse(range)
  local display = finra_trace_btds144a_dfi_v3_1.sale_condition_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.sale_condition_3, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sale Condition 4: Describes a second sale condition that is applicable to the trade

finra_trace_btds144a_dfi_v3_1.sale_condition_4 = {}

-- Size: Sale Condition 4
finra_trace_btds144a_dfi_v3_1.sale_condition_4.size = 1

-- Parse: Sale Condition 4
finra_trace_btds144a_dfi_v3_1.sale_condition_4.parse = TvbRange.string

-- Display: Sale Condition 4
finra_trace_btds144a_dfi_v3_1.sale_condition_4.display = function(value)
  if value == "W" then
    return "Sale Condition 4: Weighted Average Price (W)"
  end
  if value == "P" then
    return "Sale Condition 4: Portfolio Trade (P)"
  end
  if value == " " then
    return "Sale Condition 4: No Second Modifier Applicable (<whitespace>)"
  end

  return "Sale Condition 4: Unknown("..value..")"
end

-- Dissect: Sale Condition 4
finra_trace_btds144a_dfi_v3_1.sale_condition_4.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.sale_condition_4.size
  local range = buffer(offset, length)
  local value = finra_trace_btds144a_dfi_v3_1.sale_condition_4.parse(range)
  local display = finra_trace_btds144a_dfi_v3_1.sale_condition_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.sale_condition_4, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Second: The second of the minute the transaction occurred

finra_trace_btds144a_dfi_v3_1.second = {}

-- Size: Second
finra_trace_btds144a_dfi_v3_1.second.size = 2

-- Display: Second
finra_trace_btds144a_dfi_v3_1.second.display = function(value)
  return "Second: "..value
end

-- Dissect: Second
finra_trace_btds144a_dfi_v3_1.second.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.second.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.second, range, value, "Second: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.second, range, value, "Second: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Second is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.second.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.second, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sequence: Sequence Number of the first message to follow this header

finra_trace_btds144a_dfi_v3_1.sequence = {}

-- Size: Sequence
finra_trace_btds144a_dfi_v3_1.sequence.size = 8

-- Parse: Sequence
finra_trace_btds144a_dfi_v3_1.sequence.parse = TvbRange.uint64

-- Display: Sequence
finra_trace_btds144a_dfi_v3_1.sequence.display = function(value)
  return "Sequence: "..value
end

-- Dissect: Sequence
finra_trace_btds144a_dfi_v3_1.sequence.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.sequence.size
  local range = buffer(offset, length)
  local value = finra_trace_btds144a_dfi_v3_1.sequence.parse(range)
  local display = finra_trace_btds144a_dfi_v3_1.sequence.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.sequence, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Session: Identity of the multicast session the payload relates to

finra_trace_btds144a_dfi_v3_1.session = {}

-- Size: Session
finra_trace_btds144a_dfi_v3_1.session.size = 10

-- Parse: Session
finra_trace_btds144a_dfi_v3_1.session.parse = TvbRange.string

-- Display: Session
finra_trace_btds144a_dfi_v3_1.session.display = function(value)
  return "Session: "..value
end

-- Dissect: Session
finra_trace_btds144a_dfi_v3_1.session.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.session.size
  local range = buffer(offset, length)
  local value = finra_trace_btds144a_dfi_v3_1.session.parse(range)
  local display = finra_trace_btds144a_dfi_v3_1.session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.session, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Side: Identifies the side from the reporting party's perspective

finra_trace_btds144a_dfi_v3_1.side = {}

-- Size: Side
finra_trace_btds144a_dfi_v3_1.side.size = 1

-- Parse: Side
finra_trace_btds144a_dfi_v3_1.side.parse = TvbRange.string

-- Display: Side
finra_trace_btds144a_dfi_v3_1.side.labels = {
  ["B"] = "Side: Reporting Party Bought From Contra Party (B)",
  ["S"] = "Side: Reporting Party Sold To Contra Party (S)",
}

finra_trace_btds144a_dfi_v3_1.side.display = function(value)
  return finra_trace_btds144a_dfi_v3_1.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
finra_trace_btds144a_dfi_v3_1.side.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.side.size
  local range = buffer(offset, length)
  local value = finra_trace_btds144a_dfi_v3_1.side.parse(range)
  local display = finra_trace_btds144a_dfi_v3_1.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Special Price Indicator: Indicates the existence of a special trade condition that impacted the
-- execution price

finra_trace_btds144a_dfi_v3_1.special_price_indicator = {}

-- Size: Special Price Indicator
finra_trace_btds144a_dfi_v3_1.special_price_indicator.size = 1

-- Parse: Special Price Indicator
finra_trace_btds144a_dfi_v3_1.special_price_indicator.parse = TvbRange.string

-- Display: Special Price Indicator
finra_trace_btds144a_dfi_v3_1.special_price_indicator.display = function(value)
  if value == "Y" then
    return "Special Price Indicator: Special Price Trade (Y)"
  end
  if value == " " then
    return "Special Price Indicator: Not A Special Price Trade (<whitespace>)"
  end

  return "Special Price Indicator: Unknown("..value..")"
end

-- Dissect: Special Price Indicator
finra_trace_btds144a_dfi_v3_1.special_price_indicator.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.special_price_indicator.size
  local range = buffer(offset, length)
  local value = finra_trace_btds144a_dfi_v3_1.special_price_indicator.parse(range)
  local display = finra_trace_btds144a_dfi_v3_1.special_price_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.special_price_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sub Product Type: Identifies the type of debt security traded

finra_trace_btds144a_dfi_v3_1.sub_product_type = {}

-- Size: Sub Product Type
finra_trace_btds144a_dfi_v3_1.sub_product_type.size = 5

-- Display: Sub Product Type
finra_trace_btds144a_dfi_v3_1.sub_product_type.labels = {
  ["CORP"] = "Sub Product Type: Corporate Bond (CORP)",
  ["ELN"] = "Sub Product Type: Equity Linked Note (ELN)",
  ["CHRC"] = "Sub Product Type: Church Bond (CHRC)",
}

finra_trace_btds144a_dfi_v3_1.sub_product_type.display = function(value)
  return finra_trace_btds144a_dfi_v3_1.sub_product_type.labels[value] or "Sub Product Type: Unknown("..value..")"
end

-- Dissect: Sub Product Type
finra_trace_btds144a_dfi_v3_1.sub_product_type.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.sub_product_type.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = finra_trace_btds144a_dfi_v3_1.sub_product_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.sub_product_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol: The bond issue symbol as assigned by Finra for Trace trade reporting purposes

finra_trace_btds144a_dfi_v3_1.symbol = {}

-- Size: Symbol
finra_trace_btds144a_dfi_v3_1.symbol.size = 14

-- Display: Symbol
finra_trace_btds144a_dfi_v3_1.symbol.display = function(value)
  return "Symbol: "..value
end

-- Dissect: Symbol
finra_trace_btds144a_dfi_v3_1.symbol.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = finra_trace_btds144a_dfi_v3_1.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Text

finra_trace_btds144a_dfi_v3_1.text = {}

-- Display: Text
finra_trace_btds144a_dfi_v3_1.text.display = function(value)
  return "Text: "..value
end

-- Dissect runtime sized field: Text
finra_trace_btds144a_dfi_v3_1.text.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = finra_trace_btds144a_dfi_v3_1.text.display(value, packet, parent, size)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.text, range, value, display)

  return offset + size, value
end

-----------------------------------------------------------------------
-- Total Number Of Transactions Affiliate Buy: The total number of valid trades reported on the day

finra_trace_btds144a_dfi_v3_1.total_number_of_transactions_affiliate_buy = {}

-- Size: Total Number Of Transactions Affiliate Buy
finra_trace_btds144a_dfi_v3_1.total_number_of_transactions_affiliate_buy.size = 6

-- Display: Total Number Of Transactions Affiliate Buy
finra_trace_btds144a_dfi_v3_1.total_number_of_transactions_affiliate_buy.display = function(value)
  return "Total Number Of Transactions Affiliate Buy: "..value
end

-- Dissect: Total Number Of Transactions Affiliate Buy
finra_trace_btds144a_dfi_v3_1.total_number_of_transactions_affiliate_buy.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.total_number_of_transactions_affiliate_buy.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_number_of_transactions_affiliate_buy, range, value, "Total Number Of Transactions Affiliate Buy: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_number_of_transactions_affiliate_buy, range, value, "Total Number Of Transactions Affiliate Buy: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Total Number Of Transactions Affiliate Buy is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.total_number_of_transactions_affiliate_buy.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_number_of_transactions_affiliate_buy, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Number Of Transactions Affiliate Sell: The total number of valid trades reported on the day

finra_trace_btds144a_dfi_v3_1.total_number_of_transactions_affiliate_sell = {}

-- Size: Total Number Of Transactions Affiliate Sell
finra_trace_btds144a_dfi_v3_1.total_number_of_transactions_affiliate_sell.size = 6

-- Display: Total Number Of Transactions Affiliate Sell
finra_trace_btds144a_dfi_v3_1.total_number_of_transactions_affiliate_sell.display = function(value)
  return "Total Number Of Transactions Affiliate Sell: "..value
end

-- Dissect: Total Number Of Transactions Affiliate Sell
finra_trace_btds144a_dfi_v3_1.total_number_of_transactions_affiliate_sell.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.total_number_of_transactions_affiliate_sell.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_number_of_transactions_affiliate_sell, range, value, "Total Number Of Transactions Affiliate Sell: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_number_of_transactions_affiliate_sell, range, value, "Total Number Of Transactions Affiliate Sell: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Total Number Of Transactions Affiliate Sell is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.total_number_of_transactions_affiliate_sell.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_number_of_transactions_affiliate_sell, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Number Of Transactions All Securities: The total number of valid trades reported on the day

finra_trace_btds144a_dfi_v3_1.total_number_of_transactions_all_securities = {}

-- Size: Total Number Of Transactions All Securities
finra_trace_btds144a_dfi_v3_1.total_number_of_transactions_all_securities.size = 6

-- Display: Total Number Of Transactions All Securities
finra_trace_btds144a_dfi_v3_1.total_number_of_transactions_all_securities.display = function(value)
  return "Total Number Of Transactions All Securities: "..value
end

-- Dissect: Total Number Of Transactions All Securities
finra_trace_btds144a_dfi_v3_1.total_number_of_transactions_all_securities.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.total_number_of_transactions_all_securities.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_number_of_transactions_all_securities, range, value, "Total Number Of Transactions All Securities: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_number_of_transactions_all_securities, range, value, "Total Number Of Transactions All Securities: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Total Number Of Transactions All Securities is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.total_number_of_transactions_all_securities.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_number_of_transactions_all_securities, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Number Of Transactions Customer Buy: The total number of valid trades reported on the day

finra_trace_btds144a_dfi_v3_1.total_number_of_transactions_customer_buy = {}

-- Size: Total Number Of Transactions Customer Buy
finra_trace_btds144a_dfi_v3_1.total_number_of_transactions_customer_buy.size = 6

-- Display: Total Number Of Transactions Customer Buy
finra_trace_btds144a_dfi_v3_1.total_number_of_transactions_customer_buy.display = function(value)
  return "Total Number Of Transactions Customer Buy: "..value
end

-- Dissect: Total Number Of Transactions Customer Buy
finra_trace_btds144a_dfi_v3_1.total_number_of_transactions_customer_buy.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.total_number_of_transactions_customer_buy.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_number_of_transactions_customer_buy, range, value, "Total Number Of Transactions Customer Buy: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_number_of_transactions_customer_buy, range, value, "Total Number Of Transactions Customer Buy: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Total Number Of Transactions Customer Buy is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.total_number_of_transactions_customer_buy.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_number_of_transactions_customer_buy, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Number Of Transactions Customer Sell: The total number of valid trades reported on the day

finra_trace_btds144a_dfi_v3_1.total_number_of_transactions_customer_sell = {}

-- Size: Total Number Of Transactions Customer Sell
finra_trace_btds144a_dfi_v3_1.total_number_of_transactions_customer_sell.size = 6

-- Display: Total Number Of Transactions Customer Sell
finra_trace_btds144a_dfi_v3_1.total_number_of_transactions_customer_sell.display = function(value)
  return "Total Number Of Transactions Customer Sell: "..value
end

-- Dissect: Total Number Of Transactions Customer Sell
finra_trace_btds144a_dfi_v3_1.total_number_of_transactions_customer_sell.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.total_number_of_transactions_customer_sell.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_number_of_transactions_customer_sell, range, value, "Total Number Of Transactions Customer Sell: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_number_of_transactions_customer_sell, range, value, "Total Number Of Transactions Customer Sell: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Total Number Of Transactions Customer Sell is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.total_number_of_transactions_customer_sell.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_number_of_transactions_customer_sell, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Number Of Transactions Inter Dealer: The total number of valid trades reported on the day

finra_trace_btds144a_dfi_v3_1.total_number_of_transactions_inter_dealer = {}

-- Size: Total Number Of Transactions Inter Dealer
finra_trace_btds144a_dfi_v3_1.total_number_of_transactions_inter_dealer.size = 6

-- Display: Total Number Of Transactions Inter Dealer
finra_trace_btds144a_dfi_v3_1.total_number_of_transactions_inter_dealer.display = function(value)
  return "Total Number Of Transactions Inter Dealer: "..value
end

-- Dissect: Total Number Of Transactions Inter Dealer
finra_trace_btds144a_dfi_v3_1.total_number_of_transactions_inter_dealer.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.total_number_of_transactions_inter_dealer.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_number_of_transactions_inter_dealer, range, value, "Total Number Of Transactions Inter Dealer: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_number_of_transactions_inter_dealer, range, value, "Total Number Of Transactions Inter Dealer: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Total Number Of Transactions Inter Dealer is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.total_number_of_transactions_inter_dealer.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_number_of_transactions_inter_dealer, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Securities Traded Affiliate Buy: The total number of issues traded on the day

finra_trace_btds144a_dfi_v3_1.total_securities_traded_affiliate_buy = {}

-- Size: Total Securities Traded Affiliate Buy
finra_trace_btds144a_dfi_v3_1.total_securities_traded_affiliate_buy.size = 6

-- Display: Total Securities Traded Affiliate Buy
finra_trace_btds144a_dfi_v3_1.total_securities_traded_affiliate_buy.display = function(value)
  return "Total Securities Traded Affiliate Buy: "..value
end

-- Dissect: Total Securities Traded Affiliate Buy
finra_trace_btds144a_dfi_v3_1.total_securities_traded_affiliate_buy.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.total_securities_traded_affiliate_buy.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_securities_traded_affiliate_buy, range, value, "Total Securities Traded Affiliate Buy: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_securities_traded_affiliate_buy, range, value, "Total Securities Traded Affiliate Buy: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Total Securities Traded Affiliate Buy is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.total_securities_traded_affiliate_buy.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_securities_traded_affiliate_buy, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Securities Traded Affiliate Sell: The total number of issues traded on the day

finra_trace_btds144a_dfi_v3_1.total_securities_traded_affiliate_sell = {}

-- Size: Total Securities Traded Affiliate Sell
finra_trace_btds144a_dfi_v3_1.total_securities_traded_affiliate_sell.size = 6

-- Display: Total Securities Traded Affiliate Sell
finra_trace_btds144a_dfi_v3_1.total_securities_traded_affiliate_sell.display = function(value)
  return "Total Securities Traded Affiliate Sell: "..value
end

-- Dissect: Total Securities Traded Affiliate Sell
finra_trace_btds144a_dfi_v3_1.total_securities_traded_affiliate_sell.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.total_securities_traded_affiliate_sell.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_securities_traded_affiliate_sell, range, value, "Total Securities Traded Affiliate Sell: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_securities_traded_affiliate_sell, range, value, "Total Securities Traded Affiliate Sell: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Total Securities Traded Affiliate Sell is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.total_securities_traded_affiliate_sell.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_securities_traded_affiliate_sell, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Securities Traded All Securities: The total number of issues traded on the day

finra_trace_btds144a_dfi_v3_1.total_securities_traded_all_securities = {}

-- Size: Total Securities Traded All Securities
finra_trace_btds144a_dfi_v3_1.total_securities_traded_all_securities.size = 6

-- Display: Total Securities Traded All Securities
finra_trace_btds144a_dfi_v3_1.total_securities_traded_all_securities.display = function(value)
  return "Total Securities Traded All Securities: "..value
end

-- Dissect: Total Securities Traded All Securities
finra_trace_btds144a_dfi_v3_1.total_securities_traded_all_securities.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.total_securities_traded_all_securities.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_securities_traded_all_securities, range, value, "Total Securities Traded All Securities: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_securities_traded_all_securities, range, value, "Total Securities Traded All Securities: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Total Securities Traded All Securities is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.total_securities_traded_all_securities.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_securities_traded_all_securities, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Securities Traded Convertibles: The total number of issues traded on the day

finra_trace_btds144a_dfi_v3_1.total_securities_traded_convertibles = {}

-- Size: Total Securities Traded Convertibles
finra_trace_btds144a_dfi_v3_1.total_securities_traded_convertibles.size = 6

-- Display: Total Securities Traded Convertibles
finra_trace_btds144a_dfi_v3_1.total_securities_traded_convertibles.display = function(value)
  return "Total Securities Traded Convertibles: "..value
end

-- Dissect: Total Securities Traded Convertibles
finra_trace_btds144a_dfi_v3_1.total_securities_traded_convertibles.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.total_securities_traded_convertibles.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_securities_traded_convertibles, range, value, "Total Securities Traded Convertibles: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_securities_traded_convertibles, range, value, "Total Securities Traded Convertibles: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Total Securities Traded Convertibles is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.total_securities_traded_convertibles.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_securities_traded_convertibles, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Securities Traded Customer Buy: The total number of issues traded on the day

finra_trace_btds144a_dfi_v3_1.total_securities_traded_customer_buy = {}

-- Size: Total Securities Traded Customer Buy
finra_trace_btds144a_dfi_v3_1.total_securities_traded_customer_buy.size = 6

-- Display: Total Securities Traded Customer Buy
finra_trace_btds144a_dfi_v3_1.total_securities_traded_customer_buy.display = function(value)
  return "Total Securities Traded Customer Buy: "..value
end

-- Dissect: Total Securities Traded Customer Buy
finra_trace_btds144a_dfi_v3_1.total_securities_traded_customer_buy.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.total_securities_traded_customer_buy.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_securities_traded_customer_buy, range, value, "Total Securities Traded Customer Buy: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_securities_traded_customer_buy, range, value, "Total Securities Traded Customer Buy: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Total Securities Traded Customer Buy is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.total_securities_traded_customer_buy.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_securities_traded_customer_buy, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Securities Traded Customer Sell: The total number of issues traded on the day

finra_trace_btds144a_dfi_v3_1.total_securities_traded_customer_sell = {}

-- Size: Total Securities Traded Customer Sell
finra_trace_btds144a_dfi_v3_1.total_securities_traded_customer_sell.size = 6

-- Display: Total Securities Traded Customer Sell
finra_trace_btds144a_dfi_v3_1.total_securities_traded_customer_sell.display = function(value)
  return "Total Securities Traded Customer Sell: "..value
end

-- Dissect: Total Securities Traded Customer Sell
finra_trace_btds144a_dfi_v3_1.total_securities_traded_customer_sell.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.total_securities_traded_customer_sell.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_securities_traded_customer_sell, range, value, "Total Securities Traded Customer Sell: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_securities_traded_customer_sell, range, value, "Total Securities Traded Customer Sell: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Total Securities Traded Customer Sell is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.total_securities_traded_customer_sell.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_securities_traded_customer_sell, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Securities Traded High Yield: The total number of issues traded on the day

finra_trace_btds144a_dfi_v3_1.total_securities_traded_high_yield = {}

-- Size: Total Securities Traded High Yield
finra_trace_btds144a_dfi_v3_1.total_securities_traded_high_yield.size = 6

-- Display: Total Securities Traded High Yield
finra_trace_btds144a_dfi_v3_1.total_securities_traded_high_yield.display = function(value)
  return "Total Securities Traded High Yield: "..value
end

-- Dissect: Total Securities Traded High Yield
finra_trace_btds144a_dfi_v3_1.total_securities_traded_high_yield.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.total_securities_traded_high_yield.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_securities_traded_high_yield, range, value, "Total Securities Traded High Yield: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_securities_traded_high_yield, range, value, "Total Securities Traded High Yield: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Total Securities Traded High Yield is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.total_securities_traded_high_yield.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_securities_traded_high_yield, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Securities Traded Inter Dealer: The total number of issues traded on the day

finra_trace_btds144a_dfi_v3_1.total_securities_traded_inter_dealer = {}

-- Size: Total Securities Traded Inter Dealer
finra_trace_btds144a_dfi_v3_1.total_securities_traded_inter_dealer.size = 6

-- Display: Total Securities Traded Inter Dealer
finra_trace_btds144a_dfi_v3_1.total_securities_traded_inter_dealer.display = function(value)
  return "Total Securities Traded Inter Dealer: "..value
end

-- Dissect: Total Securities Traded Inter Dealer
finra_trace_btds144a_dfi_v3_1.total_securities_traded_inter_dealer.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.total_securities_traded_inter_dealer.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_securities_traded_inter_dealer, range, value, "Total Securities Traded Inter Dealer: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_securities_traded_inter_dealer, range, value, "Total Securities Traded Inter Dealer: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Total Securities Traded Inter Dealer is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.total_securities_traded_inter_dealer.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_securities_traded_inter_dealer, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Securities Traded Investment Grade: The total number of issues traded on the day

finra_trace_btds144a_dfi_v3_1.total_securities_traded_investment_grade = {}

-- Size: Total Securities Traded Investment Grade
finra_trace_btds144a_dfi_v3_1.total_securities_traded_investment_grade.size = 6

-- Display: Total Securities Traded Investment Grade
finra_trace_btds144a_dfi_v3_1.total_securities_traded_investment_grade.display = function(value)
  return "Total Securities Traded Investment Grade: "..value
end

-- Dissect: Total Securities Traded Investment Grade
finra_trace_btds144a_dfi_v3_1.total_securities_traded_investment_grade.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.total_securities_traded_investment_grade.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_securities_traded_investment_grade, range, value, "Total Securities Traded Investment Grade: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_securities_traded_investment_grade, range, value, "Total Securities Traded Investment Grade: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Total Securities Traded Investment Grade is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.total_securities_traded_investment_grade.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_securities_traded_investment_grade, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Volume Affiliate Buy: The current day's total traded par value in millions

finra_trace_btds144a_dfi_v3_1.total_volume_affiliate_buy = {}

-- Size: Total Volume Affiliate Buy
finra_trace_btds144a_dfi_v3_1.total_volume_affiliate_buy.size = 13

-- Display: Total Volume Affiliate Buy
finra_trace_btds144a_dfi_v3_1.total_volume_affiliate_buy.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, finra_trace_btds144a_dfi_v3_1.total_volume_affiliate_buy.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Total Volume Affiliate Buy: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 6 then
    return "Total Volume Affiliate Buy: "..text.." (expected 6 places)"
  end

  return "Total Volume Affiliate Buy: "..text
end

-- Dissect: Total Volume Affiliate Buy
finra_trace_btds144a_dfi_v3_1.total_volume_affiliate_buy.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.total_volume_affiliate_buy.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_volume_affiliate_buy, range, value, "Total Volume Affiliate Buy: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Total Volume Affiliate Buy is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.total_volume_affiliate_buy.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_volume_affiliate_buy, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Volume Affiliate Sell: The current day's total traded par value in millions

finra_trace_btds144a_dfi_v3_1.total_volume_affiliate_sell = {}

-- Size: Total Volume Affiliate Sell
finra_trace_btds144a_dfi_v3_1.total_volume_affiliate_sell.size = 13

-- Display: Total Volume Affiliate Sell
finra_trace_btds144a_dfi_v3_1.total_volume_affiliate_sell.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, finra_trace_btds144a_dfi_v3_1.total_volume_affiliate_sell.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Total Volume Affiliate Sell: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 6 then
    return "Total Volume Affiliate Sell: "..text.." (expected 6 places)"
  end

  return "Total Volume Affiliate Sell: "..text
end

-- Dissect: Total Volume Affiliate Sell
finra_trace_btds144a_dfi_v3_1.total_volume_affiliate_sell.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.total_volume_affiliate_sell.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_volume_affiliate_sell, range, value, "Total Volume Affiliate Sell: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Total Volume Affiliate Sell is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.total_volume_affiliate_sell.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_volume_affiliate_sell, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Volume All Securities: The current day's total traded par value in millions

finra_trace_btds144a_dfi_v3_1.total_volume_all_securities = {}

-- Size: Total Volume All Securities
finra_trace_btds144a_dfi_v3_1.total_volume_all_securities.size = 13

-- Display: Total Volume All Securities
finra_trace_btds144a_dfi_v3_1.total_volume_all_securities.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, finra_trace_btds144a_dfi_v3_1.total_volume_all_securities.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Total Volume All Securities: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 6 then
    return "Total Volume All Securities: "..text.." (expected 6 places)"
  end

  return "Total Volume All Securities: "..text
end

-- Dissect: Total Volume All Securities
finra_trace_btds144a_dfi_v3_1.total_volume_all_securities.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.total_volume_all_securities.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_volume_all_securities, range, value, "Total Volume All Securities: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Total Volume All Securities is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.total_volume_all_securities.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_volume_all_securities, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Volume Convertibles: The current day's total traded par value in millions

finra_trace_btds144a_dfi_v3_1.total_volume_convertibles = {}

-- Size: Total Volume Convertibles
finra_trace_btds144a_dfi_v3_1.total_volume_convertibles.size = 13

-- Display: Total Volume Convertibles
finra_trace_btds144a_dfi_v3_1.total_volume_convertibles.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, finra_trace_btds144a_dfi_v3_1.total_volume_convertibles.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Total Volume Convertibles: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 6 then
    return "Total Volume Convertibles: "..text.." (expected 6 places)"
  end

  return "Total Volume Convertibles: "..text
end

-- Dissect: Total Volume Convertibles
finra_trace_btds144a_dfi_v3_1.total_volume_convertibles.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.total_volume_convertibles.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_volume_convertibles, range, value, "Total Volume Convertibles: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Total Volume Convertibles is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.total_volume_convertibles.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_volume_convertibles, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Volume Customer Buy: The current day's total traded par value in millions

finra_trace_btds144a_dfi_v3_1.total_volume_customer_buy = {}

-- Size: Total Volume Customer Buy
finra_trace_btds144a_dfi_v3_1.total_volume_customer_buy.size = 13

-- Display: Total Volume Customer Buy
finra_trace_btds144a_dfi_v3_1.total_volume_customer_buy.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, finra_trace_btds144a_dfi_v3_1.total_volume_customer_buy.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Total Volume Customer Buy: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 6 then
    return "Total Volume Customer Buy: "..text.." (expected 6 places)"
  end

  return "Total Volume Customer Buy: "..text
end

-- Dissect: Total Volume Customer Buy
finra_trace_btds144a_dfi_v3_1.total_volume_customer_buy.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.total_volume_customer_buy.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_volume_customer_buy, range, value, "Total Volume Customer Buy: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Total Volume Customer Buy is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.total_volume_customer_buy.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_volume_customer_buy, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Volume Customer Sell: The current day's total traded par value in millions

finra_trace_btds144a_dfi_v3_1.total_volume_customer_sell = {}

-- Size: Total Volume Customer Sell
finra_trace_btds144a_dfi_v3_1.total_volume_customer_sell.size = 13

-- Display: Total Volume Customer Sell
finra_trace_btds144a_dfi_v3_1.total_volume_customer_sell.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, finra_trace_btds144a_dfi_v3_1.total_volume_customer_sell.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Total Volume Customer Sell: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 6 then
    return "Total Volume Customer Sell: "..text.." (expected 6 places)"
  end

  return "Total Volume Customer Sell: "..text
end

-- Dissect: Total Volume Customer Sell
finra_trace_btds144a_dfi_v3_1.total_volume_customer_sell.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.total_volume_customer_sell.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_volume_customer_sell, range, value, "Total Volume Customer Sell: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Total Volume Customer Sell is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.total_volume_customer_sell.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_volume_customer_sell, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Volume High Yield: The current day's total traded par value in millions

finra_trace_btds144a_dfi_v3_1.total_volume_high_yield = {}

-- Size: Total Volume High Yield
finra_trace_btds144a_dfi_v3_1.total_volume_high_yield.size = 13

-- Display: Total Volume High Yield
finra_trace_btds144a_dfi_v3_1.total_volume_high_yield.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, finra_trace_btds144a_dfi_v3_1.total_volume_high_yield.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Total Volume High Yield: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 6 then
    return "Total Volume High Yield: "..text.." (expected 6 places)"
  end

  return "Total Volume High Yield: "..text
end

-- Dissect: Total Volume High Yield
finra_trace_btds144a_dfi_v3_1.total_volume_high_yield.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.total_volume_high_yield.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_volume_high_yield, range, value, "Total Volume High Yield: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Total Volume High Yield is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.total_volume_high_yield.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_volume_high_yield, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Volume Inter Dealer: The current day's total traded par value in millions

finra_trace_btds144a_dfi_v3_1.total_volume_inter_dealer = {}

-- Size: Total Volume Inter Dealer
finra_trace_btds144a_dfi_v3_1.total_volume_inter_dealer.size = 13

-- Display: Total Volume Inter Dealer
finra_trace_btds144a_dfi_v3_1.total_volume_inter_dealer.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, finra_trace_btds144a_dfi_v3_1.total_volume_inter_dealer.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Total Volume Inter Dealer: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 6 then
    return "Total Volume Inter Dealer: "..text.." (expected 6 places)"
  end

  return "Total Volume Inter Dealer: "..text
end

-- Dissect: Total Volume Inter Dealer
finra_trace_btds144a_dfi_v3_1.total_volume_inter_dealer.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.total_volume_inter_dealer.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_volume_inter_dealer, range, value, "Total Volume Inter Dealer: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Total Volume Inter Dealer is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.total_volume_inter_dealer.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_volume_inter_dealer, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Volume Investment Grade: The current day's total traded par value in millions

finra_trace_btds144a_dfi_v3_1.total_volume_investment_grade = {}

-- Size: Total Volume Investment Grade
finra_trace_btds144a_dfi_v3_1.total_volume_investment_grade.size = 13

-- Display: Total Volume Investment Grade
finra_trace_btds144a_dfi_v3_1.total_volume_investment_grade.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, finra_trace_btds144a_dfi_v3_1.total_volume_investment_grade.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Total Volume Investment Grade: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 6 then
    return "Total Volume Investment Grade: "..text.." (expected 6 places)"
  end

  return "Total Volume Investment Grade: "..text
end

-- Dissect: Total Volume Investment Grade
finra_trace_btds144a_dfi_v3_1.total_volume_investment_grade.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.total_volume_investment_grade.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_volume_investment_grade, range, value, "Total Volume Investment Grade: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Total Volume Investment Grade is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.total_volume_investment_grade.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.total_volume_investment_grade, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Identifier: An identifier for tracking trades

finra_trace_btds144a_dfi_v3_1.trade_identifier = {}

-- Size: Trade Identifier
finra_trace_btds144a_dfi_v3_1.trade_identifier.size = 7

-- Display: Trade Identifier
finra_trace_btds144a_dfi_v3_1.trade_identifier.display = function(value)
  return "Trade Identifier: "..value
end

-- Dissect: Trade Identifier
finra_trace_btds144a_dfi_v3_1.trade_identifier.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.trade_identifier.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.trade_identifier, range, value, "Trade Identifier: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.trade_identifier, range, value, "Trade Identifier: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Trade Identifier is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.trade_identifier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.trade_identifier, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Message Type

finra_trace_btds144a_dfi_v3_1.trade_message_type = {}

-- Size: Trade Message Type
finra_trace_btds144a_dfi_v3_1.trade_message_type.size = 1

-- Parse: Trade Message Type
finra_trace_btds144a_dfi_v3_1.trade_message_type.parse = TvbRange.string

-- Display: Trade Message Type
finra_trace_btds144a_dfi_v3_1.trade_message_type.labels = {
  ["M"] = "Trade Message Type: Trade Report Message (M)",
  ["N"] = "Trade Message Type: Trade Cancel Message (N)",
  ["O"] = "Trade Message Type: Trade Correction Message (O)",
}

finra_trace_btds144a_dfi_v3_1.trade_message_type.display = function(value)
  return finra_trace_btds144a_dfi_v3_1.trade_message_type.labels[value] or "Trade Message Type: Unknown("..value..")"
end

-- Dissect: Trade Message Type
finra_trace_btds144a_dfi_v3_1.trade_message_type.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.trade_message_type.size
  local range = buffer(offset, length)
  local value = finra_trace_btds144a_dfi_v3_1.trade_message_type.parse(range)
  local display = finra_trace_btds144a_dfi_v3_1.trade_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.trade_message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Unchanged All Securities: The total number of issues where the closing price for the day remains
-- the same as the prior closing price

finra_trace_btds144a_dfi_v3_1.unchanged_all_securities = {}

-- Size: Unchanged All Securities
finra_trace_btds144a_dfi_v3_1.unchanged_all_securities.size = 6

-- Display: Unchanged All Securities
finra_trace_btds144a_dfi_v3_1.unchanged_all_securities.display = function(value)
  return "Unchanged All Securities: "..value
end

-- Dissect: Unchanged All Securities
finra_trace_btds144a_dfi_v3_1.unchanged_all_securities.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.unchanged_all_securities.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.unchanged_all_securities, range, value, "Unchanged All Securities: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.unchanged_all_securities, range, value, "Unchanged All Securities: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Unchanged All Securities is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.unchanged_all_securities.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.unchanged_all_securities, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Unchanged Convertibles: The total number of issues where the closing price for the day remains
-- the same as the prior closing price

finra_trace_btds144a_dfi_v3_1.unchanged_convertibles = {}

-- Size: Unchanged Convertibles
finra_trace_btds144a_dfi_v3_1.unchanged_convertibles.size = 6

-- Display: Unchanged Convertibles
finra_trace_btds144a_dfi_v3_1.unchanged_convertibles.display = function(value)
  return "Unchanged Convertibles: "..value
end

-- Dissect: Unchanged Convertibles
finra_trace_btds144a_dfi_v3_1.unchanged_convertibles.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.unchanged_convertibles.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.unchanged_convertibles, range, value, "Unchanged Convertibles: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.unchanged_convertibles, range, value, "Unchanged Convertibles: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Unchanged Convertibles is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.unchanged_convertibles.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.unchanged_convertibles, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Unchanged High Yield: The total number of issues where the closing price for the day remains the
-- same as the prior closing price

finra_trace_btds144a_dfi_v3_1.unchanged_high_yield = {}

-- Size: Unchanged High Yield
finra_trace_btds144a_dfi_v3_1.unchanged_high_yield.size = 6

-- Display: Unchanged High Yield
finra_trace_btds144a_dfi_v3_1.unchanged_high_yield.display = function(value)
  return "Unchanged High Yield: "..value
end

-- Dissect: Unchanged High Yield
finra_trace_btds144a_dfi_v3_1.unchanged_high_yield.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.unchanged_high_yield.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.unchanged_high_yield, range, value, "Unchanged High Yield: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.unchanged_high_yield, range, value, "Unchanged High Yield: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Unchanged High Yield is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.unchanged_high_yield.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.unchanged_high_yield, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Unchanged Investment Grade: The total number of issues where the closing price for the day
-- remains the same as the prior closing price

finra_trace_btds144a_dfi_v3_1.unchanged_investment_grade = {}

-- Size: Unchanged Investment Grade
finra_trace_btds144a_dfi_v3_1.unchanged_investment_grade.size = 6

-- Display: Unchanged Investment Grade
finra_trace_btds144a_dfi_v3_1.unchanged_investment_grade.display = function(value)
  return "Unchanged Investment Grade: "..value
end

-- Dissect: Unchanged Investment Grade
finra_trace_btds144a_dfi_v3_1.unchanged_investment_grade.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.unchanged_investment_grade.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.unchanged_investment_grade, range, value, "Unchanged Investment Grade: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.unchanged_investment_grade, range, value, "Unchanged Investment Grade: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Unchanged Investment Grade is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.unchanged_investment_grade.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.unchanged_investment_grade, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- When Issued Indicator: Indicates if the issue is trading on a when issued basis

finra_trace_btds144a_dfi_v3_1.when_issued_indicator = {}

-- Size: When Issued Indicator
finra_trace_btds144a_dfi_v3_1.when_issued_indicator.size = 1

-- Parse: When Issued Indicator
finra_trace_btds144a_dfi_v3_1.when_issued_indicator.parse = TvbRange.string

-- Display: When Issued Indicator
finra_trace_btds144a_dfi_v3_1.when_issued_indicator.display = function(value)
  if value == "W" then
    return "When Issued Indicator: When Issued (W)"
  end
  if value == " " then
    return "When Issued Indicator: Not When Issued (<whitespace>)"
  end

  return "When Issued Indicator: Unknown("..value..")"
end

-- Dissect: When Issued Indicator
finra_trace_btds144a_dfi_v3_1.when_issued_indicator.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.when_issued_indicator.size
  local range = buffer(offset, length)
  local value = finra_trace_btds144a_dfi_v3_1.when_issued_indicator.parse(range)
  local display = finra_trace_btds144a_dfi_v3_1.when_issued_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.when_issued_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Year: The year the transaction occurred

finra_trace_btds144a_dfi_v3_1.year = {}

-- Size: Year
finra_trace_btds144a_dfi_v3_1.year.size = 4

-- Display: Year
finra_trace_btds144a_dfi_v3_1.year.display = function(value)
  return "Year: "..value
end

-- Dissect: Year
finra_trace_btds144a_dfi_v3_1.year.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.year.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.year, range, value, "Year: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.year, range, value, "Year: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Year is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.year.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.year, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Yield: Indicates the effective rate of return earned on a security

finra_trace_btds144a_dfi_v3_1.yield = {}

-- Size: Yield
finra_trace_btds144a_dfi_v3_1.yield.size = 13

-- Display: Yield
finra_trace_btds144a_dfi_v3_1.yield.display = function(value, buffer, offset, packet, parent)
  local raw = buffer(offset, finra_trace_btds144a_dfi_v3_1.yield.size):string()
  local text = format_decimal_text(raw)

  if text == nil then
    return "Yield: No Value"
  end

  local point = text:find(".", 1, true)
  local places = point and (#text - point) or 0

  if places ~= 6 then
    return "Yield: "..text.." (expected 6 places)"
  end

  return "Yield: "..text
end

-- Dissect: Yield
finra_trace_btds144a_dfi_v3_1.yield.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.yield.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.yield, range, value, "Yield: Not Applicable")
    item:add_proto_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.not_a_number, "Yield is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_trace_btds144a_dfi_v3_1.yield.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.yield, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Yield Direction: Indicates the yield direction for the subsequent Yield field

finra_trace_btds144a_dfi_v3_1.yield_direction = {}

-- Size: Yield Direction
finra_trace_btds144a_dfi_v3_1.yield_direction.size = 1

-- Parse: Yield Direction
finra_trace_btds144a_dfi_v3_1.yield_direction.parse = TvbRange.string

-- Display: Yield Direction
finra_trace_btds144a_dfi_v3_1.yield_direction.display = function(value)
  if value == "-" then
    return "Yield Direction: Negative Yield (-)"
  end
  if value == " " then
    return "Yield Direction: Positive Or Zero Yield (<whitespace>)"
  end

  return "Yield Direction: Unknown("..value..")"
end

-- Dissect: Yield Direction
finra_trace_btds144a_dfi_v3_1.yield_direction.dissect = function(buffer, offset, packet, parent)
  local length = finra_trace_btds144a_dfi_v3_1.yield_direction.size
  local range = buffer(offset, length)
  local value = finra_trace_btds144a_dfi_v3_1.yield_direction.parse(range)
  local display = finra_trace_btds144a_dfi_v3_1.yield_direction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.yield_direction, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Finra Trace Btds144A Dfi 3.1
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Datetime

finra_trace_btds144a_dfi_v3_1.datetime = {}

-- Size: Datetime
finra_trace_btds144a_dfi_v3_1.datetime.size =
  finra_trace_btds144a_dfi_v3_1.year.size + 
  finra_trace_btds144a_dfi_v3_1.month.size + 
  finra_trace_btds144a_dfi_v3_1.day.size + 
  finra_trace_btds144a_dfi_v3_1.hour.size + 
  finra_trace_btds144a_dfi_v3_1.minute.size + 
  finra_trace_btds144a_dfi_v3_1.second.size

-- Display: Datetime
finra_trace_btds144a_dfi_v3_1.datetime.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Datetime
finra_trace_btds144a_dfi_v3_1.datetime.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Year: Numeric
  index, year = finra_trace_btds144a_dfi_v3_1.year.dissect(buffer, index, packet, parent)

  -- Month: Numeric
  index, month = finra_trace_btds144a_dfi_v3_1.month.dissect(buffer, index, packet, parent)

  -- Day: Numeric
  index, day = finra_trace_btds144a_dfi_v3_1.day.dissect(buffer, index, packet, parent)

  -- Hour: Numeric
  index, hour = finra_trace_btds144a_dfi_v3_1.hour.dissect(buffer, index, packet, parent)

  -- Minute: Numeric
  index, minute = finra_trace_btds144a_dfi_v3_1.minute.dissect(buffer, index, packet, parent)

  -- Second: Numeric
  index, second = finra_trace_btds144a_dfi_v3_1.second.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Datetime
finra_trace_btds144a_dfi_v3_1.datetime.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.datetime, buffer(offset, 0))
    local index = finra_trace_btds144a_dfi_v3_1.datetime.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_trace_btds144a_dfi_v3_1.datetime.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_trace_btds144a_dfi_v3_1.datetime.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Message Header

finra_trace_btds144a_dfi_v3_1.message_header = {}

-- Size: Message Header
finra_trace_btds144a_dfi_v3_1.message_header.size =
  finra_trace_btds144a_dfi_v3_1.trade_identifier.size + 
  finra_trace_btds144a_dfi_v3_1.market_center_originator_id.size + 
  finra_trace_btds144a_dfi_v3_1.datetime.size

-- Display: Message Header
finra_trace_btds144a_dfi_v3_1.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
finra_trace_btds144a_dfi_v3_1.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Trade Identifier: Numeric
  index, trade_identifier = finra_trace_btds144a_dfi_v3_1.trade_identifier.dissect(buffer, index, packet, parent)

  -- Market Center Originator Id: Alphabetic
  index, market_center_originator_id = finra_trace_btds144a_dfi_v3_1.market_center_originator_id.dissect(buffer, index, packet, parent)

  -- Datetime: Struct of 6 fields
  index, datetime = finra_trace_btds144a_dfi_v3_1.datetime.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
finra_trace_btds144a_dfi_v3_1.message_header.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.message_header, buffer(offset, 0))
    local index = finra_trace_btds144a_dfi_v3_1.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_trace_btds144a_dfi_v3_1.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_trace_btds144a_dfi_v3_1.message_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- End Of Transmissions Message: Signifies that no further transmissions will be sent for the day

finra_trace_btds144a_dfi_v3_1.end_of_transmissions_message = {}

-- Size: End Of Transmissions Message
finra_trace_btds144a_dfi_v3_1.end_of_transmissions_message.size =
  finra_trace_btds144a_dfi_v3_1.message_header.size

-- Display: End Of Transmissions Message
finra_trace_btds144a_dfi_v3_1.end_of_transmissions_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Transmissions Message
finra_trace_btds144a_dfi_v3_1.end_of_transmissions_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Header: Struct of 3 fields
  index, message_header = finra_trace_btds144a_dfi_v3_1.message_header.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Transmissions Message
finra_trace_btds144a_dfi_v3_1.end_of_transmissions_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.end_of_transmissions_message, buffer(offset, 0))
    local index = finra_trace_btds144a_dfi_v3_1.end_of_transmissions_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_trace_btds144a_dfi_v3_1.end_of_transmissions_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_trace_btds144a_dfi_v3_1.end_of_transmissions_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- End Of Trade Reporting Message: Signifies the end of the trade reporting session

finra_trace_btds144a_dfi_v3_1.end_of_trade_reporting_message = {}

-- Size: End Of Trade Reporting Message
finra_trace_btds144a_dfi_v3_1.end_of_trade_reporting_message.size =
  finra_trace_btds144a_dfi_v3_1.message_header.size

-- Display: End Of Trade Reporting Message
finra_trace_btds144a_dfi_v3_1.end_of_trade_reporting_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Trade Reporting Message
finra_trace_btds144a_dfi_v3_1.end_of_trade_reporting_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Header: Struct of 3 fields
  index, message_header = finra_trace_btds144a_dfi_v3_1.message_header.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Trade Reporting Message
finra_trace_btds144a_dfi_v3_1.end_of_trade_reporting_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.end_of_trade_reporting_message, buffer(offset, 0))
    local index = finra_trace_btds144a_dfi_v3_1.end_of_trade_reporting_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_trace_btds144a_dfi_v3_1.end_of_trade_reporting_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_trace_btds144a_dfi_v3_1.end_of_trade_reporting_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Market Session Close Message: Signifies the closing of the market session

finra_trace_btds144a_dfi_v3_1.market_session_close_message = {}

-- Size: Market Session Close Message
finra_trace_btds144a_dfi_v3_1.market_session_close_message.size =
  finra_trace_btds144a_dfi_v3_1.message_header.size

-- Display: Market Session Close Message
finra_trace_btds144a_dfi_v3_1.market_session_close_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Session Close Message
finra_trace_btds144a_dfi_v3_1.market_session_close_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Header: Struct of 3 fields
  index, message_header = finra_trace_btds144a_dfi_v3_1.message_header.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Session Close Message
finra_trace_btds144a_dfi_v3_1.market_session_close_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.market_session_close_message, buffer(offset, 0))
    local index = finra_trace_btds144a_dfi_v3_1.market_session_close_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_trace_btds144a_dfi_v3_1.market_session_close_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_trace_btds144a_dfi_v3_1.market_session_close_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Market Session Open Message: Signifies the opening of the market session

finra_trace_btds144a_dfi_v3_1.market_session_open_message = {}

-- Size: Market Session Open Message
finra_trace_btds144a_dfi_v3_1.market_session_open_message.size =
  finra_trace_btds144a_dfi_v3_1.message_header.size

-- Display: Market Session Open Message
finra_trace_btds144a_dfi_v3_1.market_session_open_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Session Open Message
finra_trace_btds144a_dfi_v3_1.market_session_open_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Header: Struct of 3 fields
  index, message_header = finra_trace_btds144a_dfi_v3_1.message_header.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Session Open Message
finra_trace_btds144a_dfi_v3_1.market_session_open_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.market_session_open_message, buffer(offset, 0))
    local index = finra_trace_btds144a_dfi_v3_1.market_session_open_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_trace_btds144a_dfi_v3_1.market_session_open_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_trace_btds144a_dfi_v3_1.market_session_open_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- End Of Day Message: Signifies the end of each operational cycle

finra_trace_btds144a_dfi_v3_1.end_of_day_message = {}

-- Size: End Of Day Message
finra_trace_btds144a_dfi_v3_1.end_of_day_message.size =
  finra_trace_btds144a_dfi_v3_1.message_header.size

-- Display: End Of Day Message
finra_trace_btds144a_dfi_v3_1.end_of_day_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Day Message
finra_trace_btds144a_dfi_v3_1.end_of_day_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Header: Struct of 3 fields
  index, message_header = finra_trace_btds144a_dfi_v3_1.message_header.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Day Message
finra_trace_btds144a_dfi_v3_1.end_of_day_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.end_of_day_message, buffer(offset, 0))
    local index = finra_trace_btds144a_dfi_v3_1.end_of_day_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_trace_btds144a_dfi_v3_1.end_of_day_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_trace_btds144a_dfi_v3_1.end_of_day_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Start Of Day Message: Signifies the beginning of each operational cycle

finra_trace_btds144a_dfi_v3_1.start_of_day_message = {}

-- Size: Start Of Day Message
finra_trace_btds144a_dfi_v3_1.start_of_day_message.size =
  finra_trace_btds144a_dfi_v3_1.message_header.size

-- Display: Start Of Day Message
finra_trace_btds144a_dfi_v3_1.start_of_day_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Start Of Day Message
finra_trace_btds144a_dfi_v3_1.start_of_day_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Header: Struct of 3 fields
  index, message_header = finra_trace_btds144a_dfi_v3_1.message_header.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Start Of Day Message
finra_trace_btds144a_dfi_v3_1.start_of_day_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.start_of_day_message, buffer(offset, 0))
    local index = finra_trace_btds144a_dfi_v3_1.start_of_day_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_trace_btds144a_dfi_v3_1.start_of_day_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_trace_btds144a_dfi_v3_1.start_of_day_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Control Message Payload: Branch

finra_trace_btds144a_dfi_v3_1.control_message_payload = {}

-- Dispatch: Control Message Payload
finra_trace_btds144a_dfi_v3_1.control_message_payload.dispatch = {
  ["I"] = finra_trace_btds144a_dfi_v3_1.start_of_day_message.dissect,
  ["J"] = finra_trace_btds144a_dfi_v3_1.end_of_day_message.dissect,
  ["O"] = finra_trace_btds144a_dfi_v3_1.market_session_open_message.dissect,
  ["C"] = finra_trace_btds144a_dfi_v3_1.market_session_close_message.dissect,
  ["X"] = finra_trace_btds144a_dfi_v3_1.end_of_trade_reporting_message.dissect,
  ["Z"] = finra_trace_btds144a_dfi_v3_1.end_of_transmissions_message.dissect,
}

-- Dissect: Control Message Payload
finra_trace_btds144a_dfi_v3_1.control_message_payload.dissect = function(buffer, offset, packet, parent, control_message_type)
  local dissect = finra_trace_btds144a_dfi_v3_1.control_message_payload.dispatch[control_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Control Message: Control Messages Header

finra_trace_btds144a_dfi_v3_1.control_message = {}

-- Calculate size of: Control Message
finra_trace_btds144a_dfi_v3_1.control_message.size = function(buffer, offset)
  local index = 0

  index = index + finra_trace_btds144a_dfi_v3_1.control_message_type.size

  -- Calculate runtime size of Control Message Payload field
  local control_message_payload_offset = offset + index
  local control_message_payload_type = buffer(control_message_payload_offset - 1, 1):string()
  index = index + finra_trace_btds144a_dfi_v3_1.control_message_payload.size(buffer, control_message_payload_offset, control_message_payload_type)

  return index
end

-- Display: Control Message
finra_trace_btds144a_dfi_v3_1.control_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Control Message
finra_trace_btds144a_dfi_v3_1.control_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Control Message Type: 1 Byte Ascii String Enum with 6 values
  index, control_message_type = finra_trace_btds144a_dfi_v3_1.control_message_type.dissect(buffer, index, packet, parent)

  -- Control Message Payload: Runtime Type with 6 branches
  index = finra_trace_btds144a_dfi_v3_1.control_message_payload.dissect(buffer, index, packet, parent, control_message_type)

  return index
end

-- Dissect: Control Message
finra_trace_btds144a_dfi_v3_1.control_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.control_message, buffer(offset, 0))
    local index = finra_trace_btds144a_dfi_v3_1.control_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_trace_btds144a_dfi_v3_1.control_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_trace_btds144a_dfi_v3_1.control_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Market Sentiment Information

finra_trace_btds144a_dfi_v3_1.market_sentiment_information = {}

-- Size: Market Sentiment Information
finra_trace_btds144a_dfi_v3_1.market_sentiment_information.size =
  finra_trace_btds144a_dfi_v3_1.total_number_of_transactions_all_securities.size + 
  finra_trace_btds144a_dfi_v3_1.total_securities_traded_all_securities.size + 
  finra_trace_btds144a_dfi_v3_1.total_volume_all_securities.size + 
  finra_trace_btds144a_dfi_v3_1.total_number_of_transactions_customer_buy.size + 
  finra_trace_btds144a_dfi_v3_1.total_securities_traded_customer_buy.size + 
  finra_trace_btds144a_dfi_v3_1.total_volume_customer_buy.size + 
  finra_trace_btds144a_dfi_v3_1.total_number_of_transactions_customer_sell.size + 
  finra_trace_btds144a_dfi_v3_1.total_securities_traded_customer_sell.size + 
  finra_trace_btds144a_dfi_v3_1.total_volume_customer_sell.size + 
  finra_trace_btds144a_dfi_v3_1.total_number_of_transactions_affiliate_buy.size + 
  finra_trace_btds144a_dfi_v3_1.total_securities_traded_affiliate_buy.size + 
  finra_trace_btds144a_dfi_v3_1.total_volume_affiliate_buy.size + 
  finra_trace_btds144a_dfi_v3_1.total_number_of_transactions_affiliate_sell.size + 
  finra_trace_btds144a_dfi_v3_1.total_securities_traded_affiliate_sell.size + 
  finra_trace_btds144a_dfi_v3_1.total_volume_affiliate_sell.size + 
  finra_trace_btds144a_dfi_v3_1.total_number_of_transactions_inter_dealer.size + 
  finra_trace_btds144a_dfi_v3_1.total_securities_traded_inter_dealer.size + 
  finra_trace_btds144a_dfi_v3_1.total_volume_inter_dealer.size

-- Display: Market Sentiment Information
finra_trace_btds144a_dfi_v3_1.market_sentiment_information.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Sentiment Information
finra_trace_btds144a_dfi_v3_1.market_sentiment_information.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Total Number Of Transactions All Securities: Numeric
  index, total_number_of_transactions_all_securities = finra_trace_btds144a_dfi_v3_1.total_number_of_transactions_all_securities.dissect(buffer, index, packet, parent)

  -- Total Securities Traded All Securities: Numeric
  index, total_securities_traded_all_securities = finra_trace_btds144a_dfi_v3_1.total_securities_traded_all_securities.dissect(buffer, index, packet, parent)

  -- Total Volume All Securities: Numeric
  index, total_volume_all_securities = finra_trace_btds144a_dfi_v3_1.total_volume_all_securities.dissect(buffer, index, packet, parent)

  -- Total Number Of Transactions Customer Buy: Numeric
  index, total_number_of_transactions_customer_buy = finra_trace_btds144a_dfi_v3_1.total_number_of_transactions_customer_buy.dissect(buffer, index, packet, parent)

  -- Total Securities Traded Customer Buy: Numeric
  index, total_securities_traded_customer_buy = finra_trace_btds144a_dfi_v3_1.total_securities_traded_customer_buy.dissect(buffer, index, packet, parent)

  -- Total Volume Customer Buy: Numeric
  index, total_volume_customer_buy = finra_trace_btds144a_dfi_v3_1.total_volume_customer_buy.dissect(buffer, index, packet, parent)

  -- Total Number Of Transactions Customer Sell: Numeric
  index, total_number_of_transactions_customer_sell = finra_trace_btds144a_dfi_v3_1.total_number_of_transactions_customer_sell.dissect(buffer, index, packet, parent)

  -- Total Securities Traded Customer Sell: Numeric
  index, total_securities_traded_customer_sell = finra_trace_btds144a_dfi_v3_1.total_securities_traded_customer_sell.dissect(buffer, index, packet, parent)

  -- Total Volume Customer Sell: Numeric
  index, total_volume_customer_sell = finra_trace_btds144a_dfi_v3_1.total_volume_customer_sell.dissect(buffer, index, packet, parent)

  -- Total Number Of Transactions Affiliate Buy: Numeric
  index, total_number_of_transactions_affiliate_buy = finra_trace_btds144a_dfi_v3_1.total_number_of_transactions_affiliate_buy.dissect(buffer, index, packet, parent)

  -- Total Securities Traded Affiliate Buy: Numeric
  index, total_securities_traded_affiliate_buy = finra_trace_btds144a_dfi_v3_1.total_securities_traded_affiliate_buy.dissect(buffer, index, packet, parent)

  -- Total Volume Affiliate Buy: Numeric
  index, total_volume_affiliate_buy = finra_trace_btds144a_dfi_v3_1.total_volume_affiliate_buy.dissect(buffer, index, packet, parent)

  -- Total Number Of Transactions Affiliate Sell: Numeric
  index, total_number_of_transactions_affiliate_sell = finra_trace_btds144a_dfi_v3_1.total_number_of_transactions_affiliate_sell.dissect(buffer, index, packet, parent)

  -- Total Securities Traded Affiliate Sell: Numeric
  index, total_securities_traded_affiliate_sell = finra_trace_btds144a_dfi_v3_1.total_securities_traded_affiliate_sell.dissect(buffer, index, packet, parent)

  -- Total Volume Affiliate Sell: Numeric
  index, total_volume_affiliate_sell = finra_trace_btds144a_dfi_v3_1.total_volume_affiliate_sell.dissect(buffer, index, packet, parent)

  -- Total Number Of Transactions Inter Dealer: Numeric
  index, total_number_of_transactions_inter_dealer = finra_trace_btds144a_dfi_v3_1.total_number_of_transactions_inter_dealer.dissect(buffer, index, packet, parent)

  -- Total Securities Traded Inter Dealer: Numeric
  index, total_securities_traded_inter_dealer = finra_trace_btds144a_dfi_v3_1.total_securities_traded_inter_dealer.dissect(buffer, index, packet, parent)

  -- Total Volume Inter Dealer: Numeric
  index, total_volume_inter_dealer = finra_trace_btds144a_dfi_v3_1.total_volume_inter_dealer.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Sentiment Information
finra_trace_btds144a_dfi_v3_1.market_sentiment_information.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.market_sentiment_information, buffer(offset, 0))
    local index = finra_trace_btds144a_dfi_v3_1.market_sentiment_information.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_trace_btds144a_dfi_v3_1.market_sentiment_information.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_trace_btds144a_dfi_v3_1.market_sentiment_information.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Market Sentiment Equity Linked Notes Message: End of day market sentiment aggregate data for
-- equity linked notes

finra_trace_btds144a_dfi_v3_1.market_sentiment_equity_linked_notes_message = {}

-- Size: Market Sentiment Equity Linked Notes Message
finra_trace_btds144a_dfi_v3_1.market_sentiment_equity_linked_notes_message.size =
  finra_trace_btds144a_dfi_v3_1.message_header.size + 
  finra_trace_btds144a_dfi_v3_1.market_sentiment_information.size

-- Display: Market Sentiment Equity Linked Notes Message
finra_trace_btds144a_dfi_v3_1.market_sentiment_equity_linked_notes_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Sentiment Equity Linked Notes Message
finra_trace_btds144a_dfi_v3_1.market_sentiment_equity_linked_notes_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Header: Struct of 3 fields
  index, message_header = finra_trace_btds144a_dfi_v3_1.message_header.dissect(buffer, index, packet, parent)

  -- Market Sentiment Information: Struct of 18 fields
  index, market_sentiment_information = finra_trace_btds144a_dfi_v3_1.market_sentiment_information.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Sentiment Equity Linked Notes Message
finra_trace_btds144a_dfi_v3_1.market_sentiment_equity_linked_notes_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.market_sentiment_equity_linked_notes_message, buffer(offset, 0))
    local index = finra_trace_btds144a_dfi_v3_1.market_sentiment_equity_linked_notes_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_trace_btds144a_dfi_v3_1.market_sentiment_equity_linked_notes_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_trace_btds144a_dfi_v3_1.market_sentiment_equity_linked_notes_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Market Sentiment Church Bonds Message: End of day market sentiment aggregate data for church
-- bonds

finra_trace_btds144a_dfi_v3_1.market_sentiment_church_bonds_message = {}

-- Size: Market Sentiment Church Bonds Message
finra_trace_btds144a_dfi_v3_1.market_sentiment_church_bonds_message.size =
  finra_trace_btds144a_dfi_v3_1.message_header.size + 
  finra_trace_btds144a_dfi_v3_1.market_sentiment_information.size

-- Display: Market Sentiment Church Bonds Message
finra_trace_btds144a_dfi_v3_1.market_sentiment_church_bonds_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Sentiment Church Bonds Message
finra_trace_btds144a_dfi_v3_1.market_sentiment_church_bonds_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Header: Struct of 3 fields
  index, message_header = finra_trace_btds144a_dfi_v3_1.message_header.dissect(buffer, index, packet, parent)

  -- Market Sentiment Information: Struct of 18 fields
  index, market_sentiment_information = finra_trace_btds144a_dfi_v3_1.market_sentiment_information.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Sentiment Church Bonds Message
finra_trace_btds144a_dfi_v3_1.market_sentiment_church_bonds_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.market_sentiment_church_bonds_message, buffer(offset, 0))
    local index = finra_trace_btds144a_dfi_v3_1.market_sentiment_church_bonds_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_trace_btds144a_dfi_v3_1.market_sentiment_church_bonds_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_trace_btds144a_dfi_v3_1.market_sentiment_church_bonds_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Market Sentiment Convertible Bonds Message: End of day market sentiment aggregate data for
-- convertible bonds

finra_trace_btds144a_dfi_v3_1.market_sentiment_convertible_bonds_message = {}

-- Size: Market Sentiment Convertible Bonds Message
finra_trace_btds144a_dfi_v3_1.market_sentiment_convertible_bonds_message.size =
  finra_trace_btds144a_dfi_v3_1.message_header.size + 
  finra_trace_btds144a_dfi_v3_1.market_sentiment_information.size

-- Display: Market Sentiment Convertible Bonds Message
finra_trace_btds144a_dfi_v3_1.market_sentiment_convertible_bonds_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Sentiment Convertible Bonds Message
finra_trace_btds144a_dfi_v3_1.market_sentiment_convertible_bonds_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Header: Struct of 3 fields
  index, message_header = finra_trace_btds144a_dfi_v3_1.message_header.dissect(buffer, index, packet, parent)

  -- Market Sentiment Information: Struct of 18 fields
  index, market_sentiment_information = finra_trace_btds144a_dfi_v3_1.market_sentiment_information.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Sentiment Convertible Bonds Message
finra_trace_btds144a_dfi_v3_1.market_sentiment_convertible_bonds_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.market_sentiment_convertible_bonds_message, buffer(offset, 0))
    local index = finra_trace_btds144a_dfi_v3_1.market_sentiment_convertible_bonds_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_trace_btds144a_dfi_v3_1.market_sentiment_convertible_bonds_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_trace_btds144a_dfi_v3_1.market_sentiment_convertible_bonds_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Market Sentiment High Yield Message: End of day market sentiment aggregate data for high yield
-- bonds

finra_trace_btds144a_dfi_v3_1.market_sentiment_high_yield_message = {}

-- Size: Market Sentiment High Yield Message
finra_trace_btds144a_dfi_v3_1.market_sentiment_high_yield_message.size =
  finra_trace_btds144a_dfi_v3_1.message_header.size + 
  finra_trace_btds144a_dfi_v3_1.market_sentiment_information.size

-- Display: Market Sentiment High Yield Message
finra_trace_btds144a_dfi_v3_1.market_sentiment_high_yield_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Sentiment High Yield Message
finra_trace_btds144a_dfi_v3_1.market_sentiment_high_yield_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Header: Struct of 3 fields
  index, message_header = finra_trace_btds144a_dfi_v3_1.message_header.dissect(buffer, index, packet, parent)

  -- Market Sentiment Information: Struct of 18 fields
  index, market_sentiment_information = finra_trace_btds144a_dfi_v3_1.market_sentiment_information.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Sentiment High Yield Message
finra_trace_btds144a_dfi_v3_1.market_sentiment_high_yield_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.market_sentiment_high_yield_message, buffer(offset, 0))
    local index = finra_trace_btds144a_dfi_v3_1.market_sentiment_high_yield_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_trace_btds144a_dfi_v3_1.market_sentiment_high_yield_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_trace_btds144a_dfi_v3_1.market_sentiment_high_yield_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Market Sentiment Investment Grade Message: End of day market sentiment aggregate data for
-- investment grade bonds

finra_trace_btds144a_dfi_v3_1.market_sentiment_investment_grade_message = {}

-- Size: Market Sentiment Investment Grade Message
finra_trace_btds144a_dfi_v3_1.market_sentiment_investment_grade_message.size =
  finra_trace_btds144a_dfi_v3_1.message_header.size + 
  finra_trace_btds144a_dfi_v3_1.market_sentiment_information.size

-- Display: Market Sentiment Investment Grade Message
finra_trace_btds144a_dfi_v3_1.market_sentiment_investment_grade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Sentiment Investment Grade Message
finra_trace_btds144a_dfi_v3_1.market_sentiment_investment_grade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Header: Struct of 3 fields
  index, message_header = finra_trace_btds144a_dfi_v3_1.message_header.dissect(buffer, index, packet, parent)

  -- Market Sentiment Information: Struct of 18 fields
  index, market_sentiment_information = finra_trace_btds144a_dfi_v3_1.market_sentiment_information.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Sentiment Investment Grade Message
finra_trace_btds144a_dfi_v3_1.market_sentiment_investment_grade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.market_sentiment_investment_grade_message, buffer(offset, 0))
    local index = finra_trace_btds144a_dfi_v3_1.market_sentiment_investment_grade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_trace_btds144a_dfi_v3_1.market_sentiment_investment_grade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_trace_btds144a_dfi_v3_1.market_sentiment_investment_grade_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Market Sentiment All Securities Message: End of day market sentiment aggregate data for all
-- securities

finra_trace_btds144a_dfi_v3_1.market_sentiment_all_securities_message = {}

-- Size: Market Sentiment All Securities Message
finra_trace_btds144a_dfi_v3_1.market_sentiment_all_securities_message.size =
  finra_trace_btds144a_dfi_v3_1.message_header.size + 
  finra_trace_btds144a_dfi_v3_1.market_sentiment_information.size

-- Display: Market Sentiment All Securities Message
finra_trace_btds144a_dfi_v3_1.market_sentiment_all_securities_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Sentiment All Securities Message
finra_trace_btds144a_dfi_v3_1.market_sentiment_all_securities_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Header: Struct of 3 fields
  index, message_header = finra_trace_btds144a_dfi_v3_1.message_header.dissect(buffer, index, packet, parent)

  -- Market Sentiment Information: Struct of 18 fields
  index, market_sentiment_information = finra_trace_btds144a_dfi_v3_1.market_sentiment_information.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Sentiment All Securities Message
finra_trace_btds144a_dfi_v3_1.market_sentiment_all_securities_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.market_sentiment_all_securities_message, buffer(offset, 0))
    local index = finra_trace_btds144a_dfi_v3_1.market_sentiment_all_securities_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_trace_btds144a_dfi_v3_1.market_sentiment_all_securities_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_trace_btds144a_dfi_v3_1.market_sentiment_all_securities_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Market Breadth Information

finra_trace_btds144a_dfi_v3_1.market_breadth_information = {}

-- Size: Market Breadth Information
finra_trace_btds144a_dfi_v3_1.market_breadth_information.size =
  finra_trace_btds144a_dfi_v3_1.total_securities_traded_all_securities.size + 
  finra_trace_btds144a_dfi_v3_1.total_securities_traded_investment_grade.size + 
  finra_trace_btds144a_dfi_v3_1.total_securities_traded_high_yield.size + 
  finra_trace_btds144a_dfi_v3_1.total_securities_traded_convertibles.size + 
  finra_trace_btds144a_dfi_v3_1.advances_all_securities.size + 
  finra_trace_btds144a_dfi_v3_1.advances_investment_grade.size + 
  finra_trace_btds144a_dfi_v3_1.advances_high_yield.size + 
  finra_trace_btds144a_dfi_v3_1.advances_convertibles.size + 
  finra_trace_btds144a_dfi_v3_1.declines_all_securities.size + 
  finra_trace_btds144a_dfi_v3_1.declines_investment_grade.size + 
  finra_trace_btds144a_dfi_v3_1.declines_high_yield.size + 
  finra_trace_btds144a_dfi_v3_1.declines_convertibles.size + 
  finra_trace_btds144a_dfi_v3_1.unchanged_all_securities.size + 
  finra_trace_btds144a_dfi_v3_1.unchanged_investment_grade.size + 
  finra_trace_btds144a_dfi_v3_1.unchanged_high_yield.size + 
  finra_trace_btds144a_dfi_v3_1.unchanged_convertibles.size + 
  finra_trace_btds144a_dfi_v3_1.fifty_two_week_high_all_securities.size + 
  finra_trace_btds144a_dfi_v3_1.fifty_two_week_high_investment_grade.size + 
  finra_trace_btds144a_dfi_v3_1.fifty_two_week_high_high_yield.size + 
  finra_trace_btds144a_dfi_v3_1.fifty_two_week_high_convertibles.size + 
  finra_trace_btds144a_dfi_v3_1.fifty_two_week_low_all_securities.size + 
  finra_trace_btds144a_dfi_v3_1.fifty_two_week_low_investment_grade.size + 
  finra_trace_btds144a_dfi_v3_1.fifty_two_week_low_high_yield.size + 
  finra_trace_btds144a_dfi_v3_1.fifty_two_week_low_convertibles.size + 
  finra_trace_btds144a_dfi_v3_1.total_volume_all_securities.size + 
  finra_trace_btds144a_dfi_v3_1.total_volume_investment_grade.size + 
  finra_trace_btds144a_dfi_v3_1.total_volume_high_yield.size + 
  finra_trace_btds144a_dfi_v3_1.total_volume_convertibles.size

-- Display: Market Breadth Information
finra_trace_btds144a_dfi_v3_1.market_breadth_information.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Breadth Information
finra_trace_btds144a_dfi_v3_1.market_breadth_information.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Total Securities Traded All Securities: Numeric
  index, total_securities_traded_all_securities = finra_trace_btds144a_dfi_v3_1.total_securities_traded_all_securities.dissect(buffer, index, packet, parent)

  -- Total Securities Traded Investment Grade: Numeric
  index, total_securities_traded_investment_grade = finra_trace_btds144a_dfi_v3_1.total_securities_traded_investment_grade.dissect(buffer, index, packet, parent)

  -- Total Securities Traded High Yield: Numeric
  index, total_securities_traded_high_yield = finra_trace_btds144a_dfi_v3_1.total_securities_traded_high_yield.dissect(buffer, index, packet, parent)

  -- Total Securities Traded Convertibles: Numeric
  index, total_securities_traded_convertibles = finra_trace_btds144a_dfi_v3_1.total_securities_traded_convertibles.dissect(buffer, index, packet, parent)

  -- Advances All Securities: Numeric
  index, advances_all_securities = finra_trace_btds144a_dfi_v3_1.advances_all_securities.dissect(buffer, index, packet, parent)

  -- Advances Investment Grade: Numeric
  index, advances_investment_grade = finra_trace_btds144a_dfi_v3_1.advances_investment_grade.dissect(buffer, index, packet, parent)

  -- Advances High Yield: Numeric
  index, advances_high_yield = finra_trace_btds144a_dfi_v3_1.advances_high_yield.dissect(buffer, index, packet, parent)

  -- Advances Convertibles: Numeric
  index, advances_convertibles = finra_trace_btds144a_dfi_v3_1.advances_convertibles.dissect(buffer, index, packet, parent)

  -- Declines All Securities: Numeric
  index, declines_all_securities = finra_trace_btds144a_dfi_v3_1.declines_all_securities.dissect(buffer, index, packet, parent)

  -- Declines Investment Grade: Numeric
  index, declines_investment_grade = finra_trace_btds144a_dfi_v3_1.declines_investment_grade.dissect(buffer, index, packet, parent)

  -- Declines High Yield: Numeric
  index, declines_high_yield = finra_trace_btds144a_dfi_v3_1.declines_high_yield.dissect(buffer, index, packet, parent)

  -- Declines Convertibles: Numeric
  index, declines_convertibles = finra_trace_btds144a_dfi_v3_1.declines_convertibles.dissect(buffer, index, packet, parent)

  -- Unchanged All Securities: Numeric
  index, unchanged_all_securities = finra_trace_btds144a_dfi_v3_1.unchanged_all_securities.dissect(buffer, index, packet, parent)

  -- Unchanged Investment Grade: Numeric
  index, unchanged_investment_grade = finra_trace_btds144a_dfi_v3_1.unchanged_investment_grade.dissect(buffer, index, packet, parent)

  -- Unchanged High Yield: Numeric
  index, unchanged_high_yield = finra_trace_btds144a_dfi_v3_1.unchanged_high_yield.dissect(buffer, index, packet, parent)

  -- Unchanged Convertibles: Numeric
  index, unchanged_convertibles = finra_trace_btds144a_dfi_v3_1.unchanged_convertibles.dissect(buffer, index, packet, parent)

  -- Fifty Two Week High All Securities: Numeric
  index, fifty_two_week_high_all_securities = finra_trace_btds144a_dfi_v3_1.fifty_two_week_high_all_securities.dissect(buffer, index, packet, parent)

  -- Fifty Two Week High Investment Grade: Numeric
  index, fifty_two_week_high_investment_grade = finra_trace_btds144a_dfi_v3_1.fifty_two_week_high_investment_grade.dissect(buffer, index, packet, parent)

  -- Fifty Two Week High High Yield: Numeric
  index, fifty_two_week_high_high_yield = finra_trace_btds144a_dfi_v3_1.fifty_two_week_high_high_yield.dissect(buffer, index, packet, parent)

  -- Fifty Two Week High Convertibles: Numeric
  index, fifty_two_week_high_convertibles = finra_trace_btds144a_dfi_v3_1.fifty_two_week_high_convertibles.dissect(buffer, index, packet, parent)

  -- Fifty Two Week Low All Securities: Numeric
  index, fifty_two_week_low_all_securities = finra_trace_btds144a_dfi_v3_1.fifty_two_week_low_all_securities.dissect(buffer, index, packet, parent)

  -- Fifty Two Week Low Investment Grade: Numeric
  index, fifty_two_week_low_investment_grade = finra_trace_btds144a_dfi_v3_1.fifty_two_week_low_investment_grade.dissect(buffer, index, packet, parent)

  -- Fifty Two Week Low High Yield: Numeric
  index, fifty_two_week_low_high_yield = finra_trace_btds144a_dfi_v3_1.fifty_two_week_low_high_yield.dissect(buffer, index, packet, parent)

  -- Fifty Two Week Low Convertibles: Numeric
  index, fifty_two_week_low_convertibles = finra_trace_btds144a_dfi_v3_1.fifty_two_week_low_convertibles.dissect(buffer, index, packet, parent)

  -- Total Volume All Securities: Numeric
  index, total_volume_all_securities = finra_trace_btds144a_dfi_v3_1.total_volume_all_securities.dissect(buffer, index, packet, parent)

  -- Total Volume Investment Grade: Numeric
  index, total_volume_investment_grade = finra_trace_btds144a_dfi_v3_1.total_volume_investment_grade.dissect(buffer, index, packet, parent)

  -- Total Volume High Yield: Numeric
  index, total_volume_high_yield = finra_trace_btds144a_dfi_v3_1.total_volume_high_yield.dissect(buffer, index, packet, parent)

  -- Total Volume Convertibles: Numeric
  index, total_volume_convertibles = finra_trace_btds144a_dfi_v3_1.total_volume_convertibles.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Breadth Information
finra_trace_btds144a_dfi_v3_1.market_breadth_information.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.market_breadth_information, buffer(offset, 0))
    local index = finra_trace_btds144a_dfi_v3_1.market_breadth_information.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_trace_btds144a_dfi_v3_1.market_breadth_information.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_trace_btds144a_dfi_v3_1.market_breadth_information.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Market Breadth Message: End of day market breadth aggregate data for Trace eligible publicly
-- traded securities

finra_trace_btds144a_dfi_v3_1.market_breadth_message = {}

-- Size: Market Breadth Message
finra_trace_btds144a_dfi_v3_1.market_breadth_message.size =
  finra_trace_btds144a_dfi_v3_1.message_header.size + 
  finra_trace_btds144a_dfi_v3_1.market_breadth_information.size

-- Display: Market Breadth Message
finra_trace_btds144a_dfi_v3_1.market_breadth_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Breadth Message
finra_trace_btds144a_dfi_v3_1.market_breadth_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Header: Struct of 3 fields
  index, message_header = finra_trace_btds144a_dfi_v3_1.message_header.dissect(buffer, index, packet, parent)

  -- Market Breadth Information: Struct of 28 fields
  index, market_breadth_information = finra_trace_btds144a_dfi_v3_1.market_breadth_information.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Breadth Message
finra_trace_btds144a_dfi_v3_1.market_breadth_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.market_breadth_message, buffer(offset, 0))
    local index = finra_trace_btds144a_dfi_v3_1.market_breadth_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_trace_btds144a_dfi_v3_1.market_breadth_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_trace_btds144a_dfi_v3_1.market_breadth_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- General Administrative Message: Free-form text message format to relay general administrative
-- information

finra_trace_btds144a_dfi_v3_1.general_administrative_message = {}

-- Calculate size of: General Administrative Message
finra_trace_btds144a_dfi_v3_1.general_administrative_message.size = function(buffer, offset)
  local index = 0

  index = index + finra_trace_btds144a_dfi_v3_1.message_header.size

  -- Parse runtime size of: Text
  local length = buffer(offset + index - 26, 2):uint()
  index = index + length - 24

  return index
end

-- Display: General Administrative Message
finra_trace_btds144a_dfi_v3_1.general_administrative_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: General Administrative Message
finra_trace_btds144a_dfi_v3_1.general_administrative_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Header: Struct of 3 fields
  index, message_header = finra_trace_btds144a_dfi_v3_1.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Length
  local length = buffer(offset - 4, 2):uint()

  -- Runtime Size Of: Text
  local size_of_text = length - 24

  -- Text: 0 Byte Ascii String
  index, text = finra_trace_btds144a_dfi_v3_1.text.dissect(buffer, index, packet, parent, size_of_text)

  return index
end

-- Dissect: General Administrative Message
finra_trace_btds144a_dfi_v3_1.general_administrative_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.general_administrative_message, buffer(offset, 0))
    local index = finra_trace_btds144a_dfi_v3_1.general_administrative_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_trace_btds144a_dfi_v3_1.general_administrative_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_trace_btds144a_dfi_v3_1.general_administrative_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Action Datetime

finra_trace_btds144a_dfi_v3_1.action_datetime = {}

-- Size: Action Datetime
finra_trace_btds144a_dfi_v3_1.action_datetime.size =
  finra_trace_btds144a_dfi_v3_1.year.size + 
  finra_trace_btds144a_dfi_v3_1.month.size + 
  finra_trace_btds144a_dfi_v3_1.day.size + 
  finra_trace_btds144a_dfi_v3_1.hour.size + 
  finra_trace_btds144a_dfi_v3_1.minute.size + 
  finra_trace_btds144a_dfi_v3_1.second.size

-- Display: Action Datetime
finra_trace_btds144a_dfi_v3_1.action_datetime.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Action Datetime
finra_trace_btds144a_dfi_v3_1.action_datetime.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Year: Numeric
  index, year = finra_trace_btds144a_dfi_v3_1.year.dissect(buffer, index, packet, parent)

  -- Month: Numeric
  index, month = finra_trace_btds144a_dfi_v3_1.month.dissect(buffer, index, packet, parent)

  -- Day: Numeric
  index, day = finra_trace_btds144a_dfi_v3_1.day.dissect(buffer, index, packet, parent)

  -- Hour: Numeric
  index, hour = finra_trace_btds144a_dfi_v3_1.hour.dissect(buffer, index, packet, parent)

  -- Minute: Numeric
  index, minute = finra_trace_btds144a_dfi_v3_1.minute.dissect(buffer, index, packet, parent)

  -- Second: Numeric
  index, second = finra_trace_btds144a_dfi_v3_1.second.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Action Datetime
finra_trace_btds144a_dfi_v3_1.action_datetime.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.action_datetime, buffer(offset, 0))
    local index = finra_trace_btds144a_dfi_v3_1.action_datetime.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_trace_btds144a_dfi_v3_1.action_datetime.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_trace_btds144a_dfi_v3_1.action_datetime.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Label

finra_trace_btds144a_dfi_v3_1.label = {}

-- Size: Label
finra_trace_btds144a_dfi_v3_1.label.size =
  finra_trace_btds144a_dfi_v3_1.symbol.size + 
  finra_trace_btds144a_dfi_v3_1.cusip.size + 
  finra_trace_btds144a_dfi_v3_1.bsym.size + 
  finra_trace_btds144a_dfi_v3_1.sub_product_type.size

-- Display: Label
finra_trace_btds144a_dfi_v3_1.label.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Label
finra_trace_btds144a_dfi_v3_1.label.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol: Alphanumeric
  index, symbol = finra_trace_btds144a_dfi_v3_1.symbol.dissect(buffer, index, packet, parent)

  -- Cusip: Alphanumeric
  index, cusip = finra_trace_btds144a_dfi_v3_1.cusip.dissect(buffer, index, packet, parent)

  -- Bsym: Alphanumeric
  index, bsym = finra_trace_btds144a_dfi_v3_1.bsym.dissect(buffer, index, packet, parent)

  -- Sub Product Type: Alphanumeric
  index, sub_product_type = finra_trace_btds144a_dfi_v3_1.sub_product_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Label
finra_trace_btds144a_dfi_v3_1.label.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.label, buffer(offset, 0))
    local index = finra_trace_btds144a_dfi_v3_1.label.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_trace_btds144a_dfi_v3_1.label.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_trace_btds144a_dfi_v3_1.label.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trading Halt Message: Disseminated when a trading halt is instituted or removed for a 144A
-- security

finra_trace_btds144a_dfi_v3_1.trading_halt_message = {}

-- Size: Trading Halt Message
finra_trace_btds144a_dfi_v3_1.trading_halt_message.size =
  finra_trace_btds144a_dfi_v3_1.message_header.size + 
  finra_trace_btds144a_dfi_v3_1.label.size + 
  finra_trace_btds144a_dfi_v3_1.issuer.size + 
  finra_trace_btds144a_dfi_v3_1.action.size + 
  finra_trace_btds144a_dfi_v3_1.action_datetime.size + 
  finra_trace_btds144a_dfi_v3_1.halt_reason.size

-- Display: Trading Halt Message
finra_trace_btds144a_dfi_v3_1.trading_halt_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading Halt Message
finra_trace_btds144a_dfi_v3_1.trading_halt_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Header: Struct of 3 fields
  index, message_header = finra_trace_btds144a_dfi_v3_1.message_header.dissect(buffer, index, packet, parent)

  -- Label: Struct of 4 fields
  index, label = finra_trace_btds144a_dfi_v3_1.label.dissect(buffer, index, packet, parent)

  -- Issuer: Alphanumeric
  index, issuer = finra_trace_btds144a_dfi_v3_1.issuer.dissect(buffer, index, packet, parent)

  -- Action: Alphabetic
  index, action = finra_trace_btds144a_dfi_v3_1.action.dissect(buffer, index, packet, parent)

  -- Action Datetime: Struct of 6 fields
  index, action_datetime = finra_trace_btds144a_dfi_v3_1.action_datetime.dissect(buffer, index, packet, parent)

  -- Halt Reason: Alphanumeric
  index, halt_reason = finra_trace_btds144a_dfi_v3_1.halt_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trading Halt Message
finra_trace_btds144a_dfi_v3_1.trading_halt_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.trading_halt_message, buffer(offset, 0))
    local index = finra_trace_btds144a_dfi_v3_1.trading_halt_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_trace_btds144a_dfi_v3_1.trading_halt_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_trace_btds144a_dfi_v3_1.trading_halt_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Daily Trade Summary Message: Price summary message disseminated for each 144A security that
-- traded during the day during the normal trading hours

finra_trace_btds144a_dfi_v3_1.daily_trade_summary_message = {}

-- Size: Daily Trade Summary Message
finra_trace_btds144a_dfi_v3_1.daily_trade_summary_message.size =
  finra_trace_btds144a_dfi_v3_1.message_header.size + 
  finra_trace_btds144a_dfi_v3_1.label.size + 
  finra_trace_btds144a_dfi_v3_1.when_issued_indicator.size + 
  finra_trace_btds144a_dfi_v3_1.daily_high_price.size + 
  finra_trace_btds144a_dfi_v3_1.high_yield_direction.size + 
  finra_trace_btds144a_dfi_v3_1.daily_high_yield.size + 
  finra_trace_btds144a_dfi_v3_1.daily_low_price.size + 
  finra_trace_btds144a_dfi_v3_1.low_yield_direction.size + 
  finra_trace_btds144a_dfi_v3_1.daily_low_yield.size + 
  finra_trace_btds144a_dfi_v3_1.daily_close_price.size + 
  finra_trace_btds144a_dfi_v3_1.close_yield_direction.size + 
  finra_trace_btds144a_dfi_v3_1.daily_close_yield.size

-- Display: Daily Trade Summary Message
finra_trace_btds144a_dfi_v3_1.daily_trade_summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Daily Trade Summary Message
finra_trace_btds144a_dfi_v3_1.daily_trade_summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Header: Struct of 3 fields
  index, message_header = finra_trace_btds144a_dfi_v3_1.message_header.dissect(buffer, index, packet, parent)

  -- Label: Struct of 4 fields
  index, label = finra_trace_btds144a_dfi_v3_1.label.dissect(buffer, index, packet, parent)

  -- When Issued Indicator: Alphanumeric
  index, when_issued_indicator = finra_trace_btds144a_dfi_v3_1.when_issued_indicator.dissect(buffer, index, packet, parent)

  -- Daily High Price: Numeric
  index, daily_high_price = finra_trace_btds144a_dfi_v3_1.daily_high_price.dissect(buffer, index, packet, parent)

  -- High Yield Direction: Alphanumeric
  index, high_yield_direction = finra_trace_btds144a_dfi_v3_1.high_yield_direction.dissect(buffer, index, packet, parent)

  -- Daily High Yield: Numeric
  index, daily_high_yield = finra_trace_btds144a_dfi_v3_1.daily_high_yield.dissect(buffer, index, packet, parent)

  -- Daily Low Price: Numeric
  index, daily_low_price = finra_trace_btds144a_dfi_v3_1.daily_low_price.dissect(buffer, index, packet, parent)

  -- Low Yield Direction: Alphanumeric
  index, low_yield_direction = finra_trace_btds144a_dfi_v3_1.low_yield_direction.dissect(buffer, index, packet, parent)

  -- Daily Low Yield: Numeric
  index, daily_low_yield = finra_trace_btds144a_dfi_v3_1.daily_low_yield.dissect(buffer, index, packet, parent)

  -- Daily Close Price: Numeric
  index, daily_close_price = finra_trace_btds144a_dfi_v3_1.daily_close_price.dissect(buffer, index, packet, parent)

  -- Close Yield Direction: Alphanumeric
  index, close_yield_direction = finra_trace_btds144a_dfi_v3_1.close_yield_direction.dissect(buffer, index, packet, parent)

  -- Daily Close Yield: Numeric
  index, daily_close_yield = finra_trace_btds144a_dfi_v3_1.daily_close_yield.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Daily Trade Summary Message
finra_trace_btds144a_dfi_v3_1.daily_trade_summary_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.daily_trade_summary_message, buffer(offset, 0))
    local index = finra_trace_btds144a_dfi_v3_1.daily_trade_summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_trace_btds144a_dfi_v3_1.daily_trade_summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_trace_btds144a_dfi_v3_1.daily_trade_summary_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Administrative Message Payload: Branch

finra_trace_btds144a_dfi_v3_1.administrative_message_payload = {}

-- Dispatch: Administrative Message Payload
finra_trace_btds144a_dfi_v3_1.administrative_message_payload.dispatch = {
  ["E"] = finra_trace_btds144a_dfi_v3_1.daily_trade_summary_message.dissect,
  ["H"] = finra_trace_btds144a_dfi_v3_1.trading_halt_message.dissect,
  ["A"] = finra_trace_btds144a_dfi_v3_1.general_administrative_message.dissect,
  ["1"] = finra_trace_btds144a_dfi_v3_1.market_breadth_message.dissect,
  ["2"] = finra_trace_btds144a_dfi_v3_1.market_sentiment_all_securities_message.dissect,
  ["3"] = finra_trace_btds144a_dfi_v3_1.market_sentiment_investment_grade_message.dissect,
  ["4"] = finra_trace_btds144a_dfi_v3_1.market_sentiment_high_yield_message.dissect,
  ["5"] = finra_trace_btds144a_dfi_v3_1.market_sentiment_convertible_bonds_message.dissect,
  ["6"] = finra_trace_btds144a_dfi_v3_1.market_sentiment_church_bonds_message.dissect,
  ["7"] = finra_trace_btds144a_dfi_v3_1.market_sentiment_equity_linked_notes_message.dissect,
}

-- Dissect: Administrative Message Payload
finra_trace_btds144a_dfi_v3_1.administrative_message_payload.dissect = function(buffer, offset, packet, parent, administrative_message_type)
  local dissect = finra_trace_btds144a_dfi_v3_1.administrative_message_payload.dispatch[administrative_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Administrative Message: Administrative Messages Header

finra_trace_btds144a_dfi_v3_1.administrative_message = {}

-- Calculate size of: Administrative Message
finra_trace_btds144a_dfi_v3_1.administrative_message.size = function(buffer, offset)
  local index = 0

  index = index + finra_trace_btds144a_dfi_v3_1.administrative_message_type.size

  -- Calculate runtime size of Administrative Message Payload field
  local administrative_message_payload_offset = offset + index
  local administrative_message_payload_type = buffer(administrative_message_payload_offset - 1, 1):string()
  index = index + finra_trace_btds144a_dfi_v3_1.administrative_message_payload.size(buffer, administrative_message_payload_offset, administrative_message_payload_type)

  return index
end

-- Display: Administrative Message
finra_trace_btds144a_dfi_v3_1.administrative_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Administrative Message
finra_trace_btds144a_dfi_v3_1.administrative_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Administrative Message Type: 1 Byte Ascii String Enum with 10 values
  index, administrative_message_type = finra_trace_btds144a_dfi_v3_1.administrative_message_type.dissect(buffer, index, packet, parent)

  -- Administrative Message Payload: Runtime Type with 10 branches
  index = finra_trace_btds144a_dfi_v3_1.administrative_message_payload.dissect(buffer, index, packet, parent, administrative_message_type)

  return index
end

-- Dissect: Administrative Message
finra_trace_btds144a_dfi_v3_1.administrative_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.administrative_message, buffer(offset, 0))
    local index = finra_trace_btds144a_dfi_v3_1.administrative_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_trace_btds144a_dfi_v3_1.administrative_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_trace_btds144a_dfi_v3_1.administrative_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trade Summary Information

finra_trace_btds144a_dfi_v3_1.trade_summary_information = {}

-- Size: Trade Summary Information
finra_trace_btds144a_dfi_v3_1.trade_summary_information.size =
  finra_trace_btds144a_dfi_v3_1.high_price.size + 
  finra_trace_btds144a_dfi_v3_1.high_yield_direction.size + 
  finra_trace_btds144a_dfi_v3_1.high_yield.size + 
  finra_trace_btds144a_dfi_v3_1.low_price.size + 
  finra_trace_btds144a_dfi_v3_1.low_yield_direction.size + 
  finra_trace_btds144a_dfi_v3_1.low_yield.size + 
  finra_trace_btds144a_dfi_v3_1.last_sale_price.size + 
  finra_trace_btds144a_dfi_v3_1.last_sale_yield_direction.size + 
  finra_trace_btds144a_dfi_v3_1.last_sale_yield.size + 
  finra_trace_btds144a_dfi_v3_1.change_indicator.size

-- Display: Trade Summary Information
finra_trace_btds144a_dfi_v3_1.trade_summary_information.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Summary Information
finra_trace_btds144a_dfi_v3_1.trade_summary_information.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- High Price: Numeric
  index, high_price = finra_trace_btds144a_dfi_v3_1.high_price.dissect(buffer, index, packet, parent)

  -- High Yield Direction: Alphanumeric
  index, high_yield_direction = finra_trace_btds144a_dfi_v3_1.high_yield_direction.dissect(buffer, index, packet, parent)

  -- High Yield: Numeric
  index, high_yield = finra_trace_btds144a_dfi_v3_1.high_yield.dissect(buffer, index, packet, parent)

  -- Low Price: Numeric
  index, low_price = finra_trace_btds144a_dfi_v3_1.low_price.dissect(buffer, index, packet, parent)

  -- Low Yield Direction: Alphanumeric
  index, low_yield_direction = finra_trace_btds144a_dfi_v3_1.low_yield_direction.dissect(buffer, index, packet, parent)

  -- Low Yield: Numeric
  index, low_yield = finra_trace_btds144a_dfi_v3_1.low_yield.dissect(buffer, index, packet, parent)

  -- Last Sale Price: Numeric
  index, last_sale_price = finra_trace_btds144a_dfi_v3_1.last_sale_price.dissect(buffer, index, packet, parent)

  -- Last Sale Yield Direction: Alphanumeric
  index, last_sale_yield_direction = finra_trace_btds144a_dfi_v3_1.last_sale_yield_direction.dissect(buffer, index, packet, parent)

  -- Last Sale Yield: Numeric
  index, last_sale_yield = finra_trace_btds144a_dfi_v3_1.last_sale_yield.dissect(buffer, index, packet, parent)

  -- Change Indicator: Numeric
  index, change_indicator = finra_trace_btds144a_dfi_v3_1.change_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Summary Information
finra_trace_btds144a_dfi_v3_1.trade_summary_information.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.trade_summary_information, buffer(offset, 0))
    local index = finra_trace_btds144a_dfi_v3_1.trade_summary_information.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_trace_btds144a_dfi_v3_1.trade_summary_information.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_trace_btds144a_dfi_v3_1.trade_summary_information.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Settlement Date

finra_trace_btds144a_dfi_v3_1.settlement_date = {}

-- Size: Settlement Date
finra_trace_btds144a_dfi_v3_1.settlement_date.size =
  finra_trace_btds144a_dfi_v3_1.year.size + 
  finra_trace_btds144a_dfi_v3_1.month.size + 
  finra_trace_btds144a_dfi_v3_1.day.size

-- Display: Settlement Date
finra_trace_btds144a_dfi_v3_1.settlement_date.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Settlement Date
finra_trace_btds144a_dfi_v3_1.settlement_date.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Year: Numeric
  index, year = finra_trace_btds144a_dfi_v3_1.year.dissect(buffer, index, packet, parent)

  -- Month: Numeric
  index, month = finra_trace_btds144a_dfi_v3_1.month.dissect(buffer, index, packet, parent)

  -- Day: Numeric
  index, day = finra_trace_btds144a_dfi_v3_1.day.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Settlement Date
finra_trace_btds144a_dfi_v3_1.settlement_date.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.settlement_date, buffer(offset, 0))
    local index = finra_trace_btds144a_dfi_v3_1.settlement_date.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_trace_btds144a_dfi_v3_1.settlement_date.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_trace_btds144a_dfi_v3_1.settlement_date.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Execution Datetime

finra_trace_btds144a_dfi_v3_1.execution_datetime = {}

-- Size: Execution Datetime
finra_trace_btds144a_dfi_v3_1.execution_datetime.size =
  finra_trace_btds144a_dfi_v3_1.year.size + 
  finra_trace_btds144a_dfi_v3_1.month.size + 
  finra_trace_btds144a_dfi_v3_1.day.size + 
  finra_trace_btds144a_dfi_v3_1.hour.size + 
  finra_trace_btds144a_dfi_v3_1.minute.size + 
  finra_trace_btds144a_dfi_v3_1.second.size

-- Display: Execution Datetime
finra_trace_btds144a_dfi_v3_1.execution_datetime.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Datetime
finra_trace_btds144a_dfi_v3_1.execution_datetime.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Year: Numeric
  index, year = finra_trace_btds144a_dfi_v3_1.year.dissect(buffer, index, packet, parent)

  -- Month: Numeric
  index, month = finra_trace_btds144a_dfi_v3_1.month.dissect(buffer, index, packet, parent)

  -- Day: Numeric
  index, day = finra_trace_btds144a_dfi_v3_1.day.dissect(buffer, index, packet, parent)

  -- Hour: Numeric
  index, hour = finra_trace_btds144a_dfi_v3_1.hour.dissect(buffer, index, packet, parent)

  -- Minute: Numeric
  index, minute = finra_trace_btds144a_dfi_v3_1.minute.dissect(buffer, index, packet, parent)

  -- Second: Numeric
  index, second = finra_trace_btds144a_dfi_v3_1.second.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Execution Datetime
finra_trace_btds144a_dfi_v3_1.execution_datetime.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.execution_datetime, buffer(offset, 0))
    local index = finra_trace_btds144a_dfi_v3_1.execution_datetime.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_trace_btds144a_dfi_v3_1.execution_datetime.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_trace_btds144a_dfi_v3_1.execution_datetime.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Correction Trade Information

finra_trace_btds144a_dfi_v3_1.correction_trade_information = {}

-- Size: Correction Trade Information
finra_trace_btds144a_dfi_v3_1.correction_trade_information.size =
  finra_trace_btds144a_dfi_v3_1.quantity_indicator.size + 
  finra_trace_btds144a_dfi_v3_1.quantity.size + 
  finra_trace_btds144a_dfi_v3_1.price.size + 
  finra_trace_btds144a_dfi_v3_1.remuneration.size + 
  finra_trace_btds144a_dfi_v3_1.special_price_indicator.size + 
  finra_trace_btds144a_dfi_v3_1.side.size + 
  finra_trace_btds144a_dfi_v3_1.as_of_indicator.size + 
  finra_trace_btds144a_dfi_v3_1.execution_datetime.size + 
  finra_trace_btds144a_dfi_v3_1.future_use.size + 
  finra_trace_btds144a_dfi_v3_1.sale_condition_3.size + 
  finra_trace_btds144a_dfi_v3_1.sale_condition_4.size + 
  finra_trace_btds144a_dfi_v3_1.settlement_date.size + 
  finra_trace_btds144a_dfi_v3_1.yield_direction.size + 
  finra_trace_btds144a_dfi_v3_1.yield.size + 
  finra_trace_btds144a_dfi_v3_1.when_issued_indicator.size + 
  finra_trace_btds144a_dfi_v3_1.reporting_party_type.size + 
  finra_trace_btds144a_dfi_v3_1.contra_party_type.size + 
  finra_trace_btds144a_dfi_v3_1.ats_indicator.size + 
  finra_trace_btds144a_dfi_v3_1.allocations.size

-- Display: Correction Trade Information
finra_trace_btds144a_dfi_v3_1.correction_trade_information.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Correction Trade Information
finra_trace_btds144a_dfi_v3_1.correction_trade_information.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Quantity Indicator: Alphabetic
  index, quantity_indicator = finra_trace_btds144a_dfi_v3_1.quantity_indicator.dissect(buffer, index, packet, parent)

  -- Quantity: Alphanumeric
  index, quantity = finra_trace_btds144a_dfi_v3_1.quantity.dissect(buffer, index, packet, parent)

  -- Price: Numeric
  index, price = finra_trace_btds144a_dfi_v3_1.price.dissect(buffer, index, packet, parent)

  -- Remuneration: Alphabetic
  index, remuneration = finra_trace_btds144a_dfi_v3_1.remuneration.dissect(buffer, index, packet, parent)

  -- Special Price Indicator: Alphanumeric
  index, special_price_indicator = finra_trace_btds144a_dfi_v3_1.special_price_indicator.dissect(buffer, index, packet, parent)

  -- Side: Alphabetic
  index, side = finra_trace_btds144a_dfi_v3_1.side.dissect(buffer, index, packet, parent)

  -- As Of Indicator: Alphabetic
  index, as_of_indicator = finra_trace_btds144a_dfi_v3_1.as_of_indicator.dissect(buffer, index, packet, parent)

  -- Execution Datetime: Struct of 6 fields
  index, execution_datetime = finra_trace_btds144a_dfi_v3_1.execution_datetime.dissect(buffer, index, packet, parent)

  -- Future Use: Alphanumeric
  index, future_use = finra_trace_btds144a_dfi_v3_1.future_use.dissect(buffer, index, packet, parent)

  -- Sale Condition 3: Alphanumeric
  index, sale_condition_3 = finra_trace_btds144a_dfi_v3_1.sale_condition_3.dissect(buffer, index, packet, parent)

  -- Sale Condition 4: Alphanumeric
  index, sale_condition_4 = finra_trace_btds144a_dfi_v3_1.sale_condition_4.dissect(buffer, index, packet, parent)

  -- Settlement Date: Struct of 3 fields
  index, settlement_date = finra_trace_btds144a_dfi_v3_1.settlement_date.dissect(buffer, index, packet, parent)

  -- Yield Direction: Alphanumeric
  index, yield_direction = finra_trace_btds144a_dfi_v3_1.yield_direction.dissect(buffer, index, packet, parent)

  -- Yield: Numeric
  index, yield = finra_trace_btds144a_dfi_v3_1.yield.dissect(buffer, index, packet, parent)

  -- When Issued Indicator: Alphanumeric
  index, when_issued_indicator = finra_trace_btds144a_dfi_v3_1.when_issued_indicator.dissect(buffer, index, packet, parent)

  -- Reporting Party Type: Alphabetic
  index, reporting_party_type = finra_trace_btds144a_dfi_v3_1.reporting_party_type.dissect(buffer, index, packet, parent)

  -- Contra Party Type: Alphabetic
  index, contra_party_type = finra_trace_btds144a_dfi_v3_1.contra_party_type.dissect(buffer, index, packet, parent)

  -- Ats Indicator: Alphabetic
  index, ats_indicator = finra_trace_btds144a_dfi_v3_1.ats_indicator.dissect(buffer, index, packet, parent)

  -- Allocations: Numeric
  index, allocations = finra_trace_btds144a_dfi_v3_1.allocations.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Correction Trade Information
finra_trace_btds144a_dfi_v3_1.correction_trade_information.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.correction_trade_information, buffer(offset, 0))
    local index = finra_trace_btds144a_dfi_v3_1.correction_trade_information.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_trace_btds144a_dfi_v3_1.correction_trade_information.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_trace_btds144a_dfi_v3_1.correction_trade_information.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Original Trade Information

finra_trace_btds144a_dfi_v3_1.original_trade_information = {}

-- Size: Original Trade Information
finra_trace_btds144a_dfi_v3_1.original_trade_information.size =
  finra_trace_btds144a_dfi_v3_1.quantity_indicator.size + 
  finra_trace_btds144a_dfi_v3_1.quantity.size + 
  finra_trace_btds144a_dfi_v3_1.price.size + 
  finra_trace_btds144a_dfi_v3_1.remuneration.size + 
  finra_trace_btds144a_dfi_v3_1.special_price_indicator.size + 
  finra_trace_btds144a_dfi_v3_1.side.size + 
  finra_trace_btds144a_dfi_v3_1.as_of_indicator.size + 
  finra_trace_btds144a_dfi_v3_1.execution_datetime.size + 
  finra_trace_btds144a_dfi_v3_1.future_use.size + 
  finra_trace_btds144a_dfi_v3_1.sale_condition_3.size + 
  finra_trace_btds144a_dfi_v3_1.sale_condition_4.size + 
  finra_trace_btds144a_dfi_v3_1.settlement_date.size + 
  finra_trace_btds144a_dfi_v3_1.yield_direction.size + 
  finra_trace_btds144a_dfi_v3_1.yield.size + 
  finra_trace_btds144a_dfi_v3_1.when_issued_indicator.size + 
  finra_trace_btds144a_dfi_v3_1.reporting_party_type.size + 
  finra_trace_btds144a_dfi_v3_1.contra_party_type.size + 
  finra_trace_btds144a_dfi_v3_1.ats_indicator.size + 
  finra_trace_btds144a_dfi_v3_1.allocations.size

-- Display: Original Trade Information
finra_trace_btds144a_dfi_v3_1.original_trade_information.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Original Trade Information
finra_trace_btds144a_dfi_v3_1.original_trade_information.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Quantity Indicator: Alphabetic
  index, quantity_indicator = finra_trace_btds144a_dfi_v3_1.quantity_indicator.dissect(buffer, index, packet, parent)

  -- Quantity: Alphanumeric
  index, quantity = finra_trace_btds144a_dfi_v3_1.quantity.dissect(buffer, index, packet, parent)

  -- Price: Numeric
  index, price = finra_trace_btds144a_dfi_v3_1.price.dissect(buffer, index, packet, parent)

  -- Remuneration: Alphabetic
  index, remuneration = finra_trace_btds144a_dfi_v3_1.remuneration.dissect(buffer, index, packet, parent)

  -- Special Price Indicator: Alphanumeric
  index, special_price_indicator = finra_trace_btds144a_dfi_v3_1.special_price_indicator.dissect(buffer, index, packet, parent)

  -- Side: Alphabetic
  index, side = finra_trace_btds144a_dfi_v3_1.side.dissect(buffer, index, packet, parent)

  -- As Of Indicator: Alphabetic
  index, as_of_indicator = finra_trace_btds144a_dfi_v3_1.as_of_indicator.dissect(buffer, index, packet, parent)

  -- Execution Datetime: Struct of 6 fields
  index, execution_datetime = finra_trace_btds144a_dfi_v3_1.execution_datetime.dissect(buffer, index, packet, parent)

  -- Future Use: Alphanumeric
  index, future_use = finra_trace_btds144a_dfi_v3_1.future_use.dissect(buffer, index, packet, parent)

  -- Sale Condition 3: Alphanumeric
  index, sale_condition_3 = finra_trace_btds144a_dfi_v3_1.sale_condition_3.dissect(buffer, index, packet, parent)

  -- Sale Condition 4: Alphanumeric
  index, sale_condition_4 = finra_trace_btds144a_dfi_v3_1.sale_condition_4.dissect(buffer, index, packet, parent)

  -- Settlement Date: Struct of 3 fields
  index, settlement_date = finra_trace_btds144a_dfi_v3_1.settlement_date.dissect(buffer, index, packet, parent)

  -- Yield Direction: Alphanumeric
  index, yield_direction = finra_trace_btds144a_dfi_v3_1.yield_direction.dissect(buffer, index, packet, parent)

  -- Yield: Numeric
  index, yield = finra_trace_btds144a_dfi_v3_1.yield.dissect(buffer, index, packet, parent)

  -- When Issued Indicator: Alphanumeric
  index, when_issued_indicator = finra_trace_btds144a_dfi_v3_1.when_issued_indicator.dissect(buffer, index, packet, parent)

  -- Reporting Party Type: Alphabetic
  index, reporting_party_type = finra_trace_btds144a_dfi_v3_1.reporting_party_type.dissect(buffer, index, packet, parent)

  -- Contra Party Type: Alphabetic
  index, contra_party_type = finra_trace_btds144a_dfi_v3_1.contra_party_type.dissect(buffer, index, packet, parent)

  -- Ats Indicator: Alphabetic
  index, ats_indicator = finra_trace_btds144a_dfi_v3_1.ats_indicator.dissect(buffer, index, packet, parent)

  -- Allocations: Numeric
  index, allocations = finra_trace_btds144a_dfi_v3_1.allocations.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Original Trade Information
finra_trace_btds144a_dfi_v3_1.original_trade_information.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.original_trade_information, buffer(offset, 0))
    local index = finra_trace_btds144a_dfi_v3_1.original_trade_information.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_trace_btds144a_dfi_v3_1.original_trade_information.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_trace_btds144a_dfi_v3_1.original_trade_information.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Original Dissemination Date

finra_trace_btds144a_dfi_v3_1.original_dissemination_date = {}

-- Size: Original Dissemination Date
finra_trace_btds144a_dfi_v3_1.original_dissemination_date.size =
  finra_trace_btds144a_dfi_v3_1.year.size + 
  finra_trace_btds144a_dfi_v3_1.month.size + 
  finra_trace_btds144a_dfi_v3_1.day.size

-- Display: Original Dissemination Date
finra_trace_btds144a_dfi_v3_1.original_dissemination_date.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Original Dissemination Date
finra_trace_btds144a_dfi_v3_1.original_dissemination_date.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Year: Numeric
  index, year = finra_trace_btds144a_dfi_v3_1.year.dissect(buffer, index, packet, parent)

  -- Month: Numeric
  index, month = finra_trace_btds144a_dfi_v3_1.month.dissect(buffer, index, packet, parent)

  -- Day: Numeric
  index, day = finra_trace_btds144a_dfi_v3_1.day.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Original Dissemination Date
finra_trace_btds144a_dfi_v3_1.original_dissemination_date.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.original_dissemination_date, buffer(offset, 0))
    local index = finra_trace_btds144a_dfi_v3_1.original_dissemination_date.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_trace_btds144a_dfi_v3_1.original_dissemination_date.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_trace_btds144a_dfi_v3_1.original_dissemination_date.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trade Correction Message: Used to transmit trade correction data from a transaction that was
-- entered either earlier in the day or within the past 19 business days

finra_trace_btds144a_dfi_v3_1.trade_correction_message = {}

-- Size: Trade Correction Message
finra_trace_btds144a_dfi_v3_1.trade_correction_message.size =
  finra_trace_btds144a_dfi_v3_1.message_header.size + 
  finra_trace_btds144a_dfi_v3_1.label.size + 
  finra_trace_btds144a_dfi_v3_1.original_dissemination_date.size + 
  finra_trace_btds144a_dfi_v3_1.original_trade_identifier.size + 
  finra_trace_btds144a_dfi_v3_1.report_function.size + 
  finra_trace_btds144a_dfi_v3_1.original_trade_information.size + 
  finra_trace_btds144a_dfi_v3_1.correction_trade_information.size + 
  finra_trace_btds144a_dfi_v3_1.trade_summary_information.size

-- Display: Trade Correction Message
finra_trace_btds144a_dfi_v3_1.trade_correction_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Correction Message
finra_trace_btds144a_dfi_v3_1.trade_correction_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Header: Struct of 3 fields
  index, message_header = finra_trace_btds144a_dfi_v3_1.message_header.dissect(buffer, index, packet, parent)

  -- Label: Struct of 4 fields
  index, label = finra_trace_btds144a_dfi_v3_1.label.dissect(buffer, index, packet, parent)

  -- Original Dissemination Date: Struct of 3 fields
  index, original_dissemination_date = finra_trace_btds144a_dfi_v3_1.original_dissemination_date.dissect(buffer, index, packet, parent)

  -- Original Trade Identifier: Numeric
  index, original_trade_identifier = finra_trace_btds144a_dfi_v3_1.original_trade_identifier.dissect(buffer, index, packet, parent)

  -- Report Function: Alphabetic
  index, report_function = finra_trace_btds144a_dfi_v3_1.report_function.dissect(buffer, index, packet, parent)

  -- Original Trade Information: Struct of 19 fields
  index, original_trade_information = finra_trace_btds144a_dfi_v3_1.original_trade_information.dissect(buffer, index, packet, parent)

  -- Correction Trade Information: Struct of 19 fields
  index, correction_trade_information = finra_trace_btds144a_dfi_v3_1.correction_trade_information.dissect(buffer, index, packet, parent)

  -- Trade Summary Information: Struct of 10 fields
  index, trade_summary_information = finra_trace_btds144a_dfi_v3_1.trade_summary_information.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Correction Message
finra_trace_btds144a_dfi_v3_1.trade_correction_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.trade_correction_message, buffer(offset, 0))
    local index = finra_trace_btds144a_dfi_v3_1.trade_correction_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_trace_btds144a_dfi_v3_1.trade_correction_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_trace_btds144a_dfi_v3_1.trade_correction_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trade Cancel Message: Used to notify subscribers that a trade report entered during the current
-- business day, or up to the past 19 business days, has been cancelled

finra_trace_btds144a_dfi_v3_1.trade_cancel_message = {}

-- Size: Trade Cancel Message
finra_trace_btds144a_dfi_v3_1.trade_cancel_message.size =
  finra_trace_btds144a_dfi_v3_1.message_header.size + 
  finra_trace_btds144a_dfi_v3_1.label.size + 
  finra_trace_btds144a_dfi_v3_1.original_dissemination_date.size + 
  finra_trace_btds144a_dfi_v3_1.original_trade_identifier.size + 
  finra_trace_btds144a_dfi_v3_1.report_function.size + 
  finra_trace_btds144a_dfi_v3_1.original_trade_information.size + 
  finra_trace_btds144a_dfi_v3_1.trade_summary_information.size

-- Display: Trade Cancel Message
finra_trace_btds144a_dfi_v3_1.trade_cancel_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Cancel Message
finra_trace_btds144a_dfi_v3_1.trade_cancel_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Header: Struct of 3 fields
  index, message_header = finra_trace_btds144a_dfi_v3_1.message_header.dissect(buffer, index, packet, parent)

  -- Label: Struct of 4 fields
  index, label = finra_trace_btds144a_dfi_v3_1.label.dissect(buffer, index, packet, parent)

  -- Original Dissemination Date: Struct of 3 fields
  index, original_dissemination_date = finra_trace_btds144a_dfi_v3_1.original_dissemination_date.dissect(buffer, index, packet, parent)

  -- Original Trade Identifier: Numeric
  index, original_trade_identifier = finra_trace_btds144a_dfi_v3_1.original_trade_identifier.dissect(buffer, index, packet, parent)

  -- Report Function: Alphabetic
  index, report_function = finra_trace_btds144a_dfi_v3_1.report_function.dissect(buffer, index, packet, parent)

  -- Original Trade Information: Struct of 19 fields
  index, original_trade_information = finra_trace_btds144a_dfi_v3_1.original_trade_information.dissect(buffer, index, packet, parent)

  -- Trade Summary Information: Struct of 10 fields
  index, trade_summary_information = finra_trace_btds144a_dfi_v3_1.trade_summary_information.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Cancel Message
finra_trace_btds144a_dfi_v3_1.trade_cancel_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.trade_cancel_message, buffer(offset, 0))
    local index = finra_trace_btds144a_dfi_v3_1.trade_cancel_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_trace_btds144a_dfi_v3_1.trade_cancel_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_trace_btds144a_dfi_v3_1.trade_cancel_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trade Information

finra_trace_btds144a_dfi_v3_1.trade_information = {}

-- Size: Trade Information
finra_trace_btds144a_dfi_v3_1.trade_information.size =
  finra_trace_btds144a_dfi_v3_1.quantity_indicator.size + 
  finra_trace_btds144a_dfi_v3_1.quantity.size + 
  finra_trace_btds144a_dfi_v3_1.price.size + 
  finra_trace_btds144a_dfi_v3_1.remuneration.size + 
  finra_trace_btds144a_dfi_v3_1.special_price_indicator.size + 
  finra_trace_btds144a_dfi_v3_1.side.size + 
  finra_trace_btds144a_dfi_v3_1.as_of_indicator.size + 
  finra_trace_btds144a_dfi_v3_1.execution_datetime.size + 
  finra_trace_btds144a_dfi_v3_1.future_use.size + 
  finra_trace_btds144a_dfi_v3_1.sale_condition_3.size + 
  finra_trace_btds144a_dfi_v3_1.sale_condition_4.size + 
  finra_trace_btds144a_dfi_v3_1.settlement_date.size + 
  finra_trace_btds144a_dfi_v3_1.yield_direction.size + 
  finra_trace_btds144a_dfi_v3_1.yield.size + 
  finra_trace_btds144a_dfi_v3_1.when_issued_indicator.size + 
  finra_trace_btds144a_dfi_v3_1.reporting_party_type.size + 
  finra_trace_btds144a_dfi_v3_1.contra_party_type.size + 
  finra_trace_btds144a_dfi_v3_1.ats_indicator.size + 
  finra_trace_btds144a_dfi_v3_1.allocations.size

-- Display: Trade Information
finra_trace_btds144a_dfi_v3_1.trade_information.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Information
finra_trace_btds144a_dfi_v3_1.trade_information.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Quantity Indicator: Alphabetic
  index, quantity_indicator = finra_trace_btds144a_dfi_v3_1.quantity_indicator.dissect(buffer, index, packet, parent)

  -- Quantity: Alphanumeric
  index, quantity = finra_trace_btds144a_dfi_v3_1.quantity.dissect(buffer, index, packet, parent)

  -- Price: Numeric
  index, price = finra_trace_btds144a_dfi_v3_1.price.dissect(buffer, index, packet, parent)

  -- Remuneration: Alphabetic
  index, remuneration = finra_trace_btds144a_dfi_v3_1.remuneration.dissect(buffer, index, packet, parent)

  -- Special Price Indicator: Alphanumeric
  index, special_price_indicator = finra_trace_btds144a_dfi_v3_1.special_price_indicator.dissect(buffer, index, packet, parent)

  -- Side: Alphabetic
  index, side = finra_trace_btds144a_dfi_v3_1.side.dissect(buffer, index, packet, parent)

  -- As Of Indicator: Alphabetic
  index, as_of_indicator = finra_trace_btds144a_dfi_v3_1.as_of_indicator.dissect(buffer, index, packet, parent)

  -- Execution Datetime: Struct of 6 fields
  index, execution_datetime = finra_trace_btds144a_dfi_v3_1.execution_datetime.dissect(buffer, index, packet, parent)

  -- Future Use: Alphanumeric
  index, future_use = finra_trace_btds144a_dfi_v3_1.future_use.dissect(buffer, index, packet, parent)

  -- Sale Condition 3: Alphanumeric
  index, sale_condition_3 = finra_trace_btds144a_dfi_v3_1.sale_condition_3.dissect(buffer, index, packet, parent)

  -- Sale Condition 4: Alphanumeric
  index, sale_condition_4 = finra_trace_btds144a_dfi_v3_1.sale_condition_4.dissect(buffer, index, packet, parent)

  -- Settlement Date: Struct of 3 fields
  index, settlement_date = finra_trace_btds144a_dfi_v3_1.settlement_date.dissect(buffer, index, packet, parent)

  -- Yield Direction: Alphanumeric
  index, yield_direction = finra_trace_btds144a_dfi_v3_1.yield_direction.dissect(buffer, index, packet, parent)

  -- Yield: Numeric
  index, yield = finra_trace_btds144a_dfi_v3_1.yield.dissect(buffer, index, packet, parent)

  -- When Issued Indicator: Alphanumeric
  index, when_issued_indicator = finra_trace_btds144a_dfi_v3_1.when_issued_indicator.dissect(buffer, index, packet, parent)

  -- Reporting Party Type: Alphabetic
  index, reporting_party_type = finra_trace_btds144a_dfi_v3_1.reporting_party_type.dissect(buffer, index, packet, parent)

  -- Contra Party Type: Alphabetic
  index, contra_party_type = finra_trace_btds144a_dfi_v3_1.contra_party_type.dissect(buffer, index, packet, parent)

  -- Ats Indicator: Alphabetic
  index, ats_indicator = finra_trace_btds144a_dfi_v3_1.ats_indicator.dissect(buffer, index, packet, parent)

  -- Allocations: Numeric
  index, allocations = finra_trace_btds144a_dfi_v3_1.allocations.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Information
finra_trace_btds144a_dfi_v3_1.trade_information.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.trade_information, buffer(offset, 0))
    local index = finra_trace_btds144a_dfi_v3_1.trade_information.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_trace_btds144a_dfi_v3_1.trade_information.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_trace_btds144a_dfi_v3_1.trade_information.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trade Report Message: Used to transmit corporate bond, church bond and equity-linked note trade
-- transaction information

finra_trace_btds144a_dfi_v3_1.trade_report_message = {}

-- Size: Trade Report Message
finra_trace_btds144a_dfi_v3_1.trade_report_message.size =
  finra_trace_btds144a_dfi_v3_1.message_header.size + 
  finra_trace_btds144a_dfi_v3_1.label.size + 
  finra_trace_btds144a_dfi_v3_1.original_dissemination_date.size + 
  finra_trace_btds144a_dfi_v3_1.trade_information.size + 
  finra_trace_btds144a_dfi_v3_1.change_indicator.size

-- Display: Trade Report Message
finra_trace_btds144a_dfi_v3_1.trade_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Report Message
finra_trace_btds144a_dfi_v3_1.trade_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Header: Struct of 3 fields
  index, message_header = finra_trace_btds144a_dfi_v3_1.message_header.dissect(buffer, index, packet, parent)

  -- Label: Struct of 4 fields
  index, label = finra_trace_btds144a_dfi_v3_1.label.dissect(buffer, index, packet, parent)

  -- Original Dissemination Date: Struct of 3 fields
  index, original_dissemination_date = finra_trace_btds144a_dfi_v3_1.original_dissemination_date.dissect(buffer, index, packet, parent)

  -- Trade Information: Struct of 19 fields
  index, trade_information = finra_trace_btds144a_dfi_v3_1.trade_information.dissect(buffer, index, packet, parent)

  -- Change Indicator: Numeric
  index, change_indicator = finra_trace_btds144a_dfi_v3_1.change_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Report Message
finra_trace_btds144a_dfi_v3_1.trade_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.trade_report_message, buffer(offset, 0))
    local index = finra_trace_btds144a_dfi_v3_1.trade_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_trace_btds144a_dfi_v3_1.trade_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_trace_btds144a_dfi_v3_1.trade_report_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trade Message Payload: Branch

finra_trace_btds144a_dfi_v3_1.trade_message_payload = {}

-- Dispatch: Trade Message Payload
finra_trace_btds144a_dfi_v3_1.trade_message_payload.dispatch = {
  ["M"] = finra_trace_btds144a_dfi_v3_1.trade_report_message.dissect,
  ["N"] = finra_trace_btds144a_dfi_v3_1.trade_cancel_message.dissect,
  ["O"] = finra_trace_btds144a_dfi_v3_1.trade_correction_message.dissect,
}

-- Dissect: Trade Message Payload
finra_trace_btds144a_dfi_v3_1.trade_message_payload.dissect = function(buffer, offset, packet, parent, trade_message_type)
  local dissect = finra_trace_btds144a_dfi_v3_1.trade_message_payload.dispatch[trade_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Trade Message: Trade Messages Header

finra_trace_btds144a_dfi_v3_1.trade_message = {}

-- Calculate size of: Trade Message
finra_trace_btds144a_dfi_v3_1.trade_message.size = function(buffer, offset)
  local index = 0

  index = index + finra_trace_btds144a_dfi_v3_1.trade_message_type.size

  -- Calculate runtime size of Trade Message Payload field
  local trade_message_payload_offset = offset + index
  local trade_message_payload_type = buffer(trade_message_payload_offset - 1, 1):string()
  index = index + finra_trace_btds144a_dfi_v3_1.trade_message_payload.size(buffer, trade_message_payload_offset, trade_message_payload_type)

  return index
end

-- Display: Trade Message
finra_trace_btds144a_dfi_v3_1.trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Message
finra_trace_btds144a_dfi_v3_1.trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Trade Message Type: 1 Byte Ascii String Enum with 3 values
  index, trade_message_type = finra_trace_btds144a_dfi_v3_1.trade_message_type.dissect(buffer, index, packet, parent)

  -- Trade Message Payload: Runtime Type with 3 branches
  index = finra_trace_btds144a_dfi_v3_1.trade_message_payload.dissect(buffer, index, packet, parent, trade_message_type)

  return index
end

-- Dissect: Trade Message
finra_trace_btds144a_dfi_v3_1.trade_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.trade_message, buffer(offset, 0))
    local index = finra_trace_btds144a_dfi_v3_1.trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_trace_btds144a_dfi_v3_1.trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_trace_btds144a_dfi_v3_1.trade_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Payload: Branch

finra_trace_btds144a_dfi_v3_1.payload = {}

-- Dispatch: Payload
finra_trace_btds144a_dfi_v3_1.payload.dispatch = {
  ["T"] = finra_trace_btds144a_dfi_v3_1.trade_message.dissect,
  ["A"] = finra_trace_btds144a_dfi_v3_1.administrative_message.dissect,
  ["C"] = finra_trace_btds144a_dfi_v3_1.control_message.dissect,
}

-- Dissect: Payload
finra_trace_btds144a_dfi_v3_1.payload.dissect = function(buffer, offset, packet, parent, message_category)
  local dissect = finra_trace_btds144a_dfi_v3_1.payload.dispatch[message_category]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Mold Udp64: Mold Udp64 Dfi Message Header

finra_trace_btds144a_dfi_v3_1.mold_udp64 = {}

-- Size: Mold Udp64
finra_trace_btds144a_dfi_v3_1.mold_udp64.size =
  finra_trace_btds144a_dfi_v3_1.length.size + 
  finra_trace_btds144a_dfi_v3_1.message_category.size

-- Display: Mold Udp64
finra_trace_btds144a_dfi_v3_1.mold_udp64.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mold Udp64
finra_trace_btds144a_dfi_v3_1.mold_udp64.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Length: 2 Byte Unsigned Fixed Width Integer
  index, length = finra_trace_btds144a_dfi_v3_1.length.dissect(buffer, index, packet, parent)

  -- Message Category: 1 Byte Ascii String Enum with 3 values
  index, message_category = finra_trace_btds144a_dfi_v3_1.message_category.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mold Udp64
finra_trace_btds144a_dfi_v3_1.mold_udp64.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.mold_udp64, buffer(offset, 0))
    local index = finra_trace_btds144a_dfi_v3_1.mold_udp64.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_trace_btds144a_dfi_v3_1.mold_udp64.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_trace_btds144a_dfi_v3_1.mold_udp64.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Message

finra_trace_btds144a_dfi_v3_1.message = {}

-- Display: Message
finra_trace_btds144a_dfi_v3_1.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
finra_trace_btds144a_dfi_v3_1.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Mold Udp64: Struct of 2 fields
  index, mold_udp64 = finra_trace_btds144a_dfi_v3_1.mold_udp64.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Category
  local message_category = buffer(index - 1, 1):string()

  -- Payload: Runtime Type with 3 branches
  index = finra_trace_btds144a_dfi_v3_1.payload.dissect(buffer, index, packet, parent, message_category)

  return index
end

-- Dissect: Message
finra_trace_btds144a_dfi_v3_1.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset + size_of_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.message, buffer(offset, 0))
    local decoded, failure = pcall(finra_trace_btds144a_dfi_v3_1.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_finra_trace_btds144a_dfi_v3_1.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end
    tree.set_len(parent, size_of_message)
    local display = finra_trace_btds144a_dfi_v3_1.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(finra_trace_btds144a_dfi_v3_1.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_finra_trace_btds144a_dfi_v3_1.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_finra_trace_btds144a_dfi_v3_1.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end

    return index
  end
end

-----------------------------------------------------------------------
-- Packet Header

finra_trace_btds144a_dfi_v3_1.packet_header = {}

-- Size: Packet Header
finra_trace_btds144a_dfi_v3_1.packet_header.size =
  finra_trace_btds144a_dfi_v3_1.session.size + 
  finra_trace_btds144a_dfi_v3_1.sequence.size + 
  finra_trace_btds144a_dfi_v3_1.count.size

-- Display: Packet Header
finra_trace_btds144a_dfi_v3_1.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
finra_trace_btds144a_dfi_v3_1.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session: 10 Byte Ascii String
  index, session = finra_trace_btds144a_dfi_v3_1.session.dissect(buffer, index, packet, parent)

  -- Sequence: 8 Byte Unsigned Fixed Width Integer
  index, sequence = finra_trace_btds144a_dfi_v3_1.sequence.dissect(buffer, index, packet, parent)

  -- Count: 2 Byte Unsigned Fixed Width Integer
  index, count = finra_trace_btds144a_dfi_v3_1.count.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Packet Header
finra_trace_btds144a_dfi_v3_1.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1.fields.packet_header, buffer(offset, 0))
    local index = finra_trace_btds144a_dfi_v3_1.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_trace_btds144a_dfi_v3_1.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_trace_btds144a_dfi_v3_1.packet_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Packet: Mold Udp64 Dfi Packet

finra_trace_btds144a_dfi_v3_1.packet = {}

-- Verify required size of Udp packet
finra_trace_btds144a_dfi_v3_1.packet.requiredsize = function(buffer)
  return buffer:len() >= finra_trace_btds144a_dfi_v3_1.packet_header.size
end

-- Dissect Packet
finra_trace_btds144a_dfi_v3_1.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Packet Header: Struct of 3 fields
  index, packet_header = finra_trace_btds144a_dfi_v3_1.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Count
  local count = buffer(index - 2, 2):uint()

  -- Repeating: Message
  for message_index = 1, count do

    -- Dependency element: Length
    local length = buffer(index, 2):uint()

    -- Runtime Size Of: Message
    local size_of_message = length + 2

    -- Message: Struct of 2 fields
    index, message = finra_trace_btds144a_dfi_v3_1.message.dissect(buffer, index, packet, parent, size_of_message, message_index)
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_finra_trace_btds144a_dfi_v3_1.init()
end

-- Dissector for Finra Trace Btds144A Dfi 3.1
function omi_finra_trace_btds144a_dfi_v3_1.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_finra_trace_btds144a_dfi_v3_1.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_finra_trace_btds144a_dfi_v3_1, buffer(), omi_finra_trace_btds144a_dfi_v3_1.description, "("..buffer:len().." Bytes)")
  return finra_trace_btds144a_dfi_v3_1.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Finra Trace Btds144A Dfi 3.1 (Udp)
local function omi_finra_trace_btds144a_dfi_v3_1_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not finra_trace_btds144a_dfi_v3_1.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_finra_trace_btds144a_dfi_v3_1
  omi_finra_trace_btds144a_dfi_v3_1.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Finra Trace Btds144A Dfi 3.1
omi_finra_trace_btds144a_dfi_v3_1:register_heuristic("udp", omi_finra_trace_btds144a_dfi_v3_1_udp_heuristic)

-- Register Finra Trace Btds144A Dfi 3.1 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_finra_trace_btds144a_dfi_v3_1)
