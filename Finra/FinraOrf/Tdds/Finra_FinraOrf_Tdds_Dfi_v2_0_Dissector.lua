-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Finra FinraOrf Tdds Dfi 2.0 Protocol
local omi_finra_finraorf_tdds_dfi_v2_0 = Proto("Omi.Finra.FinraOrf.Tdds.Dfi.v2.0", "Finra FinraOrf Tdds Dfi 2.0")

-- Protocol table
local finra_finraorf_tdds_dfi_v2_0 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Finra FinraOrf Tdds Dfi 2.0 Fields
omi_finra_finraorf_tdds_dfi_v2_0.fields.action = ProtoField.new("Action", "finra.finraorf.tdds.dfi.v2.0.action", ftypes.STRING, nil, nil, nil, "used to relate the status of the individual security or marketplace")
omi_finra_finraorf_tdds_dfi_v2_0.fields.action_datetime = ProtoField.new("Action Datetime", "finra.finraorf.tdds.dfi.v2.0.actiondatetime", ftypes.STRING)
omi_finra_finraorf_tdds_dfi_v2_0.fields.administrative_message = ProtoField.new("Administrative Message", "finra.finraorf.tdds.dfi.v2.0.administrativemessage", ftypes.STRING, nil, nil, nil, "Administrative Messages Header")
omi_finra_finraorf_tdds_dfi_v2_0.fields.administrative_message_type = ProtoField.new("Administrative Message Type", "finra.finraorf.tdds.dfi.v2.0.administrativemessagetype", ftypes.STRING)
omi_finra_finraorf_tdds_dfi_v2_0.fields.as_of_indicator = ProtoField.new("As Of Indicator", "finra.finraorf.tdds.dfi.v2.0.asofindicator", ftypes.STRING, nil, nil, nil, "This field will be populated if the transaction being reported is an As/Of trade, Reversal, Cancel or Correction from a prior business day")
omi_finra_finraorf_tdds_dfi_v2_0.fields.block_soh = ProtoField.new("Block Soh", "finra.finraorf.tdds.dfi.v2.0.blocksoh", ftypes.UINT8, nil, nil, nil, "start of messages")
omi_finra_finraorf_tdds_dfi_v2_0.fields.closing_price = ProtoField.new("Closing Price", "finra.finraorf.tdds.dfi.v2.0.closingprice", ftypes.UINT64, nil, nil, nil, "This Closing Price field reflects the final last sale eligible transaction reported to ORF for the security during the current business day")
omi_finra_finraorf_tdds_dfi_v2_0.fields.closing_price_denominator = ProtoField.new("Closing Price Denominator", "finra.finraorf.tdds.dfi.v2.0.closingpricedenominator", ftypes.STRING, nil, nil, nil, "The Closing Price Denominator field indicates the whole dollar and decimal digit composition of the Closing Price field")
omi_finra_finraorf_tdds_dfi_v2_0.fields.closing_price_market_center = ProtoField.new("Closing Price Market Center", "finra.finraorf.tdds.dfi.v2.0.closingpricemarketcenter", ftypes.STRING, nil, nil, nil, "This field indicates the market center responsible for the closing price")
omi_finra_finraorf_tdds_dfi_v2_0.fields.control_message = ProtoField.new("Control Message", "finra.finraorf.tdds.dfi.v2.0.controlmessage", ftypes.STRING, nil, nil, nil, "Control Messages Header")
omi_finra_finraorf_tdds_dfi_v2_0.fields.control_message_type = ProtoField.new("Control Message Type", "finra.finraorf.tdds.dfi.v2.0.controlmessagetype", ftypes.STRING)
omi_finra_finraorf_tdds_dfi_v2_0.fields.corrected_trade_information = ProtoField.new("Corrected Trade Information", "finra.finraorf.tdds.dfi.v2.0.correctedtradeinformation", ftypes.STRING)
omi_finra_finraorf_tdds_dfi_v2_0.fields.currency = ProtoField.new("Currency", "finra.finraorf.tdds.dfi.v2.0.currency", ftypes.STRING, nil, nil, nil, "This field indicates the currency in which the trade transaction was reported")
omi_finra_finraorf_tdds_dfi_v2_0.fields.daily_high_price = ProtoField.new("Daily High Price", "finra.finraorf.tdds.dfi.v2.0.dailyhighprice", ftypes.UINT64, nil, nil, nil, "This Daily High Price field indicates the highest price at which the security traded during the session")
omi_finra_finraorf_tdds_dfi_v2_0.fields.daily_high_price_denominator = ProtoField.new("Daily High Price Denominator", "finra.finraorf.tdds.dfi.v2.0.dailyhighpricedenominator", ftypes.STRING, nil, nil, nil, "The Closing Price Denominator field indicates the whole dollar and decimal digit composition of the Closing Price field")
omi_finra_finraorf_tdds_dfi_v2_0.fields.daily_low_price = ProtoField.new("Daily Low Price", "finra.finraorf.tdds.dfi.v2.0.dailylowprice", ftypes.UINT64, nil, nil, nil, "This Daily High Price field indicates the lowest price at which the security traded during the session")
omi_finra_finraorf_tdds_dfi_v2_0.fields.daily_low_price_denominator = ProtoField.new("Daily Low Price Denominator", "finra.finraorf.tdds.dfi.v2.0.dailylowpricedenominator", ftypes.STRING, nil, nil, nil, "The Closing Price Denominator field indicates the whole dollar and decimal digit composition of the Closing Price field")
omi_finra_finraorf_tdds_dfi_v2_0.fields.datetime = ProtoField.new("Datetime", "finra.finraorf.tdds.dfi.v2.0.datetime", ftypes.STRING)
omi_finra_finraorf_tdds_dfi_v2_0.fields.day = ProtoField.new("Day", "finra.finraorf.tdds.dfi.v2.0.day", ftypes.UINT8, nil, nil, nil, "The day of the month the transaction occurred")
omi_finra_finraorf_tdds_dfi_v2_0.fields.execution_datetime = ProtoField.new("Execution Datetime", "finra.finraorf.tdds.dfi.v2.0.executiondatetime", ftypes.STRING)
omi_finra_finraorf_tdds_dfi_v2_0.fields.high_price = ProtoField.new("High Price", "finra.finraorf.tdds.dfi.v2.0.highprice", ftypes.UINT64, nil, nil, nil, "The High Price field indicates the highest price at which the security traded up to the current point in the trading session")
omi_finra_finraorf_tdds_dfi_v2_0.fields.high_price_denominator = ProtoField.new("High Price Denominator", "finra.finraorf.tdds.dfi.v2.0.highpricedenominator", ftypes.STRING, nil, nil, nil, "The High Price Denominator indicates the whole dollar and decimal digit composition of the High Price field")
omi_finra_finraorf_tdds_dfi_v2_0.fields.hour = ProtoField.new("Hour", "finra.finraorf.tdds.dfi.v2.0.hour", ftypes.UINT8, nil, nil, nil, "The hour of the day the transaction occurred in military time")
omi_finra_finraorf_tdds_dfi_v2_0.fields.last_sale_price = ProtoField.new("Last Sale Price", "finra.finraorf.tdds.dfi.v2.0.lastsaleprice", ftypes.UINT64, nil, nil, nil, "This Last Sale Price field indicates the current last sale price for the given security")
omi_finra_finraorf_tdds_dfi_v2_0.fields.last_sale_price_denominator = ProtoField.new("Last Sale Price Denominator", "finra.finraorf.tdds.dfi.v2.0.lastsalepricedenominator", ftypes.STRING, nil, nil, nil, "The Last Sale Price Denominator field indicates the whole dollar and decimal digit composition of the Last Sale Price field")
omi_finra_finraorf_tdds_dfi_v2_0.fields.last_sale_price_market_center = ProtoField.new("Last Sale Price Market Center", "finra.finraorf.tdds.dfi.v2.0.lastsalepricemarketcenter", ftypes.STRING, nil, nil, nil, "This field indicates the market center responsible for the closing price")
omi_finra_finraorf_tdds_dfi_v2_0.fields.low_price = ProtoField.new("Low Price", "finra.finraorf.tdds.dfi.v2.0.lowprice", ftypes.UINT64, nil, nil, nil, "The Low Price field indicates the lowest price at which the security traded up to the current point in the trading session")
omi_finra_finraorf_tdds_dfi_v2_0.fields.low_price_denominator = ProtoField.new("Low Price Denominator", "finra.finraorf.tdds.dfi.v2.0.lowpricedenominator", ftypes.STRING, nil, nil, nil, "The Low Price Denominator field indicates the whole dollar and decimal digit composition of the Low Price field")
omi_finra_finraorf_tdds_dfi_v2_0.fields.market_center_originator_id = ProtoField.new("Market Center Originator Id", "finra.finraorf.tdds.dfi.v2.0.marketcenteroriginatorid", ftypes.STRING, nil, nil, nil, "This field indicates the market center or system that originated the message that follows")
omi_finra_finraorf_tdds_dfi_v2_0.fields.market_wide_circuit_breaker_reason_code = ProtoField.new("Market Wide Circuit Breaker Reason Code", "finra.finraorf.tdds.dfi.v2.0.marketwidecircuitbreakerreasoncode", ftypes.STRING, nil, nil, nil, "The Reason Code indicates the reason for the current trading action status.")
omi_finra_finraorf_tdds_dfi_v2_0.fields.message_category = ProtoField.new("Message Category", "finra.finraorf.tdds.dfi.v2.0.messagecategory", ftypes.STRING)
omi_finra_finraorf_tdds_dfi_v2_0.fields.message_header = ProtoField.new("Message Header", "finra.finraorf.tdds.dfi.v2.0.messageheader", ftypes.STRING)
omi_finra_finraorf_tdds_dfi_v2_0.fields.message_separator = ProtoField.new("Message Separator", "finra.finraorf.tdds.dfi.v2.0.messageseparator", ftypes.UINT8)
omi_finra_finraorf_tdds_dfi_v2_0.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "finra.finraorf.tdds.dfi.v2.0.messagesequencenumber", ftypes.UINT32, nil, nil, nil, "Message Sequence Number, at the beginning of each operational cycle, this number will be set to 00000000 of each data channel")
omi_finra_finraorf_tdds_dfi_v2_0.fields.millisecond = ProtoField.new("Millisecond", "finra.finraorf.tdds.dfi.v2.0.millisecond", ftypes.UINT16, nil, nil, nil, "Participant or Processor that generated the message")
omi_finra_finraorf_tdds_dfi_v2_0.fields.minute = ProtoField.new("Minute", "finra.finraorf.tdds.dfi.v2.0.minute", ftypes.UINT8, nil, nil, nil, "The minute of the hour the transaction occurred.")
omi_finra_finraorf_tdds_dfi_v2_0.fields.month = ProtoField.new("Month", "finra.finraorf.tdds.dfi.v2.0.month", ftypes.UINT8, nil, nil, nil, "The month the transaction occurred")
omi_finra_finraorf_tdds_dfi_v2_0.fields.net_change_amount = ProtoField.new("Net Change Amount", "finra.finraorf.tdds.dfi.v2.0.netchangeamount", ftypes.UINT64, nil, nil, nil, "The Net Change Amount field reflects the absolute value of the difference between the current closing price and the adjusted previous day’s closing price")
omi_finra_finraorf_tdds_dfi_v2_0.fields.net_change_denominator = ProtoField.new("Net Change Denominator", "finra.finraorf.tdds.dfi.v2.0.netchangedenominator", ftypes.STRING, nil, nil, nil, "The Net Change Denominator indicates the whole dollar and decimal digit composition of the Net Change Amount field")
omi_finra_finraorf_tdds_dfi_v2_0.fields.net_change_direction = ProtoField.new("Net Change Direction", "finra.finraorf.tdds.dfi.v2.0.netchangedirection", ftypes.STRING, nil, nil, nil, "This field indicates the direction of net change field")
omi_finra_finraorf_tdds_dfi_v2_0.fields.original_dissemination_date = ProtoField.new("Original Dissemination Date", "finra.finraorf.tdds.dfi.v2.0.originaldisseminationdate", ftypes.STRING)
omi_finra_finraorf_tdds_dfi_v2_0.fields.original_message_sequence_number = ProtoField.new("Original Message Sequence Number", "finra.finraorf.tdds.dfi.v2.0.originalmessagesequencenumber", ftypes.UINT32, nil, nil, nil, "The Original Message Sequence Number field indicates the message sequence number of the original outbound message for the transaction being reversed")
omi_finra_finraorf_tdds_dfi_v2_0.fields.original_trade_information = ProtoField.new("Original Trade Information", "finra.finraorf.tdds.dfi.v2.0.originaltradeinformation", ftypes.STRING)
omi_finra_finraorf_tdds_dfi_v2_0.fields.price_change_indicator = ProtoField.new("Price Change Indicator", "finra.finraorf.tdds.dfi.v2.0.pricechangeindicator", ftypes.STRING, nil, nil, nil, "The Price Change Indicator field indicates if the high, low, and/or last sale prices were impacted by the current trade transaction.")
omi_finra_finraorf_tdds_dfi_v2_0.fields.report_function = ProtoField.new("Report Function", "finra.finraorf.tdds.dfi.v2.0.reportfunction", ftypes.STRING, nil, nil, nil, "This Function field denotes if the original trade report is being cancelled or was reported in error")
omi_finra_finraorf_tdds_dfi_v2_0.fields.report_volume = ProtoField.new("Report Volume", "finra.finraorf.tdds.dfi.v2.0.reportvolume", ftypes.UINT32, nil, nil, nil, "This field denotes the number of shares reported in the current Trade Report")
omi_finra_finraorf_tdds_dfi_v2_0.fields.report_volume_short = ProtoField.new("Report Volume Short", "finra.finraorf.tdds.dfi.v2.0.reportvolumeshort", ftypes.UINT24, nil, nil, nil, "This field denotes the number of shares reported in the current Trade Report")
omi_finra_finraorf_tdds_dfi_v2_0.fields.reserved_1 = ProtoField.new("Reserved 1", "finra.finraorf.tdds.dfi.v2.0.reserved1", ftypes.BYTES, nil, nil, nil, "This field will be space filled")
omi_finra_finraorf_tdds_dfi_v2_0.fields.retransmission_requester = ProtoField.new("Retransmission Requester", "finra.finraorf.tdds.dfi.v2.0.retransmissionrequester", ftypes.STRING, nil, nil, nil, "This field indicates if the message is an original transmission or retransmission")
omi_finra_finraorf_tdds_dfi_v2_0.fields.sale_condition_level_1 = ProtoField.new("Sale Condition Level 1", "finra.finraorf.tdds.dfi.v2.0.saleconditionlevel1", ftypes.STRING, nil, nil, nil, "This field is used to denote the sale condition associated with a trade transaction")
omi_finra_finraorf_tdds_dfi_v2_0.fields.sale_condition_level_2 = ProtoField.new("Sale Condition Level 2", "finra.finraorf.tdds.dfi.v2.0.saleconditionlevel2", ftypes.STRING, nil, nil, nil, "This field is reserved and may be used in the future.")
omi_finra_finraorf_tdds_dfi_v2_0.fields.sale_condition_level_3 = ProtoField.new("Sale Condition Level 3", "finra.finraorf.tdds.dfi.v2.0.saleconditionlevel3", ftypes.STRING, nil, nil, nil, "This field is used to denote the sale condition associated with a trade transaction")
omi_finra_finraorf_tdds_dfi_v2_0.fields.sale_condition_level_4 = ProtoField.new("Sale Condition Level 4", "finra.finraorf.tdds.dfi.v2.0.saleconditionlevel4", ftypes.STRING, nil, nil, nil, "This field is used to denote the sale condition associated with a trade transaction")
omi_finra_finraorf_tdds_dfi_v2_0.fields.second = ProtoField.new("Second", "finra.finraorf.tdds.dfi.v2.0.second", ftypes.UINT8, nil, nil, nil, "The second of the minute the transaction occurred")
omi_finra_finraorf_tdds_dfi_v2_0.fields.security_symbol = ProtoField.new("Security Symbol", "finra.finraorf.tdds.dfi.v2.0.securitysymbol", ftypes.STRING, nil, nil, nil, "This Security Symbol field indicates the security identifier assigned by FINRA for a given security")
omi_finra_finraorf_tdds_dfi_v2_0.fields.security_symbol_short = ProtoField.new("Security Symbol Short", "finra.finraorf.tdds.dfi.v2.0.securitysymbolshort", ftypes.STRING, nil, nil, nil, "This Security Symbol field indicates the security identifier assigned by FINRA for a given security")
omi_finra_finraorf_tdds_dfi_v2_0.fields.sellers_sale_days = ProtoField.new("Sellers Sale Days", "finra.finraorf.tdds.dfi.v2.0.sellerssaledays", ftypes.UINT8, nil, nil, nil, "this field will reflect the number of days that may elapse before delivery of the stock")
omi_finra_finraorf_tdds_dfi_v2_0.fields.session_identifier = ProtoField.new("Session Identifier", "finra.finraorf.tdds.dfi.v2.0.sessionidentifier", ftypes.STRING, nil, nil, nil, "This field indicates the market session of the message")
omi_finra_finraorf_tdds_dfi_v2_0.fields.text = ProtoField.new("Text", "finra.finraorf.tdds.dfi.v2.0.text", ftypes.STRING, nil, nil, nil, "Free-form text is used to notify data feed subscribers of corporate actions or special trading situations")
omi_finra_finraorf_tdds_dfi_v2_0.fields.total_security_volume = ProtoField.new("Total Security Volume", "finra.finraorf.tdds.dfi.v2.0.totalsecurityvolume", ftypes.UINT64, nil, nil, nil, "This field reflects the total number of shares traded during the session for the given security")
omi_finra_finraorf_tdds_dfi_v2_0.fields.trade_information = ProtoField.new("Trade Information", "finra.finraorf.tdds.dfi.v2.0.tradeinformation", ftypes.STRING)
omi_finra_finraorf_tdds_dfi_v2_0.fields.trade_message = ProtoField.new("Trade Message", "finra.finraorf.tdds.dfi.v2.0.trademessage", ftypes.STRING, nil, nil, nil, "Trade Messages Header")
omi_finra_finraorf_tdds_dfi_v2_0.fields.trade_message_type = ProtoField.new("Trade Message Type", "finra.finraorf.tdds.dfi.v2.0.trademessagetype", ftypes.STRING)
omi_finra_finraorf_tdds_dfi_v2_0.fields.trade_price = ProtoField.new("Trade Price", "finra.finraorf.tdds.dfi.v2.0.tradeprice", ftypes.STRING, nil, nil, nil, "This field indicates the trade price for the current transaction")
omi_finra_finraorf_tdds_dfi_v2_0.fields.trade_price_denominator = ProtoField.new("Trade Price Denominator", "finra.finraorf.tdds.dfi.v2.0.tradepricedenominator", ftypes.STRING, nil, nil, nil, "This field denotes the whole dollar and decimal digit composition for the Trade Price field")
omi_finra_finraorf_tdds_dfi_v2_0.fields.trade_price_short = ProtoField.new("Trade Price Short", "finra.finraorf.tdds.dfi.v2.0.tradepriceshort", ftypes.UINT24, nil, nil, nil, "This field indicates the trade price for the current transaction.")
omi_finra_finraorf_tdds_dfi_v2_0.fields.trade_summary_information = ProtoField.new("Trade Summary Information", "finra.finraorf.tdds.dfi.v2.0.tradesummaryinformation", ftypes.STRING)
omi_finra_finraorf_tdds_dfi_v2_0.fields.trading_action_reason_code = ProtoField.new("Trading Action Reason Code", "finra.finraorf.tdds.dfi.v2.0.tradingactionreasoncode", ftypes.STRING, nil, nil, nil, "The Reason Code indicates the reason for the current trading action status.")
omi_finra_finraorf_tdds_dfi_v2_0.fields.year = ProtoField.new("Year", "finra.finraorf.tdds.dfi.v2.0.year", ftypes.UINT16, nil, nil, nil, "The year the transaction occurred")

