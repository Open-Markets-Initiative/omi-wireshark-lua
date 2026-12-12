-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- NseIndia NseEgr OrderEntry NnfTrimmed 1.3 Protocol
local omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3 = Proto("Omi.NseIndia.NseEgr.OrderEntry.NnfTrimmed.v1.3", "NseIndia NseEgr OrderEntry NnfTrimmed 1.3")

-- Protocol table
local nseindia_nseegr_orderentry_nnftrimmed_v1_3 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- NseIndia NseEgr OrderEntry NnfTrimmed 1.3 Fields
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.account_num = ProtoField.new("Account Num", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.accountnum", ftypes.STRING, nil, nil, nil, "Trader account number for an order on behalf of a trader, or the broker code for a broker's own order")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.account_number = ProtoField.new("Account Number", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.accountnumber", ftypes.STRING, nil, nil, nil, "Trader account number for an order on behalf of a trader, or the broker code for a broker's own order")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.activity_time_utc = ProtoField.new("Activity Time", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.activitytime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time of the activity, seconds from midnight January 1 1980")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.activity_time = ProtoField.new("Activity Time", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.activitytime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time of the activity, seconds from midnight January 1 1980")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.activity_type = ProtoField.new("Activity Type", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.activitytype", ftypes.STRING, nil, nil, nil, "Type of the activity")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.algo_id = ProtoField.new("Algo Id", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.algoid", ftypes.INT32, nil, nil, nil, "Algo Id the exchange issued for an algorithmic order, zero for any other")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.aon = ProtoField.new("Aon", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.aon", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0200, "All or None attribute")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.ato = ProtoField.new("Ato", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.ato", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x8000, "Market order in the preopen, set in the response")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.book_type = ProtoField.new("Book Type", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.booktype", ftypes.INT16, nil, nil, nil, "Type of order. BOARD_LOT_IN_TR (20000) must have BookType 1 or 11 or 12")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.branch_id = ProtoField.new("Branch Id", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.branchid", ftypes.INT16, nil, nil, nil, "Branch Id of the trading member")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.broker_id = ProtoField.new("Broker Id", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.brokerid", ftypes.STRING, nil, nil, nil, "Trading member Id")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.buy_sell = ProtoField.new("Buy Sell", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.buysell", ftypes.INT16, nil, nil, nil, "Whether the order is a buy or a sell")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.day = ProtoField.new("Day", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.day", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x1000, "Day attribute, the default")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.disclosed_vol = ProtoField.new("Disclosed Vol", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.disclosedvol", ftypes.INT32, nil, nil, nil, "Quantity to be disclosed to the market")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.disclosed_vol_remaining = ProtoField.new("Disclosed Vol Remaining", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.disclosedvolremaining", ftypes.INT32, nil, nil, nil, "Disclosed volume remaining from the original disclosed volume after trades, zero when sent to the host")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.entry_date_time_utc = ProtoField.new("Entry Date Time", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.entrydatetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the order entered the system, seconds from midnight January 1 1980; zero in an order entry request")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.entry_date_time = ProtoField.new("Entry Date Time", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.entrydatetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the order entered the system, seconds from midnight January 1 1980; zero in an order entry request")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.error_code = ProtoField.new("Error Code", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.errorcode", ftypes.INT16, nil, nil, nil, "Type of error, zero while sending to the host")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.fill_number = ProtoField.new("Fill Number", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.fillnumber", ftypes.INT32, nil, nil, nil, "Number of the fill")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.fill_price = ProtoField.new("Fill Price", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.fillprice", ftypes.DOUBLE, nil, nil, nil, "Price of the fill, in paise")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.fill_qty = ProtoField.new("Fill Qty", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.fillqty", ftypes.INT32, nil, nil, nil, "Quantity of the fill")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.frozen = ProtoField.new("Frozen", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.frozen", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0010, "Order has gone for a freeze")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.good_till_date_seconds_utc = ProtoField.new("GoodTillDate", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.goodtilldateseconds.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Good till date as an absolute date, in seconds since midnight January 1, 1980")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.good_till_date_seconds = ProtoField.new("GoodTillDate", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.goodtilldateseconds", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Good till date as an absolute date, in seconds since midnight January 1, 1980")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.good_till_days = ProtoField.new("GoodTillDate", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.goodtilldays", ftypes.INT32, nil, nil, nil, "Good till date as a number of days, from two to the maximum days for GTC orders; zero when the order is not good till date")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.gtc = ProtoField.new("Gtc", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.gtc", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0800, "Good Till Cancel attribute")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.ioc = ProtoField.new("Ioc", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.ioc", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0400, "Immediate or Cancel attribute")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.last_activity_reference = ProtoField.new("Last Activity Reference", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.lastactivityreference", ftypes.INT64, nil, nil, nil, "In a modification or cancellation request, the LastActivityReference received in the response to the last activity on the order (an entry, modification or trade confirmation); currently in nanoseconds")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.last_modified_utc = ProtoField.new("Last Modified", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.lastmodified.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the order was last modified, seconds from midnight January 1 1980; zero in an order entry request")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.last_modified = ProtoField.new("Last Modified", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.lastmodified", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the order was last modified, seconds from midnight January 1 1980; zero in an order entry request")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.log_time_utc = ProtoField.new("Log Time", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.logtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the message was logged, seconds from midnight January 1 1980")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.log_time = ProtoField.new("Log Time", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.logtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the message was logged, seconds from midnight January 1 1980")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.matched_ind = ProtoField.new("Matched Ind", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.matchedind", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0080, "Reserved, an output")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.message = ProtoField.new("Message", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.message", ftypes.STRING, nil, nil, nil, "Nnf trimmed message")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.mf = ProtoField.new("Mf", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.mf", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0100, "Minimum Fill attribute, set when the minimum fill quantity is given")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.mkt = ProtoField.new("Mkt", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.mkt", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x4000, "Market order, set in the response")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.modified = ProtoField.new("Modified", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.modified", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0020, "Order is modified")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.modified_cancelled_by = ProtoField.new("Modified Cancelled By", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.modifiedcancelledby", ftypes.STRING, nil, nil, nil, "Who modified or cancelled the order: 'T' Trader, 'B' Branch Manager, 'M' Corporate Manager or 'C' Exchange")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.nnf_field = ProtoField.new("Nnf Field", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.nnffield", ftypes.DOUBLE, nil, nil, nil, "Fifteen digit unique identifier for the products deployed, as Exchange circular 16519 of December 14, 2010 prescribes")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.on_stop = ProtoField.new("On Stop", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.onstop", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x2000, "Stop Loss attribute")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.order_flags_reserved_eight = ProtoField.new("Order Flags Reserved Eight", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.orderflagsreservedeight", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0080, "Reserved")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.order_flags_reserved_nine = ProtoField.new("Order Flags Reserved Nine", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.orderflagsreservednine", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0100, "Reserved")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.order_flags_reserved_one = ProtoField.new("Order Flags Reserved One", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.orderflagsreservedone", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0001, "Reserved")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.order_flags_reserved_ten = ProtoField.new("Order Flags Reserved Ten", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.orderflagsreservedten", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0200, "Reserved")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.order_flags_reserved_three = ProtoField.new("Order Flags Reserved Three", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.orderflagsreservedthree", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0004, "Reserved")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.order_flags_reserved_twelve = ProtoField.new("Order Flags Reserved Twelve", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.orderflagsreservedtwelve", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0800, "Reserved")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.order_number = ProtoField.new("Order Number", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.ordernumber", ftypes.DOUBLE, nil, nil, nil, "Order number the trading system assigned")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.original_vol = ProtoField.new("Original Vol", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.originalvol", ftypes.INT32, nil, nil, nil, "Quantity of the order when it was entered")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.pan = ProtoField.new("Pan", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.pan", ftypes.STRING, nil, nil, nil, "Permanent Account Number or PAN_EXEMPT, mandatory for every order")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.preopen = ProtoField.new("Preopen", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.preopen", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0008, "If 1, a Preopen session order; if 0, a Normal Market Open order")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.price = ProtoField.new("Price", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.price", ftypes.DOUBLE, nil, nil, nil, "Price of the order, in paise")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.pro_client = ProtoField.new("Pro Client", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.proclient", ftypes.INT16, nil, nil, nil, "Whether the order is a client's (1), the broker's own (2) or a warehousing order (4)")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.reason_code = ProtoField.new("Reason Code", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.reasoncode", ftypes.INT16, nil, nil, nil, "Reason an order request was rejected or an order frozen, zero when sent to the host")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.remaining_vol = ProtoField.new("Remaining Vol", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.remainingvol", ftypes.INT32, nil, nil, nil, "Quantity remaining")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.reserved_2 = ProtoField.new("Reserved 2", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.reserved2", ftypes.BYTES, nil, nil, nil, "Reserved for future use, zero when sent to the exchange")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.reserved_24 = ProtoField.new("Reserved 24", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.reserved24", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.reserved_32 = ProtoField.new("Reserved 32", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.reserved32", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.reserved_52 = ProtoField.new("Reserved 52", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.reserved52", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.response_order_number = ProtoField.new("Response Order Number", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.responseordernumber", ftypes.DOUBLE, nil, nil, nil, "Order number the trading system assigned")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.sec_info = ProtoField.new("Sec Info", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.secinfo", ftypes.STRING, nil, nil, nil, "SEC_INFO")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.second_user_id = ProtoField.new("Second User Id", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.seconduserid", ftypes.INT32, nil, nil, nil, "Id of the user. Accepts only numbers; zero for a close out order")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.series = ProtoField.new("Series", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.series", ftypes.STRING, nil, nil, nil, "Series of the security")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.settlement_type = ProtoField.new("Settlement Type", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.settlementtype", ftypes.INT16, nil, nil, nil, "Settlement type: '0' T+0 or '1' T+1. Zero when sent to the host")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.settlor = ProtoField.new("Settlor", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.settlor", ftypes.STRING, nil, nil, nil, "Id of the participant responsible for settling the trades through the custodians; defaults to the broker code")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.st_order_flags = ProtoField.new("St Order Flags", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.storderflags", ftypes.STRING, nil, nil, nil, "Attributes of the order")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.st_order_flags_tr = ProtoField.new("St Order Flags Tr", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.storderflagstr", ftypes.STRING, nil, nil, nil, "Attributes of the trimmed order entry request")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.stpc = ProtoField.new("Stpc", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.stpc", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0002, "If 0, an order resulting in self trade is cancelled as the exchange's default action; if 1, the active order resulting in self trade is cancelled")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.suspended = ProtoField.new("Suspended", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.suspended", ftypes.STRING, nil, nil, nil, "Whether the security is suspended; blank in an order entry request")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.symbol = ProtoField.new("Symbol", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.symbol", ftypes.STRING, nil, nil, nil, "Symbol of the security")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.time_stamp_1 = ProtoField.new("Time Stamp 1", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.timestamp1", ftypes.INT64, nil, nil, nil, "Time the message arrives at the trading system host")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.time_stamp_1_char = ProtoField.new("Time Stamp 1 Char", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.timestamp1char", ftypes.STRING, nil, nil, nil, "Time the message arrives at the trading system host")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.time_stamp_2 = ProtoField.new("Time Stamp 2", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.timestamp2", ftypes.STRING, nil, nil, nil, "Number of the machine the packet is coming from")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.timestamp_utc = ProtoField.new("Timestamp", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.timestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time stamped at the matching engine in the trading system, in nanoseconds from 01-Jan-1980 00:00:00")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.timestamp = ProtoField.new("Timestamp", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.timestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time stamped at the matching engine in the trading system, in nanoseconds from 01-Jan-1980 00:00:00")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.total_vol_remaining = ProtoField.new("Total Vol Remaining", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.totalvolremaining", ftypes.INT32, nil, nil, nil, "Quantity remaining from the original quantity after trades")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.traded = ProtoField.new("Traded", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.traded", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0040, "Order is traded partially or fully")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.trader_id = ProtoField.new("Trader Id", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.traderid", ftypes.INT32, nil, nil, nil, "User ID of the user entering the order")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.trader_num = ProtoField.new("Trader Num", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.tradernum", ftypes.INT32, nil, nil, nil, "Id of the trader")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.transaction_code = ProtoField.new("Transaction Code", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.transactioncode", ftypes.INT16, nil, nil, nil, "The transaction code is ORDER_MOD_IN_TR (20040) or ORDER_CANCEL_IN_TR (20070)")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.transaction_id = ProtoField.new("Transaction Id", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.transactionid", ftypes.INT32, nil, nil, nil, "Transaction Id of the order")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.transcode = ProtoField.new("Transcode", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.transcode", ftypes.INT16, nil, nil, nil, "The transaction code is BOARD_LOT_IN_TR (20000)")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.user_id = ProtoField.new("User Id", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.userid", ftypes.INT32, nil, nil, nil, "Id of the user. Accepts only numbers; zero for a close out order")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.vol_filled_today = ProtoField.new("Vol Filled Today", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.volfilledtoday", ftypes.INT32, nil, nil, nil, "Quantity filled today")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.volume = ProtoField.new("Volume", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.volume", ftypes.INT32, nil, nil, nil, "Quantity of the order")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.volume_filled_today = ProtoField.new("Volume Filled Today", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.volumefilledtoday", ftypes.INT32, nil, nil, nil, "Quantity filled today")

-- NseIndia NseEgr OrderEntry NnfTrimmed 1.3 Framing
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.packet = ProtoField.new("Packet", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.packet", ftypes.STRING, nil, nil, nil, "NnfTrimmed Tcp block of one or more messages")

-- NseIndia NseEgr OrderEntry 1.3 Application Messages
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.order_entry_request_trimmed_message = ProtoField.new("Order Entry Request Trimmed Message", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.orderentryrequesttrimmedmessage", ftypes.STRING, nil, nil, nil, "Trimmed order entry request. Chapter 4 directs a Regular Lot order (book type 1) to this structure rather than to the interactive MS_OE_REQUEST, under transaction code 20000. Also the format for close out order entry")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.order_modify_cancel_request_trimmed_message = ProtoField.new("Order Modify Cancel Request Trimmed Message", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.ordermodifycancelrequesttrimmedmessage", ftypes.STRING, nil, nil, nil, "Trimmed order modification and cancellation request. The body text names it MS_OM_REQUEST_TR where the appendix table names it ORDER_OM_REQUEST_TR")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.order_modify_cancel_response_trimmed_message = ProtoField.new("Order Modify Cancel Response Trimmed Message", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.ordermodifycancelresponsetrimmedmessage", ftypes.STRING, nil, nil, nil, "Trimmed response to an order entry, modification or cancellation: a confirmation, a rejection, a price confirmation or an order error")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.trade_confirmation_trimmed_message = ProtoField.new("Trade Confirmation Trimmed Message", "nseindia.nseegr.orderentry.nnftrimmed.v1.3.tradeconfirmationtrimmedmessage", ftypes.STRING, nil, nil, nil, "Trimmed trade confirmation, sent when an order of a trimmed book type trades")

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.experts.undecoded = ProtoExpert.new("nseindia.nseegr.orderentry.nnftrimmed.v1.3.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.experts.trailing_bytes = ProtoExpert.new("nseindia.nseegr.orderentry.nnftrimmed.v1.3.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)

-----------------------------------------------------------------------
-- NseIndia NseEgr OrderEntry NnfTrimmed 1.3 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 },
  { 3, "DateTime Asia/Kolkata", 4 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
nseindia_nseegr_orderentry_nnftrimmed_v1_3.timestamp_format = 3

-- Offset of the source's zone from utc in seconds, as the reader states it
nseindia_nseegr_orderentry_nnftrimmed_v1_3.zone_offset = 0


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- NseIndia NseEgr OrderEntry NnfTrimmed 1.3 Element Dissection Options
show.structs = true
show.application_messages = true
show.padding = false

-- Register NseIndia NseEgr OrderEntry NnfTrimmed 1.3 Show Options
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")

omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.prefs.zone_offset = Pref.string("Asia/Kolkata Utc Offset", "", "Offset of Asia/Kolkata from Utc, as +HH:MM. This protocol names that zone and not its offset: stated here, a time kept on its clock reads as an instant, and an instant reads on its clock")

-- Handle changed preferences
function omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.prefs.show_application_messages then
    show.application_messages = omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.prefs.show_application_messages
  end
  if show.padding ~= omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.prefs.show_padding then
    show.padding = omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.prefs.show_padding
  end
  if show.structs ~= omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.prefs.show_structs then
    show.structs = omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.prefs.show_structs
  end
  if nseindia_nseegr_orderentry_nnftrimmed_v1_3.timestamp_format ~= omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.prefs.timestamp_format then
    nseindia_nseegr_orderentry_nnftrimmed_v1_3.timestamp_format = omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.prefs.timestamp_format
  end
  local sign, hours, minutes = string.match(omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.prefs.zone_offset, "^%s*([+-]?)(%d%d?):?(%d?%d?)%s*$")

  nseindia_nseegr_orderentry_nnftrimmed_v1_3.zone_offset = 0

  if hours then
    nseindia_nseegr_orderentry_nnftrimmed_v1_3.zone_offset = tonumber(hours) * 3600 + (tonumber(minutes) or 0) * 60
  end

  if sign == "-" then
    nseindia_nseegr_orderentry_nnftrimmed_v1_3.zone_offset = -nseindia_nseegr_orderentry_nnftrimmed_v1_3.zone_offset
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
-- NseIndia NseEgr OrderEntry NnfTrimmed 1.3 Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Account Num: Trader account number for an order on behalf of a trader, or the broker code for a
-- broker's own order

nseindia_nseegr_orderentry_nnftrimmed_v1_3.account_num = {}

-- Size: Account Num
nseindia_nseegr_orderentry_nnftrimmed_v1_3.account_num.size = 10

-- Display: Account Num
nseindia_nseegr_orderentry_nnftrimmed_v1_3.account_num.display = function(value)
  return "Account Num: "..value
end

-- Dissect: Account Num
nseindia_nseegr_orderentry_nnftrimmed_v1_3.account_num.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_orderentry_nnftrimmed_v1_3.account_num.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nseegr_orderentry_nnftrimmed_v1_3.account_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.account_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Account Number: Trader account number for an order on behalf of a trader, or the broker code for
-- a broker's own order

nseindia_nseegr_orderentry_nnftrimmed_v1_3.account_number = {}

-- Size: Account Number
nseindia_nseegr_orderentry_nnftrimmed_v1_3.account_number.size = 10

-- Display: Account Number
nseindia_nseegr_orderentry_nnftrimmed_v1_3.account_number.display = function(value)
  return "Account Number: "..value
end

-- Dissect: Account Number
nseindia_nseegr_orderentry_nnftrimmed_v1_3.account_number.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_orderentry_nnftrimmed_v1_3.account_number.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nseegr_orderentry_nnftrimmed_v1_3.account_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.account_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Activity Time: Time of the activity, seconds from midnight January 1 1980

nseindia_nseegr_orderentry_nnftrimmed_v1_3.activity_time = {}

-- Size: Activity Time
nseindia_nseegr_orderentry_nnftrimmed_v1_3.activity_time.size = 4

-- Parse: Activity Time
nseindia_nseegr_orderentry_nnftrimmed_v1_3.activity_time.parse = TvbRange.int

-- Dissect: Activity Time
nseindia_nseegr_orderentry_nnftrimmed_v1_3.activity_time.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_orderentry_nnftrimmed_v1_3.activity_time.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_orderentry_nnftrimmed_v1_3.activity_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.activity_time
  if nseindia_nseegr_orderentry_nnftrimmed_v1_3.timestamp_format == 3 then field = omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.activity_time_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nseegr_orderentry_nnftrimmed_v1_3.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Activity Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nseegr_orderentry_nnftrimmed_v1_3.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Activity Type: Type of the activity

nseindia_nseegr_orderentry_nnftrimmed_v1_3.activity_type = {}

-- Size: Activity Type
nseindia_nseegr_orderentry_nnftrimmed_v1_3.activity_type.size = 2

-- Display: Activity Type
nseindia_nseegr_orderentry_nnftrimmed_v1_3.activity_type.display = function(value)
  return "Activity Type: "..value
end

-- Dissect: Activity Type
nseindia_nseegr_orderentry_nnftrimmed_v1_3.activity_type.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_orderentry_nnftrimmed_v1_3.activity_type.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nseegr_orderentry_nnftrimmed_v1_3.activity_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.activity_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Algo Id: Algo Id the exchange issued for an algorithmic order, zero for any other

nseindia_nseegr_orderentry_nnftrimmed_v1_3.algo_id = {}

-- Size: Algo Id
nseindia_nseegr_orderentry_nnftrimmed_v1_3.algo_id.size = 4

-- Parse: Algo Id
nseindia_nseegr_orderentry_nnftrimmed_v1_3.algo_id.parse = TvbRange.int

-- Display: Algo Id
nseindia_nseegr_orderentry_nnftrimmed_v1_3.algo_id.display = function(value)
  return "Algo Id: "..value
end

-- Dissect: Algo Id
nseindia_nseegr_orderentry_nnftrimmed_v1_3.algo_id.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_orderentry_nnftrimmed_v1_3.algo_id.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_orderentry_nnftrimmed_v1_3.algo_id.parse(range)
  local display = nseindia_nseegr_orderentry_nnftrimmed_v1_3.algo_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.algo_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Book Type: Type of order. BOARD_LOT_IN_TR (20000) must have BookType 1 or 11 or 12

nseindia_nseegr_orderentry_nnftrimmed_v1_3.book_type = {}

-- Size: Book Type
nseindia_nseegr_orderentry_nnftrimmed_v1_3.book_type.size = 2

-- Parse: Book Type
nseindia_nseegr_orderentry_nnftrimmed_v1_3.book_type.parse = TvbRange.int

-- Display: Book Type
nseindia_nseegr_orderentry_nnftrimmed_v1_3.book_type.display = function(value)
  return "Book Type: "..value
end

-- Dissect: Book Type
nseindia_nseegr_orderentry_nnftrimmed_v1_3.book_type.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_orderentry_nnftrimmed_v1_3.book_type.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_orderentry_nnftrimmed_v1_3.book_type.parse(range)
  local display = nseindia_nseegr_orderentry_nnftrimmed_v1_3.book_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.book_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Branch Id: Branch Id of the trading member

nseindia_nseegr_orderentry_nnftrimmed_v1_3.branch_id = {}

-- Size: Branch Id
nseindia_nseegr_orderentry_nnftrimmed_v1_3.branch_id.size = 2

-- Parse: Branch Id
nseindia_nseegr_orderentry_nnftrimmed_v1_3.branch_id.parse = TvbRange.int

-- Display: Branch Id
nseindia_nseegr_orderentry_nnftrimmed_v1_3.branch_id.display = function(value)
  return "Branch Id: "..value
end

-- Dissect: Branch Id
nseindia_nseegr_orderentry_nnftrimmed_v1_3.branch_id.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_orderentry_nnftrimmed_v1_3.branch_id.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_orderentry_nnftrimmed_v1_3.branch_id.parse(range)
  local display = nseindia_nseegr_orderentry_nnftrimmed_v1_3.branch_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.branch_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Broker Id: Trading member Id

nseindia_nseegr_orderentry_nnftrimmed_v1_3.broker_id = {}

-- Size: Broker Id
nseindia_nseegr_orderentry_nnftrimmed_v1_3.broker_id.size = 5

-- Display: Broker Id
nseindia_nseegr_orderentry_nnftrimmed_v1_3.broker_id.display = function(value)
  return "Broker Id: "..value
end

-- Dissect: Broker Id
nseindia_nseegr_orderentry_nnftrimmed_v1_3.broker_id.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_orderentry_nnftrimmed_v1_3.broker_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nseegr_orderentry_nnftrimmed_v1_3.broker_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.broker_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Buy Sell: Whether the order is a buy or a sell

nseindia_nseegr_orderentry_nnftrimmed_v1_3.buy_sell = {}

-- Size: Buy Sell
nseindia_nseegr_orderentry_nnftrimmed_v1_3.buy_sell.size = 2

-- Parse: Buy Sell
nseindia_nseegr_orderentry_nnftrimmed_v1_3.buy_sell.parse = TvbRange.int

-- Display: Buy Sell
nseindia_nseegr_orderentry_nnftrimmed_v1_3.buy_sell.display = function(value)
  return "Buy Sell: "..value
end

-- Dissect: Buy Sell
nseindia_nseegr_orderentry_nnftrimmed_v1_3.buy_sell.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_orderentry_nnftrimmed_v1_3.buy_sell.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_orderentry_nnftrimmed_v1_3.buy_sell.parse(range)
  local display = nseindia_nseegr_orderentry_nnftrimmed_v1_3.buy_sell.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.buy_sell, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Disclosed Vol: Quantity to be disclosed to the market

nseindia_nseegr_orderentry_nnftrimmed_v1_3.disclosed_vol = {}

-- Size: Disclosed Vol
nseindia_nseegr_orderentry_nnftrimmed_v1_3.disclosed_vol.size = 4

-- Parse: Disclosed Vol
nseindia_nseegr_orderentry_nnftrimmed_v1_3.disclosed_vol.parse = TvbRange.int

-- Display: Disclosed Vol
nseindia_nseegr_orderentry_nnftrimmed_v1_3.disclosed_vol.display = function(value)
  return "Disclosed Vol: "..value
end

-- Dissect: Disclosed Vol
nseindia_nseegr_orderentry_nnftrimmed_v1_3.disclosed_vol.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_orderentry_nnftrimmed_v1_3.disclosed_vol.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_orderentry_nnftrimmed_v1_3.disclosed_vol.parse(range)
  local display = nseindia_nseegr_orderentry_nnftrimmed_v1_3.disclosed_vol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.disclosed_vol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Disclosed Vol Remaining: Disclosed volume remaining from the original disclosed volume after
-- trades, zero when sent to the host

nseindia_nseegr_orderentry_nnftrimmed_v1_3.disclosed_vol_remaining = {}

-- Size: Disclosed Vol Remaining
nseindia_nseegr_orderentry_nnftrimmed_v1_3.disclosed_vol_remaining.size = 4

-- Parse: Disclosed Vol Remaining
nseindia_nseegr_orderentry_nnftrimmed_v1_3.disclosed_vol_remaining.parse = TvbRange.int

-- Display: Disclosed Vol Remaining
nseindia_nseegr_orderentry_nnftrimmed_v1_3.disclosed_vol_remaining.display = function(value)
  return "Disclosed Vol Remaining: "..value
end

-- Dissect: Disclosed Vol Remaining
nseindia_nseegr_orderentry_nnftrimmed_v1_3.disclosed_vol_remaining.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_orderentry_nnftrimmed_v1_3.disclosed_vol_remaining.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_orderentry_nnftrimmed_v1_3.disclosed_vol_remaining.parse(range)
  local display = nseindia_nseegr_orderentry_nnftrimmed_v1_3.disclosed_vol_remaining.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.disclosed_vol_remaining, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Entry Date Time: Time the order entered the system, seconds from midnight January 1 1980; zero in
-- an order entry request

nseindia_nseegr_orderentry_nnftrimmed_v1_3.entry_date_time = {}

-- Size: Entry Date Time
nseindia_nseegr_orderentry_nnftrimmed_v1_3.entry_date_time.size = 4

-- Parse: Entry Date Time
nseindia_nseegr_orderentry_nnftrimmed_v1_3.entry_date_time.parse = TvbRange.int

-- Dissect: Entry Date Time
nseindia_nseegr_orderentry_nnftrimmed_v1_3.entry_date_time.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_orderentry_nnftrimmed_v1_3.entry_date_time.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_orderentry_nnftrimmed_v1_3.entry_date_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.entry_date_time
  if nseindia_nseegr_orderentry_nnftrimmed_v1_3.timestamp_format == 3 then field = omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.entry_date_time_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nseegr_orderentry_nnftrimmed_v1_3.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Entry Date Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nseegr_orderentry_nnftrimmed_v1_3.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Error Code: Type of error, zero while sending to the host

nseindia_nseegr_orderentry_nnftrimmed_v1_3.error_code = {}

-- Size: Error Code
nseindia_nseegr_orderentry_nnftrimmed_v1_3.error_code.size = 2

-- Parse: Error Code
nseindia_nseegr_orderentry_nnftrimmed_v1_3.error_code.parse = TvbRange.int

-- Display: Error Code
nseindia_nseegr_orderentry_nnftrimmed_v1_3.error_code.display = function(value)
  return "Error Code: "..value
end

-- Dissect: Error Code
nseindia_nseegr_orderentry_nnftrimmed_v1_3.error_code.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_orderentry_nnftrimmed_v1_3.error_code.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_orderentry_nnftrimmed_v1_3.error_code.parse(range)
  local display = nseindia_nseegr_orderentry_nnftrimmed_v1_3.error_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.error_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fill Number: Number of the fill

nseindia_nseegr_orderentry_nnftrimmed_v1_3.fill_number = {}

-- Size: Fill Number
nseindia_nseegr_orderentry_nnftrimmed_v1_3.fill_number.size = 4

-- Parse: Fill Number
nseindia_nseegr_orderentry_nnftrimmed_v1_3.fill_number.parse = TvbRange.int

-- Display: Fill Number
nseindia_nseegr_orderentry_nnftrimmed_v1_3.fill_number.display = function(value)
  return "Fill Number: "..value
end

-- Dissect: Fill Number
nseindia_nseegr_orderentry_nnftrimmed_v1_3.fill_number.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_orderentry_nnftrimmed_v1_3.fill_number.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_orderentry_nnftrimmed_v1_3.fill_number.parse(range)
  local display = nseindia_nseegr_orderentry_nnftrimmed_v1_3.fill_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.fill_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fill Price: Price of the fill, in paise

nseindia_nseegr_orderentry_nnftrimmed_v1_3.fill_price = {}

-- Size: Fill Price
nseindia_nseegr_orderentry_nnftrimmed_v1_3.fill_price.size = 4

-- Parse: Fill Price
nseindia_nseegr_orderentry_nnftrimmed_v1_3.fill_price.parse = TvbRange.int

-- Display: Fill Price
nseindia_nseegr_orderentry_nnftrimmed_v1_3.fill_price.display = function(value)
  return "Fill Price: "..value
end

-- Translate: Fill Price
nseindia_nseegr_orderentry_nnftrimmed_v1_3.fill_price.translate = function(raw)
  return raw/100
end

-- Dissect: Fill Price
nseindia_nseegr_orderentry_nnftrimmed_v1_3.fill_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_orderentry_nnftrimmed_v1_3.fill_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nseegr_orderentry_nnftrimmed_v1_3.fill_price.parse(range)
  local value = nseindia_nseegr_orderentry_nnftrimmed_v1_3.fill_price.translate(raw)
  local display = nseindia_nseegr_orderentry_nnftrimmed_v1_3.fill_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.fill_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fill Qty: Quantity of the fill

nseindia_nseegr_orderentry_nnftrimmed_v1_3.fill_qty = {}

-- Size: Fill Qty
nseindia_nseegr_orderentry_nnftrimmed_v1_3.fill_qty.size = 4

-- Parse: Fill Qty
nseindia_nseegr_orderentry_nnftrimmed_v1_3.fill_qty.parse = TvbRange.int

-- Display: Fill Qty
nseindia_nseegr_orderentry_nnftrimmed_v1_3.fill_qty.display = function(value)
  return "Fill Qty: "..value
end

-- Dissect: Fill Qty
nseindia_nseegr_orderentry_nnftrimmed_v1_3.fill_qty.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_orderentry_nnftrimmed_v1_3.fill_qty.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_orderentry_nnftrimmed_v1_3.fill_qty.parse(range)
  local display = nseindia_nseegr_orderentry_nnftrimmed_v1_3.fill_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.fill_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Good Till Date Seconds: Good till date as an absolute date, in seconds since midnight January 1,
-- 1980

nseindia_nseegr_orderentry_nnftrimmed_v1_3.good_till_date_seconds = {}

-- Size: Good Till Date Seconds
nseindia_nseegr_orderentry_nnftrimmed_v1_3.good_till_date_seconds.size = 4

-- Parse: Good Till Date Seconds
nseindia_nseegr_orderentry_nnftrimmed_v1_3.good_till_date_seconds.parse = TvbRange.int

-- Dissect: Good Till Date Seconds
nseindia_nseegr_orderentry_nnftrimmed_v1_3.good_till_date_seconds.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_orderentry_nnftrimmed_v1_3.good_till_date_seconds.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_orderentry_nnftrimmed_v1_3.good_till_date_seconds.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.good_till_date_seconds
  if nseindia_nseegr_orderentry_nnftrimmed_v1_3.timestamp_format == 3 then field = omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.good_till_date_seconds_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nseegr_orderentry_nnftrimmed_v1_3.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("GoodTillDate: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nseegr_orderentry_nnftrimmed_v1_3.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Good Till Days: Good till date as a number of days, from two to the maximum days for GTC orders;
-- zero when the order is not good till date

nseindia_nseegr_orderentry_nnftrimmed_v1_3.good_till_days = {}

-- Size: Good Till Days
nseindia_nseegr_orderentry_nnftrimmed_v1_3.good_till_days.size = 4

-- Parse: Good Till Days
nseindia_nseegr_orderentry_nnftrimmed_v1_3.good_till_days.parse = TvbRange.int

-- Display: Good Till Days
nseindia_nseegr_orderentry_nnftrimmed_v1_3.good_till_days.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "GoodTillDate: Not Good Till Date"
  end

  return "GoodTillDate: "..value
end

-- Dissect: Good Till Days
nseindia_nseegr_orderentry_nnftrimmed_v1_3.good_till_days.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_orderentry_nnftrimmed_v1_3.good_till_days.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_orderentry_nnftrimmed_v1_3.good_till_days.parse(range)
  local display = nseindia_nseegr_orderentry_nnftrimmed_v1_3.good_till_days.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.good_till_days, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Activity Reference: In a modification or cancellation request, the LastActivityReference
-- received in the response to the last activity on the order (an entry, modification or trade
-- confirmation); currently in nanoseconds

nseindia_nseegr_orderentry_nnftrimmed_v1_3.last_activity_reference = {}

-- Size: Last Activity Reference
nseindia_nseegr_orderentry_nnftrimmed_v1_3.last_activity_reference.size = 8

-- Parse: Last Activity Reference
nseindia_nseegr_orderentry_nnftrimmed_v1_3.last_activity_reference.parse = TvbRange.int64

-- Display: Last Activity Reference
nseindia_nseegr_orderentry_nnftrimmed_v1_3.last_activity_reference.display = function(value)
  return "Last Activity Reference: "..value
end

-- Dissect: Last Activity Reference
nseindia_nseegr_orderentry_nnftrimmed_v1_3.last_activity_reference.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_orderentry_nnftrimmed_v1_3.last_activity_reference.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_orderentry_nnftrimmed_v1_3.last_activity_reference.parse(range)
  local display = nseindia_nseegr_orderentry_nnftrimmed_v1_3.last_activity_reference.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.last_activity_reference, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Modified: Time the order was last modified, seconds from midnight January 1 1980; zero in an
-- order entry request

nseindia_nseegr_orderentry_nnftrimmed_v1_3.last_modified = {}

-- Size: Last Modified
nseindia_nseegr_orderentry_nnftrimmed_v1_3.last_modified.size = 4

-- Parse: Last Modified
nseindia_nseegr_orderentry_nnftrimmed_v1_3.last_modified.parse = TvbRange.int

-- Dissect: Last Modified
nseindia_nseegr_orderentry_nnftrimmed_v1_3.last_modified.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_orderentry_nnftrimmed_v1_3.last_modified.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_orderentry_nnftrimmed_v1_3.last_modified.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.last_modified
  if nseindia_nseegr_orderentry_nnftrimmed_v1_3.timestamp_format == 3 then field = omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.last_modified_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nseegr_orderentry_nnftrimmed_v1_3.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Last Modified: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nseegr_orderentry_nnftrimmed_v1_3.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Log Time: Time the message was logged, seconds from midnight January 1 1980

nseindia_nseegr_orderentry_nnftrimmed_v1_3.log_time = {}

-- Size: Log Time
nseindia_nseegr_orderentry_nnftrimmed_v1_3.log_time.size = 4

-- Parse: Log Time
nseindia_nseegr_orderentry_nnftrimmed_v1_3.log_time.parse = TvbRange.int

-- Dissect: Log Time
nseindia_nseegr_orderentry_nnftrimmed_v1_3.log_time.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_orderentry_nnftrimmed_v1_3.log_time.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_orderentry_nnftrimmed_v1_3.log_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.log_time
  if nseindia_nseegr_orderentry_nnftrimmed_v1_3.timestamp_format == 3 then field = omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.log_time_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nseegr_orderentry_nnftrimmed_v1_3.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Log Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nseegr_orderentry_nnftrimmed_v1_3.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Modified Cancelled By: Who modified or cancelled the order: 'T' Trader, 'B' Branch Manager, 'M'
-- Corporate Manager or 'C' Exchange

nseindia_nseegr_orderentry_nnftrimmed_v1_3.modified_cancelled_by = {}

-- Size: Modified Cancelled By
nseindia_nseegr_orderentry_nnftrimmed_v1_3.modified_cancelled_by.size = 1

-- Parse: Modified Cancelled By
nseindia_nseegr_orderentry_nnftrimmed_v1_3.modified_cancelled_by.parse = TvbRange.string

-- Display: Modified Cancelled By
nseindia_nseegr_orderentry_nnftrimmed_v1_3.modified_cancelled_by.display = function(value)
  return "Modified Cancelled By: "..value
end

-- Dissect: Modified Cancelled By
nseindia_nseegr_orderentry_nnftrimmed_v1_3.modified_cancelled_by.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_orderentry_nnftrimmed_v1_3.modified_cancelled_by.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_orderentry_nnftrimmed_v1_3.modified_cancelled_by.parse(range)
  local display = nseindia_nseegr_orderentry_nnftrimmed_v1_3.modified_cancelled_by.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.modified_cancelled_by, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Nnf Field: Fifteen digit unique identifier for the products deployed, as Exchange circular 16519
-- of December 14, 2010 prescribes

nseindia_nseegr_orderentry_nnftrimmed_v1_3.nnf_field = {}

-- Size: Nnf Field
nseindia_nseegr_orderentry_nnftrimmed_v1_3.nnf_field.size = 8

-- Parse: Nnf Field
nseindia_nseegr_orderentry_nnftrimmed_v1_3.nnf_field.parse = TvbRange.float

-- Display: Nnf Field
nseindia_nseegr_orderentry_nnftrimmed_v1_3.nnf_field.display = function(value)
  return "Nnf Field: "..string.format("%.0f", value)
end

-- Dissect: Nnf Field
nseindia_nseegr_orderentry_nnftrimmed_v1_3.nnf_field.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_orderentry_nnftrimmed_v1_3.nnf_field.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_orderentry_nnftrimmed_v1_3.nnf_field.parse(range)
  local display = nseindia_nseegr_orderentry_nnftrimmed_v1_3.nnf_field.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.nnf_field, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Number: Order number the trading system assigned

nseindia_nseegr_orderentry_nnftrimmed_v1_3.order_number = {}

-- Size: Order Number
nseindia_nseegr_orderentry_nnftrimmed_v1_3.order_number.size = 8

-- Parse: Order Number
nseindia_nseegr_orderentry_nnftrimmed_v1_3.order_number.parse = TvbRange.float

-- Display: Order Number
nseindia_nseegr_orderentry_nnftrimmed_v1_3.order_number.display = function(value)
  return "Order Number: "..string.format("%.0f", value)
end

-- Dissect: Order Number
nseindia_nseegr_orderentry_nnftrimmed_v1_3.order_number.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_orderentry_nnftrimmed_v1_3.order_number.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_orderentry_nnftrimmed_v1_3.order_number.parse(range)
  local display = nseindia_nseegr_orderentry_nnftrimmed_v1_3.order_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.order_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Original Vol: Quantity of the order when it was entered

nseindia_nseegr_orderentry_nnftrimmed_v1_3.original_vol = {}

-- Size: Original Vol
nseindia_nseegr_orderentry_nnftrimmed_v1_3.original_vol.size = 4

-- Parse: Original Vol
nseindia_nseegr_orderentry_nnftrimmed_v1_3.original_vol.parse = TvbRange.int

-- Display: Original Vol
nseindia_nseegr_orderentry_nnftrimmed_v1_3.original_vol.display = function(value)
  return "Original Vol: "..value
end

-- Dissect: Original Vol
nseindia_nseegr_orderentry_nnftrimmed_v1_3.original_vol.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_orderentry_nnftrimmed_v1_3.original_vol.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_orderentry_nnftrimmed_v1_3.original_vol.parse(range)
  local display = nseindia_nseegr_orderentry_nnftrimmed_v1_3.original_vol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.original_vol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Pan: Permanent Account Number or PAN_EXEMPT, mandatory for every order

nseindia_nseegr_orderentry_nnftrimmed_v1_3.pan = {}

-- Size: Pan
nseindia_nseegr_orderentry_nnftrimmed_v1_3.pan.size = 10

-- Display: Pan
nseindia_nseegr_orderentry_nnftrimmed_v1_3.pan.display = function(value)
  return "Pan: "..value
end

-- Dissect: Pan
nseindia_nseegr_orderentry_nnftrimmed_v1_3.pan.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_orderentry_nnftrimmed_v1_3.pan.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nseegr_orderentry_nnftrimmed_v1_3.pan.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.pan, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price: Price of the order, in paise

nseindia_nseegr_orderentry_nnftrimmed_v1_3.price = {}

-- Size: Price
nseindia_nseegr_orderentry_nnftrimmed_v1_3.price.size = 4

-- Parse: Price
nseindia_nseegr_orderentry_nnftrimmed_v1_3.price.parse = TvbRange.int

-- Display: Price
nseindia_nseegr_orderentry_nnftrimmed_v1_3.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
nseindia_nseegr_orderentry_nnftrimmed_v1_3.price.translate = function(raw)
  return raw/100
end

-- Dissect: Price
nseindia_nseegr_orderentry_nnftrimmed_v1_3.price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_orderentry_nnftrimmed_v1_3.price.size
  local range = buffer(offset, length)
  local raw = nseindia_nseegr_orderentry_nnftrimmed_v1_3.price.parse(range)
  local value = nseindia_nseegr_orderentry_nnftrimmed_v1_3.price.translate(raw)
  local display = nseindia_nseegr_orderentry_nnftrimmed_v1_3.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Pro Client: Whether the order is a client's (1), the broker's own (2) or a warehousing order (4)

nseindia_nseegr_orderentry_nnftrimmed_v1_3.pro_client = {}

-- Size: Pro Client
nseindia_nseegr_orderentry_nnftrimmed_v1_3.pro_client.size = 2

-- Parse: Pro Client
nseindia_nseegr_orderentry_nnftrimmed_v1_3.pro_client.parse = TvbRange.int

-- Display: Pro Client
nseindia_nseegr_orderentry_nnftrimmed_v1_3.pro_client.display = function(value)
  return "Pro Client: "..value
end

-- Dissect: Pro Client
nseindia_nseegr_orderentry_nnftrimmed_v1_3.pro_client.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_orderentry_nnftrimmed_v1_3.pro_client.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_orderentry_nnftrimmed_v1_3.pro_client.parse(range)
  local display = nseindia_nseegr_orderentry_nnftrimmed_v1_3.pro_client.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.pro_client, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reason Code: Reason an order request was rejected or an order frozen, zero when sent to the host

nseindia_nseegr_orderentry_nnftrimmed_v1_3.reason_code = {}

-- Size: Reason Code
nseindia_nseegr_orderentry_nnftrimmed_v1_3.reason_code.size = 2

-- Parse: Reason Code
nseindia_nseegr_orderentry_nnftrimmed_v1_3.reason_code.parse = TvbRange.int

-- Display: Reason Code
nseindia_nseegr_orderentry_nnftrimmed_v1_3.reason_code.display = function(value)
  return "Reason Code: "..value
end

-- Dissect: Reason Code
nseindia_nseegr_orderentry_nnftrimmed_v1_3.reason_code.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_orderentry_nnftrimmed_v1_3.reason_code.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_orderentry_nnftrimmed_v1_3.reason_code.parse(range)
  local display = nseindia_nseegr_orderentry_nnftrimmed_v1_3.reason_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.reason_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Remaining Vol: Quantity remaining

nseindia_nseegr_orderentry_nnftrimmed_v1_3.remaining_vol = {}

-- Size: Remaining Vol
nseindia_nseegr_orderentry_nnftrimmed_v1_3.remaining_vol.size = 4

-- Parse: Remaining Vol
nseindia_nseegr_orderentry_nnftrimmed_v1_3.remaining_vol.parse = TvbRange.int

-- Display: Remaining Vol
nseindia_nseegr_orderentry_nnftrimmed_v1_3.remaining_vol.display = function(value)
  return "Remaining Vol: "..value
end

-- Dissect: Remaining Vol
nseindia_nseegr_orderentry_nnftrimmed_v1_3.remaining_vol.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_orderentry_nnftrimmed_v1_3.remaining_vol.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_orderentry_nnftrimmed_v1_3.remaining_vol.parse(range)
  local display = nseindia_nseegr_orderentry_nnftrimmed_v1_3.remaining_vol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.remaining_vol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 2: Reserved for future use, zero when sent to the exchange

nseindia_nseegr_orderentry_nnftrimmed_v1_3.reserved_2 = {}

-- Size: Reserved 2
nseindia_nseegr_orderentry_nnftrimmed_v1_3.reserved_2.size = 2

-- Parse: Reserved 2
nseindia_nseegr_orderentry_nnftrimmed_v1_3.reserved_2.parse = TvbRange.bytes

-- Display: Reserved 2
nseindia_nseegr_orderentry_nnftrimmed_v1_3.reserved_2.display = function(value)
  return "Reserved 2: "..value
end

-- Dissect: Reserved 2
nseindia_nseegr_orderentry_nnftrimmed_v1_3.reserved_2.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_orderentry_nnftrimmed_v1_3.reserved_2.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_orderentry_nnftrimmed_v1_3.reserved_2.parse(range):tohex(false, " ")
  local display = nseindia_nseegr_orderentry_nnftrimmed_v1_3.reserved_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.reserved_2, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 24: Reserved

nseindia_nseegr_orderentry_nnftrimmed_v1_3.reserved_24 = {}

-- Size: Reserved 24
nseindia_nseegr_orderentry_nnftrimmed_v1_3.reserved_24.size = 24

-- Parse: Reserved 24
nseindia_nseegr_orderentry_nnftrimmed_v1_3.reserved_24.parse = TvbRange.bytes

-- Display: Reserved 24
nseindia_nseegr_orderentry_nnftrimmed_v1_3.reserved_24.display = function(value)
  return "Reserved 24: "..value
end

-- Dissect: Reserved 24
nseindia_nseegr_orderentry_nnftrimmed_v1_3.reserved_24.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_orderentry_nnftrimmed_v1_3.reserved_24.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_orderentry_nnftrimmed_v1_3.reserved_24.parse(range):tohex(false, " ")
  local display = nseindia_nseegr_orderentry_nnftrimmed_v1_3.reserved_24.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.reserved_24, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 32: Reserved

nseindia_nseegr_orderentry_nnftrimmed_v1_3.reserved_32 = {}

-- Size: Reserved 32
nseindia_nseegr_orderentry_nnftrimmed_v1_3.reserved_32.size = 32

-- Parse: Reserved 32
nseindia_nseegr_orderentry_nnftrimmed_v1_3.reserved_32.parse = TvbRange.bytes

-- Display: Reserved 32
nseindia_nseegr_orderentry_nnftrimmed_v1_3.reserved_32.display = function(value)
  return "Reserved 32: "..value
end

-- Dissect: Reserved 32
nseindia_nseegr_orderentry_nnftrimmed_v1_3.reserved_32.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_orderentry_nnftrimmed_v1_3.reserved_32.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_orderentry_nnftrimmed_v1_3.reserved_32.parse(range):tohex(false, " ")
  local display = nseindia_nseegr_orderentry_nnftrimmed_v1_3.reserved_32.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.reserved_32, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 52: Reserved

nseindia_nseegr_orderentry_nnftrimmed_v1_3.reserved_52 = {}

-- Size: Reserved 52
nseindia_nseegr_orderentry_nnftrimmed_v1_3.reserved_52.size = 52

-- Parse: Reserved 52
nseindia_nseegr_orderentry_nnftrimmed_v1_3.reserved_52.parse = TvbRange.bytes

-- Display: Reserved 52
nseindia_nseegr_orderentry_nnftrimmed_v1_3.reserved_52.display = function(value)
  return "Reserved 52: "..value
end

-- Dissect: Reserved 52
nseindia_nseegr_orderentry_nnftrimmed_v1_3.reserved_52.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_orderentry_nnftrimmed_v1_3.reserved_52.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_orderentry_nnftrimmed_v1_3.reserved_52.parse(range):tohex(false, " ")
  local display = nseindia_nseegr_orderentry_nnftrimmed_v1_3.reserved_52.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.reserved_52, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Response Order Number: Order number the trading system assigned

nseindia_nseegr_orderentry_nnftrimmed_v1_3.response_order_number = {}

-- Size: Response Order Number
nseindia_nseegr_orderentry_nnftrimmed_v1_3.response_order_number.size = 8

-- Parse: Response Order Number
nseindia_nseegr_orderentry_nnftrimmed_v1_3.response_order_number.parse = TvbRange.float

-- Display: Response Order Number
nseindia_nseegr_orderentry_nnftrimmed_v1_3.response_order_number.display = function(value)
  return "Response Order Number: "..string.format("%.0f", value)
end

-- Dissect: Response Order Number
nseindia_nseegr_orderentry_nnftrimmed_v1_3.response_order_number.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_orderentry_nnftrimmed_v1_3.response_order_number.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_orderentry_nnftrimmed_v1_3.response_order_number.parse(range)
  local display = nseindia_nseegr_orderentry_nnftrimmed_v1_3.response_order_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.response_order_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Second User Id: Id of the user. Accepts only numbers; zero for a close out order

nseindia_nseegr_orderentry_nnftrimmed_v1_3.second_user_id = {}

-- Size: Second User Id
nseindia_nseegr_orderentry_nnftrimmed_v1_3.second_user_id.size = 4

-- Parse: Second User Id
nseindia_nseegr_orderentry_nnftrimmed_v1_3.second_user_id.parse = TvbRange.int

-- Display: Second User Id
nseindia_nseegr_orderentry_nnftrimmed_v1_3.second_user_id.display = function(value)
  return "Second User Id: "..value
end

-- Dissect: Second User Id
nseindia_nseegr_orderentry_nnftrimmed_v1_3.second_user_id.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_orderentry_nnftrimmed_v1_3.second_user_id.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_orderentry_nnftrimmed_v1_3.second_user_id.parse(range)
  local display = nseindia_nseegr_orderentry_nnftrimmed_v1_3.second_user_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.second_user_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Series: Series of the security

nseindia_nseegr_orderentry_nnftrimmed_v1_3.series = {}

-- Size: Series
nseindia_nseegr_orderentry_nnftrimmed_v1_3.series.size = 2

-- Display: Series
nseindia_nseegr_orderentry_nnftrimmed_v1_3.series.display = function(value)
  return "Series: "..value
end

-- Dissect: Series
nseindia_nseegr_orderentry_nnftrimmed_v1_3.series.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_orderentry_nnftrimmed_v1_3.series.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nseegr_orderentry_nnftrimmed_v1_3.series.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.series, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Settlement Type: Settlement type: '0' T+0 or '1' T+1. Zero when sent to the host

nseindia_nseegr_orderentry_nnftrimmed_v1_3.settlement_type = {}

-- Size: Settlement Type
nseindia_nseegr_orderentry_nnftrimmed_v1_3.settlement_type.size = 2

-- Parse: Settlement Type
nseindia_nseegr_orderentry_nnftrimmed_v1_3.settlement_type.parse = TvbRange.int

-- Display: Settlement Type
nseindia_nseegr_orderentry_nnftrimmed_v1_3.settlement_type.display = function(value)
  return "Settlement Type: "..value
end

-- Dissect: Settlement Type
nseindia_nseegr_orderentry_nnftrimmed_v1_3.settlement_type.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_orderentry_nnftrimmed_v1_3.settlement_type.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_orderentry_nnftrimmed_v1_3.settlement_type.parse(range)
  local display = nseindia_nseegr_orderentry_nnftrimmed_v1_3.settlement_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.settlement_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Settlor: Id of the participant responsible for settling the trades through the custodians;
-- defaults to the broker code

nseindia_nseegr_orderentry_nnftrimmed_v1_3.settlor = {}

-- Size: Settlor
nseindia_nseegr_orderentry_nnftrimmed_v1_3.settlor.size = 12

-- Display: Settlor
nseindia_nseegr_orderentry_nnftrimmed_v1_3.settlor.display = function(value)
  return "Settlor: "..value
end

-- Dissect: Settlor
nseindia_nseegr_orderentry_nnftrimmed_v1_3.settlor.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_orderentry_nnftrimmed_v1_3.settlor.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nseegr_orderentry_nnftrimmed_v1_3.settlor.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.settlor, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Suspended: Whether the security is suspended; blank in an order entry request

nseindia_nseegr_orderentry_nnftrimmed_v1_3.suspended = {}

-- Size: Suspended
nseindia_nseegr_orderentry_nnftrimmed_v1_3.suspended.size = 1

-- Parse: Suspended
nseindia_nseegr_orderentry_nnftrimmed_v1_3.suspended.parse = TvbRange.string

-- Display: Suspended
nseindia_nseegr_orderentry_nnftrimmed_v1_3.suspended.display = function(value)
  return "Suspended: "..value
end

-- Dissect: Suspended
nseindia_nseegr_orderentry_nnftrimmed_v1_3.suspended.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_orderentry_nnftrimmed_v1_3.suspended.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_orderentry_nnftrimmed_v1_3.suspended.parse(range)
  local display = nseindia_nseegr_orderentry_nnftrimmed_v1_3.suspended.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.suspended, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol: Symbol of the security

nseindia_nseegr_orderentry_nnftrimmed_v1_3.symbol = {}

-- Size: Symbol
nseindia_nseegr_orderentry_nnftrimmed_v1_3.symbol.size = 10

-- Display: Symbol
nseindia_nseegr_orderentry_nnftrimmed_v1_3.symbol.display = function(value)
  return "Symbol: "..value
end

-- Dissect: Symbol
nseindia_nseegr_orderentry_nnftrimmed_v1_3.symbol.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_orderentry_nnftrimmed_v1_3.symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nseegr_orderentry_nnftrimmed_v1_3.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Time Stamp 1: Time the message arrives at the trading system host

nseindia_nseegr_orderentry_nnftrimmed_v1_3.time_stamp_1 = {}

-- Size: Time Stamp 1
nseindia_nseegr_orderentry_nnftrimmed_v1_3.time_stamp_1.size = 8

-- Parse: Time Stamp 1
nseindia_nseegr_orderentry_nnftrimmed_v1_3.time_stamp_1.parse = TvbRange.int64

-- Display: Time Stamp 1
nseindia_nseegr_orderentry_nnftrimmed_v1_3.time_stamp_1.display = function(value)
  return "Time Stamp 1: "..value
end

-- Dissect: Time Stamp 1
nseindia_nseegr_orderentry_nnftrimmed_v1_3.time_stamp_1.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_orderentry_nnftrimmed_v1_3.time_stamp_1.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_orderentry_nnftrimmed_v1_3.time_stamp_1.parse(range)
  local display = nseindia_nseegr_orderentry_nnftrimmed_v1_3.time_stamp_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.time_stamp_1, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Time Stamp 1 Char: Time the message arrives at the trading system host

nseindia_nseegr_orderentry_nnftrimmed_v1_3.time_stamp_1_char = {}

-- Size: Time Stamp 1 Char
nseindia_nseegr_orderentry_nnftrimmed_v1_3.time_stamp_1_char.size = 8

-- Display: Time Stamp 1 Char
nseindia_nseegr_orderentry_nnftrimmed_v1_3.time_stamp_1_char.display = function(value)
  return "Time Stamp 1 Char: "..value
end

-- Dissect: Time Stamp 1 Char
nseindia_nseegr_orderentry_nnftrimmed_v1_3.time_stamp_1_char.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_orderentry_nnftrimmed_v1_3.time_stamp_1_char.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nseegr_orderentry_nnftrimmed_v1_3.time_stamp_1_char.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.time_stamp_1_char, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Time Stamp 2: Number of the machine the packet is coming from

nseindia_nseegr_orderentry_nnftrimmed_v1_3.time_stamp_2 = {}

-- Size: Time Stamp 2
nseindia_nseegr_orderentry_nnftrimmed_v1_3.time_stamp_2.size = 1

-- Parse: Time Stamp 2
nseindia_nseegr_orderentry_nnftrimmed_v1_3.time_stamp_2.parse = TvbRange.string

-- Display: Time Stamp 2
nseindia_nseegr_orderentry_nnftrimmed_v1_3.time_stamp_2.display = function(value)
  return "Time Stamp 2: "..value
end

-- Dissect: Time Stamp 2
nseindia_nseegr_orderentry_nnftrimmed_v1_3.time_stamp_2.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_orderentry_nnftrimmed_v1_3.time_stamp_2.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_orderentry_nnftrimmed_v1_3.time_stamp_2.parse(range)
  local display = nseindia_nseegr_orderentry_nnftrimmed_v1_3.time_stamp_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.time_stamp_2, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Timestamp: Time stamped at the matching engine in the trading system, in nanoseconds from
-- 01-Jan-1980 00:00:00

nseindia_nseegr_orderentry_nnftrimmed_v1_3.timestamp = {}

-- Size: Timestamp
nseindia_nseegr_orderentry_nnftrimmed_v1_3.timestamp.size = 8

-- Parse: Timestamp
nseindia_nseegr_orderentry_nnftrimmed_v1_3.timestamp.parse = TvbRange.int64

-- Dissect: Timestamp
nseindia_nseegr_orderentry_nnftrimmed_v1_3.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_orderentry_nnftrimmed_v1_3.timestamp.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_orderentry_nnftrimmed_v1_3.timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.timestamp
  if nseindia_nseegr_orderentry_nnftrimmed_v1_3.timestamp_format == 3 then field = omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.timestamp_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = (value / UInt64(1000000000)):tonumber() + 315532800
  local nanos = (value % UInt64(1000000000)):tonumber()

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nseegr_orderentry_nnftrimmed_v1_3.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, nanos))
    item:set_text("Timestamp: "..os.date("!%Y-%m-%d %H:%M:%S.", seconds)..string.format("%09d", nanos).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nseegr_orderentry_nnftrimmed_v1_3.zone_offset, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Vol Remaining: Quantity remaining from the original quantity after trades

nseindia_nseegr_orderentry_nnftrimmed_v1_3.total_vol_remaining = {}

-- Size: Total Vol Remaining
nseindia_nseegr_orderentry_nnftrimmed_v1_3.total_vol_remaining.size = 4

-- Parse: Total Vol Remaining
nseindia_nseegr_orderentry_nnftrimmed_v1_3.total_vol_remaining.parse = TvbRange.int

-- Display: Total Vol Remaining
nseindia_nseegr_orderentry_nnftrimmed_v1_3.total_vol_remaining.display = function(value)
  return "Total Vol Remaining: "..value
end

-- Dissect: Total Vol Remaining
nseindia_nseegr_orderentry_nnftrimmed_v1_3.total_vol_remaining.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_orderentry_nnftrimmed_v1_3.total_vol_remaining.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_orderentry_nnftrimmed_v1_3.total_vol_remaining.parse(range)
  local display = nseindia_nseegr_orderentry_nnftrimmed_v1_3.total_vol_remaining.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.total_vol_remaining, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trader Id: User ID of the user entering the order

nseindia_nseegr_orderentry_nnftrimmed_v1_3.trader_id = {}

-- Size: Trader Id
nseindia_nseegr_orderentry_nnftrimmed_v1_3.trader_id.size = 4

-- Parse: Trader Id
nseindia_nseegr_orderentry_nnftrimmed_v1_3.trader_id.parse = TvbRange.int

-- Display: Trader Id
nseindia_nseegr_orderentry_nnftrimmed_v1_3.trader_id.display = function(value)
  return "Trader Id: "..value
end

-- Dissect: Trader Id
nseindia_nseegr_orderentry_nnftrimmed_v1_3.trader_id.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_orderentry_nnftrimmed_v1_3.trader_id.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_orderentry_nnftrimmed_v1_3.trader_id.parse(range)
  local display = nseindia_nseegr_orderentry_nnftrimmed_v1_3.trader_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.trader_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trader Num: Id of the trader

nseindia_nseegr_orderentry_nnftrimmed_v1_3.trader_num = {}

-- Size: Trader Num
nseindia_nseegr_orderentry_nnftrimmed_v1_3.trader_num.size = 4

-- Parse: Trader Num
nseindia_nseegr_orderentry_nnftrimmed_v1_3.trader_num.parse = TvbRange.int

-- Display: Trader Num
nseindia_nseegr_orderentry_nnftrimmed_v1_3.trader_num.display = function(value)
  return "Trader Num: "..value
end

-- Dissect: Trader Num
nseindia_nseegr_orderentry_nnftrimmed_v1_3.trader_num.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_orderentry_nnftrimmed_v1_3.trader_num.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_orderentry_nnftrimmed_v1_3.trader_num.parse(range)
  local display = nseindia_nseegr_orderentry_nnftrimmed_v1_3.trader_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.trader_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Transaction Code: The transaction code is ORDER_MOD_IN_TR (20040) or ORDER_CANCEL_IN_TR (20070)

nseindia_nseegr_orderentry_nnftrimmed_v1_3.transaction_code = {}

-- Size: Transaction Code
nseindia_nseegr_orderentry_nnftrimmed_v1_3.transaction_code.size = 2

-- Parse: Transaction Code
nseindia_nseegr_orderentry_nnftrimmed_v1_3.transaction_code.parse = TvbRange.int

-- Display: Transaction Code
nseindia_nseegr_orderentry_nnftrimmed_v1_3.transaction_code.labels = {
  [20000] = "Transaction Code: Order Entry Request Trimmed Message (20000)",
  [20040] = "Transaction Code: Order Modify Cancel Request Trimmed Message (20040)",
  [20070] = "Transaction Code: Order Modify Cancel Request Trimmed Message (20070)",
  [20012] = "Transaction Code: Order Modify Cancel Response Trimmed Message (20012)",
  [20042] = "Transaction Code: Order Modify Cancel Response Trimmed Message (20042)",
  [20072] = "Transaction Code: Order Modify Cancel Response Trimmed Message (20072)",
  [20073] = "Transaction Code: Order Modify Cancel Response Trimmed Message (20073)",
  [20074] = "Transaction Code: Order Modify Cancel Response Trimmed Message (20074)",
  [20075] = "Transaction Code: Order Modify Cancel Response Trimmed Message (20075)",
  [20231] = "Transaction Code: Order Modify Cancel Response Trimmed Message (20231)",
  [20222] = "Transaction Code: Trade Confirmation Trimmed Message (20222)",
}

nseindia_nseegr_orderentry_nnftrimmed_v1_3.transaction_code.display = function(value)
  return nseindia_nseegr_orderentry_nnftrimmed_v1_3.transaction_code.labels[value] or "Transaction Code: Unknown("..value..")"
end

-- Dissect: Transaction Code
nseindia_nseegr_orderentry_nnftrimmed_v1_3.transaction_code.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_orderentry_nnftrimmed_v1_3.transaction_code.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_orderentry_nnftrimmed_v1_3.transaction_code.parse(range)
  local display = nseindia_nseegr_orderentry_nnftrimmed_v1_3.transaction_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.transaction_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Transaction Id: Transaction Id of the order

nseindia_nseegr_orderentry_nnftrimmed_v1_3.transaction_id = {}

-- Size: Transaction Id
nseindia_nseegr_orderentry_nnftrimmed_v1_3.transaction_id.size = 4

-- Parse: Transaction Id
nseindia_nseegr_orderentry_nnftrimmed_v1_3.transaction_id.parse = TvbRange.int

-- Display: Transaction Id
nseindia_nseegr_orderentry_nnftrimmed_v1_3.transaction_id.display = function(value)
  return "Transaction Id: "..value
end

-- Dissect: Transaction Id
nseindia_nseegr_orderentry_nnftrimmed_v1_3.transaction_id.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_orderentry_nnftrimmed_v1_3.transaction_id.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_orderentry_nnftrimmed_v1_3.transaction_id.parse(range)
  local display = nseindia_nseegr_orderentry_nnftrimmed_v1_3.transaction_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.transaction_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Transcode: The transaction code is BOARD_LOT_IN_TR (20000)

nseindia_nseegr_orderentry_nnftrimmed_v1_3.transcode = {}

-- Size: Transcode
nseindia_nseegr_orderentry_nnftrimmed_v1_3.transcode.size = 2

-- Parse: Transcode
nseindia_nseegr_orderentry_nnftrimmed_v1_3.transcode.parse = TvbRange.int

-- Display: Transcode
nseindia_nseegr_orderentry_nnftrimmed_v1_3.transcode.display = function(value)
  return "Transcode: "..value
end

-- Dissect: Transcode
nseindia_nseegr_orderentry_nnftrimmed_v1_3.transcode.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_orderentry_nnftrimmed_v1_3.transcode.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_orderentry_nnftrimmed_v1_3.transcode.parse(range)
  local display = nseindia_nseegr_orderentry_nnftrimmed_v1_3.transcode.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.transcode, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- User Id: Id of the user. Accepts only numbers; zero for a close out order

nseindia_nseegr_orderentry_nnftrimmed_v1_3.user_id = {}

-- Size: User Id
nseindia_nseegr_orderentry_nnftrimmed_v1_3.user_id.size = 4

-- Parse: User Id
nseindia_nseegr_orderentry_nnftrimmed_v1_3.user_id.parse = TvbRange.int

-- Display: User Id
nseindia_nseegr_orderentry_nnftrimmed_v1_3.user_id.display = function(value)
  return "User Id: "..value
end

-- Dissect: User Id
nseindia_nseegr_orderentry_nnftrimmed_v1_3.user_id.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_orderentry_nnftrimmed_v1_3.user_id.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_orderentry_nnftrimmed_v1_3.user_id.parse(range)
  local display = nseindia_nseegr_orderentry_nnftrimmed_v1_3.user_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.user_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Vol Filled Today: Quantity filled today

nseindia_nseegr_orderentry_nnftrimmed_v1_3.vol_filled_today = {}

-- Size: Vol Filled Today
nseindia_nseegr_orderentry_nnftrimmed_v1_3.vol_filled_today.size = 4

-- Parse: Vol Filled Today
nseindia_nseegr_orderentry_nnftrimmed_v1_3.vol_filled_today.parse = TvbRange.int

-- Display: Vol Filled Today
nseindia_nseegr_orderentry_nnftrimmed_v1_3.vol_filled_today.display = function(value)
  return "Vol Filled Today: "..value
end

-- Dissect: Vol Filled Today
nseindia_nseegr_orderentry_nnftrimmed_v1_3.vol_filled_today.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_orderentry_nnftrimmed_v1_3.vol_filled_today.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_orderentry_nnftrimmed_v1_3.vol_filled_today.parse(range)
  local display = nseindia_nseegr_orderentry_nnftrimmed_v1_3.vol_filled_today.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.vol_filled_today, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Volume: Quantity of the order

nseindia_nseegr_orderentry_nnftrimmed_v1_3.volume = {}

-- Size: Volume
nseindia_nseegr_orderentry_nnftrimmed_v1_3.volume.size = 4

-- Parse: Volume
nseindia_nseegr_orderentry_nnftrimmed_v1_3.volume.parse = TvbRange.int

-- Display: Volume
nseindia_nseegr_orderentry_nnftrimmed_v1_3.volume.display = function(value)
  return "Volume: "..value
end

-- Dissect: Volume
nseindia_nseegr_orderentry_nnftrimmed_v1_3.volume.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_orderentry_nnftrimmed_v1_3.volume.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_orderentry_nnftrimmed_v1_3.volume.parse(range)
  local display = nseindia_nseegr_orderentry_nnftrimmed_v1_3.volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Volume Filled Today: Quantity filled today

nseindia_nseegr_orderentry_nnftrimmed_v1_3.volume_filled_today = {}

-- Size: Volume Filled Today
nseindia_nseegr_orderentry_nnftrimmed_v1_3.volume_filled_today.size = 4

-- Parse: Volume Filled Today
nseindia_nseegr_orderentry_nnftrimmed_v1_3.volume_filled_today.parse = TvbRange.int

-- Display: Volume Filled Today
nseindia_nseegr_orderentry_nnftrimmed_v1_3.volume_filled_today.display = function(value)
  return "Volume Filled Today: "..value
end

-- Dissect: Volume Filled Today
nseindia_nseegr_orderentry_nnftrimmed_v1_3.volume_filled_today.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_orderentry_nnftrimmed_v1_3.volume_filled_today.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_orderentry_nnftrimmed_v1_3.volume_filled_today.parse(range)
  local display = nseindia_nseegr_orderentry_nnftrimmed_v1_3.volume_filled_today.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.volume_filled_today, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect NseIndia NseEgr OrderEntry NnfTrimmed 1.3
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Sec Info: SEC_INFO

nseindia_nseegr_orderentry_nnftrimmed_v1_3.sec_info = {}

-- Size: Sec Info
nseindia_nseegr_orderentry_nnftrimmed_v1_3.sec_info.size =
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.symbol.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.series.size

-- Display: Sec Info
nseindia_nseegr_orderentry_nnftrimmed_v1_3.sec_info.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sec Info
nseindia_nseegr_orderentry_nnftrimmed_v1_3.sec_info.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol: CHAR
  index, symbol = nseindia_nseegr_orderentry_nnftrimmed_v1_3.symbol.dissect(buffer, index, packet, parent)

  -- Series: CHAR
  index, series = nseindia_nseegr_orderentry_nnftrimmed_v1_3.series.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sec Info
nseindia_nseegr_orderentry_nnftrimmed_v1_3.sec_info.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.sec_info, buffer(offset, 0))
    local index = nseindia_nseegr_orderentry_nnftrimmed_v1_3.sec_info.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseegr_orderentry_nnftrimmed_v1_3.sec_info.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseegr_orderentry_nnftrimmed_v1_3.sec_info.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- St Order Flags: Attributes of the order

nseindia_nseegr_orderentry_nnftrimmed_v1_3.st_order_flags = {}

-- Size: St Order Flags
nseindia_nseegr_orderentry_nnftrimmed_v1_3.st_order_flags.size = 2

-- Parse: St Order Flags
nseindia_nseegr_orderentry_nnftrimmed_v1_3.st_order_flags.parse = TvbRange.uint

-- Display: St Order Flags
nseindia_nseegr_orderentry_nnftrimmed_v1_3.st_order_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Stpc flag set?
  if bit.band(value, 0x0002) ~= 0 then
    flags[#flags + 1] = "Stpc"
  end
  -- Is Preopen flag set?
  if bit.band(value, 0x0008) ~= 0 then
    flags[#flags + 1] = "Preopen"
  end
  -- Is Frozen flag set?
  if bit.band(value, 0x0010) ~= 0 then
    flags[#flags + 1] = "Frozen"
  end
  -- Is Modified flag set?
  if bit.band(value, 0x0020) ~= 0 then
    flags[#flags + 1] = "Modified"
  end
  -- Is Traded flag set?
  if bit.band(value, 0x0040) ~= 0 then
    flags[#flags + 1] = "Traded"
  end
  -- Is Ioc flag set?
  if bit.band(value, 0x0400) ~= 0 then
    flags[#flags + 1] = "Ioc"
  end
  -- Is Day flag set?
  if bit.band(value, 0x1000) ~= 0 then
    flags[#flags + 1] = "Day"
  end
  -- Is On Stop flag set?
  if bit.band(value, 0x2000) ~= 0 then
    flags[#flags + 1] = "On Stop"
  end
  -- Is Mkt flag set?
  if bit.band(value, 0x4000) ~= 0 then
    flags[#flags + 1] = "Mkt"
  end
  -- Is Ato flag set?
  if bit.band(value, 0x8000) ~= 0 then
    flags[#flags + 1] = "Ato"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: St Order Flags
nseindia_nseegr_orderentry_nnftrimmed_v1_3.st_order_flags.bits = function(range, value, packet, parent)

  -- Order Flags Reserved One: 1 Bit
  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.order_flags_reserved_one, range, value)

  -- Stpc: 1 Bit
  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.stpc, range, value)

  -- Order Flags Reserved Three: 1 Bit
  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.order_flags_reserved_three, range, value)

  -- Preopen: 1 Bit
  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.preopen, range, value)

  -- Frozen: 1 Bit
  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.frozen, range, value)

  -- Modified: 1 Bit
  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.modified, range, value)

  -- Traded: 1 Bit
  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.traded, range, value)

  -- Order Flags Reserved Eight: 1 Bit
  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.order_flags_reserved_eight, range, value)

  -- Order Flags Reserved Nine: 1 Bit
  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.order_flags_reserved_nine, range, value)

  -- Order Flags Reserved Ten: 1 Bit
  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.order_flags_reserved_ten, range, value)

  -- Ioc: 1 Bit
  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.ioc, range, value)

  -- Order Flags Reserved Twelve: 1 Bit
  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.order_flags_reserved_twelve, range, value)

  -- Day: 1 Bit
  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.day, range, value)

  -- On Stop: 1 Bit
  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.on_stop, range, value)

  -- Mkt: 1 Bit
  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.mkt, range, value)

  -- Ato: 1 Bit
  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.ato, range, value)
