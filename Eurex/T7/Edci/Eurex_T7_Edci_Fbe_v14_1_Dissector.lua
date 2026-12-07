-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Eurex T7 Edci Fbe 14.1 Protocol
local omi_eurex_t7_edci_fbe_v14_1 = Proto("Omi.Eurex.T7.Edci.Fbe.v14.1", "Eurex T7 Edci Fbe 14.1")

-- Protocol table
local eurex_t7_edci_fbe_v14_1 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Eurex T7 Edci Fbe 14.1 Fields
omi_eurex_t7_edci_fbe_v14_1.fields.affected_cl_ord_id = ProtoField.new("Affected Cl Ord Id", "eurex.t7.edci.fbe.v14.1.affectedclordid", ftypes.UINT64)
omi_eurex_t7_edci_fbe_v14_1.fields.affected_fix_cl_ord_id = ProtoField.new("Affected Fix Cl Ord Id", "eurex.t7.edci.fbe.v14.1.affectedfixclordid", ftypes.STRING)
omi_eurex_t7_edci_fbe_v14_1.fields.affected_fix_orig_cl_ord_id = ProtoField.new("Affected Fix Orig Cl Ord Id", "eurex.t7.edci.fbe.v14.1.affectedfixorigclordid", ftypes.STRING)
omi_eurex_t7_edci_fbe_v14_1.fields.affected_ord_grp_comp = ProtoField.new("Affected Ord Grp Comp", "eurex.t7.edci.fbe.v14.1.affectedordgrpcomp", ftypes.STRING)
omi_eurex_t7_edci_fbe_v14_1.fields.affected_order_id = ProtoField.new("Affected Order Id", "eurex.t7.edci.fbe.v14.1.affectedorderid", ftypes.UINT64)
omi_eurex_t7_edci_fbe_v14_1.fields.affected_orig_cl_ord_id = ProtoField.new("Affected Orig Cl Ord Id", "eurex.t7.edci.fbe.v14.1.affectedorigclordid", ftypes.UINT64)
omi_eurex_t7_edci_fbe_v14_1.fields.alignment_padding = ProtoField.new("Alignment Padding", "eurex.t7.edci.fbe.v14.1.alignmentpadding", ftypes.BYTES, nil, nil, nil, "Alignment")
omi_eurex_t7_edci_fbe_v14_1.fields.appl_id = ProtoField.new("Appl Id", "eurex.t7.edci.fbe.v14.1.applid", ftypes.UINT8)
omi_eurex_t7_edci_fbe_v14_1.fields.appl_seq_indicator = ProtoField.new("Appl Seq Indicator", "eurex.t7.edci.fbe.v14.1.applseqindicator", ftypes.UINT8)
omi_eurex_t7_edci_fbe_v14_1.fields.body_len = ProtoField.new("Body Len", "eurex.t7.edci.fbe.v14.1.bodylen", ftypes.UINT32)
omi_eurex_t7_edci_fbe_v14_1.fields.cl_ord_id = ProtoField.new("Cl Ord Id", "eurex.t7.edci.fbe.v14.1.clordid", ftypes.UINT64)
omi_eurex_t7_edci_fbe_v14_1.fields.cross_match_instruction = ProtoField.new("Cross Match Instruction", "eurex.t7.edci.fbe.v14.1.crossmatchinstruction", ftypes.UINT8)
omi_eurex_t7_edci_fbe_v14_1.fields.crossed_indicator = ProtoField.new("Crossed Indicator", "eurex.t7.edci.fbe.v14.1.crossedindicator", ftypes.UINT8)
omi_eurex_t7_edci_fbe_v14_1.fields.cum_qty = ProtoField.new("Cum Qty", "eurex.t7.edci.fbe.v14.1.cumqty", ftypes.DOUBLE)
omi_eurex_t7_edci_fbe_v14_1.fields.cust_order_handling_inst = ProtoField.new("Cust Order Handling Inst", "eurex.t7.edci.fbe.v14.1.custorderhandlinginst", ftypes.STRING)
omi_eurex_t7_edci_fbe_v14_1.fields.cxl_qty = ProtoField.new("Cxl Qty", "eurex.t7.edci.fbe.v14.1.cxlqty", ftypes.DOUBLE)
omi_eurex_t7_edci_fbe_v14_1.fields.default_cstm_appl_ver_id = ProtoField.new("Default Cstm Appl Ver Id", "eurex.t7.edci.fbe.v14.1.defaultcstmapplverid", ftypes.STRING)
omi_eurex_t7_edci_fbe_v14_1.fields.default_cstm_appl_ver_sub_id = ProtoField.new("Default Cstm Appl Ver Sub Id", "eurex.t7.edci.fbe.v14.1.defaultcstmapplversubid", ftypes.STRING)
omi_eurex_t7_edci_fbe_v14_1.fields.exec_id_utc = ProtoField.new("Exec Id", "eurex.t7.edci.fbe.v14.1.execid.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_eurex_t7_edci_fbe_v14_1.fields.exec_id = ProtoField.new("Exec Id", "eurex.t7.edci.fbe.v14.1.execid", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_eurex_t7_edci_fbe_v14_1.fields.exec_inst = ProtoField.new("Exec Inst", "eurex.t7.edci.fbe.v14.1.execinst", ftypes.UINT8)
omi_eurex_t7_edci_fbe_v14_1.fields.exec_type = ProtoField.new("Exec Type", "eurex.t7.edci.fbe.v14.1.exectype", ftypes.STRING)
omi_eurex_t7_edci_fbe_v14_1.fields.executing_trader = ProtoField.new("Executing Trader", "eurex.t7.edci.fbe.v14.1.executingtrader", ftypes.UINT64)
omi_eurex_t7_edci_fbe_v14_1.fields.executing_trader_qualifier = ProtoField.new("Executing Trader Qualifier", "eurex.t7.edci.fbe.v14.1.executingtraderqualifier", ftypes.UINT8)
omi_eurex_t7_edci_fbe_v14_1.fields.expire_date = ProtoField.new("Expire Date", "eurex.t7.edci.fbe.v14.1.expiredate", ftypes.UINT32)
omi_eurex_t7_edci_fbe_v14_1.fields.fill_exec_id = ProtoField.new("Fill Exec Id", "eurex.t7.edci.fbe.v14.1.fillexecid", ftypes.INT32)
omi_eurex_t7_edci_fbe_v14_1.fields.fill_match_id = ProtoField.new("Fill Match Id", "eurex.t7.edci.fbe.v14.1.fillmatchid", ftypes.UINT32)
omi_eurex_t7_edci_fbe_v14_1.fields.fill_px = ProtoField.new("Fill Px", "eurex.t7.edci.fbe.v14.1.fillpx", ftypes.DOUBLE)
omi_eurex_t7_edci_fbe_v14_1.fields.fill_qty = ProtoField.new("Fill Qty", "eurex.t7.edci.fbe.v14.1.fillqty", ftypes.DOUBLE)
omi_eurex_t7_edci_fbe_v14_1.fields.fills_grp_comp = ProtoField.new("Fills Grp Comp", "eurex.t7.edci.fbe.v14.1.fillsgrpcomp", ftypes.STRING)
omi_eurex_t7_edci_fbe_v14_1.fields.fix_cl_ord_id = ProtoField.new("Fix Cl Ord Id", "eurex.t7.edci.fbe.v14.1.fixclordid", ftypes.STRING)
omi_eurex_t7_edci_fbe_v14_1.fields.fix_orig_cl_ord_id = ProtoField.new("Fix Orig Cl Ord Id", "eurex.t7.edci.fbe.v14.1.fixorigclordid", ftypes.STRING)
omi_eurex_t7_edci_fbe_v14_1.fields.free_text_1 = ProtoField.new("Free Text 1", "eurex.t7.edci.fbe.v14.1.freetext1", ftypes.STRING)
omi_eurex_t7_edci_fbe_v14_1.fields.free_text_2 = ProtoField.new("Free Text 2", "eurex.t7.edci.fbe.v14.1.freetext2", ftypes.STRING)
omi_eurex_t7_edci_fbe_v14_1.fields.free_text_3 = ProtoField.new("Free Text 3", "eurex.t7.edci.fbe.v14.1.freetext3", ftypes.STRING)
omi_eurex_t7_edci_fbe_v14_1.fields.heart_bt_int = ProtoField.new("Heart Bt Int", "eurex.t7.edci.fbe.v14.1.heartbtint", ftypes.UINT32)
omi_eurex_t7_edci_fbe_v14_1.fields.last_fragment = ProtoField.new("Last Fragment", "eurex.t7.edci.fbe.v14.1.lastfragment", ftypes.UINT8)
omi_eurex_t7_edci_fbe_v14_1.fields.leaves_qty = ProtoField.new("Leaves Qty", "eurex.t7.edci.fbe.v14.1.leavesqty", ftypes.DOUBLE)
omi_eurex_t7_edci_fbe_v14_1.fields.market_id = ProtoField.new("Market Id", "eurex.t7.edci.fbe.v14.1.marketid", ftypes.UINT16)
omi_eurex_t7_edci_fbe_v14_1.fields.market_segment_id = ProtoField.new("Market Segment Id", "eurex.t7.edci.fbe.v14.1.marketsegmentid", ftypes.INT32)
omi_eurex_t7_edci_fbe_v14_1.fields.match_inst_cross_id = ProtoField.new("Match Inst Cross Id", "eurex.t7.edci.fbe.v14.1.matchinstcrossid", ftypes.UINT32)
omi_eurex_t7_edci_fbe_v14_1.fields.match_type = ProtoField.new("Match Type", "eurex.t7.edci.fbe.v14.1.matchtype", ftypes.UINT8)
omi_eurex_t7_edci_fbe_v14_1.fields.msg_seq_num = ProtoField.new("Msg Seq Num", "eurex.t7.edci.fbe.v14.1.msgseqnum", ftypes.UINT32)
omi_eurex_t7_edci_fbe_v14_1.fields.no_affected_orders = ProtoField.new("No Affected Orders", "eurex.t7.edci.fbe.v14.1.noaffectedorders", ftypes.UINT16)
omi_eurex_t7_edci_fbe_v14_1.fields.no_fills = ProtoField.new("No Fills", "eurex.t7.edci.fbe.v14.1.nofills", ftypes.UINT8)
omi_eurex_t7_edci_fbe_v14_1.fields.no_partitions = ProtoField.new("No Partitions", "eurex.t7.edci.fbe.v14.1.nopartitions", ftypes.UINT8)
omi_eurex_t7_edci_fbe_v14_1.fields.no_sessions = ProtoField.new("No Sessions", "eurex.t7.edci.fbe.v14.1.nosessions", ftypes.UINT16)
omi_eurex_t7_edci_fbe_v14_1.fields.notif_header_comp = ProtoField.new("Notif Header Comp", "eurex.t7.edci.fbe.v14.1.notifheadercomp", ftypes.STRING)
omi_eurex_t7_edci_fbe_v14_1.fields.ord_status = ProtoField.new("Ord Status", "eurex.t7.edci.fbe.v14.1.ordstatus", ftypes.STRING)
omi_eurex_t7_edci_fbe_v14_1.fields.ord_type = ProtoField.new("Ord Type", "eurex.t7.edci.fbe.v14.1.ordtype", ftypes.UINT8)
omi_eurex_t7_edci_fbe_v14_1.fields.order_id = ProtoField.new("Order Id", "eurex.t7.edci.fbe.v14.1.orderid", ftypes.UINT64)
omi_eurex_t7_edci_fbe_v14_1.fields.order_origination = ProtoField.new("Order Origination", "eurex.t7.edci.fbe.v14.1.orderorigination", ftypes.UINT8)
omi_eurex_t7_edci_fbe_v14_1.fields.order_qty = ProtoField.new("Order Qty", "eurex.t7.edci.fbe.v14.1.orderqty", ftypes.DOUBLE)
omi_eurex_t7_edci_fbe_v14_1.fields.orig_cl_ord_id = ProtoField.new("Orig Cl Ord Id", "eurex.t7.edci.fbe.v14.1.origclordid", ftypes.UINT64)
omi_eurex_t7_edci_fbe_v14_1.fields.pad2 = ProtoField.new("Pad2", "eurex.t7.edci.fbe.v14.1.pad2", ftypes.BYTES)
omi_eurex_t7_edci_fbe_v14_1.fields.pad2v2 = ProtoField.new("Pad2v2", "eurex.t7.edci.fbe.v14.1.pad2v2", ftypes.BYTES)
omi_eurex_t7_edci_fbe_v14_1.fields.pad3 = ProtoField.new("Pad3", "eurex.t7.edci.fbe.v14.1.pad3", ftypes.BYTES)
omi_eurex_t7_edci_fbe_v14_1.fields.pad4 = ProtoField.new("Pad4", "eurex.t7.edci.fbe.v14.1.pad4", ftypes.BYTES)
omi_eurex_t7_edci_fbe_v14_1.fields.pad6 = ProtoField.new("Pad6", "eurex.t7.edci.fbe.v14.1.pad6", ftypes.BYTES)
omi_eurex_t7_edci_fbe_v14_1.fields.pad7 = ProtoField.new("Pad7", "eurex.t7.edci.fbe.v14.1.pad7", ftypes.BYTES)
omi_eurex_t7_edci_fbe_v14_1.fields.partition_grp_comp = ProtoField.new("Partition Grp Comp", "eurex.t7.edci.fbe.v14.1.partitiongrpcomp", ftypes.STRING)
omi_eurex_t7_edci_fbe_v14_1.fields.partition_id = ProtoField.new("Partition Id", "eurex.t7.edci.fbe.v14.1.partitionid", ftypes.UINT16)
omi_eurex_t7_edci_fbe_v14_1.fields.party_end_client_identification = ProtoField.new("Party End Client Identification", "eurex.t7.edci.fbe.v14.1.partyendclientidentification", ftypes.STRING)
omi_eurex_t7_edci_fbe_v14_1.fields.party_executing_firm = ProtoField.new("Party Executing Firm", "eurex.t7.edci.fbe.v14.1.partyexecutingfirm", ftypes.STRING)
omi_eurex_t7_edci_fbe_v14_1.fields.party_id_client_id = ProtoField.new("Party Id Client Id", "eurex.t7.edci.fbe.v14.1.partyidclientid", ftypes.UINT64)
omi_eurex_t7_edci_fbe_v14_1.fields.party_id_executing_trader = ProtoField.new("Party Id Executing Trader", "eurex.t7.edci.fbe.v14.1.partyidexecutingtrader", ftypes.UINT32)
omi_eurex_t7_edci_fbe_v14_1.fields.party_id_executing_unit = ProtoField.new("Party Id Executing Unit", "eurex.t7.edci.fbe.v14.1.partyidexecutingunit", ftypes.UINT32)
omi_eurex_t7_edci_fbe_v14_1.fields.party_id_investment_decision_maker = ProtoField.new("Party Id Investment Decision Maker", "eurex.t7.edci.fbe.v14.1.partyidinvestmentdecisionmaker", ftypes.UINT64)
omi_eurex_t7_edci_fbe_v14_1.fields.party_id_investment_decision_maker_qualifier = ProtoField.new("Party Id Investment Decision Maker Qualifier", "eurex.t7.edci.fbe.v14.1.partyidinvestmentdecisionmakerqualifier", ftypes.UINT8)
omi_eurex_t7_edci_fbe_v14_1.fields.party_id_session_id = ProtoField.new("Party Id Session Id", "eurex.t7.edci.fbe.v14.1.partyidsessionid", ftypes.UINT32)
omi_eurex_t7_edci_fbe_v14_1.fields.party_id_sponsored_access_unit = ProtoField.new("Party Id Sponsored Access Unit", "eurex.t7.edci.fbe.v14.1.partyidsponsoredaccessunit", ftypes.UINT32)
omi_eurex_t7_edci_fbe_v14_1.fields.party_sponsored_access_unit = ProtoField.new("Party Sponsored Access Unit", "eurex.t7.edci.fbe.v14.1.partysponsoredaccessunit", ftypes.STRING)
omi_eurex_t7_edci_fbe_v14_1.fields.password = ProtoField.new("Password", "eurex.t7.edci.fbe.v14.1.password", ftypes.STRING)
omi_eurex_t7_edci_fbe_v14_1.fields.price = ProtoField.new("Price", "eurex.t7.edci.fbe.v14.1.price", ftypes.DOUBLE)
omi_eurex_t7_edci_fbe_v14_1.fields.product_complex = ProtoField.new("Product Complex", "eurex.t7.edci.fbe.v14.1.productcomplex", ftypes.UINT8)
omi_eurex_t7_edci_fbe_v14_1.fields.rbc_header_comp = ProtoField.new("Rbc Header Comp", "eurex.t7.edci.fbe.v14.1.rbcheadercomp", ftypes.STRING)
omi_eurex_t7_edci_fbe_v14_1.fields.request_header_comp = ProtoField.new("Request Header Comp", "eurex.t7.edci.fbe.v14.1.requestheadercomp", ftypes.STRING)
omi_eurex_t7_edci_fbe_v14_1.fields.request_time_utc = ProtoField.new("Request Time", "eurex.t7.edci.fbe.v14.1.requesttime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_eurex_t7_edci_fbe_v14_1.fields.request_time = ProtoField.new("Request Time", "eurex.t7.edci.fbe.v14.1.requesttime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_eurex_t7_edci_fbe_v14_1.fields.response_header_comp = ProtoField.new("Response Header Comp", "eurex.t7.edci.fbe.v14.1.responseheadercomp", ftypes.STRING)
omi_eurex_t7_edci_fbe_v14_1.fields.security_id = ProtoField.new("Security Id", "eurex.t7.edci.fbe.v14.1.securityid", ftypes.INT64)
omi_eurex_t7_edci_fbe_v14_1.fields.self_match_prevention_instruction = ProtoField.new("Self Match Prevention Instruction", "eurex.t7.edci.fbe.v14.1.selfmatchpreventioninstruction", ftypes.UINT8)
omi_eurex_t7_edci_fbe_v14_1.fields.sending_time_utc = ProtoField.new("Sending Time", "eurex.t7.edci.fbe.v14.1.sendingtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_eurex_t7_edci_fbe_v14_1.fields.sending_time = ProtoField.new("Sending Time", "eurex.t7.edci.fbe.v14.1.sendingtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_eurex_t7_edci_fbe_v14_1.fields.session_instance_id = ProtoField.new("Session Instance Id", "eurex.t7.edci.fbe.v14.1.sessioninstanceid", ftypes.UINT32)
omi_eurex_t7_edci_fbe_v14_1.fields.session_mode = ProtoField.new("Session Mode", "eurex.t7.edci.fbe.v14.1.sessionmode", ftypes.UINT8)
omi_eurex_t7_edci_fbe_v14_1.fields.session_reject_reason = ProtoField.new("Session Reject Reason", "eurex.t7.edci.fbe.v14.1.sessionrejectreason", ftypes.UINT32)
omi_eurex_t7_edci_fbe_v14_1.fields.session_status = ProtoField.new("Session Status", "eurex.t7.edci.fbe.v14.1.sessionstatus", ftypes.UINT8)
omi_eurex_t7_edci_fbe_v14_1.fields.sessions_grp_comp = ProtoField.new("Sessions Grp Comp", "eurex.t7.edci.fbe.v14.1.sessionsgrpcomp", ftypes.STRING)
omi_eurex_t7_edci_fbe_v14_1.fields.side = ProtoField.new("Side", "eurex.t7.edci.fbe.v14.1.side", ftypes.UINT8)
omi_eurex_t7_edci_fbe_v14_1.fields.stop_px = ProtoField.new("Stop Px", "eurex.t7.edci.fbe.v14.1.stoppx", ftypes.DOUBLE)
omi_eurex_t7_edci_fbe_v14_1.fields.template_id = ProtoField.new("Template Id", "eurex.t7.edci.fbe.v14.1.templateid", ftypes.UINT16)
omi_eurex_t7_edci_fbe_v14_1.fields.time_in_force = ProtoField.new("Time In Force", "eurex.t7.edci.fbe.v14.1.timeinforce", ftypes.UINT8)
omi_eurex_t7_edci_fbe_v14_1.fields.trad_ses_event = ProtoField.new("Trad Ses Event", "eurex.t7.edci.fbe.v14.1.tradsesevent", ftypes.UINT8)
omi_eurex_t7_edci_fbe_v14_1.fields.trad_ses_mode = ProtoField.new("Trad Ses Mode", "eurex.t7.edci.fbe.v14.1.tradsesmode", ftypes.UINT8)
omi_eurex_t7_edci_fbe_v14_1.fields.trade_date = ProtoField.new("Trade Date", "eurex.t7.edci.fbe.v14.1.tradedate", ftypes.UINT32)
omi_eurex_t7_edci_fbe_v14_1.fields.trading_capacity = ProtoField.new("Trading Capacity", "eurex.t7.edci.fbe.v14.1.tradingcapacity", ftypes.UINT8)
omi_eurex_t7_edci_fbe_v14_1.fields.trading_session_sub_id = ProtoField.new("Trading Session Sub Id", "eurex.t7.edci.fbe.v14.1.tradingsessionsubid", ftypes.UINT8)
omi_eurex_t7_edci_fbe_v14_1.fields.triggered = ProtoField.new("Triggered", "eurex.t7.edci.fbe.v14.1.triggered", ftypes.UINT8)
omi_eurex_t7_edci_fbe_v14_1.fields.var_text = ProtoField.new("Var Text", "eurex.t7.edci.fbe.v14.1.vartext", ftypes.STRING)
omi_eurex_t7_edci_fbe_v14_1.fields.var_text_len = ProtoField.new("Var Text Len", "eurex.t7.edci.fbe.v14.1.vartextlen", ftypes.UINT16)

-- Eurex T7 Edci Fbe 14.1 Framing
omi_eurex_t7_edci_fbe_v14_1.fields.client_message = ProtoField.new("Client Message", "eurex.t7.edci.fbe.v14.1.clientmessage", ftypes.STRING, nil, nil, nil, "Eurex T7 Edci Message sent by the participant to Eurex")
omi_eurex_t7_edci_fbe_v14_1.fields.client_packet = ProtoField.new("Client Packet", "eurex.t7.edci.fbe.v14.1.clientpacket", ftypes.STRING, nil, nil, nil, "T7 Tcp Message Block sent by the participant to Eurex")
omi_eurex_t7_edci_fbe_v14_1.fields.message_header = ProtoField.new("Message Header", "eurex.t7.edci.fbe.v14.1.messageheader", ftypes.STRING, nil, nil, nil, "Eurex T7 Edci message header")
omi_eurex_t7_edci_fbe_v14_1.fields.server_message = ProtoField.new("Server Message", "eurex.t7.edci.fbe.v14.1.servermessage", ftypes.STRING, nil, nil, nil, "Eurex T7 Edci Message sent by Eurex to the participant")
omi_eurex_t7_edci_fbe_v14_1.fields.server_packet = ProtoField.new("Server Packet", "eurex.t7.edci.fbe.v14.1.serverpacket", ftypes.STRING, nil, nil, nil, "T7 Tcp Message Block sent by Eurex to the participant")

-- Eurex T7 Edci 14.1 Application Messages
omi_eurex_t7_edci_fbe_v14_1.fields.delete_order_broadcast = ProtoField.new("Delete Order Broadcast", "eurex.t7.edci.fbe.v14.1.deleteorderbroadcast", ftypes.STRING)
omi_eurex_t7_edci_fbe_v14_1.fields.forced_logout_notification = ProtoField.new("Forced Logout Notification", "eurex.t7.edci.fbe.v14.1.forcedlogoutnotification", ftypes.STRING)
omi_eurex_t7_edci_fbe_v14_1.fields.heartbeat = ProtoField.new("Heartbeat", "eurex.t7.edci.fbe.v14.1.heartbeat", ftypes.STRING)
omi_eurex_t7_edci_fbe_v14_1.fields.heartbeat_notification = ProtoField.new("Heartbeat Notification", "eurex.t7.edci.fbe.v14.1.heartbeatnotification", ftypes.STRING)
omi_eurex_t7_edci_fbe_v14_1.fields.logon_request = ProtoField.new("Logon Request", "eurex.t7.edci.fbe.v14.1.logonrequest", ftypes.STRING)
omi_eurex_t7_edci_fbe_v14_1.fields.logon_response = ProtoField.new("Logon Response", "eurex.t7.edci.fbe.v14.1.logonresponse", ftypes.STRING)
omi_eurex_t7_edci_fbe_v14_1.fields.logout_request = ProtoField.new("Logout Request", "eurex.t7.edci.fbe.v14.1.logoutrequest", ftypes.STRING)
omi_eurex_t7_edci_fbe_v14_1.fields.logout_response = ProtoField.new("Logout Response", "eurex.t7.edci.fbe.v14.1.logoutresponse", ftypes.STRING)
omi_eurex_t7_edci_fbe_v14_1.fields.order_exec_report_broadcast = ProtoField.new("Order Exec Report Broadcast", "eurex.t7.edci.fbe.v14.1.orderexecreportbroadcast", ftypes.STRING)
omi_eurex_t7_edci_fbe_v14_1.fields.partition_list_notification = ProtoField.new("Partition List Notification", "eurex.t7.edci.fbe.v14.1.partitionlistnotification", ftypes.STRING)
omi_eurex_t7_edci_fbe_v14_1.fields.reject = ProtoField.new("Reject", "eurex.t7.edci.fbe.v14.1.reject", ftypes.STRING)
omi_eurex_t7_edci_fbe_v14_1.fields.session_list_notification = ProtoField.new("Session List Notification", "eurex.t7.edci.fbe.v14.1.sessionlistnotification", ftypes.STRING)
omi_eurex_t7_edci_fbe_v14_1.fields.session_status_broadcast = ProtoField.new("Session Status Broadcast", "eurex.t7.edci.fbe.v14.1.sessionstatusbroadcast", ftypes.STRING)

-- Eurex T7 Edci Fbe 14.1 Generated Fields
omi_eurex_t7_edci_fbe_v14_1.fields.affected_ord_grp_comp_index = ProtoField.new("Affected Ord Grp Comp Index", "eurex.t7.edci.fbe.v14.1.affectedordgrpcompindex", ftypes.UINT16)
omi_eurex_t7_edci_fbe_v14_1.fields.fills_grp_comp_index = ProtoField.new("Fills Grp Comp Index", "eurex.t7.edci.fbe.v14.1.fillsgrpcompindex", ftypes.UINT16)
omi_eurex_t7_edci_fbe_v14_1.fields.partition_grp_comp_index = ProtoField.new("Partition Grp Comp Index", "eurex.t7.edci.fbe.v14.1.partitiongrpcompindex", ftypes.UINT16)
omi_eurex_t7_edci_fbe_v14_1.fields.sessions_grp_comp_index = ProtoField.new("Sessions Grp Comp Index", "eurex.t7.edci.fbe.v14.1.sessionsgrpcompindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_eurex_t7_edci_fbe_v14_1.experts.undecoded = ProtoExpert.new("eurex.t7.edci.fbe.v14.1.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_eurex_t7_edci_fbe_v14_1.experts.trailing_bytes = ProtoExpert.new("eurex.t7.edci.fbe.v14.1.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_eurex_t7_edci_fbe_v14_1.experts.body_len_too_small = ProtoExpert.new("eurex.t7.edci.fbe.v14.1.bodylentoosmall", "Body Len too small to reach the end of its Message Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Eurex T7 Edci Fbe 14.1 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
eurex_t7_edci_fbe_v14_1.timestamp_format = 3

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

-- Eurex T7 Edci Fbe 14.1 Element Dissection Options
show.repeating_groups = true
show.structs = true
show.application_messages = true
show.headers = true
show.padding = false
show.indexes = true

-- Register Eurex T7 Edci Fbe 14.1 Show Options
omi_eurex_t7_edci_fbe_v14_1.prefs.acceptor_port = Pref.uint("Acceptor Port", 0, "Port the acceptor listens on; 0 resolves each frame's role from its conversation")
omi_eurex_t7_edci_fbe_v14_1.prefs.assume_role = Pref.enum("Assume Role", 0, "Connection role assumed for every frame, for captures that start mid conversation", role_enum, false)
omi_eurex_t7_edci_fbe_v14_1.prefs.swap_sides = Pref.bool("Swap Sides", false, "The first frame seen of each conversation was the acceptor's, not the initiator's; for captures that start mid conversation")
omi_eurex_t7_edci_fbe_v14_1.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_eurex_t7_edci_fbe_v14_1.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_eurex_t7_edci_fbe_v14_1.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_eurex_t7_edci_fbe_v14_1.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_eurex_t7_edci_fbe_v14_1.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_eurex_t7_edci_fbe_v14_1.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_eurex_t7_edci_fbe_v14_1.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_eurex_t7_edci_fbe_v14_1.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_eurex_t7_edci_fbe_v14_1.prefs.show_application_messages then
    show.application_messages = omi_eurex_t7_edci_fbe_v14_1.prefs.show_application_messages
  end
  if show.headers ~= omi_eurex_t7_edci_fbe_v14_1.prefs.show_headers then
    show.headers = omi_eurex_t7_edci_fbe_v14_1.prefs.show_headers
  end
  if show.padding ~= omi_eurex_t7_edci_fbe_v14_1.prefs.show_padding then
    show.padding = omi_eurex_t7_edci_fbe_v14_1.prefs.show_padding
  end
  if show.repeating_groups ~= omi_eurex_t7_edci_fbe_v14_1.prefs.show_repeating_groups then
    show.repeating_groups = omi_eurex_t7_edci_fbe_v14_1.prefs.show_repeating_groups
  end
  if show.structs ~= omi_eurex_t7_edci_fbe_v14_1.prefs.show_structs then
    show.structs = omi_eurex_t7_edci_fbe_v14_1.prefs.show_structs
  end
  if show.indexes ~= omi_eurex_t7_edci_fbe_v14_1.prefs.show_indexes then
    show.indexes = omi_eurex_t7_edci_fbe_v14_1.prefs.show_indexes
  end
  if eurex_t7_edci_fbe_v14_1.timestamp_format ~= omi_eurex_t7_edci_fbe_v14_1.prefs.timestamp_format then
    eurex_t7_edci_fbe_v14_1.timestamp_format = omi_eurex_t7_edci_fbe_v14_1.prefs.timestamp_format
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
-- Eurex T7 Edci Fbe 14.1 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Affected Cl Ord Id

eurex_t7_edci_fbe_v14_1.affected_cl_ord_id = {}

-- Size: Affected Cl Ord Id
eurex_t7_edci_fbe_v14_1.affected_cl_ord_id.size = 8

-- Parse: Affected Cl Ord Id
eurex_t7_edci_fbe_v14_1.affected_cl_ord_id.parse = TvbRange.le_uint64

-- Display: Affected Cl Ord Id
eurex_t7_edci_fbe_v14_1.affected_cl_ord_id.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Affected Cl Ord Id: No Value"
  end

  return "Affected Cl Ord Id: "..value
end

-- Dissect: Affected Cl Ord Id
eurex_t7_edci_fbe_v14_1.affected_cl_ord_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.affected_cl_ord_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.affected_cl_ord_id.parse(range)
  local display = eurex_t7_edci_fbe_v14_1.affected_cl_ord_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.affected_cl_ord_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Affected Fix Cl Ord Id

eurex_t7_edci_fbe_v14_1.affected_fix_cl_ord_id = {}

-- Size: Affected Fix Cl Ord Id
eurex_t7_edci_fbe_v14_1.affected_fix_cl_ord_id.size = 20

-- Display: Affected Fix Cl Ord Id
eurex_t7_edci_fbe_v14_1.affected_fix_cl_ord_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Affected Fix Cl Ord Id: No Value"
  end

  return "Affected Fix Cl Ord Id: "..value
end

-- Dissect: Affected Fix Cl Ord Id
eurex_t7_edci_fbe_v14_1.affected_fix_cl_ord_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.affected_fix_cl_ord_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = eurex_t7_edci_fbe_v14_1.affected_fix_cl_ord_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Affected Fix Cl Ord Id: No Value"
  end

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.affected_fix_cl_ord_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Affected Fix Orig Cl Ord Id

eurex_t7_edci_fbe_v14_1.affected_fix_orig_cl_ord_id = {}

-- Size: Affected Fix Orig Cl Ord Id
eurex_t7_edci_fbe_v14_1.affected_fix_orig_cl_ord_id.size = 20

-- Display: Affected Fix Orig Cl Ord Id
eurex_t7_edci_fbe_v14_1.affected_fix_orig_cl_ord_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Affected Fix Orig Cl Ord Id: No Value"
  end

  return "Affected Fix Orig Cl Ord Id: "..value
end

-- Dissect: Affected Fix Orig Cl Ord Id
eurex_t7_edci_fbe_v14_1.affected_fix_orig_cl_ord_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.affected_fix_orig_cl_ord_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = eurex_t7_edci_fbe_v14_1.affected_fix_orig_cl_ord_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Affected Fix Orig Cl Ord Id: No Value"
  end

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.affected_fix_orig_cl_ord_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Affected Order Id

eurex_t7_edci_fbe_v14_1.affected_order_id = {}

-- Size: Affected Order Id
eurex_t7_edci_fbe_v14_1.affected_order_id.size = 8

-- Parse: Affected Order Id
eurex_t7_edci_fbe_v14_1.affected_order_id.parse = TvbRange.le_uint64

-- Display: Affected Order Id
eurex_t7_edci_fbe_v14_1.affected_order_id.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Affected Order Id: No Value"
  end

  return "Affected Order Id: "..value
end

-- Dissect: Affected Order Id
eurex_t7_edci_fbe_v14_1.affected_order_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.affected_order_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.affected_order_id.parse(range)
  local display = eurex_t7_edci_fbe_v14_1.affected_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.affected_order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Affected Orig Cl Ord Id

eurex_t7_edci_fbe_v14_1.affected_orig_cl_ord_id = {}

-- Size: Affected Orig Cl Ord Id
eurex_t7_edci_fbe_v14_1.affected_orig_cl_ord_id.size = 8

-- Parse: Affected Orig Cl Ord Id
eurex_t7_edci_fbe_v14_1.affected_orig_cl_ord_id.parse = TvbRange.le_uint64

-- Display: Affected Orig Cl Ord Id
eurex_t7_edci_fbe_v14_1.affected_orig_cl_ord_id.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Affected Orig Cl Ord Id: No Value"
  end

  return "Affected Orig Cl Ord Id: "..value
end

-- Dissect: Affected Orig Cl Ord Id
eurex_t7_edci_fbe_v14_1.affected_orig_cl_ord_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.affected_orig_cl_ord_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.affected_orig_cl_ord_id.parse(range)
  local display = eurex_t7_edci_fbe_v14_1.affected_orig_cl_ord_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.affected_orig_cl_ord_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Alignment Padding: Alignment

eurex_t7_edci_fbe_v14_1.alignment_padding = {}

-- Size: Alignment Padding
eurex_t7_edci_fbe_v14_1.alignment_padding.size = 0

-- Parse: Alignment Padding
eurex_t7_edci_fbe_v14_1.alignment_padding.parse = TvbRange.bytes

-- Display: Alignment Padding
eurex_t7_edci_fbe_v14_1.alignment_padding.display = function(value)
  return "Alignment Padding: "..value
end

-- Dissect: Alignment Padding
eurex_t7_edci_fbe_v14_1.alignment_padding.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.alignment_padding.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.alignment_padding.parse(range):tohex(false, " ")
  local display = eurex_t7_edci_fbe_v14_1.alignment_padding.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.alignment_padding, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Appl Id

eurex_t7_edci_fbe_v14_1.appl_id = {}

-- Size: Appl Id
eurex_t7_edci_fbe_v14_1.appl_id.size = 1

-- Parse: Appl Id
eurex_t7_edci_fbe_v14_1.appl_id.parse = TvbRange.uint

-- Display: Appl Id
eurex_t7_edci_fbe_v14_1.appl_id.display = function(value)
  if value == 12 then
    return "Appl Id: Order Drop Copy (12)"
  end
  if value == 0xFF then
    return "Appl Id: No Value"
  end

  return "Appl Id: Unknown("..value..")"
end

-- Dissect: Appl Id
eurex_t7_edci_fbe_v14_1.appl_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.appl_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.appl_id.parse(range)
  local display = eurex_t7_edci_fbe_v14_1.appl_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.appl_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Appl Seq Indicator

eurex_t7_edci_fbe_v14_1.appl_seq_indicator = {}

-- Size: Appl Seq Indicator
eurex_t7_edci_fbe_v14_1.appl_seq_indicator.size = 1

-- Parse: Appl Seq Indicator
eurex_t7_edci_fbe_v14_1.appl_seq_indicator.parse = TvbRange.uint

-- Display: Appl Seq Indicator
eurex_t7_edci_fbe_v14_1.appl_seq_indicator.display = function(value)
  if value == 0 then
    return "Appl Seq Indicator: No Recovery Required (0)"
  end
  if value == 1 then
    return "Appl Seq Indicator: Recovery Required (1)"
  end
  if value == 0xFF then
    return "Appl Seq Indicator: No Value"
  end

  return "Appl Seq Indicator: Unknown("..value..")"
end

-- Dissect: Appl Seq Indicator
eurex_t7_edci_fbe_v14_1.appl_seq_indicator.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.appl_seq_indicator.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.appl_seq_indicator.parse(range)
  local display = eurex_t7_edci_fbe_v14_1.appl_seq_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.appl_seq_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Body Len

eurex_t7_edci_fbe_v14_1.body_len = {}

-- Size: Body Len
eurex_t7_edci_fbe_v14_1.body_len.size = 4

-- Parse: Body Len
eurex_t7_edci_fbe_v14_1.body_len.parse = TvbRange.le_uint

-- Display: Body Len
eurex_t7_edci_fbe_v14_1.body_len.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Body Len: No Value"
  end

  return "Body Len: "..value
end

-- Dissect: Body Len
eurex_t7_edci_fbe_v14_1.body_len.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.body_len.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.body_len.parse(range)
  local display = eurex_t7_edci_fbe_v14_1.body_len.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.body_len, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cl Ord Id

eurex_t7_edci_fbe_v14_1.cl_ord_id = {}

-- Size: Cl Ord Id
eurex_t7_edci_fbe_v14_1.cl_ord_id.size = 8

-- Parse: Cl Ord Id
eurex_t7_edci_fbe_v14_1.cl_ord_id.parse = TvbRange.le_uint64

-- Display: Cl Ord Id
eurex_t7_edci_fbe_v14_1.cl_ord_id.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Cl Ord Id: No Value"
  end

  return "Cl Ord Id: "..value
end

-- Dissect: Cl Ord Id
eurex_t7_edci_fbe_v14_1.cl_ord_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.cl_ord_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.cl_ord_id.parse(range)
  local display = eurex_t7_edci_fbe_v14_1.cl_ord_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.cl_ord_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cross Match Instruction

eurex_t7_edci_fbe_v14_1.cross_match_instruction = {}

-- Size: Cross Match Instruction
eurex_t7_edci_fbe_v14_1.cross_match_instruction.size = 1

-- Parse: Cross Match Instruction
eurex_t7_edci_fbe_v14_1.cross_match_instruction.parse = TvbRange.uint

-- Display: Cross Match Instruction
eurex_t7_edci_fbe_v14_1.cross_match_instruction.display = function(value)
  if value == 1 then
    return "Cross Match Instruction: Cancelaggressive (1)"
  end
  if value == 2 then
    return "Cross Match Instruction: Cancelpassive (2)"
  end
  if value == 3 then
    return "Cross Match Instruction: Cancelaggressiveandpassive (3)"
  end
  if value == 0xFF then
    return "Cross Match Instruction: No Value"
  end

  return "Cross Match Instruction: Unknown("..value..")"
end

-- Dissect: Cross Match Instruction
eurex_t7_edci_fbe_v14_1.cross_match_instruction.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.cross_match_instruction.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.cross_match_instruction.parse(range)
  local display = eurex_t7_edci_fbe_v14_1.cross_match_instruction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.cross_match_instruction, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Crossed Indicator

eurex_t7_edci_fbe_v14_1.crossed_indicator = {}

-- Size: Crossed Indicator
eurex_t7_edci_fbe_v14_1.crossed_indicator.size = 1

-- Parse: Crossed Indicator
eurex_t7_edci_fbe_v14_1.crossed_indicator.parse = TvbRange.uint

-- Display: Crossed Indicator
eurex_t7_edci_fbe_v14_1.crossed_indicator.display = function(value)
  if value == 0 then
    return "Crossed Indicator: Nocrossing (0)"
  end
  if value == 1 then
    return "Crossed Indicator: Crossrejected (1)"
  end
  if value == 0xFF then
    return "Crossed Indicator: No Value"
  end

  return "Crossed Indicator: Unknown("..value..")"
end

-- Dissect: Crossed Indicator
eurex_t7_edci_fbe_v14_1.crossed_indicator.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.crossed_indicator.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.crossed_indicator.parse(range)
  local display = eurex_t7_edci_fbe_v14_1.crossed_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.crossed_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cum Qty

eurex_t7_edci_fbe_v14_1.cum_qty = {}

-- Size: Cum Qty
eurex_t7_edci_fbe_v14_1.cum_qty.size = 8

-- Parse: Cum Qty
eurex_t7_edci_fbe_v14_1.cum_qty.parse = TvbRange.le_int64

-- Display: Cum Qty
eurex_t7_edci_fbe_v14_1.cum_qty.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Cum Qty: No Value"
  end

  return "Cum Qty: "..value
end

-- Translate: Cum Qty
eurex_t7_edci_fbe_v14_1.cum_qty.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/10000
end

-- Dissect: Cum Qty
eurex_t7_edci_fbe_v14_1.cum_qty.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.cum_qty.size
  local range = buffer(offset, length)
  local raw = eurex_t7_edci_fbe_v14_1.cum_qty.parse(range)
  local value = eurex_t7_edci_fbe_v14_1.cum_qty.translate(raw)
  local display = eurex_t7_edci_fbe_v14_1.cum_qty.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.cum_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cust Order Handling Inst

eurex_t7_edci_fbe_v14_1.cust_order_handling_inst = {}

-- Size: Cust Order Handling Inst
eurex_t7_edci_fbe_v14_1.cust_order_handling_inst.size = 1

-- Display: Cust Order Handling Inst
eurex_t7_edci_fbe_v14_1.cust_order_handling_inst.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Cust Order Handling Inst: No Value"
  end

  if value == "W" then
    return "Cust Order Handling Inst: W (W)"
  end
  if value == "Y" then
    return "Cust Order Handling Inst: Y (Y)"
  end
  if value == "C" then
    return "Cust Order Handling Inst: C (C)"
  end
  if value == "G" then
    return "Cust Order Handling Inst: G (G)"
  end
  if value == "H" then
    return "Cust Order Handling Inst: H (H)"
  end
  if value == "D" then
    return "Cust Order Handling Inst: D (D)"
  end

  return "Cust Order Handling Inst: Unknown("..value..")"
end

-- Dissect: Cust Order Handling Inst
eurex_t7_edci_fbe_v14_1.cust_order_handling_inst.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.cust_order_handling_inst.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = eurex_t7_edci_fbe_v14_1.cust_order_handling_inst.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.cust_order_handling_inst, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cxl Qty

eurex_t7_edci_fbe_v14_1.cxl_qty = {}

-- Size: Cxl Qty
eurex_t7_edci_fbe_v14_1.cxl_qty.size = 8

-- Parse: Cxl Qty
eurex_t7_edci_fbe_v14_1.cxl_qty.parse = TvbRange.le_int64

-- Display: Cxl Qty
eurex_t7_edci_fbe_v14_1.cxl_qty.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Cxl Qty: No Value"
  end

  return "Cxl Qty: "..value
end

-- Translate: Cxl Qty
eurex_t7_edci_fbe_v14_1.cxl_qty.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/10000
end

-- Dissect: Cxl Qty
eurex_t7_edci_fbe_v14_1.cxl_qty.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.cxl_qty.size
  local range = buffer(offset, length)
  local raw = eurex_t7_edci_fbe_v14_1.cxl_qty.parse(range)
  local value = eurex_t7_edci_fbe_v14_1.cxl_qty.translate(raw)
  local display = eurex_t7_edci_fbe_v14_1.cxl_qty.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.cxl_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Default Cstm Appl Ver Id

eurex_t7_edci_fbe_v14_1.default_cstm_appl_ver_id = {}

-- Size: Default Cstm Appl Ver Id
eurex_t7_edci_fbe_v14_1.default_cstm_appl_ver_id.size = 30

-- Display: Default Cstm Appl Ver Id
eurex_t7_edci_fbe_v14_1.default_cstm_appl_ver_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Default Cstm Appl Ver Id: No Value"
  end

  return "Default Cstm Appl Ver Id: "..value
end

-- Dissect: Default Cstm Appl Ver Id
eurex_t7_edci_fbe_v14_1.default_cstm_appl_ver_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.default_cstm_appl_ver_id.size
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

  local display = eurex_t7_edci_fbe_v14_1.default_cstm_appl_ver_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Default Cstm Appl Ver Id: No Value"
  end

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.default_cstm_appl_ver_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Default Cstm Appl Ver Sub Id

eurex_t7_edci_fbe_v14_1.default_cstm_appl_ver_sub_id = {}

-- Size: Default Cstm Appl Ver Sub Id
eurex_t7_edci_fbe_v14_1.default_cstm_appl_ver_sub_id.size = 5

-- Display: Default Cstm Appl Ver Sub Id
eurex_t7_edci_fbe_v14_1.default_cstm_appl_ver_sub_id.display = function(value)
  if value == "D0001" then
    return "Default Cstm Appl Ver Sub Id: Derivatives (D0001)"
  end

  -- Check if field has value
  if value == nil or value == '' then
    return "Default Cstm Appl Ver Sub Id: No Value"
  end

  return "Default Cstm Appl Ver Sub Id: Unknown("..value..")"
end

-- Dissect: Default Cstm Appl Ver Sub Id
eurex_t7_edci_fbe_v14_1.default_cstm_appl_ver_sub_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.default_cstm_appl_ver_sub_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = eurex_t7_edci_fbe_v14_1.default_cstm_appl_ver_sub_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Default Cstm Appl Ver Sub Id: No Value"
  end

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.default_cstm_appl_ver_sub_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exec Id

eurex_t7_edci_fbe_v14_1.exec_id = {}

-- Size: Exec Id
eurex_t7_edci_fbe_v14_1.exec_id.size = 8

-- Parse: Exec Id
eurex_t7_edci_fbe_v14_1.exec_id.parse = TvbRange.le_uint64

-- Dissect: Exec Id
eurex_t7_edci_fbe_v14_1.exec_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.exec_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.exec_id.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_eurex_t7_edci_fbe_v14_1.fields.exec_id
  if eurex_t7_edci_fbe_v14_1.timestamp_format == 3 then field = omi_eurex_t7_edci_fbe_v14_1.fields.exec_id_utc end

  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Exec Id: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Exec Inst

eurex_t7_edci_fbe_v14_1.exec_inst = {}

-- Size: Exec Inst
eurex_t7_edci_fbe_v14_1.exec_inst.size = 1

-- Parse: Exec Inst
eurex_t7_edci_fbe_v14_1.exec_inst.parse = TvbRange.uint

-- Display: Exec Inst
eurex_t7_edci_fbe_v14_1.exec_inst.display = function(value)
  if value == 1 then
    return "Exec Inst: H (1)"
  end
  if value == 2 then
    return "Exec Inst: Q (2)"
  end
  if value == 5 then
    return "Exec Inst: H 6 (5)"
  end
  if value == 6 then
    return "Exec Inst: Q 6 (6)"
  end
  if value == 0xFF then
    return "Exec Inst: No Value"
  end

  return "Exec Inst: Unknown("..value..")"
end

-- Dissect: Exec Inst
eurex_t7_edci_fbe_v14_1.exec_inst.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.exec_inst.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.exec_inst.parse(range)
  local display = eurex_t7_edci_fbe_v14_1.exec_inst.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.exec_inst, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exec Type

eurex_t7_edci_fbe_v14_1.exec_type = {}

-- Size: Exec Type
eurex_t7_edci_fbe_v14_1.exec_type.size = 1

-- Display: Exec Type
eurex_t7_edci_fbe_v14_1.exec_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Exec Type: No Value"
  end

  if value == "0" then
    return "Exec Type: New (0)"
  end
  if value == "4" then
    return "Exec Type: Canceled (4)"
  end
  if value == "5" then
    return "Exec Type: Replaced (5)"
  end
  if value == "6" then
    return "Exec Type: Pending Cancele (6)"
  end
  if value == "9" then
    return "Exec Type: Suspended (9)"
  end
  if value == "D" then
    return "Exec Type: Restated (D)"
  end
  if value == "L" then
    return "Exec Type: Triggered (L)"
  end
  if value == "F" then
    return "Exec Type: Trade (F)"
  end

  return "Exec Type: Unknown("..value..")"
end

-- Dissect: Exec Type
eurex_t7_edci_fbe_v14_1.exec_type.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.exec_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = eurex_t7_edci_fbe_v14_1.exec_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.exec_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Executing Trader

eurex_t7_edci_fbe_v14_1.executing_trader = {}

-- Size: Executing Trader
eurex_t7_edci_fbe_v14_1.executing_trader.size = 8

-- Parse: Executing Trader
eurex_t7_edci_fbe_v14_1.executing_trader.parse = TvbRange.le_uint64

-- Display: Executing Trader
eurex_t7_edci_fbe_v14_1.executing_trader.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Executing Trader: No Value"
  end

  return "Executing Trader: "..value
end

-- Dissect: Executing Trader
eurex_t7_edci_fbe_v14_1.executing_trader.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.executing_trader.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.executing_trader.parse(range)
  local display = eurex_t7_edci_fbe_v14_1.executing_trader.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.executing_trader, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Executing Trader Qualifier

eurex_t7_edci_fbe_v14_1.executing_trader_qualifier = {}

-- Size: Executing Trader Qualifier
eurex_t7_edci_fbe_v14_1.executing_trader_qualifier.size = 1

-- Parse: Executing Trader Qualifier
eurex_t7_edci_fbe_v14_1.executing_trader_qualifier.parse = TvbRange.uint

-- Display: Executing Trader Qualifier
eurex_t7_edci_fbe_v14_1.executing_trader_qualifier.display = function(value)
  if value == 22 then
    return "Executing Trader Qualifier: Algo (22)"
  end
  if value == 24 then
    return "Executing Trader Qualifier: Human (24)"
  end
  if value == 0xFF then
    return "Executing Trader Qualifier: No Value"
  end

  return "Executing Trader Qualifier: Unknown("..value..")"
end

-- Dissect: Executing Trader Qualifier
eurex_t7_edci_fbe_v14_1.executing_trader_qualifier.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.executing_trader_qualifier.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.executing_trader_qualifier.parse(range)
  local display = eurex_t7_edci_fbe_v14_1.executing_trader_qualifier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.executing_trader_qualifier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expire Date

eurex_t7_edci_fbe_v14_1.expire_date = {}

-- Size: Expire Date
eurex_t7_edci_fbe_v14_1.expire_date.size = 4

-- Parse: Expire Date
eurex_t7_edci_fbe_v14_1.expire_date.parse = TvbRange.le_uint

-- Display: Expire Date
eurex_t7_edci_fbe_v14_1.expire_date.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Expire Date: No Value"
  end

  return "Expire Date: "..value
end

-- Dissect: Expire Date
eurex_t7_edci_fbe_v14_1.expire_date.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.expire_date.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.expire_date.parse(range)
  local display = eurex_t7_edci_fbe_v14_1.expire_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.expire_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Fill Exec Id

eurex_t7_edci_fbe_v14_1.fill_exec_id = {}

-- Size: Fill Exec Id
eurex_t7_edci_fbe_v14_1.fill_exec_id.size = 4

-- Parse: Fill Exec Id
eurex_t7_edci_fbe_v14_1.fill_exec_id.parse = TvbRange.le_int

-- Display: Fill Exec Id
eurex_t7_edci_fbe_v14_1.fill_exec_id.display = function(value)
  -- Check if field has value
  if value == 0x80000000 then
    return "Fill Exec Id: No Value"
  end

  return "Fill Exec Id: "..value
end

-- Dissect: Fill Exec Id
eurex_t7_edci_fbe_v14_1.fill_exec_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.fill_exec_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.fill_exec_id.parse(range)
  local display = eurex_t7_edci_fbe_v14_1.fill_exec_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.fill_exec_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Fill Match Id

eurex_t7_edci_fbe_v14_1.fill_match_id = {}

-- Size: Fill Match Id
eurex_t7_edci_fbe_v14_1.fill_match_id.size = 4

-- Parse: Fill Match Id
eurex_t7_edci_fbe_v14_1.fill_match_id.parse = TvbRange.le_uint

-- Display: Fill Match Id
eurex_t7_edci_fbe_v14_1.fill_match_id.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Fill Match Id: No Value"
  end

  return "Fill Match Id: "..value
end

-- Dissect: Fill Match Id
eurex_t7_edci_fbe_v14_1.fill_match_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.fill_match_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.fill_match_id.parse(range)
  local display = eurex_t7_edci_fbe_v14_1.fill_match_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.fill_match_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Fill Px

eurex_t7_edci_fbe_v14_1.fill_px = {}

-- Size: Fill Px
eurex_t7_edci_fbe_v14_1.fill_px.size = 8

-- Parse: Fill Px
eurex_t7_edci_fbe_v14_1.fill_px.parse = TvbRange.le_int64

-- Display: Fill Px
eurex_t7_edci_fbe_v14_1.fill_px.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Fill Px: No Value"
  end

  return "Fill Px: "..value
end

-- Translate: Fill Px
eurex_t7_edci_fbe_v14_1.fill_px.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/100000000
end

-- Dissect: Fill Px
eurex_t7_edci_fbe_v14_1.fill_px.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.fill_px.size
  local range = buffer(offset, length)
  local raw = eurex_t7_edci_fbe_v14_1.fill_px.parse(range)
  local value = eurex_t7_edci_fbe_v14_1.fill_px.translate(raw)
  local display = eurex_t7_edci_fbe_v14_1.fill_px.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.fill_px, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Fill Qty

eurex_t7_edci_fbe_v14_1.fill_qty = {}

-- Size: Fill Qty
eurex_t7_edci_fbe_v14_1.fill_qty.size = 8

-- Parse: Fill Qty
eurex_t7_edci_fbe_v14_1.fill_qty.parse = TvbRange.le_int64

-- Display: Fill Qty
eurex_t7_edci_fbe_v14_1.fill_qty.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Fill Qty: No Value"
  end

  return "Fill Qty: "..value
end

-- Translate: Fill Qty
eurex_t7_edci_fbe_v14_1.fill_qty.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/10000
end

-- Dissect: Fill Qty
eurex_t7_edci_fbe_v14_1.fill_qty.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.fill_qty.size
  local range = buffer(offset, length)
  local raw = eurex_t7_edci_fbe_v14_1.fill_qty.parse(range)
  local value = eurex_t7_edci_fbe_v14_1.fill_qty.translate(raw)
  local display = eurex_t7_edci_fbe_v14_1.fill_qty.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.fill_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Fix Cl Ord Id

eurex_t7_edci_fbe_v14_1.fix_cl_ord_id = {}

-- Size: Fix Cl Ord Id
eurex_t7_edci_fbe_v14_1.fix_cl_ord_id.size = 20

-- Display: Fix Cl Ord Id
eurex_t7_edci_fbe_v14_1.fix_cl_ord_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Fix Cl Ord Id: No Value"
  end

  return "Fix Cl Ord Id: "..value
end

-- Dissect: Fix Cl Ord Id
eurex_t7_edci_fbe_v14_1.fix_cl_ord_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.fix_cl_ord_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = eurex_t7_edci_fbe_v14_1.fix_cl_ord_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Fix Cl Ord Id: No Value"
  end

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.fix_cl_ord_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Fix Orig Cl Ord Id

eurex_t7_edci_fbe_v14_1.fix_orig_cl_ord_id = {}

-- Size: Fix Orig Cl Ord Id
eurex_t7_edci_fbe_v14_1.fix_orig_cl_ord_id.size = 20

-- Display: Fix Orig Cl Ord Id
eurex_t7_edci_fbe_v14_1.fix_orig_cl_ord_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Fix Orig Cl Ord Id: No Value"
  end

  return "Fix Orig Cl Ord Id: "..value
end

-- Dissect: Fix Orig Cl Ord Id
eurex_t7_edci_fbe_v14_1.fix_orig_cl_ord_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.fix_orig_cl_ord_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = eurex_t7_edci_fbe_v14_1.fix_orig_cl_ord_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Fix Orig Cl Ord Id: No Value"
  end

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.fix_orig_cl_ord_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Free Text 1

eurex_t7_edci_fbe_v14_1.free_text_1 = {}

-- Size: Free Text 1
eurex_t7_edci_fbe_v14_1.free_text_1.size = 12

-- Display: Free Text 1
eurex_t7_edci_fbe_v14_1.free_text_1.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Free Text 1: No Value"
  end

  return "Free Text 1: "..value
end

-- Dissect: Free Text 1
eurex_t7_edci_fbe_v14_1.free_text_1.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.free_text_1.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = eurex_t7_edci_fbe_v14_1.free_text_1.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Free Text 1: No Value"
  end

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.free_text_1, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Free Text 2

eurex_t7_edci_fbe_v14_1.free_text_2 = {}

-- Size: Free Text 2
eurex_t7_edci_fbe_v14_1.free_text_2.size = 12

-- Display: Free Text 2
eurex_t7_edci_fbe_v14_1.free_text_2.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Free Text 2: No Value"
  end

  return "Free Text 2: "..value
end

-- Dissect: Free Text 2
eurex_t7_edci_fbe_v14_1.free_text_2.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.free_text_2.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = eurex_t7_edci_fbe_v14_1.free_text_2.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Free Text 2: No Value"
  end

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.free_text_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Free Text 3

eurex_t7_edci_fbe_v14_1.free_text_3 = {}

-- Size: Free Text 3
eurex_t7_edci_fbe_v14_1.free_text_3.size = 12

-- Display: Free Text 3
eurex_t7_edci_fbe_v14_1.free_text_3.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Free Text 3: No Value"
  end

  return "Free Text 3: "..value
end

-- Dissect: Free Text 3
eurex_t7_edci_fbe_v14_1.free_text_3.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.free_text_3.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = eurex_t7_edci_fbe_v14_1.free_text_3.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Free Text 3: No Value"
  end

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.free_text_3, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Heart Bt Int

eurex_t7_edci_fbe_v14_1.heart_bt_int = {}

-- Size: Heart Bt Int
eurex_t7_edci_fbe_v14_1.heart_bt_int.size = 4

-- Parse: Heart Bt Int
eurex_t7_edci_fbe_v14_1.heart_bt_int.parse = TvbRange.le_uint

-- Display: Heart Bt Int
eurex_t7_edci_fbe_v14_1.heart_bt_int.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Heart Bt Int: No Value"
  end

  return "Heart Bt Int: "..value
end

-- Dissect: Heart Bt Int
eurex_t7_edci_fbe_v14_1.heart_bt_int.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.heart_bt_int.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.heart_bt_int.parse(range)
  local display = eurex_t7_edci_fbe_v14_1.heart_bt_int.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.heart_bt_int, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Fragment

eurex_t7_edci_fbe_v14_1.last_fragment = {}

-- Size: Last Fragment
eurex_t7_edci_fbe_v14_1.last_fragment.size = 1

-- Parse: Last Fragment
eurex_t7_edci_fbe_v14_1.last_fragment.parse = TvbRange.uint

-- Display: Last Fragment
eurex_t7_edci_fbe_v14_1.last_fragment.display = function(value)
  if value == 0 then
    return "Last Fragment: Not Last Message (0)"
  end
  if value == 1 then
    return "Last Fragment: Last Message (1)"
  end
  if value == 0xFF then
    return "Last Fragment: No Value"
  end

  return "Last Fragment: Unknown("..value..")"
end

-- Dissect: Last Fragment
eurex_t7_edci_fbe_v14_1.last_fragment.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.last_fragment.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.last_fragment.parse(range)
  local display = eurex_t7_edci_fbe_v14_1.last_fragment.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.last_fragment, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leaves Qty

eurex_t7_edci_fbe_v14_1.leaves_qty = {}

-- Size: Leaves Qty
eurex_t7_edci_fbe_v14_1.leaves_qty.size = 8

-- Parse: Leaves Qty
eurex_t7_edci_fbe_v14_1.leaves_qty.parse = TvbRange.le_int64

-- Display: Leaves Qty
eurex_t7_edci_fbe_v14_1.leaves_qty.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Leaves Qty: No Value"
  end

  return "Leaves Qty: "..value
end

-- Translate: Leaves Qty
eurex_t7_edci_fbe_v14_1.leaves_qty.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/10000
end

-- Dissect: Leaves Qty
eurex_t7_edci_fbe_v14_1.leaves_qty.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.leaves_qty.size
  local range = buffer(offset, length)
  local raw = eurex_t7_edci_fbe_v14_1.leaves_qty.parse(range)
  local value = eurex_t7_edci_fbe_v14_1.leaves_qty.translate(raw)
  local display = eurex_t7_edci_fbe_v14_1.leaves_qty.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.leaves_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Id

eurex_t7_edci_fbe_v14_1.market_id = {}

-- Size: Market Id
eurex_t7_edci_fbe_v14_1.market_id.size = 2

-- Parse: Market Id
eurex_t7_edci_fbe_v14_1.market_id.parse = TvbRange.le_uint

-- Display: Market Id
eurex_t7_edci_fbe_v14_1.market_id.display = function(value)
  if value == 1 then
    return "Market Id: Xeur (1)"
  end
  if value == 2 then
    return "Market Id: Xeee (2)"
  end
  if value == 0xFFFF then
    return "Market Id: No Value"
  end

  return "Market Id: Unknown("..value..")"
end

-- Dissect: Market Id
eurex_t7_edci_fbe_v14_1.market_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.market_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.market_id.parse(range)
  local display = eurex_t7_edci_fbe_v14_1.market_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.market_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Segment Id

eurex_t7_edci_fbe_v14_1.market_segment_id = {}

-- Size: Market Segment Id
eurex_t7_edci_fbe_v14_1.market_segment_id.size = 4

-- Parse: Market Segment Id
eurex_t7_edci_fbe_v14_1.market_segment_id.parse = TvbRange.le_int

-- Display: Market Segment Id
eurex_t7_edci_fbe_v14_1.market_segment_id.display = function(value)
  -- Check if field has value
  if value == 0x80000000 then
    return "Market Segment Id: No Value"
  end

  return "Market Segment Id: "..value
end

-- Dissect: Market Segment Id
eurex_t7_edci_fbe_v14_1.market_segment_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.market_segment_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.market_segment_id.parse(range)
  local display = eurex_t7_edci_fbe_v14_1.market_segment_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.market_segment_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Match Inst Cross Id

eurex_t7_edci_fbe_v14_1.match_inst_cross_id = {}

-- Size: Match Inst Cross Id
eurex_t7_edci_fbe_v14_1.match_inst_cross_id.size = 4

-- Parse: Match Inst Cross Id
eurex_t7_edci_fbe_v14_1.match_inst_cross_id.parse = TvbRange.le_uint

-- Display: Match Inst Cross Id
eurex_t7_edci_fbe_v14_1.match_inst_cross_id.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Match Inst Cross Id: No Value"
  end

  return "Match Inst Cross Id: "..value
end

-- Dissect: Match Inst Cross Id
eurex_t7_edci_fbe_v14_1.match_inst_cross_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.match_inst_cross_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.match_inst_cross_id.parse(range)
  local display = eurex_t7_edci_fbe_v14_1.match_inst_cross_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.match_inst_cross_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Match Type

eurex_t7_edci_fbe_v14_1.match_type = {}

-- Size: Match Type
eurex_t7_edci_fbe_v14_1.match_type.size = 1

-- Parse: Match Type
eurex_t7_edci_fbe_v14_1.match_type.parse = TvbRange.uint

-- Display: Match Type
eurex_t7_edci_fbe_v14_1.match_type.display = function(value)
  if value == 4 then
    return "Match Type: Automatchincoming (4)"
  end
  if value == 5 then
    return "Match Type: Cross Auction (5)"
  end
  if value == 7 then
    return "Match Type: Call Auction (7)"
  end
  if value == 11 then
    return "Match Type: Automatchresting (11)"
  end
  if value == 13 then
    return "Match Type: Liquidity Improvement Cross (13)"
  end
  if value == 0xFF then
    return "Match Type: No Value"
  end

  return "Match Type: Unknown("..value..")"
end

-- Dissect: Match Type
eurex_t7_edci_fbe_v14_1.match_type.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.match_type.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.match_type.parse(range)
  local display = eurex_t7_edci_fbe_v14_1.match_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.match_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Msg Seq Num

eurex_t7_edci_fbe_v14_1.msg_seq_num = {}

-- Size: Msg Seq Num
eurex_t7_edci_fbe_v14_1.msg_seq_num.size = 4

-- Parse: Msg Seq Num
eurex_t7_edci_fbe_v14_1.msg_seq_num.parse = TvbRange.le_uint

-- Display: Msg Seq Num
eurex_t7_edci_fbe_v14_1.msg_seq_num.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Msg Seq Num: No Value"
  end

  return "Msg Seq Num: "..value
end

-- Dissect: Msg Seq Num
eurex_t7_edci_fbe_v14_1.msg_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.msg_seq_num.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.msg_seq_num.parse(range)
  local display = eurex_t7_edci_fbe_v14_1.msg_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.msg_seq_num, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- No Affected Orders

eurex_t7_edci_fbe_v14_1.no_affected_orders = {}

-- Size: No Affected Orders
eurex_t7_edci_fbe_v14_1.no_affected_orders.size = 2

-- Parse: No Affected Orders
eurex_t7_edci_fbe_v14_1.no_affected_orders.parse = TvbRange.le_uint

-- Display: No Affected Orders
eurex_t7_edci_fbe_v14_1.no_affected_orders.display = function(value)
  -- Check if field has value
  if value == 0xFFFF then
    return "No Affected Orders: No Value"
  end

  return "No Affected Orders: "..value
end

-- Dissect: No Affected Orders
eurex_t7_edci_fbe_v14_1.no_affected_orders.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.no_affected_orders.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.no_affected_orders.parse(range)
  local display = eurex_t7_edci_fbe_v14_1.no_affected_orders.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.no_affected_orders, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- No Fills

eurex_t7_edci_fbe_v14_1.no_fills = {}

-- Size: No Fills
eurex_t7_edci_fbe_v14_1.no_fills.size = 1

-- Parse: No Fills
eurex_t7_edci_fbe_v14_1.no_fills.parse = TvbRange.uint

-- Display: No Fills
eurex_t7_edci_fbe_v14_1.no_fills.display = function(value)
  -- Check if field has value
  if value == 0xFF then
    return "No Fills: No Value"
  end

  return "No Fills: "..value
end

-- Dissect: No Fills
eurex_t7_edci_fbe_v14_1.no_fills.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.no_fills.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.no_fills.parse(range)
  local display = eurex_t7_edci_fbe_v14_1.no_fills.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.no_fills, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- No Partitions

eurex_t7_edci_fbe_v14_1.no_partitions = {}

-- Size: No Partitions
eurex_t7_edci_fbe_v14_1.no_partitions.size = 1

-- Parse: No Partitions
eurex_t7_edci_fbe_v14_1.no_partitions.parse = TvbRange.uint

-- Display: No Partitions
eurex_t7_edci_fbe_v14_1.no_partitions.display = function(value)
  -- Check if field has value
  if value == 0xFF then
    return "No Partitions: No Value"
  end

  return "No Partitions: "..value
end

-- Dissect: No Partitions
eurex_t7_edci_fbe_v14_1.no_partitions.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.no_partitions.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.no_partitions.parse(range)
  local display = eurex_t7_edci_fbe_v14_1.no_partitions.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.no_partitions, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- No Sessions

eurex_t7_edci_fbe_v14_1.no_sessions = {}

-- Size: No Sessions
eurex_t7_edci_fbe_v14_1.no_sessions.size = 2

-- Parse: No Sessions
eurex_t7_edci_fbe_v14_1.no_sessions.parse = TvbRange.le_uint

-- Display: No Sessions
eurex_t7_edci_fbe_v14_1.no_sessions.display = function(value)
  -- Check if field has value
  if value == 0xFFFF then
    return "No Sessions: No Value"
  end

  return "No Sessions: "..value
end

-- Dissect: No Sessions
eurex_t7_edci_fbe_v14_1.no_sessions.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.no_sessions.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.no_sessions.parse(range)
  local display = eurex_t7_edci_fbe_v14_1.no_sessions.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.no_sessions, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ord Status

eurex_t7_edci_fbe_v14_1.ord_status = {}

-- Size: Ord Status
eurex_t7_edci_fbe_v14_1.ord_status.size = 1

-- Display: Ord Status
eurex_t7_edci_fbe_v14_1.ord_status.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Ord Status: No Value"
  end

  if value == "0" then
    return "Ord Status: New (0)"
  end
  if value == "1" then
    return "Ord Status: Partiallyfilled (1)"
  end
  if value == "2" then
    return "Ord Status: Filled (2)"
  end
  if value == "4" then
    return "Ord Status: Canceled (4)"
  end
  if value == "6" then
    return "Ord Status: Pending Cancel (6)"
  end
  if value == "9" then
    return "Ord Status: Suspended (9)"
  end

  return "Ord Status: Unknown("..value..")"
end

-- Dissect: Ord Status
eurex_t7_edci_fbe_v14_1.ord_status.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.ord_status.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = eurex_t7_edci_fbe_v14_1.ord_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.ord_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ord Type

eurex_t7_edci_fbe_v14_1.ord_type = {}

-- Size: Ord Type
eurex_t7_edci_fbe_v14_1.ord_type.size = 1

-- Parse: Ord Type
eurex_t7_edci_fbe_v14_1.ord_type.parse = TvbRange.uint

-- Display: Ord Type
eurex_t7_edci_fbe_v14_1.ord_type.display = function(value)
  if value == 1 then
    return "Ord Type: Market (1)"
  end
  if value == 2 then
    return "Ord Type: Limit (2)"
  end
  if value == 3 then
    return "Ord Type: Stop (3)"
  end
  if value == 4 then
    return "Ord Type: Stop Limit (4)"
  end
  if value == 0xFF then
    return "Ord Type: No Value"
  end

  return "Ord Type: Unknown("..value..")"
end

-- Dissect: Ord Type
eurex_t7_edci_fbe_v14_1.ord_type.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.ord_type.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.ord_type.parse(range)
  local display = eurex_t7_edci_fbe_v14_1.ord_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.ord_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Id

eurex_t7_edci_fbe_v14_1.order_id = {}

-- Size: Order Id
eurex_t7_edci_fbe_v14_1.order_id.size = 8

-- Parse: Order Id
eurex_t7_edci_fbe_v14_1.order_id.parse = TvbRange.le_uint64

-- Display: Order Id
eurex_t7_edci_fbe_v14_1.order_id.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Order Id: No Value"
  end

  return "Order Id: "..value
end

-- Dissect: Order Id
eurex_t7_edci_fbe_v14_1.order_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.order_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.order_id.parse(range)
  local display = eurex_t7_edci_fbe_v14_1.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Origination

eurex_t7_edci_fbe_v14_1.order_origination = {}

-- Size: Order Origination
eurex_t7_edci_fbe_v14_1.order_origination.size = 1

-- Parse: Order Origination
eurex_t7_edci_fbe_v14_1.order_origination.parse = TvbRange.uint

-- Display: Order Origination
eurex_t7_edci_fbe_v14_1.order_origination.display = function(value)
  if value == 5 then
    return "Order Origination: Directaccesscustomer (5)"
  end
  if value == 105 then
    return "Order Origination: Sponsoredaccesscustomer (105)"
  end
  if value == 0xFF then
    return "Order Origination: No Value"
  end

  return "Order Origination: Unknown("..value..")"
end

-- Dissect: Order Origination
eurex_t7_edci_fbe_v14_1.order_origination.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.order_origination.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.order_origination.parse(range)
  local display = eurex_t7_edci_fbe_v14_1.order_origination.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.order_origination, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Qty

eurex_t7_edci_fbe_v14_1.order_qty = {}

-- Size: Order Qty
eurex_t7_edci_fbe_v14_1.order_qty.size = 8

-- Parse: Order Qty
eurex_t7_edci_fbe_v14_1.order_qty.parse = TvbRange.le_int64

-- Display: Order Qty
eurex_t7_edci_fbe_v14_1.order_qty.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Order Qty: No Value"
  end

  return "Order Qty: "..value
end

-- Translate: Order Qty
eurex_t7_edci_fbe_v14_1.order_qty.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/10000
end

-- Dissect: Order Qty
eurex_t7_edci_fbe_v14_1.order_qty.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.order_qty.size
  local range = buffer(offset, length)
  local raw = eurex_t7_edci_fbe_v14_1.order_qty.parse(range)
  local value = eurex_t7_edci_fbe_v14_1.order_qty.translate(raw)
  local display = eurex_t7_edci_fbe_v14_1.order_qty.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.order_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Orig Cl Ord Id

eurex_t7_edci_fbe_v14_1.orig_cl_ord_id = {}

-- Size: Orig Cl Ord Id
eurex_t7_edci_fbe_v14_1.orig_cl_ord_id.size = 8

-- Parse: Orig Cl Ord Id
eurex_t7_edci_fbe_v14_1.orig_cl_ord_id.parse = TvbRange.le_uint64

-- Display: Orig Cl Ord Id
eurex_t7_edci_fbe_v14_1.orig_cl_ord_id.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Orig Cl Ord Id: No Value"
  end

  return "Orig Cl Ord Id: "..value
end

-- Dissect: Orig Cl Ord Id
eurex_t7_edci_fbe_v14_1.orig_cl_ord_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.orig_cl_ord_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.orig_cl_ord_id.parse(range)
  local display = eurex_t7_edci_fbe_v14_1.orig_cl_ord_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.orig_cl_ord_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Pad2

eurex_t7_edci_fbe_v14_1.pad2 = {}

-- Size: Pad2
eurex_t7_edci_fbe_v14_1.pad2.size = 2

-- Parse: Pad2
eurex_t7_edci_fbe_v14_1.pad2.parse = TvbRange.bytes

-- Display: Pad2
eurex_t7_edci_fbe_v14_1.pad2.display = function(value)
  return "Pad2: "..value
end

-- Dissect: Pad2
eurex_t7_edci_fbe_v14_1.pad2.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.pad2.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.pad2.parse(range):tohex(false, " ")
  local display = eurex_t7_edci_fbe_v14_1.pad2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.pad2, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Pad2v2

eurex_t7_edci_fbe_v14_1.pad2v2 = {}

-- Size: Pad2v2
eurex_t7_edci_fbe_v14_1.pad2v2.size = 2

-- Parse: Pad2v2
eurex_t7_edci_fbe_v14_1.pad2v2.parse = TvbRange.bytes

-- Display: Pad2v2
eurex_t7_edci_fbe_v14_1.pad2v2.display = function(value)
  return "Pad2v2: "..value
end

-- Dissect: Pad2v2
eurex_t7_edci_fbe_v14_1.pad2v2.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.pad2v2.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.pad2v2.parse(range):tohex(false, " ")
  local display = eurex_t7_edci_fbe_v14_1.pad2v2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.pad2v2, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Pad3

eurex_t7_edci_fbe_v14_1.pad3 = {}

-- Size: Pad3
eurex_t7_edci_fbe_v14_1.pad3.size = 3

-- Parse: Pad3
eurex_t7_edci_fbe_v14_1.pad3.parse = TvbRange.bytes

-- Display: Pad3
eurex_t7_edci_fbe_v14_1.pad3.display = function(value)
  return "Pad3: "..value
end

-- Dissect: Pad3
eurex_t7_edci_fbe_v14_1.pad3.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.pad3.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.pad3.parse(range):tohex(false, " ")
  local display = eurex_t7_edci_fbe_v14_1.pad3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.pad3, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Pad4

eurex_t7_edci_fbe_v14_1.pad4 = {}

-- Size: Pad4
eurex_t7_edci_fbe_v14_1.pad4.size = 4

-- Parse: Pad4
eurex_t7_edci_fbe_v14_1.pad4.parse = TvbRange.bytes

-- Display: Pad4
eurex_t7_edci_fbe_v14_1.pad4.display = function(value)
  return "Pad4: "..value
end

-- Dissect: Pad4
eurex_t7_edci_fbe_v14_1.pad4.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.pad4.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.pad4.parse(range):tohex(false, " ")
  local display = eurex_t7_edci_fbe_v14_1.pad4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.pad4, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Pad6

eurex_t7_edci_fbe_v14_1.pad6 = {}

-- Size: Pad6
eurex_t7_edci_fbe_v14_1.pad6.size = 6

-- Parse: Pad6
eurex_t7_edci_fbe_v14_1.pad6.parse = TvbRange.bytes

-- Display: Pad6
eurex_t7_edci_fbe_v14_1.pad6.display = function(value)
  return "Pad6: "..value
end

-- Dissect: Pad6
eurex_t7_edci_fbe_v14_1.pad6.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.pad6.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.pad6.parse(range):tohex(false, " ")
  local display = eurex_t7_edci_fbe_v14_1.pad6.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.pad6, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Pad7

eurex_t7_edci_fbe_v14_1.pad7 = {}

-- Size: Pad7
eurex_t7_edci_fbe_v14_1.pad7.size = 7

-- Parse: Pad7
eurex_t7_edci_fbe_v14_1.pad7.parse = TvbRange.bytes

-- Display: Pad7
eurex_t7_edci_fbe_v14_1.pad7.display = function(value)
  return "Pad7: "..value
end

-- Dissect: Pad7
eurex_t7_edci_fbe_v14_1.pad7.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.pad7.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.pad7.parse(range):tohex(false, " ")
  local display = eurex_t7_edci_fbe_v14_1.pad7.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.pad7, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Partition Id

eurex_t7_edci_fbe_v14_1.partition_id = {}

-- Size: Partition Id
eurex_t7_edci_fbe_v14_1.partition_id.size = 2

-- Parse: Partition Id
eurex_t7_edci_fbe_v14_1.partition_id.parse = TvbRange.le_uint

-- Display: Partition Id
eurex_t7_edci_fbe_v14_1.partition_id.display = function(value)
  -- Check if field has value
  if value == 0xFFFF then
    return "Partition Id: No Value"
  end

  return "Partition Id: "..value
end

-- Dissect: Partition Id
eurex_t7_edci_fbe_v14_1.partition_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.partition_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.partition_id.parse(range)
  local display = eurex_t7_edci_fbe_v14_1.partition_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.partition_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Party End Client Identification

eurex_t7_edci_fbe_v14_1.party_end_client_identification = {}

-- Size: Party End Client Identification
eurex_t7_edci_fbe_v14_1.party_end_client_identification.size = 20

-- Display: Party End Client Identification
eurex_t7_edci_fbe_v14_1.party_end_client_identification.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Party End Client Identification: No Value"
  end

  return "Party End Client Identification: "..value
end

-- Dissect: Party End Client Identification
eurex_t7_edci_fbe_v14_1.party_end_client_identification.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.party_end_client_identification.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = eurex_t7_edci_fbe_v14_1.party_end_client_identification.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Party End Client Identification: No Value"
  end

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.party_end_client_identification, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Party Executing Firm

eurex_t7_edci_fbe_v14_1.party_executing_firm = {}

-- Size: Party Executing Firm
eurex_t7_edci_fbe_v14_1.party_executing_firm.size = 5

-- Display: Party Executing Firm
eurex_t7_edci_fbe_v14_1.party_executing_firm.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Party Executing Firm: No Value"
  end

  return "Party Executing Firm: "..value
end

-- Dissect: Party Executing Firm
eurex_t7_edci_fbe_v14_1.party_executing_firm.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.party_executing_firm.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = eurex_t7_edci_fbe_v14_1.party_executing_firm.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Party Executing Firm: No Value"
  end

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.party_executing_firm, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Party Id Client Id

eurex_t7_edci_fbe_v14_1.party_id_client_id = {}

-- Size: Party Id Client Id
eurex_t7_edci_fbe_v14_1.party_id_client_id.size = 8

-- Parse: Party Id Client Id
eurex_t7_edci_fbe_v14_1.party_id_client_id.parse = TvbRange.le_uint64

-- Display: Party Id Client Id
eurex_t7_edci_fbe_v14_1.party_id_client_id.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Party Id Client Id: No Value"
  end

  return "Party Id Client Id: "..value
end

-- Dissect: Party Id Client Id
eurex_t7_edci_fbe_v14_1.party_id_client_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.party_id_client_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.party_id_client_id.parse(range)
  local display = eurex_t7_edci_fbe_v14_1.party_id_client_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.party_id_client_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Party Id Executing Trader

eurex_t7_edci_fbe_v14_1.party_id_executing_trader = {}

-- Size: Party Id Executing Trader
eurex_t7_edci_fbe_v14_1.party_id_executing_trader.size = 4

-- Parse: Party Id Executing Trader
eurex_t7_edci_fbe_v14_1.party_id_executing_trader.parse = TvbRange.le_uint

-- Display: Party Id Executing Trader
eurex_t7_edci_fbe_v14_1.party_id_executing_trader.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Party Id Executing Trader: No Value"
  end

  return "Party Id Executing Trader: "..value
end

-- Dissect: Party Id Executing Trader
eurex_t7_edci_fbe_v14_1.party_id_executing_trader.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.party_id_executing_trader.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.party_id_executing_trader.parse(range)
  local display = eurex_t7_edci_fbe_v14_1.party_id_executing_trader.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.party_id_executing_trader, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Party Id Executing Unit

eurex_t7_edci_fbe_v14_1.party_id_executing_unit = {}

-- Size: Party Id Executing Unit
eurex_t7_edci_fbe_v14_1.party_id_executing_unit.size = 4

-- Parse: Party Id Executing Unit
eurex_t7_edci_fbe_v14_1.party_id_executing_unit.parse = TvbRange.le_uint

-- Display: Party Id Executing Unit
eurex_t7_edci_fbe_v14_1.party_id_executing_unit.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Party Id Executing Unit: No Value"
  end

  return "Party Id Executing Unit: "..value
end

-- Dissect: Party Id Executing Unit
eurex_t7_edci_fbe_v14_1.party_id_executing_unit.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.party_id_executing_unit.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.party_id_executing_unit.parse(range)
  local display = eurex_t7_edci_fbe_v14_1.party_id_executing_unit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.party_id_executing_unit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Party Id Investment Decision Maker

eurex_t7_edci_fbe_v14_1.party_id_investment_decision_maker = {}

-- Size: Party Id Investment Decision Maker
eurex_t7_edci_fbe_v14_1.party_id_investment_decision_maker.size = 8

-- Parse: Party Id Investment Decision Maker
eurex_t7_edci_fbe_v14_1.party_id_investment_decision_maker.parse = TvbRange.le_uint64

-- Display: Party Id Investment Decision Maker
eurex_t7_edci_fbe_v14_1.party_id_investment_decision_maker.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Party Id Investment Decision Maker: No Value"
  end

  return "Party Id Investment Decision Maker: "..value
end

-- Dissect: Party Id Investment Decision Maker
eurex_t7_edci_fbe_v14_1.party_id_investment_decision_maker.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.party_id_investment_decision_maker.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.party_id_investment_decision_maker.parse(range)
  local display = eurex_t7_edci_fbe_v14_1.party_id_investment_decision_maker.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.party_id_investment_decision_maker, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Party Id Investment Decision Maker Qualifier

eurex_t7_edci_fbe_v14_1.party_id_investment_decision_maker_qualifier = {}

-- Size: Party Id Investment Decision Maker Qualifier
eurex_t7_edci_fbe_v14_1.party_id_investment_decision_maker_qualifier.size = 1

-- Parse: Party Id Investment Decision Maker Qualifier
eurex_t7_edci_fbe_v14_1.party_id_investment_decision_maker_qualifier.parse = TvbRange.uint

-- Display: Party Id Investment Decision Maker Qualifier
eurex_t7_edci_fbe_v14_1.party_id_investment_decision_maker_qualifier.display = function(value)
  if value == 22 then
    return "Party Id Investment Decision Maker Qualifier: Algo (22)"
  end
  if value == 24 then
    return "Party Id Investment Decision Maker Qualifier: Human (24)"
  end
  if value == 0xFF then
    return "Party Id Investment Decision Maker Qualifier: No Value"
  end

  return "Party Id Investment Decision Maker Qualifier: Unknown("..value..")"
end

-- Dissect: Party Id Investment Decision Maker Qualifier
eurex_t7_edci_fbe_v14_1.party_id_investment_decision_maker_qualifier.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.party_id_investment_decision_maker_qualifier.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.party_id_investment_decision_maker_qualifier.parse(range)
  local display = eurex_t7_edci_fbe_v14_1.party_id_investment_decision_maker_qualifier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.party_id_investment_decision_maker_qualifier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Party Id Session Id

eurex_t7_edci_fbe_v14_1.party_id_session_id = {}

-- Size: Party Id Session Id
eurex_t7_edci_fbe_v14_1.party_id_session_id.size = 4

-- Parse: Party Id Session Id
eurex_t7_edci_fbe_v14_1.party_id_session_id.parse = TvbRange.le_uint

-- Display: Party Id Session Id
eurex_t7_edci_fbe_v14_1.party_id_session_id.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Party Id Session Id: No Value"
  end

  return "Party Id Session Id: "..value
end

-- Dissect: Party Id Session Id
eurex_t7_edci_fbe_v14_1.party_id_session_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.party_id_session_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.party_id_session_id.parse(range)
  local display = eurex_t7_edci_fbe_v14_1.party_id_session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.party_id_session_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Party Id Sponsored Access Unit

eurex_t7_edci_fbe_v14_1.party_id_sponsored_access_unit = {}

-- Size: Party Id Sponsored Access Unit
eurex_t7_edci_fbe_v14_1.party_id_sponsored_access_unit.size = 4

-- Parse: Party Id Sponsored Access Unit
eurex_t7_edci_fbe_v14_1.party_id_sponsored_access_unit.parse = TvbRange.le_uint

-- Display: Party Id Sponsored Access Unit
eurex_t7_edci_fbe_v14_1.party_id_sponsored_access_unit.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Party Id Sponsored Access Unit: No Value"
  end

  return "Party Id Sponsored Access Unit: "..value
end

-- Dissect: Party Id Sponsored Access Unit
eurex_t7_edci_fbe_v14_1.party_id_sponsored_access_unit.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.party_id_sponsored_access_unit.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.party_id_sponsored_access_unit.parse(range)
  local display = eurex_t7_edci_fbe_v14_1.party_id_sponsored_access_unit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.party_id_sponsored_access_unit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Party Sponsored Access Unit

eurex_t7_edci_fbe_v14_1.party_sponsored_access_unit = {}

-- Size: Party Sponsored Access Unit
eurex_t7_edci_fbe_v14_1.party_sponsored_access_unit.size = 30

-- Display: Party Sponsored Access Unit
eurex_t7_edci_fbe_v14_1.party_sponsored_access_unit.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Party Sponsored Access Unit: No Value"
  end

  return "Party Sponsored Access Unit: "..value
end

-- Dissect: Party Sponsored Access Unit
eurex_t7_edci_fbe_v14_1.party_sponsored_access_unit.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.party_sponsored_access_unit.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = eurex_t7_edci_fbe_v14_1.party_sponsored_access_unit.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Party Sponsored Access Unit: No Value"
  end

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.party_sponsored_access_unit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Password

eurex_t7_edci_fbe_v14_1.password = {}

-- Size: Password
eurex_t7_edci_fbe_v14_1.password.size = 32

-- Display: Password
eurex_t7_edci_fbe_v14_1.password.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Password: No Value"
  end

  return "Password: "..value
end

-- Dissect: Password
eurex_t7_edci_fbe_v14_1.password.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.password.size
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

  local display = eurex_t7_edci_fbe_v14_1.password.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Password: No Value"
  end

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.password, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price

eurex_t7_edci_fbe_v14_1.price = {}

-- Size: Price
eurex_t7_edci_fbe_v14_1.price.size = 8

-- Parse: Price
eurex_t7_edci_fbe_v14_1.price.parse = TvbRange.le_int64

-- Display: Price
eurex_t7_edci_fbe_v14_1.price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Price: No Value"
  end

  return "Price: "..value
end

-- Translate: Price
eurex_t7_edci_fbe_v14_1.price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/100000000
end

-- Dissect: Price
eurex_t7_edci_fbe_v14_1.price.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.price.size
  local range = buffer(offset, length)
  local raw = eurex_t7_edci_fbe_v14_1.price.parse(range)
  local value = eurex_t7_edci_fbe_v14_1.price.translate(raw)
  local display = eurex_t7_edci_fbe_v14_1.price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Product Complex

eurex_t7_edci_fbe_v14_1.product_complex = {}

-- Size: Product Complex
eurex_t7_edci_fbe_v14_1.product_complex.size = 1

-- Parse: Product Complex
eurex_t7_edci_fbe_v14_1.product_complex.parse = TvbRange.uint

-- Display: Product Complex
eurex_t7_edci_fbe_v14_1.product_complex.display = function(value)
  if value == 1 then
    return "Product Complex: Simpleinstrument (1)"
  end
  if value == 2 then
    return "Product Complex: Standardoptionstrategy (2)"
  end
  if value == 3 then
    return "Product Complex: Nonstandardoptionstrategy (3)"
  end
  if value == 4 then
    return "Product Complex: Volatilitystrategy (4)"
  end
  if value == 5 then
    return "Product Complex: Futures Spread (5)"
  end
  if value == 6 then
    return "Product Complex: Interproductspread (6)"
  end
  if value == 7 then
    return "Product Complex: Standardfuturestrategy (7)"
  end
  if value == 8 then
    return "Product Complex: Packandbundle (8)"
  end
  if value == 9 then
    return "Product Complex: Strip (9)"
  end
  if value == 13 then
    return "Product Complex: Nonstandardvolatilitystrategy (13)"
  end
  if value == 14 then
    return "Product Complex: Totalreturnfuturestrategy (14)"
  end
  if value == 0xFF then
    return "Product Complex: No Value"
  end

  return "Product Complex: Unknown("..value..")"
end

-- Dissect: Product Complex
eurex_t7_edci_fbe_v14_1.product_complex.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.product_complex.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.product_complex.parse(range)
  local display = eurex_t7_edci_fbe_v14_1.product_complex.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.product_complex, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Request Time

eurex_t7_edci_fbe_v14_1.request_time = {}

-- Size: Request Time
eurex_t7_edci_fbe_v14_1.request_time.size = 8

-- Parse: Request Time
eurex_t7_edci_fbe_v14_1.request_time.parse = TvbRange.le_uint64

-- Dissect: Request Time
eurex_t7_edci_fbe_v14_1.request_time.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.request_time.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.request_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_eurex_t7_edci_fbe_v14_1.fields.request_time
  if eurex_t7_edci_fbe_v14_1.timestamp_format == 3 then field = omi_eurex_t7_edci_fbe_v14_1.fields.request_time_utc end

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

-- ***********************************************************************
-- Security Id

eurex_t7_edci_fbe_v14_1.security_id = {}

-- Size: Security Id
eurex_t7_edci_fbe_v14_1.security_id.size = 8

-- Parse: Security Id
eurex_t7_edci_fbe_v14_1.security_id.parse = TvbRange.le_int64

-- Display: Security Id
eurex_t7_edci_fbe_v14_1.security_id.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Security Id: No Value"
  end

  return "Security Id: "..value
end

-- Dissect: Security Id
eurex_t7_edci_fbe_v14_1.security_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.security_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.security_id.parse(range)
  local display = eurex_t7_edci_fbe_v14_1.security_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.security_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Self Match Prevention Instruction

eurex_t7_edci_fbe_v14_1.self_match_prevention_instruction = {}

-- Size: Self Match Prevention Instruction
eurex_t7_edci_fbe_v14_1.self_match_prevention_instruction.size = 1

-- Parse: Self Match Prevention Instruction
eurex_t7_edci_fbe_v14_1.self_match_prevention_instruction.parse = TvbRange.uint

-- Display: Self Match Prevention Instruction
eurex_t7_edci_fbe_v14_1.self_match_prevention_instruction.display = function(value)
  if value == 100 then
    return "Self Match Prevention Instruction: Crossrejected Bu (100)"
  end
  if value == 101 then
    return "Self Match Prevention Instruction: Crossrejected Market (101)"
  end
  if value == 0xFF then
    return "Self Match Prevention Instruction: No Value"
  end

  return "Self Match Prevention Instruction: Unknown("..value..")"
end

-- Dissect: Self Match Prevention Instruction
eurex_t7_edci_fbe_v14_1.self_match_prevention_instruction.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.self_match_prevention_instruction.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.self_match_prevention_instruction.parse(range)
  local display = eurex_t7_edci_fbe_v14_1.self_match_prevention_instruction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.self_match_prevention_instruction, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sending Time

eurex_t7_edci_fbe_v14_1.sending_time = {}

-- Size: Sending Time
eurex_t7_edci_fbe_v14_1.sending_time.size = 8

-- Parse: Sending Time
eurex_t7_edci_fbe_v14_1.sending_time.parse = TvbRange.le_uint64

-- Dissect: Sending Time
eurex_t7_edci_fbe_v14_1.sending_time.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.sending_time.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.sending_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_eurex_t7_edci_fbe_v14_1.fields.sending_time
  if eurex_t7_edci_fbe_v14_1.timestamp_format == 3 then field = omi_eurex_t7_edci_fbe_v14_1.fields.sending_time_utc end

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

-- ***********************************************************************
-- Session Instance Id

eurex_t7_edci_fbe_v14_1.session_instance_id = {}

-- Size: Session Instance Id
eurex_t7_edci_fbe_v14_1.session_instance_id.size = 4

-- Parse: Session Instance Id
eurex_t7_edci_fbe_v14_1.session_instance_id.parse = TvbRange.le_uint

-- Display: Session Instance Id
eurex_t7_edci_fbe_v14_1.session_instance_id.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Session Instance Id: No Value"
  end

  return "Session Instance Id: "..value
end

-- Dissect: Session Instance Id
eurex_t7_edci_fbe_v14_1.session_instance_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.session_instance_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.session_instance_id.parse(range)
  local display = eurex_t7_edci_fbe_v14_1.session_instance_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.session_instance_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Mode

eurex_t7_edci_fbe_v14_1.session_mode = {}

-- Size: Session Mode
eurex_t7_edci_fbe_v14_1.session_mode.size = 1

-- Parse: Session Mode
eurex_t7_edci_fbe_v14_1.session_mode.parse = TvbRange.uint

-- Display: Session Mode
eurex_t7_edci_fbe_v14_1.session_mode.display = function(value)
  if value == 1 then
    return "Session Mode: Etihf (1)"
  end
  if value == 2 then
    return "Session Mode: Etilf (2)"
  end
  if value == 3 then
    return "Session Mode: Gui (3)"
  end
  if value == 4 then
    return "Session Mode: Fixlf (4)"
  end
  if value == 0xFF then
    return "Session Mode: No Value"
  end

  return "Session Mode: Unknown("..value..")"
end

-- Dissect: Session Mode
eurex_t7_edci_fbe_v14_1.session_mode.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.session_mode.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.session_mode.parse(range)
  local display = eurex_t7_edci_fbe_v14_1.session_mode.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.session_mode, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Reject Reason

eurex_t7_edci_fbe_v14_1.session_reject_reason = {}

-- Size: Session Reject Reason
eurex_t7_edci_fbe_v14_1.session_reject_reason.size = 4

-- Parse: Session Reject Reason
eurex_t7_edci_fbe_v14_1.session_reject_reason.parse = TvbRange.le_uint

-- Display: Session Reject Reason
eurex_t7_edci_fbe_v14_1.session_reject_reason.display = function(value)
  if value == 1 then
    return "Session Reject Reason: Required Tag Missing (1)"
  end
  if value == 5 then
    return "Session Reject Reason: Valueisincorrect (5)"
  end
  if value == 7 then
    return "Session Reject Reason: Decryptionproblem (7)"
  end
  if value == 11 then
    return "Session Reject Reason: Invalid Msg Id (11)"
  end
  if value == 16 then
    return "Session Reject Reason: Incorrect Num In Groupcount (16)"
  end
  if value == 99 then
    return "Session Reject Reason: Other (99)"
  end
  if value == 101 then
    return "Session Reject Reason: Exposure Limit Exceeded (101)"
  end
  if value == 103 then
    return "Session Reject Reason: Service Not Available (103)"
  end
  if value == 105 then
    return "Session Reject Reason: Outboundconversionerror (105)"
  end
  if value == 152 then
    return "Session Reject Reason: Heartbeat Violation (152)"
  end
  if value == 200 then
    return "Session Reject Reason: Internaltechnicalerror (200)"
  end
  if value == 210 then
    return "Session Reject Reason: Validation Error (210)"
  end
  if value == 217 then
    return "Session Reject Reason: Session Login Limit Reached (217)"
  end
  if value == 226 then
    return "Session Reject Reason: Outstanding Logins Bu Limit Reached (226)"
  end
  if value == 227 then
    return "Session Reject Reason: Outstanding Logins Session Limit Reached (227)"
  end
  if value == 228 then
    return "Session Reject Reason: Password Timestamp Not In Grace Period (228)"
  end
  if value == 0xFFFFFFFF then
    return "Session Reject Reason: No Value"
  end

  return "Session Reject Reason: Unknown("..value..")"
end

-- Dissect: Session Reject Reason
eurex_t7_edci_fbe_v14_1.session_reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.session_reject_reason.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.session_reject_reason.parse(range)
  local display = eurex_t7_edci_fbe_v14_1.session_reject_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.session_reject_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Status

eurex_t7_edci_fbe_v14_1.session_status = {}

-- Size: Session Status
eurex_t7_edci_fbe_v14_1.session_status.size = 1

-- Parse: Session Status
eurex_t7_edci_fbe_v14_1.session_status.parse = TvbRange.uint

-- Display: Session Status
eurex_t7_edci_fbe_v14_1.session_status.display = function(value)
  if value == 0 then
    return "Session Status: Active (0)"
  end
  if value == 4 then
    return "Session Status: Logout (4)"
  end
  if value == 0xFF then
    return "Session Status: No Value"
  end

  return "Session Status: Unknown("..value..")"
end

-- Dissect: Session Status
eurex_t7_edci_fbe_v14_1.session_status.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.session_status.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.session_status.parse(range)
  local display = eurex_t7_edci_fbe_v14_1.session_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.session_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side

eurex_t7_edci_fbe_v14_1.side = {}

-- Size: Side
eurex_t7_edci_fbe_v14_1.side.size = 1

-- Parse: Side
eurex_t7_edci_fbe_v14_1.side.parse = TvbRange.uint

-- Display: Side
eurex_t7_edci_fbe_v14_1.side.display = function(value)
  if value == 1 then
    return "Side: Buy (1)"
  end
  if value == 2 then
    return "Side: Sell (2)"
  end
  if value == 0xFF then
    return "Side: No Value"
  end

  return "Side: Unknown("..value..")"
end

-- Dissect: Side
eurex_t7_edci_fbe_v14_1.side.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.side.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.side.parse(range)
  local display = eurex_t7_edci_fbe_v14_1.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Stop Px

eurex_t7_edci_fbe_v14_1.stop_px = {}

-- Size: Stop Px
eurex_t7_edci_fbe_v14_1.stop_px.size = 8

-- Parse: Stop Px
eurex_t7_edci_fbe_v14_1.stop_px.parse = TvbRange.le_int64

-- Display: Stop Px
eurex_t7_edci_fbe_v14_1.stop_px.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Stop Px: No Value"
  end

  return "Stop Px: "..value
end

-- Translate: Stop Px
eurex_t7_edci_fbe_v14_1.stop_px.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/100000000
end

-- Dissect: Stop Px
eurex_t7_edci_fbe_v14_1.stop_px.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.stop_px.size
  local range = buffer(offset, length)
  local raw = eurex_t7_edci_fbe_v14_1.stop_px.parse(range)
  local value = eurex_t7_edci_fbe_v14_1.stop_px.translate(raw)
  local display = eurex_t7_edci_fbe_v14_1.stop_px.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.stop_px, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Template Id

eurex_t7_edci_fbe_v14_1.template_id = {}

-- Size: Template Id
eurex_t7_edci_fbe_v14_1.template_id.size = 2

-- Parse: Template Id
eurex_t7_edci_fbe_v14_1.template_id.parse = TvbRange.le_uint

-- Display: Template Id
eurex_t7_edci_fbe_v14_1.template_id.display = function(value)
  if value == 0xFFFF then
    return "Template Id: No Value"
  end
  if value == 10902 then
    return "Template Id: Delete Order Broadcast (10902)"
  end
  if value == 10012 then
    return "Template Id: Forced Logout Notification (10012)"
  end
  if value == 10011 then
    return "Template Id: Heartbeat (10011)"
  end
  if value == 10023 then
    return "Template Id: Heartbeat Notification (10023)"
  end
  if value == 10000 then
    return "Template Id: Logon Request (10000)"
  end
  if value == 10001 then
    return "Template Id: Logon Response (10001)"
  end
  if value == 10002 then
    return "Template Id: Logout Request (10002)"
  end
  if value == 10003 then
    return "Template Id: Logout Response (10003)"
  end
  if value == 10901 then
    return "Template Id: Order Exec Report Broadcast (10901)"
  end
  if value == 10037 then
    return "Template Id: Partition List Notification (10037)"
  end
  if value == 10010 then
    return "Template Id: Reject (10010)"
  end
  if value == 10036 then
    return "Template Id: Session List Notification (10036)"
  end
  if value == 10903 then
    return "Template Id: Session Status Broadcast (10903)"
  end

  return "Template Id: Unknown("..value..")"
end

-- Dissect: Template Id
eurex_t7_edci_fbe_v14_1.template_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.template_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.template_id.parse(range)
  local display = eurex_t7_edci_fbe_v14_1.template_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.template_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time In Force

eurex_t7_edci_fbe_v14_1.time_in_force = {}

-- Size: Time In Force
eurex_t7_edci_fbe_v14_1.time_in_force.size = 1

-- Parse: Time In Force
eurex_t7_edci_fbe_v14_1.time_in_force.parse = TvbRange.uint

-- Display: Time In Force
eurex_t7_edci_fbe_v14_1.time_in_force.display = function(value)
  if value == 0 then
    return "Time In Force: Day (0)"
  end
  if value == 1 then
    return "Time In Force: Gtc (1)"
  end
  if value == 3 then
    return "Time In Force: Ioc (3)"
  end
  if value == 4 then
    return "Time In Force: Fok (4)"
  end
  if value == 6 then
    return "Time In Force: Gtd (6)"
  end
  if value == 0xFF then
    return "Time In Force: No Value"
  end

  return "Time In Force: Unknown("..value..")"
end

-- Dissect: Time In Force
eurex_t7_edci_fbe_v14_1.time_in_force.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.time_in_force.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.time_in_force.parse(range)
  local display = eurex_t7_edci_fbe_v14_1.time_in_force.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.time_in_force, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trad Ses Event

eurex_t7_edci_fbe_v14_1.trad_ses_event = {}

-- Size: Trad Ses Event
eurex_t7_edci_fbe_v14_1.trad_ses_event.size = 1

-- Parse: Trad Ses Event
eurex_t7_edci_fbe_v14_1.trad_ses_event.parse = TvbRange.uint

-- Display: Trad Ses Event
eurex_t7_edci_fbe_v14_1.trad_ses_event.display = function(value)
  if value == 103 then
    return "Trad Ses Event: Endof Restatement (103)"
  end
  if value == 104 then
    return "Trad Ses Event: Endof Day Service (104)"
  end
  if value == 107 then
    return "Trad Ses Event: Endof Orderbooksynch (107)"
  end
  if value == 108 then
    return "Trad Ses Event: Startof Orderbooksynch (108)"
  end
  if value == 109 then
    return "Trad Ses Event: Orderbookreset (109)"
  end
  if value == 0xFF then
    return "Trad Ses Event: No Value"
  end

  return "Trad Ses Event: Unknown("..value..")"
end

-- Dissect: Trad Ses Event
eurex_t7_edci_fbe_v14_1.trad_ses_event.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.trad_ses_event.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.trad_ses_event.parse(range)
  local display = eurex_t7_edci_fbe_v14_1.trad_ses_event.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.trad_ses_event, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trad Ses Mode

eurex_t7_edci_fbe_v14_1.trad_ses_mode = {}

-- Size: Trad Ses Mode
eurex_t7_edci_fbe_v14_1.trad_ses_mode.size = 1

-- Parse: Trad Ses Mode
eurex_t7_edci_fbe_v14_1.trad_ses_mode.parse = TvbRange.uint

-- Display: Trad Ses Mode
eurex_t7_edci_fbe_v14_1.trad_ses_mode.display = function(value)
  if value == 1 then
    return "Trad Ses Mode: Testing (1)"
  end
  if value == 2 then
    return "Trad Ses Mode: Simulated (2)"
  end
  if value == 3 then
    return "Trad Ses Mode: Production (3)"
  end
  if value == 4 then
    return "Trad Ses Mode: Acceptance (4)"
  end
  if value == 5 then
    return "Trad Ses Mode: Disaster Recovery (5)"
  end
  if value == 0xFF then
    return "Trad Ses Mode: No Value"
  end

  return "Trad Ses Mode: Unknown("..value..")"
end

-- Dissect: Trad Ses Mode
eurex_t7_edci_fbe_v14_1.trad_ses_mode.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.trad_ses_mode.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.trad_ses_mode.parse(range)
  local display = eurex_t7_edci_fbe_v14_1.trad_ses_mode.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.trad_ses_mode, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Date

eurex_t7_edci_fbe_v14_1.trade_date = {}

-- Size: Trade Date
eurex_t7_edci_fbe_v14_1.trade_date.size = 4

-- Parse: Trade Date
eurex_t7_edci_fbe_v14_1.trade_date.parse = TvbRange.le_uint

-- Display: Trade Date
eurex_t7_edci_fbe_v14_1.trade_date.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Trade Date: No Value"
  end

  return "Trade Date: "..value
end

-- Dissect: Trade Date
eurex_t7_edci_fbe_v14_1.trade_date.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.trade_date.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.trade_date.parse(range)
  local display = eurex_t7_edci_fbe_v14_1.trade_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.trade_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Capacity

eurex_t7_edci_fbe_v14_1.trading_capacity = {}

-- Size: Trading Capacity
eurex_t7_edci_fbe_v14_1.trading_capacity.size = 1

-- Parse: Trading Capacity
eurex_t7_edci_fbe_v14_1.trading_capacity.parse = TvbRange.uint

-- Display: Trading Capacity
eurex_t7_edci_fbe_v14_1.trading_capacity.display = function(value)
  if value == 1 then
    return "Trading Capacity: Customer (1)"
  end
  if value == 5 then
    return "Trading Capacity: Principal (5)"
  end
  if value == 6 then
    return "Trading Capacity: Market Maker (6)"
  end
  if value == 0xFF then
    return "Trading Capacity: No Value"
  end

  return "Trading Capacity: Unknown("..value..")"
end

-- Dissect: Trading Capacity
eurex_t7_edci_fbe_v14_1.trading_capacity.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.trading_capacity.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.trading_capacity.parse(range)
  local display = eurex_t7_edci_fbe_v14_1.trading_capacity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.trading_capacity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Session Sub Id

eurex_t7_edci_fbe_v14_1.trading_session_sub_id = {}

-- Size: Trading Session Sub Id
eurex_t7_edci_fbe_v14_1.trading_session_sub_id.size = 1

-- Parse: Trading Session Sub Id
eurex_t7_edci_fbe_v14_1.trading_session_sub_id.parse = TvbRange.uint

-- Display: Trading Session Sub Id
eurex_t7_edci_fbe_v14_1.trading_session_sub_id.display = function(value)
  if value == 2 then
    return "Trading Session Sub Id: Openingauction (2)"
  end
  if value == 4 then
    return "Trading Session Sub Id: Closingauction (4)"
  end
  if value == 8 then
    return "Trading Session Sub Id: Any Auction (8)"
  end
  if value == 0xFF then
    return "Trading Session Sub Id: No Value"
  end

  return "Trading Session Sub Id: Unknown("..value..")"
end

-- Dissect: Trading Session Sub Id
eurex_t7_edci_fbe_v14_1.trading_session_sub_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.trading_session_sub_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.trading_session_sub_id.parse(range)
  local display = eurex_t7_edci_fbe_v14_1.trading_session_sub_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.trading_session_sub_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Triggered

eurex_t7_edci_fbe_v14_1.triggered = {}

-- Size: Triggered
eurex_t7_edci_fbe_v14_1.triggered.size = 1

-- Parse: Triggered
eurex_t7_edci_fbe_v14_1.triggered.parse = TvbRange.uint

-- Display: Triggered
eurex_t7_edci_fbe_v14_1.triggered.display = function(value)
  if value == 0 then
    return "Triggered: Nottriggered (0)"
  end
  if value == 1 then
    return "Triggered: Triggered Stop (1)"
  end
  if value == 2 then
    return "Triggered: Triggered Oco (2)"
  end
  if value == 0xFF then
    return "Triggered: No Value"
  end

  return "Triggered: Unknown("..value..")"
end

-- Dissect: Triggered
eurex_t7_edci_fbe_v14_1.triggered.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.triggered.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.triggered.parse(range)
  local display = eurex_t7_edci_fbe_v14_1.triggered.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.triggered, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Var Text

eurex_t7_edci_fbe_v14_1.var_text = {}

-- Display: Var Text
eurex_t7_edci_fbe_v14_1.var_text.display = function(value)
  return "Var Text: "..value
end

-- Dissect runtime sized field: Var Text
eurex_t7_edci_fbe_v14_1.var_text.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = eurex_t7_edci_fbe_v14_1.var_text.display(value, packet, parent, size)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.var_text, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Var Text Len

eurex_t7_edci_fbe_v14_1.var_text_len = {}

-- Size: Var Text Len
eurex_t7_edci_fbe_v14_1.var_text_len.size = 2

-- Parse: Var Text Len
eurex_t7_edci_fbe_v14_1.var_text_len.parse = TvbRange.le_uint

-- Display: Var Text Len
eurex_t7_edci_fbe_v14_1.var_text_len.display = function(value)
  -- Check if field has value
  if value == 0xFFFF then
    return "Var Text Len: No Value"
  end

  return "Var Text Len: "..value
end

-- Dissect: Var Text Len
eurex_t7_edci_fbe_v14_1.var_text_len.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_edci_fbe_v14_1.var_text_len.size
  local range = buffer(offset, length)
  local value = eurex_t7_edci_fbe_v14_1.var_text_len.parse(range)
  local display = eurex_t7_edci_fbe_v14_1.var_text_len.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.var_text_len, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Eurex T7 Edci Fbe 14.1
-----------------------------------------------------------------------

-- ***********************************************************************
-- Rbc Header Comp

eurex_t7_edci_fbe_v14_1.rbc_header_comp = {}

-- Size: Rbc Header Comp
eurex_t7_edci_fbe_v14_1.rbc_header_comp.size =
  eurex_t7_edci_fbe_v14_1.sending_time.size + 
  eurex_t7_edci_fbe_v14_1.party_id_executing_unit.size + 
  eurex_t7_edci_fbe_v14_1.partition_id.size + 
  eurex_t7_edci_fbe_v14_1.appl_id.size + 
  eurex_t7_edci_fbe_v14_1.last_fragment.size

-- Display: Rbc Header Comp
eurex_t7_edci_fbe_v14_1.rbc_header_comp.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Rbc Header Comp
eurex_t7_edci_fbe_v14_1.rbc_header_comp.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sending Time: UTCTimestamp
  index, sending_time = eurex_t7_edci_fbe_v14_1.sending_time.dissect(buffer, index, packet, parent)

  -- Party Id Executing Unit: int
  index, party_id_executing_unit = eurex_t7_edci_fbe_v14_1.party_id_executing_unit.dissect(buffer, index, packet, parent)

  -- Partition Id: int
  index, partition_id = eurex_t7_edci_fbe_v14_1.partition_id.dissect(buffer, index, packet, parent)

  -- Appl Id: int
  index, appl_id = eurex_t7_edci_fbe_v14_1.appl_id.dissect(buffer, index, packet, parent)

  -- Last Fragment: int
  index, last_fragment = eurex_t7_edci_fbe_v14_1.last_fragment.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Rbc Header Comp
eurex_t7_edci_fbe_v14_1.rbc_header_comp.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.rbc_header_comp, buffer(offset, 0))
    local index = eurex_t7_edci_fbe_v14_1.rbc_header_comp.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eurex_t7_edci_fbe_v14_1.rbc_header_comp.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eurex_t7_edci_fbe_v14_1.rbc_header_comp.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Session Status Broadcast

eurex_t7_edci_fbe_v14_1.session_status_broadcast = {}

-- Read runtime size of: Session Status Broadcast
eurex_t7_edci_fbe_v14_1.session_status_broadcast.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Session Status Broadcast
eurex_t7_edci_fbe_v14_1.session_status_broadcast.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Session Status Broadcast
eurex_t7_edci_fbe_v14_1.session_status_broadcast.fields = function(buffer, offset, packet, parent, size_of_session_status_broadcast)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_edci_fbe_v14_1.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_edci_fbe_v14_1.pad2.size
  end

  -- Rbc Header Comp: Struct of 5 fields
  index, rbc_header_comp = eurex_t7_edci_fbe_v14_1.rbc_header_comp.dissect(buffer, index, packet, parent)

  -- Trade Date: LocalMktDate
  index, trade_date = eurex_t7_edci_fbe_v14_1.trade_date.dissect(buffer, index, packet, parent)

  -- Market Segment Id: int
  index, market_segment_id = eurex_t7_edci_fbe_v14_1.market_segment_id.dissect(buffer, index, packet, parent)

  -- Trad Ses Event: int
  index, trad_ses_event = eurex_t7_edci_fbe_v14_1.trad_ses_event.dissect(buffer, index, packet, parent)

  -- Pad7: String
  if show.padding then
    index, pad7 = eurex_t7_edci_fbe_v14_1.pad7.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_edci_fbe_v14_1.pad7.size
  end

  return index
end

-- Dissect: Session Status Broadcast
eurex_t7_edci_fbe_v14_1.session_status_broadcast.dissect = function(buffer, offset, packet, parent, size_of_session_status_broadcast)
  local size_of_session_status_broadcast = eurex_t7_edci_fbe_v14_1.session_status_broadcast.size(buffer, offset)
  local index = offset + size_of_session_status_broadcast

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.session_status_broadcast, buffer(offset, 0))
    local current = eurex_t7_edci_fbe_v14_1.session_status_broadcast.fields(buffer, offset, packet, parent, size_of_session_status_broadcast)
    tree.set_len(parent, size_of_session_status_broadcast)
    local display = eurex_t7_edci_fbe_v14_1.session_status_broadcast.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_edci_fbe_v14_1.session_status_broadcast.fields(buffer, offset, packet, parent, size_of_session_status_broadcast)

    return index
  end
end

-- ***********************************************************************
-- Sessions Grp Comp

eurex_t7_edci_fbe_v14_1.sessions_grp_comp = {}

-- Size: Sessions Grp Comp
eurex_t7_edci_fbe_v14_1.sessions_grp_comp.size =
  eurex_t7_edci_fbe_v14_1.party_id_session_id.size + 
  eurex_t7_edci_fbe_v14_1.party_id_executing_unit.size + 
  eurex_t7_edci_fbe_v14_1.party_id_sponsored_access_unit.size + 
  eurex_t7_edci_fbe_v14_1.session_mode.size + 
  eurex_t7_edci_fbe_v14_1.party_executing_firm.size + 
  eurex_t7_edci_fbe_v14_1.party_sponsored_access_unit.size

-- Display: Sessions Grp Comp
eurex_t7_edci_fbe_v14_1.sessions_grp_comp.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sessions Grp Comp
eurex_t7_edci_fbe_v14_1.sessions_grp_comp.fields = function(buffer, offset, packet, parent, sessions_grp_comp_index)
  local index = offset

  -- Implicit Sessions Grp Comp Index
  if sessions_grp_comp_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.sessions_grp_comp_index, sessions_grp_comp_index)
    tree.set_generated(iteration)
  end

  -- Party Id Session Id: int
  index, party_id_session_id = eurex_t7_edci_fbe_v14_1.party_id_session_id.dissect(buffer, index, packet, parent)

  -- Party Id Executing Unit: int
  index, party_id_executing_unit = eurex_t7_edci_fbe_v14_1.party_id_executing_unit.dissect(buffer, index, packet, parent)

  -- Party Id Sponsored Access Unit: int
  index, party_id_sponsored_access_unit = eurex_t7_edci_fbe_v14_1.party_id_sponsored_access_unit.dissect(buffer, index, packet, parent)

  -- Session Mode: int
  index, session_mode = eurex_t7_edci_fbe_v14_1.session_mode.dissect(buffer, index, packet, parent)

  -- Party Executing Firm: AlphaNumeric
  index, party_executing_firm = eurex_t7_edci_fbe_v14_1.party_executing_firm.dissect(buffer, index, packet, parent)

  -- Party Sponsored Access Unit: String
  index, party_sponsored_access_unit = eurex_t7_edci_fbe_v14_1.party_sponsored_access_unit.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sessions Grp Comp
eurex_t7_edci_fbe_v14_1.sessions_grp_comp.dissect = function(buffer, offset, packet, parent, sessions_grp_comp_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.sessions_grp_comp, buffer(offset, 0))
    local index = eurex_t7_edci_fbe_v14_1.sessions_grp_comp.fields(buffer, offset, packet, parent, sessions_grp_comp_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eurex_t7_edci_fbe_v14_1.sessions_grp_comp.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eurex_t7_edci_fbe_v14_1.sessions_grp_comp.fields(buffer, offset, packet, parent, sessions_grp_comp_index)
  end
end

-- ***********************************************************************
-- Notif Header Comp

eurex_t7_edci_fbe_v14_1.notif_header_comp = {}

-- Size: Notif Header Comp
eurex_t7_edci_fbe_v14_1.notif_header_comp.size =
  eurex_t7_edci_fbe_v14_1.sending_time.size

-- Display: Notif Header Comp
eurex_t7_edci_fbe_v14_1.notif_header_comp.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Notif Header Comp
eurex_t7_edci_fbe_v14_1.notif_header_comp.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sending Time: UTCTimestamp
  index, sending_time = eurex_t7_edci_fbe_v14_1.sending_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Notif Header Comp
eurex_t7_edci_fbe_v14_1.notif_header_comp.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.notif_header_comp, buffer(offset, 0))
    local index = eurex_t7_edci_fbe_v14_1.notif_header_comp.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eurex_t7_edci_fbe_v14_1.notif_header_comp.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eurex_t7_edci_fbe_v14_1.notif_header_comp.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Session List Notification

eurex_t7_edci_fbe_v14_1.session_list_notification = {}

-- Read runtime size of: Session List Notification
eurex_t7_edci_fbe_v14_1.session_list_notification.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Session List Notification
eurex_t7_edci_fbe_v14_1.session_list_notification.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Session List Notification
eurex_t7_edci_fbe_v14_1.session_list_notification.fields = function(buffer, offset, packet, parent, size_of_session_list_notification)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_edci_fbe_v14_1.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_edci_fbe_v14_1.pad2.size
  end

  -- Notif Header Comp: Struct of 1 fields
  index, notif_header_comp = eurex_t7_edci_fbe_v14_1.notif_header_comp.dissect(buffer, index, packet, parent)

  -- No Sessions: Counter
  index, no_sessions = eurex_t7_edci_fbe_v14_1.no_sessions.dissect(buffer, index, packet, parent)

  -- Pad6: String
  if show.padding then
    index, pad6 = eurex_t7_edci_fbe_v14_1.pad6.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_edci_fbe_v14_1.pad6.size
  end

  -- Repeating: Sessions Grp Comp
  for sessions_grp_comp_index = 1, no_sessions do
    index, sessions_grp_comp = eurex_t7_edci_fbe_v14_1.sessions_grp_comp.dissect(buffer, index, packet, parent, sessions_grp_comp_index)
  end

  return index
end

-- Dissect: Session List Notification
eurex_t7_edci_fbe_v14_1.session_list_notification.dissect = function(buffer, offset, packet, parent, size_of_session_list_notification)
  local size_of_session_list_notification = eurex_t7_edci_fbe_v14_1.session_list_notification.size(buffer, offset)
  local index = offset + size_of_session_list_notification

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.session_list_notification, buffer(offset, 0))
    local current = eurex_t7_edci_fbe_v14_1.session_list_notification.fields(buffer, offset, packet, parent, size_of_session_list_notification)
    tree.set_len(parent, size_of_session_list_notification)
    local display = eurex_t7_edci_fbe_v14_1.session_list_notification.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_edci_fbe_v14_1.session_list_notification.fields(buffer, offset, packet, parent, size_of_session_list_notification)

    return index
  end
end

-- ***********************************************************************
-- Response Header Comp

eurex_t7_edci_fbe_v14_1.response_header_comp = {}

-- Size: Response Header Comp
eurex_t7_edci_fbe_v14_1.response_header_comp.size =
  eurex_t7_edci_fbe_v14_1.request_time.size + 
  eurex_t7_edci_fbe_v14_1.sending_time.size + 
  eurex_t7_edci_fbe_v14_1.msg_seq_num.size + 
  eurex_t7_edci_fbe_v14_1.last_fragment.size + 
  eurex_t7_edci_fbe_v14_1.pad3.size

-- Display: Response Header Comp
eurex_t7_edci_fbe_v14_1.response_header_comp.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Response Header Comp
eurex_t7_edci_fbe_v14_1.response_header_comp.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Request Time: UTCTimestamp
  index, request_time = eurex_t7_edci_fbe_v14_1.request_time.dissect(buffer, index, packet, parent)

  -- Sending Time: UTCTimestamp
  index, sending_time = eurex_t7_edci_fbe_v14_1.sending_time.dissect(buffer, index, packet, parent)

  -- Msg Seq Num: int
  index, msg_seq_num = eurex_t7_edci_fbe_v14_1.msg_seq_num.dissect(buffer, index, packet, parent)

  -- Last Fragment: int
  index, last_fragment = eurex_t7_edci_fbe_v14_1.last_fragment.dissect(buffer, index, packet, parent)

  -- Pad3: String
  if show.padding then
    index, pad3 = eurex_t7_edci_fbe_v14_1.pad3.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_edci_fbe_v14_1.pad3.size
  end

  return index
end

-- Dissect: Response Header Comp
eurex_t7_edci_fbe_v14_1.response_header_comp.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.response_header_comp, buffer(offset, 0))
    local index = eurex_t7_edci_fbe_v14_1.response_header_comp.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eurex_t7_edci_fbe_v14_1.response_header_comp.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eurex_t7_edci_fbe_v14_1.response_header_comp.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Reject

