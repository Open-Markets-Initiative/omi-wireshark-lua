-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- NseIndia NseFo OrderEntry NnfTrimmed 9.51 Protocol
local omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51 = Proto("Omi.NseIndia.NseFo.OrderEntry.NnfTrimmed.v9.51", "NseIndia NseFo OrderEntry NnfTrimmed 9.51")

-- Protocol table
local nseindia_nsefo_orderentry_nnftrimmed_v9_51 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- NseIndia NseFo OrderEntry NnfTrimmed 9.51 Fields
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.account_number = ProtoField.new("Account Number", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.accountnumber", ftypes.STRING, nil, nil, nil, "Account number the order is for")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.activity_time_utc = ProtoField.new("Activity Time", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.activitytime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the activity occurred")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.activity_time = ProtoField.new("Activity Time", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.activitytime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the activity occurred")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.activity_type = ProtoField.new("Activity Type", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.activitytype", ftypes.STRING, nil, nil, nil, "Type of activity being confirmed")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.additional_order_flags = ProtoField.new("Additional Order Flags", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.additionalorderflags", ftypes.STRING, nil, nil, nil, "Further terms attached to the order")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.algo_id = ProtoField.new("Algo Id", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.algoid", ftypes.INT32, nil, nil, nil, "Algorithm identifier")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.aon = ProtoField.new("Aon", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.aon", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0100, "All or none order")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.ato = ProtoField.new("Ato", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.ato", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x8000, "At the open order")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.boc = ProtoField.new("Boc", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.boc", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Book or cancel order")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.book_type = ProtoField.new("Book Type", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.booktype", ftypes.INT16, nil, nil, nil, "Book the order belongs to")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.branch_id = ProtoField.new("Branch Id", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.branchid", ftypes.INT16, nil, nil, nil, "Branch Id of the trading member")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.broker_id = ProtoField.new("Broker Id", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.brokerid", ftypes.STRING, nil, nil, nil, "Trading member Id")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.buy_sell_indicator = ProtoField.new("Buy Sell Indicator", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.buysellindicator", ftypes.INT16, nil, nil, nil, "Whether the order is a buy or a sell")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.closeout_flag = ProtoField.new("Closeout Flag", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.closeoutflag", ftypes.STRING, nil, nil, nil, "Whether the broker is in closeout status")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.col = ProtoField.new("Col", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.col", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "Collateral order")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.contract_desc_tr = ProtoField.new("Contract Desc Tr", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.contractdesctr", ftypes.STRING, nil, nil, nil, "CONTRACT_DESC_TR")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.day = ProtoField.new("Day", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.day", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0800, "Day order")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.disclosed_volume = ProtoField.new("Disclosed Volume", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.disclosedvolume", ftypes.INT32, nil, nil, nil, "Quantity disclosed to the market")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.disclosed_volume_remaining = ProtoField.new("Disclosed Volume Remaining", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.disclosedvolumeremaining", ftypes.INT32, nil, nil, nil, "Disclosed quantity still outstanding")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.entry_date_time_utc = ProtoField.new("Entry Date Time", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.entrydatetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the order entered the system")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.entry_date_time = ProtoField.new("Entry Date Time", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.entrydatetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the order entered the system")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.error_code = ProtoField.new("Error Code", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.errorcode", ftypes.INT16, nil, nil, nil, "Zero when the request succeeded")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.expiry_date_utc = ProtoField.new("Expiry Date", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.expirydate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date the contract expires")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.expiry_date = ProtoField.new("Expiry Date", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.expirydate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date the contract expires")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.fill_number = ProtoField.new("Fill Number", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.fillnumber", ftypes.INT32, nil, nil, nil, "Number of the trade")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.fill_price = ProtoField.new("Fill Price", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.fillprice", ftypes.DOUBLE, nil, nil, nil, "Price the trade occurred at")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.fill_quantity = ProtoField.new("Fill Quantity", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.fillquantity", ftypes.INT32, nil, nil, nil, "Quantity traded")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.filler = ProtoField.new("Filler", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.filler", ftypes.BYTES)
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.frozen = ProtoField.new("Frozen", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.frozen", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0008, "Order has resulted in a freeze awaiting approval")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.good_till_date_seconds_utc = ProtoField.new("GoodTillDate", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.goodtilldateseconds.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Good till date as an absolute date, in seconds since midnight January 1, 1980")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.good_till_date_seconds = ProtoField.new("GoodTillDate", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.goodtilldateseconds", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Good till date as an absolute date, in seconds since midnight January 1, 1980")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.good_till_days = ProtoField.new("GoodTillDate", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.goodtilldays", ftypes.INT32, nil, nil, nil, "Good till date as a number of days, from two to the maximum days for GTC orders; zero when the order is not good till date")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.gtc = ProtoField.new("Gtc", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.gtc", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0400, "Good till cancelled order")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.instrument_name = ProtoField.new("Instrument Name", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.instrumentname", ftypes.STRING, nil, nil, nil, "Instrument the contract belongs to")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.ioc = ProtoField.new("Ioc", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.ioc", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0200, "Immediate or cancel order")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.last_activity_reference = ProtoField.new("Last Activity Reference", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.lastactivityreference", ftypes.INT64, nil, nil, nil, "Reference of the last activity on the order")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.last_modified_utc = ProtoField.new("Last Modified", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.lastmodified.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the order was last modified")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.last_modified = ProtoField.new("Last Modified", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.lastmodified", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the order was last modified")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.log_time_utc = ProtoField.new("Log Time", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.logtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the message was generated")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.log_time = ProtoField.new("Log Time", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.logtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the message was generated")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.market = ProtoField.new("Market", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.market", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x4000, "Market order")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.matched_ind = ProtoField.new("Matched Ind", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.matchedind", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0040, "Order has been matched")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.message = ProtoField.new("Message", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.message", ftypes.STRING, nil, nil, nil, "Nnf trimmed message")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.message_length = ProtoField.new("Message Length", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.messagelength", ftypes.INT16, nil, nil, nil, "Length of this message")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.mf = ProtoField.new("Mf", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.mf", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0080, "Minimum fill order")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.mit = ProtoField.new("Mit", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.mit", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x1000, "Market if touched order")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.modified = ProtoField.new("Modified", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.modified", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0010, "Order has been modified")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.modified_cancelled_by = ProtoField.new("Modified Cancelled By", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.modifiedcancelledby", ftypes.STRING, nil, nil, nil, "Who modified or cancelled the order")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.nnf_field = ProtoField.new("Nnf Field", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.nnffield", ftypes.DOUBLE, nil, nil, nil, "Non Neat front end identifier")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.open_close = ProtoField.new("Open Close", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.openclose", ftypes.STRING, nil, nil, nil, "Whether the order opens or closes a position")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.option_type = ProtoField.new("Option Type", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.optiontype", ftypes.STRING, nil, nil, nil, "Whether the option is a call or a put")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.order_number = ProtoField.new("Order Number", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.ordernumber", ftypes.DOUBLE, nil, nil, nil, "Order number allotted by the trading system")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.order_pre_open = ProtoField.new("Order Pre Open", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.orderpreopen", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0004, "Order belongs to the pre open session")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.original_volume = ProtoField.new("Original Volume", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.originalvolume", ftypes.INT32, nil, nil, nil, "Original quantity of the order")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.pan = ProtoField.new("Pan", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.pan", ftypes.STRING, nil, nil, nil, "Permanent account number")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.participant = ProtoField.new("Participant", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.participant", ftypes.STRING, nil, nil, nil, "Participant the trade is for")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.price = ProtoField.new("Price", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.price", ftypes.DOUBLE, nil, nil, nil, "Price of the order")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.pro_client_indicator = ProtoField.new("Pro Client Indicator", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.proclientindicator", ftypes.INT16, nil, nil, nil, "Whether the order is proprietary or for a client")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.reason_code = ProtoField.new("Reason Code", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.reasoncode", ftypes.INT16, nil, nil, nil, "Reason the request was rejected")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.reference = ProtoField.new("Reference", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.reference", ftypes.INT32, nil, nil, nil, "Reference supplied with the request")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.remaining_volume = ProtoField.new("Remaining Volume", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.remainingvolume", ftypes.INT32, nil, nil, nil, "Quantity still outstanding")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.reserved_1 = ProtoField.new("Reserved 1", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.reserved1", ftypes.BYTES, nil, nil, nil, "Padding to the two byte alignment of the next field")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.reserved_12 = ProtoField.new("Reserved 12", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.reserved12", ftypes.UINT16, nil, base.DEC, 0x0003, "Reserved")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.reserved_2 = ProtoField.new("Reserved 2", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.reserved2", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.reserved_24 = ProtoField.new("Reserved 24", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.reserved24", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.reserved_32 = ProtoField.new("Reserved 32", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.reserved32", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.reserved_34 = ProtoField.new("Reserved 34", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.reserved34", ftypes.UINT8, nil, base.DEC, 0x0C, "Reserved")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.reserved_52 = ProtoField.new("Reserved 52", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.reserved52", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.reserved_68 = ProtoField.new("Reserved 68", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.reserved68", ftypes.UINT8, nil, base.DEC, 0xE0, "Reserved")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.response_order_number = ProtoField.new("Response Order Number", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.responseordernumber", ftypes.DOUBLE, nil, nil, nil, "Order number the confirmation relates to")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.second_reserved_1 = ProtoField.new("Second Reserved 1", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.secondreserved1", ftypes.BYTES, nil, nil, nil, "Padding to the two byte alignment of the next field")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.settlor = ProtoField.new("Settlor", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.settlor", ftypes.STRING, nil, nil, nil, "Settlor of the order")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.sl = ProtoField.new("Sl", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.sl", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x2000, "Stop loss order")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.st_order_flags = ProtoField.new("St Order Flags", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.storderflags", ftypes.STRING, nil, nil, nil, "Terms attached to the order")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.stpc = ProtoField.new("Stpc", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.stpc", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10, "Self trade prevention check")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.strike_price = ProtoField.new("Strike Price", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.strikeprice", ftypes.DOUBLE, nil, nil, nil, "Strike price of an option")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.symbol = ProtoField.new("Symbol", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.symbol", ftypes.STRING, nil, nil, nil, "Symbol of the underlying")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.time_stamp_utc = ProtoField.new("Time Stamp", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.timestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time stamped at the matching engine")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.time_stamp = ProtoField.new("Time Stamp", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.timestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time stamped at the matching engine")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.timestamp_1_double = ProtoField.new("Timestamp 1 Double", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.timestamp1double", ftypes.DOUBLE, nil, nil, nil, "Time the message arrived at the host")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.timestamp_1_long_long_utc = ProtoField.new("Timestamp 1 Long Long", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.timestamp1longlong.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the message arrived at the host")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.timestamp_1_long_long = ProtoField.new("Timestamp 1 Long Long", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.timestamp1longlong", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the message arrived at the host")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.timestamp_2_char = ProtoField.new("Timestamp 2 Char", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.timestamp2char", ftypes.UINT8, nil, nil, nil, "Number of the machine the packet came from")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.timestamp_2_double = ProtoField.new("Timestamp 2 Double", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.timestamp2double", ftypes.DOUBLE, nil, nil, nil, "Number of the machine the packet came from")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.token = ProtoField.new("Token", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.token", ftypes.INT32, nil, nil, nil, "Token number of the contract")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.token_no = ProtoField.new("Token No", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.tokenno", ftypes.INT32, nil, nil, nil, "Token number of the contract")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.total_volume_remaining = ProtoField.new("Total Volume Remaining", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.totalvolumeremaining", ftypes.INT32, nil, nil, nil, "Total quantity still outstanding")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.trade_book_type = ProtoField.new("Trade Book Type", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.tradebooktype", ftypes.STRING, nil, nil, nil, "Book the order belongs to")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.traded = ProtoField.new("Traded", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.traded", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0020, "Order has traded at least partly")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.trader_id = ProtoField.new("Trader Id", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.traderid", ftypes.INT32, nil, nil, nil, "User Id that entered the order")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.transaction_code = ProtoField.new("Transaction Code", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.transactioncode", ftypes.INT16, nil, nil, nil, "Type of message, which also fixes its length")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.user_id = ProtoField.new("User Id", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.userid", ftypes.INT32, nil, nil, nil, "Id of the user entering the order")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.volume = ProtoField.new("Volume", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.volume", ftypes.INT32, nil, nil, nil, "Quantity of the order")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.volume_filled_today = ProtoField.new("Volume Filled Today", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.volumefilledtoday", ftypes.INT32, nil, nil, nil, "Quantity traded today")

-- NseIndia NseFo OrderEntry NnfTrimmed 9.51 Framing
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.packet = ProtoField.new("Packet", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.packet", ftypes.STRING, nil, nil, nil, "NnfTrimmed Tcp block of one or more messages")

-- NseIndia NseFo OrderEntry 9.51 Application Messages
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.board_lot_in_trimmed_message = ProtoField.new("Board Lot In Trimmed Message", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.boardlotintrimmedmessage", ftypes.STRING, nil, nil, nil, "Trimmed order entry request, and the same structure sent as an immediate acknowledgement request")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.order_confirmation_trimmed_message = ProtoField.new("Order Confirmation Trimmed Message", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.orderconfirmationtrimmedmessage", ftypes.STRING, nil, nil, nil, "Trimmed order, modification and cancellation confirmations")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.order_modify_cancel_trimmed_message = ProtoField.new("Order Modify Cancel Trimmed Message", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.ordermodifycanceltrimmedmessage", ftypes.STRING, nil, nil, nil, "Trimmed order modification and cancellation requests and their immediate acknowledgement requests")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.quick_acknowledgement_message = ProtoField.new("Quick Acknowledgement Message", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.quickacknowledgementmessage", ftypes.STRING, nil, nil, nil, "Immediate acknowledgement that an order related request reached the exchange")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.trade_confirmation_trimmed_message = ProtoField.new("Trade Confirmation Trimmed Message", "nseindia.nsefo.orderentry.nnftrimmed.v9.51.tradeconfirmationtrimmedmessage", ftypes.STRING, nil, nil, nil, "Trimmed trade confirmation")

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.experts.undecoded = ProtoExpert.new("nseindia.nsefo.orderentry.nnftrimmed.v9.51.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.experts.trailing_bytes = ProtoExpert.new("nseindia.nsefo.orderentry.nnftrimmed.v9.51.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)

-----------------------------------------------------------------------
-- NseIndia NseFo OrderEntry NnfTrimmed 9.51 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 },
  { 3, "DateTime Asia/Kolkata", 4 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
nseindia_nsefo_orderentry_nnftrimmed_v9_51.timestamp_format = 3

-- Offset of the source's zone from utc in seconds, as the reader states it
nseindia_nsefo_orderentry_nnftrimmed_v9_51.zone_offset = 0


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- NseIndia NseFo OrderEntry NnfTrimmed 9.51 Element Dissection Options
show.structs = true
show.application_messages = true
show.padding = false

-- Register NseIndia NseFo OrderEntry NnfTrimmed 9.51 Show Options
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")

omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.prefs.zone_offset = Pref.string("Asia/Kolkata Utc Offset", "", "Offset of Asia/Kolkata from Utc, as +HH:MM. This protocol names that zone and not its offset: stated here, a time kept on its clock reads as an instant, and an instant reads on its clock")

-- Handle changed preferences
function omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.prefs.show_application_messages then
    show.application_messages = omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.prefs.show_application_messages
  end
  if show.padding ~= omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.prefs.show_padding then
    show.padding = omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.prefs.show_padding
  end
  if show.structs ~= omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.prefs.show_structs then
    show.structs = omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.prefs.show_structs
  end
  if nseindia_nsefo_orderentry_nnftrimmed_v9_51.timestamp_format ~= omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.prefs.timestamp_format then
    nseindia_nsefo_orderentry_nnftrimmed_v9_51.timestamp_format = omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.prefs.timestamp_format
  end
  local sign, hours, minutes = string.match(omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.prefs.zone_offset, "^%s*([+-]?)(%d%d?):?(%d?%d?)%s*$")

  nseindia_nsefo_orderentry_nnftrimmed_v9_51.zone_offset = 0

  if hours then
    nseindia_nsefo_orderentry_nnftrimmed_v9_51.zone_offset = tonumber(hours) * 3600 + (tonumber(minutes) or 0) * 60
  end

  if sign == "-" then
    nseindia_nsefo_orderentry_nnftrimmed_v9_51.zone_offset = -nseindia_nsefo_orderentry_nnftrimmed_v9_51.zone_offset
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
-- NseIndia NseFo OrderEntry NnfTrimmed 9.51 Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Account Number: Account number the order is for

nseindia_nsefo_orderentry_nnftrimmed_v9_51.account_number = {}

-- Size: Account Number
nseindia_nsefo_orderentry_nnftrimmed_v9_51.account_number.size = 10

-- Display: Account Number
nseindia_nsefo_orderentry_nnftrimmed_v9_51.account_number.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Account Number: No Value"
  end

  return "Account Number: "..value
end

-- Dissect: Account Number
nseindia_nsefo_orderentry_nnftrimmed_v9_51.account_number.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.account_number.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.account_number.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Account Number: No Value"
  end

  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.account_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Activity Time: Time the activity occurred

nseindia_nsefo_orderentry_nnftrimmed_v9_51.activity_time = {}

-- Size: Activity Time
nseindia_nsefo_orderentry_nnftrimmed_v9_51.activity_time.size = 4

-- Parse: Activity Time
nseindia_nsefo_orderentry_nnftrimmed_v9_51.activity_time.parse = TvbRange.int

-- Dissect: Activity Time
nseindia_nsefo_orderentry_nnftrimmed_v9_51.activity_time.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.activity_time.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_orderentry_nnftrimmed_v9_51.activity_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.activity_time
  if nseindia_nsefo_orderentry_nnftrimmed_v9_51.timestamp_format == 3 then field = omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.activity_time_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsefo_orderentry_nnftrimmed_v9_51.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Activity Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsefo_orderentry_nnftrimmed_v9_51.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Activity Type: Type of activity being confirmed

nseindia_nsefo_orderentry_nnftrimmed_v9_51.activity_type = {}

-- Size: Activity Type
nseindia_nsefo_orderentry_nnftrimmed_v9_51.activity_type.size = 2

-- Display: Activity Type
nseindia_nsefo_orderentry_nnftrimmed_v9_51.activity_type.display = function(value)
  return "Activity Type: "..value
end

-- Dissect: Activity Type
nseindia_nsefo_orderentry_nnftrimmed_v9_51.activity_type.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.activity_type.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.activity_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.activity_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Algo Id: Algorithm identifier

nseindia_nsefo_orderentry_nnftrimmed_v9_51.algo_id = {}

-- Size: Algo Id
nseindia_nsefo_orderentry_nnftrimmed_v9_51.algo_id.size = 4

-- Parse: Algo Id
nseindia_nsefo_orderentry_nnftrimmed_v9_51.algo_id.parse = TvbRange.int

-- Display: Algo Id
nseindia_nsefo_orderentry_nnftrimmed_v9_51.algo_id.display = function(value)
  return "Algo Id: "..value
end

-- Dissect: Algo Id
nseindia_nsefo_orderentry_nnftrimmed_v9_51.algo_id.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.algo_id.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_orderentry_nnftrimmed_v9_51.algo_id.parse(range)
  local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.algo_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.algo_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Book Type: Book the order belongs to

nseindia_nsefo_orderentry_nnftrimmed_v9_51.book_type = {}

-- Size: Book Type
nseindia_nsefo_orderentry_nnftrimmed_v9_51.book_type.size = 2

-- Parse: Book Type
nseindia_nsefo_orderentry_nnftrimmed_v9_51.book_type.parse = TvbRange.int

-- Display: Book Type
nseindia_nsefo_orderentry_nnftrimmed_v9_51.book_type.display = function(value)
  return "Book Type: "..value
end

-- Dissect: Book Type
nseindia_nsefo_orderentry_nnftrimmed_v9_51.book_type.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.book_type.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_orderentry_nnftrimmed_v9_51.book_type.parse(range)
  local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.book_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.book_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Branch Id: Branch Id of the trading member

nseindia_nsefo_orderentry_nnftrimmed_v9_51.branch_id = {}

-- Size: Branch Id
nseindia_nsefo_orderentry_nnftrimmed_v9_51.branch_id.size = 2

-- Parse: Branch Id
nseindia_nsefo_orderentry_nnftrimmed_v9_51.branch_id.parse = TvbRange.int

-- Display: Branch Id
nseindia_nsefo_orderentry_nnftrimmed_v9_51.branch_id.display = function(value)
  return "Branch Id: "..value
end

-- Dissect: Branch Id
nseindia_nsefo_orderentry_nnftrimmed_v9_51.branch_id.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.branch_id.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_orderentry_nnftrimmed_v9_51.branch_id.parse(range)
  local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.branch_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.branch_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Broker Id: Trading member Id

nseindia_nsefo_orderentry_nnftrimmed_v9_51.broker_id = {}

-- Size: Broker Id
nseindia_nsefo_orderentry_nnftrimmed_v9_51.broker_id.size = 5

-- Display: Broker Id
nseindia_nsefo_orderentry_nnftrimmed_v9_51.broker_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Broker Id: No Value"
  end

  return "Broker Id: "..value
end

-- Dissect: Broker Id
nseindia_nsefo_orderentry_nnftrimmed_v9_51.broker_id.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.broker_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.broker_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Broker Id: No Value"
  end

  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.broker_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Buy Sell Indicator: Whether the order is a buy or a sell

nseindia_nsefo_orderentry_nnftrimmed_v9_51.buy_sell_indicator = {}

-- Size: Buy Sell Indicator
nseindia_nsefo_orderentry_nnftrimmed_v9_51.buy_sell_indicator.size = 2

-- Parse: Buy Sell Indicator
nseindia_nsefo_orderentry_nnftrimmed_v9_51.buy_sell_indicator.parse = TvbRange.int

-- Display: Buy Sell Indicator
nseindia_nsefo_orderentry_nnftrimmed_v9_51.buy_sell_indicator.display = function(value)
  return "Buy Sell Indicator: "..value
end

-- Dissect: Buy Sell Indicator
nseindia_nsefo_orderentry_nnftrimmed_v9_51.buy_sell_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.buy_sell_indicator.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_orderentry_nnftrimmed_v9_51.buy_sell_indicator.parse(range)
  local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.buy_sell_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.buy_sell_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Closeout Flag: Whether the broker is in closeout status

nseindia_nsefo_orderentry_nnftrimmed_v9_51.closeout_flag = {}

-- Size: Closeout Flag
nseindia_nsefo_orderentry_nnftrimmed_v9_51.closeout_flag.size = 1

-- Display: Closeout Flag
nseindia_nsefo_orderentry_nnftrimmed_v9_51.closeout_flag.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 or value == " " then
    return "Closeout Flag: No Value"
  end

  return "Closeout Flag: "..value
end

-- Dissect: Closeout Flag
nseindia_nsefo_orderentry_nnftrimmed_v9_51.closeout_flag.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.closeout_flag.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.closeout_flag.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Closeout Flag: No Value"
  end

  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.closeout_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Disclosed Volume: Quantity disclosed to the market

nseindia_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume = {}

-- Size: Disclosed Volume
nseindia_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume.size = 4

-- Parse: Disclosed Volume
nseindia_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume.parse = TvbRange.int

-- Display: Disclosed Volume
nseindia_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume.display = function(value)
  return "Disclosed Volume: "..value
end

-- Dissect: Disclosed Volume
nseindia_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume.parse(range)
  local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.disclosed_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Disclosed Volume Remaining: Disclosed quantity still outstanding

nseindia_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume_remaining = {}

-- Size: Disclosed Volume Remaining
nseindia_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume_remaining.size = 4

-- Parse: Disclosed Volume Remaining
nseindia_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume_remaining.parse = TvbRange.int

-- Display: Disclosed Volume Remaining
nseindia_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume_remaining.display = function(value)
  return "Disclosed Volume Remaining: "..value
end

-- Dissect: Disclosed Volume Remaining
nseindia_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume_remaining.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume_remaining.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume_remaining.parse(range)
  local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume_remaining.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.disclosed_volume_remaining, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Entry Date Time: Time the order entered the system

nseindia_nsefo_orderentry_nnftrimmed_v9_51.entry_date_time = {}

-- Size: Entry Date Time
nseindia_nsefo_orderentry_nnftrimmed_v9_51.entry_date_time.size = 4

-- Parse: Entry Date Time
nseindia_nsefo_orderentry_nnftrimmed_v9_51.entry_date_time.parse = TvbRange.int

-- Dissect: Entry Date Time
nseindia_nsefo_orderentry_nnftrimmed_v9_51.entry_date_time.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.entry_date_time.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_orderentry_nnftrimmed_v9_51.entry_date_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.entry_date_time
  if nseindia_nsefo_orderentry_nnftrimmed_v9_51.timestamp_format == 3 then field = omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.entry_date_time_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsefo_orderentry_nnftrimmed_v9_51.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Entry Date Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsefo_orderentry_nnftrimmed_v9_51.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Error Code: Zero when the request succeeded

nseindia_nsefo_orderentry_nnftrimmed_v9_51.error_code = {}

-- Size: Error Code
nseindia_nsefo_orderentry_nnftrimmed_v9_51.error_code.size = 2

-- Parse: Error Code
nseindia_nsefo_orderentry_nnftrimmed_v9_51.error_code.parse = TvbRange.int

-- Display: Error Code
nseindia_nsefo_orderentry_nnftrimmed_v9_51.error_code.display = function(value)
  return "Error Code: "..value
end

-- Dissect: Error Code
nseindia_nsefo_orderentry_nnftrimmed_v9_51.error_code.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.error_code.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_orderentry_nnftrimmed_v9_51.error_code.parse(range)
  local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.error_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.error_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Expiry Date: Date the contract expires

nseindia_nsefo_orderentry_nnftrimmed_v9_51.expiry_date = {}

-- Size: Expiry Date
nseindia_nsefo_orderentry_nnftrimmed_v9_51.expiry_date.size = 4

-- Parse: Expiry Date
nseindia_nsefo_orderentry_nnftrimmed_v9_51.expiry_date.parse = TvbRange.int

-- Dissect: Expiry Date
nseindia_nsefo_orderentry_nnftrimmed_v9_51.expiry_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.expiry_date.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_orderentry_nnftrimmed_v9_51.expiry_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.expiry_date
  if nseindia_nsefo_orderentry_nnftrimmed_v9_51.timestamp_format == 3 then field = omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.expiry_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsefo_orderentry_nnftrimmed_v9_51.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Expiry Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsefo_orderentry_nnftrimmed_v9_51.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fill Number: Number of the trade

nseindia_nsefo_orderentry_nnftrimmed_v9_51.fill_number = {}

-- Size: Fill Number
nseindia_nsefo_orderentry_nnftrimmed_v9_51.fill_number.size = 4

-- Parse: Fill Number
nseindia_nsefo_orderentry_nnftrimmed_v9_51.fill_number.parse = TvbRange.int

-- Display: Fill Number
nseindia_nsefo_orderentry_nnftrimmed_v9_51.fill_number.display = function(value)
  return "Fill Number: "..value
end

-- Dissect: Fill Number
nseindia_nsefo_orderentry_nnftrimmed_v9_51.fill_number.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.fill_number.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_orderentry_nnftrimmed_v9_51.fill_number.parse(range)
  local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.fill_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.fill_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fill Price: Price the trade occurred at

nseindia_nsefo_orderentry_nnftrimmed_v9_51.fill_price = {}

-- Size: Fill Price
nseindia_nsefo_orderentry_nnftrimmed_v9_51.fill_price.size = 4

-- Parse: Fill Price
nseindia_nsefo_orderentry_nnftrimmed_v9_51.fill_price.parse = TvbRange.int

-- Display: Fill Price
nseindia_nsefo_orderentry_nnftrimmed_v9_51.fill_price.display = function(value)
  return "Fill Price: "..value
end

-- Translate: Fill Price
nseindia_nsefo_orderentry_nnftrimmed_v9_51.fill_price.translate = function(raw)
  return raw/100
end

-- Dissect: Fill Price
nseindia_nsefo_orderentry_nnftrimmed_v9_51.fill_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.fill_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nsefo_orderentry_nnftrimmed_v9_51.fill_price.parse(range)
  local value = nseindia_nsefo_orderentry_nnftrimmed_v9_51.fill_price.translate(raw)
  local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.fill_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.fill_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fill Quantity: Quantity traded

nseindia_nsefo_orderentry_nnftrimmed_v9_51.fill_quantity = {}

-- Size: Fill Quantity
nseindia_nsefo_orderentry_nnftrimmed_v9_51.fill_quantity.size = 4

-- Parse: Fill Quantity
nseindia_nsefo_orderentry_nnftrimmed_v9_51.fill_quantity.parse = TvbRange.int

-- Display: Fill Quantity
nseindia_nsefo_orderentry_nnftrimmed_v9_51.fill_quantity.display = function(value)
  return "Fill Quantity: "..value
end

-- Dissect: Fill Quantity
nseindia_nsefo_orderentry_nnftrimmed_v9_51.fill_quantity.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.fill_quantity.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_orderentry_nnftrimmed_v9_51.fill_quantity.parse(range)
  local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.fill_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.fill_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Filler

nseindia_nsefo_orderentry_nnftrimmed_v9_51.filler = {}

-- Size: Filler
nseindia_nsefo_orderentry_nnftrimmed_v9_51.filler.size = 4

-- Parse: Filler
nseindia_nsefo_orderentry_nnftrimmed_v9_51.filler.parse = TvbRange.bytes

-- Display: Filler
nseindia_nsefo_orderentry_nnftrimmed_v9_51.filler.display = function(value)
  return "Filler: "..value
end

-- Dissect: Filler
nseindia_nsefo_orderentry_nnftrimmed_v9_51.filler.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.filler.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_orderentry_nnftrimmed_v9_51.filler.parse(range):tohex(false, " ")
  local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.filler.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.filler, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Good Till Date Seconds: Good till date as an absolute date, in seconds since midnight January 1,
-- 1980

nseindia_nsefo_orderentry_nnftrimmed_v9_51.good_till_date_seconds = {}

-- Size: Good Till Date Seconds
nseindia_nsefo_orderentry_nnftrimmed_v9_51.good_till_date_seconds.size = 4

-- Parse: Good Till Date Seconds
nseindia_nsefo_orderentry_nnftrimmed_v9_51.good_till_date_seconds.parse = TvbRange.int

-- Dissect: Good Till Date Seconds
nseindia_nsefo_orderentry_nnftrimmed_v9_51.good_till_date_seconds.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.good_till_date_seconds.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_orderentry_nnftrimmed_v9_51.good_till_date_seconds.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.good_till_date_seconds
  if nseindia_nsefo_orderentry_nnftrimmed_v9_51.timestamp_format == 3 then field = omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.good_till_date_seconds_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsefo_orderentry_nnftrimmed_v9_51.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("GoodTillDate: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsefo_orderentry_nnftrimmed_v9_51.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Good Till Days: Good till date as a number of days, from two to the maximum days for GTC orders;
-- zero when the order is not good till date

nseindia_nsefo_orderentry_nnftrimmed_v9_51.good_till_days = {}

-- Size: Good Till Days
nseindia_nsefo_orderentry_nnftrimmed_v9_51.good_till_days.size = 4

-- Parse: Good Till Days
nseindia_nsefo_orderentry_nnftrimmed_v9_51.good_till_days.parse = TvbRange.int

-- Display: Good Till Days
nseindia_nsefo_orderentry_nnftrimmed_v9_51.good_till_days.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "GoodTillDate: Not Good Till Date"
  end

  return "GoodTillDate: "..value
end

-- Dissect: Good Till Days
nseindia_nsefo_orderentry_nnftrimmed_v9_51.good_till_days.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.good_till_days.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_orderentry_nnftrimmed_v9_51.good_till_days.parse(range)
  local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.good_till_days.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.good_till_days, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instrument Name: Instrument the contract belongs to

nseindia_nsefo_orderentry_nnftrimmed_v9_51.instrument_name = {}

-- Size: Instrument Name
nseindia_nsefo_orderentry_nnftrimmed_v9_51.instrument_name.size = 6

-- Display: Instrument Name
nseindia_nsefo_orderentry_nnftrimmed_v9_51.instrument_name.display = function(value)
  return "Instrument Name: "..value
end

-- Dissect: Instrument Name
nseindia_nsefo_orderentry_nnftrimmed_v9_51.instrument_name.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.instrument_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.instrument_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.instrument_name, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Activity Reference: Reference of the last activity on the order

nseindia_nsefo_orderentry_nnftrimmed_v9_51.last_activity_reference = {}

-- Size: Last Activity Reference
nseindia_nsefo_orderentry_nnftrimmed_v9_51.last_activity_reference.size = 8

-- Parse: Last Activity Reference
nseindia_nsefo_orderentry_nnftrimmed_v9_51.last_activity_reference.parse = TvbRange.int64

-- Display: Last Activity Reference
nseindia_nsefo_orderentry_nnftrimmed_v9_51.last_activity_reference.display = function(value)
  return "Last Activity Reference: "..value
end

-- Dissect: Last Activity Reference
nseindia_nsefo_orderentry_nnftrimmed_v9_51.last_activity_reference.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.last_activity_reference.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_orderentry_nnftrimmed_v9_51.last_activity_reference.parse(range)
  local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.last_activity_reference.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.last_activity_reference, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Modified: Time the order was last modified

nseindia_nsefo_orderentry_nnftrimmed_v9_51.last_modified = {}

-- Size: Last Modified
nseindia_nsefo_orderentry_nnftrimmed_v9_51.last_modified.size = 4

-- Parse: Last Modified
nseindia_nsefo_orderentry_nnftrimmed_v9_51.last_modified.parse = TvbRange.int

-- Dissect: Last Modified
nseindia_nsefo_orderentry_nnftrimmed_v9_51.last_modified.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.last_modified.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_orderentry_nnftrimmed_v9_51.last_modified.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.last_modified
  if nseindia_nsefo_orderentry_nnftrimmed_v9_51.timestamp_format == 3 then field = omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.last_modified_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsefo_orderentry_nnftrimmed_v9_51.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Last Modified: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsefo_orderentry_nnftrimmed_v9_51.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Log Time: Time the message was generated

nseindia_nsefo_orderentry_nnftrimmed_v9_51.log_time = {}

-- Size: Log Time
nseindia_nsefo_orderentry_nnftrimmed_v9_51.log_time.size = 4

-- Parse: Log Time
nseindia_nsefo_orderentry_nnftrimmed_v9_51.log_time.parse = TvbRange.int

-- Dissect: Log Time
nseindia_nsefo_orderentry_nnftrimmed_v9_51.log_time.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.log_time.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_orderentry_nnftrimmed_v9_51.log_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.log_time
  if nseindia_nsefo_orderentry_nnftrimmed_v9_51.timestamp_format == 3 then field = omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.log_time_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsefo_orderentry_nnftrimmed_v9_51.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Log Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsefo_orderentry_nnftrimmed_v9_51.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Length: Length of this message

nseindia_nsefo_orderentry_nnftrimmed_v9_51.message_length = {}

-- Size: Message Length
nseindia_nsefo_orderentry_nnftrimmed_v9_51.message_length.size = 2

-- Parse: Message Length
nseindia_nsefo_orderentry_nnftrimmed_v9_51.message_length.parse = TvbRange.int

-- Display: Message Length
nseindia_nsefo_orderentry_nnftrimmed_v9_51.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
nseindia_nsefo_orderentry_nnftrimmed_v9_51.message_length.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.message_length.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_orderentry_nnftrimmed_v9_51.message_length.parse(range)
  local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.message_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Modified Cancelled By: Who modified or cancelled the order

nseindia_nsefo_orderentry_nnftrimmed_v9_51.modified_cancelled_by = {}

-- Size: Modified Cancelled By
nseindia_nsefo_orderentry_nnftrimmed_v9_51.modified_cancelled_by.size = 1

-- Display: Modified Cancelled By
nseindia_nsefo_orderentry_nnftrimmed_v9_51.modified_cancelled_by.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 or value == " " then
    return "Modified Cancelled By: No Value"
  end

  return "Modified Cancelled By: "..value
end

-- Dissect: Modified Cancelled By
nseindia_nsefo_orderentry_nnftrimmed_v9_51.modified_cancelled_by.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.modified_cancelled_by.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.modified_cancelled_by.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.modified_cancelled_by, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Nnf Field: Non Neat front end identifier

nseindia_nsefo_orderentry_nnftrimmed_v9_51.nnf_field = {}

-- Size: Nnf Field
nseindia_nsefo_orderentry_nnftrimmed_v9_51.nnf_field.size = 8

-- Parse: Nnf Field
nseindia_nsefo_orderentry_nnftrimmed_v9_51.nnf_field.parse = TvbRange.float

-- Display: Nnf Field
nseindia_nsefo_orderentry_nnftrimmed_v9_51.nnf_field.display = function(value)
  return "Nnf Field: "..string.format("%.0f", value)
end

-- Dissect: Nnf Field
nseindia_nsefo_orderentry_nnftrimmed_v9_51.nnf_field.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.nnf_field.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_orderentry_nnftrimmed_v9_51.nnf_field.parse(range)
  local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.nnf_field.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.nnf_field, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Open Close: Whether the order opens or closes a position

nseindia_nsefo_orderentry_nnftrimmed_v9_51.open_close = {}

-- Size: Open Close
nseindia_nsefo_orderentry_nnftrimmed_v9_51.open_close.size = 1

-- Parse: Open Close
nseindia_nsefo_orderentry_nnftrimmed_v9_51.open_close.parse = TvbRange.string

-- Display: Open Close
nseindia_nsefo_orderentry_nnftrimmed_v9_51.open_close.display = function(value)
  return "Open Close: "..value
end

-- Dissect: Open Close
nseindia_nsefo_orderentry_nnftrimmed_v9_51.open_close.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.open_close.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_orderentry_nnftrimmed_v9_51.open_close.parse(range)
  local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.open_close.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.open_close, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Option Type: Whether the option is a call or a put

nseindia_nsefo_orderentry_nnftrimmed_v9_51.option_type = {}

-- Size: Option Type
nseindia_nsefo_orderentry_nnftrimmed_v9_51.option_type.size = 2

-- Display: Option Type
nseindia_nsefo_orderentry_nnftrimmed_v9_51.option_type.display = function(value)
  return "Option Type: "..value
end

-- Dissect: Option Type
nseindia_nsefo_orderentry_nnftrimmed_v9_51.option_type.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.option_type.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.option_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.option_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Number: Order number allotted by the trading system

nseindia_nsefo_orderentry_nnftrimmed_v9_51.order_number = {}

-- Size: Order Number
nseindia_nsefo_orderentry_nnftrimmed_v9_51.order_number.size = 8

-- Parse: Order Number
nseindia_nsefo_orderentry_nnftrimmed_v9_51.order_number.parse = TvbRange.float

-- Display: Order Number
nseindia_nsefo_orderentry_nnftrimmed_v9_51.order_number.display = function(value)
  return "Order Number: "..string.format("%.0f", value)
end

-- Dissect: Order Number
nseindia_nsefo_orderentry_nnftrimmed_v9_51.order_number.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.order_number.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_orderentry_nnftrimmed_v9_51.order_number.parse(range)
  local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.order_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.order_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Original Volume: Original quantity of the order

nseindia_nsefo_orderentry_nnftrimmed_v9_51.original_volume = {}

-- Size: Original Volume
nseindia_nsefo_orderentry_nnftrimmed_v9_51.original_volume.size = 4

-- Parse: Original Volume
nseindia_nsefo_orderentry_nnftrimmed_v9_51.original_volume.parse = TvbRange.int

-- Display: Original Volume
nseindia_nsefo_orderentry_nnftrimmed_v9_51.original_volume.display = function(value)
  return "Original Volume: "..value
end

-- Dissect: Original Volume
nseindia_nsefo_orderentry_nnftrimmed_v9_51.original_volume.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.original_volume.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_orderentry_nnftrimmed_v9_51.original_volume.parse(range)
  local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.original_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.original_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Pan: Permanent account number

nseindia_nsefo_orderentry_nnftrimmed_v9_51.pan = {}

-- Size: Pan
nseindia_nsefo_orderentry_nnftrimmed_v9_51.pan.size = 10

-- Display: Pan
nseindia_nsefo_orderentry_nnftrimmed_v9_51.pan.display = function(value)
  return "Pan: "..value
end

-- Dissect: Pan
nseindia_nsefo_orderentry_nnftrimmed_v9_51.pan.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.pan.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.pan.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.pan, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Participant: Participant the trade is for

nseindia_nsefo_orderentry_nnftrimmed_v9_51.participant = {}

-- Size: Participant
nseindia_nsefo_orderentry_nnftrimmed_v9_51.participant.size = 12

-- Display: Participant
nseindia_nsefo_orderentry_nnftrimmed_v9_51.participant.display = function(value)
  return "Participant: "..value
end

-- Dissect: Participant
nseindia_nsefo_orderentry_nnftrimmed_v9_51.participant.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.participant.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.participant.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.participant, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price: Price of the order

nseindia_nsefo_orderentry_nnftrimmed_v9_51.price = {}

-- Size: Price
nseindia_nsefo_orderentry_nnftrimmed_v9_51.price.size = 4

-- Parse: Price
nseindia_nsefo_orderentry_nnftrimmed_v9_51.price.parse = TvbRange.int

-- Display: Price
nseindia_nsefo_orderentry_nnftrimmed_v9_51.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
nseindia_nsefo_orderentry_nnftrimmed_v9_51.price.translate = function(raw)
  return raw/100
end

-- Dissect: Price
nseindia_nsefo_orderentry_nnftrimmed_v9_51.price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.price.size
  local range = buffer(offset, length)
  local raw = nseindia_nsefo_orderentry_nnftrimmed_v9_51.price.parse(range)
  local value = nseindia_nsefo_orderentry_nnftrimmed_v9_51.price.translate(raw)
  local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Pro Client Indicator: Whether the order is proprietary or for a client

nseindia_nsefo_orderentry_nnftrimmed_v9_51.pro_client_indicator = {}

-- Size: Pro Client Indicator
nseindia_nsefo_orderentry_nnftrimmed_v9_51.pro_client_indicator.size = 2

-- Parse: Pro Client Indicator
nseindia_nsefo_orderentry_nnftrimmed_v9_51.pro_client_indicator.parse = TvbRange.int

-- Display: Pro Client Indicator
nseindia_nsefo_orderentry_nnftrimmed_v9_51.pro_client_indicator.display = function(value)
  return "Pro Client Indicator: "..value
end

-- Dissect: Pro Client Indicator
nseindia_nsefo_orderentry_nnftrimmed_v9_51.pro_client_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.pro_client_indicator.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_orderentry_nnftrimmed_v9_51.pro_client_indicator.parse(range)
  local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.pro_client_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.pro_client_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reason Code: Reason the request was rejected

nseindia_nsefo_orderentry_nnftrimmed_v9_51.reason_code = {}

-- Size: Reason Code
nseindia_nsefo_orderentry_nnftrimmed_v9_51.reason_code.size = 2

-- Parse: Reason Code
nseindia_nsefo_orderentry_nnftrimmed_v9_51.reason_code.parse = TvbRange.int

-- Display: Reason Code
nseindia_nsefo_orderentry_nnftrimmed_v9_51.reason_code.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Reason Code: No Value"
  end

  return "Reason Code: "..value
end

-- Dissect: Reason Code
nseindia_nsefo_orderentry_nnftrimmed_v9_51.reason_code.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.reason_code.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_orderentry_nnftrimmed_v9_51.reason_code.parse(range)
  local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.reason_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.reason_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reference: Reference supplied with the request

nseindia_nsefo_orderentry_nnftrimmed_v9_51.reference = {}

-- Size: Reference
nseindia_nsefo_orderentry_nnftrimmed_v9_51.reference.size = 4

-- Parse: Reference
nseindia_nsefo_orderentry_nnftrimmed_v9_51.reference.parse = TvbRange.int

-- Display: Reference
nseindia_nsefo_orderentry_nnftrimmed_v9_51.reference.display = function(value)
  return "Reference: "..value
end

-- Dissect: Reference
nseindia_nsefo_orderentry_nnftrimmed_v9_51.reference.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.reference.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_orderentry_nnftrimmed_v9_51.reference.parse(range)
  local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.reference.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.reference, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Remaining Volume: Quantity still outstanding

nseindia_nsefo_orderentry_nnftrimmed_v9_51.remaining_volume = {}

-- Size: Remaining Volume
nseindia_nsefo_orderentry_nnftrimmed_v9_51.remaining_volume.size = 4

-- Parse: Remaining Volume
nseindia_nsefo_orderentry_nnftrimmed_v9_51.remaining_volume.parse = TvbRange.int

-- Display: Remaining Volume
nseindia_nsefo_orderentry_nnftrimmed_v9_51.remaining_volume.display = function(value)
  return "Remaining Volume: "..value
end

-- Dissect: Remaining Volume
nseindia_nsefo_orderentry_nnftrimmed_v9_51.remaining_volume.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.remaining_volume.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_orderentry_nnftrimmed_v9_51.remaining_volume.parse(range)
  local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.remaining_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.remaining_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 1: Padding to the two byte alignment of the next field

nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_1 = {}

-- Size: Reserved 1
nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_1.size = 1

-- Parse: Reserved 1
nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_1.parse = TvbRange.bytes

-- Display: Reserved 1
nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_1.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_1.parse(range):tohex(false, " ")
  local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.reserved_1, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 2: Reserved

nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_2 = {}

-- Size: Reserved 2
nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_2.size = 2

-- Parse: Reserved 2
nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_2.parse = TvbRange.bytes

-- Display: Reserved 2
nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_2.display = function(value)
  return "Reserved 2: "..value
end

-- Dissect: Reserved 2
nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_2.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_2.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_2.parse(range):tohex(false, " ")
  local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.reserved_2, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 24: Reserved

nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_24 = {}

-- Size: Reserved 24
nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_24.size = 24

-- Parse: Reserved 24
nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_24.parse = TvbRange.bytes

-- Display: Reserved 24
nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_24.display = function(value)
  return "Reserved 24: "..value
end

-- Dissect: Reserved 24
nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_24.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_24.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_24.parse(range):tohex(false, " ")
  local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_24.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.reserved_24, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 32: Reserved

nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_32 = {}

-- Size: Reserved 32
nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_32.size = 32

-- Parse: Reserved 32
nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_32.parse = TvbRange.bytes

-- Display: Reserved 32
nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_32.display = function(value)
  return "Reserved 32: "..value
end

-- Dissect: Reserved 32
nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_32.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_32.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_32.parse(range):tohex(false, " ")
  local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_32.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.reserved_32, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 52: Reserved

nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_52 = {}

-- Size: Reserved 52
nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_52.size = 52

-- Parse: Reserved 52
nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_52.parse = TvbRange.bytes

-- Display: Reserved 52
nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_52.display = function(value)
  return "Reserved 52: "..value
end

-- Dissect: Reserved 52
nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_52.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_52.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_52.parse(range):tohex(false, " ")
  local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_52.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.reserved_52, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Response Order Number: Order number the confirmation relates to

nseindia_nsefo_orderentry_nnftrimmed_v9_51.response_order_number = {}

-- Size: Response Order Number
nseindia_nsefo_orderentry_nnftrimmed_v9_51.response_order_number.size = 8

-- Parse: Response Order Number
nseindia_nsefo_orderentry_nnftrimmed_v9_51.response_order_number.parse = TvbRange.float

-- Display: Response Order Number
nseindia_nsefo_orderentry_nnftrimmed_v9_51.response_order_number.display = function(value)
  return "Response Order Number: "..string.format("%.0f", value)
end

-- Dissect: Response Order Number
nseindia_nsefo_orderentry_nnftrimmed_v9_51.response_order_number.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.response_order_number.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_orderentry_nnftrimmed_v9_51.response_order_number.parse(range)
  local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.response_order_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.response_order_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Second Reserved 1: Padding to the two byte alignment of the next field

nseindia_nsefo_orderentry_nnftrimmed_v9_51.second_reserved_1 = {}

-- Size: Second Reserved 1
nseindia_nsefo_orderentry_nnftrimmed_v9_51.second_reserved_1.size = 1

-- Parse: Second Reserved 1
nseindia_nsefo_orderentry_nnftrimmed_v9_51.second_reserved_1.parse = TvbRange.bytes

-- Display: Second Reserved 1
nseindia_nsefo_orderentry_nnftrimmed_v9_51.second_reserved_1.display = function(value)
  return "Second Reserved 1: "..value
end

-- Dissect: Second Reserved 1
nseindia_nsefo_orderentry_nnftrimmed_v9_51.second_reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.second_reserved_1.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_orderentry_nnftrimmed_v9_51.second_reserved_1.parse(range):tohex(false, " ")
  local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.second_reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.second_reserved_1, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Settlor: Settlor of the order

nseindia_nsefo_orderentry_nnftrimmed_v9_51.settlor = {}

-- Size: Settlor
nseindia_nsefo_orderentry_nnftrimmed_v9_51.settlor.size = 12

-- Display: Settlor
nseindia_nsefo_orderentry_nnftrimmed_v9_51.settlor.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Settlor: No Value"
  end

  return "Settlor: "..value
end

-- Dissect: Settlor
nseindia_nsefo_orderentry_nnftrimmed_v9_51.settlor.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.settlor.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.settlor.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Settlor: No Value"
  end

  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.settlor, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Strike Price: Strike price of an option

nseindia_nsefo_orderentry_nnftrimmed_v9_51.strike_price = {}

-- Size: Strike Price
nseindia_nsefo_orderentry_nnftrimmed_v9_51.strike_price.size = 4

-- Parse: Strike Price
nseindia_nsefo_orderentry_nnftrimmed_v9_51.strike_price.parse = TvbRange.int

-- Display: Strike Price
nseindia_nsefo_orderentry_nnftrimmed_v9_51.strike_price.display = function(value)
  return "Strike Price: "..value
end

-- Translate: Strike Price
nseindia_nsefo_orderentry_nnftrimmed_v9_51.strike_price.translate = function(raw)
  return raw/100
end

-- Dissect: Strike Price
nseindia_nsefo_orderentry_nnftrimmed_v9_51.strike_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.strike_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nsefo_orderentry_nnftrimmed_v9_51.strike_price.parse(range)
  local value = nseindia_nsefo_orderentry_nnftrimmed_v9_51.strike_price.translate(raw)
  local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.strike_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol: Symbol of the underlying

nseindia_nsefo_orderentry_nnftrimmed_v9_51.symbol = {}

-- Size: Symbol
nseindia_nsefo_orderentry_nnftrimmed_v9_51.symbol.size = 10

-- Display: Symbol
nseindia_nsefo_orderentry_nnftrimmed_v9_51.symbol.display = function(value)
  return "Symbol: "..value
end

-- Dissect: Symbol
nseindia_nsefo_orderentry_nnftrimmed_v9_51.symbol.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Time Stamp: Time stamped at the matching engine

nseindia_nsefo_orderentry_nnftrimmed_v9_51.time_stamp = {}

-- Size: Time Stamp
nseindia_nsefo_orderentry_nnftrimmed_v9_51.time_stamp.size = 8

-- Parse: Time Stamp
nseindia_nsefo_orderentry_nnftrimmed_v9_51.time_stamp.parse = TvbRange.int64

-- Dissect: Time Stamp
nseindia_nsefo_orderentry_nnftrimmed_v9_51.time_stamp.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.time_stamp.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_orderentry_nnftrimmed_v9_51.time_stamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.time_stamp
  if nseindia_nsefo_orderentry_nnftrimmed_v9_51.timestamp_format == 3 then field = omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.time_stamp_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = (value / UInt64(1000000000)):tonumber() + 315532800
  local nanos = (value % UInt64(1000000000)):tonumber()

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsefo_orderentry_nnftrimmed_v9_51.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, nanos))
    item:set_text("Time Stamp: "..os.date("!%Y-%m-%d %H:%M:%S.", seconds)..string.format("%09d", nanos).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsefo_orderentry_nnftrimmed_v9_51.zone_offset, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Timestamp 1 Double: Time the message arrived at the host

nseindia_nsefo_orderentry_nnftrimmed_v9_51.timestamp_1_double = {}

-- Size: Timestamp 1 Double
nseindia_nsefo_orderentry_nnftrimmed_v9_51.timestamp_1_double.size = 8

-- Parse: Timestamp 1 Double
nseindia_nsefo_orderentry_nnftrimmed_v9_51.timestamp_1_double.parse = TvbRange.float

-- Display: Timestamp 1 Double
nseindia_nsefo_orderentry_nnftrimmed_v9_51.timestamp_1_double.display = function(value)
  return "Timestamp 1 Double: "..string.format("%.0f", value)
end

-- Dissect: Timestamp 1 Double
nseindia_nsefo_orderentry_nnftrimmed_v9_51.timestamp_1_double.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.timestamp_1_double.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_orderentry_nnftrimmed_v9_51.timestamp_1_double.parse(range)
  local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.timestamp_1_double.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.timestamp_1_double, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Timestamp 1 Long Long: Time the message arrived at the host

nseindia_nsefo_orderentry_nnftrimmed_v9_51.timestamp_1_long_long = {}

-- Size: Timestamp 1 Long Long
nseindia_nsefo_orderentry_nnftrimmed_v9_51.timestamp_1_long_long.size = 8

-- Parse: Timestamp 1 Long Long
nseindia_nsefo_orderentry_nnftrimmed_v9_51.timestamp_1_long_long.parse = TvbRange.uint64

-- Dissect: Timestamp 1 Long Long
nseindia_nsefo_orderentry_nnftrimmed_v9_51.timestamp_1_long_long.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.timestamp_1_long_long.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_orderentry_nnftrimmed_v9_51.timestamp_1_long_long.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.timestamp_1_long_long
  if nseindia_nsefo_orderentry_nnftrimmed_v9_51.timestamp_format == 3 then field = omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.timestamp_1_long_long_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one;
  -- a jiffy is a 65536th of a second, its remainder scaled to nanoseconds
  local seconds = (value / 65536):tonumber() + 315532800
  local nanos = math.floor((value % 65536):tonumber() * 1000000000 / 65536)

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsefo_orderentry_nnftrimmed_v9_51.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, nanos))
    item:set_text("Timestamp 1 Long Long: "..os.date("!%Y-%m-%d %H:%M:%S.", seconds)..string.format("%09d", nanos).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsefo_orderentry_nnftrimmed_v9_51.zone_offset, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Timestamp 2 Char: Number of the machine the packet came from

nseindia_nsefo_orderentry_nnftrimmed_v9_51.timestamp_2_char = {}

-- Size: Timestamp 2 Char
nseindia_nsefo_orderentry_nnftrimmed_v9_51.timestamp_2_char.size = 1

-- Parse: Timestamp 2 Char
nseindia_nsefo_orderentry_nnftrimmed_v9_51.timestamp_2_char.parse = TvbRange.uint

-- Display: Timestamp 2 Char
nseindia_nsefo_orderentry_nnftrimmed_v9_51.timestamp_2_char.display = function(value)
  return "Timestamp 2 Char: "..value
end

-- Dissect: Timestamp 2 Char
nseindia_nsefo_orderentry_nnftrimmed_v9_51.timestamp_2_char.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.timestamp_2_char.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_orderentry_nnftrimmed_v9_51.timestamp_2_char.parse(range)
  local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.timestamp_2_char.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.timestamp_2_char, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Timestamp 2 Double: Number of the machine the packet came from

nseindia_nsefo_orderentry_nnftrimmed_v9_51.timestamp_2_double = {}

-- Size: Timestamp 2 Double
nseindia_nsefo_orderentry_nnftrimmed_v9_51.timestamp_2_double.size = 8

-- Parse: Timestamp 2 Double
nseindia_nsefo_orderentry_nnftrimmed_v9_51.timestamp_2_double.parse = TvbRange.float

-- Display: Timestamp 2 Double
nseindia_nsefo_orderentry_nnftrimmed_v9_51.timestamp_2_double.display = function(value)
  return "Timestamp 2 Double: "..string.format("%.0f", value)
end

-- Dissect: Timestamp 2 Double
nseindia_nsefo_orderentry_nnftrimmed_v9_51.timestamp_2_double.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.timestamp_2_double.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_orderentry_nnftrimmed_v9_51.timestamp_2_double.parse(range)
  local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.timestamp_2_double.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.timestamp_2_double, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Token: Token number of the contract

nseindia_nsefo_orderentry_nnftrimmed_v9_51.token = {}

-- Size: Token
nseindia_nsefo_orderentry_nnftrimmed_v9_51.token.size = 4

-- Parse: Token
nseindia_nsefo_orderentry_nnftrimmed_v9_51.token.parse = TvbRange.int

-- Display: Token
nseindia_nsefo_orderentry_nnftrimmed_v9_51.token.display = function(value)
  return "Token: "..value
end

-- Dissect: Token
nseindia_nsefo_orderentry_nnftrimmed_v9_51.token.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.token.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_orderentry_nnftrimmed_v9_51.token.parse(range)
  local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.token.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.token, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Token No: Token number of the contract

nseindia_nsefo_orderentry_nnftrimmed_v9_51.token_no = {}

-- Size: Token No
nseindia_nsefo_orderentry_nnftrimmed_v9_51.token_no.size = 4

-- Parse: Token No
nseindia_nsefo_orderentry_nnftrimmed_v9_51.token_no.parse = TvbRange.int

-- Display: Token No
nseindia_nsefo_orderentry_nnftrimmed_v9_51.token_no.display = function(value)
  return "Token No: "..value
end

-- Dissect: Token No
nseindia_nsefo_orderentry_nnftrimmed_v9_51.token_no.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.token_no.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_orderentry_nnftrimmed_v9_51.token_no.parse(range)
  local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.token_no.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.token_no, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Volume Remaining: Total quantity still outstanding

nseindia_nsefo_orderentry_nnftrimmed_v9_51.total_volume_remaining = {}

-- Size: Total Volume Remaining
nseindia_nsefo_orderentry_nnftrimmed_v9_51.total_volume_remaining.size = 4

-- Parse: Total Volume Remaining
nseindia_nsefo_orderentry_nnftrimmed_v9_51.total_volume_remaining.parse = TvbRange.int

-- Display: Total Volume Remaining
nseindia_nsefo_orderentry_nnftrimmed_v9_51.total_volume_remaining.display = function(value)
  return "Total Volume Remaining: "..value
end

-- Dissect: Total Volume Remaining
nseindia_nsefo_orderentry_nnftrimmed_v9_51.total_volume_remaining.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.total_volume_remaining.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_orderentry_nnftrimmed_v9_51.total_volume_remaining.parse(range)
  local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.total_volume_remaining.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.total_volume_remaining, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Book Type: Book the order belongs to

nseindia_nsefo_orderentry_nnftrimmed_v9_51.trade_book_type = {}

-- Size: Trade Book Type
nseindia_nsefo_orderentry_nnftrimmed_v9_51.trade_book_type.size = 1

-- Parse: Trade Book Type
nseindia_nsefo_orderentry_nnftrimmed_v9_51.trade_book_type.parse = TvbRange.string

-- Display: Trade Book Type
nseindia_nsefo_orderentry_nnftrimmed_v9_51.trade_book_type.display = function(value)
  return "Trade Book Type: "..value
end

-- Dissect: Trade Book Type
nseindia_nsefo_orderentry_nnftrimmed_v9_51.trade_book_type.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.trade_book_type.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_orderentry_nnftrimmed_v9_51.trade_book_type.parse(range)
  local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.trade_book_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.trade_book_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trader Id: User Id that entered the order

nseindia_nsefo_orderentry_nnftrimmed_v9_51.trader_id = {}

-- Size: Trader Id
nseindia_nsefo_orderentry_nnftrimmed_v9_51.trader_id.size = 4

-- Parse: Trader Id
nseindia_nsefo_orderentry_nnftrimmed_v9_51.trader_id.parse = TvbRange.int

-- Display: Trader Id
nseindia_nsefo_orderentry_nnftrimmed_v9_51.trader_id.display = function(value)
  return "Trader Id: "..value
end

-- Dissect: Trader Id
nseindia_nsefo_orderentry_nnftrimmed_v9_51.trader_id.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.trader_id.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_orderentry_nnftrimmed_v9_51.trader_id.parse(range)
  local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.trader_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.trader_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Transaction Code: Type of message, which also fixes its length

nseindia_nsefo_orderentry_nnftrimmed_v9_51.transaction_code = {}

-- Size: Transaction Code
nseindia_nsefo_orderentry_nnftrimmed_v9_51.transaction_code.size = 2

-- Parse: Transaction Code
nseindia_nsefo_orderentry_nnftrimmed_v9_51.transaction_code.parse = TvbRange.int

-- Display: Transaction Code
nseindia_nsefo_orderentry_nnftrimmed_v9_51.transaction_code.labels = {
  [20000] = "Transaction Code: Board Lot In Trimmed Message (20000)",
  [20400] = "Transaction Code: Board Lot In Trimmed Message (20400)",
  [20040] = "Transaction Code: Order Modify Cancel Trimmed Message (20040)",
  [20060] = "Transaction Code: Order Modify Cancel Trimmed Message (20060)",
  [20070] = "Transaction Code: Order Modify Cancel Trimmed Message (20070)",
  [20402] = "Transaction Code: Order Modify Cancel Trimmed Message (20402)",
  [20404] = "Transaction Code: Order Modify Cancel Trimmed Message (20404)",
  [20073] = "Transaction Code: Order Confirmation Trimmed Message (20073)",
  [20074] = "Transaction Code: Order Confirmation Trimmed Message (20074)",
  [20075] = "Transaction Code: Order Confirmation Trimmed Message (20075)",
  [20222] = "Transaction Code: Trade Confirmation Trimmed Message (20222)",
  [20401] = "Transaction Code: Quick Acknowledgement Message (20401)",
  [20403] = "Transaction Code: Quick Acknowledgement Message (20403)",
  [20405] = "Transaction Code: Quick Acknowledgement Message (20405)",
  [20407] = "Transaction Code: Quick Acknowledgement Message (20407)",
  [20409] = "Transaction Code: Quick Acknowledgement Message (20409)",
  [20411] = "Transaction Code: Quick Acknowledgement Message (20411)",
  [20413] = "Transaction Code: Quick Acknowledgement Message (20413)",
  [20415] = "Transaction Code: Quick Acknowledgement Message (20415)",
  [20417] = "Transaction Code: Quick Acknowledgement Message (20417)",
}

nseindia_nsefo_orderentry_nnftrimmed_v9_51.transaction_code.display = function(value)
  return nseindia_nsefo_orderentry_nnftrimmed_v9_51.transaction_code.labels[value] or "Transaction Code: Unknown("..value..")"
end

-- Dissect: Transaction Code
nseindia_nsefo_orderentry_nnftrimmed_v9_51.transaction_code.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.transaction_code.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_orderentry_nnftrimmed_v9_51.transaction_code.parse(range)
  local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.transaction_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.transaction_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- User Id: Id of the user entering the order

nseindia_nsefo_orderentry_nnftrimmed_v9_51.user_id = {}

-- Size: User Id
nseindia_nsefo_orderentry_nnftrimmed_v9_51.user_id.size = 4

-- Parse: User Id
nseindia_nsefo_orderentry_nnftrimmed_v9_51.user_id.parse = TvbRange.int

-- Display: User Id
nseindia_nsefo_orderentry_nnftrimmed_v9_51.user_id.display = function(value)
  return "User Id: "..value
end

-- Dissect: User Id
nseindia_nsefo_orderentry_nnftrimmed_v9_51.user_id.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.user_id.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_orderentry_nnftrimmed_v9_51.user_id.parse(range)
  local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.user_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.user_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Volume: Quantity of the order

nseindia_nsefo_orderentry_nnftrimmed_v9_51.volume = {}

-- Size: Volume
nseindia_nsefo_orderentry_nnftrimmed_v9_51.volume.size = 4

-- Parse: Volume
nseindia_nsefo_orderentry_nnftrimmed_v9_51.volume.parse = TvbRange.int

-- Display: Volume
nseindia_nsefo_orderentry_nnftrimmed_v9_51.volume.display = function(value)
  return "Volume: "..value
end

-- Dissect: Volume
nseindia_nsefo_orderentry_nnftrimmed_v9_51.volume.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.volume.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_orderentry_nnftrimmed_v9_51.volume.parse(range)
  local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Volume Filled Today: Quantity traded today

nseindia_nsefo_orderentry_nnftrimmed_v9_51.volume_filled_today = {}

-- Size: Volume Filled Today
nseindia_nsefo_orderentry_nnftrimmed_v9_51.volume_filled_today.size = 4

-- Parse: Volume Filled Today
nseindia_nsefo_orderentry_nnftrimmed_v9_51.volume_filled_today.parse = TvbRange.int

-- Display: Volume Filled Today
nseindia_nsefo_orderentry_nnftrimmed_v9_51.volume_filled_today.display = function(value)
  return "Volume Filled Today: "..value
end

-- Dissect: Volume Filled Today
nseindia_nsefo_orderentry_nnftrimmed_v9_51.volume_filled_today.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.volume_filled_today.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_orderentry_nnftrimmed_v9_51.volume_filled_today.parse(range)
  local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.volume_filled_today.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.volume_filled_today, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect NseIndia NseFo OrderEntry NnfTrimmed 9.51
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Quick Acknowledgement Message: Immediate acknowledgement that an order related request reached
-- the exchange

nseindia_nsefo_orderentry_nnftrimmed_v9_51.quick_acknowledgement_message = {}

-- Size: Quick Acknowledgement Message
nseindia_nsefo_orderentry_nnftrimmed_v9_51.quick_acknowledgement_message.size =
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.trader_id.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.time_stamp.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.reference.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.error_code.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.message_length.size

-- Display: Quick Acknowledgement Message
nseindia_nsefo_orderentry_nnftrimmed_v9_51.quick_acknowledgement_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quick Acknowledgement Message
nseindia_nsefo_orderentry_nnftrimmed_v9_51.quick_acknowledgement_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Trader Id: LONG
  index, trader_id = nseindia_nsefo_orderentry_nnftrimmed_v9_51.trader_id.dissect(buffer, index, packet, parent)

  -- Time Stamp: LONG LONG
  index, time_stamp = nseindia_nsefo_orderentry_nnftrimmed_v9_51.time_stamp.dissect(buffer, index, packet, parent)

  -- Reference: LONG
  index, reference = nseindia_nsefo_orderentry_nnftrimmed_v9_51.reference.dissect(buffer, index, packet, parent)

  -- Error Code: SHORT
  index, error_code = nseindia_nsefo_orderentry_nnftrimmed_v9_51.error_code.dissect(buffer, index, packet, parent)

  -- Message Length: SHORT
  index, message_length = nseindia_nsefo_orderentry_nnftrimmed_v9_51.message_length.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quick Acknowledgement Message
nseindia_nsefo_orderentry_nnftrimmed_v9_51.quick_acknowledgement_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.quick_acknowledgement_message, buffer(offset, 0))
    local index = nseindia_nsefo_orderentry_nnftrimmed_v9_51.quick_acknowledgement_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.quick_acknowledgement_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_orderentry_nnftrimmed_v9_51.quick_acknowledgement_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Additional Order Flags: Further terms attached to the order

nseindia_nsefo_orderentry_nnftrimmed_v9_51.additional_order_flags = {}

-- Size: Additional Order Flags
nseindia_nsefo_orderentry_nnftrimmed_v9_51.additional_order_flags.size = 1

-- Parse: Additional Order Flags
nseindia_nsefo_orderentry_nnftrimmed_v9_51.additional_order_flags.parse = TvbRange.le_uint

-- Display: Additional Order Flags
nseindia_nsefo_orderentry_nnftrimmed_v9_51.additional_order_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Boc flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Boc"
  end
  -- Is Col flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Col"
  end
  -- Is Stpc flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Stpc"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Additional Order Flags
nseindia_nsefo_orderentry_nnftrimmed_v9_51.additional_order_flags.bits = function(range, value, packet, parent)

  -- Boc: 1 Bit
  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.boc, range, value)

  -- Col: 1 Bit
  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.col, range, value)

  -- Reserved 34: 2 Bit
  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.reserved_34, range, value)

  -- Stpc: 1 Bit
  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.stpc, range, value)

  -- Reserved 68: 3 Bit
  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.reserved_68, range, value)