-- Finra FinraOrf Tdds Dfi 2.0 Framing
omi_finra_finraorf_tdds_dfi_v2_0.fields.message = ProtoField.new("Message", "finra.finraorf.tdds.dfi.v2.0.message", ftypes.STRING)
omi_finra_finraorf_tdds_dfi_v2_0.fields.packet = ProtoField.new("Packet", "finra.finraorf.tdds.dfi.v2.0.packet", ftypes.STRING, nil, nil, nil, "Dfi Udp Packet")

-- Finra FinraOrf Tdds 2.0 Application Messages
omi_finra_finraorf_tdds_dfi_v2_0.fields.closing_trade_summary_report_message = ProtoField.new("Closing Trade Summary Report Message", "finra.finraorf.tdds.dfi.v2.0.closingtradesummaryreportmessage", ftypes.STRING, nil, nil, nil, "The closing trade summary will reflect the daily high, low, and closing prices as well as the total volume for the security")
omi_finra_finraorf_tdds_dfi_v2_0.fields.end_of_day_message = ProtoField.new("End Of Day Message", "finra.finraorf.tdds.dfi.v2.0.endofdaymessage", ftypes.STRING, nil, nil, nil, "The End of Day control message signals the end of active message dissemination for the TDDS operational cycle")
omi_finra_finraorf_tdds_dfi_v2_0.fields.end_of_retransmission_requests_message = ProtoField.new("End Of Retransmission Requests Message", "finra.finraorf.tdds.dfi.v2.0.endofretransmissionrequestsmessage", ftypes.STRING, nil, nil, nil, "This message signals that no further retransmission requests will be honored. The End of Retransmission Requests message will be sent three times, at one-minute intervals")
omi_finra_finraorf_tdds_dfi_v2_0.fields.end_of_trade_reporting_message = ProtoField.new("End Of Trade Reporting Message", "finra.finraorf.tdds.dfi.v2.0.endoftradereportingmessage", ftypes.STRING, nil, nil, nil, "The End of Trade Reporting Control Message signals that the ORF system is closed for market participant trade transactions")
omi_finra_finraorf_tdds_dfi_v2_0.fields.end_of_transmissions_message = ProtoField.new("End Of Transmissions Message", "finra.finraorf.tdds.dfi.v2.0.endoftransmissionsmessage", ftypes.STRING, nil, nil, nil, "The End of Transmissions Message signals that there will be no further transmissions of data sent through the TDDS line.")
omi_finra_finraorf_tdds_dfi_v2_0.fields.general_administrative_message = ProtoField.new("General Administrative Message", "finra.finraorf.tdds.dfi.v2.0.generaladministrativemessage", ftypes.STRING, nil, nil, nil, "A variable length, free-form text message format will be used on an as-needed basis")
omi_finra_finraorf_tdds_dfi_v2_0.fields.line_integrity_message = ProtoField.new("Line Integrity Message", "finra.finraorf.tdds.dfi.v2.0.lineintegritymessage", ftypes.STRING, nil, nil, nil, "The Line Integrity Control Message will be transmitted at approximately one-minute intervals to verify the operational integrity of the TDDS message transmission, and will be intermixed with other messages")
omi_finra_finraorf_tdds_dfi_v2_0.fields.market_session_close_message = ProtoField.new("Market Session Close Message", "finra.finraorf.tdds.dfi.v2.0.marketsessionclosemessage", ftypes.STRING, nil, nil, nil, "The Session Close Control Message signals the closing of FINRA’s market systems for the session indicated in the Message Header")
omi_finra_finraorf_tdds_dfi_v2_0.fields.market_session_open_message = ProtoField.new("Market Session Open Message", "finra.finraorf.tdds.dfi.v2.0.marketsessionopenmessage", ftypes.STRING, nil, nil, nil, "The Market Session Open Control Message signifies the opening of FINRA’s market systems for the session indicated in the Message Header")
omi_finra_finraorf_tdds_dfi_v2_0.fields.market_wide_circuit_breaker_event_message = ProtoField.new("Market Wide Circuit Breaker Event Message", "finra.finraorf.tdds.dfi.v2.0.marketwidecircuitbreakereventmessage", ftypes.STRING, nil, nil, nil, "FINRA will disseminate this message to inform customers of an extraordinary market event trading action or a market wide circuit breaker event which will affect all security symbols for either OTCBB, Other OTC or both OTCBB and Other OTC market places")
omi_finra_finraorf_tdds_dfi_v2_0.fields.sequence_number_reset_message = ProtoField.new("Sequence Number Reset Message", "finra.finraorf.tdds.dfi.v2.0.sequencenumberresetmessage", ftypes.STRING, nil, nil, nil, "The Sequence Number Reset Message forces the resetting of the Sequence Number. The Sequence Number will either be reset to zero or to a number greater than the last number previously transmitted")
omi_finra_finraorf_tdds_dfi_v2_0.fields.start_of_day_message = ProtoField.new("Start Of Day Message", "finra.finraorf.tdds.dfi.v2.0.startofdaymessage", ftypes.STRING, nil, nil, nil, "The Start of Day control message signifies the beginning of each operational cycle for TDDS processing")
omi_finra_finraorf_tdds_dfi_v2_0.fields.trade_cancel_error_message = ProtoField.new("Trade Cancel Error Message", "finra.finraorf.tdds.dfi.v2.0.tradecancelerrormessage", ftypes.STRING, nil, nil, nil, "This message is used to notify TDDS customers if a trade report entered during the current business day, or up to the past three business days, has been canceled")
omi_finra_finraorf_tdds_dfi_v2_0.fields.trade_correction_message = ProtoField.new("Trade Correction Message", "finra.finraorf.tdds.dfi.v2.0.tradecorrectionmessage", ftypes.STRING, nil, nil, nil, "Used to notify TDDS customers if a trade report entered during the current business day, or up to the past three business days, has been modified")
omi_finra_finraorf_tdds_dfi_v2_0.fields.trade_report_long_form_message = ProtoField.new("Trade Report Long Form Message", "finra.finraorf.tdds.dfi.v2.0.tradereportlongformmessage", ftypes.STRING, nil, nil, nil, "Complete trade report")
omi_finra_finraorf_tdds_dfi_v2_0.fields.trade_report_short_form_message = ProtoField.new("Trade Report Short Form Message", "finra.finraorf.tdds.dfi.v2.0.tradereportshortformmessage", ftypes.STRING, nil, nil, nil, "Economized trade report")
omi_finra_finraorf_tdds_dfi_v2_0.fields.trading_action_message = ProtoField.new("Trading Action Message", "finra.finraorf.tdds.dfi.v2.0.tradingactionmessage", ftypes.STRING, nil, nil, nil, "FINRA will disseminate this message to inform customers of trading actions, such as halts or trading resumptions which affect individual OTCBB or Other OTC securities")

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_finra_finraorf_tdds_dfi_v2_0.experts.not_a_number = ProtoExpert.new("finra.finraorf.tdds.dfi.v2.0.notanumber", "Ascii digits field holding no number", expert.group.PROTOCOL, expert.severity.WARN)

-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Finra FinraOrf Tdds Dfi 2.0 Element Dissection Options
show.structs = true
show.application_messages = true
show.padding = false

-- Register Finra FinraOrf Tdds Dfi 2.0 Show Options
omi_finra_finraorf_tdds_dfi_v2_0.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_finra_finraorf_tdds_dfi_v2_0.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_finra_finraorf_tdds_dfi_v2_0.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")

-- Handle changed preferences
function omi_finra_finraorf_tdds_dfi_v2_0.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_finra_finraorf_tdds_dfi_v2_0.prefs.show_application_messages then
    show.application_messages = omi_finra_finraorf_tdds_dfi_v2_0.prefs.show_application_messages
  end
  if show.padding ~= omi_finra_finraorf_tdds_dfi_v2_0.prefs.show_padding then
    show.padding = omi_finra_finraorf_tdds_dfi_v2_0.prefs.show_padding
  end
  if show.structs ~= omi_finra_finraorf_tdds_dfi_v2_0.prefs.show_structs then
    show.structs = omi_finra_finraorf_tdds_dfi_v2_0.prefs.show_structs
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
-- Finra FinraOrf Tdds Dfi 2.0 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Action: used to relate the status of the individual security or marketplace

finra_finraorf_tdds_dfi_v2_0.action = {}

-- Size: Action
finra_finraorf_tdds_dfi_v2_0.action.size = 1

-- Parse: Action
finra_finraorf_tdds_dfi_v2_0.action.parse = TvbRange.string

-- Display: Action
finra_finraorf_tdds_dfi_v2_0.action.labels = {
  ["H"] = "Action: Trading Halt (H)",
  ["Q"] = "Action: Quotation Resumption (Q)",
  ["T"] = "Action: Trading Resumption (T)",
  ["X"] = "Action: Quotation And Trading Resumption (X)",
}

finra_finraorf_tdds_dfi_v2_0.action.display = function(value)
  return finra_finraorf_tdds_dfi_v2_0.action.labels[value] or "Action: Unknown("..value..")"
end

-- Dissect: Action
finra_finraorf_tdds_dfi_v2_0.action.dissect = function(buffer, offset, packet, parent)
  local length = finra_finraorf_tdds_dfi_v2_0.action.size
  local range = buffer(offset, length)
  local value = finra_finraorf_tdds_dfi_v2_0.action.parse(range)
  local display = finra_finraorf_tdds_dfi_v2_0.action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Administrative Message Type

finra_finraorf_tdds_dfi_v2_0.administrative_message_type = {}

-- Size: Administrative Message Type
finra_finraorf_tdds_dfi_v2_0.administrative_message_type.size = 1

-- Parse: Administrative Message Type
finra_finraorf_tdds_dfi_v2_0.administrative_message_type.parse = TvbRange.string

-- Display: Administrative Message Type
finra_finraorf_tdds_dfi_v2_0.administrative_message_type.labels = {
  ["A"] = "Administrative Message Type: General Administrative Message (A)",
  ["2"] = "Administrative Message Type: Closing Trade Summary Report Message (2)",
  ["H"] = "Administrative Message Type: Trading Action Message (H)",
  ["M"] = "Administrative Message Type: Market Wide Circuit Breaker Event Message (M)",
}

finra_finraorf_tdds_dfi_v2_0.administrative_message_type.display = function(value)
  return finra_finraorf_tdds_dfi_v2_0.administrative_message_type.labels[value] or "Administrative Message Type: Unknown("..value..")"
end

-- Dissect: Administrative Message Type
finra_finraorf_tdds_dfi_v2_0.administrative_message_type.dissect = function(buffer, offset, packet, parent)
  local length = finra_finraorf_tdds_dfi_v2_0.administrative_message_type.size
  local range = buffer(offset, length)
  local value = finra_finraorf_tdds_dfi_v2_0.administrative_message_type.parse(range)
  local display = finra_finraorf_tdds_dfi_v2_0.administrative_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.administrative_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- As Of Indicator: This field will be populated if the transaction being reported is an As/Of
-- trade, Reversal, Cancel or Correction from a prior business day

finra_finraorf_tdds_dfi_v2_0.as_of_indicator = {}

-- Size: As Of Indicator
finra_finraorf_tdds_dfi_v2_0.as_of_indicator.size = 1

-- Parse: As Of Indicator
finra_finraorf_tdds_dfi_v2_0.as_of_indicator.parse = TvbRange.string

-- Display: As Of Indicator
finra_finraorf_tdds_dfi_v2_0.as_of_indicator.display = function(value)
  if value == "A" then
    return "As Of Indicator: As Of (A)"
  end
  if value == "R" then
    return "As Of Indicator: Reversal (R)"
  end
  if value == " " then
    return "As Of Indicator: Current Day Transaction (<whitespace>)"
  end

  return "As Of Indicator: Unknown("..value..")"
end

-- Dissect: As Of Indicator
finra_finraorf_tdds_dfi_v2_0.as_of_indicator.dissect = function(buffer, offset, packet, parent)
  local length = finra_finraorf_tdds_dfi_v2_0.as_of_indicator.size
  local range = buffer(offset, length)
  local value = finra_finraorf_tdds_dfi_v2_0.as_of_indicator.parse(range)
  local display = finra_finraorf_tdds_dfi_v2_0.as_of_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.as_of_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Soh: start of messages

finra_finraorf_tdds_dfi_v2_0.block_soh = {}

-- Size: Block Soh
finra_finraorf_tdds_dfi_v2_0.block_soh.size = 1

-- Parse: Block Soh
finra_finraorf_tdds_dfi_v2_0.block_soh.parse = TvbRange.uint

-- Display: Block Soh
finra_finraorf_tdds_dfi_v2_0.block_soh.display = function(value)
  if value == 1 then
    return "Block Soh: Block Soh (1)"
  end

  return "Block Soh: Unknown("..value..")"
end

-- Dissect: Block Soh
finra_finraorf_tdds_dfi_v2_0.block_soh.dissect = function(buffer, offset, packet, parent)
  local length = finra_finraorf_tdds_dfi_v2_0.block_soh.size
  local range = buffer(offset, length)
  local value = finra_finraorf_tdds_dfi_v2_0.block_soh.parse(range)
  local display = finra_finraorf_tdds_dfi_v2_0.block_soh.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.block_soh, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Closing Price: This Closing Price field reflects the final last sale eligible transaction
-- reported to ORF for the security during the current business day

finra_finraorf_tdds_dfi_v2_0.closing_price = {}

-- Size: Closing Price
finra_finraorf_tdds_dfi_v2_0.closing_price.size = 12

-- Display: Closing Price
finra_finraorf_tdds_dfi_v2_0.closing_price.display = function(value)
  return "Closing Price: "..value
end

