-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Moex Asts OrderEntry Twime 1.2 Protocol
local omi_moex_asts_orderentry_twime_v1_2 = Proto("Omi.Moex.Asts.OrderEntry.Twime.v1.2", "Moex Asts OrderEntry Twime 1.2")

-- Protocol table
local moex_asts_orderentry_twime_v1_2 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Moex Asts OrderEntry Twime 1.2 Fields
omi_moex_asts_orderentry_twime_v1_2.fields.account = ProtoField.new("Account", "moex.asts.orderentry.twime.v1.2.account", ftypes.STRING)
omi_moex_asts_orderentry_twime_v1_2.fields.begin_seq_no = ProtoField.new("Begin Seq No", "moex.asts.orderentry.twime.v1.2.beginseqno", ftypes.UINT64, nil, nil, nil, "BeginSeqNo")
omi_moex_asts_orderentry_twime_v1_2.fields.block_length = ProtoField.new("Block Length", "moex.asts.orderentry.twime.v1.2.blocklength", ftypes.UINT16, nil, nil, nil, "Message body length")
omi_moex_asts_orderentry_twime_v1_2.fields.board = ProtoField.new("Board", "moex.asts.orderentry.twime.v1.2.board", ftypes.STRING)
omi_moex_asts_orderentry_twime_v1_2.fields.broker_ref = ProtoField.new("Broker Ref", "moex.asts.orderentry.twime.v1.2.brokerref", ftypes.STRING, nil, nil, nil, "BrokerRef")
omi_moex_asts_orderentry_twime_v1_2.fields.cash_order_qty = ProtoField.new("Cash Order Qty", "moex.asts.orderentry.twime.v1.2.cashorderqty", ftypes.DOUBLE, nil, nil, nil, "CashOrderQty")
omi_moex_asts_orderentry_twime_v1_2.fields.cl_ord_id = ProtoField.new("Cl Ord Id", "moex.asts.orderentry.twime.v1.2.clordid", ftypes.UINT64, nil, nil, nil, "ClOrdID")
omi_moex_asts_orderentry_twime_v1_2.fields.client_code = ProtoField.new("Client Code", "moex.asts.orderentry.twime.v1.2.clientcode", ftypes.STRING, nil, nil, nil, "ClientCode")
omi_moex_asts_orderentry_twime_v1_2.fields.compliance_id = ProtoField.new("Compliance Id", "moex.asts.orderentry.twime.v1.2.complianceid", ftypes.STRING, nil, nil, nil, "ComplianceID")
omi_moex_asts_orderentry_twime_v1_2.fields.count = ProtoField.new("Count", "moex.asts.orderentry.twime.v1.2.count", ftypes.UINT32)
omi_moex_asts_orderentry_twime_v1_2.fields.cxl_qty = ProtoField.new("Cxl Qty", "moex.asts.orderentry.twime.v1.2.cxlqty", ftypes.UINT64, nil, nil, nil, "CxlQty")
omi_moex_asts_orderentry_twime_v1_2.fields.effective_time = ProtoField.new("Effective Time", "moex.asts.orderentry.twime.v1.2.effectivetime", ftypes.UINT64, nil, nil, nil, "EffectiveTime")
omi_moex_asts_orderentry_twime_v1_2.fields.establishment_reject_code = ProtoField.new("Establishment Reject Code", "moex.asts.orderentry.twime.v1.2.establishmentrejectcode", ftypes.UINT16, nil, nil, nil, "EstablishmentRejectCode")
omi_moex_asts_orderentry_twime_v1_2.fields.exec_type = ProtoField.new("Exec Type", "moex.asts.orderentry.twime.v1.2.exectype", ftypes.STRING, nil, nil, nil, "ExecType")
omi_moex_asts_orderentry_twime_v1_2.fields.keep_alive_interval = ProtoField.new("Keep Alive Interval", "moex.asts.orderentry.twime.v1.2.keepaliveinterval", ftypes.UINT16, nil, nil, nil, "KeepAliveInterval")
omi_moex_asts_orderentry_twime_v1_2.fields.last_liquidity_ind = ProtoField.new("Last Liquidity Ind", "moex.asts.orderentry.twime.v1.2.lastliquidityind", ftypes.INT8, nil, nil, nil, "LastLiquidityInd")
omi_moex_asts_orderentry_twime_v1_2.fields.last_px = ProtoField.new("Last Px", "moex.asts.orderentry.twime.v1.2.lastpx", ftypes.DOUBLE, nil, nil, nil, "LastPx")
omi_moex_asts_orderentry_twime_v1_2.fields.last_qty = ProtoField.new("Last Qty", "moex.asts.orderentry.twime.v1.2.lastqty", ftypes.UINT64, nil, nil, nil, "LastQty")
omi_moex_asts_orderentry_twime_v1_2.fields.leaves_qty = ProtoField.new("Leaves Qty", "moex.asts.orderentry.twime.v1.2.leavesqty", ftypes.UINT64, nil, nil, nil, "LeavesQty")
omi_moex_asts_orderentry_twime_v1_2.fields.liquidity_type = ProtoField.new("Liquidity Type", "moex.asts.orderentry.twime.v1.2.liquiditytype", ftypes.STRING, nil, nil, nil, "LiquidityType")
omi_moex_asts_orderentry_twime_v1_2.fields.max_floor = ProtoField.new("Max Floor", "moex.asts.orderentry.twime.v1.2.maxfloor", ftypes.UINT64, nil, nil, nil, "MaxFloor")
omi_moex_asts_orderentry_twime_v1_2.fields.max_price_levels = ProtoField.new("Max Price Levels", "moex.asts.orderentry.twime.v1.2.maxpricelevels", ftypes.INT8, nil, nil, nil, "MaxPriceLevels")
omi_moex_asts_orderentry_twime_v1_2.fields.md_entry_id = ProtoField.new("Md Entry Id", "moex.asts.orderentry.twime.v1.2.mdentryid", ftypes.UINT64, nil, nil, nil, "MDEntryID")
omi_moex_asts_orderentry_twime_v1_2.fields.msg_seq_num = ProtoField.new("Msg Seq Num", "moex.asts.orderentry.twime.v1.2.msgseqnum", ftypes.UINT32, nil, nil, nil, "MsgSeqNum")
omi_moex_asts_orderentry_twime_v1_2.fields.new_password = ProtoField.new("New Password", "moex.asts.orderentry.twime.v1.2.newpassword", ftypes.STRING, nil, nil, nil, "NewPassword")
omi_moex_asts_orderentry_twime_v1_2.fields.next_seq_no = ProtoField.new("Next Seq No", "moex.asts.orderentry.twime.v1.2.nextseqno", ftypes.UINT64, nil, nil, nil, "NextSeqNo")
omi_moex_asts_orderentry_twime_v1_2.fields.next_seq_no_optional = ProtoField.new("Next Seq No Optional", "moex.asts.orderentry.twime.v1.2.nextseqnooptional", ftypes.UINT64, nil, nil, nil, "NextSeqNo")
omi_moex_asts_orderentry_twime_v1_2.fields.ord_cancel_reason = ProtoField.new("Ord Cancel Reason", "moex.asts.orderentry.twime.v1.2.ordcancelreason", ftypes.UINT8, nil, nil, nil, "OrdCancelReason")
omi_moex_asts_orderentry_twime_v1_2.fields.ord_rej_reason = ProtoField.new("Ord Rej Reason", "moex.asts.orderentry.twime.v1.2.ordrejreason", ftypes.UINT16, nil, nil, nil, "OrdRejReason")
omi_moex_asts_orderentry_twime_v1_2.fields.ord_status = ProtoField.new("Ord Status", "moex.asts.orderentry.twime.v1.2.ordstatus", ftypes.INT8, nil, nil, nil, "OrdStatus")
omi_moex_asts_orderentry_twime_v1_2.fields.ord_type = ProtoField.new("Ord Type", "moex.asts.orderentry.twime.v1.2.ordtype", ftypes.STRING, nil, nil, nil, "OrdType")
omi_moex_asts_orderentry_twime_v1_2.fields.order_id = ProtoField.new("Order Id", "moex.asts.orderentry.twime.v1.2.orderid", ftypes.UINT64, nil, nil, nil, "OrderID")
omi_moex_asts_orderentry_twime_v1_2.fields.order_qty = ProtoField.new("Order Qty", "moex.asts.orderentry.twime.v1.2.orderqty", ftypes.UINT64, nil, nil, nil, "OrderQty")
omi_moex_asts_orderentry_twime_v1_2.fields.order_restriction = ProtoField.new("Order Restriction", "moex.asts.orderentry.twime.v1.2.orderrestriction", ftypes.INT8, nil, nil, nil, "OrderRestriction")
omi_moex_asts_orderentry_twime_v1_2.fields.order_restriction_optional = ProtoField.new("Order Restriction Optional", "moex.asts.orderentry.twime.v1.2.orderrestrictionoptional", ftypes.INT8, nil, nil, nil, "OrderRestriction")
omi_moex_asts_orderentry_twime_v1_2.fields.orig_cl_ord_id = ProtoField.new("Orig Cl Ord Id", "moex.asts.orderentry.twime.v1.2.origclordid", ftypes.UINT64, nil, nil, nil, "OrigClOrdID")
omi_moex_asts_orderentry_twime_v1_2.fields.orig_order_id = ProtoField.new("Orig Order Id", "moex.asts.orderentry.twime.v1.2.origorderid", ftypes.UINT64, nil, nil, nil, "OrigOrderID")
omi_moex_asts_orderentry_twime_v1_2.fields.password = ProtoField.new("Password", "moex.asts.orderentry.twime.v1.2.password", ftypes.STRING)
omi_moex_asts_orderentry_twime_v1_2.fields.pre_matched_cum_qty = ProtoField.new("Pre Matched Cum Qty", "moex.asts.orderentry.twime.v1.2.prematchedcumqty", ftypes.UINT64, nil, nil, nil, "PreMatchedCumQty")
omi_moex_asts_orderentry_twime_v1_2.fields.price = ProtoField.new("Price", "moex.asts.orderentry.twime.v1.2.price", ftypes.DOUBLE)
omi_moex_asts_orderentry_twime_v1_2.fields.ref_tag_id = ProtoField.new("Ref Tag Id", "moex.asts.orderentry.twime.v1.2.reftagid", ftypes.UINT32, nil, nil, nil, "RefTagID")
omi_moex_asts_orderentry_twime_v1_2.fields.rej_reason = ProtoField.new("Rej Reason", "moex.asts.orderentry.twime.v1.2.rejreason", ftypes.UINT16, nil, nil, nil, "RejReason")
omi_moex_asts_orderentry_twime_v1_2.fields.request_time_utc = ProtoField.new("Request Time", "moex.asts.orderentry.twime.v1.2.requesttime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "RequestTime")
omi_moex_asts_orderentry_twime_v1_2.fields.request_time = ProtoField.new("Request Time", "moex.asts.orderentry.twime.v1.2.requesttime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "RequestTime")
omi_moex_asts_orderentry_twime_v1_2.fields.request_timestamp_utc = ProtoField.new("Request Timestamp", "moex.asts.orderentry.twime.v1.2.requesttimestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "RequestTimestamp")
omi_moex_asts_orderentry_twime_v1_2.fields.request_timestamp = ProtoField.new("Request Timestamp", "moex.asts.orderentry.twime.v1.2.requesttimestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "RequestTimestamp")
omi_moex_asts_orderentry_twime_v1_2.fields.schema_id = ProtoField.new("Schema Id", "moex.asts.orderentry.twime.v1.2.schemaid", ftypes.UINT16, nil, nil, nil, "Message scheme ID")
omi_moex_asts_orderentry_twime_v1_2.fields.secondary_cl_ord_id = ProtoField.new("Secondary Cl Ord Id", "moex.asts.orderentry.twime.v1.2.secondaryclordid", ftypes.STRING, nil, nil, nil, "SecondaryClOrdID")
omi_moex_asts_orderentry_twime_v1_2.fields.sending_time_utc = ProtoField.new("Sending Time", "moex.asts.orderentry.twime.v1.2.sendingtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "SendingTime")
omi_moex_asts_orderentry_twime_v1_2.fields.sending_time = ProtoField.new("Sending Time", "moex.asts.orderentry.twime.v1.2.sendingtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "SendingTime")
omi_moex_asts_orderentry_twime_v1_2.fields.session_reject_reason = ProtoField.new("Session Reject Reason", "moex.asts.orderentry.twime.v1.2.sessionrejectreason", ftypes.UINT8, nil, nil, nil, "SessionRejectReason")
omi_moex_asts_orderentry_twime_v1_2.fields.side = ProtoField.new("Side", "moex.asts.orderentry.twime.v1.2.side", ftypes.INT8)
omi_moex_asts_orderentry_twime_v1_2.fields.side_optional = ProtoField.new("Side Optional", "moex.asts.orderentry.twime.v1.2.sideoptional", ftypes.INT8, nil, nil, nil, "Side")
omi_moex_asts_orderentry_twime_v1_2.fields.stipulation_value = ProtoField.new("Stipulation Value", "moex.asts.orderentry.twime.v1.2.stipulationvalue", ftypes.INT8, nil, nil, nil, "StipulationValue")
omi_moex_asts_orderentry_twime_v1_2.fields.symbol = ProtoField.new("Symbol", "moex.asts.orderentry.twime.v1.2.symbol", ftypes.STRING)
omi_moex_asts_orderentry_twime_v1_2.fields.template_id = ProtoField.new("Template Id", "moex.asts.orderentry.twime.v1.2.templateid", ftypes.UINT16, nil, nil, nil, "Message ID")
omi_moex_asts_orderentry_twime_v1_2.fields.termination_code = ProtoField.new("Termination Code", "moex.asts.orderentry.twime.v1.2.terminationcode", ftypes.UINT8, nil, nil, nil, "TerminationCode")
omi_moex_asts_orderentry_twime_v1_2.fields.time_in_force = ProtoField.new("Time In Force", "moex.asts.orderentry.twime.v1.2.timeinforce", ftypes.INT8, nil, nil, nil, "TimeInForce")
omi_moex_asts_orderentry_twime_v1_2.fields.time_in_force_optional = ProtoField.new("Time In Force Optional", "moex.asts.orderentry.twime.v1.2.timeinforceoptional", ftypes.INT8, nil, nil, nil, "TimeInForce")
omi_moex_asts_orderentry_twime_v1_2.fields.time_stamp_utc = ProtoField.new("Time Stamp", "moex.asts.orderentry.twime.v1.2.timestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "TimeStamp")
omi_moex_asts_orderentry_twime_v1_2.fields.time_stamp = ProtoField.new("Time Stamp", "moex.asts.orderentry.twime.v1.2.timestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "TimeStamp")
omi_moex_asts_orderentry_twime_v1_2.fields.total_affected_orders = ProtoField.new("Total Affected Orders", "moex.asts.orderentry.twime.v1.2.totalaffectedorders", ftypes.UINT64, nil, nil, nil, "TotalAffectedOrders")
omi_moex_asts_orderentry_twime_v1_2.fields.trade_thru_time = ProtoField.new("Trade Thru Time", "moex.asts.orderentry.twime.v1.2.tradethrutime", ftypes.STRING, nil, nil, nil, "TradeThruTime")
omi_moex_asts_orderentry_twime_v1_2.fields.trd_match_id = ProtoField.new("Trd Match Id", "moex.asts.orderentry.twime.v1.2.trdmatchid", ftypes.UINT64, nil, nil, nil, "TrdMatchID")
omi_moex_asts_orderentry_twime_v1_2.fields.username = ProtoField.new("Username", "moex.asts.orderentry.twime.v1.2.username", ftypes.STRING)
omi_moex_asts_orderentry_twime_v1_2.fields.version = ProtoField.new("Version", "moex.asts.orderentry.twime.v1.2.version", ftypes.UINT16, nil, nil, nil, "Message scheme version")

-- Moex Asts OrderEntry Twime 1.2 Framing
omi_moex_asts_orderentry_twime_v1_2.fields.client_message = ProtoField.new("Client Message", "moex.asts.orderentry.twime.v1.2.clientmessage", ftypes.STRING, nil, nil, nil, "One Sbe message sent by the firm: the unit the Tcp stream repeats")
omi_moex_asts_orderentry_twime_v1_2.fields.client_packet = ProtoField.new("Client Packet", "moex.asts.orderentry.twime.v1.2.clientpacket", ftypes.STRING, nil, nil, nil, "Moex Twime Messages Sent By The Firm")
omi_moex_asts_orderentry_twime_v1_2.fields.sbe_header = ProtoField.new("Sbe Header", "moex.asts.orderentry.twime.v1.2.sbeheader", ftypes.STRING, nil, nil, nil, "Message body length, message id, message scheme id and message scheme version")
omi_moex_asts_orderentry_twime_v1_2.fields.server_message = ProtoField.new("Server Message", "moex.asts.orderentry.twime.v1.2.servermessage", ftypes.STRING, nil, nil, nil, "One Sbe message sent by the gateway: the unit the Tcp stream repeats")
omi_moex_asts_orderentry_twime_v1_2.fields.server_packet = ProtoField.new("Server Packet", "moex.asts.orderentry.twime.v1.2.serverpacket", ftypes.STRING, nil, nil, nil, "Moex Twime Messages Sent By The Gateway")

-- Moex Asts OrderEntry 1.2 Application Messages
omi_moex_asts_orderentry_twime_v1_2.fields.business_message_reject_message = ProtoField.new("Business Message Reject Message", "moex.asts.orderentry.twime.v1.2.businessmessagerejectmessage", ftypes.STRING, nil, nil, nil, "BusinessMessageRejectMessage")
omi_moex_asts_orderentry_twime_v1_2.fields.change_password_ack_message = ProtoField.new("Change Password Ack Message", "moex.asts.orderentry.twime.v1.2.changepasswordackmessage", ftypes.STRING, nil, nil, nil, "ChangePasswordAckMessage")
omi_moex_asts_orderentry_twime_v1_2.fields.change_password_message = ProtoField.new("Change Password Message", "moex.asts.orderentry.twime.v1.2.changepasswordmessage", ftypes.STRING, nil, nil, nil, "ChangePasswordMessage")
omi_moex_asts_orderentry_twime_v1_2.fields.change_password_reject_message = ProtoField.new("Change Password Reject Message", "moex.asts.orderentry.twime.v1.2.changepasswordrejectmessage", ftypes.STRING, nil, nil, nil, "ChangePasswordRejectMessage")
omi_moex_asts_orderentry_twime_v1_2.fields.establish_message = ProtoField.new("Establish Message", "moex.asts.orderentry.twime.v1.2.establishmessage", ftypes.STRING, nil, nil, nil, "EstablishMessage")
omi_moex_asts_orderentry_twime_v1_2.fields.establishment_ack_message = ProtoField.new("Establishment Ack Message", "moex.asts.orderentry.twime.v1.2.establishmentackmessage", ftypes.STRING, nil, nil, nil, "EstablishmentAckMessage")
omi_moex_asts_orderentry_twime_v1_2.fields.establishment_reject_message = ProtoField.new("Establishment Reject Message", "moex.asts.orderentry.twime.v1.2.establishmentrejectmessage", ftypes.STRING, nil, nil, nil, "EstablishmentRejectMessage")
omi_moex_asts_orderentry_twime_v1_2.fields.execution_report_message = ProtoField.new("Execution Report Message", "moex.asts.orderentry.twime.v1.2.executionreportmessage", ftypes.STRING, nil, nil, nil, "ExecutionReportMessage")
omi_moex_asts_orderentry_twime_v1_2.fields.new_order_single_message = ProtoField.new("New Order Single Message", "moex.asts.orderentry.twime.v1.2.newordersinglemessage", ftypes.STRING, nil, nil, nil, "NewOrderSingleMessage")
omi_moex_asts_orderentry_twime_v1_2.fields.order_cancel_request_message = ProtoField.new("Order Cancel Request Message", "moex.asts.orderentry.twime.v1.2.ordercancelrequestmessage", ftypes.STRING, nil, nil, nil, "OrderCancelRequestMessage")
omi_moex_asts_orderentry_twime_v1_2.fields.order_mass_cancel_report_message = ProtoField.new("Order Mass Cancel Report Message", "moex.asts.orderentry.twime.v1.2.ordermasscancelreportmessage", ftypes.STRING, nil, nil, nil, "OrderMassCancelReportMessage")
omi_moex_asts_orderentry_twime_v1_2.fields.order_mass_cancel_request_message = ProtoField.new("Order Mass Cancel Request Message", "moex.asts.orderentry.twime.v1.2.ordermasscancelrequestmessage", ftypes.STRING, nil, nil, nil, "OrderMassCancelRequestMessage")
omi_moex_asts_orderentry_twime_v1_2.fields.order_replace_request_message = ProtoField.new("Order Replace Request Message", "moex.asts.orderentry.twime.v1.2.orderreplacerequestmessage", ftypes.STRING, nil, nil, nil, "OrderReplaceRequestMessage")
omi_moex_asts_orderentry_twime_v1_2.fields.retransmission_message = ProtoField.new("Retransmission Message", "moex.asts.orderentry.twime.v1.2.retransmissionmessage", ftypes.STRING, nil, nil, nil, "RetransmissionMessage")
omi_moex_asts_orderentry_twime_v1_2.fields.retransmit_request_message = ProtoField.new("Retransmit Request Message", "moex.asts.orderentry.twime.v1.2.retransmitrequestmessage", ftypes.STRING, nil, nil, nil, "RetransmitRequestMessage")
omi_moex_asts_orderentry_twime_v1_2.fields.sequence_message = ProtoField.new("Sequence Message", "moex.asts.orderentry.twime.v1.2.sequencemessage", ftypes.STRING, nil, nil, nil, "SequenceMessage")
omi_moex_asts_orderentry_twime_v1_2.fields.session_reject_message = ProtoField.new("Session Reject Message", "moex.asts.orderentry.twime.v1.2.sessionrejectmessage", ftypes.STRING, nil, nil, nil, "SessionRejectMessage")
omi_moex_asts_orderentry_twime_v1_2.fields.terminate_message = ProtoField.new("Terminate Message", "moex.asts.orderentry.twime.v1.2.terminatemessage", ftypes.STRING, nil, nil, nil, "TerminateMessage")

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_moex_asts_orderentry_twime_v1_2.experts.undecoded = ProtoExpert.new("moex.asts.orderentry.twime.v1.2.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_moex_asts_orderentry_twime_v1_2.experts.trailing_bytes = ProtoExpert.new("moex.asts.orderentry.twime.v1.2.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)

-----------------------------------------------------------------------
-- Moex Asts OrderEntry Twime 1.2 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "Time of Day", 1 },
  { 3, "DateTime Local", 2 },
  { 4, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
moex_asts_orderentry_twime_v1_2.timestamp_format = 3

-- assumed connection role
local role_enum = {
  { 1, "Resolve from the conversation", 0 },
  { 2, "Initiator", 1 },
  { 3, "Acceptor", 2 }
}


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Moex Asts OrderEntry Twime 1.2 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true

-- Register Moex Asts OrderEntry Twime 1.2 Show Options
omi_moex_asts_orderentry_twime_v1_2.prefs.acceptor_port = Pref.uint("Acceptor Port", 0, "Port the acceptor listens on; 0 resolves each frame's role from its conversation")
omi_moex_asts_orderentry_twime_v1_2.prefs.assume_role = Pref.enum("Assume Role", 0, "Connection role assumed for every frame, for captures that start mid conversation", role_enum, false)
omi_moex_asts_orderentry_twime_v1_2.prefs.swap_sides = Pref.bool("Swap Sides", false, "The first frame seen of each conversation was the acceptor's, not the initiator's; for captures that start mid conversation")
omi_moex_asts_orderentry_twime_v1_2.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_moex_asts_orderentry_twime_v1_2.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_moex_asts_orderentry_twime_v1_2.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")

omi_moex_asts_orderentry_twime_v1_2.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_moex_asts_orderentry_twime_v1_2.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_moex_asts_orderentry_twime_v1_2.prefs.show_application_messages then
    show.application_messages = omi_moex_asts_orderentry_twime_v1_2.prefs.show_application_messages
  end
  if show.headers ~= omi_moex_asts_orderentry_twime_v1_2.prefs.show_headers then
    show.headers = omi_moex_asts_orderentry_twime_v1_2.prefs.show_headers
  end
  if show.structs ~= omi_moex_asts_orderentry_twime_v1_2.prefs.show_structs then
    show.structs = omi_moex_asts_orderentry_twime_v1_2.prefs.show_structs
  end
  if moex_asts_orderentry_twime_v1_2.timestamp_format ~= omi_moex_asts_orderentry_twime_v1_2.prefs.timestamp_format then
    moex_asts_orderentry_twime_v1_2.timestamp_format = omi_moex_asts_orderentry_twime_v1_2.prefs.timestamp_format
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
-- Moex Asts OrderEntry Twime 1.2 Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Account

moex_asts_orderentry_twime_v1_2.account = {}

-- Size: Account
moex_asts_orderentry_twime_v1_2.account.size = 12

-- Display: Account
moex_asts_orderentry_twime_v1_2.account.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Account: No Value"
  end

  return "Account: "..value
end

-- Dissect: Account
moex_asts_orderentry_twime_v1_2.account.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.account.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = moex_asts_orderentry_twime_v1_2.account.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Account: No Value"
  end

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.account, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Begin Seq No

moex_asts_orderentry_twime_v1_2.begin_seq_no = {}

-- Size: Begin Seq No
moex_asts_orderentry_twime_v1_2.begin_seq_no.size = 8

-- Parse: Begin Seq No
moex_asts_orderentry_twime_v1_2.begin_seq_no.parse = TvbRange.le_uint64

-- Display: Begin Seq No
moex_asts_orderentry_twime_v1_2.begin_seq_no.display = function(value)
  return "Begin Seq No: "..value
end

-- Dissect: Begin Seq No
moex_asts_orderentry_twime_v1_2.begin_seq_no.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.begin_seq_no.size
  local range = buffer(offset, length)
  local value = moex_asts_orderentry_twime_v1_2.begin_seq_no.parse(range)
  local display = moex_asts_orderentry_twime_v1_2.begin_seq_no.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.begin_seq_no, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Block Length: Message body length

moex_asts_orderentry_twime_v1_2.block_length = {}

-- Size: Block Length
moex_asts_orderentry_twime_v1_2.block_length.size = 2

-- Parse: Block Length
moex_asts_orderentry_twime_v1_2.block_length.parse = TvbRange.le_uint

-- Display: Block Length
moex_asts_orderentry_twime_v1_2.block_length.display = function(value)
  return "Block Length: "..value
end

-- Dissect: Block Length
moex_asts_orderentry_twime_v1_2.block_length.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.block_length.size
  local range = buffer(offset, length)
  local value = moex_asts_orderentry_twime_v1_2.block_length.parse(range)
  local display = moex_asts_orderentry_twime_v1_2.block_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.block_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Board

moex_asts_orderentry_twime_v1_2.board = {}

-- Size: Board
moex_asts_orderentry_twime_v1_2.board.size = 4

-- Display: Board
moex_asts_orderentry_twime_v1_2.board.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Board: No Value"
  end

  return "Board: "..value
end

-- Dissect: Board
moex_asts_orderentry_twime_v1_2.board.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.board.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = moex_asts_orderentry_twime_v1_2.board.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Board: No Value"
  end

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.board, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Broker Ref

moex_asts_orderentry_twime_v1_2.broker_ref = {}

-- Size: Broker Ref
moex_asts_orderentry_twime_v1_2.broker_ref.size = 20

-- Display: Broker Ref
moex_asts_orderentry_twime_v1_2.broker_ref.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Broker Ref: No Value"
  end

  return "Broker Ref: "..value
end

-- Dissect: Broker Ref
moex_asts_orderentry_twime_v1_2.broker_ref.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.broker_ref.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = moex_asts_orderentry_twime_v1_2.broker_ref.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Broker Ref: No Value"
  end

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.broker_ref, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cash Order Qty

moex_asts_orderentry_twime_v1_2.cash_order_qty = {}

-- Size: Cash Order Qty
moex_asts_orderentry_twime_v1_2.cash_order_qty.size = 8

-- Parse: Cash Order Qty
moex_asts_orderentry_twime_v1_2.cash_order_qty.parse = TvbRange.le_int64

-- Display: Cash Order Qty
moex_asts_orderentry_twime_v1_2.cash_order_qty.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Cash Order Qty: No Value"
  end

  return "Cash Order Qty: "..value
end

-- Translate: Cash Order Qty
moex_asts_orderentry_twime_v1_2.cash_order_qty.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/100
end

-- Dissect: Cash Order Qty
moex_asts_orderentry_twime_v1_2.cash_order_qty.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.cash_order_qty.size
  local range = buffer(offset, length)
  local raw = moex_asts_orderentry_twime_v1_2.cash_order_qty.parse(range)
  local value = moex_asts_orderentry_twime_v1_2.cash_order_qty.translate(raw)
  local display = moex_asts_orderentry_twime_v1_2.cash_order_qty.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.cash_order_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cl Ord Id

moex_asts_orderentry_twime_v1_2.cl_ord_id = {}

-- Size: Cl Ord Id
moex_asts_orderentry_twime_v1_2.cl_ord_id.size = 8

-- Parse: Cl Ord Id
moex_asts_orderentry_twime_v1_2.cl_ord_id.parse = TvbRange.le_uint64

-- Display: Cl Ord Id
moex_asts_orderentry_twime_v1_2.cl_ord_id.display = function(value)
  return "Cl Ord Id: "..value
end

-- Dissect: Cl Ord Id
moex_asts_orderentry_twime_v1_2.cl_ord_id.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.cl_ord_id.size
  local range = buffer(offset, length)
  local value = moex_asts_orderentry_twime_v1_2.cl_ord_id.parse(range)
  local display = moex_asts_orderentry_twime_v1_2.cl_ord_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.cl_ord_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Client Code

moex_asts_orderentry_twime_v1_2.client_code = {}

-- Size: Client Code
moex_asts_orderentry_twime_v1_2.client_code.size = 12

-- Display: Client Code
moex_asts_orderentry_twime_v1_2.client_code.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Client Code: No Value"
  end

  return "Client Code: "..value
end

-- Dissect: Client Code
moex_asts_orderentry_twime_v1_2.client_code.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.client_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = moex_asts_orderentry_twime_v1_2.client_code.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Client Code: No Value"
  end

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.client_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Compliance Id

moex_asts_orderentry_twime_v1_2.compliance_id = {}

-- Size: Compliance Id
moex_asts_orderentry_twime_v1_2.compliance_id.size = 1

-- Display: Compliance Id
moex_asts_orderentry_twime_v1_2.compliance_id.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Compliance Id: No Value"
  end

  if value == " " then
    return "Compliance Id: No Value (<whitespace>)"
  end
  if value == "A" then
    return "Compliance Id: Auto Following Algorithm (A)"
  end
  if value == "R" then
    return "Compliance Id: Algorithmic Code (R)"
  end
  if value == "S" then
    return "Compliance Id: Stop Loss Take Profit (S)"
  end
  if value == "D" then
    return "Compliance Id: Position Closing Margin Call (D)"
  end
  if value == "M" then
    return "Compliance Id: Manual Entry (M)"
  end

  return "Compliance Id: Unknown("..value..")"
end

-- Dissect: Compliance Id
moex_asts_orderentry_twime_v1_2.compliance_id.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.compliance_id.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = moex_asts_orderentry_twime_v1_2.compliance_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Compliance Id: No Value"
  end

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.compliance_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Count

moex_asts_orderentry_twime_v1_2.count = {}

-- Size: Count
moex_asts_orderentry_twime_v1_2.count.size = 4

-- Parse: Count
moex_asts_orderentry_twime_v1_2.count.parse = TvbRange.le_uint

-- Display: Count
moex_asts_orderentry_twime_v1_2.count.display = function(value)
  return "Count: "..value
end

-- Dissect: Count
moex_asts_orderentry_twime_v1_2.count.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.count.size
  local range = buffer(offset, length)
  local value = moex_asts_orderentry_twime_v1_2.count.parse(range)
  local display = moex_asts_orderentry_twime_v1_2.count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cxl Qty

moex_asts_orderentry_twime_v1_2.cxl_qty = {}

-- Size: Cxl Qty
moex_asts_orderentry_twime_v1_2.cxl_qty.size = 8

-- Parse: Cxl Qty
moex_asts_orderentry_twime_v1_2.cxl_qty.parse = TvbRange.le_uint64

-- Display: Cxl Qty
moex_asts_orderentry_twime_v1_2.cxl_qty.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Cxl Qty: No Value"
  end

  return "Cxl Qty: "..value
end

-- Dissect: Cxl Qty
moex_asts_orderentry_twime_v1_2.cxl_qty.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.cxl_qty.size
  local range = buffer(offset, length)
  local value = moex_asts_orderentry_twime_v1_2.cxl_qty.parse(range)
  local display = moex_asts_orderentry_twime_v1_2.cxl_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.cxl_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Effective Time

moex_asts_orderentry_twime_v1_2.effective_time = {}

-- Size: Effective Time
moex_asts_orderentry_twime_v1_2.effective_time.size = 8

-- Parse: Effective Time
moex_asts_orderentry_twime_v1_2.effective_time.parse = TvbRange.le_uint64

-- Display: Effective Time
moex_asts_orderentry_twime_v1_2.effective_time.display = function(value, buffer, offset, packet, parent)
  -- Raw display mode
  if moex_asts_orderentry_twime_v1_2.timestamp_format == 0 then
    return "Effective Time: "..value
  end

  -- Parse nanoseconds since midnight
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  -- Full datetime mode (the day the frame that carried it settled on)
  if moex_asts_orderentry_twime_v1_2.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      local format = moex_asts_orderentry_twime_v1_2.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Effective Time: "..os.date(format, settled + seconds)..string.format("%09d", nanoseconds)
    end
  end

  -- Time of day mode
  return "Effective Time: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", nanoseconds)
end

-- Dissect: Effective Time
moex_asts_orderentry_twime_v1_2.effective_time.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.effective_time.size
  local range = buffer(offset, length)
  local value = moex_asts_orderentry_twime_v1_2.effective_time.parse(range)
  local display = moex_asts_orderentry_twime_v1_2.effective_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.effective_time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Establishment Reject Code

moex_asts_orderentry_twime_v1_2.establishment_reject_code = {}

-- Size: Establishment Reject Code
moex_asts_orderentry_twime_v1_2.establishment_reject_code.size = 2

-- Parse: Establishment Reject Code
moex_asts_orderentry_twime_v1_2.establishment_reject_code.parse = TvbRange.le_uint

-- Display: Establishment Reject Code
moex_asts_orderentry_twime_v1_2.establishment_reject_code.display = function(value)
  return "Establishment Reject Code: "..value
end

-- Dissect: Establishment Reject Code
moex_asts_orderentry_twime_v1_2.establishment_reject_code.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.establishment_reject_code.size
  local range = buffer(offset, length)
  local value = moex_asts_orderentry_twime_v1_2.establishment_reject_code.parse(range)
  local display = moex_asts_orderentry_twime_v1_2.establishment_reject_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.establishment_reject_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exec Type

moex_asts_orderentry_twime_v1_2.exec_type = {}

-- Size: Exec Type
moex_asts_orderentry_twime_v1_2.exec_type.size = 1

-- Display: Exec Type
moex_asts_orderentry_twime_v1_2.exec_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Exec Type: No Value"
  end

  if value == "0" then
    return "Exec Type: New (0)"
  end
  if value == "4" then
    return "Exec Type: Cancel (4)"
  end
  if value == "5" then
    return "Exec Type: Replace (5)"
  end
  if value == "6" then
    return "Exec Type: P Cancel (6)"
  end
  if value == "F" then
    return "Exec Type: Trade (F)"
  end
  if value == "L" then
    return "Exec Type: Pm Trade (L)"
  end
  if value == "H" then
    return "Exec Type: Pm Trade C (H)"
  end

  return "Exec Type: Unknown("..value..")"
end

-- Dissect: Exec Type
moex_asts_orderentry_twime_v1_2.exec_type.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.exec_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = moex_asts_orderentry_twime_v1_2.exec_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.exec_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Keep Alive Interval

moex_asts_orderentry_twime_v1_2.keep_alive_interval = {}

-- Size: Keep Alive Interval
moex_asts_orderentry_twime_v1_2.keep_alive_interval.size = 2

-- Parse: Keep Alive Interval
moex_asts_orderentry_twime_v1_2.keep_alive_interval.parse = TvbRange.le_uint

-- Display: Keep Alive Interval
moex_asts_orderentry_twime_v1_2.keep_alive_interval.display = function(value)
  return "Keep Alive Interval: "..value
end

-- Dissect: Keep Alive Interval
moex_asts_orderentry_twime_v1_2.keep_alive_interval.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.keep_alive_interval.size
  local range = buffer(offset, length)
  local value = moex_asts_orderentry_twime_v1_2.keep_alive_interval.parse(range)
  local display = moex_asts_orderentry_twime_v1_2.keep_alive_interval.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.keep_alive_interval, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Liquidity Ind

moex_asts_orderentry_twime_v1_2.last_liquidity_ind = {}

-- Size: Last Liquidity Ind
moex_asts_orderentry_twime_v1_2.last_liquidity_ind.size = 1

-- Parse: Last Liquidity Ind
moex_asts_orderentry_twime_v1_2.last_liquidity_ind.parse = TvbRange.int

-- Display: Last Liquidity Ind
moex_asts_orderentry_twime_v1_2.last_liquidity_ind.display = function(value)
  if value == 1 then
    return "Last Liquidity Ind: Add (1)"
  end
  if value == 2 then
    return "Last Liquidity Ind: Removed (2)"
  end
  if value == -128 then
    return "Last Liquidity Ind: No Value"
  end

  return "Last Liquidity Ind: Unknown("..value..")"
end

-- Dissect: Last Liquidity Ind
moex_asts_orderentry_twime_v1_2.last_liquidity_ind.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.last_liquidity_ind.size
  local range = buffer(offset, length)
  local value = moex_asts_orderentry_twime_v1_2.last_liquidity_ind.parse(range)
  local display = moex_asts_orderentry_twime_v1_2.last_liquidity_ind.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.last_liquidity_ind, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Px

moex_asts_orderentry_twime_v1_2.last_px = {}

-- Size: Last Px
moex_asts_orderentry_twime_v1_2.last_px.size = 8

-- Parse: Last Px
moex_asts_orderentry_twime_v1_2.last_px.parse = TvbRange.le_int64

-- Display: Last Px
moex_asts_orderentry_twime_v1_2.last_px.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Last Px: No Value"
  end

  return "Last Px: "..value
end

-- Translate: Last Px
moex_asts_orderentry_twime_v1_2.last_px.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Last Px
moex_asts_orderentry_twime_v1_2.last_px.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.last_px.size
  local range = buffer(offset, length)
  local raw = moex_asts_orderentry_twime_v1_2.last_px.parse(range)
  local value = moex_asts_orderentry_twime_v1_2.last_px.translate(raw)
  local display = moex_asts_orderentry_twime_v1_2.last_px.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.last_px, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Qty

moex_asts_orderentry_twime_v1_2.last_qty = {}

-- Size: Last Qty
moex_asts_orderentry_twime_v1_2.last_qty.size = 8

-- Parse: Last Qty
moex_asts_orderentry_twime_v1_2.last_qty.parse = TvbRange.le_uint64

-- Display: Last Qty
moex_asts_orderentry_twime_v1_2.last_qty.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Last Qty: No Value"
  end

  return "Last Qty: "..value
end

-- Dissect: Last Qty
moex_asts_orderentry_twime_v1_2.last_qty.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.last_qty.size
  local range = buffer(offset, length)
  local value = moex_asts_orderentry_twime_v1_2.last_qty.parse(range)
  local display = moex_asts_orderentry_twime_v1_2.last_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.last_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leaves Qty

moex_asts_orderentry_twime_v1_2.leaves_qty = {}

-- Size: Leaves Qty
moex_asts_orderentry_twime_v1_2.leaves_qty.size = 8

-- Parse: Leaves Qty
moex_asts_orderentry_twime_v1_2.leaves_qty.parse = TvbRange.le_uint64

-- Display: Leaves Qty
moex_asts_orderentry_twime_v1_2.leaves_qty.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Leaves Qty: No Value"
  end

  return "Leaves Qty: "..value
end

-- Dissect: Leaves Qty
moex_asts_orderentry_twime_v1_2.leaves_qty.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.leaves_qty.size
  local range = buffer(offset, length)
  local value = moex_asts_orderentry_twime_v1_2.leaves_qty.parse(range)
  local display = moex_asts_orderentry_twime_v1_2.leaves_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.leaves_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Liquidity Type

moex_asts_orderentry_twime_v1_2.liquidity_type = {}

-- Size: Liquidity Type
moex_asts_orderentry_twime_v1_2.liquidity_type.size = 1

-- Display: Liquidity Type
moex_asts_orderentry_twime_v1_2.liquidity_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Liquidity Type: No Value"
  end

  if value == "E" then
    return "Liquidity Type: Quote (E)"
  end
  if value == "I" then
    return "Liquidity Type: Internal (I)"
  end
  if value == 0 then
    return "Liquidity Type: No Value"
  end

  return "Liquidity Type: Unknown("..value..")"
end

-- Dissect: Liquidity Type
moex_asts_orderentry_twime_v1_2.liquidity_type.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.liquidity_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = moex_asts_orderentry_twime_v1_2.liquidity_type.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Liquidity Type: No Value"
  end

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.liquidity_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Max Floor

moex_asts_orderentry_twime_v1_2.max_floor = {}

-- Size: Max Floor
moex_asts_orderentry_twime_v1_2.max_floor.size = 8

-- Parse: Max Floor
moex_asts_orderentry_twime_v1_2.max_floor.parse = TvbRange.le_uint64

-- Display: Max Floor
moex_asts_orderentry_twime_v1_2.max_floor.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Max Floor: No Value"
  end

  return "Max Floor: "..value
end

-- Dissect: Max Floor
moex_asts_orderentry_twime_v1_2.max_floor.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.max_floor.size
  local range = buffer(offset, length)
  local value = moex_asts_orderentry_twime_v1_2.max_floor.parse(range)
  local display = moex_asts_orderentry_twime_v1_2.max_floor.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.max_floor, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Max Price Levels

moex_asts_orderentry_twime_v1_2.max_price_levels = {}

-- Size: Max Price Levels
moex_asts_orderentry_twime_v1_2.max_price_levels.size = 1

-- Parse: Max Price Levels
moex_asts_orderentry_twime_v1_2.max_price_levels.parse = TvbRange.int

-- Display: Max Price Levels
moex_asts_orderentry_twime_v1_2.max_price_levels.labels = {
  [0] = "Max Price Levels: Split (0)",
  [1] = "Max Price Levels: One (1)",
}

moex_asts_orderentry_twime_v1_2.max_price_levels.display = function(value)
  return moex_asts_orderentry_twime_v1_2.max_price_levels.labels[value] or "Max Price Levels: Unknown("..value..")"
end

-- Dissect: Max Price Levels
moex_asts_orderentry_twime_v1_2.max_price_levels.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.max_price_levels.size
  local range = buffer(offset, length)
  local value = moex_asts_orderentry_twime_v1_2.max_price_levels.parse(range)
  local display = moex_asts_orderentry_twime_v1_2.max_price_levels.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.max_price_levels, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Md Entry Id

moex_asts_orderentry_twime_v1_2.md_entry_id = {}

-- Size: Md Entry Id
moex_asts_orderentry_twime_v1_2.md_entry_id.size = 8

-- Parse: Md Entry Id
moex_asts_orderentry_twime_v1_2.md_entry_id.parse = TvbRange.le_uint64

-- Display: Md Entry Id
moex_asts_orderentry_twime_v1_2.md_entry_id.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Md Entry Id: No Value"
  end

  return "Md Entry Id: "..value
end

-- Dissect: Md Entry Id
moex_asts_orderentry_twime_v1_2.md_entry_id.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.md_entry_id.size
  local range = buffer(offset, length)
  local value = moex_asts_orderentry_twime_v1_2.md_entry_id.parse(range)
  local display = moex_asts_orderentry_twime_v1_2.md_entry_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.md_entry_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Msg Seq Num

moex_asts_orderentry_twime_v1_2.msg_seq_num = {}

-- Size: Msg Seq Num
moex_asts_orderentry_twime_v1_2.msg_seq_num.size = 4

-- Parse: Msg Seq Num
moex_asts_orderentry_twime_v1_2.msg_seq_num.parse = TvbRange.le_uint

-- Display: Msg Seq Num
moex_asts_orderentry_twime_v1_2.msg_seq_num.display = function(value)
  return "Msg Seq Num: "..value
end

-- Dissect: Msg Seq Num
moex_asts_orderentry_twime_v1_2.msg_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.msg_seq_num.size
  local range = buffer(offset, length)
  local value = moex_asts_orderentry_twime_v1_2.msg_seq_num.parse(range)
  local display = moex_asts_orderentry_twime_v1_2.msg_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.msg_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- New Password

moex_asts_orderentry_twime_v1_2.new_password = {}

-- Size: New Password
moex_asts_orderentry_twime_v1_2.new_password.size = 8

-- Display: New Password
moex_asts_orderentry_twime_v1_2.new_password.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "New Password: No Value"
  end

  return "New Password: "..value
end

-- Dissect: New Password
moex_asts_orderentry_twime_v1_2.new_password.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.new_password.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = moex_asts_orderentry_twime_v1_2.new_password.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "New Password: No Value"
  end

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.new_password, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Next Seq No

moex_asts_orderentry_twime_v1_2.next_seq_no = {}

-- Size: Next Seq No
moex_asts_orderentry_twime_v1_2.next_seq_no.size = 8

-- Parse: Next Seq No
moex_asts_orderentry_twime_v1_2.next_seq_no.parse = TvbRange.le_uint64

-- Display: Next Seq No
moex_asts_orderentry_twime_v1_2.next_seq_no.display = function(value)
  return "Next Seq No: "..value
end

-- Dissect: Next Seq No
moex_asts_orderentry_twime_v1_2.next_seq_no.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.next_seq_no.size
  local range = buffer(offset, length)
  local value = moex_asts_orderentry_twime_v1_2.next_seq_no.parse(range)
  local display = moex_asts_orderentry_twime_v1_2.next_seq_no.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.next_seq_no, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Next Seq No Optional: NextSeqNo

moex_asts_orderentry_twime_v1_2.next_seq_no_optional = {}

-- Size: Next Seq No Optional
moex_asts_orderentry_twime_v1_2.next_seq_no_optional.size = 8

-- Parse: Next Seq No Optional
moex_asts_orderentry_twime_v1_2.next_seq_no_optional.parse = TvbRange.le_uint64

-- Display: Next Seq No Optional
moex_asts_orderentry_twime_v1_2.next_seq_no_optional.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Next Seq No Optional: No Value"
  end

  return "Next Seq No Optional: "..value
end

-- Dissect: Next Seq No Optional
moex_asts_orderentry_twime_v1_2.next_seq_no_optional.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.next_seq_no_optional.size
  local range = buffer(offset, length)
  local value = moex_asts_orderentry_twime_v1_2.next_seq_no_optional.parse(range)
  local display = moex_asts_orderentry_twime_v1_2.next_seq_no_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.next_seq_no_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ord Cancel Reason

moex_asts_orderentry_twime_v1_2.ord_cancel_reason = {}

-- Size: Ord Cancel Reason
moex_asts_orderentry_twime_v1_2.ord_cancel_reason.size = 1

-- Parse: Ord Cancel Reason
moex_asts_orderentry_twime_v1_2.ord_cancel_reason.parse = TvbRange.uint

-- Display: Ord Cancel Reason
moex_asts_orderentry_twime_v1_2.ord_cancel_reason.display = function(value)
  if value == 255 then
    return "Ord Cancel Reason: No Value"
  end
  if value == 0 then
    return "Ord Cancel Reason: By Trading Rules (0)"
  end
  if value == 1 then
    return "Ord Cancel Reason: Price Move Limit Breached (1)"
  end
  if value == 2 then
    return "Ord Cancel Reason: Iceberg Order (2)"
  end
  if value == 3 then
    return "Ord Cancel Reason: Market Order (3)"
  end
  if value == 4 then
    return "Ord Cancel Reason: Market Order With Price (4)"
  end
  if value == 5 then
    return "Ord Cancel Reason: Canceled By Operator (5)"
  end
  if value == 6 then
    return "Ord Cancel Reason: Closing Auction Price Conditions (6)"
  end
  if value == 7 then
    return "Ord Cancel Reason: Canceled Due To Depo Account Suspention (7)"
  end
  if value == 8 then
    return "Ord Cancel Reason: Cancellation Of Unconfirmed Negotiated Orders (8)"
  end
  if value == 9 then
    return "Ord Cancel Reason: Cancellation Of Unconfirmed Transfers (9)"
  end
  if value == 10 then
    return "Ord Cancel Reason: Cancellation Of Orders From External Systems (10)"
  end
  if value == 11 then
    return "Ord Cancel Reason: Cancellation Of Orders Awaiting Activation Event (11)"
  end
  if value == 12 then
    return "Ord Cancel Reason: Cancellation Of Orders Awaiting Activation Time (12)"
  end
  if value == 13 then
    return "Ord Cancel Reason: Canceled During The Market Suspension Sequence (13)"
  end
  if value == 14 then
    return "Ord Cancel Reason: Canceled During The Board Suspension Sequence (14)"
  end
  if value == 15 then
    return "Ord Cancel Reason: Canceled During The Board Trading Mode Change (15)"
  end
  if value == 16 then
    return "Ord Cancel Reason: Canceled During The Security Suspension Sequence (16)"
  end
  if value == 17 then
    return "Ord Cancel Reason: Canceled During The Security Trading Mode Change (17)"
  end
  if value == 18 then
    return "Ord Cancel Reason: Canceled During The Default Management (18)"
  end
  if value == 19 then
    return "Ord Cancel Reason: Canceled To Start Early Settlement (19)"
  end
  if value == 20 then
    return "Ord Cancel Reason: Trading Closed For Bankacc (20)"
  end
  if value == 21 then
    return "Ord Cancel Reason: Canceled On Single Limit Check (21)"
  end
  if value == 22 then
    return "Ord Cancel Reason: Cancel Orders Time Event (22)"
  end
  if value == 23 then
    return "Ord Cancel Reason: Cross Trade Check (23)"
  end
  if value == 24 then
    return "Ord Cancel Reason: Market Maker Trade Check (24)"
  end
  if value == 25 then
    return "Ord Cancel Reason: Not Enough Collateral On Activation (25)"
  end
  if value == 26 then
    return "Ord Cancel Reason: Canceled During The Firm Suspension Sequence (26)"
  end
  if value == 27 then
    return "Ord Cancel Reason: Canceled During The User Suspension Sequence (27)"
  end
  if value == 28 then
    return "Ord Cancel Reason: Canceled During The Trading Account Suspension Sequence (28)"
  end
  if value == 29 then
    return "Ord Cancel Reason: Canceled During The Instrument Group Suspension Sequence (29)"
  end
  if value == 30 then
    return "Ord Cancel Reason: Value Of The Market Order Is Less Then One Lot (30)"
  end
  if value == 31 then
    return "Ord Cancel Reason: Canceled During The Users Trading Suspension Sequence (31)"
  end
  if value == 32 then
    return "Ord Cancel Reason: Canceled Due To The Prohibited Period Order (32)"
  end
  if value == 33 then
    return "Ord Cancel Reason: Canceled During The Client Code Suspension Sequence (33)"
  end
  if value == 34 then
    return "Ord Cancel Reason: Cancellation Of A Passive Order During Cross Trade Check (34)"
  end
  if value == 35 then
    return "Ord Cancel Reason: Market Order Depth Limit Breached (35)"
  end
  if value == 36 then
    return "Ord Cancel Reason: Cancellation Of Active Quotes Due To The Trading Session End (36)"
  end
  if value == 37 then
    return "Ord Cancel Reason: Internal Liquidity Order Is Rejected Before Trade Conclusion With External Quote (37)"
  end
  if value == 38 then
    return "Ord Cancel Reason: Quote Is Rejected Before Matching With Active Order (38)"
  end
  if value == 39 then
    return "Ord Cancel Reason: Canceled Due To Liquidity Provider Confirmation Timeout (39)"
  end
  if value == 40 then
    return "Ord Cancel Reason: Declined By Liquidity Provider (40)"
  end
  if value == 41 then
    return "Ord Cancel Reason: Canceled Due To Collateral Deficiency For External Quote Of Liquidity Provider (41)"
  end

  return "Ord Cancel Reason: Unknown("..value..")"
end

-- Dissect: Ord Cancel Reason
moex_asts_orderentry_twime_v1_2.ord_cancel_reason.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.ord_cancel_reason.size
  local range = buffer(offset, length)
  local value = moex_asts_orderentry_twime_v1_2.ord_cancel_reason.parse(range)
  local display = moex_asts_orderentry_twime_v1_2.ord_cancel_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.ord_cancel_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ord Rej Reason

moex_asts_orderentry_twime_v1_2.ord_rej_reason = {}

-- Size: Ord Rej Reason
moex_asts_orderentry_twime_v1_2.ord_rej_reason.size = 2

-- Parse: Ord Rej Reason
moex_asts_orderentry_twime_v1_2.ord_rej_reason.parse = TvbRange.le_uint

-- Display: Ord Rej Reason
moex_asts_orderentry_twime_v1_2.ord_rej_reason.display = function(value)
  return "Ord Rej Reason: "..value
end

-- Dissect: Ord Rej Reason
moex_asts_orderentry_twime_v1_2.ord_rej_reason.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.ord_rej_reason.size
  local range = buffer(offset, length)
  local value = moex_asts_orderentry_twime_v1_2.ord_rej_reason.parse(range)
  local display = moex_asts_orderentry_twime_v1_2.ord_rej_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.ord_rej_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ord Status

moex_asts_orderentry_twime_v1_2.ord_status = {}

-- Size: Ord Status
moex_asts_orderentry_twime_v1_2.ord_status.size = 1

-- Parse: Ord Status
moex_asts_orderentry_twime_v1_2.ord_status.parse = TvbRange.int

-- Display: Ord Status
moex_asts_orderentry_twime_v1_2.ord_status.labels = {
  [0] = "Ord Status: New (0)",
  [1] = "Ord Status: P Filled (1)",
  [2] = "Ord Status: Filled (2)",
  [4] = "Ord Status: Canceled (4)",
  [6] = "Ord Status: P Canceled (6)",
  [9] = "Ord Status: Suspended (9)",
}

moex_asts_orderentry_twime_v1_2.ord_status.display = function(value)
  return moex_asts_orderentry_twime_v1_2.ord_status.labels[value] or "Ord Status: Unknown("..value..")"
end

-- Dissect: Ord Status
moex_asts_orderentry_twime_v1_2.ord_status.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.ord_status.size
  local range = buffer(offset, length)
  local value = moex_asts_orderentry_twime_v1_2.ord_status.parse(range)
  local display = moex_asts_orderentry_twime_v1_2.ord_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.ord_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ord Type

moex_asts_orderentry_twime_v1_2.ord_type = {}

-- Size: Ord Type
moex_asts_orderentry_twime_v1_2.ord_type.size = 1

-- Display: Ord Type
moex_asts_orderentry_twime_v1_2.ord_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Ord Type: No Value"
  end

  if value == "1" then
    return "Ord Type: Market (1)"
  end
  if value == "2" then
    return "Ord Type: Limit (2)"
  end
  if value == "B" then
    return "Ord Type: Closing Period (B)"
  end

  return "Ord Type: Unknown("..value..")"
end

-- Dissect: Ord Type
moex_asts_orderentry_twime_v1_2.ord_type.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.ord_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = moex_asts_orderentry_twime_v1_2.ord_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.ord_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Id

moex_asts_orderentry_twime_v1_2.order_id = {}

-- Size: Order Id
moex_asts_orderentry_twime_v1_2.order_id.size = 8

-- Parse: Order Id
moex_asts_orderentry_twime_v1_2.order_id.parse = TvbRange.le_uint64

-- Display: Order Id
moex_asts_orderentry_twime_v1_2.order_id.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Order Id: No Value"
  end

  return "Order Id: "..value
end

-- Dissect: Order Id
moex_asts_orderentry_twime_v1_2.order_id.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.order_id.size
  local range = buffer(offset, length)
  local value = moex_asts_orderentry_twime_v1_2.order_id.parse(range)
  local display = moex_asts_orderentry_twime_v1_2.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.order_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Qty

moex_asts_orderentry_twime_v1_2.order_qty = {}

-- Size: Order Qty
moex_asts_orderentry_twime_v1_2.order_qty.size = 8

-- Parse: Order Qty
moex_asts_orderentry_twime_v1_2.order_qty.parse = TvbRange.le_uint64

-- Display: Order Qty
moex_asts_orderentry_twime_v1_2.order_qty.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Order Qty: No Value"
  end

  return "Order Qty: "..value
end

-- Dissect: Order Qty
moex_asts_orderentry_twime_v1_2.order_qty.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.order_qty.size
  local range = buffer(offset, length)
  local value = moex_asts_orderentry_twime_v1_2.order_qty.parse(range)
  local display = moex_asts_orderentry_twime_v1_2.order_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.order_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Restriction

moex_asts_orderentry_twime_v1_2.order_restriction = {}

-- Size: Order Restriction
moex_asts_orderentry_twime_v1_2.order_restriction.size = 1

-- Parse: Order Restriction
moex_asts_orderentry_twime_v1_2.order_restriction.parse = TvbRange.int

-- Display: Order Restriction
moex_asts_orderentry_twime_v1_2.order_restriction.display = function(value)
  if value == 5 then
    return "Order Restriction: Market Maker (5)"
  end
  if value == -128 then
    return "Order Restriction: No Value"
  end

  return "Order Restriction: Unknown("..value..")"
end

-- Dissect: Order Restriction
moex_asts_orderentry_twime_v1_2.order_restriction.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.order_restriction.size
  local range = buffer(offset, length)
  local value = moex_asts_orderentry_twime_v1_2.order_restriction.parse(range)
  local display = moex_asts_orderentry_twime_v1_2.order_restriction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.order_restriction, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Restriction Optional: OrderRestriction

moex_asts_orderentry_twime_v1_2.order_restriction_optional = {}

-- Size: Order Restriction Optional
moex_asts_orderentry_twime_v1_2.order_restriction_optional.size = 1

-- Parse: Order Restriction Optional
moex_asts_orderentry_twime_v1_2.order_restriction_optional.parse = TvbRange.int

-- Display: Order Restriction Optional
moex_asts_orderentry_twime_v1_2.order_restriction_optional.display = function(value)
  if value == 5 then
    return "Order Restriction Optional: Market Maker (5)"
  end
  if value == -128 then
    return "Order Restriction Optional: No Value"
  end

  return "Order Restriction Optional: Unknown("..value..")"
end

-- Dissect: Order Restriction Optional
moex_asts_orderentry_twime_v1_2.order_restriction_optional.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.order_restriction_optional.size
  local range = buffer(offset, length)
  local value = moex_asts_orderentry_twime_v1_2.order_restriction_optional.parse(range)
  local display = moex_asts_orderentry_twime_v1_2.order_restriction_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.order_restriction_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Orig Cl Ord Id

moex_asts_orderentry_twime_v1_2.orig_cl_ord_id = {}

-- Size: Orig Cl Ord Id
moex_asts_orderentry_twime_v1_2.orig_cl_ord_id.size = 8

-- Parse: Orig Cl Ord Id
moex_asts_orderentry_twime_v1_2.orig_cl_ord_id.parse = TvbRange.le_uint64

-- Display: Orig Cl Ord Id
moex_asts_orderentry_twime_v1_2.orig_cl_ord_id.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Orig Cl Ord Id: No Value"
  end

  return "Orig Cl Ord Id: "..value
end

-- Dissect: Orig Cl Ord Id
moex_asts_orderentry_twime_v1_2.orig_cl_ord_id.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.orig_cl_ord_id.size
  local range = buffer(offset, length)
  local value = moex_asts_orderentry_twime_v1_2.orig_cl_ord_id.parse(range)
  local display = moex_asts_orderentry_twime_v1_2.orig_cl_ord_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.orig_cl_ord_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Orig Order Id

moex_asts_orderentry_twime_v1_2.orig_order_id = {}

-- Size: Orig Order Id
moex_asts_orderentry_twime_v1_2.orig_order_id.size = 8

-- Parse: Orig Order Id
moex_asts_orderentry_twime_v1_2.orig_order_id.parse = TvbRange.le_uint64

-- Display: Orig Order Id
moex_asts_orderentry_twime_v1_2.orig_order_id.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Orig Order Id: No Value"
  end

  return "Orig Order Id: "..value
end

-- Dissect: Orig Order Id
moex_asts_orderentry_twime_v1_2.orig_order_id.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.orig_order_id.size
  local range = buffer(offset, length)
  local value = moex_asts_orderentry_twime_v1_2.orig_order_id.parse(range)
  local display = moex_asts_orderentry_twime_v1_2.orig_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.orig_order_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Password

moex_asts_orderentry_twime_v1_2.password = {}

-- Size: Password
moex_asts_orderentry_twime_v1_2.password.size = 8

-- Display: Password
moex_asts_orderentry_twime_v1_2.password.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Password: No Value"
  end

  return "Password: "..value
end

-- Dissect: Password
moex_asts_orderentry_twime_v1_2.password.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.password.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = moex_asts_orderentry_twime_v1_2.password.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Password: No Value"
  end

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.password, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Pre Matched Cum Qty

moex_asts_orderentry_twime_v1_2.pre_matched_cum_qty = {}

-- Size: Pre Matched Cum Qty
moex_asts_orderentry_twime_v1_2.pre_matched_cum_qty.size = 8

-- Parse: Pre Matched Cum Qty
moex_asts_orderentry_twime_v1_2.pre_matched_cum_qty.parse = TvbRange.le_uint64

-- Display: Pre Matched Cum Qty
moex_asts_orderentry_twime_v1_2.pre_matched_cum_qty.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Pre Matched Cum Qty: No Value"
  end

  return "Pre Matched Cum Qty: "..value
end

-- Dissect: Pre Matched Cum Qty
moex_asts_orderentry_twime_v1_2.pre_matched_cum_qty.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.pre_matched_cum_qty.size
  local range = buffer(offset, length)
  local value = moex_asts_orderentry_twime_v1_2.pre_matched_cum_qty.parse(range)
  local display = moex_asts_orderentry_twime_v1_2.pre_matched_cum_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.pre_matched_cum_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price

moex_asts_orderentry_twime_v1_2.price = {}

-- Size: Price
moex_asts_orderentry_twime_v1_2.price.size = 8

-- Parse: Price
moex_asts_orderentry_twime_v1_2.price.parse = TvbRange.le_int64

-- Display: Price
moex_asts_orderentry_twime_v1_2.price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Price: No Value"
  end

  return "Price: "..value
end

-- Translate: Price
moex_asts_orderentry_twime_v1_2.price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Price
moex_asts_orderentry_twime_v1_2.price.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.price.size
  local range = buffer(offset, length)
  local raw = moex_asts_orderentry_twime_v1_2.price.parse(range)
  local value = moex_asts_orderentry_twime_v1_2.price.translate(raw)
  local display = moex_asts_orderentry_twime_v1_2.price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ref Tag Id

moex_asts_orderentry_twime_v1_2.ref_tag_id = {}

-- Size: Ref Tag Id
moex_asts_orderentry_twime_v1_2.ref_tag_id.size = 4

-- Parse: Ref Tag Id
moex_asts_orderentry_twime_v1_2.ref_tag_id.parse = TvbRange.le_uint

-- Display: Ref Tag Id
moex_asts_orderentry_twime_v1_2.ref_tag_id.display = function(value)
  return "Ref Tag Id: "..value
end

-- Dissect: Ref Tag Id
moex_asts_orderentry_twime_v1_2.ref_tag_id.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.ref_tag_id.size
  local range = buffer(offset, length)
  local value = moex_asts_orderentry_twime_v1_2.ref_tag_id.parse(range)
  local display = moex_asts_orderentry_twime_v1_2.ref_tag_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.ref_tag_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Rej Reason

moex_asts_orderentry_twime_v1_2.rej_reason = {}

-- Size: Rej Reason
moex_asts_orderentry_twime_v1_2.rej_reason.size = 2

-- Parse: Rej Reason
moex_asts_orderentry_twime_v1_2.rej_reason.parse = TvbRange.le_uint

-- Display: Rej Reason
moex_asts_orderentry_twime_v1_2.rej_reason.display = function(value)
  return "Rej Reason: "..value
end

-- Dissect: Rej Reason
moex_asts_orderentry_twime_v1_2.rej_reason.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.rej_reason.size
  local range = buffer(offset, length)
  local value = moex_asts_orderentry_twime_v1_2.rej_reason.parse(range)
  local display = moex_asts_orderentry_twime_v1_2.rej_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.rej_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Request Time

moex_asts_orderentry_twime_v1_2.request_time = {}

-- Size: Request Time
moex_asts_orderentry_twime_v1_2.request_time.size = 8

-- Parse: Request Time
moex_asts_orderentry_twime_v1_2.request_time.parse = TvbRange.le_uint64

-- Dissect: Request Time
moex_asts_orderentry_twime_v1_2.request_time.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.request_time.size
  local range = buffer(offset, length)
  local value = moex_asts_orderentry_twime_v1_2.request_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_moex_asts_orderentry_twime_v1_2.fields.request_time
  if moex_asts_orderentry_twime_v1_2.timestamp_format == 3 then field = omi_moex_asts_orderentry_twime_v1_2.fields.request_time_utc end

  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Request Time: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Request Timestamp

moex_asts_orderentry_twime_v1_2.request_timestamp = {}

-- Size: Request Timestamp
moex_asts_orderentry_twime_v1_2.request_timestamp.size = 8

-- Parse: Request Timestamp
moex_asts_orderentry_twime_v1_2.request_timestamp.parse = TvbRange.le_uint64

-- Dissect: Request Timestamp
moex_asts_orderentry_twime_v1_2.request_timestamp.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.request_timestamp.size
  local range = buffer(offset, length)
  local value = moex_asts_orderentry_twime_v1_2.request_timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_moex_asts_orderentry_twime_v1_2.fields.request_timestamp
  if moex_asts_orderentry_twime_v1_2.timestamp_format == 3 then field = omi_moex_asts_orderentry_twime_v1_2.fields.request_timestamp_utc end

  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Request Timestamp: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Schema Id: Message scheme ID

moex_asts_orderentry_twime_v1_2.schema_id = {}

-- Size: Schema Id
moex_asts_orderentry_twime_v1_2.schema_id.size = 2

-- Parse: Schema Id
moex_asts_orderentry_twime_v1_2.schema_id.parse = TvbRange.le_uint

-- Display: Schema Id
moex_asts_orderentry_twime_v1_2.schema_id.display = function(value)
  if value == 22343 then
    return "Schema Id: Sbe Asts Gw (22343)"
  end

  return "Schema Id: Unknown("..value..")"
end

-- Dissect: Schema Id
moex_asts_orderentry_twime_v1_2.schema_id.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.schema_id.size
  local range = buffer(offset, length)
  local value = moex_asts_orderentry_twime_v1_2.schema_id.parse(range)
  local display = moex_asts_orderentry_twime_v1_2.schema_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.schema_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Secondary Cl Ord Id

moex_asts_orderentry_twime_v1_2.secondary_cl_ord_id = {}

-- Size: Secondary Cl Ord Id
moex_asts_orderentry_twime_v1_2.secondary_cl_ord_id.size = 12

-- Display: Secondary Cl Ord Id
moex_asts_orderentry_twime_v1_2.secondary_cl_ord_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Secondary Cl Ord Id: No Value"
  end

  return "Secondary Cl Ord Id: "..value
end

-- Dissect: Secondary Cl Ord Id
moex_asts_orderentry_twime_v1_2.secondary_cl_ord_id.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.secondary_cl_ord_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = moex_asts_orderentry_twime_v1_2.secondary_cl_ord_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Secondary Cl Ord Id: No Value"
  end

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.secondary_cl_ord_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sending Time

moex_asts_orderentry_twime_v1_2.sending_time = {}

-- Size: Sending Time
moex_asts_orderentry_twime_v1_2.sending_time.size = 8

-- Parse: Sending Time
moex_asts_orderentry_twime_v1_2.sending_time.parse = TvbRange.le_uint64

-- Dissect: Sending Time
moex_asts_orderentry_twime_v1_2.sending_time.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.sending_time.size
  local range = buffer(offset, length)
  local value = moex_asts_orderentry_twime_v1_2.sending_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_moex_asts_orderentry_twime_v1_2.fields.sending_time
  if moex_asts_orderentry_twime_v1_2.timestamp_format == 3 then field = omi_moex_asts_orderentry_twime_v1_2.fields.sending_time_utc end

  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Sending Time: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Session Reject Reason

moex_asts_orderentry_twime_v1_2.session_reject_reason = {}

-- Size: Session Reject Reason
moex_asts_orderentry_twime_v1_2.session_reject_reason.size = 1

-- Parse: Session Reject Reason
moex_asts_orderentry_twime_v1_2.session_reject_reason.parse = TvbRange.uint

-- Display: Session Reject Reason
moex_asts_orderentry_twime_v1_2.session_reject_reason.labels = {
  [1] = "Session Reject Reason: User Name Invalid (1)",
  [5] = "Session Reject Reason: Value Is Incorrect (5)",
  [100] = "Session Reject Reason: System Is Unavailable (100)",
  [101] = "Session Reject Reason: Cl Ord Id Is Not Unique (101)",
  [99] = "Session Reject Reason: Other (99)",
}

moex_asts_orderentry_twime_v1_2.session_reject_reason.display = function(value)
  return moex_asts_orderentry_twime_v1_2.session_reject_reason.labels[value] or "Session Reject Reason: Unknown("..value..")"
end

-- Dissect: Session Reject Reason
moex_asts_orderentry_twime_v1_2.session_reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.session_reject_reason.size
  local range = buffer(offset, length)
  local value = moex_asts_orderentry_twime_v1_2.session_reject_reason.parse(range)
  local display = moex_asts_orderentry_twime_v1_2.session_reject_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.session_reject_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Side

moex_asts_orderentry_twime_v1_2.side = {}

-- Size: Side
moex_asts_orderentry_twime_v1_2.side.size = 1

-- Parse: Side
moex_asts_orderentry_twime_v1_2.side.parse = TvbRange.int

-- Display: Side
moex_asts_orderentry_twime_v1_2.side.labels = {
  [1] = "Side: Buy (1)",
  [2] = "Side: Sell (2)",
}

moex_asts_orderentry_twime_v1_2.side.display = function(value)
  return moex_asts_orderentry_twime_v1_2.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
moex_asts_orderentry_twime_v1_2.side.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.side.size
  local range = buffer(offset, length)
  local value = moex_asts_orderentry_twime_v1_2.side.parse(range)
  local display = moex_asts_orderentry_twime_v1_2.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Side Optional: Side

moex_asts_orderentry_twime_v1_2.side_optional = {}

-- Size: Side Optional
moex_asts_orderentry_twime_v1_2.side_optional.size = 1

-- Parse: Side Optional
moex_asts_orderentry_twime_v1_2.side_optional.parse = TvbRange.int

-- Display: Side Optional
moex_asts_orderentry_twime_v1_2.side_optional.display = function(value)
  if value == 1 then
    return "Side Optional: Buy (1)"
  end
  if value == 2 then
    return "Side Optional: Sell (2)"
  end
  if value == -128 then
    return "Side Optional: No Value"
  end

  return "Side Optional: Unknown("..value..")"
end

-- Dissect: Side Optional
moex_asts_orderentry_twime_v1_2.side_optional.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.side_optional.size
  local range = buffer(offset, length)
  local value = moex_asts_orderentry_twime_v1_2.side_optional.parse(range)
  local display = moex_asts_orderentry_twime_v1_2.side_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.side_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Stipulation Value

moex_asts_orderentry_twime_v1_2.stipulation_value = {}

-- Size: Stipulation Value
moex_asts_orderentry_twime_v1_2.stipulation_value.size = 1

-- Parse: Stipulation Value
moex_asts_orderentry_twime_v1_2.stipulation_value.parse = TvbRange.int

-- Display: Stipulation Value
moex_asts_orderentry_twime_v1_2.stipulation_value.display = function(value)
  if value == 0 then
    return "Stipulation Value: Regular (0)"
  end
  if value == 1 then
    return "Stipulation Value: Iceberg (1)"
  end
  if value == -128 then
    return "Stipulation Value: No Value"
  end

  return "Stipulation Value: Unknown("..value..")"
end

-- Dissect: Stipulation Value
moex_asts_orderentry_twime_v1_2.stipulation_value.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.stipulation_value.size
  local range = buffer(offset, length)
  local value = moex_asts_orderentry_twime_v1_2.stipulation_value.parse(range)
  local display = moex_asts_orderentry_twime_v1_2.stipulation_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.stipulation_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol

moex_asts_orderentry_twime_v1_2.symbol = {}

-- Size: Symbol
moex_asts_orderentry_twime_v1_2.symbol.size = 12

-- Display: Symbol
moex_asts_orderentry_twime_v1_2.symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Symbol: No Value"
  end

  return "Symbol: "..value
end

-- Dissect: Symbol
moex_asts_orderentry_twime_v1_2.symbol.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = moex_asts_orderentry_twime_v1_2.symbol.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Symbol: No Value"
  end

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Template Id: Message ID

moex_asts_orderentry_twime_v1_2.template_id = {}

-- Size: Template Id
moex_asts_orderentry_twime_v1_2.template_id.size = 2

-- Parse: Template Id
moex_asts_orderentry_twime_v1_2.template_id.parse = TvbRange.le_uint

-- Display: Template Id
moex_asts_orderentry_twime_v1_2.template_id.labels = {
  [1] = "Template Id: Sequence Message (1)",
  [2] = "Template Id: Retransmit Request Message (2)",
  [3] = "Template Id: Retransmission Message (3)",
  [4] = "Template Id: Terminate Message (4)",
  [5] = "Template Id: Session Reject Message (5)",
  [6] = "Template Id: Establish Message (6)",
  [7] = "Template Id: Establishment Ack Message (7)",
  [8] = "Template Id: Establishment Reject Message (8)",
  [9] = "Template Id: Change Password Message (9)",
  [10] = "Template Id: Change Password Ack Message (10)",
  [11] = "Template Id: Change Password Reject Message (11)",
  [12] = "Template Id: Business Message Reject Message (12)",
  [13] = "Template Id: New Order Single Message (13)",
  [14] = "Template Id: Order Cancel Request Message (14)",
  [15] = "Template Id: Order Mass Cancel Request Message (15)",
  [16] = "Template Id: Order Replace Request Message (16)",
  [17] = "Template Id: Execution Report Message (17)",
  [18] = "Template Id: Order Mass Cancel Report Message (18)",
}

moex_asts_orderentry_twime_v1_2.template_id.display = function(value)
  return moex_asts_orderentry_twime_v1_2.template_id.labels[value] or "Template Id: Unknown("..value..")"
end

-- Dissect: Template Id
moex_asts_orderentry_twime_v1_2.template_id.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.template_id.size
  local range = buffer(offset, length)
  local value = moex_asts_orderentry_twime_v1_2.template_id.parse(range)
  local display = moex_asts_orderentry_twime_v1_2.template_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.template_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Termination Code

moex_asts_orderentry_twime_v1_2.termination_code = {}

-- Size: Termination Code
moex_asts_orderentry_twime_v1_2.termination_code.size = 1

-- Parse: Termination Code
moex_asts_orderentry_twime_v1_2.termination_code.parse = TvbRange.uint

-- Display: Termination Code
moex_asts_orderentry_twime_v1_2.termination_code.labels = {
  [0] = "Termination Code: Finished (0)",
  [1] = "Termination Code: Unspecified Error (1)",
  [2] = "Termination Code: Re Request Out Of Bounds (2)",
  [3] = "Termination Code: Re Request In Progress (3)",
  [4] = "Termination Code: Too Fast Client (4)",
  [5] = "Termination Code: Too Slow Client (5)",
  [6] = "Termination Code: Missed Heartbeat (6)",
  [7] = "Termination Code: Invalid Message (7)",
  [8] = "Termination Code: Tcp Failure (8)",
  [9] = "Termination Code: Invalid Sequence Number (9)",
  [10] = "Termination Code: Server Shutdown (10)",
  [11] = "Termination Code: Must Change Password (11)",
  [12] = "Termination Code: Need Relogin (12)",
}

moex_asts_orderentry_twime_v1_2.termination_code.display = function(value)
  return moex_asts_orderentry_twime_v1_2.termination_code.labels[value] or "Termination Code: Unknown("..value..")"
end

-- Dissect: Termination Code
moex_asts_orderentry_twime_v1_2.termination_code.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.termination_code.size
  local range = buffer(offset, length)
  local value = moex_asts_orderentry_twime_v1_2.termination_code.parse(range)
  local display = moex_asts_orderentry_twime_v1_2.termination_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.termination_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Time In Force

moex_asts_orderentry_twime_v1_2.time_in_force = {}

-- Size: Time In Force
moex_asts_orderentry_twime_v1_2.time_in_force.size = 1

-- Parse: Time In Force
moex_asts_orderentry_twime_v1_2.time_in_force.parse = TvbRange.int

-- Display: Time In Force
moex_asts_orderentry_twime_v1_2.time_in_force.labels = {
  [0] = "Time In Force: Day (0)",
  [4] = "Time In Force: Fo K (4)",
  [3] = "Time In Force: Io C (3)",
  [8] = "Time In Force: Po (8)",
}

moex_asts_orderentry_twime_v1_2.time_in_force.display = function(value)
  return moex_asts_orderentry_twime_v1_2.time_in_force.labels[value] or "Time In Force: Unknown("..value..")"
end

-- Dissect: Time In Force
moex_asts_orderentry_twime_v1_2.time_in_force.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.time_in_force.size
  local range = buffer(offset, length)
  local value = moex_asts_orderentry_twime_v1_2.time_in_force.parse(range)
  local display = moex_asts_orderentry_twime_v1_2.time_in_force.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.time_in_force, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Time In Force Optional: TimeInForce

moex_asts_orderentry_twime_v1_2.time_in_force_optional = {}

-- Size: Time In Force Optional
moex_asts_orderentry_twime_v1_2.time_in_force_optional.size = 1

-- Parse: Time In Force Optional
moex_asts_orderentry_twime_v1_2.time_in_force_optional.parse = TvbRange.int

-- Display: Time In Force Optional
moex_asts_orderentry_twime_v1_2.time_in_force_optional.labels = {
  [0] = "Time In Force Optional: Day (0)",
  [4] = "Time In Force Optional: Fo K (4)",
  [3] = "Time In Force Optional: Io C (3)",
  [8] = "Time In Force Optional: Po (8)",
}

moex_asts_orderentry_twime_v1_2.time_in_force_optional.display = function(value)
  return moex_asts_orderentry_twime_v1_2.time_in_force_optional.labels[value] or "Time In Force Optional: Unknown("..value..")"
end

-- Dissect: Time In Force Optional
moex_asts_orderentry_twime_v1_2.time_in_force_optional.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.time_in_force_optional.size
  local range = buffer(offset, length)
  local value = moex_asts_orderentry_twime_v1_2.time_in_force_optional.parse(range)
  local display = moex_asts_orderentry_twime_v1_2.time_in_force_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.time_in_force_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Time Stamp

moex_asts_orderentry_twime_v1_2.time_stamp = {}

-- Size: Time Stamp
moex_asts_orderentry_twime_v1_2.time_stamp.size = 8

-- Parse: Time Stamp
moex_asts_orderentry_twime_v1_2.time_stamp.parse = TvbRange.le_uint64

-- Dissect: Time Stamp
moex_asts_orderentry_twime_v1_2.time_stamp.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.time_stamp.size
  local range = buffer(offset, length)
  local value = moex_asts_orderentry_twime_v1_2.time_stamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_moex_asts_orderentry_twime_v1_2.fields.time_stamp
  if moex_asts_orderentry_twime_v1_2.timestamp_format == 3 then field = omi_moex_asts_orderentry_twime_v1_2.fields.time_stamp_utc end

  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Time Stamp: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Affected Orders

moex_asts_orderentry_twime_v1_2.total_affected_orders = {}

-- Size: Total Affected Orders
moex_asts_orderentry_twime_v1_2.total_affected_orders.size = 8

-- Parse: Total Affected Orders
moex_asts_orderentry_twime_v1_2.total_affected_orders.parse = TvbRange.le_uint64

-- Display: Total Affected Orders
moex_asts_orderentry_twime_v1_2.total_affected_orders.display = function(value)
  return "Total Affected Orders: "..value
end

-- Dissect: Total Affected Orders
moex_asts_orderentry_twime_v1_2.total_affected_orders.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.total_affected_orders.size
  local range = buffer(offset, length)
  local value = moex_asts_orderentry_twime_v1_2.total_affected_orders.parse(range)
  local display = moex_asts_orderentry_twime_v1_2.total_affected_orders.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.total_affected_orders, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Thru Time

moex_asts_orderentry_twime_v1_2.trade_thru_time = {}

-- Size: Trade Thru Time
moex_asts_orderentry_twime_v1_2.trade_thru_time.size = 1

-- Display: Trade Thru Time
moex_asts_orderentry_twime_v1_2.trade_thru_time.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Trade Thru Time: No Value"
  end

  if value == "C" then
    return "Trade Thru Time: Closing Auction (C)"
  end
  if value == "T" then
    return "Trade Thru Time: Activation Time (T)"
  end
  if value == 0 then
    return "Trade Thru Time: No Value"
  end

  return "Trade Thru Time: Unknown("..value..")"
end

-- Dissect: Trade Thru Time
moex_asts_orderentry_twime_v1_2.trade_thru_time.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.trade_thru_time.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = moex_asts_orderentry_twime_v1_2.trade_thru_time.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Trade Thru Time: No Value"
  end

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.trade_thru_time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trd Match Id

moex_asts_orderentry_twime_v1_2.trd_match_id = {}

-- Size: Trd Match Id
moex_asts_orderentry_twime_v1_2.trd_match_id.size = 8

-- Parse: Trd Match Id
moex_asts_orderentry_twime_v1_2.trd_match_id.parse = TvbRange.le_uint64

-- Display: Trd Match Id
moex_asts_orderentry_twime_v1_2.trd_match_id.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Trd Match Id: No Value"
  end

  return "Trd Match Id: "..value
end

-- Dissect: Trd Match Id
moex_asts_orderentry_twime_v1_2.trd_match_id.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.trd_match_id.size
  local range = buffer(offset, length)
  local value = moex_asts_orderentry_twime_v1_2.trd_match_id.parse(range)
  local display = moex_asts_orderentry_twime_v1_2.trd_match_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.trd_match_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Username

moex_asts_orderentry_twime_v1_2.username = {}

-- Size: Username
moex_asts_orderentry_twime_v1_2.username.size = 12

-- Display: Username
moex_asts_orderentry_twime_v1_2.username.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Username: No Value"
  end

  return "Username: "..value
end

-- Dissect: Username
moex_asts_orderentry_twime_v1_2.username.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.username.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = moex_asts_orderentry_twime_v1_2.username.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Username: No Value"
  end

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.username, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Version: Message scheme version

moex_asts_orderentry_twime_v1_2.version = {}

-- Size: Version
moex_asts_orderentry_twime_v1_2.version.size = 2

-- Parse: Version
moex_asts_orderentry_twime_v1_2.version.parse = TvbRange.le_uint

-- Display: Version
moex_asts_orderentry_twime_v1_2.version.display = function(value)
  if value == 1 then
    return "Version: 1"
  end

  return "Version: Unknown("..value..")"
end

-- Dissect: Version
moex_asts_orderentry_twime_v1_2.version.dissect = function(buffer, offset, packet, parent)
  local length = moex_asts_orderentry_twime_v1_2.version.size
  local range = buffer(offset, length)
  local value = moex_asts_orderentry_twime_v1_2.version.parse(range)
  local display = moex_asts_orderentry_twime_v1_2.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.version, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Moex Asts OrderEntry Twime 1.2
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Order Mass Cancel Report Message

moex_asts_orderentry_twime_v1_2.order_mass_cancel_report_message = {}

-- Size: Order Mass Cancel Report Message
moex_asts_orderentry_twime_v1_2.order_mass_cancel_report_message.size =
  moex_asts_orderentry_twime_v1_2.sending_time.size + 
  moex_asts_orderentry_twime_v1_2.time_stamp.size + 
  moex_asts_orderentry_twime_v1_2.request_time.size + 
  moex_asts_orderentry_twime_v1_2.cl_ord_id.size + 
  moex_asts_orderentry_twime_v1_2.total_affected_orders.size + 
  moex_asts_orderentry_twime_v1_2.msg_seq_num.size

-- Display: Order Mass Cancel Report Message
moex_asts_orderentry_twime_v1_2.order_mass_cancel_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Mass Cancel Report Message
moex_asts_orderentry_twime_v1_2.order_mass_cancel_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sending Time: UTCTimestamp
  index, sending_time = moex_asts_orderentry_twime_v1_2.sending_time.dissect(buffer, index, packet, parent)

  -- Time Stamp: UTCTimestamp
  index, time_stamp = moex_asts_orderentry_twime_v1_2.time_stamp.dissect(buffer, index, packet, parent)

  -- Request Time: UTCTimestamp
  index, request_time = moex_asts_orderentry_twime_v1_2.request_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: uInt64
  index, cl_ord_id = moex_asts_orderentry_twime_v1_2.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Total Affected Orders: uInt64
  index, total_affected_orders = moex_asts_orderentry_twime_v1_2.total_affected_orders.dissect(buffer, index, packet, parent)

  -- Msg Seq Num: uInt32
  index, msg_seq_num = moex_asts_orderentry_twime_v1_2.msg_seq_num.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Mass Cancel Report Message
moex_asts_orderentry_twime_v1_2.order_mass_cancel_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.order_mass_cancel_report_message, buffer(offset, 0))
    local index = moex_asts_orderentry_twime_v1_2.order_mass_cancel_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = moex_asts_orderentry_twime_v1_2.order_mass_cancel_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return moex_asts_orderentry_twime_v1_2.order_mass_cancel_report_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Execution Report Message

moex_asts_orderentry_twime_v1_2.execution_report_message = {}

-- Size: Execution Report Message
moex_asts_orderentry_twime_v1_2.execution_report_message.size =
  moex_asts_orderentry_twime_v1_2.sending_time.size + 
  moex_asts_orderentry_twime_v1_2.time_stamp.size + 
  moex_asts_orderentry_twime_v1_2.request_time.size + 
  moex_asts_orderentry_twime_v1_2.cl_ord_id.size + 
  moex_asts_orderentry_twime_v1_2.effective_time.size + 
  moex_asts_orderentry_twime_v1_2.order_id.size + 
  moex_asts_orderentry_twime_v1_2.orig_order_id.size + 
  moex_asts_orderentry_twime_v1_2.md_entry_id.size + 
  moex_asts_orderentry_twime_v1_2.orig_cl_ord_id.size + 
  moex_asts_orderentry_twime_v1_2.trd_match_id.size + 
  moex_asts_orderentry_twime_v1_2.price.size + 
  moex_asts_orderentry_twime_v1_2.order_qty.size + 
  moex_asts_orderentry_twime_v1_2.max_floor.size + 
  moex_asts_orderentry_twime_v1_2.cash_order_qty.size + 
  moex_asts_orderentry_twime_v1_2.last_px.size + 
  moex_asts_orderentry_twime_v1_2.last_qty.size + 
  moex_asts_orderentry_twime_v1_2.leaves_qty.size + 
  moex_asts_orderentry_twime_v1_2.cxl_qty.size + 
  moex_asts_orderentry_twime_v1_2.pre_matched_cum_qty.size + 
  moex_asts_orderentry_twime_v1_2.msg_seq_num.size + 
  moex_asts_orderentry_twime_v1_2.ord_cancel_reason.size + 
  moex_asts_orderentry_twime_v1_2.exec_type.size + 
  moex_asts_orderentry_twime_v1_2.ord_status.size + 
  moex_asts_orderentry_twime_v1_2.stipulation_value.size + 
  moex_asts_orderentry_twime_v1_2.side.size + 
  moex_asts_orderentry_twime_v1_2.ord_type.size + 
  moex_asts_orderentry_twime_v1_2.max_price_levels.size + 
  moex_asts_orderentry_twime_v1_2.time_in_force.size + 
  moex_asts_orderentry_twime_v1_2.order_restriction.size + 
  moex_asts_orderentry_twime_v1_2.trade_thru_time.size + 
  moex_asts_orderentry_twime_v1_2.liquidity_type.size + 
  moex_asts_orderentry_twime_v1_2.last_liquidity_ind.size + 
  moex_asts_orderentry_twime_v1_2.account.size + 
  moex_asts_orderentry_twime_v1_2.secondary_cl_ord_id.size + 
  moex_asts_orderentry_twime_v1_2.client_code.size + 
  moex_asts_orderentry_twime_v1_2.board.size + 
  moex_asts_orderentry_twime_v1_2.symbol.size + 
  moex_asts_orderentry_twime_v1_2.broker_ref.size + 
  moex_asts_orderentry_twime_v1_2.compliance_id.size

-- Display: Execution Report Message
moex_asts_orderentry_twime_v1_2.execution_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Report Message
moex_asts_orderentry_twime_v1_2.execution_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sending Time: UTCTimestamp
  index, sending_time = moex_asts_orderentry_twime_v1_2.sending_time.dissect(buffer, index, packet, parent)

  -- Time Stamp: UTCTimestamp
  index, time_stamp = moex_asts_orderentry_twime_v1_2.time_stamp.dissect(buffer, index, packet, parent)

  -- Request Time: UTCTimestamp
  index, request_time = moex_asts_orderentry_twime_v1_2.request_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: uInt64
  index, cl_ord_id = moex_asts_orderentry_twime_v1_2.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Effective Time: UTCTimeOnly
  index, effective_time = moex_asts_orderentry_twime_v1_2.effective_time.dissect(buffer, index, packet, parent)

  -- Order Id: uInt64NULL
  index, order_id = moex_asts_orderentry_twime_v1_2.order_id.dissect(buffer, index, packet, parent)

  -- Orig Order Id: uInt64NULL
  index, orig_order_id = moex_asts_orderentry_twime_v1_2.orig_order_id.dissect(buffer, index, packet, parent)

  -- Md Entry Id: uInt64NULL
  index, md_entry_id = moex_asts_orderentry_twime_v1_2.md_entry_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: uInt64NULL
  index, orig_cl_ord_id = moex_asts_orderentry_twime_v1_2.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Trd Match Id: uInt64NULL
  index, trd_match_id = moex_asts_orderentry_twime_v1_2.trd_match_id.dissect(buffer, index, packet, parent)

  -- Price: Decimal9NULL
  index, price = moex_asts_orderentry_twime_v1_2.price.dissect(buffer, index, packet, parent)

  -- Order Qty: uInt64NULL
  index, order_qty = moex_asts_orderentry_twime_v1_2.order_qty.dissect(buffer, index, packet, parent)

  -- Max Floor: uInt64NULL
  index, max_floor = moex_asts_orderentry_twime_v1_2.max_floor.dissect(buffer, index, packet, parent)

  -- Cash Order Qty: Decimal2NULL
  index, cash_order_qty = moex_asts_orderentry_twime_v1_2.cash_order_qty.dissect(buffer, index, packet, parent)

  -- Last Px: Decimal9NULL
  index, last_px = moex_asts_orderentry_twime_v1_2.last_px.dissect(buffer, index, packet, parent)

  -- Last Qty: uInt64NULL
  index, last_qty = moex_asts_orderentry_twime_v1_2.last_qty.dissect(buffer, index, packet, parent)

  -- Leaves Qty: uInt64NULL
  index, leaves_qty = moex_asts_orderentry_twime_v1_2.leaves_qty.dissect(buffer, index, packet, parent)

  -- Cxl Qty: uInt64NULL
  index, cxl_qty = moex_asts_orderentry_twime_v1_2.cxl_qty.dissect(buffer, index, packet, parent)

  -- Pre Matched Cum Qty: uInt64NULL
  index, pre_matched_cum_qty = moex_asts_orderentry_twime_v1_2.pre_matched_cum_qty.dissect(buffer, index, packet, parent)

  -- Msg Seq Num: uInt32
  index, msg_seq_num = moex_asts_orderentry_twime_v1_2.msg_seq_num.dissect(buffer, index, packet, parent)

  -- Ord Cancel Reason: uInt8NULL
  index, ord_cancel_reason = moex_asts_orderentry_twime_v1_2.ord_cancel_reason.dissect(buffer, index, packet, parent)

  -- Exec Type: ExecTypeEnum
  index, exec_type = moex_asts_orderentry_twime_v1_2.exec_type.dissect(buffer, index, packet, parent)

  -- Ord Status: OrderStatusEnum
  index, ord_status = moex_asts_orderentry_twime_v1_2.ord_status.dissect(buffer, index, packet, parent)

  -- Stipulation Value: TradeTypeEnum
  index, stipulation_value = moex_asts_orderentry_twime_v1_2.stipulation_value.dissect(buffer, index, packet, parent)

  -- Side: BuySellEnum
  index, side = moex_asts_orderentry_twime_v1_2.side.dissect(buffer, index, packet, parent)

  -- Ord Type: OrdTypeEnum
  index, ord_type = moex_asts_orderentry_twime_v1_2.ord_type.dissect(buffer, index, packet, parent)

  -- Max Price Levels: SplitFlagEnum
  index, max_price_levels = moex_asts_orderentry_twime_v1_2.max_price_levels.dissect(buffer, index, packet, parent)

  -- Time In Force: IMMCancelEnum
  index, time_in_force = moex_asts_orderentry_twime_v1_2.time_in_force.dissect(buffer, index, packet, parent)

  -- Order Restriction: MMOrderEnum
  index, order_restriction = moex_asts_orderentry_twime_v1_2.order_restriction.dissect(buffer, index, packet, parent)

  -- Trade Thru Time: OrderActivationTypeEnum
  index, trade_thru_time = moex_asts_orderentry_twime_v1_2.trade_thru_time.dissect(buffer, index, packet, parent)

  -- Liquidity Type: LiquidityTypeEnum
  index, liquidity_type = moex_asts_orderentry_twime_v1_2.liquidity_type.dissect(buffer, index, packet, parent)

  -- Last Liquidity Ind: LastLiquidityIndEnum
  index, last_liquidity_ind = moex_asts_orderentry_twime_v1_2.last_liquidity_ind.dissect(buffer, index, packet, parent)

  -- Account: String12
  index, account = moex_asts_orderentry_twime_v1_2.account.dissect(buffer, index, packet, parent)

  -- Secondary Cl Ord Id: String12
  index, secondary_cl_ord_id = moex_asts_orderentry_twime_v1_2.secondary_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Client Code: String12
  index, client_code = moex_asts_orderentry_twime_v1_2.client_code.dissect(buffer, index, packet, parent)

  -- Board: BoardID
  index, board = moex_asts_orderentry_twime_v1_2.board.dissect(buffer, index, packet, parent)

  -- Symbol: SecurityID
  index, symbol = moex_asts_orderentry_twime_v1_2.symbol.dissect(buffer, index, packet, parent)

  -- Broker Ref: String20
  index, broker_ref = moex_asts_orderentry_twime_v1_2.broker_ref.dissect(buffer, index, packet, parent)

  -- Compliance Id: ComplianceID
  index, compliance_id = moex_asts_orderentry_twime_v1_2.compliance_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Execution Report Message
moex_asts_orderentry_twime_v1_2.execution_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.execution_report_message, buffer(offset, 0))
    local index = moex_asts_orderentry_twime_v1_2.execution_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = moex_asts_orderentry_twime_v1_2.execution_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return moex_asts_orderentry_twime_v1_2.execution_report_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Business Message Reject Message

moex_asts_orderentry_twime_v1_2.business_message_reject_message = {}

-- Size: Business Message Reject Message
moex_asts_orderentry_twime_v1_2.business_message_reject_message.size =
  moex_asts_orderentry_twime_v1_2.sending_time.size + 
  moex_asts_orderentry_twime_v1_2.time_stamp.size + 
  moex_asts_orderentry_twime_v1_2.request_time.size + 
  moex_asts_orderentry_twime_v1_2.cl_ord_id.size + 
  moex_asts_orderentry_twime_v1_2.msg_seq_num.size + 
  moex_asts_orderentry_twime_v1_2.ord_rej_reason.size

-- Display: Business Message Reject Message
moex_asts_orderentry_twime_v1_2.business_message_reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Business Message Reject Message
moex_asts_orderentry_twime_v1_2.business_message_reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sending Time: UTCTimestamp
  index, sending_time = moex_asts_orderentry_twime_v1_2.sending_time.dissect(buffer, index, packet, parent)

  -- Time Stamp: UTCTimestamp
  index, time_stamp = moex_asts_orderentry_twime_v1_2.time_stamp.dissect(buffer, index, packet, parent)

  -- Request Time: UTCTimestamp
  index, request_time = moex_asts_orderentry_twime_v1_2.request_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: uInt64
  index, cl_ord_id = moex_asts_orderentry_twime_v1_2.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Msg Seq Num: uInt32
  index, msg_seq_num = moex_asts_orderentry_twime_v1_2.msg_seq_num.dissect(buffer, index, packet, parent)

  -- Ord Rej Reason: uint16
  index, ord_rej_reason = moex_asts_orderentry_twime_v1_2.ord_rej_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Business Message Reject Message
moex_asts_orderentry_twime_v1_2.business_message_reject_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.business_message_reject_message, buffer(offset, 0))
    local index = moex_asts_orderentry_twime_v1_2.business_message_reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = moex_asts_orderentry_twime_v1_2.business_message_reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return moex_asts_orderentry_twime_v1_2.business_message_reject_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Change Password Reject Message

moex_asts_orderentry_twime_v1_2.change_password_reject_message = {}

-- Size: Change Password Reject Message
moex_asts_orderentry_twime_v1_2.change_password_reject_message.size =
  moex_asts_orderentry_twime_v1_2.sending_time.size + 
  moex_asts_orderentry_twime_v1_2.time_stamp.size + 
  moex_asts_orderentry_twime_v1_2.request_time.size + 
  moex_asts_orderentry_twime_v1_2.rej_reason.size

-- Display: Change Password Reject Message
moex_asts_orderentry_twime_v1_2.change_password_reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Change Password Reject Message
moex_asts_orderentry_twime_v1_2.change_password_reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sending Time: UTCTimestamp
  index, sending_time = moex_asts_orderentry_twime_v1_2.sending_time.dissect(buffer, index, packet, parent)

  -- Time Stamp: UTCTimestamp
  index, time_stamp = moex_asts_orderentry_twime_v1_2.time_stamp.dissect(buffer, index, packet, parent)

  -- Request Time: UTCTimestamp
  index, request_time = moex_asts_orderentry_twime_v1_2.request_time.dissect(buffer, index, packet, parent)

  -- Rej Reason: uint16
  index, rej_reason = moex_asts_orderentry_twime_v1_2.rej_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Change Password Reject Message
moex_asts_orderentry_twime_v1_2.change_password_reject_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.change_password_reject_message, buffer(offset, 0))
    local index = moex_asts_orderentry_twime_v1_2.change_password_reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = moex_asts_orderentry_twime_v1_2.change_password_reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return moex_asts_orderentry_twime_v1_2.change_password_reject_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Change Password Ack Message

moex_asts_orderentry_twime_v1_2.change_password_ack_message = {}

-- Size: Change Password Ack Message
moex_asts_orderentry_twime_v1_2.change_password_ack_message.size =
  moex_asts_orderentry_twime_v1_2.sending_time.size + 
  moex_asts_orderentry_twime_v1_2.time_stamp.size + 
  moex_asts_orderentry_twime_v1_2.request_time.size + 
  moex_asts_orderentry_twime_v1_2.password.size

-- Display: Change Password Ack Message
moex_asts_orderentry_twime_v1_2.change_password_ack_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Change Password Ack Message
moex_asts_orderentry_twime_v1_2.change_password_ack_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sending Time: UTCTimestamp
  index, sending_time = moex_asts_orderentry_twime_v1_2.sending_time.dissect(buffer, index, packet, parent)

  -- Time Stamp: UTCTimestamp
  index, time_stamp = moex_asts_orderentry_twime_v1_2.time_stamp.dissect(buffer, index, packet, parent)

  -- Request Time: UTCTimestamp
  index, request_time = moex_asts_orderentry_twime_v1_2.request_time.dissect(buffer, index, packet, parent)

  -- Password: String8
  index, password = moex_asts_orderentry_twime_v1_2.password.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Change Password Ack Message
moex_asts_orderentry_twime_v1_2.change_password_ack_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.change_password_ack_message, buffer(offset, 0))
    local index = moex_asts_orderentry_twime_v1_2.change_password_ack_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = moex_asts_orderentry_twime_v1_2.change_password_ack_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return moex_asts_orderentry_twime_v1_2.change_password_ack_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Establishment Reject Message

moex_asts_orderentry_twime_v1_2.establishment_reject_message = {}

-- Size: Establishment Reject Message
moex_asts_orderentry_twime_v1_2.establishment_reject_message.size =
  moex_asts_orderentry_twime_v1_2.sending_time.size + 
  moex_asts_orderentry_twime_v1_2.time_stamp.size + 
  moex_asts_orderentry_twime_v1_2.request_time.size + 
  moex_asts_orderentry_twime_v1_2.establishment_reject_code.size

-- Display: Establishment Reject Message
moex_asts_orderentry_twime_v1_2.establishment_reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Establishment Reject Message
moex_asts_orderentry_twime_v1_2.establishment_reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sending Time: UTCTimestamp
  index, sending_time = moex_asts_orderentry_twime_v1_2.sending_time.dissect(buffer, index, packet, parent)

  -- Time Stamp: UTCTimestamp
  index, time_stamp = moex_asts_orderentry_twime_v1_2.time_stamp.dissect(buffer, index, packet, parent)

  -- Request Time: UTCTimestamp
  index, request_time = moex_asts_orderentry_twime_v1_2.request_time.dissect(buffer, index, packet, parent)

  -- Establishment Reject Code: uInt16
  index, establishment_reject_code = moex_asts_orderentry_twime_v1_2.establishment_reject_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Establishment Reject Message
moex_asts_orderentry_twime_v1_2.establishment_reject_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.establishment_reject_message, buffer(offset, 0))
    local index = moex_asts_orderentry_twime_v1_2.establishment_reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = moex_asts_orderentry_twime_v1_2.establishment_reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return moex_asts_orderentry_twime_v1_2.establishment_reject_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Establishment Ack Message

moex_asts_orderentry_twime_v1_2.establishment_ack_message = {}

-- Size: Establishment Ack Message
moex_asts_orderentry_twime_v1_2.establishment_ack_message.size =
  moex_asts_orderentry_twime_v1_2.sending_time.size + 
  moex_asts_orderentry_twime_v1_2.time_stamp.size + 
  moex_asts_orderentry_twime_v1_2.request_time.size + 
  moex_asts_orderentry_twime_v1_2.next_seq_no.size + 
  moex_asts_orderentry_twime_v1_2.keep_alive_interval.size

-- Display: Establishment Ack Message
moex_asts_orderentry_twime_v1_2.establishment_ack_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Establishment Ack Message
moex_asts_orderentry_twime_v1_2.establishment_ack_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sending Time: UTCTimestamp
  index, sending_time = moex_asts_orderentry_twime_v1_2.sending_time.dissect(buffer, index, packet, parent)

  -- Time Stamp: UTCTimestamp
  index, time_stamp = moex_asts_orderentry_twime_v1_2.time_stamp.dissect(buffer, index, packet, parent)

  -- Request Time: UTCTimestamp
  index, request_time = moex_asts_orderentry_twime_v1_2.request_time.dissect(buffer, index, packet, parent)

  -- Next Seq No: uInt64
  index, next_seq_no = moex_asts_orderentry_twime_v1_2.next_seq_no.dissect(buffer, index, packet, parent)

  -- Keep Alive Interval: uInt16
  index, keep_alive_interval = moex_asts_orderentry_twime_v1_2.keep_alive_interval.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Establishment Ack Message
moex_asts_orderentry_twime_v1_2.establishment_ack_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.establishment_ack_message, buffer(offset, 0))
    local index = moex_asts_orderentry_twime_v1_2.establishment_ack_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = moex_asts_orderentry_twime_v1_2.establishment_ack_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return moex_asts_orderentry_twime_v1_2.establishment_ack_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Session Reject Message