end

-- Dissect: St Order Flags
nseindia_nseegr_orderentry_nnftrimmed_v1_3.st_order_flags.dissect = function(buffer, offset, packet, parent)
  local size = nseindia_nseegr_orderentry_nnftrimmed_v1_3.st_order_flags.size
  local range = buffer(offset, size)
  local value = nseindia_nseegr_orderentry_nnftrimmed_v1_3.st_order_flags.parse(range)
  local display = nseindia_nseegr_orderentry_nnftrimmed_v1_3.st_order_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.st_order_flags, range, display)

  if show.structs then
    nseindia_nseegr_orderentry_nnftrimmed_v1_3.st_order_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Trade Confirmation Trimmed Message: Trimmed trade confirmation, sent when an order of a trimmed
-- book type trades

nseindia_nseegr_orderentry_nnftrimmed_v1_3.trade_confirmation_trimmed_message = {}

-- Size: Trade Confirmation Trimmed Message
nseindia_nseegr_orderentry_nnftrimmed_v1_3.trade_confirmation_trimmed_message.size =
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.transaction_code.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.log_time.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.user_id.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.timestamp.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.time_stamp_1_char.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.response_order_number.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.time_stamp_2.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.broker_id.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.trader_num.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.buy_sell.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.account_num.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.original_vol.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.disclosed_vol.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.remaining_vol.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.disclosed_vol_remaining.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.price.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.st_order_flags.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.fill_number.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.fill_qty.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.fill_price.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.vol_filled_today.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.activity_type.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.activity_time.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.sec_info.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.book_type.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.pro_client.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.pan.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.algo_id.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.reserved_2.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.last_activity_reference.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.reserved_52.size

