-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Coinbase CoinbaseDerivatives OrdersApi Sbe 1.9 Protocol
local omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9 = Proto("Omi.Coinbase.CoinbaseDerivatives.OrdersApi.Sbe.v1.9", "Coinbase CoinbaseDerivatives OrdersApi Sbe 1.9")

-- Protocol table
local coinbase_coinbasederivatives_ordersapi_sbe_v1_9 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Coinbase CoinbaseDerivatives OrdersApi Sbe 1.9 Fields
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.account = ProtoField.new("Account", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.account", ftypes.STRING, nil, nil, nil, "Account, a zero padded ascii string")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.available_qty = ProtoField.new("Available Qty", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.availableqty", ftypes.INT32, nil, nil, nil, "availableQty")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.begin_exec_id = ProtoField.new("Begin Exec Id", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.beginexecid", ftypes.INT64, nil, nil, nil, "beginExecId")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.block_length = ProtoField.new("Block Length", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.blocklength", ftypes.UINT16, nil, nil, nil, "Length of the root of the message contained before repeating groups or variable-length fields")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.cancel_order_reject_details = ProtoField.new("Cancel Order Reject Details", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.cancelorderrejectdetails", ftypes.STRING, nil, nil, nil, "details")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.cancel_order_reject_reason = ProtoField.new("Cancel Order Reject Reason", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.cancelorderrejectreason", ftypes.UINT8, nil, nil, nil, "rejectReason")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.cancel_reason = ProtoField.new("Cancel Reason", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.cancelreason", ftypes.UINT8, nil, nil, nil, "cancelReason")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.canceled_count = ProtoField.new("Canceled Count", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.canceledcount", ftypes.INT32, nil, nil, nil, "canceledCount")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.client_order_id = ProtoField.new("Client Order Id", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.clientorderid", ftypes.INT64, nil, nil, nil, "clientOrderId")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.correlation_id = ProtoField.new("Correlation Id", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.correlationid", ftypes.INT64, nil, nil, nil, "correlationId")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.current_session_only = ProtoField.new("Current Session Only", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.currentsessiononly", ftypes.INT8, nil, nil, nil, "currentSessionOnly")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.data = ProtoField.new("Data", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.data", ftypes.STRING, nil, nil, nil, "data data struct")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.data_length = ProtoField.new("Data Length", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.datalength", ftypes.UINT8)
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.data_value = ProtoField.new("Data Value", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.datavalue", ftypes.BYTES)
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.details = ProtoField.new("Details", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.details", ftypes.STRING, nil, nil, nil, "Logout details")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.end_exec_id = ProtoField.new("End Exec Id", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.endexecid", ftypes.INT64, nil, nil, nil, "endExecId")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.error_message = ProtoField.new("Error Message", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.errormessage", ftypes.STRING, nil, nil, nil, "errorMessage")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.event_resend_reject_details = ProtoField.new("Event Resend Reject Details", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.eventresendrejectdetails", ftypes.STRING, nil, nil, nil, "details")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.exec_id = ProtoField.new("Exec Id", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.execid", ftypes.INT64, nil, nil, nil, "execId")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.fill_price = ProtoField.new("Fill Price", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.fillprice", ftypes.DOUBLE, nil, nil, nil, "fillPrice")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.fill_qty = ProtoField.new("Fill Qty", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.fillqty", ftypes.INT32, nil, nil, nil, "fillQty")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.filled_vwap = ProtoField.new("Filled Vwap", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.filledvwap", ftypes.DOUBLE, nil, nil, nil, "filledVwap")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.from_sequence_number = ProtoField.new("From Sequence Number", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.fromsequencenumber", ftypes.UINT32, nil, nil, nil, "fromSequenceNumber")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.gap_fill_padding = ProtoField.new("Gap Fill Padding", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.gapfillpadding", ftypes.UINT32, nil, nil, nil, "padding")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.good_til_date = ProtoField.new("Good Til Date", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.goodtildate", ftypes.UINT16, nil, nil, nil, "goodTilDate")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.halt_reason = ProtoField.new("Halt Reason", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.haltreason", ftypes.UINT8, nil, nil, nil, "haltReason")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.heartbeat_interval_seconds = ProtoField.new("Heartbeat Interval Seconds", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.heartbeatintervalseconds", ftypes.INT32, nil, nil, nil, "heartbeatIntervalSeconds")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.instrument_id = ProtoField.new("Instrument Id", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.instrumentid", ftypes.INT32, nil, nil, nil, "instrumentId")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.instrument_status = ProtoField.new("Instrument Status", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.instrumentstatus", ftypes.UINT8, nil, nil, nil, "status")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.is_aggressor = ProtoField.new("Is Aggressor", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.isaggressor", ftypes.INT8, nil, nil, nil, "isAggressor")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.is_last_message = ProtoField.new("Is Last Message", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.islastmessage", ftypes.INT8, nil, nil, nil, "isLastMessage")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.is_resend = ProtoField.new("Is Resend", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.isresend", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Possibly resent message indicator (Bit 0)")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.last_exec_id = ProtoField.new("Last Exec Id", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.lastexecid", ftypes.INT64, nil, nil, nil, "lastExecId")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.last_processed_fill_id = ProtoField.new("Last Processed Fill Id", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.lastprocessedfillid", ftypes.INT64, nil, nil, nil, "lastProcessedFillId")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.last_processed_seq_no = ProtoField.new("Last Processed Seq No", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.lastprocessedseqno", ftypes.UINT32, nil, nil, nil, "Highest sequence number the sender has processed from the counterparty")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.leg_1_fill_price = ProtoField.new("Leg 1 Fill Price", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.leg1fillprice", ftypes.DOUBLE, nil, nil, nil, "leg1FillPrice")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.leg_2_fill_price = ProtoField.new("Leg 2 Fill Price", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.leg2fillprice", ftypes.DOUBLE, nil, nil, nil, "leg2FillPrice")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.limit_price = ProtoField.new("Limit Price", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.limitprice", ftypes.DOUBLE, nil, nil, nil, "limitPrice")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.logout_reason = ProtoField.new("Logout Reason", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.logoutreason", ftypes.STRING, nil, nil, nil, "reason")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.match_id = ProtoField.new("Match Id", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.matchid", ftypes.INT64, nil, nil, nil, "matchId")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.message_length = ProtoField.new("Message Length", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.messagelength", ftypes.UINT16, nil, nil, nil, "Total message length in bytes including this header")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.min_qty = ProtoField.new("Min Qty", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.minqty", ftypes.INT32, nil, nil, nil, "minQty")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.new_limit_price = ProtoField.new("New Limit Price", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.newlimitprice", ftypes.DOUBLE, nil, nil, nil, "newLimitPrice")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.new_order_flags = ProtoField.new("New Order Flags", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.neworderflags", ftypes.STRING, nil, nil, nil, "NewOrderFlags bit set")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.new_quantity = ProtoField.new("New Quantity", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.newquantity", ftypes.INT32, nil, nil, nil, "newQuantity")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.new_sequence_number = ProtoField.new("New Sequence Number", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.newsequencenumber", ftypes.UINT32, nil, nil, nil, "newSequenceNumber")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.num_users_affected = ProtoField.new("Num Users Affected", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.numusersaffected", ftypes.INT32, nil, nil, nil, "numUsersAffected")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.only_current_session = ProtoField.new("Only Current Session", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.onlycurrentsession", ftypes.INT8, nil, nil, nil, "onlyCurrentSession")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.order_id = ProtoField.new("Order Id", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.orderid", ftypes.INT64, nil, nil, nil, "orderId")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.order_id_optional = ProtoField.new("Order Id Optional", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.orderidoptional", ftypes.INT64, nil, nil, nil, "orderId")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.order_reject_details = ProtoField.new("Order Reject Details", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.orderrejectdetails", ftypes.STRING, nil, nil, nil, "details")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.order_reject_reason = ProtoField.new("Order Reject Reason", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.orderrejectreason", ftypes.UINT8, nil, nil, nil, "rejectReason")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.padding = ProtoField.new("Padding", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.padding", ftypes.BYTES, nil, nil, nil, "Tcp sbe alignment padding")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.password = ProtoField.new("Password", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.password", ftypes.STRING, nil, nil, nil, "Logon password")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.post_only = ProtoField.new("Post Only", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.postonly", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "postOnly")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.product_id = ProtoField.new("Product Id", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.productid", ftypes.INT32, nil, nil, nil, "productId")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.protocol_id = ProtoField.new("Protocol Id", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.protocolid", ftypes.UINT8, nil, nil, nil, "Coinbase protocol identifier")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.quantity = ProtoField.new("Quantity", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.quantity", ftypes.INT32, nil, nil, nil, "Quantity with 0 decimal places")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.receive_time_utc = ProtoField.new("Receive Time", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.receivetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "receiveTime")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.receive_time = ProtoField.new("Receive Time", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.receivetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "receiveTime")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.ref_sequence_number = ProtoField.new("Ref Sequence Number", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.refsequencenumber", ftypes.UINT32, nil, nil, nil, "refSequenceNumber")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.reject_reason = ProtoField.new("Reject Reason", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.rejectreason", ftypes.INT32, nil, nil, nil, "reason")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.request_time_utc = ProtoField.new("Request Time", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.requesttime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "requestTime")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.request_time = ProtoField.new("Request Time", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.requesttime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "requestTime")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.request_trading_lock = ProtoField.new("Request Trading Lock", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.requesttradinglock", ftypes.INT8, nil, nil, nil, "requestTradingLock")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.resend_reject_reason = ProtoField.new("Resend Reject Reason", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.resendrejectreason", ftypes.INT8, nil, nil, nil, "rejectReason")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.resent_event_count = ProtoField.new("Resent Event Count", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.resenteventcount", ftypes.INT32, nil, nil, nil, "resentEventCount")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.reserved = ProtoField.new("Reserved", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.reserved", ftypes.UINT32, nil, nil, nil, "Reserved for future use")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.reserved_2_to_8 = ProtoField.new("Reserved 2 To 8", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.reserved2to8", ftypes.UINT8, nil, base.DEC, 0xFE, "7 reserved bits")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.reserved_bits = ProtoField.new("Reserved Bits", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.reservedbits", ftypes.UINT8, nil, base.DEC, 0xFE, "Bits reserved for future use")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.reserved_byte = ProtoField.new("Reserved Byte", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.reservedbyte", ftypes.INT8, nil, nil, nil, "reserved")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.reset_seq_num = ProtoField.new("Reset Seq Num", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.resetseqnum", ftypes.INT8, nil, nil, nil, "resetSeqNum")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.schema_id = ProtoField.new("Schema Id", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.schemaid", ftypes.UINT16, nil, nil, nil, "Identifier of the schema publishing the message")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.security_type = ProtoField.new("Security Type", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.securitytype", ftypes.UINT8, nil, nil, nil, "securityType")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.send_time_epoch_nanos_utc = ProtoField.new("Send Time Epoch Nanos", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.sendtimeepochnanos.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "UTC timestamp of when the message was sent, nanoseconds since Unix epoch (January 1st, 1970, 00:00:00 GMT)")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.send_time_epoch_nanos = ProtoField.new("Send Time Epoch Nanos", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.sendtimeepochnanos", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "UTC timestamp of when the message was sent, nanoseconds since Unix epoch (January 1st, 1970, 00:00:00 GMT)")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.sequence_number = ProtoField.new("Sequence Number", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.sequencenumber", ftypes.UINT32, nil, nil, nil, "Outbound sequence number per session")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.server_time_utc = ProtoField.new("Server Time", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.servertime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "serverTime")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.server_time = ProtoField.new("Server Time", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.servertime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "serverTime")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.session_flags = ProtoField.new("Session Flags", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.sessionflags", ftypes.STRING, nil, nil, nil, "Uint8 bit set carrying the isResend indicator")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.side = ProtoField.new("Side", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.side", ftypes.INT8, nil, nil, nil, "1 buy, -1 sell")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.symbol = ProtoField.new("Symbol", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.symbol", ftypes.STRING, nil, nil, nil, "Instrument symbol")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.template_id = ProtoField.new("Template Id", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.templateid", ftypes.UINT16, nil, nil, nil, "Template ID used to encode the message")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.time_in_force = ProtoField.new("Time In Force", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.timeinforce", ftypes.INT8, nil, nil, nil, "timeInForce")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.timestamp_utc = ProtoField.new("Timestamp", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.timestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Nanoseconds since epoch")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.timestamp = ProtoField.new("Timestamp", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.timestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Nanoseconds since epoch")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.to_sequence_number = ProtoField.new("To Sequence Number", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.tosequencenumber", ftypes.UINT32, nil, nil, nil, "toSequenceNumber")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.total_filled = ProtoField.new("Total Filled", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.totalfilled", ftypes.INT32, nil, nil, nil, "totalFilled")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.trader = ProtoField.new("Trader", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.trader", ftypes.STRING, nil, nil, nil, "Trader, a zero padded ascii string")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.trading_instrument_status = ProtoField.new("Trading Instrument Status", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.tradinginstrumentstatus", ftypes.INT8, nil, nil, nil, "status")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.trading_lock_applied = ProtoField.new("Trading Lock Applied", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.tradinglockapplied", ftypes.INT8, nil, nil, nil, "tradingLockApplied")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.username = ProtoField.new("Username", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.username", ftypes.STRING, nil, nil, nil, "Logon username")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.version = ProtoField.new("Version", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.version", ftypes.UINT16, nil, nil, nil, "Schema version")

-- Coinbase CoinbaseDerivatives OrdersApi Sbe 1.9 Framing
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.message_header = ProtoField.new("Message Header", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.messageheader", ftypes.STRING, nil, nil, nil, "Coinbase Orders Api Sbe message header — FIX session fields plus standard SBE header")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.packet = ProtoField.new("Packet", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.packet", ftypes.STRING, nil, nil, nil, "Coinbase Tcp Message Block")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.sbe_message = ProtoField.new("Sbe Message", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.sbemessage", ftypes.STRING, nil, nil, nil, "Coinbase Sbe Message")

-- Coinbase CoinbaseDerivatives OrdersApi 1.9 Application Messages
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.cancel_order_message = ProtoField.new("Cancel Order Message", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.cancelordermessage", ftypes.STRING, nil, nil, nil, "CancelOrderMessage")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.cancel_order_reject_message = ProtoField.new("Cancel Order Reject Message", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.cancelorderrejectmessage", ftypes.STRING, nil, nil, nil, "CancelOrderRejectMessage")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.event_resend_complete_message = ProtoField.new("Event Resend Complete Message", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.eventresendcompletemessage", ftypes.STRING, nil, nil, nil, "EventResendCompleteMessage")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.event_resend_reject_message = ProtoField.new("Event Resend Reject Message", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.eventresendrejectmessage", ftypes.STRING, nil, nil, nil, "EventResendRejectMessage")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.event_resend_request_message = ProtoField.new("Event Resend Request Message", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.eventresendrequestmessage", ftypes.STRING, nil, nil, nil, "EventResendRequestMessage")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.gap_fill_message = ProtoField.new("Gap Fill Message", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.gapfillmessage", ftypes.STRING, nil, nil, nil, "GapFillMessage")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.heartbeat_message = ProtoField.new("Heartbeat Message", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.heartbeatmessage", ftypes.STRING, nil, nil, nil, "HeartbeatMessage")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.instrument_info_message = ProtoField.new("Instrument Info Message", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.instrumentinfomessage", ftypes.STRING, nil, nil, nil, "InstrumentInfoMessage")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.instrument_info_request_message = ProtoField.new("Instrument Info Request Message", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.instrumentinforequestmessage", ftypes.STRING, nil, nil, nil, "InstrumentInfoRequestMessage")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.last_exec_id_message = ProtoField.new("Last Exec Id Message", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.lastexecidmessage", ftypes.STRING, nil, nil, nil, "LastExecIdMessage")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.last_exec_id_request_message = ProtoField.new("Last Exec Id Request Message", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.lastexecidrequestmessage", ftypes.STRING, nil, nil, nil, "LastExecIdRequestMessage")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.logged_out_message = ProtoField.new("Logged Out Message", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.loggedoutmessage", ftypes.STRING, nil, nil, nil, "LoggedOutMessage")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.logon_conf_message = ProtoField.new("Logon Conf Message", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.logonconfmessage", ftypes.STRING, nil, nil, nil, "LogonConfMessage")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.logon_message = ProtoField.new("Logon Message", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.logonmessage", ftypes.STRING, nil, nil, nil, "LogonMessage")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.logout_message = ProtoField.new("Logout Message", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.logoutmessage", ftypes.STRING, nil, nil, nil, "LogoutMessage")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.mass_cancel_order_ack_message = ProtoField.new("Mass Cancel Order Ack Message", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.masscancelorderackmessage", ftypes.STRING, nil, nil, nil, "MassCancelOrderAckMessage")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.mass_cancel_order_message = ProtoField.new("Mass Cancel Order Message", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.masscancelordermessage", ftypes.STRING, nil, nil, nil, "MassCancelOrderMessage")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.mass_cancel_order_reject_message = ProtoField.new("Mass Cancel Order Reject Message", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.masscancelorderrejectmessage", ftypes.STRING, nil, nil, nil, "MassCancelOrderRejectMessage")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.new_ioc_order_message = ProtoField.new("New Ioc Order Message", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.newiocordermessage", ftypes.STRING, nil, nil, nil, "NewIocOrderMessage")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.new_order_message = ProtoField.new("New Order Message", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.newordermessage", ftypes.STRING, nil, nil, nil, "NewOrderMessage")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.obsolete_stream_order_message = ProtoField.new("Obsolete Stream Order Message", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.obsoletestreamordermessage", ftypes.STRING, nil, nil, nil, "ObsoleteStreamOrderMessage")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.order_canceled_message = ProtoField.new("Order Canceled Message", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.ordercanceledmessage", ftypes.STRING, nil, nil, nil, "OrderCanceledMessage")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.order_entered_message = ProtoField.new("Order Entered Message", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.orderenteredmessage", ftypes.STRING, nil, nil, nil, "OrderEnteredMessage")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.order_filled_message = ProtoField.new("Order Filled Message", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.orderfilledmessage", ftypes.STRING, nil, nil, nil, "OrderFilledMessage")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.order_reject_message = ProtoField.new("Order Reject Message", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.orderrejectmessage", ftypes.STRING, nil, nil, nil, "OrderRejectMessage")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.order_replaced_message = ProtoField.new("Order Replaced Message", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.orderreplacedmessage", ftypes.STRING, nil, nil, nil, "OrderReplacedMessage")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.ping_message = ProtoField.new("Ping Message", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.pingmessage", ftypes.STRING, nil, nil, nil, "PingMessage")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.pong_message = ProtoField.new("Pong Message", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.pongmessage", ftypes.STRING, nil, nil, nil, "PongMessage")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.reject_message = ProtoField.new("Reject Message", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.rejectmessage", ftypes.STRING, nil, nil, nil, "RejectMessage")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.replace_order_message = ProtoField.new("Replace Order Message", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.replaceordermessage", ftypes.STRING, nil, nil, nil, "ReplaceOrderMessage")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.resend_request_message = ProtoField.new("Resend Request Message", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.resendrequestmessage", ftypes.STRING, nil, nil, nil, "ResendRequestMessage")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.reset_options_fill_protection_ack_message = ProtoField.new("Reset Options Fill Protection Ack Message", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.resetoptionsfillprotectionackmessage", ftypes.STRING, nil, nil, nil, "ResetOptionsFillProtectionAckMessage")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.reset_options_fill_protection_message = ProtoField.new("Reset Options Fill Protection Message", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.resetoptionsfillprotectionmessage", ftypes.STRING, nil, nil, nil, "ResetOptionsFillProtectionMessage")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.reset_options_fill_protection_reject_message = ProtoField.new("Reset Options Fill Protection Reject Message", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.resetoptionsfillprotectionrejectmessage", ftypes.STRING, nil, nil, nil, "ResetOptionsFillProtectionRejectMessage")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.set_account_message = ProtoField.new("Set Account Message", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.setaccountmessage", ftypes.STRING, nil, nil, nil, "SetAccountMessage")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.set_ack_message = ProtoField.new("Set Ack Message", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.setackmessage", ftypes.STRING, nil, nil, nil, "SetAckMessage")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.set_trader_message = ProtoField.new("Set Trader Message", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.settradermessage", ftypes.STRING, nil, nil, nil, "SetTraderMessage")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.spread_order_filled_message = ProtoField.new("Spread Order Filled Message", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.spreadorderfilledmessage", ftypes.STRING, nil, nil, nil, "SpreadOrderFilledMessage")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.test_request_message = ProtoField.new("Test Request Message", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.testrequestmessage", ftypes.STRING, nil, nil, nil, "TestRequestMessage")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.unlock_trading_ack_message = ProtoField.new("Unlock Trading Ack Message", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.unlocktradingackmessage", ftypes.STRING, nil, nil, nil, "UnlockTradingAckMessage")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.unlock_trading_message = ProtoField.new("Unlock Trading Message", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.unlocktradingmessage", ftypes.STRING, nil, nil, nil, "UnlockTradingMessage")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.unlock_trading_reject_message = ProtoField.new("Unlock Trading Reject Message", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.unlocktradingrejectmessage", ftypes.STRING, nil, nil, nil, "UnlockTradingRejectMessage")

-- Coinbase CoinbaseDerivatives OrdersApi 1.9 Schema Messages
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.order_message = ProtoField.new("Order Message", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.ordermessage", ftypes.STRING, nil, nil, nil, "Message of sbe schema cb.dcm.gateway.sbe.codec.order (schema id 1101)")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.session_message = ProtoField.new("Session Message", "coinbase.coinbasederivatives.ordersapi.sbe.v1.9.sessionmessage", ftypes.STRING, nil, nil, nil, "Message of sbe schema fairx.gateway.sbe.codec.session (schema id 1100)")

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.experts.undecoded = ProtoExpert.new("coinbase.coinbasederivatives.ordersapi.sbe.v1.9.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.experts.trailing_bytes = ProtoExpert.new("coinbase.coinbasederivatives.ordersapi.sbe.v1.9.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.experts.message_length_too_small = ProtoExpert.new("coinbase.coinbasederivatives.ordersapi.sbe.v1.9.messagelengthtoosmall", "Message Length too small to reach the end of its Message Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Coinbase CoinbaseDerivatives OrdersApi Sbe 1.9 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Coinbase CoinbaseDerivatives OrdersApi Sbe 1.9 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.schema_messages = true

-- Register Coinbase CoinbaseDerivatives OrdersApi Sbe 1.9 Show Options
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.prefs.show_schema_messages = Pref.bool("Show Schema Messages", show.schema_messages, "Parse and add Schema Messages to protocol tree")

omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.prefs.show_application_messages then
    show.application_messages = omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.prefs.show_application_messages
  end
  if show.headers ~= omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.prefs.show_headers then
    show.headers = omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.prefs.show_headers
  end
  if show.schema_messages ~= omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.prefs.show_schema_messages then
    show.schema_messages = omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.prefs.show_schema_messages
  end
  if show.structs ~= omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.prefs.show_structs then
    show.structs = omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.prefs.show_structs
  end
  if coinbase_coinbasederivatives_ordersapi_sbe_v1_9.timestamp_format ~= omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.prefs.timestamp_format then
    coinbase_coinbasederivatives_ordersapi_sbe_v1_9.timestamp_format = omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.prefs.timestamp_format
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


-- Mark a sized group whose fields read past its end; raise any other failure as it was
local function undecoded(failure, parent, expert, text)
  if not string.find(tostring(failure), "Range is out of bounds", 1, true) then
    error(failure, 0)
  end

  parent:add_proto_expert_info(expert, text)
end
-----------------------------------------------------------------------
-- Coinbase CoinbaseDerivatives OrdersApi Sbe 1.9 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Account: Account, a zero padded ascii string

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.account = {}

-- Size: Account
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.account.size = 16

-- Display: Account
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.account.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Account: No Value"
  end

  return "Account: "..value
end

-- Dissect: Account
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.account.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.account.size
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

  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.account.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.account, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Available Qty

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.available_qty = {}

-- Size: Available Qty
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.available_qty.size = 4

-- Parse: Available Qty
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.available_qty.parse = TvbRange.le_int

-- Display: Available Qty
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.available_qty.display = function(value)
  return "Available Qty: "..value
end

-- Dissect: Available Qty
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.available_qty.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.available_qty.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.available_qty.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.available_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.available_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Begin Exec Id

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.begin_exec_id = {}

-- Size: Begin Exec Id
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.begin_exec_id.size = 8

-- Parse: Begin Exec Id
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.begin_exec_id.parse = TvbRange.le_int64

-- Display: Begin Exec Id
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.begin_exec_id.display = function(value)
  return "Begin Exec Id: "..value
end

-- Dissect: Begin Exec Id
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.begin_exec_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.begin_exec_id.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.begin_exec_id.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.begin_exec_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.begin_exec_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Length: Length of the root of the message contained before repeating groups or
-- variable-length fields

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.block_length = {}

-- Size: Block Length
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.block_length.size = 2

-- Parse: Block Length
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.block_length.parse = TvbRange.le_uint

-- Display: Block Length
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.block_length.display = function(value)
  return "Block Length: "..value
end

-- Dissect: Block Length
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.block_length.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.block_length.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.block_length.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.block_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.block_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cancel Order Reject Details: details

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.cancel_order_reject_details = {}

-- Size: Cancel Order Reject Details
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.cancel_order_reject_details.size = 31

-- Display: Cancel Order Reject Details
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.cancel_order_reject_details.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Cancel Order Reject Details: No Value"
  end

  return "Cancel Order Reject Details: "..value
end

-- Dissect: Cancel Order Reject Details
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.cancel_order_reject_details.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.cancel_order_reject_details.size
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

  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.cancel_order_reject_details.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.cancel_order_reject_details, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cancel Order Reject Reason: rejectReason

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.cancel_order_reject_reason = {}

-- Size: Cancel Order Reject Reason
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.cancel_order_reject_reason.size = 1

-- Parse: Cancel Order Reject Reason
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.cancel_order_reject_reason.parse = TvbRange.uint

-- Display: Cancel Order Reject Reason
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.cancel_order_reject_reason.labels = {
  [1] = "Cancel Order Reject Reason: Error (1)",
  [2] = "Cancel Order Reject Reason: Unknown Order (2)",
  [3] = "Cancel Order Reject Reason: Order Filled (3)",
}

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.cancel_order_reject_reason.display = function(value)
  return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.cancel_order_reject_reason.labels[value] or "Cancel Order Reject Reason: Unknown("..value..")"
end

-- Dissect: Cancel Order Reject Reason
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.cancel_order_reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.cancel_order_reject_reason.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.cancel_order_reject_reason.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.cancel_order_reject_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.cancel_order_reject_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cancel Reason

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.cancel_reason = {}

-- Size: Cancel Reason
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.cancel_reason.size = 1

-- Parse: Cancel Reason
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.cancel_reason.parse = TvbRange.uint

-- Display: Cancel Reason
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.cancel_reason.labels = {
  [0] = "Cancel Reason: Expired (0)",
  [1] = "Cancel Reason: Canceled By User (1)",
  [2] = "Cancel Reason: Self Match Prevention (2)",
  [3] = "Cancel Reason: Client Disconnect (3)",
  [4] = "Cancel Reason: Price Limit (4)",
  [5] = "Cancel Reason: Admin Cancel (5)",
  [6] = "Cancel Reason: Mass Cancel (6)",
  [7] = "Cancel Reason: Stream Replaced (7)",
  [8] = "Cancel Reason: Active Limit Exceeded (8)",
}

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.cancel_reason.display = function(value)
  return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.cancel_reason.labels[value] or "Cancel Reason: Unknown("..value..")"
end

-- Dissect: Cancel Reason
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.cancel_reason.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.cancel_reason.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.cancel_reason.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.cancel_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.cancel_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Canceled Count

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.canceled_count = {}

-- Size: Canceled Count
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.canceled_count.size = 4

-- Parse: Canceled Count
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.canceled_count.parse = TvbRange.le_int

-- Display: Canceled Count
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.canceled_count.display = function(value)
  return "Canceled Count: "..value
end

-- Dissect: Canceled Count
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.canceled_count.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.canceled_count.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.canceled_count.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.canceled_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.canceled_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Client Order Id

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.client_order_id = {}

-- Size: Client Order Id
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.client_order_id.size = 8

-- Parse: Client Order Id
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.client_order_id.parse = TvbRange.le_int64

-- Display: Client Order Id
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.client_order_id.display = function(value)
  return "Client Order Id: "..value
end

-- Dissect: Client Order Id
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.client_order_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.client_order_id.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.client_order_id.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.client_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.client_order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Correlation Id

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id = {}

-- Size: Correlation Id
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.size = 8

-- Parse: Correlation Id
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.parse = TvbRange.le_int64

-- Display: Correlation Id
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.display = function(value)
  return "Correlation Id: "..value
end

-- Dissect: Correlation Id
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.correlation_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Current Session Only

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.current_session_only = {}

-- Size: Current Session Only
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.current_session_only.size = 1

-- Parse: Current Session Only
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.current_session_only.parse = TvbRange.int

-- Display: Current Session Only
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.current_session_only.labels = {
  [0] = "Current Session Only: False (0)",
  [1] = "Current Session Only: True (1)",
}

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.current_session_only.display = function(value)
  return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.current_session_only.labels[value] or "Current Session Only: Unknown("..value..")"
end

-- Dissect: Current Session Only
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.current_session_only.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.current_session_only.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.current_session_only.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.current_session_only.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.current_session_only, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Data Length

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.data_length = {}

-- Size: Data Length
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.data_length.size = 1

-- Parse: Data Length
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.data_length.parse = TvbRange.uint

-- Display: Data Length
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.data_length.display = function(value)
  return "Data Length: "..value
end

-- Dissect: Data Length
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.data_length.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.data_length.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.data_length.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.data_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.data_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Data Value

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.data_value = {}

-- Display: Data Value
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.data_value.display = function(value)
  return "Data Value: "..value
end

-- Dissect runtime sized field: Data Value
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.data_value.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:bytes():tohex(false, " ")
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.data_value.display(value, packet, parent, size)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.data_value, range, range:raw(), display)

  return offset + size, value
end

-- ***********************************************************************
-- Details: Logout details

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.details = {}

-- Size: Details
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.details.size = 64

-- Display: Details
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.details.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Details: No Value"
  end

  return "Details: "..value
end

-- Dissect: Details
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.details.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.details.size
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

  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.details.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.details, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- End Exec Id

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.end_exec_id = {}

-- Size: End Exec Id
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.end_exec_id.size = 8

-- Parse: End Exec Id
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.end_exec_id.parse = TvbRange.le_int64

-- Display: End Exec Id
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.end_exec_id.display = function(value)
  return "End Exec Id: "..value
end

-- Dissect: End Exec Id
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.end_exec_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.end_exec_id.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.end_exec_id.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.end_exec_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.end_exec_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Error Message

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.error_message = {}

-- Size: Error Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.error_message.size = 32

-- Display: Error Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.error_message.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Error Message: No Value"
  end

  return "Error Message: "..value
end

-- Dissect: Error Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.error_message.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.error_message.size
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

  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.error_message.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.error_message, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Resend Reject Details: details

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.event_resend_reject_details = {}

-- Size: Event Resend Reject Details
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.event_resend_reject_details.size = 55

-- Display: Event Resend Reject Details
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.event_resend_reject_details.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Event Resend Reject Details: No Value"
  end

  return "Event Resend Reject Details: "..value
end

-- Dissect: Event Resend Reject Details
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.event_resend_reject_details.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.event_resend_reject_details.size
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

  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.event_resend_reject_details.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.event_resend_reject_details, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exec Id

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.exec_id = {}

-- Size: Exec Id
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.exec_id.size = 8

-- Parse: Exec Id
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.exec_id.parse = TvbRange.le_int64

-- Display: Exec Id
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.exec_id.display = function(value)
  return "Exec Id: "..value
end

-- Dissect: Exec Id
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.exec_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.exec_id.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.exec_id.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.exec_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.exec_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Fill Price

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fill_price = {}

-- Size: Fill Price
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fill_price.size = 8

-- Parse: Fill Price
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fill_price.parse = TvbRange.le_int64

-- Display: Fill Price
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fill_price.display = function(value)
  return "Fill Price: "..value
end

-- Translate: Fill Price
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fill_price.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Fill Price
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fill_price.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fill_price.size
  local range = buffer(offset, length)
  local raw = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fill_price.parse(range)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fill_price.translate(raw)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fill_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.fill_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Fill Qty

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fill_qty = {}

-- Size: Fill Qty
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fill_qty.size = 4

-- Parse: Fill Qty
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fill_qty.parse = TvbRange.le_int

-- Display: Fill Qty
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fill_qty.display = function(value)
  return "Fill Qty: "..value
end

-- Dissect: Fill Qty
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fill_qty.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fill_qty.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fill_qty.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fill_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.fill_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Filled Vwap

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.filled_vwap = {}

-- Size: Filled Vwap
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.filled_vwap.size = 8

-- Parse: Filled Vwap
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.filled_vwap.parse = TvbRange.le_int64

-- Display: Filled Vwap
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.filled_vwap.display = function(value)
  return "Filled Vwap: "..value
end

-- Translate: Filled Vwap
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.filled_vwap.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Filled Vwap
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.filled_vwap.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.filled_vwap.size
  local range = buffer(offset, length)
  local raw = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.filled_vwap.parse(range)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.filled_vwap.translate(raw)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.filled_vwap.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.filled_vwap, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- From Sequence Number

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.from_sequence_number = {}

-- Size: From Sequence Number
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.from_sequence_number.size = 4

-- Parse: From Sequence Number
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.from_sequence_number.parse = TvbRange.le_uint

-- Display: From Sequence Number
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.from_sequence_number.display = function(value)
  return "From Sequence Number: "..value
end

-- Dissect: From Sequence Number
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.from_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.from_sequence_number.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.from_sequence_number.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.from_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.from_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Gap Fill Padding: padding

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.gap_fill_padding = {}

-- Size: Gap Fill Padding
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.gap_fill_padding.size = 4

-- Parse: Gap Fill Padding
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.gap_fill_padding.parse = TvbRange.le_uint

-- Display: Gap Fill Padding
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.gap_fill_padding.display = function(value)
  return "Gap Fill Padding: "..value
end

-- Dissect: Gap Fill Padding
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.gap_fill_padding.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.gap_fill_padding.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.gap_fill_padding.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.gap_fill_padding.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.gap_fill_padding, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Good Til Date

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.good_til_date = {}

-- Size: Good Til Date
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.good_til_date.size = 2

-- Parse: Good Til Date
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.good_til_date.parse = TvbRange.le_uint

-- Display: Good Til Date
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.good_til_date.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Good Til Date: No Value"
  end

  return "Good Til Date: "..value
end

-- Dissect: Good Til Date
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.good_til_date.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.good_til_date.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.good_til_date.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.good_til_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.good_til_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Halt Reason

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.halt_reason = {}

-- Size: Halt Reason
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.halt_reason.size = 1

-- Parse: Halt Reason
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.halt_reason.parse = TvbRange.uint

-- Display: Halt Reason
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.halt_reason.display = function(value)
  if value == 1 then
    return "Halt Reason: Scheduled (1)"
  end
  if value == 2 then
    return "Halt Reason: Price Fluctuation Event (2)"
  end
  if value == 3 then
    return "Halt Reason: System Disruption (3)"
  end
  if value == 4 then
    return "Halt Reason: Fast Market Event (4)"
  end
  if value == 255 then
    return "Halt Reason: No Value"
  end

  return "Halt Reason: Unknown("..value..")"
end

-- Dissect: Halt Reason
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.halt_reason.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.halt_reason.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.halt_reason.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.halt_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.halt_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Heartbeat Interval Seconds

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.heartbeat_interval_seconds = {}

-- Size: Heartbeat Interval Seconds
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.heartbeat_interval_seconds.size = 4

-- Parse: Heartbeat Interval Seconds
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.heartbeat_interval_seconds.parse = TvbRange.le_int

-- Display: Heartbeat Interval Seconds
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.heartbeat_interval_seconds.display = function(value)
  return "Heartbeat Interval Seconds: "..value
end

-- Dissect: Heartbeat Interval Seconds
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.heartbeat_interval_seconds.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.heartbeat_interval_seconds.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.heartbeat_interval_seconds.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.heartbeat_interval_seconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.heartbeat_interval_seconds, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Id

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_id = {}

-- Size: Instrument Id
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_id.size = 4

-- Parse: Instrument Id
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_id.parse = TvbRange.le_int

-- Display: Instrument Id
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_id.display = function(value)
  return "Instrument Id: "..value
end

-- Dissect: Instrument Id
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_id.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_id.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.instrument_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Status: status

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_status = {}

-- Size: Instrument Status
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_status.size = 1

-- Parse: Instrument Status
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_status.parse = TvbRange.uint

-- Display: Instrument Status
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_status.labels = {
  [1] = "Instrument Status: Pre Open (1)",
  [2] = "Instrument Status: Pre Open No Cancel (2)",
  [3] = "Instrument Status: Ready To Trade (3)",
  [4] = "Instrument Status: Trading Halt (4)",
  [5] = "Instrument Status: Close (5)",
  [6] = "Instrument Status: Post Close (6)",
  [7] = "Instrument Status: Trading Pause (7)",
}

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_status.display = function(value)
  return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_status.labels[value] or "Instrument Status: Unknown("..value..")"
end

-- Dissect: Instrument Status
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_status.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_status.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_status.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.instrument_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Is Aggressor

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.is_aggressor = {}

-- Size: Is Aggressor
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.is_aggressor.size = 1

-- Parse: Is Aggressor
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.is_aggressor.parse = TvbRange.int

-- Display: Is Aggressor
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.is_aggressor.labels = {
  [0] = "Is Aggressor: False (0)",
  [1] = "Is Aggressor: True (1)",
}

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.is_aggressor.display = function(value)
  return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.is_aggressor.labels[value] or "Is Aggressor: Unknown("..value..")"
end

-- Dissect: Is Aggressor
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.is_aggressor.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.is_aggressor.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.is_aggressor.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.is_aggressor.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.is_aggressor, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Is Last Message

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.is_last_message = {}

-- Size: Is Last Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.is_last_message.size = 1

-- Parse: Is Last Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.is_last_message.parse = TvbRange.int

-- Display: Is Last Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.is_last_message.labels = {
  [0] = "Is Last Message: False (0)",
  [1] = "Is Last Message: True (1)",
}

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.is_last_message.display = function(value)
  return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.is_last_message.labels[value] or "Is Last Message: Unknown("..value..")"
end

-- Dissect: Is Last Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.is_last_message.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.is_last_message.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.is_last_message.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.is_last_message.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.is_last_message, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Exec Id

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.last_exec_id = {}

-- Size: Last Exec Id
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.last_exec_id.size = 8

-- Parse: Last Exec Id
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.last_exec_id.parse = TvbRange.le_int64

-- Display: Last Exec Id
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.last_exec_id.display = function(value)
  return "Last Exec Id: "..value
end

-- Dissect: Last Exec Id
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.last_exec_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.last_exec_id.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.last_exec_id.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.last_exec_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.last_exec_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Processed Fill Id

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.last_processed_fill_id = {}

-- Size: Last Processed Fill Id
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.last_processed_fill_id.size = 8

-- Parse: Last Processed Fill Id
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.last_processed_fill_id.parse = TvbRange.le_int64

-- Display: Last Processed Fill Id
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.last_processed_fill_id.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Last Processed Fill Id: No Value"
  end

  return "Last Processed Fill Id: "..value
end

-- Dissect: Last Processed Fill Id
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.last_processed_fill_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.last_processed_fill_id.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.last_processed_fill_id.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.last_processed_fill_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.last_processed_fill_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Processed Seq No: Highest sequence number the sender has processed from the counterparty

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.last_processed_seq_no = {}

-- Size: Last Processed Seq No
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.last_processed_seq_no.size = 4

-- Parse: Last Processed Seq No
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.last_processed_seq_no.parse = TvbRange.le_uint

-- Display: Last Processed Seq No
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.last_processed_seq_no.display = function(value)
  return "Last Processed Seq No: "..value
end

-- Dissect: Last Processed Seq No
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.last_processed_seq_no.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.last_processed_seq_no.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.last_processed_seq_no.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.last_processed_seq_no.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.last_processed_seq_no, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg 1 Fill Price

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.leg_1_fill_price = {}

-- Size: Leg 1 Fill Price
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.leg_1_fill_price.size = 8

-- Parse: Leg 1 Fill Price
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.leg_1_fill_price.parse = TvbRange.le_int64

-- Display: Leg 1 Fill Price
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.leg_1_fill_price.display = function(value)
  return "Leg 1 Fill Price: "..value
end

-- Translate: Leg 1 Fill Price
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.leg_1_fill_price.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Leg 1 Fill Price
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.leg_1_fill_price.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.leg_1_fill_price.size
  local range = buffer(offset, length)
  local raw = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.leg_1_fill_price.parse(range)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.leg_1_fill_price.translate(raw)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.leg_1_fill_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.leg_1_fill_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg 2 Fill Price

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.leg_2_fill_price = {}

-- Size: Leg 2 Fill Price
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.leg_2_fill_price.size = 8

-- Parse: Leg 2 Fill Price
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.leg_2_fill_price.parse = TvbRange.le_int64

-- Display: Leg 2 Fill Price
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.leg_2_fill_price.display = function(value)
  return "Leg 2 Fill Price: "..value
end

-- Translate: Leg 2 Fill Price
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.leg_2_fill_price.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Leg 2 Fill Price
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.leg_2_fill_price.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.leg_2_fill_price.size
  local range = buffer(offset, length)
  local raw = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.leg_2_fill_price.parse(range)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.leg_2_fill_price.translate(raw)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.leg_2_fill_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.leg_2_fill_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Limit Price

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.limit_price = {}

-- Size: Limit Price
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.limit_price.size = 8

-- Parse: Limit Price
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.limit_price.parse = TvbRange.le_int64

-- Display: Limit Price
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.limit_price.display = function(value)
  return "Limit Price: "..value
end

-- Translate: Limit Price
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.limit_price.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Limit Price
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.limit_price.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.limit_price.size
  local range = buffer(offset, length)
  local raw = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.limit_price.parse(range)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.limit_price.translate(raw)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.limit_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.limit_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Logout Reason: reason

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.logout_reason = {}

-- Size: Logout Reason
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.logout_reason.size = 64

-- Display: Logout Reason
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.logout_reason.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Logout Reason: No Value"
  end

  return "Logout Reason: "..value
end

-- Dissect: Logout Reason
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.logout_reason.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.logout_reason.size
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

  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.logout_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.logout_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Match Id

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.match_id = {}

-- Size: Match Id
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.match_id.size = 8

-- Parse: Match Id
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.match_id.parse = TvbRange.le_int64

-- Display: Match Id
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.match_id.display = function(value)
  return "Match Id: "..value
end

-- Dissect: Match Id
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.match_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.match_id.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.match_id.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.match_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.match_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Total message length in bytes including this header

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.message_length = {}

-- Size: Message Length
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.message_length.size = 2

-- Parse: Message Length
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.message_length.parse = TvbRange.le_uint

-- Display: Message Length
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.message_length.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.message_length.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.message_length.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Min Qty

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.min_qty = {}

-- Size: Min Qty
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.min_qty.size = 4

-- Parse: Min Qty
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.min_qty.parse = TvbRange.le_int

-- Display: Min Qty
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.min_qty.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Min Qty: No Value"
  end

  return "Min Qty: "..value
end

-- Dissect: Min Qty
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.min_qty.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.min_qty.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.min_qty.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.min_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.min_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- New Limit Price

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_limit_price = {}

-- Size: New Limit Price
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_limit_price.size = 8

-- Parse: New Limit Price
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_limit_price.parse = TvbRange.le_int64

-- Display: New Limit Price
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_limit_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "New Limit Price: No Value"
  end

  return "New Limit Price: "..value
end

-- Translate: New Limit Price
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_limit_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: New Limit Price
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_limit_price.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_limit_price.size
  local range = buffer(offset, length)
  local raw = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_limit_price.parse(range)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_limit_price.translate(raw)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_limit_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.new_limit_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- New Quantity

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_quantity = {}

-- Size: New Quantity
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_quantity.size = 4

-- Parse: New Quantity
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_quantity.parse = TvbRange.le_int

-- Display: New Quantity
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_quantity.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "New Quantity: No Value"
  end

  return "New Quantity: "..value
end

-- Dissect: New Quantity
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_quantity.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_quantity.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_quantity.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.new_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- New Sequence Number

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_sequence_number = {}

-- Size: New Sequence Number
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_sequence_number.size = 4

-- Parse: New Sequence Number
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_sequence_number.parse = TvbRange.le_uint

-- Display: New Sequence Number
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_sequence_number.display = function(value)
  return "New Sequence Number: "..value
end

-- Dissect: New Sequence Number
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_sequence_number.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_sequence_number.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.new_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Num Users Affected

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.num_users_affected = {}

-- Size: Num Users Affected
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.num_users_affected.size = 4

-- Parse: Num Users Affected
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.num_users_affected.parse = TvbRange.le_int

-- Display: Num Users Affected
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.num_users_affected.display = function(value)
  return "Num Users Affected: "..value
end

-- Dissect: Num Users Affected
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.num_users_affected.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.num_users_affected.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.num_users_affected.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.num_users_affected.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.num_users_affected, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Only Current Session

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.only_current_session = {}

-- Size: Only Current Session
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.only_current_session.size = 1

-- Parse: Only Current Session
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.only_current_session.parse = TvbRange.int

-- Display: Only Current Session
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.only_current_session.labels = {
  [0] = "Only Current Session: False (0)",
  [1] = "Only Current Session: True (1)",
}

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.only_current_session.display = function(value)
  return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.only_current_session.labels[value] or "Only Current Session: Unknown("..value..")"
end

-- Dissect: Only Current Session
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.only_current_session.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.only_current_session.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.only_current_session.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.only_current_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.only_current_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Id

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_id = {}

-- Size: Order Id
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_id.size = 8

-- Parse: Order Id
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_id.parse = TvbRange.le_int64

-- Display: Order Id
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_id.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_id.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Id Optional: orderId

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_id_optional = {}

-- Size: Order Id Optional
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_id_optional.size = 8

-- Parse: Order Id Optional
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_id_optional.parse = TvbRange.le_int64

-- Display: Order Id Optional
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_id_optional.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Order Id Optional: No Value"
  end

  return "Order Id Optional: "..value
end

-- Dissect: Order Id Optional
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_id_optional.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_id_optional.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_id_optional.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_id_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.order_id_optional, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Reject Details: details

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_reject_details = {}

-- Size: Order Reject Details
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_reject_details.size = 47

-- Display: Order Reject Details
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_reject_details.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Order Reject Details: No Value"
  end

  return "Order Reject Details: "..value
end

-- Dissect: Order Reject Details
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_reject_details.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_reject_details.size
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

  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_reject_details.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.order_reject_details, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Reject Reason: rejectReason

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_reject_reason = {}

-- Size: Order Reject Reason
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_reject_reason.size = 1

-- Parse: Order Reject Reason
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_reject_reason.parse = TvbRange.uint

-- Display: Order Reject Reason
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_reject_reason.labels = {
  [1] = "Order Reject Reason: Error (1)",
  [2] = "Order Reject Reason: Invalid Instrument (2)",
  [3] = "Order Reject Reason: Cl Ord Id In Use (3)",
  [8] = "Order Reject Reason: Validation Failure (8)",
  [9] = "Order Reject Reason: Unknown Order (9)",
}

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_reject_reason.display = function(value)
  return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_reject_reason.labels[value] or "Order Reject Reason: Unknown("..value..")"
end

-- Dissect: Order Reject Reason
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_reject_reason.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_reject_reason.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_reject_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.order_reject_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Padding: Tcp sbe alignment padding

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.padding = {}

-- Display: Padding
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.padding.display = function(value)
  return "Padding: "..value
end

-- Dissect runtime sized field: Padding
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.padding.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:bytes():tohex(false, " ")
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.padding.display(value, packet, parent, size)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.padding, range, range:raw(), display)

  return offset + size, value
end

-- ***********************************************************************
-- Password: Logon password

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.password = {}

-- Size: Password
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.password.size = 32

-- Display: Password
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.password.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Password: No Value"
  end

  return "Password: "..value
end

-- Dissect: Password
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.password.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.password.size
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

  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.password.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.password, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Product Id

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.product_id = {}

-- Size: Product Id
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.product_id.size = 4

-- Parse: Product Id
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.product_id.parse = TvbRange.le_int

-- Display: Product Id
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.product_id.display = function(value)
  return "Product Id: "..value
end

-- Dissect: Product Id
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.product_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.product_id.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.product_id.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.product_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.product_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Protocol Id: Coinbase protocol identifier

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.protocol_id = {}

-- Size: Protocol Id
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.protocol_id.size = 1

-- Parse: Protocol Id
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.protocol_id.parse = TvbRange.uint

-- Display: Protocol Id
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.protocol_id.display = function(value)
  if value == 241 then
    return "Protocol Id: Orders Api (241)"
  end

  return "Protocol Id: Unknown("..value..")"
end

-- Dissect: Protocol Id
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.protocol_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.protocol_id.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.protocol_id.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.protocol_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.protocol_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity: Quantity with 0 decimal places

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.quantity = {}

-- Size: Quantity
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.quantity.size = 4

-- Parse: Quantity
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.quantity.parse = TvbRange.le_int

-- Display: Quantity
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.quantity.display = function(value)
  return "Quantity: "..value
end

-- Dissect: Quantity
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.quantity.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.quantity.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.quantity.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Receive Time

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.receive_time = {}

-- Size: Receive Time
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.receive_time.size = 8

-- Parse: Receive Time
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.receive_time.parse = TvbRange.le_int64

-- Dissect: Receive Time
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.receive_time.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.receive_time.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.receive_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.receive_time
  if coinbase_coinbasederivatives_ordersapi_sbe_v1_9.timestamp_format == 3 then field = omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.receive_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Ref Sequence Number

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.ref_sequence_number = {}

-- Size: Ref Sequence Number
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.ref_sequence_number.size = 4

-- Parse: Ref Sequence Number
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.ref_sequence_number.parse = TvbRange.le_uint

-- Display: Ref Sequence Number
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.ref_sequence_number.display = function(value)
  return "Ref Sequence Number: "..value
end

-- Dissect: Ref Sequence Number
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.ref_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.ref_sequence_number.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.ref_sequence_number.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.ref_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.ref_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reject Reason: reason

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reject_reason = {}

-- Size: Reject Reason
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reject_reason.size = 4

-- Parse: Reject Reason
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reject_reason.parse = TvbRange.le_int

-- Display: Reject Reason
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reject_reason.labels = {
  [1] = "Reject Reason: Invalid Schema Id (1)",
  [2] = "Reject Reason: Invalid Template Id (2)",
  [3] = "Reject Reason: Invalid Block Length (3)",
  [4] = "Reject Reason: Invalid Field Value (4)",
}

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reject_reason.display = function(value)
  return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reject_reason.labels[value] or "Reject Reason: Unknown("..value..")"
end

-- Dissect: Reject Reason
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reject_reason.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reject_reason.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reject_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.reject_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Request Time

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.request_time = {}

-- Size: Request Time
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.request_time.size = 8

-- Parse: Request Time
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.request_time.parse = TvbRange.le_int64

-- Dissect: Request Time
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.request_time.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.request_time.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.request_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.request_time
  if coinbase_coinbasederivatives_ordersapi_sbe_v1_9.timestamp_format == 3 then field = omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.request_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Request Trading Lock

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.request_trading_lock = {}

-- Size: Request Trading Lock
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.request_trading_lock.size = 1

-- Parse: Request Trading Lock
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.request_trading_lock.parse = TvbRange.int

-- Display: Request Trading Lock
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.request_trading_lock.labels = {
  [0] = "Request Trading Lock: False (0)",
  [1] = "Request Trading Lock: True (1)",
}

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.request_trading_lock.display = function(value)
  return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.request_trading_lock.labels[value] or "Request Trading Lock: Unknown("..value..")"
end

-- Dissect: Request Trading Lock
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.request_trading_lock.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.request_trading_lock.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.request_trading_lock.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.request_trading_lock.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.request_trading_lock, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Resend Reject Reason: rejectReason

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.resend_reject_reason = {}

-- Size: Resend Reject Reason
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.resend_reject_reason.size = 1

-- Parse: Resend Reject Reason
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.resend_reject_reason.parse = TvbRange.int

-- Display: Resend Reject Reason
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.resend_reject_reason.labels = {
  [1] = "Resend Reject Reason: Begin Exec Id Too Small (1)",
  [2] = "Resend Reject Reason: End Exec Id Too Large (2)",
  [3] = "Resend Reject Reason: Resend Already In Progress (3)",
  [4] = "Resend Reject Reason: Too Many Resend Requests (4)",
  [5] = "Resend Reject Reason: Server Error (5)",
}

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.resend_reject_reason.display = function(value)
  return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.resend_reject_reason.labels[value] or "Resend Reject Reason: Unknown("..value..")"
end

-- Dissect: Resend Reject Reason
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.resend_reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.resend_reject_reason.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.resend_reject_reason.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.resend_reject_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.resend_reject_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Resent Event Count

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.resent_event_count = {}

-- Size: Resent Event Count
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.resent_event_count.size = 4

-- Parse: Resent Event Count
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.resent_event_count.parse = TvbRange.le_int

-- Display: Resent Event Count
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.resent_event_count.display = function(value)
  return "Resent Event Count: "..value
end

-- Dissect: Resent Event Count
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.resent_event_count.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.resent_event_count.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.resent_event_count.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.resent_event_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.resent_event_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved: Reserved for future use

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reserved = {}

-- Size: Reserved
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reserved.size = 4

-- Parse: Reserved
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reserved.parse = TvbRange.le_uint

-- Display: Reserved
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reserved.display = function(value)
  return "Reserved: "..value
end

-- Dissect: Reserved
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reserved.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reserved.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reserved.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reserved.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.reserved, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved Byte: reserved

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reserved_byte = {}

-- Size: Reserved Byte
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reserved_byte.size = 1

-- Parse: Reserved Byte
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reserved_byte.parse = TvbRange.int

-- Display: Reserved Byte
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reserved_byte.display = function(value)
  return "Reserved Byte: "..value
end

-- Dissect: Reserved Byte
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reserved_byte.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reserved_byte.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reserved_byte.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reserved_byte.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.reserved_byte, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reset Seq Num

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reset_seq_num = {}

-- Size: Reset Seq Num
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reset_seq_num.size = 1

-- Parse: Reset Seq Num
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reset_seq_num.parse = TvbRange.int

-- Display: Reset Seq Num
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reset_seq_num.labels = {
  [0] = "Reset Seq Num: False (0)",
  [1] = "Reset Seq Num: True (1)",
}

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reset_seq_num.display = function(value)
  return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reset_seq_num.labels[value] or "Reset Seq Num: Unknown("..value..")"
end

-- Dissect: Reset Seq Num
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reset_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reset_seq_num.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reset_seq_num.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reset_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.reset_seq_num, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Schema Id: Identifier of the schema publishing the message

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.schema_id = {}

-- Size: Schema Id
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.schema_id.size = 2

-- Parse: Schema Id
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.schema_id.parse = TvbRange.le_uint

-- Display: Schema Id
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.schema_id.labels = {
  [1100] = "Schema Id: Session (1100)",
  [1101] = "Schema Id: Orders Api (1101)",
}

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.schema_id.display = function(value)
  return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.schema_id.labels[value] or "Schema Id: Unknown("..value..")"
end

-- Dissect: Schema Id
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.schema_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.schema_id.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.schema_id.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.schema_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.schema_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Type

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.security_type = {}

-- Size: Security Type
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.security_type.size = 1

-- Parse: Security Type
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.security_type.parse = TvbRange.uint

-- Display: Security Type
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.security_type.labels = {
  [0] = "Security Type: Futures (0)",
  [1] = "Security Type: Options (1)",
}

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.security_type.display = function(value)
  return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.security_type.labels[value] or "Security Type: Unknown("..value..")"
end

-- Dissect: Security Type
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.security_type.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.security_type.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.security_type.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.security_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.security_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Send Time Epoch Nanos: UTC timestamp of when the message was sent, nanoseconds since Unix epoch
-- (January 1st, 1970, 00:00:00 GMT)

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.send_time_epoch_nanos = {}

-- Size: Send Time Epoch Nanos
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.send_time_epoch_nanos.size = 8

-- Parse: Send Time Epoch Nanos
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.send_time_epoch_nanos.parse = TvbRange.le_int64

-- Dissect: Send Time Epoch Nanos
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.send_time_epoch_nanos.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.send_time_epoch_nanos.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.send_time_epoch_nanos.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.send_time_epoch_nanos
  if coinbase_coinbasederivatives_ordersapi_sbe_v1_9.timestamp_format == 3 then field = omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.send_time_epoch_nanos_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Outbound sequence number per session

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.sequence_number = {}

-- Size: Sequence Number
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.sequence_number.size = 4

-- Parse: Sequence Number
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.sequence_number.parse = TvbRange.le_uint

-- Display: Sequence Number
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.sequence_number.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.sequence_number.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Server Time

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.server_time = {}

-- Size: Server Time
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.server_time.size = 8

-- Parse: Server Time
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.server_time.parse = TvbRange.le_int64

-- Dissect: Server Time
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.server_time.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.server_time.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.server_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.server_time
  if coinbase_coinbasederivatives_ordersapi_sbe_v1_9.timestamp_format == 3 then field = omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.server_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Side: 1 buy, -1 sell

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.side = {}

-- Size: Side
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.side.size = 1

-- Parse: Side
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.side.parse = TvbRange.int

-- Display: Side
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.side.labels = {
  [1] = "Side: Buy (1)",
  [-1] = "Side: Sell (-1)",
}

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.side.display = function(value)
  return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.side.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.side.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.side.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol: Instrument symbol

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.symbol = {}

-- Size: Symbol
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.symbol.size = 32

-- Display: Symbol
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Symbol: No Value"
  end

  return "Symbol: "..value
end

-- Dissect: Symbol
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.symbol.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.symbol.size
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

  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Template Id: Template ID used to encode the message

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.template_id = {}

-- Size: Template Id
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.template_id.size = 2

-- Parse: Template Id
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.template_id.parse = TvbRange.le_uint

-- Display: Template Id
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.template_id.labels = {
  [100] = "Template Id: Session Logon Message (100)",
  [200] = "Template Id: Session Logon Conf Message (200)",
  [101] = "Template Id: Session Logout Message (101)",
  [201] = "Template Id: Session Logged Out Message (201)",
  [10] = "Template Id: Session Heartbeat Message (10)",
  [11] = "Template Id: Session Test Request Message (11)",
  [102] = "Template Id: Session Resend Request Message (102)",
  [202] = "Template Id: Session Gap Fill Message (202)",
  [210] = "Template Id: Reject Message (210)",
  [102] = "Template Id: Ping Message (102)",
  [202] = "Template Id: Pong Message (202)",
  [103] = "Template Id: Instrument Info Request Message (103)",
  [203] = "Template Id: Instrument Info Message (203)",
  [105] = "Template Id: Set Account Message (105)",
  [106] = "Template Id: Set Trader Message (106)",
  [205] = "Template Id: Set Ack Message (205)",
  [110] = "Template Id: New Order Message (110)",
  [111] = "Template Id: New Ioc Order Message (111)",
  [210] = "Template Id: Order Entered Message (210)",
  [120] = "Template Id: Replace Order Message (120)",
  [121] = "Template Id: Obsolete Stream Order Message (121)",
  [221] = "Template Id: Order Reject Message (221)",
  [220] = "Template Id: Order Replaced Message (220)",
  [130] = "Template Id: Cancel Order Message (130)",
  [230] = "Template Id: Order Canceled Message (230)",
  [233] = "Template Id: Cancel Order Reject Message (233)",
  [131] = "Template Id: Mass Cancel Order Message (131)",
  [231] = "Template Id: Mass Cancel Order Ack Message (231)",
  [232] = "Template Id: Mass Cancel Order Reject Message (232)",
  [132] = "Template Id: Unlock Trading Message (132)",
  [234] = "Template Id: Unlock Trading Ack Message (234)",
  [235] = "Template Id: Unlock Trading Reject Message (235)",
  [240] = "Template Id: Order Filled Message (240)",
  [241] = "Template Id: Spread Order Filled Message (241)",
  [150] = "Template Id: Last Exec Id Request Message (150)",
  [250] = "Template Id: Last Exec Id Message (250)",
  [152] = "Template Id: Event Resend Request Message (152)",
  [252] = "Template Id: Event Resend Complete Message (252)",
  [253] = "Template Id: Event Resend Reject Message (253)",
  [160] = "Template Id: Reset Options Fill Protection Message (160)",
  [260] = "Template Id: Reset Options Fill Protection Ack Message (260)",
  [261] = "Template Id: Reset Options Fill Protection Reject Message (261)",
}

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.template_id.display = function(value)
  return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.template_id.labels[value] or "Template Id: Unknown("..value..")"
end

-- Dissect: Template Id
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.template_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.template_id.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.template_id.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.template_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.template_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time In Force

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.time_in_force = {}

-- Size: Time In Force
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.time_in_force.size = 1

-- Parse: Time In Force
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.time_in_force.parse = TvbRange.int

-- Display: Time In Force
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.time_in_force.display = function(value)
  if value == 0 then
    return "Time In Force: Day (0)"
  end
  if value == 1 then
    return "Time In Force: Good Till Date (1)"
  end
  if value == -128 then
    return "Time In Force: No Value"
  end

  return "Time In Force: Unknown("..value..")"
end

-- Dissect: Time In Force
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.time_in_force.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.time_in_force.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.time_in_force.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.time_in_force.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.time_in_force, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp: Nanoseconds since epoch

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.timestamp = {}

-- Size: Timestamp
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.timestamp.size = 8

-- Parse: Timestamp
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.timestamp.parse = TvbRange.le_int64

-- Dissect: Timestamp
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.timestamp.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.timestamp
  if coinbase_coinbasederivatives_ordersapi_sbe_v1_9.timestamp_format == 3 then field = omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.timestamp_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- To Sequence Number

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.to_sequence_number = {}

-- Size: To Sequence Number
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.to_sequence_number.size = 4

-- Parse: To Sequence Number
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.to_sequence_number.parse = TvbRange.le_uint

-- Display: To Sequence Number
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.to_sequence_number.display = function(value)
  return "To Sequence Number: "..value
end

-- Dissect: To Sequence Number
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.to_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.to_sequence_number.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.to_sequence_number.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.to_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.to_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Total Filled

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.total_filled = {}

-- Size: Total Filled
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.total_filled.size = 4

-- Parse: Total Filled
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.total_filled.parse = TvbRange.le_int

-- Display: Total Filled
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.total_filled.display = function(value)
  return "Total Filled: "..value
end

-- Dissect: Total Filled
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.total_filled.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.total_filled.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.total_filled.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.total_filled.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.total_filled, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trader: Trader, a zero padded ascii string

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.trader = {}

-- Size: Trader
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.trader.size = 16

-- Display: Trader
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.trader.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Trader: No Value"
  end

  return "Trader: "..value
end

-- Dissect: Trader
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.trader.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.trader.size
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

  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.trader.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.trader, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Instrument Status: status

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.trading_instrument_status = {}

-- Size: Trading Instrument Status
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.trading_instrument_status.size = 1

-- Parse: Trading Instrument Status
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.trading_instrument_status.parse = TvbRange.int

-- Display: Trading Instrument Status
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.trading_instrument_status.labels = {
  [0] = "Trading Instrument Status: Ok (0)",
  [1] = "Trading Instrument Status: Temporarily Unavailable (1)",
  [2] = "Trading Instrument Status: Back Pressured (2)",
}

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.trading_instrument_status.display = function(value)
  return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.trading_instrument_status.labels[value] or "Trading Instrument Status: Unknown("..value..")"
end

-- Dissect: Trading Instrument Status
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.trading_instrument_status.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.trading_instrument_status.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.trading_instrument_status.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.trading_instrument_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.trading_instrument_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Lock Applied

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.trading_lock_applied = {}

-- Size: Trading Lock Applied
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.trading_lock_applied.size = 1

-- Parse: Trading Lock Applied
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.trading_lock_applied.parse = TvbRange.int

-- Display: Trading Lock Applied
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.trading_lock_applied.labels = {
  [0] = "Trading Lock Applied: False (0)",
  [1] = "Trading Lock Applied: True (1)",
}

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.trading_lock_applied.display = function(value)
  return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.trading_lock_applied.labels[value] or "Trading Lock Applied: Unknown("..value..")"
end

-- Dissect: Trading Lock Applied
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.trading_lock_applied.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.trading_lock_applied.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.trading_lock_applied.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.trading_lock_applied.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.trading_lock_applied, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Username: Logon username

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.username = {}

-- Size: Username
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.username.size = 16

-- Display: Username
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.username.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Username: No Value"
  end

  return "Username: "..value
end

-- Dissect: Username
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.username.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.username.size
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

  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.username, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Version: Schema version

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.version = {}

-- Size: Version
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.version.size = 2

-- Parse: Version
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.version.parse = TvbRange.le_uint

-- Display: Version
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.version.display = function(value)
  if value == 2 then
    return "Version: 2"
  end
  if value == 9 then
    return "Version: 9"
  end

  return "Version: Unknown("..value..")"
end

-- Dissect: Version
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.version.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.version.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.version.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.version, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Coinbase CoinbaseDerivatives OrdersApi Sbe 1.9
-----------------------------------------------------------------------

-- ***********************************************************************
-- Reset Options Fill Protection Reject Message

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reset_options_fill_protection_reject_message = {}

-- Size: Reset Options Fill Protection Reject Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reset_options_fill_protection_reject_message.size =
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.timestamp.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.error_message.size

-- Display: Reset Options Fill Protection Reject Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reset_options_fill_protection_reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reset Options Fill Protection Reject Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reset_options_fill_protection_reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: int64
  index, timestamp = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.timestamp.dissect(buffer, index, packet, parent)

  -- Correlation Id: ClientOrderId
  index, correlation_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.dissect(buffer, index, packet, parent)

  -- Error Message: String32
  index, error_message = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.error_message.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reset Options Fill Protection Reject Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reset_options_fill_protection_reject_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.reset_options_fill_protection_reject_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reset_options_fill_protection_reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reset_options_fill_protection_reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reset_options_fill_protection_reject_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Reset Options Fill Protection Ack Message

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reset_options_fill_protection_ack_message = {}

-- Size: Reset Options Fill Protection Ack Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reset_options_fill_protection_ack_message.size =
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.timestamp.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.product_id.size

-- Display: Reset Options Fill Protection Ack Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reset_options_fill_protection_ack_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reset Options Fill Protection Ack Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reset_options_fill_protection_ack_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: int64
  index, timestamp = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.timestamp.dissect(buffer, index, packet, parent)

  -- Correlation Id: ClientOrderId
  index, correlation_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.dissect(buffer, index, packet, parent)

  -- Product Id: int32
  index, product_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.product_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reset Options Fill Protection Ack Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reset_options_fill_protection_ack_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.reset_options_fill_protection_ack_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reset_options_fill_protection_ack_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reset_options_fill_protection_ack_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reset_options_fill_protection_ack_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Reset Options Fill Protection Message

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reset_options_fill_protection_message = {}

-- Size: Reset Options Fill Protection Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reset_options_fill_protection_message.size =
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.product_id.size

-- Display: Reset Options Fill Protection Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reset_options_fill_protection_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reset Options Fill Protection Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reset_options_fill_protection_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Correlation Id: ClientOrderId
  index, correlation_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.dissect(buffer, index, packet, parent)

  -- Product Id: int32
  index, product_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.product_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reset Options Fill Protection Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reset_options_fill_protection_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.reset_options_fill_protection_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reset_options_fill_protection_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reset_options_fill_protection_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reset_options_fill_protection_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Event Resend Reject Message

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.event_resend_reject_message = {}

-- Size: Event Resend Reject Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.event_resend_reject_message.size =
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.resend_reject_reason.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.event_resend_reject_details.size

-- Display: Event Resend Reject Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.event_resend_reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Event Resend Reject Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.event_resend_reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Correlation Id: ClientOrderId
  index, correlation_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.dissect(buffer, index, packet, parent)

  -- Resend Reject Reason: ResendRejectReason
  index, resend_reject_reason = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.resend_reject_reason.dissect(buffer, index, packet, parent)

  -- Event Resend Reject Details: String55
  index, event_resend_reject_details = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.event_resend_reject_details.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Event Resend Reject Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.event_resend_reject_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.event_resend_reject_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.event_resend_reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.event_resend_reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.event_resend_reject_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Event Resend Complete Message

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.event_resend_complete_message = {}

-- Size: Event Resend Complete Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.event_resend_complete_message.size =
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.resent_event_count.size

-- Display: Event Resend Complete Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.event_resend_complete_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Event Resend Complete Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.event_resend_complete_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Correlation Id: ClientOrderId
  index, correlation_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.dissect(buffer, index, packet, parent)

  -- Resent Event Count: int32
  index, resent_event_count = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.resent_event_count.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Event Resend Complete Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.event_resend_complete_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.event_resend_complete_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.event_resend_complete_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.event_resend_complete_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.event_resend_complete_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Event Resend Request Message

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.event_resend_request_message = {}

-- Size: Event Resend Request Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.event_resend_request_message.size =
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.begin_exec_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.end_exec_id.size

-- Display: Event Resend Request Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.event_resend_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Event Resend Request Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.event_resend_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Correlation Id: ClientOrderId
  index, correlation_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.dissect(buffer, index, packet, parent)

  -- Begin Exec Id: int64
  index, begin_exec_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.begin_exec_id.dissect(buffer, index, packet, parent)

  -- End Exec Id: int64
  index, end_exec_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.end_exec_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Event Resend Request Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.event_resend_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.event_resend_request_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.event_resend_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.event_resend_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.event_resend_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Last Exec Id Message

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.last_exec_id_message = {}

-- Size: Last Exec Id Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.last_exec_id_message.size =
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.timestamp.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.last_exec_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.size

-- Display: Last Exec Id Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.last_exec_id_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Last Exec Id Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.last_exec_id_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: int64
  index, timestamp = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.timestamp.dissect(buffer, index, packet, parent)

  -- Last Exec Id: int64
  index, last_exec_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.last_exec_id.dissect(buffer, index, packet, parent)

  -- Correlation Id: ClientOrderId
  index, correlation_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Last Exec Id Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.last_exec_id_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.last_exec_id_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.last_exec_id_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.last_exec_id_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.last_exec_id_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Last Exec Id Request Message

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.last_exec_id_request_message = {}

-- Size: Last Exec Id Request Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.last_exec_id_request_message.size =
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.size

-- Display: Last Exec Id Request Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.last_exec_id_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Last Exec Id Request Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.last_exec_id_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Correlation Id: ClientOrderId
  index, correlation_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Last Exec Id Request Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.last_exec_id_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.last_exec_id_request_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.last_exec_id_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.last_exec_id_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.last_exec_id_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Spread Order Filled Message

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.spread_order_filled_message = {}

-- Size: Spread Order Filled Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.spread_order_filled_message.size =
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.timestamp.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.exec_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.match_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.client_order_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.filled_vwap.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.total_filled.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.available_qty.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fill_price.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.leg_1_fill_price.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.leg_2_fill_price.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fill_qty.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.is_aggressor.size

-- Display: Spread Order Filled Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.spread_order_filled_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Spread Order Filled Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.spread_order_filled_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: int64
  index, timestamp = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.timestamp.dissect(buffer, index, packet, parent)

  -- Exec Id: int64
  index, exec_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.exec_id.dissect(buffer, index, packet, parent)

  -- Match Id: int64
  index, match_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.match_id.dissect(buffer, index, packet, parent)

  -- Client Order Id: ClientOrderId
  index, client_order_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.client_order_id.dissect(buffer, index, packet, parent)

  -- Correlation Id: ClientOrderId
  index, correlation_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.dissect(buffer, index, packet, parent)

  -- Order Id: OrderId
  index, order_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_id.dissect(buffer, index, packet, parent)

  -- Filled Vwap: Price9
  index, filled_vwap = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.filled_vwap.dissect(buffer, index, packet, parent)

  -- Total Filled: Quantity0
  index, total_filled = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.total_filled.dissect(buffer, index, packet, parent)

  -- Available Qty: Quantity0
  index, available_qty = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.available_qty.dissect(buffer, index, packet, parent)

  -- Fill Price: Price9
  index, fill_price = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fill_price.dissect(buffer, index, packet, parent)

  -- Leg 1 Fill Price: Price9
  index, leg_1_fill_price = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.leg_1_fill_price.dissect(buffer, index, packet, parent)

  -- Leg 2 Fill Price: Price9
  index, leg_2_fill_price = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.leg_2_fill_price.dissect(buffer, index, packet, parent)

  -- Fill Qty: Quantity0
  index, fill_qty = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fill_qty.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_id.dissect(buffer, index, packet, parent)

  -- Is Aggressor: Bool
  index, is_aggressor = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.is_aggressor.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Spread Order Filled Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.spread_order_filled_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.spread_order_filled_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.spread_order_filled_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.spread_order_filled_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.spread_order_filled_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Filled Message

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_filled_message = {}

-- Size: Order Filled Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_filled_message.size =
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.timestamp.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.exec_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.match_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.client_order_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.filled_vwap.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.total_filled.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.available_qty.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fill_price.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fill_qty.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.is_aggressor.size

-- Display: Order Filled Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_filled_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Filled Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_filled_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: int64
  index, timestamp = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.timestamp.dissect(buffer, index, packet, parent)

  -- Exec Id: int64
  index, exec_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.exec_id.dissect(buffer, index, packet, parent)

  -- Match Id: int64
  index, match_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.match_id.dissect(buffer, index, packet, parent)

  -- Client Order Id: ClientOrderId
  index, client_order_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.client_order_id.dissect(buffer, index, packet, parent)

  -- Correlation Id: ClientOrderId
  index, correlation_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.dissect(buffer, index, packet, parent)

  -- Order Id: OrderId
  index, order_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_id.dissect(buffer, index, packet, parent)

  -- Filled Vwap: Price9
  index, filled_vwap = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.filled_vwap.dissect(buffer, index, packet, parent)

  -- Total Filled: Quantity0
  index, total_filled = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.total_filled.dissect(buffer, index, packet, parent)

  -- Available Qty: Quantity0
  index, available_qty = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.available_qty.dissect(buffer, index, packet, parent)

  -- Fill Price: Price9
  index, fill_price = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fill_price.dissect(buffer, index, packet, parent)

  -- Fill Qty: Quantity0
  index, fill_qty = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fill_qty.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_id.dissect(buffer, index, packet, parent)

  -- Is Aggressor: Bool
  index, is_aggressor = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.is_aggressor.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Filled Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_filled_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.order_filled_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_filled_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_filled_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_filled_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Unlock Trading Reject Message

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.unlock_trading_reject_message = {}

-- Size: Unlock Trading Reject Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.unlock_trading_reject_message.size =
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.timestamp.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.error_message.size

-- Display: Unlock Trading Reject Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.unlock_trading_reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unlock Trading Reject Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.unlock_trading_reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: int64
  index, timestamp = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.timestamp.dissect(buffer, index, packet, parent)

  -- Correlation Id: ClientOrderId
  index, correlation_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.dissect(buffer, index, packet, parent)

  -- Error Message: String32
  index, error_message = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.error_message.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Unlock Trading Reject Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.unlock_trading_reject_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.unlock_trading_reject_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.unlock_trading_reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.unlock_trading_reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.unlock_trading_reject_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Unlock Trading Ack Message

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.unlock_trading_ack_message = {}

-- Size: Unlock Trading Ack Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.unlock_trading_ack_message.size =
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.timestamp.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.num_users_affected.size

-- Display: Unlock Trading Ack Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.unlock_trading_ack_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unlock Trading Ack Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.unlock_trading_ack_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: int64
  index, timestamp = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.timestamp.dissect(buffer, index, packet, parent)

  -- Correlation Id: ClientOrderId
  index, correlation_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.dissect(buffer, index, packet, parent)

  -- Num Users Affected: int32
  index, num_users_affected = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.num_users_affected.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Unlock Trading Ack Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.unlock_trading_ack_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.unlock_trading_ack_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.unlock_trading_ack_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.unlock_trading_ack_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.unlock_trading_ack_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Unlock Trading Message

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.unlock_trading_message = {}

-- Size: Unlock Trading Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.unlock_trading_message.size =
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.current_session_only.size

-- Display: Unlock Trading Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.unlock_trading_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unlock Trading Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.unlock_trading_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Correlation Id: ClientOrderId
  index, correlation_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.dissect(buffer, index, packet, parent)

  -- Current Session Only: Bool
  index, current_session_only = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.current_session_only.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Unlock Trading Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.unlock_trading_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.unlock_trading_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.unlock_trading_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.unlock_trading_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.unlock_trading_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Mass Cancel Order Reject Message

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.mass_cancel_order_reject_message = {}

-- Size: Mass Cancel Order Reject Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.mass_cancel_order_reject_message.size =
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.timestamp.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.error_message.size

-- Display: Mass Cancel Order Reject Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.mass_cancel_order_reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Cancel Order Reject Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.mass_cancel_order_reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: int64
  index, timestamp = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.timestamp.dissect(buffer, index, packet, parent)

  -- Correlation Id: ClientOrderId
  index, correlation_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.dissect(buffer, index, packet, parent)

  -- Error Message: String32
  index, error_message = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.error_message.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Cancel Order Reject Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.mass_cancel_order_reject_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.mass_cancel_order_reject_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.mass_cancel_order_reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.mass_cancel_order_reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.mass_cancel_order_reject_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Mass Cancel Order Ack Message

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.mass_cancel_order_ack_message = {}

-- Size: Mass Cancel Order Ack Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.mass_cancel_order_ack_message.size =
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.timestamp.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.exec_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.canceled_count.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.only_current_session.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.trading_lock_applied.size

-- Display: Mass Cancel Order Ack Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.mass_cancel_order_ack_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Cancel Order Ack Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.mass_cancel_order_ack_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: int64
  index, timestamp = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.timestamp.dissect(buffer, index, packet, parent)

  -- Exec Id: int64
  index, exec_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.exec_id.dissect(buffer, index, packet, parent)

  -- Correlation Id: ClientOrderId
  index, correlation_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.dissect(buffer, index, packet, parent)

  -- Canceled Count: int32
  index, canceled_count = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.canceled_count.dissect(buffer, index, packet, parent)

  -- Only Current Session: Bool
  index, only_current_session = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.only_current_session.dissect(buffer, index, packet, parent)

  -- Trading Lock Applied: Bool
  index, trading_lock_applied = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.trading_lock_applied.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Cancel Order Ack Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.mass_cancel_order_ack_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.mass_cancel_order_ack_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.mass_cancel_order_ack_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.mass_cancel_order_ack_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.mass_cancel_order_ack_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Mass Cancel Order Message

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.mass_cancel_order_message = {}

-- Size: Mass Cancel Order Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.mass_cancel_order_message.size =
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.limit_price.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.side.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.current_session_only.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.request_trading_lock.size

-- Display: Mass Cancel Order Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.mass_cancel_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Cancel Order Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.mass_cancel_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Correlation Id: ClientOrderId
  index, correlation_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.dissect(buffer, index, packet, parent)

  -- Limit Price: Price9
  index, limit_price = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.limit_price.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_id.dissect(buffer, index, packet, parent)

  -- Side: Side
  index, side = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.side.dissect(buffer, index, packet, parent)

  -- Current Session Only: Bool
  index, current_session_only = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.current_session_only.dissect(buffer, index, packet, parent)

  -- Request Trading Lock: Bool
  index, request_trading_lock = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.request_trading_lock.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Cancel Order Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.mass_cancel_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.mass_cancel_order_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.mass_cancel_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.mass_cancel_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.mass_cancel_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Cancel Order Reject Message

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.cancel_order_reject_message = {}

-- Size: Cancel Order Reject Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.cancel_order_reject_message.size =
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.timestamp.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.client_order_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_id_optional.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.cancel_order_reject_reason.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.cancel_order_reject_details.size

-- Display: Cancel Order Reject Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.cancel_order_reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cancel Order Reject Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.cancel_order_reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: int64
  index, timestamp = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.timestamp.dissect(buffer, index, packet, parent)

  -- Client Order Id: ClientOrderId
  index, client_order_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.client_order_id.dissect(buffer, index, packet, parent)

  -- Correlation Id: ClientOrderId
  index, correlation_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.dissect(buffer, index, packet, parent)

  -- Order Id Optional: OrderId
  index, order_id_optional = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_id_optional.dissect(buffer, index, packet, parent)

  -- Cancel Order Reject Reason: CancelOrderRejectReason
  index, cancel_order_reject_reason = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.cancel_order_reject_reason.dissect(buffer, index, packet, parent)

  -- Cancel Order Reject Details: String31
  index, cancel_order_reject_details = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.cancel_order_reject_details.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Cancel Order Reject Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.cancel_order_reject_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.cancel_order_reject_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.cancel_order_reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.cancel_order_reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.cancel_order_reject_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Canceled Message

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_canceled_message = {}

-- Size: Order Canceled Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_canceled_message.size =
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.timestamp.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.exec_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.client_order_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.receive_time.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.total_filled.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.cancel_reason.size

-- Display: Order Canceled Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_canceled_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Canceled Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_canceled_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: int64
  index, timestamp = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.timestamp.dissect(buffer, index, packet, parent)

  -- Exec Id: int64
  index, exec_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.exec_id.dissect(buffer, index, packet, parent)

  -- Client Order Id: ClientOrderId
  index, client_order_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.client_order_id.dissect(buffer, index, packet, parent)

  -- Correlation Id: ClientOrderId
  index, correlation_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.dissect(buffer, index, packet, parent)

  -- Order Id: OrderId
  index, order_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_id.dissect(buffer, index, packet, parent)

  -- Receive Time: int64
  index, receive_time = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.receive_time.dissect(buffer, index, packet, parent)

  -- Total Filled: Quantity0
  index, total_filled = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.total_filled.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_id.dissect(buffer, index, packet, parent)

  -- Cancel Reason: CancelReason
  index, cancel_reason = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.cancel_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Canceled Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_canceled_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.order_canceled_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_canceled_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_canceled_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_canceled_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Cancel Order Message

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.cancel_order_message = {}

-- Size: Cancel Order Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.cancel_order_message.size =
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.client_order_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_id.size

-- Display: Cancel Order Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.cancel_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cancel Order Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.cancel_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Order Id: ClientOrderId
  index, client_order_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.client_order_id.dissect(buffer, index, packet, parent)

  -- Correlation Id: ClientOrderId
  index, correlation_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Cancel Order Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.cancel_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.cancel_order_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.cancel_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.cancel_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.cancel_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Replaced Message

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_replaced_message = {}

-- Size: Order Replaced Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_replaced_message.size =
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.timestamp.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.exec_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.client_order_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.receive_time.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.total_filled.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.available_qty.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_id.size

-- Display: Order Replaced Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_replaced_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Replaced Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_replaced_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: int64
  index, timestamp = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.timestamp.dissect(buffer, index, packet, parent)

  -- Exec Id: int64
  index, exec_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.exec_id.dissect(buffer, index, packet, parent)

  -- Client Order Id: ClientOrderId
  index, client_order_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.client_order_id.dissect(buffer, index, packet, parent)

  -- Correlation Id: ClientOrderId
  index, correlation_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.dissect(buffer, index, packet, parent)

  -- Order Id: OrderId
  index, order_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_id.dissect(buffer, index, packet, parent)

  -- Receive Time: int64
  index, receive_time = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.receive_time.dissect(buffer, index, packet, parent)

  -- Total Filled: Quantity0
  index, total_filled = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.total_filled.dissect(buffer, index, packet, parent)

  -- Available Qty: Quantity0
  index, available_qty = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.available_qty.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Replaced Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_replaced_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.order_replaced_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_replaced_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_replaced_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_replaced_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Reject Message

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_reject_message = {}

-- Size: Order Reject Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_reject_message.size =
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.timestamp.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.client_order_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_id_optional.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_reject_reason.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_reject_details.size

-- Display: Order Reject Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Reject Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: int64
  index, timestamp = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.timestamp.dissect(buffer, index, packet, parent)

  -- Client Order Id: ClientOrderId
  index, client_order_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.client_order_id.dissect(buffer, index, packet, parent)

  -- Correlation Id: ClientOrderId
  index, correlation_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.dissect(buffer, index, packet, parent)

  -- Order Id Optional: OrderId
  index, order_id_optional = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_id_optional.dissect(buffer, index, packet, parent)

  -- Order Reject Reason: OrderRejectReason
  index, order_reject_reason = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_reject_reason.dissect(buffer, index, packet, parent)

  -- Order Reject Details: String47
  index, order_reject_details = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_reject_details.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Reject Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_reject_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.order_reject_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_reject_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Obsolete Stream Order Message

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.obsolete_stream_order_message = {}

-- Size: Obsolete Stream Order Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.obsolete_stream_order_message.size =
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.client_order_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.last_processed_fill_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.limit_price.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.quantity.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.side.size

-- Display: Obsolete Stream Order Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.obsolete_stream_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Obsolete Stream Order Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.obsolete_stream_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Order Id: ClientOrderId
  index, client_order_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.client_order_id.dissect(buffer, index, packet, parent)

  -- Correlation Id: ClientOrderId
  index, correlation_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.dissect(buffer, index, packet, parent)

  -- Last Processed Fill Id: FillId
  index, last_processed_fill_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.last_processed_fill_id.dissect(buffer, index, packet, parent)

  -- Limit Price: Price9
  index, limit_price = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.limit_price.dissect(buffer, index, packet, parent)

  -- Quantity: Quantity0
  index, quantity = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.quantity.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_id.dissect(buffer, index, packet, parent)

  -- Side: Side
  index, side = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.side.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Obsolete Stream Order Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.obsolete_stream_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.obsolete_stream_order_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.obsolete_stream_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.obsolete_stream_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.obsolete_stream_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Replace Order Message

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.replace_order_message = {}

-- Size: Replace Order Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.replace_order_message.size =
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.client_order_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_limit_price.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_quantity.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.good_til_date.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.time_in_force.size

-- Display: Replace Order Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.replace_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Replace Order Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.replace_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Order Id: ClientOrderId
  index, client_order_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.client_order_id.dissect(buffer, index, packet, parent)

  -- Correlation Id: ClientOrderId
  index, correlation_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.dissect(buffer, index, packet, parent)

  -- New Limit Price: Price9
  index, new_limit_price = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_limit_price.dissect(buffer, index, packet, parent)

  -- New Quantity: Quantity0
  index, new_quantity = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_quantity.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_id.dissect(buffer, index, packet, parent)

  -- Good Til Date: EpochDay
  index, good_til_date = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.good_til_date.dissect(buffer, index, packet, parent)

  -- Time In Force: TimeInForce
  index, time_in_force = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.time_in_force.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Replace Order Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.replace_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.replace_order_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.replace_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.replace_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.replace_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Entered Message

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_entered_message = {}

-- Size: Order Entered Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_entered_message.size =
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.timestamp.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.exec_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.client_order_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.receive_time.size

-- Display: Order Entered Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_entered_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Entered Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_entered_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: int64
  index, timestamp = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.timestamp.dissect(buffer, index, packet, parent)

  -- Exec Id: int64
  index, exec_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.exec_id.dissect(buffer, index, packet, parent)

  -- Client Order Id: ClientOrderId
  index, client_order_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.client_order_id.dissect(buffer, index, packet, parent)

  -- Correlation Id: ClientOrderId
  index, correlation_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.dissect(buffer, index, packet, parent)

  -- Order Id: OrderId
  index, order_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_id.dissect(buffer, index, packet, parent)

  -- Receive Time: int64
  index, receive_time = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.receive_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Entered Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_entered_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.order_entered_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_entered_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_entered_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_entered_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- New Ioc Order Message

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_ioc_order_message = {}

-- Size: New Ioc Order Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_ioc_order_message.size =
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.client_order_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.limit_price.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.quantity.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.min_qty.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.side.size

-- Display: New Ioc Order Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_ioc_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Ioc Order Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_ioc_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Order Id: ClientOrderId
  index, client_order_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.client_order_id.dissect(buffer, index, packet, parent)

  -- Correlation Id: ClientOrderId
  index, correlation_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.dissect(buffer, index, packet, parent)

  -- Limit Price: Price9
  index, limit_price = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.limit_price.dissect(buffer, index, packet, parent)

  -- Quantity: Quantity0
  index, quantity = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.quantity.dissect(buffer, index, packet, parent)

  -- Min Qty: Quantity0
  index, min_qty = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.min_qty.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_id.dissect(buffer, index, packet, parent)

  -- Side: Side
  index, side = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.side.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: New Ioc Order Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_ioc_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.new_ioc_order_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_ioc_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_ioc_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_ioc_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- New Order Flags: NewOrderFlags bit set

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_order_flags = {}

-- Size: New Order Flags
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_order_flags.size = 1

-- Parse: New Order Flags
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_order_flags.parse = TvbRange.le_uint

-- Display: New Order Flags
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_order_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Post Only flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Post Only"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: New Order Flags
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_order_flags.bits = function(range, value, packet, parent)

  -- Post Only: 1 Bit
  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.post_only, range, value)

  -- Reserved 2 To 8: 7 Bit
  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.reserved_2_to_8, range, value)
end

-- Dissect: New Order Flags
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_order_flags.dissect = function(buffer, offset, packet, parent)
  local size = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_order_flags.size
  local range = buffer(offset, size)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_order_flags.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_order_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.new_order_flags, range, display)

  if show.structs then
    coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_order_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- New Order Message

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_order_message = {}

-- Size: New Order Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_order_message.size =
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.client_order_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.limit_price.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.quantity.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.side.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_order_flags.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.good_til_date.size

-- Display: New Order Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Order Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Order Id: ClientOrderId
  index, client_order_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.client_order_id.dissect(buffer, index, packet, parent)

  -- Correlation Id: ClientOrderId
  index, correlation_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.dissect(buffer, index, packet, parent)

  -- Limit Price: Price9
  index, limit_price = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.limit_price.dissect(buffer, index, packet, parent)

  -- Quantity: Quantity0
  index, quantity = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.quantity.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_id.dissect(buffer, index, packet, parent)

  -- Side: Side
  index, side = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.side.dissect(buffer, index, packet, parent)

  -- New Order Flags: Struct of 2 fields
  index, new_order_flags = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_order_flags.dissect(buffer, index, packet, parent)

  -- Good Til Date: EpochDay
  index, good_til_date = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.good_til_date.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: New Order Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.new_order_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Set Ack Message

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.set_ack_message = {}

-- Size: Set Ack Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.set_ack_message.size =
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.size

-- Display: Set Ack Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.set_ack_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Set Ack Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.set_ack_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Correlation Id: ClientOrderId
  index, correlation_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Set Ack Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.set_ack_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.set_ack_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.set_ack_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.set_ack_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.set_ack_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Set Trader Message

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.set_trader_message = {}

-- Size: Set Trader Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.set_trader_message.size =
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.trader.size

-- Display: Set Trader Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.set_trader_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Set Trader Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.set_trader_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Correlation Id: ClientOrderId
  index, correlation_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.dissect(buffer, index, packet, parent)

  -- Trader: String16
  index, trader = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.trader.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Set Trader Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.set_trader_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.set_trader_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.set_trader_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.set_trader_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.set_trader_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Set Account Message

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.set_account_message = {}

-- Size: Set Account Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.set_account_message.size =
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.account.size

-- Display: Set Account Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.set_account_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Set Account Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.set_account_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Correlation Id: ClientOrderId
  index, correlation_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.dissect(buffer, index, packet, parent)

  -- Account: String16
  index, account = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.account.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Set Account Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.set_account_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.set_account_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.set_account_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.set_account_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.set_account_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Instrument Info Message

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_info_message = {}

-- Size: Instrument Info Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_info_message.size =
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.security_type.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_status.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.is_last_message.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reserved_byte.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.symbol.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.halt_reason.size

-- Display: Instrument Info Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_info_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument Info Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_info_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Correlation Id: ClientOrderId
  index, correlation_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_id.dissect(buffer, index, packet, parent)

  -- Security Type: SecurityType
  index, security_type = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.security_type.dissect(buffer, index, packet, parent)

  -- Instrument Status: InstrumentStatus
  index, instrument_status = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_status.dissect(buffer, index, packet, parent)

  -- Is Last Message: Bool
  index, is_last_message = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.is_last_message.dissect(buffer, index, packet, parent)

  -- Reserved Byte: int8
  index, reserved_byte = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reserved_byte.dissect(buffer, index, packet, parent)

  -- Symbol: String32
  index, symbol = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.symbol.dissect(buffer, index, packet, parent)

  -- Halt Reason: HaltReason
  index, halt_reason = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.halt_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Instrument Info Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_info_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.instrument_info_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_info_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_info_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_info_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Instrument Info Request Message

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_info_request_message = {}

-- Size: Instrument Info Request Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_info_request_message.size =
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.size

-- Display: Instrument Info Request Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_info_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument Info Request Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_info_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Correlation Id: ClientOrderId
  index, correlation_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Instrument Info Request Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_info_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.instrument_info_request_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_info_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_info_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_info_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Data: data data struct

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.data = {}

-- Calculate size of: Data
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.data.size = function(buffer, offset)
  local index = 0

  index = index + coinbase_coinbasederivatives_ordersapi_sbe_v1_9.data_length.size

  local data_length = buffer(offset + 0, 1):uint()

  if data_length > 0 then
    -- Parse runtime size of: Data Value
    index = index + buffer(offset + index - 1, 1):uint()

  end

  return index
end

-- Display: Data
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.data.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Data
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.data.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Data Length: uint8
  index, data_length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.data_length.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Data Value
  local data_value = nil

  local data_value_exists = data_length > 0

  if data_value_exists then

    -- Runtime Size Of: Data Value
    index, data_value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.data_value.dissect(buffer, index, packet, parent, data_length)
  end

  return index
end

-- Dissect: Data
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.data.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.data, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.data.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.data.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.data.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Pong Message

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.pong_message = {}

-- Calculate size of: Pong Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.pong_message.size = function(buffer, offset)
  local index = 0

  index = index + coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.size

  index = index + coinbase_coinbasederivatives_ordersapi_sbe_v1_9.request_time.size

  index = index + coinbase_coinbasederivatives_ordersapi_sbe_v1_9.server_time.size

  index = index + coinbase_coinbasederivatives_ordersapi_sbe_v1_9.trading_instrument_status.size

  index = index + coinbase_coinbasederivatives_ordersapi_sbe_v1_9.data.size(buffer, offset + index)

  return index
end

-- Display: Pong Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.pong_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Pong Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.pong_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Correlation Id: ClientOrderId
  index, correlation_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.dissect(buffer, index, packet, parent)

  -- Request Time: int64
  index, request_time = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.request_time.dissect(buffer, index, packet, parent)

  -- Server Time: int64
  index, server_time = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.server_time.dissect(buffer, index, packet, parent)

  -- Trading Instrument Status: TradingSystemStatus
  index, trading_instrument_status = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.trading_instrument_status.dissect(buffer, index, packet, parent)

  -- Data: Struct of 2 fields
  index, data = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.data.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Pong Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.pong_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.pong_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.pong_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.pong_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.pong_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Ping Message

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.ping_message = {}

-- Calculate size of: Ping Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.ping_message.size = function(buffer, offset)
  local index = 0

  index = index + coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.size

  index = index + coinbase_coinbasederivatives_ordersapi_sbe_v1_9.request_time.size

  index = index + coinbase_coinbasederivatives_ordersapi_sbe_v1_9.data.size(buffer, offset + index)

  return index
end

-- Display: Ping Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.ping_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Ping Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.ping_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Correlation Id: ClientOrderId
  index, correlation_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.dissect(buffer, index, packet, parent)

  -- Request Time: int64
  index, request_time = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.request_time.dissect(buffer, index, packet, parent)

  -- Data: Struct of 2 fields
  index, data = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.data.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Ping Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.ping_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.ping_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.ping_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.ping_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.ping_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Payload: Branch

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_payload = {}

-- Dispatch: Order Payload
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_payload.dispatch = {
  [102] = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.ping_message.dissect,
  [202] = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.pong_message.dissect,
  [103] = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_info_request_message.dissect,
  [203] = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.instrument_info_message.dissect,
  [105] = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.set_account_message.dissect,
  [106] = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.set_trader_message.dissect,
  [205] = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.set_ack_message.dissect,
  [110] = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_order_message.dissect,
  [111] = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_ioc_order_message.dissect,
  [210] = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_entered_message.dissect,
  [120] = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.replace_order_message.dissect,
  [121] = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.obsolete_stream_order_message.dissect,
  [221] = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_reject_message.dissect,
  [220] = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_replaced_message.dissect,
  [130] = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.cancel_order_message.dissect,
  [230] = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_canceled_message.dissect,
  [233] = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.cancel_order_reject_message.dissect,
  [131] = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.mass_cancel_order_message.dissect,
  [231] = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.mass_cancel_order_ack_message.dissect,
  [232] = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.mass_cancel_order_reject_message.dissect,
  [132] = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.unlock_trading_message.dissect,
  [234] = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.unlock_trading_ack_message.dissect,
  [235] = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.unlock_trading_reject_message.dissect,
  [240] = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_filled_message.dissect,
  [241] = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.spread_order_filled_message.dissect,
  [150] = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.last_exec_id_request_message.dissect,
  [250] = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.last_exec_id_message.dissect,
  [152] = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.event_resend_request_message.dissect,
  [252] = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.event_resend_complete_message.dissect,
  [253] = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.event_resend_reject_message.dissect,
  [160] = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reset_options_fill_protection_message.dissect,
  [260] = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reset_options_fill_protection_ack_message.dissect,
  [261] = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reset_options_fill_protection_reject_message.dissect,
}

-- Dissect: Order Payload
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_payload.dissect = function(buffer, offset, packet, parent, template_id)
  local dissect = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_payload.dispatch[template_id]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Order Message: Message of sbe schema cb.dcm.gateway.sbe.codec.order (schema id 1101)

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_message = {}

-- Calculate size of: Order Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_message.size = function(buffer, offset)
  local index = 0

  -- Calculate runtime size of Order Payload field
  local order_payload_offset = offset + index
  local order_payload_type = buffer(order_payload_offset - 6, 2):le_uint()
  index = index + coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_payload.size(buffer, order_payload_offset, order_payload_type)

  return index
end

-- Display: Order Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Template Id
  local template_id = buffer(offset - 6, 2):le_uint()

  -- Order Payload: Runtime Type with 33 branches
  index = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_payload.dissect(buffer, index, packet, parent, template_id)

  return index
end

-- Dissect: Order Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_message.dissect = function(buffer, offset, packet, parent)
  if show.schema_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.order_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    if length == 0 then
      parent:set_hidden(true)
    end
    local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Reject Message

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reject_message = {}

-- Size: Reject Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reject_message.size =
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.ref_sequence_number.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reject_reason.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.details.size

-- Display: Reject Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reject Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Ref Sequence Number: uint32
  index, ref_sequence_number = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.ref_sequence_number.dissect(buffer, index, packet, parent)

  -- Reject Reason: RejectReason
  index, reject_reason = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reject_reason.dissect(buffer, index, packet, parent)

  -- Details: String64
  index, details = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.details.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reject Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reject_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.reject_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reject_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Gap Fill Message

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.gap_fill_message = {}

-- Size: Gap Fill Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.gap_fill_message.size =
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_sequence_number.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.gap_fill_padding.size

-- Display: Gap Fill Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.gap_fill_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Gap Fill Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.gap_fill_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- New Sequence Number: uint32
  index, new_sequence_number = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.new_sequence_number.dissect(buffer, index, packet, parent)

  -- Gap Fill Padding: uint32
  index, gap_fill_padding = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.gap_fill_padding.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Gap Fill Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.gap_fill_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.gap_fill_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.gap_fill_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.gap_fill_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.gap_fill_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Resend Request Message

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.resend_request_message = {}

-- Size: Resend Request Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.resend_request_message.size =
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.from_sequence_number.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.to_sequence_number.size

-- Display: Resend Request Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.resend_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Resend Request Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.resend_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- From Sequence Number: uint32
  index, from_sequence_number = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.from_sequence_number.dissect(buffer, index, packet, parent)

  -- To Sequence Number: uint32
  index, to_sequence_number = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.to_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Resend Request Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.resend_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.resend_request_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.resend_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.resend_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.resend_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Test Request Message

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.test_request_message = {}

-- Size: Test Request Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.test_request_message.size =
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.size

-- Display: Test Request Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.test_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Test Request Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.test_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Correlation Id: ClientOrderId
  index, correlation_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Test Request Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.test_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.test_request_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.test_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.test_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.test_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Heartbeat Message

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.heartbeat_message = {}

-- Size: Heartbeat Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.heartbeat_message.size =
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.size

-- Display: Heartbeat Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.heartbeat_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Heartbeat Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.heartbeat_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Correlation Id: ClientOrderId
  index, correlation_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.correlation_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Heartbeat Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.heartbeat_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.heartbeat_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.heartbeat_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.heartbeat_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.heartbeat_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Logged Out Message

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.logged_out_message = {}

-- Size: Logged Out Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.logged_out_message.size =
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.logout_reason.size

-- Display: Logged Out Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.logged_out_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logged Out Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.logged_out_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Logout Reason: String64
  index, logout_reason = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.logout_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Logged Out Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.logged_out_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.logged_out_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.logged_out_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.logged_out_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.logged_out_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Logout Message

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.logout_message = {}

-- Size: Logout Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.logout_message.size =
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.logout_reason.size

-- Display: Logout Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.logout_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logout Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.logout_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Logout Reason: String64
  index, logout_reason = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.logout_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Logout Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.logout_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.logout_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.logout_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.logout_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.logout_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Logon Conf Message

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.logon_conf_message = {}

-- Size: Logon Conf Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.logon_conf_message.size =
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.heartbeat_interval_seconds.size

-- Display: Logon Conf Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.logon_conf_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logon Conf Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.logon_conf_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Heartbeat Interval Seconds: int32
  index, heartbeat_interval_seconds = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.heartbeat_interval_seconds.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Logon Conf Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.logon_conf_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.logon_conf_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.logon_conf_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.logon_conf_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.logon_conf_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Logon Message

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.logon_message = {}

-- Size: Logon Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.logon_message.size =
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.username.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.password.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reset_seq_num.size

-- Display: Logon Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.logon_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logon Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.logon_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Username: String16
  index, username = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.username.dissect(buffer, index, packet, parent)

  -- Password: String32
  index, password = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.password.dissect(buffer, index, packet, parent)

  -- Reset Seq Num: Bool
  index, reset_seq_num = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reset_seq_num.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Logon Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.logon_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.logon_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.logon_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.logon_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.logon_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Session Payload: Branch

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.session_payload = {}

-- Dispatch: Session Payload
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.session_payload.dispatch = {
  [100] = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.logon_message.dissect,
  [200] = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.logon_conf_message.dissect,
  [101] = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.logout_message.dissect,
  [201] = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.logged_out_message.dissect,
  [10] = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.heartbeat_message.dissect,
  [11] = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.test_request_message.dissect,
  [102] = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.resend_request_message.dissect,
  [202] = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.gap_fill_message.dissect,
  [210] = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reject_message.dissect,
}

-- Dissect: Session Payload
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.session_payload.dissect = function(buffer, offset, packet, parent, template_id)
  local dissect = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.session_payload.dispatch[template_id]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Session Message: Message of sbe schema fairx.gateway.sbe.codec.session (schema id 1100)

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.session_message = {}

-- Calculate size of: Session Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.session_message.size = function(buffer, offset)
  local index = 0

  -- Calculate runtime size of Session Payload field
  local session_payload_offset = offset + index
  local session_payload_type = buffer(session_payload_offset - 6, 2):le_uint()
  index = index + coinbase_coinbasederivatives_ordersapi_sbe_v1_9.session_payload.size(buffer, session_payload_offset, session_payload_type)

  return index
end

-- Display: Session Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.session_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Session Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.session_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Template Id
  local template_id = buffer(offset - 6, 2):le_uint()

  -- Session Payload: Runtime Type with 9 branches
  index = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.session_payload.dissect(buffer, index, packet, parent, template_id)

  return index
end

-- Dissect: Session Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.session_message.dissect = function(buffer, offset, packet, parent)
  if show.schema_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.session_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.session_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    if length == 0 then
      parent:set_hidden(true)
    end
    local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.session_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.session_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.payload = {}

-- Dispatch: Payload
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.payload.dispatch = {
  [1100] = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.session_message.dissect,
  [1101] = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.order_message.dissect,
}

-- Dissect: Payload
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.payload.dissect = function(buffer, offset, packet, parent, schema_id)
  local dissect = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.payload.dispatch[schema_id]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Session Flags: Uint8 bit set carrying the isResend indicator

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.session_flags = {}

-- Size: Session Flags
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.session_flags.size = 1

-- Parse: Session Flags
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.session_flags.parse = TvbRange.le_uint

-- Display: Session Flags
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.session_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Is Resend flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Is Resend"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Session Flags
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.session_flags.bits = function(range, value, packet, parent)

  -- Is Resend: choice
  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.is_resend, range, value)

  -- Reserved Bits: 7 Bit
  tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.reserved_bits, range, value)