moex_asts_orderentry_twime_v1_2.session_reject_message = {}

-- Size: Session Reject Message
moex_asts_orderentry_twime_v1_2.session_reject_message.size =
  moex_asts_orderentry_twime_v1_2.sending_time.size + 
  moex_asts_orderentry_twime_v1_2.cl_ord_id.size + 
  moex_asts_orderentry_twime_v1_2.ref_tag_id.size + 
  moex_asts_orderentry_twime_v1_2.session_reject_reason.size

-- Display: Session Reject Message
moex_asts_orderentry_twime_v1_2.session_reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Session Reject Message
moex_asts_orderentry_twime_v1_2.session_reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sending Time: UTCTimestamp
  index, sending_time = moex_asts_orderentry_twime_v1_2.sending_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: uInt64
  index, cl_ord_id = moex_asts_orderentry_twime_v1_2.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Ref Tag Id: uInt32
  index, ref_tag_id = moex_asts_orderentry_twime_v1_2.ref_tag_id.dissect(buffer, index, packet, parent)

  -- Session Reject Reason: SessionRejectReasonEnum
  index, session_reject_reason = moex_asts_orderentry_twime_v1_2.session_reject_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Session Reject Message
moex_asts_orderentry_twime_v1_2.session_reject_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.session_reject_message, buffer(offset, 0))
    local index = moex_asts_orderentry_twime_v1_2.session_reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = moex_asts_orderentry_twime_v1_2.session_reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return moex_asts_orderentry_twime_v1_2.session_reject_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Terminate Message

