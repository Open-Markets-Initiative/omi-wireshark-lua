-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Iex IexEquities DeepPlus Snap 1.06 Protocol
local omi_iex_iexequities_deepplus_snap_v1_06 = Proto("Omi.Iex.IexEquities.DeepPlus.Snap.v1.06", "Iex IexEquities DeepPlus Snap 1.06")

-- Protocol table
local iex_iexequities_deepplus_snap_v1_06 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Iex IexEquities DeepPlus Snap 1.06 Fields
omi_iex_iexequities_deepplus_snap_v1_06.fields.adjusted_poc_price = ProtoField.new("Adjusted Poc Price", "iex.iexequities.deepplus.snap.v1.06.adjustedpocprice", ftypes.DOUBLE, nil, nil, nil, "Corporate action adjusted previous official closing price")
omi_iex_iexequities_deepplus_snap_v1_06.fields.authentication_token = ProtoField.new("Authentication Token", "iex.iexequities.deepplus.snap.v1.06.authenticationtoken", ftypes.STRING, nil, nil, nil, "Token supplied by Iex Market Ops, left justified and space padded on the right")
omi_iex_iexequities_deepplus_snap_v1_06.fields.channel_id = ProtoField.new("Channel Id", "iex.iexequities.deepplus.snap.v1.06.channelid", ftypes.UINT32, nil, nil, nil, "Channel identifier from the Deep Plus feed IexTp header")
omi_iex_iexequities_deepplus_snap_v1_06.fields.detail = ProtoField.new("Detail", "iex.iexequities.deepplus.snap.v1.06.detail", ftypes.STRING, nil, nil, nil, "Detail of the Reg. SHO short sale price test restriction status")
omi_iex_iexequities_deepplus_snap_v1_06.fields.etp = ProtoField.new("Etp", "iex.iexequities.deepplus.snap.v1.06.etp", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20, "Symbol is an ETP")
omi_iex_iexequities_deepplus_snap_v1_06.fields.extended_hours = ProtoField.new("Extended Hours", "iex.iexequities.deepplus.snap.v1.06.extendedhours", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40, "Extended Hours Trade")
omi_iex_iexequities_deepplus_snap_v1_06.fields.first_message_sequence_number = ProtoField.new("First Message Sequence Number", "iex.iexequities.deepplus.snap.v1.06.firstmessagesequencenumber", ftypes.INT64, nil, nil, nil, "Sequence of the first message in the segment")
omi_iex_iexequities_deepplus_snap_v1_06.fields.iex_tp_message_block_length = ProtoField.new("Iex Tp Message Block Length", "iex.iexequities.deepplus.snap.v1.06.iextpmessageblocklength", ftypes.UINT16, nil, nil, nil, "Length in bytes of the IexTp message block that follows this field: the IexTp Message Length field and the message")
omi_iex_iexequities_deepplus_snap_v1_06.fields.iex_tp_message_length = ProtoField.new("Iex Tp Message Length", "iex.iexequities.deepplus.snap.v1.06.iextpmessagelength", ftypes.UINT16, nil, nil, nil, "Length of the wrapped Deep Plus message in bytes not including this field")
omi_iex_iexequities_deepplus_snap_v1_06.fields.iex_tp_message_type = ProtoField.new("Iex Tp Message Type", "iex.iexequities.deepplus.snap.v1.06.iextpmessagetype", ftypes.STRING, nil, nil, nil, "Code identifying the wrapped Deep Plus message type")
omi_iex_iexequities_deepplus_snap_v1_06.fields.iextp_header = ProtoField.new("Iextp Header", "iex.iexequities.deepplus.snap.v1.06.iextpheader", ftypes.STRING, nil, nil, nil, "IexTp header of the wrapped feed message")
omi_iex_iexequities_deepplus_snap_v1_06.fields.intermarket_sweep = ProtoField.new("Intermarket Sweep", "iex.iexequities.deepplus.snap.v1.06.intermarketsweep", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80, "Intermarket Sweep Order")
omi_iex_iexequities_deepplus_snap_v1_06.fields.luld_tier = ProtoField.new("Luld Tier", "iex.iexequities.deepplus.snap.v1.06.luldtier", ftypes.UINT8, nil, nil, nil, "Indicates which Limit Up-Limit Down price band calculation parameter is to be used")
omi_iex_iexequities_deepplus_snap_v1_06.fields.message_count = ProtoField.new("Message Count", "iex.iexequities.deepplus.snap.v1.06.messagecount", ftypes.UINT16, nil, nil, nil, "Number of messages in the payload")
omi_iex_iexequities_deepplus_snap_v1_06.fields.message_length = ProtoField.new("Message Length", "iex.iexequities.deepplus.snap.v1.06.messagelength", ftypes.UINT16, nil, nil, nil, "Length of message in bytes not including this field")
omi_iex_iexequities_deepplus_snap_v1_06.fields.message_protocol_id = ProtoField.new("Message Protocol Id", "iex.iexequities.deepplus.snap.v1.06.messageprotocolid", ftypes.UINT16, nil, nil, nil, "Unique identifier of the higher layer protocol")
omi_iex_iexequities_deepplus_snap_v1_06.fields.message_type = ProtoField.new("Message Type", "iex.iexequities.deepplus.snap.v1.06.messagetype", ftypes.STRING, nil, nil, nil, "Code identifying this message type")
omi_iex_iexequities_deepplus_snap_v1_06.fields.minimum_sequence_number = ProtoField.new("Minimum Sequence Number", "iex.iexequities.deepplus.snap.v1.06.minimumsequencenumber", ftypes.INT64, nil, nil, nil, "Minimum sequence number useable by the client, zero returns the latest snapshot available")
omi_iex_iexequities_deepplus_snap_v1_06.fields.modify_flags = ProtoField.new("Modify Flags", "iex.iexequities.deepplus.snap.v1.06.modifyflags", ftypes.STRING)
omi_iex_iexequities_deepplus_snap_v1_06.fields.odd_lot = ProtoField.new("Odd Lot", "iex.iexequities.deepplus.snap.v1.06.oddlot", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20)
omi_iex_iexequities_deepplus_snap_v1_06.fields.operational_halt_status = ProtoField.new("Operational Halt Status", "iex.iexequities.deepplus.snap.v1.06.operationalhaltstatus", ftypes.STRING, nil, nil, nil, "Operational halt status identifier")
omi_iex_iexequities_deepplus_snap_v1_06.fields.order_id = ProtoField.new("Order Id", "iex.iexequities.deepplus.snap.v1.06.orderid", ftypes.INT64, nil, nil, nil, "Order ID of new order")
omi_iex_iexequities_deepplus_snap_v1_06.fields.order_id_reference = ProtoField.new("Order Id Reference", "iex.iexequities.deepplus.snap.v1.06.orderidreference", ftypes.INT64, nil, nil, nil, "Order ID of the referenced order")
omi_iex_iexequities_deepplus_snap_v1_06.fields.payload_length = ProtoField.new("Payload Length", "iex.iexequities.deepplus.snap.v1.06.payloadlength", ftypes.UINT16, nil, nil, nil, "Byte length of the payload")
omi_iex_iexequities_deepplus_snap_v1_06.fields.price = ProtoField.new("Price", "iex.iexequities.deepplus.snap.v1.06.price", ftypes.DOUBLE, nil, nil, nil, "Booking price on the IEX Order Book")
omi_iex_iexequities_deepplus_snap_v1_06.fields.priority = ProtoField.new("Priority", "iex.iexequities.deepplus.snap.v1.06.priority", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Order Priority")
omi_iex_iexequities_deepplus_snap_v1_06.fields.reason = ProtoField.new("Reason", "iex.iexequities.deepplus.snap.v1.06.reason", ftypes.STRING, nil, nil, nil, "Reason for the trading status change")
omi_iex_iexequities_deepplus_snap_v1_06.fields.reject_reason_code = ProtoField.new("Reject Reason Code", "iex.iexequities.deepplus.snap.v1.06.rejectreasoncode", ftypes.STRING, nil, nil, nil, "Reason the Snapshot Request was rejected")
omi_iex_iexequities_deepplus_snap_v1_06.fields.reserved = ProtoField.new("Reserved", "iex.iexequities.deepplus.snap.v1.06.reserved", ftypes.BYTES, nil, nil, nil, "Reserved byte")
omi_iex_iexequities_deepplus_snap_v1_06.fields.reserved_1 = ProtoField.new("Reserved 1", "iex.iexequities.deepplus.snap.v1.06.reserved1", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_iex_iexequities_deepplus_snap_v1_06.fields.retail_liquidity_indicator = ProtoField.new("Retail Liquidity Indicator", "iex.iexequities.deepplus.snap.v1.06.retailliquidityindicator", ftypes.STRING, nil, nil, nil, "Retail Liquidity Indicator identifier")
omi_iex_iexequities_deepplus_snap_v1_06.fields.round_lot_size = ProtoField.new("Round Lot Size", "iex.iexequities.deepplus.snap.v1.06.roundlotsize", ftypes.UINT32, nil, nil, nil, "Number of shares that represent a round lot")
omi_iex_iexequities_deepplus_snap_v1_06.fields.sale_condition_flags = ProtoField.new("Sale Condition Flags", "iex.iexequities.deepplus.snap.v1.06.saleconditionflags", ftypes.STRING)
omi_iex_iexequities_deepplus_snap_v1_06.fields.security_directory_flags = ProtoField.new("Security Directory Flags", "iex.iexequities.deepplus.snap.v1.06.securitydirectoryflags", ftypes.STRING)
omi_iex_iexequities_deepplus_snap_v1_06.fields.security_event = ProtoField.new("Security Event", "iex.iexequities.deepplus.snap.v1.06.securityevent", ftypes.STRING, nil, nil, nil, "Security event identifier")
omi_iex_iexequities_deepplus_snap_v1_06.fields.send_time_utc = ProtoField.new("Send Time", "iex.iexequities.deepplus.snap.v1.06.sendtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Send time of segment")
omi_iex_iexequities_deepplus_snap_v1_06.fields.send_time = ProtoField.new("Send Time", "iex.iexequities.deepplus.snap.v1.06.sendtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Send time of segment")
omi_iex_iexequities_deepplus_snap_v1_06.fields.session_id = ProtoField.new("Session Id", "iex.iexequities.deepplus.snap.v1.06.sessionid", ftypes.UINT32, nil, nil, nil, "Session identifier from the Deep Plus feed IexTp header")
omi_iex_iexequities_deepplus_snap_v1_06.fields.short_sale_price_test_status = ProtoField.new("Short Sale Price Test Status", "iex.iexequities.deepplus.snap.v1.06.shortsalepriceteststatus", ftypes.UINT8, nil, nil, nil, "Reg. SHO short sale price test restriction status")
omi_iex_iexequities_deepplus_snap_v1_06.fields.side = ProtoField.new("Side", "iex.iexequities.deepplus.snap.v1.06.side", ftypes.STRING, nil, nil, nil, "Side of order")
omi_iex_iexequities_deepplus_snap_v1_06.fields.single_price_cross_trade = ProtoField.new("Single Price Cross Trade", "iex.iexequities.deepplus.snap.v1.06.singlepricecrosstrade", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08, "Trade resulting from a single-price cross")
omi_iex_iexequities_deepplus_snap_v1_06.fields.size = ProtoField.new("Size", "iex.iexequities.deepplus.snap.v1.06.size", ftypes.UINT32, nil, nil, nil, "Quoted size")
omi_iex_iexequities_deepplus_snap_v1_06.fields.snapshot_length = ProtoField.new("Snapshot Length", "iex.iexequities.deepplus.snap.v1.06.snapshotlength", ftypes.INT64, nil, nil, nil, "Length in bytes of the complete Snapshot Response including the Snapshot Start message, all Snapshot Data messages, and the Snapshot End message")
omi_iex_iexequities_deepplus_snap_v1_06.fields.snapshot_sequence_number = ProtoField.new("Snapshot Sequence Number", "iex.iexequities.deepplus.snap.v1.06.snapshotsequencenumber", ftypes.INT64, nil, nil, nil, "Sequence at which the snapshot was created")
omi_iex_iexequities_deepplus_snap_v1_06.fields.stream_offset = ProtoField.new("Stream Offset", "iex.iexequities.deepplus.snap.v1.06.streamoffset", ftypes.INT64, nil, nil, nil, "Byte offset of the data stream")
omi_iex_iexequities_deepplus_snap_v1_06.fields.symbol = ProtoField.new("Symbol", "iex.iexequities.deepplus.snap.v1.06.symbol", ftypes.STRING, nil, nil, nil, "Security identifier")
omi_iex_iexequities_deepplus_snap_v1_06.fields.system_event = ProtoField.new("System Event", "iex.iexequities.deepplus.snap.v1.06.systemevent", ftypes.STRING, nil, nil, nil, "System event identifier")
omi_iex_iexequities_deepplus_snap_v1_06.fields.test_security = ProtoField.new("Test Security", "iex.iexequities.deepplus.snap.v1.06.testsecurity", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80, "Symbol is a test security")
omi_iex_iexequities_deepplus_snap_v1_06.fields.timestamp_utc = ProtoField.new("Timestamp", "iex.iexequities.deepplus.snap.v1.06.timestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time stamp of the system event")
omi_iex_iexequities_deepplus_snap_v1_06.fields.timestamp = ProtoField.new("Timestamp", "iex.iexequities.deepplus.snap.v1.06.timestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time stamp of the system event")
omi_iex_iexequities_deepplus_snap_v1_06.fields.trade_id = ProtoField.new("Trade Id", "iex.iexequities.deepplus.snap.v1.06.tradeid", ftypes.INT64, nil, nil, nil, "IEX Generated Identifier")
omi_iex_iexequities_deepplus_snap_v1_06.fields.trade_through_exempt = ProtoField.new("Trade Through Exempt", "iex.iexequities.deepplus.snap.v1.06.tradethroughexempt", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10, "Trade is not subject to Rule 611")
omi_iex_iexequities_deepplus_snap_v1_06.fields.trading_status = ProtoField.new("Trading Status", "iex.iexequities.deepplus.snap.v1.06.tradingstatus", ftypes.STRING, nil, nil, nil, "Trading status identifier")
omi_iex_iexequities_deepplus_snap_v1_06.fields.unused_3 = ProtoField.new("Unused 3", "iex.iexequities.deepplus.snap.v1.06.unused3", ftypes.UINT8, nil, base.DEC, 0x07, "Unused")
omi_iex_iexequities_deepplus_snap_v1_06.fields.unused_5 = ProtoField.new("Unused 5", "iex.iexequities.deepplus.snap.v1.06.unused5", ftypes.UINT8, nil, base.DEC, 0x1F, "Unused")
omi_iex_iexequities_deepplus_snap_v1_06.fields.unused_7 = ProtoField.new("Unused 7", "iex.iexequities.deepplus.snap.v1.06.unused7", ftypes.UINT8, nil, base.DEC, 0xFE, "Unused")
omi_iex_iexequities_deepplus_snap_v1_06.fields.version = ProtoField.new("Version", "iex.iexequities.deepplus.snap.v1.06.version", ftypes.UINT8, nil, nil, nil, "Version of transport specification")
omi_iex_iexequities_deepplus_snap_v1_06.fields.when_issued = ProtoField.new("When Issued", "iex.iexequities.deepplus.snap.v1.06.whenissued", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40, "Symbol is a when issued security")

-- Iex IexEquities DeepPlus Snap 1.06 Framing
omi_iex_iexequities_deepplus_snap_v1_06.fields.message = ProtoField.new("Message", "iex.iexequities.deepplus.snap.v1.06.message", ftypes.STRING, nil, nil, nil, "Snap message")
omi_iex_iexequities_deepplus_snap_v1_06.fields.message_header = ProtoField.new("Message Header", "iex.iexequities.deepplus.snap.v1.06.messageheader", ftypes.STRING, nil, nil, nil, "Snap message header")
omi_iex_iexequities_deepplus_snap_v1_06.fields.packet = ProtoField.new("Packet", "iex.iexequities.deepplus.snap.v1.06.packet", ftypes.STRING, nil, nil, nil, "Snap Tcp Packet")

-- Iex IexEquities DeepPlus 1.06 Application Messages
omi_iex_iexequities_deepplus_snap_v1_06.fields.add_order_message = ProtoField.new("Add Order Message", "iex.iexequities.deepplus.snap.v1.06.addordermessage", ftypes.STRING, nil, nil, nil, "A displayed order that has been added to the IEX Book")
omi_iex_iexequities_deepplus_snap_v1_06.fields.clear_book_message = ProtoField.new("Clear Book Message", "iex.iexequities.deepplus.snap.v1.06.clearbookmessage", ftypes.STRING, nil, nil, nil, "This message is used to indicate that the IEX Book for a symbol has been cleared of all orders")
omi_iex_iexequities_deepplus_snap_v1_06.fields.error_response_message = ProtoField.new("Error Response Message", "iex.iexequities.deepplus.snap.v1.06.errorresponsemessage", ftypes.STRING, nil, nil, nil, "Sent by the Deep Plus Snap server to the client when a Snapshot Request is rejected")
omi_iex_iexequities_deepplus_snap_v1_06.fields.operational_halt_status_message = ProtoField.new("Operational Halt Status Message", "iex.iexequities.deepplus.snap.v1.06.operationalhaltstatusmessage", ftypes.STRING, nil, nil, nil, "The Exchange may suspend trading of one or more securities on IEX for operational reasons and indicates such operational halt using the Operational Halt Status Message.")
omi_iex_iexequities_deepplus_snap_v1_06.fields.order_delete_message = ProtoField.new("Order Delete Message", "iex.iexequities.deepplus.snap.v1.06.orderdeletemessage", ftypes.STRING, nil, nil, nil, "A displayed order that was removed from the IEX Book")
omi_iex_iexequities_deepplus_snap_v1_06.fields.order_executed_message = ProtoField.new("Order Executed Message", "iex.iexequities.deepplus.snap.v1.06.orderexecutedmessage", ftypes.STRING, nil, nil, nil, "A displayed order that was executed against")
omi_iex_iexequities_deepplus_snap_v1_06.fields.order_modify_message = ProtoField.new("Order Modify Message", "iex.iexequities.deepplus.snap.v1.06.ordermodifymessage", ftypes.STRING, nil, nil, nil, "A displayed order that had its Price, Size, or Priority component changed as a result of user or system action")
omi_iex_iexequities_deepplus_snap_v1_06.fields.retail_liquidity_indicator_message = ProtoField.new("Retail Liquidity Indicator Message", "iex.iexequities.deepplus.snap.v1.06.retailliquidityindicatormessage", ftypes.STRING, nil, nil, nil, "broadcasts a real-time Retail Liquidity Indicator Message each time there is an update to IEX's eligible retail liquidity interest during the trading day")
omi_iex_iexequities_deepplus_snap_v1_06.fields.security_directory_message = ProtoField.new("Security Directory Message", "iex.iexequities.deepplus.snap.v1.06.securitydirectorymessage", ftypes.STRING, nil, nil, nil, "The System Event Message is used to indicate events that apply to the market or the data feed.")
omi_iex_iexequities_deepplus_snap_v1_06.fields.security_event_message = ProtoField.new("Security Event Message", "iex.iexequities.deepplus.snap.v1.06.securityeventmessage", ftypes.STRING, nil, nil, nil, "The Security Event Message is used to indicate events that apply to a security")
omi_iex_iexequities_deepplus_snap_v1_06.fields.short_sale_price_test_status_message = ProtoField.new("Short Sale Price Test Status Message", "iex.iexequities.deepplus.snap.v1.06.shortsalepriceteststatusmessage", ftypes.STRING, nil, nil, nil, "The Short Sale Price Test Message is used to indicate when a short sale price test restriction is in effect for a security.")
omi_iex_iexequities_deepplus_snap_v1_06.fields.snapshot_data_message = ProtoField.new("Snapshot Data Message", "iex.iexequities.deepplus.snap.v1.06.snapshotdatamessage", ftypes.STRING, nil, nil, nil, "Carries one complete Deep Plus feed message wrapped with an IexTp header providing Deep Plus feed sequencing and timing information")
omi_iex_iexequities_deepplus_snap_v1_06.fields.snapshot_end_message = ProtoField.new("Snapshot End Message", "iex.iexequities.deepplus.snap.v1.06.snapshotendmessage", ftypes.STRING, nil, nil, nil, "Final message of a Snapshot Response, carries the sequence number at which the snapshot was created")
omi_iex_iexequities_deepplus_snap_v1_06.fields.snapshot_request_message = ProtoField.new("Snapshot Request Message", "iex.iexequities.deepplus.snap.v1.06.snapshotrequestmessage", ftypes.STRING, nil, nil, nil, "The Snapshot Request message is sent from the client to the Deep Plus Snap server to authenticate and request a Snapshot Response")
omi_iex_iexequities_deepplus_snap_v1_06.fields.snapshot_start_message = ProtoField.new("Snapshot Start Message", "iex.iexequities.deepplus.snap.v1.06.snapshotstartmessage", ftypes.STRING, nil, nil, nil, "First message of a Snapshot Response sent from the Deep Plus Snap server when a Snapshot Request is successful")
omi_iex_iexequities_deepplus_snap_v1_06.fields.system_event_message = ProtoField.new("System Event Message", "iex.iexequities.deepplus.snap.v1.06.systemeventmessage", ftypes.STRING, nil, nil, nil, "The System Event Message is used to indicate events that apply to the market or the data feed.")
omi_iex_iexequities_deepplus_snap_v1_06.fields.trade_break_message = ProtoField.new("Trade Break Message", "iex.iexequities.deepplus.snap.v1.06.tradebreakmessage", ftypes.STRING, nil, nil, nil, "Trade Break Messages are sent when an execution on IEX is broken on that same trading day")
omi_iex_iexequities_deepplus_snap_v1_06.fields.trade_message = ProtoField.new("Trade Message", "iex.iexequities.deepplus.snap.v1.06.trademessage", ftypes.STRING, nil, nil, nil, "A non-displayed order on the book that executed against another non-displayed order on the book")
omi_iex_iexequities_deepplus_snap_v1_06.fields.trading_status_message = ProtoField.new("Trading Status Message", "iex.iexequities.deepplus.snap.v1.06.tradingstatusmessage", ftypes.STRING, nil, nil, nil, "The Trading Status Message is used to indicate the current trading status of a security.")

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_iex_iexequities_deepplus_snap_v1_06.experts.undecoded = ProtoExpert.new("iex.iexequities.deepplus.snap.v1.06.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_iex_iexequities_deepplus_snap_v1_06.experts.trailing_bytes = ProtoExpert.new("iex.iexequities.deepplus.snap.v1.06.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_iex_iexequities_deepplus_snap_v1_06.experts.message_length_too_small = ProtoExpert.new("iex.iexequities.deepplus.snap.v1.06.messagelengthtoosmall", "Message Length too small to reach the end of its Message Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Iex IexEquities DeepPlus Snap 1.06 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
iex_iexequities_deepplus_snap_v1_06.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Iex IexEquities DeepPlus Snap 1.06 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.padding = false

-- Register Iex IexEquities DeepPlus Snap 1.06 Show Options
omi_iex_iexequities_deepplus_snap_v1_06.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_iex_iexequities_deepplus_snap_v1_06.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_iex_iexequities_deepplus_snap_v1_06.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_iex_iexequities_deepplus_snap_v1_06.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")

omi_iex_iexequities_deepplus_snap_v1_06.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_iex_iexequities_deepplus_snap_v1_06.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_iex_iexequities_deepplus_snap_v1_06.prefs.show_application_messages then
    show.application_messages = omi_iex_iexequities_deepplus_snap_v1_06.prefs.show_application_messages
  end
  if show.headers ~= omi_iex_iexequities_deepplus_snap_v1_06.prefs.show_headers then
    show.headers = omi_iex_iexequities_deepplus_snap_v1_06.prefs.show_headers
  end
  if show.padding ~= omi_iex_iexequities_deepplus_snap_v1_06.prefs.show_padding then
    show.padding = omi_iex_iexequities_deepplus_snap_v1_06.prefs.show_padding
  end
  if show.structs ~= omi_iex_iexequities_deepplus_snap_v1_06.prefs.show_structs then
    show.structs = omi_iex_iexequities_deepplus_snap_v1_06.prefs.show_structs
  end
  if iex_iexequities_deepplus_snap_v1_06.timestamp_format ~= omi_iex_iexequities_deepplus_snap_v1_06.prefs.timestamp_format then
    iex_iexequities_deepplus_snap_v1_06.timestamp_format = omi_iex_iexequities_deepplus_snap_v1_06.prefs.timestamp_format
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
-- Iex IexEquities DeepPlus Snap 1.06 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Adjusted Poc Price: Corporate action adjusted previous official closing price

iex_iexequities_deepplus_snap_v1_06.adjusted_poc_price = {}

-- Size: Adjusted Poc Price
iex_iexequities_deepplus_snap_v1_06.adjusted_poc_price.size = 8

-- Parse: Adjusted Poc Price
iex_iexequities_deepplus_snap_v1_06.adjusted_poc_price.parse = TvbRange.le_int64

-- Display: Adjusted Poc Price
iex_iexequities_deepplus_snap_v1_06.adjusted_poc_price.display = function(value)
  return "Adjusted Poc Price: "..value
end

-- Translate: Adjusted Poc Price
iex_iexequities_deepplus_snap_v1_06.adjusted_poc_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Adjusted Poc Price
iex_iexequities_deepplus_snap_v1_06.adjusted_poc_price.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deepplus_snap_v1_06.adjusted_poc_price.size
  local range = buffer(offset, length)
  local raw = iex_iexequities_deepplus_snap_v1_06.adjusted_poc_price.parse(range)
  local value = iex_iexequities_deepplus_snap_v1_06.adjusted_poc_price.translate(raw)
  local display = iex_iexequities_deepplus_snap_v1_06.adjusted_poc_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.adjusted_poc_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Authentication Token: Token supplied by Iex Market Ops, left justified and space padded on the
-- right

iex_iexequities_deepplus_snap_v1_06.authentication_token = {}

-- Size: Authentication Token
iex_iexequities_deepplus_snap_v1_06.authentication_token.size = 40

-- Display: Authentication Token
iex_iexequities_deepplus_snap_v1_06.authentication_token.display = function(value)
  return "Authentication Token: "..value
end

-- Dissect: Authentication Token
iex_iexequities_deepplus_snap_v1_06.authentication_token.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deepplus_snap_v1_06.authentication_token.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = iex_iexequities_deepplus_snap_v1_06.authentication_token.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.authentication_token, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Channel Id: Channel identifier from the Deep Plus feed IexTp header

iex_iexequities_deepplus_snap_v1_06.channel_id = {}

-- Size: Channel Id
iex_iexequities_deepplus_snap_v1_06.channel_id.size = 4

-- Parse: Channel Id
iex_iexequities_deepplus_snap_v1_06.channel_id.parse = TvbRange.le_uint

-- Display: Channel Id
iex_iexequities_deepplus_snap_v1_06.channel_id.display = function(value)
  return "Channel Id: "..value
end

-- Dissect: Channel Id
iex_iexequities_deepplus_snap_v1_06.channel_id.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deepplus_snap_v1_06.channel_id.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deepplus_snap_v1_06.channel_id.parse(range)
  local display = iex_iexequities_deepplus_snap_v1_06.channel_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.channel_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Detail: Detail of the Reg. SHO short sale price test restriction status

iex_iexequities_deepplus_snap_v1_06.detail = {}

-- Size: Detail
iex_iexequities_deepplus_snap_v1_06.detail.size = 1

-- Parse: Detail
iex_iexequities_deepplus_snap_v1_06.detail.parse = TvbRange.string

-- Display: Detail
iex_iexequities_deepplus_snap_v1_06.detail.display = function(value)
  if value == " " then
    return "Detail: No Price Test In Place (<whitespace>)"
  end
  if value == "A" then
    return "Detail: Short Sale Price Test Restriction In Effect Due To An Intraday Price Drop In The Security (A)"
  end
  if value == "C" then
    return "Detail: Short Sale Price Test Restriction Remains In Effect From Prior Day (C)"
  end
  if value == "D" then
    return "Detail: Short Sale Price Test Restriction Deactivated (D)"
  end
  if value == "N" then
    return "Detail: Not Available (N)"
  end

  return "Detail: Unknown("..value..")"
end

-- Dissect: Detail
iex_iexequities_deepplus_snap_v1_06.detail.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deepplus_snap_v1_06.detail.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deepplus_snap_v1_06.detail.parse(range)
  local display = iex_iexequities_deepplus_snap_v1_06.detail.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.detail, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- First Message Sequence Number: Sequence of the first message in the segment

iex_iexequities_deepplus_snap_v1_06.first_message_sequence_number = {}

-- Size: First Message Sequence Number
iex_iexequities_deepplus_snap_v1_06.first_message_sequence_number.size = 8

-- Parse: First Message Sequence Number
iex_iexequities_deepplus_snap_v1_06.first_message_sequence_number.parse = TvbRange.le_int64

-- Display: First Message Sequence Number
iex_iexequities_deepplus_snap_v1_06.first_message_sequence_number.display = function(value)
  return "First Message Sequence Number: "..value
end

-- Dissect: First Message Sequence Number
iex_iexequities_deepplus_snap_v1_06.first_message_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deepplus_snap_v1_06.first_message_sequence_number.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deepplus_snap_v1_06.first_message_sequence_number.parse(range)
  local display = iex_iexequities_deepplus_snap_v1_06.first_message_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.first_message_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Iex Tp Message Block Length: Length in bytes of the IexTp message block that follows this field:
-- the IexTp Message Length field and the message

iex_iexequities_deepplus_snap_v1_06.iex_tp_message_block_length = {}

-- Size: Iex Tp Message Block Length
iex_iexequities_deepplus_snap_v1_06.iex_tp_message_block_length.size = 2

-- Parse: Iex Tp Message Block Length
iex_iexequities_deepplus_snap_v1_06.iex_tp_message_block_length.parse = TvbRange.le_uint

-- Display: Iex Tp Message Block Length
iex_iexequities_deepplus_snap_v1_06.iex_tp_message_block_length.display = function(value)
  return "Iex Tp Message Block Length: "..value
end

-- Dissect: Iex Tp Message Block Length
iex_iexequities_deepplus_snap_v1_06.iex_tp_message_block_length.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deepplus_snap_v1_06.iex_tp_message_block_length.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deepplus_snap_v1_06.iex_tp_message_block_length.parse(range)
  local display = iex_iexequities_deepplus_snap_v1_06.iex_tp_message_block_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.iex_tp_message_block_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Iex Tp Message Length: Length of the wrapped Deep Plus message in bytes not including this field

iex_iexequities_deepplus_snap_v1_06.iex_tp_message_length = {}

-- Size: Iex Tp Message Length
iex_iexequities_deepplus_snap_v1_06.iex_tp_message_length.size = 2

-- Parse: Iex Tp Message Length
iex_iexequities_deepplus_snap_v1_06.iex_tp_message_length.parse = TvbRange.le_uint

-- Display: Iex Tp Message Length
iex_iexequities_deepplus_snap_v1_06.iex_tp_message_length.display = function(value)
  return "Iex Tp Message Length: "..value
end

-- Dissect: Iex Tp Message Length
iex_iexequities_deepplus_snap_v1_06.iex_tp_message_length.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deepplus_snap_v1_06.iex_tp_message_length.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deepplus_snap_v1_06.iex_tp_message_length.parse(range)
  local display = iex_iexequities_deepplus_snap_v1_06.iex_tp_message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.iex_tp_message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Iex Tp Message Type: Code identifying the wrapped Deep Plus message type

iex_iexequities_deepplus_snap_v1_06.iex_tp_message_type = {}

-- Size: Iex Tp Message Type
iex_iexequities_deepplus_snap_v1_06.iex_tp_message_type.size = 1

-- Parse: Iex Tp Message Type
iex_iexequities_deepplus_snap_v1_06.iex_tp_message_type.parse = TvbRange.string

-- Display: Iex Tp Message Type
iex_iexequities_deepplus_snap_v1_06.iex_tp_message_type.labels = {
  ["S"] = "Iex Tp Message Type: System Event Message (S)",
  ["D"] = "Iex Tp Message Type: Security Directory Message (D)",
  ["H"] = "Iex Tp Message Type: Trading Status Message (H)",
  ["I"] = "Iex Tp Message Type: Retail Liquidity Indicator Message (I)",
  ["O"] = "Iex Tp Message Type: Operational Halt Status Message (O)",
  ["P"] = "Iex Tp Message Type: Short Sale Price Test Status Message (P)",
  ["E"] = "Iex Tp Message Type: Security Event Message (E)",
  ["a"] = "Iex Tp Message Type: Add Order Message (a)",
  ["M"] = "Iex Tp Message Type: Order Modify Message (M)",
  ["R"] = "Iex Tp Message Type: Order Delete Message (R)",
  ["L"] = "Iex Tp Message Type: Order Executed Message (L)",
  ["T"] = "Iex Tp Message Type: Trade Message (T)",
  ["B"] = "Iex Tp Message Type: Trade Break Message (B)",
  ["C"] = "Iex Tp Message Type: Clear Book Message (C)",
}

iex_iexequities_deepplus_snap_v1_06.iex_tp_message_type.display = function(value)
  return iex_iexequities_deepplus_snap_v1_06.iex_tp_message_type.labels[value] or "Iex Tp Message Type: Unknown("..value..")"
end

-- Dissect: Iex Tp Message Type
iex_iexequities_deepplus_snap_v1_06.iex_tp_message_type.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deepplus_snap_v1_06.iex_tp_message_type.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deepplus_snap_v1_06.iex_tp_message_type.parse(range)
  local display = iex_iexequities_deepplus_snap_v1_06.iex_tp_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.iex_tp_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Luld Tier: Indicates which Limit Up-Limit Down price band calculation parameter is to be used

iex_iexequities_deepplus_snap_v1_06.luld_tier = {}

-- Size: Luld Tier
iex_iexequities_deepplus_snap_v1_06.luld_tier.size = 1

-- Parse: Luld Tier
iex_iexequities_deepplus_snap_v1_06.luld_tier.parse = TvbRange.uint

-- Display: Luld Tier
iex_iexequities_deepplus_snap_v1_06.luld_tier.labels = {
  [0] = "Luld Tier: Not Applicable (0)",
  [1] = "Luld Tier: Tier 1 Nms Stock (1)",
  [2] = "Luld Tier: Tier 2 Nms Stock (2)",
}

iex_iexequities_deepplus_snap_v1_06.luld_tier.display = function(value)
  return iex_iexequities_deepplus_snap_v1_06.luld_tier.labels[value] or "Luld Tier: Unknown("..value..")"
end

-- Dissect: Luld Tier
iex_iexequities_deepplus_snap_v1_06.luld_tier.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deepplus_snap_v1_06.luld_tier.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deepplus_snap_v1_06.luld_tier.parse(range)
  local display = iex_iexequities_deepplus_snap_v1_06.luld_tier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.luld_tier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages in the payload

iex_iexequities_deepplus_snap_v1_06.message_count = {}

-- Size: Message Count
iex_iexequities_deepplus_snap_v1_06.message_count.size = 2

-- Parse: Message Count
iex_iexequities_deepplus_snap_v1_06.message_count.parse = TvbRange.le_uint

-- Display: Message Count
iex_iexequities_deepplus_snap_v1_06.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
iex_iexequities_deepplus_snap_v1_06.message_count.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deepplus_snap_v1_06.message_count.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deepplus_snap_v1_06.message_count.parse(range)
  local display = iex_iexequities_deepplus_snap_v1_06.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Length of message in bytes not including this field

iex_iexequities_deepplus_snap_v1_06.message_length = {}

-- Size: Message Length
iex_iexequities_deepplus_snap_v1_06.message_length.size = 2

-- Parse: Message Length
iex_iexequities_deepplus_snap_v1_06.message_length.parse = TvbRange.le_uint

-- Display: Message Length
iex_iexequities_deepplus_snap_v1_06.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
iex_iexequities_deepplus_snap_v1_06.message_length.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deepplus_snap_v1_06.message_length.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deepplus_snap_v1_06.message_length.parse(range)
  local display = iex_iexequities_deepplus_snap_v1_06.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Protocol Id: Unique identifier of the higher layer protocol

iex_iexequities_deepplus_snap_v1_06.message_protocol_id = {}

-- Size: Message Protocol Id
iex_iexequities_deepplus_snap_v1_06.message_protocol_id.size = 2

-- Parse: Message Protocol Id
iex_iexequities_deepplus_snap_v1_06.message_protocol_id.parse = TvbRange.le_uint

-- Display: Message Protocol Id
iex_iexequities_deepplus_snap_v1_06.message_protocol_id.display = function(value)
  return "Message Protocol Id: "..value
end

-- Dissect: Message Protocol Id
iex_iexequities_deepplus_snap_v1_06.message_protocol_id.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deepplus_snap_v1_06.message_protocol_id.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deepplus_snap_v1_06.message_protocol_id.parse(range)
  local display = iex_iexequities_deepplus_snap_v1_06.message_protocol_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.message_protocol_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

iex_iexequities_deepplus_snap_v1_06.message_type = {}

-- Size: Message Type
iex_iexequities_deepplus_snap_v1_06.message_type.size = 1

-- Parse: Message Type
iex_iexequities_deepplus_snap_v1_06.message_type.parse = TvbRange.string

-- Display: Message Type
iex_iexequities_deepplus_snap_v1_06.message_type.labels = {
  ["r"] = "Message Type: Snapshot Request Message (r)",
  ["e"] = "Message Type: Error Response Message (e)",
  ["s"] = "Message Type: Snapshot Start Message (s)",
  ["d"] = "Message Type: Snapshot Data Message (d)",
  ["x"] = "Message Type: Snapshot End Message (x)",
}

iex_iexequities_deepplus_snap_v1_06.message_type.display = function(value)
  return iex_iexequities_deepplus_snap_v1_06.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
iex_iexequities_deepplus_snap_v1_06.message_type.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deepplus_snap_v1_06.message_type.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deepplus_snap_v1_06.message_type.parse(range)
  local display = iex_iexequities_deepplus_snap_v1_06.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Minimum Sequence Number: Minimum sequence number useable by the client, zero returns the latest
-- snapshot available

iex_iexequities_deepplus_snap_v1_06.minimum_sequence_number = {}

-- Size: Minimum Sequence Number
iex_iexequities_deepplus_snap_v1_06.minimum_sequence_number.size = 8

-- Parse: Minimum Sequence Number
iex_iexequities_deepplus_snap_v1_06.minimum_sequence_number.parse = TvbRange.le_int64

-- Display: Minimum Sequence Number
iex_iexequities_deepplus_snap_v1_06.minimum_sequence_number.display = function(value)
  return "Minimum Sequence Number: "..value
end

-- Dissect: Minimum Sequence Number
iex_iexequities_deepplus_snap_v1_06.minimum_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deepplus_snap_v1_06.minimum_sequence_number.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deepplus_snap_v1_06.minimum_sequence_number.parse(range)
  local display = iex_iexequities_deepplus_snap_v1_06.minimum_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.minimum_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Operational Halt Status: Operational halt status identifier

iex_iexequities_deepplus_snap_v1_06.operational_halt_status = {}

-- Size: Operational Halt Status
iex_iexequities_deepplus_snap_v1_06.operational_halt_status.size = 1

-- Parse: Operational Halt Status
iex_iexequities_deepplus_snap_v1_06.operational_halt_status.parse = TvbRange.string

-- Display: Operational Halt Status
iex_iexequities_deepplus_snap_v1_06.operational_halt_status.labels = {
  ["O"] = "Operational Halt Status: Iex Specific Operational Trading Halt (O)",
  ["N"] = "Operational Halt Status: Not Operationally Halted On Iex (N)",
}

iex_iexequities_deepplus_snap_v1_06.operational_halt_status.display = function(value)
  return iex_iexequities_deepplus_snap_v1_06.operational_halt_status.labels[value] or "Operational Halt Status: Unknown("..value..")"
end

-- Dissect: Operational Halt Status
iex_iexequities_deepplus_snap_v1_06.operational_halt_status.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deepplus_snap_v1_06.operational_halt_status.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deepplus_snap_v1_06.operational_halt_status.parse(range)
  local display = iex_iexequities_deepplus_snap_v1_06.operational_halt_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.operational_halt_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Id: Order ID of new order

iex_iexequities_deepplus_snap_v1_06.order_id = {}

-- Size: Order Id
iex_iexequities_deepplus_snap_v1_06.order_id.size = 8

-- Parse: Order Id
iex_iexequities_deepplus_snap_v1_06.order_id.parse = TvbRange.le_int64

-- Display: Order Id
iex_iexequities_deepplus_snap_v1_06.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
iex_iexequities_deepplus_snap_v1_06.order_id.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deepplus_snap_v1_06.order_id.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deepplus_snap_v1_06.order_id.parse(range)
  local display = iex_iexequities_deepplus_snap_v1_06.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Id Reference: Order ID of the referenced order

iex_iexequities_deepplus_snap_v1_06.order_id_reference = {}

-- Size: Order Id Reference
iex_iexequities_deepplus_snap_v1_06.order_id_reference.size = 8

-- Parse: Order Id Reference
iex_iexequities_deepplus_snap_v1_06.order_id_reference.parse = TvbRange.le_int64

-- Display: Order Id Reference
iex_iexequities_deepplus_snap_v1_06.order_id_reference.display = function(value)
  return "Order Id Reference: "..value
end

-- Dissect: Order Id Reference
iex_iexequities_deepplus_snap_v1_06.order_id_reference.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deepplus_snap_v1_06.order_id_reference.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deepplus_snap_v1_06.order_id_reference.parse(range)
  local display = iex_iexequities_deepplus_snap_v1_06.order_id_reference.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.order_id_reference, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Payload Length: Byte length of the payload

iex_iexequities_deepplus_snap_v1_06.payload_length = {}

-- Size: Payload Length
iex_iexequities_deepplus_snap_v1_06.payload_length.size = 2

-- Parse: Payload Length
iex_iexequities_deepplus_snap_v1_06.payload_length.parse = TvbRange.le_uint

-- Display: Payload Length
iex_iexequities_deepplus_snap_v1_06.payload_length.display = function(value)
  return "Payload Length: "..value
end

-- Dissect: Payload Length
iex_iexequities_deepplus_snap_v1_06.payload_length.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deepplus_snap_v1_06.payload_length.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deepplus_snap_v1_06.payload_length.parse(range)
  local display = iex_iexequities_deepplus_snap_v1_06.payload_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.payload_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: Booking price on the IEX Order Book

iex_iexequities_deepplus_snap_v1_06.price = {}

-- Size: Price
iex_iexequities_deepplus_snap_v1_06.price.size = 8

-- Parse: Price
iex_iexequities_deepplus_snap_v1_06.price.parse = TvbRange.le_int64

-- Display: Price
iex_iexequities_deepplus_snap_v1_06.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
iex_iexequities_deepplus_snap_v1_06.price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Price
iex_iexequities_deepplus_snap_v1_06.price.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deepplus_snap_v1_06.price.size
  local range = buffer(offset, length)
  local raw = iex_iexequities_deepplus_snap_v1_06.price.parse(range)
  local value = iex_iexequities_deepplus_snap_v1_06.price.translate(raw)
  local display = iex_iexequities_deepplus_snap_v1_06.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reason: Reason for the trading status change

iex_iexequities_deepplus_snap_v1_06.reason = {}

-- Size: Reason
iex_iexequities_deepplus_snap_v1_06.reason.size = 4

-- Display: Reason
iex_iexequities_deepplus_snap_v1_06.reason.display = function(value)
  return "Reason: "..value
end

-- Dissect: Reason
iex_iexequities_deepplus_snap_v1_06.reason.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deepplus_snap_v1_06.reason.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = iex_iexequities_deepplus_snap_v1_06.reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reject Reason Code: Reason the Snapshot Request was rejected

iex_iexequities_deepplus_snap_v1_06.reject_reason_code = {}

-- Size: Reject Reason Code
iex_iexequities_deepplus_snap_v1_06.reject_reason_code.size = 1

-- Parse: Reject Reason Code
iex_iexequities_deepplus_snap_v1_06.reject_reason_code.parse = TvbRange.string

-- Display: Reject Reason Code
iex_iexequities_deepplus_snap_v1_06.reject_reason_code.labels = {
  ["A"] = "Reject Reason Code: Authentication Failure (A)",
  ["C"] = "Reject Reason Code: Incorrect Channel Id (C)",
  ["E"] = "Reject Reason Code: Snapshot Request Already Active (E)",
  ["Q"] = "Reject Reason Code: Quota Exceeded (Q)",
  ["R"] = "Reject Reason Code: Snapshot Not Yet Available (R)",
  ["S"] = "Reject Reason Code: Incorrect Session Id (S)",
  ["U"] = "Reject Reason Code: Unknown Message (U)",
}

iex_iexequities_deepplus_snap_v1_06.reject_reason_code.display = function(value)
  return iex_iexequities_deepplus_snap_v1_06.reject_reason_code.labels[value] or "Reject Reason Code: Unknown("..value..")"
end

-- Dissect: Reject Reason Code
iex_iexequities_deepplus_snap_v1_06.reject_reason_code.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deepplus_snap_v1_06.reject_reason_code.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deepplus_snap_v1_06.reject_reason_code.parse(range)
  local display = iex_iexequities_deepplus_snap_v1_06.reject_reason_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.reject_reason_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved: Reserved byte

iex_iexequities_deepplus_snap_v1_06.reserved = {}

-- Size: Reserved
iex_iexequities_deepplus_snap_v1_06.reserved.size = 1

-- Parse: Reserved
iex_iexequities_deepplus_snap_v1_06.reserved.parse = TvbRange.bytes

-- Display: Reserved
iex_iexequities_deepplus_snap_v1_06.reserved.display = function(value)
  return "Reserved: "..value
end

-- Dissect: Reserved
iex_iexequities_deepplus_snap_v1_06.reserved.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deepplus_snap_v1_06.reserved.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deepplus_snap_v1_06.reserved.parse(range):tohex(false, " ")
  local display = iex_iexequities_deepplus_snap_v1_06.reserved.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.reserved, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 1: Reserved for future use

iex_iexequities_deepplus_snap_v1_06.reserved_1 = {}

-- Size: Reserved 1
iex_iexequities_deepplus_snap_v1_06.reserved_1.size = 1

-- Parse: Reserved 1
iex_iexequities_deepplus_snap_v1_06.reserved_1.parse = TvbRange.bytes

-- Display: Reserved 1
iex_iexequities_deepplus_snap_v1_06.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
iex_iexequities_deepplus_snap_v1_06.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deepplus_snap_v1_06.reserved_1.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deepplus_snap_v1_06.reserved_1.parse(range):tohex(false, " ")
  local display = iex_iexequities_deepplus_snap_v1_06.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.reserved_1, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Retail Liquidity Indicator: Retail Liquidity Indicator identifier

iex_iexequities_deepplus_snap_v1_06.retail_liquidity_indicator = {}

-- Size: Retail Liquidity Indicator
iex_iexequities_deepplus_snap_v1_06.retail_liquidity_indicator.size = 1

-- Parse: Retail Liquidity Indicator
iex_iexequities_deepplus_snap_v1_06.retail_liquidity_indicator.parse = TvbRange.string

-- Display: Retail Liquidity Indicator
iex_iexequities_deepplus_snap_v1_06.retail_liquidity_indicator.display = function(value)
  if value == " " then
    return "Retail Liquidity Indicator: Not Applicable (<whitespace>)"
  end
  if value == "A" then
    return "Retail Liquidity Indicator: Buy Interest (A)"
  end
  if value == "B" then
    return "Retail Liquidity Indicator: Sell Interest (B)"
  end
  if value == "C" then
    return "Retail Liquidity Indicator: Buy And Sell Interest (C)"
  end

  return "Retail Liquidity Indicator: Unknown("..value..")"
end

-- Dissect: Retail Liquidity Indicator
iex_iexequities_deepplus_snap_v1_06.retail_liquidity_indicator.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deepplus_snap_v1_06.retail_liquidity_indicator.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deepplus_snap_v1_06.retail_liquidity_indicator.parse(range)
  local display = iex_iexequities_deepplus_snap_v1_06.retail_liquidity_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.retail_liquidity_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot Size: Number of shares that represent a round lot

iex_iexequities_deepplus_snap_v1_06.round_lot_size = {}

-- Size: Round Lot Size
iex_iexequities_deepplus_snap_v1_06.round_lot_size.size = 4

-- Parse: Round Lot Size
iex_iexequities_deepplus_snap_v1_06.round_lot_size.parse = TvbRange.le_uint

-- Display: Round Lot Size
iex_iexequities_deepplus_snap_v1_06.round_lot_size.display = function(value)
  return "Round Lot Size: "..value
end

-- Dissect: Round Lot Size
iex_iexequities_deepplus_snap_v1_06.round_lot_size.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deepplus_snap_v1_06.round_lot_size.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deepplus_snap_v1_06.round_lot_size.parse(range)
  local display = iex_iexequities_deepplus_snap_v1_06.round_lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.round_lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Event: Security event identifier

iex_iexequities_deepplus_snap_v1_06.security_event = {}

-- Size: Security Event
iex_iexequities_deepplus_snap_v1_06.security_event.size = 1

-- Parse: Security Event
iex_iexequities_deepplus_snap_v1_06.security_event.parse = TvbRange.string

-- Display: Security Event
iex_iexequities_deepplus_snap_v1_06.security_event.labels = {
  ["O"] = "Security Event: Opening Process Complete (O)",
  ["C"] = "Security Event: Closing Process Complete (C)",
}

iex_iexequities_deepplus_snap_v1_06.security_event.display = function(value)
  return iex_iexequities_deepplus_snap_v1_06.security_event.labels[value] or "Security Event: Unknown("..value..")"
end

-- Dissect: Security Event
iex_iexequities_deepplus_snap_v1_06.security_event.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deepplus_snap_v1_06.security_event.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deepplus_snap_v1_06.security_event.parse(range)
  local display = iex_iexequities_deepplus_snap_v1_06.security_event.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.security_event, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Send Time: Send time of segment

iex_iexequities_deepplus_snap_v1_06.send_time = {}

-- Size: Send Time
iex_iexequities_deepplus_snap_v1_06.send_time.size = 8

-- Parse: Send Time
iex_iexequities_deepplus_snap_v1_06.send_time.parse = TvbRange.le_int64

-- Dissect: Send Time
iex_iexequities_deepplus_snap_v1_06.send_time.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deepplus_snap_v1_06.send_time.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deepplus_snap_v1_06.send_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_iex_iexequities_deepplus_snap_v1_06.fields.send_time
  if iex_iexequities_deepplus_snap_v1_06.timestamp_format == 3 then field = omi_iex_iexequities_deepplus_snap_v1_06.fields.send_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Session Id: Session identifier from the Deep Plus feed IexTp header

iex_iexequities_deepplus_snap_v1_06.session_id = {}

-- Size: Session Id
iex_iexequities_deepplus_snap_v1_06.session_id.size = 4

-- Parse: Session Id
iex_iexequities_deepplus_snap_v1_06.session_id.parse = TvbRange.le_uint

-- Display: Session Id
iex_iexequities_deepplus_snap_v1_06.session_id.display = function(value)
  return "Session Id: "..value
end

-- Dissect: Session Id
iex_iexequities_deepplus_snap_v1_06.session_id.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deepplus_snap_v1_06.session_id.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deepplus_snap_v1_06.session_id.parse(range)
  local display = iex_iexequities_deepplus_snap_v1_06.session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.session_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Short Sale Price Test Status: Reg. SHO short sale price test restriction status

iex_iexequities_deepplus_snap_v1_06.short_sale_price_test_status = {}

-- Size: Short Sale Price Test Status
iex_iexequities_deepplus_snap_v1_06.short_sale_price_test_status.size = 1

-- Parse: Short Sale Price Test Status
iex_iexequities_deepplus_snap_v1_06.short_sale_price_test_status.parse = TvbRange.uint

-- Display: Short Sale Price Test Status
iex_iexequities_deepplus_snap_v1_06.short_sale_price_test_status.labels = {
  [0] = "Short Sale Price Test Status: Not In Effect (0)",
  [1] = "Short Sale Price Test Status: In Effect (1)",
}

iex_iexequities_deepplus_snap_v1_06.short_sale_price_test_status.display = function(value)
  return iex_iexequities_deepplus_snap_v1_06.short_sale_price_test_status.labels[value] or "Short Sale Price Test Status: Unknown("..value..")"
end

-- Dissect: Short Sale Price Test Status
iex_iexequities_deepplus_snap_v1_06.short_sale_price_test_status.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deepplus_snap_v1_06.short_sale_price_test_status.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deepplus_snap_v1_06.short_sale_price_test_status.parse(range)
  local display = iex_iexequities_deepplus_snap_v1_06.short_sale_price_test_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.short_sale_price_test_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side: Side of order

iex_iexequities_deepplus_snap_v1_06.side = {}

-- Size: Side
iex_iexequities_deepplus_snap_v1_06.side.size = 1

-- Parse: Side
iex_iexequities_deepplus_snap_v1_06.side.parse = TvbRange.string

-- Display: Side
iex_iexequities_deepplus_snap_v1_06.side.labels = {
  ["8"] = "Side: Buy (8)",
  ["5"] = "Side: Sell (5)",
}

iex_iexequities_deepplus_snap_v1_06.side.display = function(value)
  return iex_iexequities_deepplus_snap_v1_06.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
iex_iexequities_deepplus_snap_v1_06.side.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deepplus_snap_v1_06.side.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deepplus_snap_v1_06.side.parse(range)
  local display = iex_iexequities_deepplus_snap_v1_06.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Size: Quoted size

iex_iexequities_deepplus_snap_v1_06.size = {}

-- Size: Size
iex_iexequities_deepplus_snap_v1_06.size.size = 4

-- Parse: Size
iex_iexequities_deepplus_snap_v1_06.size.parse = TvbRange.le_uint

-- Display: Size
iex_iexequities_deepplus_snap_v1_06.size.display = function(value)
  return "Size: "..value
end

-- Dissect: Size
iex_iexequities_deepplus_snap_v1_06.size.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deepplus_snap_v1_06.size.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deepplus_snap_v1_06.size.parse(range)
  local display = iex_iexequities_deepplus_snap_v1_06.size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Snapshot Length: Length in bytes of the complete Snapshot Response including the Snapshot Start
-- message, all Snapshot Data messages, and the Snapshot End message

iex_iexequities_deepplus_snap_v1_06.snapshot_length = {}

-- Size: Snapshot Length
iex_iexequities_deepplus_snap_v1_06.snapshot_length.size = 8

-- Parse: Snapshot Length
iex_iexequities_deepplus_snap_v1_06.snapshot_length.parse = TvbRange.le_int64

-- Display: Snapshot Length
iex_iexequities_deepplus_snap_v1_06.snapshot_length.display = function(value)
  return "Snapshot Length: "..value
end

-- Dissect: Snapshot Length
iex_iexequities_deepplus_snap_v1_06.snapshot_length.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deepplus_snap_v1_06.snapshot_length.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deepplus_snap_v1_06.snapshot_length.parse(range)
  local display = iex_iexequities_deepplus_snap_v1_06.snapshot_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.snapshot_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Snapshot Sequence Number: Sequence at which the snapshot was created

iex_iexequities_deepplus_snap_v1_06.snapshot_sequence_number = {}

-- Size: Snapshot Sequence Number
iex_iexequities_deepplus_snap_v1_06.snapshot_sequence_number.size = 8

-- Parse: Snapshot Sequence Number
iex_iexequities_deepplus_snap_v1_06.snapshot_sequence_number.parse = TvbRange.le_int64

-- Display: Snapshot Sequence Number
iex_iexequities_deepplus_snap_v1_06.snapshot_sequence_number.display = function(value)
  return "Snapshot Sequence Number: "..value
end

-- Dissect: Snapshot Sequence Number
iex_iexequities_deepplus_snap_v1_06.snapshot_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deepplus_snap_v1_06.snapshot_sequence_number.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deepplus_snap_v1_06.snapshot_sequence_number.parse(range)
  local display = iex_iexequities_deepplus_snap_v1_06.snapshot_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.snapshot_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Stream Offset: Byte offset of the data stream

iex_iexequities_deepplus_snap_v1_06.stream_offset = {}

-- Size: Stream Offset
iex_iexequities_deepplus_snap_v1_06.stream_offset.size = 8

-- Parse: Stream Offset
iex_iexequities_deepplus_snap_v1_06.stream_offset.parse = TvbRange.le_int64

-- Display: Stream Offset
iex_iexequities_deepplus_snap_v1_06.stream_offset.display = function(value)
  return "Stream Offset: "..value
end

-- Dissect: Stream Offset
iex_iexequities_deepplus_snap_v1_06.stream_offset.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deepplus_snap_v1_06.stream_offset.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deepplus_snap_v1_06.stream_offset.parse(range)
  local display = iex_iexequities_deepplus_snap_v1_06.stream_offset.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.stream_offset, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol: Security identifier

iex_iexequities_deepplus_snap_v1_06.symbol = {}

-- Size: Symbol
iex_iexequities_deepplus_snap_v1_06.symbol.size = 8

-- Display: Symbol
iex_iexequities_deepplus_snap_v1_06.symbol.display = function(value)
  return "Symbol: "..value
end

-- Dissect: Symbol
iex_iexequities_deepplus_snap_v1_06.symbol.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deepplus_snap_v1_06.symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = iex_iexequities_deepplus_snap_v1_06.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- System Event: System event identifier

iex_iexequities_deepplus_snap_v1_06.system_event = {}

-- Size: System Event
iex_iexequities_deepplus_snap_v1_06.system_event.size = 1

-- Parse: System Event
iex_iexequities_deepplus_snap_v1_06.system_event.parse = TvbRange.string

-- Display: System Event
iex_iexequities_deepplus_snap_v1_06.system_event.labels = {
  ["O"] = "System Event: Start Of Messages (O)",
  ["S"] = "System Event: Start Of System Hours (S)",
  ["R"] = "System Event: Start Of Regular Market Hours (R)",
  ["M"] = "System Event: End Of Regular Market Hours (M)",
  ["E"] = "System Event: End Of System Hours (E)",
  ["C"] = "System Event: End Of Messages (C)",
}

iex_iexequities_deepplus_snap_v1_06.system_event.display = function(value)
  return iex_iexequities_deepplus_snap_v1_06.system_event.labels[value] or "System Event: Unknown("..value..")"
end

-- Dissect: System Event
iex_iexequities_deepplus_snap_v1_06.system_event.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deepplus_snap_v1_06.system_event.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deepplus_snap_v1_06.system_event.parse(range)
  local display = iex_iexequities_deepplus_snap_v1_06.system_event.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.system_event, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp: Time stamp of the system event

iex_iexequities_deepplus_snap_v1_06.timestamp = {}

-- Size: Timestamp
iex_iexequities_deepplus_snap_v1_06.timestamp.size = 8

-- Parse: Timestamp
iex_iexequities_deepplus_snap_v1_06.timestamp.parse = TvbRange.le_int64

-- Dissect: Timestamp
iex_iexequities_deepplus_snap_v1_06.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deepplus_snap_v1_06.timestamp.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deepplus_snap_v1_06.timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_iex_iexequities_deepplus_snap_v1_06.fields.timestamp
  if iex_iexequities_deepplus_snap_v1_06.timestamp_format == 3 then field = omi_iex_iexequities_deepplus_snap_v1_06.fields.timestamp_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Trade Id: IEX Generated Identifier

iex_iexequities_deepplus_snap_v1_06.trade_id = {}

-- Size: Trade Id
iex_iexequities_deepplus_snap_v1_06.trade_id.size = 8

-- Parse: Trade Id
iex_iexequities_deepplus_snap_v1_06.trade_id.parse = TvbRange.le_int64

-- Display: Trade Id
iex_iexequities_deepplus_snap_v1_06.trade_id.display = function(value)
  return "Trade Id: "..value
end

-- Dissect: Trade Id
iex_iexequities_deepplus_snap_v1_06.trade_id.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deepplus_snap_v1_06.trade_id.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deepplus_snap_v1_06.trade_id.parse(range)
  local display = iex_iexequities_deepplus_snap_v1_06.trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.trade_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Status: Trading status identifier

iex_iexequities_deepplus_snap_v1_06.trading_status = {}

-- Size: Trading Status
iex_iexequities_deepplus_snap_v1_06.trading_status.size = 1

-- Parse: Trading Status
iex_iexequities_deepplus_snap_v1_06.trading_status.parse = TvbRange.string

-- Display: Trading Status
iex_iexequities_deepplus_snap_v1_06.trading_status.labels = {
  ["H"] = "Trading Status: Trading Halted Across All Us Equity Markets (H)",
  ["O"] = "Trading Status: Trading Halt Released Into An Order Acceptance Period On Iex (O)",
  ["P"] = "Trading Status: Trading Paused And Order Acceptance Period On Iex (P)",
  ["T"] = "Trading Status: Trading On Iex (T)",
}

iex_iexequities_deepplus_snap_v1_06.trading_status.display = function(value)
  return iex_iexequities_deepplus_snap_v1_06.trading_status.labels[value] or "Trading Status: Unknown("..value..")"
end

-- Dissect: Trading Status
iex_iexequities_deepplus_snap_v1_06.trading_status.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deepplus_snap_v1_06.trading_status.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deepplus_snap_v1_06.trading_status.parse(range)
  local display = iex_iexequities_deepplus_snap_v1_06.trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.trading_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Version: Version of transport specification

iex_iexequities_deepplus_snap_v1_06.version = {}

-- Size: Version
iex_iexequities_deepplus_snap_v1_06.version.size = 1

-- Parse: Version
iex_iexequities_deepplus_snap_v1_06.version.parse = TvbRange.uint

-- Display: Version
iex_iexequities_deepplus_snap_v1_06.version.display = function(value)
  return "Version: "..value
end

-- Dissect: Version
iex_iexequities_deepplus_snap_v1_06.version.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_deepplus_snap_v1_06.version.size
  local range = buffer(offset, length)
  local value = iex_iexequities_deepplus_snap_v1_06.version.parse(range)
  local display = iex_iexequities_deepplus_snap_v1_06.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.version, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Iex IexEquities DeepPlus Snap 1.06
-----------------------------------------------------------------------

-- ***********************************************************************
-- Snapshot End Message: Final message of a Snapshot Response, carries the sequence number at which
-- the snapshot was created

iex_iexequities_deepplus_snap_v1_06.snapshot_end_message = {}

-- Size: Snapshot End Message
iex_iexequities_deepplus_snap_v1_06.snapshot_end_message.size =
  iex_iexequities_deepplus_snap_v1_06.snapshot_sequence_number.size

-- Display: Snapshot End Message
iex_iexequities_deepplus_snap_v1_06.snapshot_end_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Snapshot End Message
iex_iexequities_deepplus_snap_v1_06.snapshot_end_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Snapshot Sequence Number: Long
  index, snapshot_sequence_number = iex_iexequities_deepplus_snap_v1_06.snapshot_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Snapshot End Message
iex_iexequities_deepplus_snap_v1_06.snapshot_end_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.snapshot_end_message, buffer(offset, 0))
    local index = iex_iexequities_deepplus_snap_v1_06.snapshot_end_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexequities_deepplus_snap_v1_06.snapshot_end_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexequities_deepplus_snap_v1_06.snapshot_end_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Clear Book Message: This message is used to indicate that the IEX Book for a symbol has been
-- cleared of all orders

iex_iexequities_deepplus_snap_v1_06.clear_book_message = {}

-- Size: Clear Book Message
iex_iexequities_deepplus_snap_v1_06.clear_book_message.size =
  iex_iexequities_deepplus_snap_v1_06.reserved_1.size + 
  iex_iexequities_deepplus_snap_v1_06.timestamp.size + 
  iex_iexequities_deepplus_snap_v1_06.symbol.size

-- Display: Clear Book Message
iex_iexequities_deepplus_snap_v1_06.clear_book_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Clear Book Message
iex_iexequities_deepplus_snap_v1_06.clear_book_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reserved 1: Byte
  if show.padding then
    index, reserved_1 = iex_iexequities_deepplus_snap_v1_06.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + iex_iexequities_deepplus_snap_v1_06.reserved_1.size
  end

  -- Timestamp: Timestamp
  index, timestamp = iex_iexequities_deepplus_snap_v1_06.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: String
  index, symbol = iex_iexequities_deepplus_snap_v1_06.symbol.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Clear Book Message
iex_iexequities_deepplus_snap_v1_06.clear_book_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.clear_book_message, buffer(offset, 0))
    local index = iex_iexequities_deepplus_snap_v1_06.clear_book_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexequities_deepplus_snap_v1_06.clear_book_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexequities_deepplus_snap_v1_06.clear_book_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sale Condition Flags

iex_iexequities_deepplus_snap_v1_06.sale_condition_flags = {}

-- Size: Sale Condition Flags
iex_iexequities_deepplus_snap_v1_06.sale_condition_flags.size = 1

-- Parse: Sale Condition Flags
iex_iexequities_deepplus_snap_v1_06.sale_condition_flags.parse = TvbRange.le_uint

-- Display: Sale Condition Flags
iex_iexequities_deepplus_snap_v1_06.sale_condition_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Single Price Cross Trade flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Single Price Cross Trade"
  end
  -- Is Trade Through Exempt flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Trade Through Exempt"
  end
  -- Is Odd Lot flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Odd Lot"
  end
  -- Is Extended Hours flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Extended Hours"
  end
  -- Is Intermarket Sweep flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Intermarket Sweep"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Sale Condition Flags
iex_iexequities_deepplus_snap_v1_06.sale_condition_flags.bits = function(range, value, packet, parent)

  -- Unused 3: 3 Bit
  tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.unused_3, range, value)

  -- Single Price Cross Trade: 1 Bit
  tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.single_price_cross_trade, range, value)

  -- Trade Through Exempt: 1 Bit
  tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.trade_through_exempt, range, value)

  -- Odd Lot: 1 Bit
  tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.odd_lot, range, value)

  -- Extended Hours: 1 Bit
  tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.extended_hours, range, value)

  -- Intermarket Sweep: 1 Bit
  tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.intermarket_sweep, range, value)