eurex_t7_edci_fbe_v14_1.reject = {}

-- Read runtime size of: Reject
eurex_t7_edci_fbe_v14_1.reject.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Reject
eurex_t7_edci_fbe_v14_1.reject.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reject
eurex_t7_edci_fbe_v14_1.reject.fields = function(buffer, offset, packet, parent, size_of_reject)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_edci_fbe_v14_1.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_edci_fbe_v14_1.pad2.size
  end

  -- Response Header Comp: Struct of 5 fields
  index, response_header_comp = eurex_t7_edci_fbe_v14_1.response_header_comp.dissect(buffer, index, packet, parent)

  -- Session Reject Reason: int
  index, session_reject_reason = eurex_t7_edci_fbe_v14_1.session_reject_reason.dissect(buffer, index, packet, parent)

  -- Var Text Len: Counter
  index, var_text_len = eurex_t7_edci_fbe_v14_1.var_text_len.dissect(buffer, index, packet, parent)

  -- Session Status: int
  index, session_status = eurex_t7_edci_fbe_v14_1.session_status.dissect(buffer, index, packet, parent)

  -- Runtime Size Of: Var Text
  index, var_text = eurex_t7_edci_fbe_v14_1.var_text.dissect(buffer, index, packet, parent, var_text_len)

  -- Runtime optional field: Alignment Padding
  local alignment_padding = nil

  local alignment_padding_exists = (index % 8 ~= 0)

  if alignment_padding_exists then

    -- Runtime Size Of: Alignment Padding
    local size_of_alignment_padding = ((8 - index % 8) % 8)

    -- Alignment Padding: 0 Byte
    index, alignment_padding = eurex_t7_edci_fbe_v14_1.alignment_padding.dissect(buffer, index, packet, parent, size_of_alignment_padding)
  end

  return index
