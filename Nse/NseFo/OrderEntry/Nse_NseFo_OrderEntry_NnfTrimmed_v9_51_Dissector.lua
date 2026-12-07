-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Nse NseFo OrderEntry NnfTrimmed 9.51 Protocol
local omi_nse_nsefo_orderentry_nnftrimmed_v9_51 = Proto("Omi.Nse.NseFo.OrderEntry.NnfTrimmed.v9.51", "Nse NseFo OrderEntry NnfTrimmed 9.51")

-- Protocol table
local nse_nsefo_orderentry_nnftrimmed_v9_51 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Nse NseFo OrderEntry NnfTrimmed 9.51 Fields
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.account_number = ProtoField.new("Account Number", "nse.nsefo.orderentry.nnftrimmed.v9.51.accountnumber", ftypes.STRING, nil, nil, nil, "Account number the order is for")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.activity_time_utc = ProtoField.new("Activity Time", "nse.nsefo.orderentry.nnftrimmed.v9.51.activitytime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the activity occurred")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.activity_time = ProtoField.new("Activity Time", "nse.nsefo.orderentry.nnftrimmed.v9.51.activitytime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the activity occurred")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.activity_type = ProtoField.new("Activity Type", "nse.nsefo.orderentry.nnftrimmed.v9.51.activitytype", ftypes.STRING, nil, nil, nil, "Type of activity being confirmed")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.additional_order_flags = ProtoField.new("Additional Order Flags", "nse.nsefo.orderentry.nnftrimmed.v9.51.additionalorderflags", ftypes.STRING, nil, nil, nil, "Further terms attached to the order")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.algo_id = ProtoField.new("Algo Id", "nse.nsefo.orderentry.nnftrimmed.v9.51.algoid", ftypes.INT32, nil, nil, nil, "Algorithm identifier")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.aon = ProtoField.new("Aon", "nse.nsefo.orderentry.nnftrimmed.v9.51.aon", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0100, "All or none order")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.ato = ProtoField.new("Ato", "nse.nsefo.orderentry.nnftrimmed.v9.51.ato", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x8000, "At the open order")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.boc = ProtoField.new("Boc", "nse.nsefo.orderentry.nnftrimmed.v9.51.boc", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Book or cancel order")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.book_type = ProtoField.new("Book Type", "nse.nsefo.orderentry.nnftrimmed.v9.51.booktype", ftypes.INT16, nil, nil, nil, "Book the order belongs to")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.branch_id = ProtoField.new("Branch Id", "nse.nsefo.orderentry.nnftrimmed.v9.51.branchid", ftypes.INT16, nil, nil, nil, "Branch Id of the trading member")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.broker_id = ProtoField.new("Broker Id", "nse.nsefo.orderentry.nnftrimmed.v9.51.brokerid", ftypes.STRING, nil, nil, nil, "Trading member Id")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.buy_sell_indicator = ProtoField.new("Buy Sell Indicator", "nse.nsefo.orderentry.nnftrimmed.v9.51.buysellindicator", ftypes.INT16, nil, nil, nil, "Whether the order is a buy or a sell")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.closeout_flag = ProtoField.new("Closeout Flag", "nse.nsefo.orderentry.nnftrimmed.v9.51.closeoutflag", ftypes.STRING, nil, nil, nil, "Whether the broker is in closeout status")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.col = ProtoField.new("Col", "nse.nsefo.orderentry.nnftrimmed.v9.51.col", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "Collateral order")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.contract_desc_tr = ProtoField.new("Contract Desc Tr", "nse.nsefo.orderentry.nnftrimmed.v9.51.contractdesctr", ftypes.STRING, nil, nil, nil, "CONTRACT_DESC_TR")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.day = ProtoField.new("Day", "nse.nsefo.orderentry.nnftrimmed.v9.51.day", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0800, "Day order")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.disclosed_volume = ProtoField.new("Disclosed Volume", "nse.nsefo.orderentry.nnftrimmed.v9.51.disclosedvolume", ftypes.INT32, nil, nil, nil, "Quantity disclosed to the market")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.disclosed_volume_remaining = ProtoField.new("Disclosed Volume Remaining", "nse.nsefo.orderentry.nnftrimmed.v9.51.disclosedvolumeremaining", ftypes.INT32, nil, nil, nil, "Disclosed quantity still outstanding")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.entry_date_time_utc = ProtoField.new("Entry Date Time", "nse.nsefo.orderentry.nnftrimmed.v9.51.entrydatetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the order entered the system")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.entry_date_time = ProtoField.new("Entry Date Time", "nse.nsefo.orderentry.nnftrimmed.v9.51.entrydatetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the order entered the system")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.error_code = ProtoField.new("Error Code", "nse.nsefo.orderentry.nnftrimmed.v9.51.errorcode", ftypes.INT16, nil, nil, nil, "Zero when the request succeeded")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.expiry_date_utc = ProtoField.new("Expiry Date", "nse.nsefo.orderentry.nnftrimmed.v9.51.expirydate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date the contract expires")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.expiry_date = ProtoField.new("Expiry Date", "nse.nsefo.orderentry.nnftrimmed.v9.51.expirydate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date the contract expires")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.fill_number = ProtoField.new("Fill Number", "nse.nsefo.orderentry.nnftrimmed.v9.51.fillnumber", ftypes.INT32, nil, nil, nil, "Number of the trade")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.fill_price = ProtoField.new("Fill Price", "nse.nsefo.orderentry.nnftrimmed.v9.51.fillprice", ftypes.DOUBLE, nil, nil, nil, "Price the trade occurred at")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.fill_quantity = ProtoField.new("Fill Quantity", "nse.nsefo.orderentry.nnftrimmed.v9.51.fillquantity", ftypes.INT32, nil, nil, nil, "Quantity traded")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.filler = ProtoField.new("Filler", "nse.nsefo.orderentry.nnftrimmed.v9.51.filler", ftypes.BYTES)
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.frozen = ProtoField.new("Frozen", "nse.nsefo.orderentry.nnftrimmed.v9.51.frozen", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0008, "Order has resulted in a freeze awaiting approval")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.good_till_date = ProtoField.new("Good Till Date", "nse.nsefo.orderentry.nnftrimmed.v9.51.goodtilldate", ftypes.INT32, nil, nil, nil, "Number of days a good till date order remains, from two to the maximum the market allows")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.gtc = ProtoField.new("Gtc", "nse.nsefo.orderentry.nnftrimmed.v9.51.gtc", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0400, "Good till cancelled order")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.instrument_name = ProtoField.new("Instrument Name", "nse.nsefo.orderentry.nnftrimmed.v9.51.instrumentname", ftypes.STRING, nil, nil, nil, "Instrument the contract belongs to")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.ioc = ProtoField.new("Ioc", "nse.nsefo.orderentry.nnftrimmed.v9.51.ioc", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0200, "Immediate or cancel order")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.last_activity_reference = ProtoField.new("Last Activity Reference", "nse.nsefo.orderentry.nnftrimmed.v9.51.lastactivityreference", ftypes.INT64, nil, nil, nil, "Reference of the last activity on the order")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.last_modified_utc = ProtoField.new("Last Modified", "nse.nsefo.orderentry.nnftrimmed.v9.51.lastmodified.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the order was last modified")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.last_modified = ProtoField.new("Last Modified", "nse.nsefo.orderentry.nnftrimmed.v9.51.lastmodified", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the order was last modified")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.log_time_utc = ProtoField.new("Log Time", "nse.nsefo.orderentry.nnftrimmed.v9.51.logtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the message was generated")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.log_time = ProtoField.new("Log Time", "nse.nsefo.orderentry.nnftrimmed.v9.51.logtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the message was generated")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.market = ProtoField.new("Market", "nse.nsefo.orderentry.nnftrimmed.v9.51.market", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x4000, "Market order")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.matched_ind = ProtoField.new("Matched Ind", "nse.nsefo.orderentry.nnftrimmed.v9.51.matchedind", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0040, "Order has been matched")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.message = ProtoField.new("Message", "nse.nsefo.orderentry.nnftrimmed.v9.51.message", ftypes.STRING, nil, nil, nil, "Nnf trimmed message")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.message_length = ProtoField.new("Message Length", "nse.nsefo.orderentry.nnftrimmed.v9.51.messagelength", ftypes.INT16, nil, nil, nil, "Length of this message")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.mf = ProtoField.new("Mf", "nse.nsefo.orderentry.nnftrimmed.v9.51.mf", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0080, "Minimum fill order")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.mit = ProtoField.new("Mit", "nse.nsefo.orderentry.nnftrimmed.v9.51.mit", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x1000, "Market if touched order")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.modified = ProtoField.new("Modified", "nse.nsefo.orderentry.nnftrimmed.v9.51.modified", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0010, "Order has been modified")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.modified_cancelled_by = ProtoField.new("Modified Cancelled By", "nse.nsefo.orderentry.nnftrimmed.v9.51.modifiedcancelledby", ftypes.STRING, nil, nil, nil, "Who modified or cancelled the order")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.nnf_field = ProtoField.new("Nnf Field", "nse.nsefo.orderentry.nnftrimmed.v9.51.nnffield", ftypes.DOUBLE, nil, nil, nil, "Non Neat front end identifier")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.open_close = ProtoField.new("Open Close", "nse.nsefo.orderentry.nnftrimmed.v9.51.openclose", ftypes.STRING, nil, nil, nil, "Whether the order opens or closes a position")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.option_type = ProtoField.new("Option Type", "nse.nsefo.orderentry.nnftrimmed.v9.51.optiontype", ftypes.STRING, nil, nil, nil, "Whether the option is a call or a put")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.order_number = ProtoField.new("Order Number", "nse.nsefo.orderentry.nnftrimmed.v9.51.ordernumber", ftypes.DOUBLE, nil, nil, nil, "Order number allotted by the trading system")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.order_pre_open = ProtoField.new("Order Pre Open", "nse.nsefo.orderentry.nnftrimmed.v9.51.orderpreopen", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0004, "Order belongs to the pre open session")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.original_volume = ProtoField.new("Original Volume", "nse.nsefo.orderentry.nnftrimmed.v9.51.originalvolume", ftypes.INT32, nil, nil, nil, "Original quantity of the order")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.pan = ProtoField.new("Pan", "nse.nsefo.orderentry.nnftrimmed.v9.51.pan", ftypes.STRING, nil, nil, nil, "Permanent account number")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.participant = ProtoField.new("Participant", "nse.nsefo.orderentry.nnftrimmed.v9.51.participant", ftypes.STRING, nil, nil, nil, "Participant the trade is for")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.price = ProtoField.new("Price", "nse.nsefo.orderentry.nnftrimmed.v9.51.price", ftypes.DOUBLE, nil, nil, nil, "Price of the order")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.pro_client_indicator = ProtoField.new("Pro Client Indicator", "nse.nsefo.orderentry.nnftrimmed.v9.51.proclientindicator", ftypes.INT16, nil, nil, nil, "Whether the order is proprietary or for a client")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.reason_code = ProtoField.new("Reason Code", "nse.nsefo.orderentry.nnftrimmed.v9.51.reasoncode", ftypes.INT16, nil, nil, nil, "Reason the request was rejected")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.reference = ProtoField.new("Reference", "nse.nsefo.orderentry.nnftrimmed.v9.51.reference", ftypes.INT32, nil, nil, nil, "Reference supplied with the request")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.remaining_volume = ProtoField.new("Remaining Volume", "nse.nsefo.orderentry.nnftrimmed.v9.51.remainingvolume", ftypes.INT32, nil, nil, nil, "Quantity still outstanding")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.reserved_1 = ProtoField.new("Reserved 1", "nse.nsefo.orderentry.nnftrimmed.v9.51.reserved1", ftypes.BYTES, nil, nil, nil, "Padding to the two byte alignment of the next field")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.reserved_12 = ProtoField.new("Reserved 12", "nse.nsefo.orderentry.nnftrimmed.v9.51.reserved12", ftypes.UINT16, nil, base.DEC, 0x0003, "Reserved")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.reserved_2 = ProtoField.new("Reserved 2", "nse.nsefo.orderentry.nnftrimmed.v9.51.reserved2", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.reserved_24 = ProtoField.new("Reserved 24", "nse.nsefo.orderentry.nnftrimmed.v9.51.reserved24", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.reserved_32 = ProtoField.new("Reserved 32", "nse.nsefo.orderentry.nnftrimmed.v9.51.reserved32", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.reserved_34 = ProtoField.new("Reserved 34", "nse.nsefo.orderentry.nnftrimmed.v9.51.reserved34", ftypes.UINT8, nil, base.DEC, 0x0C, "Reserved")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.reserved_52 = ProtoField.new("Reserved 52", "nse.nsefo.orderentry.nnftrimmed.v9.51.reserved52", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.reserved_68 = ProtoField.new("Reserved 68", "nse.nsefo.orderentry.nnftrimmed.v9.51.reserved68", ftypes.UINT8, nil, base.DEC, 0xE0, "Reserved")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.response_order_number = ProtoField.new("Response Order Number", "nse.nsefo.orderentry.nnftrimmed.v9.51.responseordernumber", ftypes.DOUBLE, nil, nil, nil, "Order number the confirmation relates to")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.second_reserved_1 = ProtoField.new("Second Reserved 1", "nse.nsefo.orderentry.nnftrimmed.v9.51.secondreserved1", ftypes.BYTES, nil, nil, nil, "Padding to the two byte alignment of the next field")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.settlor = ProtoField.new("Settlor", "nse.nsefo.orderentry.nnftrimmed.v9.51.settlor", ftypes.STRING, nil, nil, nil, "Settlor of the order")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.sl = ProtoField.new("Sl", "nse.nsefo.orderentry.nnftrimmed.v9.51.sl", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x2000, "Stop loss order")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.st_order_flags = ProtoField.new("St Order Flags", "nse.nsefo.orderentry.nnftrimmed.v9.51.storderflags", ftypes.STRING, nil, nil, nil, "Terms attached to the order")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.stpc = ProtoField.new("Stpc", "nse.nsefo.orderentry.nnftrimmed.v9.51.stpc", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10, "Self trade prevention check")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.strike_price = ProtoField.new("Strike Price", "nse.nsefo.orderentry.nnftrimmed.v9.51.strikeprice", ftypes.DOUBLE, nil, nil, nil, "Strike price of an option")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.symbol = ProtoField.new("Symbol", "nse.nsefo.orderentry.nnftrimmed.v9.51.symbol", ftypes.STRING, nil, nil, nil, "Symbol of the underlying")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.time_stamp_utc = ProtoField.new("Time Stamp", "nse.nsefo.orderentry.nnftrimmed.v9.51.timestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time stamped at the matching engine")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.time_stamp = ProtoField.new("Time Stamp", "nse.nsefo.orderentry.nnftrimmed.v9.51.timestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time stamped at the matching engine")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.timestamp_1_double = ProtoField.new("Timestamp 1 Double", "nse.nsefo.orderentry.nnftrimmed.v9.51.timestamp1double", ftypes.DOUBLE, nil, nil, nil, "Time the message arrived at the host")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.timestamp_1_long_long_utc = ProtoField.new("Timestamp 1 Long Long", "nse.nsefo.orderentry.nnftrimmed.v9.51.timestamp1longlong.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the message arrived at the host")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.timestamp_1_long_long = ProtoField.new("Timestamp 1 Long Long", "nse.nsefo.orderentry.nnftrimmed.v9.51.timestamp1longlong", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the message arrived at the host")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.timestamp_2_char = ProtoField.new("Timestamp 2 Char", "nse.nsefo.orderentry.nnftrimmed.v9.51.timestamp2char", ftypes.UINT8, nil, nil, nil, "Number of the machine the packet came from")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.timestamp_2_double = ProtoField.new("Timestamp 2 Double", "nse.nsefo.orderentry.nnftrimmed.v9.51.timestamp2double", ftypes.DOUBLE, nil, nil, nil, "Number of the machine the packet came from")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.token = ProtoField.new("Token", "nse.nsefo.orderentry.nnftrimmed.v9.51.token", ftypes.INT32, nil, nil, nil, "Token number of the contract")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.token_no = ProtoField.new("Token No", "nse.nsefo.orderentry.nnftrimmed.v9.51.tokenno", ftypes.INT32, nil, nil, nil, "Token number of the contract")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.total_volume_remaining = ProtoField.new("Total Volume Remaining", "nse.nsefo.orderentry.nnftrimmed.v9.51.totalvolumeremaining", ftypes.INT32, nil, nil, nil, "Total quantity still outstanding")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.trade_book_type = ProtoField.new("Trade Book Type", "nse.nsefo.orderentry.nnftrimmed.v9.51.tradebooktype", ftypes.STRING, nil, nil, nil, "Book the order belongs to")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.traded = ProtoField.new("Traded", "nse.nsefo.orderentry.nnftrimmed.v9.51.traded", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0020, "Order has traded at least partly")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.trader_id = ProtoField.new("Trader Id", "nse.nsefo.orderentry.nnftrimmed.v9.51.traderid", ftypes.INT32, nil, nil, nil, "User Id that entered the order")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.transaction_code = ProtoField.new("Transaction Code", "nse.nsefo.orderentry.nnftrimmed.v9.51.transactioncode", ftypes.INT16, nil, nil, nil, "Type of message, which also fixes its length")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.user_id = ProtoField.new("User Id", "nse.nsefo.orderentry.nnftrimmed.v9.51.userid", ftypes.INT32, nil, nil, nil, "Id of the user entering the order")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.volume = ProtoField.new("Volume", "nse.nsefo.orderentry.nnftrimmed.v9.51.volume", ftypes.INT32, nil, nil, nil, "Quantity of the order")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.volume_filled_today = ProtoField.new("Volume Filled Today", "nse.nsefo.orderentry.nnftrimmed.v9.51.volumefilledtoday", ftypes.INT32, nil, nil, nil, "Quantity traded today")

-- Nse NseFo OrderEntry NnfTrimmed 9.51 Framing
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.packet = ProtoField.new("Packet", "nse.nsefo.orderentry.nnftrimmed.v9.51.packet", ftypes.STRING, nil, nil, nil, "NnfTrimmed Tcp block of one or more messages")

-- Nse NseFo OrderEntry 9.51 Application Messages
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.board_lot_in_trimmed_message = ProtoField.new("Board Lot In Trimmed Message", "nse.nsefo.orderentry.nnftrimmed.v9.51.boardlotintrimmedmessage", ftypes.STRING, nil, nil, nil, "Trimmed order entry request, and the same structure sent as an immediate acknowledgement request")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.order_confirmation_trimmed_message = ProtoField.new("Order Confirmation Trimmed Message", "nse.nsefo.orderentry.nnftrimmed.v9.51.orderconfirmationtrimmedmessage", ftypes.STRING, nil, nil, nil, "Trimmed order, modification and cancellation confirmations")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.order_modify_cancel_trimmed_message = ProtoField.new("Order Modify Cancel Trimmed Message", "nse.nsefo.orderentry.nnftrimmed.v9.51.ordermodifycanceltrimmedmessage", ftypes.STRING, nil, nil, nil, "Trimmed order modification and cancellation requests and their immediate acknowledgement requests")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.quick_acknowledgement_message = ProtoField.new("Quick Acknowledgement Message", "nse.nsefo.orderentry.nnftrimmed.v9.51.quickacknowledgementmessage", ftypes.STRING, nil, nil, nil, "Immediate acknowledgement that an order related request reached the exchange")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.trade_confirmation_trimmed_message = ProtoField.new("Trade Confirmation Trimmed Message", "nse.nsefo.orderentry.nnftrimmed.v9.51.tradeconfirmationtrimmedmessage", ftypes.STRING, nil, nil, nil, "Trimmed trade confirmation")

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_nse_nsefo_orderentry_nnftrimmed_v9_51.experts.undecoded = ProtoExpert.new("nse.nsefo.orderentry.nnftrimmed.v9.51.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.experts.trailing_bytes = ProtoExpert.new("nse.nsefo.orderentry.nnftrimmed.v9.51.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)

-----------------------------------------------------------------------
-- Nse NseFo OrderEntry NnfTrimmed 9.51 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 },
  { 3, "DateTime Asia/Kolkata", 4 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
nse_nsefo_orderentry_nnftrimmed_v9_51.timestamp_format = 3

-- Offset of the source's zone from utc in seconds, as the reader states it
nse_nsefo_orderentry_nnftrimmed_v9_51.zone_offset = 0


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Nse NseFo OrderEntry NnfTrimmed 9.51 Element Dissection Options
show.structs = true
show.application_messages = true
show.padding = false

-- Register Nse NseFo OrderEntry NnfTrimmed 9.51 Show Options
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")

omi_nse_nsefo_orderentry_nnftrimmed_v9_51.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)
omi_nse_nsefo_orderentry_nnftrimmed_v9_51.prefs.zone_offset = Pref.string("Asia/Kolkata Utc Offset", "", "Offset of Asia/Kolkata from Utc, as +HH:MM. This protocol names that zone and not its offset: stated here, a time kept on its clock reads as an instant, and an instant reads on its clock")