-- Dissect: Closing Price
finra_finraorf_tdds_dfi_v2_0.closing_price.dissect = function(buffer, offset, packet, parent)
  local length = finra_finraorf_tdds_dfi_v2_0.closing_price.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.closing_price, range, value, "Closing Price: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.closing_price, range, value, "Closing Price: Not Applicable")
    item:add_proto_expert_info(omi_finra_finraorf_tdds_dfi_v2_0.experts.not_a_number, "Closing Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_finraorf_tdds_dfi_v2_0.closing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.closing_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Closing Price Denominator: The Closing Price Denominator field indicates the whole dollar and
-- decimal digit composition of the Closing Price field

finra_finraorf_tdds_dfi_v2_0.closing_price_denominator = {}

-- Size: Closing Price Denominator
finra_finraorf_tdds_dfi_v2_0.closing_price_denominator.size = 1

-- Parse: Closing Price Denominator
finra_finraorf_tdds_dfi_v2_0.closing_price_denominator.parse = TvbRange.string

-- Display: Closing Price Denominator
finra_finraorf_tdds_dfi_v2_0.closing_price_denominator.display = function(value)
  return "Closing Price Denominator: "..value
end

-- Dissect: Closing Price Denominator
finra_finraorf_tdds_dfi_v2_0.closing_price_denominator.dissect = function(buffer, offset, packet, parent)
  local length = finra_finraorf_tdds_dfi_v2_0.closing_price_denominator.size
  local range = buffer(offset, length)
  local value = finra_finraorf_tdds_dfi_v2_0.closing_price_denominator.parse(range)
  local display = finra_finraorf_tdds_dfi_v2_0.closing_price_denominator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.closing_price_denominator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Closing Price Market Center: This field indicates the market center responsible for the closing
-- price

finra_finraorf_tdds_dfi_v2_0.closing_price_market_center = {}

-- Size: Closing Price Market Center
finra_finraorf_tdds_dfi_v2_0.closing_price_market_center.size = 1

-- Parse: Closing Price Market Center
finra_finraorf_tdds_dfi_v2_0.closing_price_market_center.parse = TvbRange.string

-- Display: Closing Price Market Center
finra_finraorf_tdds_dfi_v2_0.closing_price_market_center.display = function(value)
  if value == "U" then
    return "Closing Price Market Center: Otcbb (U)"
  end
  if value == "u" then
    return "Closing Price Market Center: Ootc (u)"
  end
  if value == " " then
    return "Closing Price Market Center: Not Applicable (<whitespace>)"
  end

  return "Closing Price Market Center: Unknown("..value..")"
end

-- Dissect: Closing Price Market Center
finra_finraorf_tdds_dfi_v2_0.closing_price_market_center.dissect = function(buffer, offset, packet, parent)
  local length = finra_finraorf_tdds_dfi_v2_0.closing_price_market_center.size
  local range = buffer(offset, length)
  local value = finra_finraorf_tdds_dfi_v2_0.closing_price_market_center.parse(range)
  local display = finra_finraorf_tdds_dfi_v2_0.closing_price_market_center.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.closing_price_market_center, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Control Message Type

finra_finraorf_tdds_dfi_v2_0.control_message_type = {}

-- Size: Control Message Type
finra_finraorf_tdds_dfi_v2_0.control_message_type.size = 1

-- Parse: Control Message Type
finra_finraorf_tdds_dfi_v2_0.control_message_type.parse = TvbRange.string

-- Display: Control Message Type
finra_finraorf_tdds_dfi_v2_0.control_message_type.labels = {
  ["I"] = "Control Message Type: Start Of Day Message (I)",
  ["J"] = "Control Message Type: End Of Day Message (J)",
  ["O"] = "Control Message Type: Market Session Open Message (O)",
  ["C"] = "Control Message Type: Market Session Close Message (C)",
  ["K"] = "Control Message Type: End Of Retransmission Requests Message (K)",
  ["Z"] = "Control Message Type: End Of Transmissions Message (Z)",
  ["T"] = "Control Message Type: Line Integrity Message (T)",
  ["L"] = "Control Message Type: Sequence Number Reset Message (L)",
  ["X"] = "Control Message Type: End Of Trade Reporting Message (X)",
}

finra_finraorf_tdds_dfi_v2_0.control_message_type.display = function(value)
  return finra_finraorf_tdds_dfi_v2_0.control_message_type.labels[value] or "Control Message Type: Unknown("..value..")"
end

-- Dissect: Control Message Type
finra_finraorf_tdds_dfi_v2_0.control_message_type.dissect = function(buffer, offset, packet, parent)
  local length = finra_finraorf_tdds_dfi_v2_0.control_message_type.size
  local range = buffer(offset, length)
  local value = finra_finraorf_tdds_dfi_v2_0.control_message_type.parse(range)
  local display = finra_finraorf_tdds_dfi_v2_0.control_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.control_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Currency: This field indicates the currency in which the trade transaction was reported

finra_finraorf_tdds_dfi_v2_0.currency = {}

-- Size: Currency
finra_finraorf_tdds_dfi_v2_0.currency.size = 3

-- Display: Currency
finra_finraorf_tdds_dfi_v2_0.currency.display = function(value)
  return "Currency: "..value
end

-- Dissect: Currency
finra_finraorf_tdds_dfi_v2_0.currency.dissect = function(buffer, offset, packet, parent)
  local length = finra_finraorf_tdds_dfi_v2_0.currency.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = finra_finraorf_tdds_dfi_v2_0.currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Daily High Price: This Daily High Price field indicates the highest price at which the security
-- traded during the session

finra_finraorf_tdds_dfi_v2_0.daily_high_price = {}

-- Size: Daily High Price
finra_finraorf_tdds_dfi_v2_0.daily_high_price.size = 12

-- Display: Daily High Price
finra_finraorf_tdds_dfi_v2_0.daily_high_price.display = function(value)
  return "Daily High Price: "..value
end

-- Dissect: Daily High Price
finra_finraorf_tdds_dfi_v2_0.daily_high_price.dissect = function(buffer, offset, packet, parent)
  local length = finra_finraorf_tdds_dfi_v2_0.daily_high_price.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.daily_high_price, range, value, "Daily High Price: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.daily_high_price, range, value, "Daily High Price: Not Applicable")
    item:add_proto_expert_info(omi_finra_finraorf_tdds_dfi_v2_0.experts.not_a_number, "Daily High Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_finraorf_tdds_dfi_v2_0.daily_high_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.daily_high_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Daily High Price Denominator: The Closing Price Denominator field indicates the whole dollar and
-- decimal digit composition of the Closing Price field

finra_finraorf_tdds_dfi_v2_0.daily_high_price_denominator = {}

-- Size: Daily High Price Denominator
finra_finraorf_tdds_dfi_v2_0.daily_high_price_denominator.size = 1

-- Parse: Daily High Price Denominator
finra_finraorf_tdds_dfi_v2_0.daily_high_price_denominator.parse = TvbRange.string

-- Display: Daily High Price Denominator
finra_finraorf_tdds_dfi_v2_0.daily_high_price_denominator.display = function(value)
  return "Daily High Price Denominator: "..value
end

-- Dissect: Daily High Price Denominator
finra_finraorf_tdds_dfi_v2_0.daily_high_price_denominator.dissect = function(buffer, offset, packet, parent)
  local length = finra_finraorf_tdds_dfi_v2_0.daily_high_price_denominator.size
  local range = buffer(offset, length)
  local value = finra_finraorf_tdds_dfi_v2_0.daily_high_price_denominator.parse(range)
  local display = finra_finraorf_tdds_dfi_v2_0.daily_high_price_denominator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.daily_high_price_denominator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Daily Low Price: This Daily High Price field indicates the lowest price at which the security
-- traded during the session

finra_finraorf_tdds_dfi_v2_0.daily_low_price = {}

-- Size: Daily Low Price
finra_finraorf_tdds_dfi_v2_0.daily_low_price.size = 12

-- Display: Daily Low Price
finra_finraorf_tdds_dfi_v2_0.daily_low_price.display = function(value)
  return "Daily Low Price: "..value
end

-- Dissect: Daily Low Price
finra_finraorf_tdds_dfi_v2_0.daily_low_price.dissect = function(buffer, offset, packet, parent)
  local length = finra_finraorf_tdds_dfi_v2_0.daily_low_price.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.daily_low_price, range, value, "Daily Low Price: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.daily_low_price, range, value, "Daily Low Price: Not Applicable")
    item:add_proto_expert_info(omi_finra_finraorf_tdds_dfi_v2_0.experts.not_a_number, "Daily Low Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_finraorf_tdds_dfi_v2_0.daily_low_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.daily_low_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Daily Low Price Denominator: The Closing Price Denominator field indicates the whole dollar and
-- decimal digit composition of the Closing Price field

finra_finraorf_tdds_dfi_v2_0.daily_low_price_denominator = {}

-- Size: Daily Low Price Denominator
finra_finraorf_tdds_dfi_v2_0.daily_low_price_denominator.size = 1

-- Parse: Daily Low Price Denominator
finra_finraorf_tdds_dfi_v2_0.daily_low_price_denominator.parse = TvbRange.string

-- Display: Daily Low Price Denominator
finra_finraorf_tdds_dfi_v2_0.daily_low_price_denominator.display = function(value)
  return "Daily Low Price Denominator: "..value
end

-- Dissect: Daily Low Price Denominator
finra_finraorf_tdds_dfi_v2_0.daily_low_price_denominator.dissect = function(buffer, offset, packet, parent)
  local length = finra_finraorf_tdds_dfi_v2_0.daily_low_price_denominator.size
  local range = buffer(offset, length)
  local value = finra_finraorf_tdds_dfi_v2_0.daily_low_price_denominator.parse(range)
  local display = finra_finraorf_tdds_dfi_v2_0.daily_low_price_denominator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.daily_low_price_denominator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Day: The day of the month the transaction occurred

finra_finraorf_tdds_dfi_v2_0.day = {}

-- Size: Day
finra_finraorf_tdds_dfi_v2_0.day.size = 2

-- Display: Day
finra_finraorf_tdds_dfi_v2_0.day.display = function(value)
  return "Day: "..value
end

-- Dissect: Day
finra_finraorf_tdds_dfi_v2_0.day.dissect = function(buffer, offset, packet, parent)
  local length = finra_finraorf_tdds_dfi_v2_0.day.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.day, range, value, "Day: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.day, range, value, "Day: Not Applicable")
    item:add_proto_expert_info(omi_finra_finraorf_tdds_dfi_v2_0.experts.not_a_number, "Day is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_finraorf_tdds_dfi_v2_0.day.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.day, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- High Price: The High Price field indicates the highest price at which the security traded up to
-- the current point in the trading session

finra_finraorf_tdds_dfi_v2_0.high_price = {}

-- Size: High Price
finra_finraorf_tdds_dfi_v2_0.high_price.size = 12

-- Display: High Price
finra_finraorf_tdds_dfi_v2_0.high_price.display = function(value)
  return "High Price: "..value
end

-- Dissect: High Price
finra_finraorf_tdds_dfi_v2_0.high_price.dissect = function(buffer, offset, packet, parent)
  local length = finra_finraorf_tdds_dfi_v2_0.high_price.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.high_price, range, value, "High Price: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.high_price, range, value, "High Price: Not Applicable")
    item:add_proto_expert_info(omi_finra_finraorf_tdds_dfi_v2_0.experts.not_a_number, "High Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_finraorf_tdds_dfi_v2_0.high_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.high_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- High Price Denominator: The High Price Denominator indicates the whole dollar and decimal digit
-- composition of the High Price field

finra_finraorf_tdds_dfi_v2_0.high_price_denominator = {}

-- Size: High Price Denominator
finra_finraorf_tdds_dfi_v2_0.high_price_denominator.size = 1

-- Parse: High Price Denominator
finra_finraorf_tdds_dfi_v2_0.high_price_denominator.parse = TvbRange.string

-- Display: High Price Denominator
finra_finraorf_tdds_dfi_v2_0.high_price_denominator.display = function(value)
  return "High Price Denominator: "..value
end

-- Dissect: High Price Denominator
finra_finraorf_tdds_dfi_v2_0.high_price_denominator.dissect = function(buffer, offset, packet, parent)
  local length = finra_finraorf_tdds_dfi_v2_0.high_price_denominator.size
  local range = buffer(offset, length)
  local value = finra_finraorf_tdds_dfi_v2_0.high_price_denominator.parse(range)
  local display = finra_finraorf_tdds_dfi_v2_0.high_price_denominator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.high_price_denominator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Hour: The hour of the day the transaction occurred in military time

finra_finraorf_tdds_dfi_v2_0.hour = {}

-- Size: Hour
finra_finraorf_tdds_dfi_v2_0.hour.size = 2

-- Display: Hour
finra_finraorf_tdds_dfi_v2_0.hour.display = function(value)
  return "Hour: "..value
end

-- Dissect: Hour
finra_finraorf_tdds_dfi_v2_0.hour.dissect = function(buffer, offset, packet, parent)
  local length = finra_finraorf_tdds_dfi_v2_0.hour.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.hour, range, value, "Hour: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.hour, range, value, "Hour: Not Applicable")
    item:add_proto_expert_info(omi_finra_finraorf_tdds_dfi_v2_0.experts.not_a_number, "Hour is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_finraorf_tdds_dfi_v2_0.hour.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.hour, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Sale Price: This Last Sale Price field indicates the current last sale price for the given
-- security

finra_finraorf_tdds_dfi_v2_0.last_sale_price = {}

-- Size: Last Sale Price
finra_finraorf_tdds_dfi_v2_0.last_sale_price.size = 12

-- Display: Last Sale Price
finra_finraorf_tdds_dfi_v2_0.last_sale_price.display = function(value)
  return "Last Sale Price: "..value
end

-- Dissect: Last Sale Price
finra_finraorf_tdds_dfi_v2_0.last_sale_price.dissect = function(buffer, offset, packet, parent)
  local length = finra_finraorf_tdds_dfi_v2_0.last_sale_price.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.last_sale_price, range, value, "Last Sale Price: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.last_sale_price, range, value, "Last Sale Price: Not Applicable")
    item:add_proto_expert_info(omi_finra_finraorf_tdds_dfi_v2_0.experts.not_a_number, "Last Sale Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_finraorf_tdds_dfi_v2_0.last_sale_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.last_sale_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Sale Price Denominator: The Last Sale Price Denominator field indicates the whole dollar and
-- decimal digit composition of the Last Sale Price field

finra_finraorf_tdds_dfi_v2_0.last_sale_price_denominator = {}

-- Size: Last Sale Price Denominator
finra_finraorf_tdds_dfi_v2_0.last_sale_price_denominator.size = 1

-- Parse: Last Sale Price Denominator
finra_finraorf_tdds_dfi_v2_0.last_sale_price_denominator.parse = TvbRange.string

-- Display: Last Sale Price Denominator
finra_finraorf_tdds_dfi_v2_0.last_sale_price_denominator.display = function(value)
  return "Last Sale Price Denominator: "..value
end

-- Dissect: Last Sale Price Denominator
finra_finraorf_tdds_dfi_v2_0.last_sale_price_denominator.dissect = function(buffer, offset, packet, parent)
  local length = finra_finraorf_tdds_dfi_v2_0.last_sale_price_denominator.size
  local range = buffer(offset, length)
  local value = finra_finraorf_tdds_dfi_v2_0.last_sale_price_denominator.parse(range)
  local display = finra_finraorf_tdds_dfi_v2_0.last_sale_price_denominator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.last_sale_price_denominator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Sale Price Market Center: This field indicates the market center responsible for the closing
-- price

finra_finraorf_tdds_dfi_v2_0.last_sale_price_market_center = {}

-- Size: Last Sale Price Market Center
finra_finraorf_tdds_dfi_v2_0.last_sale_price_market_center.size = 1

-- Parse: Last Sale Price Market Center
finra_finraorf_tdds_dfi_v2_0.last_sale_price_market_center.parse = TvbRange.string

-- Display: Last Sale Price Market Center
finra_finraorf_tdds_dfi_v2_0.last_sale_price_market_center.display = function(value)
  if value == "U" then
    return "Last Sale Price Market Center: Otcbb (U)"
  end
  if value == "u" then
    return "Last Sale Price Market Center: Ootc (u)"
  end
  if value == " " then
    return "Last Sale Price Market Center: Not Applicable (<whitespace>)"
  end

  return "Last Sale Price Market Center: Unknown("..value..")"
end

-- Dissect: Last Sale Price Market Center
finra_finraorf_tdds_dfi_v2_0.last_sale_price_market_center.dissect = function(buffer, offset, packet, parent)
  local length = finra_finraorf_tdds_dfi_v2_0.last_sale_price_market_center.size
  local range = buffer(offset, length)
  local value = finra_finraorf_tdds_dfi_v2_0.last_sale_price_market_center.parse(range)
  local display = finra_finraorf_tdds_dfi_v2_0.last_sale_price_market_center.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.last_sale_price_market_center, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Low Price: The Low Price field indicates the lowest price at which the security traded up to the
-- current point in the trading session

finra_finraorf_tdds_dfi_v2_0.low_price = {}

-- Size: Low Price
finra_finraorf_tdds_dfi_v2_0.low_price.size = 12

-- Display: Low Price
finra_finraorf_tdds_dfi_v2_0.low_price.display = function(value)
  return "Low Price: "..value
end

-- Dissect: Low Price
finra_finraorf_tdds_dfi_v2_0.low_price.dissect = function(buffer, offset, packet, parent)
  local length = finra_finraorf_tdds_dfi_v2_0.low_price.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.low_price, range, value, "Low Price: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.low_price, range, value, "Low Price: Not Applicable")
    item:add_proto_expert_info(omi_finra_finraorf_tdds_dfi_v2_0.experts.not_a_number, "Low Price is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_finraorf_tdds_dfi_v2_0.low_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.low_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Low Price Denominator: The Low Price Denominator field indicates the whole dollar and decimal
-- digit composition of the Low Price field

finra_finraorf_tdds_dfi_v2_0.low_price_denominator = {}

-- Size: Low Price Denominator
finra_finraorf_tdds_dfi_v2_0.low_price_denominator.size = 1

-- Parse: Low Price Denominator
finra_finraorf_tdds_dfi_v2_0.low_price_denominator.parse = TvbRange.string

-- Display: Low Price Denominator
finra_finraorf_tdds_dfi_v2_0.low_price_denominator.display = function(value)
  return "Low Price Denominator: "..value
end

-- Dissect: Low Price Denominator
finra_finraorf_tdds_dfi_v2_0.low_price_denominator.dissect = function(buffer, offset, packet, parent)
  local length = finra_finraorf_tdds_dfi_v2_0.low_price_denominator.size
  local range = buffer(offset, length)
  local value = finra_finraorf_tdds_dfi_v2_0.low_price_denominator.parse(range)
  local display = finra_finraorf_tdds_dfi_v2_0.low_price_denominator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.low_price_denominator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Center Originator Id: This field indicates the market center or system that originated the
-- message that follows

finra_finraorf_tdds_dfi_v2_0.market_center_originator_id = {}

-- Size: Market Center Originator Id
finra_finraorf_tdds_dfi_v2_0.market_center_originator_id.size = 2

-- Display: Market Center Originator Id
finra_finraorf_tdds_dfi_v2_0.market_center_originator_id.labels = {
  ["E"] = "Market Center Originator Id: Market Center Independent (E)",
  ["U"] = "Market Center Originator Id: Otc Bulletin Board (U)",
  ["u"] = "Market Center Originator Id: Other Otc Security (u)",
  ["F"] = "Market Center Originator Id: Otcbb And Ootc (F)",
}

finra_finraorf_tdds_dfi_v2_0.market_center_originator_id.display = function(value)
  return finra_finraorf_tdds_dfi_v2_0.market_center_originator_id.labels[value] or "Market Center Originator Id: Unknown("..value..")"
end

-- Dissect: Market Center Originator Id
finra_finraorf_tdds_dfi_v2_0.market_center_originator_id.dissect = function(buffer, offset, packet, parent)
  local length = finra_finraorf_tdds_dfi_v2_0.market_center_originator_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = finra_finraorf_tdds_dfi_v2_0.market_center_originator_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.market_center_originator_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Wide Circuit Breaker Reason Code: The Reason Code indicates the reason for the current
-- trading action status.

finra_finraorf_tdds_dfi_v2_0.market_wide_circuit_breaker_reason_code = {}

-- Size: Market Wide Circuit Breaker Reason Code
finra_finraorf_tdds_dfi_v2_0.market_wide_circuit_breaker_reason_code.size = 6

-- Display: Market Wide Circuit Breaker Reason Code
finra_finraorf_tdds_dfi_v2_0.market_wide_circuit_breaker_reason_code.display = function(value)
  if value == "U4" then
    return "Market Wide Circuit Breaker Reason Code: Extraordinary Market Condition Emc Halt (U4)"
  end
  if value == "U5" then
    return "Market Wide Circuit Breaker Reason Code: Market Wide Circuit Breaker Mwcb Halt (U5)"
  end
  if value == "C13" then
    return "Market Wide Circuit Breaker Reason Code: Quote Resume For Emc Or Mwcb (C13)"
  end
  if value == "C14" then
    return "Market Wide Circuit Breaker Reason Code: Quote And Trade Resume For Emc Or Mwcb (C14)"
  end
  if value == "" then
    return "Market Wide Circuit Breaker Reason Code: Reason Code Not Available (<whitespace>)"
  end

  return "Market Wide Circuit Breaker Reason Code: Unknown("..value..")"
end

-- Dissect: Market Wide Circuit Breaker Reason Code
finra_finraorf_tdds_dfi_v2_0.market_wide_circuit_breaker_reason_code.dissect = function(buffer, offset, packet, parent)
  local length = finra_finraorf_tdds_dfi_v2_0.market_wide_circuit_breaker_reason_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = finra_finraorf_tdds_dfi_v2_0.market_wide_circuit_breaker_reason_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.market_wide_circuit_breaker_reason_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Category

finra_finraorf_tdds_dfi_v2_0.message_category = {}

-- Size: Message Category
finra_finraorf_tdds_dfi_v2_0.message_category.size = 1

-- Parse: Message Category
finra_finraorf_tdds_dfi_v2_0.message_category.parse = TvbRange.string

-- Display: Message Category
finra_finraorf_tdds_dfi_v2_0.message_category.labels = {
  ["T"] = "Message Category: Trade (T)",
  ["A"] = "Message Category: Administrative (A)",
  ["C"] = "Message Category: Control (C)",
}

finra_finraorf_tdds_dfi_v2_0.message_category.display = function(value)
  return finra_finraorf_tdds_dfi_v2_0.message_category.labels[value] or "Message Category: Unknown("..value..")"
end

-- Dissect: Message Category
finra_finraorf_tdds_dfi_v2_0.message_category.dissect = function(buffer, offset, packet, parent)
  local length = finra_finraorf_tdds_dfi_v2_0.message_category.size
  local range = buffer(offset, length)
  local value = finra_finraorf_tdds_dfi_v2_0.message_category.parse(range)
  local display = finra_finraorf_tdds_dfi_v2_0.message_category.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.message_category, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Separator

finra_finraorf_tdds_dfi_v2_0.message_separator = {}

-- Size: Message Separator
finra_finraorf_tdds_dfi_v2_0.message_separator.size = 1

-- Parse: Message Separator
finra_finraorf_tdds_dfi_v2_0.message_separator.parse = TvbRange.uint

-- Display: Message Separator
finra_finraorf_tdds_dfi_v2_0.message_separator.labels = {
  [31] = "Message Separator: Unit Separator (31)",
  [3] = "Message Separator: End Of Text (3)",
}

finra_finraorf_tdds_dfi_v2_0.message_separator.display = function(value)
  return finra_finraorf_tdds_dfi_v2_0.message_separator.labels[value] or "Message Separator: Unknown("..value..")"
end

-- Dissect: Message Separator
finra_finraorf_tdds_dfi_v2_0.message_separator.dissect = function(buffer, offset, packet, parent)
  local length = finra_finraorf_tdds_dfi_v2_0.message_separator.size
  local range = buffer(offset, length)
  local value = finra_finraorf_tdds_dfi_v2_0.message_separator.parse(range)
  local display = finra_finraorf_tdds_dfi_v2_0.message_separator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.message_separator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Sequence Number: Message Sequence Number, at the beginning of each operational cycle,
-- this number will be set to 00000000 of each data channel

finra_finraorf_tdds_dfi_v2_0.message_sequence_number = {}

-- Size: Message Sequence Number
finra_finraorf_tdds_dfi_v2_0.message_sequence_number.size = 8

-- Display: Message Sequence Number
finra_finraorf_tdds_dfi_v2_0.message_sequence_number.display = function(value)
  return "Message Sequence Number: "..value
end

-- Dissect: Message Sequence Number
finra_finraorf_tdds_dfi_v2_0.message_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = finra_finraorf_tdds_dfi_v2_0.message_sequence_number.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.message_sequence_number, range, value, "Message Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.message_sequence_number, range, value, "Message Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_finra_finraorf_tdds_dfi_v2_0.experts.not_a_number, "Message Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_finraorf_tdds_dfi_v2_0.message_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.message_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Millisecond: Participant or Processor that generated the message

finra_finraorf_tdds_dfi_v2_0.millisecond = {}

-- Size: Millisecond
finra_finraorf_tdds_dfi_v2_0.millisecond.size = 3

-- Display: Millisecond
finra_finraorf_tdds_dfi_v2_0.millisecond.display = function(value)
  return "Millisecond: "..value
end

-- Dissect: Millisecond
finra_finraorf_tdds_dfi_v2_0.millisecond.dissect = function(buffer, offset, packet, parent)
  local length = finra_finraorf_tdds_dfi_v2_0.millisecond.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.millisecond, range, value, "Millisecond: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.millisecond, range, value, "Millisecond: Not Applicable")
    item:add_proto_expert_info(omi_finra_finraorf_tdds_dfi_v2_0.experts.not_a_number, "Millisecond is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_finraorf_tdds_dfi_v2_0.millisecond.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.millisecond, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Minute: The minute of the hour the transaction occurred.

finra_finraorf_tdds_dfi_v2_0.minute = {}

-- Size: Minute
finra_finraorf_tdds_dfi_v2_0.minute.size = 2

-- Display: Minute
finra_finraorf_tdds_dfi_v2_0.minute.display = function(value)
  return "Minute: "..value
end

-- Dissect: Minute
finra_finraorf_tdds_dfi_v2_0.minute.dissect = function(buffer, offset, packet, parent)
  local length = finra_finraorf_tdds_dfi_v2_0.minute.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.minute, range, value, "Minute: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.minute, range, value, "Minute: Not Applicable")
    item:add_proto_expert_info(omi_finra_finraorf_tdds_dfi_v2_0.experts.not_a_number, "Minute is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_finraorf_tdds_dfi_v2_0.minute.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.minute, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Month: The month the transaction occurred

finra_finraorf_tdds_dfi_v2_0.month = {}

-- Size: Month
finra_finraorf_tdds_dfi_v2_0.month.size = 2

-- Display: Month
finra_finraorf_tdds_dfi_v2_0.month.display = function(value)
  return "Month: "..value
end

-- Dissect: Month
finra_finraorf_tdds_dfi_v2_0.month.dissect = function(buffer, offset, packet, parent)
  local length = finra_finraorf_tdds_dfi_v2_0.month.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.month, range, value, "Month: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.month, range, value, "Month: Not Applicable")
    item:add_proto_expert_info(omi_finra_finraorf_tdds_dfi_v2_0.experts.not_a_number, "Month is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_finraorf_tdds_dfi_v2_0.month.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.month, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Net Change Amount: The Net Change Amount field reflects the absolute value of the difference
-- between the current closing price and the adjusted previous day’s closing price

finra_finraorf_tdds_dfi_v2_0.net_change_amount = {}

-- Size: Net Change Amount
finra_finraorf_tdds_dfi_v2_0.net_change_amount.size = 12

-- Display: Net Change Amount
finra_finraorf_tdds_dfi_v2_0.net_change_amount.display = function(value)
  return "Net Change Amount: "..value
end

-- Dissect: Net Change Amount
finra_finraorf_tdds_dfi_v2_0.net_change_amount.dissect = function(buffer, offset, packet, parent)
  local length = finra_finraorf_tdds_dfi_v2_0.net_change_amount.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.net_change_amount, range, value, "Net Change Amount: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.net_change_amount, range, value, "Net Change Amount: Not Applicable")
    item:add_proto_expert_info(omi_finra_finraorf_tdds_dfi_v2_0.experts.not_a_number, "Net Change Amount is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_finraorf_tdds_dfi_v2_0.net_change_amount.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.net_change_amount, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Net Change Denominator: The Net Change Denominator indicates the whole dollar and decimal digit
-- composition of the Net Change Amount field

finra_finraorf_tdds_dfi_v2_0.net_change_denominator = {}

-- Size: Net Change Denominator
finra_finraorf_tdds_dfi_v2_0.net_change_denominator.size = 1

-- Parse: Net Change Denominator
finra_finraorf_tdds_dfi_v2_0.net_change_denominator.parse = TvbRange.string

-- Display: Net Change Denominator
finra_finraorf_tdds_dfi_v2_0.net_change_denominator.display = function(value)
  return "Net Change Denominator: "..value
end

-- Dissect: Net Change Denominator
finra_finraorf_tdds_dfi_v2_0.net_change_denominator.dissect = function(buffer, offset, packet, parent)
  local length = finra_finraorf_tdds_dfi_v2_0.net_change_denominator.size
  local range = buffer(offset, length)
  local value = finra_finraorf_tdds_dfi_v2_0.net_change_denominator.parse(range)
  local display = finra_finraorf_tdds_dfi_v2_0.net_change_denominator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.net_change_denominator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Net Change Direction: This field indicates the direction of net change field

finra_finraorf_tdds_dfi_v2_0.net_change_direction = {}

-- Size: Net Change Direction
finra_finraorf_tdds_dfi_v2_0.net_change_direction.size = 1

-- Parse: Net Change Direction
finra_finraorf_tdds_dfi_v2_0.net_change_direction.parse = TvbRange.string

-- Display: Net Change Direction
finra_finraorf_tdds_dfi_v2_0.net_change_direction.display = function(value)
  if value == "+" then
    return "Net Change Direction: Positive Or Zero Net Change (+)"
  end
  if value == "-" then
    return "Net Change Direction: Negative Net Change (-)"
  end
  if value == " " then
    return "Net Change Direction: No Trade Or Unaffected (<whitespace>)"
  end

  return "Net Change Direction: Unknown("..value..")"
end

-- Dissect: Net Change Direction
finra_finraorf_tdds_dfi_v2_0.net_change_direction.dissect = function(buffer, offset, packet, parent)
  local length = finra_finraorf_tdds_dfi_v2_0.net_change_direction.size
  local range = buffer(offset, length)
  local value = finra_finraorf_tdds_dfi_v2_0.net_change_direction.parse(range)
  local display = finra_finraorf_tdds_dfi_v2_0.net_change_direction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.net_change_direction, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Message Sequence Number: The Original Message Sequence Number field indicates the
-- message sequence number of the original outbound message for the transaction being reversed

finra_finraorf_tdds_dfi_v2_0.original_message_sequence_number = {}

-- Size: Original Message Sequence Number
finra_finraorf_tdds_dfi_v2_0.original_message_sequence_number.size = 8

-- Display: Original Message Sequence Number
finra_finraorf_tdds_dfi_v2_0.original_message_sequence_number.display = function(value)
  return "Original Message Sequence Number: "..value
end

-- Dissect: Original Message Sequence Number
finra_finraorf_tdds_dfi_v2_0.original_message_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = finra_finraorf_tdds_dfi_v2_0.original_message_sequence_number.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.original_message_sequence_number, range, value, "Original Message Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.original_message_sequence_number, range, value, "Original Message Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_finra_finraorf_tdds_dfi_v2_0.experts.not_a_number, "Original Message Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_finraorf_tdds_dfi_v2_0.original_message_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.original_message_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Change Indicator: The Price Change Indicator field indicates if the high, low, and/or last
-- sale prices were impacted by the current trade transaction.

finra_finraorf_tdds_dfi_v2_0.price_change_indicator = {}

-- Size: Price Change Indicator
finra_finraorf_tdds_dfi_v2_0.price_change_indicator.size = 1

-- Parse: Price Change Indicator
finra_finraorf_tdds_dfi_v2_0.price_change_indicator.parse = TvbRange.string

-- Display: Price Change Indicator
finra_finraorf_tdds_dfi_v2_0.price_change_indicator.labels = {
  ["0"] = "Price Change Indicator: No Price Change (0)",
  ["1"] = "Price Change Indicator: Last Price Changed (1)",
  ["2"] = "Price Change Indicator: Low Price Changed (2)",
  ["3"] = "Price Change Indicator: Last And Low Prices Changed (3)",
  ["4"] = "Price Change Indicator: High Price Changed (4)",
  ["5"] = "Price Change Indicator: Last And High Prices Changed (5)",
  ["6"] = "Price Change Indicator: High And Low Prices Changed (6)",
  ["7"] = "Price Change Indicator: All Prices Changed (7)",
}

finra_finraorf_tdds_dfi_v2_0.price_change_indicator.display = function(value)
  return finra_finraorf_tdds_dfi_v2_0.price_change_indicator.labels[value] or "Price Change Indicator: Unknown("..value..")"
end

-- Dissect: Price Change Indicator
finra_finraorf_tdds_dfi_v2_0.price_change_indicator.dissect = function(buffer, offset, packet, parent)
  local length = finra_finraorf_tdds_dfi_v2_0.price_change_indicator.size
  local range = buffer(offset, length)
  local value = finra_finraorf_tdds_dfi_v2_0.price_change_indicator.parse(range)
  local display = finra_finraorf_tdds_dfi_v2_0.price_change_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.price_change_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Report Function: This Function field denotes if the original trade report is being cancelled or
-- was reported in error

finra_finraorf_tdds_dfi_v2_0.report_function = {}

-- Size: Report Function
finra_finraorf_tdds_dfi_v2_0.report_function.size = 1

-- Parse: Report Function
finra_finraorf_tdds_dfi_v2_0.report_function.parse = TvbRange.string

-- Display: Report Function
finra_finraorf_tdds_dfi_v2_0.report_function.labels = {
  ["C"] = "Report Function: Cancel (C)",
  ["E"] = "Report Function: Error (E)",
  ["N"] = "Report Function: Correction (N)",
}

finra_finraorf_tdds_dfi_v2_0.report_function.display = function(value)
  return finra_finraorf_tdds_dfi_v2_0.report_function.labels[value] or "Report Function: Unknown("..value..")"
end

-- Dissect: Report Function
finra_finraorf_tdds_dfi_v2_0.report_function.dissect = function(buffer, offset, packet, parent)
  local length = finra_finraorf_tdds_dfi_v2_0.report_function.size
  local range = buffer(offset, length)
  local value = finra_finraorf_tdds_dfi_v2_0.report_function.parse(range)
  local display = finra_finraorf_tdds_dfi_v2_0.report_function.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.report_function, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Report Volume: This field denotes the number of shares reported in the current Trade Report

finra_finraorf_tdds_dfi_v2_0.report_volume = {}

-- Size: Report Volume
finra_finraorf_tdds_dfi_v2_0.report_volume.size = 8

-- Display: Report Volume
finra_finraorf_tdds_dfi_v2_0.report_volume.display = function(value)
  return "Report Volume: "..value
end

-- Dissect: Report Volume
finra_finraorf_tdds_dfi_v2_0.report_volume.dissect = function(buffer, offset, packet, parent)
  local length = finra_finraorf_tdds_dfi_v2_0.report_volume.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.report_volume, range, value, "Report Volume: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.report_volume, range, value, "Report Volume: Not Applicable")
    item:add_proto_expert_info(omi_finra_finraorf_tdds_dfi_v2_0.experts.not_a_number, "Report Volume is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_finraorf_tdds_dfi_v2_0.report_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.report_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Report Volume Short: This field denotes the number of shares reported in the current Trade Report

finra_finraorf_tdds_dfi_v2_0.report_volume_short = {}

-- Size: Report Volume Short
finra_finraorf_tdds_dfi_v2_0.report_volume_short.size = 6

-- Display: Report Volume Short
finra_finraorf_tdds_dfi_v2_0.report_volume_short.display = function(value)
  return "Report Volume Short: "..value
end

-- Dissect: Report Volume Short
finra_finraorf_tdds_dfi_v2_0.report_volume_short.dissect = function(buffer, offset, packet, parent)
  local length = finra_finraorf_tdds_dfi_v2_0.report_volume_short.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.report_volume_short, range, value, "Report Volume Short: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.report_volume_short, range, value, "Report Volume Short: Not Applicable")
    item:add_proto_expert_info(omi_finra_finraorf_tdds_dfi_v2_0.experts.not_a_number, "Report Volume Short is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_finraorf_tdds_dfi_v2_0.report_volume_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.report_volume_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 1: This field will be space filled

finra_finraorf_tdds_dfi_v2_0.reserved_1 = {}

-- Size: Reserved 1
finra_finraorf_tdds_dfi_v2_0.reserved_1.size = 1

-- Parse: Reserved 1
finra_finraorf_tdds_dfi_v2_0.reserved_1.parse = TvbRange.bytes

-- Display: Reserved 1
finra_finraorf_tdds_dfi_v2_0.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
finra_finraorf_tdds_dfi_v2_0.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = finra_finraorf_tdds_dfi_v2_0.reserved_1.size
  local range = buffer(offset, length)
  local value = finra_finraorf_tdds_dfi_v2_0.reserved_1.parse(range):tohex(false, " ")
  local display = finra_finraorf_tdds_dfi_v2_0.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.reserved_1, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Retransmission Requester: This field indicates if the message is an original transmission or
-- retransmission

finra_finraorf_tdds_dfi_v2_0.retransmission_requester = {}

-- Size: Retransmission Requester
finra_finraorf_tdds_dfi_v2_0.retransmission_requester.size = 2

-- Display: Retransmission Requester
finra_finraorf_tdds_dfi_v2_0.retransmission_requester.display = function(value)
  return "Retransmission Requester: "..value
end

-- Dissect: Retransmission Requester
finra_finraorf_tdds_dfi_v2_0.retransmission_requester.dissect = function(buffer, offset, packet, parent)
  local length = finra_finraorf_tdds_dfi_v2_0.retransmission_requester.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = finra_finraorf_tdds_dfi_v2_0.retransmission_requester.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.retransmission_requester, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sale Condition Level 1: This field is used to denote the sale condition associated with a trade
-- transaction

finra_finraorf_tdds_dfi_v2_0.sale_condition_level_1 = {}

-- Size: Sale Condition Level 1
finra_finraorf_tdds_dfi_v2_0.sale_condition_level_1.size = 1

-- Parse: Sale Condition Level 1
finra_finraorf_tdds_dfi_v2_0.sale_condition_level_1.parse = TvbRange.string

-- Display: Sale Condition Level 1
finra_finraorf_tdds_dfi_v2_0.sale_condition_level_1.labels = {
  ["@"] = "Sale Condition Level 1: Regular Trade (@)",
  ["C"] = "Sale Condition Level 1: Cash Trade (C)",
  ["N"] = "Sale Condition Level 1: Next Day (N)",
  ["R"] = "Sale Condition Level 1: Seller (R)",
}

finra_finraorf_tdds_dfi_v2_0.sale_condition_level_1.display = function(value)
  return finra_finraorf_tdds_dfi_v2_0.sale_condition_level_1.labels[value] or "Sale Condition Level 1: Unknown("..value..")"
end

-- Dissect: Sale Condition Level 1
finra_finraorf_tdds_dfi_v2_0.sale_condition_level_1.dissect = function(buffer, offset, packet, parent)
  local length = finra_finraorf_tdds_dfi_v2_0.sale_condition_level_1.size
  local range = buffer(offset, length)
  local value = finra_finraorf_tdds_dfi_v2_0.sale_condition_level_1.parse(range)
  local display = finra_finraorf_tdds_dfi_v2_0.sale_condition_level_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.sale_condition_level_1, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sale Condition Level 2: This field is reserved and may be used in the future.

finra_finraorf_tdds_dfi_v2_0.sale_condition_level_2 = {}

-- Size: Sale Condition Level 2
finra_finraorf_tdds_dfi_v2_0.sale_condition_level_2.size = 1

-- Parse: Sale Condition Level 2
finra_finraorf_tdds_dfi_v2_0.sale_condition_level_2.parse = TvbRange.string

-- Display: Sale Condition Level 2
finra_finraorf_tdds_dfi_v2_0.sale_condition_level_2.display = function(value)
  return "Sale Condition Level 2: "..value
end

-- Dissect: Sale Condition Level 2
finra_finraorf_tdds_dfi_v2_0.sale_condition_level_2.dissect = function(buffer, offset, packet, parent)
  local length = finra_finraorf_tdds_dfi_v2_0.sale_condition_level_2.size
  local range = buffer(offset, length)
  local value = finra_finraorf_tdds_dfi_v2_0.sale_condition_level_2.parse(range)
  local display = finra_finraorf_tdds_dfi_v2_0.sale_condition_level_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.sale_condition_level_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sale Condition Level 3: This field is used to denote the sale condition associated with a trade
-- transaction

finra_finraorf_tdds_dfi_v2_0.sale_condition_level_3 = {}

-- Size: Sale Condition Level 3
finra_finraorf_tdds_dfi_v2_0.sale_condition_level_3.size = 1

-- Parse: Sale Condition Level 3
finra_finraorf_tdds_dfi_v2_0.sale_condition_level_3.parse = TvbRange.string

-- Display: Sale Condition Level 3
finra_finraorf_tdds_dfi_v2_0.sale_condition_level_3.display = function(value)
  if value == "T" then
    return "Sale Condition Level 3: Executed Outside Normal Market Hours (T)"
  end
  if value == "U" then
    return "Sale Condition Level 3: Executed Outside Normal Market Hours And Trade Reported Late (U)"
  end
  if value == "Z" then
    return "Sale Condition Level 3: Executed During Normal Market Hours And Trade Reported Late (Z)"
  end
  if value == " " then
    return "Sale Condition Level 3: Not Available (<whitespace>)"
  end

  return "Sale Condition Level 3: Unknown("..value..")"
end

-- Dissect: Sale Condition Level 3
finra_finraorf_tdds_dfi_v2_0.sale_condition_level_3.dissect = function(buffer, offset, packet, parent)
  local length = finra_finraorf_tdds_dfi_v2_0.sale_condition_level_3.size
  local range = buffer(offset, length)
  local value = finra_finraorf_tdds_dfi_v2_0.sale_condition_level_3.parse(range)
  local display = finra_finraorf_tdds_dfi_v2_0.sale_condition_level_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.sale_condition_level_3, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sale Condition Level 4: This field is used to denote the sale condition associated with a trade
-- transaction

finra_finraorf_tdds_dfi_v2_0.sale_condition_level_4 = {}

-- Size: Sale Condition Level 4
finra_finraorf_tdds_dfi_v2_0.sale_condition_level_4.size = 1

-- Parse: Sale Condition Level 4
finra_finraorf_tdds_dfi_v2_0.sale_condition_level_4.parse = TvbRange.string

-- Display: Sale Condition Level 4
finra_finraorf_tdds_dfi_v2_0.sale_condition_level_4.display = function(value)
  if value == "I" then
    return "Sale Condition Level 4: Odd Lot Trade (I)"
  end
  if value == "P" then
    return "Sale Condition Level 4: Prior Reference Price (P)"
  end
  if value == "W" then
    return "Sale Condition Level 4: Average Price Trade (W)"
  end
  if value == " " then
    return "Sale Condition Level 4: Not Available (<whitespace>)"
  end

  return "Sale Condition Level 4: Unknown("..value..")"
end

-- Dissect: Sale Condition Level 4
finra_finraorf_tdds_dfi_v2_0.sale_condition_level_4.dissect = function(buffer, offset, packet, parent)
  local length = finra_finraorf_tdds_dfi_v2_0.sale_condition_level_4.size
  local range = buffer(offset, length)
  local value = finra_finraorf_tdds_dfi_v2_0.sale_condition_level_4.parse(range)
  local display = finra_finraorf_tdds_dfi_v2_0.sale_condition_level_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.sale_condition_level_4, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Second: The second of the minute the transaction occurred

finra_finraorf_tdds_dfi_v2_0.second = {}

-- Size: Second
finra_finraorf_tdds_dfi_v2_0.second.size = 2

-- Display: Second
finra_finraorf_tdds_dfi_v2_0.second.display = function(value)
  return "Second: "..value
end

-- Dissect: Second
finra_finraorf_tdds_dfi_v2_0.second.dissect = function(buffer, offset, packet, parent)
  local length = finra_finraorf_tdds_dfi_v2_0.second.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.second, range, value, "Second: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.second, range, value, "Second: Not Applicable")
    item:add_proto_expert_info(omi_finra_finraorf_tdds_dfi_v2_0.experts.not_a_number, "Second is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_finraorf_tdds_dfi_v2_0.second.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.second, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Symbol: This Security Symbol field indicates the security identifier assigned by FINRA
-- for a given security

finra_finraorf_tdds_dfi_v2_0.security_symbol = {}

-- Size: Security Symbol
finra_finraorf_tdds_dfi_v2_0.security_symbol.size = 14

-- Display: Security Symbol
finra_finraorf_tdds_dfi_v2_0.security_symbol.display = function(value)
  return "Security Symbol: "..value
end

-- Dissect: Security Symbol
finra_finraorf_tdds_dfi_v2_0.security_symbol.dissect = function(buffer, offset, packet, parent)
  local length = finra_finraorf_tdds_dfi_v2_0.security_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = finra_finraorf_tdds_dfi_v2_0.security_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.security_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Symbol Short: This Security Symbol field indicates the security identifier assigned by
-- FINRA for a given security

finra_finraorf_tdds_dfi_v2_0.security_symbol_short = {}

-- Size: Security Symbol Short
finra_finraorf_tdds_dfi_v2_0.security_symbol_short.size = 5

-- Display: Security Symbol Short
finra_finraorf_tdds_dfi_v2_0.security_symbol_short.display = function(value)
  return "Security Symbol Short: "..value
end

-- Dissect: Security Symbol Short
finra_finraorf_tdds_dfi_v2_0.security_symbol_short.dissect = function(buffer, offset, packet, parent)
  local length = finra_finraorf_tdds_dfi_v2_0.security_symbol_short.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = finra_finraorf_tdds_dfi_v2_0.security_symbol_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.security_symbol_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sellers Sale Days: this field will reflect the number of days that may elapse before delivery of
-- the stock

finra_finraorf_tdds_dfi_v2_0.sellers_sale_days = {}

-- Size: Sellers Sale Days
finra_finraorf_tdds_dfi_v2_0.sellers_sale_days.size = 2

-- Display: Sellers Sale Days
finra_finraorf_tdds_dfi_v2_0.sellers_sale_days.display = function(value)
  return "Sellers Sale Days: "..value
end

-- Dissect: Sellers Sale Days
finra_finraorf_tdds_dfi_v2_0.sellers_sale_days.dissect = function(buffer, offset, packet, parent)
  local length = finra_finraorf_tdds_dfi_v2_0.sellers_sale_days.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.sellers_sale_days, range, value, "Sellers Sale Days: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.sellers_sale_days, range, value, "Sellers Sale Days: Not Applicable")
    item:add_proto_expert_info(omi_finra_finraorf_tdds_dfi_v2_0.experts.not_a_number, "Sellers Sale Days is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_finraorf_tdds_dfi_v2_0.sellers_sale_days.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.sellers_sale_days, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Identifier: This field indicates the market session of the message

finra_finraorf_tdds_dfi_v2_0.session_identifier = {}

-- Size: Session Identifier
finra_finraorf_tdds_dfi_v2_0.session_identifier.size = 1

-- Parse: Session Identifier
finra_finraorf_tdds_dfi_v2_0.session_identifier.parse = TvbRange.string

-- Display: Session Identifier
finra_finraorf_tdds_dfi_v2_0.session_identifier.labels = {
  ["A"] = "Session Identifier: All Market Sessions Or Session Independent (A)",
  ["U"] = "Session Identifier: Us Market Session (U)",
}

finra_finraorf_tdds_dfi_v2_0.session_identifier.display = function(value)
  return finra_finraorf_tdds_dfi_v2_0.session_identifier.labels[value] or "Session Identifier: Unknown("..value..")"
end

-- Dissect: Session Identifier
finra_finraorf_tdds_dfi_v2_0.session_identifier.dissect = function(buffer, offset, packet, parent)
  local length = finra_finraorf_tdds_dfi_v2_0.session_identifier.size
  local range = buffer(offset, length)
  local value = finra_finraorf_tdds_dfi_v2_0.session_identifier.parse(range)
  local display = finra_finraorf_tdds_dfi_v2_0.session_identifier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.session_identifier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Text: Free-form text is used to notify data feed subscribers of corporate actions or special
-- trading situations

finra_finraorf_tdds_dfi_v2_0.text = {}

-- Size: Text
finra_finraorf_tdds_dfi_v2_0.text.size = function(buffer, offset)
  local maximum = math.min(300, buffer:len() - offset)
  local length = 0
  while length < maximum do
    local byte = buffer(offset + length, 1):uint()
    if byte == 31 or byte == 3 then
      break
    end
    length = length + 1
  end

  return length
end

-- Display: Text
finra_finraorf_tdds_dfi_v2_0.text.display = function(value)
  -- Check if field has value
  if value == "" then
    return "Text: No Value"
  end

  return "Text: "..value
end

-- Dissect: Text
finra_finraorf_tdds_dfi_v2_0.text.dissect = function(buffer, offset, packet, parent)
  local length = finra_finraorf_tdds_dfi_v2_0.text.size(buffer, offset)
  local range = buffer(offset, length)
  local value = range:string()
  local display = finra_finraorf_tdds_dfi_v2_0.text.display(value, packet, parent)

  tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.text, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Total Security Volume: This field reflects the total number of shares traded during the session
-- for the given security

finra_finraorf_tdds_dfi_v2_0.total_security_volume = {}

-- Size: Total Security Volume
finra_finraorf_tdds_dfi_v2_0.total_security_volume.size = 11

-- Display: Total Security Volume
finra_finraorf_tdds_dfi_v2_0.total_security_volume.display = function(value)
  return "Total Security Volume: "..value
end

-- Dissect: Total Security Volume
finra_finraorf_tdds_dfi_v2_0.total_security_volume.dissect = function(buffer, offset, packet, parent)
  local length = finra_finraorf_tdds_dfi_v2_0.total_security_volume.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.total_security_volume, range, value, "Total Security Volume: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.total_security_volume, range, value, "Total Security Volume: Not Applicable")
    item:add_proto_expert_info(omi_finra_finraorf_tdds_dfi_v2_0.experts.not_a_number, "Total Security Volume is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_finraorf_tdds_dfi_v2_0.total_security_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.total_security_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Message Type

finra_finraorf_tdds_dfi_v2_0.trade_message_type = {}

-- Size: Trade Message Type
finra_finraorf_tdds_dfi_v2_0.trade_message_type.size = 1

-- Parse: Trade Message Type
finra_finraorf_tdds_dfi_v2_0.trade_message_type.parse = TvbRange.string

-- Display: Trade Message Type
finra_finraorf_tdds_dfi_v2_0.trade_message_type.labels = {
  ["5"] = "Trade Message Type: Trade Report Short Form Message (5)",
  ["6"] = "Trade Message Type: Trade Report Long Form Message (6)",
  ["7"] = "Trade Message Type: Trade Cancel Error Message (7)",
  ["8"] = "Trade Message Type: Trade Correction Message (8)",
}

finra_finraorf_tdds_dfi_v2_0.trade_message_type.display = function(value)
  return finra_finraorf_tdds_dfi_v2_0.trade_message_type.labels[value] or "Trade Message Type: Unknown("..value..")"
end

-- Dissect: Trade Message Type
finra_finraorf_tdds_dfi_v2_0.trade_message_type.dissect = function(buffer, offset, packet, parent)
  local length = finra_finraorf_tdds_dfi_v2_0.trade_message_type.size
  local range = buffer(offset, length)
  local value = finra_finraorf_tdds_dfi_v2_0.trade_message_type.parse(range)
  local display = finra_finraorf_tdds_dfi_v2_0.trade_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.trade_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Price: This field indicates the trade price for the current transaction

finra_finraorf_tdds_dfi_v2_0.trade_price = {}

-- Size: Trade Price
finra_finraorf_tdds_dfi_v2_0.trade_price.size = 12

-- Display: Trade Price
finra_finraorf_tdds_dfi_v2_0.trade_price.display = function(value)
  return "Trade Price: "..value
end

-- Dissect: Trade Price
finra_finraorf_tdds_dfi_v2_0.trade_price.dissect = function(buffer, offset, packet, parent)
  local length = finra_finraorf_tdds_dfi_v2_0.trade_price.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = finra_finraorf_tdds_dfi_v2_0.trade_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.trade_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Price Denominator: This field denotes the whole dollar and decimal digit composition for
-- the Trade Price field

finra_finraorf_tdds_dfi_v2_0.trade_price_denominator = {}

-- Size: Trade Price Denominator
finra_finraorf_tdds_dfi_v2_0.trade_price_denominator.size = 1

-- Parse: Trade Price Denominator
finra_finraorf_tdds_dfi_v2_0.trade_price_denominator.parse = TvbRange.string

-- Display: Trade Price Denominator
finra_finraorf_tdds_dfi_v2_0.trade_price_denominator.display = function(value)
  return "Trade Price Denominator: "..value
end

-- Dissect: Trade Price Denominator
finra_finraorf_tdds_dfi_v2_0.trade_price_denominator.dissect = function(buffer, offset, packet, parent)
  local length = finra_finraorf_tdds_dfi_v2_0.trade_price_denominator.size
  local range = buffer(offset, length)
  local value = finra_finraorf_tdds_dfi_v2_0.trade_price_denominator.parse(range)
  local display = finra_finraorf_tdds_dfi_v2_0.trade_price_denominator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.trade_price_denominator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Price Short: This field indicates the trade price for the current transaction.

finra_finraorf_tdds_dfi_v2_0.trade_price_short = {}

-- Size: Trade Price Short
finra_finraorf_tdds_dfi_v2_0.trade_price_short.size = 6

-- Display: Trade Price Short
finra_finraorf_tdds_dfi_v2_0.trade_price_short.display = function(value)
  return "Trade Price Short: "..value
end

-- Dissect: Trade Price Short
finra_finraorf_tdds_dfi_v2_0.trade_price_short.dissect = function(buffer, offset, packet, parent)
  local length = finra_finraorf_tdds_dfi_v2_0.trade_price_short.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.trade_price_short, range, value, "Trade Price Short: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.trade_price_short, range, value, "Trade Price Short: Not Applicable")
    item:add_proto_expert_info(omi_finra_finraorf_tdds_dfi_v2_0.experts.not_a_number, "Trade Price Short is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_finraorf_tdds_dfi_v2_0.trade_price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.trade_price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Action Reason Code: The Reason Code indicates the reason for the current trading action
-- status.

finra_finraorf_tdds_dfi_v2_0.trading_action_reason_code = {}

-- Size: Trading Action Reason Code
finra_finraorf_tdds_dfi_v2_0.trading_action_reason_code.size = 6

-- Display: Trading Action Reason Code
finra_finraorf_tdds_dfi_v2_0.trading_action_reason_code.display = function(value)
  if value == "H10" then
    return "Trading Action Reason Code: Halt Sec Trading Suspension (H10)"
  end
  if value == "U1" then
    return "Trading Action Reason Code: Halt Foreign Market Regulatory (U1)"
  end
  if value == "U2" then
    return "Trading Action Reason Code: Halt Component Derivative Of Exchange Listed Security (U2)"
  end
  if value == "U3" then
    return "Trading Action Reason Code: Halt Extraordinary Events (U3)"
  end
  if value == "D1" then
    return "Trading Action Reason Code: Security Deleted From Otce (D1)"
  end
  if value == "T3" then
    return "Trading Action Reason Code: Halt News And Resumption Times (T3)"
  end
  if value == "" then
    return "Trading Action Reason Code: Reason Code Not Available (<whitespace>)"
  end

  return "Trading Action Reason Code: Unknown("..value..")"
end

-- Dissect: Trading Action Reason Code
finra_finraorf_tdds_dfi_v2_0.trading_action_reason_code.dissect = function(buffer, offset, packet, parent)
  local length = finra_finraorf_tdds_dfi_v2_0.trading_action_reason_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = finra_finraorf_tdds_dfi_v2_0.trading_action_reason_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.trading_action_reason_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Year: The year the transaction occurred

finra_finraorf_tdds_dfi_v2_0.year = {}

-- Size: Year
finra_finraorf_tdds_dfi_v2_0.year.size = 4

-- Display: Year
finra_finraorf_tdds_dfi_v2_0.year.display = function(value)
  return "Year: "..value
end

-- Dissect: Year
finra_finraorf_tdds_dfi_v2_0.year.dissect = function(buffer, offset, packet, parent)
  local length = finra_finraorf_tdds_dfi_v2_0.year.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.year, range, value, "Year: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.year, range, value, "Year: Not Applicable")
    item:add_proto_expert_info(omi_finra_finraorf_tdds_dfi_v2_0.experts.not_a_number, "Year is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = finra_finraorf_tdds_dfi_v2_0.year.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.year, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Finra FinraOrf Tdds Dfi 2.0
-----------------------------------------------------------------------

-- ***********************************************************************
-- Datetime

finra_finraorf_tdds_dfi_v2_0.datetime = {}

-- Size: Datetime
finra_finraorf_tdds_dfi_v2_0.datetime.size =
  finra_finraorf_tdds_dfi_v2_0.year.size + 
  finra_finraorf_tdds_dfi_v2_0.month.size + 
  finra_finraorf_tdds_dfi_v2_0.day.size + 
  finra_finraorf_tdds_dfi_v2_0.hour.size + 
  finra_finraorf_tdds_dfi_v2_0.minute.size + 
  finra_finraorf_tdds_dfi_v2_0.second.size + 
  finra_finraorf_tdds_dfi_v2_0.millisecond.size

-- Display: Datetime
finra_finraorf_tdds_dfi_v2_0.datetime.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Datetime
finra_finraorf_tdds_dfi_v2_0.datetime.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Year: numeric
  index, year = finra_finraorf_tdds_dfi_v2_0.year.dissect(buffer, index, packet, parent)

  -- Month: numeric
  index, month = finra_finraorf_tdds_dfi_v2_0.month.dissect(buffer, index, packet, parent)

  -- Day: numeric
  index, day = finra_finraorf_tdds_dfi_v2_0.day.dissect(buffer, index, packet, parent)

  -- Hour: numeric
  index, hour = finra_finraorf_tdds_dfi_v2_0.hour.dissect(buffer, index, packet, parent)

  -- Minute: numeric
  index, minute = finra_finraorf_tdds_dfi_v2_0.minute.dissect(buffer, index, packet, parent)

  -- Second: numeric
  index, second = finra_finraorf_tdds_dfi_v2_0.second.dissect(buffer, index, packet, parent)

  -- Millisecond: numeric
  index, millisecond = finra_finraorf_tdds_dfi_v2_0.millisecond.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Datetime
finra_finraorf_tdds_dfi_v2_0.datetime.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.datetime, buffer(offset, 0))
    local index = finra_finraorf_tdds_dfi_v2_0.datetime.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_finraorf_tdds_dfi_v2_0.datetime.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_finraorf_tdds_dfi_v2_0.datetime.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message Header

finra_finraorf_tdds_dfi_v2_0.message_header = {}

-- Size: Message Header
finra_finraorf_tdds_dfi_v2_0.message_header.size =
  finra_finraorf_tdds_dfi_v2_0.session_identifier.size + 
  finra_finraorf_tdds_dfi_v2_0.retransmission_requester.size + 
  finra_finraorf_tdds_dfi_v2_0.message_sequence_number.size + 
  finra_finraorf_tdds_dfi_v2_0.market_center_originator_id.size + 
  finra_finraorf_tdds_dfi_v2_0.datetime.size

-- Display: Message Header
finra_finraorf_tdds_dfi_v2_0.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
finra_finraorf_tdds_dfi_v2_0.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Identifier: alphabetic
  index, session_identifier = finra_finraorf_tdds_dfi_v2_0.session_identifier.dissect(buffer, index, packet, parent)

  -- Retransmission Requester: alphanumeric
  index, retransmission_requester = finra_finraorf_tdds_dfi_v2_0.retransmission_requester.dissect(buffer, index, packet, parent)

  -- Message Sequence Number: numeric
  index, message_sequence_number = finra_finraorf_tdds_dfi_v2_0.message_sequence_number.dissect(buffer, index, packet, parent)

  -- Market Center Originator Id: alphabetic
  index, market_center_originator_id = finra_finraorf_tdds_dfi_v2_0.market_center_originator_id.dissect(buffer, index, packet, parent)

  -- Datetime: Struct of 7 fields
  index, datetime = finra_finraorf_tdds_dfi_v2_0.datetime.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
finra_finraorf_tdds_dfi_v2_0.message_header.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.message_header, buffer(offset, 0))
    local index = finra_finraorf_tdds_dfi_v2_0.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_finraorf_tdds_dfi_v2_0.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_finraorf_tdds_dfi_v2_0.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- End Of Trade Reporting Message: The End of Trade Reporting Control Message signals that the ORF
-- system is closed for market participant trade transactions

finra_finraorf_tdds_dfi_v2_0.end_of_trade_reporting_message = {}

-- Size: End Of Trade Reporting Message
finra_finraorf_tdds_dfi_v2_0.end_of_trade_reporting_message.size =
  finra_finraorf_tdds_dfi_v2_0.message_header.size

-- Display: End Of Trade Reporting Message
finra_finraorf_tdds_dfi_v2_0.end_of_trade_reporting_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Trade Reporting Message
finra_finraorf_tdds_dfi_v2_0.end_of_trade_reporting_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Header: Struct of 5 fields
  index, message_header = finra_finraorf_tdds_dfi_v2_0.message_header.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Trade Reporting Message
finra_finraorf_tdds_dfi_v2_0.end_of_trade_reporting_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.end_of_trade_reporting_message, buffer(offset, 0))
    local index = finra_finraorf_tdds_dfi_v2_0.end_of_trade_reporting_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_finraorf_tdds_dfi_v2_0.end_of_trade_reporting_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_finraorf_tdds_dfi_v2_0.end_of_trade_reporting_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sequence Number Reset Message: The Sequence Number Reset Message forces the resetting of the
-- Sequence Number. The Sequence Number will either be reset to zero or to a number greater than the
-- last number previously transmitted

finra_finraorf_tdds_dfi_v2_0.sequence_number_reset_message = {}

-- Size: Sequence Number Reset Message
finra_finraorf_tdds_dfi_v2_0.sequence_number_reset_message.size =
  finra_finraorf_tdds_dfi_v2_0.message_header.size

-- Display: Sequence Number Reset Message
finra_finraorf_tdds_dfi_v2_0.sequence_number_reset_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequence Number Reset Message
finra_finraorf_tdds_dfi_v2_0.sequence_number_reset_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Header: Struct of 5 fields
  index, message_header = finra_finraorf_tdds_dfi_v2_0.message_header.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sequence Number Reset Message
finra_finraorf_tdds_dfi_v2_0.sequence_number_reset_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.sequence_number_reset_message, buffer(offset, 0))
    local index = finra_finraorf_tdds_dfi_v2_0.sequence_number_reset_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_finraorf_tdds_dfi_v2_0.sequence_number_reset_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_finraorf_tdds_dfi_v2_0.sequence_number_reset_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Line Integrity Message: The Line Integrity Control Message will be transmitted at approximately
-- one-minute intervals to verify the operational integrity of the TDDS message transmission, and
-- will be intermixed with other messages

finra_finraorf_tdds_dfi_v2_0.line_integrity_message = {}

-- Size: Line Integrity Message
finra_finraorf_tdds_dfi_v2_0.line_integrity_message.size =
  finra_finraorf_tdds_dfi_v2_0.message_header.size

-- Display: Line Integrity Message
finra_finraorf_tdds_dfi_v2_0.line_integrity_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Line Integrity Message
finra_finraorf_tdds_dfi_v2_0.line_integrity_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Header: Struct of 5 fields
  index, message_header = finra_finraorf_tdds_dfi_v2_0.message_header.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Line Integrity Message
finra_finraorf_tdds_dfi_v2_0.line_integrity_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.line_integrity_message, buffer(offset, 0))
    local index = finra_finraorf_tdds_dfi_v2_0.line_integrity_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_finraorf_tdds_dfi_v2_0.line_integrity_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_finraorf_tdds_dfi_v2_0.line_integrity_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- End Of Transmissions Message: The End of Transmissions Message signals that there will be no
-- further transmissions of data sent through the TDDS line.

finra_finraorf_tdds_dfi_v2_0.end_of_transmissions_message = {}

-- Size: End Of Transmissions Message
finra_finraorf_tdds_dfi_v2_0.end_of_transmissions_message.size =
  finra_finraorf_tdds_dfi_v2_0.message_header.size

-- Display: End Of Transmissions Message
finra_finraorf_tdds_dfi_v2_0.end_of_transmissions_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Transmissions Message
finra_finraorf_tdds_dfi_v2_0.end_of_transmissions_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Header: Struct of 5 fields
  index, message_header = finra_finraorf_tdds_dfi_v2_0.message_header.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Transmissions Message
finra_finraorf_tdds_dfi_v2_0.end_of_transmissions_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.end_of_transmissions_message, buffer(offset, 0))
    local index = finra_finraorf_tdds_dfi_v2_0.end_of_transmissions_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_finraorf_tdds_dfi_v2_0.end_of_transmissions_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_finraorf_tdds_dfi_v2_0.end_of_transmissions_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- End Of Retransmission Requests Message: This message signals that no further retransmission
-- requests will be honored. The End of Retransmission Requests message will be sent three times, at
-- one-minute intervals

finra_finraorf_tdds_dfi_v2_0.end_of_retransmission_requests_message = {}

-- Size: End Of Retransmission Requests Message
finra_finraorf_tdds_dfi_v2_0.end_of_retransmission_requests_message.size =
  finra_finraorf_tdds_dfi_v2_0.message_header.size

-- Display: End Of Retransmission Requests Message
finra_finraorf_tdds_dfi_v2_0.end_of_retransmission_requests_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Retransmission Requests Message
finra_finraorf_tdds_dfi_v2_0.end_of_retransmission_requests_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Header: Struct of 5 fields
  index, message_header = finra_finraorf_tdds_dfi_v2_0.message_header.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Retransmission Requests Message
finra_finraorf_tdds_dfi_v2_0.end_of_retransmission_requests_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.end_of_retransmission_requests_message, buffer(offset, 0))
    local index = finra_finraorf_tdds_dfi_v2_0.end_of_retransmission_requests_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_finraorf_tdds_dfi_v2_0.end_of_retransmission_requests_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_finraorf_tdds_dfi_v2_0.end_of_retransmission_requests_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Session Close Message: The Session Close Control Message signals the closing of FINRA’s
-- market systems for the session indicated in the Message Header

finra_finraorf_tdds_dfi_v2_0.market_session_close_message = {}

-- Size: Market Session Close Message
finra_finraorf_tdds_dfi_v2_0.market_session_close_message.size =
  finra_finraorf_tdds_dfi_v2_0.message_header.size

-- Display: Market Session Close Message
finra_finraorf_tdds_dfi_v2_0.market_session_close_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Session Close Message
finra_finraorf_tdds_dfi_v2_0.market_session_close_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Header: Struct of 5 fields
  index, message_header = finra_finraorf_tdds_dfi_v2_0.message_header.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Session Close Message
finra_finraorf_tdds_dfi_v2_0.market_session_close_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.market_session_close_message, buffer(offset, 0))
    local index = finra_finraorf_tdds_dfi_v2_0.market_session_close_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_finraorf_tdds_dfi_v2_0.market_session_close_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_finraorf_tdds_dfi_v2_0.market_session_close_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Session Open Message: The Market Session Open Control Message signifies the opening of
-- FINRA’s market systems for the session indicated in the Message Header

finra_finraorf_tdds_dfi_v2_0.market_session_open_message = {}

-- Size: Market Session Open Message
finra_finraorf_tdds_dfi_v2_0.market_session_open_message.size =
  finra_finraorf_tdds_dfi_v2_0.message_header.size

-- Display: Market Session Open Message
finra_finraorf_tdds_dfi_v2_0.market_session_open_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Session Open Message
finra_finraorf_tdds_dfi_v2_0.market_session_open_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Header: Struct of 5 fields
  index, message_header = finra_finraorf_tdds_dfi_v2_0.message_header.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Session Open Message
finra_finraorf_tdds_dfi_v2_0.market_session_open_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.market_session_open_message, buffer(offset, 0))
    local index = finra_finraorf_tdds_dfi_v2_0.market_session_open_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_finraorf_tdds_dfi_v2_0.market_session_open_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_finraorf_tdds_dfi_v2_0.market_session_open_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- End Of Day Message: The End of Day control message signals the end of active message
-- dissemination for the TDDS operational cycle

finra_finraorf_tdds_dfi_v2_0.end_of_day_message = {}

-- Size: End Of Day Message
finra_finraorf_tdds_dfi_v2_0.end_of_day_message.size =
  finra_finraorf_tdds_dfi_v2_0.message_header.size

-- Display: End Of Day Message
finra_finraorf_tdds_dfi_v2_0.end_of_day_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Day Message
finra_finraorf_tdds_dfi_v2_0.end_of_day_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Header: Struct of 5 fields
  index, message_header = finra_finraorf_tdds_dfi_v2_0.message_header.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Day Message
finra_finraorf_tdds_dfi_v2_0.end_of_day_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.end_of_day_message, buffer(offset, 0))
    local index = finra_finraorf_tdds_dfi_v2_0.end_of_day_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_finraorf_tdds_dfi_v2_0.end_of_day_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_finraorf_tdds_dfi_v2_0.end_of_day_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Start Of Day Message: The Start of Day control message signifies the beginning of each
-- operational cycle for TDDS processing

finra_finraorf_tdds_dfi_v2_0.start_of_day_message = {}

-- Size: Start Of Day Message
finra_finraorf_tdds_dfi_v2_0.start_of_day_message.size =
  finra_finraorf_tdds_dfi_v2_0.message_header.size

-- Display: Start Of Day Message
finra_finraorf_tdds_dfi_v2_0.start_of_day_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Start Of Day Message
finra_finraorf_tdds_dfi_v2_0.start_of_day_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Header: Struct of 5 fields
  index, message_header = finra_finraorf_tdds_dfi_v2_0.message_header.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Start Of Day Message
finra_finraorf_tdds_dfi_v2_0.start_of_day_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.start_of_day_message, buffer(offset, 0))
    local index = finra_finraorf_tdds_dfi_v2_0.start_of_day_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_finraorf_tdds_dfi_v2_0.start_of_day_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_finraorf_tdds_dfi_v2_0.start_of_day_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Control Message Payload: Branch

finra_finraorf_tdds_dfi_v2_0.control_message_payload = {}

-- Dispatch: Control Message Payload
finra_finraorf_tdds_dfi_v2_0.control_message_payload.dispatch = {
  ["I"] = finra_finraorf_tdds_dfi_v2_0.start_of_day_message.dissect,
  ["J"] = finra_finraorf_tdds_dfi_v2_0.end_of_day_message.dissect,
  ["O"] = finra_finraorf_tdds_dfi_v2_0.market_session_open_message.dissect,
  ["C"] = finra_finraorf_tdds_dfi_v2_0.market_session_close_message.dissect,
  ["K"] = finra_finraorf_tdds_dfi_v2_0.end_of_retransmission_requests_message.dissect,
  ["Z"] = finra_finraorf_tdds_dfi_v2_0.end_of_transmissions_message.dissect,
  ["T"] = finra_finraorf_tdds_dfi_v2_0.line_integrity_message.dissect,
  ["L"] = finra_finraorf_tdds_dfi_v2_0.sequence_number_reset_message.dissect,
  ["X"] = finra_finraorf_tdds_dfi_v2_0.end_of_trade_reporting_message.dissect,
}

-- Dissect: Control Message Payload
finra_finraorf_tdds_dfi_v2_0.control_message_payload.dissect = function(buffer, offset, packet, parent, control_message_type)
  local dissect = finra_finraorf_tdds_dfi_v2_0.control_message_payload.dispatch[control_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Control Message: Control Messages Header

finra_finraorf_tdds_dfi_v2_0.control_message = {}

-- Calculate size of: Control Message
finra_finraorf_tdds_dfi_v2_0.control_message.size = function(buffer, offset)
  local index = 0

  index = index + finra_finraorf_tdds_dfi_v2_0.control_message_type.size

  -- Calculate runtime size of Control Message Payload field
  local control_message_payload_offset = offset + index
  local control_message_payload_type = buffer(control_message_payload_offset - 1, 1):string()
  index = index + finra_finraorf_tdds_dfi_v2_0.control_message_payload.size(buffer, control_message_payload_offset, control_message_payload_type)

  return index
end

-- Display: Control Message
finra_finraorf_tdds_dfi_v2_0.control_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Control Message
finra_finraorf_tdds_dfi_v2_0.control_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Control Message Type: 1 Byte Ascii String Enum with 9 values
  index, control_message_type = finra_finraorf_tdds_dfi_v2_0.control_message_type.dissect(buffer, index, packet, parent)

  -- Control Message Payload: Runtime Type with 9 branches
  index = finra_finraorf_tdds_dfi_v2_0.control_message_payload.dissect(buffer, index, packet, parent, control_message_type)

  return index
end

-- Dissect: Control Message
finra_finraorf_tdds_dfi_v2_0.control_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.control_message, buffer(offset, 0))
    local index = finra_finraorf_tdds_dfi_v2_0.control_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_finraorf_tdds_dfi_v2_0.control_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_finraorf_tdds_dfi_v2_0.control_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Action Datetime

finra_finraorf_tdds_dfi_v2_0.action_datetime = {}

-- Size: Action Datetime
finra_finraorf_tdds_dfi_v2_0.action_datetime.size =
  finra_finraorf_tdds_dfi_v2_0.year.size + 
  finra_finraorf_tdds_dfi_v2_0.month.size + 
  finra_finraorf_tdds_dfi_v2_0.day.size + 
  finra_finraorf_tdds_dfi_v2_0.hour.size + 
  finra_finraorf_tdds_dfi_v2_0.minute.size + 
  finra_finraorf_tdds_dfi_v2_0.second.size + 
  finra_finraorf_tdds_dfi_v2_0.millisecond.size

-- Display: Action Datetime
finra_finraorf_tdds_dfi_v2_0.action_datetime.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Action Datetime
finra_finraorf_tdds_dfi_v2_0.action_datetime.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Year: numeric
  index, year = finra_finraorf_tdds_dfi_v2_0.year.dissect(buffer, index, packet, parent)

  -- Month: numeric
  index, month = finra_finraorf_tdds_dfi_v2_0.month.dissect(buffer, index, packet, parent)

  -- Day: numeric
  index, day = finra_finraorf_tdds_dfi_v2_0.day.dissect(buffer, index, packet, parent)

  -- Hour: numeric
  index, hour = finra_finraorf_tdds_dfi_v2_0.hour.dissect(buffer, index, packet, parent)

  -- Minute: numeric
  index, minute = finra_finraorf_tdds_dfi_v2_0.minute.dissect(buffer, index, packet, parent)

  -- Second: numeric
  index, second = finra_finraorf_tdds_dfi_v2_0.second.dissect(buffer, index, packet, parent)

  -- Millisecond: numeric
  index, millisecond = finra_finraorf_tdds_dfi_v2_0.millisecond.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Action Datetime
finra_finraorf_tdds_dfi_v2_0.action_datetime.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.action_datetime, buffer(offset, 0))
    local index = finra_finraorf_tdds_dfi_v2_0.action_datetime.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_finraorf_tdds_dfi_v2_0.action_datetime.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_finraorf_tdds_dfi_v2_0.action_datetime.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Wide Circuit Breaker Event Message: FINRA will disseminate this message to inform
-- customers of an extraordinary market event trading action or a market wide circuit breaker event
-- which will affect all security symbols for either OTCBB, Other OTC or both OTCBB and Other OTC
-- market places

finra_finraorf_tdds_dfi_v2_0.market_wide_circuit_breaker_event_message = {}

-- Size: Market Wide Circuit Breaker Event Message
finra_finraorf_tdds_dfi_v2_0.market_wide_circuit_breaker_event_message.size =
  finra_finraorf_tdds_dfi_v2_0.message_header.size + 
  finra_finraorf_tdds_dfi_v2_0.action.size + 
  finra_finraorf_tdds_dfi_v2_0.action_datetime.size + 
  finra_finraorf_tdds_dfi_v2_0.market_wide_circuit_breaker_reason_code.size

-- Display: Market Wide Circuit Breaker Event Message
finra_finraorf_tdds_dfi_v2_0.market_wide_circuit_breaker_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Wide Circuit Breaker Event Message
finra_finraorf_tdds_dfi_v2_0.market_wide_circuit_breaker_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Header: Struct of 5 fields
  index, message_header = finra_finraorf_tdds_dfi_v2_0.message_header.dissect(buffer, index, packet, parent)

  -- Action: Alphanumeric
  index, action = finra_finraorf_tdds_dfi_v2_0.action.dissect(buffer, index, packet, parent)

  -- Action Datetime: Struct of 7 fields
  index, action_datetime = finra_finraorf_tdds_dfi_v2_0.action_datetime.dissect(buffer, index, packet, parent)

  -- Market Wide Circuit Breaker Reason Code: Alphanumeric
  index, market_wide_circuit_breaker_reason_code = finra_finraorf_tdds_dfi_v2_0.market_wide_circuit_breaker_reason_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Wide Circuit Breaker Event Message
finra_finraorf_tdds_dfi_v2_0.market_wide_circuit_breaker_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.market_wide_circuit_breaker_event_message, buffer(offset, 0))
    local index = finra_finraorf_tdds_dfi_v2_0.market_wide_circuit_breaker_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_finraorf_tdds_dfi_v2_0.market_wide_circuit_breaker_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_finraorf_tdds_dfi_v2_0.market_wide_circuit_breaker_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trading Action Message: FINRA will disseminate this message to inform customers of trading
-- actions, such as halts or trading resumptions which affect individual OTCBB or Other OTC
-- securities

finra_finraorf_tdds_dfi_v2_0.trading_action_message = {}

-- Size: Trading Action Message
finra_finraorf_tdds_dfi_v2_0.trading_action_message.size =
  finra_finraorf_tdds_dfi_v2_0.message_header.size + 
  finra_finraorf_tdds_dfi_v2_0.security_symbol.size + 
  finra_finraorf_tdds_dfi_v2_0.action.size + 
  finra_finraorf_tdds_dfi_v2_0.action_datetime.size + 
  finra_finraorf_tdds_dfi_v2_0.trading_action_reason_code.size

-- Display: Trading Action Message
finra_finraorf_tdds_dfi_v2_0.trading_action_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading Action Message
finra_finraorf_tdds_dfi_v2_0.trading_action_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Header: Struct of 5 fields
  index, message_header = finra_finraorf_tdds_dfi_v2_0.message_header.dissect(buffer, index, packet, parent)

  -- Security Symbol: Alphanumeric
  index, security_symbol = finra_finraorf_tdds_dfi_v2_0.security_symbol.dissect(buffer, index, packet, parent)

  -- Action: Alphanumeric
  index, action = finra_finraorf_tdds_dfi_v2_0.action.dissect(buffer, index, packet, parent)

  -- Action Datetime: Struct of 7 fields
  index, action_datetime = finra_finraorf_tdds_dfi_v2_0.action_datetime.dissect(buffer, index, packet, parent)

  -- Trading Action Reason Code: Alphanumeric
  index, trading_action_reason_code = finra_finraorf_tdds_dfi_v2_0.trading_action_reason_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trading Action Message
finra_finraorf_tdds_dfi_v2_0.trading_action_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.trading_action_message, buffer(offset, 0))
    local index = finra_finraorf_tdds_dfi_v2_0.trading_action_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_finraorf_tdds_dfi_v2_0.trading_action_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_finraorf_tdds_dfi_v2_0.trading_action_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Closing Trade Summary Report Message: The closing trade summary will reflect the daily high, low,
-- and closing prices as well as the total volume for the security

finra_finraorf_tdds_dfi_v2_0.closing_trade_summary_report_message = {}

-- Size: Closing Trade Summary Report Message
finra_finraorf_tdds_dfi_v2_0.closing_trade_summary_report_message.size =
  finra_finraorf_tdds_dfi_v2_0.message_header.size + 
  finra_finraorf_tdds_dfi_v2_0.security_symbol.size + 
  finra_finraorf_tdds_dfi_v2_0.daily_high_price_denominator.size + 
  finra_finraorf_tdds_dfi_v2_0.daily_high_price.size + 
  finra_finraorf_tdds_dfi_v2_0.daily_low_price_denominator.size + 
  finra_finraorf_tdds_dfi_v2_0.daily_low_price.size + 
  finra_finraorf_tdds_dfi_v2_0.closing_price_market_center.size + 
  finra_finraorf_tdds_dfi_v2_0.closing_price_denominator.size + 
  finra_finraorf_tdds_dfi_v2_0.closing_price.size + 
  finra_finraorf_tdds_dfi_v2_0.reserved_1.size + 
  finra_finraorf_tdds_dfi_v2_0.net_change_denominator.size + 
  finra_finraorf_tdds_dfi_v2_0.net_change_amount.size + 
  finra_finraorf_tdds_dfi_v2_0.net_change_direction.size + 
  finra_finraorf_tdds_dfi_v2_0.currency.size + 
  finra_finraorf_tdds_dfi_v2_0.total_security_volume.size

-- Display: Closing Trade Summary Report Message
finra_finraorf_tdds_dfi_v2_0.closing_trade_summary_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Closing Trade Summary Report Message
finra_finraorf_tdds_dfi_v2_0.closing_trade_summary_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Header: Struct of 5 fields
  index, message_header = finra_finraorf_tdds_dfi_v2_0.message_header.dissect(buffer, index, packet, parent)

  -- Security Symbol: Alphanumeric
  index, security_symbol = finra_finraorf_tdds_dfi_v2_0.security_symbol.dissect(buffer, index, packet, parent)

  -- Daily High Price Denominator: Alphanumeric
  index, daily_high_price_denominator = finra_finraorf_tdds_dfi_v2_0.daily_high_price_denominator.dissect(buffer, index, packet, parent)

  -- Daily High Price: Numeric
  index, daily_high_price = finra_finraorf_tdds_dfi_v2_0.daily_high_price.dissect(buffer, index, packet, parent)

  -- Daily Low Price Denominator: Alphanumeric
  index, daily_low_price_denominator = finra_finraorf_tdds_dfi_v2_0.daily_low_price_denominator.dissect(buffer, index, packet, parent)

  -- Daily Low Price: Numeric
  index, daily_low_price = finra_finraorf_tdds_dfi_v2_0.daily_low_price.dissect(buffer, index, packet, parent)

  -- Closing Price Market Center: Alphanumeric
  index, closing_price_market_center = finra_finraorf_tdds_dfi_v2_0.closing_price_market_center.dissect(buffer, index, packet, parent)

  -- Closing Price Denominator: Alphanumeric
  index, closing_price_denominator = finra_finraorf_tdds_dfi_v2_0.closing_price_denominator.dissect(buffer, index, packet, parent)

  -- Closing Price: Numeric
  index, closing_price = finra_finraorf_tdds_dfi_v2_0.closing_price.dissect(buffer, index, packet, parent)

  -- Reserved 1: Alphanumeric
  if show.padding then
    index, reserved_1 = finra_finraorf_tdds_dfi_v2_0.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + finra_finraorf_tdds_dfi_v2_0.reserved_1.size
  end

  -- Net Change Denominator: Alphanumeric
  index, net_change_denominator = finra_finraorf_tdds_dfi_v2_0.net_change_denominator.dissect(buffer, index, packet, parent)

  -- Net Change Amount: Numeric
  index, net_change_amount = finra_finraorf_tdds_dfi_v2_0.net_change_amount.dissect(buffer, index, packet, parent)

  -- Net Change Direction: Alphanumeric
  index, net_change_direction = finra_finraorf_tdds_dfi_v2_0.net_change_direction.dissect(buffer, index, packet, parent)

  -- Currency: Alphanumeric
  index, currency = finra_finraorf_tdds_dfi_v2_0.currency.dissect(buffer, index, packet, parent)

  -- Total Security Volume: Numeric
  index, total_security_volume = finra_finraorf_tdds_dfi_v2_0.total_security_volume.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Closing Trade Summary Report Message
finra_finraorf_tdds_dfi_v2_0.closing_trade_summary_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.closing_trade_summary_report_message, buffer(offset, 0))
    local index = finra_finraorf_tdds_dfi_v2_0.closing_trade_summary_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_finraorf_tdds_dfi_v2_0.closing_trade_summary_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_finraorf_tdds_dfi_v2_0.closing_trade_summary_report_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- General Administrative Message: A variable length, free-form text message format will be used on
-- an as-needed basis

finra_finraorf_tdds_dfi_v2_0.general_administrative_message = {}

-- Calculate size of: General Administrative Message
finra_finraorf_tdds_dfi_v2_0.general_administrative_message.size = function(buffer, offset)
  local index = 0

  index = index + finra_finraorf_tdds_dfi_v2_0.message_header.size

  index = index + finra_finraorf_tdds_dfi_v2_0.text.size(buffer, offset + index)

  return index
end

-- Display: General Administrative Message
finra_finraorf_tdds_dfi_v2_0.general_administrative_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: General Administrative Message
finra_finraorf_tdds_dfi_v2_0.general_administrative_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Header: Struct of 5 fields
  index, message_header = finra_finraorf_tdds_dfi_v2_0.message_header.dissect(buffer, index, packet, parent)

  -- Text: Alphanumeric
  index, text = finra_finraorf_tdds_dfi_v2_0.text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: General Administrative Message
finra_finraorf_tdds_dfi_v2_0.general_administrative_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.general_administrative_message, buffer(offset, 0))
    local index = finra_finraorf_tdds_dfi_v2_0.general_administrative_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_finraorf_tdds_dfi_v2_0.general_administrative_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_finraorf_tdds_dfi_v2_0.general_administrative_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Administrative Message Payload: Branch

finra_finraorf_tdds_dfi_v2_0.administrative_message_payload = {}

-- Dispatch: Administrative Message Payload
finra_finraorf_tdds_dfi_v2_0.administrative_message_payload.dispatch = {
  ["A"] = finra_finraorf_tdds_dfi_v2_0.general_administrative_message.dissect,
  ["2"] = finra_finraorf_tdds_dfi_v2_0.closing_trade_summary_report_message.dissect,
  ["H"] = finra_finraorf_tdds_dfi_v2_0.trading_action_message.dissect,
  ["M"] = finra_finraorf_tdds_dfi_v2_0.market_wide_circuit_breaker_event_message.dissect,
}

-- Dissect: Administrative Message Payload
finra_finraorf_tdds_dfi_v2_0.administrative_message_payload.dissect = function(buffer, offset, packet, parent, administrative_message_type)
  local dissect = finra_finraorf_tdds_dfi_v2_0.administrative_message_payload.dispatch[administrative_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Administrative Message: Administrative Messages Header

finra_finraorf_tdds_dfi_v2_0.administrative_message = {}

-- Calculate size of: Administrative Message
finra_finraorf_tdds_dfi_v2_0.administrative_message.size = function(buffer, offset)
  local index = 0

  index = index + finra_finraorf_tdds_dfi_v2_0.administrative_message_type.size

  -- Calculate runtime size of Administrative Message Payload field
  local administrative_message_payload_offset = offset + index
  local administrative_message_payload_type = buffer(administrative_message_payload_offset - 1, 1):string()
  index = index + finra_finraorf_tdds_dfi_v2_0.administrative_message_payload.size(buffer, administrative_message_payload_offset, administrative_message_payload_type)

  return index
end

-- Display: Administrative Message
finra_finraorf_tdds_dfi_v2_0.administrative_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Administrative Message
finra_finraorf_tdds_dfi_v2_0.administrative_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Administrative Message Type: 1 Byte Ascii String Enum with 4 values
  index, administrative_message_type = finra_finraorf_tdds_dfi_v2_0.administrative_message_type.dissect(buffer, index, packet, parent)

  -- Administrative Message Payload: Runtime Type with 4 branches
  index = finra_finraorf_tdds_dfi_v2_0.administrative_message_payload.dissect(buffer, index, packet, parent, administrative_message_type)

  return index
end

-- Dissect: Administrative Message
finra_finraorf_tdds_dfi_v2_0.administrative_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.administrative_message, buffer(offset, 0))
    local index = finra_finraorf_tdds_dfi_v2_0.administrative_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_finraorf_tdds_dfi_v2_0.administrative_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_finraorf_tdds_dfi_v2_0.administrative_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Summary Information

finra_finraorf_tdds_dfi_v2_0.trade_summary_information = {}

-- Size: Trade Summary Information
finra_finraorf_tdds_dfi_v2_0.trade_summary_information.size =
  finra_finraorf_tdds_dfi_v2_0.high_price_denominator.size + 
  finra_finraorf_tdds_dfi_v2_0.high_price.size + 
  finra_finraorf_tdds_dfi_v2_0.low_price_denominator.size + 
  finra_finraorf_tdds_dfi_v2_0.low_price.size + 
  finra_finraorf_tdds_dfi_v2_0.last_sale_price_denominator.size + 
  finra_finraorf_tdds_dfi_v2_0.last_sale_price.size + 
  finra_finraorf_tdds_dfi_v2_0.last_sale_price_market_center.size + 
  finra_finraorf_tdds_dfi_v2_0.total_security_volume.size + 
  finra_finraorf_tdds_dfi_v2_0.price_change_indicator.size

-- Display: Trade Summary Information
finra_finraorf_tdds_dfi_v2_0.trade_summary_information.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Summary Information
finra_finraorf_tdds_dfi_v2_0.trade_summary_information.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- High Price Denominator: Alphanumeric
  index, high_price_denominator = finra_finraorf_tdds_dfi_v2_0.high_price_denominator.dissect(buffer, index, packet, parent)

  -- High Price: Numeric
  index, high_price = finra_finraorf_tdds_dfi_v2_0.high_price.dissect(buffer, index, packet, parent)

  -- Low Price Denominator: Alphanumeric
  index, low_price_denominator = finra_finraorf_tdds_dfi_v2_0.low_price_denominator.dissect(buffer, index, packet, parent)

  -- Low Price: Numeric
  index, low_price = finra_finraorf_tdds_dfi_v2_0.low_price.dissect(buffer, index, packet, parent)

  -- Last Sale Price Denominator: Alphanumeric
  index, last_sale_price_denominator = finra_finraorf_tdds_dfi_v2_0.last_sale_price_denominator.dissect(buffer, index, packet, parent)

  -- Last Sale Price: Numeric
  index, last_sale_price = finra_finraorf_tdds_dfi_v2_0.last_sale_price.dissect(buffer, index, packet, parent)

  -- Last Sale Price Market Center: Alphanumeric
  index, last_sale_price_market_center = finra_finraorf_tdds_dfi_v2_0.last_sale_price_market_center.dissect(buffer, index, packet, parent)

  -- Total Security Volume: Numeric
  index, total_security_volume = finra_finraorf_tdds_dfi_v2_0.total_security_volume.dissect(buffer, index, packet, parent)

  -- Price Change Indicator: Alphanumeric
  index, price_change_indicator = finra_finraorf_tdds_dfi_v2_0.price_change_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Summary Information
finra_finraorf_tdds_dfi_v2_0.trade_summary_information.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.trade_summary_information, buffer(offset, 0))
    local index = finra_finraorf_tdds_dfi_v2_0.trade_summary_information.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_finraorf_tdds_dfi_v2_0.trade_summary_information.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_finraorf_tdds_dfi_v2_0.trade_summary_information.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Execution Datetime

finra_finraorf_tdds_dfi_v2_0.execution_datetime = {}

-- Size: Execution Datetime
finra_finraorf_tdds_dfi_v2_0.execution_datetime.size =
  finra_finraorf_tdds_dfi_v2_0.year.size + 
  finra_finraorf_tdds_dfi_v2_0.month.size + 
  finra_finraorf_tdds_dfi_v2_0.day.size + 
  finra_finraorf_tdds_dfi_v2_0.hour.size + 
  finra_finraorf_tdds_dfi_v2_0.minute.size + 
  finra_finraorf_tdds_dfi_v2_0.second.size + 
  finra_finraorf_tdds_dfi_v2_0.millisecond.size

-- Display: Execution Datetime
finra_finraorf_tdds_dfi_v2_0.execution_datetime.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Datetime
finra_finraorf_tdds_dfi_v2_0.execution_datetime.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Year: numeric
  index, year = finra_finraorf_tdds_dfi_v2_0.year.dissect(buffer, index, packet, parent)

  -- Month: numeric
  index, month = finra_finraorf_tdds_dfi_v2_0.month.dissect(buffer, index, packet, parent)

  -- Day: numeric
  index, day = finra_finraorf_tdds_dfi_v2_0.day.dissect(buffer, index, packet, parent)

  -- Hour: numeric
  index, hour = finra_finraorf_tdds_dfi_v2_0.hour.dissect(buffer, index, packet, parent)

  -- Minute: numeric
  index, minute = finra_finraorf_tdds_dfi_v2_0.minute.dissect(buffer, index, packet, parent)

  -- Second: numeric
  index, second = finra_finraorf_tdds_dfi_v2_0.second.dissect(buffer, index, packet, parent)

  -- Millisecond: numeric
  index, millisecond = finra_finraorf_tdds_dfi_v2_0.millisecond.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Execution Datetime
finra_finraorf_tdds_dfi_v2_0.execution_datetime.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.execution_datetime, buffer(offset, 0))
    local index = finra_finraorf_tdds_dfi_v2_0.execution_datetime.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_finraorf_tdds_dfi_v2_0.execution_datetime.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_finraorf_tdds_dfi_v2_0.execution_datetime.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Corrected Trade Information

finra_finraorf_tdds_dfi_v2_0.corrected_trade_information = {}

-- Size: Corrected Trade Information
finra_finraorf_tdds_dfi_v2_0.corrected_trade_information.size =
  finra_finraorf_tdds_dfi_v2_0.report_volume.size + 
  finra_finraorf_tdds_dfi_v2_0.trade_price_denominator.size + 
  finra_finraorf_tdds_dfi_v2_0.trade_price.size + 
  finra_finraorf_tdds_dfi_v2_0.currency.size + 
  finra_finraorf_tdds_dfi_v2_0.as_of_indicator.size + 
  finra_finraorf_tdds_dfi_v2_0.execution_datetime.size + 
  finra_finraorf_tdds_dfi_v2_0.sale_condition_level_1.size + 
  finra_finraorf_tdds_dfi_v2_0.sale_condition_level_2.size + 
  finra_finraorf_tdds_dfi_v2_0.sale_condition_level_3.size + 
  finra_finraorf_tdds_dfi_v2_0.sale_condition_level_4.size + 
  finra_finraorf_tdds_dfi_v2_0.sellers_sale_days.size

-- Display: Corrected Trade Information
finra_finraorf_tdds_dfi_v2_0.corrected_trade_information.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Corrected Trade Information
finra_finraorf_tdds_dfi_v2_0.corrected_trade_information.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Report Volume: Numeric
  index, report_volume = finra_finraorf_tdds_dfi_v2_0.report_volume.dissect(buffer, index, packet, parent)

  -- Trade Price Denominator: Alphanumeric
  index, trade_price_denominator = finra_finraorf_tdds_dfi_v2_0.trade_price_denominator.dissect(buffer, index, packet, parent)

  -- Trade Price: Alphanumeric
  index, trade_price = finra_finraorf_tdds_dfi_v2_0.trade_price.dissect(buffer, index, packet, parent)

  -- Currency: Alphanumeric
  index, currency = finra_finraorf_tdds_dfi_v2_0.currency.dissect(buffer, index, packet, parent)

  -- As Of Indicator: Alphabetic
  index, as_of_indicator = finra_finraorf_tdds_dfi_v2_0.as_of_indicator.dissect(buffer, index, packet, parent)

  -- Execution Datetime: Struct of 7 fields
  index, execution_datetime = finra_finraorf_tdds_dfi_v2_0.execution_datetime.dissect(buffer, index, packet, parent)

  -- Sale Condition Level 1: Alphanumeric
  index, sale_condition_level_1 = finra_finraorf_tdds_dfi_v2_0.sale_condition_level_1.dissect(buffer, index, packet, parent)

  -- Sale Condition Level 2: Alphanumeric
  index, sale_condition_level_2 = finra_finraorf_tdds_dfi_v2_0.sale_condition_level_2.dissect(buffer, index, packet, parent)

  -- Sale Condition Level 3: Alphanumeric
  index, sale_condition_level_3 = finra_finraorf_tdds_dfi_v2_0.sale_condition_level_3.dissect(buffer, index, packet, parent)

  -- Sale Condition Level 4: Alphanumeric
  index, sale_condition_level_4 = finra_finraorf_tdds_dfi_v2_0.sale_condition_level_4.dissect(buffer, index, packet, parent)

  -- Sellers Sale Days: Numeric
  index, sellers_sale_days = finra_finraorf_tdds_dfi_v2_0.sellers_sale_days.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Corrected Trade Information
finra_finraorf_tdds_dfi_v2_0.corrected_trade_information.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.corrected_trade_information, buffer(offset, 0))
    local index = finra_finraorf_tdds_dfi_v2_0.corrected_trade_information.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_finraorf_tdds_dfi_v2_0.corrected_trade_information.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_finraorf_tdds_dfi_v2_0.corrected_trade_information.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Original Trade Information