-- Display: Trade Confirmation Trimmed Message
nseindia_nseegr_orderentry_nnftrimmed_v1_3.trade_confirmation_trimmed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Confirmation Trimmed Message
nseindia_nseegr_orderentry_nnftrimmed_v1_3.trade_confirmation_trimmed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transaction Code: SHORT
  index, transaction_code = nseindia_nseegr_orderentry_nnftrimmed_v1_3.transaction_code.dissect(buffer, index, packet, parent)

  -- Log Time: LONG
  index, log_time = nseindia_nseegr_orderentry_nnftrimmed_v1_3.log_time.dissect(buffer, index, packet, parent)

  -- User Id: LONG
  index, user_id = nseindia_nseegr_orderentry_nnftrimmed_v1_3.user_id.dissect(buffer, index, packet, parent)

  -- Timestamp: LONG LONG
  index, timestamp = nseindia_nseegr_orderentry_nnftrimmed_v1_3.timestamp.dissect(buffer, index, packet, parent)

  -- Time Stamp 1 Char: CHAR
  index, time_stamp_1_char = nseindia_nseegr_orderentry_nnftrimmed_v1_3.time_stamp_1_char.dissect(buffer, index, packet, parent)

  -- Response Order Number: DOUBLE
  index, response_order_number = nseindia_nseegr_orderentry_nnftrimmed_v1_3.response_order_number.dissect(buffer, index, packet, parent)

  -- Time Stamp 2: CHAR
  index, time_stamp_2 = nseindia_nseegr_orderentry_nnftrimmed_v1_3.time_stamp_2.dissect(buffer, index, packet, parent)

  -- Broker Id: CHAR
  index, broker_id = nseindia_nseegr_orderentry_nnftrimmed_v1_3.broker_id.dissect(buffer, index, packet, parent)

  -- Trader Num: LONG
  index, trader_num = nseindia_nseegr_orderentry_nnftrimmed_v1_3.trader_num.dissect(buffer, index, packet, parent)

  -- Buy Sell: SHORT
  index, buy_sell = nseindia_nseegr_orderentry_nnftrimmed_v1_3.buy_sell.dissect(buffer, index, packet, parent)

  -- Account Num: CHAR
  index, account_num = nseindia_nseegr_orderentry_nnftrimmed_v1_3.account_num.dissect(buffer, index, packet, parent)

  -- Original Vol: LONG
  index, original_vol = nseindia_nseegr_orderentry_nnftrimmed_v1_3.original_vol.dissect(buffer, index, packet, parent)

  -- Disclosed Vol: LONG
  index, disclosed_vol = nseindia_nseegr_orderentry_nnftrimmed_v1_3.disclosed_vol.dissect(buffer, index, packet, parent)

  -- Remaining Vol: LONG
  index, remaining_vol = nseindia_nseegr_orderentry_nnftrimmed_v1_3.remaining_vol.dissect(buffer, index, packet, parent)

  -- Disclosed Vol Remaining: LONG
  index, disclosed_vol_remaining = nseindia_nseegr_orderentry_nnftrimmed_v1_3.disclosed_vol_remaining.dissect(buffer, index, packet, parent)

  -- Price: LONG
  index, price = nseindia_nseegr_orderentry_nnftrimmed_v1_3.price.dissect(buffer, index, packet, parent)

  -- St Order Flags: Struct of 16 fields
  index, st_order_flags = nseindia_nseegr_orderentry_nnftrimmed_v1_3.st_order_flags.dissect(buffer, index, packet, parent)

  -- Fill Number: LONG
  index, fill_number = nseindia_nseegr_orderentry_nnftrimmed_v1_3.fill_number.dissect(buffer, index, packet, parent)

  -- Fill Qty: LONG
  index, fill_qty = nseindia_nseegr_orderentry_nnftrimmed_v1_3.fill_qty.dissect(buffer, index, packet, parent)

  -- Fill Price: LONG
  index, fill_price = nseindia_nseegr_orderentry_nnftrimmed_v1_3.fill_price.dissect(buffer, index, packet, parent)

  -- Vol Filled Today: LONG
  index, vol_filled_today = nseindia_nseegr_orderentry_nnftrimmed_v1_3.vol_filled_today.dissect(buffer, index, packet, parent)

  -- Activity Type: CHAR
  index, activity_type = nseindia_nseegr_orderentry_nnftrimmed_v1_3.activity_type.dissect(buffer, index, packet, parent)

  -- Activity Time: LONG
  index, activity_time = nseindia_nseegr_orderentry_nnftrimmed_v1_3.activity_time.dissect(buffer, index, packet, parent)

  -- Sec Info: Struct of 2 fields
  index, sec_info = nseindia_nseegr_orderentry_nnftrimmed_v1_3.sec_info.dissect(buffer, index, packet, parent)

  -- Book Type: SHORT
  index, book_type = nseindia_nseegr_orderentry_nnftrimmed_v1_3.book_type.dissect(buffer, index, packet, parent)

  -- Pro Client: SHORT
  index, pro_client = nseindia_nseegr_orderentry_nnftrimmed_v1_3.pro_client.dissect(buffer, index, packet, parent)

  -- Pan: CHAR
  index, pan = nseindia_nseegr_orderentry_nnftrimmed_v1_3.pan.dissect(buffer, index, packet, parent)

  -- Algo Id: LONG
  index, algo_id = nseindia_nseegr_orderentry_nnftrimmed_v1_3.algo_id.dissect(buffer, index, packet, parent)

  -- Reserved 2: SHORT
  if show.padding then
    index, reserved_2 = nseindia_nseegr_orderentry_nnftrimmed_v1_3.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nseegr_orderentry_nnftrimmed_v1_3.reserved_2.size
  end

  -- Last Activity Reference: LONG LONG
  index, last_activity_reference = nseindia_nseegr_orderentry_nnftrimmed_v1_3.last_activity_reference.dissect(buffer, index, packet, parent)

  -- Reserved 52: CHAR
  if show.padding then
    index, reserved_52 = nseindia_nseegr_orderentry_nnftrimmed_v1_3.reserved_52.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nseegr_orderentry_nnftrimmed_v1_3.reserved_52.size
  end

  return index