end

-- Dissect: Additional Order Flags
nseindia_nsefo_orderentry_nnftrimmed_v9_51.additional_order_flags.dissect = function(buffer, offset, packet, parent)
  local size = nseindia_nsefo_orderentry_nnftrimmed_v9_51.additional_order_flags.size
  local range = buffer(offset, size)
  local value = nseindia_nsefo_orderentry_nnftrimmed_v9_51.additional_order_flags.parse(range)
  local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.additional_order_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.additional_order_flags, range, display)

  if show.structs then
    nseindia_nsefo_orderentry_nnftrimmed_v9_51.additional_order_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Contract Desc Tr: CONTRACT_DESC_TR

nseindia_nsefo_orderentry_nnftrimmed_v9_51.contract_desc_tr = {}

-- Size: Contract Desc Tr
nseindia_nsefo_orderentry_nnftrimmed_v9_51.contract_desc_tr.size =
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.instrument_name.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.symbol.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.expiry_date.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.strike_price.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.option_type.size

-- Display: Contract Desc Tr
nseindia_nsefo_orderentry_nnftrimmed_v9_51.contract_desc_tr.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Contract Desc Tr
nseindia_nsefo_orderentry_nnftrimmed_v9_51.contract_desc_tr.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Name: CHAR
  index, instrument_name = nseindia_nsefo_orderentry_nnftrimmed_v9_51.instrument_name.dissect(buffer, index, packet, parent)

  -- Symbol: CHAR
  index, symbol = nseindia_nsefo_orderentry_nnftrimmed_v9_51.symbol.dissect(buffer, index, packet, parent)

  -- Expiry Date: LONG
  index, expiry_date = nseindia_nsefo_orderentry_nnftrimmed_v9_51.expiry_date.dissect(buffer, index, packet, parent)

  -- Strike Price: LONG
  index, strike_price = nseindia_nsefo_orderentry_nnftrimmed_v9_51.strike_price.dissect(buffer, index, packet, parent)

  -- Option Type: CHAR
  index, option_type = nseindia_nsefo_orderentry_nnftrimmed_v9_51.option_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Contract Desc Tr