end

-- Dissect: Reject
eurex_t7_edci_fbe_v14_1.reject.dissect = function(buffer, offset, packet, parent, size_of_reject)
  local size_of_reject = eurex_t7_edci_fbe_v14_1.reject.size(buffer, offset)
  local index = offset + size_of_reject

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.reject, buffer(offset, 0))
    local current = eurex_t7_edci_fbe_v14_1.reject.fields(buffer, offset, packet, parent, size_of_reject)
    tree.set_len(parent, size_of_reject)
    local display = eurex_t7_edci_fbe_v14_1.reject.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_edci_fbe_v14_1.reject.fields(buffer, offset, packet, parent, size_of_reject)

    return index
  end
end

-- ***********************************************************************
-- Partition Grp Comp

eurex_t7_edci_fbe_v14_1.partition_grp_comp = {}

-- Size: Partition Grp Comp
eurex_t7_edci_fbe_v14_1.partition_grp_comp.size =
  eurex_t7_edci_fbe_v14_1.partition_id.size + 
  eurex_t7_edci_fbe_v14_1.pad6.size

-- Display: Partition Grp Comp
eurex_t7_edci_fbe_v14_1.partition_grp_comp.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Partition Grp Comp
eurex_t7_edci_fbe_v14_1.partition_grp_comp.fields = function(buffer, offset, packet, parent, partition_grp_comp_index)
  local index = offset

  -- Implicit Partition Grp Comp Index
  if partition_grp_comp_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.partition_grp_comp_index, partition_grp_comp_index)
    tree.set_generated(iteration)
  end

  -- Partition Id: int
  index, partition_id = eurex_t7_edci_fbe_v14_1.partition_id.dissect(buffer, index, packet, parent)

  -- Pad6: String
  if show.padding then
    index, pad6 = eurex_t7_edci_fbe_v14_1.pad6.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_edci_fbe_v14_1.pad6.size
  end

  return index