end

-- Dissect: Trade Confirmation Trimmed Message
nseindia_nseegr_orderentry_nnftrimmed_v1_3.trade_confirmation_trimmed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.trade_confirmation_trimmed_message, buffer(offset, 0))
    local index = nseindia_nseegr_orderentry_nnftrimmed_v1_3.trade_confirmation_trimmed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseegr_orderentry_nnftrimmed_v1_3.trade_confirmation_trimmed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseegr_orderentry_nnftrimmed_v1_3.trade_confirmation_trimmed_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Modify Cancel Response Trimmed Message: Trimmed response to an order entry, modification or
-- cancellation: a confirmation, a rejection, a price confirmation or an order error

nseindia_nseegr_orderentry_nnftrimmed_v1_3.order_modify_cancel_response_trimmed_message = {}

-- Size: Order Modify Cancel Response Trimmed Message
nseindia_nseegr_orderentry_nnftrimmed_v1_3.order_modify_cancel_response_trimmed_message.size =
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.transaction_code.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.log_time.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.user_id.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.error_code.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.time_stamp_1.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.time_stamp_2.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.modified_cancelled_by.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.reason_code.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.sec_info.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.order_number.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.account_number.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.book_type.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.buy_sell.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.disclosed_vol.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.disclosed_vol_remaining.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.total_vol_remaining.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.volume.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.volume_filled_today.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.price.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.entry_date_time.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.last_modified.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.st_order_flags.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.branch_id.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.second_user_id.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.broker_id.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.suspended.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.settlor.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.pro_client.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.settlement_type.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.nnf_field.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.transaction_id.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.timestamp.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.pan.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.algo_id.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.reserved_2.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.last_activity_reference.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.reserved_52.size