moex_asts_orderentry_twime_v1_2.terminate_message = {}

-- Size: Terminate Message
moex_asts_orderentry_twime_v1_2.terminate_message.size =
  moex_asts_orderentry_twime_v1_2.sending_time.size + 
  moex_asts_orderentry_twime_v1_2.termination_code.size

-- Display: Terminate Message
moex_asts_orderentry_twime_v1_2.terminate_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Terminate Message
moex_asts_orderentry_twime_v1_2.terminate_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sending Time: UTCTimestamp
  index, sending_time = moex_asts_orderentry_twime_v1_2.sending_time.dissect(buffer, index, packet, parent)

  -- Termination Code: TerminationCodeEnum
  index, termination_code = moex_asts_orderentry_twime_v1_2.termination_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Terminate Message
moex_asts_orderentry_twime_v1_2.terminate_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.terminate_message, buffer(offset, 0))
    local index = moex_asts_orderentry_twime_v1_2.terminate_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = moex_asts_orderentry_twime_v1_2.terminate_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return moex_asts_orderentry_twime_v1_2.terminate_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Retransmission Message

moex_asts_orderentry_twime_v1_2.retransmission_message = {}

-- Size: Retransmission Message
moex_asts_orderentry_twime_v1_2.retransmission_message.size =
  moex_asts_orderentry_twime_v1_2.sending_time.size + 
  moex_asts_orderentry_twime_v1_2.request_timestamp.size + 
  moex_asts_orderentry_twime_v1_2.next_seq_no.size + 
  moex_asts_orderentry_twime_v1_2.count.size