end

-- Dissect: Partition Grp Comp
eurex_t7_edci_fbe_v14_1.partition_grp_comp.dissect = function(buffer, offset, packet, parent, partition_grp_comp_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.partition_grp_comp, buffer(offset, 0))
    local index = eurex_t7_edci_fbe_v14_1.partition_grp_comp.fields(buffer, offset, packet, parent, partition_grp_comp_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eurex_t7_edci_fbe_v14_1.partition_grp_comp.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eurex_t7_edci_fbe_v14_1.partition_grp_comp.fields(buffer, offset, packet, parent, partition_grp_comp_index)
  end
end

-- ***********************************************************************
-- Partition List Notification

eurex_t7_edci_fbe_v14_1.partition_list_notification = {}

-- Read runtime size of: Partition List Notification
eurex_t7_edci_fbe_v14_1.partition_list_notification.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Partition List Notification
eurex_t7_edci_fbe_v14_1.partition_list_notification.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Partition List Notification
eurex_t7_edci_fbe_v14_1.partition_list_notification.fields = function(buffer, offset, packet, parent, size_of_partition_list_notification)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_edci_fbe_v14_1.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_edci_fbe_v14_1.pad2.size
  end

  -- Notif Header Comp: Struct of 1 fields
  index, notif_header_comp = eurex_t7_edci_fbe_v14_1.notif_header_comp.dissect(buffer, index, packet, parent)

  -- No Partitions: Counter
  index, no_partitions = eurex_t7_edci_fbe_v14_1.no_partitions.dissect(buffer, index, packet, parent)

  -- Pad7: String
  if show.padding then
    index, pad7 = eurex_t7_edci_fbe_v14_1.pad7.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_edci_fbe_v14_1.pad7.size
  end

  -- Repeating: Partition Grp Comp
  for partition_grp_comp_index = 1, no_partitions do
    index, partition_grp_comp = eurex_t7_edci_fbe_v14_1.partition_grp_comp.dissect(buffer, index, packet, parent, partition_grp_comp_index)
  end

  return index
end

-- Dissect: Partition List Notification
eurex_t7_edci_fbe_v14_1.partition_list_notification.dissect = function(buffer, offset, packet, parent, size_of_partition_list_notification)
  local size_of_partition_list_notification = eurex_t7_edci_fbe_v14_1.partition_list_notification.size(buffer, offset)
  local index = offset + size_of_partition_list_notification

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.partition_list_notification, buffer(offset, 0))
    local current = eurex_t7_edci_fbe_v14_1.partition_list_notification.fields(buffer, offset, packet, parent, size_of_partition_list_notification)
    tree.set_len(parent, size_of_partition_list_notification)
    local display = eurex_t7_edci_fbe_v14_1.partition_list_notification.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_edci_fbe_v14_1.partition_list_notification.fields(buffer, offset, packet, parent, size_of_partition_list_notification)

    return index
  end