end

-- Dissect: Session Flags
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.session_flags.dissect = function(buffer, offset, packet, parent)
  local size = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.session_flags.size
  local range = buffer(offset, size)
  local value = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.session_flags.parse(range)
  local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.session_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.session_flags, range, display)

  if show.structs then
    coinbase_coinbasederivatives_ordersapi_sbe_v1_9.session_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Message Header: Coinbase Orders Api Sbe message header — FIX session fields plus standard SBE
-- header

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.message_header = {}

-- Size: Message Header
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.message_header.size =
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.protocol_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.session_flags.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.message_length.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.sequence_number.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.last_processed_seq_no.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reserved.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.send_time_epoch_nanos.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.block_length.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.template_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.schema_id.size + 
  coinbase_coinbasederivatives_ordersapi_sbe_v1_9.version.size

-- Display: Message Header
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Protocol Id: uint8
  index, protocol_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.protocol_id.dissect(buffer, index, packet, parent)

  -- Session Flags: Struct of 2 fields
  index, session_flags = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.session_flags.dissect(buffer, index, packet, parent)

  -- Message Length: uint16
  index, message_length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.message_length.dissect(buffer, index, packet, parent)

  -- Sequence Number: uint32
  index, sequence_number = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.sequence_number.dissect(buffer, index, packet, parent)

  -- Last Processed Seq No: uint32
  index, last_processed_seq_no = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.last_processed_seq_no.dissect(buffer, index, packet, parent)

  -- Reserved: uint32
  index, reserved = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.reserved.dissect(buffer, index, packet, parent)

  -- Send Time Epoch Nanos: int64
  index, send_time_epoch_nanos = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.send_time_epoch_nanos.dissect(buffer, index, packet, parent)

  -- Block Length: uint16
  index, block_length = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.block_length.dissect(buffer, index, packet, parent)

  -- Template Id: uint16
  index, template_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.template_id.dissect(buffer, index, packet, parent)

  -- Schema Id: uint16
  index, schema_id = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.schema_id.dissect(buffer, index, packet, parent)

  -- Version: uint16
  index, version = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.version.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.message_header, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sbe Message: Coinbase Sbe Message

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.sbe_message = {}