finra_finraorf_tdds_dfi_v2_0.original_trade_information = {}

-- Size: Original Trade Information
finra_finraorf_tdds_dfi_v2_0.original_trade_information.size =
  finra_finraorf_tdds_dfi_v2_0.report_volume.size + 
  finra_finraorf_tdds_dfi_v2_0.trade_price_denominator.size + 
  finra_finraorf_tdds_dfi_v2_0.trade_price.size + 
  finra_finraorf_tdds_dfi_v2_0.currency.size + 
  finra_finraorf_tdds_dfi_v2_0.as_of_indicator.size + 
  finra_finraorf_tdds_dfi_v2_0.execution_datetime.size + 
  finra_finraorf_tdds_dfi_v2_0.sale_condition_level_1.size + 
  finra_finraorf_tdds_dfi_v2_0.sale_condition_level_2.size + 
  finra_finraorf_tdds_dfi_v2_0.sale_condition_level_3.size + 
  finra_finraorf_tdds_dfi_v2_0.sale_condition_level_4.size + 
  finra_finraorf_tdds_dfi_v2_0.sellers_sale_days.size

-- Display: Original Trade Information
finra_finraorf_tdds_dfi_v2_0.original_trade_information.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Original Trade Information
finra_finraorf_tdds_dfi_v2_0.original_trade_information.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Report Volume: Numeric
  index, report_volume = finra_finraorf_tdds_dfi_v2_0.report_volume.dissect(buffer, index, packet, parent)

  -- Trade Price Denominator: Alphanumeric
  index, trade_price_denominator = finra_finraorf_tdds_dfi_v2_0.trade_price_denominator.dissect(buffer, index, packet, parent)

  -- Trade Price: Alphanumeric
  index, trade_price = finra_finraorf_tdds_dfi_v2_0.trade_price.dissect(buffer, index, packet, parent)

  -- Currency: Alphanumeric
  index, currency = finra_finraorf_tdds_dfi_v2_0.currency.dissect(buffer, index, packet, parent)

  -- As Of Indicator: Alphabetic
  index, as_of_indicator = finra_finraorf_tdds_dfi_v2_0.as_of_indicator.dissect(buffer, index, packet, parent)

  -- Execution Datetime: Struct of 7 fields
  index, execution_datetime = finra_finraorf_tdds_dfi_v2_0.execution_datetime.dissect(buffer, index, packet, parent)

  -- Sale Condition Level 1: Alphanumeric
  index, sale_condition_level_1 = finra_finraorf_tdds_dfi_v2_0.sale_condition_level_1.dissect(buffer, index, packet, parent)

  -- Sale Condition Level 2: Alphanumeric
  index, sale_condition_level_2 = finra_finraorf_tdds_dfi_v2_0.sale_condition_level_2.dissect(buffer, index, packet, parent)

  -- Sale Condition Level 3: Alphanumeric
  index, sale_condition_level_3 = finra_finraorf_tdds_dfi_v2_0.sale_condition_level_3.dissect(buffer, index, packet, parent)

  -- Sale Condition Level 4: Alphanumeric
  index, sale_condition_level_4 = finra_finraorf_tdds_dfi_v2_0.sale_condition_level_4.dissect(buffer, index, packet, parent)

  -- Sellers Sale Days: Numeric
  index, sellers_sale_days = finra_finraorf_tdds_dfi_v2_0.sellers_sale_days.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Original Trade Information