end

-- ***********************************************************************
-- Fills Grp Comp

eurex_t7_edci_fbe_v14_1.fills_grp_comp = {}

-- Size: Fills Grp Comp
eurex_t7_edci_fbe_v14_1.fills_grp_comp.size =
  eurex_t7_edci_fbe_v14_1.fill_px.size + 
  eurex_t7_edci_fbe_v14_1.fill_qty.size + 
  eurex_t7_edci_fbe_v14_1.fill_match_id.size + 
  eurex_t7_edci_fbe_v14_1.fill_exec_id.size

-- Display: Fills Grp Comp
eurex_t7_edci_fbe_v14_1.fills_grp_comp.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Fills Grp Comp
eurex_t7_edci_fbe_v14_1.fills_grp_comp.fields = function(buffer, offset, packet, parent, fills_grp_comp_index)
  local index = offset

  -- Implicit Fills Grp Comp Index
  if fills_grp_comp_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.fills_grp_comp_index, fills_grp_comp_index)
    tree.set_generated(iteration)
  end

  -- Fill Px: PriceType
  index, fill_px = eurex_t7_edci_fbe_v14_1.fill_px.dissect(buffer, index, packet, parent)

  -- Fill Qty: Qty
  index, fill_qty = eurex_t7_edci_fbe_v14_1.fill_qty.dissect(buffer, index, packet, parent)

  -- Fill Match Id: int
  index, fill_match_id = eurex_t7_edci_fbe_v14_1.fill_match_id.dissect(buffer, index, packet, parent)

  -- Fill Exec Id: int
  index, fill_exec_id = eurex_t7_edci_fbe_v14_1.fill_exec_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Fills Grp Comp
