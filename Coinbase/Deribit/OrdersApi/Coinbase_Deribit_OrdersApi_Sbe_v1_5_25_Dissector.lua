-----------------------------------------------------------------------
-- Coinbase Deribit OrdersApi Sbe v1.5.25 Lua Wireshark Dissector
--
-- Protocol:
--   Organization: Coinbase
--   Version: 1.5.25
--   Publication: Tuesday, December 15, 2026
--   Model: Coinbase.Deribit.OrdersApi.Sbe.v1.5.25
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

-- Coinbase Deribit OrdersApi Sbe 1.5.25 Protocol
local omi_coinbase_deribit_ordersapi_sbe_v1_5_25 = Proto("Omi.Coinbase.Deribit.OrdersApi.Sbe.v1.5.25", "Coinbase Deribit OrdersApi Sbe 1.5.25")

-- Protocol table
local coinbase_deribit_ordersapi_sbe_v1_5_25 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Coinbase Deribit OrdersApi Sbe 1.5.25 Fields
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.amend_order_response_message_fills_group = ProtoField.new("Amend Order Response Message Fills Group", "coinbase.deribit.ordersapi.sbe.v1.5.25.amendorderresponsemessagefillsgroup", ftypes.STRING, nil, nil, nil, "fills")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.amend_order_response_message_fills_groups = ProtoField.new("Amend Order Response Message Fills Groups", "coinbase.deribit.ordersapi.sbe.v1.5.25.amendorderresponsemessagefillsgroups", ftypes.STRING, nil, nil, nil, "fills Block")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.amend_order_response_message_legs_group = ProtoField.new("Amend Order Response Message Legs Group", "coinbase.deribit.ordersapi.sbe.v1.5.25.amendorderresponsemessagelegsgroup", ftypes.STRING, nil, nil, nil, "legs")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.amend_order_response_message_legs_groups = ProtoField.new("Amend Order Response Message Legs Groups", "coinbase.deribit.ordersapi.sbe.v1.5.25.amendorderresponsemessagelegsgroups", ftypes.STRING, nil, nil, nil, "legs Block")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.ask_filled_qty = ProtoField.new("Ask Filled Qty", "coinbase.deribit.ordersapi.sbe.v1.5.25.askfilledqty", ftypes.STRING, nil, nil, nil, "quotes")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.ask_flags = ProtoField.new("Ask Flags", "coinbase.deribit.ordersapi.sbe.v1.5.25.askflags", ftypes.STRING, nil, nil, nil, "OrderFlags bit set")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.ask_order_id = ProtoField.new("Ask Order Id", "coinbase.deribit.ordersapi.sbe.v1.5.25.askorderid", ftypes.INT64, nil, nil, nil, "askOrderId")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.ask_price = ProtoField.new("Ask Price", "coinbase.deribit.ordersapi.sbe.v1.5.25.askprice", ftypes.DOUBLE, nil, nil, nil, "askPrice")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.ask_price_optional = ProtoField.new("Ask Price Optional", "coinbase.deribit.ordersapi.sbe.v1.5.25.askpriceoptional", ftypes.DOUBLE, nil, nil, nil, "askPrice")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.ask_qty = ProtoField.new("Ask Qty", "coinbase.deribit.ordersapi.sbe.v1.5.25.askqty", ftypes.STRING, nil, nil, nil, "quotes")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.ask_reject_reason = ProtoField.new("Ask Reject Reason", "coinbase.deribit.ordersapi.sbe.v1.5.25.askrejectreason", ftypes.INT8, nil, nil, nil, "askRejectReason")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.ask_status = ProtoField.new("Ask Status", "coinbase.deribit.ordersapi.sbe.v1.5.25.askstatus", ftypes.INT8, nil, nil, nil, "askStatus")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.bid_filled_qty = ProtoField.new("Bid Filled Qty", "coinbase.deribit.ordersapi.sbe.v1.5.25.bidfilledqty", ftypes.STRING, nil, nil, nil, "quotes")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.bid_flags = ProtoField.new("Bid Flags", "coinbase.deribit.ordersapi.sbe.v1.5.25.bidflags", ftypes.STRING, nil, nil, nil, "OrderFlags bit set")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.bid_order_id = ProtoField.new("Bid Order Id", "coinbase.deribit.ordersapi.sbe.v1.5.25.bidorderid", ftypes.INT64, nil, nil, nil, "bidOrderId")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.bid_price = ProtoField.new("Bid Price", "coinbase.deribit.ordersapi.sbe.v1.5.25.bidprice", ftypes.DOUBLE, nil, nil, nil, "bidPrice")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.bid_price_optional = ProtoField.new("Bid Price Optional", "coinbase.deribit.ordersapi.sbe.v1.5.25.bidpriceoptional", ftypes.DOUBLE, nil, nil, nil, "bidPrice")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.bid_qty = ProtoField.new("Bid Qty", "coinbase.deribit.ordersapi.sbe.v1.5.25.bidqty", ftypes.STRING, nil, nil, nil, "quotes")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.bid_reject_reason = ProtoField.new("Bid Reject Reason", "coinbase.deribit.ordersapi.sbe.v1.5.25.bidrejectreason", ftypes.INT8, nil, nil, nil, "bidRejectReason")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.bid_status = ProtoField.new("Bid Status", "coinbase.deribit.ordersapi.sbe.v1.5.25.bidstatus", ftypes.INT8, nil, nil, nil, "bidStatus")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.block_length = ProtoField.new("Block Length", "coinbase.deribit.ordersapi.sbe.v1.5.25.blocklength", ftypes.UINT16, nil, nil, nil, "blockLength")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.cancel_api_key_id = ProtoField.new("Cancel Api Key Id", "coinbase.deribit.ordersapi.sbe.v1.5.25.cancelapikeyid", ftypes.INT32, nil, nil, nil, "cancelApiKeyId")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.cancel_correlation_id = ProtoField.new("Cancel Correlation Id", "coinbase.deribit.ordersapi.sbe.v1.5.25.cancelcorrelationid", ftypes.INT64, nil, nil, nil, "cancelCorrelationId")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.cancel_on_disconnect = ProtoField.new("Cancel On Disconnect", "coinbase.deribit.ordersapi.sbe.v1.5.25.cancelondisconnect", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0001, "cancelOnDisconnect")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.cancel_order_reject_reason = ProtoField.new("Cancel Order Reject Reason", "coinbase.deribit.ordersapi.sbe.v1.5.25.cancelorderrejectreason", ftypes.INT8, nil, nil, nil, "reason")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.cancel_reason = ProtoField.new("Cancel Reason", "coinbase.deribit.ordersapi.sbe.v1.5.25.cancelreason", ftypes.INT8, nil, nil, nil, "cancelReason")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.client_id = ProtoField.new("Client Id", "coinbase.deribit.ordersapi.sbe.v1.5.25.clientid", ftypes.STRING, nil, nil, nil, "clientId")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.client_order_id = ProtoField.new("Client Order Id", "coinbase.deribit.ordersapi.sbe.v1.5.25.clientorderid", ftypes.INT64, nil, nil, nil, "clientOrderId")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.correlation_id = ProtoField.new("Correlation Id", "coinbase.deribit.ordersapi.sbe.v1.5.25.correlationid", ftypes.INT64, nil, nil, nil, "correlationId")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.correlation_id_optional = ProtoField.new("Correlation Id Optional", "coinbase.deribit.ordersapi.sbe.v1.5.25.correlationidoptional", ftypes.INT64, nil, nil, nil, "correlationId")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.currency_pair_id = ProtoField.new("Currency Pair Id", "coinbase.deribit.ordersapi.sbe.v1.5.25.currencypairid", ftypes.INT64, nil, nil, nil, "currencyPairId")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.delta_level = ProtoField.new("Delta Level", "coinbase.deribit.ordersapi.sbe.v1.5.25.deltalevel", ftypes.DOUBLE, nil, nil, nil, "deltaLevel")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.details = ProtoField.new("Details", "coinbase.deribit.ordersapi.sbe.v1.5.25.details", ftypes.STRING, nil, nil, nil, "details data struct")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.details_data = ProtoField.new("Details Data", "coinbase.deribit.ordersapi.sbe.v1.5.25.detailsdata", ftypes.STRING)
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.details_length = ProtoField.new("Details Length", "coinbase.deribit.ordersapi.sbe.v1.5.25.detailslength", ftypes.UINT8)
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.exec_id = ProtoField.new("Exec Id", "coinbase.deribit.ordersapi.sbe.v1.5.25.execid", ftypes.INT64, nil, nil, nil, "execId")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.exponent = ProtoField.new("Exponent", "coinbase.deribit.ordersapi.sbe.v1.5.25.exponent", ftypes.INT8)
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.fill_id = ProtoField.new("Fill Id", "coinbase.deribit.ordersapi.sbe.v1.5.25.fillid", ftypes.INT64, nil, nil, nil, "instrumentId")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.fill_price = ProtoField.new("Fill Price", "coinbase.deribit.ordersapi.sbe.v1.5.25.fillprice", ftypes.DOUBLE, nil, nil, nil, "fillPrice")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.fill_qty = ProtoField.new("Fill Qty", "coinbase.deribit.ordersapi.sbe.v1.5.25.fillqty", ftypes.STRING, nil, nil, nil, "fills")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.flags_cancel_flags = ProtoField.new("Flags Cancel Flags", "coinbase.deribit.ordersapi.sbe.v1.5.25.flagscancelflags", ftypes.STRING, nil, nil, nil, "CancelFlags bit set")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.flags_fill_flags = ProtoField.new("Flags Fill Flags", "coinbase.deribit.ordersapi.sbe.v1.5.25.flagsfillflags", ftypes.STRING, nil, nil, nil, "FillFlags bit set")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.flags_mass_quote_flags = ProtoField.new("Flags Mass Quote Flags", "coinbase.deribit.ordersapi.sbe.v1.5.25.flagsmassquoteflags", ftypes.STRING, nil, nil, nil, "MassQuoteFlags bit set")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.flags_multi_part_event_flags = ProtoField.new("Flags Multi Part Event Flags", "coinbase.deribit.ordersapi.sbe.v1.5.25.flagsmultiparteventflags", ftypes.STRING, nil, nil, nil, "MultiPartEventFlags bit set")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.flags_order_flags = ProtoField.new("Flags Order Flags", "coinbase.deribit.ordersapi.sbe.v1.5.25.flagsorderflags", ftypes.STRING, nil, nil, nil, "OrderFlags bit set")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.flags_replace_order_flags = ProtoField.new("Flags Replace Order Flags", "coinbase.deribit.ordersapi.sbe.v1.5.25.flagsreplaceorderflags", ftypes.STRING, nil, nil, nil, "ReplaceOrderFlags bit set")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.from_sequence_number = ProtoField.new("From Sequence Number", "coinbase.deribit.ordersapi.sbe.v1.5.25.fromsequencenumber", ftypes.INT64, nil, nil, nil, "fromSequenceNumber")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.frozen_until_utc = ProtoField.new("Frozen Until", "coinbase.deribit.ordersapi.sbe.v1.5.25.frozenuntil.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "frozenUntil")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.frozen_until = ProtoField.new("Frozen Until", "coinbase.deribit.ordersapi.sbe.v1.5.25.frozenuntil", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "frozenUntil")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.frozen_until_time_utc = ProtoField.new("Frozen Until Time", "coinbase.deribit.ordersapi.sbe.v1.5.25.frozenuntiltime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "frozenUntilTime")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.frozen_until_time = ProtoField.new("Frozen Until Time", "coinbase.deribit.ordersapi.sbe.v1.5.25.frozenuntiltime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "frozenUntilTime")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.group_size_encoding = ProtoField.new("Group Size Encoding", "coinbase.deribit.ordersapi.sbe.v1.5.25.groupsizeencoding", ftypes.STRING, nil, nil, nil, "groupSizeEncoding")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.heartbeat_interval_seconds = ProtoField.new("Heartbeat Interval Seconds", "coinbase.deribit.ordersapi.sbe.v1.5.25.heartbeatintervalseconds", ftypes.INT32, nil, nil, nil, "heartbeatIntervalSeconds")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.instrument_id = ProtoField.new("Instrument Id", "coinbase.deribit.ordersapi.sbe.v1.5.25.instrumentid", ftypes.INT64, nil, nil, nil, "instrumentId")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.instrument_id_optional = ProtoField.new("Instrument Id Optional", "coinbase.deribit.ordersapi.sbe.v1.5.25.instrumentidoptional", ftypes.INT64, nil, nil, nil, "instrumentId")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.is_fully_filled = ProtoField.new("Is Fully Filled", "coinbase.deribit.ordersapi.sbe.v1.5.25.isfullyfilled", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "isFullyFilled")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.is_last_message = ProtoField.new("Is Last Message", "coinbase.deribit.ordersapi.sbe.v1.5.25.islastmessage", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "isLastMessage")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.is_liquidation = ProtoField.new("Is Liquidation", "coinbase.deribit.ordersapi.sbe.v1.5.25.isliquidation", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04, "isLiquidation")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.is_quote = ProtoField.new("Is Quote", "coinbase.deribit.ordersapi.sbe.v1.5.25.isquote", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "isQuote")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.is_resend = ProtoField.new("Is Resend", "coinbase.deribit.ordersapi.sbe.v1.5.25.isresend", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Possibly resent message indicator")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.last_processed_seq_no = ProtoField.new("Last Processed Seq No", "coinbase.deribit.ordersapi.sbe.v1.5.25.lastprocessedseqno", ftypes.INT64, nil, nil, nil, "Highest sequence number the sender has processed from the counterparty")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.leg_side = ProtoField.new("Leg Side", "coinbase.deribit.ordersapi.sbe.v1.5.25.legside", ftypes.INT8, nil, nil, nil, "legSide")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.liquidation_notifications = ProtoField.new("Liquidation Notifications", "coinbase.deribit.ordersapi.sbe.v1.5.25.liquidationnotifications", ftypes.INT8, nil, nil, nil, "liquidationNotifications")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mantissa = ProtoField.new("Mantissa", "coinbase.deribit.ordersapi.sbe.v1.5.25.mantissa", ftypes.INT64)
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mantissa_optional = ProtoField.new("Mantissa Optional", "coinbase.deribit.ordersapi.sbe.v1.5.25.mantissaoptional", ftypes.INT64, nil, nil, nil, "mantissa")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.market_limit = ProtoField.new("Market Limit", "coinbase.deribit.ordersapi.sbe.v1.5.25.marketlimit", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0008, "marketLimit")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_cancel_reject_reason = ProtoField.new("Mass Cancel Reject Reason", "coinbase.deribit.ordersapi.sbe.v1.5.25.masscancelrejectreason", ftypes.INT8, nil, nil, nil, "reason")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_fills_continued_message_ask_fills_group = ProtoField.new("Mass Quote Fills Continued Message Ask Fills Group", "coinbase.deribit.ordersapi.sbe.v1.5.25.massquotefillscontinuedmessageaskfillsgroup", ftypes.STRING, nil, nil, nil, "askFills")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_fills_continued_message_ask_fills_groups = ProtoField.new("Mass Quote Fills Continued Message Ask Fills Groups", "coinbase.deribit.ordersapi.sbe.v1.5.25.massquotefillscontinuedmessageaskfillsgroups", ftypes.STRING, nil, nil, nil, "askFills Block")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_fills_continued_message_bid_fills_group = ProtoField.new("Mass Quote Fills Continued Message Bid Fills Group", "coinbase.deribit.ordersapi.sbe.v1.5.25.massquotefillscontinuedmessagebidfillsgroup", ftypes.STRING, nil, nil, nil, "bidFills")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_fills_continued_message_bid_fills_groups = ProtoField.new("Mass Quote Fills Continued Message Bid Fills Groups", "coinbase.deribit.ordersapi.sbe.v1.5.25.massquotefillscontinuedmessagebidfillsgroups", ftypes.STRING, nil, nil, nil, "bidFills Block")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_fills_continued_message_legs_group = ProtoField.new("Mass Quote Fills Continued Message Legs Group", "coinbase.deribit.ordersapi.sbe.v1.5.25.massquotefillscontinuedmessagelegsgroup", ftypes.STRING, nil, nil, nil, "legs")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_fills_continued_message_legs_groups = ProtoField.new("Mass Quote Fills Continued Message Legs Groups", "coinbase.deribit.ordersapi.sbe.v1.5.25.massquotefillscontinuedmessagelegsgroups", ftypes.STRING, nil, nil, nil, "legs Block")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_orders_placed_message_fills_group = ProtoField.new("Mass Quote Orders Placed Message Fills Group", "coinbase.deribit.ordersapi.sbe.v1.5.25.massquoteordersplacedmessagefillsgroup", ftypes.STRING, nil, nil, nil, "fills")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_orders_placed_message_fills_groups = ProtoField.new("Mass Quote Orders Placed Message Fills Groups", "coinbase.deribit.ordersapi.sbe.v1.5.25.massquoteordersplacedmessagefillsgroups", ftypes.STRING, nil, nil, nil, "fills Block")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_orders_placed_message_legs_group = ProtoField.new("Mass Quote Orders Placed Message Legs Group", "coinbase.deribit.ordersapi.sbe.v1.5.25.massquoteordersplacedmessagelegsgroup", ftypes.STRING, nil, nil, nil, "legs")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_orders_placed_message_legs_groups = ProtoField.new("Mass Quote Orders Placed Message Legs Groups", "coinbase.deribit.ordersapi.sbe.v1.5.25.massquoteordersplacedmessagelegsgroups", ftypes.STRING, nil, nil, nil, "legs Block")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_orders_placed_message_orders_group = ProtoField.new("Mass Quote Orders Placed Message Orders Group", "coinbase.deribit.ordersapi.sbe.v1.5.25.massquoteordersplacedmessageordersgroup", ftypes.STRING, nil, nil, nil, "orders")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_orders_placed_message_orders_groups = ProtoField.new("Mass Quote Orders Placed Message Orders Groups", "coinbase.deribit.ordersapi.sbe.v1.5.25.massquoteordersplacedmessageordersgroups", ftypes.STRING, nil, nil, nil, "orders Block")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_reject_reason = ProtoField.new("Mass Quote Reject Reason", "coinbase.deribit.ordersapi.sbe.v1.5.25.massquoterejectreason", ftypes.INT8, nil, nil, nil, "reason")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_request_message_quotes_group = ProtoField.new("Mass Quote Request Message Quotes Group", "coinbase.deribit.ordersapi.sbe.v1.5.25.massquoterequestmessagequotesgroup", ftypes.STRING, nil, nil, nil, "quotes")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_request_message_quotes_groups = ProtoField.new("Mass Quote Request Message Quotes Groups", "coinbase.deribit.ordersapi.sbe.v1.5.25.massquoterequestmessagequotesgroups", ftypes.STRING, nil, nil, nil, "quotes Block")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_response_message_ask_fills_group = ProtoField.new("Mass Quote Response Message Ask Fills Group", "coinbase.deribit.ordersapi.sbe.v1.5.25.massquoteresponsemessageaskfillsgroup", ftypes.STRING, nil, nil, nil, "askFills")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_response_message_ask_fills_groups = ProtoField.new("Mass Quote Response Message Ask Fills Groups", "coinbase.deribit.ordersapi.sbe.v1.5.25.massquoteresponsemessageaskfillsgroups", ftypes.STRING, nil, nil, nil, "askFills Block")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_response_message_bid_fills_group = ProtoField.new("Mass Quote Response Message Bid Fills Group", "coinbase.deribit.ordersapi.sbe.v1.5.25.massquoteresponsemessagebidfillsgroup", ftypes.STRING, nil, nil, nil, "bidFills")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_response_message_bid_fills_groups = ProtoField.new("Mass Quote Response Message Bid Fills Groups", "coinbase.deribit.ordersapi.sbe.v1.5.25.massquoteresponsemessagebidfillsgroups", ftypes.STRING, nil, nil, nil, "bidFills Block")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_response_message_legs_group = ProtoField.new("Mass Quote Response Message Legs Group", "coinbase.deribit.ordersapi.sbe.v1.5.25.massquoteresponsemessagelegsgroup", ftypes.STRING, nil, nil, nil, "legs")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_response_message_legs_groups = ProtoField.new("Mass Quote Response Message Legs Groups", "coinbase.deribit.ordersapi.sbe.v1.5.25.massquoteresponsemessagelegsgroups", ftypes.STRING, nil, nil, nil, "legs Block")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_response_message_quotes_group = ProtoField.new("Mass Quote Response Message Quotes Group", "coinbase.deribit.ordersapi.sbe.v1.5.25.massquoteresponsemessagequotesgroup", ftypes.STRING, nil, nil, nil, "quotes")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_response_message_quotes_groups = ProtoField.new("Mass Quote Response Message Quotes Groups", "coinbase.deribit.ordersapi.sbe.v1.5.25.massquoteresponsemessagequotesgroups", ftypes.STRING, nil, nil, nil, "quotes Block")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.match_id = ProtoField.new("Match Id", "coinbase.deribit.ordersapi.sbe.v1.5.25.matchid", ftypes.INT64, nil, nil, nil, "matchId")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.message_flags = ProtoField.new("Message Flags", "coinbase.deribit.ordersapi.sbe.v1.5.25.messageflags", ftypes.STRING, nil, nil, nil, "MultiPartEventFlags bit set")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.message_length = ProtoField.new("Message Length", "coinbase.deribit.ordersapi.sbe.v1.5.25.messagelength", ftypes.UINT16, nil, nil, nil, "Total message length in bytes including this header")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mmp = ProtoField.new("Mmp", "coinbase.deribit.ordersapi.sbe.v1.5.25.mmp", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0010)
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mmp_group_id = ProtoField.new("Mmp Group Id", "coinbase.deribit.ordersapi.sbe.v1.5.25.mmpgroupid", ftypes.INT64, nil, nil, nil, "mmpGroupId")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mmp_status_reject_reason = ProtoField.new("Mmp Status Reject Reason", "coinbase.deribit.ordersapi.sbe.v1.5.25.mmpstatusrejectreason", ftypes.INT8, nil, nil, nil, "reason")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.new_order_response_message_fills_group = ProtoField.new("New Order Response Message Fills Group", "coinbase.deribit.ordersapi.sbe.v1.5.25.neworderresponsemessagefillsgroup", ftypes.STRING, nil, nil, nil, "fills")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.new_order_response_message_fills_groups = ProtoField.new("New Order Response Message Fills Groups", "coinbase.deribit.ordersapi.sbe.v1.5.25.neworderresponsemessagefillsgroups", ftypes.STRING, nil, nil, nil, "fills Block")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.new_order_response_message_legs_group = ProtoField.new("New Order Response Message Legs Group", "coinbase.deribit.ordersapi.sbe.v1.5.25.neworderresponsemessagelegsgroup", ftypes.STRING, nil, nil, nil, "legs")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.new_order_response_message_legs_groups = ProtoField.new("New Order Response Message Legs Groups", "coinbase.deribit.ordersapi.sbe.v1.5.25.neworderresponsemessagelegsgroups", ftypes.STRING, nil, nil, nil, "legs Block")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.new_sequence_number = ProtoField.new("New Sequence Number", "coinbase.deribit.ordersapi.sbe.v1.5.25.newsequencenumber", ftypes.INT64, nil, nil, nil, "newSequenceNumber")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.num_in_group = ProtoField.new("Num In Group", "coinbase.deribit.ordersapi.sbe.v1.5.25.numingroup", ftypes.UINT16, nil, nil, nil, "numInGroup")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.order_filled_message_fills_group = ProtoField.new("Order Filled Message Fills Group", "coinbase.deribit.ordersapi.sbe.v1.5.25.orderfilledmessagefillsgroup", ftypes.STRING, nil, nil, nil, "fills")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.order_filled_message_fills_groups = ProtoField.new("Order Filled Message Fills Groups", "coinbase.deribit.ordersapi.sbe.v1.5.25.orderfilledmessagefillsgroups", ftypes.STRING, nil, nil, nil, "fills Block")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.order_filled_message_legs_group = ProtoField.new("Order Filled Message Legs Group", "coinbase.deribit.ordersapi.sbe.v1.5.25.orderfilledmessagelegsgroup", ftypes.STRING, nil, nil, nil, "legs")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.order_filled_message_legs_groups = ProtoField.new("Order Filled Message Legs Groups", "coinbase.deribit.ordersapi.sbe.v1.5.25.orderfilledmessagelegsgroups", ftypes.STRING, nil, nil, nil, "legs Block")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.order_fills_continued_message_fills_group = ProtoField.new("Order Fills Continued Message Fills Group", "coinbase.deribit.ordersapi.sbe.v1.5.25.orderfillscontinuedmessagefillsgroup", ftypes.STRING, nil, nil, nil, "fills")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.order_fills_continued_message_fills_groups = ProtoField.new("Order Fills Continued Message Fills Groups", "coinbase.deribit.ordersapi.sbe.v1.5.25.orderfillscontinuedmessagefillsgroups", ftypes.STRING, nil, nil, nil, "fills Block")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.order_fills_continued_message_legs_group = ProtoField.new("Order Fills Continued Message Legs Group", "coinbase.deribit.ordersapi.sbe.v1.5.25.orderfillscontinuedmessagelegsgroup", ftypes.STRING, nil, nil, nil, "legs")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.order_fills_continued_message_legs_groups = ProtoField.new("Order Fills Continued Message Legs Groups", "coinbase.deribit.ordersapi.sbe.v1.5.25.orderfillscontinuedmessagelegsgroups", ftypes.STRING, nil, nil, nil, "legs Block")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.order_id = ProtoField.new("Order Id", "coinbase.deribit.ordersapi.sbe.v1.5.25.orderid", ftypes.INT64, nil, nil, nil, "orderId")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.order_id_optional = ProtoField.new("Order Id Optional", "coinbase.deribit.ordersapi.sbe.v1.5.25.orderidoptional", ftypes.INT64, nil, nil, nil, "orderId")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.order_placed_message_fills_group = ProtoField.new("Order Placed Message Fills Group", "coinbase.deribit.ordersapi.sbe.v1.5.25.orderplacedmessagefillsgroup", ftypes.STRING, nil, nil, nil, "fills")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.order_placed_message_fills_groups = ProtoField.new("Order Placed Message Fills Groups", "coinbase.deribit.ordersapi.sbe.v1.5.25.orderplacedmessagefillsgroups", ftypes.STRING, nil, nil, nil, "fills Block")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.order_placed_message_legs_group = ProtoField.new("Order Placed Message Legs Group", "coinbase.deribit.ordersapi.sbe.v1.5.25.orderplacedmessagelegsgroup", ftypes.STRING, nil, nil, nil, "legs")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.order_placed_message_legs_groups = ProtoField.new("Order Placed Message Legs Groups", "coinbase.deribit.ordersapi.sbe.v1.5.25.orderplacedmessagelegsgroups", ftypes.STRING, nil, nil, nil, "legs Block")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.order_reject_reason = ProtoField.new("Order Reject Reason", "coinbase.deribit.ordersapi.sbe.v1.5.25.orderrejectreason", ftypes.INT8, nil, nil, nil, "reason")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.orders_canceled_message_orders_group = ProtoField.new("Orders Canceled Message Orders Group", "coinbase.deribit.ordersapi.sbe.v1.5.25.orderscanceledmessageordersgroup", ftypes.STRING, nil, nil, nil, "orders")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.orders_canceled_message_orders_groups = ProtoField.new("Orders Canceled Message Orders Groups", "coinbase.deribit.ordersapi.sbe.v1.5.25.orderscanceledmessageordersgroups", ftypes.STRING, nil, nil, nil, "orders Block")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.padding = ProtoField.new("Padding", "coinbase.deribit.ordersapi.sbe.v1.5.25.padding", ftypes.BYTES, nil, nil, nil, "Tcp sbe alignment padding")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.padding_3 = ProtoField.new("Padding 3", "coinbase.deribit.ordersapi.sbe.v1.5.25.padding3", ftypes.BYTES, nil, nil, nil, "padding3")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.position_move_reason = ProtoField.new("Position Move Reason", "coinbase.deribit.ordersapi.sbe.v1.5.25.positionmovereason", ftypes.INT8, nil, nil, nil, "reason")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.post_only = ProtoField.new("Post Only", "coinbase.deribit.ordersapi.sbe.v1.5.25.postonly", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0002, "postOnly")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.post_only_reject = ProtoField.new("Post Only Reject", "coinbase.deribit.ordersapi.sbe.v1.5.25.postonlyreject", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0004, "postOnlyReject")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.price = ProtoField.new("Price", "coinbase.deribit.ordersapi.sbe.v1.5.25.price", ftypes.DOUBLE)
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.product_type = ProtoField.new("Product Type", "coinbase.deribit.ordersapi.sbe.v1.5.25.producttype", ftypes.INT8, nil, nil, nil, "productType")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.protocol_id = ProtoField.new("Protocol Id", "coinbase.deribit.ordersapi.sbe.v1.5.25.protocolid", ftypes.UINT8, nil, nil, nil, "Coinbase Deribit protocol identifier")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.quantity = ProtoField.new("Quantity", "coinbase.deribit.ordersapi.sbe.v1.5.25.quantity", ftypes.STRING, nil, nil, nil, "NewOrderRequestMessage")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.quantity_level = ProtoField.new("Quantity Level", "coinbase.deribit.ordersapi.sbe.v1.5.25.quantitylevel", ftypes.DOUBLE, nil, nil, nil, "quantityLevel")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.quote_id = ProtoField.new("Quote Id", "coinbase.deribit.ordersapi.sbe.v1.5.25.quoteid", ftypes.INT64, nil, nil, nil, "quoteId")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.reason = ProtoField.new("Reason", "coinbase.deribit.ordersapi.sbe.v1.5.25.reason", ftypes.STRING, nil, nil, nil, "reason data struct")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.reason_data = ProtoField.new("Reason Data", "coinbase.deribit.ordersapi.sbe.v1.5.25.reasondata", ftypes.STRING)
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.reason_length = ProtoField.new("Reason Length", "coinbase.deribit.ordersapi.sbe.v1.5.25.reasonlength", ftypes.UINT8)
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.receive_time_utc = ProtoField.new("Receive Time", "coinbase.deribit.ordersapi.sbe.v1.5.25.receivetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "receiveTime")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.receive_time = ProtoField.new("Receive Time", "coinbase.deribit.ordersapi.sbe.v1.5.25.receivetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "receiveTime")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.ref_sequence_number = ProtoField.new("Ref Sequence Number", "coinbase.deribit.ordersapi.sbe.v1.5.25.refsequencenumber", ftypes.INT64, nil, nil, nil, "refSequenceNumber")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.reject_reason = ProtoField.new("Reject Reason", "coinbase.deribit.ordersapi.sbe.v1.5.25.rejectreason", ftypes.INT8, nil, nil, nil, "reason")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.reserved_2_to_8 = ProtoField.new("Reserved 2 To 8", "coinbase.deribit.ordersapi.sbe.v1.5.25.reserved2to8", ftypes.UINT8, nil, base.DEC, 0xFE, "7 reserved bits")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.reserved_4_to_16 = ProtoField.new("Reserved 4 To 16", "coinbase.deribit.ordersapi.sbe.v1.5.25.reserved4to16", ftypes.UINT16, nil, base.DEC, 0xFFF8, "13 reserved bits")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.reserved_4_to_8 = ProtoField.new("Reserved 4 To 8", "coinbase.deribit.ordersapi.sbe.v1.5.25.reserved4to8", ftypes.UINT8, nil, base.DEC, 0xF8, "5 reserved bits")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.reserved_7_to_16 = ProtoField.new("Reserved 7 To 16", "coinbase.deribit.ordersapi.sbe.v1.5.25.reserved7to16", ftypes.UINT16, nil, base.DEC, 0xFFC0, "10 reserved bits")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.reserved_bits = ProtoField.new("Reserved Bits", "coinbase.deribit.ordersapi.sbe.v1.5.25.reservedbits", ftypes.UINT8, nil, base.DEC, 0xFE, "Bits reserved for future use")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.reset_mmp = ProtoField.new("Reset Mmp", "coinbase.deribit.ordersapi.sbe.v1.5.25.resetmmp", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0020, "resetMmp")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.reset_seq_num = ProtoField.new("Reset Seq Num", "coinbase.deribit.ordersapi.sbe.v1.5.25.resetseqnum", ftypes.INT8, nil, nil, nil, "resetSeqNum")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.role = ProtoField.new("Role", "coinbase.deribit.ordersapi.sbe.v1.5.25.role", ftypes.INT8)
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.schema_version = ProtoField.new("Schema Version", "coinbase.deribit.ordersapi.sbe.v1.5.25.schemaversion", ftypes.UINT16, nil, nil, nil, "schemaVersion")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.secret = ProtoField.new("Secret", "coinbase.deribit.ordersapi.sbe.v1.5.25.secret", ftypes.STRING)
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.self_match_prevention_id = ProtoField.new("Self Match Prevention Id", "coinbase.deribit.ordersapi.sbe.v1.5.25.selfmatchpreventionid", ftypes.INT64, nil, nil, nil, "selfMatchPreventionId")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.self_trading_mode = ProtoField.new("Self Trading Mode", "coinbase.deribit.ordersapi.sbe.v1.5.25.selftradingmode", ftypes.INT8, nil, nil, nil, "selfTradingMode")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.send_time_ns_utc = ProtoField.new("Send Time Ns", "coinbase.deribit.ordersapi.sbe.v1.5.25.sendtimens.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "UTC timestamp of when the message was sent from the gateway, nanoseconds since Unix epoch (January 1st, 1970, 00:00:00 GMT)")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.send_time_ns = ProtoField.new("Send Time Ns", "coinbase.deribit.ordersapi.sbe.v1.5.25.sendtimens", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "UTC timestamp of when the message was sent from the gateway, nanoseconds since Unix epoch (January 1st, 1970, 00:00:00 GMT)")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.sequence_number = ProtoField.new("Sequence Number", "coinbase.deribit.ordersapi.sbe.v1.5.25.sequencenumber", ftypes.INT64, nil, nil, nil, "Outbound sequence number per session")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.session_cancel_on_disconnect = ProtoField.new("Session Cancel On Disconnect", "coinbase.deribit.ordersapi.sbe.v1.5.25.sessioncancelondisconnect", ftypes.INT8, nil, nil, nil, "sessionCancelOnDisconnect")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.session_flags = ProtoField.new("Session Flags", "coinbase.deribit.ordersapi.sbe.v1.5.25.sessionflags", ftypes.STRING, nil, nil, nil, "Uint8 bit set carrying the isResend indicator")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.show_qty = ProtoField.new("Show Qty", "coinbase.deribit.ordersapi.sbe.v1.5.25.showqty", ftypes.STRING, nil, nil, nil, "NewOrderRequestMessage")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.side = ProtoField.new("Side", "coinbase.deribit.ordersapi.sbe.v1.5.25.side", ftypes.INT8)
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.status = ProtoField.new("Status", "coinbase.deribit.ordersapi.sbe.v1.5.25.status", ftypes.INT8)
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.template_id = ProtoField.new("Template Id", "coinbase.deribit.ordersapi.sbe.v1.5.25.templateid", ftypes.UINT16, nil, nil, nil, "Identifier of the message type")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.time_in_force = ProtoField.new("Time In Force", "coinbase.deribit.ordersapi.sbe.v1.5.25.timeinforce", ftypes.INT8, nil, nil, nil, "timeInForce")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.timestamp_utc = ProtoField.new("Timestamp", "coinbase.deribit.ordersapi.sbe.v1.5.25.timestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.timestamp = ProtoField.new("Timestamp", "coinbase.deribit.ordersapi.sbe.v1.5.25.timestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.to_sequence_number = ProtoField.new("To Sequence Number", "coinbase.deribit.ordersapi.sbe.v1.5.25.tosequencenumber", ftypes.INT64, nil, nil, nil, "toSequenceNumber")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.total_filled = ProtoField.new("Total Filled", "coinbase.deribit.ordersapi.sbe.v1.5.25.totalfilled", ftypes.STRING, nil, nil, nil, "NewOrderResponseMessage")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.total_order_count = ProtoField.new("Total Order Count", "coinbase.deribit.ordersapi.sbe.v1.5.25.totalordercount", ftypes.INT32, nil, nil, nil, "totalOrderCount")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.trigger = ProtoField.new("Trigger", "coinbase.deribit.ordersapi.sbe.v1.5.25.trigger", ftypes.INT8)
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.unused_bit_1 = ProtoField.new("Unused Bit 1", "coinbase.deribit.ordersapi.sbe.v1.5.25.unusedbit1", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0001, "1 unused bit")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.vega_level = ProtoField.new("Vega Level", "coinbase.deribit.ordersapi.sbe.v1.5.25.vegalevel", ftypes.DOUBLE, nil, nil, nil, "vegaLevel")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.visible_qty = ProtoField.new("Visible Qty", "coinbase.deribit.ordersapi.sbe.v1.5.25.visibleqty", ftypes.STRING, nil, nil, nil, "NewOrderResponseMessage")

-- Coinbase Deribit OrdersApi Sbe 1.5.25 Framing
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.message_header = ProtoField.new("Message Header", "coinbase.deribit.ordersapi.sbe.v1.5.25.messageheader", ftypes.STRING, nil, nil, nil, "Coinbase Deribit Orders Api Sbe message header — FIX session fields plus message type and version")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.packet = ProtoField.new("Packet", "coinbase.deribit.ordersapi.sbe.v1.5.25.packet", ftypes.STRING, nil, nil, nil, "Coinbase Tcp Message Block")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.sbe_message = ProtoField.new("Sbe Message", "coinbase.deribit.ordersapi.sbe.v1.5.25.sbemessage", ftypes.STRING, nil, nil, nil, "Coinbase Sbe Message")

-- Coinbase Deribit OrdersApi 1.5.25 Application Messages
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.amend_order_reject_message = ProtoField.new("Amend Order Reject Message", "coinbase.deribit.ordersapi.sbe.v1.5.25.amendorderrejectmessage", ftypes.STRING, nil, nil, nil, "AmendOrderRejectMessage")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.amend_order_request_message = ProtoField.new("Amend Order Request Message", "coinbase.deribit.ordersapi.sbe.v1.5.25.amendorderrequestmessage", ftypes.STRING, nil, nil, nil, "AmendOrderRequestMessage")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.amend_order_response_message = ProtoField.new("Amend Order Response Message", "coinbase.deribit.ordersapi.sbe.v1.5.25.amendorderresponsemessage", ftypes.STRING, nil, nil, nil, "AmendOrderResponseMessage")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.cancel_order_by_id_request_message = ProtoField.new("Cancel Order By Id Request Message", "coinbase.deribit.ordersapi.sbe.v1.5.25.cancelorderbyidrequestmessage", ftypes.STRING, nil, nil, nil, "CancelOrderByIdRequestMessage")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.cancel_order_reject_message = ProtoField.new("Cancel Order Reject Message", "coinbase.deribit.ordersapi.sbe.v1.5.25.cancelorderrejectmessage", ftypes.STRING, nil, nil, nil, "CancelOrderRejectMessage")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.cancel_order_request_message = ProtoField.new("Cancel Order Request Message", "coinbase.deribit.ordersapi.sbe.v1.5.25.cancelorderrequestmessage", ftypes.STRING, nil, nil, nil, "CancelOrderRequestMessage")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.cancel_order_response_message = ProtoField.new("Cancel Order Response Message", "coinbase.deribit.ordersapi.sbe.v1.5.25.cancelorderresponsemessage", ftypes.STRING, nil, nil, nil, "CancelOrderResponseMessage")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.gap_fill_message = ProtoField.new("Gap Fill Message", "coinbase.deribit.ordersapi.sbe.v1.5.25.gapfillmessage", ftypes.STRING, nil, nil, nil, "GapFillMessage")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.get_mass_quote_mmp_status_reject_message = ProtoField.new("Get Mass Quote Mmp Status Reject Message", "coinbase.deribit.ordersapi.sbe.v1.5.25.getmassquotemmpstatusrejectmessage", ftypes.STRING, nil, nil, nil, "GetMassQuoteMmpStatusRejectMessage")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.get_mass_quote_mmp_status_request_message = ProtoField.new("Get Mass Quote Mmp Status Request Message", "coinbase.deribit.ordersapi.sbe.v1.5.25.getmassquotemmpstatusrequestmessage", ftypes.STRING, nil, nil, nil, "GetMassQuoteMmpStatusRequestMessage")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.get_mass_quote_mmp_status_response_message = ProtoField.new("Get Mass Quote Mmp Status Response Message", "coinbase.deribit.ordersapi.sbe.v1.5.25.getmassquotemmpstatusresponsemessage", ftypes.STRING, nil, nil, nil, "GetMassQuoteMmpStatusResponseMessage")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.get_orders_mmp_status_reject_message = ProtoField.new("Get Orders Mmp Status Reject Message", "coinbase.deribit.ordersapi.sbe.v1.5.25.getordersmmpstatusrejectmessage", ftypes.STRING, nil, nil, nil, "GetOrdersMmpStatusRejectMessage")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.get_orders_mmp_status_request_message = ProtoField.new("Get Orders Mmp Status Request Message", "coinbase.deribit.ordersapi.sbe.v1.5.25.getordersmmpstatusrequestmessage", ftypes.STRING, nil, nil, nil, "GetOrdersMmpStatusRequestMessage")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.get_orders_mmp_status_response_message = ProtoField.new("Get Orders Mmp Status Response Message", "coinbase.deribit.ordersapi.sbe.v1.5.25.getordersmmpstatusresponsemessage", ftypes.STRING, nil, nil, nil, "GetOrdersMmpStatusResponseMessage")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.heartbeat_message = ProtoField.new("Heartbeat Message", "coinbase.deribit.ordersapi.sbe.v1.5.25.heartbeatmessage", ftypes.STRING, nil, nil, nil, "HeartbeatMessage")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.logged_out_message = ProtoField.new("Logged Out Message", "coinbase.deribit.ordersapi.sbe.v1.5.25.loggedoutmessage", ftypes.STRING, nil, nil, nil, "LoggedOutMessage")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.logon_conf_message = ProtoField.new("Logon Conf Message", "coinbase.deribit.ordersapi.sbe.v1.5.25.logonconfmessage", ftypes.STRING, nil, nil, nil, "LogonConfMessage")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.logon_message = ProtoField.new("Logon Message", "coinbase.deribit.ordersapi.sbe.v1.5.25.logonmessage", ftypes.STRING, nil, nil, nil, "LogonMessage")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.logout_message = ProtoField.new("Logout Message", "coinbase.deribit.ordersapi.sbe.v1.5.25.logoutmessage", ftypes.STRING, nil, nil, nil, "LogoutMessage")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_cancel_reject_message = ProtoField.new("Mass Cancel Reject Message", "coinbase.deribit.ordersapi.sbe.v1.5.25.masscancelrejectmessage", ftypes.STRING, nil, nil, nil, "MassCancelRejectMessage")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_cancel_request_message = ProtoField.new("Mass Cancel Request Message", "coinbase.deribit.ordersapi.sbe.v1.5.25.masscancelrequestmessage", ftypes.STRING, nil, nil, nil, "MassCancelRequestMessage")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_cancel_response_message = ProtoField.new("Mass Cancel Response Message", "coinbase.deribit.ordersapi.sbe.v1.5.25.masscancelresponsemessage", ftypes.STRING, nil, nil, nil, "MassCancelResponseMessage")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_cancel_request_message = ProtoField.new("Mass Quote Cancel Request Message", "coinbase.deribit.ordersapi.sbe.v1.5.25.massquotecancelrequestmessage", ftypes.STRING, nil, nil, nil, "MassQuoteCancelRequestMessage")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_fills_continued_message = ProtoField.new("Mass Quote Fills Continued Message", "coinbase.deribit.ordersapi.sbe.v1.5.25.massquotefillscontinuedmessage", ftypes.STRING, nil, nil, nil, "MassQuoteFillsContinuedMessage")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_mmp_triggered_message = ProtoField.new("Mass Quote Mmp Triggered Message", "coinbase.deribit.ordersapi.sbe.v1.5.25.massquotemmptriggeredmessage", ftypes.STRING, nil, nil, nil, "MassQuoteMmpTriggeredMessage")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_mmp_unfrozen_message = ProtoField.new("Mass Quote Mmp Unfrozen Message", "coinbase.deribit.ordersapi.sbe.v1.5.25.massquotemmpunfrozenmessage", ftypes.STRING, nil, nil, nil, "MassQuoteMmpUnfrozenMessage")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_orders_placed_message = ProtoField.new("Mass Quote Orders Placed Message", "coinbase.deribit.ordersapi.sbe.v1.5.25.massquoteordersplacedmessage", ftypes.STRING, nil, nil, nil, "MassQuoteOrdersPlacedMessage")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_reject_message = ProtoField.new("Mass Quote Reject Message", "coinbase.deribit.ordersapi.sbe.v1.5.25.massquoterejectmessage", ftypes.STRING, nil, nil, nil, "MassQuoteRejectMessage")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_request_message = ProtoField.new("Mass Quote Request Message", "coinbase.deribit.ordersapi.sbe.v1.5.25.massquoterequestmessage", ftypes.STRING, nil, nil, nil, "MassQuoteRequestMessage")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_response_message = ProtoField.new("Mass Quote Response Message", "coinbase.deribit.ordersapi.sbe.v1.5.25.massquoteresponsemessage", ftypes.STRING, nil, nil, nil, "MassQuoteResponseMessage")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.new_order_reject_message = ProtoField.new("New Order Reject Message", "coinbase.deribit.ordersapi.sbe.v1.5.25.neworderrejectmessage", ftypes.STRING, nil, nil, nil, "NewOrderRejectMessage")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.new_order_request_message = ProtoField.new("New Order Request Message", "coinbase.deribit.ordersapi.sbe.v1.5.25.neworderrequestmessage", ftypes.STRING, nil, nil, nil, "NewOrderRequestMessage")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.new_order_response_message = ProtoField.new("New Order Response Message", "coinbase.deribit.ordersapi.sbe.v1.5.25.neworderresponsemessage", ftypes.STRING, nil, nil, nil, "NewOrderResponseMessage")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.order_filled_message = ProtoField.new("Order Filled Message", "coinbase.deribit.ordersapi.sbe.v1.5.25.orderfilledmessage", ftypes.STRING, nil, nil, nil, "OrderFilledMessage")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.order_fills_continued_message = ProtoField.new("Order Fills Continued Message", "coinbase.deribit.ordersapi.sbe.v1.5.25.orderfillscontinuedmessage", ftypes.STRING, nil, nil, nil, "OrderFillsContinuedMessage")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.order_placed_message = ProtoField.new("Order Placed Message", "coinbase.deribit.ordersapi.sbe.v1.5.25.orderplacedmessage", ftypes.STRING, nil, nil, nil, "OrderPlacedMessage")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.orders_canceled_message = ProtoField.new("Orders Canceled Message", "coinbase.deribit.ordersapi.sbe.v1.5.25.orderscanceledmessage", ftypes.STRING, nil, nil, nil, "OrdersCanceledMessage")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.orders_mmp_triggered_message = ProtoField.new("Orders Mmp Triggered Message", "coinbase.deribit.ordersapi.sbe.v1.5.25.ordersmmptriggeredmessage", ftypes.STRING, nil, nil, nil, "OrdersMmpTriggeredMessage")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.orders_mmp_unfrozen_message = ProtoField.new("Orders Mmp Unfrozen Message", "coinbase.deribit.ordersapi.sbe.v1.5.25.ordersmmpunfrozenmessage", ftypes.STRING, nil, nil, nil, "OrdersMmpUnfrozenMessage")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.position_moved_message = ProtoField.new("Position Moved Message", "coinbase.deribit.ordersapi.sbe.v1.5.25.positionmovedmessage", ftypes.STRING, nil, nil, nil, "PositionMovedMessage")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.reject_message = ProtoField.new("Reject Message", "coinbase.deribit.ordersapi.sbe.v1.5.25.rejectmessage", ftypes.STRING, nil, nil, nil, "RejectMessage")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.resend_request_message = ProtoField.new("Resend Request Message", "coinbase.deribit.ordersapi.sbe.v1.5.25.resendrequestmessage", ftypes.STRING, nil, nil, nil, "ResendRequestMessage")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.test_request_message = ProtoField.new("Test Request Message", "coinbase.deribit.ordersapi.sbe.v1.5.25.testrequestmessage", ftypes.STRING, nil, nil, nil, "TestRequestMessage")

-- Coinbase Deribit OrdersApi Sbe 1.5.25 Generated Fields
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.amend_order_response_message_fills_group_index = ProtoField.new("Amend Order Response Message Fills Group Index", "coinbase.deribit.ordersapi.sbe.v1.5.25.amendorderresponsemessagefillsgroupindex", ftypes.UINT16)
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.amend_order_response_message_legs_group_index = ProtoField.new("Amend Order Response Message Legs Group Index", "coinbase.deribit.ordersapi.sbe.v1.5.25.amendorderresponsemessagelegsgroupindex", ftypes.UINT16)
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_fills_continued_message_ask_fills_group_index = ProtoField.new("Mass Quote Fills Continued Message Ask Fills Group Index", "coinbase.deribit.ordersapi.sbe.v1.5.25.massquotefillscontinuedmessageaskfillsgroupindex", ftypes.UINT16)
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_fills_continued_message_bid_fills_group_index = ProtoField.new("Mass Quote Fills Continued Message Bid Fills Group Index", "coinbase.deribit.ordersapi.sbe.v1.5.25.massquotefillscontinuedmessagebidfillsgroupindex", ftypes.UINT16)
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_fills_continued_message_legs_group_index = ProtoField.new("Mass Quote Fills Continued Message Legs Group Index", "coinbase.deribit.ordersapi.sbe.v1.5.25.massquotefillscontinuedmessagelegsgroupindex", ftypes.UINT16)
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_orders_placed_message_fills_group_index = ProtoField.new("Mass Quote Orders Placed Message Fills Group Index", "coinbase.deribit.ordersapi.sbe.v1.5.25.massquoteordersplacedmessagefillsgroupindex", ftypes.UINT16)
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_orders_placed_message_legs_group_index = ProtoField.new("Mass Quote Orders Placed Message Legs Group Index", "coinbase.deribit.ordersapi.sbe.v1.5.25.massquoteordersplacedmessagelegsgroupindex", ftypes.UINT16)
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_orders_placed_message_orders_group_index = ProtoField.new("Mass Quote Orders Placed Message Orders Group Index", "coinbase.deribit.ordersapi.sbe.v1.5.25.massquoteordersplacedmessageordersgroupindex", ftypes.UINT16)
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_request_message_quotes_group_index = ProtoField.new("Mass Quote Request Message Quotes Group Index", "coinbase.deribit.ordersapi.sbe.v1.5.25.massquoterequestmessagequotesgroupindex", ftypes.UINT16)
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_response_message_ask_fills_group_index = ProtoField.new("Mass Quote Response Message Ask Fills Group Index", "coinbase.deribit.ordersapi.sbe.v1.5.25.massquoteresponsemessageaskfillsgroupindex", ftypes.UINT16)
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_response_message_bid_fills_group_index = ProtoField.new("Mass Quote Response Message Bid Fills Group Index", "coinbase.deribit.ordersapi.sbe.v1.5.25.massquoteresponsemessagebidfillsgroupindex", ftypes.UINT16)
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_response_message_legs_group_index = ProtoField.new("Mass Quote Response Message Legs Group Index", "coinbase.deribit.ordersapi.sbe.v1.5.25.massquoteresponsemessagelegsgroupindex", ftypes.UINT16)
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_response_message_quotes_group_index = ProtoField.new("Mass Quote Response Message Quotes Group Index", "coinbase.deribit.ordersapi.sbe.v1.5.25.massquoteresponsemessagequotesgroupindex", ftypes.UINT16)
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.new_order_response_message_fills_group_index = ProtoField.new("New Order Response Message Fills Group Index", "coinbase.deribit.ordersapi.sbe.v1.5.25.neworderresponsemessagefillsgroupindex", ftypes.UINT16)
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.new_order_response_message_legs_group_index = ProtoField.new("New Order Response Message Legs Group Index", "coinbase.deribit.ordersapi.sbe.v1.5.25.neworderresponsemessagelegsgroupindex", ftypes.UINT16)
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.order_filled_message_fills_group_index = ProtoField.new("Order Filled Message Fills Group Index", "coinbase.deribit.ordersapi.sbe.v1.5.25.orderfilledmessagefillsgroupindex", ftypes.UINT16)
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.order_filled_message_legs_group_index = ProtoField.new("Order Filled Message Legs Group Index", "coinbase.deribit.ordersapi.sbe.v1.5.25.orderfilledmessagelegsgroupindex", ftypes.UINT16)
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.order_fills_continued_message_fills_group_index = ProtoField.new("Order Fills Continued Message Fills Group Index", "coinbase.deribit.ordersapi.sbe.v1.5.25.orderfillscontinuedmessagefillsgroupindex", ftypes.UINT16)
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.order_fills_continued_message_legs_group_index = ProtoField.new("Order Fills Continued Message Legs Group Index", "coinbase.deribit.ordersapi.sbe.v1.5.25.orderfillscontinuedmessagelegsgroupindex", ftypes.UINT16)
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.order_placed_message_fills_group_index = ProtoField.new("Order Placed Message Fills Group Index", "coinbase.deribit.ordersapi.sbe.v1.5.25.orderplacedmessagefillsgroupindex", ftypes.UINT16)
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.order_placed_message_legs_group_index = ProtoField.new("Order Placed Message Legs Group Index", "coinbase.deribit.ordersapi.sbe.v1.5.25.orderplacedmessagelegsgroupindex", ftypes.UINT16)
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.orders_canceled_message_orders_group_index = ProtoField.new("Orders Canceled Message Orders Group Index", "coinbase.deribit.ordersapi.sbe.v1.5.25.orderscanceledmessageordersgroupindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_coinbase_deribit_ordersapi_sbe_v1_5_25.experts.undecoded = ProtoExpert.new("coinbase.deribit.ordersapi.sbe.v1.5.25.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.experts.trailing_bytes = ProtoExpert.new("coinbase.deribit.ordersapi.sbe.v1.5.25.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.experts.message_length_too_small = ProtoExpert.new("coinbase.deribit.ordersapi.sbe.v1.5.25.messagelengthtoosmall", "Message Length too small to reach the end of its Message Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Coinbase Deribit OrdersApi Sbe 1.5.25 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Coinbase Deribit OrdersApi Sbe 1.5.25 Element Dissection Options
show.application_messages = true
show.repeating_groups = true
show.headers = true
show.structs = true
show.padding = false
show.indexes = true

-- Register Coinbase Deribit OrdersApi Sbe 1.5.25 Show Options
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_coinbase_deribit_ordersapi_sbe_v1_5_25.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_coinbase_deribit_ordersapi_sbe_v1_5_25.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_coinbase_deribit_ordersapi_sbe_v1_5_25.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_coinbase_deribit_ordersapi_sbe_v1_5_25.prefs.show_application_messages then
    show.application_messages = omi_coinbase_deribit_ordersapi_sbe_v1_5_25.prefs.show_application_messages
  end
  if show.headers ~= omi_coinbase_deribit_ordersapi_sbe_v1_5_25.prefs.show_headers then
    show.headers = omi_coinbase_deribit_ordersapi_sbe_v1_5_25.prefs.show_headers
  end
  if show.padding ~= omi_coinbase_deribit_ordersapi_sbe_v1_5_25.prefs.show_padding then
    show.padding = omi_coinbase_deribit_ordersapi_sbe_v1_5_25.prefs.show_padding
  end
  if show.repeating_groups ~= omi_coinbase_deribit_ordersapi_sbe_v1_5_25.prefs.show_repeating_groups then
    show.repeating_groups = omi_coinbase_deribit_ordersapi_sbe_v1_5_25.prefs.show_repeating_groups
  end
  if show.structs ~= omi_coinbase_deribit_ordersapi_sbe_v1_5_25.prefs.show_structs then
    show.structs = omi_coinbase_deribit_ordersapi_sbe_v1_5_25.prefs.show_structs
  end
  if show.indexes ~= omi_coinbase_deribit_ordersapi_sbe_v1_5_25.prefs.show_indexes then
    show.indexes = omi_coinbase_deribit_ordersapi_sbe_v1_5_25.prefs.show_indexes
  end
  if coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp_format ~= omi_coinbase_deribit_ordersapi_sbe_v1_5_25.prefs.timestamp_format then
    coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp_format = omi_coinbase_deribit_ordersapi_sbe_v1_5_25.prefs.timestamp_format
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
-- Coinbase Deribit OrdersApi Sbe 1.5.25 Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Ask Order Id

coinbase_deribit_ordersapi_sbe_v1_5_25.ask_order_id = {}

-- Size: Ask Order Id
coinbase_deribit_ordersapi_sbe_v1_5_25.ask_order_id.size = 8

-- Parse: Ask Order Id
coinbase_deribit_ordersapi_sbe_v1_5_25.ask_order_id.parse = TvbRange.le_int64

-- Display: Ask Order Id
coinbase_deribit_ordersapi_sbe_v1_5_25.ask_order_id.display = function(value)
  return "Ask Order Id: "..value
end

-- Dissect: Ask Order Id
coinbase_deribit_ordersapi_sbe_v1_5_25.ask_order_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.ask_order_id.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.ask_order_id.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.ask_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.ask_order_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ask Price

coinbase_deribit_ordersapi_sbe_v1_5_25.ask_price = {}

-- Size: Ask Price
coinbase_deribit_ordersapi_sbe_v1_5_25.ask_price.size = 8

-- Parse: Ask Price
coinbase_deribit_ordersapi_sbe_v1_5_25.ask_price.parse = TvbRange.le_int64

-- Display: Ask Price
coinbase_deribit_ordersapi_sbe_v1_5_25.ask_price.display = function(value)
  return "Ask Price: "..value
end

-- Translate: Ask Price
coinbase_deribit_ordersapi_sbe_v1_5_25.ask_price.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Ask Price
coinbase_deribit_ordersapi_sbe_v1_5_25.ask_price.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.ask_price.size
  local range = buffer(offset, length)
  local raw = coinbase_deribit_ordersapi_sbe_v1_5_25.ask_price.parse(range)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.ask_price.translate(raw)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.ask_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.ask_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ask Price Optional: askPrice

coinbase_deribit_ordersapi_sbe_v1_5_25.ask_price_optional = {}

-- Size: Ask Price Optional
coinbase_deribit_ordersapi_sbe_v1_5_25.ask_price_optional.size = 8

-- Parse: Ask Price Optional
coinbase_deribit_ordersapi_sbe_v1_5_25.ask_price_optional.parse = TvbRange.le_int64

-- Display: Ask Price Optional
coinbase_deribit_ordersapi_sbe_v1_5_25.ask_price_optional.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Ask Price Optional: No Value"
  end

  return "Ask Price Optional: "..value
end

-- Translate: Ask Price Optional
coinbase_deribit_ordersapi_sbe_v1_5_25.ask_price_optional.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Ask Price Optional
coinbase_deribit_ordersapi_sbe_v1_5_25.ask_price_optional.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.ask_price_optional.size
  local range = buffer(offset, length)
  local raw = coinbase_deribit_ordersapi_sbe_v1_5_25.ask_price_optional.parse(range)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.ask_price_optional.translate(raw)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.ask_price_optional.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.ask_price_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ask Reject Reason

coinbase_deribit_ordersapi_sbe_v1_5_25.ask_reject_reason = {}

-- Size: Ask Reject Reason
coinbase_deribit_ordersapi_sbe_v1_5_25.ask_reject_reason.size = 1

-- Parse: Ask Reject Reason
coinbase_deribit_ordersapi_sbe_v1_5_25.ask_reject_reason.parse = TvbRange.int

-- Display: Ask Reject Reason
coinbase_deribit_ordersapi_sbe_v1_5_25.ask_reject_reason.labels = {
  [0] = "Ask Reject Reason: System Error (0)",
  [1] = "Ask Reject Reason: Invalid Instrument (1)",
  [2] = "Ask Reject Reason: Invalid Field (2)",
  [3] = "Ask Reject Reason: Insufficient Margin (3)",
  [4] = "Ask Reject Reason: Duplicate Client Order Id (4)",
  [5] = "Ask Reject Reason: Invalid Quantity (5)",
  [6] = "Ask Reject Reason: Invalid Price (6)",
  [7] = "Ask Reject Reason: Not Allowed By Market State (7)",
  [8] = "Ask Reject Reason: Post Only (8)",
  [9] = "Ask Reject Reason: Too Many Open Orders (9)",
  [10] = "Ask Reject Reason: Permission Error (10)",
  [11] = "Ask Reject Reason: Portfolio Not Found (11)",
  [12] = "Ask Reject Reason: Order Not Found (12)",
  [13] = "Ask Reject Reason: Mmp Not Configured (13)",
  [14] = "Ask Reject Reason: Mmp Max Quote Qty Exceeded (14)",
  [15] = "Ask Reject Reason: Mmp Group Frozen (15)",
  [16] = "Ask Reject Reason: Invalid Margin Mode (16)",
  [17] = "Ask Reject Reason: In Liquidation (17)",
  [18] = "Ask Reject Reason: Risk Check Timed Out (18)",
  [19] = "Ask Reject Reason: Too Many Pending Replaces (19)",
  [20] = "Ask Reject Reason: Iceberg Not Allowed (20)",
  [21] = "Ask Reject Reason: Invalid Allocations (21)",
  [22] = "Ask Reject Reason: Price Too High (22)",
  [23] = "Ask Reject Reason: Price Too Low (23)",
  [24] = "Ask Reject Reason: Price Band Unavailable (24)",
  [25] = "Ask Reject Reason: Rate Limit (25)",
  [26] = "Ask Reject Reason: Portfolio Locked (26)",
  [27] = "Ask Reject Reason: Position Limit Exceeded (27)",
  [28] = "Ask Reject Reason: Order Size Limit Exceeded (28)",
  [29] = "Ask Reject Reason: Member Speed Bump Limit Exceeded (29)",
  [30] = "Ask Reject Reason: Mmp Min Freeze Time Not Elapsed (30)",
  [31] = "Ask Reject Reason: Cancel Only (31)",
  [32] = "Ask Reject Reason: Portfolio Instrument Not Allowed (32)",
  [33] = "Ask Reject Reason: Mmp Required (33)",
  [34] = "Ask Reject Reason: Speed Bumped (34)",
}

coinbase_deribit_ordersapi_sbe_v1_5_25.ask_reject_reason.display = function(value)
  return coinbase_deribit_ordersapi_sbe_v1_5_25.ask_reject_reason.labels[value] or "Ask Reject Reason: Unknown("..value..")"
end

-- Dissect: Ask Reject Reason
coinbase_deribit_ordersapi_sbe_v1_5_25.ask_reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.ask_reject_reason.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.ask_reject_reason.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.ask_reject_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.ask_reject_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ask Status

coinbase_deribit_ordersapi_sbe_v1_5_25.ask_status = {}

-- Size: Ask Status
coinbase_deribit_ordersapi_sbe_v1_5_25.ask_status.size = 1

-- Parse: Ask Status
coinbase_deribit_ordersapi_sbe_v1_5_25.ask_status.parse = TvbRange.int

-- Display: Ask Status
coinbase_deribit_ordersapi_sbe_v1_5_25.ask_status.labels = {
  [0] = "Ask Status: Inactive (0)",
  [1] = "Ask Status: Unmodified (1)",
  [2] = "Ask Status: Qty Reduced (2)",
  [3] = "Ask Status: Updated (3)",
  [4] = "Ask Status: Filled (4)",
  [5] = "Ask Status: Canceled By Request (5)",
  [6] = "Ask Status: Canceled By Mmp (6)",
  [7] = "Ask Status: Canceled By Self Match (7)",
  [8] = "Ask Status: Speed Bumped (8)",
}

coinbase_deribit_ordersapi_sbe_v1_5_25.ask_status.display = function(value)
  return coinbase_deribit_ordersapi_sbe_v1_5_25.ask_status.labels[value] or "Ask Status: Unknown("..value..")"
end

-- Dissect: Ask Status
coinbase_deribit_ordersapi_sbe_v1_5_25.ask_status.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.ask_status.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.ask_status.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.ask_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.ask_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Order Id

coinbase_deribit_ordersapi_sbe_v1_5_25.bid_order_id = {}

-- Size: Bid Order Id
coinbase_deribit_ordersapi_sbe_v1_5_25.bid_order_id.size = 8

-- Parse: Bid Order Id
coinbase_deribit_ordersapi_sbe_v1_5_25.bid_order_id.parse = TvbRange.le_int64

-- Display: Bid Order Id
coinbase_deribit_ordersapi_sbe_v1_5_25.bid_order_id.display = function(value)
  return "Bid Order Id: "..value
end

-- Dissect: Bid Order Id
coinbase_deribit_ordersapi_sbe_v1_5_25.bid_order_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.bid_order_id.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.bid_order_id.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.bid_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.bid_order_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Price

coinbase_deribit_ordersapi_sbe_v1_5_25.bid_price = {}

-- Size: Bid Price
coinbase_deribit_ordersapi_sbe_v1_5_25.bid_price.size = 8

-- Parse: Bid Price
coinbase_deribit_ordersapi_sbe_v1_5_25.bid_price.parse = TvbRange.le_int64

-- Display: Bid Price
coinbase_deribit_ordersapi_sbe_v1_5_25.bid_price.display = function(value)
  return "Bid Price: "..value
end

-- Translate: Bid Price
coinbase_deribit_ordersapi_sbe_v1_5_25.bid_price.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Bid Price
coinbase_deribit_ordersapi_sbe_v1_5_25.bid_price.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.bid_price.size
  local range = buffer(offset, length)
  local raw = coinbase_deribit_ordersapi_sbe_v1_5_25.bid_price.parse(range)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.bid_price.translate(raw)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.bid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.bid_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Price Optional: bidPrice

coinbase_deribit_ordersapi_sbe_v1_5_25.bid_price_optional = {}

-- Size: Bid Price Optional
coinbase_deribit_ordersapi_sbe_v1_5_25.bid_price_optional.size = 8

-- Parse: Bid Price Optional
coinbase_deribit_ordersapi_sbe_v1_5_25.bid_price_optional.parse = TvbRange.le_int64

-- Display: Bid Price Optional
coinbase_deribit_ordersapi_sbe_v1_5_25.bid_price_optional.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Bid Price Optional: No Value"
  end

  return "Bid Price Optional: "..value
end

-- Translate: Bid Price Optional
coinbase_deribit_ordersapi_sbe_v1_5_25.bid_price_optional.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Bid Price Optional
coinbase_deribit_ordersapi_sbe_v1_5_25.bid_price_optional.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.bid_price_optional.size
  local range = buffer(offset, length)
  local raw = coinbase_deribit_ordersapi_sbe_v1_5_25.bid_price_optional.parse(range)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.bid_price_optional.translate(raw)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.bid_price_optional.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.bid_price_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Reject Reason

coinbase_deribit_ordersapi_sbe_v1_5_25.bid_reject_reason = {}

-- Size: Bid Reject Reason
coinbase_deribit_ordersapi_sbe_v1_5_25.bid_reject_reason.size = 1

-- Parse: Bid Reject Reason
coinbase_deribit_ordersapi_sbe_v1_5_25.bid_reject_reason.parse = TvbRange.int

-- Display: Bid Reject Reason
coinbase_deribit_ordersapi_sbe_v1_5_25.bid_reject_reason.labels = {
  [0] = "Bid Reject Reason: System Error (0)",
  [1] = "Bid Reject Reason: Invalid Instrument (1)",
  [2] = "Bid Reject Reason: Invalid Field (2)",
  [3] = "Bid Reject Reason: Insufficient Margin (3)",
  [4] = "Bid Reject Reason: Duplicate Client Order Id (4)",
  [5] = "Bid Reject Reason: Invalid Quantity (5)",
  [6] = "Bid Reject Reason: Invalid Price (6)",
  [7] = "Bid Reject Reason: Not Allowed By Market State (7)",
  [8] = "Bid Reject Reason: Post Only (8)",
  [9] = "Bid Reject Reason: Too Many Open Orders (9)",
  [10] = "Bid Reject Reason: Permission Error (10)",
  [11] = "Bid Reject Reason: Portfolio Not Found (11)",
  [12] = "Bid Reject Reason: Order Not Found (12)",
  [13] = "Bid Reject Reason: Mmp Not Configured (13)",
  [14] = "Bid Reject Reason: Mmp Max Quote Qty Exceeded (14)",
  [15] = "Bid Reject Reason: Mmp Group Frozen (15)",
  [16] = "Bid Reject Reason: Invalid Margin Mode (16)",
  [17] = "Bid Reject Reason: In Liquidation (17)",
  [18] = "Bid Reject Reason: Risk Check Timed Out (18)",
  [19] = "Bid Reject Reason: Too Many Pending Replaces (19)",
  [20] = "Bid Reject Reason: Iceberg Not Allowed (20)",
  [21] = "Bid Reject Reason: Invalid Allocations (21)",
  [22] = "Bid Reject Reason: Price Too High (22)",
  [23] = "Bid Reject Reason: Price Too Low (23)",
  [24] = "Bid Reject Reason: Price Band Unavailable (24)",
  [25] = "Bid Reject Reason: Rate Limit (25)",
  [26] = "Bid Reject Reason: Portfolio Locked (26)",
  [27] = "Bid Reject Reason: Position Limit Exceeded (27)",
  [28] = "Bid Reject Reason: Order Size Limit Exceeded (28)",
  [29] = "Bid Reject Reason: Member Speed Bump Limit Exceeded (29)",
  [30] = "Bid Reject Reason: Mmp Min Freeze Time Not Elapsed (30)",
  [31] = "Bid Reject Reason: Cancel Only (31)",
  [32] = "Bid Reject Reason: Portfolio Instrument Not Allowed (32)",
  [33] = "Bid Reject Reason: Mmp Required (33)",
  [34] = "Bid Reject Reason: Speed Bumped (34)",
}

coinbase_deribit_ordersapi_sbe_v1_5_25.bid_reject_reason.display = function(value)
  return coinbase_deribit_ordersapi_sbe_v1_5_25.bid_reject_reason.labels[value] or "Bid Reject Reason: Unknown("..value..")"
end

-- Dissect: Bid Reject Reason
coinbase_deribit_ordersapi_sbe_v1_5_25.bid_reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.bid_reject_reason.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.bid_reject_reason.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.bid_reject_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.bid_reject_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Status

coinbase_deribit_ordersapi_sbe_v1_5_25.bid_status = {}

-- Size: Bid Status
coinbase_deribit_ordersapi_sbe_v1_5_25.bid_status.size = 1

-- Parse: Bid Status
coinbase_deribit_ordersapi_sbe_v1_5_25.bid_status.parse = TvbRange.int

-- Display: Bid Status
coinbase_deribit_ordersapi_sbe_v1_5_25.bid_status.labels = {
  [0] = "Bid Status: Inactive (0)",
  [1] = "Bid Status: Unmodified (1)",
  [2] = "Bid Status: Qty Reduced (2)",
  [3] = "Bid Status: Updated (3)",
  [4] = "Bid Status: Filled (4)",
  [5] = "Bid Status: Canceled By Request (5)",
  [6] = "Bid Status: Canceled By Mmp (6)",
  [7] = "Bid Status: Canceled By Self Match (7)",
  [8] = "Bid Status: Speed Bumped (8)",
}

coinbase_deribit_ordersapi_sbe_v1_5_25.bid_status.display = function(value)
  return coinbase_deribit_ordersapi_sbe_v1_5_25.bid_status.labels[value] or "Bid Status: Unknown("..value..")"
end

-- Dissect: Bid Status
coinbase_deribit_ordersapi_sbe_v1_5_25.bid_status.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.bid_status.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.bid_status.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.bid_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.bid_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Block Length

coinbase_deribit_ordersapi_sbe_v1_5_25.block_length = {}

-- Size: Block Length
coinbase_deribit_ordersapi_sbe_v1_5_25.block_length.size = 2

-- Parse: Block Length
coinbase_deribit_ordersapi_sbe_v1_5_25.block_length.parse = TvbRange.le_uint

-- Display: Block Length
coinbase_deribit_ordersapi_sbe_v1_5_25.block_length.display = function(value)
  return "Block Length: "..value
end

-- Dissect: Block Length
coinbase_deribit_ordersapi_sbe_v1_5_25.block_length.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.block_length.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.block_length.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.block_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.block_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cancel Api Key Id

coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_api_key_id = {}

-- Size: Cancel Api Key Id
coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_api_key_id.size = 4

-- Parse: Cancel Api Key Id
coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_api_key_id.parse = TvbRange.le_int

-- Display: Cancel Api Key Id
coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_api_key_id.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Cancel Api Key Id: No Value"
  end

  return "Cancel Api Key Id: "..value
end

-- Dissect: Cancel Api Key Id
coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_api_key_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_api_key_id.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_api_key_id.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_api_key_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.cancel_api_key_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cancel Correlation Id

coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_correlation_id = {}

-- Size: Cancel Correlation Id
coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_correlation_id.size = 8

-- Parse: Cancel Correlation Id
coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_correlation_id.parse = TvbRange.le_int64

-- Display: Cancel Correlation Id
coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_correlation_id.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Cancel Correlation Id: No Value"
  end

  return "Cancel Correlation Id: "..value
end

-- Dissect: Cancel Correlation Id
coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_correlation_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_correlation_id.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_correlation_id.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_correlation_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.cancel_correlation_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cancel Order Reject Reason: reason

coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_order_reject_reason = {}

-- Size: Cancel Order Reject Reason
coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_order_reject_reason.size = 1

-- Parse: Cancel Order Reject Reason
coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_order_reject_reason.parse = TvbRange.int

-- Display: Cancel Order Reject Reason
coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_order_reject_reason.labels = {
  [0] = "Cancel Order Reject Reason: Error (0)",
  [1] = "Cancel Order Reject Reason: Unknown Order (1)",
  [2] = "Cancel Order Reject Reason: Client Permission Error (2)",
  [3] = "Cancel Order Reject Reason: Not Allowed By Market State (3)",
  [4] = "Cancel Order Reject Reason: Cancel Pending (4)",
  [5] = "Cancel Order Reject Reason: In Liquidation (5)",
  [6] = "Cancel Order Reject Reason: Invalid Instrument (6)",
  [7] = "Cancel Order Reject Reason: Time In Force (7)",
  [8] = "Cancel Order Reject Reason: Speed Bump Converted To Ioc (8)",
}

coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_order_reject_reason.display = function(value)
  return coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_order_reject_reason.labels[value] or "Cancel Order Reject Reason: Unknown("..value..")"
end

-- Dissect: Cancel Order Reject Reason
coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_order_reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_order_reject_reason.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_order_reject_reason.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_order_reject_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.cancel_order_reject_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cancel Reason

coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_reason = {}

-- Size: Cancel Reason
coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_reason.size = 1

-- Parse: Cancel Reason
coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_reason.parse = TvbRange.int

-- Display: Cancel Reason
coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_reason.display = function(value)
  if value == 0 then
    return "Cancel Reason: Unknown (0)"
  end
  if value == 1 then
    return "Cancel Reason: Self Match Prevention (1)"
  end
  if value == 2 then
    return "Cancel Reason: Time In Force (2)"
  end
  if value == 3 then
    return "Cancel Reason: Admin (3)"
  end
  if value == 4 then
    return "Cancel Reason: Mm Protection (4)"
  end
  if value == 5 then
    return "Cancel Reason: Liquidation (5)"
  end
  if value == 6 then
    return "Cancel Reason: Market State Transition (6)"
  end
  if value == 7 then
    return "Cancel Reason: Client Disconnect (7)"
  end
  if value == 8 then
    return "Cancel Reason: Reduce Only (8)"
  end
  if value == 9 then
    return "Cancel Reason: Delivered (9)"
  end
  if value == 10 then
    return "Cancel Reason: Settlement (10)"
  end
  if value == 11 then
    return "Cancel Reason: Book Deactivated (11)"
  end
  if value == 12 then
    return "Cancel Reason: By Request (12)"
  end
  if value == 13 then
    return "Cancel Reason: Risk Check Timed Out (13)"
  end
  if value == 14 then
    return "Cancel Reason: Mmp Group Deleted (14)"
  end
  if value == 15 then
    return "Cancel Reason: Portfolio Locked (15)"
  end
  if value == 16 then
    return "Cancel Reason: Post Only (16)"
  end
  if value == 17 then
    return "Cancel Reason: Qty Tick Size Rescale (17)"
  end
  if value == -128 then
    return "Cancel Reason: No Value"
  end

  return "Cancel Reason: Unknown("..value..")"
end

-- Dissect: Cancel Reason
coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_reason.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_reason.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_reason.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.cancel_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Client Id

coinbase_deribit_ordersapi_sbe_v1_5_25.client_id = {}

-- Size: Client Id
coinbase_deribit_ordersapi_sbe_v1_5_25.client_id.size = 16

-- Display: Client Id
coinbase_deribit_ordersapi_sbe_v1_5_25.client_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Client Id: No Value"
  end

  return "Client Id: "..value
end

-- Dissect: Client Id
coinbase_deribit_ordersapi_sbe_v1_5_25.client_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.client_id.size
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

  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.client_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.client_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Client Order Id

coinbase_deribit_ordersapi_sbe_v1_5_25.client_order_id = {}

-- Size: Client Order Id
coinbase_deribit_ordersapi_sbe_v1_5_25.client_order_id.size = 8

-- Parse: Client Order Id
coinbase_deribit_ordersapi_sbe_v1_5_25.client_order_id.parse = TvbRange.le_int64

-- Display: Client Order Id
coinbase_deribit_ordersapi_sbe_v1_5_25.client_order_id.display = function(value)
  return "Client Order Id: "..value
end

-- Dissect: Client Order Id
coinbase_deribit_ordersapi_sbe_v1_5_25.client_order_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.client_order_id.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.client_order_id.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.client_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.client_order_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Correlation Id

coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id = {}

-- Size: Correlation Id
coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.size = 8

-- Parse: Correlation Id
coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.parse = TvbRange.le_int64

-- Display: Correlation Id
coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.display = function(value)
  return "Correlation Id: "..value
end

-- Dissect: Correlation Id
coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.correlation_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Correlation Id Optional: correlationId

coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id_optional = {}

-- Size: Correlation Id Optional
coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id_optional.size = 8

-- Parse: Correlation Id Optional
coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id_optional.parse = TvbRange.le_int64

-- Display: Correlation Id Optional
coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id_optional.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Correlation Id Optional: No Value"
  end

  return "Correlation Id Optional: "..value
end

-- Dissect: Correlation Id Optional
coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id_optional.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id_optional.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id_optional.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.correlation_id_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Currency Pair Id

coinbase_deribit_ordersapi_sbe_v1_5_25.currency_pair_id = {}

-- Size: Currency Pair Id
coinbase_deribit_ordersapi_sbe_v1_5_25.currency_pair_id.size = 8

-- Parse: Currency Pair Id
coinbase_deribit_ordersapi_sbe_v1_5_25.currency_pair_id.parse = TvbRange.le_int64

-- Display: Currency Pair Id
coinbase_deribit_ordersapi_sbe_v1_5_25.currency_pair_id.display = function(value)
  return "Currency Pair Id: "..value
end

-- Dissect: Currency Pair Id
coinbase_deribit_ordersapi_sbe_v1_5_25.currency_pair_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.currency_pair_id.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.currency_pair_id.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.currency_pair_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.currency_pair_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Delta Level

coinbase_deribit_ordersapi_sbe_v1_5_25.delta_level = {}

-- Size: Delta Level
coinbase_deribit_ordersapi_sbe_v1_5_25.delta_level.size = 8

-- Parse: Delta Level
coinbase_deribit_ordersapi_sbe_v1_5_25.delta_level.parse = TvbRange.le_float

-- Display: Delta Level
coinbase_deribit_ordersapi_sbe_v1_5_25.delta_level.display = function(value)
  return "Delta Level: "..value
end

-- Dissect: Delta Level
coinbase_deribit_ordersapi_sbe_v1_5_25.delta_level.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.delta_level.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.delta_level.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.delta_level.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.delta_level, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Details Data

coinbase_deribit_ordersapi_sbe_v1_5_25.details_data = {}

-- Display: Details Data
coinbase_deribit_ordersapi_sbe_v1_5_25.details_data.display = function(value)
  return "Details Data: "..value
end

-- Dissect runtime sized field: Details Data
coinbase_deribit_ordersapi_sbe_v1_5_25.details_data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.details_data.display(value, packet, parent, size)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.details_data, range, value, display)

  return offset + size, value
end

-----------------------------------------------------------------------
-- Details Length

coinbase_deribit_ordersapi_sbe_v1_5_25.details_length = {}

-- Size: Details Length
coinbase_deribit_ordersapi_sbe_v1_5_25.details_length.size = 1

-- Parse: Details Length
coinbase_deribit_ordersapi_sbe_v1_5_25.details_length.parse = TvbRange.uint

-- Display: Details Length
coinbase_deribit_ordersapi_sbe_v1_5_25.details_length.display = function(value)
  return "Details Length: "..value
end

-- Dissect: Details Length
coinbase_deribit_ordersapi_sbe_v1_5_25.details_length.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.details_length.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.details_length.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.details_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.details_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exec Id

coinbase_deribit_ordersapi_sbe_v1_5_25.exec_id = {}

-- Size: Exec Id
coinbase_deribit_ordersapi_sbe_v1_5_25.exec_id.size = 8

-- Parse: Exec Id
coinbase_deribit_ordersapi_sbe_v1_5_25.exec_id.parse = TvbRange.le_int64

-- Display: Exec Id
coinbase_deribit_ordersapi_sbe_v1_5_25.exec_id.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Exec Id: No Value"
  end

  return "Exec Id: "..value
end

-- Dissect: Exec Id
coinbase_deribit_ordersapi_sbe_v1_5_25.exec_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.exec_id.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.exec_id.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.exec_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.exec_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exponent

coinbase_deribit_ordersapi_sbe_v1_5_25.exponent = {}

-- Size: Exponent
coinbase_deribit_ordersapi_sbe_v1_5_25.exponent.size = 1

-- Parse: Exponent
coinbase_deribit_ordersapi_sbe_v1_5_25.exponent.parse = TvbRange.int

-- Display: Exponent
coinbase_deribit_ordersapi_sbe_v1_5_25.exponent.display = function(value)
  return "Exponent: "..value
end

-- Dissect: Exponent
coinbase_deribit_ordersapi_sbe_v1_5_25.exponent.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.exponent.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.exponent.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.exponent.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.exponent, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fill Id: instrumentId

coinbase_deribit_ordersapi_sbe_v1_5_25.fill_id = {}

-- Size: Fill Id
coinbase_deribit_ordersapi_sbe_v1_5_25.fill_id.size = 8

-- Parse: Fill Id
coinbase_deribit_ordersapi_sbe_v1_5_25.fill_id.parse = TvbRange.le_int64

-- Display: Fill Id
coinbase_deribit_ordersapi_sbe_v1_5_25.fill_id.display = function(value)
  return "Fill Id: "..value
end

-- Dissect: Fill Id
coinbase_deribit_ordersapi_sbe_v1_5_25.fill_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.fill_id.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.fill_id.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.fill_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.fill_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fill Price

coinbase_deribit_ordersapi_sbe_v1_5_25.fill_price = {}

-- Size: Fill Price
coinbase_deribit_ordersapi_sbe_v1_5_25.fill_price.size = 8

-- Parse: Fill Price
coinbase_deribit_ordersapi_sbe_v1_5_25.fill_price.parse = TvbRange.le_int64

-- Display: Fill Price
coinbase_deribit_ordersapi_sbe_v1_5_25.fill_price.display = function(value)
  return "Fill Price: "..value
end

-- Translate: Fill Price
coinbase_deribit_ordersapi_sbe_v1_5_25.fill_price.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Fill Price
coinbase_deribit_ordersapi_sbe_v1_5_25.fill_price.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.fill_price.size
  local range = buffer(offset, length)
  local raw = coinbase_deribit_ordersapi_sbe_v1_5_25.fill_price.parse(range)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.fill_price.translate(raw)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.fill_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.fill_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- From Sequence Number

coinbase_deribit_ordersapi_sbe_v1_5_25.from_sequence_number = {}

-- Size: From Sequence Number
coinbase_deribit_ordersapi_sbe_v1_5_25.from_sequence_number.size = 8

-- Parse: From Sequence Number
coinbase_deribit_ordersapi_sbe_v1_5_25.from_sequence_number.parse = TvbRange.le_int64

-- Display: From Sequence Number
coinbase_deribit_ordersapi_sbe_v1_5_25.from_sequence_number.display = function(value)
  return "From Sequence Number: "..value
end

-- Dissect: From Sequence Number
coinbase_deribit_ordersapi_sbe_v1_5_25.from_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.from_sequence_number.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.from_sequence_number.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.from_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.from_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Frozen Until

coinbase_deribit_ordersapi_sbe_v1_5_25.frozen_until = {}

-- Size: Frozen Until
coinbase_deribit_ordersapi_sbe_v1_5_25.frozen_until.size = 8

-- Parse: Frozen Until
coinbase_deribit_ordersapi_sbe_v1_5_25.frozen_until.parse = TvbRange.le_int64

-- Dissect: Frozen Until
coinbase_deribit_ordersapi_sbe_v1_5_25.frozen_until.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.frozen_until.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.frozen_until.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.frozen_until
  if coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp_format == 3 then field = omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.frozen_until_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Frozen Until Time

coinbase_deribit_ordersapi_sbe_v1_5_25.frozen_until_time = {}

-- Size: Frozen Until Time
coinbase_deribit_ordersapi_sbe_v1_5_25.frozen_until_time.size = 8

-- Parse: Frozen Until Time
coinbase_deribit_ordersapi_sbe_v1_5_25.frozen_until_time.parse = TvbRange.le_int64

-- Dissect: Frozen Until Time
coinbase_deribit_ordersapi_sbe_v1_5_25.frozen_until_time.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.frozen_until_time.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.frozen_until_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.frozen_until_time
  if coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp_format == 3 then field = omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.frozen_until_time_utc end

  if value == Int64(0x00000000, 0x80000000) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Frozen Until Time: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Heartbeat Interval Seconds

coinbase_deribit_ordersapi_sbe_v1_5_25.heartbeat_interval_seconds = {}

-- Size: Heartbeat Interval Seconds
coinbase_deribit_ordersapi_sbe_v1_5_25.heartbeat_interval_seconds.size = 4

-- Parse: Heartbeat Interval Seconds
coinbase_deribit_ordersapi_sbe_v1_5_25.heartbeat_interval_seconds.parse = TvbRange.le_int

-- Display: Heartbeat Interval Seconds
coinbase_deribit_ordersapi_sbe_v1_5_25.heartbeat_interval_seconds.display = function(value)
  return "Heartbeat Interval Seconds: "..value
end

-- Dissect: Heartbeat Interval Seconds
coinbase_deribit_ordersapi_sbe_v1_5_25.heartbeat_interval_seconds.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.heartbeat_interval_seconds.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.heartbeat_interval_seconds.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.heartbeat_interval_seconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.heartbeat_interval_seconds, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instrument Id

coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id = {}

-- Size: Instrument Id
coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id.size = 8

-- Parse: Instrument Id
coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id.parse = TvbRange.le_int64

-- Display: Instrument Id
coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id.display = function(value)
  return "Instrument Id: "..value
end

-- Dissect: Instrument Id
coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.instrument_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instrument Id Optional: instrumentId

coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id_optional = {}

-- Size: Instrument Id Optional
coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id_optional.size = 8

-- Parse: Instrument Id Optional
coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id_optional.parse = TvbRange.le_int64

-- Display: Instrument Id Optional
coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id_optional.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Instrument Id Optional: No Value"
  end

  return "Instrument Id Optional: "..value
end

-- Dissect: Instrument Id Optional
coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id_optional.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id_optional.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id_optional.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.instrument_id_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Processed Seq No: Highest sequence number the sender has processed from the counterparty

coinbase_deribit_ordersapi_sbe_v1_5_25.last_processed_seq_no = {}

-- Size: Last Processed Seq No
coinbase_deribit_ordersapi_sbe_v1_5_25.last_processed_seq_no.size = 8

-- Parse: Last Processed Seq No
coinbase_deribit_ordersapi_sbe_v1_5_25.last_processed_seq_no.parse = TvbRange.le_int64

-- Display: Last Processed Seq No
coinbase_deribit_ordersapi_sbe_v1_5_25.last_processed_seq_no.display = function(value)
  return "Last Processed Seq No: "..value
end

-- Dissect: Last Processed Seq No
coinbase_deribit_ordersapi_sbe_v1_5_25.last_processed_seq_no.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.last_processed_seq_no.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.last_processed_seq_no.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.last_processed_seq_no.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.last_processed_seq_no, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Side

coinbase_deribit_ordersapi_sbe_v1_5_25.leg_side = {}

-- Size: Leg Side
coinbase_deribit_ordersapi_sbe_v1_5_25.leg_side.size = 1

-- Parse: Leg Side
coinbase_deribit_ordersapi_sbe_v1_5_25.leg_side.parse = TvbRange.int

-- Display: Leg Side
coinbase_deribit_ordersapi_sbe_v1_5_25.leg_side.labels = {
  [1] = "Leg Side: Buy (1)",
  [0] = "Leg Side: Both (0)",
  [-1] = "Leg Side: Sell (-1)",
}

coinbase_deribit_ordersapi_sbe_v1_5_25.leg_side.display = function(value)
  return coinbase_deribit_ordersapi_sbe_v1_5_25.leg_side.labels[value] or "Leg Side: Unknown("..value..")"
end

-- Dissect: Leg Side
coinbase_deribit_ordersapi_sbe_v1_5_25.leg_side.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.leg_side.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.leg_side.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.leg_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.leg_side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Liquidation Notifications

coinbase_deribit_ordersapi_sbe_v1_5_25.liquidation_notifications = {}

-- Size: Liquidation Notifications
coinbase_deribit_ordersapi_sbe_v1_5_25.liquidation_notifications.size = 1

-- Parse: Liquidation Notifications
coinbase_deribit_ordersapi_sbe_v1_5_25.liquidation_notifications.parse = TvbRange.int

-- Display: Liquidation Notifications
coinbase_deribit_ordersapi_sbe_v1_5_25.liquidation_notifications.labels = {
  [0] = "Liquidation Notifications: False (0)",
  [1] = "Liquidation Notifications: True (1)",
}

coinbase_deribit_ordersapi_sbe_v1_5_25.liquidation_notifications.display = function(value)
  return coinbase_deribit_ordersapi_sbe_v1_5_25.liquidation_notifications.labels[value] or "Liquidation Notifications: Unknown("..value..")"
end

-- Dissect: Liquidation Notifications
coinbase_deribit_ordersapi_sbe_v1_5_25.liquidation_notifications.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.liquidation_notifications.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.liquidation_notifications.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.liquidation_notifications.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.liquidation_notifications, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mantissa

coinbase_deribit_ordersapi_sbe_v1_5_25.mantissa = {}

-- Size: Mantissa
coinbase_deribit_ordersapi_sbe_v1_5_25.mantissa.size = 8

-- Parse: Mantissa
coinbase_deribit_ordersapi_sbe_v1_5_25.mantissa.parse = TvbRange.le_int64

-- Display: Mantissa
coinbase_deribit_ordersapi_sbe_v1_5_25.mantissa.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Mantissa: No Value"
  end

  return "Mantissa: "..value
end

-- Dissect: Mantissa
coinbase_deribit_ordersapi_sbe_v1_5_25.mantissa.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.mantissa.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.mantissa.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.mantissa.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mantissa, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mantissa Optional: mantissa

coinbase_deribit_ordersapi_sbe_v1_5_25.mantissa_optional = {}

-- Size: Mantissa Optional
coinbase_deribit_ordersapi_sbe_v1_5_25.mantissa_optional.size = 8

-- Parse: Mantissa Optional
coinbase_deribit_ordersapi_sbe_v1_5_25.mantissa_optional.parse = TvbRange.le_int64

-- Display: Mantissa Optional
coinbase_deribit_ordersapi_sbe_v1_5_25.mantissa_optional.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Mantissa Optional: No Value"
  end

  return "Mantissa Optional: "..value
end

-- Dissect: Mantissa Optional
coinbase_deribit_ordersapi_sbe_v1_5_25.mantissa_optional.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.mantissa_optional.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.mantissa_optional.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.mantissa_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mantissa_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mass Cancel Reject Reason: reason

coinbase_deribit_ordersapi_sbe_v1_5_25.mass_cancel_reject_reason = {}

-- Size: Mass Cancel Reject Reason
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_cancel_reject_reason.size = 1

-- Parse: Mass Cancel Reject Reason
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_cancel_reject_reason.parse = TvbRange.int

-- Display: Mass Cancel Reject Reason
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_cancel_reject_reason.labels = {
  [0] = "Mass Cancel Reject Reason: Error (0)",
  [1] = "Mass Cancel Reject Reason: Invalid Mmp Group (1)",
  [2] = "Mass Cancel Reject Reason: Client Permission Error (2)",
  [3] = "Mass Cancel Reject Reason: Not Allowed By Market State (3)",
}

coinbase_deribit_ordersapi_sbe_v1_5_25.mass_cancel_reject_reason.display = function(value)
  return coinbase_deribit_ordersapi_sbe_v1_5_25.mass_cancel_reject_reason.labels[value] or "Mass Cancel Reject Reason: Unknown("..value..")"
end

-- Dissect: Mass Cancel Reject Reason
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_cancel_reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_cancel_reject_reason.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_cancel_reject_reason.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_cancel_reject_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_cancel_reject_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mass Quote Reject Reason: reason

coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_reject_reason = {}

-- Size: Mass Quote Reject Reason
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_reject_reason.size = 1

-- Parse: Mass Quote Reject Reason
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_reject_reason.parse = TvbRange.int

-- Display: Mass Quote Reject Reason
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_reject_reason.labels = {
  [0] = "Mass Quote Reject Reason: System Error (0)",
  [1] = "Mass Quote Reject Reason: Invalid Mmp Group (1)",
  [2] = "Mass Quote Reject Reason: Mmp Group Disabled (2)",
  [3] = "Mass Quote Reject Reason: Mmp Group Frozen (3)",
  [4] = "Mass Quote Reject Reason: Too Many Quotes (4)",
  [5] = "Mass Quote Reject Reason: Invalid Instrument (5)",
  [6] = "Mass Quote Reject Reason: Rate Limit (6)",
  [7] = "Mass Quote Reject Reason: Portfolio Locked (7)",
  [8] = "Mass Quote Reject Reason: Duplicate Instrument (8)",
  [9] = "Mass Quote Reject Reason: Mmp Min Freeze Time Not Elapsed (9)",
  [10] = "Mass Quote Reject Reason: Portfolio Instrument Not Allowed (10)",
}

coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_reject_reason.display = function(value)
  return coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_reject_reason.labels[value] or "Mass Quote Reject Reason: Unknown("..value..")"
end

-- Dissect: Mass Quote Reject Reason
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_reject_reason.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_reject_reason.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_reject_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_reject_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Match Id

coinbase_deribit_ordersapi_sbe_v1_5_25.match_id = {}

-- Size: Match Id
coinbase_deribit_ordersapi_sbe_v1_5_25.match_id.size = 8

-- Parse: Match Id
coinbase_deribit_ordersapi_sbe_v1_5_25.match_id.parse = TvbRange.le_int64

-- Display: Match Id
coinbase_deribit_ordersapi_sbe_v1_5_25.match_id.display = function(value)
  return "Match Id: "..value
end

-- Dissect: Match Id
coinbase_deribit_ordersapi_sbe_v1_5_25.match_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.match_id.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.match_id.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.match_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.match_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Length: Total message length in bytes including this header

coinbase_deribit_ordersapi_sbe_v1_5_25.message_length = {}

-- Size: Message Length
coinbase_deribit_ordersapi_sbe_v1_5_25.message_length.size = 2

-- Parse: Message Length
coinbase_deribit_ordersapi_sbe_v1_5_25.message_length.parse = TvbRange.le_uint

-- Display: Message Length
coinbase_deribit_ordersapi_sbe_v1_5_25.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
coinbase_deribit_ordersapi_sbe_v1_5_25.message_length.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.message_length.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.message_length.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.message_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mmp Group Id

coinbase_deribit_ordersapi_sbe_v1_5_25.mmp_group_id = {}

-- Size: Mmp Group Id
coinbase_deribit_ordersapi_sbe_v1_5_25.mmp_group_id.size = 8

-- Parse: Mmp Group Id
coinbase_deribit_ordersapi_sbe_v1_5_25.mmp_group_id.parse = TvbRange.le_int64

-- Display: Mmp Group Id
coinbase_deribit_ordersapi_sbe_v1_5_25.mmp_group_id.display = function(value)
  return "Mmp Group Id: "..value
end

-- Dissect: Mmp Group Id
coinbase_deribit_ordersapi_sbe_v1_5_25.mmp_group_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.mmp_group_id.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.mmp_group_id.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.mmp_group_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mmp_group_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mmp Status Reject Reason: reason

coinbase_deribit_ordersapi_sbe_v1_5_25.mmp_status_reject_reason = {}

-- Size: Mmp Status Reject Reason
coinbase_deribit_ordersapi_sbe_v1_5_25.mmp_status_reject_reason.size = 1

-- Parse: Mmp Status Reject Reason
coinbase_deribit_ordersapi_sbe_v1_5_25.mmp_status_reject_reason.parse = TvbRange.int

-- Display: Mmp Status Reject Reason
coinbase_deribit_ordersapi_sbe_v1_5_25.mmp_status_reject_reason.labels = {
  [0] = "Mmp Status Reject Reason: System Error (0)",
  [1] = "Mmp Status Reject Reason: Invalid Mmp Group (1)",
}

coinbase_deribit_ordersapi_sbe_v1_5_25.mmp_status_reject_reason.display = function(value)
  return coinbase_deribit_ordersapi_sbe_v1_5_25.mmp_status_reject_reason.labels[value] or "Mmp Status Reject Reason: Unknown("..value..")"
end

-- Dissect: Mmp Status Reject Reason
coinbase_deribit_ordersapi_sbe_v1_5_25.mmp_status_reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.mmp_status_reject_reason.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.mmp_status_reject_reason.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.mmp_status_reject_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mmp_status_reject_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- New Sequence Number

coinbase_deribit_ordersapi_sbe_v1_5_25.new_sequence_number = {}

-- Size: New Sequence Number
coinbase_deribit_ordersapi_sbe_v1_5_25.new_sequence_number.size = 8

-- Parse: New Sequence Number
coinbase_deribit_ordersapi_sbe_v1_5_25.new_sequence_number.parse = TvbRange.le_int64

-- Display: New Sequence Number
coinbase_deribit_ordersapi_sbe_v1_5_25.new_sequence_number.display = function(value)
  return "New Sequence Number: "..value
end

-- Dissect: New Sequence Number
coinbase_deribit_ordersapi_sbe_v1_5_25.new_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.new_sequence_number.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.new_sequence_number.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.new_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.new_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Num In Group

coinbase_deribit_ordersapi_sbe_v1_5_25.num_in_group = {}

-- Size: Num In Group
coinbase_deribit_ordersapi_sbe_v1_5_25.num_in_group.size = 2

-- Parse: Num In Group
coinbase_deribit_ordersapi_sbe_v1_5_25.num_in_group.parse = TvbRange.le_uint

-- Display: Num In Group
coinbase_deribit_ordersapi_sbe_v1_5_25.num_in_group.display = function(value)
  return "Num In Group: "..value
end

-- Dissect: Num In Group
coinbase_deribit_ordersapi_sbe_v1_5_25.num_in_group.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.num_in_group.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.num_in_group.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.num_in_group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.num_in_group, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Id

coinbase_deribit_ordersapi_sbe_v1_5_25.order_id = {}

-- Size: Order Id
coinbase_deribit_ordersapi_sbe_v1_5_25.order_id.size = 8

-- Parse: Order Id
coinbase_deribit_ordersapi_sbe_v1_5_25.order_id.parse = TvbRange.le_int64

-- Display: Order Id
coinbase_deribit_ordersapi_sbe_v1_5_25.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
coinbase_deribit_ordersapi_sbe_v1_5_25.order_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.order_id.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.order_id.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.order_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Id Optional: orderId

coinbase_deribit_ordersapi_sbe_v1_5_25.order_id_optional = {}

-- Size: Order Id Optional
coinbase_deribit_ordersapi_sbe_v1_5_25.order_id_optional.size = 8

-- Parse: Order Id Optional
coinbase_deribit_ordersapi_sbe_v1_5_25.order_id_optional.parse = TvbRange.le_int64

-- Display: Order Id Optional
coinbase_deribit_ordersapi_sbe_v1_5_25.order_id_optional.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Order Id Optional: No Value"
  end

  return "Order Id Optional: "..value
end

-- Dissect: Order Id Optional
coinbase_deribit_ordersapi_sbe_v1_5_25.order_id_optional.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.order_id_optional.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.order_id_optional.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.order_id_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.order_id_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Reject Reason: reason

coinbase_deribit_ordersapi_sbe_v1_5_25.order_reject_reason = {}

-- Size: Order Reject Reason
coinbase_deribit_ordersapi_sbe_v1_5_25.order_reject_reason.size = 1

-- Parse: Order Reject Reason
coinbase_deribit_ordersapi_sbe_v1_5_25.order_reject_reason.parse = TvbRange.int

-- Display: Order Reject Reason
coinbase_deribit_ordersapi_sbe_v1_5_25.order_reject_reason.labels = {
  [0] = "Order Reject Reason: System Error (0)",
  [1] = "Order Reject Reason: Invalid Instrument (1)",
  [2] = "Order Reject Reason: Invalid Field (2)",
  [3] = "Order Reject Reason: Insufficient Margin (3)",
  [4] = "Order Reject Reason: Duplicate Client Order Id (4)",
  [5] = "Order Reject Reason: Invalid Quantity (5)",
  [6] = "Order Reject Reason: Invalid Price (6)",
  [7] = "Order Reject Reason: Not Allowed By Market State (7)",
  [8] = "Order Reject Reason: Post Only (8)",
  [9] = "Order Reject Reason: Too Many Open Orders (9)",
  [10] = "Order Reject Reason: Permission Error (10)",
  [11] = "Order Reject Reason: Portfolio Not Found (11)",
  [12] = "Order Reject Reason: Order Not Found (12)",
  [13] = "Order Reject Reason: Mmp Not Configured (13)",
  [14] = "Order Reject Reason: Mmp Max Quote Qty Exceeded (14)",
  [15] = "Order Reject Reason: Mmp Group Frozen (15)",
  [16] = "Order Reject Reason: Invalid Margin Mode (16)",
  [17] = "Order Reject Reason: In Liquidation (17)",
  [18] = "Order Reject Reason: Risk Check Timed Out (18)",
  [19] = "Order Reject Reason: Too Many Pending Replaces (19)",
  [20] = "Order Reject Reason: Iceberg Not Allowed (20)",
  [21] = "Order Reject Reason: Invalid Allocations (21)",
  [22] = "Order Reject Reason: Price Too High (22)",
  [23] = "Order Reject Reason: Price Too Low (23)",
  [24] = "Order Reject Reason: Price Band Unavailable (24)",
  [25] = "Order Reject Reason: Rate Limit (25)",
  [26] = "Order Reject Reason: Portfolio Locked (26)",
  [27] = "Order Reject Reason: Position Limit Exceeded (27)",
  [28] = "Order Reject Reason: Order Size Limit Exceeded (28)",
  [29] = "Order Reject Reason: Member Speed Bump Limit Exceeded (29)",
  [30] = "Order Reject Reason: Mmp Min Freeze Time Not Elapsed (30)",
  [31] = "Order Reject Reason: Cancel Only (31)",
  [32] = "Order Reject Reason: Portfolio Instrument Not Allowed (32)",
  [33] = "Order Reject Reason: Mmp Required (33)",
  [34] = "Order Reject Reason: Speed Bumped (34)",
}

coinbase_deribit_ordersapi_sbe_v1_5_25.order_reject_reason.display = function(value)
  return coinbase_deribit_ordersapi_sbe_v1_5_25.order_reject_reason.labels[value] or "Order Reject Reason: Unknown("..value..")"
end

-- Dissect: Order Reject Reason
coinbase_deribit_ordersapi_sbe_v1_5_25.order_reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.order_reject_reason.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.order_reject_reason.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.order_reject_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.order_reject_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Padding: Tcp sbe alignment padding

coinbase_deribit_ordersapi_sbe_v1_5_25.padding = {}

-- Display: Padding
coinbase_deribit_ordersapi_sbe_v1_5_25.padding.display = function(value)
  return "Padding: "..value
end

-- Dissect runtime sized field: Padding
coinbase_deribit_ordersapi_sbe_v1_5_25.padding.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:bytes():tohex(false, " ")
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.padding.display(value, packet, parent, size)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.padding, range, range:raw(), display)

  return offset + size, value
end

-----------------------------------------------------------------------
-- Padding 3

coinbase_deribit_ordersapi_sbe_v1_5_25.padding_3 = {}

-- Size: Padding 3
coinbase_deribit_ordersapi_sbe_v1_5_25.padding_3.size = 3

-- Parse: Padding 3
coinbase_deribit_ordersapi_sbe_v1_5_25.padding_3.parse = TvbRange.bytes

-- Display: Padding 3
coinbase_deribit_ordersapi_sbe_v1_5_25.padding_3.display = function(value)
  return "Padding 3: "..value
end

-- Dissect: Padding 3
coinbase_deribit_ordersapi_sbe_v1_5_25.padding_3.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.padding_3.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.padding_3.parse(range):tohex(false, " ")
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.padding_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.padding_3, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Position Move Reason: reason

coinbase_deribit_ordersapi_sbe_v1_5_25.position_move_reason = {}

-- Size: Position Move Reason
coinbase_deribit_ordersapi_sbe_v1_5_25.position_move_reason.size = 1

-- Parse: Position Move Reason
coinbase_deribit_ordersapi_sbe_v1_5_25.position_move_reason.parse = TvbRange.int

-- Display: Position Move Reason
coinbase_deribit_ordersapi_sbe_v1_5_25.position_move_reason.labels = {
  [1] = "Position Move Reason: Lsp (1)",
  [2] = "Position Move Reason: Adl (2)",
}

coinbase_deribit_ordersapi_sbe_v1_5_25.position_move_reason.display = function(value)
  return coinbase_deribit_ordersapi_sbe_v1_5_25.position_move_reason.labels[value] or "Position Move Reason: Unknown("..value..")"
end

-- Dissect: Position Move Reason
coinbase_deribit_ordersapi_sbe_v1_5_25.position_move_reason.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.position_move_reason.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.position_move_reason.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.position_move_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.position_move_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price

coinbase_deribit_ordersapi_sbe_v1_5_25.price = {}

-- Size: Price
coinbase_deribit_ordersapi_sbe_v1_5_25.price.size = 8

-- Parse: Price
coinbase_deribit_ordersapi_sbe_v1_5_25.price.parse = TvbRange.le_int64

-- Display: Price
coinbase_deribit_ordersapi_sbe_v1_5_25.price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Price: No Value"
  end

  return "Price: "..value
end

-- Translate: Price
coinbase_deribit_ordersapi_sbe_v1_5_25.price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Price
coinbase_deribit_ordersapi_sbe_v1_5_25.price.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.price.size
  local range = buffer(offset, length)
  local raw = coinbase_deribit_ordersapi_sbe_v1_5_25.price.parse(range)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.price.translate(raw)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Product Type

coinbase_deribit_ordersapi_sbe_v1_5_25.product_type = {}

-- Size: Product Type
coinbase_deribit_ordersapi_sbe_v1_5_25.product_type.size = 1

-- Parse: Product Type
coinbase_deribit_ordersapi_sbe_v1_5_25.product_type.parse = TvbRange.int

-- Display: Product Type
coinbase_deribit_ordersapi_sbe_v1_5_25.product_type.labels = {
  [0] = "Product Type: All (0)",
  [1] = "Product Type: Options (1)",
  [2] = "Product Type: Futures (2)",
  [3] = "Product Type: Combo Futures (3)",
  [4] = "Product Type: Combo Options (4)",
  [5] = "Product Type: Spot (5)",
}

coinbase_deribit_ordersapi_sbe_v1_5_25.product_type.display = function(value)
  return coinbase_deribit_ordersapi_sbe_v1_5_25.product_type.labels[value] or "Product Type: Unknown("..value..")"
end

-- Dissect: Product Type
coinbase_deribit_ordersapi_sbe_v1_5_25.product_type.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.product_type.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.product_type.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.product_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.product_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Protocol Id: Coinbase Deribit protocol identifier

coinbase_deribit_ordersapi_sbe_v1_5_25.protocol_id = {}

-- Size: Protocol Id
coinbase_deribit_ordersapi_sbe_v1_5_25.protocol_id.size = 1

-- Parse: Protocol Id
coinbase_deribit_ordersapi_sbe_v1_5_25.protocol_id.parse = TvbRange.uint

-- Display: Protocol Id
coinbase_deribit_ordersapi_sbe_v1_5_25.protocol_id.display = function(value)
  if value == 219 then
    return "Protocol Id: Deribit Starbase (219)"
  end

  return "Protocol Id: Unknown("..value..")"
end

-- Dissect: Protocol Id
coinbase_deribit_ordersapi_sbe_v1_5_25.protocol_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.protocol_id.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.protocol_id.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.protocol_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.protocol_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quantity Level

coinbase_deribit_ordersapi_sbe_v1_5_25.quantity_level = {}

-- Size: Quantity Level
coinbase_deribit_ordersapi_sbe_v1_5_25.quantity_level.size = 8

-- Parse: Quantity Level
coinbase_deribit_ordersapi_sbe_v1_5_25.quantity_level.parse = TvbRange.le_float

-- Display: Quantity Level
coinbase_deribit_ordersapi_sbe_v1_5_25.quantity_level.display = function(value)
  return "Quantity Level: "..value
end

-- Dissect: Quantity Level
coinbase_deribit_ordersapi_sbe_v1_5_25.quantity_level.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.quantity_level.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.quantity_level.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.quantity_level.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.quantity_level, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quote Id

coinbase_deribit_ordersapi_sbe_v1_5_25.quote_id = {}

-- Size: Quote Id
coinbase_deribit_ordersapi_sbe_v1_5_25.quote_id.size = 8

-- Parse: Quote Id
coinbase_deribit_ordersapi_sbe_v1_5_25.quote_id.parse = TvbRange.le_int64

-- Display: Quote Id
coinbase_deribit_ordersapi_sbe_v1_5_25.quote_id.display = function(value)
  return "Quote Id: "..value
end

-- Dissect: Quote Id
coinbase_deribit_ordersapi_sbe_v1_5_25.quote_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.quote_id.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.quote_id.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.quote_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.quote_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reason Data

coinbase_deribit_ordersapi_sbe_v1_5_25.reason_data = {}

-- Display: Reason Data
coinbase_deribit_ordersapi_sbe_v1_5_25.reason_data.display = function(value)
  return "Reason Data: "..value
end

-- Dissect runtime sized field: Reason Data
coinbase_deribit_ordersapi_sbe_v1_5_25.reason_data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.reason_data.display(value, packet, parent, size)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.reason_data, range, value, display)

  return offset + size, value
end

-----------------------------------------------------------------------
-- Reason Length

coinbase_deribit_ordersapi_sbe_v1_5_25.reason_length = {}

-- Size: Reason Length
coinbase_deribit_ordersapi_sbe_v1_5_25.reason_length.size = 1

-- Parse: Reason Length
coinbase_deribit_ordersapi_sbe_v1_5_25.reason_length.parse = TvbRange.uint

-- Display: Reason Length
coinbase_deribit_ordersapi_sbe_v1_5_25.reason_length.display = function(value)
  return "Reason Length: "..value
end

-- Dissect: Reason Length
coinbase_deribit_ordersapi_sbe_v1_5_25.reason_length.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.reason_length.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.reason_length.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.reason_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.reason_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Receive Time

coinbase_deribit_ordersapi_sbe_v1_5_25.receive_time = {}

-- Size: Receive Time
coinbase_deribit_ordersapi_sbe_v1_5_25.receive_time.size = 8

-- Parse: Receive Time
coinbase_deribit_ordersapi_sbe_v1_5_25.receive_time.parse = TvbRange.le_int64

-- Dissect: Receive Time
coinbase_deribit_ordersapi_sbe_v1_5_25.receive_time.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.receive_time.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.receive_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.receive_time
  if coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp_format == 3 then field = omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.receive_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ref Sequence Number

coinbase_deribit_ordersapi_sbe_v1_5_25.ref_sequence_number = {}

-- Size: Ref Sequence Number
coinbase_deribit_ordersapi_sbe_v1_5_25.ref_sequence_number.size = 8

-- Parse: Ref Sequence Number
coinbase_deribit_ordersapi_sbe_v1_5_25.ref_sequence_number.parse = TvbRange.le_int64

-- Display: Ref Sequence Number
coinbase_deribit_ordersapi_sbe_v1_5_25.ref_sequence_number.display = function(value)
  return "Ref Sequence Number: "..value
end

-- Dissect: Ref Sequence Number
coinbase_deribit_ordersapi_sbe_v1_5_25.ref_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.ref_sequence_number.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.ref_sequence_number.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.ref_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.ref_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reject Reason: reason

coinbase_deribit_ordersapi_sbe_v1_5_25.reject_reason = {}

-- Size: Reject Reason
coinbase_deribit_ordersapi_sbe_v1_5_25.reject_reason.size = 1

-- Parse: Reject Reason
coinbase_deribit_ordersapi_sbe_v1_5_25.reject_reason.parse = TvbRange.int

-- Display: Reject Reason
coinbase_deribit_ordersapi_sbe_v1_5_25.reject_reason.labels = {
  [1] = "Reject Reason: Invalid Schema Id (1)",
  [2] = "Reject Reason: Invalid Template Id (2)",
  [3] = "Reject Reason: Invalid Block Length (3)",
  [4] = "Reject Reason: Invalid Field Value (4)",
  [5] = "Reject Reason: Message Disabled (5)",
  [6] = "Reject Reason: Gateway Not Active (6)",
  [7] = "Reject Reason: Message Not Permitted (7)",
}

coinbase_deribit_ordersapi_sbe_v1_5_25.reject_reason.display = function(value)
  return coinbase_deribit_ordersapi_sbe_v1_5_25.reject_reason.labels[value] or "Reject Reason: Unknown("..value..")"
end

-- Dissect: Reject Reason
coinbase_deribit_ordersapi_sbe_v1_5_25.reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.reject_reason.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.reject_reason.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.reject_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.reject_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reset Seq Num

coinbase_deribit_ordersapi_sbe_v1_5_25.reset_seq_num = {}

-- Size: Reset Seq Num
coinbase_deribit_ordersapi_sbe_v1_5_25.reset_seq_num.size = 1

-- Parse: Reset Seq Num
coinbase_deribit_ordersapi_sbe_v1_5_25.reset_seq_num.parse = TvbRange.int

-- Display: Reset Seq Num
coinbase_deribit_ordersapi_sbe_v1_5_25.reset_seq_num.labels = {
  [0] = "Reset Seq Num: False (0)",
  [1] = "Reset Seq Num: True (1)",
}

coinbase_deribit_ordersapi_sbe_v1_5_25.reset_seq_num.display = function(value)
  return coinbase_deribit_ordersapi_sbe_v1_5_25.reset_seq_num.labels[value] or "Reset Seq Num: Unknown("..value..")"
end

-- Dissect: Reset Seq Num
coinbase_deribit_ordersapi_sbe_v1_5_25.reset_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.reset_seq_num.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.reset_seq_num.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.reset_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.reset_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Role

coinbase_deribit_ordersapi_sbe_v1_5_25.role = {}

-- Size: Role
coinbase_deribit_ordersapi_sbe_v1_5_25.role.size = 1

-- Parse: Role
coinbase_deribit_ordersapi_sbe_v1_5_25.role.parse = TvbRange.int

-- Display: Role
coinbase_deribit_ordersapi_sbe_v1_5_25.role.labels = {
  [1] = "Role: Taker (1)",
  [2] = "Role: Maker (2)",
}

coinbase_deribit_ordersapi_sbe_v1_5_25.role.display = function(value)
  return coinbase_deribit_ordersapi_sbe_v1_5_25.role.labels[value] or "Role: Unknown("..value..")"
end

-- Dissect: Role
coinbase_deribit_ordersapi_sbe_v1_5_25.role.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.role.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.role.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.role.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.role, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Schema Version

coinbase_deribit_ordersapi_sbe_v1_5_25.schema_version = {}

-- Size: Schema Version
coinbase_deribit_ordersapi_sbe_v1_5_25.schema_version.size = 2

-- Parse: Schema Version
coinbase_deribit_ordersapi_sbe_v1_5_25.schema_version.parse = TvbRange.le_uint

-- Display: Schema Version
coinbase_deribit_ordersapi_sbe_v1_5_25.schema_version.display = function(value)
  return "Schema Version: "..value
end

-- Dissect: Schema Version
coinbase_deribit_ordersapi_sbe_v1_5_25.schema_version.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.schema_version.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.schema_version.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.schema_version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.schema_version, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Secret

coinbase_deribit_ordersapi_sbe_v1_5_25.secret = {}

-- Size: Secret
coinbase_deribit_ordersapi_sbe_v1_5_25.secret.size = 48

-- Display: Secret
coinbase_deribit_ordersapi_sbe_v1_5_25.secret.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Secret: No Value"
  end

  return "Secret: "..value
end

-- Dissect: Secret
coinbase_deribit_ordersapi_sbe_v1_5_25.secret.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.secret.size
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

  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.secret.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.secret, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Self Match Prevention Id

coinbase_deribit_ordersapi_sbe_v1_5_25.self_match_prevention_id = {}

-- Size: Self Match Prevention Id
coinbase_deribit_ordersapi_sbe_v1_5_25.self_match_prevention_id.size = 8

-- Parse: Self Match Prevention Id
coinbase_deribit_ordersapi_sbe_v1_5_25.self_match_prevention_id.parse = TvbRange.le_int64

-- Display: Self Match Prevention Id
coinbase_deribit_ordersapi_sbe_v1_5_25.self_match_prevention_id.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Self Match Prevention Id: No Value"
  end

  return "Self Match Prevention Id: "..value
end

-- Dissect: Self Match Prevention Id
coinbase_deribit_ordersapi_sbe_v1_5_25.self_match_prevention_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.self_match_prevention_id.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.self_match_prevention_id.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.self_match_prevention_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.self_match_prevention_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Self Trading Mode

coinbase_deribit_ordersapi_sbe_v1_5_25.self_trading_mode = {}

-- Size: Self Trading Mode
coinbase_deribit_ordersapi_sbe_v1_5_25.self_trading_mode.size = 1

-- Parse: Self Trading Mode
coinbase_deribit_ordersapi_sbe_v1_5_25.self_trading_mode.parse = TvbRange.int

-- Display: Self Trading Mode
coinbase_deribit_ordersapi_sbe_v1_5_25.self_trading_mode.labels = {
  [0] = "Self Trading Mode: Cancel Taker (0)",
  [1] = "Self Trading Mode: Cancel Maker (1)",
}

coinbase_deribit_ordersapi_sbe_v1_5_25.self_trading_mode.display = function(value)
  return coinbase_deribit_ordersapi_sbe_v1_5_25.self_trading_mode.labels[value] or "Self Trading Mode: Unknown("..value..")"
end

-- Dissect: Self Trading Mode
coinbase_deribit_ordersapi_sbe_v1_5_25.self_trading_mode.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.self_trading_mode.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.self_trading_mode.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.self_trading_mode.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.self_trading_mode, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Send Time Ns: UTC timestamp of when the message was sent from the gateway, nanoseconds since Unix
-- epoch (January 1st, 1970, 00:00:00 GMT)

coinbase_deribit_ordersapi_sbe_v1_5_25.send_time_ns = {}

-- Size: Send Time Ns
coinbase_deribit_ordersapi_sbe_v1_5_25.send_time_ns.size = 8

-- Parse: Send Time Ns
coinbase_deribit_ordersapi_sbe_v1_5_25.send_time_ns.parse = TvbRange.le_int64

-- Dissect: Send Time Ns
coinbase_deribit_ordersapi_sbe_v1_5_25.send_time_ns.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.send_time_ns.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.send_time_ns.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.send_time_ns
  if coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp_format == 3 then field = omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.send_time_ns_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sequence Number: Outbound sequence number per session

coinbase_deribit_ordersapi_sbe_v1_5_25.sequence_number = {}

-- Size: Sequence Number
coinbase_deribit_ordersapi_sbe_v1_5_25.sequence_number.size = 8

-- Parse: Sequence Number
coinbase_deribit_ordersapi_sbe_v1_5_25.sequence_number.parse = TvbRange.le_int64

-- Display: Sequence Number
coinbase_deribit_ordersapi_sbe_v1_5_25.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
coinbase_deribit_ordersapi_sbe_v1_5_25.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.sequence_number.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.sequence_number.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Session Cancel On Disconnect

coinbase_deribit_ordersapi_sbe_v1_5_25.session_cancel_on_disconnect = {}

-- Size: Session Cancel On Disconnect
coinbase_deribit_ordersapi_sbe_v1_5_25.session_cancel_on_disconnect.size = 1

-- Parse: Session Cancel On Disconnect
coinbase_deribit_ordersapi_sbe_v1_5_25.session_cancel_on_disconnect.parse = TvbRange.int

-- Display: Session Cancel On Disconnect
coinbase_deribit_ordersapi_sbe_v1_5_25.session_cancel_on_disconnect.labels = {
  [0] = "Session Cancel On Disconnect: False (0)",
  [1] = "Session Cancel On Disconnect: True (1)",
}

coinbase_deribit_ordersapi_sbe_v1_5_25.session_cancel_on_disconnect.display = function(value)
  return coinbase_deribit_ordersapi_sbe_v1_5_25.session_cancel_on_disconnect.labels[value] or "Session Cancel On Disconnect: Unknown("..value..")"
end

-- Dissect: Session Cancel On Disconnect
coinbase_deribit_ordersapi_sbe_v1_5_25.session_cancel_on_disconnect.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.session_cancel_on_disconnect.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.session_cancel_on_disconnect.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.session_cancel_on_disconnect.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.session_cancel_on_disconnect, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Side

coinbase_deribit_ordersapi_sbe_v1_5_25.side = {}

-- Size: Side
coinbase_deribit_ordersapi_sbe_v1_5_25.side.size = 1

-- Parse: Side
coinbase_deribit_ordersapi_sbe_v1_5_25.side.parse = TvbRange.int

-- Display: Side
coinbase_deribit_ordersapi_sbe_v1_5_25.side.labels = {
  [1] = "Side: Buy (1)",
  [0] = "Side: Both (0)",
  [-1] = "Side: Sell (-1)",
}

coinbase_deribit_ordersapi_sbe_v1_5_25.side.display = function(value)
  return coinbase_deribit_ordersapi_sbe_v1_5_25.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
coinbase_deribit_ordersapi_sbe_v1_5_25.side.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.side.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.side.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Status

coinbase_deribit_ordersapi_sbe_v1_5_25.status = {}

-- Size: Status
coinbase_deribit_ordersapi_sbe_v1_5_25.status.size = 1

-- Parse: Status
coinbase_deribit_ordersapi_sbe_v1_5_25.status.parse = TvbRange.int

-- Display: Status
coinbase_deribit_ordersapi_sbe_v1_5_25.status.labels = {
  [1] = "Status: Active (1)",
  [2] = "Status: Filled (2)",
  [3] = "Status: Canceled (3)",
  [4] = "Status: Queued (4)",
}

coinbase_deribit_ordersapi_sbe_v1_5_25.status.display = function(value)
  return coinbase_deribit_ordersapi_sbe_v1_5_25.status.labels[value] or "Status: Unknown("..value..")"
end

-- Dissect: Status
coinbase_deribit_ordersapi_sbe_v1_5_25.status.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.status.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.status.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Template Id: Identifier of the message type

coinbase_deribit_ordersapi_sbe_v1_5_25.template_id = {}

-- Size: Template Id
coinbase_deribit_ordersapi_sbe_v1_5_25.template_id.size = 2

-- Parse: Template Id
coinbase_deribit_ordersapi_sbe_v1_5_25.template_id.parse = TvbRange.le_uint

-- Display: Template Id
coinbase_deribit_ordersapi_sbe_v1_5_25.template_id.labels = {
  [1] = "Template Id: Logon Message (1)",
  [2] = "Template Id: Logon Conf Message (2)",
  [4] = "Template Id: Logout Message (4)",
  [5] = "Template Id: Logged Out Message (5)",
  [10] = "Template Id: Heartbeat Message (10)",
  [11] = "Template Id: Test Request Message (11)",
  [20] = "Template Id: Resend Request Message (20)",
  [21] = "Template Id: Gap Fill Message (21)",
  [30] = "Template Id: Reject Message (30)",
  [100] = "Template Id: New Order Request Message (100)",
  [110] = "Template Id: Amend Order Request Message (110)",
  [120] = "Template Id: Cancel Order Request Message (120)",
  [125] = "Template Id: Cancel Order By Id Request Message (125)",
  [130] = "Template Id: Mass Quote Request Message (130)",
  [140] = "Template Id: Mass Cancel Request Message (140)",
  [145] = "Template Id: Mass Quote Cancel Request Message (145)",
  [155] = "Template Id: Get Mass Quote Mmp Status Request Message (155)",
  [156] = "Template Id: Get Orders Mmp Status Request Message (156)",
  [200] = "Template Id: New Order Response Message (200)",
  [202] = "Template Id: New Order Reject Message (202)",
  [210] = "Template Id: Amend Order Response Message (210)",
  [212] = "Template Id: Amend Order Reject Message (212)",
  [220] = "Template Id: Cancel Order Response Message (220)",
  [222] = "Template Id: Cancel Order Reject Message (222)",
  [230] = "Template Id: Mass Quote Response Message (230)",
  [232] = "Template Id: Mass Quote Reject Message (232)",
  [240] = "Template Id: Mass Cancel Response Message (240)",
  [242] = "Template Id: Mass Cancel Reject Message (242)",
  [280] = "Template Id: Get Mass Quote Mmp Status Response Message (280)",
  [281] = "Template Id: Get Mass Quote Mmp Status Reject Message (281)",
  [282] = "Template Id: Get Orders Mmp Status Response Message (282)",
  [283] = "Template Id: Get Orders Mmp Status Reject Message (283)",
  [300] = "Template Id: Order Filled Message (300)",
  [310] = "Template Id: Orders Canceled Message (310)",
  [312] = "Template Id: Order Placed Message (312)",
  [314] = "Template Id: Mass Quote Orders Placed Message (314)",
  [316] = "Template Id: Order Fills Continued Message (316)",
  [318] = "Template Id: Mass Quote Fills Continued Message (318)",
  [320] = "Template Id: Mass Quote Mmp Triggered Message (320)",
  [322] = "Template Id: Orders Mmp Triggered Message (322)",
  [324] = "Template Id: Mass Quote Mmp Unfrozen Message (324)",
  [326] = "Template Id: Orders Mmp Unfrozen Message (326)",
  [330] = "Template Id: Position Moved Message (330)",
}

coinbase_deribit_ordersapi_sbe_v1_5_25.template_id.display = function(value)
  return coinbase_deribit_ordersapi_sbe_v1_5_25.template_id.labels[value] or "Template Id: Unknown("..value..")"
end

-- Dissect: Template Id
coinbase_deribit_ordersapi_sbe_v1_5_25.template_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.template_id.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.template_id.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.template_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.template_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Time In Force

coinbase_deribit_ordersapi_sbe_v1_5_25.time_in_force = {}

-- Size: Time In Force
coinbase_deribit_ordersapi_sbe_v1_5_25.time_in_force.size = 1

-- Parse: Time In Force
coinbase_deribit_ordersapi_sbe_v1_5_25.time_in_force.parse = TvbRange.int

-- Display: Time In Force
coinbase_deribit_ordersapi_sbe_v1_5_25.time_in_force.labels = {
  [-2] = "Time In Force: Immediate Or Cancel (-2)",
  [-1] = "Time In Force: Fill Or Kill (-1)",
  [0] = "Time In Force: Good Til Cancel (0)",
  [1] = "Time In Force: Good Til Day (1)",
}

coinbase_deribit_ordersapi_sbe_v1_5_25.time_in_force.display = function(value)
  return coinbase_deribit_ordersapi_sbe_v1_5_25.time_in_force.labels[value] or "Time In Force: Unknown("..value..")"
end

-- Dissect: Time In Force
coinbase_deribit_ordersapi_sbe_v1_5_25.time_in_force.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.time_in_force.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.time_in_force.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.time_in_force.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.time_in_force, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Timestamp

coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp = {}

-- Size: Timestamp
coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp.size = 8

-- Parse: Timestamp
coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp.parse = TvbRange.le_int64

-- Dissect: Timestamp
coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.timestamp
  if coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp_format == 3 then field = omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.timestamp_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- To Sequence Number

coinbase_deribit_ordersapi_sbe_v1_5_25.to_sequence_number = {}

-- Size: To Sequence Number
coinbase_deribit_ordersapi_sbe_v1_5_25.to_sequence_number.size = 8

-- Parse: To Sequence Number
coinbase_deribit_ordersapi_sbe_v1_5_25.to_sequence_number.parse = TvbRange.le_int64

-- Display: To Sequence Number
coinbase_deribit_ordersapi_sbe_v1_5_25.to_sequence_number.display = function(value)
  return "To Sequence Number: "..value
end

-- Dissect: To Sequence Number
coinbase_deribit_ordersapi_sbe_v1_5_25.to_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.to_sequence_number.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.to_sequence_number.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.to_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.to_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Order Count

coinbase_deribit_ordersapi_sbe_v1_5_25.total_order_count = {}

-- Size: Total Order Count
coinbase_deribit_ordersapi_sbe_v1_5_25.total_order_count.size = 4

-- Parse: Total Order Count
coinbase_deribit_ordersapi_sbe_v1_5_25.total_order_count.parse = TvbRange.le_int

-- Display: Total Order Count
coinbase_deribit_ordersapi_sbe_v1_5_25.total_order_count.display = function(value)
  return "Total Order Count: "..value
end

-- Dissect: Total Order Count
coinbase_deribit_ordersapi_sbe_v1_5_25.total_order_count.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.total_order_count.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.total_order_count.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.total_order_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.total_order_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trigger

coinbase_deribit_ordersapi_sbe_v1_5_25.trigger = {}

-- Size: Trigger
coinbase_deribit_ordersapi_sbe_v1_5_25.trigger.size = 1

-- Parse: Trigger
coinbase_deribit_ordersapi_sbe_v1_5_25.trigger.parse = TvbRange.int

-- Display: Trigger
coinbase_deribit_ordersapi_sbe_v1_5_25.trigger.labels = {
  [0] = "Trigger: Quantity (0)",
  [1] = "Trigger: Delta (1)",
  [2] = "Trigger: Vega (2)",
}

coinbase_deribit_ordersapi_sbe_v1_5_25.trigger.display = function(value)
  return coinbase_deribit_ordersapi_sbe_v1_5_25.trigger.labels[value] or "Trigger: Unknown("..value..")"
end

-- Dissect: Trigger
coinbase_deribit_ordersapi_sbe_v1_5_25.trigger.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.trigger.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.trigger.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.trigger.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.trigger, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Vega Level

coinbase_deribit_ordersapi_sbe_v1_5_25.vega_level = {}

-- Size: Vega Level
coinbase_deribit_ordersapi_sbe_v1_5_25.vega_level.size = 8

-- Parse: Vega Level
coinbase_deribit_ordersapi_sbe_v1_5_25.vega_level.parse = TvbRange.le_float

-- Display: Vega Level
coinbase_deribit_ordersapi_sbe_v1_5_25.vega_level.display = function(value)
  return "Vega Level: "..value
end

-- Dissect: Vega Level
coinbase_deribit_ordersapi_sbe_v1_5_25.vega_level.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_deribit_ordersapi_sbe_v1_5_25.vega_level.size
  local range = buffer(offset, length)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.vega_level.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.vega_level.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.vega_level, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Coinbase Deribit OrdersApi Sbe 1.5.25
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Quantity: NewOrderRequestMessage

coinbase_deribit_ordersapi_sbe_v1_5_25.quantity = {}

-- Size: Quantity
coinbase_deribit_ordersapi_sbe_v1_5_25.quantity.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.mantissa.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.exponent.size

-- Display: Quantity
coinbase_deribit_ordersapi_sbe_v1_5_25.quantity.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: Quantity
coinbase_deribit_ordersapi_sbe_v1_5_25.quantity.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mantissa: int64
  index, mantissa = coinbase_deribit_ordersapi_sbe_v1_5_25.mantissa.dissect(buffer, index, packet, parent)

  -- Exponent: int8
  index, exponent = coinbase_deribit_ordersapi_sbe_v1_5_25.exponent.dissect(buffer, index, packet, parent)

  -- Composite value
  local quantity = mantissa:tonumber() * 10 ^ exponent

  return index, quantity
end

-- Dissect: Quantity
coinbase_deribit_ordersapi_sbe_v1_5_25.quantity.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.quantity, buffer(offset, 0))
    local index, value = coinbase_deribit_ordersapi_sbe_v1_5_25.quantity.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.quantity.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.quantity.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Position Moved Message

coinbase_deribit_ordersapi_sbe_v1_5_25.position_moved_message = {}

-- Size: Position Moved Message
coinbase_deribit_ordersapi_sbe_v1_5_25.position_moved_message.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.exec_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.match_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.price.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.quantity.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.side.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.role.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.position_move_reason.size

-- Display: Position Moved Message
coinbase_deribit_ordersapi_sbe_v1_5_25.position_moved_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Position Moved Message
coinbase_deribit_ordersapi_sbe_v1_5_25.position_moved_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: TimestampNanos
  index, timestamp = coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp.dissect(buffer, index, packet, parent)

  -- Exec Id: EventId
  index, exec_id = coinbase_deribit_ordersapi_sbe_v1_5_25.exec_id.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id.dissect(buffer, index, packet, parent)

  -- Match Id: FillId
  index, match_id = coinbase_deribit_ordersapi_sbe_v1_5_25.match_id.dissect(buffer, index, packet, parent)

  -- Price: Price9
  index, price = coinbase_deribit_ordersapi_sbe_v1_5_25.price.dissect(buffer, index, packet, parent)

  -- Quantity: Struct of 2 fields
  index, quantity = coinbase_deribit_ordersapi_sbe_v1_5_25.quantity.dissect(buffer, index, packet, parent)

  -- Side: Side
  index, side = coinbase_deribit_ordersapi_sbe_v1_5_25.side.dissect(buffer, index, packet, parent)

  -- Role: PositionMoveRole
  index, role = coinbase_deribit_ordersapi_sbe_v1_5_25.role.dissect(buffer, index, packet, parent)

  -- Position Move Reason: PositionMoveReason
  index, position_move_reason = coinbase_deribit_ordersapi_sbe_v1_5_25.position_move_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Position Moved Message
coinbase_deribit_ordersapi_sbe_v1_5_25.position_moved_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.position_moved_message, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.position_moved_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.position_moved_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.position_moved_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Orders Mmp Unfrozen Message

coinbase_deribit_ordersapi_sbe_v1_5_25.orders_mmp_unfrozen_message = {}

-- Size: Orders Mmp Unfrozen Message
coinbase_deribit_ordersapi_sbe_v1_5_25.orders_mmp_unfrozen_message.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.exec_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.currency_pair_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id_optional.size

-- Display: Orders Mmp Unfrozen Message
coinbase_deribit_ordersapi_sbe_v1_5_25.orders_mmp_unfrozen_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Orders Mmp Unfrozen Message
coinbase_deribit_ordersapi_sbe_v1_5_25.orders_mmp_unfrozen_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: TimestampNanos
  index, timestamp = coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp.dissect(buffer, index, packet, parent)

  -- Exec Id: EventId
  index, exec_id = coinbase_deribit_ordersapi_sbe_v1_5_25.exec_id.dissect(buffer, index, packet, parent)

  -- Currency Pair Id: CurrencyPairId
  index, currency_pair_id = coinbase_deribit_ordersapi_sbe_v1_5_25.currency_pair_id.dissect(buffer, index, packet, parent)

  -- Correlation Id Optional: int64
  index, correlation_id_optional = coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id_optional.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Orders Mmp Unfrozen Message
coinbase_deribit_ordersapi_sbe_v1_5_25.orders_mmp_unfrozen_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.orders_mmp_unfrozen_message, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.orders_mmp_unfrozen_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.orders_mmp_unfrozen_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.orders_mmp_unfrozen_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mass Quote Mmp Unfrozen Message

coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_mmp_unfrozen_message = {}

-- Size: Mass Quote Mmp Unfrozen Message
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_mmp_unfrozen_message.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.exec_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.mmp_group_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id_optional.size

-- Display: Mass Quote Mmp Unfrozen Message
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_mmp_unfrozen_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Quote Mmp Unfrozen Message
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_mmp_unfrozen_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: TimestampNanos
  index, timestamp = coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp.dissect(buffer, index, packet, parent)

  -- Exec Id: EventId
  index, exec_id = coinbase_deribit_ordersapi_sbe_v1_5_25.exec_id.dissect(buffer, index, packet, parent)

  -- Mmp Group Id: int64
  index, mmp_group_id = coinbase_deribit_ordersapi_sbe_v1_5_25.mmp_group_id.dissect(buffer, index, packet, parent)

  -- Correlation Id Optional: int64
  index, correlation_id_optional = coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id_optional.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Quote Mmp Unfrozen Message
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_mmp_unfrozen_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_mmp_unfrozen_message, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_mmp_unfrozen_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_mmp_unfrozen_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_mmp_unfrozen_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Orders Mmp Triggered Message

coinbase_deribit_ordersapi_sbe_v1_5_25.orders_mmp_triggered_message = {}

-- Size: Orders Mmp Triggered Message
coinbase_deribit_ordersapi_sbe_v1_5_25.orders_mmp_triggered_message.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.exec_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.currency_pair_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.frozen_until.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.quantity_level.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.vega_level.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.delta_level.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.trigger.size

-- Display: Orders Mmp Triggered Message
coinbase_deribit_ordersapi_sbe_v1_5_25.orders_mmp_triggered_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Orders Mmp Triggered Message
coinbase_deribit_ordersapi_sbe_v1_5_25.orders_mmp_triggered_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: TimestampNanos
  index, timestamp = coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp.dissect(buffer, index, packet, parent)

  -- Exec Id: EventId
  index, exec_id = coinbase_deribit_ordersapi_sbe_v1_5_25.exec_id.dissect(buffer, index, packet, parent)

  -- Currency Pair Id: CurrencyPairId
  index, currency_pair_id = coinbase_deribit_ordersapi_sbe_v1_5_25.currency_pair_id.dissect(buffer, index, packet, parent)

  -- Frozen Until: TimestampNanos
  index, frozen_until = coinbase_deribit_ordersapi_sbe_v1_5_25.frozen_until.dissect(buffer, index, packet, parent)

  -- Quantity Level: double
  index, quantity_level = coinbase_deribit_ordersapi_sbe_v1_5_25.quantity_level.dissect(buffer, index, packet, parent)

  -- Vega Level: double
  index, vega_level = coinbase_deribit_ordersapi_sbe_v1_5_25.vega_level.dissect(buffer, index, packet, parent)

  -- Delta Level: double
  index, delta_level = coinbase_deribit_ordersapi_sbe_v1_5_25.delta_level.dissect(buffer, index, packet, parent)

  -- Trigger: MmpTriggerType
  index, trigger = coinbase_deribit_ordersapi_sbe_v1_5_25.trigger.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Orders Mmp Triggered Message
coinbase_deribit_ordersapi_sbe_v1_5_25.orders_mmp_triggered_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.orders_mmp_triggered_message, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.orders_mmp_triggered_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.orders_mmp_triggered_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.orders_mmp_triggered_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mass Quote Mmp Triggered Message

coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_mmp_triggered_message = {}

-- Size: Mass Quote Mmp Triggered Message
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_mmp_triggered_message.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.exec_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.mmp_group_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.frozen_until.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.quantity_level.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.vega_level.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.delta_level.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.trigger.size

-- Display: Mass Quote Mmp Triggered Message
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_mmp_triggered_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Quote Mmp Triggered Message
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_mmp_triggered_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: TimestampNanos
  index, timestamp = coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp.dissect(buffer, index, packet, parent)

  -- Exec Id: EventId
  index, exec_id = coinbase_deribit_ordersapi_sbe_v1_5_25.exec_id.dissect(buffer, index, packet, parent)

  -- Mmp Group Id: int64
  index, mmp_group_id = coinbase_deribit_ordersapi_sbe_v1_5_25.mmp_group_id.dissect(buffer, index, packet, parent)

  -- Frozen Until: TimestampNanos
  index, frozen_until = coinbase_deribit_ordersapi_sbe_v1_5_25.frozen_until.dissect(buffer, index, packet, parent)

  -- Quantity Level: double
  index, quantity_level = coinbase_deribit_ordersapi_sbe_v1_5_25.quantity_level.dissect(buffer, index, packet, parent)

  -- Vega Level: double
  index, vega_level = coinbase_deribit_ordersapi_sbe_v1_5_25.vega_level.dissect(buffer, index, packet, parent)

  -- Delta Level: double
  index, delta_level = coinbase_deribit_ordersapi_sbe_v1_5_25.delta_level.dissect(buffer, index, packet, parent)

  -- Trigger: MmpTriggerType
  index, trigger = coinbase_deribit_ordersapi_sbe_v1_5_25.trigger.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Quote Mmp Triggered Message
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_mmp_triggered_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_mmp_triggered_message, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_mmp_triggered_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_mmp_triggered_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_mmp_triggered_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Fill Qty: fills

coinbase_deribit_ordersapi_sbe_v1_5_25.fill_qty = {}

-- Size: Fill Qty
coinbase_deribit_ordersapi_sbe_v1_5_25.fill_qty.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.mantissa.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.exponent.size

-- Display: Fill Qty
coinbase_deribit_ordersapi_sbe_v1_5_25.fill_qty.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: Fill Qty
coinbase_deribit_ordersapi_sbe_v1_5_25.fill_qty.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mantissa: int64
  index, mantissa = coinbase_deribit_ordersapi_sbe_v1_5_25.mantissa.dissect(buffer, index, packet, parent)

  -- Exponent: int8
  index, exponent = coinbase_deribit_ordersapi_sbe_v1_5_25.exponent.dissect(buffer, index, packet, parent)

  -- Composite value
  local fill_qty = mantissa:tonumber() * 10 ^ exponent

  return index, fill_qty
end

-- Dissect: Fill Qty
coinbase_deribit_ordersapi_sbe_v1_5_25.fill_qty.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.fill_qty, buffer(offset, 0))
    local index, value = coinbase_deribit_ordersapi_sbe_v1_5_25.fill_qty.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.fill_qty.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.fill_qty.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mass Quote Fills Continued Message Legs Group: legs

coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message_legs_group = {}

-- Size: Mass Quote Fills Continued Message Legs Group
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message_legs_group.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.match_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.fill_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.fill_price.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.fill_qty.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.leg_side.size

-- Display: Mass Quote Fills Continued Message Legs Group
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message_legs_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Quote Fills Continued Message Legs Group
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message_legs_group.fields = function(buffer, offset, packet, parent, mass_quote_fills_continued_message_legs_group_index)
  local index = offset

  -- Implicit Mass Quote Fills Continued Message Legs Group Index
  if mass_quote_fills_continued_message_legs_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_fills_continued_message_legs_group_index, mass_quote_fills_continued_message_legs_group_index)
    tree.set_generated(iteration)
  end

  -- Match Id: FillId
  index, match_id = coinbase_deribit_ordersapi_sbe_v1_5_25.match_id.dissect(buffer, index, packet, parent)

  -- Fill Id: FillId
  index, fill_id = coinbase_deribit_ordersapi_sbe_v1_5_25.fill_id.dissect(buffer, index, packet, parent)

  -- Fill Price: Price9
  index, fill_price = coinbase_deribit_ordersapi_sbe_v1_5_25.fill_price.dissect(buffer, index, packet, parent)

  -- Fill Qty: Struct of 2 fields
  index, fill_qty = coinbase_deribit_ordersapi_sbe_v1_5_25.fill_qty.dissect(buffer, index, packet, parent)

  -- Leg Side: Side
  index, leg_side = coinbase_deribit_ordersapi_sbe_v1_5_25.leg_side.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Quote Fills Continued Message Legs Group
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message_legs_group.dissect = function(buffer, offset, packet, parent, mass_quote_fills_continued_message_legs_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_fills_continued_message_legs_group, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message_legs_group.fields(buffer, offset, packet, parent, mass_quote_fills_continued_message_legs_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message_legs_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message_legs_group.fields(buffer, offset, packet, parent, mass_quote_fills_continued_message_legs_group_index)
  end
end

-----------------------------------------------------------------------
-- Group Size Encoding

coinbase_deribit_ordersapi_sbe_v1_5_25.group_size_encoding = {}

-- Size: Group Size Encoding
coinbase_deribit_ordersapi_sbe_v1_5_25.group_size_encoding.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.block_length.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.num_in_group.size

-- Display: Group Size Encoding
coinbase_deribit_ordersapi_sbe_v1_5_25.group_size_encoding.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Group Size Encoding
coinbase_deribit_ordersapi_sbe_v1_5_25.group_size_encoding.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Block Length: uint16
  index, block_length = coinbase_deribit_ordersapi_sbe_v1_5_25.block_length.dissect(buffer, index, packet, parent)

  -- Num In Group: uint16
  index, num_in_group = coinbase_deribit_ordersapi_sbe_v1_5_25.num_in_group.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Group Size Encoding
coinbase_deribit_ordersapi_sbe_v1_5_25.group_size_encoding.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.group_size_encoding, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.group_size_encoding.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.group_size_encoding.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.group_size_encoding.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mass Quote Fills Continued Message Legs Groups: legs Block

coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message_legs_groups = {}

-- Calculate size of: Mass Quote Fills Continued Message Legs Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message_legs_groups.size = function(buffer, offset)
  local index = 0

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.group_size_encoding.size

  -- Calculate field size from count
  local mass_quote_fills_continued_message_legs_group_count = buffer(offset + index - 2, 2):le_uint()
  index = index + mass_quote_fills_continued_message_legs_group_count * 34

  return index
end

-- Display: Mass Quote Fills Continued Message Legs Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message_legs_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Quote Fills Continued Message Legs Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message_legs_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = coinbase_deribit_ordersapi_sbe_v1_5_25.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 2, 2):le_uint()

  -- Repeating: Mass Quote Fills Continued Message Legs Group
  for mass_quote_fills_continued_message_legs_group_index = 1, num_in_group do
    index, mass_quote_fills_continued_message_legs_group = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message_legs_group.dissect(buffer, index, packet, parent, mass_quote_fills_continued_message_legs_group_index)
  end

  return index
end

-- Dissect: Mass Quote Fills Continued Message Legs Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message_legs_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_fills_continued_message_legs_groups, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message_legs_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message_legs_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message_legs_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mass Quote Fills Continued Message Ask Fills Group: askFills

coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message_ask_fills_group = {}

-- Size: Mass Quote Fills Continued Message Ask Fills Group
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message_ask_fills_group.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.match_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.order_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.fill_price.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.fill_qty.size

-- Display: Mass Quote Fills Continued Message Ask Fills Group
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message_ask_fills_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Quote Fills Continued Message Ask Fills Group
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message_ask_fills_group.fields = function(buffer, offset, packet, parent, mass_quote_fills_continued_message_ask_fills_group_index)
  local index = offset

  -- Implicit Mass Quote Fills Continued Message Ask Fills Group Index
  if mass_quote_fills_continued_message_ask_fills_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_fills_continued_message_ask_fills_group_index, mass_quote_fills_continued_message_ask_fills_group_index)
    tree.set_generated(iteration)
  end

  -- Match Id: FillId
  index, match_id = coinbase_deribit_ordersapi_sbe_v1_5_25.match_id.dissect(buffer, index, packet, parent)

  -- Order Id: OrderId
  index, order_id = coinbase_deribit_ordersapi_sbe_v1_5_25.order_id.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id.dissect(buffer, index, packet, parent)

  -- Fill Price: Price9
  index, fill_price = coinbase_deribit_ordersapi_sbe_v1_5_25.fill_price.dissect(buffer, index, packet, parent)

  -- Fill Qty: Struct of 2 fields
  index, fill_qty = coinbase_deribit_ordersapi_sbe_v1_5_25.fill_qty.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Quote Fills Continued Message Ask Fills Group
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message_ask_fills_group.dissect = function(buffer, offset, packet, parent, mass_quote_fills_continued_message_ask_fills_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_fills_continued_message_ask_fills_group, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message_ask_fills_group.fields(buffer, offset, packet, parent, mass_quote_fills_continued_message_ask_fills_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message_ask_fills_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message_ask_fills_group.fields(buffer, offset, packet, parent, mass_quote_fills_continued_message_ask_fills_group_index)
  end
end

-----------------------------------------------------------------------
-- Mass Quote Fills Continued Message Ask Fills Groups: askFills Block

coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message_ask_fills_groups = {}

-- Calculate size of: Mass Quote Fills Continued Message Ask Fills Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message_ask_fills_groups.size = function(buffer, offset)
  local index = 0

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.group_size_encoding.size

  -- Calculate field size from count
  local mass_quote_fills_continued_message_ask_fills_group_count = buffer(offset + index - 2, 2):le_uint()
  index = index + mass_quote_fills_continued_message_ask_fills_group_count * 41

  return index
end

-- Display: Mass Quote Fills Continued Message Ask Fills Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message_ask_fills_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Quote Fills Continued Message Ask Fills Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message_ask_fills_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = coinbase_deribit_ordersapi_sbe_v1_5_25.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 2, 2):le_uint()

  -- Repeating: Mass Quote Fills Continued Message Ask Fills Group
  for mass_quote_fills_continued_message_ask_fills_group_index = 1, num_in_group do
    index, mass_quote_fills_continued_message_ask_fills_group = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message_ask_fills_group.dissect(buffer, index, packet, parent, mass_quote_fills_continued_message_ask_fills_group_index)
  end

  return index
end

-- Dissect: Mass Quote Fills Continued Message Ask Fills Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message_ask_fills_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_fills_continued_message_ask_fills_groups, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message_ask_fills_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message_ask_fills_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message_ask_fills_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mass Quote Fills Continued Message Bid Fills Group: bidFills

coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message_bid_fills_group = {}

-- Size: Mass Quote Fills Continued Message Bid Fills Group
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message_bid_fills_group.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.match_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.order_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.fill_price.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.fill_qty.size

-- Display: Mass Quote Fills Continued Message Bid Fills Group
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message_bid_fills_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Quote Fills Continued Message Bid Fills Group
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message_bid_fills_group.fields = function(buffer, offset, packet, parent, mass_quote_fills_continued_message_bid_fills_group_index)
  local index = offset

  -- Implicit Mass Quote Fills Continued Message Bid Fills Group Index
  if mass_quote_fills_continued_message_bid_fills_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_fills_continued_message_bid_fills_group_index, mass_quote_fills_continued_message_bid_fills_group_index)
    tree.set_generated(iteration)
  end

  -- Match Id: FillId
  index, match_id = coinbase_deribit_ordersapi_sbe_v1_5_25.match_id.dissect(buffer, index, packet, parent)

  -- Order Id: OrderId
  index, order_id = coinbase_deribit_ordersapi_sbe_v1_5_25.order_id.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id.dissect(buffer, index, packet, parent)

  -- Fill Price: Price9
  index, fill_price = coinbase_deribit_ordersapi_sbe_v1_5_25.fill_price.dissect(buffer, index, packet, parent)

  -- Fill Qty: Struct of 2 fields
  index, fill_qty = coinbase_deribit_ordersapi_sbe_v1_5_25.fill_qty.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Quote Fills Continued Message Bid Fills Group
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message_bid_fills_group.dissect = function(buffer, offset, packet, parent, mass_quote_fills_continued_message_bid_fills_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_fills_continued_message_bid_fills_group, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message_bid_fills_group.fields(buffer, offset, packet, parent, mass_quote_fills_continued_message_bid_fills_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message_bid_fills_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message_bid_fills_group.fields(buffer, offset, packet, parent, mass_quote_fills_continued_message_bid_fills_group_index)
  end
end

-----------------------------------------------------------------------
-- Mass Quote Fills Continued Message Bid Fills Groups: bidFills Block

coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message_bid_fills_groups = {}

-- Calculate size of: Mass Quote Fills Continued Message Bid Fills Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message_bid_fills_groups.size = function(buffer, offset)
  local index = 0

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.group_size_encoding.size

  -- Calculate field size from count
  local mass_quote_fills_continued_message_bid_fills_group_count = buffer(offset + index - 2, 2):le_uint()
  index = index + mass_quote_fills_continued_message_bid_fills_group_count * 41

  return index
end

-- Display: Mass Quote Fills Continued Message Bid Fills Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message_bid_fills_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Quote Fills Continued Message Bid Fills Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message_bid_fills_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = coinbase_deribit_ordersapi_sbe_v1_5_25.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 2, 2):le_uint()

  -- Repeating: Mass Quote Fills Continued Message Bid Fills Group
  for mass_quote_fills_continued_message_bid_fills_group_index = 1, num_in_group do
    index, mass_quote_fills_continued_message_bid_fills_group = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message_bid_fills_group.dissect(buffer, index, packet, parent, mass_quote_fills_continued_message_bid_fills_group_index)
  end

  return index
end

-- Dissect: Mass Quote Fills Continued Message Bid Fills Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message_bid_fills_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_fills_continued_message_bid_fills_groups, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message_bid_fills_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message_bid_fills_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message_bid_fills_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Message Flags: MultiPartEventFlags bit set

coinbase_deribit_ordersapi_sbe_v1_5_25.message_flags = {}

-- Size: Message Flags
coinbase_deribit_ordersapi_sbe_v1_5_25.message_flags.size = 1

-- Parse: Message Flags
coinbase_deribit_ordersapi_sbe_v1_5_25.message_flags.parse = TvbRange.le_uint

-- Display: Message Flags
coinbase_deribit_ordersapi_sbe_v1_5_25.message_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Is Last Message flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Is Last Message"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Message Flags
coinbase_deribit_ordersapi_sbe_v1_5_25.message_flags.bits = function(range, value, packet, parent)

  -- Is Last Message: 1 Bit
  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.is_last_message, range, value)

  -- Reserved 2 To 8: 7 Bit
  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.reserved_2_to_8, range, value)
end

-- Dissect: Message Flags
coinbase_deribit_ordersapi_sbe_v1_5_25.message_flags.dissect = function(buffer, offset, packet, parent)
  local size = coinbase_deribit_ordersapi_sbe_v1_5_25.message_flags.size
  local range = buffer(offset, size)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.message_flags.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.message_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.message_flags, range, display)

  if show.structs then
    coinbase_deribit_ordersapi_sbe_v1_5_25.message_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Mass Quote Fills Continued Message

coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message = {}

-- Calculate size of: Mass Quote Fills Continued Message
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message.size = function(buffer, offset)
  local index = 0

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.exec_id.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id_optional.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.mmp_group_id.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.message_flags.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message_bid_fills_groups.size(buffer, offset + index)

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message_ask_fills_groups.size(buffer, offset + index)

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message_legs_groups.size(buffer, offset + index)

  return index
end

-- Display: Mass Quote Fills Continued Message
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Quote Fills Continued Message
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: TimestampNanos
  index, timestamp = coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp.dissect(buffer, index, packet, parent)

  -- Exec Id: EventId
  index, exec_id = coinbase_deribit_ordersapi_sbe_v1_5_25.exec_id.dissect(buffer, index, packet, parent)

  -- Correlation Id Optional: int64
  index, correlation_id_optional = coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id_optional.dissect(buffer, index, packet, parent)

  -- Mmp Group Id: int64
  index, mmp_group_id = coinbase_deribit_ordersapi_sbe_v1_5_25.mmp_group_id.dissect(buffer, index, packet, parent)

  -- Message Flags: Struct of 2 fields
  index, message_flags = coinbase_deribit_ordersapi_sbe_v1_5_25.message_flags.dissect(buffer, index, packet, parent)

  -- Mass Quote Fills Continued Message Bid Fills Groups: Struct of 2 fields
  index, mass_quote_fills_continued_message_bid_fills_groups = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message_bid_fills_groups.dissect(buffer, index, packet, parent)

  -- Mass Quote Fills Continued Message Ask Fills Groups: Struct of 2 fields
  index, mass_quote_fills_continued_message_ask_fills_groups = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message_ask_fills_groups.dissect(buffer, index, packet, parent)

  -- Mass Quote Fills Continued Message Legs Groups: Struct of 2 fields
  index, mass_quote_fills_continued_message_legs_groups = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message_legs_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Quote Fills Continued Message
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_fills_continued_message, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Fills Continued Message Legs Group: legs

coinbase_deribit_ordersapi_sbe_v1_5_25.order_fills_continued_message_legs_group = {}

-- Size: Order Fills Continued Message Legs Group
coinbase_deribit_ordersapi_sbe_v1_5_25.order_fills_continued_message_legs_group.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.match_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.fill_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.fill_price.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.fill_qty.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.leg_side.size

-- Display: Order Fills Continued Message Legs Group
coinbase_deribit_ordersapi_sbe_v1_5_25.order_fills_continued_message_legs_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Fills Continued Message Legs Group
coinbase_deribit_ordersapi_sbe_v1_5_25.order_fills_continued_message_legs_group.fields = function(buffer, offset, packet, parent, order_fills_continued_message_legs_group_index)
  local index = offset

  -- Implicit Order Fills Continued Message Legs Group Index
  if order_fills_continued_message_legs_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.order_fills_continued_message_legs_group_index, order_fills_continued_message_legs_group_index)
    tree.set_generated(iteration)
  end

  -- Match Id: FillId
  index, match_id = coinbase_deribit_ordersapi_sbe_v1_5_25.match_id.dissect(buffer, index, packet, parent)

  -- Fill Id: FillId
  index, fill_id = coinbase_deribit_ordersapi_sbe_v1_5_25.fill_id.dissect(buffer, index, packet, parent)

  -- Fill Price: Price9
  index, fill_price = coinbase_deribit_ordersapi_sbe_v1_5_25.fill_price.dissect(buffer, index, packet, parent)

  -- Fill Qty: Struct of 2 fields
  index, fill_qty = coinbase_deribit_ordersapi_sbe_v1_5_25.fill_qty.dissect(buffer, index, packet, parent)

  -- Leg Side: Side
  index, leg_side = coinbase_deribit_ordersapi_sbe_v1_5_25.leg_side.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Fills Continued Message Legs Group
coinbase_deribit_ordersapi_sbe_v1_5_25.order_fills_continued_message_legs_group.dissect = function(buffer, offset, packet, parent, order_fills_continued_message_legs_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.order_fills_continued_message_legs_group, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.order_fills_continued_message_legs_group.fields(buffer, offset, packet, parent, order_fills_continued_message_legs_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.order_fills_continued_message_legs_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.order_fills_continued_message_legs_group.fields(buffer, offset, packet, parent, order_fills_continued_message_legs_group_index)
  end
end

-----------------------------------------------------------------------
-- Order Fills Continued Message Legs Groups: legs Block

coinbase_deribit_ordersapi_sbe_v1_5_25.order_fills_continued_message_legs_groups = {}

-- Calculate size of: Order Fills Continued Message Legs Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.order_fills_continued_message_legs_groups.size = function(buffer, offset)
  local index = 0

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.group_size_encoding.size

  -- Calculate field size from count
  local order_fills_continued_message_legs_group_count = buffer(offset + index - 2, 2):le_uint()
  index = index + order_fills_continued_message_legs_group_count * 34

  return index
end

-- Display: Order Fills Continued Message Legs Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.order_fills_continued_message_legs_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Fills Continued Message Legs Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.order_fills_continued_message_legs_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = coinbase_deribit_ordersapi_sbe_v1_5_25.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 2, 2):le_uint()

  -- Repeating: Order Fills Continued Message Legs Group
  for order_fills_continued_message_legs_group_index = 1, num_in_group do
    index, order_fills_continued_message_legs_group = coinbase_deribit_ordersapi_sbe_v1_5_25.order_fills_continued_message_legs_group.dissect(buffer, index, packet, parent, order_fills_continued_message_legs_group_index)
  end

  return index
end

-- Dissect: Order Fills Continued Message Legs Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.order_fills_continued_message_legs_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.order_fills_continued_message_legs_groups, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.order_fills_continued_message_legs_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.order_fills_continued_message_legs_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.order_fills_continued_message_legs_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Fills Continued Message Fills Group: fills

coinbase_deribit_ordersapi_sbe_v1_5_25.order_fills_continued_message_fills_group = {}

-- Size: Order Fills Continued Message Fills Group
coinbase_deribit_ordersapi_sbe_v1_5_25.order_fills_continued_message_fills_group.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.match_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.fill_price.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.fill_qty.size

-- Display: Order Fills Continued Message Fills Group
coinbase_deribit_ordersapi_sbe_v1_5_25.order_fills_continued_message_fills_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Fills Continued Message Fills Group
coinbase_deribit_ordersapi_sbe_v1_5_25.order_fills_continued_message_fills_group.fields = function(buffer, offset, packet, parent, order_fills_continued_message_fills_group_index)
  local index = offset

  -- Implicit Order Fills Continued Message Fills Group Index
  if order_fills_continued_message_fills_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.order_fills_continued_message_fills_group_index, order_fills_continued_message_fills_group_index)
    tree.set_generated(iteration)
  end

  -- Match Id: FillId
  index, match_id = coinbase_deribit_ordersapi_sbe_v1_5_25.match_id.dissect(buffer, index, packet, parent)

  -- Fill Price: Price9
  index, fill_price = coinbase_deribit_ordersapi_sbe_v1_5_25.fill_price.dissect(buffer, index, packet, parent)

  -- Fill Qty: Struct of 2 fields
  index, fill_qty = coinbase_deribit_ordersapi_sbe_v1_5_25.fill_qty.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Fills Continued Message Fills Group
coinbase_deribit_ordersapi_sbe_v1_5_25.order_fills_continued_message_fills_group.dissect = function(buffer, offset, packet, parent, order_fills_continued_message_fills_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.order_fills_continued_message_fills_group, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.order_fills_continued_message_fills_group.fields(buffer, offset, packet, parent, order_fills_continued_message_fills_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.order_fills_continued_message_fills_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.order_fills_continued_message_fills_group.fields(buffer, offset, packet, parent, order_fills_continued_message_fills_group_index)
  end
end

-----------------------------------------------------------------------
-- Order Fills Continued Message Fills Groups: fills Block

coinbase_deribit_ordersapi_sbe_v1_5_25.order_fills_continued_message_fills_groups = {}

-- Calculate size of: Order Fills Continued Message Fills Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.order_fills_continued_message_fills_groups.size = function(buffer, offset)
  local index = 0

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.group_size_encoding.size

  -- Calculate field size from count
  local order_fills_continued_message_fills_group_count = buffer(offset + index - 2, 2):le_uint()
  index = index + order_fills_continued_message_fills_group_count * 25

  return index
end

-- Display: Order Fills Continued Message Fills Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.order_fills_continued_message_fills_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Fills Continued Message Fills Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.order_fills_continued_message_fills_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = coinbase_deribit_ordersapi_sbe_v1_5_25.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 2, 2):le_uint()

  -- Repeating: Order Fills Continued Message Fills Group
  for order_fills_continued_message_fills_group_index = 1, num_in_group do
    index, order_fills_continued_message_fills_group = coinbase_deribit_ordersapi_sbe_v1_5_25.order_fills_continued_message_fills_group.dissect(buffer, index, packet, parent, order_fills_continued_message_fills_group_index)
  end

  return index
end

-- Dissect: Order Fills Continued Message Fills Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.order_fills_continued_message_fills_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.order_fills_continued_message_fills_groups, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.order_fills_continued_message_fills_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.order_fills_continued_message_fills_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.order_fills_continued_message_fills_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Fills Continued Message

coinbase_deribit_ordersapi_sbe_v1_5_25.order_fills_continued_message = {}

-- Calculate size of: Order Fills Continued Message
coinbase_deribit_ordersapi_sbe_v1_5_25.order_fills_continued_message.size = function(buffer, offset)
  local index = 0

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.exec_id.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.client_order_id.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.order_id.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.message_flags.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.order_fills_continued_message_fills_groups.size(buffer, offset + index)

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.order_fills_continued_message_legs_groups.size(buffer, offset + index)

  return index
end

-- Display: Order Fills Continued Message
coinbase_deribit_ordersapi_sbe_v1_5_25.order_fills_continued_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Fills Continued Message
coinbase_deribit_ordersapi_sbe_v1_5_25.order_fills_continued_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: TimestampNanos
  index, timestamp = coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp.dissect(buffer, index, packet, parent)

  -- Exec Id: EventId
  index, exec_id = coinbase_deribit_ordersapi_sbe_v1_5_25.exec_id.dissect(buffer, index, packet, parent)

  -- Client Order Id: ClientOrderId
  index, client_order_id = coinbase_deribit_ordersapi_sbe_v1_5_25.client_order_id.dissect(buffer, index, packet, parent)

  -- Correlation Id: int64
  index, correlation_id = coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.dissect(buffer, index, packet, parent)

  -- Order Id: OrderId
  index, order_id = coinbase_deribit_ordersapi_sbe_v1_5_25.order_id.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id.dissect(buffer, index, packet, parent)

  -- Message Flags: Struct of 2 fields
  index, message_flags = coinbase_deribit_ordersapi_sbe_v1_5_25.message_flags.dissect(buffer, index, packet, parent)

  -- Order Fills Continued Message Fills Groups: Struct of 2 fields
  index, order_fills_continued_message_fills_groups = coinbase_deribit_ordersapi_sbe_v1_5_25.order_fills_continued_message_fills_groups.dissect(buffer, index, packet, parent)

  -- Order Fills Continued Message Legs Groups: Struct of 2 fields
  index, order_fills_continued_message_legs_groups = coinbase_deribit_ordersapi_sbe_v1_5_25.order_fills_continued_message_legs_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Fills Continued Message
coinbase_deribit_ordersapi_sbe_v1_5_25.order_fills_continued_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.order_fills_continued_message, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.order_fills_continued_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.order_fills_continued_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.order_fills_continued_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mass Quote Orders Placed Message Legs Group: legs

coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message_legs_group = {}

-- Size: Mass Quote Orders Placed Message Legs Group
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message_legs_group.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.match_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.fill_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.fill_price.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.fill_qty.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.leg_side.size

-- Display: Mass Quote Orders Placed Message Legs Group
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message_legs_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Quote Orders Placed Message Legs Group
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message_legs_group.fields = function(buffer, offset, packet, parent, mass_quote_orders_placed_message_legs_group_index)
  local index = offset

  -- Implicit Mass Quote Orders Placed Message Legs Group Index
  if mass_quote_orders_placed_message_legs_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_orders_placed_message_legs_group_index, mass_quote_orders_placed_message_legs_group_index)
    tree.set_generated(iteration)
  end

  -- Match Id: FillId
  index, match_id = coinbase_deribit_ordersapi_sbe_v1_5_25.match_id.dissect(buffer, index, packet, parent)

  -- Fill Id: FillId
  index, fill_id = coinbase_deribit_ordersapi_sbe_v1_5_25.fill_id.dissect(buffer, index, packet, parent)

  -- Fill Price: Price9
  index, fill_price = coinbase_deribit_ordersapi_sbe_v1_5_25.fill_price.dissect(buffer, index, packet, parent)

  -- Fill Qty: Struct of 2 fields
  index, fill_qty = coinbase_deribit_ordersapi_sbe_v1_5_25.fill_qty.dissect(buffer, index, packet, parent)

  -- Leg Side: Side
  index, leg_side = coinbase_deribit_ordersapi_sbe_v1_5_25.leg_side.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Quote Orders Placed Message Legs Group
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message_legs_group.dissect = function(buffer, offset, packet, parent, mass_quote_orders_placed_message_legs_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_orders_placed_message_legs_group, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message_legs_group.fields(buffer, offset, packet, parent, mass_quote_orders_placed_message_legs_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message_legs_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message_legs_group.fields(buffer, offset, packet, parent, mass_quote_orders_placed_message_legs_group_index)
  end
end

-----------------------------------------------------------------------
-- Mass Quote Orders Placed Message Legs Groups: legs Block

coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message_legs_groups = {}

-- Calculate size of: Mass Quote Orders Placed Message Legs Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message_legs_groups.size = function(buffer, offset)
  local index = 0

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.group_size_encoding.size

  -- Calculate field size from count
  local mass_quote_orders_placed_message_legs_group_count = buffer(offset + index - 2, 2):le_uint()
  index = index + mass_quote_orders_placed_message_legs_group_count * 34

  return index
end

-- Display: Mass Quote Orders Placed Message Legs Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message_legs_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Quote Orders Placed Message Legs Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message_legs_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = coinbase_deribit_ordersapi_sbe_v1_5_25.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 2, 2):le_uint()

  -- Repeating: Mass Quote Orders Placed Message Legs Group
  for mass_quote_orders_placed_message_legs_group_index = 1, num_in_group do
    index, mass_quote_orders_placed_message_legs_group = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message_legs_group.dissect(buffer, index, packet, parent, mass_quote_orders_placed_message_legs_group_index)
  end

  return index
end

-- Dissect: Mass Quote Orders Placed Message Legs Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message_legs_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_orders_placed_message_legs_groups, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message_legs_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message_legs_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message_legs_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mass Quote Orders Placed Message Fills Group: fills

coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message_fills_group = {}

-- Size: Mass Quote Orders Placed Message Fills Group
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message_fills_group.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.match_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.order_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.fill_price.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.fill_qty.size

-- Display: Mass Quote Orders Placed Message Fills Group
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message_fills_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Quote Orders Placed Message Fills Group
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message_fills_group.fields = function(buffer, offset, packet, parent, mass_quote_orders_placed_message_fills_group_index)
  local index = offset

  -- Implicit Mass Quote Orders Placed Message Fills Group Index
  if mass_quote_orders_placed_message_fills_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_orders_placed_message_fills_group_index, mass_quote_orders_placed_message_fills_group_index)
    tree.set_generated(iteration)
  end

  -- Match Id: FillId
  index, match_id = coinbase_deribit_ordersapi_sbe_v1_5_25.match_id.dissect(buffer, index, packet, parent)

  -- Order Id: OrderId
  index, order_id = coinbase_deribit_ordersapi_sbe_v1_5_25.order_id.dissect(buffer, index, packet, parent)

  -- Fill Price: Price9
  index, fill_price = coinbase_deribit_ordersapi_sbe_v1_5_25.fill_price.dissect(buffer, index, packet, parent)

  -- Fill Qty: Struct of 2 fields
  index, fill_qty = coinbase_deribit_ordersapi_sbe_v1_5_25.fill_qty.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Quote Orders Placed Message Fills Group
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message_fills_group.dissect = function(buffer, offset, packet, parent, mass_quote_orders_placed_message_fills_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_orders_placed_message_fills_group, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message_fills_group.fields(buffer, offset, packet, parent, mass_quote_orders_placed_message_fills_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message_fills_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message_fills_group.fields(buffer, offset, packet, parent, mass_quote_orders_placed_message_fills_group_index)
  end
end

-----------------------------------------------------------------------
-- Mass Quote Orders Placed Message Fills Groups: fills Block

coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message_fills_groups = {}

-- Calculate size of: Mass Quote Orders Placed Message Fills Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message_fills_groups.size = function(buffer, offset)
  local index = 0

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.group_size_encoding.size

  -- Calculate field size from count
  local mass_quote_orders_placed_message_fills_group_count = buffer(offset + index - 2, 2):le_uint()
  index = index + mass_quote_orders_placed_message_fills_group_count * 33

  return index
end

-- Display: Mass Quote Orders Placed Message Fills Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message_fills_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Quote Orders Placed Message Fills Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message_fills_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = coinbase_deribit_ordersapi_sbe_v1_5_25.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 2, 2):le_uint()

  -- Repeating: Mass Quote Orders Placed Message Fills Group
  for mass_quote_orders_placed_message_fills_group_index = 1, num_in_group do
    index, mass_quote_orders_placed_message_fills_group = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message_fills_group.dissect(buffer, index, packet, parent, mass_quote_orders_placed_message_fills_group_index)
  end

  return index
end

-- Dissect: Mass Quote Orders Placed Message Fills Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message_fills_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_orders_placed_message_fills_groups, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message_fills_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message_fills_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message_fills_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Visible Qty: NewOrderResponseMessage

coinbase_deribit_ordersapi_sbe_v1_5_25.visible_qty = {}

-- Size: Visible Qty
coinbase_deribit_ordersapi_sbe_v1_5_25.visible_qty.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.mantissa.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.exponent.size

-- Display: Visible Qty
coinbase_deribit_ordersapi_sbe_v1_5_25.visible_qty.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: Visible Qty
coinbase_deribit_ordersapi_sbe_v1_5_25.visible_qty.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mantissa: int64
  index, mantissa = coinbase_deribit_ordersapi_sbe_v1_5_25.mantissa.dissect(buffer, index, packet, parent)

  -- Exponent: int8
  index, exponent = coinbase_deribit_ordersapi_sbe_v1_5_25.exponent.dissect(buffer, index, packet, parent)

  -- Composite value
  local visible_qty = mantissa:tonumber() * 10 ^ exponent

  return index, visible_qty
end

-- Dissect: Visible Qty
coinbase_deribit_ordersapi_sbe_v1_5_25.visible_qty.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.visible_qty, buffer(offset, 0))
    local index, value = coinbase_deribit_ordersapi_sbe_v1_5_25.visible_qty.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.visible_qty.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.visible_qty.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Total Filled: NewOrderResponseMessage

coinbase_deribit_ordersapi_sbe_v1_5_25.total_filled = {}

-- Size: Total Filled
coinbase_deribit_ordersapi_sbe_v1_5_25.total_filled.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.mantissa.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.exponent.size

-- Display: Total Filled
coinbase_deribit_ordersapi_sbe_v1_5_25.total_filled.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: Total Filled
coinbase_deribit_ordersapi_sbe_v1_5_25.total_filled.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mantissa: int64
  index, mantissa = coinbase_deribit_ordersapi_sbe_v1_5_25.mantissa.dissect(buffer, index, packet, parent)

  -- Exponent: int8
  index, exponent = coinbase_deribit_ordersapi_sbe_v1_5_25.exponent.dissect(buffer, index, packet, parent)

  -- Composite value
  local total_filled = mantissa:tonumber() * 10 ^ exponent

  return index, total_filled
end

-- Dissect: Total Filled
coinbase_deribit_ordersapi_sbe_v1_5_25.total_filled.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.total_filled, buffer(offset, 0))
    local index, value = coinbase_deribit_ordersapi_sbe_v1_5_25.total_filled.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.total_filled.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.total_filled.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mass Quote Orders Placed Message Orders Group: orders

coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message_orders_group = {}

-- Size: Mass Quote Orders Placed Message Orders Group
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message_orders_group.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.client_order_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.order_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.price.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.quantity.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.total_filled.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.visible_qty.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.side.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.status.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_reason.size

-- Display: Mass Quote Orders Placed Message Orders Group
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message_orders_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Quote Orders Placed Message Orders Group
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message_orders_group.fields = function(buffer, offset, packet, parent, mass_quote_orders_placed_message_orders_group_index)
  local index = offset

  -- Implicit Mass Quote Orders Placed Message Orders Group Index
  if mass_quote_orders_placed_message_orders_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_orders_placed_message_orders_group_index, mass_quote_orders_placed_message_orders_group_index)
    tree.set_generated(iteration)
  end

  -- Client Order Id: ClientOrderId
  index, client_order_id = coinbase_deribit_ordersapi_sbe_v1_5_25.client_order_id.dissect(buffer, index, packet, parent)

  -- Order Id: OrderId
  index, order_id = coinbase_deribit_ordersapi_sbe_v1_5_25.order_id.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id.dissect(buffer, index, packet, parent)

  -- Price: Price9
  index, price = coinbase_deribit_ordersapi_sbe_v1_5_25.price.dissect(buffer, index, packet, parent)

  -- Quantity: Struct of 2 fields
  index, quantity = coinbase_deribit_ordersapi_sbe_v1_5_25.quantity.dissect(buffer, index, packet, parent)

  -- Total Filled: Struct of 2 fields
  index, total_filled = coinbase_deribit_ordersapi_sbe_v1_5_25.total_filled.dissect(buffer, index, packet, parent)

  -- Visible Qty: Struct of 2 fields
  index, visible_qty = coinbase_deribit_ordersapi_sbe_v1_5_25.visible_qty.dissect(buffer, index, packet, parent)

  -- Side: Side
  index, side = coinbase_deribit_ordersapi_sbe_v1_5_25.side.dissect(buffer, index, packet, parent)

  -- Status: OrderStatus
  index, status = coinbase_deribit_ordersapi_sbe_v1_5_25.status.dissect(buffer, index, packet, parent)

  -- Cancel Reason: CancelReason
  index, cancel_reason = coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Quote Orders Placed Message Orders Group
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message_orders_group.dissect = function(buffer, offset, packet, parent, mass_quote_orders_placed_message_orders_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_orders_placed_message_orders_group, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message_orders_group.fields(buffer, offset, packet, parent, mass_quote_orders_placed_message_orders_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message_orders_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message_orders_group.fields(buffer, offset, packet, parent, mass_quote_orders_placed_message_orders_group_index)
  end
end

-----------------------------------------------------------------------
-- Mass Quote Orders Placed Message Orders Groups: orders Block

coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message_orders_groups = {}

-- Calculate size of: Mass Quote Orders Placed Message Orders Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message_orders_groups.size = function(buffer, offset)
  local index = 0

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.group_size_encoding.size

  -- Calculate field size from count
  local mass_quote_orders_placed_message_orders_group_count = buffer(offset + index - 2, 2):le_uint()
  index = index + mass_quote_orders_placed_message_orders_group_count * 62

  return index
end

-- Display: Mass Quote Orders Placed Message Orders Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message_orders_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Quote Orders Placed Message Orders Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message_orders_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = coinbase_deribit_ordersapi_sbe_v1_5_25.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 2, 2):le_uint()

  -- Repeating: Mass Quote Orders Placed Message Orders Group
  for mass_quote_orders_placed_message_orders_group_index = 1, num_in_group do
    index, mass_quote_orders_placed_message_orders_group = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message_orders_group.dissect(buffer, index, packet, parent, mass_quote_orders_placed_message_orders_group_index)
  end

  return index
end

-- Dissect: Mass Quote Orders Placed Message Orders Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message_orders_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_orders_placed_message_orders_groups, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message_orders_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message_orders_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message_orders_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mass Quote Orders Placed Message

coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message = {}

-- Calculate size of: Mass Quote Orders Placed Message
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message.size = function(buffer, offset)
  local index = 0

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.exec_id.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.mmp_group_id.size

  local schema_version = buffer(offset - 26, 2):le_uint()

  if schema_version > 23 then
    index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.message_flags.size

  end

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message_orders_groups.size(buffer, offset + index)

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message_fills_groups.size(buffer, offset + index)

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message_legs_groups.size(buffer, offset + index)

  return index
end

-- Display: Mass Quote Orders Placed Message
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Quote Orders Placed Message
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: TimestampNanos
  index, timestamp = coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp.dissect(buffer, index, packet, parent)

  -- Exec Id: EventId
  index, exec_id = coinbase_deribit_ordersapi_sbe_v1_5_25.exec_id.dissect(buffer, index, packet, parent)

  -- Mmp Group Id: int64
  index, mmp_group_id = coinbase_deribit_ordersapi_sbe_v1_5_25.mmp_group_id.dissect(buffer, index, packet, parent)

  -- Dependency element: Schema Version
  local schema_version = buffer(offset - 26, 2):le_uint()

  -- Runtime optional field: Message Flags
  local message_flags = nil

  local message_flags_exists = schema_version > 23

  if message_flags_exists then

    -- Message Flags: Struct of 2 fields
    index, message_flags = coinbase_deribit_ordersapi_sbe_v1_5_25.message_flags.dissect(buffer, index, packet, parent)
  end

  -- Mass Quote Orders Placed Message Orders Groups: Struct of 2 fields
  index, mass_quote_orders_placed_message_orders_groups = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message_orders_groups.dissect(buffer, index, packet, parent)

  -- Mass Quote Orders Placed Message Fills Groups: Struct of 2 fields
  index, mass_quote_orders_placed_message_fills_groups = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message_fills_groups.dissect(buffer, index, packet, parent)

  -- Mass Quote Orders Placed Message Legs Groups: Struct of 2 fields
  index, mass_quote_orders_placed_message_legs_groups = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message_legs_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Quote Orders Placed Message
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_orders_placed_message, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Placed Message Legs Group: legs

coinbase_deribit_ordersapi_sbe_v1_5_25.order_placed_message_legs_group = {}

-- Size: Order Placed Message Legs Group
coinbase_deribit_ordersapi_sbe_v1_5_25.order_placed_message_legs_group.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.match_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.fill_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.fill_price.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.fill_qty.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.leg_side.size

-- Display: Order Placed Message Legs Group
coinbase_deribit_ordersapi_sbe_v1_5_25.order_placed_message_legs_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Placed Message Legs Group
coinbase_deribit_ordersapi_sbe_v1_5_25.order_placed_message_legs_group.fields = function(buffer, offset, packet, parent, order_placed_message_legs_group_index)
  local index = offset

  -- Implicit Order Placed Message Legs Group Index
  if order_placed_message_legs_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.order_placed_message_legs_group_index, order_placed_message_legs_group_index)
    tree.set_generated(iteration)
  end

  -- Match Id: FillId
  index, match_id = coinbase_deribit_ordersapi_sbe_v1_5_25.match_id.dissect(buffer, index, packet, parent)

  -- Fill Id: FillId
  index, fill_id = coinbase_deribit_ordersapi_sbe_v1_5_25.fill_id.dissect(buffer, index, packet, parent)

  -- Fill Price: Price9
  index, fill_price = coinbase_deribit_ordersapi_sbe_v1_5_25.fill_price.dissect(buffer, index, packet, parent)

  -- Fill Qty: Struct of 2 fields
  index, fill_qty = coinbase_deribit_ordersapi_sbe_v1_5_25.fill_qty.dissect(buffer, index, packet, parent)

  -- Leg Side: Side
  index, leg_side = coinbase_deribit_ordersapi_sbe_v1_5_25.leg_side.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Placed Message Legs Group
coinbase_deribit_ordersapi_sbe_v1_5_25.order_placed_message_legs_group.dissect = function(buffer, offset, packet, parent, order_placed_message_legs_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.order_placed_message_legs_group, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.order_placed_message_legs_group.fields(buffer, offset, packet, parent, order_placed_message_legs_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.order_placed_message_legs_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.order_placed_message_legs_group.fields(buffer, offset, packet, parent, order_placed_message_legs_group_index)
  end
end

-----------------------------------------------------------------------
-- Order Placed Message Legs Groups: legs Block

coinbase_deribit_ordersapi_sbe_v1_5_25.order_placed_message_legs_groups = {}

-- Calculate size of: Order Placed Message Legs Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.order_placed_message_legs_groups.size = function(buffer, offset)
  local index = 0

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.group_size_encoding.size

  -- Calculate field size from count
  local order_placed_message_legs_group_count = buffer(offset + index - 2, 2):le_uint()
  index = index + order_placed_message_legs_group_count * 34

  return index
end

-- Display: Order Placed Message Legs Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.order_placed_message_legs_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Placed Message Legs Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.order_placed_message_legs_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = coinbase_deribit_ordersapi_sbe_v1_5_25.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 2, 2):le_uint()

  -- Repeating: Order Placed Message Legs Group
  for order_placed_message_legs_group_index = 1, num_in_group do
    index, order_placed_message_legs_group = coinbase_deribit_ordersapi_sbe_v1_5_25.order_placed_message_legs_group.dissect(buffer, index, packet, parent, order_placed_message_legs_group_index)
  end

  return index
end

-- Dissect: Order Placed Message Legs Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.order_placed_message_legs_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.order_placed_message_legs_groups, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.order_placed_message_legs_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.order_placed_message_legs_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.order_placed_message_legs_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Placed Message Fills Group: fills

coinbase_deribit_ordersapi_sbe_v1_5_25.order_placed_message_fills_group = {}

-- Size: Order Placed Message Fills Group
coinbase_deribit_ordersapi_sbe_v1_5_25.order_placed_message_fills_group.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.match_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.fill_price.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.fill_qty.size

-- Display: Order Placed Message Fills Group
coinbase_deribit_ordersapi_sbe_v1_5_25.order_placed_message_fills_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Placed Message Fills Group
coinbase_deribit_ordersapi_sbe_v1_5_25.order_placed_message_fills_group.fields = function(buffer, offset, packet, parent, order_placed_message_fills_group_index)
  local index = offset

  -- Implicit Order Placed Message Fills Group Index
  if order_placed_message_fills_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.order_placed_message_fills_group_index, order_placed_message_fills_group_index)
    tree.set_generated(iteration)
  end

  -- Match Id: FillId
  index, match_id = coinbase_deribit_ordersapi_sbe_v1_5_25.match_id.dissect(buffer, index, packet, parent)

  -- Fill Price: Price9
  index, fill_price = coinbase_deribit_ordersapi_sbe_v1_5_25.fill_price.dissect(buffer, index, packet, parent)

  -- Fill Qty: Struct of 2 fields
  index, fill_qty = coinbase_deribit_ordersapi_sbe_v1_5_25.fill_qty.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Placed Message Fills Group
coinbase_deribit_ordersapi_sbe_v1_5_25.order_placed_message_fills_group.dissect = function(buffer, offset, packet, parent, order_placed_message_fills_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.order_placed_message_fills_group, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.order_placed_message_fills_group.fields(buffer, offset, packet, parent, order_placed_message_fills_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.order_placed_message_fills_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.order_placed_message_fills_group.fields(buffer, offset, packet, parent, order_placed_message_fills_group_index)
  end
end

-----------------------------------------------------------------------
-- Order Placed Message Fills Groups: fills Block

coinbase_deribit_ordersapi_sbe_v1_5_25.order_placed_message_fills_groups = {}

-- Calculate size of: Order Placed Message Fills Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.order_placed_message_fills_groups.size = function(buffer, offset)
  local index = 0

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.group_size_encoding.size

  -- Calculate field size from count
  local order_placed_message_fills_group_count = buffer(offset + index - 2, 2):le_uint()
  index = index + order_placed_message_fills_group_count * 25

  return index
end

-- Display: Order Placed Message Fills Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.order_placed_message_fills_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Placed Message Fills Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.order_placed_message_fills_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = coinbase_deribit_ordersapi_sbe_v1_5_25.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 2, 2):le_uint()

  -- Repeating: Order Placed Message Fills Group
  for order_placed_message_fills_group_index = 1, num_in_group do
    index, order_placed_message_fills_group = coinbase_deribit_ordersapi_sbe_v1_5_25.order_placed_message_fills_group.dissect(buffer, index, packet, parent, order_placed_message_fills_group_index)
  end

  return index
end

-- Dissect: Order Placed Message Fills Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.order_placed_message_fills_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.order_placed_message_fills_groups, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.order_placed_message_fills_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.order_placed_message_fills_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.order_placed_message_fills_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Placed Message

coinbase_deribit_ordersapi_sbe_v1_5_25.order_placed_message = {}

-- Calculate size of: Order Placed Message
coinbase_deribit_ordersapi_sbe_v1_5_25.order_placed_message.size = function(buffer, offset)
  local index = 0

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.exec_id.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.client_order_id.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.order_id.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.price.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.quantity.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.total_filled.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.visible_qty.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.status.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_reason.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.padding_3.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.size

  local schema_version = buffer(offset - 26, 2):le_uint()

  if schema_version > 23 then
    index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.message_flags.size

  end

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.order_placed_message_fills_groups.size(buffer, offset + index)

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.order_placed_message_legs_groups.size(buffer, offset + index)

  return index
end

-- Display: Order Placed Message
coinbase_deribit_ordersapi_sbe_v1_5_25.order_placed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Placed Message
coinbase_deribit_ordersapi_sbe_v1_5_25.order_placed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: TimestampNanos
  index, timestamp = coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp.dissect(buffer, index, packet, parent)

  -- Exec Id: EventId
  index, exec_id = coinbase_deribit_ordersapi_sbe_v1_5_25.exec_id.dissect(buffer, index, packet, parent)

  -- Client Order Id: ClientOrderId
  index, client_order_id = coinbase_deribit_ordersapi_sbe_v1_5_25.client_order_id.dissect(buffer, index, packet, parent)

  -- Order Id: OrderId
  index, order_id = coinbase_deribit_ordersapi_sbe_v1_5_25.order_id.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id.dissect(buffer, index, packet, parent)

  -- Price: Price9
  index, price = coinbase_deribit_ordersapi_sbe_v1_5_25.price.dissect(buffer, index, packet, parent)

  -- Quantity: Struct of 2 fields
  index, quantity = coinbase_deribit_ordersapi_sbe_v1_5_25.quantity.dissect(buffer, index, packet, parent)

  -- Total Filled: Struct of 2 fields
  index, total_filled = coinbase_deribit_ordersapi_sbe_v1_5_25.total_filled.dissect(buffer, index, packet, parent)

  -- Visible Qty: Struct of 2 fields
  index, visible_qty = coinbase_deribit_ordersapi_sbe_v1_5_25.visible_qty.dissect(buffer, index, packet, parent)

  -- Status: OrderStatus
  index, status = coinbase_deribit_ordersapi_sbe_v1_5_25.status.dissect(buffer, index, packet, parent)

  -- Cancel Reason: CancelReason
  index, cancel_reason = coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_reason.dissect(buffer, index, packet, parent)

  -- Padding 3: Padding3
  if show.padding then
    index, padding_3 = coinbase_deribit_ordersapi_sbe_v1_5_25.padding_3.dissect(buffer, index, packet, parent)
  else
    index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.padding_3.size
  end

  -- Correlation Id: int64
  index, correlation_id = coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.dissect(buffer, index, packet, parent)

  -- Dependency element: Schema Version
  local schema_version = buffer(offset - 26, 2):le_uint()

  -- Runtime optional field: Message Flags
  local message_flags = nil

  local message_flags_exists = schema_version > 23

  if message_flags_exists then

    -- Message Flags: Struct of 2 fields
    index, message_flags = coinbase_deribit_ordersapi_sbe_v1_5_25.message_flags.dissect(buffer, index, packet, parent)
  end

  -- Order Placed Message Fills Groups: Struct of 2 fields
  index, order_placed_message_fills_groups = coinbase_deribit_ordersapi_sbe_v1_5_25.order_placed_message_fills_groups.dissect(buffer, index, packet, parent)

  -- Order Placed Message Legs Groups: Struct of 2 fields
  index, order_placed_message_legs_groups = coinbase_deribit_ordersapi_sbe_v1_5_25.order_placed_message_legs_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Placed Message
coinbase_deribit_ordersapi_sbe_v1_5_25.order_placed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.order_placed_message, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.order_placed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.order_placed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.order_placed_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Flags Cancel Flags: CancelFlags bit set

coinbase_deribit_ordersapi_sbe_v1_5_25.flags_cancel_flags = {}

-- Size: Flags Cancel Flags
coinbase_deribit_ordersapi_sbe_v1_5_25.flags_cancel_flags.size = 1

-- Parse: Flags Cancel Flags
coinbase_deribit_ordersapi_sbe_v1_5_25.flags_cancel_flags.parse = TvbRange.le_uint

-- Display: Flags Cancel Flags
coinbase_deribit_ordersapi_sbe_v1_5_25.flags_cancel_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Is Quote flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Is Quote"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Flags Cancel Flags
coinbase_deribit_ordersapi_sbe_v1_5_25.flags_cancel_flags.bits = function(range, value, packet, parent)

  -- Is Quote: 1 Bit
  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.is_quote, range, value)

  -- Reserved 2 To 8: 7 Bit
  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.reserved_2_to_8, range, value)
end

-- Dissect: Flags Cancel Flags
coinbase_deribit_ordersapi_sbe_v1_5_25.flags_cancel_flags.dissect = function(buffer, offset, packet, parent)
  local size = coinbase_deribit_ordersapi_sbe_v1_5_25.flags_cancel_flags.size
  local range = buffer(offset, size)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.flags_cancel_flags.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.flags_cancel_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.flags_cancel_flags, range, display)

  if show.structs then
    coinbase_deribit_ordersapi_sbe_v1_5_25.flags_cancel_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Orders Canceled Message Orders Group: orders

coinbase_deribit_ordersapi_sbe_v1_5_25.orders_canceled_message_orders_group = {}

-- Size: Orders Canceled Message Orders Group
coinbase_deribit_ordersapi_sbe_v1_5_25.orders_canceled_message_orders_group.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.client_order_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.order_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.total_filled.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_reason.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.flags_cancel_flags.size

-- Display: Orders Canceled Message Orders Group
coinbase_deribit_ordersapi_sbe_v1_5_25.orders_canceled_message_orders_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Orders Canceled Message Orders Group
coinbase_deribit_ordersapi_sbe_v1_5_25.orders_canceled_message_orders_group.fields = function(buffer, offset, packet, parent, orders_canceled_message_orders_group_index)
  local index = offset

  -- Implicit Orders Canceled Message Orders Group Index
  if orders_canceled_message_orders_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.orders_canceled_message_orders_group_index, orders_canceled_message_orders_group_index)
    tree.set_generated(iteration)
  end

  -- Client Order Id: ClientOrderId
  index, client_order_id = coinbase_deribit_ordersapi_sbe_v1_5_25.client_order_id.dissect(buffer, index, packet, parent)

  -- Order Id: OrderId
  index, order_id = coinbase_deribit_ordersapi_sbe_v1_5_25.order_id.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id.dissect(buffer, index, packet, parent)

  -- Total Filled: Struct of 2 fields
  index, total_filled = coinbase_deribit_ordersapi_sbe_v1_5_25.total_filled.dissect(buffer, index, packet, parent)

  -- Cancel Reason: CancelReason
  index, cancel_reason = coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_reason.dissect(buffer, index, packet, parent)

  -- Flags Cancel Flags: Struct of 2 fields
  index, flags_cancel_flags = coinbase_deribit_ordersapi_sbe_v1_5_25.flags_cancel_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Orders Canceled Message Orders Group
coinbase_deribit_ordersapi_sbe_v1_5_25.orders_canceled_message_orders_group.dissect = function(buffer, offset, packet, parent, orders_canceled_message_orders_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.orders_canceled_message_orders_group, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.orders_canceled_message_orders_group.fields(buffer, offset, packet, parent, orders_canceled_message_orders_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.orders_canceled_message_orders_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.orders_canceled_message_orders_group.fields(buffer, offset, packet, parent, orders_canceled_message_orders_group_index)
  end
end

-----------------------------------------------------------------------
-- Orders Canceled Message Orders Groups: orders Block

coinbase_deribit_ordersapi_sbe_v1_5_25.orders_canceled_message_orders_groups = {}

-- Calculate size of: Orders Canceled Message Orders Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.orders_canceled_message_orders_groups.size = function(buffer, offset)
  local index = 0

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.group_size_encoding.size

  -- Calculate field size from count
  local orders_canceled_message_orders_group_count = buffer(offset + index - 2, 2):le_uint()
  index = index + orders_canceled_message_orders_group_count * 35

  return index
end

-- Display: Orders Canceled Message Orders Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.orders_canceled_message_orders_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Orders Canceled Message Orders Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.orders_canceled_message_orders_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = coinbase_deribit_ordersapi_sbe_v1_5_25.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 2, 2):le_uint()

  -- Repeating: Orders Canceled Message Orders Group
  for orders_canceled_message_orders_group_index = 1, num_in_group do
    index, orders_canceled_message_orders_group = coinbase_deribit_ordersapi_sbe_v1_5_25.orders_canceled_message_orders_group.dissect(buffer, index, packet, parent, orders_canceled_message_orders_group_index)
  end

  return index
end

-- Dissect: Orders Canceled Message Orders Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.orders_canceled_message_orders_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.orders_canceled_message_orders_groups, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.orders_canceled_message_orders_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.orders_canceled_message_orders_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.orders_canceled_message_orders_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Flags Multi Part Event Flags: MultiPartEventFlags bit set

coinbase_deribit_ordersapi_sbe_v1_5_25.flags_multi_part_event_flags = {}

-- Size: Flags Multi Part Event Flags
coinbase_deribit_ordersapi_sbe_v1_5_25.flags_multi_part_event_flags.size = 1

-- Parse: Flags Multi Part Event Flags
coinbase_deribit_ordersapi_sbe_v1_5_25.flags_multi_part_event_flags.parse = TvbRange.le_uint

-- Display: Flags Multi Part Event Flags
coinbase_deribit_ordersapi_sbe_v1_5_25.flags_multi_part_event_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Is Last Message flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Is Last Message"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Flags Multi Part Event Flags
coinbase_deribit_ordersapi_sbe_v1_5_25.flags_multi_part_event_flags.bits = function(range, value, packet, parent)

  -- Is Last Message: 1 Bit
  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.is_last_message, range, value)

  -- Reserved 2 To 8: 7 Bit
  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.reserved_2_to_8, range, value)
end

-- Dissect: Flags Multi Part Event Flags
coinbase_deribit_ordersapi_sbe_v1_5_25.flags_multi_part_event_flags.dissect = function(buffer, offset, packet, parent)
  local size = coinbase_deribit_ordersapi_sbe_v1_5_25.flags_multi_part_event_flags.size
  local range = buffer(offset, size)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.flags_multi_part_event_flags.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.flags_multi_part_event_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.flags_multi_part_event_flags, range, display)

  if show.structs then
    coinbase_deribit_ordersapi_sbe_v1_5_25.flags_multi_part_event_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Orders Canceled Message

coinbase_deribit_ordersapi_sbe_v1_5_25.orders_canceled_message = {}

-- Calculate size of: Orders Canceled Message
coinbase_deribit_ordersapi_sbe_v1_5_25.orders_canceled_message.size = function(buffer, offset)
  local index = 0

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.exec_id.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.flags_multi_part_event_flags.size

  local schema_version = buffer(offset - 26, 2):le_uint()

  if schema_version > 24 then
    index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_correlation_id.size

  end

  local schema_version = buffer(offset - 26, 2):le_uint()

  if schema_version > 24 then
    index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_api_key_id.size

  end

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.orders_canceled_message_orders_groups.size(buffer, offset + index)

  return index
end

-- Display: Orders Canceled Message
coinbase_deribit_ordersapi_sbe_v1_5_25.orders_canceled_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Orders Canceled Message
coinbase_deribit_ordersapi_sbe_v1_5_25.orders_canceled_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: TimestampNanos
  index, timestamp = coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp.dissect(buffer, index, packet, parent)

  -- Exec Id: EventId
  index, exec_id = coinbase_deribit_ordersapi_sbe_v1_5_25.exec_id.dissect(buffer, index, packet, parent)

  -- Flags Multi Part Event Flags: Struct of 2 fields
  index, flags_multi_part_event_flags = coinbase_deribit_ordersapi_sbe_v1_5_25.flags_multi_part_event_flags.dissect(buffer, index, packet, parent)

  -- Dependency element: Schema Version
  local schema_version = buffer(offset - 26, 2):le_uint()

  -- Runtime optional field: Cancel Correlation Id
  local cancel_correlation_id = nil

  local cancel_correlation_id_exists = schema_version > 24

  if cancel_correlation_id_exists then
    index, cancel_correlation_id = coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_correlation_id.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Cancel Api Key Id
  local cancel_api_key_id = nil

  local cancel_api_key_id_exists = schema_version > 24

  if cancel_api_key_id_exists then
    index, cancel_api_key_id = coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_api_key_id.dissect(buffer, index, packet, parent)
  end

  -- Orders Canceled Message Orders Groups: Struct of 2 fields
  index, orders_canceled_message_orders_groups = coinbase_deribit_ordersapi_sbe_v1_5_25.orders_canceled_message_orders_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Orders Canceled Message
coinbase_deribit_ordersapi_sbe_v1_5_25.orders_canceled_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.orders_canceled_message, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.orders_canceled_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.orders_canceled_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.orders_canceled_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Filled Message Legs Group: legs

coinbase_deribit_ordersapi_sbe_v1_5_25.order_filled_message_legs_group = {}

-- Size: Order Filled Message Legs Group
coinbase_deribit_ordersapi_sbe_v1_5_25.order_filled_message_legs_group.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.match_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.fill_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.price.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.fill_qty.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.leg_side.size

-- Display: Order Filled Message Legs Group
coinbase_deribit_ordersapi_sbe_v1_5_25.order_filled_message_legs_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Filled Message Legs Group
coinbase_deribit_ordersapi_sbe_v1_5_25.order_filled_message_legs_group.fields = function(buffer, offset, packet, parent, order_filled_message_legs_group_index)
  local index = offset

  -- Implicit Order Filled Message Legs Group Index
  if order_filled_message_legs_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.order_filled_message_legs_group_index, order_filled_message_legs_group_index)
    tree.set_generated(iteration)
  end

  -- Match Id: FillId
  index, match_id = coinbase_deribit_ordersapi_sbe_v1_5_25.match_id.dissect(buffer, index, packet, parent)

  -- Fill Id: FillId
  index, fill_id = coinbase_deribit_ordersapi_sbe_v1_5_25.fill_id.dissect(buffer, index, packet, parent)

  -- Price: Price9
  index, price = coinbase_deribit_ordersapi_sbe_v1_5_25.price.dissect(buffer, index, packet, parent)

  -- Fill Qty: Struct of 2 fields
  index, fill_qty = coinbase_deribit_ordersapi_sbe_v1_5_25.fill_qty.dissect(buffer, index, packet, parent)

  -- Leg Side: Side
  index, leg_side = coinbase_deribit_ordersapi_sbe_v1_5_25.leg_side.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Filled Message Legs Group
coinbase_deribit_ordersapi_sbe_v1_5_25.order_filled_message_legs_group.dissect = function(buffer, offset, packet, parent, order_filled_message_legs_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.order_filled_message_legs_group, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.order_filled_message_legs_group.fields(buffer, offset, packet, parent, order_filled_message_legs_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.order_filled_message_legs_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.order_filled_message_legs_group.fields(buffer, offset, packet, parent, order_filled_message_legs_group_index)
  end
end

-----------------------------------------------------------------------
-- Order Filled Message Legs Groups: legs Block

coinbase_deribit_ordersapi_sbe_v1_5_25.order_filled_message_legs_groups = {}

-- Calculate size of: Order Filled Message Legs Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.order_filled_message_legs_groups.size = function(buffer, offset)
  local index = 0

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.group_size_encoding.size

  -- Calculate field size from count
  local order_filled_message_legs_group_count = buffer(offset + index - 2, 2):le_uint()
  index = index + order_filled_message_legs_group_count * 34

  return index
end

-- Display: Order Filled Message Legs Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.order_filled_message_legs_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Filled Message Legs Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.order_filled_message_legs_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = coinbase_deribit_ordersapi_sbe_v1_5_25.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 2, 2):le_uint()

  -- Repeating: Order Filled Message Legs Group
  for order_filled_message_legs_group_index = 1, num_in_group do
    index, order_filled_message_legs_group = coinbase_deribit_ordersapi_sbe_v1_5_25.order_filled_message_legs_group.dissect(buffer, index, packet, parent, order_filled_message_legs_group_index)
  end

  return index
end

-- Dissect: Order Filled Message Legs Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.order_filled_message_legs_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.order_filled_message_legs_groups, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.order_filled_message_legs_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.order_filled_message_legs_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.order_filled_message_legs_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Flags Fill Flags: FillFlags bit set

coinbase_deribit_ordersapi_sbe_v1_5_25.flags_fill_flags = {}

-- Size: Flags Fill Flags
coinbase_deribit_ordersapi_sbe_v1_5_25.flags_fill_flags.size = 1

-- Parse: Flags Fill Flags
coinbase_deribit_ordersapi_sbe_v1_5_25.flags_fill_flags.parse = TvbRange.le_uint

-- Display: Flags Fill Flags
coinbase_deribit_ordersapi_sbe_v1_5_25.flags_fill_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Is Quote flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Is Quote"
  end
  -- Is Is Fully Filled flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Is Fully Filled"
  end
  -- Is Is Liquidation flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Is Liquidation"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Flags Fill Flags
coinbase_deribit_ordersapi_sbe_v1_5_25.flags_fill_flags.bits = function(range, value, packet, parent)

  -- Is Quote: 1 Bit
  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.is_quote, range, value)

  -- Is Fully Filled: 1 Bit
  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.is_fully_filled, range, value)

  -- Is Liquidation: 1 Bit
  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.is_liquidation, range, value)

  -- Reserved 4 To 8: 5 Bit
  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.reserved_4_to_8, range, value)
end

-- Dissect: Flags Fill Flags
coinbase_deribit_ordersapi_sbe_v1_5_25.flags_fill_flags.dissect = function(buffer, offset, packet, parent)
  local size = coinbase_deribit_ordersapi_sbe_v1_5_25.flags_fill_flags.size
  local range = buffer(offset, size)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.flags_fill_flags.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.flags_fill_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.flags_fill_flags, range, display)

  if show.structs then
    coinbase_deribit_ordersapi_sbe_v1_5_25.flags_fill_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Order Filled Message Fills Group: fills

coinbase_deribit_ordersapi_sbe_v1_5_25.order_filled_message_fills_group = {}

-- Size: Order Filled Message Fills Group
coinbase_deribit_ordersapi_sbe_v1_5_25.order_filled_message_fills_group.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.client_order_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.order_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.match_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.price.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.fill_qty.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.total_filled.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.side.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.flags_fill_flags.size

-- Display: Order Filled Message Fills Group
coinbase_deribit_ordersapi_sbe_v1_5_25.order_filled_message_fills_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Filled Message Fills Group
coinbase_deribit_ordersapi_sbe_v1_5_25.order_filled_message_fills_group.fields = function(buffer, offset, packet, parent, order_filled_message_fills_group_index)
  local index = offset

  -- Implicit Order Filled Message Fills Group Index
  if order_filled_message_fills_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.order_filled_message_fills_group_index, order_filled_message_fills_group_index)
    tree.set_generated(iteration)
  end

  -- Client Order Id: ClientOrderId
  index, client_order_id = coinbase_deribit_ordersapi_sbe_v1_5_25.client_order_id.dissect(buffer, index, packet, parent)

  -- Order Id: OrderId
  index, order_id = coinbase_deribit_ordersapi_sbe_v1_5_25.order_id.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id.dissect(buffer, index, packet, parent)

  -- Match Id: FillId
  index, match_id = coinbase_deribit_ordersapi_sbe_v1_5_25.match_id.dissect(buffer, index, packet, parent)

  -- Price: Price9
  index, price = coinbase_deribit_ordersapi_sbe_v1_5_25.price.dissect(buffer, index, packet, parent)

  -- Fill Qty: Struct of 2 fields
  index, fill_qty = coinbase_deribit_ordersapi_sbe_v1_5_25.fill_qty.dissect(buffer, index, packet, parent)

  -- Total Filled: Struct of 2 fields
  index, total_filled = coinbase_deribit_ordersapi_sbe_v1_5_25.total_filled.dissect(buffer, index, packet, parent)

  -- Side: Side
  index, side = coinbase_deribit_ordersapi_sbe_v1_5_25.side.dissect(buffer, index, packet, parent)

  -- Flags Fill Flags: Struct of 4 fields
  index, flags_fill_flags = coinbase_deribit_ordersapi_sbe_v1_5_25.flags_fill_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Filled Message Fills Group
coinbase_deribit_ordersapi_sbe_v1_5_25.order_filled_message_fills_group.dissect = function(buffer, offset, packet, parent, order_filled_message_fills_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.order_filled_message_fills_group, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.order_filled_message_fills_group.fields(buffer, offset, packet, parent, order_filled_message_fills_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.order_filled_message_fills_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.order_filled_message_fills_group.fields(buffer, offset, packet, parent, order_filled_message_fills_group_index)
  end
end

-----------------------------------------------------------------------
-- Order Filled Message Fills Groups: fills Block

coinbase_deribit_ordersapi_sbe_v1_5_25.order_filled_message_fills_groups = {}

-- Calculate size of: Order Filled Message Fills Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.order_filled_message_fills_groups.size = function(buffer, offset)
  local index = 0

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.group_size_encoding.size

  -- Calculate field size from count
  local order_filled_message_fills_group_count = buffer(offset + index - 2, 2):le_uint()
  index = index + order_filled_message_fills_group_count * 60

  return index
end

-- Display: Order Filled Message Fills Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.order_filled_message_fills_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Filled Message Fills Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.order_filled_message_fills_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = coinbase_deribit_ordersapi_sbe_v1_5_25.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 2, 2):le_uint()

  -- Repeating: Order Filled Message Fills Group
  for order_filled_message_fills_group_index = 1, num_in_group do
    index, order_filled_message_fills_group = coinbase_deribit_ordersapi_sbe_v1_5_25.order_filled_message_fills_group.dissect(buffer, index, packet, parent, order_filled_message_fills_group_index)
  end

  return index
end

-- Dissect: Order Filled Message Fills Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.order_filled_message_fills_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.order_filled_message_fills_groups, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.order_filled_message_fills_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.order_filled_message_fills_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.order_filled_message_fills_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Filled Message

coinbase_deribit_ordersapi_sbe_v1_5_25.order_filled_message = {}

-- Calculate size of: Order Filled Message
coinbase_deribit_ordersapi_sbe_v1_5_25.order_filled_message.size = function(buffer, offset)
  local index = 0

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.exec_id.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.order_filled_message_fills_groups.size(buffer, offset + index)

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.order_filled_message_legs_groups.size(buffer, offset + index)

  return index
end

-- Display: Order Filled Message
coinbase_deribit_ordersapi_sbe_v1_5_25.order_filled_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Filled Message
coinbase_deribit_ordersapi_sbe_v1_5_25.order_filled_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: TimestampNanos
  index, timestamp = coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp.dissect(buffer, index, packet, parent)

  -- Exec Id: EventId
  index, exec_id = coinbase_deribit_ordersapi_sbe_v1_5_25.exec_id.dissect(buffer, index, packet, parent)

  -- Order Filled Message Fills Groups: Struct of 2 fields
  index, order_filled_message_fills_groups = coinbase_deribit_ordersapi_sbe_v1_5_25.order_filled_message_fills_groups.dissect(buffer, index, packet, parent)

  -- Order Filled Message Legs Groups: Struct of 2 fields
  index, order_filled_message_legs_groups = coinbase_deribit_ordersapi_sbe_v1_5_25.order_filled_message_legs_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Filled Message
coinbase_deribit_ordersapi_sbe_v1_5_25.order_filled_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.order_filled_message, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.order_filled_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.order_filled_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.order_filled_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Get Orders Mmp Status Reject Message

coinbase_deribit_ordersapi_sbe_v1_5_25.get_orders_mmp_status_reject_message = {}

-- Size: Get Orders Mmp Status Reject Message
coinbase_deribit_ordersapi_sbe_v1_5_25.get_orders_mmp_status_reject_message.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.mmp_status_reject_reason.size

-- Display: Get Orders Mmp Status Reject Message
coinbase_deribit_ordersapi_sbe_v1_5_25.get_orders_mmp_status_reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Get Orders Mmp Status Reject Message
coinbase_deribit_ordersapi_sbe_v1_5_25.get_orders_mmp_status_reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: TimestampNanos
  index, timestamp = coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp.dissect(buffer, index, packet, parent)

  -- Correlation Id: int64
  index, correlation_id = coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.dissect(buffer, index, packet, parent)

  -- Mmp Status Reject Reason: MmpStatusRejectReason
  index, mmp_status_reject_reason = coinbase_deribit_ordersapi_sbe_v1_5_25.mmp_status_reject_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Get Orders Mmp Status Reject Message
coinbase_deribit_ordersapi_sbe_v1_5_25.get_orders_mmp_status_reject_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.get_orders_mmp_status_reject_message, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.get_orders_mmp_status_reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.get_orders_mmp_status_reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.get_orders_mmp_status_reject_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Get Orders Mmp Status Response Message

coinbase_deribit_ordersapi_sbe_v1_5_25.get_orders_mmp_status_response_message = {}

-- Size: Get Orders Mmp Status Response Message
coinbase_deribit_ordersapi_sbe_v1_5_25.get_orders_mmp_status_response_message.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.currency_pair_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.frozen_until_time.size

-- Display: Get Orders Mmp Status Response Message
coinbase_deribit_ordersapi_sbe_v1_5_25.get_orders_mmp_status_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Get Orders Mmp Status Response Message
coinbase_deribit_ordersapi_sbe_v1_5_25.get_orders_mmp_status_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: TimestampNanos
  index, timestamp = coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp.dissect(buffer, index, packet, parent)

  -- Correlation Id: int64
  index, correlation_id = coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.dissect(buffer, index, packet, parent)

  -- Currency Pair Id: CurrencyPairId
  index, currency_pair_id = coinbase_deribit_ordersapi_sbe_v1_5_25.currency_pair_id.dissect(buffer, index, packet, parent)

  -- Frozen Until Time: TimestampNanos
  index, frozen_until_time = coinbase_deribit_ordersapi_sbe_v1_5_25.frozen_until_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Get Orders Mmp Status Response Message
coinbase_deribit_ordersapi_sbe_v1_5_25.get_orders_mmp_status_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.get_orders_mmp_status_response_message, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.get_orders_mmp_status_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.get_orders_mmp_status_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.get_orders_mmp_status_response_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Get Mass Quote Mmp Status Reject Message

coinbase_deribit_ordersapi_sbe_v1_5_25.get_mass_quote_mmp_status_reject_message = {}

-- Size: Get Mass Quote Mmp Status Reject Message
coinbase_deribit_ordersapi_sbe_v1_5_25.get_mass_quote_mmp_status_reject_message.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.mmp_status_reject_reason.size

-- Display: Get Mass Quote Mmp Status Reject Message
coinbase_deribit_ordersapi_sbe_v1_5_25.get_mass_quote_mmp_status_reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Get Mass Quote Mmp Status Reject Message
coinbase_deribit_ordersapi_sbe_v1_5_25.get_mass_quote_mmp_status_reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: TimestampNanos
  index, timestamp = coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp.dissect(buffer, index, packet, parent)

  -- Correlation Id: int64
  index, correlation_id = coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.dissect(buffer, index, packet, parent)

  -- Mmp Status Reject Reason: MmpStatusRejectReason
  index, mmp_status_reject_reason = coinbase_deribit_ordersapi_sbe_v1_5_25.mmp_status_reject_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Get Mass Quote Mmp Status Reject Message
coinbase_deribit_ordersapi_sbe_v1_5_25.get_mass_quote_mmp_status_reject_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.get_mass_quote_mmp_status_reject_message, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.get_mass_quote_mmp_status_reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.get_mass_quote_mmp_status_reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.get_mass_quote_mmp_status_reject_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Get Mass Quote Mmp Status Response Message

coinbase_deribit_ordersapi_sbe_v1_5_25.get_mass_quote_mmp_status_response_message = {}

-- Size: Get Mass Quote Mmp Status Response Message
coinbase_deribit_ordersapi_sbe_v1_5_25.get_mass_quote_mmp_status_response_message.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.mmp_group_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.frozen_until_time.size

-- Display: Get Mass Quote Mmp Status Response Message
coinbase_deribit_ordersapi_sbe_v1_5_25.get_mass_quote_mmp_status_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Get Mass Quote Mmp Status Response Message
coinbase_deribit_ordersapi_sbe_v1_5_25.get_mass_quote_mmp_status_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: TimestampNanos
  index, timestamp = coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp.dissect(buffer, index, packet, parent)

  -- Correlation Id: int64
  index, correlation_id = coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.dissect(buffer, index, packet, parent)

  -- Mmp Group Id: int64
  index, mmp_group_id = coinbase_deribit_ordersapi_sbe_v1_5_25.mmp_group_id.dissect(buffer, index, packet, parent)

  -- Frozen Until Time: TimestampNanos
  index, frozen_until_time = coinbase_deribit_ordersapi_sbe_v1_5_25.frozen_until_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Get Mass Quote Mmp Status Response Message
coinbase_deribit_ordersapi_sbe_v1_5_25.get_mass_quote_mmp_status_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.get_mass_quote_mmp_status_response_message, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.get_mass_quote_mmp_status_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.get_mass_quote_mmp_status_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.get_mass_quote_mmp_status_response_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Details: details data struct

coinbase_deribit_ordersapi_sbe_v1_5_25.details = {}

-- Calculate size of: Details
coinbase_deribit_ordersapi_sbe_v1_5_25.details.size = function(buffer, offset)
  local index = 0

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.details_length.size

  local details_length = buffer(offset + 0, 1):uint()

  if details_length > 0 then
    -- Parse runtime size of: Details Data
    index = index + buffer(offset + index - 1, 1):uint()

  end

  return index
end

-- Display: Details
coinbase_deribit_ordersapi_sbe_v1_5_25.details.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return value
end

-- Dissect Fields: Details
coinbase_deribit_ordersapi_sbe_v1_5_25.details.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Details Length: uint8
  index, details_length = coinbase_deribit_ordersapi_sbe_v1_5_25.details_length.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Details Data
  local details_data = nil

  local details_data_exists = details_length > 0

  if details_data_exists then

    -- Runtime Size Of: Details Data
    index, details_data = coinbase_deribit_ordersapi_sbe_v1_5_25.details_data.dissect(buffer, index, packet, parent, details_length)
  end

  -- Composite value
  local details = details_data

  return index, details
end

-- Dissect: Details
coinbase_deribit_ordersapi_sbe_v1_5_25.details.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.details, buffer(offset, 0))
    local index, value = coinbase_deribit_ordersapi_sbe_v1_5_25.details.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.details.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.details.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mass Cancel Reject Message

coinbase_deribit_ordersapi_sbe_v1_5_25.mass_cancel_reject_message = {}

-- Calculate size of: Mass Cancel Reject Message
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_cancel_reject_message.size = function(buffer, offset)
  local index = 0

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.exec_id.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.mass_cancel_reject_reason.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.details.size(buffer, offset + index)

  return index
end

-- Display: Mass Cancel Reject Message
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_cancel_reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Cancel Reject Message
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_cancel_reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: TimestampNanos
  index, timestamp = coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp.dissect(buffer, index, packet, parent)

  -- Exec Id: EventId
  index, exec_id = coinbase_deribit_ordersapi_sbe_v1_5_25.exec_id.dissect(buffer, index, packet, parent)

  -- Correlation Id: int64
  index, correlation_id = coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.dissect(buffer, index, packet, parent)

  -- Mass Cancel Reject Reason: MassCancelRejectReason
  index, mass_cancel_reject_reason = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_cancel_reject_reason.dissect(buffer, index, packet, parent)

  -- Details: Struct of 2 fields
  index, details = coinbase_deribit_ordersapi_sbe_v1_5_25.details.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Cancel Reject Message
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_cancel_reject_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_cancel_reject_message, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_cancel_reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_cancel_reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.mass_cancel_reject_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mass Cancel Response Message

coinbase_deribit_ordersapi_sbe_v1_5_25.mass_cancel_response_message = {}

-- Size: Mass Cancel Response Message
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_cancel_response_message.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.exec_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.receive_time.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.total_order_count.size

-- Display: Mass Cancel Response Message
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_cancel_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Cancel Response Message
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_cancel_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: TimestampNanos
  index, timestamp = coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp.dissect(buffer, index, packet, parent)

  -- Exec Id: EventId
  index, exec_id = coinbase_deribit_ordersapi_sbe_v1_5_25.exec_id.dissect(buffer, index, packet, parent)

  -- Correlation Id: int64
  index, correlation_id = coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.dissect(buffer, index, packet, parent)

  -- Receive Time: TimestampNanos
  index, receive_time = coinbase_deribit_ordersapi_sbe_v1_5_25.receive_time.dissect(buffer, index, packet, parent)

  -- Total Order Count: int32
  index, total_order_count = coinbase_deribit_ordersapi_sbe_v1_5_25.total_order_count.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Cancel Response Message
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_cancel_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_cancel_response_message, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_cancel_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_cancel_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.mass_cancel_response_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mass Quote Reject Message

coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_reject_message = {}

-- Calculate size of: Mass Quote Reject Message
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_reject_message.size = function(buffer, offset)
  local index = 0

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.exec_id.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.quote_id.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.mmp_group_id.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_reject_reason.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.details.size(buffer, offset + index)

  return index
end

-- Display: Mass Quote Reject Message
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Quote Reject Message
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: TimestampNanos
  index, timestamp = coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp.dissect(buffer, index, packet, parent)

  -- Exec Id: EventId
  index, exec_id = coinbase_deribit_ordersapi_sbe_v1_5_25.exec_id.dissect(buffer, index, packet, parent)

  -- Quote Id: ClientOrderId
  index, quote_id = coinbase_deribit_ordersapi_sbe_v1_5_25.quote_id.dissect(buffer, index, packet, parent)

  -- Correlation Id: int64
  index, correlation_id = coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.dissect(buffer, index, packet, parent)

  -- Mmp Group Id: int64
  index, mmp_group_id = coinbase_deribit_ordersapi_sbe_v1_5_25.mmp_group_id.dissect(buffer, index, packet, parent)

  -- Mass Quote Reject Reason: MassQuoteRejectReason
  index, mass_quote_reject_reason = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_reject_reason.dissect(buffer, index, packet, parent)

  -- Details: Struct of 2 fields
  index, details = coinbase_deribit_ordersapi_sbe_v1_5_25.details.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Quote Reject Message
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_reject_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_reject_message, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_reject_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mass Quote Response Message Legs Group: legs

coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_legs_group = {}

-- Size: Mass Quote Response Message Legs Group
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_legs_group.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.match_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.fill_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.fill_price.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.fill_qty.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.leg_side.size

-- Display: Mass Quote Response Message Legs Group
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_legs_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Quote Response Message Legs Group
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_legs_group.fields = function(buffer, offset, packet, parent, mass_quote_response_message_legs_group_index)
  local index = offset

  -- Implicit Mass Quote Response Message Legs Group Index
  if mass_quote_response_message_legs_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_response_message_legs_group_index, mass_quote_response_message_legs_group_index)
    tree.set_generated(iteration)
  end

  -- Match Id: FillId
  index, match_id = coinbase_deribit_ordersapi_sbe_v1_5_25.match_id.dissect(buffer, index, packet, parent)

  -- Fill Id: FillId
  index, fill_id = coinbase_deribit_ordersapi_sbe_v1_5_25.fill_id.dissect(buffer, index, packet, parent)

  -- Fill Price: Price9
  index, fill_price = coinbase_deribit_ordersapi_sbe_v1_5_25.fill_price.dissect(buffer, index, packet, parent)

  -- Fill Qty: Struct of 2 fields
  index, fill_qty = coinbase_deribit_ordersapi_sbe_v1_5_25.fill_qty.dissect(buffer, index, packet, parent)

  -- Leg Side: Side
  index, leg_side = coinbase_deribit_ordersapi_sbe_v1_5_25.leg_side.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Quote Response Message Legs Group
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_legs_group.dissect = function(buffer, offset, packet, parent, mass_quote_response_message_legs_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_response_message_legs_group, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_legs_group.fields(buffer, offset, packet, parent, mass_quote_response_message_legs_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_legs_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_legs_group.fields(buffer, offset, packet, parent, mass_quote_response_message_legs_group_index)
  end
end

-----------------------------------------------------------------------
-- Mass Quote Response Message Legs Groups: legs Block

coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_legs_groups = {}

-- Calculate size of: Mass Quote Response Message Legs Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_legs_groups.size = function(buffer, offset)
  local index = 0

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.group_size_encoding.size

  -- Calculate field size from count
  local mass_quote_response_message_legs_group_count = buffer(offset + index - 2, 2):le_uint()
  index = index + mass_quote_response_message_legs_group_count * 34

  return index
end

-- Display: Mass Quote Response Message Legs Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_legs_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Quote Response Message Legs Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_legs_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = coinbase_deribit_ordersapi_sbe_v1_5_25.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 2, 2):le_uint()

  -- Repeating: Mass Quote Response Message Legs Group
  for mass_quote_response_message_legs_group_index = 1, num_in_group do
    index, mass_quote_response_message_legs_group = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_legs_group.dissect(buffer, index, packet, parent, mass_quote_response_message_legs_group_index)
  end

  return index
end

-- Dissect: Mass Quote Response Message Legs Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_legs_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_response_message_legs_groups, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_legs_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_legs_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_legs_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mass Quote Response Message Ask Fills Group: askFills

coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_ask_fills_group = {}

-- Size: Mass Quote Response Message Ask Fills Group
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_ask_fills_group.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.match_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.fill_price.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.fill_qty.size

-- Display: Mass Quote Response Message Ask Fills Group
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_ask_fills_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Quote Response Message Ask Fills Group
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_ask_fills_group.fields = function(buffer, offset, packet, parent, mass_quote_response_message_ask_fills_group_index)
  local index = offset

  -- Implicit Mass Quote Response Message Ask Fills Group Index
  if mass_quote_response_message_ask_fills_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_response_message_ask_fills_group_index, mass_quote_response_message_ask_fills_group_index)
    tree.set_generated(iteration)
  end

  -- Match Id: FillId
  index, match_id = coinbase_deribit_ordersapi_sbe_v1_5_25.match_id.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id.dissect(buffer, index, packet, parent)

  -- Fill Price: Price9
  index, fill_price = coinbase_deribit_ordersapi_sbe_v1_5_25.fill_price.dissect(buffer, index, packet, parent)

  -- Fill Qty: Struct of 2 fields
  index, fill_qty = coinbase_deribit_ordersapi_sbe_v1_5_25.fill_qty.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Quote Response Message Ask Fills Group
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_ask_fills_group.dissect = function(buffer, offset, packet, parent, mass_quote_response_message_ask_fills_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_response_message_ask_fills_group, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_ask_fills_group.fields(buffer, offset, packet, parent, mass_quote_response_message_ask_fills_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_ask_fills_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_ask_fills_group.fields(buffer, offset, packet, parent, mass_quote_response_message_ask_fills_group_index)
  end
end

-----------------------------------------------------------------------
-- Mass Quote Response Message Ask Fills Groups: askFills Block

coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_ask_fills_groups = {}

-- Calculate size of: Mass Quote Response Message Ask Fills Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_ask_fills_groups.size = function(buffer, offset)
  local index = 0

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.group_size_encoding.size

  -- Calculate field size from count
  local mass_quote_response_message_ask_fills_group_count = buffer(offset + index - 2, 2):le_uint()
  index = index + mass_quote_response_message_ask_fills_group_count * 33

  return index
end

-- Display: Mass Quote Response Message Ask Fills Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_ask_fills_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Quote Response Message Ask Fills Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_ask_fills_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = coinbase_deribit_ordersapi_sbe_v1_5_25.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 2, 2):le_uint()

  -- Repeating: Mass Quote Response Message Ask Fills Group
  for mass_quote_response_message_ask_fills_group_index = 1, num_in_group do
    index, mass_quote_response_message_ask_fills_group = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_ask_fills_group.dissect(buffer, index, packet, parent, mass_quote_response_message_ask_fills_group_index)
  end

  return index
end

-- Dissect: Mass Quote Response Message Ask Fills Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_ask_fills_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_response_message_ask_fills_groups, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_ask_fills_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_ask_fills_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_ask_fills_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mass Quote Response Message Bid Fills Group: bidFills

coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_bid_fills_group = {}

-- Size: Mass Quote Response Message Bid Fills Group
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_bid_fills_group.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.match_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.fill_price.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.fill_qty.size

-- Display: Mass Quote Response Message Bid Fills Group
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_bid_fills_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Quote Response Message Bid Fills Group
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_bid_fills_group.fields = function(buffer, offset, packet, parent, mass_quote_response_message_bid_fills_group_index)
  local index = offset

  -- Implicit Mass Quote Response Message Bid Fills Group Index
  if mass_quote_response_message_bid_fills_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_response_message_bid_fills_group_index, mass_quote_response_message_bid_fills_group_index)
    tree.set_generated(iteration)
  end

  -- Match Id: FillId
  index, match_id = coinbase_deribit_ordersapi_sbe_v1_5_25.match_id.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id.dissect(buffer, index, packet, parent)

  -- Fill Price: Price9
  index, fill_price = coinbase_deribit_ordersapi_sbe_v1_5_25.fill_price.dissect(buffer, index, packet, parent)

  -- Fill Qty: Struct of 2 fields
  index, fill_qty = coinbase_deribit_ordersapi_sbe_v1_5_25.fill_qty.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Quote Response Message Bid Fills Group
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_bid_fills_group.dissect = function(buffer, offset, packet, parent, mass_quote_response_message_bid_fills_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_response_message_bid_fills_group, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_bid_fills_group.fields(buffer, offset, packet, parent, mass_quote_response_message_bid_fills_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_bid_fills_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_bid_fills_group.fields(buffer, offset, packet, parent, mass_quote_response_message_bid_fills_group_index)
  end
end

-----------------------------------------------------------------------
-- Mass Quote Response Message Bid Fills Groups: bidFills Block

coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_bid_fills_groups = {}

-- Calculate size of: Mass Quote Response Message Bid Fills Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_bid_fills_groups.size = function(buffer, offset)
  local index = 0

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.group_size_encoding.size

  -- Calculate field size from count
  local mass_quote_response_message_bid_fills_group_count = buffer(offset + index - 2, 2):le_uint()
  index = index + mass_quote_response_message_bid_fills_group_count * 33

  return index
end

-- Display: Mass Quote Response Message Bid Fills Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_bid_fills_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Quote Response Message Bid Fills Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_bid_fills_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = coinbase_deribit_ordersapi_sbe_v1_5_25.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 2, 2):le_uint()

  -- Repeating: Mass Quote Response Message Bid Fills Group
  for mass_quote_response_message_bid_fills_group_index = 1, num_in_group do
    index, mass_quote_response_message_bid_fills_group = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_bid_fills_group.dissect(buffer, index, packet, parent, mass_quote_response_message_bid_fills_group_index)
  end

  return index
end

-- Dissect: Mass Quote Response Message Bid Fills Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_bid_fills_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_response_message_bid_fills_groups, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_bid_fills_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_bid_fills_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_bid_fills_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Ask Filled Qty: quotes

coinbase_deribit_ordersapi_sbe_v1_5_25.ask_filled_qty = {}

-- Size: Ask Filled Qty
coinbase_deribit_ordersapi_sbe_v1_5_25.ask_filled_qty.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.mantissa.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.exponent.size

-- Display: Ask Filled Qty
coinbase_deribit_ordersapi_sbe_v1_5_25.ask_filled_qty.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: Ask Filled Qty
coinbase_deribit_ordersapi_sbe_v1_5_25.ask_filled_qty.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mantissa: int64
  index, mantissa = coinbase_deribit_ordersapi_sbe_v1_5_25.mantissa.dissect(buffer, index, packet, parent)

  -- Exponent: int8
  index, exponent = coinbase_deribit_ordersapi_sbe_v1_5_25.exponent.dissect(buffer, index, packet, parent)

  -- Composite value
  local ask_filled_qty = mantissa:tonumber() * 10 ^ exponent

  return index, ask_filled_qty
end

-- Dissect: Ask Filled Qty
coinbase_deribit_ordersapi_sbe_v1_5_25.ask_filled_qty.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.ask_filled_qty, buffer(offset, 0))
    local index, value = coinbase_deribit_ordersapi_sbe_v1_5_25.ask_filled_qty.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.ask_filled_qty.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.ask_filled_qty.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Bid Filled Qty: quotes

coinbase_deribit_ordersapi_sbe_v1_5_25.bid_filled_qty = {}

-- Size: Bid Filled Qty
coinbase_deribit_ordersapi_sbe_v1_5_25.bid_filled_qty.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.mantissa.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.exponent.size

-- Display: Bid Filled Qty
coinbase_deribit_ordersapi_sbe_v1_5_25.bid_filled_qty.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: Bid Filled Qty
coinbase_deribit_ordersapi_sbe_v1_5_25.bid_filled_qty.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mantissa: int64
  index, mantissa = coinbase_deribit_ordersapi_sbe_v1_5_25.mantissa.dissect(buffer, index, packet, parent)

  -- Exponent: int8
  index, exponent = coinbase_deribit_ordersapi_sbe_v1_5_25.exponent.dissect(buffer, index, packet, parent)

  -- Composite value
  local bid_filled_qty = mantissa:tonumber() * 10 ^ exponent

  return index, bid_filled_qty
end

-- Dissect: Bid Filled Qty
coinbase_deribit_ordersapi_sbe_v1_5_25.bid_filled_qty.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.bid_filled_qty, buffer(offset, 0))
    local index, value = coinbase_deribit_ordersapi_sbe_v1_5_25.bid_filled_qty.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.bid_filled_qty.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.bid_filled_qty.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Ask Qty: quotes

coinbase_deribit_ordersapi_sbe_v1_5_25.ask_qty = {}

-- Size: Ask Qty
coinbase_deribit_ordersapi_sbe_v1_5_25.ask_qty.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.mantissa.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.exponent.size

-- Display: Ask Qty
coinbase_deribit_ordersapi_sbe_v1_5_25.ask_qty.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: Ask Qty
coinbase_deribit_ordersapi_sbe_v1_5_25.ask_qty.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mantissa: int64
  index, mantissa = coinbase_deribit_ordersapi_sbe_v1_5_25.mantissa.dissect(buffer, index, packet, parent)

  -- Exponent: int8
  index, exponent = coinbase_deribit_ordersapi_sbe_v1_5_25.exponent.dissect(buffer, index, packet, parent)

  -- Composite value
  local ask_qty = mantissa:tonumber() * 10 ^ exponent

  return index, ask_qty
end

-- Dissect: Ask Qty
coinbase_deribit_ordersapi_sbe_v1_5_25.ask_qty.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.ask_qty, buffer(offset, 0))
    local index, value = coinbase_deribit_ordersapi_sbe_v1_5_25.ask_qty.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.ask_qty.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.ask_qty.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Bid Qty: quotes

coinbase_deribit_ordersapi_sbe_v1_5_25.bid_qty = {}

-- Size: Bid Qty
coinbase_deribit_ordersapi_sbe_v1_5_25.bid_qty.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.mantissa.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.exponent.size

-- Display: Bid Qty
coinbase_deribit_ordersapi_sbe_v1_5_25.bid_qty.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: Bid Qty
coinbase_deribit_ordersapi_sbe_v1_5_25.bid_qty.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mantissa: int64
  index, mantissa = coinbase_deribit_ordersapi_sbe_v1_5_25.mantissa.dissect(buffer, index, packet, parent)

  -- Exponent: int8
  index, exponent = coinbase_deribit_ordersapi_sbe_v1_5_25.exponent.dissect(buffer, index, packet, parent)

  -- Composite value
  local bid_qty = mantissa:tonumber() * 10 ^ exponent

  return index, bid_qty
end

-- Dissect: Bid Qty
coinbase_deribit_ordersapi_sbe_v1_5_25.bid_qty.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.bid_qty, buffer(offset, 0))
    local index, value = coinbase_deribit_ordersapi_sbe_v1_5_25.bid_qty.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.bid_qty.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.bid_qty.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mass Quote Response Message Quotes Group: quotes

coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_quotes_group = {}

-- Size: Mass Quote Response Message Quotes Group
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_quotes_group.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.bid_order_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.ask_order_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.bid_price.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.ask_price.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.bid_qty.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.ask_qty.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.bid_filled_qty.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.ask_filled_qty.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.bid_status.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.ask_status.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.bid_reject_reason.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.ask_reject_reason.size

-- Display: Mass Quote Response Message Quotes Group
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_quotes_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Quote Response Message Quotes Group
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_quotes_group.fields = function(buffer, offset, packet, parent, mass_quote_response_message_quotes_group_index)
  local index = offset

  -- Implicit Mass Quote Response Message Quotes Group Index
  if mass_quote_response_message_quotes_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_response_message_quotes_group_index, mass_quote_response_message_quotes_group_index)
    tree.set_generated(iteration)
  end

  -- Instrument Id: InstrumentId
  index, instrument_id = coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id.dissect(buffer, index, packet, parent)

  -- Bid Order Id: OrderId
  index, bid_order_id = coinbase_deribit_ordersapi_sbe_v1_5_25.bid_order_id.dissect(buffer, index, packet, parent)

  -- Ask Order Id: OrderId
  index, ask_order_id = coinbase_deribit_ordersapi_sbe_v1_5_25.ask_order_id.dissect(buffer, index, packet, parent)

  -- Bid Price: Price9
  index, bid_price = coinbase_deribit_ordersapi_sbe_v1_5_25.bid_price.dissect(buffer, index, packet, parent)

  -- Ask Price: Price9
  index, ask_price = coinbase_deribit_ordersapi_sbe_v1_5_25.ask_price.dissect(buffer, index, packet, parent)

  -- Bid Qty: Struct of 2 fields
  index, bid_qty = coinbase_deribit_ordersapi_sbe_v1_5_25.bid_qty.dissect(buffer, index, packet, parent)

  -- Ask Qty: Struct of 2 fields
  index, ask_qty = coinbase_deribit_ordersapi_sbe_v1_5_25.ask_qty.dissect(buffer, index, packet, parent)

  -- Bid Filled Qty: Struct of 2 fields
  index, bid_filled_qty = coinbase_deribit_ordersapi_sbe_v1_5_25.bid_filled_qty.dissect(buffer, index, packet, parent)

  -- Ask Filled Qty: Struct of 2 fields
  index, ask_filled_qty = coinbase_deribit_ordersapi_sbe_v1_5_25.ask_filled_qty.dissect(buffer, index, packet, parent)

  -- Bid Status: QuoteStatus
  index, bid_status = coinbase_deribit_ordersapi_sbe_v1_5_25.bid_status.dissect(buffer, index, packet, parent)

  -- Ask Status: QuoteStatus
  index, ask_status = coinbase_deribit_ordersapi_sbe_v1_5_25.ask_status.dissect(buffer, index, packet, parent)

  -- Bid Reject Reason: OrderRejectReason
  index, bid_reject_reason = coinbase_deribit_ordersapi_sbe_v1_5_25.bid_reject_reason.dissect(buffer, index, packet, parent)

  -- Ask Reject Reason: OrderRejectReason
  index, ask_reject_reason = coinbase_deribit_ordersapi_sbe_v1_5_25.ask_reject_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Quote Response Message Quotes Group
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_quotes_group.dissect = function(buffer, offset, packet, parent, mass_quote_response_message_quotes_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_response_message_quotes_group, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_quotes_group.fields(buffer, offset, packet, parent, mass_quote_response_message_quotes_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_quotes_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_quotes_group.fields(buffer, offset, packet, parent, mass_quote_response_message_quotes_group_index)
  end
end

-----------------------------------------------------------------------
-- Mass Quote Response Message Quotes Groups: quotes Block

coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_quotes_groups = {}

-- Calculate size of: Mass Quote Response Message Quotes Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_quotes_groups.size = function(buffer, offset)
  local index = 0

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.group_size_encoding.size

  -- Calculate field size from count
  local mass_quote_response_message_quotes_group_count = buffer(offset + index - 2, 2):le_uint()
  index = index + mass_quote_response_message_quotes_group_count * 80

  return index
end

-- Display: Mass Quote Response Message Quotes Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_quotes_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Quote Response Message Quotes Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_quotes_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = coinbase_deribit_ordersapi_sbe_v1_5_25.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 2, 2):le_uint()

  -- Repeating: Mass Quote Response Message Quotes Group
  for mass_quote_response_message_quotes_group_index = 1, num_in_group do
    index, mass_quote_response_message_quotes_group = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_quotes_group.dissect(buffer, index, packet, parent, mass_quote_response_message_quotes_group_index)
  end

  return index
end

-- Dissect: Mass Quote Response Message Quotes Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_quotes_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_response_message_quotes_groups, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_quotes_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_quotes_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_quotes_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mass Quote Response Message

coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message = {}

-- Calculate size of: Mass Quote Response Message
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message.size = function(buffer, offset)
  local index = 0

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.exec_id.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.quote_id.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.mmp_group_id.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.receive_time.size

  local schema_version = buffer(offset - 26, 2):le_uint()

  if schema_version > 23 then
    index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.message_flags.size

  end

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_quotes_groups.size(buffer, offset + index)

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_bid_fills_groups.size(buffer, offset + index)

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_ask_fills_groups.size(buffer, offset + index)

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_legs_groups.size(buffer, offset + index)

  return index
end

-- Display: Mass Quote Response Message
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Quote Response Message
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: TimestampNanos
  index, timestamp = coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp.dissect(buffer, index, packet, parent)

  -- Exec Id: EventId
  index, exec_id = coinbase_deribit_ordersapi_sbe_v1_5_25.exec_id.dissect(buffer, index, packet, parent)

  -- Quote Id: ClientOrderId
  index, quote_id = coinbase_deribit_ordersapi_sbe_v1_5_25.quote_id.dissect(buffer, index, packet, parent)

  -- Correlation Id: int64
  index, correlation_id = coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.dissect(buffer, index, packet, parent)

  -- Mmp Group Id: int64
  index, mmp_group_id = coinbase_deribit_ordersapi_sbe_v1_5_25.mmp_group_id.dissect(buffer, index, packet, parent)

  -- Receive Time: TimestampNanos
  index, receive_time = coinbase_deribit_ordersapi_sbe_v1_5_25.receive_time.dissect(buffer, index, packet, parent)

  -- Dependency element: Schema Version
  local schema_version = buffer(offset - 26, 2):le_uint()

  -- Runtime optional field: Message Flags
  local message_flags = nil

  local message_flags_exists = schema_version > 23

  if message_flags_exists then

    -- Message Flags: Struct of 2 fields
    index, message_flags = coinbase_deribit_ordersapi_sbe_v1_5_25.message_flags.dissect(buffer, index, packet, parent)
  end

  -- Mass Quote Response Message Quotes Groups: Struct of 2 fields
  index, mass_quote_response_message_quotes_groups = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_quotes_groups.dissect(buffer, index, packet, parent)

  -- Mass Quote Response Message Bid Fills Groups: Struct of 2 fields
  index, mass_quote_response_message_bid_fills_groups = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_bid_fills_groups.dissect(buffer, index, packet, parent)

  -- Mass Quote Response Message Ask Fills Groups: Struct of 2 fields
  index, mass_quote_response_message_ask_fills_groups = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_ask_fills_groups.dissect(buffer, index, packet, parent)

  -- Mass Quote Response Message Legs Groups: Struct of 2 fields
  index, mass_quote_response_message_legs_groups = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message_legs_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Quote Response Message
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_response_message, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Cancel Order Reject Message

coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_order_reject_message = {}

-- Calculate size of: Cancel Order Reject Message
coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_order_reject_message.size = function(buffer, offset)
  local index = 0

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.exec_id.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.client_order_id.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.order_id_optional.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_order_reject_reason.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.details.size(buffer, offset + index)

  return index
end

-- Display: Cancel Order Reject Message
coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_order_reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cancel Order Reject Message
coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_order_reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: TimestampNanos
  index, timestamp = coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp.dissect(buffer, index, packet, parent)

  -- Exec Id: EventId
  index, exec_id = coinbase_deribit_ordersapi_sbe_v1_5_25.exec_id.dissect(buffer, index, packet, parent)

  -- Client Order Id: ClientOrderId
  index, client_order_id = coinbase_deribit_ordersapi_sbe_v1_5_25.client_order_id.dissect(buffer, index, packet, parent)

  -- Correlation Id: int64
  index, correlation_id = coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.dissect(buffer, index, packet, parent)

  -- Order Id Optional: OrderId
  index, order_id_optional = coinbase_deribit_ordersapi_sbe_v1_5_25.order_id_optional.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id.dissect(buffer, index, packet, parent)

  -- Cancel Order Reject Reason: CancelOrderRejectReason
  index, cancel_order_reject_reason = coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_order_reject_reason.dissect(buffer, index, packet, parent)

  -- Details: Struct of 2 fields
  index, details = coinbase_deribit_ordersapi_sbe_v1_5_25.details.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Cancel Order Reject Message
coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_order_reject_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.cancel_order_reject_message, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_order_reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_order_reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_order_reject_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Cancel Order Response Message

coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_order_response_message = {}

-- Size: Cancel Order Response Message
coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_order_response_message.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.exec_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.client_order_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.order_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.receive_time.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.quantity.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.total_filled.size

-- Display: Cancel Order Response Message
coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_order_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cancel Order Response Message
coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_order_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: TimestampNanos
  index, timestamp = coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp.dissect(buffer, index, packet, parent)

  -- Exec Id: EventId
  index, exec_id = coinbase_deribit_ordersapi_sbe_v1_5_25.exec_id.dissect(buffer, index, packet, parent)

  -- Client Order Id: ClientOrderId
  index, client_order_id = coinbase_deribit_ordersapi_sbe_v1_5_25.client_order_id.dissect(buffer, index, packet, parent)

  -- Correlation Id: int64
  index, correlation_id = coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.dissect(buffer, index, packet, parent)

  -- Order Id: OrderId
  index, order_id = coinbase_deribit_ordersapi_sbe_v1_5_25.order_id.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id.dissect(buffer, index, packet, parent)

  -- Receive Time: TimestampNanos
  index, receive_time = coinbase_deribit_ordersapi_sbe_v1_5_25.receive_time.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Quantity
  local quantity = nil

  local quantity_exists = index < buffer:len()

  if quantity_exists then
    index, quantity = coinbase_deribit_ordersapi_sbe_v1_5_25.quantity.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Total Filled
  local total_filled = nil

  local total_filled_exists = index < buffer:len()

  if total_filled_exists then
    index, total_filled = coinbase_deribit_ordersapi_sbe_v1_5_25.total_filled.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Cancel Order Response Message
coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_order_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.cancel_order_response_message, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_order_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_order_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_order_response_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Amend Order Reject Message

coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_reject_message = {}

-- Calculate size of: Amend Order Reject Message
coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_reject_message.size = function(buffer, offset)
  local index = 0

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.exec_id.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.client_order_id.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.order_id.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.order_reject_reason.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.details.size(buffer, offset + index)

  return index
end

-- Display: Amend Order Reject Message
coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Amend Order Reject Message
coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: TimestampNanos
  index, timestamp = coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp.dissect(buffer, index, packet, parent)

  -- Exec Id: EventId
  index, exec_id = coinbase_deribit_ordersapi_sbe_v1_5_25.exec_id.dissect(buffer, index, packet, parent)

  -- Client Order Id: ClientOrderId
  index, client_order_id = coinbase_deribit_ordersapi_sbe_v1_5_25.client_order_id.dissect(buffer, index, packet, parent)

  -- Correlation Id: int64
  index, correlation_id = coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.dissect(buffer, index, packet, parent)

  -- Order Id: OrderId
  index, order_id = coinbase_deribit_ordersapi_sbe_v1_5_25.order_id.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id.dissect(buffer, index, packet, parent)

  -- Order Reject Reason: OrderRejectReason
  index, order_reject_reason = coinbase_deribit_ordersapi_sbe_v1_5_25.order_reject_reason.dissect(buffer, index, packet, parent)

  -- Details: Struct of 2 fields
  index, details = coinbase_deribit_ordersapi_sbe_v1_5_25.details.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Amend Order Reject Message
coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_reject_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.amend_order_reject_message, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_reject_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Amend Order Response Message Legs Group: legs

coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_response_message_legs_group = {}

-- Size: Amend Order Response Message Legs Group
coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_response_message_legs_group.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.match_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.fill_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.fill_price.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.fill_qty.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.leg_side.size

-- Display: Amend Order Response Message Legs Group
coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_response_message_legs_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Amend Order Response Message Legs Group
coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_response_message_legs_group.fields = function(buffer, offset, packet, parent, amend_order_response_message_legs_group_index)
  local index = offset

  -- Implicit Amend Order Response Message Legs Group Index
  if amend_order_response_message_legs_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.amend_order_response_message_legs_group_index, amend_order_response_message_legs_group_index)
    tree.set_generated(iteration)
  end

  -- Match Id: FillId
  index, match_id = coinbase_deribit_ordersapi_sbe_v1_5_25.match_id.dissect(buffer, index, packet, parent)

  -- Fill Id: FillId
  index, fill_id = coinbase_deribit_ordersapi_sbe_v1_5_25.fill_id.dissect(buffer, index, packet, parent)

  -- Fill Price: Price9
  index, fill_price = coinbase_deribit_ordersapi_sbe_v1_5_25.fill_price.dissect(buffer, index, packet, parent)

  -- Fill Qty: Struct of 2 fields
  index, fill_qty = coinbase_deribit_ordersapi_sbe_v1_5_25.fill_qty.dissect(buffer, index, packet, parent)

  -- Leg Side: Side
  index, leg_side = coinbase_deribit_ordersapi_sbe_v1_5_25.leg_side.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Amend Order Response Message Legs Group
coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_response_message_legs_group.dissect = function(buffer, offset, packet, parent, amend_order_response_message_legs_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.amend_order_response_message_legs_group, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_response_message_legs_group.fields(buffer, offset, packet, parent, amend_order_response_message_legs_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_response_message_legs_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_response_message_legs_group.fields(buffer, offset, packet, parent, amend_order_response_message_legs_group_index)
  end
end

-----------------------------------------------------------------------
-- Amend Order Response Message Legs Groups: legs Block

coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_response_message_legs_groups = {}

-- Calculate size of: Amend Order Response Message Legs Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_response_message_legs_groups.size = function(buffer, offset)
  local index = 0

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.group_size_encoding.size

  -- Calculate field size from count
  local amend_order_response_message_legs_group_count = buffer(offset + index - 2, 2):le_uint()
  index = index + amend_order_response_message_legs_group_count * 34

  return index
end

-- Display: Amend Order Response Message Legs Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_response_message_legs_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Amend Order Response Message Legs Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_response_message_legs_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = coinbase_deribit_ordersapi_sbe_v1_5_25.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 2, 2):le_uint()

  -- Repeating: Amend Order Response Message Legs Group
  for amend_order_response_message_legs_group_index = 1, num_in_group do
    index, amend_order_response_message_legs_group = coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_response_message_legs_group.dissect(buffer, index, packet, parent, amend_order_response_message_legs_group_index)
  end

  return index
end

-- Dissect: Amend Order Response Message Legs Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_response_message_legs_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.amend_order_response_message_legs_groups, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_response_message_legs_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_response_message_legs_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_response_message_legs_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Amend Order Response Message Fills Group: fills

coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_response_message_fills_group = {}

-- Size: Amend Order Response Message Fills Group
coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_response_message_fills_group.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.match_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.fill_price.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.fill_qty.size

-- Display: Amend Order Response Message Fills Group
coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_response_message_fills_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Amend Order Response Message Fills Group
coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_response_message_fills_group.fields = function(buffer, offset, packet, parent, amend_order_response_message_fills_group_index)
  local index = offset

  -- Implicit Amend Order Response Message Fills Group Index
  if amend_order_response_message_fills_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.amend_order_response_message_fills_group_index, amend_order_response_message_fills_group_index)
    tree.set_generated(iteration)
  end

  -- Match Id: FillId
  index, match_id = coinbase_deribit_ordersapi_sbe_v1_5_25.match_id.dissect(buffer, index, packet, parent)

  -- Fill Price: Price9
  index, fill_price = coinbase_deribit_ordersapi_sbe_v1_5_25.fill_price.dissect(buffer, index, packet, parent)

  -- Fill Qty: Struct of 2 fields
  index, fill_qty = coinbase_deribit_ordersapi_sbe_v1_5_25.fill_qty.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Amend Order Response Message Fills Group
coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_response_message_fills_group.dissect = function(buffer, offset, packet, parent, amend_order_response_message_fills_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.amend_order_response_message_fills_group, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_response_message_fills_group.fields(buffer, offset, packet, parent, amend_order_response_message_fills_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_response_message_fills_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_response_message_fills_group.fields(buffer, offset, packet, parent, amend_order_response_message_fills_group_index)
  end
end

-----------------------------------------------------------------------
-- Amend Order Response Message Fills Groups: fills Block

coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_response_message_fills_groups = {}

-- Calculate size of: Amend Order Response Message Fills Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_response_message_fills_groups.size = function(buffer, offset)
  local index = 0

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.group_size_encoding.size

  -- Calculate field size from count
  local amend_order_response_message_fills_group_count = buffer(offset + index - 2, 2):le_uint()
  index = index + amend_order_response_message_fills_group_count * 25

  return index
end

-- Display: Amend Order Response Message Fills Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_response_message_fills_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Amend Order Response Message Fills Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_response_message_fills_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = coinbase_deribit_ordersapi_sbe_v1_5_25.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 2, 2):le_uint()

  -- Repeating: Amend Order Response Message Fills Group
  for amend_order_response_message_fills_group_index = 1, num_in_group do
    index, amend_order_response_message_fills_group = coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_response_message_fills_group.dissect(buffer, index, packet, parent, amend_order_response_message_fills_group_index)
  end

  return index
end

-- Dissect: Amend Order Response Message Fills Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_response_message_fills_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.amend_order_response_message_fills_groups, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_response_message_fills_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_response_message_fills_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_response_message_fills_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Amend Order Response Message

coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_response_message = {}

-- Calculate size of: Amend Order Response Message
coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_response_message.size = function(buffer, offset)
  local index = 0

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.exec_id.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.client_order_id.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.order_id.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.price.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.quantity.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.total_filled.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.visible_qty.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.receive_time.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.status.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_reason.size

  local schema_version = buffer(offset - 26, 2):le_uint()

  if schema_version > 23 then
    index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.message_flags.size

  end

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_response_message_fills_groups.size(buffer, offset + index)

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_response_message_legs_groups.size(buffer, offset + index)

  return index
end

-- Display: Amend Order Response Message
coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Amend Order Response Message
coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: TimestampNanos
  index, timestamp = coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp.dissect(buffer, index, packet, parent)

  -- Exec Id: EventId
  index, exec_id = coinbase_deribit_ordersapi_sbe_v1_5_25.exec_id.dissect(buffer, index, packet, parent)

  -- Client Order Id: ClientOrderId
  index, client_order_id = coinbase_deribit_ordersapi_sbe_v1_5_25.client_order_id.dissect(buffer, index, packet, parent)

  -- Correlation Id: int64
  index, correlation_id = coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.dissect(buffer, index, packet, parent)

  -- Order Id: OrderId
  index, order_id = coinbase_deribit_ordersapi_sbe_v1_5_25.order_id.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id.dissect(buffer, index, packet, parent)

  -- Price: Price9
  index, price = coinbase_deribit_ordersapi_sbe_v1_5_25.price.dissect(buffer, index, packet, parent)

  -- Quantity: Struct of 2 fields
  index, quantity = coinbase_deribit_ordersapi_sbe_v1_5_25.quantity.dissect(buffer, index, packet, parent)

  -- Total Filled: Struct of 2 fields
  index, total_filled = coinbase_deribit_ordersapi_sbe_v1_5_25.total_filled.dissect(buffer, index, packet, parent)

  -- Visible Qty: Struct of 2 fields
  index, visible_qty = coinbase_deribit_ordersapi_sbe_v1_5_25.visible_qty.dissect(buffer, index, packet, parent)

  -- Receive Time: TimestampNanos
  index, receive_time = coinbase_deribit_ordersapi_sbe_v1_5_25.receive_time.dissect(buffer, index, packet, parent)

  -- Status: OrderStatus
  index, status = coinbase_deribit_ordersapi_sbe_v1_5_25.status.dissect(buffer, index, packet, parent)

  -- Cancel Reason: CancelReason
  index, cancel_reason = coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_reason.dissect(buffer, index, packet, parent)

  -- Dependency element: Schema Version
  local schema_version = buffer(offset - 26, 2):le_uint()

  -- Runtime optional field: Message Flags
  local message_flags = nil

  local message_flags_exists = schema_version > 23

  if message_flags_exists then

    -- Message Flags: Struct of 2 fields
    index, message_flags = coinbase_deribit_ordersapi_sbe_v1_5_25.message_flags.dissect(buffer, index, packet, parent)
  end

  -- Amend Order Response Message Fills Groups: Struct of 2 fields
  index, amend_order_response_message_fills_groups = coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_response_message_fills_groups.dissect(buffer, index, packet, parent)

  -- Amend Order Response Message Legs Groups: Struct of 2 fields
  index, amend_order_response_message_legs_groups = coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_response_message_legs_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Amend Order Response Message
coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.amend_order_response_message, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_response_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- New Order Reject Message

coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_reject_message = {}

-- Calculate size of: New Order Reject Message
coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_reject_message.size = function(buffer, offset)
  local index = 0

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.exec_id.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.client_order_id.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.order_id.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.order_reject_reason.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.details.size(buffer, offset + index)

  return index
end

-- Display: New Order Reject Message
coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Order Reject Message
coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: TimestampNanos
  index, timestamp = coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp.dissect(buffer, index, packet, parent)

  -- Exec Id: EventId
  index, exec_id = coinbase_deribit_ordersapi_sbe_v1_5_25.exec_id.dissect(buffer, index, packet, parent)

  -- Client Order Id: ClientOrderId
  index, client_order_id = coinbase_deribit_ordersapi_sbe_v1_5_25.client_order_id.dissect(buffer, index, packet, parent)

  -- Correlation Id: int64
  index, correlation_id = coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.dissect(buffer, index, packet, parent)

  -- Order Id: OrderId
  index, order_id = coinbase_deribit_ordersapi_sbe_v1_5_25.order_id.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id.dissect(buffer, index, packet, parent)

  -- Order Reject Reason: OrderRejectReason
  index, order_reject_reason = coinbase_deribit_ordersapi_sbe_v1_5_25.order_reject_reason.dissect(buffer, index, packet, parent)

  -- Details: Struct of 2 fields
  index, details = coinbase_deribit_ordersapi_sbe_v1_5_25.details.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: New Order Reject Message
coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_reject_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.new_order_reject_message, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_reject_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- New Order Response Message Legs Group: legs

coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_response_message_legs_group = {}

-- Size: New Order Response Message Legs Group
coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_response_message_legs_group.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.match_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.fill_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.fill_price.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.fill_qty.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.leg_side.size

-- Display: New Order Response Message Legs Group
coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_response_message_legs_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Order Response Message Legs Group
coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_response_message_legs_group.fields = function(buffer, offset, packet, parent, new_order_response_message_legs_group_index)
  local index = offset

  -- Implicit New Order Response Message Legs Group Index
  if new_order_response_message_legs_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.new_order_response_message_legs_group_index, new_order_response_message_legs_group_index)
    tree.set_generated(iteration)
  end

  -- Match Id: FillId
  index, match_id = coinbase_deribit_ordersapi_sbe_v1_5_25.match_id.dissect(buffer, index, packet, parent)

  -- Fill Id: FillId
  index, fill_id = coinbase_deribit_ordersapi_sbe_v1_5_25.fill_id.dissect(buffer, index, packet, parent)

  -- Fill Price: Price9
  index, fill_price = coinbase_deribit_ordersapi_sbe_v1_5_25.fill_price.dissect(buffer, index, packet, parent)

  -- Fill Qty: Struct of 2 fields
  index, fill_qty = coinbase_deribit_ordersapi_sbe_v1_5_25.fill_qty.dissect(buffer, index, packet, parent)

  -- Leg Side: Side
  index, leg_side = coinbase_deribit_ordersapi_sbe_v1_5_25.leg_side.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: New Order Response Message Legs Group
coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_response_message_legs_group.dissect = function(buffer, offset, packet, parent, new_order_response_message_legs_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.new_order_response_message_legs_group, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_response_message_legs_group.fields(buffer, offset, packet, parent, new_order_response_message_legs_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_response_message_legs_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_response_message_legs_group.fields(buffer, offset, packet, parent, new_order_response_message_legs_group_index)
  end
end

-----------------------------------------------------------------------
-- New Order Response Message Legs Groups: legs Block

coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_response_message_legs_groups = {}

-- Calculate size of: New Order Response Message Legs Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_response_message_legs_groups.size = function(buffer, offset)
  local index = 0

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.group_size_encoding.size

  -- Calculate field size from count
  local new_order_response_message_legs_group_count = buffer(offset + index - 2, 2):le_uint()
  index = index + new_order_response_message_legs_group_count * 34

  return index
end

-- Display: New Order Response Message Legs Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_response_message_legs_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Order Response Message Legs Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_response_message_legs_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = coinbase_deribit_ordersapi_sbe_v1_5_25.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 2, 2):le_uint()

  -- Repeating: New Order Response Message Legs Group
  for new_order_response_message_legs_group_index = 1, num_in_group do
    index, new_order_response_message_legs_group = coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_response_message_legs_group.dissect(buffer, index, packet, parent, new_order_response_message_legs_group_index)
  end

  return index
end

-- Dissect: New Order Response Message Legs Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_response_message_legs_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.new_order_response_message_legs_groups, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_response_message_legs_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_response_message_legs_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_response_message_legs_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- New Order Response Message Fills Group: fills

coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_response_message_fills_group = {}

-- Size: New Order Response Message Fills Group
coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_response_message_fills_group.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.match_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.fill_price.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.fill_qty.size

-- Display: New Order Response Message Fills Group
coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_response_message_fills_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Order Response Message Fills Group
coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_response_message_fills_group.fields = function(buffer, offset, packet, parent, new_order_response_message_fills_group_index)
  local index = offset

  -- Implicit New Order Response Message Fills Group Index
  if new_order_response_message_fills_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.new_order_response_message_fills_group_index, new_order_response_message_fills_group_index)
    tree.set_generated(iteration)
  end

  -- Match Id: FillId
  index, match_id = coinbase_deribit_ordersapi_sbe_v1_5_25.match_id.dissect(buffer, index, packet, parent)

  -- Fill Price: Price9
  index, fill_price = coinbase_deribit_ordersapi_sbe_v1_5_25.fill_price.dissect(buffer, index, packet, parent)

  -- Fill Qty: Struct of 2 fields
  index, fill_qty = coinbase_deribit_ordersapi_sbe_v1_5_25.fill_qty.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: New Order Response Message Fills Group
coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_response_message_fills_group.dissect = function(buffer, offset, packet, parent, new_order_response_message_fills_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.new_order_response_message_fills_group, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_response_message_fills_group.fields(buffer, offset, packet, parent, new_order_response_message_fills_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_response_message_fills_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_response_message_fills_group.fields(buffer, offset, packet, parent, new_order_response_message_fills_group_index)
  end
end

-----------------------------------------------------------------------
-- New Order Response Message Fills Groups: fills Block

coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_response_message_fills_groups = {}

-- Calculate size of: New Order Response Message Fills Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_response_message_fills_groups.size = function(buffer, offset)
  local index = 0

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.group_size_encoding.size

  -- Calculate field size from count
  local new_order_response_message_fills_group_count = buffer(offset + index - 2, 2):le_uint()
  index = index + new_order_response_message_fills_group_count * 25

  return index
end

-- Display: New Order Response Message Fills Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_response_message_fills_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Order Response Message Fills Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_response_message_fills_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = coinbase_deribit_ordersapi_sbe_v1_5_25.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 2, 2):le_uint()

  -- Repeating: New Order Response Message Fills Group
  for new_order_response_message_fills_group_index = 1, num_in_group do
    index, new_order_response_message_fills_group = coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_response_message_fills_group.dissect(buffer, index, packet, parent, new_order_response_message_fills_group_index)
  end

  return index
end

-- Dissect: New Order Response Message Fills Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_response_message_fills_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.new_order_response_message_fills_groups, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_response_message_fills_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_response_message_fills_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_response_message_fills_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Flags Order Flags: OrderFlags bit set

coinbase_deribit_ordersapi_sbe_v1_5_25.flags_order_flags = {}

-- Size: Flags Order Flags
coinbase_deribit_ordersapi_sbe_v1_5_25.flags_order_flags.size = 2

-- Parse: Flags Order Flags
coinbase_deribit_ordersapi_sbe_v1_5_25.flags_order_flags.parse = TvbRange.le_uint

-- Display: Flags Order Flags
coinbase_deribit_ordersapi_sbe_v1_5_25.flags_order_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Cancel On Disconnect flag set?
  if bit.band(value, 0x0001) ~= 0 then
    flags[#flags + 1] = "Cancel On Disconnect"
  end
  -- Is Post Only flag set?
  if bit.band(value, 0x0002) ~= 0 then
    flags[#flags + 1] = "Post Only"
  end
  -- Is Post Only Reject flag set?
  if bit.band(value, 0x0004) ~= 0 then
    flags[#flags + 1] = "Post Only Reject"
  end
  -- Is Market Limit flag set?
  if bit.band(value, 0x0008) ~= 0 then
    flags[#flags + 1] = "Market Limit"
  end
  -- Is Mmp flag set?
  if bit.band(value, 0x0010) ~= 0 then
    flags[#flags + 1] = "Mmp"
  end
  -- Is Reset Mmp flag set?
  if bit.band(value, 0x0020) ~= 0 then
    flags[#flags + 1] = "Reset Mmp"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Flags Order Flags
coinbase_deribit_ordersapi_sbe_v1_5_25.flags_order_flags.bits = function(range, value, packet, parent)

  -- Cancel On Disconnect: 1 Bit
  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.cancel_on_disconnect, range, value)

  -- Post Only: 1 Bit
  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.post_only, range, value)

  -- Post Only Reject: 1 Bit
  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.post_only_reject, range, value)

  -- Market Limit: 1 Bit
  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.market_limit, range, value)

  -- Mmp: 1 Bit
  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mmp, range, value)

  -- Reset Mmp: 1 Bit
  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.reset_mmp, range, value)

  -- Reserved 7 To 16: 10 Bit
  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.reserved_7_to_16, range, value)
end

-- Dissect: Flags Order Flags
coinbase_deribit_ordersapi_sbe_v1_5_25.flags_order_flags.dissect = function(buffer, offset, packet, parent)
  local size = coinbase_deribit_ordersapi_sbe_v1_5_25.flags_order_flags.size
  local range = buffer(offset, size)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.flags_order_flags.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.flags_order_flags.display(range, value, packet, parent)
  local element = tree.add_le(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.flags_order_flags, range, display)

  if show.structs then
    coinbase_deribit_ordersapi_sbe_v1_5_25.flags_order_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- New Order Response Message

coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_response_message = {}

-- Calculate size of: New Order Response Message
coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_response_message.size = function(buffer, offset)
  local index = 0

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.exec_id.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.client_order_id.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.order_id.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.price.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.quantity.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.total_filled.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.visible_qty.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.receive_time.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.side.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.status.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_reason.size

  local schema_version = buffer(offset - 26, 2):le_uint()

  if schema_version > 18 then
    index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.flags_order_flags.size

  end

  local schema_version = buffer(offset - 26, 2):le_uint()

  if schema_version > 23 then
    index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.message_flags.size

  end

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_response_message_fills_groups.size(buffer, offset + index)

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_response_message_legs_groups.size(buffer, offset + index)

  return index
end

-- Display: New Order Response Message
coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Order Response Message
coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: TimestampNanos
  index, timestamp = coinbase_deribit_ordersapi_sbe_v1_5_25.timestamp.dissect(buffer, index, packet, parent)

  -- Exec Id: EventId
  index, exec_id = coinbase_deribit_ordersapi_sbe_v1_5_25.exec_id.dissect(buffer, index, packet, parent)

  -- Client Order Id: ClientOrderId
  index, client_order_id = coinbase_deribit_ordersapi_sbe_v1_5_25.client_order_id.dissect(buffer, index, packet, parent)

  -- Correlation Id: int64
  index, correlation_id = coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.dissect(buffer, index, packet, parent)

  -- Order Id: OrderId
  index, order_id = coinbase_deribit_ordersapi_sbe_v1_5_25.order_id.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id.dissect(buffer, index, packet, parent)

  -- Price: Price9
  index, price = coinbase_deribit_ordersapi_sbe_v1_5_25.price.dissect(buffer, index, packet, parent)

  -- Quantity: Struct of 2 fields
  index, quantity = coinbase_deribit_ordersapi_sbe_v1_5_25.quantity.dissect(buffer, index, packet, parent)

  -- Total Filled: Struct of 2 fields
  index, total_filled = coinbase_deribit_ordersapi_sbe_v1_5_25.total_filled.dissect(buffer, index, packet, parent)

  -- Visible Qty: Struct of 2 fields
  index, visible_qty = coinbase_deribit_ordersapi_sbe_v1_5_25.visible_qty.dissect(buffer, index, packet, parent)

  -- Receive Time: TimestampNanos
  index, receive_time = coinbase_deribit_ordersapi_sbe_v1_5_25.receive_time.dissect(buffer, index, packet, parent)

  -- Side: Side
  index, side = coinbase_deribit_ordersapi_sbe_v1_5_25.side.dissect(buffer, index, packet, parent)

  -- Status: OrderStatus
  index, status = coinbase_deribit_ordersapi_sbe_v1_5_25.status.dissect(buffer, index, packet, parent)

  -- Cancel Reason: CancelReason
  index, cancel_reason = coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_reason.dissect(buffer, index, packet, parent)

  -- Dependency element: Schema Version
  local schema_version = buffer(offset - 26, 2):le_uint()

  -- Runtime optional field: Flags Order Flags
  local flags_order_flags = nil

  local flags_order_flags_exists = schema_version > 18

  if flags_order_flags_exists then

    -- Flags Order Flags: Struct of 7 fields
    index, flags_order_flags = coinbase_deribit_ordersapi_sbe_v1_5_25.flags_order_flags.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Message Flags
  local message_flags = nil

  local message_flags_exists = schema_version > 23

  if message_flags_exists then

    -- Message Flags: Struct of 2 fields
    index, message_flags = coinbase_deribit_ordersapi_sbe_v1_5_25.message_flags.dissect(buffer, index, packet, parent)
  end

  -- New Order Response Message Fills Groups: Struct of 2 fields
  index, new_order_response_message_fills_groups = coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_response_message_fills_groups.dissect(buffer, index, packet, parent)

  -- New Order Response Message Legs Groups: Struct of 2 fields
  index, new_order_response_message_legs_groups = coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_response_message_legs_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: New Order Response Message
coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.new_order_response_message, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_response_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Get Orders Mmp Status Request Message

coinbase_deribit_ordersapi_sbe_v1_5_25.get_orders_mmp_status_request_message = {}

-- Size: Get Orders Mmp Status Request Message
coinbase_deribit_ordersapi_sbe_v1_5_25.get_orders_mmp_status_request_message.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.currency_pair_id.size

-- Display: Get Orders Mmp Status Request Message
coinbase_deribit_ordersapi_sbe_v1_5_25.get_orders_mmp_status_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Get Orders Mmp Status Request Message
coinbase_deribit_ordersapi_sbe_v1_5_25.get_orders_mmp_status_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Correlation Id: int64
  index, correlation_id = coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.dissect(buffer, index, packet, parent)

  -- Currency Pair Id: CurrencyPairId
  index, currency_pair_id = coinbase_deribit_ordersapi_sbe_v1_5_25.currency_pair_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Get Orders Mmp Status Request Message
coinbase_deribit_ordersapi_sbe_v1_5_25.get_orders_mmp_status_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.get_orders_mmp_status_request_message, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.get_orders_mmp_status_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.get_orders_mmp_status_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.get_orders_mmp_status_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Get Mass Quote Mmp Status Request Message

coinbase_deribit_ordersapi_sbe_v1_5_25.get_mass_quote_mmp_status_request_message = {}

-- Size: Get Mass Quote Mmp Status Request Message
coinbase_deribit_ordersapi_sbe_v1_5_25.get_mass_quote_mmp_status_request_message.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.mmp_group_id.size

-- Display: Get Mass Quote Mmp Status Request Message
coinbase_deribit_ordersapi_sbe_v1_5_25.get_mass_quote_mmp_status_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Get Mass Quote Mmp Status Request Message
coinbase_deribit_ordersapi_sbe_v1_5_25.get_mass_quote_mmp_status_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Correlation Id: int64
  index, correlation_id = coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.dissect(buffer, index, packet, parent)

  -- Mmp Group Id: int64
  index, mmp_group_id = coinbase_deribit_ordersapi_sbe_v1_5_25.mmp_group_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Get Mass Quote Mmp Status Request Message
coinbase_deribit_ordersapi_sbe_v1_5_25.get_mass_quote_mmp_status_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.get_mass_quote_mmp_status_request_message, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.get_mass_quote_mmp_status_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.get_mass_quote_mmp_status_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.get_mass_quote_mmp_status_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mass Quote Cancel Request Message

coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_cancel_request_message = {}

-- Size: Mass Quote Cancel Request Message
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_cancel_request_message.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.mmp_group_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.side.size

-- Display: Mass Quote Cancel Request Message
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_cancel_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Quote Cancel Request Message
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_cancel_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Correlation Id: int64
  index, correlation_id = coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.dissect(buffer, index, packet, parent)

  -- Mmp Group Id: int64
  index, mmp_group_id = coinbase_deribit_ordersapi_sbe_v1_5_25.mmp_group_id.dissect(buffer, index, packet, parent)

  -- Side: Side
  index, side = coinbase_deribit_ordersapi_sbe_v1_5_25.side.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Quote Cancel Request Message
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_cancel_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_cancel_request_message, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_cancel_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_cancel_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_cancel_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mass Cancel Request Message

coinbase_deribit_ordersapi_sbe_v1_5_25.mass_cancel_request_message = {}

-- Size: Mass Cancel Request Message
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_cancel_request_message.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.currency_pair_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id_optional.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.product_type.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.side.size

-- Display: Mass Cancel Request Message
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_cancel_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Cancel Request Message
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_cancel_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Correlation Id: int64
  index, correlation_id = coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.dissect(buffer, index, packet, parent)

  -- Currency Pair Id: CurrencyPairId
  index, currency_pair_id = coinbase_deribit_ordersapi_sbe_v1_5_25.currency_pair_id.dissect(buffer, index, packet, parent)

  -- Instrument Id Optional: InstrumentId
  index, instrument_id_optional = coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id_optional.dissect(buffer, index, packet, parent)

  -- Product Type: ProductType
  index, product_type = coinbase_deribit_ordersapi_sbe_v1_5_25.product_type.dissect(buffer, index, packet, parent)

  -- Side: Side
  index, side = coinbase_deribit_ordersapi_sbe_v1_5_25.side.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Cancel Request Message
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_cancel_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_cancel_request_message, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_cancel_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_cancel_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.mass_cancel_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Ask Flags: OrderFlags bit set

coinbase_deribit_ordersapi_sbe_v1_5_25.ask_flags = {}

-- Size: Ask Flags
coinbase_deribit_ordersapi_sbe_v1_5_25.ask_flags.size = 2

-- Parse: Ask Flags
coinbase_deribit_ordersapi_sbe_v1_5_25.ask_flags.parse = TvbRange.le_uint

-- Display: Ask Flags
coinbase_deribit_ordersapi_sbe_v1_5_25.ask_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Cancel On Disconnect flag set?
  if bit.band(value, 0x0001) ~= 0 then
    flags[#flags + 1] = "Cancel On Disconnect"
  end
  -- Is Post Only flag set?
  if bit.band(value, 0x0002) ~= 0 then
    flags[#flags + 1] = "Post Only"
  end
  -- Is Post Only Reject flag set?
  if bit.band(value, 0x0004) ~= 0 then
    flags[#flags + 1] = "Post Only Reject"
  end
  -- Is Market Limit flag set?
  if bit.band(value, 0x0008) ~= 0 then
    flags[#flags + 1] = "Market Limit"
  end
  -- Is Mmp flag set?
  if bit.band(value, 0x0010) ~= 0 then
    flags[#flags + 1] = "Mmp"
  end
  -- Is Reset Mmp flag set?
  if bit.band(value, 0x0020) ~= 0 then
    flags[#flags + 1] = "Reset Mmp"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Ask Flags
coinbase_deribit_ordersapi_sbe_v1_5_25.ask_flags.bits = function(range, value, packet, parent)

  -- Cancel On Disconnect: 1 Bit
  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.cancel_on_disconnect, range, value)

  -- Post Only: 1 Bit
  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.post_only, range, value)

  -- Post Only Reject: 1 Bit
  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.post_only_reject, range, value)

  -- Market Limit: 1 Bit
  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.market_limit, range, value)

  -- Mmp: 1 Bit
  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mmp, range, value)

  -- Reset Mmp: 1 Bit
  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.reset_mmp, range, value)

  -- Reserved 7 To 16: 10 Bit
  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.reserved_7_to_16, range, value)
end

-- Dissect: Ask Flags
coinbase_deribit_ordersapi_sbe_v1_5_25.ask_flags.dissect = function(buffer, offset, packet, parent)
  local size = coinbase_deribit_ordersapi_sbe_v1_5_25.ask_flags.size
  local range = buffer(offset, size)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.ask_flags.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.ask_flags.display(range, value, packet, parent)
  local element = tree.add_le(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.ask_flags, range, display)

  if show.structs then
    coinbase_deribit_ordersapi_sbe_v1_5_25.ask_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Bid Flags: OrderFlags bit set

coinbase_deribit_ordersapi_sbe_v1_5_25.bid_flags = {}

-- Size: Bid Flags
coinbase_deribit_ordersapi_sbe_v1_5_25.bid_flags.size = 2

-- Parse: Bid Flags
coinbase_deribit_ordersapi_sbe_v1_5_25.bid_flags.parse = TvbRange.le_uint

-- Display: Bid Flags
coinbase_deribit_ordersapi_sbe_v1_5_25.bid_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Cancel On Disconnect flag set?
  if bit.band(value, 0x0001) ~= 0 then
    flags[#flags + 1] = "Cancel On Disconnect"
  end
  -- Is Post Only flag set?
  if bit.band(value, 0x0002) ~= 0 then
    flags[#flags + 1] = "Post Only"
  end
  -- Is Post Only Reject flag set?
  if bit.band(value, 0x0004) ~= 0 then
    flags[#flags + 1] = "Post Only Reject"
  end
  -- Is Market Limit flag set?
  if bit.band(value, 0x0008) ~= 0 then
    flags[#flags + 1] = "Market Limit"
  end
  -- Is Mmp flag set?
  if bit.band(value, 0x0010) ~= 0 then
    flags[#flags + 1] = "Mmp"
  end
  -- Is Reset Mmp flag set?
  if bit.band(value, 0x0020) ~= 0 then
    flags[#flags + 1] = "Reset Mmp"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Bid Flags
coinbase_deribit_ordersapi_sbe_v1_5_25.bid_flags.bits = function(range, value, packet, parent)

  -- Cancel On Disconnect: 1 Bit
  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.cancel_on_disconnect, range, value)

  -- Post Only: 1 Bit
  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.post_only, range, value)

  -- Post Only Reject: 1 Bit
  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.post_only_reject, range, value)

  -- Market Limit: 1 Bit
  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.market_limit, range, value)

  -- Mmp: 1 Bit
  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mmp, range, value)

  -- Reset Mmp: 1 Bit
  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.reset_mmp, range, value)

  -- Reserved 7 To 16: 10 Bit
  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.reserved_7_to_16, range, value)
end

-- Dissect: Bid Flags
coinbase_deribit_ordersapi_sbe_v1_5_25.bid_flags.dissect = function(buffer, offset, packet, parent)
  local size = coinbase_deribit_ordersapi_sbe_v1_5_25.bid_flags.size
  local range = buffer(offset, size)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.bid_flags.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.bid_flags.display(range, value, packet, parent)
  local element = tree.add_le(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.bid_flags, range, display)

  if show.structs then
    coinbase_deribit_ordersapi_sbe_v1_5_25.bid_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Mass Quote Request Message Quotes Group: quotes

coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_request_message_quotes_group = {}

-- Size: Mass Quote Request Message Quotes Group
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_request_message_quotes_group.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.bid_price_optional.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.ask_price_optional.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.bid_qty.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.ask_qty.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.bid_flags.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.ask_flags.size

-- Display: Mass Quote Request Message Quotes Group
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_request_message_quotes_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Quote Request Message Quotes Group
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_request_message_quotes_group.fields = function(buffer, offset, packet, parent, mass_quote_request_message_quotes_group_index)
  local index = offset

  -- Implicit Mass Quote Request Message Quotes Group Index
  if mass_quote_request_message_quotes_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_request_message_quotes_group_index, mass_quote_request_message_quotes_group_index)
    tree.set_generated(iteration)
  end

  -- Instrument Id: InstrumentId
  index, instrument_id = coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id.dissect(buffer, index, packet, parent)

  -- Bid Price Optional: Price9
  index, bid_price_optional = coinbase_deribit_ordersapi_sbe_v1_5_25.bid_price_optional.dissect(buffer, index, packet, parent)

  -- Ask Price Optional: Price9
  index, ask_price_optional = coinbase_deribit_ordersapi_sbe_v1_5_25.ask_price_optional.dissect(buffer, index, packet, parent)

  -- Bid Qty: Struct of 2 fields
  index, bid_qty = coinbase_deribit_ordersapi_sbe_v1_5_25.bid_qty.dissect(buffer, index, packet, parent)

  -- Ask Qty: Struct of 2 fields
  index, ask_qty = coinbase_deribit_ordersapi_sbe_v1_5_25.ask_qty.dissect(buffer, index, packet, parent)

  -- Bid Flags: Struct of 7 fields
  index, bid_flags = coinbase_deribit_ordersapi_sbe_v1_5_25.bid_flags.dissect(buffer, index, packet, parent)

  -- Ask Flags: Struct of 7 fields
  index, ask_flags = coinbase_deribit_ordersapi_sbe_v1_5_25.ask_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Quote Request Message Quotes Group
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_request_message_quotes_group.dissect = function(buffer, offset, packet, parent, mass_quote_request_message_quotes_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_request_message_quotes_group, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_request_message_quotes_group.fields(buffer, offset, packet, parent, mass_quote_request_message_quotes_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_request_message_quotes_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_request_message_quotes_group.fields(buffer, offset, packet, parent, mass_quote_request_message_quotes_group_index)
  end
end

-----------------------------------------------------------------------
-- Mass Quote Request Message Quotes Groups: quotes Block

coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_request_message_quotes_groups = {}

-- Calculate size of: Mass Quote Request Message Quotes Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_request_message_quotes_groups.size = function(buffer, offset)
  local index = 0

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.group_size_encoding.size

  -- Calculate field size from count
  local mass_quote_request_message_quotes_group_count = buffer(offset + index - 2, 2):le_uint()
  index = index + mass_quote_request_message_quotes_group_count * 46

  return index
end

-- Display: Mass Quote Request Message Quotes Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_request_message_quotes_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Quote Request Message Quotes Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_request_message_quotes_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size Encoding: Struct of 2 fields
  index, group_size_encoding = coinbase_deribit_ordersapi_sbe_v1_5_25.group_size_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 2, 2):le_uint()

  -- Repeating: Mass Quote Request Message Quotes Group
  for mass_quote_request_message_quotes_group_index = 1, num_in_group do
    index, mass_quote_request_message_quotes_group = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_request_message_quotes_group.dissect(buffer, index, packet, parent, mass_quote_request_message_quotes_group_index)
  end

  return index
end

-- Dissect: Mass Quote Request Message Quotes Groups
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_request_message_quotes_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_request_message_quotes_groups, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_request_message_quotes_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_request_message_quotes_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_request_message_quotes_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Flags Mass Quote Flags: MassQuoteFlags bit set

coinbase_deribit_ordersapi_sbe_v1_5_25.flags_mass_quote_flags = {}

-- Size: Flags Mass Quote Flags
coinbase_deribit_ordersapi_sbe_v1_5_25.flags_mass_quote_flags.size = 1

-- Parse: Flags Mass Quote Flags
coinbase_deribit_ordersapi_sbe_v1_5_25.flags_mass_quote_flags.parse = TvbRange.le_uint

-- Display: Flags Mass Quote Flags
coinbase_deribit_ordersapi_sbe_v1_5_25.flags_mass_quote_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Reset Mmp flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Reset Mmp"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Flags Mass Quote Flags
coinbase_deribit_ordersapi_sbe_v1_5_25.flags_mass_quote_flags.bits = function(range, value, packet, parent)

  -- Reset Mmp: 1 Bit
  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.reset_mmp, range, value)

  -- Reserved 2 To 8: 7 Bit
  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.reserved_2_to_8, range, value)
end

-- Dissect: Flags Mass Quote Flags
coinbase_deribit_ordersapi_sbe_v1_5_25.flags_mass_quote_flags.dissect = function(buffer, offset, packet, parent)
  local size = coinbase_deribit_ordersapi_sbe_v1_5_25.flags_mass_quote_flags.size
  local range = buffer(offset, size)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.flags_mass_quote_flags.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.flags_mass_quote_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.flags_mass_quote_flags, range, display)

  if show.structs then
    coinbase_deribit_ordersapi_sbe_v1_5_25.flags_mass_quote_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Mass Quote Request Message

coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_request_message = {}

-- Calculate size of: Mass Quote Request Message
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_request_message.size = function(buffer, offset)
  local index = 0

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.quote_id.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.mmp_group_id.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.self_match_prevention_id.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.flags_mass_quote_flags.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_request_message_quotes_groups.size(buffer, offset + index)

  return index
end

-- Display: Mass Quote Request Message
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Quote Request Message
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Quote Id: ClientOrderId
  index, quote_id = coinbase_deribit_ordersapi_sbe_v1_5_25.quote_id.dissect(buffer, index, packet, parent)

  -- Correlation Id: int64
  index, correlation_id = coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.dissect(buffer, index, packet, parent)

  -- Mmp Group Id: int64
  index, mmp_group_id = coinbase_deribit_ordersapi_sbe_v1_5_25.mmp_group_id.dissect(buffer, index, packet, parent)

  -- Self Match Prevention Id: int64
  index, self_match_prevention_id = coinbase_deribit_ordersapi_sbe_v1_5_25.self_match_prevention_id.dissect(buffer, index, packet, parent)

  -- Flags Mass Quote Flags: Struct of 2 fields
  index, flags_mass_quote_flags = coinbase_deribit_ordersapi_sbe_v1_5_25.flags_mass_quote_flags.dissect(buffer, index, packet, parent)

  -- Mass Quote Request Message Quotes Groups: Struct of 2 fields
  index, mass_quote_request_message_quotes_groups = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_request_message_quotes_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Quote Request Message
coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.mass_quote_request_message, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Cancel Order By Id Request Message

coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_order_by_id_request_message = {}

-- Size: Cancel Order By Id Request Message
coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_order_by_id_request_message.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.order_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id.size

-- Display: Cancel Order By Id Request Message
coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_order_by_id_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cancel Order By Id Request Message
coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_order_by_id_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Id: OrderId
  index, order_id = coinbase_deribit_ordersapi_sbe_v1_5_25.order_id.dissect(buffer, index, packet, parent)

  -- Correlation Id: int64
  index, correlation_id = coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Cancel Order By Id Request Message
coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_order_by_id_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.cancel_order_by_id_request_message, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_order_by_id_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_order_by_id_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_order_by_id_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Cancel Order Request Message

coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_order_request_message = {}

-- Size: Cancel Order Request Message
coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_order_request_message.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.client_order_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id.size

-- Display: Cancel Order Request Message
coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_order_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cancel Order Request Message
coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_order_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Order Id: ClientOrderId
  index, client_order_id = coinbase_deribit_ordersapi_sbe_v1_5_25.client_order_id.dissect(buffer, index, packet, parent)

  -- Correlation Id: int64
  index, correlation_id = coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Cancel Order Request Message
coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_order_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.cancel_order_request_message, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_order_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_order_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_order_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Flags Replace Order Flags: ReplaceOrderFlags bit set

coinbase_deribit_ordersapi_sbe_v1_5_25.flags_replace_order_flags = {}

-- Size: Flags Replace Order Flags
coinbase_deribit_ordersapi_sbe_v1_5_25.flags_replace_order_flags.size = 2

-- Parse: Flags Replace Order Flags
coinbase_deribit_ordersapi_sbe_v1_5_25.flags_replace_order_flags.parse = TvbRange.le_uint

-- Display: Flags Replace Order Flags
coinbase_deribit_ordersapi_sbe_v1_5_25.flags_replace_order_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Post Only flag set?
  if bit.band(value, 0x0002) ~= 0 then
    flags[#flags + 1] = "Post Only"
  end
  -- Is Post Only Reject flag set?
  if bit.band(value, 0x0004) ~= 0 then
    flags[#flags + 1] = "Post Only Reject"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Flags Replace Order Flags
coinbase_deribit_ordersapi_sbe_v1_5_25.flags_replace_order_flags.bits = function(range, value, packet, parent)

  -- Unused Bit 1: 1 Bit
  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.unused_bit_1, range, value)

  -- Post Only: 1 Bit
  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.post_only, range, value)

  -- Post Only Reject: 1 Bit
  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.post_only_reject, range, value)

  -- Reserved 4 To 16: 13 Bit
  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.reserved_4_to_16, range, value)
end

-- Dissect: Flags Replace Order Flags
coinbase_deribit_ordersapi_sbe_v1_5_25.flags_replace_order_flags.dissect = function(buffer, offset, packet, parent)
  local size = coinbase_deribit_ordersapi_sbe_v1_5_25.flags_replace_order_flags.size
  local range = buffer(offset, size)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.flags_replace_order_flags.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.flags_replace_order_flags.display(range, value, packet, parent)
  local element = tree.add_le(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.flags_replace_order_flags, range, display)

  if show.structs then
    coinbase_deribit_ordersapi_sbe_v1_5_25.flags_replace_order_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Show Qty: NewOrderRequestMessage

coinbase_deribit_ordersapi_sbe_v1_5_25.show_qty = {}

-- Size: Show Qty
coinbase_deribit_ordersapi_sbe_v1_5_25.show_qty.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.mantissa_optional.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.exponent.size

-- Display: Show Qty
coinbase_deribit_ordersapi_sbe_v1_5_25.show_qty.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: Show Qty
coinbase_deribit_ordersapi_sbe_v1_5_25.show_qty.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mantissa Optional: int64
  index, mantissa_optional = coinbase_deribit_ordersapi_sbe_v1_5_25.mantissa_optional.dissect(buffer, index, packet, parent)

  -- Exponent: int8
  index, exponent = coinbase_deribit_ordersapi_sbe_v1_5_25.exponent.dissect(buffer, index, packet, parent)

  -- Composite value
  local show_qty = mantissa_optional:tonumber() * 10 ^ exponent

  -- Null check (composite is null when child is null sentinel)
  if mantissa_optional == Int64(0x00000000, 0x80000000) then show_qty = nil end

  return index, show_qty
end

-- Dissect: Show Qty
coinbase_deribit_ordersapi_sbe_v1_5_25.show_qty.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.show_qty, buffer(offset, 0))
    local index, value = coinbase_deribit_ordersapi_sbe_v1_5_25.show_qty.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.show_qty.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.show_qty.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Amend Order Request Message

coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_request_message = {}

-- Size: Amend Order Request Message
coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_request_message.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.client_order_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.price.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.quantity.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.show_qty.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.flags_replace_order_flags.size

-- Display: Amend Order Request Message
coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Amend Order Request Message
coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Order Id: ClientOrderId
  index, client_order_id = coinbase_deribit_ordersapi_sbe_v1_5_25.client_order_id.dissect(buffer, index, packet, parent)

  -- Correlation Id: int64
  index, correlation_id = coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id.dissect(buffer, index, packet, parent)

  -- Price: Price9
  index, price = coinbase_deribit_ordersapi_sbe_v1_5_25.price.dissect(buffer, index, packet, parent)

  -- Quantity: Struct of 2 fields
  index, quantity = coinbase_deribit_ordersapi_sbe_v1_5_25.quantity.dissect(buffer, index, packet, parent)

  -- Show Qty: Struct of 2 fields
  index, show_qty = coinbase_deribit_ordersapi_sbe_v1_5_25.show_qty.dissect(buffer, index, packet, parent)

  -- Flags Replace Order Flags: Struct of 4 fields
  index, flags_replace_order_flags = coinbase_deribit_ordersapi_sbe_v1_5_25.flags_replace_order_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Amend Order Request Message
coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.amend_order_request_message, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- New Order Request Message

coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_request_message = {}

-- Size: New Order Request Message
coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_request_message.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.client_order_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.price.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.quantity.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.show_qty.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.self_match_prevention_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.side.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.time_in_force.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.flags_order_flags.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.self_trading_mode.size

-- Display: New Order Request Message
coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Order Request Message
coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Order Id: ClientOrderId
  index, client_order_id = coinbase_deribit_ordersapi_sbe_v1_5_25.client_order_id.dissect(buffer, index, packet, parent)

  -- Correlation Id: int64
  index, correlation_id = coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = coinbase_deribit_ordersapi_sbe_v1_5_25.instrument_id.dissect(buffer, index, packet, parent)

  -- Price: Price9
  index, price = coinbase_deribit_ordersapi_sbe_v1_5_25.price.dissect(buffer, index, packet, parent)

  -- Quantity: Struct of 2 fields
  index, quantity = coinbase_deribit_ordersapi_sbe_v1_5_25.quantity.dissect(buffer, index, packet, parent)

  -- Show Qty: Struct of 2 fields
  index, show_qty = coinbase_deribit_ordersapi_sbe_v1_5_25.show_qty.dissect(buffer, index, packet, parent)

  -- Self Match Prevention Id: int64
  index, self_match_prevention_id = coinbase_deribit_ordersapi_sbe_v1_5_25.self_match_prevention_id.dissect(buffer, index, packet, parent)

  -- Side: Side
  index, side = coinbase_deribit_ordersapi_sbe_v1_5_25.side.dissect(buffer, index, packet, parent)

  -- Time In Force: int8
  index, time_in_force = coinbase_deribit_ordersapi_sbe_v1_5_25.time_in_force.dissect(buffer, index, packet, parent)

  -- Flags Order Flags: Struct of 7 fields
  index, flags_order_flags = coinbase_deribit_ordersapi_sbe_v1_5_25.flags_order_flags.dissect(buffer, index, packet, parent)

  -- Self Trading Mode: SelfTradingMode
  index, self_trading_mode = coinbase_deribit_ordersapi_sbe_v1_5_25.self_trading_mode.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: New Order Request Message
coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.new_order_request_message, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Reject Message

coinbase_deribit_ordersapi_sbe_v1_5_25.reject_message = {}

-- Calculate size of: Reject Message
coinbase_deribit_ordersapi_sbe_v1_5_25.reject_message.size = function(buffer, offset)
  local index = 0

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.ref_sequence_number.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.reject_reason.size

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.details.size(buffer, offset + index)

  return index
end

-- Display: Reject Message
coinbase_deribit_ordersapi_sbe_v1_5_25.reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reject Message
coinbase_deribit_ordersapi_sbe_v1_5_25.reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Ref Sequence Number: int64
  index, ref_sequence_number = coinbase_deribit_ordersapi_sbe_v1_5_25.ref_sequence_number.dissect(buffer, index, packet, parent)

  -- Reject Reason: RejectReason
  index, reject_reason = coinbase_deribit_ordersapi_sbe_v1_5_25.reject_reason.dissect(buffer, index, packet, parent)

  -- Details: Struct of 2 fields
  index, details = coinbase_deribit_ordersapi_sbe_v1_5_25.details.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reject Message
coinbase_deribit_ordersapi_sbe_v1_5_25.reject_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.reject_message, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.reject_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Gap Fill Message

coinbase_deribit_ordersapi_sbe_v1_5_25.gap_fill_message = {}

-- Size: Gap Fill Message
coinbase_deribit_ordersapi_sbe_v1_5_25.gap_fill_message.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.new_sequence_number.size

-- Display: Gap Fill Message
coinbase_deribit_ordersapi_sbe_v1_5_25.gap_fill_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Gap Fill Message
coinbase_deribit_ordersapi_sbe_v1_5_25.gap_fill_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- New Sequence Number: int64
  index, new_sequence_number = coinbase_deribit_ordersapi_sbe_v1_5_25.new_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Gap Fill Message
coinbase_deribit_ordersapi_sbe_v1_5_25.gap_fill_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.gap_fill_message, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.gap_fill_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.gap_fill_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.gap_fill_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Resend Request Message

coinbase_deribit_ordersapi_sbe_v1_5_25.resend_request_message = {}

-- Size: Resend Request Message
coinbase_deribit_ordersapi_sbe_v1_5_25.resend_request_message.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.from_sequence_number.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.to_sequence_number.size

-- Display: Resend Request Message
coinbase_deribit_ordersapi_sbe_v1_5_25.resend_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Resend Request Message
coinbase_deribit_ordersapi_sbe_v1_5_25.resend_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- From Sequence Number: int64
  index, from_sequence_number = coinbase_deribit_ordersapi_sbe_v1_5_25.from_sequence_number.dissect(buffer, index, packet, parent)

  -- To Sequence Number: int64
  index, to_sequence_number = coinbase_deribit_ordersapi_sbe_v1_5_25.to_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Resend Request Message
coinbase_deribit_ordersapi_sbe_v1_5_25.resend_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.resend_request_message, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.resend_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.resend_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.resend_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Test Request Message

coinbase_deribit_ordersapi_sbe_v1_5_25.test_request_message = {}

-- Size: Test Request Message
coinbase_deribit_ordersapi_sbe_v1_5_25.test_request_message.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.size

-- Display: Test Request Message
coinbase_deribit_ordersapi_sbe_v1_5_25.test_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Test Request Message
coinbase_deribit_ordersapi_sbe_v1_5_25.test_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Correlation Id: int64
  index, correlation_id = coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Test Request Message
coinbase_deribit_ordersapi_sbe_v1_5_25.test_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.test_request_message, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.test_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.test_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.test_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Heartbeat Message

coinbase_deribit_ordersapi_sbe_v1_5_25.heartbeat_message = {}

-- Size: Heartbeat Message
coinbase_deribit_ordersapi_sbe_v1_5_25.heartbeat_message.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.size

-- Display: Heartbeat Message
coinbase_deribit_ordersapi_sbe_v1_5_25.heartbeat_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Heartbeat Message
coinbase_deribit_ordersapi_sbe_v1_5_25.heartbeat_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Correlation Id: int64
  index, correlation_id = coinbase_deribit_ordersapi_sbe_v1_5_25.correlation_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Heartbeat Message
coinbase_deribit_ordersapi_sbe_v1_5_25.heartbeat_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.heartbeat_message, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.heartbeat_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.heartbeat_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.heartbeat_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Reason: reason data struct

coinbase_deribit_ordersapi_sbe_v1_5_25.reason = {}

-- Calculate size of: Reason
coinbase_deribit_ordersapi_sbe_v1_5_25.reason.size = function(buffer, offset)
  local index = 0

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.reason_length.size

  local reason_length = buffer(offset + 0, 1):uint()

  if reason_length > 0 then
    -- Parse runtime size of: Reason Data
    index = index + buffer(offset + index - 1, 1):uint()

  end

  return index
end

-- Display: Reason
coinbase_deribit_ordersapi_sbe_v1_5_25.reason.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return value
end

-- Dissect Fields: Reason
coinbase_deribit_ordersapi_sbe_v1_5_25.reason.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reason Length: uint8
  index, reason_length = coinbase_deribit_ordersapi_sbe_v1_5_25.reason_length.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Reason Data
  local reason_data = nil

  local reason_data_exists = reason_length > 0

  if reason_data_exists then

    -- Runtime Size Of: Reason Data
    index, reason_data = coinbase_deribit_ordersapi_sbe_v1_5_25.reason_data.dissect(buffer, index, packet, parent, reason_length)
  end

  -- Composite value
  local reason = reason_data

  return index, reason
end

-- Dissect: Reason
coinbase_deribit_ordersapi_sbe_v1_5_25.reason.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.reason, buffer(offset, 0))
    local index, value = coinbase_deribit_ordersapi_sbe_v1_5_25.reason.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.reason.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.reason.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Logged Out Message

coinbase_deribit_ordersapi_sbe_v1_5_25.logged_out_message = {}

-- Calculate size of: Logged Out Message
coinbase_deribit_ordersapi_sbe_v1_5_25.logged_out_message.size = function(buffer, offset)
  local index = 0

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.reason.size(buffer, offset + index)

  return index
end

-- Display: Logged Out Message
coinbase_deribit_ordersapi_sbe_v1_5_25.logged_out_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logged Out Message
coinbase_deribit_ordersapi_sbe_v1_5_25.logged_out_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reason: Struct of 2 fields
  index, reason = coinbase_deribit_ordersapi_sbe_v1_5_25.reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Logged Out Message
coinbase_deribit_ordersapi_sbe_v1_5_25.logged_out_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.logged_out_message, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.logged_out_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.logged_out_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.logged_out_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Logout Message

coinbase_deribit_ordersapi_sbe_v1_5_25.logout_message = {}

-- Calculate size of: Logout Message
coinbase_deribit_ordersapi_sbe_v1_5_25.logout_message.size = function(buffer, offset)
  local index = 0

  index = index + coinbase_deribit_ordersapi_sbe_v1_5_25.reason.size(buffer, offset + index)

  return index
end

-- Display: Logout Message
coinbase_deribit_ordersapi_sbe_v1_5_25.logout_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logout Message
coinbase_deribit_ordersapi_sbe_v1_5_25.logout_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reason: Struct of 2 fields
  index, reason = coinbase_deribit_ordersapi_sbe_v1_5_25.reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Logout Message
coinbase_deribit_ordersapi_sbe_v1_5_25.logout_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.logout_message, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.logout_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.logout_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.logout_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Logon Conf Message

coinbase_deribit_ordersapi_sbe_v1_5_25.logon_conf_message = {}

-- Size: Logon Conf Message
coinbase_deribit_ordersapi_sbe_v1_5_25.logon_conf_message.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.heartbeat_interval_seconds.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.schema_version.size

-- Display: Logon Conf Message
coinbase_deribit_ordersapi_sbe_v1_5_25.logon_conf_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logon Conf Message
coinbase_deribit_ordersapi_sbe_v1_5_25.logon_conf_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Heartbeat Interval Seconds: int32
  index, heartbeat_interval_seconds = coinbase_deribit_ordersapi_sbe_v1_5_25.heartbeat_interval_seconds.dissect(buffer, index, packet, parent)

  -- Schema Version: uint16
  index, schema_version = coinbase_deribit_ordersapi_sbe_v1_5_25.schema_version.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Logon Conf Message
coinbase_deribit_ordersapi_sbe_v1_5_25.logon_conf_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.logon_conf_message, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.logon_conf_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.logon_conf_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.logon_conf_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Logon Message

coinbase_deribit_ordersapi_sbe_v1_5_25.logon_message = {}

-- Size: Logon Message
coinbase_deribit_ordersapi_sbe_v1_5_25.logon_message.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.client_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.secret.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.reset_seq_num.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.schema_version.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.session_cancel_on_disconnect.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.liquidation_notifications.size

-- Display: Logon Message
coinbase_deribit_ordersapi_sbe_v1_5_25.logon_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logon Message
coinbase_deribit_ordersapi_sbe_v1_5_25.logon_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Id: String16
  index, client_id = coinbase_deribit_ordersapi_sbe_v1_5_25.client_id.dissect(buffer, index, packet, parent)

  -- Secret: String48
  index, secret = coinbase_deribit_ordersapi_sbe_v1_5_25.secret.dissect(buffer, index, packet, parent)

  -- Reset Seq Num: Bool
  index, reset_seq_num = coinbase_deribit_ordersapi_sbe_v1_5_25.reset_seq_num.dissect(buffer, index, packet, parent)

  -- Schema Version: uint16
  index, schema_version = coinbase_deribit_ordersapi_sbe_v1_5_25.schema_version.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Session Cancel On Disconnect
  local session_cancel_on_disconnect = nil

  local session_cancel_on_disconnect_exists = index < buffer:len()

  if session_cancel_on_disconnect_exists then
    index, session_cancel_on_disconnect = coinbase_deribit_ordersapi_sbe_v1_5_25.session_cancel_on_disconnect.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Liquidation Notifications
  local liquidation_notifications = nil

  local liquidation_notifications_exists = index < buffer:len()

  if liquidation_notifications_exists then
    index, liquidation_notifications = coinbase_deribit_ordersapi_sbe_v1_5_25.liquidation_notifications.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Logon Message
coinbase_deribit_ordersapi_sbe_v1_5_25.logon_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.logon_message, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.logon_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.logon_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.logon_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Payload: Branch

coinbase_deribit_ordersapi_sbe_v1_5_25.payload = {}

-- Dispatch: Payload
coinbase_deribit_ordersapi_sbe_v1_5_25.payload.dispatch = {
  [1] = coinbase_deribit_ordersapi_sbe_v1_5_25.logon_message.dissect,
  [2] = coinbase_deribit_ordersapi_sbe_v1_5_25.logon_conf_message.dissect,
  [4] = coinbase_deribit_ordersapi_sbe_v1_5_25.logout_message.dissect,
  [5] = coinbase_deribit_ordersapi_sbe_v1_5_25.logged_out_message.dissect,
  [10] = coinbase_deribit_ordersapi_sbe_v1_5_25.heartbeat_message.dissect,
  [11] = coinbase_deribit_ordersapi_sbe_v1_5_25.test_request_message.dissect,
  [20] = coinbase_deribit_ordersapi_sbe_v1_5_25.resend_request_message.dissect,
  [21] = coinbase_deribit_ordersapi_sbe_v1_5_25.gap_fill_message.dissect,
  [30] = coinbase_deribit_ordersapi_sbe_v1_5_25.reject_message.dissect,
  [100] = coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_request_message.dissect,
  [110] = coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_request_message.dissect,
  [120] = coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_order_request_message.dissect,
  [125] = coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_order_by_id_request_message.dissect,
  [130] = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_request_message.dissect,
  [140] = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_cancel_request_message.dissect,
  [145] = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_cancel_request_message.dissect,
  [155] = coinbase_deribit_ordersapi_sbe_v1_5_25.get_mass_quote_mmp_status_request_message.dissect,
  [156] = coinbase_deribit_ordersapi_sbe_v1_5_25.get_orders_mmp_status_request_message.dissect,
  [200] = coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_response_message.dissect,
  [202] = coinbase_deribit_ordersapi_sbe_v1_5_25.new_order_reject_message.dissect,
  [210] = coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_response_message.dissect,
  [212] = coinbase_deribit_ordersapi_sbe_v1_5_25.amend_order_reject_message.dissect,
  [220] = coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_order_response_message.dissect,
  [222] = coinbase_deribit_ordersapi_sbe_v1_5_25.cancel_order_reject_message.dissect,
  [230] = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_response_message.dissect,
  [232] = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_reject_message.dissect,
  [240] = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_cancel_response_message.dissect,
  [242] = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_cancel_reject_message.dissect,
  [280] = coinbase_deribit_ordersapi_sbe_v1_5_25.get_mass_quote_mmp_status_response_message.dissect,
  [281] = coinbase_deribit_ordersapi_sbe_v1_5_25.get_mass_quote_mmp_status_reject_message.dissect,
  [282] = coinbase_deribit_ordersapi_sbe_v1_5_25.get_orders_mmp_status_response_message.dissect,
  [283] = coinbase_deribit_ordersapi_sbe_v1_5_25.get_orders_mmp_status_reject_message.dissect,
  [300] = coinbase_deribit_ordersapi_sbe_v1_5_25.order_filled_message.dissect,
  [310] = coinbase_deribit_ordersapi_sbe_v1_5_25.orders_canceled_message.dissect,
  [312] = coinbase_deribit_ordersapi_sbe_v1_5_25.order_placed_message.dissect,
  [314] = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_orders_placed_message.dissect,
  [316] = coinbase_deribit_ordersapi_sbe_v1_5_25.order_fills_continued_message.dissect,
  [318] = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_fills_continued_message.dissect,
  [320] = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_mmp_triggered_message.dissect,
  [322] = coinbase_deribit_ordersapi_sbe_v1_5_25.orders_mmp_triggered_message.dissect,
  [324] = coinbase_deribit_ordersapi_sbe_v1_5_25.mass_quote_mmp_unfrozen_message.dissect,
  [326] = coinbase_deribit_ordersapi_sbe_v1_5_25.orders_mmp_unfrozen_message.dissect,
  [330] = coinbase_deribit_ordersapi_sbe_v1_5_25.position_moved_message.dissect,
}

-- Dissect: Payload
coinbase_deribit_ordersapi_sbe_v1_5_25.payload.dissect = function(buffer, offset, packet, parent, template_id)
  local dissect = coinbase_deribit_ordersapi_sbe_v1_5_25.payload.dispatch[template_id]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Session Flags: Uint8 bit set carrying the isResend indicator

coinbase_deribit_ordersapi_sbe_v1_5_25.session_flags = {}

-- Size: Session Flags
coinbase_deribit_ordersapi_sbe_v1_5_25.session_flags.size = 1

-- Parse: Session Flags
coinbase_deribit_ordersapi_sbe_v1_5_25.session_flags.parse = TvbRange.le_uint

-- Display: Session Flags
coinbase_deribit_ordersapi_sbe_v1_5_25.session_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Is Resend flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Is Resend"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Session Flags
coinbase_deribit_ordersapi_sbe_v1_5_25.session_flags.bits = function(range, value, packet, parent)

  -- Is Resend: 1 Bit
  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.is_resend, range, value)

  -- Reserved Bits: 7 Bit
  tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.reserved_bits, range, value)
end

-- Dissect: Session Flags
coinbase_deribit_ordersapi_sbe_v1_5_25.session_flags.dissect = function(buffer, offset, packet, parent)
  local size = coinbase_deribit_ordersapi_sbe_v1_5_25.session_flags.size
  local range = buffer(offset, size)
  local value = coinbase_deribit_ordersapi_sbe_v1_5_25.session_flags.parse(range)
  local display = coinbase_deribit_ordersapi_sbe_v1_5_25.session_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.session_flags, range, display)

  if show.structs then
    coinbase_deribit_ordersapi_sbe_v1_5_25.session_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Message Header: Coinbase Deribit Orders Api Sbe message header — FIX session fields plus message
-- type and version

coinbase_deribit_ordersapi_sbe_v1_5_25.message_header = {}

-- Size: Message Header
coinbase_deribit_ordersapi_sbe_v1_5_25.message_header.size =
  coinbase_deribit_ordersapi_sbe_v1_5_25.protocol_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.session_flags.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.message_length.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.template_id.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.schema_version.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.sequence_number.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.last_processed_seq_no.size + 
  coinbase_deribit_ordersapi_sbe_v1_5_25.send_time_ns.size

-- Display: Message Header
coinbase_deribit_ordersapi_sbe_v1_5_25.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
coinbase_deribit_ordersapi_sbe_v1_5_25.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Protocol Id: uint8
  index, protocol_id = coinbase_deribit_ordersapi_sbe_v1_5_25.protocol_id.dissect(buffer, index, packet, parent)

  -- Session Flags: Struct of 2 fields
  index, session_flags = coinbase_deribit_ordersapi_sbe_v1_5_25.session_flags.dissect(buffer, index, packet, parent)

  -- Message Length: uint16
  index, message_length = coinbase_deribit_ordersapi_sbe_v1_5_25.message_length.dissect(buffer, index, packet, parent)

  -- Template Id: uint16
  index, template_id = coinbase_deribit_ordersapi_sbe_v1_5_25.template_id.dissect(buffer, index, packet, parent)

  -- Schema Version: uint16
  index, schema_version = coinbase_deribit_ordersapi_sbe_v1_5_25.schema_version.dissect(buffer, index, packet, parent)

  -- Sequence Number: int64
  index, sequence_number = coinbase_deribit_ordersapi_sbe_v1_5_25.sequence_number.dissect(buffer, index, packet, parent)

  -- Last Processed Seq No: int64
  index, last_processed_seq_no = coinbase_deribit_ordersapi_sbe_v1_5_25.last_processed_seq_no.dissect(buffer, index, packet, parent)

  -- Send Time Ns: int64
  index, send_time_ns = coinbase_deribit_ordersapi_sbe_v1_5_25.send_time_ns.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
coinbase_deribit_ordersapi_sbe_v1_5_25.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.message_header, buffer(offset, 0))
    local index = coinbase_deribit_ordersapi_sbe_v1_5_25.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_deribit_ordersapi_sbe_v1_5_25.message_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Sbe Message: Coinbase Sbe Message

coinbase_deribit_ordersapi_sbe_v1_5_25.sbe_message = {}

-- Display: Sbe Message
coinbase_deribit_ordersapi_sbe_v1_5_25.sbe_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sbe Message
coinbase_deribit_ordersapi_sbe_v1_5_25.sbe_message.fields = function(buffer, offset, packet, parent, size_of_sbe_message)
  local index = offset

  -- Message Header: Struct of 8 fields
  index, message_header = coinbase_deribit_ordersapi_sbe_v1_5_25.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Template Id
  local template_id = buffer(index - 28, 2):le_uint()

  -- Payload: Runtime Type with 43 branches
  index = coinbase_deribit_ordersapi_sbe_v1_5_25.payload.dissect(buffer, index, packet, parent, template_id)

  -- Dependency element: Message Length
  local message_length = buffer(offset + 2, 2):le_uint()

  -- Runtime optional field: Padding
  local padding = nil

  local padding_exists = message_length - (index - offset) > 0

  if padding_exists then

    -- Runtime Size Of: Padding
    local size_of_padding = message_length - (index - offset)

    -- Padding: 0 Byte
    index, padding = coinbase_deribit_ordersapi_sbe_v1_5_25.padding.dissect(buffer, index, packet, parent, size_of_padding)
  end

  return index
end

-- Dissect: Sbe Message
coinbase_deribit_ordersapi_sbe_v1_5_25.sbe_message.dissect = function(buffer, offset, packet, parent, size_of_sbe_message)
  local index = offset + size_of_sbe_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.fields.sbe_message, buffer(offset, 0))
    local decoded, failure = pcall(coinbase_deribit_ordersapi_sbe_v1_5_25.sbe_message.fields, bounded, offset, packet, parent, size_of_sbe_message)
    if not decoded then
      undecoded(failure, parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.experts.undecoded, "Sbe Message does not decode within its "..size_of_sbe_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_coinbase_deribit_ordersapi_sbe_v1_5_25.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Sbe Message reads "..(failure - offset).." of its "..size_of_sbe_message.." bytes")
    end
    tree.set_len(parent, size_of_sbe_message)
    local display = coinbase_deribit_ordersapi_sbe_v1_5_25.sbe_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(coinbase_deribit_ordersapi_sbe_v1_5_25.sbe_message.fields, bounded, offset, packet, parent, size_of_sbe_message)
    if not decoded then
      undecoded(failure, parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25.experts.undecoded, "Sbe Message does not decode within its "..size_of_sbe_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_coinbase_deribit_ordersapi_sbe_v1_5_25.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Sbe Message reads "..(failure - offset).." of its "..size_of_sbe_message.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Sbe Message
local sbe_message_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < coinbase_deribit_ordersapi_sbe_v1_5_25.message_header.size then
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

-----------------------------------------------------------------------
-- Packet: Coinbase Tcp Message Block

coinbase_deribit_ordersapi_sbe_v1_5_25.packet = {}

-- Verify required size of Tcp packet
coinbase_deribit_ordersapi_sbe_v1_5_25.packet.requiredsize = function(buffer)
  return buffer:len() >= coinbase_deribit_ordersapi_sbe_v1_5_25.message_header.size
end

-- Dissect Packet
coinbase_deribit_ordersapi_sbe_v1_5_25.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Sbe Message
  local end_of_payload = buffer:len()

  -- Sbe Message: Struct of 3 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_sbe_message = sbe_message_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_sbe_message < 32 then
      parent:add_proto_expert_info(omi_coinbase_deribit_ordersapi_sbe_v1_5_25.experts.message_length_too_small, "Sbe Message of "..size_of_sbe_message.." bytes ends inside its Message Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_sbe_message):tvb()
      index = coinbase_deribit_ordersapi_sbe_v1_5_25.sbe_message.dissect(frame, index, packet, parent, size_of_sbe_message)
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
function omi_coinbase_deribit_ordersapi_sbe_v1_5_25.init()
end

-- Dissector for Coinbase Deribit OrdersApi Sbe 1.5.25
function omi_coinbase_deribit_ordersapi_sbe_v1_5_25.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_coinbase_deribit_ordersapi_sbe_v1_5_25.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_coinbase_deribit_ordersapi_sbe_v1_5_25, buffer(), omi_coinbase_deribit_ordersapi_sbe_v1_5_25.description, "("..buffer:len().." Bytes)")
  return coinbase_deribit_ordersapi_sbe_v1_5_25.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
coinbase_deribit_ordersapi_sbe_v1_5_25.packet.fingerprint = function(buffer)
  if buffer:len() < 6 then
    return false
  end

  local template_id = buffer(4, 2):le_uint()

  -- Logon Message
  if template_id == 1 then
    return true
  end

  -- Logon Conf Message
  if template_id == 2 then
    return true
  end

  -- Logout Message
  if template_id == 4 then
    return true
  end

  -- Logged Out Message
  if template_id == 5 then
    return true
  end

  -- Heartbeat Message
  if template_id == 10 then
    return true
  end

  -- Test Request Message
  if template_id == 11 then
    return true
  end

  -- Resend Request Message
  if template_id == 20 then
    return true
  end

  -- Gap Fill Message
  if template_id == 21 then
    return true
  end

  -- Reject Message
  if template_id == 30 then
    return true
  end

  -- New Order Request Message
  if template_id == 100 then
    return true
  end

  -- Amend Order Request Message
  if template_id == 110 then
    return true
  end

  -- Cancel Order Request Message
  if template_id == 120 then
    return true
  end

  -- Cancel Order By Id Request Message
  if template_id == 125 then
    return true
  end

  -- Mass Quote Request Message
  if template_id == 130 then
    return true
  end

  -- Mass Cancel Request Message
  if template_id == 140 then
    return true
  end

  -- Mass Quote Cancel Request Message
  if template_id == 145 then
    return true
  end

  -- Get Mass Quote Mmp Status Request Message
  if template_id == 155 then
    return true
  end

  -- Get Orders Mmp Status Request Message
  if template_id == 156 then
    return true
  end

  -- New Order Response Message
  if template_id == 200 then
    return true
  end

  -- New Order Reject Message
  if template_id == 202 then
    return true
  end

  -- Amend Order Response Message
  if template_id == 210 then
    return true
  end

  -- Amend Order Reject Message
  if template_id == 212 then
    return true
  end

  -- Cancel Order Response Message
  if template_id == 220 then
    return true
  end

  -- Cancel Order Reject Message
  if template_id == 222 then
    return true
  end

  -- Mass Quote Response Message
  if template_id == 230 then
    return true
  end

  -- Mass Quote Reject Message
  if template_id == 232 then
    return true
  end

  -- Mass Cancel Response Message
  if template_id == 240 then
    return true
  end

  -- Mass Cancel Reject Message
  if template_id == 242 then
    return true
  end

  -- Get Mass Quote Mmp Status Response Message
  if template_id == 280 then
    return true
  end

  -- Get Mass Quote Mmp Status Reject Message
  if template_id == 281 then
    return true
  end

  -- Get Orders Mmp Status Response Message
  if template_id == 282 then
    return true
  end

  -- Get Orders Mmp Status Reject Message
  if template_id == 283 then
    return true
  end

  -- Order Filled Message
  if template_id == 300 then
    return true
  end

  -- Orders Canceled Message
  if template_id == 310 then
    return true
  end

  -- Order Placed Message
  if template_id == 312 then
    return true
  end

  -- Mass Quote Orders Placed Message
  if template_id == 314 then
    return true
  end

  -- Order Fills Continued Message
  if template_id == 316 then
    return true
  end

  -- Mass Quote Fills Continued Message
  if template_id == 318 then
    return true
  end

  -- Mass Quote Mmp Triggered Message
  if template_id == 320 then
    return true
  end

  -- Orders Mmp Triggered Message
  if template_id == 322 then
    return true
  end

  -- Mass Quote Mmp Unfrozen Message
  if template_id == 324 then
    return true
  end

  -- Orders Mmp Unfrozen Message
  if template_id == 326 then
    return true
  end

  -- Position Moved Message
  if template_id == 330 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Verify Protocol Id Field
coinbase_deribit_ordersapi_sbe_v1_5_25.protocol_id.verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 0 + 1 then
    return false
  end

  -- Attempt to read field
  local value = buffer(0, 1):uint()

  if value == 219 then
    return true
  end

  return false
end

-- Dissector Heuristic for Coinbase Deribit OrdersApi Sbe 1.5.25 (Tcp)
local function omi_coinbase_deribit_ordersapi_sbe_v1_5_25_tcp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not coinbase_deribit_ordersapi_sbe_v1_5_25.packet.requiredsize(buffer) then return false end

  -- Verify Protocol Id
  if not coinbase_deribit_ordersapi_sbe_v1_5_25.protocol_id.verify(buffer) then return false end

  -- Verify the frame matches this tcp packet message dispatch
  if not coinbase_deribit_ordersapi_sbe_v1_5_25.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_coinbase_deribit_ordersapi_sbe_v1_5_25
  omi_coinbase_deribit_ordersapi_sbe_v1_5_25.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Coinbase Deribit OrdersApi Sbe 1.5.25
omi_coinbase_deribit_ordersapi_sbe_v1_5_25:register_heuristic("tcp", omi_coinbase_deribit_ordersapi_sbe_v1_5_25_tcp_heuristic)

-- Register Coinbase Deribit OrdersApi Sbe 1.5.25 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_coinbase_deribit_ordersapi_sbe_v1_5_25)