-- Handle changed preferences
function omi_nse_nsefo_orderentry_nnftrimmed_v9_51.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_nse_nsefo_orderentry_nnftrimmed_v9_51.prefs.show_application_messages then
    show.application_messages = omi_nse_nsefo_orderentry_nnftrimmed_v9_51.prefs.show_application_messages
  end
  if show.padding ~= omi_nse_nsefo_orderentry_nnftrimmed_v9_51.prefs.show_padding then
    show.padding = omi_nse_nsefo_orderentry_nnftrimmed_v9_51.prefs.show_padding
  end
  if show.structs ~= omi_nse_nsefo_orderentry_nnftrimmed_v9_51.prefs.show_structs then
    show.structs = omi_nse_nsefo_orderentry_nnftrimmed_v9_51.prefs.show_structs
  end
  if nse_nsefo_orderentry_nnftrimmed_v9_51.timestamp_format ~= omi_nse_nsefo_orderentry_nnftrimmed_v9_51.prefs.timestamp_format then
    nse_nsefo_orderentry_nnftrimmed_v9_51.timestamp_format = omi_nse_nsefo_orderentry_nnftrimmed_v9_51.prefs.timestamp_format
  end
  local sign, hours, minutes = string.match(omi_nse_nsefo_orderentry_nnftrimmed_v9_51.prefs.zone_offset, "^%s*([+-]?)(%d%d?):?(%d?%d?)%s*$")

  nse_nsefo_orderentry_nnftrimmed_v9_51.zone_offset = 0

  if hours then
    nse_nsefo_orderentry_nnftrimmed_v9_51.zone_offset = tonumber(hours) * 3600 + (tonumber(minutes) or 0) * 60
  end

  if sign == "-" then
    nse_nsefo_orderentry_nnftrimmed_v9_51.zone_offset = -nse_nsefo_orderentry_nnftrimmed_v9_51.zone_offset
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
-- Nse NseFo OrderEntry NnfTrimmed 9.51 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Account Number: Account number the order is for

nse_nsefo_orderentry_nnftrimmed_v9_51.account_number = {}

-- Size: Account Number
nse_nsefo_orderentry_nnftrimmed_v9_51.account_number.size = 10

-- Display: Account Number
nse_nsefo_orderentry_nnftrimmed_v9_51.account_number.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Account Number: No Value"
  end

  return "Account Number: "..value
end

-- Dissect: Account Number
nse_nsefo_orderentry_nnftrimmed_v9_51.account_number.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.account_number.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnftrimmed_v9_51.account_number.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Account Number: No Value"
  end

  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.account_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Activity Time: Time the activity occurred

nse_nsefo_orderentry_nnftrimmed_v9_51.activity_time = {}

-- Size: Activity Time
nse_nsefo_orderentry_nnftrimmed_v9_51.activity_time.size = 4

-- Parse: Activity Time
nse_nsefo_orderentry_nnftrimmed_v9_51.activity_time.parse = TvbRange.int

-- Dissect: Activity Time
nse_nsefo_orderentry_nnftrimmed_v9_51.activity_time.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.activity_time.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnftrimmed_v9_51.activity_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.activity_time
  if nse_nsefo_orderentry_nnftrimmed_v9_51.timestamp_format == 3 then field = omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.activity_time_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nsefo_orderentry_nnftrimmed_v9_51.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Activity Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nse_nsefo_orderentry_nnftrimmed_v9_51.zone_offset, 0))

  return offset + length, value
end

-- ***********************************************************************
-- Activity Type: Type of activity being confirmed

nse_nsefo_orderentry_nnftrimmed_v9_51.activity_type = {}

-- Size: Activity Type
nse_nsefo_orderentry_nnftrimmed_v9_51.activity_type.size = 2

-- Display: Activity Type
nse_nsefo_orderentry_nnftrimmed_v9_51.activity_type.display = function(value)
  return "Activity Type: "..value
end

-- Dissect: Activity Type
nse_nsefo_orderentry_nnftrimmed_v9_51.activity_type.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.activity_type.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnftrimmed_v9_51.activity_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.activity_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Algo Id: Algorithm identifier

nse_nsefo_orderentry_nnftrimmed_v9_51.algo_id = {}

-- Size: Algo Id
nse_nsefo_orderentry_nnftrimmed_v9_51.algo_id.size = 4

-- Parse: Algo Id
nse_nsefo_orderentry_nnftrimmed_v9_51.algo_id.parse = TvbRange.int

-- Display: Algo Id
nse_nsefo_orderentry_nnftrimmed_v9_51.algo_id.display = function(value)
  return "Algo Id: "..value
end

-- Dissect: Algo Id
nse_nsefo_orderentry_nnftrimmed_v9_51.algo_id.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.algo_id.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnftrimmed_v9_51.algo_id.parse(range)
  local display = nse_nsefo_orderentry_nnftrimmed_v9_51.algo_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.algo_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Book Type: Book the order belongs to

nse_nsefo_orderentry_nnftrimmed_v9_51.book_type = {}

-- Size: Book Type
nse_nsefo_orderentry_nnftrimmed_v9_51.book_type.size = 2

-- Parse: Book Type
nse_nsefo_orderentry_nnftrimmed_v9_51.book_type.parse = TvbRange.int

-- Display: Book Type
nse_nsefo_orderentry_nnftrimmed_v9_51.book_type.display = function(value)
  return "Book Type: "..value
end

-- Dissect: Book Type
nse_nsefo_orderentry_nnftrimmed_v9_51.book_type.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.book_type.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnftrimmed_v9_51.book_type.parse(range)
  local display = nse_nsefo_orderentry_nnftrimmed_v9_51.book_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.book_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Branch Id: Branch Id of the trading member

nse_nsefo_orderentry_nnftrimmed_v9_51.branch_id = {}

-- Size: Branch Id
nse_nsefo_orderentry_nnftrimmed_v9_51.branch_id.size = 2

-- Parse: Branch Id
nse_nsefo_orderentry_nnftrimmed_v9_51.branch_id.parse = TvbRange.int

-- Display: Branch Id
nse_nsefo_orderentry_nnftrimmed_v9_51.branch_id.display = function(value)
  return "Branch Id: "..value
end

-- Dissect: Branch Id
nse_nsefo_orderentry_nnftrimmed_v9_51.branch_id.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.branch_id.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnftrimmed_v9_51.branch_id.parse(range)
  local display = nse_nsefo_orderentry_nnftrimmed_v9_51.branch_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.branch_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Broker Id: Trading member Id

nse_nsefo_orderentry_nnftrimmed_v9_51.broker_id = {}

-- Size: Broker Id
nse_nsefo_orderentry_nnftrimmed_v9_51.broker_id.size = 5

-- Display: Broker Id
nse_nsefo_orderentry_nnftrimmed_v9_51.broker_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Broker Id: No Value"
  end

  return "Broker Id: "..value
end

-- Dissect: Broker Id
nse_nsefo_orderentry_nnftrimmed_v9_51.broker_id.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.broker_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnftrimmed_v9_51.broker_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Broker Id: No Value"
  end

  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.broker_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Buy Sell Indicator: Whether the order is a buy or a sell

nse_nsefo_orderentry_nnftrimmed_v9_51.buy_sell_indicator = {}

-- Size: Buy Sell Indicator
nse_nsefo_orderentry_nnftrimmed_v9_51.buy_sell_indicator.size = 2

-- Parse: Buy Sell Indicator
nse_nsefo_orderentry_nnftrimmed_v9_51.buy_sell_indicator.parse = TvbRange.int

-- Display: Buy Sell Indicator
nse_nsefo_orderentry_nnftrimmed_v9_51.buy_sell_indicator.display = function(value)
  return "Buy Sell Indicator: "..value
end