eurex_t7_edci_fbe_v14_1.fills_grp_comp.dissect = function(buffer, offset, packet, parent, fills_grp_comp_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.fills_grp_comp, buffer(offset, 0))
    local index = eurex_t7_edci_fbe_v14_1.fills_grp_comp.fields(buffer, offset, packet, parent, fills_grp_comp_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eurex_t7_edci_fbe_v14_1.fills_grp_comp.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eurex_t7_edci_fbe_v14_1.fills_grp_comp.fields(buffer, offset, packet, parent, fills_grp_comp_index)
  end
end

-- ***********************************************************************
-- Order Exec Report Broadcast

eurex_t7_edci_fbe_v14_1.order_exec_report_broadcast = {}

-- Read runtime size of: Order Exec Report Broadcast
eurex_t7_edci_fbe_v14_1.order_exec_report_broadcast.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Order Exec Report Broadcast
eurex_t7_edci_fbe_v14_1.order_exec_report_broadcast.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Exec Report Broadcast
eurex_t7_edci_fbe_v14_1.order_exec_report_broadcast.fields = function(buffer, offset, packet, parent, size_of_order_exec_report_broadcast)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_edci_fbe_v14_1.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_edci_fbe_v14_1.pad2.size
  end

  -- Rbc Header Comp: Struct of 5 fields
  index, rbc_header_comp = eurex_t7_edci_fbe_v14_1.rbc_header_comp.dissect(buffer, index, packet, parent)

  -- Order Id: int
  index, order_id = eurex_t7_edci_fbe_v14_1.order_id.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: int
  index, cl_ord_id = eurex_t7_edci_fbe_v14_1.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: int
  index, orig_cl_ord_id = eurex_t7_edci_fbe_v14_1.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Security Id: int
  index, security_id = eurex_t7_edci_fbe_v14_1.security_id.dissect(buffer, index, packet, parent)

  -- Exec Id: UTCTimestamp
  index, exec_id = eurex_t7_edci_fbe_v14_1.exec_id.dissect(buffer, index, packet, parent)

  -- Price: PriceType
  index, price = eurex_t7_edci_fbe_v14_1.price.dissect(buffer, index, packet, parent)

  -- Stop Px: PriceType
  index, stop_px = eurex_t7_edci_fbe_v14_1.stop_px.dissect(buffer, index, packet, parent)

  -- Leaves Qty: Qty
  index, leaves_qty = eurex_t7_edci_fbe_v14_1.leaves_qty.dissect(buffer, index, packet, parent)

  -- Cum Qty: Qty
  index, cum_qty = eurex_t7_edci_fbe_v14_1.cum_qty.dissect(buffer, index, packet, parent)

  -- Cxl Qty: Qty
  index, cxl_qty = eurex_t7_edci_fbe_v14_1.cxl_qty.dissect(buffer, index, packet, parent)

  -- Order Qty: Qty
  index, order_qty = eurex_t7_edci_fbe_v14_1.order_qty.dissect(buffer, index, packet, parent)

  -- Party Id Client Id: int
  index, party_id_client_id = eurex_t7_edci_fbe_v14_1.party_id_client_id.dissect(buffer, index, packet, parent)

  -- Party Id Investment Decision Maker: int
  index, party_id_investment_decision_maker = eurex_t7_edci_fbe_v14_1.party_id_investment_decision_maker.dissect(buffer, index, packet, parent)

  -- Executing Trader: int
  index, executing_trader = eurex_t7_edci_fbe_v14_1.executing_trader.dissect(buffer, index, packet, parent)

  -- Market Segment Id: int
  index, market_segment_id = eurex_t7_edci_fbe_v14_1.market_segment_id.dissect(buffer, index, packet, parent)

  -- Match Inst Cross Id: int
  index, match_inst_cross_id = eurex_t7_edci_fbe_v14_1.match_inst_cross_id.dissect(buffer, index, packet, parent)

  -- Expire Date: LocalMktDate
  index, expire_date = eurex_t7_edci_fbe_v14_1.expire_date.dissect(buffer, index, packet, parent)

  -- Party Id Session Id: int
  index, party_id_session_id = eurex_t7_edci_fbe_v14_1.party_id_session_id.dissect(buffer, index, packet, parent)

  -- Party Id Executing Trader: int
  index, party_id_executing_trader = eurex_t7_edci_fbe_v14_1.party_id_executing_trader.dissect(buffer, index, packet, parent)

  -- Product Complex: int
  index, product_complex = eurex_t7_edci_fbe_v14_1.product_complex.dissect(buffer, index, packet, parent)

  -- Ord Status: char
  index, ord_status = eurex_t7_edci_fbe_v14_1.ord_status.dissect(buffer, index, packet, parent)

  -- Exec Type: char
  index, exec_type = eurex_t7_edci_fbe_v14_1.exec_type.dissect(buffer, index, packet, parent)

  -- Side: int
  index, side = eurex_t7_edci_fbe_v14_1.side.dissect(buffer, index, packet, parent)

  -- Ord Type: int
  index, ord_type = eurex_t7_edci_fbe_v14_1.ord_type.dissect(buffer, index, packet, parent)

  -- Match Type: int
  index, match_type = eurex_t7_edci_fbe_v14_1.match_type.dissect(buffer, index, packet, parent)

  -- Trading Capacity: int
  index, trading_capacity = eurex_t7_edci_fbe_v14_1.trading_capacity.dissect(buffer, index, packet, parent)

  -- Time In Force: int
  index, time_in_force = eurex_t7_edci_fbe_v14_1.time_in_force.dissect(buffer, index, packet, parent)

  -- Exec Inst: int
  index, exec_inst = eurex_t7_edci_fbe_v14_1.exec_inst.dissect(buffer, index, packet, parent)

  -- Triggered: int
  index, triggered = eurex_t7_edci_fbe_v14_1.triggered.dissect(buffer, index, packet, parent)

  -- Trading Session Sub Id: int
  index, trading_session_sub_id = eurex_t7_edci_fbe_v14_1.trading_session_sub_id.dissect(buffer, index, packet, parent)

  -- Appl Seq Indicator: int
  index, appl_seq_indicator = eurex_t7_edci_fbe_v14_1.appl_seq_indicator.dissect(buffer, index, packet, parent)

  -- Self Match Prevention Instruction: int
  index, self_match_prevention_instruction = eurex_t7_edci_fbe_v14_1.self_match_prevention_instruction.dissect(buffer, index, packet, parent)

  -- Cross Match Instruction: int
  index, cross_match_instruction = eurex_t7_edci_fbe_v14_1.cross_match_instruction.dissect(buffer, index, packet, parent)

  -- Party Id Investment Decision Maker Qualifier: int
  index, party_id_investment_decision_maker_qualifier = eurex_t7_edci_fbe_v14_1.party_id_investment_decision_maker_qualifier.dissect(buffer, index, packet, parent)

  -- Executing Trader Qualifier: int
  index, executing_trader_qualifier = eurex_t7_edci_fbe_v14_1.executing_trader_qualifier.dissect(buffer, index, packet, parent)

  -- No Fills: Counter
  index, no_fills = eurex_t7_edci_fbe_v14_1.no_fills.dissect(buffer, index, packet, parent)

  -- Crossed Indicator: int
  index, crossed_indicator = eurex_t7_edci_fbe_v14_1.crossed_indicator.dissect(buffer, index, packet, parent)

  -- Cust Order Handling Inst: Freetext
  index, cust_order_handling_inst = eurex_t7_edci_fbe_v14_1.cust_order_handling_inst.dissect(buffer, index, packet, parent)

  -- Order Origination: int
  index, order_origination = eurex_t7_edci_fbe_v14_1.order_origination.dissect(buffer, index, packet, parent)

  -- Free Text 1: Freetext
  index, free_text_1 = eurex_t7_edci_fbe_v14_1.free_text_1.dissect(buffer, index, packet, parent)

  -- Free Text 2: Freetext
  index, free_text_2 = eurex_t7_edci_fbe_v14_1.free_text_2.dissect(buffer, index, packet, parent)

  -- Free Text 3: Freetext
  index, free_text_3 = eurex_t7_edci_fbe_v14_1.free_text_3.dissect(buffer, index, packet, parent)

  -- Fix Cl Ord Id: String
  index, fix_cl_ord_id = eurex_t7_edci_fbe_v14_1.fix_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Fix Orig Cl Ord Id: String
  index, fix_orig_cl_ord_id = eurex_t7_edci_fbe_v14_1.fix_orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Party End Client Identification: String
  index, party_end_client_identification = eurex_t7_edci_fbe_v14_1.party_end_client_identification.dissect(buffer, index, packet, parent)

  -- Repeating: Fills Grp Comp
  for fills_grp_comp_index = 1, no_fills do
    index, fills_grp_comp = eurex_t7_edci_fbe_v14_1.fills_grp_comp.dissect(buffer, index, packet, parent, fills_grp_comp_index)
  end

  return index
end

-- Dissect: Order Exec Report Broadcast
eurex_t7_edci_fbe_v14_1.order_exec_report_broadcast.dissect = function(buffer, offset, packet, parent, size_of_order_exec_report_broadcast)
  local size_of_order_exec_report_broadcast = eurex_t7_edci_fbe_v14_1.order_exec_report_broadcast.size(buffer, offset)
  local index = offset + size_of_order_exec_report_broadcast

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.order_exec_report_broadcast, buffer(offset, 0))
    local current = eurex_t7_edci_fbe_v14_1.order_exec_report_broadcast.fields(buffer, offset, packet, parent, size_of_order_exec_report_broadcast)
    tree.set_len(parent, size_of_order_exec_report_broadcast)
    local display = eurex_t7_edci_fbe_v14_1.order_exec_report_broadcast.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_edci_fbe_v14_1.order_exec_report_broadcast.fields(buffer, offset, packet, parent, size_of_order_exec_report_broadcast)

    return index
  end