nseindia_nsefo_orderentry_nnftrimmed_v9_51.contract_desc_tr.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.contract_desc_tr, buffer(offset, 0))
    local index = nseindia_nsefo_orderentry_nnftrimmed_v9_51.contract_desc_tr.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.contract_desc_tr.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_orderentry_nnftrimmed_v9_51.contract_desc_tr.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Good Till Date: Number of days a good till date order remains, from two to the maximum the market
-- allows

nseindia_nsefo_orderentry_nnftrimmed_v9_51.good_till_date = {}

-- Size: Good Till Date
nseindia_nsefo_orderentry_nnftrimmed_v9_51.good_till_date.size = 4

-- Dissect: Good Till Date
nseindia_nsefo_orderentry_nnftrimmed_v9_51.good_till_date.dissect = function(buffer, offset, packet, parent)
  local good_till_date_seconds = buffer(offset, 4):int()
  -- Dissect Good Till Date Seconds
  if good_till_date_seconds > 32767 then
    return nseindia_nsefo_orderentry_nnftrimmed_v9_51.good_till_date_seconds.dissect(buffer, offset, packet, parent)
  end

  -- Dissect Good Till Days
  return nseindia_nsefo_orderentry_nnftrimmed_v9_51.good_till_days.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- St Order Flags: Terms attached to the order