-- Display: Order Modify Cancel Response Trimmed Message
nseindia_nseegr_orderentry_nnftrimmed_v1_3.order_modify_cancel_response_trimmed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Modify Cancel Response Trimmed Message
nseindia_nseegr_orderentry_nnftrimmed_v1_3.order_modify_cancel_response_trimmed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transaction Code: SHORT
  index, transaction_code = nseindia_nseegr_orderentry_nnftrimmed_v1_3.transaction_code.dissect(buffer, index, packet, parent)

  -- Log Time: LONG
  index, log_time = nseindia_nseegr_orderentry_nnftrimmed_v1_3.log_time.dissect(buffer, index, packet, parent)

  -- User Id: LONG
  index, user_id = nseindia_nseegr_orderentry_nnftrimmed_v1_3.user_id.dissect(buffer, index, packet, parent)

  -- Error Code: SHORT
  index, error_code = nseindia_nseegr_orderentry_nnftrimmed_v1_3.error_code.dissect(buffer, index, packet, parent)

  -- Time Stamp 1: LONG LONG
  index, time_stamp_1 = nseindia_nseegr_orderentry_nnftrimmed_v1_3.time_stamp_1.dissect(buffer, index, packet, parent)

  -- Time Stamp 2: CHAR
  index, time_stamp_2 = nseindia_nseegr_orderentry_nnftrimmed_v1_3.time_stamp_2.dissect(buffer, index, packet, parent)

  -- Modified Cancelled By: CHAR
  index, modified_cancelled_by = nseindia_nseegr_orderentry_nnftrimmed_v1_3.modified_cancelled_by.dissect(buffer, index, packet, parent)

  -- Reason Code: SHORT
  index, reason_code = nseindia_nseegr_orderentry_nnftrimmed_v1_3.reason_code.dissect(buffer, index, packet, parent)

  -- Sec Info: Struct of 2 fields
  index, sec_info = nseindia_nseegr_orderentry_nnftrimmed_v1_3.sec_info.dissect(buffer, index, packet, parent)

  -- Order Number: DOUBLE
  index, order_number = nseindia_nseegr_orderentry_nnftrimmed_v1_3.order_number.dissect(buffer, index, packet, parent)

  -- Account Number: CHAR
  index, account_number = nseindia_nseegr_orderentry_nnftrimmed_v1_3.account_number.dissect(buffer, index, packet, parent)

  -- Book Type: SHORT
  index, book_type = nseindia_nseegr_orderentry_nnftrimmed_v1_3.book_type.dissect(buffer, index, packet, parent)

  -- Buy Sell: SHORT
  index, buy_sell = nseindia_nseegr_orderentry_nnftrimmed_v1_3.buy_sell.dissect(buffer, index, packet, parent)

  -- Disclosed Vol: LONG
  index, disclosed_vol = nseindia_nseegr_orderentry_nnftrimmed_v1_3.disclosed_vol.dissect(buffer, index, packet, parent)

  -- Disclosed Vol Remaining: LONG
  index, disclosed_vol_remaining = nseindia_nseegr_orderentry_nnftrimmed_v1_3.disclosed_vol_remaining.dissect(buffer, index, packet, parent)

  -- Total Vol Remaining: LONG
  index, total_vol_remaining = nseindia_nseegr_orderentry_nnftrimmed_v1_3.total_vol_remaining.dissect(buffer, index, packet, parent)

  -- Volume: LONG
  index, volume = nseindia_nseegr_orderentry_nnftrimmed_v1_3.volume.dissect(buffer, index, packet, parent)

  -- Volume Filled Today: LONG
  index, volume_filled_today = nseindia_nseegr_orderentry_nnftrimmed_v1_3.volume_filled_today.dissect(buffer, index, packet, parent)

  -- Price: LONG
  index, price = nseindia_nseegr_orderentry_nnftrimmed_v1_3.price.dissect(buffer, index, packet, parent)

  -- Entry Date Time: LONG
  index, entry_date_time = nseindia_nseegr_orderentry_nnftrimmed_v1_3.entry_date_time.dissect(buffer, index, packet, parent)

  -- Last Modified: LONG
  index, last_modified = nseindia_nseegr_orderentry_nnftrimmed_v1_3.last_modified.dissect(buffer, index, packet, parent)

  -- St Order Flags: Struct of 16 fields
  index, st_order_flags = nseindia_nseegr_orderentry_nnftrimmed_v1_3.st_order_flags.dissect(buffer, index, packet, parent)

  -- Branch Id: SHORT
  index, branch_id = nseindia_nseegr_orderentry_nnftrimmed_v1_3.branch_id.dissect(buffer, index, packet, parent)

  -- Second User Id: LONG
  index, second_user_id = nseindia_nseegr_orderentry_nnftrimmed_v1_3.second_user_id.dissect(buffer, index, packet, parent)

  -- Broker Id: CHAR
  index, broker_id = nseindia_nseegr_orderentry_nnftrimmed_v1_3.broker_id.dissect(buffer, index, packet, parent)

  -- Suspended: CHAR
  index, suspended = nseindia_nseegr_orderentry_nnftrimmed_v1_3.suspended.dissect(buffer, index, packet, parent)

  -- Settlor: CHAR
  index, settlor = nseindia_nseegr_orderentry_nnftrimmed_v1_3.settlor.dissect(buffer, index, packet, parent)

  -- Pro Client: SHORT
  index, pro_client = nseindia_nseegr_orderentry_nnftrimmed_v1_3.pro_client.dissect(buffer, index, packet, parent)

  -- Settlement Type: SHORT
  index, settlement_type = nseindia_nseegr_orderentry_nnftrimmed_v1_3.settlement_type.dissect(buffer, index, packet, parent)

  -- Nnf Field: DOUBLE
  index, nnf_field = nseindia_nseegr_orderentry_nnftrimmed_v1_3.nnf_field.dissect(buffer, index, packet, parent)

  -- Transaction Id: LONG
  index, transaction_id = nseindia_nseegr_orderentry_nnftrimmed_v1_3.transaction_id.dissect(buffer, index, packet, parent)

  -- Timestamp: LONG LONG
  index, timestamp = nseindia_nseegr_orderentry_nnftrimmed_v1_3.timestamp.dissect(buffer, index, packet, parent)

  -- Pan: CHAR
  index, pan = nseindia_nseegr_orderentry_nnftrimmed_v1_3.pan.dissect(buffer, index, packet, parent)

  -- Algo Id: LONG
  index, algo_id = nseindia_nseegr_orderentry_nnftrimmed_v1_3.algo_id.dissect(buffer, index, packet, parent)

  -- Reserved 2: SHORT
  if show.padding then
    index, reserved_2 = nseindia_nseegr_orderentry_nnftrimmed_v1_3.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nseegr_orderentry_nnftrimmed_v1_3.reserved_2.size
  end

  -- Last Activity Reference: LONG LONG
  index, last_activity_reference = nseindia_nseegr_orderentry_nnftrimmed_v1_3.last_activity_reference.dissect(buffer, index, packet, parent)

  -- Reserved 52: CHAR
  if show.padding then
    index, reserved_52 = nseindia_nseegr_orderentry_nnftrimmed_v1_3.reserved_52.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nseegr_orderentry_nnftrimmed_v1_3.reserved_52.size
  end

  return index