-- Display: Retransmission Message
moex_asts_orderentry_twime_v1_2.retransmission_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Retransmission Message
moex_asts_orderentry_twime_v1_2.retransmission_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sending Time: UTCTimestamp
  index, sending_time = moex_asts_orderentry_twime_v1_2.sending_time.dissect(buffer, index, packet, parent)

  -- Request Timestamp: UTCTimestamp
  index, request_timestamp = moex_asts_orderentry_twime_v1_2.request_timestamp.dissect(buffer, index, packet, parent)

  -- Next Seq No: uInt64
  index, next_seq_no = moex_asts_orderentry_twime_v1_2.next_seq_no.dissect(buffer, index, packet, parent)

  -- Count: uInt32
  index, count = moex_asts_orderentry_twime_v1_2.count.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Retransmission Message
moex_asts_orderentry_twime_v1_2.retransmission_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.retransmission_message, buffer(offset, 0))
    local index = moex_asts_orderentry_twime_v1_2.retransmission_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = moex_asts_orderentry_twime_v1_2.retransmission_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return moex_asts_orderentry_twime_v1_2.retransmission_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Sequence Message

moex_asts_orderentry_twime_v1_2.sequence_message = {}

-- Size: Sequence Message
moex_asts_orderentry_twime_v1_2.sequence_message.size =
  moex_asts_orderentry_twime_v1_2.sending_time.size + 
  moex_asts_orderentry_twime_v1_2.next_seq_no_optional.size