nseindia_nsefo_orderentry_nnftrimmed_v9_51.st_order_flags = {}

-- Size: St Order Flags
nseindia_nsefo_orderentry_nnftrimmed_v9_51.st_order_flags.size = 2

-- Parse: St Order Flags
nseindia_nsefo_orderentry_nnftrimmed_v9_51.st_order_flags.parse = TvbRange.uint

-- Display: St Order Flags
nseindia_nsefo_orderentry_nnftrimmed_v9_51.st_order_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Order Pre Open flag set?
  if bit.band(value, 0x0004) ~= 0 then
    flags[#flags + 1] = "Order Pre Open"
  end
  -- Is Frozen flag set?
  if bit.band(value, 0x0008) ~= 0 then
    flags[#flags + 1] = "Frozen"
  end
  -- Is Modified flag set?
  if bit.band(value, 0x0010) ~= 0 then
    flags[#flags + 1] = "Modified"
  end
  -- Is Traded flag set?
  if bit.band(value, 0x0020) ~= 0 then
    flags[#flags + 1] = "Traded"
  end
  -- Is Matched Ind flag set?
  if bit.band(value, 0x0040) ~= 0 then
    flags[#flags + 1] = "Matched Ind"
  end
  -- Is Mf flag set?
  if bit.band(value, 0x0080) ~= 0 then
    flags[#flags + 1] = "Mf"
  end
  -- Is Aon flag set?
  if bit.band(value, 0x0100) ~= 0 then
    flags[#flags + 1] = "Aon"
  end
  -- Is Ioc flag set?
  if bit.band(value, 0x0200) ~= 0 then
    flags[#flags + 1] = "Ioc"
  end
  -- Is Gtc flag set?
  if bit.band(value, 0x0400) ~= 0 then
    flags[#flags + 1] = "Gtc"
  end
  -- Is Day flag set?
  if bit.band(value, 0x0800) ~= 0 then
    flags[#flags + 1] = "Day"
  end
  -- Is Mit flag set?
  if bit.band(value, 0x1000) ~= 0 then
    flags[#flags + 1] = "Mit"
  end
  -- Is Sl flag set?
  if bit.band(value, 0x2000) ~= 0 then
    flags[#flags + 1] = "Sl"
  end
  -- Is Market flag set?
  if bit.band(value, 0x4000) ~= 0 then
    flags[#flags + 1] = "Market"
  end
  -- Is Ato flag set?
  if bit.band(value, 0x8000) ~= 0 then
    flags[#flags + 1] = "Ato"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: St Order Flags
nseindia_nsefo_orderentry_nnftrimmed_v9_51.st_order_flags.bits = function(range, value, packet, parent)

  -- Reserved 12: 2 Bit
  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.reserved_12, range, value)

  -- Order Pre Open: 1 Bit
  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.order_pre_open, range, value)

  -- Frozen: 1 Bit
  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.frozen, range, value)

  -- Modified: 1 Bit
  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.modified, range, value)

  -- Traded: 1 Bit
  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.traded, range, value)

  -- Matched Ind: 1 Bit
  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.matched_ind, range, value)

  -- Mf: 1 Bit
  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.mf, range, value)

  -- Aon: 1 Bit
  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.aon, range, value)

  -- Ioc: 1 Bit
  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.ioc, range, value)

  -- Gtc: 1 Bit
  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.gtc, range, value)

  -- Day: 1 Bit
  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.day, range, value)

  -- Mit: 1 Bit
  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.mit, range, value)

  -- Sl: 1 Bit
  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.sl, range, value)

  -- Market: 1 Bit
  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.market, range, value)

  -- Ato: 1 Bit
  tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.ato, range, value)