finra_finraorf_tdds_dfi_v2_0.original_trade_information.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.original_trade_information, buffer(offset, 0))
    local index = finra_finraorf_tdds_dfi_v2_0.original_trade_information.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_finraorf_tdds_dfi_v2_0.original_trade_information.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_finraorf_tdds_dfi_v2_0.original_trade_information.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Original Dissemination Date

finra_finraorf_tdds_dfi_v2_0.original_dissemination_date = {}

-- Size: Original Dissemination Date
finra_finraorf_tdds_dfi_v2_0.original_dissemination_date.size =
  finra_finraorf_tdds_dfi_v2_0.year.size + 
  finra_finraorf_tdds_dfi_v2_0.month.size + 
  finra_finraorf_tdds_dfi_v2_0.day.size

-- Display: Original Dissemination Date
finra_finraorf_tdds_dfi_v2_0.original_dissemination_date.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Original Dissemination Date
finra_finraorf_tdds_dfi_v2_0.original_dissemination_date.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Year: numeric
  index, year = finra_finraorf_tdds_dfi_v2_0.year.dissect(buffer, index, packet, parent)

  -- Month: numeric
  index, month = finra_finraorf_tdds_dfi_v2_0.month.dissect(buffer, index, packet, parent)

  -- Day: numeric
  index, day = finra_finraorf_tdds_dfi_v2_0.day.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Original Dissemination Date