end

-- Dissect: Sale Condition Flags
iex_iexequities_deepplus_snap_v1_06.sale_condition_flags.dissect = function(buffer, offset, packet, parent)
  local size = iex_iexequities_deepplus_snap_v1_06.sale_condition_flags.size
  local range = buffer(offset, size)
  local value = iex_iexequities_deepplus_snap_v1_06.sale_condition_flags.parse(range)
  local display = iex_iexequities_deepplus_snap_v1_06.sale_condition_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.sale_condition_flags, range, display)

  if show.structs then
    iex_iexequities_deepplus_snap_v1_06.sale_condition_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Trade Break Message: Trade Break Messages are sent when an execution on IEX is broken on that
-- same trading day

iex_iexequities_deepplus_snap_v1_06.trade_break_message = {}

-- Size: Trade Break Message
iex_iexequities_deepplus_snap_v1_06.trade_break_message.size =
  iex_iexequities_deepplus_snap_v1_06.sale_condition_flags.size + 
  iex_iexequities_deepplus_snap_v1_06.timestamp.size + 
  iex_iexequities_deepplus_snap_v1_06.symbol.size + 
  iex_iexequities_deepplus_snap_v1_06.size.size + 
  iex_iexequities_deepplus_snap_v1_06.price.size + 
  iex_iexequities_deepplus_snap_v1_06.trade_id.size