end

-- Dissect: Order Modify Cancel Response Trimmed Message
nseindia_nseegr_orderentry_nnftrimmed_v1_3.order_modify_cancel_response_trimmed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.order_modify_cancel_response_trimmed_message, buffer(offset, 0))
    local index = nseindia_nseegr_orderentry_nnftrimmed_v1_3.order_modify_cancel_response_trimmed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseegr_orderentry_nnftrimmed_v1_3.order_modify_cancel_response_trimmed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseegr_orderentry_nnftrimmed_v1_3.order_modify_cancel_response_trimmed_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Modify Cancel Request Trimmed Message: Trimmed order modification and cancellation request.
-- The body text names it MS_OM_REQUEST_TR where the appendix table names it ORDER_OM_REQUEST_TR

nseindia_nseegr_orderentry_nnftrimmed_v1_3.order_modify_cancel_request_trimmed_message = {}

-- Size: Order Modify Cancel Request Trimmed Message
nseindia_nseegr_orderentry_nnftrimmed_v1_3.order_modify_cancel_request_trimmed_message.size =
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.transaction_code.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.log_time.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.user_id.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.error_code.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.time_stamp_1.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.time_stamp_2.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.modified_cancelled_by.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.reason_code.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.sec_info.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.order_number.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.account_number.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.book_type.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.buy_sell.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.disclosed_vol.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.disclosed_vol_remaining.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.total_vol_remaining.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.volume.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.volume_filled_today.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.price.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.entry_date_time.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.last_modified.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.st_order_flags.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.branch_id.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.second_user_id.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.broker_id.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.suspended.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.settlor.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.pro_client.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.settlement_type.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.nnf_field.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.transaction_id.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.pan.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.algo_id.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.reserved_2.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.last_activity_reference.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.reserved_24.size