finra_finraorf_tdds_dfi_v2_0.original_dissemination_date.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.original_dissemination_date, buffer(offset, 0))
    local index = finra_finraorf_tdds_dfi_v2_0.original_dissemination_date.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_finraorf_tdds_dfi_v2_0.original_dissemination_date.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_finraorf_tdds_dfi_v2_0.original_dissemination_date.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Correction Message: Used to notify TDDS customers if a trade report entered during the
-- current business day, or up to the past three business days, has been modified

finra_finraorf_tdds_dfi_v2_0.trade_correction_message = {}

-- Size: Trade Correction Message
finra_finraorf_tdds_dfi_v2_0.trade_correction_message.size =
  finra_finraorf_tdds_dfi_v2_0.message_header.size + 
  finra_finraorf_tdds_dfi_v2_0.security_symbol.size + 
  finra_finraorf_tdds_dfi_v2_0.original_dissemination_date.size + 
  finra_finraorf_tdds_dfi_v2_0.original_message_sequence_number.size + 
  finra_finraorf_tdds_dfi_v2_0.report_function.size + 
  finra_finraorf_tdds_dfi_v2_0.original_trade_information.size + 
  finra_finraorf_tdds_dfi_v2_0.corrected_trade_information.size + 
  finra_finraorf_tdds_dfi_v2_0.trade_summary_information.size