-- Display: Trade Break Message
iex_iexequities_deepplus_snap_v1_06.trade_break_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Break Message
iex_iexequities_deepplus_snap_v1_06.trade_break_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sale Condition Flags: Struct of 6 fields
  index, sale_condition_flags = iex_iexequities_deepplus_snap_v1_06.sale_condition_flags.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = iex_iexequities_deepplus_snap_v1_06.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: String
  index, symbol = iex_iexequities_deepplus_snap_v1_06.symbol.dissect(buffer, index, packet, parent)

  -- Size: Integer
  index, size = iex_iexequities_deepplus_snap_v1_06.size.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = iex_iexequities_deepplus_snap_v1_06.price.dissect(buffer, index, packet, parent)

  -- Trade Id: Long
  index, trade_id = iex_iexequities_deepplus_snap_v1_06.trade_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Break Message
iex_iexequities_deepplus_snap_v1_06.trade_break_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.trade_break_message, buffer(offset, 0))
    local index = iex_iexequities_deepplus_snap_v1_06.trade_break_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexequities_deepplus_snap_v1_06.trade_break_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexequities_deepplus_snap_v1_06.trade_break_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Message: A non-displayed order on the book that executed against another non-displayed
-- order on the book

iex_iexequities_deepplus_snap_v1_06.trade_message = {}