-- Display: Sequence Message
moex_asts_orderentry_twime_v1_2.sequence_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequence Message
moex_asts_orderentry_twime_v1_2.sequence_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sending Time: UTCTimestamp
  index, sending_time = moex_asts_orderentry_twime_v1_2.sending_time.dissect(buffer, index, packet, parent)

  -- Next Seq No Optional: uInt64NULL
  index, next_seq_no_optional = moex_asts_orderentry_twime_v1_2.next_seq_no_optional.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sequence Message
moex_asts_orderentry_twime_v1_2.sequence_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.sequence_message, buffer(offset, 0))
    local index = moex_asts_orderentry_twime_v1_2.sequence_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = moex_asts_orderentry_twime_v1_2.sequence_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return moex_asts_orderentry_twime_v1_2.sequence_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Server Payload: Twime message body sent by the gateway

moex_asts_orderentry_twime_v1_2.server_payload = {}

-- Dispatch: Server Payload
moex_asts_orderentry_twime_v1_2.server_payload.dispatch = {
  [1] = moex_asts_orderentry_twime_v1_2.sequence_message.dissect,
  [3] = moex_asts_orderentry_twime_v1_2.retransmission_message.dissect,
  [4] = moex_asts_orderentry_twime_v1_2.terminate_message.dissect,
  [5] = moex_asts_orderentry_twime_v1_2.session_reject_message.dissect,
  [7] = moex_asts_orderentry_twime_v1_2.establishment_ack_message.dissect,
  [8] = moex_asts_orderentry_twime_v1_2.establishment_reject_message.dissect,
  [10] = moex_asts_orderentry_twime_v1_2.change_password_ack_message.dissect,
  [11] = moex_asts_orderentry_twime_v1_2.change_password_reject_message.dissect,
  [12] = moex_asts_orderentry_twime_v1_2.business_message_reject_message.dissect,
  [17] = moex_asts_orderentry_twime_v1_2.execution_report_message.dissect,
  [18] = moex_asts_orderentry_twime_v1_2.order_mass_cancel_report_message.dissect,
}