-- Display: Sbe Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.sbe_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sbe Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.sbe_message.fields = function(buffer, offset, packet, parent, size_of_sbe_message)
  local index = offset

  -- Message Header: Struct of 11 fields
  index, message_header = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Schema Id
  local schema_id = buffer(index - 4, 2):le_uint()

  -- Payload: Runtime Type with 2 branches
  index = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.payload.dissect(buffer, index, packet, parent, schema_id)

  -- Dependency element: Message Length
  local message_length = buffer(offset + 2, 2):le_uint()

  -- Runtime optional field: Padding
  local padding = nil

  local padding_exists = message_length - (index - offset) > 0

  if padding_exists then

    -- Runtime Size Of: Padding
    local size_of_padding = message_length - (index - offset)

    -- Padding: 0 Byte
    index, padding = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.padding.dissect(buffer, index, packet, parent, size_of_padding)
  end

  return index
end

-- Dissect: Sbe Message
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.sbe_message.dissect = function(buffer, offset, packet, parent, size_of_sbe_message)
  local index = offset + size_of_sbe_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.fields.sbe_message, buffer(offset, 0))
    local decoded, failure = pcall(coinbase_coinbasederivatives_ordersapi_sbe_v1_9.sbe_message.fields, bounded, offset, packet, parent, size_of_sbe_message)
    if not decoded then
      undecoded(failure, parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.experts.undecoded, "Sbe Message does not decode within its "..size_of_sbe_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Sbe Message reads "..(failure - offset).." of its "..size_of_sbe_message.." bytes")
    end
    tree.set_len(parent, size_of_sbe_message)
    local display = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.sbe_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(coinbase_coinbasederivatives_ordersapi_sbe_v1_9.sbe_message.fields, bounded, offset, packet, parent, size_of_sbe_message)
    if not decoded then
      undecoded(failure, parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.experts.undecoded, "Sbe Message does not decode within its "..size_of_sbe_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Sbe Message reads "..(failure - offset).." of its "..size_of_sbe_message.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Sbe Message
local sbe_message_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < coinbase_coinbasederivatives_ordersapi_sbe_v1_9.message_header.size then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- Parse runtime size
  local current = buffer(index + 2, 2):le_uint()

  -- Check if enough bytes remain
  if remaining < current then
    return -(current - remaining)
  end

  return remaining, current
end

-- ***********************************************************************
-- Packet: Coinbase Tcp Message Block

coinbase_coinbasederivatives_ordersapi_sbe_v1_9.packet = {}

-- Verify required size of Tcp packet
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.packet.requiredsize = function(buffer)
  return buffer:len() >= coinbase_coinbasederivatives_ordersapi_sbe_v1_9.message_header.size
end

-- Dissect Packet
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Sbe Message
  local end_of_payload = buffer:len()

  -- Sbe Message: Struct of 3 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_sbe_message = sbe_message_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_sbe_message < 31 then
      parent:add_proto_expert_info(omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.experts.message_length_too_small, "Sbe Message of "..size_of_sbe_message.." bytes ends inside its Message Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_sbe_message):tvb()
      index = coinbase_coinbasederivatives_ordersapi_sbe_v1_9.sbe_message.dissect(frame, index, packet, parent, size_of_sbe_message)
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
function omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.init()
end

-- Dissector for Coinbase CoinbaseDerivatives OrdersApi Sbe 1.9
function omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9, buffer(), omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.description, "("..buffer:len().." Bytes)")
  return coinbase_coinbasederivatives_ordersapi_sbe_v1_9.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.packet.fingerprint = function(buffer)
  if buffer:len() < 30 then
    return false
  end

  local schema_id = buffer(28, 2):le_uint()

  -- Session Message
  if schema_id == 1100 then
    return true
  end

  -- Order Message
  if schema_id == 1101 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Verify Protocol Id Field
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.protocol_id.verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 0 + 1 then
    return false
  end

  -- Attempt to read field
  local value = buffer(0, 1):uint()

  if value == 241 then
    return true
  end

  return false
end

-- Verify Version Field
coinbase_coinbasederivatives_ordersapi_sbe_v1_9.version.verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 30 + 2 then
    return false
  end

  -- Attempt to read field
  local value = buffer(30, 2):le_uint()

  if value == 2 then
    return true
  end

  if value == 9 then
    return true
  end

  return false
end

-- Dissector Heuristic for Coinbase CoinbaseDerivatives OrdersApi Sbe 1.9 (Tcp)
local function omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9_tcp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not coinbase_coinbasederivatives_ordersapi_sbe_v1_9.packet.requiredsize(buffer) then return false end

  -- Verify Protocol Id
  if not coinbase_coinbasederivatives_ordersapi_sbe_v1_9.protocol_id.verify(buffer) then return false end

  -- Verify Version
  if not coinbase_coinbasederivatives_ordersapi_sbe_v1_9.version.verify(buffer) then return false end

  -- Verify the frame matches this tcp packet message dispatch
  if not coinbase_coinbasederivatives_ordersapi_sbe_v1_9.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9
  omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Coinbase CoinbaseDerivatives OrdersApi Sbe 1.9
omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9:register_heuristic("tcp", omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9_tcp_heuristic)

-- Register Coinbase CoinbaseDerivatives OrdersApi Sbe 1.9 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_coinbase_coinbasederivatives_ordersapi_sbe_v1_9)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Coinbase
--   Version: 1.9
--   Date: Friday, October 2, 2026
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