-- Dissect: Buy Sell Indicator
nse_nsefo_orderentry_nnftrimmed_v9_51.buy_sell_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.buy_sell_indicator.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnftrimmed_v9_51.buy_sell_indicator.parse(range)
  local display = nse_nsefo_orderentry_nnftrimmed_v9_51.buy_sell_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.buy_sell_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Closeout Flag: Whether the broker is in closeout status

nse_nsefo_orderentry_nnftrimmed_v9_51.closeout_flag = {}

-- Size: Closeout Flag
nse_nsefo_orderentry_nnftrimmed_v9_51.closeout_flag.size = 1

-- Display: Closeout Flag
nse_nsefo_orderentry_nnftrimmed_v9_51.closeout_flag.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 or value == " " then
    return "Closeout Flag: No Value"
  end

  return "Closeout Flag: "..value
end

-- Dissect: Closeout Flag
nse_nsefo_orderentry_nnftrimmed_v9_51.closeout_flag.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.closeout_flag.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nse_nsefo_orderentry_nnftrimmed_v9_51.closeout_flag.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Closeout Flag: No Value"
  end

  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.closeout_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Disclosed Volume: Quantity disclosed to the market

nse_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume = {}

-- Size: Disclosed Volume
nse_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume.size = 4

-- Parse: Disclosed Volume
nse_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume.parse = TvbRange.int

-- Display: Disclosed Volume
nse_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume.display = function(value)
  return "Disclosed Volume: "..value
end

-- Dissect: Disclosed Volume
nse_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume.parse(range)
  local display = nse_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.disclosed_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Disclosed Volume Remaining: Disclosed quantity still outstanding

nse_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume_remaining = {}

-- Size: Disclosed Volume Remaining
nse_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume_remaining.size = 4

-- Parse: Disclosed Volume Remaining
nse_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume_remaining.parse = TvbRange.int

-- Display: Disclosed Volume Remaining
nse_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume_remaining.display = function(value)
  return "Disclosed Volume Remaining: "..value
end

-- Dissect: Disclosed Volume Remaining
nse_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume_remaining.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume_remaining.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume_remaining.parse(range)
  local display = nse_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume_remaining.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.disclosed_volume_remaining, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Entry Date Time: Time the order entered the system

nse_nsefo_orderentry_nnftrimmed_v9_51.entry_date_time = {}

-- Size: Entry Date Time
nse_nsefo_orderentry_nnftrimmed_v9_51.entry_date_time.size = 4

-- Parse: Entry Date Time
nse_nsefo_orderentry_nnftrimmed_v9_51.entry_date_time.parse = TvbRange.int

-- Dissect: Entry Date Time
nse_nsefo_orderentry_nnftrimmed_v9_51.entry_date_time.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.entry_date_time.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnftrimmed_v9_51.entry_date_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.entry_date_time
  if nse_nsefo_orderentry_nnftrimmed_v9_51.timestamp_format == 3 then field = omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.entry_date_time_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nsefo_orderentry_nnftrimmed_v9_51.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Entry Date Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nse_nsefo_orderentry_nnftrimmed_v9_51.zone_offset, 0))

  return offset + length, value
end

-- ***********************************************************************
-- Error Code: Zero when the request succeeded

nse_nsefo_orderentry_nnftrimmed_v9_51.error_code = {}

-- Size: Error Code
nse_nsefo_orderentry_nnftrimmed_v9_51.error_code.size = 2

-- Parse: Error Code
nse_nsefo_orderentry_nnftrimmed_v9_51.error_code.parse = TvbRange.int

-- Display: Error Code
nse_nsefo_orderentry_nnftrimmed_v9_51.error_code.display = function(value)
  return "Error Code: "..value
end

-- Dissect: Error Code
nse_nsefo_orderentry_nnftrimmed_v9_51.error_code.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.error_code.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnftrimmed_v9_51.error_code.parse(range)
  local display = nse_nsefo_orderentry_nnftrimmed_v9_51.error_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.error_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expiry Date: Date the contract expires

nse_nsefo_orderentry_nnftrimmed_v9_51.expiry_date = {}

-- Size: Expiry Date
nse_nsefo_orderentry_nnftrimmed_v9_51.expiry_date.size = 4

-- Parse: Expiry Date
nse_nsefo_orderentry_nnftrimmed_v9_51.expiry_date.parse = TvbRange.int

-- Dissect: Expiry Date
nse_nsefo_orderentry_nnftrimmed_v9_51.expiry_date.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.expiry_date.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnftrimmed_v9_51.expiry_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.expiry_date
  if nse_nsefo_orderentry_nnftrimmed_v9_51.timestamp_format == 3 then field = omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.expiry_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nsefo_orderentry_nnftrimmed_v9_51.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Expiry Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nse_nsefo_orderentry_nnftrimmed_v9_51.zone_offset, 0))

  return offset + length, value
end

-- ***********************************************************************
-- Fill Number: Number of the trade

nse_nsefo_orderentry_nnftrimmed_v9_51.fill_number = {}

-- Size: Fill Number
nse_nsefo_orderentry_nnftrimmed_v9_51.fill_number.size = 4

-- Parse: Fill Number
nse_nsefo_orderentry_nnftrimmed_v9_51.fill_number.parse = TvbRange.int

-- Display: Fill Number
nse_nsefo_orderentry_nnftrimmed_v9_51.fill_number.display = function(value)
  return "Fill Number: "..value
end

-- Dissect: Fill Number
nse_nsefo_orderentry_nnftrimmed_v9_51.fill_number.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.fill_number.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnftrimmed_v9_51.fill_number.parse(range)
  local display = nse_nsefo_orderentry_nnftrimmed_v9_51.fill_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.fill_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Fill Price: Price the trade occurred at

nse_nsefo_orderentry_nnftrimmed_v9_51.fill_price = {}

-- Size: Fill Price
nse_nsefo_orderentry_nnftrimmed_v9_51.fill_price.size = 4

-- Parse: Fill Price
nse_nsefo_orderentry_nnftrimmed_v9_51.fill_price.parse = TvbRange.int

-- Display: Fill Price
nse_nsefo_orderentry_nnftrimmed_v9_51.fill_price.display = function(value)
  return "Fill Price: "..value
end

-- Translate: Fill Price
nse_nsefo_orderentry_nnftrimmed_v9_51.fill_price.translate = function(raw)
  return raw/100
end

-- Dissect: Fill Price
nse_nsefo_orderentry_nnftrimmed_v9_51.fill_price.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.fill_price.size
  local range = buffer(offset, length)
  local raw = nse_nsefo_orderentry_nnftrimmed_v9_51.fill_price.parse(range)
  local value = nse_nsefo_orderentry_nnftrimmed_v9_51.fill_price.translate(raw)
  local display = nse_nsefo_orderentry_nnftrimmed_v9_51.fill_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.fill_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Fill Quantity: Quantity traded

nse_nsefo_orderentry_nnftrimmed_v9_51.fill_quantity = {}

-- Size: Fill Quantity
nse_nsefo_orderentry_nnftrimmed_v9_51.fill_quantity.size = 4

-- Parse: Fill Quantity
nse_nsefo_orderentry_nnftrimmed_v9_51.fill_quantity.parse = TvbRange.int

-- Display: Fill Quantity
nse_nsefo_orderentry_nnftrimmed_v9_51.fill_quantity.display = function(value)
  return "Fill Quantity: "..value
end

-- Dissect: Fill Quantity
nse_nsefo_orderentry_nnftrimmed_v9_51.fill_quantity.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.fill_quantity.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnftrimmed_v9_51.fill_quantity.parse(range)
  local display = nse_nsefo_orderentry_nnftrimmed_v9_51.fill_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.fill_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Filler

nse_nsefo_orderentry_nnftrimmed_v9_51.filler = {}

-- Size: Filler
nse_nsefo_orderentry_nnftrimmed_v9_51.filler.size = 4

-- Parse: Filler
nse_nsefo_orderentry_nnftrimmed_v9_51.filler.parse = TvbRange.bytes

-- Display: Filler
nse_nsefo_orderentry_nnftrimmed_v9_51.filler.display = function(value)
  return "Filler: "..value
end

-- Dissect: Filler
nse_nsefo_orderentry_nnftrimmed_v9_51.filler.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.filler.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnftrimmed_v9_51.filler.parse(range):tohex(false, " ")
  local display = nse_nsefo_orderentry_nnftrimmed_v9_51.filler.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.filler, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Good Till Date: Number of days a good till date order remains, from two to the maximum the market
-- allows

nse_nsefo_orderentry_nnftrimmed_v9_51.good_till_date = {}

-- Size: Good Till Date
nse_nsefo_orderentry_nnftrimmed_v9_51.good_till_date.size = 4

-- Parse: Good Till Date
nse_nsefo_orderentry_nnftrimmed_v9_51.good_till_date.parse = TvbRange.int

-- Display: Good Till Date
nse_nsefo_orderentry_nnftrimmed_v9_51.good_till_date.display = function(value)
  return "Good Till Date: "..value
end

-- Dissect: Good Till Date
nse_nsefo_orderentry_nnftrimmed_v9_51.good_till_date.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.good_till_date.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnftrimmed_v9_51.good_till_date.parse(range)
  local display = nse_nsefo_orderentry_nnftrimmed_v9_51.good_till_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.good_till_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Name: Instrument the contract belongs to

nse_nsefo_orderentry_nnftrimmed_v9_51.instrument_name = {}

-- Size: Instrument Name
nse_nsefo_orderentry_nnftrimmed_v9_51.instrument_name.size = 6

-- Display: Instrument Name
nse_nsefo_orderentry_nnftrimmed_v9_51.instrument_name.display = function(value)
  return "Instrument Name: "..value
end

-- Dissect: Instrument Name
nse_nsefo_orderentry_nnftrimmed_v9_51.instrument_name.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.instrument_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnftrimmed_v9_51.instrument_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.instrument_name, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Activity Reference: Reference of the last activity on the order

nse_nsefo_orderentry_nnftrimmed_v9_51.last_activity_reference = {}

-- Size: Last Activity Reference
nse_nsefo_orderentry_nnftrimmed_v9_51.last_activity_reference.size = 8

-- Parse: Last Activity Reference
nse_nsefo_orderentry_nnftrimmed_v9_51.last_activity_reference.parse = TvbRange.int64

-- Display: Last Activity Reference
nse_nsefo_orderentry_nnftrimmed_v9_51.last_activity_reference.display = function(value)
  return "Last Activity Reference: "..value
end

-- Dissect: Last Activity Reference
nse_nsefo_orderentry_nnftrimmed_v9_51.last_activity_reference.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.last_activity_reference.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnftrimmed_v9_51.last_activity_reference.parse(range)
  local display = nse_nsefo_orderentry_nnftrimmed_v9_51.last_activity_reference.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.last_activity_reference, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Modified: Time the order was last modified

nse_nsefo_orderentry_nnftrimmed_v9_51.last_modified = {}

-- Size: Last Modified
nse_nsefo_orderentry_nnftrimmed_v9_51.last_modified.size = 4

-- Parse: Last Modified
nse_nsefo_orderentry_nnftrimmed_v9_51.last_modified.parse = TvbRange.int

-- Dissect: Last Modified
nse_nsefo_orderentry_nnftrimmed_v9_51.last_modified.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.last_modified.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnftrimmed_v9_51.last_modified.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.last_modified
  if nse_nsefo_orderentry_nnftrimmed_v9_51.timestamp_format == 3 then field = omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.last_modified_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nsefo_orderentry_nnftrimmed_v9_51.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Last Modified: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nse_nsefo_orderentry_nnftrimmed_v9_51.zone_offset, 0))

  return offset + length, value
end

-- ***********************************************************************
-- Log Time: Time the message was generated

nse_nsefo_orderentry_nnftrimmed_v9_51.log_time = {}

-- Size: Log Time
nse_nsefo_orderentry_nnftrimmed_v9_51.log_time.size = 4

-- Parse: Log Time
nse_nsefo_orderentry_nnftrimmed_v9_51.log_time.parse = TvbRange.int

-- Dissect: Log Time
nse_nsefo_orderentry_nnftrimmed_v9_51.log_time.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.log_time.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnftrimmed_v9_51.log_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.log_time
  if nse_nsefo_orderentry_nnftrimmed_v9_51.timestamp_format == 3 then field = omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.log_time_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nsefo_orderentry_nnftrimmed_v9_51.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Log Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nse_nsefo_orderentry_nnftrimmed_v9_51.zone_offset, 0))

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Length of this message

nse_nsefo_orderentry_nnftrimmed_v9_51.message_length = {}

-- Size: Message Length
nse_nsefo_orderentry_nnftrimmed_v9_51.message_length.size = 2

-- Parse: Message Length
nse_nsefo_orderentry_nnftrimmed_v9_51.message_length.parse = TvbRange.int

-- Display: Message Length
nse_nsefo_orderentry_nnftrimmed_v9_51.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
nse_nsefo_orderentry_nnftrimmed_v9_51.message_length.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.message_length.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnftrimmed_v9_51.message_length.parse(range)
  local display = nse_nsefo_orderentry_nnftrimmed_v9_51.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Modified Cancelled By: Who modified or cancelled the order

nse_nsefo_orderentry_nnftrimmed_v9_51.modified_cancelled_by = {}

-- Size: Modified Cancelled By
nse_nsefo_orderentry_nnftrimmed_v9_51.modified_cancelled_by.size = 1

-- Display: Modified Cancelled By
nse_nsefo_orderentry_nnftrimmed_v9_51.modified_cancelled_by.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 or value == " " then
    return "Modified Cancelled By: No Value"
  end

  return "Modified Cancelled By: "..value
end

-- Dissect: Modified Cancelled By
nse_nsefo_orderentry_nnftrimmed_v9_51.modified_cancelled_by.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.modified_cancelled_by.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nse_nsefo_orderentry_nnftrimmed_v9_51.modified_cancelled_by.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.modified_cancelled_by, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nnf Field: Non Neat front end identifier

nse_nsefo_orderentry_nnftrimmed_v9_51.nnf_field = {}

-- Size: Nnf Field
nse_nsefo_orderentry_nnftrimmed_v9_51.nnf_field.size = 8

-- Parse: Nnf Field
nse_nsefo_orderentry_nnftrimmed_v9_51.nnf_field.parse = TvbRange.float

-- Display: Nnf Field
nse_nsefo_orderentry_nnftrimmed_v9_51.nnf_field.display = function(value)
  return "Nnf Field: "..string.format("%.0f", value)
end