end

-- Dissect: St Order Flags
nseindia_nsefo_orderentry_nnftrimmed_v9_51.st_order_flags.dissect = function(buffer, offset, packet, parent)
  local size = nseindia_nsefo_orderentry_nnftrimmed_v9_51.st_order_flags.size
  local range = buffer(offset, size)
  local value = nseindia_nsefo_orderentry_nnftrimmed_v9_51.st_order_flags.parse(range)
  local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.st_order_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.st_order_flags, range, display)

  if show.structs then
    nseindia_nsefo_orderentry_nnftrimmed_v9_51.st_order_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Trade Confirmation Trimmed Message: Trimmed trade confirmation

nseindia_nsefo_orderentry_nnftrimmed_v9_51.trade_confirmation_trimmed_message = {}

-- Size: Trade Confirmation Trimmed Message
nseindia_nsefo_orderentry_nnftrimmed_v9_51.trade_confirmation_trimmed_message.size =
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.log_time.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.trader_id.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.time_stamp.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.timestamp_1_double.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.timestamp_2_double.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.response_order_number.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.broker_id.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_1.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.account_number.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.buy_sell_indicator.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.original_volume.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.remaining_volume.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume_remaining.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.price.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.st_order_flags.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.good_till_date.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.fill_number.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.fill_quantity.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.fill_price.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.volume_filled_today.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.activity_type.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.activity_time.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.token.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.contract_desc_tr.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.open_close.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.trade_book_type.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.participant.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.additional_order_flags.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.pan.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.second_reserved_1.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.algo_id.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_2.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.last_activity_reference.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_52.size