-- Size: Trade Message
iex_iexequities_deepplus_snap_v1_06.trade_message.size =
  iex_iexequities_deepplus_snap_v1_06.sale_condition_flags.size + 
  iex_iexequities_deepplus_snap_v1_06.timestamp.size + 
  iex_iexequities_deepplus_snap_v1_06.symbol.size + 
  iex_iexequities_deepplus_snap_v1_06.size.size + 
  iex_iexequities_deepplus_snap_v1_06.price.size + 
  iex_iexequities_deepplus_snap_v1_06.trade_id.size

-- Display: Trade Message
iex_iexequities_deepplus_snap_v1_06.trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Message
iex_iexequities_deepplus_snap_v1_06.trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sale Condition Flags: Struct of 6 fields
  index, sale_condition_flags = iex_iexequities_deepplus_snap_v1_06.sale_condition_flags.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = iex_iexequities_deepplus_snap_v1_06.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: String
  index, symbol = iex_iexequities_deepplus_snap_v1_06.symbol.dissect(buffer, index, packet, parent)

  -- Size: Integer
  index, size = iex_iexequities_deepplus_snap_v1_06.size.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = iex_iexequities_deepplus_snap_v1_06.price.dissect(buffer, index, packet, parent)

  -- Trade Id: Long
  index, trade_id = iex_iexequities_deepplus_snap_v1_06.trade_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Message