-- Dissect: Nnf Field
nse_nsefo_orderentry_nnftrimmed_v9_51.nnf_field.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.nnf_field.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnftrimmed_v9_51.nnf_field.parse(range)
  local display = nse_nsefo_orderentry_nnftrimmed_v9_51.nnf_field.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.nnf_field, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Open Close: Whether the order opens or closes a position

nse_nsefo_orderentry_nnftrimmed_v9_51.open_close = {}

-- Size: Open Close
nse_nsefo_orderentry_nnftrimmed_v9_51.open_close.size = 1

-- Parse: Open Close
nse_nsefo_orderentry_nnftrimmed_v9_51.open_close.parse = TvbRange.string

-- Display: Open Close
nse_nsefo_orderentry_nnftrimmed_v9_51.open_close.display = function(value)
  return "Open Close: "..value
end

-- Dissect: Open Close
nse_nsefo_orderentry_nnftrimmed_v9_51.open_close.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.open_close.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnftrimmed_v9_51.open_close.parse(range)
  local display = nse_nsefo_orderentry_nnftrimmed_v9_51.open_close.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.open_close, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Option Type: Whether the option is a call or a put

nse_nsefo_orderentry_nnftrimmed_v9_51.option_type = {}

-- Size: Option Type
nse_nsefo_orderentry_nnftrimmed_v9_51.option_type.size = 2

-- Display: Option Type
nse_nsefo_orderentry_nnftrimmed_v9_51.option_type.display = function(value)
  return "Option Type: "..value
end

-- Dissect: Option Type
nse_nsefo_orderentry_nnftrimmed_v9_51.option_type.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.option_type.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnftrimmed_v9_51.option_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.option_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Number: Order number allotted by the trading system

nse_nsefo_orderentry_nnftrimmed_v9_51.order_number = {}

-- Size: Order Number
nse_nsefo_orderentry_nnftrimmed_v9_51.order_number.size = 8

-- Parse: Order Number
nse_nsefo_orderentry_nnftrimmed_v9_51.order_number.parse = TvbRange.float

-- Display: Order Number
nse_nsefo_orderentry_nnftrimmed_v9_51.order_number.display = function(value)
  return "Order Number: "..string.format("%.0f", value)
end

-- Dissect: Order Number
nse_nsefo_orderentry_nnftrimmed_v9_51.order_number.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.order_number.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnftrimmed_v9_51.order_number.parse(range)
  local display = nse_nsefo_orderentry_nnftrimmed_v9_51.order_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.order_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Volume: Original quantity of the order

nse_nsefo_orderentry_nnftrimmed_v9_51.original_volume = {}

-- Size: Original Volume
nse_nsefo_orderentry_nnftrimmed_v9_51.original_volume.size = 4

-- Parse: Original Volume
nse_nsefo_orderentry_nnftrimmed_v9_51.original_volume.parse = TvbRange.int

-- Display: Original Volume
nse_nsefo_orderentry_nnftrimmed_v9_51.original_volume.display = function(value)
  return "Original Volume: "..value
end

-- Dissect: Original Volume
nse_nsefo_orderentry_nnftrimmed_v9_51.original_volume.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.original_volume.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnftrimmed_v9_51.original_volume.parse(range)
  local display = nse_nsefo_orderentry_nnftrimmed_v9_51.original_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.original_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Pan: Permanent account number

nse_nsefo_orderentry_nnftrimmed_v9_51.pan = {}

-- Size: Pan
nse_nsefo_orderentry_nnftrimmed_v9_51.pan.size = 10

-- Display: Pan
nse_nsefo_orderentry_nnftrimmed_v9_51.pan.display = function(value)
  return "Pan: "..value
end

-- Dissect: Pan
nse_nsefo_orderentry_nnftrimmed_v9_51.pan.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.pan.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnftrimmed_v9_51.pan.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.pan, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant: Participant the trade is for

nse_nsefo_orderentry_nnftrimmed_v9_51.participant = {}

-- Size: Participant
nse_nsefo_orderentry_nnftrimmed_v9_51.participant.size = 12

-- Display: Participant
nse_nsefo_orderentry_nnftrimmed_v9_51.participant.display = function(value)
  return "Participant: "..value
end

-- Dissect: Participant
nse_nsefo_orderentry_nnftrimmed_v9_51.participant.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.participant.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnftrimmed_v9_51.participant.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.participant, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: Price of the order

nse_nsefo_orderentry_nnftrimmed_v9_51.price = {}

-- Size: Price
nse_nsefo_orderentry_nnftrimmed_v9_51.price.size = 4

-- Parse: Price
nse_nsefo_orderentry_nnftrimmed_v9_51.price.parse = TvbRange.int

-- Display: Price
nse_nsefo_orderentry_nnftrimmed_v9_51.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
nse_nsefo_orderentry_nnftrimmed_v9_51.price.translate = function(raw)
  return raw/100
end

-- Dissect: Price
nse_nsefo_orderentry_nnftrimmed_v9_51.price.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.price.size
  local range = buffer(offset, length)
  local raw = nse_nsefo_orderentry_nnftrimmed_v9_51.price.parse(range)
  local value = nse_nsefo_orderentry_nnftrimmed_v9_51.price.translate(raw)
  local display = nse_nsefo_orderentry_nnftrimmed_v9_51.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Pro Client Indicator: Whether the order is proprietary or for a client

nse_nsefo_orderentry_nnftrimmed_v9_51.pro_client_indicator = {}

-- Size: Pro Client Indicator
nse_nsefo_orderentry_nnftrimmed_v9_51.pro_client_indicator.size = 2

-- Parse: Pro Client Indicator
nse_nsefo_orderentry_nnftrimmed_v9_51.pro_client_indicator.parse = TvbRange.int

-- Display: Pro Client Indicator
nse_nsefo_orderentry_nnftrimmed_v9_51.pro_client_indicator.display = function(value)
  return "Pro Client Indicator: "..value
end

-- Dissect: Pro Client Indicator
nse_nsefo_orderentry_nnftrimmed_v9_51.pro_client_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.pro_client_indicator.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnftrimmed_v9_51.pro_client_indicator.parse(range)
  local display = nse_nsefo_orderentry_nnftrimmed_v9_51.pro_client_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.pro_client_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reason Code: Reason the request was rejected

nse_nsefo_orderentry_nnftrimmed_v9_51.reason_code = {}

-- Size: Reason Code
nse_nsefo_orderentry_nnftrimmed_v9_51.reason_code.size = 2

-- Parse: Reason Code
nse_nsefo_orderentry_nnftrimmed_v9_51.reason_code.parse = TvbRange.int

-- Display: Reason Code
nse_nsefo_orderentry_nnftrimmed_v9_51.reason_code.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Reason Code: No Value"
  end

  return "Reason Code: "..value
end

-- Dissect: Reason Code
nse_nsefo_orderentry_nnftrimmed_v9_51.reason_code.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.reason_code.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnftrimmed_v9_51.reason_code.parse(range)
  local display = nse_nsefo_orderentry_nnftrimmed_v9_51.reason_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.reason_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reference: Reference supplied with the request

nse_nsefo_orderentry_nnftrimmed_v9_51.reference = {}

-- Size: Reference
nse_nsefo_orderentry_nnftrimmed_v9_51.reference.size = 4

-- Parse: Reference
nse_nsefo_orderentry_nnftrimmed_v9_51.reference.parse = TvbRange.int

-- Display: Reference
nse_nsefo_orderentry_nnftrimmed_v9_51.reference.display = function(value)
  return "Reference: "..value
end

-- Dissect: Reference
nse_nsefo_orderentry_nnftrimmed_v9_51.reference.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.reference.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnftrimmed_v9_51.reference.parse(range)
  local display = nse_nsefo_orderentry_nnftrimmed_v9_51.reference.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.reference, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Remaining Volume: Quantity still outstanding

nse_nsefo_orderentry_nnftrimmed_v9_51.remaining_volume = {}

-- Size: Remaining Volume
nse_nsefo_orderentry_nnftrimmed_v9_51.remaining_volume.size = 4

-- Parse: Remaining Volume
nse_nsefo_orderentry_nnftrimmed_v9_51.remaining_volume.parse = TvbRange.int

-- Display: Remaining Volume
nse_nsefo_orderentry_nnftrimmed_v9_51.remaining_volume.display = function(value)
  return "Remaining Volume: "..value
end

-- Dissect: Remaining Volume
nse_nsefo_orderentry_nnftrimmed_v9_51.remaining_volume.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.remaining_volume.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnftrimmed_v9_51.remaining_volume.parse(range)
  local display = nse_nsefo_orderentry_nnftrimmed_v9_51.remaining_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.remaining_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 1: Padding to the two byte alignment of the next field

nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_1 = {}

-- Size: Reserved 1
nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_1.size = 1

-- Parse: Reserved 1
nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_1.parse = TvbRange.bytes

-- Display: Reserved 1
nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_1.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_1.parse(range):tohex(false, " ")
  local display = nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.reserved_1, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 2: Reserved

nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_2 = {}

-- Size: Reserved 2
nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_2.size = 2

-- Parse: Reserved 2
nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_2.parse = TvbRange.bytes

-- Display: Reserved 2
nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_2.display = function(value)
  return "Reserved 2: "..value
end

-- Dissect: Reserved 2
nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_2.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_2.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_2.parse(range):tohex(false, " ")
  local display = nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.reserved_2, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 24: Reserved

nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_24 = {}

-- Size: Reserved 24
nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_24.size = 24

-- Parse: Reserved 24
nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_24.parse = TvbRange.bytes

-- Display: Reserved 24
nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_24.display = function(value)
  return "Reserved 24: "..value
end

-- Dissect: Reserved 24
nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_24.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_24.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_24.parse(range):tohex(false, " ")
  local display = nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_24.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.reserved_24, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 32: Reserved

nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_32 = {}

-- Size: Reserved 32
nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_32.size = 32

-- Parse: Reserved 32
nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_32.parse = TvbRange.bytes

-- Display: Reserved 32
nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_32.display = function(value)
  return "Reserved 32: "..value
end

-- Dissect: Reserved 32
nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_32.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_32.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_32.parse(range):tohex(false, " ")
  local display = nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_32.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.reserved_32, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 52: Reserved

nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_52 = {}

-- Size: Reserved 52
nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_52.size = 52

-- Parse: Reserved 52
nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_52.parse = TvbRange.bytes

-- Display: Reserved 52
nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_52.display = function(value)
  return "Reserved 52: "..value
end

-- Dissect: Reserved 52
nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_52.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_52.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_52.parse(range):tohex(false, " ")
  local display = nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_52.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.reserved_52, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Response Order Number: Order number the confirmation relates to

nse_nsefo_orderentry_nnftrimmed_v9_51.response_order_number = {}

-- Size: Response Order Number
nse_nsefo_orderentry_nnftrimmed_v9_51.response_order_number.size = 8

-- Parse: Response Order Number
nse_nsefo_orderentry_nnftrimmed_v9_51.response_order_number.parse = TvbRange.float

-- Display: Response Order Number
nse_nsefo_orderentry_nnftrimmed_v9_51.response_order_number.display = function(value)
  return "Response Order Number: "..string.format("%.0f", value)
end

-- Dissect: Response Order Number
nse_nsefo_orderentry_nnftrimmed_v9_51.response_order_number.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.response_order_number.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnftrimmed_v9_51.response_order_number.parse(range)
  local display = nse_nsefo_orderentry_nnftrimmed_v9_51.response_order_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.response_order_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Second Reserved 1: Padding to the two byte alignment of the next field

nse_nsefo_orderentry_nnftrimmed_v9_51.second_reserved_1 = {}

-- Size: Second Reserved 1
nse_nsefo_orderentry_nnftrimmed_v9_51.second_reserved_1.size = 1

-- Parse: Second Reserved 1
nse_nsefo_orderentry_nnftrimmed_v9_51.second_reserved_1.parse = TvbRange.bytes

-- Display: Second Reserved 1
nse_nsefo_orderentry_nnftrimmed_v9_51.second_reserved_1.display = function(value)
  return "Second Reserved 1: "..value
end

-- Dissect: Second Reserved 1
nse_nsefo_orderentry_nnftrimmed_v9_51.second_reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.second_reserved_1.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnftrimmed_v9_51.second_reserved_1.parse(range):tohex(false, " ")
  local display = nse_nsefo_orderentry_nnftrimmed_v9_51.second_reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.second_reserved_1, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Settlor: Settlor of the order

nse_nsefo_orderentry_nnftrimmed_v9_51.settlor = {}

-- Size: Settlor
nse_nsefo_orderentry_nnftrimmed_v9_51.settlor.size = 12

-- Display: Settlor
nse_nsefo_orderentry_nnftrimmed_v9_51.settlor.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Settlor: No Value"
  end

  return "Settlor: "..value
end

-- Dissect: Settlor
nse_nsefo_orderentry_nnftrimmed_v9_51.settlor.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.settlor.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnftrimmed_v9_51.settlor.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Settlor: No Value"
  end

  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.settlor, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strike Price: Strike price of an option

nse_nsefo_orderentry_nnftrimmed_v9_51.strike_price = {}

-- Size: Strike Price
nse_nsefo_orderentry_nnftrimmed_v9_51.strike_price.size = 4

-- Parse: Strike Price
nse_nsefo_orderentry_nnftrimmed_v9_51.strike_price.parse = TvbRange.int

-- Display: Strike Price
nse_nsefo_orderentry_nnftrimmed_v9_51.strike_price.display = function(value)
  return "Strike Price: "..value
end

-- Translate: Strike Price
nse_nsefo_orderentry_nnftrimmed_v9_51.strike_price.translate = function(raw)
  return raw/100
end

-- Dissect: Strike Price
nse_nsefo_orderentry_nnftrimmed_v9_51.strike_price.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.strike_price.size
  local range = buffer(offset, length)
  local raw = nse_nsefo_orderentry_nnftrimmed_v9_51.strike_price.parse(range)
  local value = nse_nsefo_orderentry_nnftrimmed_v9_51.strike_price.translate(raw)
  local display = nse_nsefo_orderentry_nnftrimmed_v9_51.strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol: Symbol of the underlying

nse_nsefo_orderentry_nnftrimmed_v9_51.symbol = {}

-- Size: Symbol
nse_nsefo_orderentry_nnftrimmed_v9_51.symbol.size = 10

-- Display: Symbol
nse_nsefo_orderentry_nnftrimmed_v9_51.symbol.display = function(value)
  return "Symbol: "..value
end

-- Dissect: Symbol
nse_nsefo_orderentry_nnftrimmed_v9_51.symbol.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnftrimmed_v9_51.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time Stamp: Time stamped at the matching engine