-- Display: Trade Correction Message
finra_finraorf_tdds_dfi_v2_0.trade_correction_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Correction Message
finra_finraorf_tdds_dfi_v2_0.trade_correction_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Header: Struct of 5 fields
  index, message_header = finra_finraorf_tdds_dfi_v2_0.message_header.dissect(buffer, index, packet, parent)

  -- Security Symbol: Alphanumeric
  index, security_symbol = finra_finraorf_tdds_dfi_v2_0.security_symbol.dissect(buffer, index, packet, parent)

  -- Original Dissemination Date: Struct of 3 fields
  index, original_dissemination_date = finra_finraorf_tdds_dfi_v2_0.original_dissemination_date.dissect(buffer, index, packet, parent)

  -- Original Message Sequence Number: Numeric
  index, original_message_sequence_number = finra_finraorf_tdds_dfi_v2_0.original_message_sequence_number.dissect(buffer, index, packet, parent)

  -- Report Function: Alphanumeric
  index, report_function = finra_finraorf_tdds_dfi_v2_0.report_function.dissect(buffer, index, packet, parent)

  -- Original Trade Information: Struct of 11 fields
  index, original_trade_information = finra_finraorf_tdds_dfi_v2_0.original_trade_information.dissect(buffer, index, packet, parent)

  -- Corrected Trade Information: Struct of 11 fields
  index, corrected_trade_information = finra_finraorf_tdds_dfi_v2_0.corrected_trade_information.dissect(buffer, index, packet, parent)

  -- Trade Summary Information: Struct of 9 fields
  index, trade_summary_information = finra_finraorf_tdds_dfi_v2_0.trade_summary_information.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Correction Message