-- Display: Order Modify Cancel Request Trimmed Message
nseindia_nseegr_orderentry_nnftrimmed_v1_3.order_modify_cancel_request_trimmed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Modify Cancel Request Trimmed Message
nseindia_nseegr_orderentry_nnftrimmed_v1_3.order_modify_cancel_request_trimmed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transaction Code: SHORT
  index, transaction_code = nseindia_nseegr_orderentry_nnftrimmed_v1_3.transaction_code.dissect(buffer, index, packet, parent)

  -- Log Time: LONG
  index, log_time = nseindia_nseegr_orderentry_nnftrimmed_v1_3.log_time.dissect(buffer, index, packet, parent)

  -- User Id: LONG
  index, user_id = nseindia_nseegr_orderentry_nnftrimmed_v1_3.user_id.dissect(buffer, index, packet, parent)

  -- Error Code: SHORT
  index, error_code = nseindia_nseegr_orderentry_nnftrimmed_v1_3.error_code.dissect(buffer, index, packet, parent)

  -- Time Stamp 1: LONG LONG
  index, time_stamp_1 = nseindia_nseegr_orderentry_nnftrimmed_v1_3.time_stamp_1.dissect(buffer, index, packet, parent)

  -- Time Stamp 2: CHAR
  index, time_stamp_2 = nseindia_nseegr_orderentry_nnftrimmed_v1_3.time_stamp_2.dissect(buffer, index, packet, parent)

  -- Modified Cancelled By: CHAR
  index, modified_cancelled_by = nseindia_nseegr_orderentry_nnftrimmed_v1_3.modified_cancelled_by.dissect(buffer, index, packet, parent)

  -- Reason Code: SHORT
  index, reason_code = nseindia_nseegr_orderentry_nnftrimmed_v1_3.reason_code.dissect(buffer, index, packet, parent)

  -- Sec Info: Struct of 2 fields
  index, sec_info = nseindia_nseegr_orderentry_nnftrimmed_v1_3.sec_info.dissect(buffer, index, packet, parent)

  -- Order Number: DOUBLE
  index, order_number = nseindia_nseegr_orderentry_nnftrimmed_v1_3.order_number.dissect(buffer, index, packet, parent)

  -- Account Number: CHAR
  index, account_number = nseindia_nseegr_orderentry_nnftrimmed_v1_3.account_number.dissect(buffer, index, packet, parent)

  -- Book Type: SHORT
  index, book_type = nseindia_nseegr_orderentry_nnftrimmed_v1_3.book_type.dissect(buffer, index, packet, parent)

  -- Buy Sell: SHORT
  index, buy_sell = nseindia_nseegr_orderentry_nnftrimmed_v1_3.buy_sell.dissect(buffer, index, packet, parent)

  -- Disclosed Vol: LONG
  index, disclosed_vol = nseindia_nseegr_orderentry_nnftrimmed_v1_3.disclosed_vol.dissect(buffer, index, packet, parent)

  -- Disclosed Vol Remaining: LONG
  index, disclosed_vol_remaining = nseindia_nseegr_orderentry_nnftrimmed_v1_3.disclosed_vol_remaining.dissect(buffer, index, packet, parent)

  -- Total Vol Remaining: LONG
  index, total_vol_remaining = nseindia_nseegr_orderentry_nnftrimmed_v1_3.total_vol_remaining.dissect(buffer, index, packet, parent)

  -- Volume: LONG
  index, volume = nseindia_nseegr_orderentry_nnftrimmed_v1_3.volume.dissect(buffer, index, packet, parent)

  -- Volume Filled Today: LONG
  index, volume_filled_today = nseindia_nseegr_orderentry_nnftrimmed_v1_3.volume_filled_today.dissect(buffer, index, packet, parent)

  -- Price: LONG
  index, price = nseindia_nseegr_orderentry_nnftrimmed_v1_3.price.dissect(buffer, index, packet, parent)

  -- Entry Date Time: LONG
  index, entry_date_time = nseindia_nseegr_orderentry_nnftrimmed_v1_3.entry_date_time.dissect(buffer, index, packet, parent)

  -- Last Modified: LONG
  index, last_modified = nseindia_nseegr_orderentry_nnftrimmed_v1_3.last_modified.dissect(buffer, index, packet, parent)

  -- St Order Flags: Struct of 16 fields
  index, st_order_flags = nseindia_nseegr_orderentry_nnftrimmed_v1_3.st_order_flags.dissect(buffer, index, packet, parent)

  -- Branch Id: SHORT
  index, branch_id = nseindia_nseegr_orderentry_nnftrimmed_v1_3.branch_id.dissect(buffer, index, packet, parent)

  -- Second User Id: LONG
  index, second_user_id = nseindia_nseegr_orderentry_nnftrimmed_v1_3.second_user_id.dissect(buffer, index, packet, parent)

  -- Broker Id: CHAR
  index, broker_id = nseindia_nseegr_orderentry_nnftrimmed_v1_3.broker_id.dissect(buffer, index, packet, parent)

  -- Suspended: CHAR
  index, suspended = nseindia_nseegr_orderentry_nnftrimmed_v1_3.suspended.dissect(buffer, index, packet, parent)

  -- Settlor: CHAR
  index, settlor = nseindia_nseegr_orderentry_nnftrimmed_v1_3.settlor.dissect(buffer, index, packet, parent)

  -- Pro Client: SHORT
  index, pro_client = nseindia_nseegr_orderentry_nnftrimmed_v1_3.pro_client.dissect(buffer, index, packet, parent)

  -- Settlement Type: SHORT
  index, settlement_type = nseindia_nseegr_orderentry_nnftrimmed_v1_3.settlement_type.dissect(buffer, index, packet, parent)

  -- Nnf Field: DOUBLE
  index, nnf_field = nseindia_nseegr_orderentry_nnftrimmed_v1_3.nnf_field.dissect(buffer, index, packet, parent)

  -- Transaction Id: LONG
  index, transaction_id = nseindia_nseegr_orderentry_nnftrimmed_v1_3.transaction_id.dissect(buffer, index, packet, parent)

  -- Pan: CHAR
  index, pan = nseindia_nseegr_orderentry_nnftrimmed_v1_3.pan.dissect(buffer, index, packet, parent)

  -- Algo Id: LONG
  index, algo_id = nseindia_nseegr_orderentry_nnftrimmed_v1_3.algo_id.dissect(buffer, index, packet, parent)

  -- Reserved 2: SHORT
  if show.padding then
    index, reserved_2 = nseindia_nseegr_orderentry_nnftrimmed_v1_3.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nseegr_orderentry_nnftrimmed_v1_3.reserved_2.size
  end

  -- Last Activity Reference: LONG LONG
  index, last_activity_reference = nseindia_nseegr_orderentry_nnftrimmed_v1_3.last_activity_reference.dissect(buffer, index, packet, parent)

  -- Reserved 24: CHAR
  if show.padding then
    index, reserved_24 = nseindia_nseegr_orderentry_nnftrimmed_v1_3.reserved_24.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nseegr_orderentry_nnftrimmed_v1_3.reserved_24.size
  end

  return index
end

-- Dissect: Order Modify Cancel Request Trimmed Message
nseindia_nseegr_orderentry_nnftrimmed_v1_3.order_modify_cancel_request_trimmed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.order_modify_cancel_request_trimmed_message, buffer(offset, 0))
    local index = nseindia_nseegr_orderentry_nnftrimmed_v1_3.order_modify_cancel_request_trimmed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseegr_orderentry_nnftrimmed_v1_3.order_modify_cancel_request_trimmed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseegr_orderentry_nnftrimmed_v1_3.order_modify_cancel_request_trimmed_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- St Order Flags Tr: Attributes of the trimmed order entry request

nseindia_nseegr_orderentry_nnftrimmed_v1_3.st_order_flags_tr = {}

-- Size: St Order Flags Tr
nseindia_nseegr_orderentry_nnftrimmed_v1_3.st_order_flags_tr.size = 2

-- Parse: St Order Flags Tr
nseindia_nseegr_orderentry_nnftrimmed_v1_3.st_order_flags_tr.parse = TvbRange.uint

-- Display: St Order Flags Tr
nseindia_nseegr_orderentry_nnftrimmed_v1_3.st_order_flags_tr.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Stpc flag set?
  if bit.band(value, 0x0002) ~= 0 then
    flags[#flags + 1] = "Stpc"
  end
  -- Is Preopen flag set?
  if bit.band(value, 0x0008) ~= 0 then
    flags[#flags + 1] = "Preopen"
  end
  -- Is Frozen flag set?
  if bit.band(value, 0x0010) ~= 0 then
    flags[#flags + 1] = "Frozen"
  end
  -- Is Modified flag set?
  if bit.band(value, 0x0020) ~= 0 then
    flags[#flags + 1] = "Modified"
  end
  -- Is Traded flag set?
  if bit.band(value, 0x0040) ~= 0 then
    flags[#flags + 1] = "Traded"
  end
  -- Is Matched Ind flag set?
  if bit.band(value, 0x0080) ~= 0 then
    flags[#flags + 1] = "Matched Ind"
  end
  -- Is Mf flag set?
  if bit.band(value, 0x0100) ~= 0 then
    flags[#flags + 1] = "Mf"
  end
  -- Is Aon flag set?
  if bit.band(value, 0x0200) ~= 0 then
    flags[#flags + 1] = "Aon"
  end
  -- Is Ioc flag set?
  if bit.band(value, 0x0400) ~= 0 then
    flags[#flags + 1] = "Ioc"
  end
  -- Is Gtc flag set?
  if bit.band(value, 0x0800) ~= 0 then
    flags[#flags + 1] = "Gtc"
  end
  -- Is Day flag set?
  if bit.band(value, 0x1000) ~= 0 then
    flags[#flags + 1] = "Day"
  end
  -- Is On Stop flag set?
  if bit.band(value, 0x2000) ~= 0 then
    flags[#flags + 1] = "On Stop"
  end
  -- Is Mkt flag set?
  if bit.band(value, 0x4000) ~= 0 then
    flags[#flags + 1] = "Mkt"
  end
  -- Is Ato flag set?
  if bit.band(value, 0x8000) ~= 0 then
    flags[#flags + 1] = "Ato"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: St Order Flags Tr
nseindia_nseegr_orderentry_nnftrimmed_v1_3.st_order_flags_tr.bits = function(range, value, packet, parent)

  -- Order Flags Reserved One: 1 Bit
  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.order_flags_reserved_one, range, value)

  -- Stpc: 1 Bit
  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.stpc, range, value)

  -- Order Flags Reserved Three: 1 Bit
  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.order_flags_reserved_three, range, value)

  -- Preopen: 1 Bit
  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.preopen, range, value)

  -- Frozen: 1 Bit
  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.frozen, range, value)

  -- Modified: 1 Bit
  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.modified, range, value)

  -- Traded: 1 Bit
  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.traded, range, value)

  -- Matched Ind: 1 Bit
  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.matched_ind, range, value)

  -- Mf: 1 Bit
  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.mf, range, value)

  -- Aon: 1 Bit
  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.aon, range, value)

  -- Ioc: 1 Bit
  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.ioc, range, value)

  -- Gtc: 1 Bit
  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.gtc, range, value)

  -- Day: 1 Bit
  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.day, range, value)

  -- On Stop: 1 Bit
  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.on_stop, range, value)

  -- Mkt: 1 Bit
  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.mkt, range, value)

  -- Ato: 1 Bit
  tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.ato, range, value)
end