nse_nsefo_orderentry_nnftrimmed_v9_51.time_stamp = {}

-- Size: Time Stamp
nse_nsefo_orderentry_nnftrimmed_v9_51.time_stamp.size = 8

-- Parse: Time Stamp
nse_nsefo_orderentry_nnftrimmed_v9_51.time_stamp.parse = TvbRange.int64

-- Dissect: Time Stamp
nse_nsefo_orderentry_nnftrimmed_v9_51.time_stamp.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.time_stamp.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnftrimmed_v9_51.time_stamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.time_stamp
  if nse_nsefo_orderentry_nnftrimmed_v9_51.timestamp_format == 3 then field = omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.time_stamp_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = (value / UInt64(1000000000)):tonumber() + 315532800
  local nanos = (value % UInt64(1000000000)):tonumber()

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nsefo_orderentry_nnftrimmed_v9_51.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, nanos))
    item:set_text("Time Stamp: "..os.date("!%Y-%m-%d %H:%M:%S.", seconds)..string.format("%09d", nanos).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nse_nsefo_orderentry_nnftrimmed_v9_51.zone_offset, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp 1 Double: Time the message arrived at the host

nse_nsefo_orderentry_nnftrimmed_v9_51.timestamp_1_double = {}

-- Size: Timestamp 1 Double
nse_nsefo_orderentry_nnftrimmed_v9_51.timestamp_1_double.size = 8

-- Parse: Timestamp 1 Double
nse_nsefo_orderentry_nnftrimmed_v9_51.timestamp_1_double.parse = TvbRange.float

-- Display: Timestamp 1 Double
nse_nsefo_orderentry_nnftrimmed_v9_51.timestamp_1_double.display = function(value)
  return "Timestamp 1 Double: "..string.format("%.0f", value)
end

-- Dissect: Timestamp 1 Double
nse_nsefo_orderentry_nnftrimmed_v9_51.timestamp_1_double.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.timestamp_1_double.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnftrimmed_v9_51.timestamp_1_double.parse(range)
  local display = nse_nsefo_orderentry_nnftrimmed_v9_51.timestamp_1_double.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.timestamp_1_double, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp 1 Long Long: Time the message arrived at the host

nse_nsefo_orderentry_nnftrimmed_v9_51.timestamp_1_long_long = {}

-- Size: Timestamp 1 Long Long
nse_nsefo_orderentry_nnftrimmed_v9_51.timestamp_1_long_long.size = 8

-- Parse: Timestamp 1 Long Long
nse_nsefo_orderentry_nnftrimmed_v9_51.timestamp_1_long_long.parse = TvbRange.uint64

-- Dissect: Timestamp 1 Long Long
nse_nsefo_orderentry_nnftrimmed_v9_51.timestamp_1_long_long.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.timestamp_1_long_long.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnftrimmed_v9_51.timestamp_1_long_long.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.timestamp_1_long_long
  if nse_nsefo_orderentry_nnftrimmed_v9_51.timestamp_format == 3 then field = omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.timestamp_1_long_long_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one;
  -- a jiffy is a 65536th of a second, its remainder scaled to nanoseconds
  local seconds = (value / 65536):tonumber() + 315532800
  local nanos = math.floor((value % 65536):tonumber() * 1000000000 / 65536)

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nsefo_orderentry_nnftrimmed_v9_51.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, nanos))
    item:set_text("Timestamp 1 Long Long: "..os.date("!%Y-%m-%d %H:%M:%S.", seconds)..string.format("%09d", nanos).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nse_nsefo_orderentry_nnftrimmed_v9_51.zone_offset, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp 2 Char: Number of the machine the packet came from

nse_nsefo_orderentry_nnftrimmed_v9_51.timestamp_2_char = {}

-- Size: Timestamp 2 Char
nse_nsefo_orderentry_nnftrimmed_v9_51.timestamp_2_char.size = 1

-- Parse: Timestamp 2 Char
nse_nsefo_orderentry_nnftrimmed_v9_51.timestamp_2_char.parse = TvbRange.uint

-- Display: Timestamp 2 Char
nse_nsefo_orderentry_nnftrimmed_v9_51.timestamp_2_char.display = function(value)
  return "Timestamp 2 Char: "..value
end

-- Dissect: Timestamp 2 Char
nse_nsefo_orderentry_nnftrimmed_v9_51.timestamp_2_char.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.timestamp_2_char.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnftrimmed_v9_51.timestamp_2_char.parse(range)
  local display = nse_nsefo_orderentry_nnftrimmed_v9_51.timestamp_2_char.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.timestamp_2_char, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp 2 Double: Number of the machine the packet came from

nse_nsefo_orderentry_nnftrimmed_v9_51.timestamp_2_double = {}

-- Size: Timestamp 2 Double
nse_nsefo_orderentry_nnftrimmed_v9_51.timestamp_2_double.size = 8

-- Parse: Timestamp 2 Double
nse_nsefo_orderentry_nnftrimmed_v9_51.timestamp_2_double.parse = TvbRange.float

-- Display: Timestamp 2 Double
nse_nsefo_orderentry_nnftrimmed_v9_51.timestamp_2_double.display = function(value)
  return "Timestamp 2 Double: "..string.format("%.0f", value)
end

-- Dissect: Timestamp 2 Double
nse_nsefo_orderentry_nnftrimmed_v9_51.timestamp_2_double.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.timestamp_2_double.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnftrimmed_v9_51.timestamp_2_double.parse(range)
  local display = nse_nsefo_orderentry_nnftrimmed_v9_51.timestamp_2_double.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.timestamp_2_double, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Token: Token number of the contract

nse_nsefo_orderentry_nnftrimmed_v9_51.token = {}

-- Size: Token
nse_nsefo_orderentry_nnftrimmed_v9_51.token.size = 4

-- Parse: Token
nse_nsefo_orderentry_nnftrimmed_v9_51.token.parse = TvbRange.int

-- Display: Token
nse_nsefo_orderentry_nnftrimmed_v9_51.token.display = function(value)
  return "Token: "..value
end

-- Dissect: Token
nse_nsefo_orderentry_nnftrimmed_v9_51.token.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.token.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnftrimmed_v9_51.token.parse(range)
  local display = nse_nsefo_orderentry_nnftrimmed_v9_51.token.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.token, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Token No: Token number of the contract

nse_nsefo_orderentry_nnftrimmed_v9_51.token_no = {}

-- Size: Token No
nse_nsefo_orderentry_nnftrimmed_v9_51.token_no.size = 4

-- Parse: Token No
nse_nsefo_orderentry_nnftrimmed_v9_51.token_no.parse = TvbRange.int

-- Display: Token No
nse_nsefo_orderentry_nnftrimmed_v9_51.token_no.display = function(value)
  return "Token No: "..value
end

-- Dissect: Token No
nse_nsefo_orderentry_nnftrimmed_v9_51.token_no.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.token_no.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnftrimmed_v9_51.token_no.parse(range)
  local display = nse_nsefo_orderentry_nnftrimmed_v9_51.token_no.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.token_no, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Total Volume Remaining: Total quantity still outstanding

nse_nsefo_orderentry_nnftrimmed_v9_51.total_volume_remaining = {}

-- Size: Total Volume Remaining
nse_nsefo_orderentry_nnftrimmed_v9_51.total_volume_remaining.size = 4

-- Parse: Total Volume Remaining
nse_nsefo_orderentry_nnftrimmed_v9_51.total_volume_remaining.parse = TvbRange.int

-- Display: Total Volume Remaining
nse_nsefo_orderentry_nnftrimmed_v9_51.total_volume_remaining.display = function(value)
  return "Total Volume Remaining: "..value
end

-- Dissect: Total Volume Remaining
nse_nsefo_orderentry_nnftrimmed_v9_51.total_volume_remaining.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.total_volume_remaining.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnftrimmed_v9_51.total_volume_remaining.parse(range)
  local display = nse_nsefo_orderentry_nnftrimmed_v9_51.total_volume_remaining.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.total_volume_remaining, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Book Type: Book the order belongs to

nse_nsefo_orderentry_nnftrimmed_v9_51.trade_book_type = {}

-- Size: Trade Book Type
nse_nsefo_orderentry_nnftrimmed_v9_51.trade_book_type.size = 1

-- Parse: Trade Book Type
nse_nsefo_orderentry_nnftrimmed_v9_51.trade_book_type.parse = TvbRange.string

-- Display: Trade Book Type
nse_nsefo_orderentry_nnftrimmed_v9_51.trade_book_type.display = function(value)
  return "Trade Book Type: "..value
end

-- Dissect: Trade Book Type
nse_nsefo_orderentry_nnftrimmed_v9_51.trade_book_type.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.trade_book_type.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnftrimmed_v9_51.trade_book_type.parse(range)
  local display = nse_nsefo_orderentry_nnftrimmed_v9_51.trade_book_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.trade_book_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trader Id: User Id that entered the order

nse_nsefo_orderentry_nnftrimmed_v9_51.trader_id = {}

-- Size: Trader Id
nse_nsefo_orderentry_nnftrimmed_v9_51.trader_id.size = 4

-- Parse: Trader Id
nse_nsefo_orderentry_nnftrimmed_v9_51.trader_id.parse = TvbRange.int

-- Display: Trader Id
nse_nsefo_orderentry_nnftrimmed_v9_51.trader_id.display = function(value)
  return "Trader Id: "..value
end

-- Dissect: Trader Id
nse_nsefo_orderentry_nnftrimmed_v9_51.trader_id.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.trader_id.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnftrimmed_v9_51.trader_id.parse(range)
  local display = nse_nsefo_orderentry_nnftrimmed_v9_51.trader_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.trader_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Transaction Code: Type of message, which also fixes its length

nse_nsefo_orderentry_nnftrimmed_v9_51.transaction_code = {}

-- Size: Transaction Code
nse_nsefo_orderentry_nnftrimmed_v9_51.transaction_code.size = 2

-- Parse: Transaction Code
nse_nsefo_orderentry_nnftrimmed_v9_51.transaction_code.parse = TvbRange.int

-- Display: Transaction Code
nse_nsefo_orderentry_nnftrimmed_v9_51.transaction_code.labels = {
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

nse_nsefo_orderentry_nnftrimmed_v9_51.transaction_code.display = function(value)
  return nse_nsefo_orderentry_nnftrimmed_v9_51.transaction_code.labels[value] or "Transaction Code: Unknown("..value..")"
end

-- Dissect: Transaction Code
nse_nsefo_orderentry_nnftrimmed_v9_51.transaction_code.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.transaction_code.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnftrimmed_v9_51.transaction_code.parse(range)
  local display = nse_nsefo_orderentry_nnftrimmed_v9_51.transaction_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.transaction_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- User Id: Id of the user entering the order

nse_nsefo_orderentry_nnftrimmed_v9_51.user_id = {}

-- Size: User Id
nse_nsefo_orderentry_nnftrimmed_v9_51.user_id.size = 4

-- Parse: User Id
nse_nsefo_orderentry_nnftrimmed_v9_51.user_id.parse = TvbRange.int

-- Display: User Id
nse_nsefo_orderentry_nnftrimmed_v9_51.user_id.display = function(value)
  return "User Id: "..value
end

-- Dissect: User Id
nse_nsefo_orderentry_nnftrimmed_v9_51.user_id.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.user_id.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnftrimmed_v9_51.user_id.parse(range)
  local display = nse_nsefo_orderentry_nnftrimmed_v9_51.user_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.user_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Volume: Quantity of the order

nse_nsefo_orderentry_nnftrimmed_v9_51.volume = {}

-- Size: Volume
nse_nsefo_orderentry_nnftrimmed_v9_51.volume.size = 4

-- Parse: Volume
nse_nsefo_orderentry_nnftrimmed_v9_51.volume.parse = TvbRange.int

-- Display: Volume
nse_nsefo_orderentry_nnftrimmed_v9_51.volume.display = function(value)
  return "Volume: "..value
end

-- Dissect: Volume
nse_nsefo_orderentry_nnftrimmed_v9_51.volume.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.volume.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnftrimmed_v9_51.volume.parse(range)
  local display = nse_nsefo_orderentry_nnftrimmed_v9_51.volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Volume Filled Today: Quantity traded today

nse_nsefo_orderentry_nnftrimmed_v9_51.volume_filled_today = {}

-- Size: Volume Filled Today
nse_nsefo_orderentry_nnftrimmed_v9_51.volume_filled_today.size = 4

-- Parse: Volume Filled Today
nse_nsefo_orderentry_nnftrimmed_v9_51.volume_filled_today.parse = TvbRange.int

-- Display: Volume Filled Today
nse_nsefo_orderentry_nnftrimmed_v9_51.volume_filled_today.display = function(value)
  return "Volume Filled Today: "..value
end

-- Dissect: Volume Filled Today
nse_nsefo_orderentry_nnftrimmed_v9_51.volume_filled_today.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnftrimmed_v9_51.volume_filled_today.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnftrimmed_v9_51.volume_filled_today.parse(range)
  local display = nse_nsefo_orderentry_nnftrimmed_v9_51.volume_filled_today.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.volume_filled_today, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Nse NseFo OrderEntry NnfTrimmed 9.51
-----------------------------------------------------------------------

-- ***********************************************************************
-- Quick Acknowledgement Message: Immediate acknowledgement that an order related request reached
-- the exchange

nse_nsefo_orderentry_nnftrimmed_v9_51.quick_acknowledgement_message = {}

-- Size: Quick Acknowledgement Message
nse_nsefo_orderentry_nnftrimmed_v9_51.quick_acknowledgement_message.size =
  nse_nsefo_orderentry_nnftrimmed_v9_51.trader_id.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.time_stamp.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.reference.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.error_code.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.message_length.size

-- Display: Quick Acknowledgement Message
nse_nsefo_orderentry_nnftrimmed_v9_51.quick_acknowledgement_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quick Acknowledgement Message
nse_nsefo_orderentry_nnftrimmed_v9_51.quick_acknowledgement_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Trader Id: LONG
  index, trader_id = nse_nsefo_orderentry_nnftrimmed_v9_51.trader_id.dissect(buffer, index, packet, parent)

  -- Time Stamp: LONG LONG
  index, time_stamp = nse_nsefo_orderentry_nnftrimmed_v9_51.time_stamp.dissect(buffer, index, packet, parent)

  -- Reference: LONG
  index, reference = nse_nsefo_orderentry_nnftrimmed_v9_51.reference.dissect(buffer, index, packet, parent)

  -- Error Code: SHORT
  index, error_code = nse_nsefo_orderentry_nnftrimmed_v9_51.error_code.dissect(buffer, index, packet, parent)

  -- Message Length: SHORT
  index, message_length = nse_nsefo_orderentry_nnftrimmed_v9_51.message_length.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quick Acknowledgement Message
nse_nsefo_orderentry_nnftrimmed_v9_51.quick_acknowledgement_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.quick_acknowledgement_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnftrimmed_v9_51.quick_acknowledgement_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nsefo_orderentry_nnftrimmed_v9_51.quick_acknowledgement_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnftrimmed_v9_51.quick_acknowledgement_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Additional Order Flags: Further terms attached to the order

nse_nsefo_orderentry_nnftrimmed_v9_51.additional_order_flags = {}

-- Size: Additional Order Flags
nse_nsefo_orderentry_nnftrimmed_v9_51.additional_order_flags.size = 1

-- Parse: Additional Order Flags
nse_nsefo_orderentry_nnftrimmed_v9_51.additional_order_flags.parse = TvbRange.le_uint

-- Display: Additional Order Flags
nse_nsefo_orderentry_nnftrimmed_v9_51.additional_order_flags.display = function(range, value, packet, parent)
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
nse_nsefo_orderentry_nnftrimmed_v9_51.additional_order_flags.bits = function(range, value, packet, parent)

  -- Boc: 1 Bit
  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.boc, range, value)

  -- Col: 1 Bit
  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.col, range, value)

  -- Reserved 34: 2 Bit
  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.reserved_34, range, value)

  -- Stpc: 1 Bit
  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.stpc, range, value)

  -- Reserved 68: 3 Bit
  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.reserved_68, range, value)