iex_iexequities_deepplus_snap_v1_06.trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.trade_message, buffer(offset, 0))
    local index = iex_iexequities_deepplus_snap_v1_06.trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexequities_deepplus_snap_v1_06.trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexequities_deepplus_snap_v1_06.trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Executed Message: A displayed order that was executed against

iex_iexequities_deepplus_snap_v1_06.order_executed_message = {}

-- Size: Order Executed Message
iex_iexequities_deepplus_snap_v1_06.order_executed_message.size =
  iex_iexequities_deepplus_snap_v1_06.sale_condition_flags.size + 
  iex_iexequities_deepplus_snap_v1_06.timestamp.size + 
  iex_iexequities_deepplus_snap_v1_06.symbol.size + 
  iex_iexequities_deepplus_snap_v1_06.order_id_reference.size + 
  iex_iexequities_deepplus_snap_v1_06.size.size + 
  iex_iexequities_deepplus_snap_v1_06.price.size + 
  iex_iexequities_deepplus_snap_v1_06.trade_id.size

-- Display: Order Executed Message
iex_iexequities_deepplus_snap_v1_06.order_executed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Executed Message
iex_iexequities_deepplus_snap_v1_06.order_executed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sale Condition Flags: Struct of 6 fields
  index, sale_condition_flags = iex_iexequities_deepplus_snap_v1_06.sale_condition_flags.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = iex_iexequities_deepplus_snap_v1_06.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: String
  index, symbol = iex_iexequities_deepplus_snap_v1_06.symbol.dissect(buffer, index, packet, parent)

  -- Order Id Reference: Long
  index, order_id_reference = iex_iexequities_deepplus_snap_v1_06.order_id_reference.dissect(buffer, index, packet, parent)

  -- Size: Integer
  index, size = iex_iexequities_deepplus_snap_v1_06.size.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = iex_iexequities_deepplus_snap_v1_06.price.dissect(buffer, index, packet, parent)

  -- Trade Id: Long
  index, trade_id = iex_iexequities_deepplus_snap_v1_06.trade_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Executed Message