finra_finraorf_tdds_dfi_v2_0.trade_correction_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.trade_correction_message, buffer(offset, 0))
    local index = finra_finraorf_tdds_dfi_v2_0.trade_correction_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_finraorf_tdds_dfi_v2_0.trade_correction_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_finraorf_tdds_dfi_v2_0.trade_correction_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Cancel Error Message: This message is used to notify TDDS customers if a trade report
-- entered during the current business day, or up to the past three business days, has been canceled

finra_finraorf_tdds_dfi_v2_0.trade_cancel_error_message = {}

-- Size: Trade Cancel Error Message
finra_finraorf_tdds_dfi_v2_0.trade_cancel_error_message.size =
  finra_finraorf_tdds_dfi_v2_0.message_header.size + 
  finra_finraorf_tdds_dfi_v2_0.security_symbol.size + 
  finra_finraorf_tdds_dfi_v2_0.original_dissemination_date.size + 
  finra_finraorf_tdds_dfi_v2_0.original_message_sequence_number.size + 
  finra_finraorf_tdds_dfi_v2_0.report_function.size + 
  finra_finraorf_tdds_dfi_v2_0.original_trade_information.size + 
  finra_finraorf_tdds_dfi_v2_0.trade_summary_information.size

-- Display: Trade Cancel Error Message
finra_finraorf_tdds_dfi_v2_0.trade_cancel_error_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Cancel Error Message
finra_finraorf_tdds_dfi_v2_0.trade_cancel_error_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Header: Struct of 5 fields
  index, message_header = finra_finraorf_tdds_dfi_v2_0.message_header.dissect(buffer, index, packet, parent)

  -- Security Symbol: Alphanumeric
  index, security_symbol = finra_finraorf_tdds_dfi_v2_0.security_symbol.dissect(buffer, index, packet, parent)

  -- Original Dissemination Date: Struct of 3 fields
  index, original_dissemination_date = finra_finraorf_tdds_dfi_v2_0.original_dissemination_date.dissect(buffer, index, packet, parent)

  -- Original Message Sequence Number: Numeric
  index, original_message_sequence_number = finra_finraorf_tdds_dfi_v2_0.original_message_sequence_number.dissect(buffer, index, packet, parent)

  -- Report Function: Alphanumeric
  index, report_function = finra_finraorf_tdds_dfi_v2_0.report_function.dissect(buffer, index, packet, parent)

  -- Original Trade Information: Struct of 11 fields
  index, original_trade_information = finra_finraorf_tdds_dfi_v2_0.original_trade_information.dissect(buffer, index, packet, parent)

  -- Trade Summary Information: Struct of 9 fields
  index, trade_summary_information = finra_finraorf_tdds_dfi_v2_0.trade_summary_information.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Cancel Error Message
finra_finraorf_tdds_dfi_v2_0.trade_cancel_error_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.trade_cancel_error_message, buffer(offset, 0))
    local index = finra_finraorf_tdds_dfi_v2_0.trade_cancel_error_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_finraorf_tdds_dfi_v2_0.trade_cancel_error_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_finraorf_tdds_dfi_v2_0.trade_cancel_error_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Information

finra_finraorf_tdds_dfi_v2_0.trade_information = {}

-- Size: Trade Information
finra_finraorf_tdds_dfi_v2_0.trade_information.size =
  finra_finraorf_tdds_dfi_v2_0.report_volume.size + 
  finra_finraorf_tdds_dfi_v2_0.trade_price_denominator.size + 
  finra_finraorf_tdds_dfi_v2_0.trade_price.size + 
  finra_finraorf_tdds_dfi_v2_0.currency.size + 
  finra_finraorf_tdds_dfi_v2_0.as_of_indicator.size + 
  finra_finraorf_tdds_dfi_v2_0.execution_datetime.size + 
  finra_finraorf_tdds_dfi_v2_0.sale_condition_level_1.size + 
  finra_finraorf_tdds_dfi_v2_0.sale_condition_level_2.size + 
  finra_finraorf_tdds_dfi_v2_0.sale_condition_level_3.size + 
  finra_finraorf_tdds_dfi_v2_0.sale_condition_level_4.size + 
  finra_finraorf_tdds_dfi_v2_0.sellers_sale_days.size + 
  finra_finraorf_tdds_dfi_v2_0.price_change_indicator.size

-- Display: Trade Information
finra_finraorf_tdds_dfi_v2_0.trade_information.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Information
finra_finraorf_tdds_dfi_v2_0.trade_information.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Report Volume: Numeric
  index, report_volume = finra_finraorf_tdds_dfi_v2_0.report_volume.dissect(buffer, index, packet, parent)

  -- Trade Price Denominator: Alphanumeric
  index, trade_price_denominator = finra_finraorf_tdds_dfi_v2_0.trade_price_denominator.dissect(buffer, index, packet, parent)

  -- Trade Price: Alphanumeric
  index, trade_price = finra_finraorf_tdds_dfi_v2_0.trade_price.dissect(buffer, index, packet, parent)

  -- Currency: Alphanumeric
  index, currency = finra_finraorf_tdds_dfi_v2_0.currency.dissect(buffer, index, packet, parent)

  -- As Of Indicator: Alphabetic
  index, as_of_indicator = finra_finraorf_tdds_dfi_v2_0.as_of_indicator.dissect(buffer, index, packet, parent)

  -- Execution Datetime: Struct of 7 fields
  index, execution_datetime = finra_finraorf_tdds_dfi_v2_0.execution_datetime.dissect(buffer, index, packet, parent)

  -- Sale Condition Level 1: Alphanumeric
  index, sale_condition_level_1 = finra_finraorf_tdds_dfi_v2_0.sale_condition_level_1.dissect(buffer, index, packet, parent)

  -- Sale Condition Level 2: Alphanumeric
  index, sale_condition_level_2 = finra_finraorf_tdds_dfi_v2_0.sale_condition_level_2.dissect(buffer, index, packet, parent)

  -- Sale Condition Level 3: Alphanumeric
  index, sale_condition_level_3 = finra_finraorf_tdds_dfi_v2_0.sale_condition_level_3.dissect(buffer, index, packet, parent)

  -- Sale Condition Level 4: Alphanumeric
  index, sale_condition_level_4 = finra_finraorf_tdds_dfi_v2_0.sale_condition_level_4.dissect(buffer, index, packet, parent)

  -- Sellers Sale Days: Numeric
  index, sellers_sale_days = finra_finraorf_tdds_dfi_v2_0.sellers_sale_days.dissect(buffer, index, packet, parent)

  -- Price Change Indicator: Alphanumeric
  index, price_change_indicator = finra_finraorf_tdds_dfi_v2_0.price_change_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Information
finra_finraorf_tdds_dfi_v2_0.trade_information.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.trade_information, buffer(offset, 0))
    local index = finra_finraorf_tdds_dfi_v2_0.trade_information.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_finraorf_tdds_dfi_v2_0.trade_information.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_finraorf_tdds_dfi_v2_0.trade_information.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Report Long Form Message: Complete trade report

finra_finraorf_tdds_dfi_v2_0.trade_report_long_form_message = {}

-- Size: Trade Report Long Form Message
finra_finraorf_tdds_dfi_v2_0.trade_report_long_form_message.size =
  finra_finraorf_tdds_dfi_v2_0.message_header.size + 
  finra_finraorf_tdds_dfi_v2_0.security_symbol.size + 
  finra_finraorf_tdds_dfi_v2_0.original_dissemination_date.size + 
  finra_finraorf_tdds_dfi_v2_0.trade_information.size

-- Display: Trade Report Long Form Message
finra_finraorf_tdds_dfi_v2_0.trade_report_long_form_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Report Long Form Message
finra_finraorf_tdds_dfi_v2_0.trade_report_long_form_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Header: Struct of 5 fields
  index, message_header = finra_finraorf_tdds_dfi_v2_0.message_header.dissect(buffer, index, packet, parent)

  -- Security Symbol: Alphanumeric
  index, security_symbol = finra_finraorf_tdds_dfi_v2_0.security_symbol.dissect(buffer, index, packet, parent)

  -- Original Dissemination Date: Struct of 3 fields
  index, original_dissemination_date = finra_finraorf_tdds_dfi_v2_0.original_dissemination_date.dissect(buffer, index, packet, parent)

  -- Trade Information: Struct of 12 fields
  index, trade_information = finra_finraorf_tdds_dfi_v2_0.trade_information.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Report Long Form Message
finra_finraorf_tdds_dfi_v2_0.trade_report_long_form_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.trade_report_long_form_message, buffer(offset, 0))
    local index = finra_finraorf_tdds_dfi_v2_0.trade_report_long_form_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_finraorf_tdds_dfi_v2_0.trade_report_long_form_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_finraorf_tdds_dfi_v2_0.trade_report_long_form_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Report Short Form Message: Economized trade report

finra_finraorf_tdds_dfi_v2_0.trade_report_short_form_message = {}

-- Size: Trade Report Short Form Message
finra_finraorf_tdds_dfi_v2_0.trade_report_short_form_message.size =
  finra_finraorf_tdds_dfi_v2_0.message_header.size + 
  finra_finraorf_tdds_dfi_v2_0.security_symbol_short.size + 
  finra_finraorf_tdds_dfi_v2_0.sale_condition_level_1.size + 
  finra_finraorf_tdds_dfi_v2_0.trade_price_denominator.size + 
  finra_finraorf_tdds_dfi_v2_0.trade_price_short.size + 
  finra_finraorf_tdds_dfi_v2_0.report_volume_short.size + 
  finra_finraorf_tdds_dfi_v2_0.price_change_indicator.size

-- Display: Trade Report Short Form Message
finra_finraorf_tdds_dfi_v2_0.trade_report_short_form_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Report Short Form Message
finra_finraorf_tdds_dfi_v2_0.trade_report_short_form_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Header: Struct of 5 fields
  index, message_header = finra_finraorf_tdds_dfi_v2_0.message_header.dissect(buffer, index, packet, parent)

  -- Security Symbol Short: Alphanumeric
  index, security_symbol_short = finra_finraorf_tdds_dfi_v2_0.security_symbol_short.dissect(buffer, index, packet, parent)

  -- Sale Condition Level 1: Alphanumeric
  index, sale_condition_level_1 = finra_finraorf_tdds_dfi_v2_0.sale_condition_level_1.dissect(buffer, index, packet, parent)

  -- Trade Price Denominator: Alphanumeric
  index, trade_price_denominator = finra_finraorf_tdds_dfi_v2_0.trade_price_denominator.dissect(buffer, index, packet, parent)

  -- Trade Price Short: Numeric
  index, trade_price_short = finra_finraorf_tdds_dfi_v2_0.trade_price_short.dissect(buffer, index, packet, parent)

  -- Report Volume Short: Numeric
  index, report_volume_short = finra_finraorf_tdds_dfi_v2_0.report_volume_short.dissect(buffer, index, packet, parent)

  -- Price Change Indicator: Alphanumeric
  index, price_change_indicator = finra_finraorf_tdds_dfi_v2_0.price_change_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Report Short Form Message
finra_finraorf_tdds_dfi_v2_0.trade_report_short_form_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.trade_report_short_form_message, buffer(offset, 0))
    local index = finra_finraorf_tdds_dfi_v2_0.trade_report_short_form_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_finraorf_tdds_dfi_v2_0.trade_report_short_form_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_finraorf_tdds_dfi_v2_0.trade_report_short_form_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Message Payload: Branch

finra_finraorf_tdds_dfi_v2_0.trade_message_payload = {}

-- Dispatch: Trade Message Payload
finra_finraorf_tdds_dfi_v2_0.trade_message_payload.dispatch = {
  ["5"] = finra_finraorf_tdds_dfi_v2_0.trade_report_short_form_message.dissect,
  ["6"] = finra_finraorf_tdds_dfi_v2_0.trade_report_long_form_message.dissect,
  ["7"] = finra_finraorf_tdds_dfi_v2_0.trade_cancel_error_message.dissect,
  ["8"] = finra_finraorf_tdds_dfi_v2_0.trade_correction_message.dissect,
}

-- Dissect: Trade Message Payload
finra_finraorf_tdds_dfi_v2_0.trade_message_payload.dissect = function(buffer, offset, packet, parent, trade_message_type)
  local dissect = finra_finraorf_tdds_dfi_v2_0.trade_message_payload.dispatch[trade_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Trade Message: Trade Messages Header

finra_finraorf_tdds_dfi_v2_0.trade_message = {}

-- Calculate size of: Trade Message
finra_finraorf_tdds_dfi_v2_0.trade_message.size = function(buffer, offset)
  local index = 0

  index = index + finra_finraorf_tdds_dfi_v2_0.trade_message_type.size

  -- Calculate runtime size of Trade Message Payload field
  local trade_message_payload_offset = offset + index
  local trade_message_payload_type = buffer(trade_message_payload_offset - 1, 1):string()
  index = index + finra_finraorf_tdds_dfi_v2_0.trade_message_payload.size(buffer, trade_message_payload_offset, trade_message_payload_type)

  return index
end

-- Display: Trade Message
finra_finraorf_tdds_dfi_v2_0.trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Message
finra_finraorf_tdds_dfi_v2_0.trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Trade Message Type: 1 Byte Ascii String Enum with 4 values
  index, trade_message_type = finra_finraorf_tdds_dfi_v2_0.trade_message_type.dissect(buffer, index, packet, parent)

  -- Trade Message Payload: Runtime Type with 4 branches
  index = finra_finraorf_tdds_dfi_v2_0.trade_message_payload.dissect(buffer, index, packet, parent, trade_message_type)

  return index
end

-- Dissect: Trade Message
finra_finraorf_tdds_dfi_v2_0.trade_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.trade_message, buffer(offset, 0))
    local index = finra_finraorf_tdds_dfi_v2_0.trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_finraorf_tdds_dfi_v2_0.trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_finraorf_tdds_dfi_v2_0.trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

finra_finraorf_tdds_dfi_v2_0.payload = {}

-- Dispatch: Payload
finra_finraorf_tdds_dfi_v2_0.payload.dispatch = {
  ["T"] = finra_finraorf_tdds_dfi_v2_0.trade_message.dissect,
  ["A"] = finra_finraorf_tdds_dfi_v2_0.administrative_message.dissect,
  ["C"] = finra_finraorf_tdds_dfi_v2_0.control_message.dissect,
}

-- Dissect: Payload
finra_finraorf_tdds_dfi_v2_0.payload.dissect = function(buffer, offset, packet, parent, message_category)
  local dissect = finra_finraorf_tdds_dfi_v2_0.payload.dispatch[message_category]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message

finra_finraorf_tdds_dfi_v2_0.message = {}

-- Calculate size of: Message
finra_finraorf_tdds_dfi_v2_0.message.size = function(buffer, offset)
  local index = 0

  index = index + finra_finraorf_tdds_dfi_v2_0.message_category.size

  -- Calculate runtime size of Payload field
  local payload_offset = offset + index
  local payload_type = buffer(payload_offset - 1, 1):string()
  index = index + finra_finraorf_tdds_dfi_v2_0.payload.size(buffer, payload_offset, payload_type)

  index = index + finra_finraorf_tdds_dfi_v2_0.message_separator.size

  return index
end

-- Display: Message
finra_finraorf_tdds_dfi_v2_0.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
finra_finraorf_tdds_dfi_v2_0.message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Category: 1 Byte Ascii String Enum with 3 values
  index, message_category = finra_finraorf_tdds_dfi_v2_0.message_category.dissect(buffer, index, packet, parent)

  -- Payload: Runtime Type with 3 branches
  index = finra_finraorf_tdds_dfi_v2_0.payload.dissect(buffer, index, packet, parent, message_category)

  -- Message Separator: 1 Byte Unsigned Fixed Width Integer Enum with 2 values
  index, message_separator = finra_finraorf_tdds_dfi_v2_0.message_separator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message
finra_finraorf_tdds_dfi_v2_0.message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0.fields.message, buffer(offset, 0))
    local index = finra_finraorf_tdds_dfi_v2_0.message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = finra_finraorf_tdds_dfi_v2_0.message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return finra_finraorf_tdds_dfi_v2_0.message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Dfi Udp Packet

finra_finraorf_tdds_dfi_v2_0.packet = {}

-- Verify required size of Udp packet
finra_finraorf_tdds_dfi_v2_0.packet.requiredsize = function(buffer)
  return buffer:len() >= finra_finraorf_tdds_dfi_v2_0.block_soh.size + finra_finraorf_tdds_dfi_v2_0.message_category.size
end

-- Dissect Packet
finra_finraorf_tdds_dfi_v2_0.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Block Soh: 1 Byte Unsigned Fixed Width Integer Static
  index, block_soh = finra_finraorf_tdds_dfi_v2_0.block_soh.dissect(buffer, index, packet, parent)

  -- Dependency for Message
  local end_of_payload = buffer:len()

  -- Message: Struct of 3 fields
  local message_index = 0
  while index < end_of_payload do
    message_index = message_index + 1
    local start_of_entry = index
    index, message = finra_finraorf_tdds_dfi_v2_0.message.dissect(buffer, index, packet, parent)

    -- Stop where the entry read nothing, which would never reach the end
    if index <= start_of_entry then
      break
    end
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_finra_finraorf_tdds_dfi_v2_0.init()
end

-- Dissector for Finra FinraOrf Tdds Dfi 2.0
function omi_finra_finraorf_tdds_dfi_v2_0.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_finra_finraorf_tdds_dfi_v2_0.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_finra_finraorf_tdds_dfi_v2_0, buffer(), omi_finra_finraorf_tdds_dfi_v2_0.description, "("..buffer:len().." Bytes)")
  return finra_finraorf_tdds_dfi_v2_0.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Verify Block Soh Field
finra_finraorf_tdds_dfi_v2_0.block_soh.verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 0 + 1 then
    return false
  end

  -- Attempt to read field
  local value = buffer(0, 1):uint()

  if value == 1 then
    return true
  end

  return false
end

-- Dissector Heuristic for Finra FinraOrf Tdds Dfi 2.0 (Udp)
local function omi_finra_finraorf_tdds_dfi_v2_0_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not finra_finraorf_tdds_dfi_v2_0.packet.requiredsize(buffer) then return false end

  -- Verify Block Soh
  if not finra_finraorf_tdds_dfi_v2_0.block_soh.verify(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_finra_finraorf_tdds_dfi_v2_0
  omi_finra_finraorf_tdds_dfi_v2_0.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Finra FinraOrf Tdds Dfi 2.0
omi_finra_finraorf_tdds_dfi_v2_0:register_heuristic("udp", omi_finra_finraorf_tdds_dfi_v2_0_udp_heuristic)

-- Register Finra FinraOrf Tdds Dfi 2.0 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_finra_finraorf_tdds_dfi_v2_0)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Financial Industry Regulatory Authority
--   Version: 2.0
--   Date: Monday, September 24, 2018
--   Specification: FINRA TDDS 2.0 Data Feed Interface Specification.pdf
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