-- Display: Trade Confirmation Trimmed Message
nseindia_nsefo_orderentry_nnftrimmed_v9_51.trade_confirmation_trimmed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Confirmation Trimmed Message
nseindia_nsefo_orderentry_nnftrimmed_v9_51.trade_confirmation_trimmed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Log Time: LONG
  index, log_time = nseindia_nsefo_orderentry_nnftrimmed_v9_51.log_time.dissect(buffer, index, packet, parent)

  -- Trader Id: LONG
  index, trader_id = nseindia_nsefo_orderentry_nnftrimmed_v9_51.trader_id.dissect(buffer, index, packet, parent)

  -- Time Stamp: LONG LONG
  index, time_stamp = nseindia_nsefo_orderentry_nnftrimmed_v9_51.time_stamp.dissect(buffer, index, packet, parent)

  -- Timestamp 1 Double: DOUBLE
  index, timestamp_1_double = nseindia_nsefo_orderentry_nnftrimmed_v9_51.timestamp_1_double.dissect(buffer, index, packet, parent)

  -- Timestamp 2 Double: DOUBLE
  index, timestamp_2_double = nseindia_nsefo_orderentry_nnftrimmed_v9_51.timestamp_2_double.dissect(buffer, index, packet, parent)

  -- Response Order Number: DOUBLE
  index, response_order_number = nseindia_nsefo_orderentry_nnftrimmed_v9_51.response_order_number.dissect(buffer, index, packet, parent)

  -- Broker Id: CHAR
  index, broker_id = nseindia_nsefo_orderentry_nnftrimmed_v9_51.broker_id.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_1.size
  end

  -- Account Number: CHAR
  index, account_number = nseindia_nsefo_orderentry_nnftrimmed_v9_51.account_number.dissect(buffer, index, packet, parent)

  -- Buy Sell Indicator: SHORT
  index, buy_sell_indicator = nseindia_nsefo_orderentry_nnftrimmed_v9_51.buy_sell_indicator.dissect(buffer, index, packet, parent)

  -- Original Volume: LONG
  index, original_volume = nseindia_nsefo_orderentry_nnftrimmed_v9_51.original_volume.dissect(buffer, index, packet, parent)

  -- Disclosed Volume: LONG
  index, disclosed_volume = nseindia_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume.dissect(buffer, index, packet, parent)

  -- Remaining Volume: LONG
  index, remaining_volume = nseindia_nsefo_orderentry_nnftrimmed_v9_51.remaining_volume.dissect(buffer, index, packet, parent)

  -- Disclosed Volume Remaining: LONG
  index, disclosed_volume_remaining = nseindia_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume_remaining.dissect(buffer, index, packet, parent)

  -- Price: LONG
  index, price = nseindia_nsefo_orderentry_nnftrimmed_v9_51.price.dissect(buffer, index, packet, parent)

  -- St Order Flags: Struct of 15 fields
  index, st_order_flags = nseindia_nsefo_orderentry_nnftrimmed_v9_51.st_order_flags.dissect(buffer, index, packet, parent)

  -- Good Till Date: Runtime Type with 2 branches
  index = nseindia_nsefo_orderentry_nnftrimmed_v9_51.good_till_date.dissect(buffer, index, packet, parent)

  -- Fill Number: LONG
  index, fill_number = nseindia_nsefo_orderentry_nnftrimmed_v9_51.fill_number.dissect(buffer, index, packet, parent)

  -- Fill Quantity: LONG
  index, fill_quantity = nseindia_nsefo_orderentry_nnftrimmed_v9_51.fill_quantity.dissect(buffer, index, packet, parent)

  -- Fill Price: LONG
  index, fill_price = nseindia_nsefo_orderentry_nnftrimmed_v9_51.fill_price.dissect(buffer, index, packet, parent)

  -- Volume Filled Today: LONG
  index, volume_filled_today = nseindia_nsefo_orderentry_nnftrimmed_v9_51.volume_filled_today.dissect(buffer, index, packet, parent)

  -- Activity Type: CHAR
  index, activity_type = nseindia_nsefo_orderentry_nnftrimmed_v9_51.activity_type.dissect(buffer, index, packet, parent)

  -- Activity Time: LONG
  index, activity_time = nseindia_nsefo_orderentry_nnftrimmed_v9_51.activity_time.dissect(buffer, index, packet, parent)

  -- Token: LONG
  index, token = nseindia_nsefo_orderentry_nnftrimmed_v9_51.token.dissect(buffer, index, packet, parent)

  -- Contract Desc Tr: Struct of 5 fields
  index, contract_desc_tr = nseindia_nsefo_orderentry_nnftrimmed_v9_51.contract_desc_tr.dissect(buffer, index, packet, parent)

  -- Open Close: CHAR
  index, open_close = nseindia_nsefo_orderentry_nnftrimmed_v9_51.open_close.dissect(buffer, index, packet, parent)

  -- Trade Book Type: CHAR
  index, trade_book_type = nseindia_nsefo_orderentry_nnftrimmed_v9_51.trade_book_type.dissect(buffer, index, packet, parent)

  -- Participant: CHAR
  index, participant = nseindia_nsefo_orderentry_nnftrimmed_v9_51.participant.dissect(buffer, index, packet, parent)

  -- Additional Order Flags: Struct of 5 fields
  index, additional_order_flags = nseindia_nsefo_orderentry_nnftrimmed_v9_51.additional_order_flags.dissect(buffer, index, packet, parent)

  -- Pan: CHAR
  index, pan = nseindia_nsefo_orderentry_nnftrimmed_v9_51.pan.dissect(buffer, index, packet, parent)

  -- Second Reserved 1: CHAR
  if show.padding then
    index, second_reserved_1 = nseindia_nsefo_orderentry_nnftrimmed_v9_51.second_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsefo_orderentry_nnftrimmed_v9_51.second_reserved_1.size
  end

  -- Algo Id: LONG
  index, algo_id = nseindia_nsefo_orderentry_nnftrimmed_v9_51.algo_id.dissect(buffer, index, packet, parent)

  -- Reserved 2: SHORT
  if show.padding then
    index, reserved_2 = nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_2.size
  end

  -- Last Activity Reference: LONG LONG
  index, last_activity_reference = nseindia_nsefo_orderentry_nnftrimmed_v9_51.last_activity_reference.dissect(buffer, index, packet, parent)

  -- Reserved 52: CHAR
  if show.padding then
    index, reserved_52 = nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_52.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_52.size
  end

  return index
end

-- Dissect: Trade Confirmation Trimmed Message
nseindia_nsefo_orderentry_nnftrimmed_v9_51.trade_confirmation_trimmed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.trade_confirmation_trimmed_message, buffer(offset, 0))
    local index = nseindia_nsefo_orderentry_nnftrimmed_v9_51.trade_confirmation_trimmed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.trade_confirmation_trimmed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_orderentry_nnftrimmed_v9_51.trade_confirmation_trimmed_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Confirmation Trimmed Message: Trimmed order, modification and cancellation confirmations

nseindia_nsefo_orderentry_nnftrimmed_v9_51.order_confirmation_trimmed_message = {}

-- Size: Order Confirmation Trimmed Message
nseindia_nsefo_orderentry_nnftrimmed_v9_51.order_confirmation_trimmed_message.size =
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.log_time.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.user_id.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.error_code.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.timestamp_1_long_long.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.timestamp_2_char.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.modified_cancelled_by.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.reason_code.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.token_no.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.contract_desc_tr.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.closeout_flag.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_1.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.order_number.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.account_number.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.book_type.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.buy_sell_indicator.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume_remaining.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.total_volume_remaining.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.volume.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.volume_filled_today.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.price.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.good_till_date.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.entry_date_time.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.last_modified.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.st_order_flags.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.branch_id.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.trader_id.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.broker_id.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.open_close.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.settlor.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.pro_client_indicator.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.additional_order_flags.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.second_reserved_1.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.filler.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.nnf_field.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.time_stamp.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.pan.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.algo_id.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_2.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.last_activity_reference.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_52.size