end

-- Dissect: Additional Order Flags
nse_nsefo_orderentry_nnftrimmed_v9_51.additional_order_flags.dissect = function(buffer, offset, packet, parent)
  local size = nse_nsefo_orderentry_nnftrimmed_v9_51.additional_order_flags.size
  local range = buffer(offset, size)
  local value = nse_nsefo_orderentry_nnftrimmed_v9_51.additional_order_flags.parse(range)
  local display = nse_nsefo_orderentry_nnftrimmed_v9_51.additional_order_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.additional_order_flags, range, display)

  if show.structs then
    nse_nsefo_orderentry_nnftrimmed_v9_51.additional_order_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Contract Desc Tr: CONTRACT_DESC_TR

nse_nsefo_orderentry_nnftrimmed_v9_51.contract_desc_tr = {}

-- Size: Contract Desc Tr
nse_nsefo_orderentry_nnftrimmed_v9_51.contract_desc_tr.size =
  nse_nsefo_orderentry_nnftrimmed_v9_51.instrument_name.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.symbol.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.expiry_date.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.strike_price.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.option_type.size

-- Display: Contract Desc Tr
nse_nsefo_orderentry_nnftrimmed_v9_51.contract_desc_tr.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Contract Desc Tr
nse_nsefo_orderentry_nnftrimmed_v9_51.contract_desc_tr.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Name: CHAR
  index, instrument_name = nse_nsefo_orderentry_nnftrimmed_v9_51.instrument_name.dissect(buffer, index, packet, parent)

  -- Symbol: CHAR
  index, symbol = nse_nsefo_orderentry_nnftrimmed_v9_51.symbol.dissect(buffer, index, packet, parent)

  -- Expiry Date: LONG
  index, expiry_date = nse_nsefo_orderentry_nnftrimmed_v9_51.expiry_date.dissect(buffer, index, packet, parent)

  -- Strike Price: LONG
  index, strike_price = nse_nsefo_orderentry_nnftrimmed_v9_51.strike_price.dissect(buffer, index, packet, parent)

  -- Option Type: CHAR
  index, option_type = nse_nsefo_orderentry_nnftrimmed_v9_51.option_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Contract Desc Tr
nse_nsefo_orderentry_nnftrimmed_v9_51.contract_desc_tr.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.contract_desc_tr, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnftrimmed_v9_51.contract_desc_tr.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nsefo_orderentry_nnftrimmed_v9_51.contract_desc_tr.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnftrimmed_v9_51.contract_desc_tr.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- St Order Flags: Terms attached to the order

nse_nsefo_orderentry_nnftrimmed_v9_51.st_order_flags = {}

-- Size: St Order Flags
nse_nsefo_orderentry_nnftrimmed_v9_51.st_order_flags.size = 2

-- Parse: St Order Flags
nse_nsefo_orderentry_nnftrimmed_v9_51.st_order_flags.parse = TvbRange.uint

-- Display: St Order Flags
nse_nsefo_orderentry_nnftrimmed_v9_51.st_order_flags.display = function(range, value, packet, parent)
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
nse_nsefo_orderentry_nnftrimmed_v9_51.st_order_flags.bits = function(range, value, packet, parent)

  -- Reserved 12: 2 Bit
  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.reserved_12, range, value)

  -- Order Pre Open: 1 Bit
  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.order_pre_open, range, value)

  -- Frozen: 1 Bit
  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.frozen, range, value)

  -- Modified: 1 Bit
  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.modified, range, value)

  -- Traded: 1 Bit
  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.traded, range, value)

  -- Matched Ind: 1 Bit
  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.matched_ind, range, value)

  -- Mf: 1 Bit
  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.mf, range, value)

  -- Aon: 1 Bit
  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.aon, range, value)

  -- Ioc: 1 Bit
  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.ioc, range, value)

  -- Gtc: 1 Bit
  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.gtc, range, value)

  -- Day: 1 Bit
  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.day, range, value)

  -- Mit: 1 Bit
  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.mit, range, value)

  -- Sl: 1 Bit
  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.sl, range, value)

  -- Market: 1 Bit
  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.market, range, value)

  -- Ato: 1 Bit
  tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.ato, range, value)
end

-- Dissect: St Order Flags
nse_nsefo_orderentry_nnftrimmed_v9_51.st_order_flags.dissect = function(buffer, offset, packet, parent)
  local size = nse_nsefo_orderentry_nnftrimmed_v9_51.st_order_flags.size
  local range = buffer(offset, size)
  local value = nse_nsefo_orderentry_nnftrimmed_v9_51.st_order_flags.parse(range)
  local display = nse_nsefo_orderentry_nnftrimmed_v9_51.st_order_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.st_order_flags, range, display)

  if show.structs then
    nse_nsefo_orderentry_nnftrimmed_v9_51.st_order_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Trade Confirmation Trimmed Message: Trimmed trade confirmation

nse_nsefo_orderentry_nnftrimmed_v9_51.trade_confirmation_trimmed_message = {}

-- Size: Trade Confirmation Trimmed Message
nse_nsefo_orderentry_nnftrimmed_v9_51.trade_confirmation_trimmed_message.size =
  nse_nsefo_orderentry_nnftrimmed_v9_51.log_time.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.trader_id.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.time_stamp.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.timestamp_1_double.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.timestamp_2_double.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.response_order_number.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.broker_id.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_1.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.account_number.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.buy_sell_indicator.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.original_volume.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.remaining_volume.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume_remaining.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.price.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.st_order_flags.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.good_till_date.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.fill_number.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.fill_quantity.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.fill_price.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.volume_filled_today.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.activity_type.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.activity_time.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.token.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.contract_desc_tr.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.open_close.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.trade_book_type.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.participant.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.additional_order_flags.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.pan.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.second_reserved_1.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.algo_id.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_2.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.last_activity_reference.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_52.size

-- Display: Trade Confirmation Trimmed Message
nse_nsefo_orderentry_nnftrimmed_v9_51.trade_confirmation_trimmed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Confirmation Trimmed Message
nse_nsefo_orderentry_nnftrimmed_v9_51.trade_confirmation_trimmed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Log Time: LONG
  index, log_time = nse_nsefo_orderentry_nnftrimmed_v9_51.log_time.dissect(buffer, index, packet, parent)

  -- Trader Id: LONG
  index, trader_id = nse_nsefo_orderentry_nnftrimmed_v9_51.trader_id.dissect(buffer, index, packet, parent)

  -- Time Stamp: LONG LONG
  index, time_stamp = nse_nsefo_orderentry_nnftrimmed_v9_51.time_stamp.dissect(buffer, index, packet, parent)

  -- Timestamp 1 Double: DOUBLE
  index, timestamp_1_double = nse_nsefo_orderentry_nnftrimmed_v9_51.timestamp_1_double.dissect(buffer, index, packet, parent)

  -- Timestamp 2 Double: DOUBLE
  index, timestamp_2_double = nse_nsefo_orderentry_nnftrimmed_v9_51.timestamp_2_double.dissect(buffer, index, packet, parent)

  -- Response Order Number: DOUBLE
  index, response_order_number = nse_nsefo_orderentry_nnftrimmed_v9_51.response_order_number.dissect(buffer, index, packet, parent)

  -- Broker Id: CHAR
  index, broker_id = nse_nsefo_orderentry_nnftrimmed_v9_51.broker_id.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_1.size
  end

  -- Account Number: CHAR
  index, account_number = nse_nsefo_orderentry_nnftrimmed_v9_51.account_number.dissect(buffer, index, packet, parent)

  -- Buy Sell Indicator: SHORT
  index, buy_sell_indicator = nse_nsefo_orderentry_nnftrimmed_v9_51.buy_sell_indicator.dissect(buffer, index, packet, parent)

  -- Original Volume: LONG
  index, original_volume = nse_nsefo_orderentry_nnftrimmed_v9_51.original_volume.dissect(buffer, index, packet, parent)

  -- Disclosed Volume: LONG
  index, disclosed_volume = nse_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume.dissect(buffer, index, packet, parent)

  -- Remaining Volume: LONG
  index, remaining_volume = nse_nsefo_orderentry_nnftrimmed_v9_51.remaining_volume.dissect(buffer, index, packet, parent)

  -- Disclosed Volume Remaining: LONG
  index, disclosed_volume_remaining = nse_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume_remaining.dissect(buffer, index, packet, parent)

  -- Price: LONG
  index, price = nse_nsefo_orderentry_nnftrimmed_v9_51.price.dissect(buffer, index, packet, parent)

  -- St Order Flags: Struct of 15 fields
  index, st_order_flags = nse_nsefo_orderentry_nnftrimmed_v9_51.st_order_flags.dissect(buffer, index, packet, parent)

  -- Good Till Date: LONG
  index, good_till_date = nse_nsefo_orderentry_nnftrimmed_v9_51.good_till_date.dissect(buffer, index, packet, parent)

  -- Fill Number: LONG
  index, fill_number = nse_nsefo_orderentry_nnftrimmed_v9_51.fill_number.dissect(buffer, index, packet, parent)

  -- Fill Quantity: LONG
  index, fill_quantity = nse_nsefo_orderentry_nnftrimmed_v9_51.fill_quantity.dissect(buffer, index, packet, parent)

  -- Fill Price: LONG
  index, fill_price = nse_nsefo_orderentry_nnftrimmed_v9_51.fill_price.dissect(buffer, index, packet, parent)

  -- Volume Filled Today: LONG
  index, volume_filled_today = nse_nsefo_orderentry_nnftrimmed_v9_51.volume_filled_today.dissect(buffer, index, packet, parent)

  -- Activity Type: CHAR
  index, activity_type = nse_nsefo_orderentry_nnftrimmed_v9_51.activity_type.dissect(buffer, index, packet, parent)

  -- Activity Time: LONG
  index, activity_time = nse_nsefo_orderentry_nnftrimmed_v9_51.activity_time.dissect(buffer, index, packet, parent)

  -- Token: LONG
  index, token = nse_nsefo_orderentry_nnftrimmed_v9_51.token.dissect(buffer, index, packet, parent)

  -- Contract Desc Tr: Struct of 5 fields
  index, contract_desc_tr = nse_nsefo_orderentry_nnftrimmed_v9_51.contract_desc_tr.dissect(buffer, index, packet, parent)

  -- Open Close: CHAR
  index, open_close = nse_nsefo_orderentry_nnftrimmed_v9_51.open_close.dissect(buffer, index, packet, parent)

  -- Trade Book Type: CHAR
  index, trade_book_type = nse_nsefo_orderentry_nnftrimmed_v9_51.trade_book_type.dissect(buffer, index, packet, parent)

  -- Participant: CHAR
  index, participant = nse_nsefo_orderentry_nnftrimmed_v9_51.participant.dissect(buffer, index, packet, parent)

  -- Additional Order Flags: Struct of 5 fields
  index, additional_order_flags = nse_nsefo_orderentry_nnftrimmed_v9_51.additional_order_flags.dissect(buffer, index, packet, parent)

  -- Pan: CHAR
  index, pan = nse_nsefo_orderentry_nnftrimmed_v9_51.pan.dissect(buffer, index, packet, parent)

  -- Second Reserved 1: CHAR
  if show.padding then
    index, second_reserved_1 = nse_nsefo_orderentry_nnftrimmed_v9_51.second_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnftrimmed_v9_51.second_reserved_1.size
  end

  -- Algo Id: LONG
  index, algo_id = nse_nsefo_orderentry_nnftrimmed_v9_51.algo_id.dissect(buffer, index, packet, parent)

  -- Reserved 2: SHORT
  if show.padding then
    index, reserved_2 = nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_2.size
  end

  -- Last Activity Reference: LONG LONG
  index, last_activity_reference = nse_nsefo_orderentry_nnftrimmed_v9_51.last_activity_reference.dissect(buffer, index, packet, parent)

  -- Reserved 52: CHAR
  if show.padding then
    index, reserved_52 = nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_52.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_52.size
  end

  return index
end

-- Dissect: Trade Confirmation Trimmed Message
nse_nsefo_orderentry_nnftrimmed_v9_51.trade_confirmation_trimmed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.trade_confirmation_trimmed_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnftrimmed_v9_51.trade_confirmation_trimmed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nsefo_orderentry_nnftrimmed_v9_51.trade_confirmation_trimmed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnftrimmed_v9_51.trade_confirmation_trimmed_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Confirmation Trimmed Message: Trimmed order, modification and cancellation confirmations

nse_nsefo_orderentry_nnftrimmed_v9_51.order_confirmation_trimmed_message = {}