-- Dissect: Server Payload
moex_asts_orderentry_twime_v1_2.server_payload.dissect = function(buffer, offset, packet, parent, template_id)
  local dissect = moex_asts_orderentry_twime_v1_2.server_payload.dispatch[template_id]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Sbe Header: Message body length, message id, message scheme id and message scheme version

moex_asts_orderentry_twime_v1_2.sbe_header = {}

-- Size: Sbe Header
moex_asts_orderentry_twime_v1_2.sbe_header.size =
  moex_asts_orderentry_twime_v1_2.block_length.size + 
  moex_asts_orderentry_twime_v1_2.template_id.size + 
  moex_asts_orderentry_twime_v1_2.schema_id.size + 
  moex_asts_orderentry_twime_v1_2.version.size

-- Display: Sbe Header
moex_asts_orderentry_twime_v1_2.sbe_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sbe Header
moex_asts_orderentry_twime_v1_2.sbe_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Block Length: uint16
  index, block_length = moex_asts_orderentry_twime_v1_2.block_length.dissect(buffer, index, packet, parent)

  -- Template Id: uint16
  index, template_id = moex_asts_orderentry_twime_v1_2.template_id.dissect(buffer, index, packet, parent)

  -- Schema Id: uint16
  index, schema_id = moex_asts_orderentry_twime_v1_2.schema_id.dissect(buffer, index, packet, parent)

  -- Version: uint16
  index, version = moex_asts_orderentry_twime_v1_2.version.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sbe Header