-- Display: Order Confirmation Trimmed Message
nseindia_nsefo_orderentry_nnftrimmed_v9_51.order_confirmation_trimmed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Confirmation Trimmed Message
nseindia_nsefo_orderentry_nnftrimmed_v9_51.order_confirmation_trimmed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Log Time: LONG
  index, log_time = nseindia_nsefo_orderentry_nnftrimmed_v9_51.log_time.dissect(buffer, index, packet, parent)

  -- User Id: LONG
  index, user_id = nseindia_nsefo_orderentry_nnftrimmed_v9_51.user_id.dissect(buffer, index, packet, parent)

  -- Error Code: SHORT
  index, error_code = nseindia_nsefo_orderentry_nnftrimmed_v9_51.error_code.dissect(buffer, index, packet, parent)

  -- Timestamp 1 Long Long: LONG LONG
  index, timestamp_1_long_long = nseindia_nsefo_orderentry_nnftrimmed_v9_51.timestamp_1_long_long.dissect(buffer, index, packet, parent)

  -- Timestamp 2 Char: CHAR
  index, timestamp_2_char = nseindia_nsefo_orderentry_nnftrimmed_v9_51.timestamp_2_char.dissect(buffer, index, packet, parent)

  -- Modified Cancelled By: CHAR
  index, modified_cancelled_by = nseindia_nsefo_orderentry_nnftrimmed_v9_51.modified_cancelled_by.dissect(buffer, index, packet, parent)

  -- Reason Code: SHORT
  index, reason_code = nseindia_nsefo_orderentry_nnftrimmed_v9_51.reason_code.dissect(buffer, index, packet, parent)

  -- Token No: LONG
  index, token_no = nseindia_nsefo_orderentry_nnftrimmed_v9_51.token_no.dissect(buffer, index, packet, parent)

  -- Contract Desc Tr: Struct of 5 fields
  index, contract_desc_tr = nseindia_nsefo_orderentry_nnftrimmed_v9_51.contract_desc_tr.dissect(buffer, index, packet, parent)

  -- Closeout Flag: CHAR
  index, closeout_flag = nseindia_nsefo_orderentry_nnftrimmed_v9_51.closeout_flag.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_1.size
  end

  -- Order Number: DOUBLE
  index, order_number = nseindia_nsefo_orderentry_nnftrimmed_v9_51.order_number.dissect(buffer, index, packet, parent)

  -- Account Number: CHAR
  index, account_number = nseindia_nsefo_orderentry_nnftrimmed_v9_51.account_number.dissect(buffer, index, packet, parent)

  -- Book Type: SHORT
  index, book_type = nseindia_nsefo_orderentry_nnftrimmed_v9_51.book_type.dissect(buffer, index, packet, parent)

  -- Buy Sell Indicator: SHORT
  index, buy_sell_indicator = nseindia_nsefo_orderentry_nnftrimmed_v9_51.buy_sell_indicator.dissect(buffer, index, packet, parent)

  -- Disclosed Volume: LONG
  index, disclosed_volume = nseindia_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume.dissect(buffer, index, packet, parent)

  -- Disclosed Volume Remaining: LONG
  index, disclosed_volume_remaining = nseindia_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume_remaining.dissect(buffer, index, packet, parent)

  -- Total Volume Remaining: LONG
  index, total_volume_remaining = nseindia_nsefo_orderentry_nnftrimmed_v9_51.total_volume_remaining.dissect(buffer, index, packet, parent)

  -- Volume: LONG
  index, volume = nseindia_nsefo_orderentry_nnftrimmed_v9_51.volume.dissect(buffer, index, packet, parent)

  -- Volume Filled Today: LONG
  index, volume_filled_today = nseindia_nsefo_orderentry_nnftrimmed_v9_51.volume_filled_today.dissect(buffer, index, packet, parent)

  -- Price: LONG
  index, price = nseindia_nsefo_orderentry_nnftrimmed_v9_51.price.dissect(buffer, index, packet, parent)

  -- Good Till Date: Runtime Type with 2 branches
  index = nseindia_nsefo_orderentry_nnftrimmed_v9_51.good_till_date.dissect(buffer, index, packet, parent)

  -- Entry Date Time: LONG
  index, entry_date_time = nseindia_nsefo_orderentry_nnftrimmed_v9_51.entry_date_time.dissect(buffer, index, packet, parent)

  -- Last Modified: LONG
  index, last_modified = nseindia_nsefo_orderentry_nnftrimmed_v9_51.last_modified.dissect(buffer, index, packet, parent)

  -- St Order Flags: Struct of 15 fields
  index, st_order_flags = nseindia_nsefo_orderentry_nnftrimmed_v9_51.st_order_flags.dissect(buffer, index, packet, parent)

  -- Branch Id: SHORT
  index, branch_id = nseindia_nsefo_orderentry_nnftrimmed_v9_51.branch_id.dissect(buffer, index, packet, parent)

  -- Trader Id: LONG
  index, trader_id = nseindia_nsefo_orderentry_nnftrimmed_v9_51.trader_id.dissect(buffer, index, packet, parent)

  -- Broker Id: CHAR
  index, broker_id = nseindia_nsefo_orderentry_nnftrimmed_v9_51.broker_id.dissect(buffer, index, packet, parent)

  -- Open Close: CHAR
  index, open_close = nseindia_nsefo_orderentry_nnftrimmed_v9_51.open_close.dissect(buffer, index, packet, parent)

  -- Settlor: CHAR
  index, settlor = nseindia_nsefo_orderentry_nnftrimmed_v9_51.settlor.dissect(buffer, index, packet, parent)

  -- Pro Client Indicator: SHORT
  index, pro_client_indicator = nseindia_nsefo_orderentry_nnftrimmed_v9_51.pro_client_indicator.dissect(buffer, index, packet, parent)

  -- Additional Order Flags: Struct of 5 fields
  index, additional_order_flags = nseindia_nsefo_orderentry_nnftrimmed_v9_51.additional_order_flags.dissect(buffer, index, packet, parent)

  -- Second Reserved 1: CHAR
  if show.padding then
    index, second_reserved_1 = nseindia_nsefo_orderentry_nnftrimmed_v9_51.second_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsefo_orderentry_nnftrimmed_v9_51.second_reserved_1.size
  end

  -- Filler: LONG
  if show.padding then
    index, filler = nseindia_nsefo_orderentry_nnftrimmed_v9_51.filler.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsefo_orderentry_nnftrimmed_v9_51.filler.size
  end

  -- Nnf Field: DOUBLE
  index, nnf_field = nseindia_nsefo_orderentry_nnftrimmed_v9_51.nnf_field.dissect(buffer, index, packet, parent)

  -- Time Stamp: LONG LONG
  index, time_stamp = nseindia_nsefo_orderentry_nnftrimmed_v9_51.time_stamp.dissect(buffer, index, packet, parent)

  -- Pan: CHAR
  index, pan = nseindia_nsefo_orderentry_nnftrimmed_v9_51.pan.dissect(buffer, index, packet, parent)

  -- Algo Id: LONG
  index, algo_id = nseindia_nsefo_orderentry_nnftrimmed_v9_51.algo_id.dissect(buffer, index, packet, parent)

  -- Reserved 2: SHORT
  if show.padding then
    index, reserved_2 = nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_2.size
  end

  -- Last Activity Reference: LONG LONG
  index, last_activity_reference = nseindia_nsefo_orderentry_nnftrimmed_v9_51.last_activity_reference.dissect(buffer, index, packet, parent)

  -- Reserved 52: CHAR
  if show.padding then
    index, reserved_52 = nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_52.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_52.size
  end

  return index
end

-- Dissect: Order Confirmation Trimmed Message
nseindia_nsefo_orderentry_nnftrimmed_v9_51.order_confirmation_trimmed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.order_confirmation_trimmed_message, buffer(offset, 0))
    local index = nseindia_nsefo_orderentry_nnftrimmed_v9_51.order_confirmation_trimmed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.order_confirmation_trimmed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_orderentry_nnftrimmed_v9_51.order_confirmation_trimmed_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Modify Cancel Trimmed Message: Trimmed order modification and cancellation requests and
-- their immediate acknowledgement requests

nseindia_nsefo_orderentry_nnftrimmed_v9_51.order_modify_cancel_trimmed_message = {}

-- Size: Order Modify Cancel Trimmed Message
nseindia_nsefo_orderentry_nnftrimmed_v9_51.order_modify_cancel_trimmed_message.size =
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.user_id.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.modified_cancelled_by.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_1.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.token_no.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.contract_desc_tr.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.order_number.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.account_number.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.book_type.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.buy_sell_indicator.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume_remaining.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.total_volume_remaining.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.volume.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.volume_filled_today.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.price.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.good_till_date.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.entry_date_time.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.last_modified.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.st_order_flags.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.branch_id.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.trader_id.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.broker_id.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.open_close.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.settlor.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.pro_client_indicator.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.additional_order_flags.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.second_reserved_1.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.filler.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.nnf_field.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.pan.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.algo_id.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_2.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.last_activity_reference.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_24.size

-- Display: Order Modify Cancel Trimmed Message
nseindia_nsefo_orderentry_nnftrimmed_v9_51.order_modify_cancel_trimmed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Modify Cancel Trimmed Message
nseindia_nsefo_orderentry_nnftrimmed_v9_51.order_modify_cancel_trimmed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: LONG
  index, user_id = nseindia_nsefo_orderentry_nnftrimmed_v9_51.user_id.dissect(buffer, index, packet, parent)

  -- Modified Cancelled By: CHAR
  index, modified_cancelled_by = nseindia_nsefo_orderentry_nnftrimmed_v9_51.modified_cancelled_by.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_1.size
  end

  -- Token No: LONG
  index, token_no = nseindia_nsefo_orderentry_nnftrimmed_v9_51.token_no.dissect(buffer, index, packet, parent)

  -- Contract Desc Tr: Struct of 5 fields
  index, contract_desc_tr = nseindia_nsefo_orderentry_nnftrimmed_v9_51.contract_desc_tr.dissect(buffer, index, packet, parent)

  -- Order Number: DOUBLE
  index, order_number = nseindia_nsefo_orderentry_nnftrimmed_v9_51.order_number.dissect(buffer, index, packet, parent)

  -- Account Number: CHAR
  index, account_number = nseindia_nsefo_orderentry_nnftrimmed_v9_51.account_number.dissect(buffer, index, packet, parent)

  -- Book Type: SHORT
  index, book_type = nseindia_nsefo_orderentry_nnftrimmed_v9_51.book_type.dissect(buffer, index, packet, parent)

  -- Buy Sell Indicator: SHORT
  index, buy_sell_indicator = nseindia_nsefo_orderentry_nnftrimmed_v9_51.buy_sell_indicator.dissect(buffer, index, packet, parent)

  -- Disclosed Volume: LONG
  index, disclosed_volume = nseindia_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume.dissect(buffer, index, packet, parent)

  -- Disclosed Volume Remaining: LONG
  index, disclosed_volume_remaining = nseindia_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume_remaining.dissect(buffer, index, packet, parent)

  -- Total Volume Remaining: LONG
  index, total_volume_remaining = nseindia_nsefo_orderentry_nnftrimmed_v9_51.total_volume_remaining.dissect(buffer, index, packet, parent)

  -- Volume: LONG
  index, volume = nseindia_nsefo_orderentry_nnftrimmed_v9_51.volume.dissect(buffer, index, packet, parent)

  -- Volume Filled Today: LONG
  index, volume_filled_today = nseindia_nsefo_orderentry_nnftrimmed_v9_51.volume_filled_today.dissect(buffer, index, packet, parent)

  -- Price: LONG
  index, price = nseindia_nsefo_orderentry_nnftrimmed_v9_51.price.dissect(buffer, index, packet, parent)

  -- Good Till Date: Runtime Type with 2 branches
  index = nseindia_nsefo_orderentry_nnftrimmed_v9_51.good_till_date.dissect(buffer, index, packet, parent)

  -- Entry Date Time: LONG
  index, entry_date_time = nseindia_nsefo_orderentry_nnftrimmed_v9_51.entry_date_time.dissect(buffer, index, packet, parent)

  -- Last Modified: LONG
  index, last_modified = nseindia_nsefo_orderentry_nnftrimmed_v9_51.last_modified.dissect(buffer, index, packet, parent)

  -- St Order Flags: Struct of 15 fields
  index, st_order_flags = nseindia_nsefo_orderentry_nnftrimmed_v9_51.st_order_flags.dissect(buffer, index, packet, parent)

  -- Branch Id: SHORT
  index, branch_id = nseindia_nsefo_orderentry_nnftrimmed_v9_51.branch_id.dissect(buffer, index, packet, parent)

  -- Trader Id: LONG
  index, trader_id = nseindia_nsefo_orderentry_nnftrimmed_v9_51.trader_id.dissect(buffer, index, packet, parent)

  -- Broker Id: CHAR
  index, broker_id = nseindia_nsefo_orderentry_nnftrimmed_v9_51.broker_id.dissect(buffer, index, packet, parent)

  -- Open Close: CHAR
  index, open_close = nseindia_nsefo_orderentry_nnftrimmed_v9_51.open_close.dissect(buffer, index, packet, parent)

  -- Settlor: CHAR
  index, settlor = nseindia_nsefo_orderentry_nnftrimmed_v9_51.settlor.dissect(buffer, index, packet, parent)

  -- Pro Client Indicator: SHORT
  index, pro_client_indicator = nseindia_nsefo_orderentry_nnftrimmed_v9_51.pro_client_indicator.dissect(buffer, index, packet, parent)

  -- Additional Order Flags: Struct of 5 fields
  index, additional_order_flags = nseindia_nsefo_orderentry_nnftrimmed_v9_51.additional_order_flags.dissect(buffer, index, packet, parent)

  -- Second Reserved 1: CHAR
  if show.padding then
    index, second_reserved_1 = nseindia_nsefo_orderentry_nnftrimmed_v9_51.second_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsefo_orderentry_nnftrimmed_v9_51.second_reserved_1.size
  end

  -- Filler: LONG
  if show.padding then
    index, filler = nseindia_nsefo_orderentry_nnftrimmed_v9_51.filler.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsefo_orderentry_nnftrimmed_v9_51.filler.size
  end

  -- Nnf Field: DOUBLE
  index, nnf_field = nseindia_nsefo_orderentry_nnftrimmed_v9_51.nnf_field.dissect(buffer, index, packet, parent)

  -- Pan: CHAR
  index, pan = nseindia_nsefo_orderentry_nnftrimmed_v9_51.pan.dissect(buffer, index, packet, parent)

  -- Algo Id: LONG
  index, algo_id = nseindia_nsefo_orderentry_nnftrimmed_v9_51.algo_id.dissect(buffer, index, packet, parent)

  -- Reserved 2: SHORT
  if show.padding then
    index, reserved_2 = nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_2.size
  end

  -- Last Activity Reference: LONG LONG
  index, last_activity_reference = nseindia_nsefo_orderentry_nnftrimmed_v9_51.last_activity_reference.dissect(buffer, index, packet, parent)

  -- Reserved 24: CHAR
  if show.padding then
    index, reserved_24 = nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_24.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_24.size
  end

  return index
end

-- Dissect: Order Modify Cancel Trimmed Message
nseindia_nsefo_orderentry_nnftrimmed_v9_51.order_modify_cancel_trimmed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.order_modify_cancel_trimmed_message, buffer(offset, 0))
    local index = nseindia_nsefo_orderentry_nnftrimmed_v9_51.order_modify_cancel_trimmed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.order_modify_cancel_trimmed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_orderentry_nnftrimmed_v9_51.order_modify_cancel_trimmed_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Board Lot In Trimmed Message: Trimmed order entry request, and the same structure sent as an
-- immediate acknowledgement request

nseindia_nsefo_orderentry_nnftrimmed_v9_51.board_lot_in_trimmed_message = {}