end

-- ***********************************************************************
-- Logout Response

eurex_t7_edci_fbe_v14_1.logout_response = {}

-- Read runtime size of: Logout Response
eurex_t7_edci_fbe_v14_1.logout_response.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Logout Response
eurex_t7_edci_fbe_v14_1.logout_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logout Response
eurex_t7_edci_fbe_v14_1.logout_response.fields = function(buffer, offset, packet, parent, size_of_logout_response)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_edci_fbe_v14_1.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_edci_fbe_v14_1.pad2.size
  end

  -- Response Header Comp: Struct of 5 fields
  index, response_header_comp = eurex_t7_edci_fbe_v14_1.response_header_comp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Logout Response
eurex_t7_edci_fbe_v14_1.logout_response.dissect = function(buffer, offset, packet, parent, size_of_logout_response)
  local size_of_logout_response = eurex_t7_edci_fbe_v14_1.logout_response.size(buffer, offset)
  local index = offset + size_of_logout_response

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.logout_response, buffer(offset, 0))
    local current = eurex_t7_edci_fbe_v14_1.logout_response.fields(buffer, offset, packet, parent, size_of_logout_response)
    tree.set_len(parent, size_of_logout_response)
    local display = eurex_t7_edci_fbe_v14_1.logout_response.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_edci_fbe_v14_1.logout_response.fields(buffer, offset, packet, parent, size_of_logout_response)

    return index
  end
end

-- ***********************************************************************
-- Logon Response

eurex_t7_edci_fbe_v14_1.logon_response = {}

-- Read runtime size of: Logon Response
eurex_t7_edci_fbe_v14_1.logon_response.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Logon Response
eurex_t7_edci_fbe_v14_1.logon_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logon Response
eurex_t7_edci_fbe_v14_1.logon_response.fields = function(buffer, offset, packet, parent, size_of_logon_response)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_edci_fbe_v14_1.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_edci_fbe_v14_1.pad2.size
  end

  -- Response Header Comp: Struct of 5 fields
  index, response_header_comp = eurex_t7_edci_fbe_v14_1.response_header_comp.dissect(buffer, index, packet, parent)

  -- Heart Bt Int: int
  index, heart_bt_int = eurex_t7_edci_fbe_v14_1.heart_bt_int.dissect(buffer, index, packet, parent)

  -- Session Instance Id: int
  index, session_instance_id = eurex_t7_edci_fbe_v14_1.session_instance_id.dissect(buffer, index, packet, parent)

  -- Market Id: int
  index, market_id = eurex_t7_edci_fbe_v14_1.market_id.dissect(buffer, index, packet, parent)

  -- Trad Ses Mode: int
  index, trad_ses_mode = eurex_t7_edci_fbe_v14_1.trad_ses_mode.dissect(buffer, index, packet, parent)

  -- Default Cstm Appl Ver Id: Freetext
  index, default_cstm_appl_ver_id = eurex_t7_edci_fbe_v14_1.default_cstm_appl_ver_id.dissect(buffer, index, packet, parent)

  -- Default Cstm Appl Ver Sub Id: Freetext
  index, default_cstm_appl_ver_sub_id = eurex_t7_edci_fbe_v14_1.default_cstm_appl_ver_sub_id.dissect(buffer, index, packet, parent)

  -- Pad2v2: String
  if show.padding then
    index, pad2v2 = eurex_t7_edci_fbe_v14_1.pad2v2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_edci_fbe_v14_1.pad2v2.size
  end

  return index
end

-- Dissect: Logon Response
eurex_t7_edci_fbe_v14_1.logon_response.dissect = function(buffer, offset, packet, parent, size_of_logon_response)
  local size_of_logon_response = eurex_t7_edci_fbe_v14_1.logon_response.size(buffer, offset)
  local index = offset + size_of_logon_response

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.logon_response, buffer(offset, 0))
    local current = eurex_t7_edci_fbe_v14_1.logon_response.fields(buffer, offset, packet, parent, size_of_logon_response)
    tree.set_len(parent, size_of_logon_response)
    local display = eurex_t7_edci_fbe_v14_1.logon_response.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_edci_fbe_v14_1.logon_response.fields(buffer, offset, packet, parent, size_of_logon_response)

    return index
  end
end

-- ***********************************************************************
-- Heartbeat Notification

eurex_t7_edci_fbe_v14_1.heartbeat_notification = {}

-- Read runtime size of: Heartbeat Notification
eurex_t7_edci_fbe_v14_1.heartbeat_notification.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Heartbeat Notification
eurex_t7_edci_fbe_v14_1.heartbeat_notification.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Heartbeat Notification
eurex_t7_edci_fbe_v14_1.heartbeat_notification.fields = function(buffer, offset, packet, parent, size_of_heartbeat_notification)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_edci_fbe_v14_1.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_edci_fbe_v14_1.pad2.size
  end

  -- Notif Header Comp: Struct of 1 fields
  index, notif_header_comp = eurex_t7_edci_fbe_v14_1.notif_header_comp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Heartbeat Notification
eurex_t7_edci_fbe_v14_1.heartbeat_notification.dissect = function(buffer, offset, packet, parent, size_of_heartbeat_notification)
  local size_of_heartbeat_notification = eurex_t7_edci_fbe_v14_1.heartbeat_notification.size(buffer, offset)
  local index = offset + size_of_heartbeat_notification

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.heartbeat_notification, buffer(offset, 0))
    local current = eurex_t7_edci_fbe_v14_1.heartbeat_notification.fields(buffer, offset, packet, parent, size_of_heartbeat_notification)
    tree.set_len(parent, size_of_heartbeat_notification)
    local display = eurex_t7_edci_fbe_v14_1.heartbeat_notification.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_edci_fbe_v14_1.heartbeat_notification.fields(buffer, offset, packet, parent, size_of_heartbeat_notification)

    return index
  end
end

-- ***********************************************************************
-- Forced Logout Notification

eurex_t7_edci_fbe_v14_1.forced_logout_notification = {}

-- Read runtime size of: Forced Logout Notification
eurex_t7_edci_fbe_v14_1.forced_logout_notification.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Forced Logout Notification
eurex_t7_edci_fbe_v14_1.forced_logout_notification.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Forced Logout Notification
eurex_t7_edci_fbe_v14_1.forced_logout_notification.fields = function(buffer, offset, packet, parent, size_of_forced_logout_notification)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_edci_fbe_v14_1.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_edci_fbe_v14_1.pad2.size
  end

  -- Notif Header Comp: Struct of 1 fields
  index, notif_header_comp = eurex_t7_edci_fbe_v14_1.notif_header_comp.dissect(buffer, index, packet, parent)

  -- Var Text Len: Counter
  index, var_text_len = eurex_t7_edci_fbe_v14_1.var_text_len.dissect(buffer, index, packet, parent)

  -- Runtime Size Of: Var Text
  index, var_text = eurex_t7_edci_fbe_v14_1.var_text.dissect(buffer, index, packet, parent, var_text_len)

  -- Runtime optional field: Alignment Padding
  local alignment_padding = nil

  local alignment_padding_exists = (index % 8 ~= 0)

  if alignment_padding_exists then

    -- Runtime Size Of: Alignment Padding
    local size_of_alignment_padding = ((8 - index % 8) % 8)

    -- Alignment Padding: 0 Byte
    index, alignment_padding = eurex_t7_edci_fbe_v14_1.alignment_padding.dissect(buffer, index, packet, parent, size_of_alignment_padding)
  end

  return index
end

-- Dissect: Forced Logout Notification
eurex_t7_edci_fbe_v14_1.forced_logout_notification.dissect = function(buffer, offset, packet, parent, size_of_forced_logout_notification)
  local size_of_forced_logout_notification = eurex_t7_edci_fbe_v14_1.forced_logout_notification.size(buffer, offset)
  local index = offset + size_of_forced_logout_notification

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.forced_logout_notification, buffer(offset, 0))
    local current = eurex_t7_edci_fbe_v14_1.forced_logout_notification.fields(buffer, offset, packet, parent, size_of_forced_logout_notification)
    tree.set_len(parent, size_of_forced_logout_notification)
    local display = eurex_t7_edci_fbe_v14_1.forced_logout_notification.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_edci_fbe_v14_1.forced_logout_notification.fields(buffer, offset, packet, parent, size_of_forced_logout_notification)

    return index
  end
end

-- ***********************************************************************
-- Affected Ord Grp Comp

eurex_t7_edci_fbe_v14_1.affected_ord_grp_comp = {}

-- Size: Affected Ord Grp Comp
eurex_t7_edci_fbe_v14_1.affected_ord_grp_comp.size =
  eurex_t7_edci_fbe_v14_1.affected_order_id.size + 
  eurex_t7_edci_fbe_v14_1.affected_cl_ord_id.size + 
  eurex_t7_edci_fbe_v14_1.affected_orig_cl_ord_id.size + 
  eurex_t7_edci_fbe_v14_1.security_id.size + 
  eurex_t7_edci_fbe_v14_1.party_id_session_id.size + 
  eurex_t7_edci_fbe_v14_1.party_id_executing_trader.size + 
  eurex_t7_edci_fbe_v14_1.ord_status.size + 
  eurex_t7_edci_fbe_v14_1.exec_type.size + 
  eurex_t7_edci_fbe_v14_1.affected_fix_cl_ord_id.size + 
  eurex_t7_edci_fbe_v14_1.affected_fix_orig_cl_ord_id.size + 
  eurex_t7_edci_fbe_v14_1.pad6.size

-- Display: Affected Ord Grp Comp
eurex_t7_edci_fbe_v14_1.affected_ord_grp_comp.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Affected Ord Grp Comp
eurex_t7_edci_fbe_v14_1.affected_ord_grp_comp.fields = function(buffer, offset, packet, parent, affected_ord_grp_comp_index)
  local index = offset

  -- Implicit Affected Ord Grp Comp Index
  if affected_ord_grp_comp_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.affected_ord_grp_comp_index, affected_ord_grp_comp_index)
    tree.set_generated(iteration)
  end

  -- Affected Order Id: int
  index, affected_order_id = eurex_t7_edci_fbe_v14_1.affected_order_id.dissect(buffer, index, packet, parent)

  -- Affected Cl Ord Id: int
  index, affected_cl_ord_id = eurex_t7_edci_fbe_v14_1.affected_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Affected Orig Cl Ord Id: int
  index, affected_orig_cl_ord_id = eurex_t7_edci_fbe_v14_1.affected_orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Security Id: int
  index, security_id = eurex_t7_edci_fbe_v14_1.security_id.dissect(buffer, index, packet, parent)

  -- Party Id Session Id: int
  index, party_id_session_id = eurex_t7_edci_fbe_v14_1.party_id_session_id.dissect(buffer, index, packet, parent)

  -- Party Id Executing Trader: int
  index, party_id_executing_trader = eurex_t7_edci_fbe_v14_1.party_id_executing_trader.dissect(buffer, index, packet, parent)

  -- Ord Status: char
  index, ord_status = eurex_t7_edci_fbe_v14_1.ord_status.dissect(buffer, index, packet, parent)

  -- Exec Type: char
  index, exec_type = eurex_t7_edci_fbe_v14_1.exec_type.dissect(buffer, index, packet, parent)

  -- Affected Fix Cl Ord Id: String
  index, affected_fix_cl_ord_id = eurex_t7_edci_fbe_v14_1.affected_fix_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Affected Fix Orig Cl Ord Id: String
  index, affected_fix_orig_cl_ord_id = eurex_t7_edci_fbe_v14_1.affected_fix_orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Pad6: String
  if show.padding then
    index, pad6 = eurex_t7_edci_fbe_v14_1.pad6.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_edci_fbe_v14_1.pad6.size
  end

  return index
end

-- Dissect: Affected Ord Grp Comp
eurex_t7_edci_fbe_v14_1.affected_ord_grp_comp.dissect = function(buffer, offset, packet, parent, affected_ord_grp_comp_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.affected_ord_grp_comp, buffer(offset, 0))
    local index = eurex_t7_edci_fbe_v14_1.affected_ord_grp_comp.fields(buffer, offset, packet, parent, affected_ord_grp_comp_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eurex_t7_edci_fbe_v14_1.affected_ord_grp_comp.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eurex_t7_edci_fbe_v14_1.affected_ord_grp_comp.fields(buffer, offset, packet, parent, affected_ord_grp_comp_index)
  end
end

-- ***********************************************************************
-- Delete Order Broadcast

eurex_t7_edci_fbe_v14_1.delete_order_broadcast = {}

-- Read runtime size of: Delete Order Broadcast
eurex_t7_edci_fbe_v14_1.delete_order_broadcast.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Delete Order Broadcast
eurex_t7_edci_fbe_v14_1.delete_order_broadcast.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Delete Order Broadcast
eurex_t7_edci_fbe_v14_1.delete_order_broadcast.fields = function(buffer, offset, packet, parent, size_of_delete_order_broadcast)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_edci_fbe_v14_1.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_edci_fbe_v14_1.pad2.size
  end

  -- Rbc Header Comp: Struct of 5 fields
  index, rbc_header_comp = eurex_t7_edci_fbe_v14_1.rbc_header_comp.dissect(buffer, index, packet, parent)

  -- Exec Id: UTCTimestamp
  index, exec_id = eurex_t7_edci_fbe_v14_1.exec_id.dissect(buffer, index, packet, parent)

  -- Market Segment Id: int
  index, market_segment_id = eurex_t7_edci_fbe_v14_1.market_segment_id.dissect(buffer, index, packet, parent)

  -- No Affected Orders: Counter
  index, no_affected_orders = eurex_t7_edci_fbe_v14_1.no_affected_orders.dissect(buffer, index, packet, parent)

  -- Pad2v2: String
  if show.padding then
    index, pad2v2 = eurex_t7_edci_fbe_v14_1.pad2v2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_edci_fbe_v14_1.pad2v2.size
  end

  -- Repeating: Affected Ord Grp Comp
  for affected_ord_grp_comp_index = 1, no_affected_orders do
    index, affected_ord_grp_comp = eurex_t7_edci_fbe_v14_1.affected_ord_grp_comp.dissect(buffer, index, packet, parent, affected_ord_grp_comp_index)
  end

  return index
end

-- Dissect: Delete Order Broadcast
eurex_t7_edci_fbe_v14_1.delete_order_broadcast.dissect = function(buffer, offset, packet, parent, size_of_delete_order_broadcast)
  local size_of_delete_order_broadcast = eurex_t7_edci_fbe_v14_1.delete_order_broadcast.size(buffer, offset)
  local index = offset + size_of_delete_order_broadcast

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.delete_order_broadcast, buffer(offset, 0))
    local current = eurex_t7_edci_fbe_v14_1.delete_order_broadcast.fields(buffer, offset, packet, parent, size_of_delete_order_broadcast)
    tree.set_len(parent, size_of_delete_order_broadcast)
    local display = eurex_t7_edci_fbe_v14_1.delete_order_broadcast.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_edci_fbe_v14_1.delete_order_broadcast.fields(buffer, offset, packet, parent, size_of_delete_order_broadcast)

    return index
  end