-- Size: Order Confirmation Trimmed Message
nse_nsefo_orderentry_nnftrimmed_v9_51.order_confirmation_trimmed_message.size =
  nse_nsefo_orderentry_nnftrimmed_v9_51.log_time.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.user_id.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.error_code.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.timestamp_1_long_long.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.timestamp_2_char.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.modified_cancelled_by.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.reason_code.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.token_no.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.contract_desc_tr.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.closeout_flag.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_1.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.order_number.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.account_number.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.book_type.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.buy_sell_indicator.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume_remaining.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.total_volume_remaining.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.volume.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.volume_filled_today.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.price.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.good_till_date.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.entry_date_time.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.last_modified.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.st_order_flags.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.branch_id.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.trader_id.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.broker_id.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.open_close.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.settlor.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.pro_client_indicator.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.additional_order_flags.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.second_reserved_1.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.filler.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.nnf_field.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.time_stamp.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.pan.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.algo_id.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_2.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.last_activity_reference.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_52.size

-- Display: Order Confirmation Trimmed Message
nse_nsefo_orderentry_nnftrimmed_v9_51.order_confirmation_trimmed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Confirmation Trimmed Message
nse_nsefo_orderentry_nnftrimmed_v9_51.order_confirmation_trimmed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Log Time: LONG
  index, log_time = nse_nsefo_orderentry_nnftrimmed_v9_51.log_time.dissect(buffer, index, packet, parent)

  -- User Id: LONG
  index, user_id = nse_nsefo_orderentry_nnftrimmed_v9_51.user_id.dissect(buffer, index, packet, parent)

  -- Error Code: SHORT
  index, error_code = nse_nsefo_orderentry_nnftrimmed_v9_51.error_code.dissect(buffer, index, packet, parent)

  -- Timestamp 1 Long Long: LONG LONG
  index, timestamp_1_long_long = nse_nsefo_orderentry_nnftrimmed_v9_51.timestamp_1_long_long.dissect(buffer, index, packet, parent)

  -- Timestamp 2 Char: CHAR
  index, timestamp_2_char = nse_nsefo_orderentry_nnftrimmed_v9_51.timestamp_2_char.dissect(buffer, index, packet, parent)

  -- Modified Cancelled By: CHAR
  index, modified_cancelled_by = nse_nsefo_orderentry_nnftrimmed_v9_51.modified_cancelled_by.dissect(buffer, index, packet, parent)

  -- Reason Code: SHORT
  index, reason_code = nse_nsefo_orderentry_nnftrimmed_v9_51.reason_code.dissect(buffer, index, packet, parent)

  -- Token No: LONG
  index, token_no = nse_nsefo_orderentry_nnftrimmed_v9_51.token_no.dissect(buffer, index, packet, parent)

  -- Contract Desc Tr: Struct of 5 fields
  index, contract_desc_tr = nse_nsefo_orderentry_nnftrimmed_v9_51.contract_desc_tr.dissect(buffer, index, packet, parent)

  -- Closeout Flag: CHAR
  index, closeout_flag = nse_nsefo_orderentry_nnftrimmed_v9_51.closeout_flag.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_1.size
  end

  -- Order Number: DOUBLE
  index, order_number = nse_nsefo_orderentry_nnftrimmed_v9_51.order_number.dissect(buffer, index, packet, parent)

  -- Account Number: CHAR
  index, account_number = nse_nsefo_orderentry_nnftrimmed_v9_51.account_number.dissect(buffer, index, packet, parent)

  -- Book Type: SHORT
  index, book_type = nse_nsefo_orderentry_nnftrimmed_v9_51.book_type.dissect(buffer, index, packet, parent)

  -- Buy Sell Indicator: SHORT
  index, buy_sell_indicator = nse_nsefo_orderentry_nnftrimmed_v9_51.buy_sell_indicator.dissect(buffer, index, packet, parent)

  -- Disclosed Volume: LONG
  index, disclosed_volume = nse_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume.dissect(buffer, index, packet, parent)

  -- Disclosed Volume Remaining: LONG
  index, disclosed_volume_remaining = nse_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume_remaining.dissect(buffer, index, packet, parent)

  -- Total Volume Remaining: LONG
  index, total_volume_remaining = nse_nsefo_orderentry_nnftrimmed_v9_51.total_volume_remaining.dissect(buffer, index, packet, parent)

  -- Volume: LONG
  index, volume = nse_nsefo_orderentry_nnftrimmed_v9_51.volume.dissect(buffer, index, packet, parent)

  -- Volume Filled Today: LONG
  index, volume_filled_today = nse_nsefo_orderentry_nnftrimmed_v9_51.volume_filled_today.dissect(buffer, index, packet, parent)

  -- Price: LONG
  index, price = nse_nsefo_orderentry_nnftrimmed_v9_51.price.dissect(buffer, index, packet, parent)

  -- Good Till Date: LONG
  index, good_till_date = nse_nsefo_orderentry_nnftrimmed_v9_51.good_till_date.dissect(buffer, index, packet, parent)

  -- Entry Date Time: LONG
  index, entry_date_time = nse_nsefo_orderentry_nnftrimmed_v9_51.entry_date_time.dissect(buffer, index, packet, parent)

  -- Last Modified: LONG
  index, last_modified = nse_nsefo_orderentry_nnftrimmed_v9_51.last_modified.dissect(buffer, index, packet, parent)

  -- St Order Flags: Struct of 15 fields
  index, st_order_flags = nse_nsefo_orderentry_nnftrimmed_v9_51.st_order_flags.dissect(buffer, index, packet, parent)

  -- Branch Id: SHORT
  index, branch_id = nse_nsefo_orderentry_nnftrimmed_v9_51.branch_id.dissect(buffer, index, packet, parent)

  -- Trader Id: LONG
  index, trader_id = nse_nsefo_orderentry_nnftrimmed_v9_51.trader_id.dissect(buffer, index, packet, parent)

  -- Broker Id: CHAR
  index, broker_id = nse_nsefo_orderentry_nnftrimmed_v9_51.broker_id.dissect(buffer, index, packet, parent)

  -- Open Close: CHAR
  index, open_close = nse_nsefo_orderentry_nnftrimmed_v9_51.open_close.dissect(buffer, index, packet, parent)

  -- Settlor: CHAR
  index, settlor = nse_nsefo_orderentry_nnftrimmed_v9_51.settlor.dissect(buffer, index, packet, parent)

  -- Pro Client Indicator: SHORT
  index, pro_client_indicator = nse_nsefo_orderentry_nnftrimmed_v9_51.pro_client_indicator.dissect(buffer, index, packet, parent)

  -- Additional Order Flags: Struct of 5 fields
  index, additional_order_flags = nse_nsefo_orderentry_nnftrimmed_v9_51.additional_order_flags.dissect(buffer, index, packet, parent)

  -- Second Reserved 1: CHAR
  if show.padding then
    index, second_reserved_1 = nse_nsefo_orderentry_nnftrimmed_v9_51.second_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnftrimmed_v9_51.second_reserved_1.size
  end

  -- Filler: LONG
  if show.padding then
    index, filler = nse_nsefo_orderentry_nnftrimmed_v9_51.filler.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnftrimmed_v9_51.filler.size
  end

  -- Nnf Field: DOUBLE
  index, nnf_field = nse_nsefo_orderentry_nnftrimmed_v9_51.nnf_field.dissect(buffer, index, packet, parent)

  -- Time Stamp: LONG LONG
  index, time_stamp = nse_nsefo_orderentry_nnftrimmed_v9_51.time_stamp.dissect(buffer, index, packet, parent)

  -- Pan: CHAR
  index, pan = nse_nsefo_orderentry_nnftrimmed_v9_51.pan.dissect(buffer, index, packet, parent)

  -- Algo Id: LONG
  index, algo_id = nse_nsefo_orderentry_nnftrimmed_v9_51.algo_id.dissect(buffer, index, packet, parent)

  -- Reserved 2: SHORT
  if show.padding then
    index, reserved_2 = nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_2.size
  end

  -- Last Activity Reference: LONG LONG
  index, last_activity_reference = nse_nsefo_orderentry_nnftrimmed_v9_51.last_activity_reference.dissect(buffer, index, packet, parent)

  -- Reserved 52: CHAR
  if show.padding then
    index, reserved_52 = nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_52.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_52.size
  end

  return index
end

-- Dissect: Order Confirmation Trimmed Message
nse_nsefo_orderentry_nnftrimmed_v9_51.order_confirmation_trimmed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.order_confirmation_trimmed_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnftrimmed_v9_51.order_confirmation_trimmed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nsefo_orderentry_nnftrimmed_v9_51.order_confirmation_trimmed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnftrimmed_v9_51.order_confirmation_trimmed_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Modify Cancel Trimmed Message: Trimmed order modification and cancellation requests and
-- their immediate acknowledgement requests

nse_nsefo_orderentry_nnftrimmed_v9_51.order_modify_cancel_trimmed_message = {}

-- Size: Order Modify Cancel Trimmed Message
nse_nsefo_orderentry_nnftrimmed_v9_51.order_modify_cancel_trimmed_message.size =
  nse_nsefo_orderentry_nnftrimmed_v9_51.user_id.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.modified_cancelled_by.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_1.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.token_no.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.contract_desc_tr.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.order_number.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.account_number.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.book_type.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.buy_sell_indicator.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume_remaining.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.total_volume_remaining.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.volume.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.volume_filled_today.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.price.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.good_till_date.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.entry_date_time.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.last_modified.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.st_order_flags.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.branch_id.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.trader_id.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.broker_id.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.open_close.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.settlor.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.pro_client_indicator.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.additional_order_flags.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.second_reserved_1.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.filler.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.nnf_field.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.pan.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.algo_id.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_2.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.last_activity_reference.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_24.size

-- Display: Order Modify Cancel Trimmed Message
nse_nsefo_orderentry_nnftrimmed_v9_51.order_modify_cancel_trimmed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Modify Cancel Trimmed Message
nse_nsefo_orderentry_nnftrimmed_v9_51.order_modify_cancel_trimmed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: LONG
  index, user_id = nse_nsefo_orderentry_nnftrimmed_v9_51.user_id.dissect(buffer, index, packet, parent)

  -- Modified Cancelled By: CHAR
  index, modified_cancelled_by = nse_nsefo_orderentry_nnftrimmed_v9_51.modified_cancelled_by.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_1.size
  end

  -- Token No: LONG
  index, token_no = nse_nsefo_orderentry_nnftrimmed_v9_51.token_no.dissect(buffer, index, packet, parent)

  -- Contract Desc Tr: Struct of 5 fields
  index, contract_desc_tr = nse_nsefo_orderentry_nnftrimmed_v9_51.contract_desc_tr.dissect(buffer, index, packet, parent)

  -- Order Number: DOUBLE
  index, order_number = nse_nsefo_orderentry_nnftrimmed_v9_51.order_number.dissect(buffer, index, packet, parent)

  -- Account Number: CHAR
  index, account_number = nse_nsefo_orderentry_nnftrimmed_v9_51.account_number.dissect(buffer, index, packet, parent)

  -- Book Type: SHORT
  index, book_type = nse_nsefo_orderentry_nnftrimmed_v9_51.book_type.dissect(buffer, index, packet, parent)

  -- Buy Sell Indicator: SHORT
  index, buy_sell_indicator = nse_nsefo_orderentry_nnftrimmed_v9_51.buy_sell_indicator.dissect(buffer, index, packet, parent)

  -- Disclosed Volume: LONG
  index, disclosed_volume = nse_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume.dissect(buffer, index, packet, parent)

  -- Disclosed Volume Remaining: LONG
  index, disclosed_volume_remaining = nse_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume_remaining.dissect(buffer, index, packet, parent)

  -- Total Volume Remaining: LONG
  index, total_volume_remaining = nse_nsefo_orderentry_nnftrimmed_v9_51.total_volume_remaining.dissect(buffer, index, packet, parent)

  -- Volume: LONG
  index, volume = nse_nsefo_orderentry_nnftrimmed_v9_51.volume.dissect(buffer, index, packet, parent)

  -- Volume Filled Today: LONG
  index, volume_filled_today = nse_nsefo_orderentry_nnftrimmed_v9_51.volume_filled_today.dissect(buffer, index, packet, parent)

  -- Price: LONG
  index, price = nse_nsefo_orderentry_nnftrimmed_v9_51.price.dissect(buffer, index, packet, parent)

  -- Good Till Date: LONG
  index, good_till_date = nse_nsefo_orderentry_nnftrimmed_v9_51.good_till_date.dissect(buffer, index, packet, parent)

  -- Entry Date Time: LONG
  index, entry_date_time = nse_nsefo_orderentry_nnftrimmed_v9_51.entry_date_time.dissect(buffer, index, packet, parent)

  -- Last Modified: LONG
  index, last_modified = nse_nsefo_orderentry_nnftrimmed_v9_51.last_modified.dissect(buffer, index, packet, parent)

  -- St Order Flags: Struct of 15 fields
  index, st_order_flags = nse_nsefo_orderentry_nnftrimmed_v9_51.st_order_flags.dissect(buffer, index, packet, parent)

  -- Branch Id: SHORT
  index, branch_id = nse_nsefo_orderentry_nnftrimmed_v9_51.branch_id.dissect(buffer, index, packet, parent)

  -- Trader Id: LONG
  index, trader_id = nse_nsefo_orderentry_nnftrimmed_v9_51.trader_id.dissect(buffer, index, packet, parent)

  -- Broker Id: CHAR
  index, broker_id = nse_nsefo_orderentry_nnftrimmed_v9_51.broker_id.dissect(buffer, index, packet, parent)

  -- Open Close: CHAR
  index, open_close = nse_nsefo_orderentry_nnftrimmed_v9_51.open_close.dissect(buffer, index, packet, parent)

  -- Settlor: CHAR
  index, settlor = nse_nsefo_orderentry_nnftrimmed_v9_51.settlor.dissect(buffer, index, packet, parent)

  -- Pro Client Indicator: SHORT
  index, pro_client_indicator = nse_nsefo_orderentry_nnftrimmed_v9_51.pro_client_indicator.dissect(buffer, index, packet, parent)

  -- Additional Order Flags: Struct of 5 fields
  index, additional_order_flags = nse_nsefo_orderentry_nnftrimmed_v9_51.additional_order_flags.dissect(buffer, index, packet, parent)

  -- Second Reserved 1: CHAR
  if show.padding then
    index, second_reserved_1 = nse_nsefo_orderentry_nnftrimmed_v9_51.second_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnftrimmed_v9_51.second_reserved_1.size
  end

  -- Filler: LONG
  if show.padding then
    index, filler = nse_nsefo_orderentry_nnftrimmed_v9_51.filler.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnftrimmed_v9_51.filler.size
  end

  -- Nnf Field: DOUBLE
  index, nnf_field = nse_nsefo_orderentry_nnftrimmed_v9_51.nnf_field.dissect(buffer, index, packet, parent)

  -- Pan: CHAR
  index, pan = nse_nsefo_orderentry_nnftrimmed_v9_51.pan.dissect(buffer, index, packet, parent)

  -- Algo Id: LONG
  index, algo_id = nse_nsefo_orderentry_nnftrimmed_v9_51.algo_id.dissect(buffer, index, packet, parent)

  -- Reserved 2: SHORT
  if show.padding then
    index, reserved_2 = nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_2.size
  end

  -- Last Activity Reference: LONG LONG
  index, last_activity_reference = nse_nsefo_orderentry_nnftrimmed_v9_51.last_activity_reference.dissect(buffer, index, packet, parent)

  -- Reserved 24: CHAR
  if show.padding then
    index, reserved_24 = nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_24.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_24.size
  end

  return index