-- Size: Board Lot In Trimmed Message
nseindia_nsefo_orderentry_nnftrimmed_v9_51.board_lot_in_trimmed_message.size =
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.user_id.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.reason_code.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.token_no.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.contract_desc_tr.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.account_number.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.book_type.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.buy_sell_indicator.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.volume.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.price.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.good_till_date.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.st_order_flags.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.branch_id.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.trader_id.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.broker_id.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.open_close.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.settlor.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.pro_client_indicator.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.additional_order_flags.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_1.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.filler.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.nnf_field.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.pan.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.algo_id.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_2.size + 
  nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_32.size

-- Display: Board Lot In Trimmed Message
nseindia_nsefo_orderentry_nnftrimmed_v9_51.board_lot_in_trimmed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Board Lot In Trimmed Message
nseindia_nsefo_orderentry_nnftrimmed_v9_51.board_lot_in_trimmed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: LONG
  index, user_id = nseindia_nsefo_orderentry_nnftrimmed_v9_51.user_id.dissect(buffer, index, packet, parent)

  -- Reason Code: SHORT
  index, reason_code = nseindia_nsefo_orderentry_nnftrimmed_v9_51.reason_code.dissect(buffer, index, packet, parent)

  -- Token No: LONG
  index, token_no = nseindia_nsefo_orderentry_nnftrimmed_v9_51.token_no.dissect(buffer, index, packet, parent)

  -- Contract Desc Tr: Struct of 5 fields
  index, contract_desc_tr = nseindia_nsefo_orderentry_nnftrimmed_v9_51.contract_desc_tr.dissect(buffer, index, packet, parent)

  -- Account Number: CHAR
  index, account_number = nseindia_nsefo_orderentry_nnftrimmed_v9_51.account_number.dissect(buffer, index, packet, parent)

  -- Book Type: SHORT
  index, book_type = nseindia_nsefo_orderentry_nnftrimmed_v9_51.book_type.dissect(buffer, index, packet, parent)

  -- Buy Sell Indicator: SHORT
  index, buy_sell_indicator = nseindia_nsefo_orderentry_nnftrimmed_v9_51.buy_sell_indicator.dissect(buffer, index, packet, parent)

  -- Disclosed Volume: LONG
  index, disclosed_volume = nseindia_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume.dissect(buffer, index, packet, parent)

  -- Volume: LONG
  index, volume = nseindia_nsefo_orderentry_nnftrimmed_v9_51.volume.dissect(buffer, index, packet, parent)

  -- Price: LONG
  index, price = nseindia_nsefo_orderentry_nnftrimmed_v9_51.price.dissect(buffer, index, packet, parent)

  -- Good Till Date: Runtime Type with 2 branches
  index = nseindia_nsefo_orderentry_nnftrimmed_v9_51.good_till_date.dissect(buffer, index, packet, parent)

  -- St Order Flags: Struct of 15 fields
  index, st_order_flags = nseindia_nsefo_orderentry_nnftrimmed_v9_51.st_order_flags.dissect(buffer, index, packet, parent)

  -- Branch Id: SHORT
  index, branch_id = nseindia_nsefo_orderentry_nnftrimmed_v9_51.branch_id.dissect(buffer, index, packet, parent)

  -- Trader Id: LONG
  index, trader_id = nseindia_nsefo_orderentry_nnftrimmed_v9_51.trader_id.dissect(buffer, index, packet, parent)

  -- Broker Id: CHAR
  index, broker_id = nseindia_nsefo_orderentry_nnftrimmed_v9_51.broker_id.dissect(buffer, index, packet, parent)

  -- Open Close: CHAR
  index, open_close = nseindia_nsefo_orderentry_nnftrimmed_v9_51.open_close.dissect(buffer, index, packet, parent)

  -- Settlor: CHAR
  index, settlor = nseindia_nsefo_orderentry_nnftrimmed_v9_51.settlor.dissect(buffer, index, packet, parent)

  -- Pro Client Indicator: SHORT
  index, pro_client_indicator = nseindia_nsefo_orderentry_nnftrimmed_v9_51.pro_client_indicator.dissect(buffer, index, packet, parent)

  -- Additional Order Flags: Struct of 5 fields
  index, additional_order_flags = nseindia_nsefo_orderentry_nnftrimmed_v9_51.additional_order_flags.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_1.size
  end

  -- Filler: LONG
  if show.padding then
    index, filler = nseindia_nsefo_orderentry_nnftrimmed_v9_51.filler.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsefo_orderentry_nnftrimmed_v9_51.filler.size
  end

  -- Nnf Field: DOUBLE
  index, nnf_field = nseindia_nsefo_orderentry_nnftrimmed_v9_51.nnf_field.dissect(buffer, index, packet, parent)

  -- Pan: CHAR
  index, pan = nseindia_nsefo_orderentry_nnftrimmed_v9_51.pan.dissect(buffer, index, packet, parent)

  -- Algo Id: LONG
  index, algo_id = nseindia_nsefo_orderentry_nnftrimmed_v9_51.algo_id.dissect(buffer, index, packet, parent)

  -- Reserved 2: SHORT
  if show.padding then
    index, reserved_2 = nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_2.size
  end

  -- Reserved 32: CHAR
  if show.padding then
    index, reserved_32 = nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_32.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsefo_orderentry_nnftrimmed_v9_51.reserved_32.size
  end

  return index
end

-- Dissect: Board Lot In Trimmed Message
nseindia_nsefo_orderentry_nnftrimmed_v9_51.board_lot_in_trimmed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.board_lot_in_trimmed_message, buffer(offset, 0))
    local index = nseindia_nsefo_orderentry_nnftrimmed_v9_51.board_lot_in_trimmed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.board_lot_in_trimmed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_orderentry_nnftrimmed_v9_51.board_lot_in_trimmed_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Message Payload: Branch

nseindia_nsefo_orderentry_nnftrimmed_v9_51.message_payload = {}

-- Dispatch: Message Payload
nseindia_nsefo_orderentry_nnftrimmed_v9_51.message_payload.dispatch = {
  [20000] = nseindia_nsefo_orderentry_nnftrimmed_v9_51.board_lot_in_trimmed_message.dissect,
  [20400] = nseindia_nsefo_orderentry_nnftrimmed_v9_51.board_lot_in_trimmed_message.dissect,
  [20040] = nseindia_nsefo_orderentry_nnftrimmed_v9_51.order_modify_cancel_trimmed_message.dissect,
  [20060] = nseindia_nsefo_orderentry_nnftrimmed_v9_51.order_modify_cancel_trimmed_message.dissect,
  [20070] = nseindia_nsefo_orderentry_nnftrimmed_v9_51.order_modify_cancel_trimmed_message.dissect,
  [20402] = nseindia_nsefo_orderentry_nnftrimmed_v9_51.order_modify_cancel_trimmed_message.dissect,
  [20404] = nseindia_nsefo_orderentry_nnftrimmed_v9_51.order_modify_cancel_trimmed_message.dissect,
  [20073] = nseindia_nsefo_orderentry_nnftrimmed_v9_51.order_confirmation_trimmed_message.dissect,
  [20074] = nseindia_nsefo_orderentry_nnftrimmed_v9_51.order_confirmation_trimmed_message.dissect,
  [20075] = nseindia_nsefo_orderentry_nnftrimmed_v9_51.order_confirmation_trimmed_message.dissect,
  [20222] = nseindia_nsefo_orderentry_nnftrimmed_v9_51.trade_confirmation_trimmed_message.dissect,
  [20401] = nseindia_nsefo_orderentry_nnftrimmed_v9_51.quick_acknowledgement_message.dissect,
  [20403] = nseindia_nsefo_orderentry_nnftrimmed_v9_51.quick_acknowledgement_message.dissect,
  [20405] = nseindia_nsefo_orderentry_nnftrimmed_v9_51.quick_acknowledgement_message.dissect,
  [20407] = nseindia_nsefo_orderentry_nnftrimmed_v9_51.quick_acknowledgement_message.dissect,
  [20409] = nseindia_nsefo_orderentry_nnftrimmed_v9_51.quick_acknowledgement_message.dissect,
  [20411] = nseindia_nsefo_orderentry_nnftrimmed_v9_51.quick_acknowledgement_message.dissect,
  [20413] = nseindia_nsefo_orderentry_nnftrimmed_v9_51.quick_acknowledgement_message.dissect,
  [20415] = nseindia_nsefo_orderentry_nnftrimmed_v9_51.quick_acknowledgement_message.dissect,
  [20417] = nseindia_nsefo_orderentry_nnftrimmed_v9_51.quick_acknowledgement_message.dissect,
}

-- Dissect: Message Payload
nseindia_nsefo_orderentry_nnftrimmed_v9_51.message_payload.dissect = function(buffer, offset, packet, parent, transaction_code)
  local dissect = nseindia_nsefo_orderentry_nnftrimmed_v9_51.message_payload.dispatch[transaction_code]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Message: Nnf trimmed message

nseindia_nsefo_orderentry_nnftrimmed_v9_51.message = {}

-- Display: Message
nseindia_nsefo_orderentry_nnftrimmed_v9_51.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
nseindia_nsefo_orderentry_nnftrimmed_v9_51.message.fields = function(buffer, offset, packet, parent, size_of_message)
  local index = offset

  -- Transaction Code: SHORT
  index, transaction_code = nseindia_nsefo_orderentry_nnftrimmed_v9_51.transaction_code.dissect(buffer, index, packet, parent)

  -- Message Payload: Runtime Type with 5 branches
  index = nseindia_nsefo_orderentry_nnftrimmed_v9_51.message_payload.dissect(buffer, index, packet, parent, transaction_code)

  return index
end

-- Dissect: Message
nseindia_nsefo_orderentry_nnftrimmed_v9_51.message.dissect = function(buffer, offset, packet, parent, size_of_message)
  local index = offset + size_of_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.fields.message, buffer(offset, 0))
    local decoded, failure = pcall(nseindia_nsefo_orderentry_nnftrimmed_v9_51.message.fields, bounded, offset, packet, parent, size_of_message)
    if not decoded then
      undecoded(failure, parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end
    tree.set_len(parent, size_of_message)
    local display = nseindia_nsefo_orderentry_nnftrimmed_v9_51.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nseindia_nsefo_orderentry_nnftrimmed_v9_51.message.fields, bounded, offset, packet, parent, size_of_message)
    if not decoded then
      undecoded(failure, parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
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
  local sizes = { [20000] = 151, [20400] = 151, [20040] = 179, [20060] = 179, [20070] = 179, [20402] = 179, [20404] = 179, [20073] = 233, [20074] = 233, [20075] = 233, [20222] = 223, [20401] = 22, [20403] = 22, [20405] = 22, [20407] = 22, [20409] = 22, [20411] = 22, [20413] = 22, [20415] = 22, [20417] = 22 }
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

nseindia_nsefo_orderentry_nnftrimmed_v9_51.packet = {}

-- Verify required size of Tcp packet
nseindia_nsefo_orderentry_nnftrimmed_v9_51.packet.requiredsize = function(buffer)
  return buffer:len() >= nseindia_nsefo_orderentry_nnftrimmed_v9_51.transaction_code.size
end

-- Dissect Packet
nseindia_nsefo_orderentry_nnftrimmed_v9_51.packet.dissect = function(buffer, packet, parent)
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
      index = nseindia_nsefo_orderentry_nnftrimmed_v9_51.message.dissect(frame, index, packet, parent, size_of_message)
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
function omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.init()
end

-- Dissector for NseIndia NseFo OrderEntry NnfTrimmed 9.51
function omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51, buffer(), omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.description, "("..buffer:len().." Bytes)")
  return nseindia_nsefo_orderentry_nnftrimmed_v9_51.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
nseindia_nsefo_orderentry_nnftrimmed_v9_51.packet.fingerprint = function(buffer)
  if buffer:len() < 2 then
    return false
  end

  local transaction_code = buffer(0, 2):int()

  -- Board Lot In Trimmed Message
  if transaction_code == 20000 then
    return true
  end

  -- Board Lot In Trimmed Message
  if transaction_code == 20400 then
    return true
  end

  -- Order Modify Cancel Trimmed Message
  if transaction_code == 20040 then
    return true
  end

  -- Order Modify Cancel Trimmed Message
  if transaction_code == 20060 then
    return true
  end

  -- Order Modify Cancel Trimmed Message
  if transaction_code == 20070 then
    return true
  end

  -- Order Modify Cancel Trimmed Message
  if transaction_code == 20402 then
    return true
  end

  -- Order Modify Cancel Trimmed Message
  if transaction_code == 20404 then
    return true
  end

  -- Order Confirmation Trimmed Message
  if transaction_code == 20073 then
    return true
  end

  -- Order Confirmation Trimmed Message
  if transaction_code == 20074 then
    return true
  end

  -- Order Confirmation Trimmed Message
  if transaction_code == 20075 then
    return true
  end

  -- Trade Confirmation Trimmed Message
  if transaction_code == 20222 then
    return true
  end

  -- Quick Acknowledgement Message
  if transaction_code == 20401 then
    return true
  end

  -- Quick Acknowledgement Message
  if transaction_code == 20403 then
    return true
  end

  -- Quick Acknowledgement Message
  if transaction_code == 20405 then
    return true
  end

  -- Quick Acknowledgement Message
  if transaction_code == 20407 then
    return true
  end

  -- Quick Acknowledgement Message
  if transaction_code == 20409 then
    return true
  end

  -- Quick Acknowledgement Message
  if transaction_code == 20411 then
    return true
  end

  -- Quick Acknowledgement Message
  if transaction_code == 20413 then
    return true
  end

  -- Quick Acknowledgement Message
  if transaction_code == 20415 then
    return true
  end

  -- Quick Acknowledgement Message
  if transaction_code == 20417 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for NseIndia NseFo OrderEntry NnfTrimmed 9.51 (Tcp)
local function omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51_tcp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nseindia_nsefo_orderentry_nnftrimmed_v9_51.packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp packet message dispatch
  if not nseindia_nsefo_orderentry_nnftrimmed_v9_51.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51
  omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for NseIndia NseFo OrderEntry NnfTrimmed 9.51
omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51:register_heuristic("tcp", omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51_tcp_heuristic)

-- Register NseIndia NseFo OrderEntry NnfTrimmed 9.51 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_nseindia_nsefo_orderentry_nnftrimmed_v9_51)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: National Stock Exchange of India Ltd
--   Version: 9.51
--   Date: Wednesday, November 4, 2026
--   Specification: TP_FO_Trimmed_NNF_PROTOCOL_9.51_20261104171914.pdf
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