moex_asts_orderentry_twime_v1_2.sbe_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.sbe_header, buffer(offset, 0))
    local index = moex_asts_orderentry_twime_v1_2.sbe_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = moex_asts_orderentry_twime_v1_2.sbe_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return moex_asts_orderentry_twime_v1_2.sbe_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Server Message: One Sbe message sent by the gateway: the unit the Tcp stream repeats

moex_asts_orderentry_twime_v1_2.server_message = {}

-- Display: Server Message
moex_asts_orderentry_twime_v1_2.server_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Message
moex_asts_orderentry_twime_v1_2.server_message.fields = function(buffer, offset, packet, parent, size_of_server_message)
  local index = offset

  -- Sbe Header: Struct of 4 fields
  index, sbe_header = moex_asts_orderentry_twime_v1_2.sbe_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Template Id
  local template_id = buffer(index - 6, 2):le_uint()

  -- Server Payload: Runtime Type with 11 branches
  index = moex_asts_orderentry_twime_v1_2.server_payload.dissect(buffer, index, packet, parent, template_id)

  return index
end

-- Dissect: Server Message
moex_asts_orderentry_twime_v1_2.server_message.dissect = function(buffer, offset, packet, parent, size_of_server_message)
  local index = offset + size_of_server_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.server_message, buffer(offset, 0))
    local decoded, failure = pcall(moex_asts_orderentry_twime_v1_2.server_message.fields, bounded, offset, packet, parent, size_of_server_message)
    if not decoded then
      undecoded(failure, parent, omi_moex_asts_orderentry_twime_v1_2.experts.undecoded, "Server Message does not decode within its "..size_of_server_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_moex_asts_orderentry_twime_v1_2.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Message reads "..(failure - offset).." of its "..size_of_server_message.." bytes")
    end
    tree.set_len(parent, size_of_server_message)
    local display = moex_asts_orderentry_twime_v1_2.server_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(moex_asts_orderentry_twime_v1_2.server_message.fields, bounded, offset, packet, parent, size_of_server_message)
    if not decoded then
      undecoded(failure, parent, omi_moex_asts_orderentry_twime_v1_2.experts.undecoded, "Server Message does not decode within its "..size_of_server_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_moex_asts_orderentry_twime_v1_2.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Message reads "..(failure - offset).." of its "..size_of_server_message.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Server Message
local server_message_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < moex_asts_orderentry_twime_v1_2.sbe_header.size then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- Parse runtime size
  local current = buffer(index, 2):le_uint() + 8

  -- Check if enough bytes remain
  if remaining < current then
    return -(current - remaining)
  end

  return remaining, current
end

-----------------------------------------------------------------------
-- Server Packet: Moex Twime Messages Sent By The Gateway

moex_asts_orderentry_twime_v1_2.server_packet = {}

-- Verify required size of Tcp packet
moex_asts_orderentry_twime_v1_2.server_packet.requiredsize = function(buffer)
  return buffer:len() >= moex_asts_orderentry_twime_v1_2.sbe_header.size
end

-- Dissect Server Packet
moex_asts_orderentry_twime_v1_2.server_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Server Message
  local end_of_payload = buffer:len()

  -- Server Message: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_server_message = server_message_bytes_remaining(buffer, index, end_of_payload)

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_server_message):tvb()
      index = moex_asts_orderentry_twime_v1_2.server_message.dissect(frame, index, packet, parent, size_of_server_message)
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
-- Order Replace Request Message

moex_asts_orderentry_twime_v1_2.order_replace_request_message = {}

-- Size: Order Replace Request Message
moex_asts_orderentry_twime_v1_2.order_replace_request_message.size =
  moex_asts_orderentry_twime_v1_2.sending_time.size + 
  moex_asts_orderentry_twime_v1_2.cl_ord_id.size + 
  moex_asts_orderentry_twime_v1_2.order_id.size + 
  moex_asts_orderentry_twime_v1_2.orig_cl_ord_id.size + 
  moex_asts_orderentry_twime_v1_2.price.size + 
  moex_asts_orderentry_twime_v1_2.order_qty.size + 
  moex_asts_orderentry_twime_v1_2.side.size + 
  moex_asts_orderentry_twime_v1_2.account.size + 
  moex_asts_orderentry_twime_v1_2.secondary_cl_ord_id.size + 
  moex_asts_orderentry_twime_v1_2.client_code.size + 
  moex_asts_orderentry_twime_v1_2.board.size + 
  moex_asts_orderentry_twime_v1_2.symbol.size + 
  moex_asts_orderentry_twime_v1_2.broker_ref.size + 
  moex_asts_orderentry_twime_v1_2.compliance_id.size

-- Display: Order Replace Request Message
moex_asts_orderentry_twime_v1_2.order_replace_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Replace Request Message
moex_asts_orderentry_twime_v1_2.order_replace_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sending Time: UTCTimestamp
  index, sending_time = moex_asts_orderentry_twime_v1_2.sending_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: uInt64
  index, cl_ord_id = moex_asts_orderentry_twime_v1_2.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Order Id: uInt64NULL
  index, order_id = moex_asts_orderentry_twime_v1_2.order_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: uInt64NULL
  index, orig_cl_ord_id = moex_asts_orderentry_twime_v1_2.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Price: Decimal9NULL
  index, price = moex_asts_orderentry_twime_v1_2.price.dissect(buffer, index, packet, parent)

  -- Order Qty: uInt64NULL
  index, order_qty = moex_asts_orderentry_twime_v1_2.order_qty.dissect(buffer, index, packet, parent)

  -- Side: BuySellEnum
  index, side = moex_asts_orderentry_twime_v1_2.side.dissect(buffer, index, packet, parent)

  -- Account: String12
  index, account = moex_asts_orderentry_twime_v1_2.account.dissect(buffer, index, packet, parent)

  -- Secondary Cl Ord Id: String12
  index, secondary_cl_ord_id = moex_asts_orderentry_twime_v1_2.secondary_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Client Code: String12
  index, client_code = moex_asts_orderentry_twime_v1_2.client_code.dissect(buffer, index, packet, parent)

  -- Board: BoardID
  index, board = moex_asts_orderentry_twime_v1_2.board.dissect(buffer, index, packet, parent)

  -- Symbol: SecurityID
  index, symbol = moex_asts_orderentry_twime_v1_2.symbol.dissect(buffer, index, packet, parent)

  -- Broker Ref: String20
  index, broker_ref = moex_asts_orderentry_twime_v1_2.broker_ref.dissect(buffer, index, packet, parent)

  -- Compliance Id: ComplianceID
  index, compliance_id = moex_asts_orderentry_twime_v1_2.compliance_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Replace Request Message
moex_asts_orderentry_twime_v1_2.order_replace_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.order_replace_request_message, buffer(offset, 0))
    local index = moex_asts_orderentry_twime_v1_2.order_replace_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = moex_asts_orderentry_twime_v1_2.order_replace_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return moex_asts_orderentry_twime_v1_2.order_replace_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Mass Cancel Request Message

moex_asts_orderentry_twime_v1_2.order_mass_cancel_request_message = {}

-- Size: Order Mass Cancel Request Message
moex_asts_orderentry_twime_v1_2.order_mass_cancel_request_message.size =
  moex_asts_orderentry_twime_v1_2.sending_time.size + 
  moex_asts_orderentry_twime_v1_2.cl_ord_id.size + 
  moex_asts_orderentry_twime_v1_2.side_optional.size + 
  moex_asts_orderentry_twime_v1_2.account.size + 
  moex_asts_orderentry_twime_v1_2.secondary_cl_ord_id.size + 
  moex_asts_orderentry_twime_v1_2.client_code.size + 
  moex_asts_orderentry_twime_v1_2.board.size + 
  moex_asts_orderentry_twime_v1_2.symbol.size

-- Display: Order Mass Cancel Request Message
moex_asts_orderentry_twime_v1_2.order_mass_cancel_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Mass Cancel Request Message
moex_asts_orderentry_twime_v1_2.order_mass_cancel_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sending Time: UTCTimestamp
  index, sending_time = moex_asts_orderentry_twime_v1_2.sending_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: uInt64
  index, cl_ord_id = moex_asts_orderentry_twime_v1_2.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Side Optional: BuySellEnum
  index, side_optional = moex_asts_orderentry_twime_v1_2.side_optional.dissect(buffer, index, packet, parent)

  -- Account: String12
  index, account = moex_asts_orderentry_twime_v1_2.account.dissect(buffer, index, packet, parent)

  -- Secondary Cl Ord Id: String12
  index, secondary_cl_ord_id = moex_asts_orderentry_twime_v1_2.secondary_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Client Code: String12
  index, client_code = moex_asts_orderentry_twime_v1_2.client_code.dissect(buffer, index, packet, parent)

  -- Board: BoardID
  index, board = moex_asts_orderentry_twime_v1_2.board.dissect(buffer, index, packet, parent)

  -- Symbol: SecurityID
  index, symbol = moex_asts_orderentry_twime_v1_2.symbol.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Mass Cancel Request Message
moex_asts_orderentry_twime_v1_2.order_mass_cancel_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.order_mass_cancel_request_message, buffer(offset, 0))
    local index = moex_asts_orderentry_twime_v1_2.order_mass_cancel_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = moex_asts_orderentry_twime_v1_2.order_mass_cancel_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return moex_asts_orderentry_twime_v1_2.order_mass_cancel_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Cancel Request Message

moex_asts_orderentry_twime_v1_2.order_cancel_request_message = {}

-- Size: Order Cancel Request Message
moex_asts_orderentry_twime_v1_2.order_cancel_request_message.size =
  moex_asts_orderentry_twime_v1_2.sending_time.size + 
  moex_asts_orderentry_twime_v1_2.cl_ord_id.size + 
  moex_asts_orderentry_twime_v1_2.orig_cl_ord_id.size + 
  moex_asts_orderentry_twime_v1_2.order_id.size

-- Display: Order Cancel Request Message
moex_asts_orderentry_twime_v1_2.order_cancel_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Cancel Request Message
moex_asts_orderentry_twime_v1_2.order_cancel_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sending Time: UTCTimestamp
  index, sending_time = moex_asts_orderentry_twime_v1_2.sending_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: uInt64
  index, cl_ord_id = moex_asts_orderentry_twime_v1_2.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: uInt64NULL
  index, orig_cl_ord_id = moex_asts_orderentry_twime_v1_2.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Order Id: uInt64NULL
  index, order_id = moex_asts_orderentry_twime_v1_2.order_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Cancel Request Message
moex_asts_orderentry_twime_v1_2.order_cancel_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.order_cancel_request_message, buffer(offset, 0))
    local index = moex_asts_orderentry_twime_v1_2.order_cancel_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = moex_asts_orderentry_twime_v1_2.order_cancel_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return moex_asts_orderentry_twime_v1_2.order_cancel_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- New Order Single Message

moex_asts_orderentry_twime_v1_2.new_order_single_message = {}

-- Size: New Order Single Message
moex_asts_orderentry_twime_v1_2.new_order_single_message.size =
  moex_asts_orderentry_twime_v1_2.sending_time.size + 
  moex_asts_orderentry_twime_v1_2.cl_ord_id.size + 
  moex_asts_orderentry_twime_v1_2.effective_time.size + 
  moex_asts_orderentry_twime_v1_2.price.size + 
  moex_asts_orderentry_twime_v1_2.order_qty.size + 
  moex_asts_orderentry_twime_v1_2.max_floor.size + 
  moex_asts_orderentry_twime_v1_2.cash_order_qty.size + 
  moex_asts_orderentry_twime_v1_2.side.size + 
  moex_asts_orderentry_twime_v1_2.ord_type.size + 
  moex_asts_orderentry_twime_v1_2.max_price_levels.size + 
  moex_asts_orderentry_twime_v1_2.time_in_force_optional.size + 
  moex_asts_orderentry_twime_v1_2.order_restriction_optional.size + 
  moex_asts_orderentry_twime_v1_2.trade_thru_time.size + 
  moex_asts_orderentry_twime_v1_2.liquidity_type.size + 
  moex_asts_orderentry_twime_v1_2.account.size + 
  moex_asts_orderentry_twime_v1_2.secondary_cl_ord_id.size + 
  moex_asts_orderentry_twime_v1_2.client_code.size + 
  moex_asts_orderentry_twime_v1_2.board.size + 
  moex_asts_orderentry_twime_v1_2.symbol.size + 
  moex_asts_orderentry_twime_v1_2.broker_ref.size + 
  moex_asts_orderentry_twime_v1_2.compliance_id.size

-- Display: New Order Single Message
moex_asts_orderentry_twime_v1_2.new_order_single_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Order Single Message
moex_asts_orderentry_twime_v1_2.new_order_single_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sending Time: UTCTimestamp
  index, sending_time = moex_asts_orderentry_twime_v1_2.sending_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: uInt64
  index, cl_ord_id = moex_asts_orderentry_twime_v1_2.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Effective Time: UTCTimeOnly
  index, effective_time = moex_asts_orderentry_twime_v1_2.effective_time.dissect(buffer, index, packet, parent)

  -- Price: Decimal9NULL
  index, price = moex_asts_orderentry_twime_v1_2.price.dissect(buffer, index, packet, parent)

  -- Order Qty: uInt64NULL
  index, order_qty = moex_asts_orderentry_twime_v1_2.order_qty.dissect(buffer, index, packet, parent)

  -- Max Floor: uInt64NULL
  index, max_floor = moex_asts_orderentry_twime_v1_2.max_floor.dissect(buffer, index, packet, parent)

  -- Cash Order Qty: Decimal2NULL
  index, cash_order_qty = moex_asts_orderentry_twime_v1_2.cash_order_qty.dissect(buffer, index, packet, parent)

  -- Side: BuySellEnum
  index, side = moex_asts_orderentry_twime_v1_2.side.dissect(buffer, index, packet, parent)

  -- Ord Type: OrdTypeEnum
  index, ord_type = moex_asts_orderentry_twime_v1_2.ord_type.dissect(buffer, index, packet, parent)

  -- Max Price Levels: SplitFlagEnum
  index, max_price_levels = moex_asts_orderentry_twime_v1_2.max_price_levels.dissect(buffer, index, packet, parent)

  -- Time In Force Optional: IMMCancelEnum
  index, time_in_force_optional = moex_asts_orderentry_twime_v1_2.time_in_force_optional.dissect(buffer, index, packet, parent)

  -- Order Restriction Optional: MMOrderEnum
  index, order_restriction_optional = moex_asts_orderentry_twime_v1_2.order_restriction_optional.dissect(buffer, index, packet, parent)

  -- Trade Thru Time: OrderActivationTypeEnum
  index, trade_thru_time = moex_asts_orderentry_twime_v1_2.trade_thru_time.dissect(buffer, index, packet, parent)

  -- Liquidity Type: LiquidityTypeEnum
  index, liquidity_type = moex_asts_orderentry_twime_v1_2.liquidity_type.dissect(buffer, index, packet, parent)

  -- Account: String12
  index, account = moex_asts_orderentry_twime_v1_2.account.dissect(buffer, index, packet, parent)

  -- Secondary Cl Ord Id: String12
  index, secondary_cl_ord_id = moex_asts_orderentry_twime_v1_2.secondary_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Client Code: String12
  index, client_code = moex_asts_orderentry_twime_v1_2.client_code.dissect(buffer, index, packet, parent)

  -- Board: BoardID
  index, board = moex_asts_orderentry_twime_v1_2.board.dissect(buffer, index, packet, parent)

  -- Symbol: SecurityID
  index, symbol = moex_asts_orderentry_twime_v1_2.symbol.dissect(buffer, index, packet, parent)

  -- Broker Ref: String20
  index, broker_ref = moex_asts_orderentry_twime_v1_2.broker_ref.dissect(buffer, index, packet, parent)

  -- Compliance Id: ComplianceID
  index, compliance_id = moex_asts_orderentry_twime_v1_2.compliance_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: New Order Single Message