iex_iexequities_deepplus_snap_v1_06.order_executed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.order_executed_message, buffer(offset, 0))
    local index = iex_iexequities_deepplus_snap_v1_06.order_executed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexequities_deepplus_snap_v1_06.order_executed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexequities_deepplus_snap_v1_06.order_executed_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Delete Message: A displayed order that was removed from the IEX Book

iex_iexequities_deepplus_snap_v1_06.order_delete_message = {}

-- Size: Order Delete Message
iex_iexequities_deepplus_snap_v1_06.order_delete_message.size =
  iex_iexequities_deepplus_snap_v1_06.reserved_1.size + 
  iex_iexequities_deepplus_snap_v1_06.timestamp.size + 
  iex_iexequities_deepplus_snap_v1_06.symbol.size + 
  iex_iexequities_deepplus_snap_v1_06.order_id_reference.size

-- Display: Order Delete Message
iex_iexequities_deepplus_snap_v1_06.order_delete_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Delete Message
iex_iexequities_deepplus_snap_v1_06.order_delete_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reserved 1: Byte
  if show.padding then
    index, reserved_1 = iex_iexequities_deepplus_snap_v1_06.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + iex_iexequities_deepplus_snap_v1_06.reserved_1.size
  end

  -- Timestamp: Timestamp
  index, timestamp = iex_iexequities_deepplus_snap_v1_06.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: String
  index, symbol = iex_iexequities_deepplus_snap_v1_06.symbol.dissect(buffer, index, packet, parent)

  -- Order Id Reference: Long
  index, order_id_reference = iex_iexequities_deepplus_snap_v1_06.order_id_reference.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Delete Message
iex_iexequities_deepplus_snap_v1_06.order_delete_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.order_delete_message, buffer(offset, 0))
    local index = iex_iexequities_deepplus_snap_v1_06.order_delete_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexequities_deepplus_snap_v1_06.order_delete_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexequities_deepplus_snap_v1_06.order_delete_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Modify Flags

iex_iexequities_deepplus_snap_v1_06.modify_flags = {}

-- Size: Modify Flags
iex_iexequities_deepplus_snap_v1_06.modify_flags.size = 1

-- Parse: Modify Flags
iex_iexequities_deepplus_snap_v1_06.modify_flags.parse = TvbRange.le_uint

-- Display: Modify Flags
iex_iexequities_deepplus_snap_v1_06.modify_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Priority flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Priority"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Modify Flags
iex_iexequities_deepplus_snap_v1_06.modify_flags.bits = function(range, value, packet, parent)

  -- Priority: 1 Bit
  tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.priority, range, value)

  -- Unused 7: 7 Bit
  tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.unused_7, range, value)
end

-- Dissect: Modify Flags
iex_iexequities_deepplus_snap_v1_06.modify_flags.dissect = function(buffer, offset, packet, parent)
  local size = iex_iexequities_deepplus_snap_v1_06.modify_flags.size
  local range = buffer(offset, size)
  local value = iex_iexequities_deepplus_snap_v1_06.modify_flags.parse(range)
  local display = iex_iexequities_deepplus_snap_v1_06.modify_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.modify_flags, range, display)

  if show.structs then
    iex_iexequities_deepplus_snap_v1_06.modify_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Order Modify Message: A displayed order that had its Price, Size, or Priority component changed
-- as a result of user or system action

iex_iexequities_deepplus_snap_v1_06.order_modify_message = {}

-- Size: Order Modify Message
iex_iexequities_deepplus_snap_v1_06.order_modify_message.size =
  iex_iexequities_deepplus_snap_v1_06.modify_flags.size + 
  iex_iexequities_deepplus_snap_v1_06.timestamp.size + 
  iex_iexequities_deepplus_snap_v1_06.symbol.size + 
  iex_iexequities_deepplus_snap_v1_06.order_id_reference.size + 
  iex_iexequities_deepplus_snap_v1_06.size.size + 
  iex_iexequities_deepplus_snap_v1_06.price.size

-- Display: Order Modify Message
iex_iexequities_deepplus_snap_v1_06.order_modify_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Modify Message
iex_iexequities_deepplus_snap_v1_06.order_modify_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Modify Flags: Struct of 2 fields
  index, modify_flags = iex_iexequities_deepplus_snap_v1_06.modify_flags.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = iex_iexequities_deepplus_snap_v1_06.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: String
  index, symbol = iex_iexequities_deepplus_snap_v1_06.symbol.dissect(buffer, index, packet, parent)

  -- Order Id Reference: Long
  index, order_id_reference = iex_iexequities_deepplus_snap_v1_06.order_id_reference.dissect(buffer, index, packet, parent)

  -- Size: Integer
  index, size = iex_iexequities_deepplus_snap_v1_06.size.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = iex_iexequities_deepplus_snap_v1_06.price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Modify Message
iex_iexequities_deepplus_snap_v1_06.order_modify_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.order_modify_message, buffer(offset, 0))
    local index = iex_iexequities_deepplus_snap_v1_06.order_modify_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexequities_deepplus_snap_v1_06.order_modify_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexequities_deepplus_snap_v1_06.order_modify_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Order Message: A displayed order that has been added to the IEX Book

iex_iexequities_deepplus_snap_v1_06.add_order_message = {}

-- Size: Add Order Message
iex_iexequities_deepplus_snap_v1_06.add_order_message.size =
  iex_iexequities_deepplus_snap_v1_06.side.size + 
  iex_iexequities_deepplus_snap_v1_06.timestamp.size + 
  iex_iexequities_deepplus_snap_v1_06.symbol.size + 
  iex_iexequities_deepplus_snap_v1_06.order_id.size + 
  iex_iexequities_deepplus_snap_v1_06.size.size + 
  iex_iexequities_deepplus_snap_v1_06.price.size

-- Display: Add Order Message
iex_iexequities_deepplus_snap_v1_06.add_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Message
iex_iexequities_deepplus_snap_v1_06.add_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Side: Byte
  index, side = iex_iexequities_deepplus_snap_v1_06.side.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = iex_iexequities_deepplus_snap_v1_06.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: String
  index, symbol = iex_iexequities_deepplus_snap_v1_06.symbol.dissect(buffer, index, packet, parent)

  -- Order Id: Long
  index, order_id = iex_iexequities_deepplus_snap_v1_06.order_id.dissect(buffer, index, packet, parent)

  -- Size: Integer
  index, size = iex_iexequities_deepplus_snap_v1_06.size.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = iex_iexequities_deepplus_snap_v1_06.price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Message
iex_iexequities_deepplus_snap_v1_06.add_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.add_order_message, buffer(offset, 0))
    local index = iex_iexequities_deepplus_snap_v1_06.add_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexequities_deepplus_snap_v1_06.add_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexequities_deepplus_snap_v1_06.add_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Event Message: The Security Event Message is used to indicate events that apply to a
-- security

iex_iexequities_deepplus_snap_v1_06.security_event_message = {}

-- Size: Security Event Message
iex_iexequities_deepplus_snap_v1_06.security_event_message.size =
  iex_iexequities_deepplus_snap_v1_06.security_event.size + 
  iex_iexequities_deepplus_snap_v1_06.timestamp.size + 
  iex_iexequities_deepplus_snap_v1_06.symbol.size

-- Display: Security Event Message
iex_iexequities_deepplus_snap_v1_06.security_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Event Message
iex_iexequities_deepplus_snap_v1_06.security_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Event: Byte
  index, security_event = iex_iexequities_deepplus_snap_v1_06.security_event.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = iex_iexequities_deepplus_snap_v1_06.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: String
  index, symbol = iex_iexequities_deepplus_snap_v1_06.symbol.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Event Message
iex_iexequities_deepplus_snap_v1_06.security_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.security_event_message, buffer(offset, 0))
    local index = iex_iexequities_deepplus_snap_v1_06.security_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexequities_deepplus_snap_v1_06.security_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexequities_deepplus_snap_v1_06.security_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Short Sale Price Test Status Message: The Short Sale Price Test Message is used to indicate when
-- a short sale price test restriction is in effect for a security.

iex_iexequities_deepplus_snap_v1_06.short_sale_price_test_status_message = {}

-- Size: Short Sale Price Test Status Message
iex_iexequities_deepplus_snap_v1_06.short_sale_price_test_status_message.size =
  iex_iexequities_deepplus_snap_v1_06.short_sale_price_test_status.size + 
  iex_iexequities_deepplus_snap_v1_06.timestamp.size + 
  iex_iexequities_deepplus_snap_v1_06.symbol.size + 
  iex_iexequities_deepplus_snap_v1_06.detail.size

-- Display: Short Sale Price Test Status Message
iex_iexequities_deepplus_snap_v1_06.short_sale_price_test_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Short Sale Price Test Status Message
iex_iexequities_deepplus_snap_v1_06.short_sale_price_test_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Short Sale Price Test Status: Byte (int)
  index, short_sale_price_test_status = iex_iexequities_deepplus_snap_v1_06.short_sale_price_test_status.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = iex_iexequities_deepplus_snap_v1_06.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: String
  index, symbol = iex_iexequities_deepplus_snap_v1_06.symbol.dissect(buffer, index, packet, parent)

  -- Detail: Byte
  index, detail = iex_iexequities_deepplus_snap_v1_06.detail.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Short Sale Price Test Status Message