end

-- ***********************************************************************
-- Server Payload: Eurex T7 Edci message body sent by Eurex to the participant

eurex_t7_edci_fbe_v14_1.server_payload = {}

-- Dispatch: Server Payload
eurex_t7_edci_fbe_v14_1.server_payload.dispatch = {
  [10902] = eurex_t7_edci_fbe_v14_1.delete_order_broadcast.dissect,
  [10012] = eurex_t7_edci_fbe_v14_1.forced_logout_notification.dissect,
  [10023] = eurex_t7_edci_fbe_v14_1.heartbeat_notification.dissect,
  [10001] = eurex_t7_edci_fbe_v14_1.logon_response.dissect,
  [10003] = eurex_t7_edci_fbe_v14_1.logout_response.dissect,
  [10901] = eurex_t7_edci_fbe_v14_1.order_exec_report_broadcast.dissect,
  [10037] = eurex_t7_edci_fbe_v14_1.partition_list_notification.dissect,
  [10010] = eurex_t7_edci_fbe_v14_1.reject.dissect,
  [10036] = eurex_t7_edci_fbe_v14_1.session_list_notification.dissect,
  [10903] = eurex_t7_edci_fbe_v14_1.session_status_broadcast.dissect,
}

-- Dissect: Server Payload
eurex_t7_edci_fbe_v14_1.server_payload.dissect = function(buffer, offset, packet, parent, template_id)
  local dissect = eurex_t7_edci_fbe_v14_1.server_payload.dispatch[template_id]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Eurex T7 Edci message header

eurex_t7_edci_fbe_v14_1.message_header = {}

-- Size: Message Header
eurex_t7_edci_fbe_v14_1.message_header.size =
  eurex_t7_edci_fbe_v14_1.body_len.size + 
  eurex_t7_edci_fbe_v14_1.template_id.size

-- Display: Message Header
eurex_t7_edci_fbe_v14_1.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
eurex_t7_edci_fbe_v14_1.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Body Len: int
  index, body_len = eurex_t7_edci_fbe_v14_1.body_len.dissect(buffer, index, packet, parent)

  -- Template Id: int
  index, template_id = eurex_t7_edci_fbe_v14_1.template_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
eurex_t7_edci_fbe_v14_1.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.message_header, buffer(offset, 0))
    local index = eurex_t7_edci_fbe_v14_1.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eurex_t7_edci_fbe_v14_1.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eurex_t7_edci_fbe_v14_1.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Message: Eurex T7 Edci Message sent by Eurex to the participant

eurex_t7_edci_fbe_v14_1.server_message = {}

-- Display: Server Message
eurex_t7_edci_fbe_v14_1.server_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Message
eurex_t7_edci_fbe_v14_1.server_message.fields = function(buffer, offset, packet, parent, size_of_server_message)
  local index = offset

  -- Message Header: Struct of 2 fields
  index, message_header = eurex_t7_edci_fbe_v14_1.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Template Id
  local template_id = buffer(index - 2, 2):le_uint()

  -- Server Payload: Runtime Type with 10 branches
  index = eurex_t7_edci_fbe_v14_1.server_payload.dissect(buffer, index, packet, parent, template_id)

  return index
end

-- Dissect: Server Message
eurex_t7_edci_fbe_v14_1.server_message.dissect = function(buffer, offset, packet, parent, size_of_server_message)
  local index = offset + size_of_server_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.server_message, buffer(offset, 0))
    local decoded, failure = pcall(eurex_t7_edci_fbe_v14_1.server_message.fields, bounded, offset, packet, parent, size_of_server_message)
    if not decoded then
      undecoded(failure, parent, omi_eurex_t7_edci_fbe_v14_1.experts.undecoded, "Server Message does not decode within its "..size_of_server_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_eurex_t7_edci_fbe_v14_1.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Message reads "..(failure - offset).." of its "..size_of_server_message.." bytes")
    end
    tree.set_len(parent, size_of_server_message)
    local display = eurex_t7_edci_fbe_v14_1.server_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(eurex_t7_edci_fbe_v14_1.server_message.fields, bounded, offset, packet, parent, size_of_server_message)
    if not decoded then
      undecoded(failure, parent, omi_eurex_t7_edci_fbe_v14_1.experts.undecoded, "Server Message does not decode within its "..size_of_server_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_eurex_t7_edci_fbe_v14_1.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Message reads "..(failure - offset).." of its "..size_of_server_message.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Server Message
local server_message_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < eurex_t7_edci_fbe_v14_1.message_header.size then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- Parse runtime size
  local current = buffer(index, 4):le_uint()

  -- Check if enough bytes remain
  if remaining < current then
    return -(current - remaining)
  end

  return remaining, current
end

-- ***********************************************************************
-- Server Packet: T7 Tcp Message Block sent by Eurex to the participant

eurex_t7_edci_fbe_v14_1.server_packet = {}

-- Verify required size of Tcp packet
eurex_t7_edci_fbe_v14_1.server_packet.requiredsize = function(buffer)
  return buffer:len() >= eurex_t7_edci_fbe_v14_1.message_header.size
end

-- Dissect Server Packet
eurex_t7_edci_fbe_v14_1.server_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Server Message
  local end_of_payload = buffer:len()

  -- Server Message: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_server_message = server_message_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_server_message < 6 then
      parent:add_proto_expert_info(omi_eurex_t7_edci_fbe_v14_1.experts.body_len_too_small, "Server Message of "..size_of_server_message.." bytes ends inside its Message Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_server_message):tvb()
      index = eurex_t7_edci_fbe_v14_1.server_message.dissect(frame, index, packet, parent, size_of_server_message)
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

-- ***********************************************************************
-- Request Header Comp

eurex_t7_edci_fbe_v14_1.request_header_comp = {}

-- Size: Request Header Comp
eurex_t7_edci_fbe_v14_1.request_header_comp.size =
  eurex_t7_edci_fbe_v14_1.msg_seq_num.size + 
  eurex_t7_edci_fbe_v14_1.pad4.size

-- Display: Request Header Comp
eurex_t7_edci_fbe_v14_1.request_header_comp.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Request Header Comp
eurex_t7_edci_fbe_v14_1.request_header_comp.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Msg Seq Num: int
  index, msg_seq_num = eurex_t7_edci_fbe_v14_1.msg_seq_num.dissect(buffer, index, packet, parent)

  -- Pad4: String
  if show.padding then
    index, pad4 = eurex_t7_edci_fbe_v14_1.pad4.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_edci_fbe_v14_1.pad4.size
  end

  return index
end

-- Dissect: Request Header Comp
eurex_t7_edci_fbe_v14_1.request_header_comp.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.request_header_comp, buffer(offset, 0))
    local index = eurex_t7_edci_fbe_v14_1.request_header_comp.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eurex_t7_edci_fbe_v14_1.request_header_comp.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eurex_t7_edci_fbe_v14_1.request_header_comp.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Logout Request

eurex_t7_edci_fbe_v14_1.logout_request = {}

-- Read runtime size of: Logout Request
eurex_t7_edci_fbe_v14_1.logout_request.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Logout Request
eurex_t7_edci_fbe_v14_1.logout_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logout Request
eurex_t7_edci_fbe_v14_1.logout_request.fields = function(buffer, offset, packet, parent, size_of_logout_request)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_edci_fbe_v14_1.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_edci_fbe_v14_1.pad2.size
  end

  -- Request Header Comp: Struct of 2 fields
  index, request_header_comp = eurex_t7_edci_fbe_v14_1.request_header_comp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Logout Request
eurex_t7_edci_fbe_v14_1.logout_request.dissect = function(buffer, offset, packet, parent, size_of_logout_request)
  local size_of_logout_request = eurex_t7_edci_fbe_v14_1.logout_request.size(buffer, offset)
  local index = offset + size_of_logout_request

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.logout_request, buffer(offset, 0))
    local current = eurex_t7_edci_fbe_v14_1.logout_request.fields(buffer, offset, packet, parent, size_of_logout_request)
    tree.set_len(parent, size_of_logout_request)
    local display = eurex_t7_edci_fbe_v14_1.logout_request.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_edci_fbe_v14_1.logout_request.fields(buffer, offset, packet, parent, size_of_logout_request)

    return index
  end
end

-- ***********************************************************************
-- Logon Request

eurex_t7_edci_fbe_v14_1.logon_request = {}

-- Read runtime size of: Logon Request
eurex_t7_edci_fbe_v14_1.logon_request.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Logon Request
eurex_t7_edci_fbe_v14_1.logon_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logon Request
eurex_t7_edci_fbe_v14_1.logon_request.fields = function(buffer, offset, packet, parent, size_of_logon_request)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_edci_fbe_v14_1.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_edci_fbe_v14_1.pad2.size
  end

  -- Request Header Comp: Struct of 2 fields
  index, request_header_comp = eurex_t7_edci_fbe_v14_1.request_header_comp.dissect(buffer, index, packet, parent)

  -- Heart Bt Int: int
  index, heart_bt_int = eurex_t7_edci_fbe_v14_1.heart_bt_int.dissect(buffer, index, packet, parent)

  -- Party Id Session Id: int
  index, party_id_session_id = eurex_t7_edci_fbe_v14_1.party_id_session_id.dissect(buffer, index, packet, parent)

  -- Default Cstm Appl Ver Id: Freetext
  index, default_cstm_appl_ver_id = eurex_t7_edci_fbe_v14_1.default_cstm_appl_ver_id.dissect(buffer, index, packet, parent)

  -- Password: String
  index, password = eurex_t7_edci_fbe_v14_1.password.dissect(buffer, index, packet, parent)

  -- Pad2v2: String
  if show.padding then
    index, pad2v2 = eurex_t7_edci_fbe_v14_1.pad2v2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_edci_fbe_v14_1.pad2v2.size
  end

  return index
end

-- Dissect: Logon Request
eurex_t7_edci_fbe_v14_1.logon_request.dissect = function(buffer, offset, packet, parent, size_of_logon_request)
  local size_of_logon_request = eurex_t7_edci_fbe_v14_1.logon_request.size(buffer, offset)
  local index = offset + size_of_logon_request

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.logon_request, buffer(offset, 0))
    local current = eurex_t7_edci_fbe_v14_1.logon_request.fields(buffer, offset, packet, parent, size_of_logon_request)
    tree.set_len(parent, size_of_logon_request)
    local display = eurex_t7_edci_fbe_v14_1.logon_request.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_edci_fbe_v14_1.logon_request.fields(buffer, offset, packet, parent, size_of_logon_request)

    return index
  end
end

-- ***********************************************************************
-- Heartbeat

eurex_t7_edci_fbe_v14_1.heartbeat = {}

-- Read runtime size of: Heartbeat
eurex_t7_edci_fbe_v14_1.heartbeat.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Heartbeat
eurex_t7_edci_fbe_v14_1.heartbeat.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Heartbeat
eurex_t7_edci_fbe_v14_1.heartbeat.fields = function(buffer, offset, packet, parent, size_of_heartbeat)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_edci_fbe_v14_1.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_edci_fbe_v14_1.pad2.size
  end

  return index
end

-- Dissect: Heartbeat
eurex_t7_edci_fbe_v14_1.heartbeat.dissect = function(buffer, offset, packet, parent, size_of_heartbeat)
  local size_of_heartbeat = eurex_t7_edci_fbe_v14_1.heartbeat.size(buffer, offset)
  local index = offset + size_of_heartbeat

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.heartbeat, buffer(offset, 0))
    local current = eurex_t7_edci_fbe_v14_1.heartbeat.fields(buffer, offset, packet, parent, size_of_heartbeat)
    tree.set_len(parent, size_of_heartbeat)
    local display = eurex_t7_edci_fbe_v14_1.heartbeat.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_edci_fbe_v14_1.heartbeat.fields(buffer, offset, packet, parent, size_of_heartbeat)

    return index
  end
end

-- ***********************************************************************
-- Client Payload: Eurex T7 Edci message body sent by the participant to Eurex

eurex_t7_edci_fbe_v14_1.client_payload = {}

-- Dispatch: Client Payload
eurex_t7_edci_fbe_v14_1.client_payload.dispatch = {
  [10011] = eurex_t7_edci_fbe_v14_1.heartbeat.dissect,
  [10000] = eurex_t7_edci_fbe_v14_1.logon_request.dissect,
  [10002] = eurex_t7_edci_fbe_v14_1.logout_request.dissect,
}

-- Dissect: Client Payload
eurex_t7_edci_fbe_v14_1.client_payload.dissect = function(buffer, offset, packet, parent, template_id)
  local dissect = eurex_t7_edci_fbe_v14_1.client_payload.dispatch[template_id]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Client Message: Eurex T7 Edci Message sent by the participant to Eurex

eurex_t7_edci_fbe_v14_1.client_message = {}

-- Display: Client Message
eurex_t7_edci_fbe_v14_1.client_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Message
eurex_t7_edci_fbe_v14_1.client_message.fields = function(buffer, offset, packet, parent, size_of_client_message)
  local index = offset

  -- Message Header: Struct of 2 fields
  index, message_header = eurex_t7_edci_fbe_v14_1.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Template Id
  local template_id = buffer(index - 2, 2):le_uint()

  -- Client Payload: Runtime Type with 3 branches
  index = eurex_t7_edci_fbe_v14_1.client_payload.dissect(buffer, index, packet, parent, template_id)

  return index
end

-- Dissect: Client Message
eurex_t7_edci_fbe_v14_1.client_message.dissect = function(buffer, offset, packet, parent, size_of_client_message)
  local index = offset + size_of_client_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_eurex_t7_edci_fbe_v14_1.fields.client_message, buffer(offset, 0))
    local decoded, failure = pcall(eurex_t7_edci_fbe_v14_1.client_message.fields, bounded, offset, packet, parent, size_of_client_message)
    if not decoded then
      undecoded(failure, parent, omi_eurex_t7_edci_fbe_v14_1.experts.undecoded, "Client Message does not decode within its "..size_of_client_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_eurex_t7_edci_fbe_v14_1.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Message reads "..(failure - offset).." of its "..size_of_client_message.." bytes")
    end
    tree.set_len(parent, size_of_client_message)
    local display = eurex_t7_edci_fbe_v14_1.client_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(eurex_t7_edci_fbe_v14_1.client_message.fields, bounded, offset, packet, parent, size_of_client_message)
    if not decoded then
      undecoded(failure, parent, omi_eurex_t7_edci_fbe_v14_1.experts.undecoded, "Client Message does not decode within its "..size_of_client_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_eurex_t7_edci_fbe_v14_1.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Message reads "..(failure - offset).." of its "..size_of_client_message.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Client Message
local client_message_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < eurex_t7_edci_fbe_v14_1.message_header.size then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- Parse runtime size
  local current = buffer(index, 4):le_uint()

  -- Check if enough bytes remain
  if remaining < current then
    return -(current - remaining)
  end

  return remaining, current
end

-- ***********************************************************************
-- Client Packet: T7 Tcp Message Block sent by the participant to Eurex

eurex_t7_edci_fbe_v14_1.client_packet = {}

-- Verify required size of Tcp packet
eurex_t7_edci_fbe_v14_1.client_packet.requiredsize = function(buffer)
  return buffer:len() >= eurex_t7_edci_fbe_v14_1.message_header.size
end

-- Dissect Client Packet
eurex_t7_edci_fbe_v14_1.client_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Client Message
  local end_of_payload = buffer:len()

  -- Client Message: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_client_message = client_message_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_client_message < 6 then
      parent:add_proto_expert_info(omi_eurex_t7_edci_fbe_v14_1.experts.body_len_too_small, "Client Message of "..size_of_client_message.." bytes ends inside its Message Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_client_message):tvb()
      index = eurex_t7_edci_fbe_v14_1.client_message.dissect(frame, index, packet, parent, size_of_client_message)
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
function omi_eurex_t7_edci_fbe_v14_1.init()
end

-- Connection roles for Eurex T7 Edci Fbe 14.1: Client is the initiator, Server is the acceptor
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
eurex_t7_edci_fbe_v14_1.role = function(packet, buffer)
  if omi_eurex_t7_edci_fbe_v14_1.prefs.assume_role == 1 then
    return "initiator"
  end

  if omi_eurex_t7_edci_fbe_v14_1.prefs.assume_role == 2 then
    return "acceptor"
  end

  local acceptor_port = omi_eurex_t7_edci_fbe_v14_1.prefs.acceptor_port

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
    if buffer ~= nil and not eurex_t7_edci_fbe_v14_1.client_packet.fingerprint(buffer) and eurex_t7_edci_fbe_v14_1.server_packet.fingerprint(buffer) then
      swapped[key] = true
    end
  end

  local sender_initiated = initiators[key] == sender

  if omi_eurex_t7_edci_fbe_v14_1.prefs.swap_sides then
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
eurex_t7_edci_fbe_v14_1.swap = function(packet)
  local key = conversation(packet)
  swapped[key] = not swapped[key]
end


-- Dissector for Eurex T7 Edci Fbe 14.1
function omi_eurex_t7_edci_fbe_v14_1.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_eurex_t7_edci_fbe_v14_1.name

  local role = eurex_t7_edci_fbe_v14_1.role(packet, buffer)

  if role == "initiator" then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_eurex_t7_edci_fbe_v14_1, buffer(), omi_eurex_t7_edci_fbe_v14_1.description, "("..buffer:len().." Bytes)")
    return eurex_t7_edci_fbe_v14_1.client_packet.dissect(buffer, packet, protocol)
  end

  -- Dissect protocol
  local protocol = tree.add(parent, omi_eurex_t7_edci_fbe_v14_1, buffer(), omi_eurex_t7_edci_fbe_v14_1.description, "("..buffer:len().." Bytes)")
  return eurex_t7_edci_fbe_v14_1.server_packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Client Packet: would its message dispatch accept this frame?
eurex_t7_edci_fbe_v14_1.client_packet.fingerprint = function(buffer)
  if buffer:len() < 6 then
    return false
  end

  local template_id = buffer(4, 2):le_uint()
  local body_len = buffer(0, 4):le_uint()

  -- Heartbeat
  if template_id == 10011 then
    if body_len == 8 then
      return true
    end
  end

  -- Logon Request
  if template_id == 10000 then
    if body_len == 88 then
      return true
    end
  end

  -- Logout Request
  if template_id == 10002 then
    if body_len == 16 then
      return true
    end
  end

  return false
end

-- Fingerprint of Server Packet: would its message dispatch accept this frame?
eurex_t7_edci_fbe_v14_1.server_packet.fingerprint = function(buffer)
  if buffer:len() < 6 then
    return false
  end

  local template_id = buffer(4, 2):le_uint()
  local body_len = buffer(0, 4):le_uint()

  -- Delete Order Broadcast
  if template_id == 10902 then
    if body_len >= 40 and body_len <= 5767120 then
      return true
    end
  end

  -- Forced Logout Notification
  if template_id == 10012 then
    return true
  end

  -- Heartbeat Notification
  if template_id == 10023 then
    if body_len == 16 then
      return true
    end
  end

  -- Logon Response
  if template_id == 10001 then
    if body_len == 80 then
      return true
    end
  end

  -- Logout Response
  if template_id == 10003 then
    if body_len == 32 then
      return true
    end
  end

  -- Order Exec Report Broadcast
  if template_id == 10901 then
    if body_len >= 272 and body_len <= 6392 then
      return true
    end
  end

  -- Partition List Notification
  if template_id == 10037 then
    if body_len >= 24 and body_len <= 2064 then
      return true
    end
  end

  -- Reject
  if template_id == 10010 then
    return true
  end

  -- Session List Notification
  if template_id == 10036 then
    if body_len >= 24 and body_len <= 3145704 then
      return true
    end
  end

  -- Session Status Broadcast
  if template_id == 10903 then
    if body_len == 40 then
      return true
    end
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Eurex T7 Edci Fbe 14.1 (Tcp)
local function omi_eurex_t7_edci_fbe_v14_1_tcp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not eurex_t7_edci_fbe_v14_1.client_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp client packet message dispatch
  if not eurex_t7_edci_fbe_v14_1.client_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_eurex_t7_edci_fbe_v14_1
  omi_eurex_t7_edci_fbe_v14_1.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Eurex T7 Edci Fbe 14.1 (Tcp)
local function omi_eurex_t7_edci_fbe_v14_1_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not eurex_t7_edci_fbe_v14_1.server_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp server packet message dispatch
  if not eurex_t7_edci_fbe_v14_1.server_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_eurex_t7_edci_fbe_v14_1
  omi_eurex_t7_edci_fbe_v14_1.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Eurex T7 Edci Fbe 14.1 (Tcp): apply the heuristic of the sender's connection role
local function omi_eurex_t7_edci_fbe_v14_1_tcp_heuristic(buffer, packet, parent)
  local role = eurex_t7_edci_fbe_v14_1.role(packet)
  local initiator = omi_eurex_t7_edci_fbe_v14_1_tcp_initiator_heuristic
  local acceptor = omi_eurex_t7_edci_fbe_v14_1_tcp_acceptor_heuristic

  local first, second = initiator, acceptor

  if role == "acceptor" then
    first, second = acceptor, initiator
  end

  if first(buffer, packet, parent) then
    return true
  end

  -- The other side may have sent this conversation's first frame: swap, and swap back if it cannot claim either
  eurex_t7_edci_fbe_v14_1.swap(packet)

  if second(buffer, packet, parent) then
    return true
  end

  eurex_t7_edci_fbe_v14_1.swap(packet)

  return false
end

-- Register Heuristics for Eurex T7 Edci Fbe 14.1
omi_eurex_t7_edci_fbe_v14_1:register_heuristic("tcp", omi_eurex_t7_edci_fbe_v14_1_tcp_heuristic)

-- Register Eurex T7 Edci Fbe 14.1 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_eurex_t7_edci_fbe_v14_1)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Eurex Exchange
--   Version: 14.1
--   Date: Friday, March 20, 2026
--   Specification: T7_R.14.1_Enhanced_Drop_Copy_Interface_-_Derivatives_Message_Reference_Version_1.pdf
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