moex_asts_orderentry_twime_v1_2.new_order_single_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.new_order_single_message, buffer(offset, 0))
    local index = moex_asts_orderentry_twime_v1_2.new_order_single_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = moex_asts_orderentry_twime_v1_2.new_order_single_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return moex_asts_orderentry_twime_v1_2.new_order_single_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Change Password Message

moex_asts_orderentry_twime_v1_2.change_password_message = {}

-- Size: Change Password Message
moex_asts_orderentry_twime_v1_2.change_password_message.size =
  moex_asts_orderentry_twime_v1_2.sending_time.size + 
  moex_asts_orderentry_twime_v1_2.password.size + 
  moex_asts_orderentry_twime_v1_2.new_password.size

-- Display: Change Password Message
moex_asts_orderentry_twime_v1_2.change_password_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Change Password Message
moex_asts_orderentry_twime_v1_2.change_password_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sending Time: UTCTimestamp
  index, sending_time = moex_asts_orderentry_twime_v1_2.sending_time.dissect(buffer, index, packet, parent)

  -- Password: String8
  index, password = moex_asts_orderentry_twime_v1_2.password.dissect(buffer, index, packet, parent)

  -- New Password: String8
  index, new_password = moex_asts_orderentry_twime_v1_2.new_password.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Change Password Message
moex_asts_orderentry_twime_v1_2.change_password_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.change_password_message, buffer(offset, 0))
    local index = moex_asts_orderentry_twime_v1_2.change_password_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = moex_asts_orderentry_twime_v1_2.change_password_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return moex_asts_orderentry_twime_v1_2.change_password_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Establish Message

moex_asts_orderentry_twime_v1_2.establish_message = {}

-- Size: Establish Message
moex_asts_orderentry_twime_v1_2.establish_message.size =
  moex_asts_orderentry_twime_v1_2.sending_time.size + 
  moex_asts_orderentry_twime_v1_2.keep_alive_interval.size + 
  moex_asts_orderentry_twime_v1_2.username.size + 
  moex_asts_orderentry_twime_v1_2.password.size

-- Display: Establish Message
moex_asts_orderentry_twime_v1_2.establish_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Establish Message
moex_asts_orderentry_twime_v1_2.establish_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sending Time: UTCTimestamp
  index, sending_time = moex_asts_orderentry_twime_v1_2.sending_time.dissect(buffer, index, packet, parent)

  -- Keep Alive Interval: uInt16
  index, keep_alive_interval = moex_asts_orderentry_twime_v1_2.keep_alive_interval.dissect(buffer, index, packet, parent)

  -- Username: String12
  index, username = moex_asts_orderentry_twime_v1_2.username.dissect(buffer, index, packet, parent)

  -- Password: String8
  index, password = moex_asts_orderentry_twime_v1_2.password.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Establish Message
moex_asts_orderentry_twime_v1_2.establish_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.establish_message, buffer(offset, 0))
    local index = moex_asts_orderentry_twime_v1_2.establish_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = moex_asts_orderentry_twime_v1_2.establish_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return moex_asts_orderentry_twime_v1_2.establish_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Retransmit Request Message

moex_asts_orderentry_twime_v1_2.retransmit_request_message = {}

-- Size: Retransmit Request Message
moex_asts_orderentry_twime_v1_2.retransmit_request_message.size =
  moex_asts_orderentry_twime_v1_2.sending_time.size + 
  moex_asts_orderentry_twime_v1_2.begin_seq_no.size + 
  moex_asts_orderentry_twime_v1_2.count.size

-- Display: Retransmit Request Message
moex_asts_orderentry_twime_v1_2.retransmit_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Retransmit Request Message
moex_asts_orderentry_twime_v1_2.retransmit_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sending Time: UTCTimestamp
  index, sending_time = moex_asts_orderentry_twime_v1_2.sending_time.dissect(buffer, index, packet, parent)

  -- Begin Seq No: uInt64
  index, begin_seq_no = moex_asts_orderentry_twime_v1_2.begin_seq_no.dissect(buffer, index, packet, parent)

  -- Count: uInt32
  index, count = moex_asts_orderentry_twime_v1_2.count.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Retransmit Request Message
moex_asts_orderentry_twime_v1_2.retransmit_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.retransmit_request_message, buffer(offset, 0))
    local index = moex_asts_orderentry_twime_v1_2.retransmit_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = moex_asts_orderentry_twime_v1_2.retransmit_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return moex_asts_orderentry_twime_v1_2.retransmit_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Client Payload: Twime message body sent by the firm

moex_asts_orderentry_twime_v1_2.client_payload = {}

-- Dispatch: Client Payload
moex_asts_orderentry_twime_v1_2.client_payload.dispatch = {
  [1] = moex_asts_orderentry_twime_v1_2.sequence_message.dissect,
  [2] = moex_asts_orderentry_twime_v1_2.retransmit_request_message.dissect,
  [4] = moex_asts_orderentry_twime_v1_2.terminate_message.dissect,
  [6] = moex_asts_orderentry_twime_v1_2.establish_message.dissect,
  [9] = moex_asts_orderentry_twime_v1_2.change_password_message.dissect,
  [13] = moex_asts_orderentry_twime_v1_2.new_order_single_message.dissect,
  [14] = moex_asts_orderentry_twime_v1_2.order_cancel_request_message.dissect,
  [15] = moex_asts_orderentry_twime_v1_2.order_mass_cancel_request_message.dissect,
  [16] = moex_asts_orderentry_twime_v1_2.order_replace_request_message.dissect,
}

-- Dissect: Client Payload
moex_asts_orderentry_twime_v1_2.client_payload.dissect = function(buffer, offset, packet, parent, template_id)
  local dissect = moex_asts_orderentry_twime_v1_2.client_payload.dispatch[template_id]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Client Message: One Sbe message sent by the firm: the unit the Tcp stream repeats

moex_asts_orderentry_twime_v1_2.client_message = {}

-- Display: Client Message
moex_asts_orderentry_twime_v1_2.client_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Message
moex_asts_orderentry_twime_v1_2.client_message.fields = function(buffer, offset, packet, parent, size_of_client_message)
  local index = offset

  -- Sbe Header: Struct of 4 fields
  index, sbe_header = moex_asts_orderentry_twime_v1_2.sbe_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Template Id
  local template_id = buffer(index - 6, 2):le_uint()

  -- Client Payload: Runtime Type with 9 branches
  index = moex_asts_orderentry_twime_v1_2.client_payload.dissect(buffer, index, packet, parent, template_id)

  return index
end

-- Dissect: Client Message
moex_asts_orderentry_twime_v1_2.client_message.dissect = function(buffer, offset, packet, parent, size_of_client_message)
  local index = offset + size_of_client_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_moex_asts_orderentry_twime_v1_2.fields.client_message, buffer(offset, 0))
    local decoded, failure = pcall(moex_asts_orderentry_twime_v1_2.client_message.fields, bounded, offset, packet, parent, size_of_client_message)
    if not decoded then
      undecoded(failure, parent, omi_moex_asts_orderentry_twime_v1_2.experts.undecoded, "Client Message does not decode within its "..size_of_client_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_moex_asts_orderentry_twime_v1_2.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Message reads "..(failure - offset).." of its "..size_of_client_message.." bytes")
    end
    tree.set_len(parent, size_of_client_message)
    local display = moex_asts_orderentry_twime_v1_2.client_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(moex_asts_orderentry_twime_v1_2.client_message.fields, bounded, offset, packet, parent, size_of_client_message)
    if not decoded then
      undecoded(failure, parent, omi_moex_asts_orderentry_twime_v1_2.experts.undecoded, "Client Message does not decode within its "..size_of_client_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_moex_asts_orderentry_twime_v1_2.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Message reads "..(failure - offset).." of its "..size_of_client_message.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Client Message
local client_message_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < moex_asts_orderentry_twime_v1_2.sbe_header.size then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- Parse runtime size
  local current = buffer(index, 2):le_uint() + 8

  -- Check if enough bytes remain
  if remaining < current then
    return -(current - remaining)
  end

  return remaining, current
end

-----------------------------------------------------------------------
-- Client Packet: Moex Twime Messages Sent By The Firm

moex_asts_orderentry_twime_v1_2.client_packet = {}

-- Verify required size of Tcp packet
moex_asts_orderentry_twime_v1_2.client_packet.requiredsize = function(buffer)
  return buffer:len() >= moex_asts_orderentry_twime_v1_2.sbe_header.size
end

-- Dissect Client Packet
moex_asts_orderentry_twime_v1_2.client_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Client Message
  local end_of_payload = buffer:len()

  -- Client Message: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_client_message = client_message_bytes_remaining(buffer, index, end_of_payload)

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_client_message):tvb()
      index = moex_asts_orderentry_twime_v1_2.client_message.dissect(frame, index, packet, parent, size_of_client_message)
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
function omi_moex_asts_orderentry_twime_v1_2.init()
end

-- Connection roles for Moex Asts OrderEntry Twime 1.2: Client is the initiator, Server is the acceptor
-- Initiator endpoint of each conversation, recorded from its first frame
local initiators = {}

-- Conversations whose first frame proved to be the acceptor's: the heuristic swaps the sides
local swapped = {}

-- Endpoint key of an address and port
local function endpoint(address, port)
  return tostring(address)..":"..tostring(port)
end


-- Conversation key, the same in both directions
local function conversation(packet)
  local source = endpoint(packet.src, packet.src_port)
  local destination = endpoint(packet.dst, packet.dst_port)

  if source < destination then
    return source.." "..destination
  end

  return destination.." "..source
end


-- Connection role of the frame's sender
moex_asts_orderentry_twime_v1_2.role = function(packet, buffer)
  if omi_moex_asts_orderentry_twime_v1_2.prefs.assume_role == 1 then
    return "initiator"
  end

  if omi_moex_asts_orderentry_twime_v1_2.prefs.assume_role == 2 then
    return "acceptor"
  end

  local acceptor_port = omi_moex_asts_orderentry_twime_v1_2.prefs.acceptor_port

  if acceptor_port ~= 0 and packet.dst_port == acceptor_port then
    return "initiator"
  end

  if acceptor_port ~= 0 and packet.src_port == acceptor_port then
    return "acceptor"
  end

  local key = conversation(packet)
  local sender = endpoint(packet.src, packet.src_port)

  if initiators[key] == nil then
    initiators[key] = sender

    -- A first frame only the acceptor's messages match: the acceptor spoke first
    if buffer ~= nil and not moex_asts_orderentry_twime_v1_2.client_packet.fingerprint(buffer) and moex_asts_orderentry_twime_v1_2.server_packet.fingerprint(buffer) then
      swapped[key] = true
    end
  end

  local sender_initiated = initiators[key] == sender

  if omi_moex_asts_orderentry_twime_v1_2.prefs.swap_sides then
    sender_initiated = not sender_initiated
  end

  if swapped[key] then
    sender_initiated = not sender_initiated
  end

  if sender_initiated then
    return "initiator"
  end

  return "acceptor"
end


-- Swap the resolved sides of the frame's conversation
moex_asts_orderentry_twime_v1_2.swap = function(packet)
  local key = conversation(packet)
  swapped[key] = not swapped[key]
end


-- Dissector for Moex Asts OrderEntry Twime 1.2
function omi_moex_asts_orderentry_twime_v1_2.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_moex_asts_orderentry_twime_v1_2.name

  local role = moex_asts_orderentry_twime_v1_2.role(packet, buffer)

  if role == "initiator" then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_moex_asts_orderentry_twime_v1_2, buffer(), omi_moex_asts_orderentry_twime_v1_2.description, "("..buffer:len().." Bytes)")
    return moex_asts_orderentry_twime_v1_2.client_packet.dissect(buffer, packet, protocol)
  end

  -- Dissect protocol
  local protocol = tree.add(parent, omi_moex_asts_orderentry_twime_v1_2, buffer(), omi_moex_asts_orderentry_twime_v1_2.description, "("..buffer:len().." Bytes)")
  return moex_asts_orderentry_twime_v1_2.server_packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Client Packet: would its message dispatch accept this frame?
moex_asts_orderentry_twime_v1_2.client_packet.fingerprint = function(buffer)
  if buffer:len() < 4 then
    return false
  end

  local template_id = buffer(2, 2):le_uint()

  -- Sequence Message
  if template_id == 1 then
    return true
  end

  -- Retransmit Request Message
  if template_id == 2 then
    return true
  end

  -- Terminate Message
  if template_id == 4 then
    return true
  end

  -- Establish Message
  if template_id == 6 then
    return true
  end

  -- Change Password Message
  if template_id == 9 then
    return true
  end

  -- New Order Single Message
  if template_id == 13 then
    return true
  end

  -- Order Cancel Request Message
  if template_id == 14 then
    return true
  end

  -- Order Mass Cancel Request Message
  if template_id == 15 then
    return true
  end

  -- Order Replace Request Message
  if template_id == 16 then
    return true
  end

  return false
end

-- Fingerprint of Server Packet: would its message dispatch accept this frame?
moex_asts_orderentry_twime_v1_2.server_packet.fingerprint = function(buffer)
  if buffer:len() < 4 then
    return false
  end

  local template_id = buffer(2, 2):le_uint()

  -- Sequence Message
  if template_id == 1 then
    return true
  end

  -- Retransmission Message
  if template_id == 3 then
    return true
  end

  -- Terminate Message
  if template_id == 4 then
    return true
  end

  -- Session Reject Message
  if template_id == 5 then
    return true
  end

  -- Establishment Ack Message
  if template_id == 7 then
    return true
  end

  -- Establishment Reject Message
  if template_id == 8 then
    return true
  end

  -- Change Password Ack Message
  if template_id == 10 then
    return true
  end

  -- Change Password Reject Message
  if template_id == 11 then
    return true
  end

  -- Business Message Reject Message
  if template_id == 12 then
    return true
  end

  -- Execution Report Message
  if template_id == 17 then
    return true
  end

  -- Order Mass Cancel Report Message
  if template_id == 18 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Verify Schema Id Field
moex_asts_orderentry_twime_v1_2.schema_id.client_packet_verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 4 + 2 then
    return false
  end

  -- Attempt to read field
  local value = buffer(4, 2):le_uint()

  if value == 22343 then
    return true
  end

  return false
end

-- Verify Version Field
moex_asts_orderentry_twime_v1_2.version.client_packet_verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 6 + 2 then
    return false
  end

  -- Attempt to read field
  local value = buffer(6, 2):le_uint()

  if value == 1 then
    return true
  end

  return false
end

-- Verify Schema Id Field
moex_asts_orderentry_twime_v1_2.schema_id.server_packet_verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 4 + 2 then
    return false
  end

  -- Attempt to read field
  local value = buffer(4, 2):le_uint()

  if value == 22343 then
    return true
  end

  return false
end

-- Verify Version Field
moex_asts_orderentry_twime_v1_2.version.server_packet_verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 6 + 2 then
    return false
  end

  -- Attempt to read field
  local value = buffer(6, 2):le_uint()

  if value == 1 then
    return true
  end

  return false
end

-- Dissector Heuristic for Moex Asts OrderEntry Twime 1.2 (Tcp)
local function omi_moex_asts_orderentry_twime_v1_2_tcp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not moex_asts_orderentry_twime_v1_2.client_packet.requiredsize(buffer) then return false end

  -- Verify Schema Id
  if not moex_asts_orderentry_twime_v1_2.schema_id.client_packet_verify(buffer) then return false end

  -- Verify Version
  if not moex_asts_orderentry_twime_v1_2.version.client_packet_verify(buffer) then return false end

  -- Verify the frame matches this tcp client packet message dispatch
  if not moex_asts_orderentry_twime_v1_2.client_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_moex_asts_orderentry_twime_v1_2
  omi_moex_asts_orderentry_twime_v1_2.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Moex Asts OrderEntry Twime 1.2 (Tcp)
local function omi_moex_asts_orderentry_twime_v1_2_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not moex_asts_orderentry_twime_v1_2.server_packet.requiredsize(buffer) then return false end

  -- Verify Schema Id
  if not moex_asts_orderentry_twime_v1_2.schema_id.server_packet_verify(buffer) then return false end

  -- Verify Version
  if not moex_asts_orderentry_twime_v1_2.version.server_packet_verify(buffer) then return false end

  -- Verify the frame matches this tcp server packet message dispatch
  if not moex_asts_orderentry_twime_v1_2.server_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_moex_asts_orderentry_twime_v1_2
  omi_moex_asts_orderentry_twime_v1_2.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Moex Asts OrderEntry Twime 1.2 (Tcp): apply the heuristic of the sender's connection role
local function omi_moex_asts_orderentry_twime_v1_2_tcp_heuristic(buffer, packet, parent)
  local role = moex_asts_orderentry_twime_v1_2.role(packet)
  local initiator = omi_moex_asts_orderentry_twime_v1_2_tcp_initiator_heuristic
  local acceptor = omi_moex_asts_orderentry_twime_v1_2_tcp_acceptor_heuristic

  local first, second = initiator, acceptor

  if role == "acceptor" then
    first, second = acceptor, initiator
  end

  if first(buffer, packet, parent) then
    return true
  end

  -- The other side may have sent this conversation's first frame: swap, and swap back if it cannot claim either
  moex_asts_orderentry_twime_v1_2.swap(packet)

  if second(buffer, packet, parent) then
    return true
  end

  moex_asts_orderentry_twime_v1_2.swap(packet)

  return false
end

-- Register Heuristics for Moex Asts OrderEntry Twime 1.2
omi_moex_asts_orderentry_twime_v1_2:register_heuristic("tcp", omi_moex_asts_orderentry_twime_v1_2_tcp_heuristic)

-- Register Moex Asts OrderEntry Twime 1.2 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_moex_asts_orderentry_twime_v1_2)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Moscow Exchange
--   Version: 1.2
--   Date: Monday, January 22, 2024
--   Specification: asts_twime_eng_v1.2.pdf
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