iex_iexequities_deepplus_snap_v1_06.short_sale_price_test_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.short_sale_price_test_status_message, buffer(offset, 0))
    local index = iex_iexequities_deepplus_snap_v1_06.short_sale_price_test_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexequities_deepplus_snap_v1_06.short_sale_price_test_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexequities_deepplus_snap_v1_06.short_sale_price_test_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Operational Halt Status Message: The Exchange may suspend trading of one or more securities on
-- IEX for operational reasons and indicates such operational halt using the Operational Halt Status
-- Message.

iex_iexequities_deepplus_snap_v1_06.operational_halt_status_message = {}

-- Size: Operational Halt Status Message
iex_iexequities_deepplus_snap_v1_06.operational_halt_status_message.size =
  iex_iexequities_deepplus_snap_v1_06.operational_halt_status.size + 
  iex_iexequities_deepplus_snap_v1_06.timestamp.size + 
  iex_iexequities_deepplus_snap_v1_06.symbol.size

-- Display: Operational Halt Status Message
iex_iexequities_deepplus_snap_v1_06.operational_halt_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Operational Halt Status Message
iex_iexequities_deepplus_snap_v1_06.operational_halt_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Operational Halt Status: Byte
  index, operational_halt_status = iex_iexequities_deepplus_snap_v1_06.operational_halt_status.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = iex_iexequities_deepplus_snap_v1_06.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: String
  index, symbol = iex_iexequities_deepplus_snap_v1_06.symbol.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Operational Halt Status Message
iex_iexequities_deepplus_snap_v1_06.operational_halt_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.operational_halt_status_message, buffer(offset, 0))
    local index = iex_iexequities_deepplus_snap_v1_06.operational_halt_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexequities_deepplus_snap_v1_06.operational_halt_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexequities_deepplus_snap_v1_06.operational_halt_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Retail Liquidity Indicator Message: broadcasts a real-time Retail Liquidity Indicator Message
-- each time there is an update to IEX's eligible retail liquidity interest during the trading day

iex_iexequities_deepplus_snap_v1_06.retail_liquidity_indicator_message = {}

-- Size: Retail Liquidity Indicator Message
iex_iexequities_deepplus_snap_v1_06.retail_liquidity_indicator_message.size =
  iex_iexequities_deepplus_snap_v1_06.retail_liquidity_indicator.size + 
  iex_iexequities_deepplus_snap_v1_06.timestamp.size + 
  iex_iexequities_deepplus_snap_v1_06.symbol.size

-- Display: Retail Liquidity Indicator Message
iex_iexequities_deepplus_snap_v1_06.retail_liquidity_indicator_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Retail Liquidity Indicator Message
iex_iexequities_deepplus_snap_v1_06.retail_liquidity_indicator_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Retail Liquidity Indicator: Byte
  index, retail_liquidity_indicator = iex_iexequities_deepplus_snap_v1_06.retail_liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = iex_iexequities_deepplus_snap_v1_06.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: String
  index, symbol = iex_iexequities_deepplus_snap_v1_06.symbol.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Retail Liquidity Indicator Message
iex_iexequities_deepplus_snap_v1_06.retail_liquidity_indicator_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.retail_liquidity_indicator_message, buffer(offset, 0))
    local index = iex_iexequities_deepplus_snap_v1_06.retail_liquidity_indicator_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexequities_deepplus_snap_v1_06.retail_liquidity_indicator_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexequities_deepplus_snap_v1_06.retail_liquidity_indicator_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trading Status Message: The Trading Status Message is used to indicate the current trading status
-- of a security.

iex_iexequities_deepplus_snap_v1_06.trading_status_message = {}

-- Size: Trading Status Message
iex_iexequities_deepplus_snap_v1_06.trading_status_message.size =
  iex_iexequities_deepplus_snap_v1_06.trading_status.size + 
  iex_iexequities_deepplus_snap_v1_06.timestamp.size + 
  iex_iexequities_deepplus_snap_v1_06.symbol.size + 
  iex_iexequities_deepplus_snap_v1_06.reason.size

-- Display: Trading Status Message
iex_iexequities_deepplus_snap_v1_06.trading_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading Status Message
iex_iexequities_deepplus_snap_v1_06.trading_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Trading Status: Byte
  index, trading_status = iex_iexequities_deepplus_snap_v1_06.trading_status.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = iex_iexequities_deepplus_snap_v1_06.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: String
  index, symbol = iex_iexequities_deepplus_snap_v1_06.symbol.dissect(buffer, index, packet, parent)

  -- Reason: String
  index, reason = iex_iexequities_deepplus_snap_v1_06.reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trading Status Message
iex_iexequities_deepplus_snap_v1_06.trading_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.trading_status_message, buffer(offset, 0))
    local index = iex_iexequities_deepplus_snap_v1_06.trading_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexequities_deepplus_snap_v1_06.trading_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexequities_deepplus_snap_v1_06.trading_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Directory Flags

iex_iexequities_deepplus_snap_v1_06.security_directory_flags = {}

-- Size: Security Directory Flags
iex_iexequities_deepplus_snap_v1_06.security_directory_flags.size = 1

-- Parse: Security Directory Flags
iex_iexequities_deepplus_snap_v1_06.security_directory_flags.parse = TvbRange.le_uint

-- Display: Security Directory Flags
iex_iexequities_deepplus_snap_v1_06.security_directory_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Etp flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Etp"
  end
  -- Is When Issued flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "When Issued"
  end
  -- Is Test Security flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Test Security"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Security Directory Flags
iex_iexequities_deepplus_snap_v1_06.security_directory_flags.bits = function(range, value, packet, parent)

  -- Unused 5: 5 Bit
  tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.unused_5, range, value)

  -- Etp: 1 Bit
  tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.etp, range, value)

  -- When Issued: 1 Bit
  tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.when_issued, range, value)

  -- Test Security: 1 Bit
  tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.test_security, range, value)
end

-- Dissect: Security Directory Flags
iex_iexequities_deepplus_snap_v1_06.security_directory_flags.dissect = function(buffer, offset, packet, parent)
  local size = iex_iexequities_deepplus_snap_v1_06.security_directory_flags.size
  local range = buffer(offset, size)
  local value = iex_iexequities_deepplus_snap_v1_06.security_directory_flags.parse(range)
  local display = iex_iexequities_deepplus_snap_v1_06.security_directory_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.security_directory_flags, range, display)

  if show.structs then
    iex_iexequities_deepplus_snap_v1_06.security_directory_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Security Directory Message: The System Event Message is used to indicate events that apply to the
-- market or the data feed.

iex_iexequities_deepplus_snap_v1_06.security_directory_message = {}

-- Size: Security Directory Message
iex_iexequities_deepplus_snap_v1_06.security_directory_message.size =
  iex_iexequities_deepplus_snap_v1_06.security_directory_flags.size + 
  iex_iexequities_deepplus_snap_v1_06.timestamp.size + 
  iex_iexequities_deepplus_snap_v1_06.symbol.size + 
  iex_iexequities_deepplus_snap_v1_06.round_lot_size.size + 
  iex_iexequities_deepplus_snap_v1_06.adjusted_poc_price.size + 
  iex_iexequities_deepplus_snap_v1_06.luld_tier.size

-- Display: Security Directory Message
iex_iexequities_deepplus_snap_v1_06.security_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Directory Message
iex_iexequities_deepplus_snap_v1_06.security_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Directory Flags: Struct of 4 fields
  index, security_directory_flags = iex_iexequities_deepplus_snap_v1_06.security_directory_flags.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = iex_iexequities_deepplus_snap_v1_06.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: String
  index, symbol = iex_iexequities_deepplus_snap_v1_06.symbol.dissect(buffer, index, packet, parent)

  -- Round Lot Size: Integer
  index, round_lot_size = iex_iexequities_deepplus_snap_v1_06.round_lot_size.dissect(buffer, index, packet, parent)

  -- Adjusted Poc Price: Price
  index, adjusted_poc_price = iex_iexequities_deepplus_snap_v1_06.adjusted_poc_price.dissect(buffer, index, packet, parent)

  -- Luld Tier: Byte (int)
  index, luld_tier = iex_iexequities_deepplus_snap_v1_06.luld_tier.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Directory Message
iex_iexequities_deepplus_snap_v1_06.security_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.security_directory_message, buffer(offset, 0))
    local index = iex_iexequities_deepplus_snap_v1_06.security_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexequities_deepplus_snap_v1_06.security_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexequities_deepplus_snap_v1_06.security_directory_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Event Message: The System Event Message is used to indicate events that apply to the
-- market or the data feed.

iex_iexequities_deepplus_snap_v1_06.system_event_message = {}

-- Size: System Event Message
iex_iexequities_deepplus_snap_v1_06.system_event_message.size =
  iex_iexequities_deepplus_snap_v1_06.system_event.size + 
  iex_iexequities_deepplus_snap_v1_06.timestamp.size

-- Display: System Event Message
iex_iexequities_deepplus_snap_v1_06.system_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Event Message
iex_iexequities_deepplus_snap_v1_06.system_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- System Event: Byte
  index, system_event = iex_iexequities_deepplus_snap_v1_06.system_event.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = iex_iexequities_deepplus_snap_v1_06.timestamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Event Message
iex_iexequities_deepplus_snap_v1_06.system_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.system_event_message, buffer(offset, 0))
    local index = iex_iexequities_deepplus_snap_v1_06.system_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexequities_deepplus_snap_v1_06.system_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexequities_deepplus_snap_v1_06.system_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Iex Tp Message Data: One complete Iex Deep Plus formatted message, may be any Deep Plus message
-- type, see the Iex Transport specification

iex_iexequities_deepplus_snap_v1_06.iex_tp_message_data = {}

-- Dispatch: Iex Tp Message Data
iex_iexequities_deepplus_snap_v1_06.iex_tp_message_data.dispatch = {
  ["S"] = iex_iexequities_deepplus_snap_v1_06.system_event_message.dissect,
  ["D"] = iex_iexequities_deepplus_snap_v1_06.security_directory_message.dissect,
  ["H"] = iex_iexequities_deepplus_snap_v1_06.trading_status_message.dissect,
  ["I"] = iex_iexequities_deepplus_snap_v1_06.retail_liquidity_indicator_message.dissect,
  ["O"] = iex_iexequities_deepplus_snap_v1_06.operational_halt_status_message.dissect,
  ["P"] = iex_iexequities_deepplus_snap_v1_06.short_sale_price_test_status_message.dissect,
  ["E"] = iex_iexequities_deepplus_snap_v1_06.security_event_message.dissect,
  ["a"] = iex_iexequities_deepplus_snap_v1_06.add_order_message.dissect,
  ["M"] = iex_iexequities_deepplus_snap_v1_06.order_modify_message.dissect,
  ["R"] = iex_iexequities_deepplus_snap_v1_06.order_delete_message.dissect,
  ["L"] = iex_iexequities_deepplus_snap_v1_06.order_executed_message.dissect,
  ["T"] = iex_iexequities_deepplus_snap_v1_06.trade_message.dissect,
  ["B"] = iex_iexequities_deepplus_snap_v1_06.trade_break_message.dissect,
  ["C"] = iex_iexequities_deepplus_snap_v1_06.clear_book_message.dissect,
}

-- Dissect: Iex Tp Message Data
iex_iexequities_deepplus_snap_v1_06.iex_tp_message_data.dissect = function(buffer, offset, packet, parent, iex_tp_message_type)
  local dissect = iex_iexequities_deepplus_snap_v1_06.iex_tp_message_data.dispatch[iex_tp_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Iextp Header: IexTp header of the wrapped feed message

iex_iexequities_deepplus_snap_v1_06.iextp_header = {}

-- Size: Iextp Header
iex_iexequities_deepplus_snap_v1_06.iextp_header.size =
  iex_iexequities_deepplus_snap_v1_06.version.size + 
  iex_iexequities_deepplus_snap_v1_06.reserved.size + 
  iex_iexequities_deepplus_snap_v1_06.message_protocol_id.size + 
  iex_iexequities_deepplus_snap_v1_06.channel_id.size + 
  iex_iexequities_deepplus_snap_v1_06.session_id.size + 
  iex_iexequities_deepplus_snap_v1_06.payload_length.size + 
  iex_iexequities_deepplus_snap_v1_06.message_count.size + 
  iex_iexequities_deepplus_snap_v1_06.stream_offset.size + 
  iex_iexequities_deepplus_snap_v1_06.first_message_sequence_number.size + 
  iex_iexequities_deepplus_snap_v1_06.send_time.size

-- Display: Iextp Header
iex_iexequities_deepplus_snap_v1_06.iextp_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Iextp Header
iex_iexequities_deepplus_snap_v1_06.iextp_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Version: 1 Byte Unsigned Fixed Width Integer
  index, version = iex_iexequities_deepplus_snap_v1_06.version.dissect(buffer, index, packet, parent)

  -- Reserved: 1 Byte
  if show.padding then
    index, reserved = iex_iexequities_deepplus_snap_v1_06.reserved.dissect(buffer, index, packet, parent)
  else
    index = index + iex_iexequities_deepplus_snap_v1_06.reserved.size
  end

  -- Message Protocol Id: 2 Byte Unsigned Fixed Width Integer
  index, message_protocol_id = iex_iexequities_deepplus_snap_v1_06.message_protocol_id.dissect(buffer, index, packet, parent)

  -- Channel Id: Integer
  index, channel_id = iex_iexequities_deepplus_snap_v1_06.channel_id.dissect(buffer, index, packet, parent)

  -- Session Id: Integer
  index, session_id = iex_iexequities_deepplus_snap_v1_06.session_id.dissect(buffer, index, packet, parent)

  -- Payload Length: 2 Byte Unsigned Fixed Width Integer
  index, payload_length = iex_iexequities_deepplus_snap_v1_06.payload_length.dissect(buffer, index, packet, parent)

  -- Message Count: 2 Byte Unsigned Fixed Width Integer
  index, message_count = iex_iexequities_deepplus_snap_v1_06.message_count.dissect(buffer, index, packet, parent)

  -- Stream Offset: 8 Byte Signed Fixed Width Integer
  index, stream_offset = iex_iexequities_deepplus_snap_v1_06.stream_offset.dissect(buffer, index, packet, parent)

  -- First Message Sequence Number: 8 Byte Signed Fixed Width Integer
  index, first_message_sequence_number = iex_iexequities_deepplus_snap_v1_06.first_message_sequence_number.dissect(buffer, index, packet, parent)

  -- Send Time: 8 Byte Signed Fixed Width Integer
  index, send_time = iex_iexequities_deepplus_snap_v1_06.send_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Iextp Header
iex_iexequities_deepplus_snap_v1_06.iextp_header.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.iextp_header, buffer(offset, 0))
    local index = iex_iexequities_deepplus_snap_v1_06.iextp_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexequities_deepplus_snap_v1_06.iextp_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexequities_deepplus_snap_v1_06.iextp_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Snapshot Data Message: Carries one complete Deep Plus feed message wrapped with an IexTp header