end

-- Dissect: Order Modify Cancel Trimmed Message
nse_nsefo_orderentry_nnftrimmed_v9_51.order_modify_cancel_trimmed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.order_modify_cancel_trimmed_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnftrimmed_v9_51.order_modify_cancel_trimmed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nsefo_orderentry_nnftrimmed_v9_51.order_modify_cancel_trimmed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnftrimmed_v9_51.order_modify_cancel_trimmed_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Board Lot In Trimmed Message: Trimmed order entry request, and the same structure sent as an
-- immediate acknowledgement request

nse_nsefo_orderentry_nnftrimmed_v9_51.board_lot_in_trimmed_message = {}

-- Size: Board Lot In Trimmed Message
nse_nsefo_orderentry_nnftrimmed_v9_51.board_lot_in_trimmed_message.size =
  nse_nsefo_orderentry_nnftrimmed_v9_51.user_id.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.reason_code.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.token_no.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.contract_desc_tr.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.account_number.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.book_type.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.buy_sell_indicator.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.volume.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.price.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.good_till_date.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.st_order_flags.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.branch_id.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.trader_id.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.broker_id.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.open_close.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.settlor.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.pro_client_indicator.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.additional_order_flags.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_1.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.filler.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.nnf_field.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.pan.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.algo_id.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_2.size + 
  nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_32.size

-- Display: Board Lot In Trimmed Message
nse_nsefo_orderentry_nnftrimmed_v9_51.board_lot_in_trimmed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Board Lot In Trimmed Message
nse_nsefo_orderentry_nnftrimmed_v9_51.board_lot_in_trimmed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: LONG
  index, user_id = nse_nsefo_orderentry_nnftrimmed_v9_51.user_id.dissect(buffer, index, packet, parent)

  -- Reason Code: SHORT
  index, reason_code = nse_nsefo_orderentry_nnftrimmed_v9_51.reason_code.dissect(buffer, index, packet, parent)

  -- Token No: LONG
  index, token_no = nse_nsefo_orderentry_nnftrimmed_v9_51.token_no.dissect(buffer, index, packet, parent)

  -- Contract Desc Tr: Struct of 5 fields
  index, contract_desc_tr = nse_nsefo_orderentry_nnftrimmed_v9_51.contract_desc_tr.dissect(buffer, index, packet, parent)

  -- Account Number: CHAR
  index, account_number = nse_nsefo_orderentry_nnftrimmed_v9_51.account_number.dissect(buffer, index, packet, parent)

  -- Book Type: SHORT
  index, book_type = nse_nsefo_orderentry_nnftrimmed_v9_51.book_type.dissect(buffer, index, packet, parent)

  -- Buy Sell Indicator: SHORT
  index, buy_sell_indicator = nse_nsefo_orderentry_nnftrimmed_v9_51.buy_sell_indicator.dissect(buffer, index, packet, parent)

  -- Disclosed Volume: LONG
  index, disclosed_volume = nse_nsefo_orderentry_nnftrimmed_v9_51.disclosed_volume.dissect(buffer, index, packet, parent)

  -- Volume: LONG
  index, volume = nse_nsefo_orderentry_nnftrimmed_v9_51.volume.dissect(buffer, index, packet, parent)

  -- Price: LONG
  index, price = nse_nsefo_orderentry_nnftrimmed_v9_51.price.dissect(buffer, index, packet, parent)

  -- Good Till Date: LONG
  index, good_till_date = nse_nsefo_orderentry_nnftrimmed_v9_51.good_till_date.dissect(buffer, index, packet, parent)

  -- St Order Flags: Struct of 15 fields
  index, st_order_flags = nse_nsefo_orderentry_nnftrimmed_v9_51.st_order_flags.dissect(buffer, index, packet, parent)

  -- Branch Id: SHORT
  index, branch_id = nse_nsefo_orderentry_nnftrimmed_v9_51.branch_id.dissect(buffer, index, packet, parent)

  -- Trader Id: LONG
  index, trader_id = nse_nsefo_orderentry_nnftrimmed_v9_51.trader_id.dissect(buffer, index, packet, parent)

  -- Broker Id: CHAR
  index, broker_id = nse_nsefo_orderentry_nnftrimmed_v9_51.broker_id.dissect(buffer, index, packet, parent)

  -- Open Close: CHAR
  index, open_close = nse_nsefo_orderentry_nnftrimmed_v9_51.open_close.dissect(buffer, index, packet, parent)

  -- Settlor: CHAR
  index, settlor = nse_nsefo_orderentry_nnftrimmed_v9_51.settlor.dissect(buffer, index, packet, parent)

  -- Pro Client Indicator: SHORT
  index, pro_client_indicator = nse_nsefo_orderentry_nnftrimmed_v9_51.pro_client_indicator.dissect(buffer, index, packet, parent)

  -- Additional Order Flags: Struct of 5 fields
  index, additional_order_flags = nse_nsefo_orderentry_nnftrimmed_v9_51.additional_order_flags.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_1.size
  end

  -- Filler: LONG
  if show.padding then
    index, filler = nse_nsefo_orderentry_nnftrimmed_v9_51.filler.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnftrimmed_v9_51.filler.size
  end

  -- Nnf Field: DOUBLE
  index, nnf_field = nse_nsefo_orderentry_nnftrimmed_v9_51.nnf_field.dissect(buffer, index, packet, parent)

  -- Pan: CHAR
  index, pan = nse_nsefo_orderentry_nnftrimmed_v9_51.pan.dissect(buffer, index, packet, parent)

  -- Algo Id: LONG
  index, algo_id = nse_nsefo_orderentry_nnftrimmed_v9_51.algo_id.dissect(buffer, index, packet, parent)

  -- Reserved 2: SHORT
  if show.padding then
    index, reserved_2 = nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_2.size
  end

  -- Reserved 32: CHAR
  if show.padding then
    index, reserved_32 = nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_32.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnftrimmed_v9_51.reserved_32.size
  end

  return index
end

-- Dissect: Board Lot In Trimmed Message
nse_nsefo_orderentry_nnftrimmed_v9_51.board_lot_in_trimmed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.board_lot_in_trimmed_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnftrimmed_v9_51.board_lot_in_trimmed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nsefo_orderentry_nnftrimmed_v9_51.board_lot_in_trimmed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnftrimmed_v9_51.board_lot_in_trimmed_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message Payload: Branch

nse_nsefo_orderentry_nnftrimmed_v9_51.message_payload = {}

-- Dispatch: Message Payload
nse_nsefo_orderentry_nnftrimmed_v9_51.message_payload.dispatch = {
  [20000] = nse_nsefo_orderentry_nnftrimmed_v9_51.board_lot_in_trimmed_message.dissect,
  [20400] = nse_nsefo_orderentry_nnftrimmed_v9_51.board_lot_in_trimmed_message.dissect,
  [20040] = nse_nsefo_orderentry_nnftrimmed_v9_51.order_modify_cancel_trimmed_message.dissect,
  [20060] = nse_nsefo_orderentry_nnftrimmed_v9_51.order_modify_cancel_trimmed_message.dissect,
  [20070] = nse_nsefo_orderentry_nnftrimmed_v9_51.order_modify_cancel_trimmed_message.dissect,
  [20402] = nse_nsefo_orderentry_nnftrimmed_v9_51.order_modify_cancel_trimmed_message.dissect,
  [20404] = nse_nsefo_orderentry_nnftrimmed_v9_51.order_modify_cancel_trimmed_message.dissect,
  [20073] = nse_nsefo_orderentry_nnftrimmed_v9_51.order_confirmation_trimmed_message.dissect,
  [20074] = nse_nsefo_orderentry_nnftrimmed_v9_51.order_confirmation_trimmed_message.dissect,
  [20075] = nse_nsefo_orderentry_nnftrimmed_v9_51.order_confirmation_trimmed_message.dissect,
  [20222] = nse_nsefo_orderentry_nnftrimmed_v9_51.trade_confirmation_trimmed_message.dissect,
  [20401] = nse_nsefo_orderentry_nnftrimmed_v9_51.quick_acknowledgement_message.dissect,
  [20403] = nse_nsefo_orderentry_nnftrimmed_v9_51.quick_acknowledgement_message.dissect,
  [20405] = nse_nsefo_orderentry_nnftrimmed_v9_51.quick_acknowledgement_message.dissect,
  [20407] = nse_nsefo_orderentry_nnftrimmed_v9_51.quick_acknowledgement_message.dissect,
  [20409] = nse_nsefo_orderentry_nnftrimmed_v9_51.quick_acknowledgement_message.dissect,
  [20411] = nse_nsefo_orderentry_nnftrimmed_v9_51.quick_acknowledgement_message.dissect,
  [20413] = nse_nsefo_orderentry_nnftrimmed_v9_51.quick_acknowledgement_message.dissect,
  [20415] = nse_nsefo_orderentry_nnftrimmed_v9_51.quick_acknowledgement_message.dissect,
  [20417] = nse_nsefo_orderentry_nnftrimmed_v9_51.quick_acknowledgement_message.dissect,
}

-- Dissect: Message Payload
nse_nsefo_orderentry_nnftrimmed_v9_51.message_payload.dissect = function(buffer, offset, packet, parent, transaction_code)
  local dissect = nse_nsefo_orderentry_nnftrimmed_v9_51.message_payload.dispatch[transaction_code]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message: Nnf trimmed message

nse_nsefo_orderentry_nnftrimmed_v9_51.message = {}

-- Display: Message
nse_nsefo_orderentry_nnftrimmed_v9_51.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
nse_nsefo_orderentry_nnftrimmed_v9_51.message.fields = function(buffer, offset, packet, parent, size_of_message)
  local index = offset

  -- Transaction Code: SHORT
  index, transaction_code = nse_nsefo_orderentry_nnftrimmed_v9_51.transaction_code.dissect(buffer, index, packet, parent)

  -- Message Payload: Runtime Type with 5 branches
  index = nse_nsefo_orderentry_nnftrimmed_v9_51.message_payload.dissect(buffer, index, packet, parent, transaction_code)

  return index
end

-- Dissect: Message
nse_nsefo_orderentry_nnftrimmed_v9_51.message.dissect = function(buffer, offset, packet, parent, size_of_message)
  local index = offset + size_of_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.fields.message, buffer(offset, 0))
    local decoded, failure = pcall(nse_nsefo_orderentry_nnftrimmed_v9_51.message.fields, bounded, offset, packet, parent, size_of_message)
    if not decoded then
      undecoded(failure, parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nse_nsefo_orderentry_nnftrimmed_v9_51.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end
    tree.set_len(parent, size_of_message)
    local display = nse_nsefo_orderentry_nnftrimmed_v9_51.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nse_nsefo_orderentry_nnftrimmed_v9_51.message.fields, bounded, offset, packet, parent, size_of_message)
    if not decoded then
      undecoded(failure, parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nse_nsefo_orderentry_nnftrimmed_v9_51.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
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
  local sizes = { [20000] = 155, [20400] = 155, [20040] = 183, [20060] = 183, [20070] = 183, [20402] = 183, [20404] = 183, [20073] = 237, [20074] = 237, [20075] = 237, [20222] = 227, [20401] = 22, [20403] = 22, [20405] = 22, [20407] = 22, [20409] = 22, [20411] = 22, [20413] = 22, [20415] = 22, [20417] = 22 }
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

-- ***********************************************************************
-- Packet: NnfTrimmed Tcp block of one or more messages

nse_nsefo_orderentry_nnftrimmed_v9_51.packet = {}

-- Verify required size of Tcp packet
nse_nsefo_orderentry_nnftrimmed_v9_51.packet.requiredsize = function(buffer)
  return buffer:len() >= nse_nsefo_orderentry_nnftrimmed_v9_51.transaction_code.size
end

-- Dissect Packet
nse_nsefo_orderentry_nnftrimmed_v9_51.packet.dissect = function(buffer, packet, parent)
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
      index = nse_nsefo_orderentry_nnftrimmed_v9_51.message.dissect(frame, index, packet, parent, size_of_message)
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
function omi_nse_nsefo_orderentry_nnftrimmed_v9_51.init()
end

-- Dissector for Nse NseFo OrderEntry NnfTrimmed 9.51
function omi_nse_nsefo_orderentry_nnftrimmed_v9_51.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nse_nsefo_orderentry_nnftrimmed_v9_51.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_nse_nsefo_orderentry_nnftrimmed_v9_51, buffer(), omi_nse_nsefo_orderentry_nnftrimmed_v9_51.description, "("..buffer:len().." Bytes)")
  return nse_nsefo_orderentry_nnftrimmed_v9_51.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
nse_nsefo_orderentry_nnftrimmed_v9_51.packet.fingerprint = function(buffer)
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

-- Dissector Heuristic for Nse NseFo OrderEntry NnfTrimmed 9.51 (Tcp)
local function omi_nse_nsefo_orderentry_nnftrimmed_v9_51_tcp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nse_nsefo_orderentry_nnftrimmed_v9_51.packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp packet message dispatch
  if not nse_nsefo_orderentry_nnftrimmed_v9_51.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nse_nsefo_orderentry_nnftrimmed_v9_51
  omi_nse_nsefo_orderentry_nnftrimmed_v9_51.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Nse NseFo OrderEntry NnfTrimmed 9.51
omi_nse_nsefo_orderentry_nnftrimmed_v9_51:register_heuristic("tcp", omi_nse_nsefo_orderentry_nnftrimmed_v9_51_tcp_heuristic)

-- Register Nse NseFo OrderEntry NnfTrimmed 9.51 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_nse_nsefo_orderentry_nnftrimmed_v9_51)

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