-- Dissect: St Order Flags Tr
nseindia_nseegr_orderentry_nnftrimmed_v1_3.st_order_flags_tr.dissect = function(buffer, offset, packet, parent)
  local size = nseindia_nseegr_orderentry_nnftrimmed_v1_3.st_order_flags_tr.size
  local range = buffer(offset, size)
  local value = nseindia_nseegr_orderentry_nnftrimmed_v1_3.st_order_flags_tr.parse(range)
  local display = nseindia_nseegr_orderentry_nnftrimmed_v1_3.st_order_flags_tr.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.st_order_flags_tr, range, display)

  if show.structs then
    nseindia_nseegr_orderentry_nnftrimmed_v1_3.st_order_flags_tr.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Good Till Date: Number of days for a GTD order, or an absolute date in seconds from midnight
-- January 1 1980. Non-zero only when the GTC flag is off

nseindia_nseegr_orderentry_nnftrimmed_v1_3.good_till_date = {}

-- Size: Good Till Date
nseindia_nseegr_orderentry_nnftrimmed_v1_3.good_till_date.size = 4

-- Dissect: Good Till Date
nseindia_nseegr_orderentry_nnftrimmed_v1_3.good_till_date.dissect = function(buffer, offset, packet, parent)
  local good_till_date_seconds = buffer(offset, 4):int()
  -- Dissect Good Till Date Seconds
  if good_till_date_seconds > 32767 then
    return nseindia_nseegr_orderentry_nnftrimmed_v1_3.good_till_date_seconds.dissect(buffer, offset, packet, parent)
  end

  -- Dissect Good Till Days
  return nseindia_nseegr_orderentry_nnftrimmed_v1_3.good_till_days.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Order Entry Request Trimmed Message: Trimmed order entry request. Chapter 4 directs a Regular Lot
-- order (book type 1) to this structure rather than to the interactive MS_OE_REQUEST, under
-- transaction code 20000. Also the format for close out order entry

nseindia_nseegr_orderentry_nnftrimmed_v1_3.order_entry_request_trimmed_message = {}

-- Size: Order Entry Request Trimmed Message
nseindia_nseegr_orderentry_nnftrimmed_v1_3.order_entry_request_trimmed_message.size =
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.transcode.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.trader_id.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.sec_info.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.account_number.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.book_type.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.buy_sell.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.disclosed_vol.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.volume.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.price.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.good_till_date.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.st_order_flags_tr.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.branch_id.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.user_id.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.broker_id.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.suspended.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.settlor.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.pro_client.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.nnf_field.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.transaction_id.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.pan.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.algo_id.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.reserved_2.size + 
  nseindia_nseegr_orderentry_nnftrimmed_v1_3.reserved_32.size

-- Display: Order Entry Request Trimmed Message
nseindia_nseegr_orderentry_nnftrimmed_v1_3.order_entry_request_trimmed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Entry Request Trimmed Message
nseindia_nseegr_orderentry_nnftrimmed_v1_3.order_entry_request_trimmed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transcode: SHORT
  index, transcode = nseindia_nseegr_orderentry_nnftrimmed_v1_3.transcode.dissect(buffer, index, packet, parent)

  -- Trader Id: LONG
  index, trader_id = nseindia_nseegr_orderentry_nnftrimmed_v1_3.trader_id.dissect(buffer, index, packet, parent)

  -- Sec Info: Struct of 2 fields
  index, sec_info = nseindia_nseegr_orderentry_nnftrimmed_v1_3.sec_info.dissect(buffer, index, packet, parent)

  -- Account Number: CHAR
  index, account_number = nseindia_nseegr_orderentry_nnftrimmed_v1_3.account_number.dissect(buffer, index, packet, parent)

  -- Book Type: SHORT
  index, book_type = nseindia_nseegr_orderentry_nnftrimmed_v1_3.book_type.dissect(buffer, index, packet, parent)

  -- Buy Sell: SHORT
  index, buy_sell = nseindia_nseegr_orderentry_nnftrimmed_v1_3.buy_sell.dissect(buffer, index, packet, parent)

  -- Disclosed Vol: LONG
  index, disclosed_vol = nseindia_nseegr_orderentry_nnftrimmed_v1_3.disclosed_vol.dissect(buffer, index, packet, parent)

  -- Volume: LONG
  index, volume = nseindia_nseegr_orderentry_nnftrimmed_v1_3.volume.dissect(buffer, index, packet, parent)

  -- Price: LONG
  index, price = nseindia_nseegr_orderentry_nnftrimmed_v1_3.price.dissect(buffer, index, packet, parent)

  -- Good Till Date: Runtime Type with 2 branches
  index = nseindia_nseegr_orderentry_nnftrimmed_v1_3.good_till_date.dissect(buffer, index, packet, parent)

  -- St Order Flags Tr: Struct of 16 fields
  index, st_order_flags_tr = nseindia_nseegr_orderentry_nnftrimmed_v1_3.st_order_flags_tr.dissect(buffer, index, packet, parent)

  -- Branch Id: SHORT
  index, branch_id = nseindia_nseegr_orderentry_nnftrimmed_v1_3.branch_id.dissect(buffer, index, packet, parent)

  -- User Id: LONG
  index, user_id = nseindia_nseegr_orderentry_nnftrimmed_v1_3.user_id.dissect(buffer, index, packet, parent)

  -- Broker Id: CHAR
  index, broker_id = nseindia_nseegr_orderentry_nnftrimmed_v1_3.broker_id.dissect(buffer, index, packet, parent)

  -- Suspended: CHAR
  index, suspended = nseindia_nseegr_orderentry_nnftrimmed_v1_3.suspended.dissect(buffer, index, packet, parent)

  -- Settlor: CHAR
  index, settlor = nseindia_nseegr_orderentry_nnftrimmed_v1_3.settlor.dissect(buffer, index, packet, parent)

  -- Pro Client: SHORT
  index, pro_client = nseindia_nseegr_orderentry_nnftrimmed_v1_3.pro_client.dissect(buffer, index, packet, parent)

  -- Nnf Field: DOUBLE
  index, nnf_field = nseindia_nseegr_orderentry_nnftrimmed_v1_3.nnf_field.dissect(buffer, index, packet, parent)

  -- Transaction Id: LONG
  index, transaction_id = nseindia_nseegr_orderentry_nnftrimmed_v1_3.transaction_id.dissect(buffer, index, packet, parent)

  -- Pan: CHAR
  index, pan = nseindia_nseegr_orderentry_nnftrimmed_v1_3.pan.dissect(buffer, index, packet, parent)

  -- Algo Id: LONG
  index, algo_id = nseindia_nseegr_orderentry_nnftrimmed_v1_3.algo_id.dissect(buffer, index, packet, parent)

  -- Reserved 2: SHORT
  if show.padding then
    index, reserved_2 = nseindia_nseegr_orderentry_nnftrimmed_v1_3.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nseegr_orderentry_nnftrimmed_v1_3.reserved_2.size
  end

  -- Reserved 32: CHAR
  if show.padding then
    index, reserved_32 = nseindia_nseegr_orderentry_nnftrimmed_v1_3.reserved_32.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nseegr_orderentry_nnftrimmed_v1_3.reserved_32.size
  end

  return index
end

-- Dissect: Order Entry Request Trimmed Message
nseindia_nseegr_orderentry_nnftrimmed_v1_3.order_entry_request_trimmed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.order_entry_request_trimmed_message, buffer(offset, 0))
    local index = nseindia_nseegr_orderentry_nnftrimmed_v1_3.order_entry_request_trimmed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseegr_orderentry_nnftrimmed_v1_3.order_entry_request_trimmed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseegr_orderentry_nnftrimmed_v1_3.order_entry_request_trimmed_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Message Payload: Branch

nseindia_nseegr_orderentry_nnftrimmed_v1_3.message_payload = {}

-- Dispatch: Message Payload
nseindia_nseegr_orderentry_nnftrimmed_v1_3.message_payload.dispatch = {
  [20000] = nseindia_nseegr_orderentry_nnftrimmed_v1_3.order_entry_request_trimmed_message.dissect,
  [20040] = nseindia_nseegr_orderentry_nnftrimmed_v1_3.order_modify_cancel_request_trimmed_message.dissect,
  [20070] = nseindia_nseegr_orderentry_nnftrimmed_v1_3.order_modify_cancel_request_trimmed_message.dissect,
  [20012] = nseindia_nseegr_orderentry_nnftrimmed_v1_3.order_modify_cancel_response_trimmed_message.dissect,
  [20042] = nseindia_nseegr_orderentry_nnftrimmed_v1_3.order_modify_cancel_response_trimmed_message.dissect,
  [20072] = nseindia_nseegr_orderentry_nnftrimmed_v1_3.order_modify_cancel_response_trimmed_message.dissect,
  [20073] = nseindia_nseegr_orderentry_nnftrimmed_v1_3.order_modify_cancel_response_trimmed_message.dissect,
  [20074] = nseindia_nseegr_orderentry_nnftrimmed_v1_3.order_modify_cancel_response_trimmed_message.dissect,
  [20075] = nseindia_nseegr_orderentry_nnftrimmed_v1_3.order_modify_cancel_response_trimmed_message.dissect,
  [20231] = nseindia_nseegr_orderentry_nnftrimmed_v1_3.order_modify_cancel_response_trimmed_message.dissect,
  [20222] = nseindia_nseegr_orderentry_nnftrimmed_v1_3.trade_confirmation_trimmed_message.dissect,
}

-- Dissect: Message Payload
nseindia_nseegr_orderentry_nnftrimmed_v1_3.message_payload.dissect = function(buffer, offset, packet, parent, transaction_code)
  local dissect = nseindia_nseegr_orderentry_nnftrimmed_v1_3.message_payload.dispatch[transaction_code]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Message: Nnf trimmed message

nseindia_nseegr_orderentry_nnftrimmed_v1_3.message = {}

-- Display: Message
nseindia_nseegr_orderentry_nnftrimmed_v1_3.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
nseindia_nseegr_orderentry_nnftrimmed_v1_3.message.fields = function(buffer, offset, packet, parent, size_of_message)
  local index = offset

  -- Transaction Code: SHORT
  index, transaction_code = nseindia_nseegr_orderentry_nnftrimmed_v1_3.transaction_code.dissect(buffer, index, packet, parent)

  -- Message Payload: Runtime Type with 4 branches
  index = nseindia_nseegr_orderentry_nnftrimmed_v1_3.message_payload.dissect(buffer, index, packet, parent, transaction_code)

  return index
end

-- Dissect: Message
nseindia_nseegr_orderentry_nnftrimmed_v1_3.message.dissect = function(buffer, offset, packet, parent, size_of_message)
  local index = offset + size_of_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.fields.message, buffer(offset, 0))
    local decoded, failure = pcall(nseindia_nseegr_orderentry_nnftrimmed_v1_3.message.fields, bounded, offset, packet, parent, size_of_message)
    if not decoded then
      undecoded(failure, parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end
    tree.set_len(parent, size_of_message)
    local display = nseindia_nseegr_orderentry_nnftrimmed_v1_3.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nseindia_nseegr_orderentry_nnftrimmed_v1_3.message.fields, bounded, offset, packet, parent, size_of_message)
    if not decoded then
      undecoded(failure, parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Message
local message_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- The dispatch key sizes the message: wait for it before reading
  if remaining < 2 then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- Each message's size is fixed per dispatch code
  local sizes = { [20000] = 132, [20040] = 180, [20070] = 180, [20012] = 216, [20042] = 216, [20072] = 216, [20073] = 216, [20074] = 216, [20075] = 216, [20231] = 216, [20222] = 192 }
  local current = sizes[buffer(index + 0, 2):int()]

  -- An unknown code cannot be framed: ask for more rather than mis-split the stream
  if not current then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- Check if enough bytes remain
  if remaining < current then
    return -(current - remaining)
  end

  return remaining, current
end

-----------------------------------------------------------------------
-- Packet: NnfTrimmed Tcp block of one or more messages

nseindia_nseegr_orderentry_nnftrimmed_v1_3.packet = {}

-- Verify required size of Tcp packet
nseindia_nseegr_orderentry_nnftrimmed_v1_3.packet.requiredsize = function(buffer)
  return buffer:len() >= nseindia_nseegr_orderentry_nnftrimmed_v1_3.transaction_code.size
end

-- Dissect Packet
nseindia_nseegr_orderentry_nnftrimmed_v1_3.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Message
  local end_of_payload = buffer:len()

  -- Message: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_message = message_bytes_remaining(buffer, index, end_of_payload)

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_message):tvb()
      index = nseindia_nseegr_orderentry_nnftrimmed_v1_3.message.dissect(frame, index, packet, parent, size_of_message)
    else
      -- More bytes needed, so set packet information
      packet.desegment_offset = index
      packet.desegment_len = -(available)

      -- Claim the whole buffer: tcp keeps the bytes from desegment_offset for reassembly
      return end_of_payload
    end
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.init()
end

-- Dissector for NseIndia NseEgr OrderEntry NnfTrimmed 1.3
function omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3, buffer(), omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.description, "("..buffer:len().." Bytes)")
  return nseindia_nseegr_orderentry_nnftrimmed_v1_3.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
nseindia_nseegr_orderentry_nnftrimmed_v1_3.packet.fingerprint = function(buffer)
  if buffer:len() < 2 then
    return false
  end

  local transaction_code = buffer(0, 2):int()

  -- Order Entry Request Trimmed Message
  if transaction_code == 20000 then
    return true
  end

  -- Order Modify Cancel Request Trimmed Message
  if transaction_code == 20040 then
    return true
  end

  -- Order Modify Cancel Request Trimmed Message
  if transaction_code == 20070 then
    return true
  end

  -- Order Modify Cancel Response Trimmed Message
  if transaction_code == 20012 then
    return true
  end

  -- Order Modify Cancel Response Trimmed Message
  if transaction_code == 20042 then
    return true
  end

  -- Order Modify Cancel Response Trimmed Message
  if transaction_code == 20072 then
    return true
  end

  -- Order Modify Cancel Response Trimmed Message
  if transaction_code == 20073 then
    return true
  end

  -- Order Modify Cancel Response Trimmed Message
  if transaction_code == 20074 then
    return true
  end

  -- Order Modify Cancel Response Trimmed Message
  if transaction_code == 20075 then
    return true
  end

  -- Order Modify Cancel Response Trimmed Message
  if transaction_code == 20231 then
    return true
  end

  -- Trade Confirmation Trimmed Message
  if transaction_code == 20222 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for NseIndia NseEgr OrderEntry NnfTrimmed 1.3 (Tcp)
local function omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3_tcp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nseindia_nseegr_orderentry_nnftrimmed_v1_3.packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp packet message dispatch
  if not nseindia_nseegr_orderentry_nnftrimmed_v1_3.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3
  omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for NseIndia NseEgr OrderEntry NnfTrimmed 1.3
omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3:register_heuristic("tcp", omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3_tcp_heuristic)

-- Register NseIndia NseEgr OrderEntry NnfTrimmed 1.3 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_nseindia_nseegr_orderentry_nnftrimmed_v1_3)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: National Stock Exchange of India Ltd
--   Version: 1.3
--   Date: Saturday, August 1, 2026
--   Specification: TP_EGR_Trimmed_NNF_PROTOCOL_1.3_20260918174550.pdf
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