-- providing Deep Plus feed sequencing and timing information

iex_iexequities_deepplus_snap_v1_06.snapshot_data_message = {}

-- Read runtime size of: Snapshot Data Message
iex_iexequities_deepplus_snap_v1_06.snapshot_data_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Iex Tp Message Block Length
  local iex_tp_message_block_length = buffer(offset + 40, 2):le_uint()

  return iex_tp_message_block_length + 42
end

-- Display: Snapshot Data Message
iex_iexequities_deepplus_snap_v1_06.snapshot_data_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Snapshot Data Message
iex_iexequities_deepplus_snap_v1_06.snapshot_data_message.fields = function(buffer, offset, packet, parent, size_of_snapshot_data_message)
  local index = offset

  -- Iextp Header: Struct of 10 fields
  index, iextp_header = iex_iexequities_deepplus_snap_v1_06.iextp_header.dissect(buffer, index, packet, parent)

  -- Iex Tp Message Block Length: Integer
  index, iex_tp_message_block_length = iex_iexequities_deepplus_snap_v1_06.iex_tp_message_block_length.dissect(buffer, index, packet, parent)

  -- Iex Tp Message Length: Integer
  index, iex_tp_message_length = iex_iexequities_deepplus_snap_v1_06.iex_tp_message_length.dissect(buffer, index, packet, parent)

  -- Iex Tp Message Type: Byte
  index, iex_tp_message_type = iex_iexequities_deepplus_snap_v1_06.iex_tp_message_type.dissect(buffer, index, packet, parent)

  -- Iex Tp Message Data: Runtime Type with 14 branches
  index = iex_iexequities_deepplus_snap_v1_06.iex_tp_message_data.dissect(buffer, index, packet, parent, iex_tp_message_type)

  return index
end

-- Dissect: Snapshot Data Message
iex_iexequities_deepplus_snap_v1_06.snapshot_data_message.dissect = function(buffer, offset, packet, parent, size_of_snapshot_data_message)
  local size_of_snapshot_data_message = iex_iexequities_deepplus_snap_v1_06.snapshot_data_message.size(buffer, offset)
  local index = offset + size_of_snapshot_data_message

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.snapshot_data_message, buffer(offset, 0))
    local current = iex_iexequities_deepplus_snap_v1_06.snapshot_data_message.fields(buffer, offset, packet, parent, size_of_snapshot_data_message)
    tree.set_len(parent, size_of_snapshot_data_message)
    local display = iex_iexequities_deepplus_snap_v1_06.snapshot_data_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    iex_iexequities_deepplus_snap_v1_06.snapshot_data_message.fields(buffer, offset, packet, parent, size_of_snapshot_data_message)

    return index
  end
end

-- ***********************************************************************
-- Snapshot Start Message: First message of a Snapshot Response sent from the Deep Plus Snap server
-- when a Snapshot Request is successful

iex_iexequities_deepplus_snap_v1_06.snapshot_start_message = {}

-- Size: Snapshot Start Message
iex_iexequities_deepplus_snap_v1_06.snapshot_start_message.size =
  iex_iexequities_deepplus_snap_v1_06.snapshot_length.size

-- Display: Snapshot Start Message
iex_iexequities_deepplus_snap_v1_06.snapshot_start_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Snapshot Start Message
iex_iexequities_deepplus_snap_v1_06.snapshot_start_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Snapshot Length: Long
  index, snapshot_length = iex_iexequities_deepplus_snap_v1_06.snapshot_length.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Snapshot Start Message
iex_iexequities_deepplus_snap_v1_06.snapshot_start_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.snapshot_start_message, buffer(offset, 0))
    local index = iex_iexequities_deepplus_snap_v1_06.snapshot_start_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexequities_deepplus_snap_v1_06.snapshot_start_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexequities_deepplus_snap_v1_06.snapshot_start_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Error Response Message: Sent by the Deep Plus Snap server to the client when a Snapshot Request
-- is rejected

iex_iexequities_deepplus_snap_v1_06.error_response_message = {}

-- Size: Error Response Message
iex_iexequities_deepplus_snap_v1_06.error_response_message.size =
  iex_iexequities_deepplus_snap_v1_06.reject_reason_code.size

-- Display: Error Response Message
iex_iexequities_deepplus_snap_v1_06.error_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Error Response Message
iex_iexequities_deepplus_snap_v1_06.error_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reject Reason Code: Byte
  index, reject_reason_code = iex_iexequities_deepplus_snap_v1_06.reject_reason_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Error Response Message
iex_iexequities_deepplus_snap_v1_06.error_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.error_response_message, buffer(offset, 0))
    local index = iex_iexequities_deepplus_snap_v1_06.error_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexequities_deepplus_snap_v1_06.error_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexequities_deepplus_snap_v1_06.error_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Snapshot Request Message: The Snapshot Request message is sent from the client to the Deep Plus
-- Snap server to authenticate and request a Snapshot Response

iex_iexequities_deepplus_snap_v1_06.snapshot_request_message = {}

-- Size: Snapshot Request Message
iex_iexequities_deepplus_snap_v1_06.snapshot_request_message.size =
  iex_iexequities_deepplus_snap_v1_06.authentication_token.size + 
  iex_iexequities_deepplus_snap_v1_06.channel_id.size + 
  iex_iexequities_deepplus_snap_v1_06.session_id.size + 
  iex_iexequities_deepplus_snap_v1_06.minimum_sequence_number.size

-- Display: Snapshot Request Message
iex_iexequities_deepplus_snap_v1_06.snapshot_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Snapshot Request Message
iex_iexequities_deepplus_snap_v1_06.snapshot_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Authentication Token: String
  index, authentication_token = iex_iexequities_deepplus_snap_v1_06.authentication_token.dissect(buffer, index, packet, parent)

  -- Channel Id: Integer
  index, channel_id = iex_iexequities_deepplus_snap_v1_06.channel_id.dissect(buffer, index, packet, parent)

  -- Session Id: Integer
  index, session_id = iex_iexequities_deepplus_snap_v1_06.session_id.dissect(buffer, index, packet, parent)

  -- Minimum Sequence Number: Long
  index, minimum_sequence_number = iex_iexequities_deepplus_snap_v1_06.minimum_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Snapshot Request Message
iex_iexequities_deepplus_snap_v1_06.snapshot_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.snapshot_request_message, buffer(offset, 0))
    local index = iex_iexequities_deepplus_snap_v1_06.snapshot_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexequities_deepplus_snap_v1_06.snapshot_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexequities_deepplus_snap_v1_06.snapshot_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message Data: Branch

iex_iexequities_deepplus_snap_v1_06.message_data = {}

-- Dispatch: Message Data
iex_iexequities_deepplus_snap_v1_06.message_data.dispatch = {
  ["r"] = iex_iexequities_deepplus_snap_v1_06.snapshot_request_message.dissect,
  ["e"] = iex_iexequities_deepplus_snap_v1_06.error_response_message.dissect,
  ["s"] = iex_iexequities_deepplus_snap_v1_06.snapshot_start_message.dissect,
  ["d"] = iex_iexequities_deepplus_snap_v1_06.snapshot_data_message.dissect,
  ["x"] = iex_iexequities_deepplus_snap_v1_06.snapshot_end_message.dissect,
}

-- Dissect: Message Data
iex_iexequities_deepplus_snap_v1_06.message_data.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = iex_iexequities_deepplus_snap_v1_06.message_data.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Snap message header

iex_iexequities_deepplus_snap_v1_06.message_header = {}

-- Size: Message Header
iex_iexequities_deepplus_snap_v1_06.message_header.size =
  iex_iexequities_deepplus_snap_v1_06.message_length.size + 
  iex_iexequities_deepplus_snap_v1_06.message_type.size

-- Display: Message Header
iex_iexequities_deepplus_snap_v1_06.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
iex_iexequities_deepplus_snap_v1_06.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = iex_iexequities_deepplus_snap_v1_06.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Ascii String Enum with 5 values
  index, message_type = iex_iexequities_deepplus_snap_v1_06.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
iex_iexequities_deepplus_snap_v1_06.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.message_header, buffer(offset, 0))
    local index = iex_iexequities_deepplus_snap_v1_06.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexequities_deepplus_snap_v1_06.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexequities_deepplus_snap_v1_06.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: Snap message

iex_iexequities_deepplus_snap_v1_06.message = {}

-- Display: Message
iex_iexequities_deepplus_snap_v1_06.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
iex_iexequities_deepplus_snap_v1_06.message.fields = function(buffer, offset, packet, parent, size_of_message)
  local index = offset

  -- Message Header: Struct of 2 fields
  index, message_header = iex_iexequities_deepplus_snap_v1_06.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):string()

  -- Message Data: Runtime Type with 5 branches
  index = iex_iexequities_deepplus_snap_v1_06.message_data.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
iex_iexequities_deepplus_snap_v1_06.message.dissect = function(buffer, offset, packet, parent, size_of_message)
  local index = offset + size_of_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06.fields.message, buffer(offset, 0))
    local decoded, failure = pcall(iex_iexequities_deepplus_snap_v1_06.message.fields, bounded, offset, packet, parent, size_of_message)
    if not decoded then
      undecoded(failure, parent, omi_iex_iexequities_deepplus_snap_v1_06.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_iex_iexequities_deepplus_snap_v1_06.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end
    tree.set_len(parent, size_of_message)
    local display = iex_iexequities_deepplus_snap_v1_06.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(iex_iexequities_deepplus_snap_v1_06.message.fields, bounded, offset, packet, parent, size_of_message)
    if not decoded then
      undecoded(failure, parent, omi_iex_iexequities_deepplus_snap_v1_06.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_iex_iexequities_deepplus_snap_v1_06.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Message
local message_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < iex_iexequities_deepplus_snap_v1_06.message_header.size then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- Parse runtime size
  local current = buffer(index, 2):le_uint() + 2

  -- Check if enough bytes remain
  if remaining < current then
    return -(current - remaining)
  end

  return remaining, current
end

-- ***********************************************************************
-- Packet: Snap Tcp Packet

iex_iexequities_deepplus_snap_v1_06.packet = {}

-- Verify required size of Tcp packet
iex_iexequities_deepplus_snap_v1_06.packet.requiredsize = function(buffer)
  return buffer:len() >= iex_iexequities_deepplus_snap_v1_06.message_header.size
end

-- Dissect Packet
iex_iexequities_deepplus_snap_v1_06.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Message
  local end_of_payload = buffer:len()

  -- Message: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_message = message_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_message < 3 then
      parent:add_proto_expert_info(omi_iex_iexequities_deepplus_snap_v1_06.experts.message_length_too_small, "Message of "..size_of_message.." bytes ends inside its Message Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_message):tvb()
      index = iex_iexequities_deepplus_snap_v1_06.message.dissect(frame, index, packet, parent, size_of_message)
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
function omi_iex_iexequities_deepplus_snap_v1_06.init()
end

-- Dissector for Iex IexEquities DeepPlus Snap 1.06
function omi_iex_iexequities_deepplus_snap_v1_06.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_iex_iexequities_deepplus_snap_v1_06.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_iex_iexequities_deepplus_snap_v1_06, buffer(), omi_iex_iexequities_deepplus_snap_v1_06.description, "("..buffer:len().." Bytes)")
  return iex_iexequities_deepplus_snap_v1_06.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Iex IexEquities DeepPlus Snap 1.06 (Tcp)
local function omi_iex_iexequities_deepplus_snap_v1_06_tcp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not iex_iexequities_deepplus_snap_v1_06.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_iex_iexequities_deepplus_snap_v1_06
  omi_iex_iexequities_deepplus_snap_v1_06.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Iex IexEquities DeepPlus Snap 1.06
omi_iex_iexequities_deepplus_snap_v1_06:register_heuristic("tcp", omi_iex_iexequities_deepplus_snap_v1_06_tcp_heuristic)

-- Register Iex IexEquities DeepPlus Snap 1.06 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_iex_iexequities_deepplus_snap_v1_06)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Investors Exchange
--   Version: 1.06
--   Since: 1.00
--   Date: Friday, August 21, 2026
--   Specification: IEX DEEP+ SNAP Specification v1.06 (PDF).pdf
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
