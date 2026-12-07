-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Taifex TaifexDerivatives OrderEntry Tmp 2.18.8 Protocol
local omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8 = Proto("Omi.Taifex.TaifexDerivatives.OrderEntry.Tmp.v2.18.8", "Taifex TaifexDerivatives OrderEntry Tmp 2.18.8")

-- Protocol table
local taifex_taifexderivatives_orderentry_tmp_v2_18_8 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Taifex TaifexDerivatives OrderEntry Tmp 2.18.8 Fields
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.ap_code = ProtoField.new("Ap Code", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.apcode", ftypes.UINT8, nil, nil, nil, "Application system code, naming the line the session joins.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.append_no = ProtoField.new("Append No", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.appendno", ftypes.UINT16, nil, nil, nil, "Appended check value, a three-digit random number the futures commission merchant is asked to include in its logon message for the calculation of KEY-VALUE.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.application_type = ProtoField.new("Application Type", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.applicationtype", ftypes.STRING, nil, nil, nil, "Application type, naming who applies for the product definition.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.before_qty = ProtoField.new("Before Qty", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.beforeqty", ftypes.UINT16, nil, nil, nil, "Remaining order quantity before match.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.bid_px = ProtoField.new("Bid Px", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.bidpx", ftypes.INT32, nil, nil, nil, "Buy order price, an integer whose number of decimal digits is the Decimal_Locator of the product definition file.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.bid_size = ProtoField.new("Bid Size", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.bidsize", ftypes.UINT16, nil, nil, nil, "Buy quantity.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.both_leg_pxs = ProtoField.new("Both Leg Pxs", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.bothlegpxs", ftypes.INT32, nil, nil, nil, "Execution price for both legs.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.both_leg_qtys = ProtoField.new("Both Leg Qtys", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.bothlegqtys", ftypes.UINT16, nil, nil, nil, "Quantity executed for both legs.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.both_leg_sides = ProtoField.new("Both Leg Sides", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.bothlegsides", ftypes.UINT8, nil, nil, nil, "Buy/sell code for both legs, where 0 in the first element means a single order.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.bulletin_req_id = ProtoField.new("Bulletin Req Id", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.bulletinreqid", ftypes.UINT32, nil, nil, nil, "Bulletin request No, of which only the file request, value 0, is currently allowed.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.bulletin_seq = ProtoField.new("Bulletin Seq", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.bulletinseq", ftypes.UINT32, nil, nil, nil, "Bulletin No, which is 0 for a file ready notice and other than 0 for a bulletin message.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.bulletin_time_msg_time_utc = ProtoField.new("Bulletin Time Msg Time", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.bulletintimemsgtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Tmp time format, the seconds since the epoch and the thousandth of a second")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.bulletin_time_msg_time = ProtoField.new("Bulletin Time Msg Time", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.bulletintimemsgtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Tmp time format, the seconds since the epoch and the thousandth of a second")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.bulletin_time_msg_time_x_utc = ProtoField.new("Bulletin Time Msg Time X", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.bulletintimemsgtimex.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Tmp Expanded Time Format, the seconds since the epoch and the billionth of a second, which the FLEX reports carry in place of msg_time")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.bulletin_time_msg_time_x = ProtoField.new("Bulletin Time Msg Time X", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.bulletintimemsgtimex", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Tmp Expanded Time Format, the seconds since the epoch and the billionth of a second, which the FLEX reports carry in place of msg_time")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.call_put_code = ProtoField.new("Call Put Code", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.callputcode", ftypes.STRING, nil, nil, nil, "Call/put option code, left blank for futures.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.cancel_order_sec = ProtoField.new("Cancel Order Sec", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.cancelordersec", ftypes.UINT8, nil, nil, nil, "Reject order second on an order line, and the reply data per second in units of 100 on a TMPCM or TMPDC session.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.check_sum = ProtoField.new("Check Sum", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.checksum", ftypes.UINT8, nil, nil, nil, "Check sum, the remainder of the sum of the binary values of every byte from the front-end field up to the field right before the CheckSum field divided by 256")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.cm_id = ProtoField.new("Cm Id", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.cmid", ftypes.UINT16, nil, nil, nil, "Clearing member ID, read from the FCM ID Mapping File P06.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.comb_op = ProtoField.new("Comb Op", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.combop", ftypes.UINT8, nil, nil, nil, "ID of multi-leg order.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.contract_date = ProtoField.new("Contract Date", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.contractdate", ftypes.STRING, nil, nil, nil, "Contract date, in the form yyyymmdd.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.cum_qty = ProtoField.new("Cum Qty", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.cumqty", ftypes.UINT16, nil, nil, nil, "Total quantity executed.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.data_char_hdr_msg_length_15 = ProtoField.new("Data Char Hdr Msg Length 15", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.datacharhdrmsglength15", ftypes.STRING, nil, nil, nil, "Data, of variable length, defined per FUNCTION-TYPE and FUNCTION-CODE by the definition of the data field in R17.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.data_char_hdr_msg_length_151 = ProtoField.new("Data Char Hdr Msg Length 151", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.datacharhdrmsglength151", ftypes.STRING, nil, nil, nil, "Data, of variable length, defined per FUNCTION-TYPE and FUNCTION-CODE.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.data_char_hdr_msg_length_1515 = ProtoField.new("Data Char Hdr Msg Length 1515", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.datacharhdrmsglength1515", ftypes.STRING, nil, nil, nil, "Bulletin data, of variable length, defined per file by the definition of the data field in RX13.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.data_char_hdr_msg_length_1516 = ProtoField.new("Data Char Hdr Msg Length 1516", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.datacharhdrmsglength1516", ftypes.STRING, nil, nil, nil, "Bulletin information, of variable length, which carries the original R13 data content where the R13 message has errors.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.data_char_hdr_msg_length_1525 = ProtoField.new("Data Char Hdr Msg Length 1525", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.datacharhdrmsglength1525", ftypes.STRING, nil, nil, nil, "Bulletin information, of variable length, which carries the original RX13 data content where the RX13 message has errors.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.data_char_hdr_msg_length_159 = ProtoField.new("Data Char Hdr Msg Length 159", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.datacharhdrmsglength159", ftypes.STRING, nil, nil, nil, "Bulletin data, of variable length, defined per file by the definition of the data field in R13.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.data_uint_8_hdr_msg_length_1514 = ProtoField.new("Data Uint 8 Hdr Msg Length 1514", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.datauint8hdrmsglength1514", ftypes.BYTES, nil, nil, nil, "Data, containing all messages between request_start_seq plus one and end_out_bound_num.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.data_uint_8_hdr_msg_length_156 = ProtoField.new("Data Uint 8 Hdr Msg Length 156", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.datauint8hdrmsglength156", ftypes.BYTES, nil, nil, nil, "Data, containing all messages between request_start_seq+1 and end_out_bound_num.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.encrypt_method = ProtoField.new("Encrypt Method", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.encryptmethod", ftypes.UINT8, nil, nil, nil, "Encryption method, 0 if unencrypted.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.end_out_bound_num = ProtoField.new("End Out Bound Num", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.endoutboundnum", ftypes.UINT32, nil, nil, nil, "The last end message No, the number of the last valid response message Taifex sent the futures commission merchant.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.exec_type = ProtoField.new("Exec Type", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.exectype", ftypes.STRING, nil, nil, nil, "Execution type.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.expiry_type = ProtoField.new("Expiry Type", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.expirytype", ftypes.STRING, nil, nil, nil, "Expiry type.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.fcm_id = ProtoField.new("Fcm Id", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.fcmid", ftypes.UINT16, nil, nil, nil, "FCM ID, read from the FCM ID Mapping File P06.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.fcm_req_id = ProtoField.new("Fcm Req Id", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.fcmreqid", ftypes.UINT32, nil, nil, nil, "FCM request No, defined by the futures commission merchant and not to be 0.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.file_size = ProtoField.new("File Size", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.filesize", ftypes.UINT32, nil, nil, nil, "Total length of file sent.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.flow_group_no = ProtoField.new("Flow Group No", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.flowgroupno", ftypes.UINT8, nil, nil, nil, "Flow group No, which the futures commission merchant obtains from the Product and Flow Group Definition File P08/PA8.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.header_epoch_s_utc = ProtoField.new("Header Epoch S", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.headerepochs.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Seconds since the epoch, the number of seconds from 1970/01/01 0:0 UTC")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.header_epoch_s = ProtoField.new("Header Epoch S", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.headerepochs", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Seconds since the epoch, the number of seconds from 1970/01/01 0:0 UTC")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.header_ms = ProtoField.new("Header Ms", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.headerms", ftypes.UINT16, nil, nil, nil, "One thousandth of a second, the millisecond fraction of the second carried beside it")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.header_time_utc = ProtoField.new("Header Time", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.headertime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Message time, the Tmp time format of section 2.1 carried by the common message header")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.header_time = ProtoField.new("Header Time", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.headertime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Message time, the Tmp time format of section 2.1 carried by the common message header")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.heart_bt_int = ProtoField.new("Heart Bt Int", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.heartbtint", ftypes.UINT8, nil, nil, nil, "Seconds in synchronization, whose default is 30.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.info_source = ProtoField.new("Info Source", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.infosource", ftypes.STRING, nil, nil, nil, "Market data source, a Vendor Code for a vendor and 999 for the futures commission merchant.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.investor_acno = ProtoField.new("Investor Acno", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.investoracno", ftypes.UINT32, nil, nil, nil, "Investor account No.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.investor_flag = ProtoField.new("Investor Flag", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.investorflag", ftypes.STRING, nil, nil, nil, "Investor ID code.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.is_eof = ProtoField.new("Is Eof", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.iseof", ftypes.UINT8, nil, nil, nil, "End-of-file symbol.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.key_value = ProtoField.new("Key Value", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.keyvalue", ftypes.UINT8, nil, nil, nil, "Key value, the two-digit number at the thousandth and hundredth place of append_no multiplied by the password the futures commission merchant set on line application.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.last_px = ProtoField.new("Last Px", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.lastpx", ftypes.INT32, nil, nil, nil, "Last execution price, which is the last execution price for an execution report and 0 for a cancel, decrease or modify price order.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.last_qty = ProtoField.new("Last Qty", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.lastqty", ftypes.UINT16, nil, nil, nil, "Last quantity executed, which is the last execution quantity for an execution report and 0 for a cancel, decrease or modify price order.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.leaves_qty = ProtoField.new("Leaves Qty", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.leavesqty", ftypes.UINT16, nil, nil, nil, "Remaining quantity.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.leg_entry_num = ProtoField.new("Leg Entry Num", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.legentrynum", ftypes.STRING, nil, nil, nil, "One leg of a multi leg FLEX order whose product is named by a numeric product serial number")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.leg_entry_txt = ProtoField.new("Leg Entry Txt", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.legentrytxt", ftypes.STRING, nil, nil, nil, "One leg of a multi leg FLEX order whose product is named by a textual product symbol")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.leg_px = ProtoField.new("Leg Px", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.legpx", ftypes.INT32, nil, nil, nil, "Execution price for one leg, referring to Order Price.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.leg_qty = ProtoField.new("Leg Qty", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.legqty", ftypes.UINT16, nil, nil, nil, "Quantity for one leg.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.leg_report_num = ProtoField.new("Leg Report Num", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.legreportnum", ftypes.STRING, nil, nil, nil, "One leg of a multi leg FLEX order status report whose product is named by a numeric product serial number")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.leg_report_txt = ProtoField.new("Leg Report Txt", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.legreporttxt", ftypes.STRING, nil, nil, nil, "One leg of a multi leg FLEX order status report whose product is named by a textual product symbol")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.leg_side = ProtoField.new("Leg Side", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.legside", ftypes.UINT8, nil, nil, nil, "Buy/sell code for one leg.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.leg_sym_symbol_num_x = ProtoField.new("Leg Sym Symbol Num X", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.legsymsymbolnumx", ftypes.STRING, nil, nil, nil, "FLEX Numeric Single Product Serial number, naming a FLEX product by the serial number of the XP08 product and time flow group definition file")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.leg_sym_symbol_txt_x = ProtoField.new("Leg Sym Symbol Txt X", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.legsymsymboltxtx", ftypes.STRING, nil, nil, nil, "FLEX Textual Single Product Symbol, naming a FLEX product by the product symbol of the XP08 product and time flow group definition file")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.long_symbol = ProtoField.new("Long Symbol", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.longsymbol", ftypes.STRING, nil, nil, nil, "Text product ID.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.long_symbol_num = ProtoField.new("Long Symbol Num", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.longsymbolnum", ftypes.STRING, nil, nil, nil, "Numeric product ID in the long product format, naming a product by the number Taifex assigns it in each session")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.long_symbol_text = ProtoField.new("Long Symbol Text", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.longsymboltext", ftypes.STRING, nil, nil, nil, "Text product ID in the long product format, naming a product by its Ascii character string symbol")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.max_flow_ctrl_cnt = ProtoField.new("Max Flow Ctrl Cnt", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.maxflowctrlcnt", ftypes.UINT16, nil, nil, nil, "Maximum flow per second, informing the futures commission merchant of the limit of input per second in this session.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.message_tail = ProtoField.new("Message Tail", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.messagetail", ftypes.STRING, nil, nil, nil, "Tmp Message Tail, carrying the check sum of a message")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.message_type = ProtoField.new("Message Type", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.messagetype", ftypes.UINT8, nil, nil, nil, "Message code, which section 2.1 names by a letter and a number, L for a Link Subsystem message and R for a Trading Subsystem message")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.ms = ProtoField.new("Ms", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.ms", ftypes.UINT16, nil, nil, nil, "One thousandth of a second.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.msg_length = ProtoField.new("Msg Length", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.msglength", ftypes.UINT16, nil, nil, nil, "Message length, the total number of bytes behind the msg_length field up to before the CheckSum field")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.msg_seq_num = ProtoField.new("Msg Seq Num", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.msgseqnum", ftypes.UINT32, nil, nil, nil, "Message sequence number, assigned to each new order, cancel or change order message as a unique identification code and entered as zero on the messages that carry none")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.msg_time_epoch_s_utc = ProtoField.new("Msg Time Epoch S", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.msgtimeepochs.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Seconds since the epoch, the number of seconds from 1970/01/01 0:0 UTC.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.msg_time_epoch_s = ProtoField.new("Msg Time Epoch S", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.msgtimeepochs", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Seconds since the epoch, the number of seconds from 1970/01/01 0:0 UTC.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.msg_time_ns = ProtoField.new("Msg Time Ns", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.msgtimens", ftypes.UINT32, nil, nil, nil, "Nanosecond-level timing details for the msg_time field in the hdr, of which currently only data at the microsecond level is available.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.msg_time_x_epoch_s_utc = ProtoField.new("Msg Time X Epoch S", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.msgtimexepochs.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Seconds since the epoch, the number of seconds from 1970/01/01 0:0 UTC.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.msg_time_x_epoch_s = ProtoField.new("Msg Time X Epoch S", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.msgtimexepochs", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Seconds since the epoch, the number of seconds from 1970/01/01 0:0 UTC.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.msg_type_ext = ProtoField.new("Msg Type Ext", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.msgtypeext", ftypes.UINT8, nil, nil, nil, "Expanded MessageType, by which additional subcategories of a MessageType assign different functionalities based on each specific definition.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.multi_leg_num = ProtoField.new("Multi Leg Num", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.multilegnum", ftypes.STRING, nil, nil, nil, "Multi leg FLEX product named by numeric product serial numbers, which section 2.17.1 lays out as a number of legs, the multi leg order code and one block per leg")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.multi_leg_report_num = ProtoField.new("Multi Leg Report Num", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.multilegreportnum", ftypes.STRING, nil, nil, nil, "Multi leg FLEX product of an order status report, named by numeric product serial numbers, which section 2.18.1 lays out as the multi leg order code and one block per leg, NoLeg standing ahead of it in the report")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.multi_leg_report_txt = ProtoField.new("Multi Leg Report Txt", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.multilegreporttxt", ftypes.STRING, nil, nil, nil, "Multi leg FLEX product of an order status report, named by textual product symbols, which section 2.18.1 lays out as the multi leg order code and one block per leg, NoLeg standing ahead of it in the report")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.multi_leg_txt = ProtoField.new("Multi Leg Txt", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.multilegtxt", ftypes.STRING, nil, nil, nil, "Multi leg FLEX product named by textual product symbols, which section 2.17.1 lays out as a number of legs, the multi leg order code and one block per leg")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.nanosecond = ProtoField.new("Nanosecond", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.nanosecond", ftypes.UINT32, nil, nil, nil, "One billionth of a second.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.no_leg = ProtoField.new("No Leg", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.noleg", ftypes.UINT8, nil, nil, nil, "Number of legs, which is 1 for a single-leg product and by which the content of the NoLeg related block is modified.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.offer_px = ProtoField.new("Offer Px", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.offerpx", ftypes.INT32, nil, nil, nil, "Sell order price, an integer whose number of decimal digits is the Decimal_Locator of the product definition file.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.offer_size = ProtoField.new("Offer Size", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.offersize", ftypes.UINT16, nil, nil, nil, "Sell quantity.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.ord_id = ProtoField.new("Ord Id", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.ordid", ftypes.UINT32, nil, nil, nil, "Order serial No, a number of at most seven digits.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.ord_type = ProtoField.new("Ord Type", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.ordtype", ftypes.UINT8, nil, nil, nil, "Order type.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.order_no = ProtoField.new("Order No", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.orderno", ftypes.STRING, nil, nil, nil, "Order No, whose five characters may all be alphanumeric.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.order_source = ProtoField.new("Order Source", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.ordersource", ftypes.STRING, nil, nil, nil, "Order Source, naming the channel the order came through.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.org_trans_time_msg_time_utc = ProtoField.new("Org Trans Time Msg Time", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.orgtranstimemsgtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Tmp time format, the seconds since the epoch and the thousandth of a second")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.org_trans_time_msg_time = ProtoField.new("Org Trans Time Msg Time", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.orgtranstimemsgtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Tmp time format, the seconds since the epoch and the thousandth of a second")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.org_trans_time_msg_time_x_utc = ProtoField.new("Org Trans Time Msg Time X", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.orgtranstimemsgtimex.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Tmp Expanded Time Format, the seconds since the epoch and the billionth of a second, which the FLEX reports carry in place of msg_time")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.org_trans_time_msg_time_x = ProtoField.new("Org Trans Time Msg Time X", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.orgtranstimemsgtimex", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Tmp Expanded Time Format, the seconds since the epoch and the billionth of a second, which the FLEX reports carry in place of msg_time")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.ori_message_type = ProtoField.new("Ori Message Type", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.orimessagetype", ftypes.UINT8, nil, nil, nil, "Original message code, the code of the message this error reports on.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.part_id = ProtoField.new("Part Id", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.partid", ftypes.UINT8, nil, nil, nil, "Partition ID, referring to Section 3.6.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.position_effect = ProtoField.new("Position Effect", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.positioneffect", ftypes.STRING, nil, nil, nil, "Open/offset code.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.preserve = ProtoField.new("Preserve", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.preserve", ftypes.UINT8, nil, nil, nil, "Preserve, whose default is 0.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.price = ProtoField.new("Price", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.price", ftypes.INT32, nil, nil, nil, "Order price, an integer whose number of decimal digits is the Decimal_Locator of the product definition file.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.prod_id = ProtoField.new("Prod Id", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.prodid", ftypes.STRING, nil, nil, nil, "Textual Product Symbol, referring to the product symbol in XP08.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.protocol_type = ProtoField.new("Protocol Type", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.protocoltype", ftypes.UINT8, nil, nil, nil, "Source of new order data, distinguishing the protocol the order was placed over.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.pseq = ProtoField.new("Pseq", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.pseq", ftypes.UINT32, nil, nil, nil, "Numeric product serial number, referring to the product serial number in XP08.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.pseq_1 = ProtoField.new("Pseq 1", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.pseq1", ftypes.UINT16, nil, nil, nil, "First leg product ID, whose minimum value is 1.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.pseq_2 = ProtoField.new("Pseq 2", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.pseq2", ftypes.UINT16, nil, nil, nil, "Second leg product ID, where 0 means a single order.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.px_subtotal = ProtoField.new("Px Subtotal", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.pxsubtotal", ftypes.INT64, nil, nil, nil, "Cumulative weighted execution price, which divided by CumQty is the average price per contract.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.qty = ProtoField.new("Qty", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.qty", ftypes.UINT16, nil, nil, nil, "Order quantity.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.request_start_seq = ProtoField.new("Request Start Seq", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.requeststartseq", ftypes.UINT32, nil, nil, nil, "The start message No this time, entered as 0 for the Clearing member order and execution report Line and the TMPDC Session.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.reserved_12 = ProtoField.new("Reserved 12", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.reserved12", ftypes.BYTES, nil, nil, nil, "Reserved.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.reserved_13 = ProtoField.new("Reserved 13", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.reserved13", ftypes.BYTES, nil, nil, nil, "Make up field length.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.reserved_20 = ProtoField.new("Reserved 20", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.reserved20", ftypes.BYTES, nil, nil, nil, "Space.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.reserved_33 = ProtoField.new("Reserved 33", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.reserved33", ftypes.BYTES, nil, nil, nil, "Make up field length.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.reserved_8 = ProtoField.new("Reserved 8", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.reserved8", ftypes.BYTES, nil, nil, nil, "Reserved.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.root_symbol = ProtoField.new("Root Symbol", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.rootsymbol", ftypes.STRING, nil, nil, nil, "Product ID, referring to XP09.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.rpt_seq = ProtoField.new("Rpt Seq", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.rptseq", ftypes.UINT32, nil, nil, nil, "Report sequence No.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.rpt_session_id = ProtoField.new("Rpt Session Id", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.rptsessionid", ftypes.UINT16, nil, nil, nil, "Session ID of the session the report relates to.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.rpt_session_seq = ProtoField.new("Rpt Session Seq", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.rptsessionseq", ftypes.UINT32, nil, nil, nil, "Session serial No, the current session_seq where target_id is 4 and the session_seq of the original reporting session where it is 8 or 9.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.security_req_id = ProtoField.new("Security Req Id", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.securityreqid", ftypes.UINT32, nil, nil, nil, "Unique ID of a Security Definition Request.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.security_request_type = ProtoField.new("Security Request Type", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.securityrequesttype", ftypes.STRING, nil, nil, nil, "Type of Security Definition Request.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.session_id = ProtoField.new("Session Id", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.sessionid", ftypes.UINT16, nil, nil, nil, "Tcp connection session number, connection to the trading system being allowed only if fcm_id and session_id are provided together.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.side = ProtoField.new("Side", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.side", ftypes.UINT8, nil, nil, nil, "Buy/sell code.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.start_in_bound_num = ProtoField.new("Start In Bound Num", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.startinboundnum", ftypes.UINT32, nil, nil, nil, "Order message start No, assigned zero.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.status_code = ProtoField.new("Status Code", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.statuscode", ftypes.UINT8, nil, nil, nil, "Status code, referring to the Error Message Tables.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.strike_price = ProtoField.new("Strike Price", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.strikeprice", ftypes.UINT32, nil, nil, nil, "Strike price, which for options refers to the decimal places of the same root symbol in XP09 and for futures is filled with 0.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.sub_hdr = ProtoField.new("Sub Hdr", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.subhdr", ftypes.STRING, nil, nil, nil, "Tmp Expanded Message Header, which assigns different functionalities to a MessageType by defining additional subcategories for it")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.subscription_request_type = ProtoField.new("Subscription Request Type", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.subscriptionrequesttype", ftypes.UINT8, nil, nil, nil, "Status subscription type.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.symbol = ProtoField.new("Symbol", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.symbol", ftypes.STRING, nil, nil, nil, "Text product ID.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.symbol_num = ProtoField.new("Symbol Num", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.symbolnum", ftypes.STRING, nil, nil, nil, "Numeric product ID, naming a product by the number Taifex assigns it in each session")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.symbol_num_x = ProtoField.new("Symbol Num X", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.symbolnumx", ftypes.STRING, nil, nil, nil, "FLEX Numeric Single Product Serial number, naming a FLEX product by the serial number of the XP08 product and time flow group definition file")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.symbol_text = ProtoField.new("Symbol Text", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.symboltext", ftypes.STRING, nil, nil, nil, "Text product ID, naming a product by its Ascii character string symbol")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.symbol_txt_x = ProtoField.new("Symbol Txt X", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.symboltxtx", ftypes.STRING, nil, nil, nil, "FLEX Textual Single Product Symbol, naming a FLEX product by the product symbol of the XP08 product and time flow group definition file")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.symbol_type = ProtoField.new("Symbol Type", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.symboltype", ftypes.UINT8, nil, nil, nil, "Product ID format, 1 for a numeric and 2 for a text product ID.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.system_type = ProtoField.new("System Type", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.systemtype", ftypes.UINT8, nil, nil, nil, "System type, naming the market and the trading session.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.target_id = ProtoField.new("Target Id", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.targetid", ftypes.UINT8, nil, nil, nil, "Target ID, naming the report this message carries and the line it is sent on.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.time_in_force = ProtoField.new("Time In Force", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.timeinforce", ftypes.UINT8, nil, nil, nil, "Order condition.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.trade_req_id = ProtoField.new("Trade Req Id", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.tradereqid", ftypes.UINT16, nil, nil, nil, "Status request No, corresponding to the TradeReqID of R12.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.trade_status = ProtoField.new("Trade Status", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.tradestatus", ftypes.UINT8, nil, nil, nil, "Trade status, referring to Trade Session Status.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.transact_time_msg_time_utc = ProtoField.new("Transact Time Msg Time", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.transacttimemsgtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Tmp time format, the seconds since the epoch and the thousandth of a second")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.transact_time_msg_time = ProtoField.new("Transact Time Msg Time", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.transacttimemsgtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Tmp time format, the seconds since the epoch and the thousandth of a second")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.transact_time_msg_time_x_utc = ProtoField.new("Transact Time Msg Time X", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.transacttimemsgtimex.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Tmp Expanded Time Format, the seconds since the epoch and the billionth of a second, which the FLEX reports carry in place of msg_time")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.transact_time_msg_time_x = ProtoField.new("Transact Time Msg Time X", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.transacttimemsgtimex", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Tmp Expanded Time Format, the seconds since the epoch and the billionth of a second, which the FLEX reports carry in place of msg_time")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.type = ProtoField.new("Type", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.type", ftypes.STRING, nil, nil, nil, "Type of the product the definition is requested for.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.uniq_id = ProtoField.new("Uniq Id", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.uniqid", ftypes.UINT32, nil, nil, nil, "Unique ID, a system unique No assigned to the order reply of each order.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.user_define = ProtoField.new("User Define", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.userdefine", ftypes.STRING, nil, nil, nil, "FCM defined variable, which the trading system updates in the order status when it adds, cancels or changes an order.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.version = ProtoField.new("Version", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.version", ftypes.UINT8, nil, nil, nil, "Version, indicating the message version, with 1 denoting the use of the new FLEX message.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.wide_status_code = ProtoField.new("Wide Status Code", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.widestatuscode", ftypes.UINT16, nil, nil, nil, "Status code, referring to the Error Message Table.")

-- Taifex TaifexDerivatives OrderEntry Tmp 2.18.8 Framing
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.hdr = ProtoField.new("Hdr", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.hdr", ftypes.STRING, nil, nil, nil, "Tmp Common message header, carried by every Tmp message")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.tmp_message = ProtoField.new("Tmp Message", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.tmpmessage", ftypes.STRING, nil, nil, nil, "Taifex Tmp Tcp Message, a common message header, a message body and a one byte check sum")

-- Taifex TaifexDerivatives OrderEntry 2.18.8 Application Messages
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.activate_application_system_confirmed_message = ProtoField.new("Activate Application System Confirmed Message", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.activateapplicationsystemconfirmedmessage", ftypes.STRING, nil, nil, nil, "Activate application system confirmed, from which Taifex calculates the round trip time of the L50 message to determine the maximum peak flow per second.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.activate_application_system_message = ProtoField.new("Activate Application System Message", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.activateapplicationsystemmessage", ftypes.STRING, nil, nil, nil, "Activate application system, sent by Taifex to the futures commission merchant.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.bulletin_report_message = ProtoField.new("Bulletin Report Message", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.bulletinreportmessage", ftypes.STRING, nil, nil, nil, "Bulletin news and file ready notice, which Taifex sends to report a bulletin or to notify the futures commission merchant that a file is ready.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.bulletin_request_message = ProtoField.new("Bulletin Request Message", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.bulletinrequestmessage", ftypes.STRING, nil, nil, nil, "Bulletin request, with which the futures commission merchant requests a file from Taifex, one request per session in ten seconds.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.condensed_version_order_status_report_message = ProtoField.new("Condensed Version Order Status Report Message", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.condensedversionorderstatusreportmessage", ftypes.STRING, nil, nil, nil, "Order status report in its condensed version, which a session receives in place of R02 and R32 when it entered 6 in the ap_code of its request logon.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.confirm_connection_message = ProtoField.new("Confirm Connection Message", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.confirmconnectionmessage", ftypes.STRING, nil, nil, nil, "Confirm connection message, which either party sends when no new message has arrived from the other after the number of seconds set in the HeartBtInt field of L50.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.connection_confirmed_message = ProtoField.new("Connection Confirmed Message", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.connectionconfirmedmessage", ftypes.STRING, nil, nil, nil, "Connection confirmed message, with which a party answers the confirm connection message of the other.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.error_report_message = ProtoField.new("Error Report Message", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.errorreportmessage", ftypes.STRING, nil, nil, nil, "Error report, with which Taifex rejects an order, quote or inquiry the futures commission merchant sent.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.execution_report_including_head_office_and_branch_offices_message = ProtoField.new("Execution Report Including Head Office And Branch Offices Message", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.executionreportincludingheadofficeandbranchofficesmessage", ftypes.STRING, nil, nil, nil, "Execution report including head office and branch offices, which carries the executions of every protocol and neither the order response nor a deletion or decrease.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.final_sequential_number_notification_for_group_message = ProtoField.new("Final Sequential Number Notification For Group Message", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.finalsequentialnumbernotificationforgroupmessage", ftypes.STRING, nil, nil, nil, "Final Sequential Number Notification Message for Group, transmitting the group's last report sequence number to the futures commission merchant.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.flex_bulletin_report_message = ProtoField.new("Flex Bulletin Report Message", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.flexbulletinreportmessage", ftypes.STRING, nil, nil, nil, "FLEX bulletin news and file ready notice, which Taifex sends to report a FLEX bulletin or to notify the futures commission merchant that a FLEX file is ready.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.flex_bulletin_request_message = ProtoField.new("Flex Bulletin Request Message", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.flexbulletinrequestmessage", ftypes.STRING, nil, nil, nil, "FLEX Bulletin request, with which the futures commission merchant requests a FLEX file from Taifex, one request per session in ten seconds.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.flex_error_report_message = ProtoField.new("Flex Error Report Message", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.flexerrorreportmessage", ftypes.STRING, nil, nil, nil, "FLEX Error Report, with which Taifex rejects a FLEX order, quote or inquiry.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.flex_order_input_single_message = ProtoField.new("Flex Order Input Single Message", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.flexorderinputsinglemessage", ftypes.STRING, nil, nil, nil, "FLEX Order input, sent by the futures commission merchant to Taifex and not accepted if the L20 version is 0.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.flex_order_status_report_message = ProtoField.new("Flex Order Status Report Message", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.flexorderstatusreportmessage", ftypes.STRING, nil, nil, nil, "FLEX Order status report, with which Taifex answers a FLEX order input and reports each execution against it, and which is not reported if the L20 version is 0.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.flex_price_inquiry_input_message = ProtoField.new("Flex Price Inquiry Input Message", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.flexpriceinquiryinputmessage", ftypes.STRING, nil, nil, nil, "FLEX Price inquiry input, sent by the futures commission merchant to Taifex.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.flex_price_inquiry_reply_message = ProtoField.new("Flex Price Inquiry Reply Message", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.flexpriceinquiryreplymessage", ftypes.STRING, nil, nil, nil, "FLEX Price inquiry reply, with which Taifex answers a FLEX price inquiry input.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.flex_product_definition_message = ProtoField.new("Flex Product Definition Message", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.flexproductdefinitionmessage", ftypes.STRING, nil, nil, nil, "FLEX Product Definition message, with which Taifex answers a FLEX Product Definition request.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.flex_product_definition_request_message = ProtoField.new("Flex Product Definition Request Message", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.flexproductdefinitionrequestmessage", ftypes.STRING, nil, nil, nil, "FLEX Product Definition request message, which the futures commission merchant submits through the order and execution report line and Taifex answers with RX20.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.flex_quote_input_message = ProtoField.new("Flex Quote Input Message", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.flexquoteinputmessage", ftypes.STRING, nil, nil, nil, "FLEX Quote input, sent by a market maker to Taifex.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.logon_notice_message = ProtoField.new("Logon Notice Message", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.logonnoticemessage", ftypes.STRING, nil, nil, nil, "Logon notice message, carrying the sequence No of the last message Taifex sent the futures commission merchant in the session.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.logout_confirmed_message = ProtoField.new("Logout Confirmed Message", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.logoutconfirmedmessage", ftypes.STRING, nil, nil, nil, "Logout confirmed message, sent by Taifex to the futures commission merchant.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.logout_message = ProtoField.new("Logout Message", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.logoutmessage", ftypes.BYTES, nil, nil, nil, "Logout message, sent by the futures commission merchant to Taifex, and carrying no field of its own beyond the common message header and the check sum.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.order_input_long_format_message = ProtoField.new("Order Input Long Format Message", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.orderinputlongformatmessage", ftypes.STRING, nil, nil, nil, "Order input, sent by the futures commission merchant to Taifex to add, cancel, decrease, reprice or query an order, naming its product in the long product format.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.order_input_message = ProtoField.new("Order Input Message", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.orderinputmessage", ftypes.STRING, nil, nil, nil, "Order input, sent by the futures commission merchant to Taifex to add, cancel, decrease, reprice or query an order, naming its product in the short product format.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.order_status_report_long_format_message = ProtoField.new("Order Status Report Long Format Message", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.orderstatusreportlongformatmessage", ftypes.STRING, nil, nil, nil, "Order status report, with which Taifex answers an order input and reports each execution against it, naming its product in the long product format.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.order_status_report_message = ProtoField.new("Order Status Report Message", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.orderstatusreportmessage", ftypes.STRING, nil, nil, nil, "Order status report, with which Taifex answers an order input and reports each execution against it, naming its product in the short product format.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.price_inquiry_input_long_format_message = ProtoField.new("Price Inquiry Input Long Format Message", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.priceinquiryinputlongformatmessage", ftypes.STRING, nil, nil, nil, "Price inquiry input, sent by the futures commission merchant to Taifex, naming its product in the long product format.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.price_inquiry_input_message = ProtoField.new("Price Inquiry Input Message", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.priceinquiryinputmessage", ftypes.STRING, nil, nil, nil, "Price inquiry input, sent by the futures commission merchant to Taifex, naming its product in the short product format.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.price_inquiry_reply_long_format_message = ProtoField.new("Price Inquiry Reply Long Format Message", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.priceinquiryreplylongformatmessage", ftypes.STRING, nil, nil, nil, "Price inquiry reply, with which Taifex answers a price inquiry input, naming its product in the long product format.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.price_inquiry_reply_message = ProtoField.new("Price Inquiry Reply Message", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.priceinquiryreplymessage", ftypes.STRING, nil, nil, nil, "Price inquiry reply, with which Taifex answers a price inquiry input, naming its product in the short product format.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.quote_input_long_format_message = ProtoField.new("Quote Input Long Format Message", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.quoteinputlongformatmessage", ftypes.STRING, nil, nil, nil, "Quote input, sent by a market maker to Taifex to add, cancel, decrease, reprice one side of or query a quote, naming its product in the long product format.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.quote_input_message = ProtoField.new("Quote Input Message", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.quoteinputmessage", ftypes.STRING, nil, nil, nil, "Quote input, sent by a market maker to Taifex to add, cancel, decrease, reprice one side of or query a quote, naming its product in the short product format.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.request_for_supplementary_flex_group_report_message = ProtoField.new("Request For Supplementary Flex Group Report Message", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.requestforsupplementaryflexgroupreportmessage", ftypes.STRING, nil, nil, nil, "Request for supplementary FLEX group report message, with which the futures commission merchant requests the group messages from request_start_seq plus one to end_out_bound_num.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.request_logon_message = ProtoField.new("Request Logon Message", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.requestlogonmessage", ftypes.STRING, nil, nil, nil, "Request logon, sent by the futures commission merchant to Taifex with the start sequence of the messages it requests Taifex to resend.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.resend_report_confirmed_message = ProtoField.new("Resend Report Confirmed Message", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.resendreportconfirmedmessage", ftypes.STRING, nil, nil, nil, "Resend report message confirmed, sent by the futures commission merchant to Taifex.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.resend_report_message = ProtoField.new("Resend Report Message", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.resendreportmessage", ftypes.STRING, nil, nil, nil, "Resend report message, carrying the messages in the interval between request_start_seq+1 and end_out_bound_num.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.send_flex_group_report_resend_message = ProtoField.new("Send Flex Group Report Resend Message", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.sendflexgroupreportresendmessage", ftypes.STRING, nil, nil, nil, "Send FLEX group report resend message, which carries the group report messages between request_start_seq plus one and end_out_bound_num, split across several messages where they exceed one message.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.system_notification_message = ProtoField.new("System Notification Message", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.systemnotificationmessage", ftypes.STRING, nil, nil, nil, "System notification, which Taifex sends on its own initiative and for which the futures commission merchant need not apply.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.system_setting_message = ProtoField.new("System Setting Message", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.systemsettingmessage", ftypes.STRING, nil, nil, nil, "System setting, with which the futures commission merchant requests a setting such as the Kill Switch.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.temporary_suspension_of_supplementary_flex_group_report_message = ProtoField.new("Temporary Suspension Of Supplementary Flex Group Report Message", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.temporarysuspensionofsupplementaryflexgroupreportmessage", ftypes.STRING, nil, nil, nil, "Temporary suspension of supplementary FLEX group report message, with which the futures commission merchant pauses the supplementation of a partition.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.trade_session_status_report_message = ProtoField.new("Trade Session Status Report Message", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.tradesessionstatusreportmessage", ftypes.STRING, nil, nil, nil, "Trade session status report, with which Taifex answers a trade session status request and reports each subsequent change of status.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.trade_session_status_request_message = ProtoField.new("Trade Session Status Request Message", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.tradesessionstatusrequestmessage", ftypes.STRING, nil, nil, nil, "Trade session status request, with which a futures commission merchant queries the trade session status and determines whether the trading system is halted.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.wake_up_call_confirmed_message = ProtoField.new("Wake Up Call Confirmed Message", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.wakeupcallconfirmedmessage", ftypes.STRING, nil, nil, nil, "Wake up call confirmed message, sent by the futures commission merchant to Taifex.")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.wake_up_call_message = ProtoField.new("Wake Up Call Message", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.wakeupcallmessage", ftypes.STRING, nil, nil, nil, "Wake up call message, which either Taifex or the futures commission merchant may initiate in the logon phase of the Link Subsystem.")

-- Taifex TaifexDerivatives OrderEntry Tmp 2.18.8 Generated Fields
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.both_leg_pxs_index = ProtoField.new("Both Leg Pxs Index", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.bothlegpxsindex", ftypes.UINT16)
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.both_leg_qtys_index = ProtoField.new("Both Leg Qtys Index", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.bothlegqtysindex", ftypes.UINT16)
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.both_leg_sides_index = ProtoField.new("Both Leg Sides Index", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.bothlegsidesindex", ftypes.UINT16)
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.leg_entry_num_index = ProtoField.new("Leg Entry Num Index", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.legentrynumindex", ftypes.UINT16)
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.leg_entry_txt_index = ProtoField.new("Leg Entry Txt Index", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.legentrytxtindex", ftypes.UINT16)
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.leg_report_num_index = ProtoField.new("Leg Report Num Index", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.legreportnumindex", ftypes.UINT16)
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.leg_report_txt_index = ProtoField.new("Leg Report Txt Index", "taifex.taifexderivatives.orderentry.tmp.v2.18.8.legreporttxtindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.experts.msg_length_too_small = ProtoExpert.new("taifex.taifexderivatives.orderentry.tmp.v2.18.8.msglengthtoosmall", "Msg Length too small to reach the end of its Hdr", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Taifex TaifexDerivatives OrderEntry Tmp 2.18.8 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
taifex_taifexderivatives_orderentry_tmp_v2_18_8.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Taifex TaifexDerivatives OrderEntry Tmp 2.18.8 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.repeating_groups = true
show.padding = false
show.indexes = true

-- Register Taifex TaifexDerivatives OrderEntry Tmp 2.18.8 Show Options
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.prefs.show_application_messages then
    show.application_messages = omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.prefs.show_application_messages
  end
  if show.headers ~= omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.prefs.show_headers then
    show.headers = omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.prefs.show_headers
  end
  if show.padding ~= omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.prefs.show_padding then
    show.padding = omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.prefs.show_padding
  end
  if show.repeating_groups ~= omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.prefs.show_repeating_groups then
    show.repeating_groups = omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.prefs.show_repeating_groups
  end
  if show.structs ~= omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.prefs.show_structs then
    show.structs = omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.prefs.show_structs
  end
  if show.indexes ~= omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.prefs.show_indexes then
    show.indexes = omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.prefs.show_indexes
  end
  if taifex_taifexderivatives_orderentry_tmp_v2_18_8.timestamp_format ~= omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.prefs.timestamp_format then
    taifex_taifexderivatives_orderentry_tmp_v2_18_8.timestamp_format = omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.prefs.timestamp_format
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
-- Taifex TaifexDerivatives OrderEntry Tmp 2.18.8 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Ap Code: Application system code, naming the line the session joins.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.ap_code = {}

-- Size: Ap Code
taifex_taifexderivatives_orderentry_tmp_v2_18_8.ap_code.size = 1

-- Parse: Ap Code
taifex_taifexderivatives_orderentry_tmp_v2_18_8.ap_code.parse = TvbRange.uint

-- Display: Ap Code
taifex_taifexderivatives_orderentry_tmp_v2_18_8.ap_code.labels = {
  [4] = "Ap Code: Fcm Order Transaction (4)",
  [6] = "Ap Code: Fcm Condensed Version Order Transaction (6)",
  [7] = "Ap Code: Tmpdc Session (7)",
  [8] = "Ap Code: Clearing Member Order Transaction Report (8)",
}

taifex_taifexderivatives_orderentry_tmp_v2_18_8.ap_code.display = function(value)
  return taifex_taifexderivatives_orderentry_tmp_v2_18_8.ap_code.labels[value] or "Ap Code: Unknown("..value..")"
end

-- Dissect: Ap Code
taifex_taifexderivatives_orderentry_tmp_v2_18_8.ap_code.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.ap_code.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.ap_code.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.ap_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.ap_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Append No: Appended check value, a three-digit random number the futures commission merchant is
-- asked to include in its logon message for the calculation of KEY-VALUE.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.append_no = {}

-- Size: Append No
taifex_taifexderivatives_orderentry_tmp_v2_18_8.append_no.size = 2

-- Parse: Append No
taifex_taifexderivatives_orderentry_tmp_v2_18_8.append_no.parse = TvbRange.uint

-- Display: Append No
taifex_taifexderivatives_orderentry_tmp_v2_18_8.append_no.display = function(value)
  return "Append No: "..value
end

-- Dissect: Append No
taifex_taifexderivatives_orderentry_tmp_v2_18_8.append_no.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.append_no.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.append_no.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.append_no.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.append_no, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Application Type: Application type, naming who applies for the product definition.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.application_type = {}

-- Size: Application Type
taifex_taifexderivatives_orderentry_tmp_v2_18_8.application_type.size = 1

-- Parse: Application Type
taifex_taifexderivatives_orderentry_tmp_v2_18_8.application_type.parse = TvbRange.string

-- Display: Application Type
taifex_taifexderivatives_orderentry_tmp_v2_18_8.application_type.labels = {
  ["1"] = "Application Type: Traders Delegated Application (1)",
  ["2"] = "Application Type: Proprietary Traders Self Application (2)",
  ["3"] = "Application Type: Fcms Self Application (3)",
}

taifex_taifexderivatives_orderentry_tmp_v2_18_8.application_type.display = function(value)
  return taifex_taifexderivatives_orderentry_tmp_v2_18_8.application_type.labels[value] or "Application Type: Unknown("..value..")"
end

-- Dissect: Application Type
taifex_taifexderivatives_orderentry_tmp_v2_18_8.application_type.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.application_type.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.application_type.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.application_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.application_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Before Qty: Remaining order quantity before match.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.before_qty = {}

-- Size: Before Qty
taifex_taifexderivatives_orderentry_tmp_v2_18_8.before_qty.size = 2

-- Parse: Before Qty
taifex_taifexderivatives_orderentry_tmp_v2_18_8.before_qty.parse = TvbRange.uint

-- Display: Before Qty
taifex_taifexderivatives_orderentry_tmp_v2_18_8.before_qty.display = function(value)
  return "Before Qty: "..value
end

-- Dissect: Before Qty
taifex_taifexderivatives_orderentry_tmp_v2_18_8.before_qty.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.before_qty.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.before_qty.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.before_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.before_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Px: Buy order price, an integer whose number of decimal digits is the Decimal_Locator of the
-- product definition file.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.bid_px = {}

-- Size: Bid Px
taifex_taifexderivatives_orderentry_tmp_v2_18_8.bid_px.size = 4

-- Parse: Bid Px
taifex_taifexderivatives_orderentry_tmp_v2_18_8.bid_px.parse = TvbRange.int

-- Display: Bid Px
taifex_taifexderivatives_orderentry_tmp_v2_18_8.bid_px.display = function(value)
  return "Bid Px: "..value
end

-- Dissect: Bid Px
taifex_taifexderivatives_orderentry_tmp_v2_18_8.bid_px.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.bid_px.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.bid_px.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.bid_px.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.bid_px, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Size: Buy quantity.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.bid_size = {}

-- Size: Bid Size
taifex_taifexderivatives_orderentry_tmp_v2_18_8.bid_size.size = 2

-- Parse: Bid Size
taifex_taifexderivatives_orderentry_tmp_v2_18_8.bid_size.parse = TvbRange.uint

-- Display: Bid Size
taifex_taifexderivatives_orderentry_tmp_v2_18_8.bid_size.display = function(value)
  return "Bid Size: "..value
end

-- Dissect: Bid Size
taifex_taifexderivatives_orderentry_tmp_v2_18_8.bid_size.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.bid_size.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.bid_size.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.bid_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.bid_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Both Leg Pxs: Execution price for both legs.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.both_leg_pxs = {}

-- Size: Both Leg Pxs
taifex_taifexderivatives_orderentry_tmp_v2_18_8.both_leg_pxs.size = 4

-- Parse: Both Leg Pxs
taifex_taifexderivatives_orderentry_tmp_v2_18_8.both_leg_pxs.parse = TvbRange.int

-- Display: Both Leg Pxs
taifex_taifexderivatives_orderentry_tmp_v2_18_8.both_leg_pxs.display = function(value)
  return "Both Leg Pxs: "..value
end

-- Dissect: Both Leg Pxs
taifex_taifexderivatives_orderentry_tmp_v2_18_8.both_leg_pxs.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.both_leg_pxs.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.both_leg_pxs.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.both_leg_pxs.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.both_leg_pxs, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Both Leg Qtys: Quantity executed for both legs.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.both_leg_qtys = {}

-- Size: Both Leg Qtys
taifex_taifexderivatives_orderentry_tmp_v2_18_8.both_leg_qtys.size = 2

-- Parse: Both Leg Qtys
taifex_taifexderivatives_orderentry_tmp_v2_18_8.both_leg_qtys.parse = TvbRange.uint

-- Display: Both Leg Qtys
taifex_taifexderivatives_orderentry_tmp_v2_18_8.both_leg_qtys.display = function(value)
  return "Both Leg Qtys: "..value
end

-- Dissect: Both Leg Qtys
taifex_taifexderivatives_orderentry_tmp_v2_18_8.both_leg_qtys.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.both_leg_qtys.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.both_leg_qtys.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.both_leg_qtys.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.both_leg_qtys, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Both Leg Sides: Buy/sell code for both legs, where 0 in the first element means a single order.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.both_leg_sides = {}

-- Size: Both Leg Sides
taifex_taifexderivatives_orderentry_tmp_v2_18_8.both_leg_sides.size = 1

-- Parse: Both Leg Sides
taifex_taifexderivatives_orderentry_tmp_v2_18_8.both_leg_sides.parse = TvbRange.uint

-- Display: Both Leg Sides
taifex_taifexderivatives_orderentry_tmp_v2_18_8.both_leg_sides.labels = {
  [0] = "Both Leg Sides: Single Order (0)",
  [1] = "Both Leg Sides: Buy (1)",
  [2] = "Both Leg Sides: Sell (2)",
}

taifex_taifexderivatives_orderentry_tmp_v2_18_8.both_leg_sides.display = function(value)
  return taifex_taifexderivatives_orderentry_tmp_v2_18_8.both_leg_sides.labels[value] or "Both Leg Sides: Unknown("..value..")"
end

-- Dissect: Both Leg Sides
taifex_taifexderivatives_orderentry_tmp_v2_18_8.both_leg_sides.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.both_leg_sides.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.both_leg_sides.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.both_leg_sides.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.both_leg_sides, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bulletin Req Id: Bulletin request No, of which only the file request, value 0, is currently
-- allowed.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_req_id = {}

-- Size: Bulletin Req Id
taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_req_id.size = 4

-- Parse: Bulletin Req Id
taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_req_id.parse = TvbRange.uint

-- Display: Bulletin Req Id
taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_req_id.labels = {
  [0] = "Bulletin Req Id: File Request (0)",
}

taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_req_id.display = function(value)
  return taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_req_id.labels[value] or "Bulletin Req Id: Unknown("..value..")"
end

-- Dissect: Bulletin Req Id
taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_req_id.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_req_id.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_req_id.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_req_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.bulletin_req_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bulletin Seq: Bulletin No, which is 0 for a file ready notice and other than 0 for a bulletin
-- message.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_seq = {}

-- Size: Bulletin Seq
taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_seq.size = 4

-- Parse: Bulletin Seq
taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_seq.parse = TvbRange.uint

-- Display: Bulletin Seq
taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_seq.display = function(value)
  return "Bulletin Seq: "..value
end

-- Dissect: Bulletin Seq
taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_seq.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_seq.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_seq.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_seq.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.bulletin_seq, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Call Put Code: Call/put option code, left blank for futures.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.call_put_code = {}

-- Size: Call Put Code
taifex_taifexderivatives_orderentry_tmp_v2_18_8.call_put_code.size = 1

-- Parse: Call Put Code
taifex_taifexderivatives_orderentry_tmp_v2_18_8.call_put_code.parse = TvbRange.string

-- Display: Call Put Code
taifex_taifexderivatives_orderentry_tmp_v2_18_8.call_put_code.labels = {
  ["C"] = "Call Put Code: Call (C)",
  ["P"] = "Call Put Code: Put (P)",
}

taifex_taifexderivatives_orderentry_tmp_v2_18_8.call_put_code.display = function(value)
  return taifex_taifexderivatives_orderentry_tmp_v2_18_8.call_put_code.labels[value] or "Call Put Code: Unknown("..value..")"
end

-- Dissect: Call Put Code
taifex_taifexderivatives_orderentry_tmp_v2_18_8.call_put_code.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.call_put_code.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.call_put_code.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.call_put_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.call_put_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cancel Order Sec: Reject order second on an order line, and the reply data per second in units of
-- 100 on a TMPCM or TMPDC session.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.cancel_order_sec = {}

-- Size: Cancel Order Sec
taifex_taifexderivatives_orderentry_tmp_v2_18_8.cancel_order_sec.size = 1

-- Parse: Cancel Order Sec
taifex_taifexderivatives_orderentry_tmp_v2_18_8.cancel_order_sec.parse = TvbRange.uint

-- Display: Cancel Order Sec
taifex_taifexderivatives_orderentry_tmp_v2_18_8.cancel_order_sec.display = function(value)
  return "Cancel Order Sec: "..value
end

-- Dissect: Cancel Order Sec
taifex_taifexderivatives_orderentry_tmp_v2_18_8.cancel_order_sec.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.cancel_order_sec.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.cancel_order_sec.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.cancel_order_sec.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.cancel_order_sec, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Check Sum: Check sum, the remainder of the sum of the binary values of every byte from the
-- front-end field up to the field right before the CheckSum field divided by 256

taifex_taifexderivatives_orderentry_tmp_v2_18_8.check_sum = {}

-- Size: Check Sum
taifex_taifexderivatives_orderentry_tmp_v2_18_8.check_sum.size = 1

-- Parse: Check Sum
taifex_taifexderivatives_orderentry_tmp_v2_18_8.check_sum.parse = TvbRange.uint

-- Display: Check Sum
taifex_taifexderivatives_orderentry_tmp_v2_18_8.check_sum.display = function(value)
  return "Check Sum: "..value
end

-- Dissect: Check Sum
taifex_taifexderivatives_orderentry_tmp_v2_18_8.check_sum.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.check_sum.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.check_sum.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.check_sum.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.check_sum, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cm Id: Clearing member ID, read from the FCM ID Mapping File P06.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.cm_id = {}

-- Size: Cm Id
taifex_taifexderivatives_orderentry_tmp_v2_18_8.cm_id.size = 2

-- Parse: Cm Id
taifex_taifexderivatives_orderentry_tmp_v2_18_8.cm_id.parse = TvbRange.uint

-- Display: Cm Id
taifex_taifexderivatives_orderentry_tmp_v2_18_8.cm_id.display = function(value)
  return "Cm Id: "..value
end

-- Dissect: Cm Id
taifex_taifexderivatives_orderentry_tmp_v2_18_8.cm_id.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.cm_id.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.cm_id.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.cm_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.cm_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Comb Op: ID of multi-leg order.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.comb_op = {}

-- Size: Comb Op
taifex_taifexderivatives_orderentry_tmp_v2_18_8.comb_op.size = 1

-- Parse: Comb Op
taifex_taifexderivatives_orderentry_tmp_v2_18_8.comb_op.parse = TvbRange.uint

-- Display: Comb Op
taifex_taifexderivatives_orderentry_tmp_v2_18_8.comb_op.labels = {
  [0] = "Comb Op: Single Order (0)",
  [1] = "Comb Op: Price Spread (1)",
  [2] = "Comb Op: Time Spread (2)",
  [3] = "Comb Op: Straddle (3)",
  [4] = "Comb Op: Strangle (4)",
  [5] = "Comb Op: Conversion And Reversals (5)",
}

taifex_taifexderivatives_orderentry_tmp_v2_18_8.comb_op.display = function(value)
  return taifex_taifexderivatives_orderentry_tmp_v2_18_8.comb_op.labels[value] or "Comb Op: Unknown("..value..")"
end

-- Dissect: Comb Op
taifex_taifexderivatives_orderentry_tmp_v2_18_8.comb_op.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.comb_op.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.comb_op.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.comb_op.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.comb_op, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contract Date: Contract date, in the form yyyymmdd.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.contract_date = {}

-- Size: Contract Date
taifex_taifexderivatives_orderentry_tmp_v2_18_8.contract_date.size = 8

-- Display: Contract Date
taifex_taifexderivatives_orderentry_tmp_v2_18_8.contract_date.display = function(value)
  if #value < 8 then
    return "Contract Date: "..value
  end

  return "Contract Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Contract Date
taifex_taifexderivatives_orderentry_tmp_v2_18_8.contract_date.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.contract_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.contract_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.contract_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cum Qty: Total quantity executed.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.cum_qty = {}

-- Size: Cum Qty
taifex_taifexderivatives_orderentry_tmp_v2_18_8.cum_qty.size = 2

-- Parse: Cum Qty
taifex_taifexderivatives_orderentry_tmp_v2_18_8.cum_qty.parse = TvbRange.uint

-- Display: Cum Qty
taifex_taifexderivatives_orderentry_tmp_v2_18_8.cum_qty.display = function(value)
  return "Cum Qty: "..value
end

-- Dissect: Cum Qty
taifex_taifexderivatives_orderentry_tmp_v2_18_8.cum_qty.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.cum_qty.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.cum_qty.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.cum_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.cum_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Data Char Hdr Msg Length 15: Data, of variable length, defined per FUNCTION-TYPE and
-- FUNCTION-CODE by the definition of the data field in R17.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.data_char_hdr_msg_length_15 = {}

-- Display: Data Char Hdr Msg Length 15
taifex_taifexderivatives_orderentry_tmp_v2_18_8.data_char_hdr_msg_length_15.display = function(value)
  return "Data Char Hdr Msg Length 15: "..value
end

-- Dissect runtime sized field: Data Char Hdr Msg Length 15
taifex_taifexderivatives_orderentry_tmp_v2_18_8.data_char_hdr_msg_length_15.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.data_char_hdr_msg_length_15.display(value, packet, parent, size)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.data_char_hdr_msg_length_15, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Data Char Hdr Msg Length 151: Data, of variable length, defined per FUNCTION-TYPE and
-- FUNCTION-CODE.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.data_char_hdr_msg_length_151 = {}

-- Display: Data Char Hdr Msg Length 151
taifex_taifexderivatives_orderentry_tmp_v2_18_8.data_char_hdr_msg_length_151.display = function(value)
  return "Data Char Hdr Msg Length 151: "..value
end

-- Dissect runtime sized field: Data Char Hdr Msg Length 151
taifex_taifexderivatives_orderentry_tmp_v2_18_8.data_char_hdr_msg_length_151.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.data_char_hdr_msg_length_151.display(value, packet, parent, size)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.data_char_hdr_msg_length_151, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Data Char Hdr Msg Length 1515: Bulletin data, of variable length, defined per file by the
-- definition of the data field in RX13.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.data_char_hdr_msg_length_1515 = {}

-- Display: Data Char Hdr Msg Length 1515
taifex_taifexderivatives_orderentry_tmp_v2_18_8.data_char_hdr_msg_length_1515.display = function(value)
  return "Data Char Hdr Msg Length 1515: "..value
end

-- Dissect runtime sized field: Data Char Hdr Msg Length 1515
taifex_taifexderivatives_orderentry_tmp_v2_18_8.data_char_hdr_msg_length_1515.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.data_char_hdr_msg_length_1515.display(value, packet, parent, size)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.data_char_hdr_msg_length_1515, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Data Char Hdr Msg Length 1516: Bulletin information, of variable length, which carries the
-- original R13 data content where the R13 message has errors.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.data_char_hdr_msg_length_1516 = {}

-- Display: Data Char Hdr Msg Length 1516
taifex_taifexderivatives_orderentry_tmp_v2_18_8.data_char_hdr_msg_length_1516.display = function(value)
  return "Data Char Hdr Msg Length 1516: "..value
end

-- Dissect runtime sized field: Data Char Hdr Msg Length 1516
taifex_taifexderivatives_orderentry_tmp_v2_18_8.data_char_hdr_msg_length_1516.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.data_char_hdr_msg_length_1516.display(value, packet, parent, size)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.data_char_hdr_msg_length_1516, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Data Char Hdr Msg Length 1525: Bulletin information, of variable length, which carries the
-- original RX13 data content where the RX13 message has errors.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.data_char_hdr_msg_length_1525 = {}

-- Display: Data Char Hdr Msg Length 1525
taifex_taifexderivatives_orderentry_tmp_v2_18_8.data_char_hdr_msg_length_1525.display = function(value)
  return "Data Char Hdr Msg Length 1525: "..value
end

-- Dissect runtime sized field: Data Char Hdr Msg Length 1525
taifex_taifexderivatives_orderentry_tmp_v2_18_8.data_char_hdr_msg_length_1525.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.data_char_hdr_msg_length_1525.display(value, packet, parent, size)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.data_char_hdr_msg_length_1525, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Data Char Hdr Msg Length 159: Bulletin data, of variable length, defined per file by the
-- definition of the data field in R13.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.data_char_hdr_msg_length_159 = {}

-- Display: Data Char Hdr Msg Length 159
taifex_taifexderivatives_orderentry_tmp_v2_18_8.data_char_hdr_msg_length_159.display = function(value)
  return "Data Char Hdr Msg Length 159: "..value
end

-- Dissect runtime sized field: Data Char Hdr Msg Length 159
taifex_taifexderivatives_orderentry_tmp_v2_18_8.data_char_hdr_msg_length_159.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.data_char_hdr_msg_length_159.display(value, packet, parent, size)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.data_char_hdr_msg_length_159, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Data Uint 8 Hdr Msg Length 1514: Data, containing all messages between request_start_seq plus one
-- and end_out_bound_num.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.data_uint_8_hdr_msg_length_1514 = {}

-- Display: Data Uint 8 Hdr Msg Length 1514
taifex_taifexderivatives_orderentry_tmp_v2_18_8.data_uint_8_hdr_msg_length_1514.display = function(value)
  return "Data Uint 8 Hdr Msg Length 1514: "..value
end

-- Dissect runtime sized field: Data Uint 8 Hdr Msg Length 1514
taifex_taifexderivatives_orderentry_tmp_v2_18_8.data_uint_8_hdr_msg_length_1514.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:bytes():tohex(false, " ")
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.data_uint_8_hdr_msg_length_1514.display(value, packet, parent, size)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.data_uint_8_hdr_msg_length_1514, range, range:raw(), display)

  return offset + size, value
end

-- ***********************************************************************
-- Data Uint 8 Hdr Msg Length 156: Data, containing all messages between request_start_seq+1 and
-- end_out_bound_num.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.data_uint_8_hdr_msg_length_156 = {}

-- Display: Data Uint 8 Hdr Msg Length 156
taifex_taifexderivatives_orderentry_tmp_v2_18_8.data_uint_8_hdr_msg_length_156.display = function(value)
  return "Data Uint 8 Hdr Msg Length 156: "..value
end

-- Dissect runtime sized field: Data Uint 8 Hdr Msg Length 156
taifex_taifexderivatives_orderentry_tmp_v2_18_8.data_uint_8_hdr_msg_length_156.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:bytes():tohex(false, " ")
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.data_uint_8_hdr_msg_length_156.display(value, packet, parent, size)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.data_uint_8_hdr_msg_length_156, range, range:raw(), display)

  return offset + size, value
end

-- ***********************************************************************
-- Encrypt Method: Encryption method, 0 if unencrypted.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.encrypt_method = {}

-- Size: Encrypt Method
taifex_taifexderivatives_orderentry_tmp_v2_18_8.encrypt_method.size = 1

-- Parse: Encrypt Method
taifex_taifexderivatives_orderentry_tmp_v2_18_8.encrypt_method.parse = TvbRange.uint

-- Display: Encrypt Method
taifex_taifexderivatives_orderentry_tmp_v2_18_8.encrypt_method.labels = {
  [0] = "Encrypt Method: Unencrypted (0)",
}

taifex_taifexderivatives_orderentry_tmp_v2_18_8.encrypt_method.display = function(value)
  return taifex_taifexderivatives_orderentry_tmp_v2_18_8.encrypt_method.labels[value] or "Encrypt Method: Unknown("..value..")"
end

-- Dissect: Encrypt Method
taifex_taifexderivatives_orderentry_tmp_v2_18_8.encrypt_method.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.encrypt_method.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.encrypt_method.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.encrypt_method.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.encrypt_method, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- End Out Bound Num: The last end message No, the number of the last valid response message Taifex
-- sent the futures commission merchant.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.end_out_bound_num = {}

-- Size: End Out Bound Num
taifex_taifexderivatives_orderentry_tmp_v2_18_8.end_out_bound_num.size = 4

-- Parse: End Out Bound Num
taifex_taifexderivatives_orderentry_tmp_v2_18_8.end_out_bound_num.parse = TvbRange.uint

-- Display: End Out Bound Num
taifex_taifexderivatives_orderentry_tmp_v2_18_8.end_out_bound_num.display = function(value)
  return "End Out Bound Num: "..value
end

-- Dissect: End Out Bound Num
taifex_taifexderivatives_orderentry_tmp_v2_18_8.end_out_bound_num.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.end_out_bound_num.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.end_out_bound_num.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.end_out_bound_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.end_out_bound_num, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exec Type: Execution type.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.exec_type = {}

-- Size: Exec Type
taifex_taifexderivatives_orderentry_tmp_v2_18_8.exec_type.size = 1

-- Parse: Exec Type
taifex_taifexderivatives_orderentry_tmp_v2_18_8.exec_type.parse = TvbRange.string

-- Display: Exec Type
taifex_taifexderivatives_orderentry_tmp_v2_18_8.exec_type.labels = {
  ["0"] = "Exec Type: New (0)",
  ["4"] = "Exec Type: Cancel (4)",
  ["5"] = "Exec Type: Decrease (5)",
  ["6"] = "Exec Type: New And Execution Report (6)",
  ["F"] = "Exec Type: Execution Report (F)",
  ["I"] = "Exec Type: Query (I)",
  ["M"] = "Exec Type: Modify Price Replying To The Modifying Line (M)",
  ["m"] = "Exec Type: Modify Price Replying To The Original Line (m)",
}

taifex_taifexderivatives_orderentry_tmp_v2_18_8.exec_type.display = function(value)
  return taifex_taifexderivatives_orderentry_tmp_v2_18_8.exec_type.labels[value] or "Exec Type: Unknown("..value..")"
end

-- Dissect: Exec Type
taifex_taifexderivatives_orderentry_tmp_v2_18_8.exec_type.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.exec_type.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.exec_type.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.exec_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.exec_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expiry Type: Expiry type.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.expiry_type = {}

-- Size: Expiry Type
taifex_taifexderivatives_orderentry_tmp_v2_18_8.expiry_type.size = 1

-- Parse: Expiry Type
taifex_taifexderivatives_orderentry_tmp_v2_18_8.expiry_type.parse = TvbRange.string

-- Display: Expiry Type
taifex_taifexderivatives_orderentry_tmp_v2_18_8.expiry_type.labels = {
  ["X"] = "Expiry Type: Flexible European Style Exercise Cash Settlement (X)",
}

taifex_taifexderivatives_orderentry_tmp_v2_18_8.expiry_type.display = function(value)
  return taifex_taifexderivatives_orderentry_tmp_v2_18_8.expiry_type.labels[value] or "Expiry Type: Unknown("..value..")"
end

-- Dissect: Expiry Type
taifex_taifexderivatives_orderentry_tmp_v2_18_8.expiry_type.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.expiry_type.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.expiry_type.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.expiry_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.expiry_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Fcm Id: FCM ID, read from the FCM ID Mapping File P06.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_id = {}

-- Size: Fcm Id
taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_id.size = 2

-- Parse: Fcm Id
taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_id.parse = TvbRange.uint

-- Display: Fcm Id
taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_id.display = function(value)
  return "Fcm Id: "..value
end

-- Dissect: Fcm Id
taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_id.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_id.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_id.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.fcm_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Fcm Req Id: FCM request No, defined by the futures commission merchant and not to be 0.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_req_id = {}

-- Size: Fcm Req Id
taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_req_id.size = 4

-- Parse: Fcm Req Id
taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_req_id.parse = TvbRange.uint

-- Display: Fcm Req Id
taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_req_id.display = function(value)
  return "Fcm Req Id: "..value
end

-- Dissect: Fcm Req Id
taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_req_id.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_req_id.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_req_id.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_req_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.fcm_req_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- File Size: Total length of file sent.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.file_size = {}

-- Size: File Size
taifex_taifexderivatives_orderentry_tmp_v2_18_8.file_size.size = 4

-- Parse: File Size
taifex_taifexderivatives_orderentry_tmp_v2_18_8.file_size.parse = TvbRange.uint

-- Display: File Size
taifex_taifexderivatives_orderentry_tmp_v2_18_8.file_size.display = function(value)
  return "File Size: "..value
end

-- Dissect: File Size
taifex_taifexderivatives_orderentry_tmp_v2_18_8.file_size.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.file_size.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.file_size.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.file_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.file_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Flow Group No: Flow group No, which the futures commission merchant obtains from the Product and
-- Flow Group Definition File P08/PA8.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.flow_group_no = {}

-- Size: Flow Group No
taifex_taifexderivatives_orderentry_tmp_v2_18_8.flow_group_no.size = 1

-- Parse: Flow Group No
taifex_taifexderivatives_orderentry_tmp_v2_18_8.flow_group_no.parse = TvbRange.uint

-- Display: Flow Group No
taifex_taifexderivatives_orderentry_tmp_v2_18_8.flow_group_no.display = function(value)
  return "Flow Group No: "..value
end

-- Dissect: Flow Group No
taifex_taifexderivatives_orderentry_tmp_v2_18_8.flow_group_no.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.flow_group_no.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.flow_group_no.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.flow_group_no.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.flow_group_no, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Header Epoch S: Seconds since the epoch, the number of seconds from 1970/01/01 0:0 UTC

taifex_taifexderivatives_orderentry_tmp_v2_18_8.header_epoch_s = {}

-- Size: Header Epoch S
taifex_taifexderivatives_orderentry_tmp_v2_18_8.header_epoch_s.size = 4

-- Parse: Header Epoch S
taifex_taifexderivatives_orderentry_tmp_v2_18_8.header_epoch_s.parse = TvbRange.int

-- Dissect: Header Epoch S
taifex_taifexderivatives_orderentry_tmp_v2_18_8.header_epoch_s.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.header_epoch_s.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.header_epoch_s.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.header_epoch_s
  if taifex_taifexderivatives_orderentry_tmp_v2_18_8.timestamp_format == 3 then field = omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.header_epoch_s_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Header Ms: One thousandth of a second, the millisecond fraction of the second carried beside it

taifex_taifexderivatives_orderentry_tmp_v2_18_8.header_ms = {}

-- Size: Header Ms
taifex_taifexderivatives_orderentry_tmp_v2_18_8.header_ms.size = 2

-- Parse: Header Ms
taifex_taifexderivatives_orderentry_tmp_v2_18_8.header_ms.parse = TvbRange.uint

-- Display: Header Ms
taifex_taifexderivatives_orderentry_tmp_v2_18_8.header_ms.display = function(value)
  return "Header Ms: "..value
end

-- Dissect: Header Ms
taifex_taifexderivatives_orderentry_tmp_v2_18_8.header_ms.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.header_ms.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.header_ms.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.header_ms.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.header_ms, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Heart Bt Int: Seconds in synchronization, whose default is 30.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.heart_bt_int = {}

-- Size: Heart Bt Int
taifex_taifexderivatives_orderentry_tmp_v2_18_8.heart_bt_int.size = 1

-- Parse: Heart Bt Int
taifex_taifexderivatives_orderentry_tmp_v2_18_8.heart_bt_int.parse = TvbRange.uint

-- Display: Heart Bt Int
taifex_taifexderivatives_orderentry_tmp_v2_18_8.heart_bt_int.display = function(value)
  return "Heart Bt Int: "..value
end

-- Dissect: Heart Bt Int
taifex_taifexderivatives_orderentry_tmp_v2_18_8.heart_bt_int.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.heart_bt_int.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.heart_bt_int.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.heart_bt_int.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.heart_bt_int, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Info Source: Market data source, a Vendor Code for a vendor and 999 for the futures commission
-- merchant.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.info_source = {}

-- Size: Info Source
taifex_taifexderivatives_orderentry_tmp_v2_18_8.info_source.size = 3

-- Parse: Info Source
taifex_taifexderivatives_orderentry_tmp_v2_18_8.info_source.parse = TvbRange.string

-- Display: Info Source
taifex_taifexderivatives_orderentry_tmp_v2_18_8.info_source.display = function(value)
  return "Info Source: "..value
end

-- Dissect: Info Source
taifex_taifexderivatives_orderentry_tmp_v2_18_8.info_source.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.info_source.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.info_source.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.info_source.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.info_source, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Investor Acno: Investor account No.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_acno = {}

-- Size: Investor Acno
taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_acno.size = 4

-- Parse: Investor Acno
taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_acno.parse = TvbRange.uint

-- Display: Investor Acno
taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_acno.display = function(value)
  return "Investor Acno: "..value
end

-- Dissect: Investor Acno
taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_acno.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_acno.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_acno.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_acno.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.investor_acno, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Investor Flag: Investor ID code.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_flag = {}

-- Size: Investor Flag
taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_flag.size = 1

-- Parse: Investor Flag
taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_flag.parse = TvbRange.string

-- Display: Investor Flag
taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_flag.display = function(value)
  return "Investor Flag: "..value
end

-- Dissect: Investor Flag
taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_flag.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_flag.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_flag.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.investor_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Is Eof: End-of-file symbol.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.is_eof = {}

-- Size: Is Eof
taifex_taifexderivatives_orderentry_tmp_v2_18_8.is_eof.size = 1

-- Parse: Is Eof
taifex_taifexderivatives_orderentry_tmp_v2_18_8.is_eof.parse = TvbRange.uint

-- Display: Is Eof
taifex_taifexderivatives_orderentry_tmp_v2_18_8.is_eof.labels = {
  [0] = "Is Eof: No (0)",
  [1] = "Is Eof: End Of File (1)",
}

taifex_taifexderivatives_orderentry_tmp_v2_18_8.is_eof.display = function(value)
  return taifex_taifexderivatives_orderentry_tmp_v2_18_8.is_eof.labels[value] or "Is Eof: Unknown("..value..")"
end

-- Dissect: Is Eof
taifex_taifexderivatives_orderentry_tmp_v2_18_8.is_eof.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.is_eof.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.is_eof.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.is_eof.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.is_eof, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Key Value: Key value, the two-digit number at the thousandth and hundredth place of append_no
-- multiplied by the password the futures commission merchant set on line application.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.key_value = {}

-- Size: Key Value
taifex_taifexderivatives_orderentry_tmp_v2_18_8.key_value.size = 1

-- Parse: Key Value
taifex_taifexderivatives_orderentry_tmp_v2_18_8.key_value.parse = TvbRange.uint

-- Display: Key Value
taifex_taifexderivatives_orderentry_tmp_v2_18_8.key_value.display = function(value)
  return "Key Value: "..value
end

-- Dissect: Key Value
taifex_taifexderivatives_orderentry_tmp_v2_18_8.key_value.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.key_value.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.key_value.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.key_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.key_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Px: Last execution price, which is the last execution price for an execution report and 0
-- for a cancel, decrease or modify price order.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.last_px = {}

-- Size: Last Px
taifex_taifexderivatives_orderentry_tmp_v2_18_8.last_px.size = 4

-- Parse: Last Px
taifex_taifexderivatives_orderentry_tmp_v2_18_8.last_px.parse = TvbRange.int

-- Display: Last Px
taifex_taifexderivatives_orderentry_tmp_v2_18_8.last_px.display = function(value)
  return "Last Px: "..value
end

-- Dissect: Last Px
taifex_taifexderivatives_orderentry_tmp_v2_18_8.last_px.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.last_px.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.last_px.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.last_px.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.last_px, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Qty: Last quantity executed, which is the last execution quantity for an execution report
-- and 0 for a cancel, decrease or modify price order.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.last_qty = {}

-- Size: Last Qty
taifex_taifexderivatives_orderentry_tmp_v2_18_8.last_qty.size = 2

-- Parse: Last Qty
taifex_taifexderivatives_orderentry_tmp_v2_18_8.last_qty.parse = TvbRange.uint

-- Display: Last Qty
taifex_taifexderivatives_orderentry_tmp_v2_18_8.last_qty.display = function(value)
  return "Last Qty: "..value
end

-- Dissect: Last Qty
taifex_taifexderivatives_orderentry_tmp_v2_18_8.last_qty.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.last_qty.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.last_qty.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.last_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.last_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leaves Qty: Remaining quantity.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.leaves_qty = {}

-- Size: Leaves Qty
taifex_taifexderivatives_orderentry_tmp_v2_18_8.leaves_qty.size = 2

-- Parse: Leaves Qty
taifex_taifexderivatives_orderentry_tmp_v2_18_8.leaves_qty.parse = TvbRange.uint

-- Display: Leaves Qty
taifex_taifexderivatives_orderentry_tmp_v2_18_8.leaves_qty.display = function(value)
  return "Leaves Qty: "..value
end

-- Dissect: Leaves Qty
taifex_taifexderivatives_orderentry_tmp_v2_18_8.leaves_qty.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.leaves_qty.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.leaves_qty.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.leaves_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.leaves_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Px: Execution price for one leg, referring to Order Price.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_px = {}

-- Size: Leg Px
taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_px.size = 4

-- Parse: Leg Px
taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_px.parse = TvbRange.int

-- Display: Leg Px
taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_px.display = function(value)
  return "Leg Px: "..value
end

-- Dissect: Leg Px
taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_px.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_px.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_px.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_px.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.leg_px, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Qty: Quantity for one leg.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_qty = {}

-- Size: Leg Qty
taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_qty.size = 2

-- Parse: Leg Qty
taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_qty.parse = TvbRange.uint

-- Display: Leg Qty
taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_qty.display = function(value)
  return "Leg Qty: "..value
end

-- Dissect: Leg Qty
taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_qty.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_qty.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_qty.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.leg_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Side: Buy/sell code for one leg.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_side = {}

-- Size: Leg Side
taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_side.size = 1

-- Parse: Leg Side
taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_side.parse = TvbRange.uint

-- Display: Leg Side
taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_side.labels = {
  [0] = "Leg Side: Single Order (0)",
  [1] = "Leg Side: Buy (1)",
  [2] = "Leg Side: Sell (2)",
}

taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_side.display = function(value)
  return taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_side.labels[value] or "Leg Side: Unknown("..value..")"
end

-- Dissect: Leg Side
taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_side.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_side.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_side.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.leg_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Long Symbol: Text product ID.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.long_symbol = {}

-- Size: Long Symbol
taifex_taifexderivatives_orderentry_tmp_v2_18_8.long_symbol.size = 40

-- Parse: Long Symbol
taifex_taifexderivatives_orderentry_tmp_v2_18_8.long_symbol.parse = TvbRange.string

-- Display: Long Symbol
taifex_taifexderivatives_orderentry_tmp_v2_18_8.long_symbol.display = function(value)
  return "Long Symbol: "..value
end

-- Dissect: Long Symbol
taifex_taifexderivatives_orderentry_tmp_v2_18_8.long_symbol.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.long_symbol.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.long_symbol.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.long_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.long_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Max Flow Ctrl Cnt: Maximum flow per second, informing the futures commission merchant of the
-- limit of input per second in this session.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.max_flow_ctrl_cnt = {}

-- Size: Max Flow Ctrl Cnt
taifex_taifexderivatives_orderentry_tmp_v2_18_8.max_flow_ctrl_cnt.size = 2

-- Parse: Max Flow Ctrl Cnt
taifex_taifexderivatives_orderentry_tmp_v2_18_8.max_flow_ctrl_cnt.parse = TvbRange.uint

-- Display: Max Flow Ctrl Cnt
taifex_taifexderivatives_orderentry_tmp_v2_18_8.max_flow_ctrl_cnt.display = function(value)
  return "Max Flow Ctrl Cnt: "..value
end

-- Dissect: Max Flow Ctrl Cnt
taifex_taifexderivatives_orderentry_tmp_v2_18_8.max_flow_ctrl_cnt.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.max_flow_ctrl_cnt.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.max_flow_ctrl_cnt.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.max_flow_ctrl_cnt.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.max_flow_ctrl_cnt, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Message code, which section 2.1 names by a letter and a number, L for a Link
-- Subsystem message and R for a Trading Subsystem message

taifex_taifexderivatives_orderentry_tmp_v2_18_8.message_type = {}

-- Size: Message Type
taifex_taifexderivatives_orderentry_tmp_v2_18_8.message_type.size = 1

-- Parse: Message Type
taifex_taifexderivatives_orderentry_tmp_v2_18_8.message_type.parse = TvbRange.uint

-- Display: Message Type
taifex_taifexderivatives_orderentry_tmp_v2_18_8.message_type.labels = {
  [10] = "Message Type: Wake Up Call Message (10)",
  [20] = "Message Type: Wake Up Call Confirmed Message (20)",
  [30] = "Message Type: Logon Notice Message (30)",
  [230] = "Message Type: Final Sequential Number Notification For Group Message (230)",
  [40] = "Message Type: Request Logon Message (40)",
  [41] = "Message Type: Resend Report Message (41)",
  [42] = "Message Type: Resend Report Confirmed Message (42)",
  [50] = "Message Type: Activate Application System Message (50)",
  [60] = "Message Type: Activate Application System Confirmed Message (60)",
  [70] = "Message Type: Logout Message (70)",
  [80] = "Message Type: Logout Confirmed Message (80)",
  [104] = "Message Type: Confirm Connection Message (104)",
  [105] = "Message Type: Connection Confirmed Message (105)",
  [111] = "Message Type: Trade Session Status Request Message (111)",
  [112] = "Message Type: Trade Session Status Report Message (112)",
  [101] = "Message Type: Order Input Message (101)",
  [131] = "Message Type: Order Input Long Format Message (131)",
  [102] = "Message Type: Order Status Report Message (102)",
  [132] = "Message Type: Order Status Report Long Format Message (132)",
  [103] = "Message Type: Error Report Message (103)",
  [107] = "Message Type: Price Inquiry Input Message (107)",
  [137] = "Message Type: Price Inquiry Input Long Format Message (137)",
  [108] = "Message Type: Price Inquiry Reply Message (108)",
  [138] = "Message Type: Price Inquiry Reply Long Format Message (138)",
  [109] = "Message Type: Quote Input Message (109)",
  [139] = "Message Type: Quote Input Long Format Message (139)",
  [122] = "Message Type: Condensed Version Order Status Report Message (122)",
  [106] = "Message Type: Execution Report Including Head Office And Branch Offices Message (106)",
  [113] = "Message Type: Bulletin Request Message (113)",
  [114] = "Message Type: Bulletin Report Message (114)",
  [117] = "Message Type: System Setting Message (117)",
  [118] = "Message Type: System Notification Message (118)",
  [201] = "Message Type: Flex Order Input Single Message (201)",
  [207] = "Message Type: Flex Price Inquiry Input Message (207)",
  [209] = "Message Type: Flex Quote Input Message (209)",
  [240] = "Message Type: Request For Supplementary Flex Group Report Message (240)",
  [242] = "Message Type: Temporary Suspension Of Supplementary Flex Group Report Message (242)",
  [219] = "Message Type: Flex Product Definition Request Message (219)",
  [202] = "Message Type: Flex Order Status Report Message (202)",
  [203] = "Message Type: Flex Error Report Message (203)",
  [208] = "Message Type: Flex Price Inquiry Reply Message (208)",
  [241] = "Message Type: Send Flex Group Report Resend Message (241)",
  [220] = "Message Type: Flex Product Definition Message (220)",
  [213] = "Message Type: Flex Bulletin Request Message (213)",
  [214] = "Message Type: Flex Bulletin Report Message (214)",
}

taifex_taifexderivatives_orderentry_tmp_v2_18_8.message_type.display = function(value)
  return taifex_taifexderivatives_orderentry_tmp_v2_18_8.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
taifex_taifexderivatives_orderentry_tmp_v2_18_8.message_type.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.message_type.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.message_type.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ms: One thousandth of a second.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.ms = {}

-- Size: Ms
taifex_taifexderivatives_orderentry_tmp_v2_18_8.ms.size = 2

-- Parse: Ms
taifex_taifexderivatives_orderentry_tmp_v2_18_8.ms.parse = TvbRange.uint

-- Display: Ms
taifex_taifexderivatives_orderentry_tmp_v2_18_8.ms.display = function(value)
  return "Ms: "..value
end

-- Dissect: Ms
taifex_taifexderivatives_orderentry_tmp_v2_18_8.ms.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.ms.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.ms.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.ms.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.ms, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Msg Length: Message length, the total number of bytes behind the msg_length field up to before
-- the CheckSum field

taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_length = {}

-- Size: Msg Length
taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_length.size = 2

-- Parse: Msg Length
taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_length.parse = TvbRange.uint

-- Display: Msg Length
taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_length.display = function(value)
  return "Msg Length: "..value
end

-- Dissect: Msg Length
taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_length.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_length.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_length.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.msg_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Msg Seq Num: Message sequence number, assigned to each new order, cancel or change order message
-- as a unique identification code and entered as zero on the messages that carry none

taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_seq_num = {}

-- Size: Msg Seq Num
taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_seq_num.size = 4

-- Parse: Msg Seq Num
taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_seq_num.parse = TvbRange.uint

-- Display: Msg Seq Num
taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_seq_num.display = function(value)
  return "Msg Seq Num: "..value
end

-- Dissect: Msg Seq Num
taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_seq_num.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_seq_num.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.msg_seq_num, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Msg Time Epoch S: Seconds since the epoch, the number of seconds from 1970/01/01 0:0 UTC.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_time_epoch_s = {}

-- Size: Msg Time Epoch S
taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_time_epoch_s.size = 4

-- Parse: Msg Time Epoch S
taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_time_epoch_s.parse = TvbRange.int

-- Dissect: Msg Time Epoch S
taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_time_epoch_s.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_time_epoch_s.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_time_epoch_s.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.msg_time_epoch_s
  if taifex_taifexderivatives_orderentry_tmp_v2_18_8.timestamp_format == 3 then field = omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.msg_time_epoch_s_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Msg Time Ns: Nanosecond-level timing details for the msg_time field in the hdr, of which
-- currently only data at the microsecond level is available.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_time_ns = {}

-- Size: Msg Time Ns
taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_time_ns.size = 4

-- Parse: Msg Time Ns
taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_time_ns.parse = TvbRange.uint

-- Display: Msg Time Ns
taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_time_ns.display = function(value)
  return "Msg Time Ns: "..value
end

-- Dissect: Msg Time Ns
taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_time_ns.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_time_ns.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_time_ns.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_time_ns.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.msg_time_ns, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Msg Time X Epoch S: Seconds since the epoch, the number of seconds from 1970/01/01 0:0 UTC.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_time_x_epoch_s = {}

-- Size: Msg Time X Epoch S
taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_time_x_epoch_s.size = 4

-- Parse: Msg Time X Epoch S
taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_time_x_epoch_s.parse = TvbRange.uint

-- Dissect: Msg Time X Epoch S
taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_time_x_epoch_s.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_time_x_epoch_s.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_time_x_epoch_s.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.msg_time_x_epoch_s
  if taifex_taifexderivatives_orderentry_tmp_v2_18_8.timestamp_format == 3 then field = omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.msg_time_x_epoch_s_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Msg Type Ext: Expanded MessageType, by which additional subcategories of a MessageType assign
-- different functionalities based on each specific definition.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_type_ext = {}

-- Size: Msg Type Ext
taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_type_ext.size = 1

-- Parse: Msg Type Ext
taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_type_ext.parse = TvbRange.uint

-- Display: Msg Type Ext
taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_type_ext.labels = {
  [0] = "Msg Type Ext: Same Product As The Original Order Input (0)",
  [1] = "Msg Type Ext: Single Leg Order With A Numeric Product Serial Number (1)",
  [2] = "Msg Type Ext: Single Leg Order With A Textual Product Symbol (2)",
  [3] = "Msg Type Ext: Multi Leg Order With A Numeric Product Serial Number (3)",
  [4] = "Msg Type Ext: Multi Leg Order With A Textual Product Symbol (4)",
  [255] = "Msg Type Ext: Unexpected Error Record (255)",
}

taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_type_ext.display = function(value)
  return taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_type_ext.labels[value] or "Msg Type Ext: Unknown("..value..")"
end

-- Dissect: Msg Type Ext
taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_type_ext.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_type_ext.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_type_ext.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_type_ext.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.msg_type_ext, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nanosecond: One billionth of a second.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.nanosecond = {}

-- Size: Nanosecond
taifex_taifexderivatives_orderentry_tmp_v2_18_8.nanosecond.size = 4

-- Parse: Nanosecond
taifex_taifexderivatives_orderentry_tmp_v2_18_8.nanosecond.parse = TvbRange.uint

-- Display: Nanosecond
taifex_taifexderivatives_orderentry_tmp_v2_18_8.nanosecond.display = function(value)
  return "Nanosecond: "..value
end

-- Dissect: Nanosecond
taifex_taifexderivatives_orderentry_tmp_v2_18_8.nanosecond.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.nanosecond.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.nanosecond.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.nanosecond.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.nanosecond, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- No Leg: Number of legs, which is 1 for a single-leg product and by which the content of the NoLeg
-- related block is modified.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.no_leg = {}

-- Size: No Leg
taifex_taifexderivatives_orderentry_tmp_v2_18_8.no_leg.size = 1

-- Parse: No Leg
taifex_taifexderivatives_orderentry_tmp_v2_18_8.no_leg.parse = TvbRange.uint

-- Display: No Leg
taifex_taifexderivatives_orderentry_tmp_v2_18_8.no_leg.display = function(value)
  return "No Leg: "..value
end

-- Dissect: No Leg
taifex_taifexderivatives_orderentry_tmp_v2_18_8.no_leg.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.no_leg.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.no_leg.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.no_leg.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.no_leg, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Px: Sell order price, an integer whose number of decimal digits is the Decimal_Locator of
-- the product definition file.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.offer_px = {}

-- Size: Offer Px
taifex_taifexderivatives_orderentry_tmp_v2_18_8.offer_px.size = 4

-- Parse: Offer Px
taifex_taifexderivatives_orderentry_tmp_v2_18_8.offer_px.parse = TvbRange.int

-- Display: Offer Px
taifex_taifexderivatives_orderentry_tmp_v2_18_8.offer_px.display = function(value)
  return "Offer Px: "..value
end

-- Dissect: Offer Px
taifex_taifexderivatives_orderentry_tmp_v2_18_8.offer_px.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.offer_px.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.offer_px.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.offer_px.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.offer_px, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Size: Sell quantity.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.offer_size = {}

-- Size: Offer Size
taifex_taifexderivatives_orderentry_tmp_v2_18_8.offer_size.size = 2

-- Parse: Offer Size
taifex_taifexderivatives_orderentry_tmp_v2_18_8.offer_size.parse = TvbRange.uint

-- Display: Offer Size
taifex_taifexderivatives_orderentry_tmp_v2_18_8.offer_size.display = function(value)
  return "Offer Size: "..value
end

-- Dissect: Offer Size
taifex_taifexderivatives_orderentry_tmp_v2_18_8.offer_size.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.offer_size.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.offer_size.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.offer_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.offer_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ord Id: Order serial No, a number of at most seven digits.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_id = {}

-- Size: Ord Id
taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_id.size = 4

-- Parse: Ord Id
taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_id.parse = TvbRange.uint

-- Display: Ord Id
taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_id.display = function(value)
  return "Ord Id: "..value
end

-- Dissect: Ord Id
taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_id.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_id.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_id.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.ord_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ord Type: Order type.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_type = {}

-- Size: Ord Type
taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_type.size = 1

-- Parse: Ord Type
taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_type.parse = TvbRange.uint

-- Display: Ord Type
taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_type.labels = {
  [1] = "Ord Type: Market (1)",
  [2] = "Ord Type: Limit (2)",
  [3] = "Ord Type: Market With Protection (3)",
}

taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_type.display = function(value)
  return taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_type.labels[value] or "Ord Type: Unknown("..value..")"
end

-- Dissect: Ord Type
taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_type.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_type.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_type.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.ord_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order No: Order No, whose five characters may all be alphanumeric.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_no = {}

-- Size: Order No
taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_no.size = 5

-- Parse: Order No
taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_no.parse = TvbRange.string

-- Display: Order No
taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_no.display = function(value)
  return "Order No: "..value
end

-- Dissect: Order No
taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_no.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_no.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_no.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_no.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.order_no, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Source: Order Source, naming the channel the order came through.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_source = {}

-- Size: Order Source
taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_source.size = 1

-- Parse: Order Source
taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_source.parse = TvbRange.string

-- Display: Order Source
taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_source.labels = {
  ["D"] = "Order Source: Leased Line Or Vpn Or Closed Private Network (D)",
  ["A"] = "Order Source: Application Program Interface (A)",
  ["M"] = "Order Source: Mobile Device (M)",
  ["W"] = "Order Source: Web Site (W)",
  ["P"] = "Order Source: Personal Computer (P)",
  ["V"] = "Order Source: Voice (V)",
  ["G"] = "Order Source: In Writing Or By Telephone Or Telegram (G)",
}

taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_source.display = function(value)
  return taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_source.labels[value] or "Order Source: Unknown("..value..")"
end

-- Dissect: Order Source
taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_source.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_source.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_source.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_source.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.order_source, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ori Message Type: Original message code, the code of the message this error reports on.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.ori_message_type = {}

-- Size: Ori Message Type
taifex_taifexderivatives_orderentry_tmp_v2_18_8.ori_message_type.size = 1

-- Parse: Ori Message Type
taifex_taifexderivatives_orderentry_tmp_v2_18_8.ori_message_type.parse = TvbRange.uint

-- Display: Ori Message Type
taifex_taifexderivatives_orderentry_tmp_v2_18_8.ori_message_type.display = function(value)
  return "Ori Message Type: "..value
end

-- Dissect: Ori Message Type
taifex_taifexderivatives_orderentry_tmp_v2_18_8.ori_message_type.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.ori_message_type.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.ori_message_type.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.ori_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.ori_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Part Id: Partition ID, referring to Section 3.6.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.part_id = {}

-- Size: Part Id
taifex_taifexderivatives_orderentry_tmp_v2_18_8.part_id.size = 1

-- Parse: Part Id
taifex_taifexderivatives_orderentry_tmp_v2_18_8.part_id.parse = TvbRange.uint

-- Display: Part Id
taifex_taifexderivatives_orderentry_tmp_v2_18_8.part_id.labels = {
  [102] = "Part Id: Flex Options Regular Market Hours (102)",
  [202] = "Part Id: Flex Futures Regular Market Hours (202)",
}

taifex_taifexderivatives_orderentry_tmp_v2_18_8.part_id.display = function(value)
  return taifex_taifexderivatives_orderentry_tmp_v2_18_8.part_id.labels[value] or "Part Id: Unknown("..value..")"
end

-- Dissect: Part Id
taifex_taifexderivatives_orderentry_tmp_v2_18_8.part_id.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.part_id.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.part_id.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.part_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.part_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Position Effect: Open/offset code.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.position_effect = {}

-- Size: Position Effect
taifex_taifexderivatives_orderentry_tmp_v2_18_8.position_effect.size = 1

-- Parse: Position Effect
taifex_taifexderivatives_orderentry_tmp_v2_18_8.position_effect.parse = TvbRange.string

-- Display: Position Effect
taifex_taifexderivatives_orderentry_tmp_v2_18_8.position_effect.labels = {
  ["O"] = "Position Effect: Open (O)",
  ["C"] = "Position Effect: Close (C)",
  ["D"] = "Position Effect: Daytrade (D)",
  ["A"] = "Position Effect: Open And Specified Position Offsets (A)",
  ["7"] = "Position Effect: Offset By Fcm (7)",
  ["9"] = "Position Effect: Market Maker Quote (9)",
}

taifex_taifexderivatives_orderentry_tmp_v2_18_8.position_effect.display = function(value)
  return taifex_taifexderivatives_orderentry_tmp_v2_18_8.position_effect.labels[value] or "Position Effect: Unknown("..value..")"
end

-- Dissect: Position Effect
taifex_taifexderivatives_orderentry_tmp_v2_18_8.position_effect.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.position_effect.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.position_effect.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.position_effect.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.position_effect, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Preserve: Preserve, whose default is 0.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.preserve = {}

-- Size: Preserve
taifex_taifexderivatives_orderentry_tmp_v2_18_8.preserve.size = 1

-- Parse: Preserve
taifex_taifexderivatives_orderentry_tmp_v2_18_8.preserve.parse = TvbRange.uint

-- Display: Preserve
taifex_taifexderivatives_orderentry_tmp_v2_18_8.preserve.display = function(value)
  return "Preserve: "..value
end

-- Dissect: Preserve
taifex_taifexderivatives_orderentry_tmp_v2_18_8.preserve.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.preserve.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.preserve.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.preserve.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.preserve, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: Order price, an integer whose number of decimal digits is the Decimal_Locator of the
-- product definition file.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.price = {}

-- Size: Price
taifex_taifexderivatives_orderentry_tmp_v2_18_8.price.size = 4

-- Parse: Price
taifex_taifexderivatives_orderentry_tmp_v2_18_8.price.parse = TvbRange.int

-- Display: Price
taifex_taifexderivatives_orderentry_tmp_v2_18_8.price.display = function(value)
  return "Price: "..value
end

-- Dissect: Price
taifex_taifexderivatives_orderentry_tmp_v2_18_8.price.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.price.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.price.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Prod Id: Textual Product Symbol, referring to the product symbol in XP08.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.prod_id = {}

-- Size: Prod Id
taifex_taifexderivatives_orderentry_tmp_v2_18_8.prod_id.size = 20

-- Parse: Prod Id
taifex_taifexderivatives_orderentry_tmp_v2_18_8.prod_id.parse = TvbRange.string

-- Display: Prod Id
taifex_taifexderivatives_orderentry_tmp_v2_18_8.prod_id.display = function(value)
  return "Prod Id: "..value
end

-- Dissect: Prod Id
taifex_taifexderivatives_orderentry_tmp_v2_18_8.prod_id.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.prod_id.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.prod_id.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.prod_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.prod_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Protocol Type: Source of new order data, distinguishing the protocol the order was placed over.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.protocol_type = {}

-- Size: Protocol Type
taifex_taifexderivatives_orderentry_tmp_v2_18_8.protocol_type.size = 1

-- Parse: Protocol Type
taifex_taifexderivatives_orderentry_tmp_v2_18_8.protocol_type.parse = TvbRange.uint

-- Display: Protocol Type
taifex_taifexderivatives_orderentry_tmp_v2_18_8.protocol_type.labels = {
  [0] = "Protocol Type: Reserved (0)",
  [1] = "Protocol Type: Tmp (1)",
  [2] = "Protocol Type: Fix (2)",
}

taifex_taifexderivatives_orderentry_tmp_v2_18_8.protocol_type.display = function(value)
  return taifex_taifexderivatives_orderentry_tmp_v2_18_8.protocol_type.labels[value] or "Protocol Type: Unknown("..value..")"
end

-- Dissect: Protocol Type
taifex_taifexderivatives_orderentry_tmp_v2_18_8.protocol_type.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.protocol_type.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.protocol_type.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.protocol_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.protocol_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Pseq: Numeric product serial number, referring to the product serial number in XP08.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.pseq = {}

-- Size: Pseq
taifex_taifexderivatives_orderentry_tmp_v2_18_8.pseq.size = 4

-- Parse: Pseq
taifex_taifexderivatives_orderentry_tmp_v2_18_8.pseq.parse = TvbRange.uint

-- Display: Pseq
taifex_taifexderivatives_orderentry_tmp_v2_18_8.pseq.display = function(value)
  return "Pseq: "..value
end

-- Dissect: Pseq
taifex_taifexderivatives_orderentry_tmp_v2_18_8.pseq.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.pseq.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.pseq.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.pseq.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.pseq, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Pseq 1: First leg product ID, whose minimum value is 1.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.pseq_1 = {}

-- Size: Pseq 1
taifex_taifexderivatives_orderentry_tmp_v2_18_8.pseq_1.size = 2

-- Parse: Pseq 1
taifex_taifexderivatives_orderentry_tmp_v2_18_8.pseq_1.parse = TvbRange.uint

-- Display: Pseq 1
taifex_taifexderivatives_orderentry_tmp_v2_18_8.pseq_1.display = function(value)
  return "Pseq 1: "..value
end

-- Dissect: Pseq 1
taifex_taifexderivatives_orderentry_tmp_v2_18_8.pseq_1.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.pseq_1.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.pseq_1.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.pseq_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.pseq_1, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Pseq 2: Second leg product ID, where 0 means a single order.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.pseq_2 = {}

-- Size: Pseq 2
taifex_taifexderivatives_orderentry_tmp_v2_18_8.pseq_2.size = 2

-- Parse: Pseq 2
taifex_taifexderivatives_orderentry_tmp_v2_18_8.pseq_2.parse = TvbRange.uint

-- Display: Pseq 2
taifex_taifexderivatives_orderentry_tmp_v2_18_8.pseq_2.display = function(value)
  return "Pseq 2: "..value
end

-- Dissect: Pseq 2
taifex_taifexderivatives_orderentry_tmp_v2_18_8.pseq_2.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.pseq_2.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.pseq_2.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.pseq_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.pseq_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Px Subtotal: Cumulative weighted execution price, which divided by CumQty is the average price
-- per contract.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.px_subtotal = {}

-- Size: Px Subtotal
taifex_taifexderivatives_orderentry_tmp_v2_18_8.px_subtotal.size = 8

-- Parse: Px Subtotal
taifex_taifexderivatives_orderentry_tmp_v2_18_8.px_subtotal.parse = TvbRange.int64

-- Display: Px Subtotal
taifex_taifexderivatives_orderentry_tmp_v2_18_8.px_subtotal.display = function(value)
  return "Px Subtotal: "..value
end

-- Dissect: Px Subtotal
taifex_taifexderivatives_orderentry_tmp_v2_18_8.px_subtotal.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.px_subtotal.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.px_subtotal.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.px_subtotal.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.px_subtotal, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Qty: Order quantity.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.qty = {}

-- Size: Qty
taifex_taifexderivatives_orderentry_tmp_v2_18_8.qty.size = 2

-- Parse: Qty
taifex_taifexderivatives_orderentry_tmp_v2_18_8.qty.parse = TvbRange.uint

-- Display: Qty
taifex_taifexderivatives_orderentry_tmp_v2_18_8.qty.display = function(value)
  return "Qty: "..value
end

-- Dissect: Qty
taifex_taifexderivatives_orderentry_tmp_v2_18_8.qty.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.qty.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.qty.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Request Start Seq: The start message No this time, entered as 0 for the Clearing member order and
-- execution report Line and the TMPDC Session.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.request_start_seq = {}

-- Size: Request Start Seq
taifex_taifexderivatives_orderentry_tmp_v2_18_8.request_start_seq.size = 4

-- Parse: Request Start Seq
taifex_taifexderivatives_orderentry_tmp_v2_18_8.request_start_seq.parse = TvbRange.uint

-- Display: Request Start Seq
taifex_taifexderivatives_orderentry_tmp_v2_18_8.request_start_seq.display = function(value)
  return "Request Start Seq: "..value
end

-- Dissect: Request Start Seq
taifex_taifexderivatives_orderentry_tmp_v2_18_8.request_start_seq.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.request_start_seq.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.request_start_seq.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.request_start_seq.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.request_start_seq, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 12: Reserved.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_12 = {}

-- Size: Reserved 12
taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_12.size = 12

-- Parse: Reserved 12
taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_12.parse = TvbRange.bytes

-- Display: Reserved 12
taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_12.display = function(value)
  return "Reserved 12: "..value
end

-- Dissect: Reserved 12
taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_12.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_12.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_12.parse(range):tohex(false, " ")
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_12.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.reserved_12, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 13: Make up field length.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_13 = {}

-- Size: Reserved 13
taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_13.size = 13

-- Parse: Reserved 13
taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_13.parse = TvbRange.bytes

-- Display: Reserved 13
taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_13.display = function(value)
  return "Reserved 13: "..value
end

-- Dissect: Reserved 13
taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_13.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_13.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_13.parse(range):tohex(false, " ")
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_13.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.reserved_13, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 20: Space.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_20 = {}

-- Size: Reserved 20
taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_20.size = 20

-- Parse: Reserved 20
taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_20.parse = TvbRange.bytes

-- Display: Reserved 20
taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_20.display = function(value)
  return "Reserved 20: "..value
end

-- Dissect: Reserved 20
taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_20.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_20.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_20.parse(range):tohex(false, " ")
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_20.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.reserved_20, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 33: Make up field length.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_33 = {}

-- Size: Reserved 33
taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_33.size = 33

-- Parse: Reserved 33
taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_33.parse = TvbRange.bytes

-- Display: Reserved 33
taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_33.display = function(value)
  return "Reserved 33: "..value
end

-- Dissect: Reserved 33
taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_33.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_33.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_33.parse(range):tohex(false, " ")
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_33.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.reserved_33, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 8: Reserved.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_8 = {}

-- Size: Reserved 8
taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_8.size = 8

-- Parse: Reserved 8
taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_8.parse = TvbRange.bytes

-- Display: Reserved 8
taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_8.display = function(value)
  return "Reserved 8: "..value
end

-- Dissect: Reserved 8
taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_8.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_8.parse(range):tohex(false, " ")
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.reserved_8, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Root Symbol: Product ID, referring to XP09.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.root_symbol = {}

-- Size: Root Symbol
taifex_taifexderivatives_orderentry_tmp_v2_18_8.root_symbol.size = 3

-- Parse: Root Symbol
taifex_taifexderivatives_orderentry_tmp_v2_18_8.root_symbol.parse = TvbRange.string

-- Display: Root Symbol
taifex_taifexderivatives_orderentry_tmp_v2_18_8.root_symbol.display = function(value)
  return "Root Symbol: "..value
end

-- Dissect: Root Symbol
taifex_taifexderivatives_orderentry_tmp_v2_18_8.root_symbol.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.root_symbol.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.root_symbol.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.root_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.root_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Rpt Seq: Report sequence No.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.rpt_seq = {}

-- Size: Rpt Seq
taifex_taifexderivatives_orderentry_tmp_v2_18_8.rpt_seq.size = 4

-- Parse: Rpt Seq
taifex_taifexderivatives_orderentry_tmp_v2_18_8.rpt_seq.parse = TvbRange.uint

-- Display: Rpt Seq
taifex_taifexderivatives_orderentry_tmp_v2_18_8.rpt_seq.display = function(value)
  return "Rpt Seq: "..value
end

-- Dissect: Rpt Seq
taifex_taifexderivatives_orderentry_tmp_v2_18_8.rpt_seq.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.rpt_seq.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.rpt_seq.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.rpt_seq.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.rpt_seq, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Rpt Session Id: Session ID of the session the report relates to.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.rpt_session_id = {}

-- Size: Rpt Session Id
taifex_taifexderivatives_orderentry_tmp_v2_18_8.rpt_session_id.size = 2

-- Parse: Rpt Session Id
taifex_taifexderivatives_orderentry_tmp_v2_18_8.rpt_session_id.parse = TvbRange.uint

-- Display: Rpt Session Id
taifex_taifexderivatives_orderentry_tmp_v2_18_8.rpt_session_id.display = function(value)
  return "Rpt Session Id: "..value
end

-- Dissect: Rpt Session Id
taifex_taifexderivatives_orderentry_tmp_v2_18_8.rpt_session_id.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.rpt_session_id.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.rpt_session_id.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.rpt_session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.rpt_session_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Rpt Session Seq: Session serial No, the current session_seq where target_id is 4 and the
-- session_seq of the original reporting session where it is 8 or 9.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.rpt_session_seq = {}

-- Size: Rpt Session Seq
taifex_taifexderivatives_orderentry_tmp_v2_18_8.rpt_session_seq.size = 4

-- Parse: Rpt Session Seq
taifex_taifexderivatives_orderentry_tmp_v2_18_8.rpt_session_seq.parse = TvbRange.uint

-- Display: Rpt Session Seq
taifex_taifexderivatives_orderentry_tmp_v2_18_8.rpt_session_seq.display = function(value)
  return "Rpt Session Seq: "..value
end

-- Dissect: Rpt Session Seq
taifex_taifexderivatives_orderentry_tmp_v2_18_8.rpt_session_seq.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.rpt_session_seq.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.rpt_session_seq.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.rpt_session_seq.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.rpt_session_seq, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Req Id: Unique ID of a Security Definition Request.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.security_req_id = {}

-- Size: Security Req Id
taifex_taifexderivatives_orderentry_tmp_v2_18_8.security_req_id.size = 4

-- Parse: Security Req Id
taifex_taifexderivatives_orderentry_tmp_v2_18_8.security_req_id.parse = TvbRange.uint

-- Display: Security Req Id
taifex_taifexderivatives_orderentry_tmp_v2_18_8.security_req_id.display = function(value)
  return "Security Req Id: "..value
end

-- Dissect: Security Req Id
taifex_taifexderivatives_orderentry_tmp_v2_18_8.security_req_id.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.security_req_id.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.security_req_id.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.security_req_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.security_req_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Request Type: Type of Security Definition Request.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.security_request_type = {}

-- Size: Security Request Type
taifex_taifexderivatives_orderentry_tmp_v2_18_8.security_request_type.size = 1

-- Parse: Security Request Type
taifex_taifexderivatives_orderentry_tmp_v2_18_8.security_request_type.parse = TvbRange.string

-- Display: Security Request Type
taifex_taifexderivatives_orderentry_tmp_v2_18_8.security_request_type.labels = {
  ["1"] = "Security Request Type: Request (1)",
  ["3"] = "Security Request Type: Query (3)",
}

taifex_taifexderivatives_orderentry_tmp_v2_18_8.security_request_type.display = function(value)
  return taifex_taifexderivatives_orderentry_tmp_v2_18_8.security_request_type.labels[value] or "Security Request Type: Unknown("..value..")"
end

-- Dissect: Security Request Type
taifex_taifexderivatives_orderentry_tmp_v2_18_8.security_request_type.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.security_request_type.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.security_request_type.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.security_request_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.security_request_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Id: Tcp connection session number, connection to the trading system being allowed only if
-- fcm_id and session_id are provided together.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.session_id = {}

-- Size: Session Id
taifex_taifexderivatives_orderentry_tmp_v2_18_8.session_id.size = 2

-- Parse: Session Id
taifex_taifexderivatives_orderentry_tmp_v2_18_8.session_id.parse = TvbRange.uint

-- Display: Session Id
taifex_taifexderivatives_orderentry_tmp_v2_18_8.session_id.display = function(value)
  return "Session Id: "..value
end

-- Dissect: Session Id
taifex_taifexderivatives_orderentry_tmp_v2_18_8.session_id.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.session_id.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.session_id.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.session_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side: Buy/sell code.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.side = {}

-- Size: Side
taifex_taifexderivatives_orderentry_tmp_v2_18_8.side.size = 1

-- Parse: Side
taifex_taifexderivatives_orderentry_tmp_v2_18_8.side.parse = TvbRange.uint

-- Display: Side
taifex_taifexderivatives_orderentry_tmp_v2_18_8.side.labels = {
  [1] = "Side: Buy (1)",
  [2] = "Side: Sell (2)",
}

taifex_taifexderivatives_orderentry_tmp_v2_18_8.side.display = function(value)
  return taifex_taifexderivatives_orderentry_tmp_v2_18_8.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
taifex_taifexderivatives_orderentry_tmp_v2_18_8.side.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.side.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.side.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Start In Bound Num: Order message start No, assigned zero.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.start_in_bound_num = {}

-- Size: Start In Bound Num
taifex_taifexderivatives_orderentry_tmp_v2_18_8.start_in_bound_num.size = 4

-- Parse: Start In Bound Num
taifex_taifexderivatives_orderentry_tmp_v2_18_8.start_in_bound_num.parse = TvbRange.uint

-- Display: Start In Bound Num
taifex_taifexderivatives_orderentry_tmp_v2_18_8.start_in_bound_num.display = function(value)
  return "Start In Bound Num: "..value
end

-- Dissect: Start In Bound Num
taifex_taifexderivatives_orderentry_tmp_v2_18_8.start_in_bound_num.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.start_in_bound_num.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.start_in_bound_num.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.start_in_bound_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.start_in_bound_num, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Status Code: Status code, referring to the Error Message Tables.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.status_code = {}

-- Size: Status Code
taifex_taifexderivatives_orderentry_tmp_v2_18_8.status_code.size = 1

-- Parse: Status Code
taifex_taifexderivatives_orderentry_tmp_v2_18_8.status_code.parse = TvbRange.uint

-- Display: Status Code
taifex_taifexderivatives_orderentry_tmp_v2_18_8.status_code.labels = {
  [0] = "Status Code: Succeed (0)",
  [1] = "Status Code: Trading Time Over (1)",
  [2] = "Status Code: Order Acceptance Not Yet Started Or Trading Halt (2)",
  [3] = "Status Code: Price Quote Not Yet Accepted (3)",
  [4] = "Status Code: In Processing No Order Accepted For The Time Being (4)",
  [5] = "Status Code: No Such Order No (5)",
  [6] = "Status Code: Order Or Quote Filled (6)",
  [7] = "Status Code: Order Or Quote Cancelled (7)",
  [8] = "Status Code: Stop Order (8)",
  [9] = "Status Code: Order Limit (9)",
  [10] = "Status Code: Order Not In The Book (10)",
  [11] = "Status Code: Exec Type Error (11)",
  [12] = "Status Code: Broker Id Error (12)",
  [13] = "Status Code: Branch No Error (13)",
  [14] = "Status Code: 1. Investor Acct No. error 2.The investor account is not opened in NBT. (14)",
  [15] = "Status Code: Investor Id Code Error (15)",
  [16] = "Status Code: Reject Delete Or Modify Order During Non Cancel Period (16)",
  [17] = "Status Code: Duplicate Order No Or Quote No (17)",
  [18] = "Status Code: Order No Or Quote No Error (18)",
  [19] = "Status Code: The Same Side Order Not Exist (19)",
  [20] = "Status Code: Product Id Error (20)",
  [21] = "Status Code: Exceeding Risefall Limit (21)",
  [22] = "Status Code: Order Quantity Error (22)",
  [23] = "Status Code: Price Inquiry Not Accepted Yet Or Price Is At Risefall Limit Price Inquiry Not Accepted (23)",
  [24] = "Status Code: Buy Sell Error (24)",
  [25] = "Status Code: Ord Type Error (25)",
  [26] = "Status Code: Order Type And Price Not Matched (26)",
  [27] = "Status Code: Time In Force Error (27)",
  [28] = "Status Code: Position Effect Error (28)",
  [29] = "Status Code: Price And Tick Size Not Matched (29)",
  [30] = "Status Code: Product Expired (30)",
  [31] = "Status Code: Broker Id Product Group And Market Makers Account No Inconsistent (31)",
  [32] = "Status Code: Decrease Successful But Requested More Than The Decreasable Unfilled Part (32)",
  [33] = "Status Code: Quoted Bidask Price May Not Exceed The Spread Limit Of The Product (33)",
  [34] = "Status Code: Bid Price Exceeding Ask Price (34)",
  [35] = "Status Code: Remaining Quantity Of The Unmodified Side Is Zero (35)",
  [36] = "Status Code: The Unfilled Part Of The One Way Quote Is Less Than The Minimum Quantity Limit (36)",
  [37] = "Status Code: Price Inquiry Already Present (37)",
  [38] = "Status Code: Market Orderand Mwp Does Not Accept Rod (38)",
  [39] = "Status Code: Decrease Quantity Error (39)",
  [40] = "Status Code: Price Error Single Side Quote Order Modification (40)",
  [41] = "Status Code: Settlement Month Error (41)",
  [42] = "Status Code: Strike Price Error (42)",
  [43] = "Status Code: Clearing Member Id Error (43)",
  [44] = "Status Code: Order Source Error (44)",
  [45] = "Status Code: Info Source Error (45)",
  [46] = "Status Code: Disable Kill Switch Operation Error (46)",
  [47] = "Status Code: Leaves Quantity Rejected At The Dynamic Price Banding Limit (47)",
  [48] = "Status Code: Dynamic Price Banding Limit Price Disclosure (48)",
  [51] = "Status Code: Fok Not Filled And Deleted By System (51)",
  [52] = "Status Code: Ioc Is Partially Filled (52)",
  [53] = "Status Code: Ioc Not Filled And Deleted By System (53)",
  [54] = "Status Code: Delete The Order Because Of Cod (54)",
  [61] = "Status Code: Buysell Code Of Canceldecrease Order Not Matching Original Order (61)",
  [62] = "Status Code: Product Id Of Canceldecrease Order Not Matching Original Order (62)",
  [63] = "Status Code: Modify Price Of Ioc Order Not Allowed (63)",
  [64] = "Status Code: Order Partially Traded Modify To Market Fok Order Or Mwp Fok Order Is Not Allowed (64)",
  [65] = "Status Code: Kill Switch In Operation The Order Execution Type Is Not Allowed (65)",
  [77] = "Status Code: No Such Contract (77)",
  [78] = "Status Code: Order Of This Contract Is Restricted For This Account Code (78)",
  [79] = "Status Code: Order Deleted Due To Trading Suspension Or Order Acceptance Before Collective Bidding (79)",
  [80] = "Status Code: Fcm Is Not Yet Approved To Trade This Product Or Execute The Function (80)",
  [89] = "Status Code: Too Many Errors (89)",
  [91] = "Status Code: Message Time Out (91)",
  [92] = "Status Code: Message Length Error (92)",
  [93] = "Status Code: Message Format Error (93)",
  [99] = "Status Code: Major Error (99)",
  [110] = "Status Code: Illegal File Code (110)",
  [113] = "Status Code: Wrong File Request Range (113)",
  [114] = "Status Code: File Is Not Ready (114)",
  [117] = "Status Code: File Is Ready But Empty (117)",
  [120] = "Status Code: File Not Found For Broker (120)",
  [121] = "Status Code: Illegal Time To Get File (121)",
  [150] = "Status Code: Fcm Unique Id Or Serial No Duplicate (150)",
  [151] = "Status Code: Product Can Not Block Trade (151)",
  [152] = "Status Code: Block Trade Order Quantity Error (152)",
  [153] = "Status Code: Invalid Prod Count In Combine Product Block Trade (153)",
  [154] = "Status Code: Prod Count Is Not Match With The Number Of Legs In A Block Trade Order (154)",
  [155] = "Status Code: Invalid Fcm Unique Id Or Serial No (155)",
  [156] = "Status Code: Block Trade Id Duplicate (156)",
  [157] = "Status Code: Invalid Block Trade Id (157)",
  [158] = "Status Code: Invalid Participant Fcm Count (158)",
  [159] = "Status Code: Participant Fcm Count Is Not Consistent With Participant Fcm Id List (159)",
  [160] = "Status Code: Participant Fcm Id Error (160)",
  [161] = "Status Code: Invalid Prod Count Of B21 XB21 (161)",
  [162] = "Status Code: Block Trade Id Does Not Exist (162)",
  [163] = "Status Code: Negotiated Block Trade Success (163)",
  [164] = "Status Code: Negotiated Block Trade Fail (164)",
  [165] = "Status Code: Negotiated Block Trade Calcelled (165)",
  [166] = "Status Code: Negotiated Block Trade Wait Fcm To Comfirm Order (166)",
  [167] = "Status Code: Fcm Id Not Matching Represent Fcm (167)",
  [168] = "Status Code: Symbol Type Error (168)",
  [169] = "Status Code: Invalid Order Count Of Negotiated Block Trade Confirm Input (169)",
  [170] = "Status Code: Number Of Orders In B 31 Xb 31 Is Not Consistent With Order Count Field (170)",
  [171] = "Status Code: Negotiated Block Trade Is Not In The Status Of Waiting For Confirm Input (171)",
  [172] = "Status Code: Investor Acno Duplicate In Negotiated Block Trade Confirm Input (172)",
  [175] = "Status Code: Negotiated Block Trade Timed Out (175)",
  [176] = "Status Code: The Confirm Input Data Is Not Consistent With B 21 Xb 21 Registered Data (176)",
  [177] = "Status Code: Negotiated Block Trade Beyond The Position Limit (177)",
  [186] = "Status Code: Illegal Source Id (186)",
  [200] = "Status Code: Significant System Time Error (200)",
  [201] = "Status Code: Append No Error (201)",
  [202] = "Status Code: Fcm Id Error (202)",
  [203] = "Status Code: Ap Code Error (203)",
  [204] = "Status Code: Key Value Error (204)",
  [205] = "Status Code: Session Id Error (205)",
  [206] = "Status Code: System Type Error (206)",
  [207] = "Status Code: Msg Seq Num Error (207)",
  [208] = "Status Code: Target Id Error (208)",
  [209] = "Status Code: Flow Group No Error (209)",
  [210] = "Status Code: Subscription Request Type Error (210)",
  [220] = "Status Code: Msg Type Ext Error (220)",
  [221] = "Status Code: Part Id Error (221)",
  [240] = "Status Code: Session Exceeds The Flow Limit (240)",
  [241] = "Status Code: Session Exceeds Flow Limit Continuously And Is Locked (241)",
  [242] = "Status Code: Order Older Than Cancel Order Sec And Rejected (242)",
  [248] = "Status Code: Session Reach 80% Of The Flow Limit (248)",
  [249] = "Status Code: Session Reach 90% Of The Flow Limit (249)",
  [250] = "Status Code: Order Older Than Two Seconds (250)",
}

taifex_taifexderivatives_orderentry_tmp_v2_18_8.status_code.display = function(value)
  return taifex_taifexderivatives_orderentry_tmp_v2_18_8.status_code.labels[value] or "Status Code: Unknown("..value..")"
end

-- Dissect: Status Code
taifex_taifexderivatives_orderentry_tmp_v2_18_8.status_code.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.status_code.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.status_code.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.status_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.status_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strike Price: Strike price, which for options refers to the decimal places of the same root
-- symbol in XP09 and for futures is filled with 0.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.strike_price = {}

-- Size: Strike Price
taifex_taifexderivatives_orderentry_tmp_v2_18_8.strike_price.size = 4

-- Parse: Strike Price
taifex_taifexderivatives_orderentry_tmp_v2_18_8.strike_price.parse = TvbRange.uint

-- Display: Strike Price
taifex_taifexderivatives_orderentry_tmp_v2_18_8.strike_price.display = function(value)
  return "Strike Price: "..value
end

-- Dissect: Strike Price
taifex_taifexderivatives_orderentry_tmp_v2_18_8.strike_price.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.strike_price.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.strike_price.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Subscription Request Type: Status subscription type.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.subscription_request_type = {}

-- Size: Subscription Request Type
taifex_taifexderivatives_orderentry_tmp_v2_18_8.subscription_request_type.size = 1

-- Parse: Subscription Request Type
taifex_taifexderivatives_orderentry_tmp_v2_18_8.subscription_request_type.parse = TvbRange.uint

-- Display: Subscription Request Type
taifex_taifexderivatives_orderentry_tmp_v2_18_8.subscription_request_type.labels = {
  [0] = "Subscription Request Type: Current Status (0)",
  [1] = "Subscription Request Type: Current Plus Subsequent Changes (1)",
  [2] = "Subscription Request Type: Cancel Status Subscription (2)",
}

taifex_taifexderivatives_orderentry_tmp_v2_18_8.subscription_request_type.display = function(value)
  return taifex_taifexderivatives_orderentry_tmp_v2_18_8.subscription_request_type.labels[value] or "Subscription Request Type: Unknown("..value..")"
end

-- Dissect: Subscription Request Type
taifex_taifexderivatives_orderentry_tmp_v2_18_8.subscription_request_type.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.subscription_request_type.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.subscription_request_type.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.subscription_request_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.subscription_request_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol: Text product ID.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol = {}

-- Size: Symbol
taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol.size = 20

-- Parse: Symbol
taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol.parse = TvbRange.string

-- Display: Symbol
taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol.display = function(value)
  return "Symbol: "..value
end

-- Dissect: Symbol
taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Type: Product ID format, 1 for a numeric and 2 for a text product ID.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_type = {}

-- Size: Symbol Type
taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_type.size = 1

-- Parse: Symbol Type
taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_type.parse = TvbRange.uint

-- Display: Symbol Type
taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_type.labels = {
  [1] = "Symbol Type: Numeric Product Id (1)",
  [2] = "Symbol Type: Text Product Id (2)",
  [3] = "Symbol Type: Numeric Product Id Long Format (3)",
  [4] = "Symbol Type: Text Product Id Long Format (4)",
}

taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_type.display = function(value)
  return taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_type.labels[value] or "Symbol Type: Unknown("..value..")"
end

-- Dissect: Symbol Type
taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_type.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_type.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_type.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.symbol_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- System Type: System type, naming the market and the trading session.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.system_type = {}

-- Size: System Type
taifex_taifexderivatives_orderentry_tmp_v2_18_8.system_type.size = 1

-- Parse: System Type
taifex_taifexderivatives_orderentry_tmp_v2_18_8.system_type.parse = TvbRange.uint

-- Display: System Type
taifex_taifexderivatives_orderentry_tmp_v2_18_8.system_type.labels = {
  [10] = "System Type: Options Regular Market Hours (10)",
  [20] = "System Type: Futures Regular Market Hours (20)",
  [11] = "System Type: Options After Market Hours (11)",
  [21] = "System Type: Futures After Market Hours (21)",
}

taifex_taifexderivatives_orderentry_tmp_v2_18_8.system_type.display = function(value)
  return taifex_taifexderivatives_orderentry_tmp_v2_18_8.system_type.labels[value] or "System Type: Unknown("..value..")"
end

-- Dissect: System Type
taifex_taifexderivatives_orderentry_tmp_v2_18_8.system_type.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.system_type.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.system_type.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.system_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.system_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Target Id: Target ID, naming the report this message carries and the line it is sent on.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.target_id = {}

-- Size: Target Id
taifex_taifexderivatives_orderentry_tmp_v2_18_8.target_id.size = 1

-- Parse: Target Id
taifex_taifexderivatives_orderentry_tmp_v2_18_8.target_id.parse = TvbRange.uint

-- Display: Target Id
taifex_taifexderivatives_orderentry_tmp_v2_18_8.target_id.labels = {
  [3] = "Target Id: Execution Report Including Head Office And Branch Offices In R 02 Format (3)",
  [4] = "Target Id: Fcm (4)",
  [7] = "Target Id: Drop Copy In R 02 Format (7)",
  [8] = "Target Id: Clearing Member Order And Execution In R 02 Format (8)",
  [9] = "Target Id: Clearing Member Execution In R 02 Format (9)",
  [13] = "Target Id: Execution Report Including Head Office And Branch Offices In R 32 Format (13)",
  [17] = "Target Id: Drop Copy In R 32 Format (17)",
  [18] = "Target Id: Clearing Member Order And Execution In R 32 Format (18)",
  [19] = "Target Id: Clearing Member Execution In R 32 Format (19)",
  [23] = "Target Id: Execution Report Including Head Office And Branch Offices In R 06 Format (23)",
}

taifex_taifexderivatives_orderentry_tmp_v2_18_8.target_id.display = function(value)
  return taifex_taifexderivatives_orderentry_tmp_v2_18_8.target_id.labels[value] or "Target Id: Unknown("..value..")"
end

-- Dissect: Target Id
taifex_taifexderivatives_orderentry_tmp_v2_18_8.target_id.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.target_id.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.target_id.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.target_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.target_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time In Force: Order condition.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.time_in_force = {}

-- Size: Time In Force
taifex_taifexderivatives_orderentry_tmp_v2_18_8.time_in_force.size = 1

-- Parse: Time In Force
taifex_taifexderivatives_orderentry_tmp_v2_18_8.time_in_force.parse = TvbRange.uint

-- Display: Time In Force
taifex_taifexderivatives_orderentry_tmp_v2_18_8.time_in_force.labels = {
  [0] = "Time In Force: Rod (0)",
  [3] = "Time In Force: Ioc (3)",
  [4] = "Time In Force: Fok (4)",
  [8] = "Time In Force: Automatically Cancelled After A Period Of Time (8)",
}

taifex_taifexderivatives_orderentry_tmp_v2_18_8.time_in_force.display = function(value)
  return taifex_taifexderivatives_orderentry_tmp_v2_18_8.time_in_force.labels[value] or "Time In Force: Unknown("..value..")"
end

-- Dissect: Time In Force
taifex_taifexderivatives_orderentry_tmp_v2_18_8.time_in_force.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.time_in_force.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.time_in_force.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.time_in_force.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.time_in_force, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Req Id: Status request No, corresponding to the TradeReqID of R12.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.trade_req_id = {}

-- Size: Trade Req Id
taifex_taifexderivatives_orderentry_tmp_v2_18_8.trade_req_id.size = 2

-- Parse: Trade Req Id
taifex_taifexderivatives_orderentry_tmp_v2_18_8.trade_req_id.parse = TvbRange.uint

-- Display: Trade Req Id
taifex_taifexderivatives_orderentry_tmp_v2_18_8.trade_req_id.display = function(value)
  return "Trade Req Id: "..value
end

-- Dissect: Trade Req Id
taifex_taifexderivatives_orderentry_tmp_v2_18_8.trade_req_id.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.trade_req_id.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.trade_req_id.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.trade_req_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.trade_req_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Status: Trade status, referring to Trade Session Status.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.trade_status = {}

-- Size: Trade Status
taifex_taifexderivatives_orderentry_tmp_v2_18_8.trade_status.size = 1

-- Parse: Trade Status
taifex_taifexderivatives_orderentry_tmp_v2_18_8.trade_status.parse = TvbRange.uint

-- Display: Trade Status
taifex_taifexderivatives_orderentry_tmp_v2_18_8.trade_status.labels = {
  [0] = "Trade Status: Unknown (0)",
  [1] = "Trade Status: Halted (1)",
  [2] = "Trade Status: Open (2)",
  [3] = "Trade Status: Closed (3)",
  [4] = "Trade Status: Pre Open (4)",
  [5] = "Trade Status: Non Cancel Period (5)",
}

taifex_taifexderivatives_orderentry_tmp_v2_18_8.trade_status.display = function(value)
  return taifex_taifexderivatives_orderentry_tmp_v2_18_8.trade_status.labels[value] or "Trade Status: Unknown("..value..")"
end

-- Dissect: Trade Status
taifex_taifexderivatives_orderentry_tmp_v2_18_8.trade_status.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.trade_status.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.trade_status.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.trade_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.trade_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Type: Type of the product the definition is requested for.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.type = {}

-- Size: Type
taifex_taifexderivatives_orderentry_tmp_v2_18_8.type.size = 1

-- Parse: Type
taifex_taifexderivatives_orderentry_tmp_v2_18_8.type.parse = TvbRange.string

-- Display: Type
taifex_taifexderivatives_orderentry_tmp_v2_18_8.type.labels = {
  ["F"] = "Type: Futures (F)",
  ["O"] = "Type: Options (O)",
}

taifex_taifexderivatives_orderentry_tmp_v2_18_8.type.display = function(value)
  return taifex_taifexderivatives_orderentry_tmp_v2_18_8.type.labels[value] or "Type: Unknown("..value..")"
end

-- Dissect: Type
taifex_taifexderivatives_orderentry_tmp_v2_18_8.type.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.type.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.type.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Uniq Id: Unique ID, a system unique No assigned to the order reply of each order.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.uniq_id = {}

-- Size: Uniq Id
taifex_taifexderivatives_orderentry_tmp_v2_18_8.uniq_id.size = 4

-- Parse: Uniq Id
taifex_taifexderivatives_orderentry_tmp_v2_18_8.uniq_id.parse = TvbRange.uint

-- Display: Uniq Id
taifex_taifexderivatives_orderentry_tmp_v2_18_8.uniq_id.display = function(value)
  return "Uniq Id: "..value
end

-- Dissect: Uniq Id
taifex_taifexderivatives_orderentry_tmp_v2_18_8.uniq_id.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.uniq_id.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.uniq_id.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.uniq_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.uniq_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- User Define: FCM defined variable, which the trading system updates in the order status when it
-- adds, cancels or changes an order.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.user_define = {}

-- Size: User Define
taifex_taifexderivatives_orderentry_tmp_v2_18_8.user_define.size = 8

-- Parse: User Define
taifex_taifexderivatives_orderentry_tmp_v2_18_8.user_define.parse = TvbRange.string

-- Display: User Define
taifex_taifexderivatives_orderentry_tmp_v2_18_8.user_define.display = function(value)
  return "User Define: "..value
end

-- Dissect: User Define
taifex_taifexderivatives_orderentry_tmp_v2_18_8.user_define.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.user_define.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.user_define.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.user_define.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.user_define, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Version: Version, indicating the message version, with 1 denoting the use of the new FLEX
-- message.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.version = {}

-- Size: Version
taifex_taifexderivatives_orderentry_tmp_v2_18_8.version.size = 1

-- Parse: Version
taifex_taifexderivatives_orderentry_tmp_v2_18_8.version.parse = TvbRange.uint

-- Display: Version
taifex_taifexderivatives_orderentry_tmp_v2_18_8.version.labels = {
  [0] = "Version: Regular Trading (0)",
  [1] = "Version: Regular Trading And Flex Trading (1)",
}

taifex_taifexderivatives_orderentry_tmp_v2_18_8.version.display = function(value)
  return taifex_taifexderivatives_orderentry_tmp_v2_18_8.version.labels[value] or "Version: Unknown("..value..")"
end

-- Dissect: Version
taifex_taifexderivatives_orderentry_tmp_v2_18_8.version.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.version.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.version.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.version, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Wide Status Code: Status code, referring to the Error Message Table.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.wide_status_code = {}

-- Size: Wide Status Code
taifex_taifexderivatives_orderentry_tmp_v2_18_8.wide_status_code.size = 2

-- Parse: Wide Status Code
taifex_taifexderivatives_orderentry_tmp_v2_18_8.wide_status_code.parse = TvbRange.uint

-- Display: Wide Status Code
taifex_taifexderivatives_orderentry_tmp_v2_18_8.wide_status_code.labels = {
  [0] = "Wide Status Code: Succeed (0)",
  [1] = "Wide Status Code: Trading Time Over (1)",
  [2] = "Wide Status Code: Order Acceptance Not Yet Started Or Trading Halt (2)",
  [3] = "Wide Status Code: Price Quote Not Yet Accepted (3)",
  [4] = "Wide Status Code: In Processing No Order Accepted For The Time Being (4)",
  [5] = "Wide Status Code: No Such Order No (5)",
  [6] = "Wide Status Code: Order Or Quote Filled (6)",
  [7] = "Wide Status Code: Order Or Quote Cancelled (7)",
  [8] = "Wide Status Code: Stop Order (8)",
  [9] = "Wide Status Code: Order Limit (9)",
  [10] = "Wide Status Code: Order Not In The Book (10)",
  [11] = "Wide Status Code: Exec Type Error (11)",
  [12] = "Wide Status Code: Broker Id Error (12)",
  [13] = "Wide Status Code: Branch No Error (13)",
  [14] = "Wide Status Code: 1. Investor Acct No. error 2.The investor account is not opened in NBT. (14)",
  [15] = "Wide Status Code: Investor Id Code Error (15)",
  [16] = "Wide Status Code: Reject Delete Or Modify Order During Non Cancel Period (16)",
  [17] = "Wide Status Code: Duplicate Order No Or Quote No (17)",
  [18] = "Wide Status Code: Order No Or Quote No Error (18)",
  [19] = "Wide Status Code: The Same Side Order Not Exist (19)",
  [20] = "Wide Status Code: Product Id Error (20)",
  [21] = "Wide Status Code: Exceeding Risefall Limit (21)",
  [22] = "Wide Status Code: Order Quantity Error (22)",
  [23] = "Wide Status Code: Price Inquiry Not Accepted Yet Or Price Is At Risefall Limit Price Inquiry Not Accepted (23)",
  [24] = "Wide Status Code: Buy Sell Error (24)",
  [25] = "Wide Status Code: Ord Type Error (25)",
  [26] = "Wide Status Code: Order Type And Price Not Matched (26)",
  [27] = "Wide Status Code: Time In Force Error (27)",
  [28] = "Wide Status Code: Position Effect Error (28)",
  [29] = "Wide Status Code: Price And Tick Size Not Matched (29)",
  [30] = "Wide Status Code: Product Expired (30)",
  [31] = "Wide Status Code: Broker Id Product Group And Market Makers Account No Inconsistent (31)",
  [32] = "Wide Status Code: Decrease Successful But Requested More Than The Decreasable Unfilled Part (32)",
  [33] = "Wide Status Code: Quoted Bidask Price May Not Exceed The Spread Limit Of The Product (33)",
  [34] = "Wide Status Code: Bid Price Exceeding Ask Price (34)",
  [35] = "Wide Status Code: Remaining Quantity Of The Unmodified Side Is Zero (35)",
  [36] = "Wide Status Code: The Unfilled Part Of The One Way Quote Is Less Than The Minimum Quantity Limit (36)",
  [37] = "Wide Status Code: Price Inquiry Already Present (37)",
  [38] = "Wide Status Code: Market Orderand Mwp Does Not Accept Rod (38)",
  [39] = "Wide Status Code: Decrease Quantity Error (39)",
  [40] = "Wide Status Code: Price Error Single Side Quote Order Modification (40)",
  [41] = "Wide Status Code: Settlement Month Error (41)",
  [42] = "Wide Status Code: Strike Price Error (42)",
  [43] = "Wide Status Code: Clearing Member Id Error (43)",
  [44] = "Wide Status Code: Order Source Error (44)",
  [45] = "Wide Status Code: Info Source Error (45)",
  [46] = "Wide Status Code: Disable Kill Switch Operation Error (46)",
  [47] = "Wide Status Code: Leaves Quantity Rejected At The Dynamic Price Banding Limit (47)",
  [48] = "Wide Status Code: Dynamic Price Banding Limit Price Disclosure (48)",
  [51] = "Wide Status Code: Fok Not Filled And Deleted By System (51)",
  [52] = "Wide Status Code: Ioc Is Partially Filled (52)",
  [53] = "Wide Status Code: Ioc Not Filled And Deleted By System (53)",
  [54] = "Wide Status Code: Delete The Order Because Of Cod (54)",
  [61] = "Wide Status Code: Buysell Code Of Canceldecrease Order Not Matching Original Order (61)",
  [62] = "Wide Status Code: Product Id Of Canceldecrease Order Not Matching Original Order (62)",
  [63] = "Wide Status Code: Modify Price Of Ioc Order Not Allowed (63)",
  [64] = "Wide Status Code: Order Partially Traded Modify To Market Fok Order Or Mwp Fok Order Is Not Allowed (64)",
  [65] = "Wide Status Code: Kill Switch In Operation The Order Execution Type Is Not Allowed (65)",
  [77] = "Wide Status Code: No Such Contract (77)",
  [78] = "Wide Status Code: Order Of This Contract Is Restricted For This Account Code (78)",
  [79] = "Wide Status Code: Order Deleted Due To Trading Suspension Or Order Acceptance Before Collective Bidding (79)",
  [80] = "Wide Status Code: Fcm Is Not Yet Approved To Trade This Product Or Execute The Function (80)",
  [89] = "Wide Status Code: Too Many Errors (89)",
  [91] = "Wide Status Code: Message Time Out (91)",
  [92] = "Wide Status Code: Message Length Error (92)",
  [93] = "Wide Status Code: Message Format Error (93)",
  [99] = "Wide Status Code: Major Error (99)",
  [110] = "Wide Status Code: Illegal File Code (110)",
  [113] = "Wide Status Code: Wrong File Request Range (113)",
  [114] = "Wide Status Code: File Is Not Ready (114)",
  [117] = "Wide Status Code: File Is Ready But Empty (117)",
  [120] = "Wide Status Code: File Not Found For Broker (120)",
  [121] = "Wide Status Code: Illegal Time To Get File (121)",
  [150] = "Wide Status Code: Fcm Unique Id Or Serial No Duplicate (150)",
  [151] = "Wide Status Code: Product Can Not Block Trade (151)",
  [152] = "Wide Status Code: Block Trade Order Quantity Error (152)",
  [153] = "Wide Status Code: Invalid Prod Count In Combine Product Block Trade (153)",
  [154] = "Wide Status Code: Prod Count Is Not Match With The Number Of Legs In A Block Trade Order (154)",
  [155] = "Wide Status Code: Invalid Fcm Unique Id Or Serial No (155)",
  [156] = "Wide Status Code: Block Trade Id Duplicate (156)",
  [157] = "Wide Status Code: Invalid Block Trade Id (157)",
  [158] = "Wide Status Code: Invalid Participant Fcm Count (158)",
  [159] = "Wide Status Code: Participant Fcm Count Is Not Consistent With Participant Fcm Id List (159)",
  [160] = "Wide Status Code: Participant Fcm Id Error (160)",
  [161] = "Wide Status Code: Invalid Prod Count Of B21 XB21 (161)",
  [162] = "Wide Status Code: Block Trade Id Does Not Exist (162)",
  [163] = "Wide Status Code: Negotiated Block Trade Success (163)",
  [164] = "Wide Status Code: Negotiated Block Trade Fail (164)",
  [165] = "Wide Status Code: Negotiated Block Trade Calcelled (165)",
  [166] = "Wide Status Code: Negotiated Block Trade Wait Fcm To Comfirm Order (166)",
  [167] = "Wide Status Code: Fcm Id Not Matching Represent Fcm (167)",
  [168] = "Wide Status Code: Symbol Type Error (168)",
  [169] = "Wide Status Code: Invalid Order Count Of Negotiated Block Trade Confirm Input (169)",
  [170] = "Wide Status Code: Number Of Orders In B 31 Xb 31 Is Not Consistent With Order Count Field (170)",
  [171] = "Wide Status Code: Negotiated Block Trade Is Not In The Status Of Waiting For Confirm Input (171)",
  [172] = "Wide Status Code: Investor Acno Duplicate In Negotiated Block Trade Confirm Input (172)",
  [175] = "Wide Status Code: Negotiated Block Trade Timed Out (175)",
  [176] = "Wide Status Code: The Confirm Input Data Is Not Consistent With B 21 Xb 21 Registered Data (176)",
  [177] = "Wide Status Code: Negotiated Block Trade Beyond The Position Limit (177)",
  [186] = "Wide Status Code: Illegal Source Id (186)",
  [200] = "Wide Status Code: Significant System Time Error (200)",
  [201] = "Wide Status Code: Append No Error (201)",
  [202] = "Wide Status Code: Fcm Id Error (202)",
  [203] = "Wide Status Code: Ap Code Error (203)",
  [204] = "Wide Status Code: Key Value Error (204)",
  [205] = "Wide Status Code: Session Id Error (205)",
  [206] = "Wide Status Code: System Type Error (206)",
  [207] = "Wide Status Code: Msg Seq Num Error (207)",
  [208] = "Wide Status Code: Target Id Error (208)",
  [209] = "Wide Status Code: Flow Group No Error (209)",
  [210] = "Wide Status Code: Subscription Request Type Error (210)",
  [220] = "Wide Status Code: Msg Type Ext Error (220)",
  [221] = "Wide Status Code: Part Id Error (221)",
  [240] = "Wide Status Code: Session Exceeds The Flow Limit (240)",
  [241] = "Wide Status Code: Session Exceeds Flow Limit Continuously And Is Locked (241)",
  [242] = "Wide Status Code: Order Older Than Cancel Order Sec And Rejected (242)",
  [248] = "Wide Status Code: Session Reach 80% Of The Flow Limit (248)",
  [249] = "Wide Status Code: Session Reach 90% Of The Flow Limit (249)",
  [250] = "Wide Status Code: Order Older Than Two Seconds (250)",
  [300] = "Wide Status Code: The Flex Contract Has Been Resubmitted (300)",
  [301] = "Wide Status Code: Open Interest For Today Undetermined (301)",
  [302] = "Wide Status Code: The Flex Contract Is Listed For Trading (302)",
  [303] = "Wide Status Code: Incorrect Expiration Date For The Flex Contract (303)",
  [304] = "Wide Status Code: Duplicate Unique Id Of A Security Definition Request For The Flex Contract (304)",
  [305] = "Wide Status Code: Exceeding The Flex Contract Limit (305)",
  [306] = "Wide Status Code: No Record Of Successful Flex Contract Application Was Found (306)",
  [310] = "Wide Status Code: Non Flexible Contract Application Period (310)",
  [311] = "Wide Status Code: The Proprietary Trading Account Has Not Been Approved To Apply For Flex Contracts (311)",
  [312] = "Wide Status Code: The Fcm Account Has Not Been Approved To Apply For Flex Contracts (312)",
  [313] = "Wide Status Code: Incorrect Coverage Range For The Flex Contract (313)",
  [314] = "Wide Status Code: Invalid Strike Price For The Flex Contract (314)",
  [315] = "Wide Status Code: Invalid Security Request Type For The Flex Contract (315)",
  [316] = "Wide Status Code: Invalid Application Type For The Flex Contract (316)",
  [317] = "Wide Status Code: Invalid Type For The Flex Contract (317)",
  [318] = "Wide Status Code: Expiry Type Error (318)",
  [319] = "Wide Status Code: Call Put Code Error (319)",
}

taifex_taifexderivatives_orderentry_tmp_v2_18_8.wide_status_code.display = function(value)
  return taifex_taifexderivatives_orderentry_tmp_v2_18_8.wide_status_code.labels[value] or "Wide Status Code: Unknown("..value..")"
end

-- Dissect: Wide Status Code
taifex_taifexderivatives_orderentry_tmp_v2_18_8.wide_status_code.dissect = function(buffer, offset, packet, parent)
  local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.wide_status_code.size
  local range = buffer(offset, length)
  local value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.wide_status_code.parse(range)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.wide_status_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.wide_status_code, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Taifex TaifexDerivatives OrderEntry Tmp 2.18.8
-----------------------------------------------------------------------

-- ***********************************************************************
-- Message Tail: Tmp Message Tail, carrying the check sum of a message

taifex_taifexderivatives_orderentry_tmp_v2_18_8.message_tail = {}

-- Size: Message Tail
taifex_taifexderivatives_orderentry_tmp_v2_18_8.message_tail.size =
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.check_sum.size

-- Display: Message Tail
taifex_taifexderivatives_orderentry_tmp_v2_18_8.message_tail.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Tail
taifex_taifexderivatives_orderentry_tmp_v2_18_8.message_tail.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Check Sum: uint8
  index, check_sum = taifex_taifexderivatives_orderentry_tmp_v2_18_8.check_sum.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Tail
taifex_taifexderivatives_orderentry_tmp_v2_18_8.message_tail.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.message_tail, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.message_tail.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.message_tail.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.message_tail.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Bulletin Time Msg Time X: Tmp Expanded Time Format, the seconds since the epoch and the billionth
-- of a second, which the FLEX reports carry in place of msg_time

taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_time_msg_time_x = {}

-- Size: Bulletin Time Msg Time X
taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_time_msg_time_x.size =
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_time_x_epoch_s.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.nanosecond.size

-- Display: Bulletin Time Msg Time X
taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_time_msg_time_x.display = function(packet, parent, value)
  -- Check null value
  if value == nil then
    return "No Value"

  end

  -- Parse unix nanosecond timestamp
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  local format = taifex_taifexderivatives_orderentry_tmp_v2_18_8.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return os.date(format, seconds)..string.format("%09d", nanoseconds)
end

-- Dissect Fields: Bulletin Time Msg Time X
taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_time_msg_time_x.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Msg Time X Epoch S: uint32
  index, msg_time_x_epoch_s = taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_time_x_epoch_s.dissect(buffer, index, packet, parent)

  -- Nanosecond: uint32
  index, nanosecond = taifex_taifexderivatives_orderentry_tmp_v2_18_8.nanosecond.dissect(buffer, index, packet, parent)

  -- Composite value
  local bulletin_time_msg_time_x = UInt64.new(msg_time_x_epoch_s) * 1000000000 + nanosecond

  return index, bulletin_time_msg_time_x
end

-- Dissect: Bulletin Time Msg Time X
taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_time_msg_time_x.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- An absolute time item carries its value from the moment it is created,
    -- so the parts are read here rather than taken from the fields below it
    local msg_time_x_epoch_s = buffer(offset, 4):uint()
    local nanosecond = buffer(offset + 4, 4):uint()
    local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_time_msg_time_x.size
    -- The preference picks the field declared in its time base
    local field = omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.bulletin_time_msg_time_x_utc
    if taifex_taifexderivatives_orderentry_tmp_v2_18_8.timestamp_format == 2 then field = omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.bulletin_time_msg_time_x end
    parent = tree.add(parent, field, buffer(offset, length), NSTime.new(msg_time_x_epoch_s, nanosecond))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_time_msg_time_x.fields(buffer, offset, packet, parent)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_time_msg_time_x.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sub Hdr: Tmp Expanded Message Header, which assigns different functionalities to a MessageType by
-- defining additional subcategories for it

taifex_taifexderivatives_orderentry_tmp_v2_18_8.sub_hdr = {}

-- Size: Sub Hdr
taifex_taifexderivatives_orderentry_tmp_v2_18_8.sub_hdr.size =
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_type_ext.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.preserve.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_time_ns.size

-- Display: Sub Hdr
taifex_taifexderivatives_orderentry_tmp_v2_18_8.sub_hdr.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sub Hdr
taifex_taifexderivatives_orderentry_tmp_v2_18_8.sub_hdr.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Msg Type Ext: uint8
  index, msg_type_ext = taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_type_ext.dissect(buffer, index, packet, parent)

  -- Preserve: uint8
  index, preserve = taifex_taifexderivatives_orderentry_tmp_v2_18_8.preserve.dissect(buffer, index, packet, parent)

  -- Msg Time Ns: uint32
  index, msg_time_ns = taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_time_ns.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sub Hdr
taifex_taifexderivatives_orderentry_tmp_v2_18_8.sub_hdr.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.sub_hdr, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.sub_hdr.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.sub_hdr.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.sub_hdr.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Flex Bulletin Report Message: FLEX bulletin news and file ready notice, which Taifex sends to
-- report a FLEX bulletin or to notify the futures commission merchant that a FLEX file is ready.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_bulletin_report_message = {}

-- Calculate size of: Flex Bulletin Report Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_bulletin_report_message.size = function(buffer, offset)
  local index = 0

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.sub_hdr.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.wide_status_code.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_req_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_seq.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_time_msg_time_x.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.system_type.size

  -- Parse runtime size of: Data Char Hdr Msg Length 1525
  local msg_length = buffer(offset + index - 42, 2):uint()
  index = index + msg_length - 40

  return index
end

-- Display: Flex Bulletin Report Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_bulletin_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Flex Bulletin Report Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_bulletin_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sub Hdr: Struct of 3 fields
  index, sub_hdr = taifex_taifexderivatives_orderentry_tmp_v2_18_8.sub_hdr.dissect(buffer, index, packet, parent)

  -- Wide Status Code: uint16
  index, wide_status_code = taifex_taifexderivatives_orderentry_tmp_v2_18_8.wide_status_code.dissect(buffer, index, packet, parent)

  -- Fcm Req Id: uint32
  index, fcm_req_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_req_id.dissect(buffer, index, packet, parent)

  -- Bulletin Seq: uint32
  index, bulletin_seq = taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_seq.dissect(buffer, index, packet, parent)

  -- Bulletin Time Msg Time X: Struct of 2 fields
  index, bulletin_time_msg_time_x = taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_time_msg_time_x.dissect(buffer, index, packet, parent)

  -- System Type: uint8
  index, system_type = taifex_taifexderivatives_orderentry_tmp_v2_18_8.system_type.dissect(buffer, index, packet, parent)

  -- Dependency element: Msg Length
  local msg_length = buffer(offset - 17, 2):uint()

  -- Runtime Size Of: Data Char Hdr Msg Length 1525
  local size_of_data_char_hdr_msg_length_1525 = msg_length - 40

  -- Data Char Hdr Msg Length 1525: char
  index, data_char_hdr_msg_length_1525 = taifex_taifexderivatives_orderentry_tmp_v2_18_8.data_char_hdr_msg_length_1525.dissect(buffer, index, packet, parent, size_of_data_char_hdr_msg_length_1525)

  return index
end

-- Dissect: Flex Bulletin Report Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_bulletin_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.flex_bulletin_report_message, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_bulletin_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_bulletin_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_bulletin_report_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Flex Bulletin Request Message: FLEX Bulletin request, with which the futures commission merchant
-- requests a FLEX file from Taifex, one request per session in ten seconds.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_bulletin_request_message = {}

-- Calculate size of: Flex Bulletin Request Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_bulletin_request_message.size = function(buffer, offset)
  local index = 0

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.sub_hdr.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_req_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_req_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.system_type.size

  -- Parse runtime size of: Data Char Hdr Msg Length 1515
  local msg_length = buffer(offset + index - 32, 2):uint()
  index = index + msg_length - 30

  return index
end

-- Display: Flex Bulletin Request Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_bulletin_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Flex Bulletin Request Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_bulletin_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sub Hdr: Struct of 3 fields
  index, sub_hdr = taifex_taifexderivatives_orderentry_tmp_v2_18_8.sub_hdr.dissect(buffer, index, packet, parent)

  -- Fcm Req Id: uint32
  index, fcm_req_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_req_id.dissect(buffer, index, packet, parent)

  -- Bulletin Req Id: uint32
  index, bulletin_req_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_req_id.dissect(buffer, index, packet, parent)

  -- System Type: uint8
  index, system_type = taifex_taifexderivatives_orderentry_tmp_v2_18_8.system_type.dissect(buffer, index, packet, parent)

  -- Dependency element: Msg Length
  local msg_length = buffer(offset - 17, 2):uint()

  -- Runtime Size Of: Data Char Hdr Msg Length 1515
  local size_of_data_char_hdr_msg_length_1515 = msg_length - 30

  -- Data Char Hdr Msg Length 1515: char
  index, data_char_hdr_msg_length_1515 = taifex_taifexderivatives_orderentry_tmp_v2_18_8.data_char_hdr_msg_length_1515.dissect(buffer, index, packet, parent, size_of_data_char_hdr_msg_length_1515)

  return index
end

-- Dissect: Flex Bulletin Request Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_bulletin_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.flex_bulletin_request_message, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_bulletin_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_bulletin_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_bulletin_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Flex Product Definition Message: FLEX Product Definition message, with which Taifex answers a
-- FLEX Product Definition request.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_product_definition_message = {}

-- Size: Flex Product Definition Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_product_definition_message.size =
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.sub_hdr.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.security_request_type.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.security_req_id.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.wide_status_code.size

-- Display: Flex Product Definition Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_product_definition_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Flex Product Definition Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_product_definition_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sub Hdr: Struct of 3 fields
  index, sub_hdr = taifex_taifexderivatives_orderentry_tmp_v2_18_8.sub_hdr.dissect(buffer, index, packet, parent)

  -- Security Request Type: char
  index, security_request_type = taifex_taifexderivatives_orderentry_tmp_v2_18_8.security_request_type.dissect(buffer, index, packet, parent)

  -- Security Req Id: uint32
  index, security_req_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.security_req_id.dissect(buffer, index, packet, parent)

  -- Wide Status Code: uint16
  index, wide_status_code = taifex_taifexderivatives_orderentry_tmp_v2_18_8.wide_status_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Flex Product Definition Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_product_definition_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.flex_product_definition_message, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_product_definition_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_product_definition_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_product_definition_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Send Flex Group Report Resend Message: Send FLEX group report resend message, which carries the
-- group report messages between request_start_seq plus one and end_out_bound_num, split across
-- several messages where they exceed one message.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.send_flex_group_report_resend_message = {}

-- Calculate size of: Send Flex Group Report Resend Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.send_flex_group_report_resend_message.size = function(buffer, offset)
  local index = 0

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.sub_hdr.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.wide_status_code.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.part_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.is_eof.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.file_size.size

  -- Parse runtime size of: Data Uint 8 Hdr Msg Length 1514
  local msg_length = buffer(offset + index - 31, 2):uint()
  index = index + msg_length - 29

  return index
end

-- Display: Send Flex Group Report Resend Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.send_flex_group_report_resend_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Send Flex Group Report Resend Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.send_flex_group_report_resend_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sub Hdr: Struct of 3 fields
  index, sub_hdr = taifex_taifexderivatives_orderentry_tmp_v2_18_8.sub_hdr.dissect(buffer, index, packet, parent)

  -- Wide Status Code: uint16
  index, wide_status_code = taifex_taifexderivatives_orderentry_tmp_v2_18_8.wide_status_code.dissect(buffer, index, packet, parent)

  -- Part Id: uint8
  index, part_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.part_id.dissect(buffer, index, packet, parent)

  -- Is Eof: uint8
  index, is_eof = taifex_taifexderivatives_orderentry_tmp_v2_18_8.is_eof.dissect(buffer, index, packet, parent)

  -- File Size: uint32
  index, file_size = taifex_taifexderivatives_orderentry_tmp_v2_18_8.file_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Msg Length
  local msg_length = buffer(offset - 17, 2):uint()

  -- Runtime Size Of: Data Uint 8 Hdr Msg Length 1514
  local size_of_data_uint_8_hdr_msg_length_1514 = msg_length - 29

  -- Data Uint 8 Hdr Msg Length 1514: uint8
  index, data_uint_8_hdr_msg_length_1514 = taifex_taifexderivatives_orderentry_tmp_v2_18_8.data_uint_8_hdr_msg_length_1514.dissect(buffer, index, packet, parent, size_of_data_uint_8_hdr_msg_length_1514)

  return index
end

-- Dissect: Send Flex Group Report Resend Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.send_flex_group_report_resend_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.send_flex_group_report_resend_message, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.send_flex_group_report_resend_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.send_flex_group_report_resend_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.send_flex_group_report_resend_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Leg Sym Symbol Txt X: FLEX Textual Single Product Symbol, naming a FLEX product by the product
-- symbol of the XP08 product and time flow group definition file

taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_sym_symbol_txt_x = {}

-- Size: Leg Sym Symbol Txt X
taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_sym_symbol_txt_x.size =
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.prod_id.size

-- Display: Leg Sym Symbol Txt X
taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_sym_symbol_txt_x.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Leg Sym Symbol Txt X
taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_sym_symbol_txt_x.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Prod Id: char[20]
  index, prod_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.prod_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Leg Sym Symbol Txt X
taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_sym_symbol_txt_x.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.leg_sym_symbol_txt_x, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_sym_symbol_txt_x.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_sym_symbol_txt_x.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_sym_symbol_txt_x.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Leg Entry Txt: One leg of a multi leg FLEX order whose product is named by a textual product
-- symbol

taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_entry_txt = {}

-- Size: Leg Entry Txt
taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_entry_txt.size =
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_sym_symbol_txt_x.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_side.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_qty.size

-- Display: Leg Entry Txt
taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_entry_txt.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Leg Entry Txt
taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_entry_txt.fields = function(buffer, offset, packet, parent, leg_entry_txt_index)
  local index = offset

  -- Implicit Leg Entry Txt Index
  if leg_entry_txt_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.leg_entry_txt_index, leg_entry_txt_index)
    tree.set_generated(iteration)
  end

  -- Leg Sym Symbol Txt X: Struct of 1 fields
  index, leg_sym_symbol_txt_x = taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_sym_symbol_txt_x.dissect(buffer, index, packet, parent)

  -- Leg Side: uint8
  index, leg_side = taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_side.dissect(buffer, index, packet, parent)

  -- Leg Qty: uint16
  index, leg_qty = taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_qty.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Leg Entry Txt
taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_entry_txt.dissect = function(buffer, offset, packet, parent, leg_entry_txt_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.leg_entry_txt, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_entry_txt.fields(buffer, offset, packet, parent, leg_entry_txt_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_entry_txt.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_entry_txt.fields(buffer, offset, packet, parent, leg_entry_txt_index)
  end
end

-- ***********************************************************************
-- Multi Leg Txt: Multi leg FLEX product named by textual product symbols, which section 2.17.1 lays
-- out as a number of legs, the multi leg order code and one block per leg

taifex_taifexderivatives_orderentry_tmp_v2_18_8.multi_leg_txt = {}

-- Calculate size of: Multi Leg Txt
taifex_taifexderivatives_orderentry_tmp_v2_18_8.multi_leg_txt.size = function(buffer, offset)
  local index = 0

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.no_leg.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.comb_op.size

  -- Calculate field size from count
  local leg_entry_txt_count = buffer(offset + index - 2, 1):uint()
  index = index + leg_entry_txt_count * 23

  return index
end

-- Display: Multi Leg Txt
taifex_taifexderivatives_orderentry_tmp_v2_18_8.multi_leg_txt.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Multi Leg Txt
taifex_taifexderivatives_orderentry_tmp_v2_18_8.multi_leg_txt.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- No Leg: uint8
  index, no_leg = taifex_taifexderivatives_orderentry_tmp_v2_18_8.no_leg.dissect(buffer, index, packet, parent)

  -- Comb Op: uint8
  index, comb_op = taifex_taifexderivatives_orderentry_tmp_v2_18_8.comb_op.dissect(buffer, index, packet, parent)

  -- Repeating: Leg Entry Txt
  for leg_entry_txt_index = 1, no_leg do
    index, leg_entry_txt = taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_entry_txt.dissect(buffer, index, packet, parent, leg_entry_txt_index)
  end

  return index
end

-- Dissect: Multi Leg Txt
taifex_taifexderivatives_orderentry_tmp_v2_18_8.multi_leg_txt.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.multi_leg_txt, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.multi_leg_txt.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.multi_leg_txt.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.multi_leg_txt.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Leg Sym Symbol Num X: FLEX Numeric Single Product Serial number, naming a FLEX product by the
-- serial number of the XP08 product and time flow group definition file

taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_sym_symbol_num_x = {}

-- Size: Leg Sym Symbol Num X
taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_sym_symbol_num_x.size =
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.pseq.size

-- Display: Leg Sym Symbol Num X
taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_sym_symbol_num_x.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Leg Sym Symbol Num X
taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_sym_symbol_num_x.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Pseq: uint32
  index, pseq = taifex_taifexderivatives_orderentry_tmp_v2_18_8.pseq.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Leg Sym Symbol Num X
taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_sym_symbol_num_x.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.leg_sym_symbol_num_x, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_sym_symbol_num_x.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_sym_symbol_num_x.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_sym_symbol_num_x.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Leg Entry Num: One leg of a multi leg FLEX order whose product is named by a numeric product
-- serial number

taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_entry_num = {}

-- Size: Leg Entry Num
taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_entry_num.size =
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_sym_symbol_num_x.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_side.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_qty.size

-- Display: Leg Entry Num
taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_entry_num.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Leg Entry Num
taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_entry_num.fields = function(buffer, offset, packet, parent, leg_entry_num_index)
  local index = offset

  -- Implicit Leg Entry Num Index
  if leg_entry_num_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.leg_entry_num_index, leg_entry_num_index)
    tree.set_generated(iteration)
  end

  -- Leg Sym Symbol Num X: Struct of 1 fields
  index, leg_sym_symbol_num_x = taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_sym_symbol_num_x.dissect(buffer, index, packet, parent)

  -- Leg Side: uint8
  index, leg_side = taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_side.dissect(buffer, index, packet, parent)

  -- Leg Qty: uint16
  index, leg_qty = taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_qty.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Leg Entry Num
taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_entry_num.dissect = function(buffer, offset, packet, parent, leg_entry_num_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.leg_entry_num, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_entry_num.fields(buffer, offset, packet, parent, leg_entry_num_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_entry_num.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_entry_num.fields(buffer, offset, packet, parent, leg_entry_num_index)
  end
end

-- ***********************************************************************
-- Multi Leg Num: Multi leg FLEX product named by numeric product serial numbers, which section
-- 2.17.1 lays out as a number of legs, the multi leg order code and one block per leg

taifex_taifexderivatives_orderentry_tmp_v2_18_8.multi_leg_num = {}

-- Calculate size of: Multi Leg Num
taifex_taifexderivatives_orderentry_tmp_v2_18_8.multi_leg_num.size = function(buffer, offset)
  local index = 0

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.no_leg.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.comb_op.size

  -- Calculate field size from count
  local leg_entry_num_count = buffer(offset + index - 2, 1):uint()
  index = index + leg_entry_num_count * 7

  return index
end

-- Display: Multi Leg Num
taifex_taifexderivatives_orderentry_tmp_v2_18_8.multi_leg_num.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Multi Leg Num
taifex_taifexderivatives_orderentry_tmp_v2_18_8.multi_leg_num.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- No Leg: uint8
  index, no_leg = taifex_taifexderivatives_orderentry_tmp_v2_18_8.no_leg.dissect(buffer, index, packet, parent)

  -- Comb Op: uint8
  index, comb_op = taifex_taifexderivatives_orderentry_tmp_v2_18_8.comb_op.dissect(buffer, index, packet, parent)

  -- Repeating: Leg Entry Num
  for leg_entry_num_index = 1, no_leg do
    index, leg_entry_num = taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_entry_num.dissect(buffer, index, packet, parent, leg_entry_num_index)
  end

  return index
end

-- Dissect: Multi Leg Num
taifex_taifexderivatives_orderentry_tmp_v2_18_8.multi_leg_num.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.multi_leg_num, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.multi_leg_num.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.multi_leg_num.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.multi_leg_num.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Symbol Txt X: FLEX Textual Single Product Symbol, naming a FLEX product by the product symbol of
-- the XP08 product and time flow group definition file

taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_txt_x = {}

-- Size: Symbol Txt X
taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_txt_x.size =
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.prod_id.size

-- Display: Symbol Txt X
taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_txt_x.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Txt X
taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_txt_x.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Prod Id: char[20]
  index, prod_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.prod_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Symbol Txt X
taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_txt_x.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.symbol_txt_x, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_txt_x.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_txt_x.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_txt_x.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Symbol Num X: FLEX Numeric Single Product Serial number, naming a FLEX product by the serial
-- number of the XP08 product and time flow group definition file

taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_num_x = {}

-- Size: Symbol Num X
taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_num_x.size =
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.pseq.size

-- Display: Symbol Num X
taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_num_x.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Num X
taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_num_x.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Pseq: uint32
  index, pseq = taifex_taifexderivatives_orderentry_tmp_v2_18_8.pseq.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Symbol Num X
taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_num_x.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.symbol_num_x, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_num_x.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_num_x.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_num_x.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sym Flex Product X: Branch

taifex_taifexderivatives_orderentry_tmp_v2_18_8.sym_flex_product_x = {}

-- Dispatch: Sym Flex Product X
taifex_taifexderivatives_orderentry_tmp_v2_18_8.sym_flex_product_x.dispatch = {
  [1] = taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_num_x.dissect,
  [2] = taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_txt_x.dissect,
  [3] = taifex_taifexderivatives_orderentry_tmp_v2_18_8.multi_leg_num.dissect,
  [4] = taifex_taifexderivatives_orderentry_tmp_v2_18_8.multi_leg_txt.dissect,
}

-- Dissect: Sym Flex Product X
taifex_taifexderivatives_orderentry_tmp_v2_18_8.sym_flex_product_x.dissect = function(buffer, offset, packet, parent, msg_type_ext)
  local dissect = taifex_taifexderivatives_orderentry_tmp_v2_18_8.sym_flex_product_x.dispatch[msg_type_ext]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Flex Price Inquiry Reply Message: FLEX Price inquiry reply, with which Taifex answers a FLEX
-- price inquiry input.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_price_inquiry_reply_message = {}

-- Calculate size of: Flex Price Inquiry Reply Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_price_inquiry_reply_message.size = function(buffer, offset)
  local index = 0

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.sub_hdr.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.part_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.wide_status_code.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_no.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_id.size

  -- Calculate runtime size of Sym Flex Product X field
  local sym_flex_product_x_offset = offset + index
  local sym_flex_product_x_type = buffer(sym_flex_product_x_offset - 20, 1):uint()
  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.sym_flex_product_x.size(buffer, sym_flex_product_x_offset, sym_flex_product_x_type)

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_8.size

  return index
end

-- Display: Flex Price Inquiry Reply Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_price_inquiry_reply_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Flex Price Inquiry Reply Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_price_inquiry_reply_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sub Hdr: Struct of 3 fields
  index, sub_hdr = taifex_taifexderivatives_orderentry_tmp_v2_18_8.sub_hdr.dissect(buffer, index, packet, parent)

  -- Part Id: uint8
  index, part_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.part_id.dissect(buffer, index, packet, parent)

  -- Wide Status Code: uint16
  index, wide_status_code = taifex_taifexderivatives_orderentry_tmp_v2_18_8.wide_status_code.dissect(buffer, index, packet, parent)

  -- Order No: char [5]
  index, order_no = taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_no.dissect(buffer, index, packet, parent)

  -- Ord Id: uint32
  index, ord_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_id.dissect(buffer, index, packet, parent)

  -- Fcm Id: uint16
  index, fcm_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_id.dissect(buffer, index, packet, parent)

  -- Dependency element: Msg Type Ext
  local msg_type_ext = buffer(index - 20, 1):uint()

  -- Sym Flex Product X: Runtime Type with 4 branches
  index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.sym_flex_product_x.dissect(buffer, index, packet, parent, msg_type_ext)

  -- Reserved 8: uint8[8]
  if show.padding then
    index, reserved_8 = taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_8.size
  end

  return index
end

-- Dissect: Flex Price Inquiry Reply Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_price_inquiry_reply_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.flex_price_inquiry_reply_message, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_price_inquiry_reply_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_price_inquiry_reply_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_price_inquiry_reply_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Flex Error Report Message: FLEX Error Report, with which Taifex rejects a FLEX order, quote or
-- inquiry.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_error_report_message = {}

-- Size: Flex Error Report Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_error_report_message.size =
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.sub_hdr.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.part_id.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.ori_message_type.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.wide_status_code.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.exec_type.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_id.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_no.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_id.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.user_define.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.rpt_seq.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.side.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_12.size

-- Display: Flex Error Report Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_error_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Flex Error Report Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_error_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sub Hdr: Struct of 3 fields
  index, sub_hdr = taifex_taifexderivatives_orderentry_tmp_v2_18_8.sub_hdr.dissect(buffer, index, packet, parent)

  -- Part Id: uint8
  index, part_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.part_id.dissect(buffer, index, packet, parent)

  -- Ori Message Type: uint8
  index, ori_message_type = taifex_taifexderivatives_orderentry_tmp_v2_18_8.ori_message_type.dissect(buffer, index, packet, parent)

  -- Wide Status Code: uint16
  index, wide_status_code = taifex_taifexderivatives_orderentry_tmp_v2_18_8.wide_status_code.dissect(buffer, index, packet, parent)

  -- Exec Type: char
  index, exec_type = taifex_taifexderivatives_orderentry_tmp_v2_18_8.exec_type.dissect(buffer, index, packet, parent)

  -- Fcm Id: uint16
  index, fcm_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_id.dissect(buffer, index, packet, parent)

  -- Order No: char [5]
  index, order_no = taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_no.dissect(buffer, index, packet, parent)

  -- Ord Id: uint32
  index, ord_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_id.dissect(buffer, index, packet, parent)

  -- User Define: char [8]
  index, user_define = taifex_taifexderivatives_orderentry_tmp_v2_18_8.user_define.dissect(buffer, index, packet, parent)

  -- Rpt Seq: uint32
  index, rpt_seq = taifex_taifexderivatives_orderentry_tmp_v2_18_8.rpt_seq.dissect(buffer, index, packet, parent)

  -- Side: uint8
  index, side = taifex_taifexderivatives_orderentry_tmp_v2_18_8.side.dissect(buffer, index, packet, parent)

  -- Reserved 12: uint8[12]
  if show.padding then
    index, reserved_12 = taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_12.dissect(buffer, index, packet, parent)
  else
    index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_12.size
  end

  return index
end

-- Dissect: Flex Error Report Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_error_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.flex_error_report_message, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_error_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_error_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_error_report_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Transact Time Msg Time X: Tmp Expanded Time Format, the seconds since the epoch and the billionth
-- of a second, which the FLEX reports carry in place of msg_time

taifex_taifexderivatives_orderentry_tmp_v2_18_8.transact_time_msg_time_x = {}

-- Size: Transact Time Msg Time X
taifex_taifexderivatives_orderentry_tmp_v2_18_8.transact_time_msg_time_x.size =
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_time_x_epoch_s.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.nanosecond.size

-- Display: Transact Time Msg Time X
taifex_taifexderivatives_orderentry_tmp_v2_18_8.transact_time_msg_time_x.display = function(packet, parent, value)
  -- Check null value
  if value == nil then
    return "No Value"

  end

  -- Parse unix nanosecond timestamp
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  local format = taifex_taifexderivatives_orderentry_tmp_v2_18_8.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return os.date(format, seconds)..string.format("%09d", nanoseconds)
end

-- Dissect Fields: Transact Time Msg Time X
taifex_taifexderivatives_orderentry_tmp_v2_18_8.transact_time_msg_time_x.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Msg Time X Epoch S: uint32
  index, msg_time_x_epoch_s = taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_time_x_epoch_s.dissect(buffer, index, packet, parent)

  -- Nanosecond: uint32
  index, nanosecond = taifex_taifexderivatives_orderentry_tmp_v2_18_8.nanosecond.dissect(buffer, index, packet, parent)

  -- Composite value
  local transact_time_msg_time_x = UInt64.new(msg_time_x_epoch_s) * 1000000000 + nanosecond

  return index, transact_time_msg_time_x
end

-- Dissect: Transact Time Msg Time X
taifex_taifexderivatives_orderentry_tmp_v2_18_8.transact_time_msg_time_x.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- An absolute time item carries its value from the moment it is created,
    -- so the parts are read here rather than taken from the fields below it
    local msg_time_x_epoch_s = buffer(offset, 4):uint()
    local nanosecond = buffer(offset + 4, 4):uint()
    local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.transact_time_msg_time_x.size
    -- The preference picks the field declared in its time base
    local field = omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.transact_time_msg_time_x_utc
    if taifex_taifexderivatives_orderentry_tmp_v2_18_8.timestamp_format == 2 then field = omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.transact_time_msg_time_x end
    parent = tree.add(parent, field, buffer(offset, length), NSTime.new(msg_time_x_epoch_s, nanosecond))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.transact_time_msg_time_x.fields(buffer, offset, packet, parent)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.transact_time_msg_time_x.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Org Trans Time Msg Time X: Tmp Expanded Time Format, the seconds since the epoch and the
-- billionth of a second, which the FLEX reports carry in place of msg_time

taifex_taifexderivatives_orderentry_tmp_v2_18_8.org_trans_time_msg_time_x = {}

-- Size: Org Trans Time Msg Time X
taifex_taifexderivatives_orderentry_tmp_v2_18_8.org_trans_time_msg_time_x.size =
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_time_x_epoch_s.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.nanosecond.size

-- Display: Org Trans Time Msg Time X
taifex_taifexderivatives_orderentry_tmp_v2_18_8.org_trans_time_msg_time_x.display = function(packet, parent, value)
  -- Check null value
  if value == nil then
    return "No Value"

  end

  -- Parse unix nanosecond timestamp
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  local format = taifex_taifexderivatives_orderentry_tmp_v2_18_8.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return os.date(format, seconds)..string.format("%09d", nanoseconds)
end

-- Dissect Fields: Org Trans Time Msg Time X
taifex_taifexderivatives_orderentry_tmp_v2_18_8.org_trans_time_msg_time_x.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Msg Time X Epoch S: uint32
  index, msg_time_x_epoch_s = taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_time_x_epoch_s.dissect(buffer, index, packet, parent)

  -- Nanosecond: uint32
  index, nanosecond = taifex_taifexderivatives_orderentry_tmp_v2_18_8.nanosecond.dissect(buffer, index, packet, parent)

  -- Composite value
  local org_trans_time_msg_time_x = UInt64.new(msg_time_x_epoch_s) * 1000000000 + nanosecond

  return index, org_trans_time_msg_time_x
end

-- Dissect: Org Trans Time Msg Time X
taifex_taifexderivatives_orderentry_tmp_v2_18_8.org_trans_time_msg_time_x.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- An absolute time item carries its value from the moment it is created,
    -- so the parts are read here rather than taken from the fields below it
    local msg_time_x_epoch_s = buffer(offset, 4):uint()
    local nanosecond = buffer(offset + 4, 4):uint()
    local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.org_trans_time_msg_time_x.size
    -- The preference picks the field declared in its time base
    local field = omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.org_trans_time_msg_time_x_utc
    if taifex_taifexderivatives_orderentry_tmp_v2_18_8.timestamp_format == 2 then field = omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.org_trans_time_msg_time_x end
    parent = tree.add(parent, field, buffer(offset, length), NSTime.new(msg_time_x_epoch_s, nanosecond))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.org_trans_time_msg_time_x.fields(buffer, offset, packet, parent)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.org_trans_time_msg_time_x.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Leg Report Txt: One leg of a multi leg FLEX order status report whose product is named by a
-- textual product symbol

taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_report_txt = {}

-- Size: Leg Report Txt
taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_report_txt.size =
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_sym_symbol_txt_x.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_side.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_px.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_qty.size

-- Display: Leg Report Txt
taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_report_txt.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Leg Report Txt
taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_report_txt.fields = function(buffer, offset, packet, parent, leg_report_txt_index)
  local index = offset

  -- Implicit Leg Report Txt Index
  if leg_report_txt_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.leg_report_txt_index, leg_report_txt_index)
    tree.set_generated(iteration)
  end

  -- Leg Sym Symbol Txt X: Struct of 1 fields
  index, leg_sym_symbol_txt_x = taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_sym_symbol_txt_x.dissect(buffer, index, packet, parent)

  -- Leg Side: uint8
  index, leg_side = taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_side.dissect(buffer, index, packet, parent)

  -- Leg Px: int32
  index, leg_px = taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_px.dissect(buffer, index, packet, parent)

  -- Leg Qty: uint16
  index, leg_qty = taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_qty.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Leg Report Txt
taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_report_txt.dissect = function(buffer, offset, packet, parent, leg_report_txt_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.leg_report_txt, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_report_txt.fields(buffer, offset, packet, parent, leg_report_txt_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_report_txt.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_report_txt.fields(buffer, offset, packet, parent, leg_report_txt_index)
  end
end

-- ***********************************************************************
-- Multi Leg Report Txt: Multi leg FLEX product of an order status report, named by textual product
-- symbols, which section 2.18.1 lays out as the multi leg order code and one block per leg, NoLeg
-- standing ahead of it in the report

taifex_taifexderivatives_orderentry_tmp_v2_18_8.multi_leg_report_txt = {}

-- Calculate size of: Multi Leg Report Txt
taifex_taifexderivatives_orderentry_tmp_v2_18_8.multi_leg_report_txt.size = function(buffer, offset)
  local index = 0

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.comb_op.size

  -- Calculate field size from count
  local leg_report_txt_count = buffer(offset + index - 26, 1):uint()
  index = index + leg_report_txt_count * 27

  return index
end

-- Display: Multi Leg Report Txt
taifex_taifexderivatives_orderentry_tmp_v2_18_8.multi_leg_report_txt.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Multi Leg Report Txt
taifex_taifexderivatives_orderentry_tmp_v2_18_8.multi_leg_report_txt.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Comb Op: uint8
  index, comb_op = taifex_taifexderivatives_orderentry_tmp_v2_18_8.comb_op.dissect(buffer, index, packet, parent)

  -- Dependency element: No Leg
  local no_leg = buffer(offset - 25, 1):uint()

  -- Repeating: Leg Report Txt
  for leg_report_txt_index = 1, no_leg do
    index, leg_report_txt = taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_report_txt.dissect(buffer, index, packet, parent, leg_report_txt_index)
  end

  return index
end

-- Dissect: Multi Leg Report Txt
taifex_taifexderivatives_orderentry_tmp_v2_18_8.multi_leg_report_txt.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.multi_leg_report_txt, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.multi_leg_report_txt.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.multi_leg_report_txt.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.multi_leg_report_txt.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Leg Report Num: One leg of a multi leg FLEX order status report whose product is named by a
-- numeric product serial number

taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_report_num = {}

-- Size: Leg Report Num
taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_report_num.size =
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_sym_symbol_num_x.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_side.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_px.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_qty.size

-- Display: Leg Report Num
taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_report_num.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Leg Report Num
taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_report_num.fields = function(buffer, offset, packet, parent, leg_report_num_index)
  local index = offset

  -- Implicit Leg Report Num Index
  if leg_report_num_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.leg_report_num_index, leg_report_num_index)
    tree.set_generated(iteration)
  end

  -- Leg Sym Symbol Num X: Struct of 1 fields
  index, leg_sym_symbol_num_x = taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_sym_symbol_num_x.dissect(buffer, index, packet, parent)

  -- Leg Side: uint8
  index, leg_side = taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_side.dissect(buffer, index, packet, parent)

  -- Leg Px: int32
  index, leg_px = taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_px.dissect(buffer, index, packet, parent)

  -- Leg Qty: uint16
  index, leg_qty = taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_qty.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Leg Report Num
taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_report_num.dissect = function(buffer, offset, packet, parent, leg_report_num_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.leg_report_num, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_report_num.fields(buffer, offset, packet, parent, leg_report_num_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_report_num.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_report_num.fields(buffer, offset, packet, parent, leg_report_num_index)
  end
end

-- ***********************************************************************
-- Multi Leg Report Num: Multi leg FLEX product of an order status report, named by numeric product
-- serial numbers, which section 2.18.1 lays out as the multi leg order code and one block per leg,
-- NoLeg standing ahead of it in the report

taifex_taifexderivatives_orderentry_tmp_v2_18_8.multi_leg_report_num = {}

-- Calculate size of: Multi Leg Report Num
taifex_taifexderivatives_orderentry_tmp_v2_18_8.multi_leg_report_num.size = function(buffer, offset)
  local index = 0

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.comb_op.size

  -- Calculate field size from count
  local leg_report_num_count = buffer(offset + index - 26, 1):uint()
  index = index + leg_report_num_count * 11

  return index
end

-- Display: Multi Leg Report Num
taifex_taifexderivatives_orderentry_tmp_v2_18_8.multi_leg_report_num.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Multi Leg Report Num
taifex_taifexderivatives_orderentry_tmp_v2_18_8.multi_leg_report_num.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Comb Op: uint8
  index, comb_op = taifex_taifexderivatives_orderentry_tmp_v2_18_8.comb_op.dissect(buffer, index, packet, parent)

  -- Dependency element: No Leg
  local no_leg = buffer(offset - 25, 1):uint()

  -- Repeating: Leg Report Num
  for leg_report_num_index = 1, no_leg do
    index, leg_report_num = taifex_taifexderivatives_orderentry_tmp_v2_18_8.leg_report_num.dissect(buffer, index, packet, parent, leg_report_num_index)
  end

  return index
end

-- Dissect: Multi Leg Report Num
taifex_taifexderivatives_orderentry_tmp_v2_18_8.multi_leg_report_num.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.multi_leg_report_num, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.multi_leg_report_num.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.multi_leg_report_num.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.multi_leg_report_num.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sym Flex Report Product X: Branch

taifex_taifexderivatives_orderentry_tmp_v2_18_8.sym_flex_report_product_x = {}

-- Dispatch: Sym Flex Report Product X
taifex_taifexderivatives_orderentry_tmp_v2_18_8.sym_flex_report_product_x.dispatch = {
  [1] = taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_num_x.dissect,
  [2] = taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_txt_x.dissect,
  [3] = taifex_taifexderivatives_orderentry_tmp_v2_18_8.multi_leg_report_num.dissect,
  [4] = taifex_taifexderivatives_orderentry_tmp_v2_18_8.multi_leg_report_txt.dissect,
}

-- Dissect: Sym Flex Report Product X
taifex_taifexderivatives_orderentry_tmp_v2_18_8.sym_flex_report_product_x.dissect = function(buffer, offset, packet, parent, msg_type_ext)
  local dissect = taifex_taifexderivatives_orderentry_tmp_v2_18_8.sym_flex_report_product_x.dispatch[msg_type_ext]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Flex Order Status Report Message: FLEX Order status report, with which Taifex answers a FLEX
-- order input and reports each execution against it, and which is not reported if the L20 version
-- is 0.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_order_status_report_message = {}

-- Calculate size of: Flex Order Status Report Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_order_status_report_message.size = function(buffer, offset)
  local index = 0

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.sub_hdr.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.part_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.no_leg.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.wide_status_code.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.exec_type.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.cm_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_no.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.user_define.size

  -- Calculate runtime size of Sym Flex Report Product X field
  local sym_flex_report_product_x_offset = offset + index
  local sym_flex_report_product_x_type = buffer(sym_flex_report_product_x_offset - 32, 1):uint()
  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.sym_flex_report_product_x.size(buffer, sym_flex_report_product_x_offset, sym_flex_report_product_x_type)

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.price.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.qty.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_acno.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_flag.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.side.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_type.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.time_in_force.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.position_effect.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.last_px.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.last_qty.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.px_subtotal.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.cum_qty.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.leaves_qty.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.before_qty.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.org_trans_time_msg_time_x.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.transact_time_msg_time_x.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.target_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.uniq_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.rpt_seq.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.rpt_session_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.rpt_session_seq.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_12.size

  return index
end

-- Display: Flex Order Status Report Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_order_status_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Flex Order Status Report Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_order_status_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sub Hdr: Struct of 3 fields
  index, sub_hdr = taifex_taifexderivatives_orderentry_tmp_v2_18_8.sub_hdr.dissect(buffer, index, packet, parent)

  -- Part Id: uint8
  index, part_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.part_id.dissect(buffer, index, packet, parent)

  -- No Leg: uint8
  index, no_leg = taifex_taifexderivatives_orderentry_tmp_v2_18_8.no_leg.dissect(buffer, index, packet, parent)

  -- Wide Status Code: uint16
  index, wide_status_code = taifex_taifexderivatives_orderentry_tmp_v2_18_8.wide_status_code.dissect(buffer, index, packet, parent)

  -- Exec Type: char
  index, exec_type = taifex_taifexderivatives_orderentry_tmp_v2_18_8.exec_type.dissect(buffer, index, packet, parent)

  -- Cm Id: uint16
  index, cm_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.cm_id.dissect(buffer, index, packet, parent)

  -- Fcm Id: uint16
  index, fcm_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_id.dissect(buffer, index, packet, parent)

  -- Order No: char [5]
  index, order_no = taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_no.dissect(buffer, index, packet, parent)

  -- Ord Id: uint32
  index, ord_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_id.dissect(buffer, index, packet, parent)

  -- User Define: char [8]
  index, user_define = taifex_taifexderivatives_orderentry_tmp_v2_18_8.user_define.dissect(buffer, index, packet, parent)

  -- Dependency element: Msg Type Ext
  local msg_type_ext = buffer(index - 32, 1):uint()

  -- Sym Flex Report Product X: Runtime Type with 4 branches
  index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.sym_flex_report_product_x.dissect(buffer, index, packet, parent, msg_type_ext)

  -- Price: int32
  index, price = taifex_taifexderivatives_orderentry_tmp_v2_18_8.price.dissect(buffer, index, packet, parent)

  -- Qty: uint16
  index, qty = taifex_taifexderivatives_orderentry_tmp_v2_18_8.qty.dissect(buffer, index, packet, parent)

  -- Investor Acno: uint32
  index, investor_acno = taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_acno.dissect(buffer, index, packet, parent)

  -- Investor Flag: char
  index, investor_flag = taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_flag.dissect(buffer, index, packet, parent)

  -- Side: uint8
  index, side = taifex_taifexderivatives_orderentry_tmp_v2_18_8.side.dissect(buffer, index, packet, parent)

  -- Ord Type: uint8
  index, ord_type = taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_type.dissect(buffer, index, packet, parent)

  -- Time In Force: uint8
  index, time_in_force = taifex_taifexderivatives_orderentry_tmp_v2_18_8.time_in_force.dissect(buffer, index, packet, parent)

  -- Position Effect: char
  index, position_effect = taifex_taifexderivatives_orderentry_tmp_v2_18_8.position_effect.dissect(buffer, index, packet, parent)

  -- Last Px: int32
  index, last_px = taifex_taifexderivatives_orderentry_tmp_v2_18_8.last_px.dissect(buffer, index, packet, parent)

  -- Last Qty: uint16
  index, last_qty = taifex_taifexderivatives_orderentry_tmp_v2_18_8.last_qty.dissect(buffer, index, packet, parent)

  -- Px Subtotal: int64
  index, px_subtotal = taifex_taifexderivatives_orderentry_tmp_v2_18_8.px_subtotal.dissect(buffer, index, packet, parent)

  -- Cum Qty: uint16
  index, cum_qty = taifex_taifexderivatives_orderentry_tmp_v2_18_8.cum_qty.dissect(buffer, index, packet, parent)

  -- Leaves Qty: uint16
  index, leaves_qty = taifex_taifexderivatives_orderentry_tmp_v2_18_8.leaves_qty.dissect(buffer, index, packet, parent)

  -- Before Qty: uint16
  index, before_qty = taifex_taifexderivatives_orderentry_tmp_v2_18_8.before_qty.dissect(buffer, index, packet, parent)

  -- Org Trans Time Msg Time X: Struct of 2 fields
  index, org_trans_time_msg_time_x = taifex_taifexderivatives_orderentry_tmp_v2_18_8.org_trans_time_msg_time_x.dissect(buffer, index, packet, parent)

  -- Transact Time Msg Time X: Struct of 2 fields
  index, transact_time_msg_time_x = taifex_taifexderivatives_orderentry_tmp_v2_18_8.transact_time_msg_time_x.dissect(buffer, index, packet, parent)

  -- Target Id: uint8
  index, target_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.target_id.dissect(buffer, index, packet, parent)

  -- Uniq Id: uint32
  index, uniq_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.uniq_id.dissect(buffer, index, packet, parent)

  -- Rpt Seq: uint32
  index, rpt_seq = taifex_taifexderivatives_orderentry_tmp_v2_18_8.rpt_seq.dissect(buffer, index, packet, parent)

  -- Rpt Session Id: uint16
  index, rpt_session_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.rpt_session_id.dissect(buffer, index, packet, parent)

  -- Rpt Session Seq: uint32
  index, rpt_session_seq = taifex_taifexderivatives_orderentry_tmp_v2_18_8.rpt_session_seq.dissect(buffer, index, packet, parent)

  -- Reserved 12: uint8[12]
  if show.padding then
    index, reserved_12 = taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_12.dissect(buffer, index, packet, parent)
  else
    index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_12.size
  end

  return index
end

-- Dissect: Flex Order Status Report Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_order_status_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.flex_order_status_report_message, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_order_status_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_order_status_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_order_status_report_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Flex Product Definition Request Message: FLEX Product Definition request message, which the
-- futures commission merchant submits through the order and execution report line and Taifex
-- answers with RX20.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_product_definition_request_message = {}

-- Size: Flex Product Definition Request Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_product_definition_request_message.size =
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.sub_hdr.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.security_request_type.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.security_req_id.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.type.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_id.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_acno.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.application_type.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.root_symbol.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.expiry_type.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.contract_date.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.strike_price.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.call_put_code.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_20.size

-- Display: Flex Product Definition Request Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_product_definition_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Flex Product Definition Request Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_product_definition_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sub Hdr: Struct of 3 fields
  index, sub_hdr = taifex_taifexderivatives_orderentry_tmp_v2_18_8.sub_hdr.dissect(buffer, index, packet, parent)

  -- Security Request Type: char
  index, security_request_type = taifex_taifexderivatives_orderentry_tmp_v2_18_8.security_request_type.dissect(buffer, index, packet, parent)

  -- Security Req Id: uint32
  index, security_req_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.security_req_id.dissect(buffer, index, packet, parent)

  -- Type: char
  index, type = taifex_taifexderivatives_orderentry_tmp_v2_18_8.type.dissect(buffer, index, packet, parent)

  -- Fcm Id: uint16
  index, fcm_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_id.dissect(buffer, index, packet, parent)

  -- Investor Acno: uint32
  index, investor_acno = taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_acno.dissect(buffer, index, packet, parent)

  -- Application Type: char
  index, application_type = taifex_taifexderivatives_orderentry_tmp_v2_18_8.application_type.dissect(buffer, index, packet, parent)

  -- Root Symbol: char[3]
  index, root_symbol = taifex_taifexderivatives_orderentry_tmp_v2_18_8.root_symbol.dissect(buffer, index, packet, parent)

  -- Expiry Type: char
  index, expiry_type = taifex_taifexderivatives_orderentry_tmp_v2_18_8.expiry_type.dissect(buffer, index, packet, parent)

  -- Contract Date: char[8]
  index, contract_date = taifex_taifexderivatives_orderentry_tmp_v2_18_8.contract_date.dissect(buffer, index, packet, parent)

  -- Strike Price: uint32
  index, strike_price = taifex_taifexderivatives_orderentry_tmp_v2_18_8.strike_price.dissect(buffer, index, packet, parent)

  -- Call Put Code: char
  index, call_put_code = taifex_taifexderivatives_orderentry_tmp_v2_18_8.call_put_code.dissect(buffer, index, packet, parent)

  -- Reserved 20: char[20]
  if show.padding then
    index, reserved_20 = taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_20.dissect(buffer, index, packet, parent)
  else
    index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_20.size
  end

  return index
end

-- Dissect: Flex Product Definition Request Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_product_definition_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.flex_product_definition_request_message, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_product_definition_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_product_definition_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_product_definition_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Temporary Suspension Of Supplementary Flex Group Report Message: Temporary suspension of
-- supplementary FLEX group report message, with which the futures commission merchant pauses the
-- supplementation of a partition.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.temporary_suspension_of_supplementary_flex_group_report_message = {}

-- Size: Temporary Suspension Of Supplementary Flex Group Report Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.temporary_suspension_of_supplementary_flex_group_report_message.size =
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.sub_hdr.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.part_id.size

-- Display: Temporary Suspension Of Supplementary Flex Group Report Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.temporary_suspension_of_supplementary_flex_group_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Temporary Suspension Of Supplementary Flex Group Report Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.temporary_suspension_of_supplementary_flex_group_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sub Hdr: Struct of 3 fields
  index, sub_hdr = taifex_taifexderivatives_orderentry_tmp_v2_18_8.sub_hdr.dissect(buffer, index, packet, parent)

  -- Part Id: uint8
  index, part_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.part_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Temporary Suspension Of Supplementary Flex Group Report Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.temporary_suspension_of_supplementary_flex_group_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.temporary_suspension_of_supplementary_flex_group_report_message, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.temporary_suspension_of_supplementary_flex_group_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.temporary_suspension_of_supplementary_flex_group_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.temporary_suspension_of_supplementary_flex_group_report_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Request For Supplementary Flex Group Report Message: Request for supplementary FLEX group report
-- message, with which the futures commission merchant requests the group messages from
-- request_start_seq plus one to end_out_bound_num.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.request_for_supplementary_flex_group_report_message = {}

-- Size: Request For Supplementary Flex Group Report Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.request_for_supplementary_flex_group_report_message.size =
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.sub_hdr.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.part_id.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.request_start_seq.size

-- Display: Request For Supplementary Flex Group Report Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.request_for_supplementary_flex_group_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Request For Supplementary Flex Group Report Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.request_for_supplementary_flex_group_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sub Hdr: Struct of 3 fields
  index, sub_hdr = taifex_taifexderivatives_orderentry_tmp_v2_18_8.sub_hdr.dissect(buffer, index, packet, parent)

  -- Part Id: uint8
  index, part_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.part_id.dissect(buffer, index, packet, parent)

  -- Request Start Seq: uint32
  index, request_start_seq = taifex_taifexderivatives_orderentry_tmp_v2_18_8.request_start_seq.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Request For Supplementary Flex Group Report Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.request_for_supplementary_flex_group_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.request_for_supplementary_flex_group_report_message, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.request_for_supplementary_flex_group_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.request_for_supplementary_flex_group_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.request_for_supplementary_flex_group_report_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Flex Quote Input Message: FLEX Quote input, sent by a market maker to Taifex.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_quote_input_message = {}

-- Calculate size of: Flex Quote Input Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_quote_input_message.size = function(buffer, offset)
  local index = 0

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.sub_hdr.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.exec_type.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.cm_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_no.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.user_define.size

  -- Calculate runtime size of Sym Flex Product X field
  local sym_flex_product_x_offset = offset + index
  local sym_flex_product_x_type = buffer(sym_flex_product_x_offset - 28, 1):uint()
  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.sym_flex_product_x.size(buffer, sym_flex_product_x_offset, sym_flex_product_x_type)

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.bid_px.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.offer_px.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.bid_size.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.offer_size.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_acno.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_flag.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.time_in_force.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.position_effect.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_12.size

  return index
end

-- Display: Flex Quote Input Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_quote_input_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Flex Quote Input Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_quote_input_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sub Hdr: Struct of 3 fields
  index, sub_hdr = taifex_taifexderivatives_orderentry_tmp_v2_18_8.sub_hdr.dissect(buffer, index, packet, parent)

  -- Exec Type: char
  index, exec_type = taifex_taifexderivatives_orderentry_tmp_v2_18_8.exec_type.dissect(buffer, index, packet, parent)

  -- Cm Id: uint16
  index, cm_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.cm_id.dissect(buffer, index, packet, parent)

  -- Fcm Id: uint16
  index, fcm_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_id.dissect(buffer, index, packet, parent)

  -- Order No: char [5]
  index, order_no = taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_no.dissect(buffer, index, packet, parent)

  -- Ord Id: uint32
  index, ord_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_id.dissect(buffer, index, packet, parent)

  -- User Define: char [8]
  index, user_define = taifex_taifexderivatives_orderentry_tmp_v2_18_8.user_define.dissect(buffer, index, packet, parent)

  -- Dependency element: Msg Type Ext
  local msg_type_ext = buffer(index - 28, 1):uint()

  -- Sym Flex Product X: Runtime Type with 4 branches
  index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.sym_flex_product_x.dissect(buffer, index, packet, parent, msg_type_ext)

  -- Bid Px: int32
  index, bid_px = taifex_taifexderivatives_orderentry_tmp_v2_18_8.bid_px.dissect(buffer, index, packet, parent)

  -- Offer Px: int32
  index, offer_px = taifex_taifexderivatives_orderentry_tmp_v2_18_8.offer_px.dissect(buffer, index, packet, parent)

  -- Bid Size: uint16
  index, bid_size = taifex_taifexderivatives_orderentry_tmp_v2_18_8.bid_size.dissect(buffer, index, packet, parent)

  -- Offer Size: uint16
  index, offer_size = taifex_taifexderivatives_orderentry_tmp_v2_18_8.offer_size.dissect(buffer, index, packet, parent)

  -- Investor Acno: uint32
  index, investor_acno = taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_acno.dissect(buffer, index, packet, parent)

  -- Investor Flag: char
  index, investor_flag = taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_flag.dissect(buffer, index, packet, parent)

  -- Time In Force: uint8
  index, time_in_force = taifex_taifexderivatives_orderentry_tmp_v2_18_8.time_in_force.dissect(buffer, index, packet, parent)

  -- Position Effect: char
  index, position_effect = taifex_taifexderivatives_orderentry_tmp_v2_18_8.position_effect.dissect(buffer, index, packet, parent)

  -- Reserved 12: uint8[12]
  if show.padding then
    index, reserved_12 = taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_12.dissect(buffer, index, packet, parent)
  else
    index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_12.size
  end

  return index
end

-- Dissect: Flex Quote Input Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_quote_input_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.flex_quote_input_message, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_quote_input_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_quote_input_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_quote_input_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Flex Price Inquiry Input Message: FLEX Price inquiry input, sent by the futures commission
-- merchant to Taifex.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_price_inquiry_input_message = {}

-- Calculate size of: Flex Price Inquiry Input Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_price_inquiry_input_message.size = function(buffer, offset)
  local index = 0

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.sub_hdr.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_no.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_id.size

  -- Calculate runtime size of Sym Flex Product X field
  local sym_flex_product_x_offset = offset + index
  local sym_flex_product_x_type = buffer(sym_flex_product_x_offset - 17, 1):uint()
  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.sym_flex_product_x.size(buffer, sym_flex_product_x_offset, sym_flex_product_x_type)

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_8.size

  return index
end

-- Display: Flex Price Inquiry Input Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_price_inquiry_input_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Flex Price Inquiry Input Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_price_inquiry_input_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sub Hdr: Struct of 3 fields
  index, sub_hdr = taifex_taifexderivatives_orderentry_tmp_v2_18_8.sub_hdr.dissect(buffer, index, packet, parent)

  -- Order No: char [5]
  index, order_no = taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_no.dissect(buffer, index, packet, parent)

  -- Ord Id: uint32
  index, ord_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_id.dissect(buffer, index, packet, parent)

  -- Fcm Id: uint16
  index, fcm_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_id.dissect(buffer, index, packet, parent)

  -- Dependency element: Msg Type Ext
  local msg_type_ext = buffer(index - 17, 1):uint()

  -- Sym Flex Product X: Runtime Type with 4 branches
  index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.sym_flex_product_x.dissect(buffer, index, packet, parent, msg_type_ext)

  -- Reserved 8: uint8[8]
  if show.padding then
    index, reserved_8 = taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_8.size
  end

  return index
end

-- Dissect: Flex Price Inquiry Input Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_price_inquiry_input_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.flex_price_inquiry_input_message, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_price_inquiry_input_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_price_inquiry_input_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_price_inquiry_input_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Flex Order Input Single Message: FLEX Order input, sent by the futures commission merchant to
-- Taifex and not accepted if the L20 version is 0.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_order_input_single_message = {}

-- Calculate size of: Flex Order Input Single Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_order_input_single_message.size = function(buffer, offset)
  local index = 0

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.sub_hdr.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.exec_type.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.cm_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_no.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.user_define.size

  -- Calculate runtime size of Sym Flex Product X field
  local sym_flex_product_x_offset = offset + index
  local sym_flex_product_x_type = buffer(sym_flex_product_x_offset - 28, 1):uint()
  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.sym_flex_product_x.size(buffer, sym_flex_product_x_offset, sym_flex_product_x_type)

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.price.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.qty.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_acno.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_flag.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.side.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_type.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.time_in_force.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.position_effect.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_12.size

  return index
end

-- Display: Flex Order Input Single Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_order_input_single_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Flex Order Input Single Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_order_input_single_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sub Hdr: Struct of 3 fields
  index, sub_hdr = taifex_taifexderivatives_orderentry_tmp_v2_18_8.sub_hdr.dissect(buffer, index, packet, parent)

  -- Exec Type: char
  index, exec_type = taifex_taifexderivatives_orderentry_tmp_v2_18_8.exec_type.dissect(buffer, index, packet, parent)

  -- Cm Id: uint16
  index, cm_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.cm_id.dissect(buffer, index, packet, parent)

  -- Fcm Id: uint16
  index, fcm_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_id.dissect(buffer, index, packet, parent)

  -- Order No: char [5]
  index, order_no = taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_no.dissect(buffer, index, packet, parent)

  -- Ord Id: uint32
  index, ord_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_id.dissect(buffer, index, packet, parent)

  -- User Define: char [8]
  index, user_define = taifex_taifexderivatives_orderentry_tmp_v2_18_8.user_define.dissect(buffer, index, packet, parent)

  -- Dependency element: Msg Type Ext
  local msg_type_ext = buffer(index - 28, 1):uint()

  -- Sym Flex Product X: Runtime Type with 4 branches
  index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.sym_flex_product_x.dissect(buffer, index, packet, parent, msg_type_ext)

  -- Price: int32
  index, price = taifex_taifexderivatives_orderentry_tmp_v2_18_8.price.dissect(buffer, index, packet, parent)

  -- Qty: uint16
  index, qty = taifex_taifexderivatives_orderentry_tmp_v2_18_8.qty.dissect(buffer, index, packet, parent)

  -- Investor Acno: uint32
  index, investor_acno = taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_acno.dissect(buffer, index, packet, parent)

  -- Investor Flag: char
  index, investor_flag = taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_flag.dissect(buffer, index, packet, parent)

  -- Side: uint8
  index, side = taifex_taifexderivatives_orderentry_tmp_v2_18_8.side.dissect(buffer, index, packet, parent)

  -- Ord Type: uint8
  index, ord_type = taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_type.dissect(buffer, index, packet, parent)

  -- Time In Force: uint8
  index, time_in_force = taifex_taifexderivatives_orderentry_tmp_v2_18_8.time_in_force.dissect(buffer, index, packet, parent)

  -- Position Effect: char
  index, position_effect = taifex_taifexderivatives_orderentry_tmp_v2_18_8.position_effect.dissect(buffer, index, packet, parent)

  -- Reserved 12: uint8[12]
  if show.padding then
    index, reserved_12 = taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_12.dissect(buffer, index, packet, parent)
  else
    index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_12.size
  end

  return index
end

-- Dissect: Flex Order Input Single Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_order_input_single_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.flex_order_input_single_message, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_order_input_single_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_order_input_single_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_order_input_single_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Notification Message: System notification, which Taifex sends on its own initiative and
-- for which the futures commission merchant need not apply.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.system_notification_message = {}

-- Calculate size of: System Notification Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.system_notification_message.size = function(buffer, offset)
  local index = 0

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.status_code.size

  -- Parse runtime size of: Data Char Hdr Msg Length 151
  local msg_length = buffer(offset + index - 18, 2):uint()
  index = index + msg_length - 16

  return index
end

-- Display: System Notification Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.system_notification_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Notification Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.system_notification_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Status Code: uint8
  index, status_code = taifex_taifexderivatives_orderentry_tmp_v2_18_8.status_code.dissect(buffer, index, packet, parent)

  -- Dependency element: Msg Length
  local msg_length = buffer(offset - 17, 2):uint()

  -- Runtime Size Of: Data Char Hdr Msg Length 151
  local size_of_data_char_hdr_msg_length_151 = msg_length - 16

  -- Data Char Hdr Msg Length 151: char
  index, data_char_hdr_msg_length_151 = taifex_taifexderivatives_orderentry_tmp_v2_18_8.data_char_hdr_msg_length_151.dissect(buffer, index, packet, parent, size_of_data_char_hdr_msg_length_151)

  return index
end

-- Dissect: System Notification Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.system_notification_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.system_notification_message, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.system_notification_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.system_notification_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.system_notification_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Setting Message: System setting, with which the futures commission merchant requests a
-- setting such as the Kill Switch.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.system_setting_message = {}

-- Calculate size of: System Setting Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.system_setting_message.size = function(buffer, offset)
  local index = 0

  -- Parse runtime size of: Data Char Hdr Msg Length 15
  local msg_length = buffer(offset + index - 17, 2):uint()
  index = index + msg_length - 15

  return index
end

-- Display: System Setting Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.system_setting_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Setting Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.system_setting_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Msg Length
  local msg_length = buffer(offset - 17, 2):uint()

  -- Runtime Size Of: Data Char Hdr Msg Length 15
  local size_of_data_char_hdr_msg_length_15 = msg_length - 15

  -- Data Char Hdr Msg Length 15: char
  index, data_char_hdr_msg_length_15 = taifex_taifexderivatives_orderentry_tmp_v2_18_8.data_char_hdr_msg_length_15.dissect(buffer, index, packet, parent, size_of_data_char_hdr_msg_length_15)

  return index
end

-- Dissect: System Setting Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.system_setting_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.system_setting_message, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.system_setting_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.system_setting_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.system_setting_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Bulletin Time Msg Time: Tmp time format, the seconds since the epoch and the thousandth of a
-- second

taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_time_msg_time = {}

-- Size: Bulletin Time Msg Time
taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_time_msg_time.size =
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_time_epoch_s.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.ms.size

-- Display: Bulletin Time Msg Time
taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_time_msg_time.display = function(packet, parent, value)
  -- Check null value
  if value == nil then
    return "No Value"

  end

  -- Parse unix millisecond timestamp
  local seconds = (value / UInt64(1000)):tonumber()
  local milliseconds = (value % UInt64(1000)):tonumber()

  local format = taifex_taifexderivatives_orderentry_tmp_v2_18_8.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return os.date(format, seconds)..string.format("%03d", milliseconds)
end

-- Dissect Fields: Bulletin Time Msg Time
taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_time_msg_time.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Msg Time Epoch S: int32
  index, msg_time_epoch_s = taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_time_epoch_s.dissect(buffer, index, packet, parent)

  -- Ms: uint16
  index, ms = taifex_taifexderivatives_orderentry_tmp_v2_18_8.ms.dissect(buffer, index, packet, parent)

  -- Composite value
  local bulletin_time_msg_time = msg_time_epoch_s * 1000 + ms

  return index, bulletin_time_msg_time
end

-- Dissect: Bulletin Time Msg Time
taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_time_msg_time.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- An absolute time item carries its value from the moment it is created,
    -- so the parts are read here rather than taken from the fields below it
    local msg_time_epoch_s = buffer(offset, 4):int()
    local ms = buffer(offset + 4, 2):uint()
    local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_time_msg_time.size
    -- The preference picks the field declared in its time base
    local field = omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.bulletin_time_msg_time_utc
    if taifex_taifexderivatives_orderentry_tmp_v2_18_8.timestamp_format == 2 then field = omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.bulletin_time_msg_time end
    parent = tree.add(parent, field, buffer(offset, length), NSTime.new(msg_time_epoch_s, ms * 1000000))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_time_msg_time.fields(buffer, offset, packet, parent)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_time_msg_time.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Bulletin Report Message: Bulletin news and file ready notice, which Taifex sends to report a
-- bulletin or to notify the futures commission merchant that a file is ready.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_report_message = {}

-- Calculate size of: Bulletin Report Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_report_message.size = function(buffer, offset)
  local index = 0

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.status_code.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_req_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_seq.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_time_msg_time.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.system_type.size

  -- Parse runtime size of: Data Char Hdr Msg Length 1516
  local msg_length = buffer(offset + index - 33, 2):uint()
  index = index + msg_length - 31

  return index
end

-- Display: Bulletin Report Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Bulletin Report Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Status Code: uint8
  index, status_code = taifex_taifexderivatives_orderentry_tmp_v2_18_8.status_code.dissect(buffer, index, packet, parent)

  -- Fcm Req Id: uint32
  index, fcm_req_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_req_id.dissect(buffer, index, packet, parent)

  -- Bulletin Seq: uint32
  index, bulletin_seq = taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_seq.dissect(buffer, index, packet, parent)

  -- Bulletin Time Msg Time: Struct of 2 fields
  index, bulletin_time_msg_time = taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_time_msg_time.dissect(buffer, index, packet, parent)

  -- System Type: uint8
  index, system_type = taifex_taifexderivatives_orderentry_tmp_v2_18_8.system_type.dissect(buffer, index, packet, parent)

  -- Dependency element: Msg Length
  local msg_length = buffer(offset - 17, 2):uint()

  -- Runtime Size Of: Data Char Hdr Msg Length 1516
  local size_of_data_char_hdr_msg_length_1516 = msg_length - 31

  -- Data Char Hdr Msg Length 1516: char
  index, data_char_hdr_msg_length_1516 = taifex_taifexderivatives_orderentry_tmp_v2_18_8.data_char_hdr_msg_length_1516.dissect(buffer, index, packet, parent, size_of_data_char_hdr_msg_length_1516)

  return index
end

-- Dissect: Bulletin Report Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.bulletin_report_message, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_report_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Bulletin Request Message: Bulletin request, with which the futures commission merchant requests a
-- file from Taifex, one request per session in ten seconds.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_request_message = {}

-- Calculate size of: Bulletin Request Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_request_message.size = function(buffer, offset)
  local index = 0

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_req_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_req_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.system_type.size

  -- Parse runtime size of: Data Char Hdr Msg Length 159
  local msg_length = buffer(offset + index - 26, 2):uint()
  index = index + msg_length - 24

  return index
end

-- Display: Bulletin Request Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Bulletin Request Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Fcm Req Id: uint32
  index, fcm_req_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_req_id.dissect(buffer, index, packet, parent)

  -- Bulletin Req Id: uint32
  index, bulletin_req_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_req_id.dissect(buffer, index, packet, parent)

  -- System Type: uint8
  index, system_type = taifex_taifexderivatives_orderentry_tmp_v2_18_8.system_type.dissect(buffer, index, packet, parent)

  -- Dependency element: Msg Length
  local msg_length = buffer(offset - 17, 2):uint()

  -- Runtime Size Of: Data Char Hdr Msg Length 159
  local size_of_data_char_hdr_msg_length_159 = msg_length - 24

  -- Data Char Hdr Msg Length 159: char
  index, data_char_hdr_msg_length_159 = taifex_taifexderivatives_orderentry_tmp_v2_18_8.data_char_hdr_msg_length_159.dissect(buffer, index, packet, parent, size_of_data_char_hdr_msg_length_159)

  return index
end

-- Dissect: Bulletin Request Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.bulletin_request_message, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Transact Time Msg Time: Tmp time format, the seconds since the epoch and the thousandth of a
-- second

taifex_taifexderivatives_orderentry_tmp_v2_18_8.transact_time_msg_time = {}

-- Size: Transact Time Msg Time
taifex_taifexderivatives_orderentry_tmp_v2_18_8.transact_time_msg_time.size =
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_time_epoch_s.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.ms.size

-- Display: Transact Time Msg Time
taifex_taifexderivatives_orderentry_tmp_v2_18_8.transact_time_msg_time.display = function(packet, parent, value)
  -- Check null value
  if value == nil then
    return "No Value"

  end

  -- Parse unix millisecond timestamp
  local seconds = (value / UInt64(1000)):tonumber()
  local milliseconds = (value % UInt64(1000)):tonumber()

  local format = taifex_taifexderivatives_orderentry_tmp_v2_18_8.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return os.date(format, seconds)..string.format("%03d", milliseconds)
end

-- Dissect Fields: Transact Time Msg Time
taifex_taifexderivatives_orderentry_tmp_v2_18_8.transact_time_msg_time.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Msg Time Epoch S: int32
  index, msg_time_epoch_s = taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_time_epoch_s.dissect(buffer, index, packet, parent)

  -- Ms: uint16
  index, ms = taifex_taifexderivatives_orderentry_tmp_v2_18_8.ms.dissect(buffer, index, packet, parent)

  -- Composite value
  local transact_time_msg_time = msg_time_epoch_s * 1000 + ms

  return index, transact_time_msg_time
end

-- Dissect: Transact Time Msg Time
taifex_taifexderivatives_orderentry_tmp_v2_18_8.transact_time_msg_time.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- An absolute time item carries its value from the moment it is created,
    -- so the parts are read here rather than taken from the fields below it
    local msg_time_epoch_s = buffer(offset, 4):int()
    local ms = buffer(offset + 4, 2):uint()
    local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.transact_time_msg_time.size
    -- The preference picks the field declared in its time base
    local field = omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.transact_time_msg_time_utc
    if taifex_taifexderivatives_orderentry_tmp_v2_18_8.timestamp_format == 2 then field = omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.transact_time_msg_time end
    parent = tree.add(parent, field, buffer(offset, length), NSTime.new(msg_time_epoch_s, ms * 1000000))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.transact_time_msg_time.fields(buffer, offset, packet, parent)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.transact_time_msg_time.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Org Trans Time Msg Time: Tmp time format, the seconds since the epoch and the thousandth of a
-- second

taifex_taifexderivatives_orderentry_tmp_v2_18_8.org_trans_time_msg_time = {}

-- Size: Org Trans Time Msg Time
taifex_taifexderivatives_orderentry_tmp_v2_18_8.org_trans_time_msg_time.size =
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_time_epoch_s.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.ms.size

-- Display: Org Trans Time Msg Time
taifex_taifexderivatives_orderentry_tmp_v2_18_8.org_trans_time_msg_time.display = function(packet, parent, value)
  -- Check null value
  if value == nil then
    return "No Value"

  end

  -- Parse unix millisecond timestamp
  local seconds = (value / UInt64(1000)):tonumber()
  local milliseconds = (value % UInt64(1000)):tonumber()

  local format = taifex_taifexderivatives_orderentry_tmp_v2_18_8.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return os.date(format, seconds)..string.format("%03d", milliseconds)
end

-- Dissect Fields: Org Trans Time Msg Time
taifex_taifexderivatives_orderentry_tmp_v2_18_8.org_trans_time_msg_time.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Msg Time Epoch S: int32
  index, msg_time_epoch_s = taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_time_epoch_s.dissect(buffer, index, packet, parent)

  -- Ms: uint16
  index, ms = taifex_taifexderivatives_orderentry_tmp_v2_18_8.ms.dissect(buffer, index, packet, parent)

  -- Composite value
  local org_trans_time_msg_time = msg_time_epoch_s * 1000 + ms

  return index, org_trans_time_msg_time
end

-- Dissect: Org Trans Time Msg Time
taifex_taifexderivatives_orderentry_tmp_v2_18_8.org_trans_time_msg_time.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- An absolute time item carries its value from the moment it is created,
    -- so the parts are read here rather than taken from the fields below it
    local msg_time_epoch_s = buffer(offset, 4):int()
    local ms = buffer(offset + 4, 2):uint()
    local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.org_trans_time_msg_time.size
    -- The preference picks the field declared in its time base
    local field = omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.org_trans_time_msg_time_utc
    if taifex_taifexderivatives_orderentry_tmp_v2_18_8.timestamp_format == 2 then field = omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.org_trans_time_msg_time end
    parent = tree.add(parent, field, buffer(offset, length), NSTime.new(msg_time_epoch_s, ms * 1000000))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.org_trans_time_msg_time.fields(buffer, offset, packet, parent)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.org_trans_time_msg_time.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Symbol Text: Text product ID, naming a product by its Ascii character string symbol

taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_text = {}

-- Size: Symbol Text
taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_text.size =
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol.size

-- Display: Symbol Text
taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_text.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Text
taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_text.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol: char [20]
  index, symbol = taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Symbol Text
taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_text.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.symbol_text, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_text.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_text.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_text.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Symbol Num: Numeric product ID, naming a product by the number Taifex assigns it in each session

taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_num = {}

-- Size: Symbol Num
taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_num.size =
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.pseq_1.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.pseq_2.size + 
  2 * taifex_taifexderivatives_orderentry_tmp_v2_18_8.both_leg_sides.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.comb_op.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_13.size

-- Display: Symbol Num
taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_num.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Num
taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_num.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Pseq 1: uint16
  index, pseq_1 = taifex_taifexderivatives_orderentry_tmp_v2_18_8.pseq_1.dissect(buffer, index, packet, parent)

  -- Pseq 2: uint16
  index, pseq_2 = taifex_taifexderivatives_orderentry_tmp_v2_18_8.pseq_2.dissect(buffer, index, packet, parent)

  -- Array Of: Both Leg Sides
  for both_leg_sides_index = 1, 2 do
    index, both_leg_sides = taifex_taifexderivatives_orderentry_tmp_v2_18_8.both_leg_sides.dissect(buffer, index, packet, parent, both_leg_sides_index)
  end

  -- Comb Op: uint8
  index, comb_op = taifex_taifexderivatives_orderentry_tmp_v2_18_8.comb_op.dissect(buffer, index, packet, parent)

  -- Reserved 13: uint8 [13]
  if show.padding then
    index, reserved_13 = taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_13.dissect(buffer, index, packet, parent)
  else
    index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_13.size
  end

  return index
end

-- Dissect: Symbol Num
taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_num.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.symbol_num, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_num.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_num.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_num.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sym Symbol X: Branch

taifex_taifexderivatives_orderentry_tmp_v2_18_8.sym_symbol_x = {}

-- Dispatch: Sym Symbol X
taifex_taifexderivatives_orderentry_tmp_v2_18_8.sym_symbol_x.dispatch = {
  [1] = taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_num.dissect,
  [2] = taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_text.dissect,
}

-- Dissect: Sym Symbol X
taifex_taifexderivatives_orderentry_tmp_v2_18_8.sym_symbol_x.dissect = function(buffer, offset, packet, parent, symbol_type)
  local dissect = taifex_taifexderivatives_orderentry_tmp_v2_18_8.sym_symbol_x.dispatch[symbol_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Execution Report Including Head Office And Branch Offices Message: Execution report including
-- head office and branch offices, which carries the executions of every protocol and neither the
-- order response nor a deletion or decrease.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.execution_report_including_head_office_and_branch_offices_message = {}

-- Calculate size of: Execution Report Including Head Office And Branch Offices Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.execution_report_including_head_office_and_branch_offices_message.size = function(buffer, offset)
  local index = 0

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.status_code.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.exec_type.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.cm_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_no.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.user_define.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_type.size

  -- Calculate runtime size of Sym Symbol X field
  local sym_symbol_x_offset = offset + index
  local sym_symbol_x_type = buffer(sym_symbol_x_offset - 1, 1):uint()
  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.sym_symbol_x.size(buffer, sym_symbol_x_offset, sym_symbol_x_type)

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.price.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.qty.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_acno.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_flag.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.side.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_type.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.time_in_force.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.position_effect.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.last_px.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.last_qty.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.px_subtotal.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.cum_qty.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.leaves_qty.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.before_qty.size

  index = index + 2 * taifex_taifexderivatives_orderentry_tmp_v2_18_8.both_leg_sides.size

  index = index + 2 * taifex_taifexderivatives_orderentry_tmp_v2_18_8.both_leg_pxs.size

  index = index + 2 * taifex_taifexderivatives_orderentry_tmp_v2_18_8.both_leg_qtys.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.org_trans_time_msg_time.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.transact_time_msg_time.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.target_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.uniq_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.rpt_seq.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.protocol_type.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.rpt_session_id.size

  return index
end

-- Display: Execution Report Including Head Office And Branch Offices Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.execution_report_including_head_office_and_branch_offices_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Report Including Head Office And Branch Offices Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.execution_report_including_head_office_and_branch_offices_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Status Code: uint8
  index, status_code = taifex_taifexderivatives_orderentry_tmp_v2_18_8.status_code.dissect(buffer, index, packet, parent)

  -- Exec Type: char
  index, exec_type = taifex_taifexderivatives_orderentry_tmp_v2_18_8.exec_type.dissect(buffer, index, packet, parent)

  -- Cm Id: uint16
  index, cm_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.cm_id.dissect(buffer, index, packet, parent)

  -- Fcm Id: uint16
  index, fcm_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_id.dissect(buffer, index, packet, parent)

  -- Order No: char [5]
  index, order_no = taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_no.dissect(buffer, index, packet, parent)

  -- Ord Id: uint32
  index, ord_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_id.dissect(buffer, index, packet, parent)

  -- User Define: char [8]
  index, user_define = taifex_taifexderivatives_orderentry_tmp_v2_18_8.user_define.dissect(buffer, index, packet, parent)

  -- Symbol Type: uint8
  index, symbol_type = taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_type.dissect(buffer, index, packet, parent)

  -- Sym Symbol X: Runtime Type with 2 branches
  index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.sym_symbol_x.dissect(buffer, index, packet, parent, symbol_type)

  -- Price: int32
  index, price = taifex_taifexderivatives_orderentry_tmp_v2_18_8.price.dissect(buffer, index, packet, parent)

  -- Qty: uint16
  index, qty = taifex_taifexderivatives_orderentry_tmp_v2_18_8.qty.dissect(buffer, index, packet, parent)

  -- Investor Acno: uint32
  index, investor_acno = taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_acno.dissect(buffer, index, packet, parent)

  -- Investor Flag: char
  index, investor_flag = taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_flag.dissect(buffer, index, packet, parent)

  -- Side: uint8
  index, side = taifex_taifexderivatives_orderentry_tmp_v2_18_8.side.dissect(buffer, index, packet, parent)

  -- Ord Type: uint8
  index, ord_type = taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_type.dissect(buffer, index, packet, parent)

  -- Time In Force: uint8
  index, time_in_force = taifex_taifexderivatives_orderentry_tmp_v2_18_8.time_in_force.dissect(buffer, index, packet, parent)

  -- Position Effect: char
  index, position_effect = taifex_taifexderivatives_orderentry_tmp_v2_18_8.position_effect.dissect(buffer, index, packet, parent)

  -- Last Px: int32
  index, last_px = taifex_taifexderivatives_orderentry_tmp_v2_18_8.last_px.dissect(buffer, index, packet, parent)

  -- Last Qty: uint16
  index, last_qty = taifex_taifexderivatives_orderentry_tmp_v2_18_8.last_qty.dissect(buffer, index, packet, parent)

  -- Px Subtotal: int64
  index, px_subtotal = taifex_taifexderivatives_orderentry_tmp_v2_18_8.px_subtotal.dissect(buffer, index, packet, parent)

  -- Cum Qty: uint16
  index, cum_qty = taifex_taifexderivatives_orderentry_tmp_v2_18_8.cum_qty.dissect(buffer, index, packet, parent)

  -- Leaves Qty: uint16
  index, leaves_qty = taifex_taifexderivatives_orderentry_tmp_v2_18_8.leaves_qty.dissect(buffer, index, packet, parent)

  -- Before Qty: uint16
  index, before_qty = taifex_taifexderivatives_orderentry_tmp_v2_18_8.before_qty.dissect(buffer, index, packet, parent)

  -- Array Of: Both Leg Sides
  for both_leg_sides_index = 1, 2 do
    index, both_leg_sides = taifex_taifexderivatives_orderentry_tmp_v2_18_8.both_leg_sides.dissect(buffer, index, packet, parent, both_leg_sides_index)
  end

  -- Array Of: Both Leg Pxs
  for both_leg_pxs_index = 1, 2 do
    index, both_leg_pxs = taifex_taifexderivatives_orderentry_tmp_v2_18_8.both_leg_pxs.dissect(buffer, index, packet, parent, both_leg_pxs_index)
  end

  -- Array Of: Both Leg Qtys
  for both_leg_qtys_index = 1, 2 do
    index, both_leg_qtys = taifex_taifexderivatives_orderentry_tmp_v2_18_8.both_leg_qtys.dissect(buffer, index, packet, parent, both_leg_qtys_index)
  end

  -- Org Trans Time Msg Time: Struct of 2 fields
  index, org_trans_time_msg_time = taifex_taifexderivatives_orderentry_tmp_v2_18_8.org_trans_time_msg_time.dissect(buffer, index, packet, parent)

  -- Transact Time Msg Time: Struct of 2 fields
  index, transact_time_msg_time = taifex_taifexderivatives_orderentry_tmp_v2_18_8.transact_time_msg_time.dissect(buffer, index, packet, parent)

  -- Target Id: uint8
  index, target_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.target_id.dissect(buffer, index, packet, parent)

  -- Uniq Id: uint32
  index, uniq_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.uniq_id.dissect(buffer, index, packet, parent)

  -- Rpt Seq: uint32
  index, rpt_seq = taifex_taifexderivatives_orderentry_tmp_v2_18_8.rpt_seq.dissect(buffer, index, packet, parent)

  -- Protocol Type: uint8
  index, protocol_type = taifex_taifexderivatives_orderentry_tmp_v2_18_8.protocol_type.dissect(buffer, index, packet, parent)

  -- Rpt Session Id: uint16
  index, rpt_session_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.rpt_session_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Execution Report Including Head Office And Branch Offices Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.execution_report_including_head_office_and_branch_offices_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.execution_report_including_head_office_and_branch_offices_message, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.execution_report_including_head_office_and_branch_offices_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.execution_report_including_head_office_and_branch_offices_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.execution_report_including_head_office_and_branch_offices_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Condensed Version Order Status Report Message: Order status report in its condensed version,
-- which a session receives in place of R02 and R32 when it entered 6 in the ap_code of its request
-- logon.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.condensed_version_order_status_report_message = {}

-- Size: Condensed Version Order Status Report Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.condensed_version_order_status_report_message.size =
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.status_code.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.exec_type.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_id.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_no.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_id.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.user_define.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.side.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.position_effect.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.leaves_qty.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.before_qty.size + 
  2 * taifex_taifexderivatives_orderentry_tmp_v2_18_8.both_leg_pxs.size + 
  2 * taifex_taifexderivatives_orderentry_tmp_v2_18_8.both_leg_qtys.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.transact_time_msg_time.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.uniq_id.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.rpt_seq.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.protocol_type.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.price.size

-- Display: Condensed Version Order Status Report Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.condensed_version_order_status_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Condensed Version Order Status Report Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.condensed_version_order_status_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Status Code: uint8
  index, status_code = taifex_taifexderivatives_orderentry_tmp_v2_18_8.status_code.dissect(buffer, index, packet, parent)

  -- Exec Type: char
  index, exec_type = taifex_taifexderivatives_orderentry_tmp_v2_18_8.exec_type.dissect(buffer, index, packet, parent)

  -- Fcm Id: uint16
  index, fcm_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_id.dissect(buffer, index, packet, parent)

  -- Order No: char [5]
  index, order_no = taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_no.dissect(buffer, index, packet, parent)

  -- Ord Id: uint32
  index, ord_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_id.dissect(buffer, index, packet, parent)

  -- User Define: char [8]
  index, user_define = taifex_taifexderivatives_orderentry_tmp_v2_18_8.user_define.dissect(buffer, index, packet, parent)

  -- Side: uint8
  index, side = taifex_taifexderivatives_orderentry_tmp_v2_18_8.side.dissect(buffer, index, packet, parent)

  -- Position Effect: char
  index, position_effect = taifex_taifexderivatives_orderentry_tmp_v2_18_8.position_effect.dissect(buffer, index, packet, parent)

  -- Leaves Qty: uint16
  index, leaves_qty = taifex_taifexderivatives_orderentry_tmp_v2_18_8.leaves_qty.dissect(buffer, index, packet, parent)

  -- Before Qty: uint16
  index, before_qty = taifex_taifexderivatives_orderentry_tmp_v2_18_8.before_qty.dissect(buffer, index, packet, parent)

  -- Array Of: Both Leg Pxs
  for both_leg_pxs_index = 1, 2 do
    index, both_leg_pxs = taifex_taifexderivatives_orderentry_tmp_v2_18_8.both_leg_pxs.dissect(buffer, index, packet, parent, both_leg_pxs_index)
  end

  -- Array Of: Both Leg Qtys
  for both_leg_qtys_index = 1, 2 do
    index, both_leg_qtys = taifex_taifexderivatives_orderentry_tmp_v2_18_8.both_leg_qtys.dissect(buffer, index, packet, parent, both_leg_qtys_index)
  end

  -- Transact Time Msg Time: Struct of 2 fields
  index, transact_time_msg_time = taifex_taifexderivatives_orderentry_tmp_v2_18_8.transact_time_msg_time.dissect(buffer, index, packet, parent)

  -- Uniq Id: uint32
  index, uniq_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.uniq_id.dissect(buffer, index, packet, parent)

  -- Rpt Seq: uint32
  index, rpt_seq = taifex_taifexderivatives_orderentry_tmp_v2_18_8.rpt_seq.dissect(buffer, index, packet, parent)

  -- Protocol Type: uint8
  index, protocol_type = taifex_taifexderivatives_orderentry_tmp_v2_18_8.protocol_type.dissect(buffer, index, packet, parent)

  -- Price: int32
  index, price = taifex_taifexderivatives_orderentry_tmp_v2_18_8.price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Condensed Version Order Status Report Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.condensed_version_order_status_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.condensed_version_order_status_report_message, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.condensed_version_order_status_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.condensed_version_order_status_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.condensed_version_order_status_report_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Long Symbol Text: Text product ID in the long product format, naming a product by its Ascii
-- character string symbol

taifex_taifexderivatives_orderentry_tmp_v2_18_8.long_symbol_text = {}

-- Size: Long Symbol Text
taifex_taifexderivatives_orderentry_tmp_v2_18_8.long_symbol_text.size =
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.long_symbol.size

-- Display: Long Symbol Text
taifex_taifexderivatives_orderentry_tmp_v2_18_8.long_symbol_text.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Symbol Text
taifex_taifexderivatives_orderentry_tmp_v2_18_8.long_symbol_text.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Long Symbol: char [40]
  index, long_symbol = taifex_taifexderivatives_orderentry_tmp_v2_18_8.long_symbol.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Long Symbol Text
taifex_taifexderivatives_orderentry_tmp_v2_18_8.long_symbol_text.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.long_symbol_text, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.long_symbol_text.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.long_symbol_text.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.long_symbol_text.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Long Symbol Num: Numeric product ID in the long product format, naming a product by the number
-- Taifex assigns it in each session

taifex_taifexderivatives_orderentry_tmp_v2_18_8.long_symbol_num = {}

-- Size: Long Symbol Num
taifex_taifexderivatives_orderentry_tmp_v2_18_8.long_symbol_num.size =
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.pseq_1.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.pseq_2.size + 
  2 * taifex_taifexderivatives_orderentry_tmp_v2_18_8.both_leg_sides.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.comb_op.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_33.size

-- Display: Long Symbol Num
taifex_taifexderivatives_orderentry_tmp_v2_18_8.long_symbol_num.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Symbol Num
taifex_taifexderivatives_orderentry_tmp_v2_18_8.long_symbol_num.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Pseq 1: uint16
  index, pseq_1 = taifex_taifexderivatives_orderentry_tmp_v2_18_8.pseq_1.dissect(buffer, index, packet, parent)

  -- Pseq 2: uint16
  index, pseq_2 = taifex_taifexderivatives_orderentry_tmp_v2_18_8.pseq_2.dissect(buffer, index, packet, parent)

  -- Array Of: Both Leg Sides
  for both_leg_sides_index = 1, 2 do
    index, both_leg_sides = taifex_taifexderivatives_orderentry_tmp_v2_18_8.both_leg_sides.dissect(buffer, index, packet, parent, both_leg_sides_index)
  end

  -- Comb Op: uint8
  index, comb_op = taifex_taifexderivatives_orderentry_tmp_v2_18_8.comb_op.dissect(buffer, index, packet, parent)

  -- Reserved 33: uint8 [33]
  if show.padding then
    index, reserved_33 = taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_33.dissect(buffer, index, packet, parent)
  else
    index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_33.size
  end

  return index
end

-- Dissect: Long Symbol Num
taifex_taifexderivatives_orderentry_tmp_v2_18_8.long_symbol_num.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.long_symbol_num, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.long_symbol_num.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.long_symbol_num.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.long_symbol_num.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sym Long Symbol X: Branch

taifex_taifexderivatives_orderentry_tmp_v2_18_8.sym_long_symbol_x = {}

-- Dispatch: Sym Long Symbol X
taifex_taifexderivatives_orderentry_tmp_v2_18_8.sym_long_symbol_x.dispatch = {
  [3] = taifex_taifexderivatives_orderentry_tmp_v2_18_8.long_symbol_num.dissect,
  [4] = taifex_taifexderivatives_orderentry_tmp_v2_18_8.long_symbol_text.dissect,
}

-- Dissect: Sym Long Symbol X
taifex_taifexderivatives_orderentry_tmp_v2_18_8.sym_long_symbol_x.dissect = function(buffer, offset, packet, parent, symbol_type)
  local dissect = taifex_taifexderivatives_orderentry_tmp_v2_18_8.sym_long_symbol_x.dispatch[symbol_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Quote Input Long Format Message: Quote input, sent by a market maker to Taifex to add, cancel,
-- decrease, reprice one side of or query a quote, naming its product in the long product format.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.quote_input_long_format_message = {}

-- Calculate size of: Quote Input Long Format Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.quote_input_long_format_message.size = function(buffer, offset)
  local index = 0

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.exec_type.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.cm_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_no.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.user_define.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_type.size

  -- Calculate runtime size of Sym Long Symbol X field
  local sym_long_symbol_x_offset = offset + index
  local sym_long_symbol_x_type = buffer(sym_long_symbol_x_offset - 1, 1):uint()
  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.sym_long_symbol_x.size(buffer, sym_long_symbol_x_offset, sym_long_symbol_x_type)

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.bid_px.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.offer_px.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.bid_size.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.offer_size.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_acno.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_flag.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.time_in_force.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.position_effect.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_source.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.info_source.size

  return index
end

-- Display: Quote Input Long Format Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.quote_input_long_format_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Input Long Format Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.quote_input_long_format_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Exec Type: char
  index, exec_type = taifex_taifexderivatives_orderentry_tmp_v2_18_8.exec_type.dissect(buffer, index, packet, parent)

  -- Cm Id: uint16
  index, cm_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.cm_id.dissect(buffer, index, packet, parent)

  -- Fcm Id: uint16
  index, fcm_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_id.dissect(buffer, index, packet, parent)

  -- Order No: char [5]
  index, order_no = taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_no.dissect(buffer, index, packet, parent)

  -- Ord Id: uint32
  index, ord_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_id.dissect(buffer, index, packet, parent)

  -- User Define: char [8]
  index, user_define = taifex_taifexderivatives_orderentry_tmp_v2_18_8.user_define.dissect(buffer, index, packet, parent)

  -- Symbol Type: uint8
  index, symbol_type = taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_type.dissect(buffer, index, packet, parent)

  -- Sym Long Symbol X: Runtime Type with 2 branches
  index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.sym_long_symbol_x.dissect(buffer, index, packet, parent, symbol_type)

  -- Bid Px: int32
  index, bid_px = taifex_taifexderivatives_orderentry_tmp_v2_18_8.bid_px.dissect(buffer, index, packet, parent)

  -- Offer Px: int32
  index, offer_px = taifex_taifexderivatives_orderentry_tmp_v2_18_8.offer_px.dissect(buffer, index, packet, parent)

  -- Bid Size: uint16
  index, bid_size = taifex_taifexderivatives_orderentry_tmp_v2_18_8.bid_size.dissect(buffer, index, packet, parent)

  -- Offer Size: uint16
  index, offer_size = taifex_taifexderivatives_orderentry_tmp_v2_18_8.offer_size.dissect(buffer, index, packet, parent)

  -- Investor Acno: uint32
  index, investor_acno = taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_acno.dissect(buffer, index, packet, parent)

  -- Investor Flag: char
  index, investor_flag = taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_flag.dissect(buffer, index, packet, parent)

  -- Time In Force: uint8
  index, time_in_force = taifex_taifexderivatives_orderentry_tmp_v2_18_8.time_in_force.dissect(buffer, index, packet, parent)

  -- Position Effect: char
  index, position_effect = taifex_taifexderivatives_orderentry_tmp_v2_18_8.position_effect.dissect(buffer, index, packet, parent)

  -- Order Source: char
  index, order_source = taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_source.dissect(buffer, index, packet, parent)

  -- Info Source: char [3]
  index, info_source = taifex_taifexderivatives_orderentry_tmp_v2_18_8.info_source.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote Input Long Format Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.quote_input_long_format_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.quote_input_long_format_message, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.quote_input_long_format_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.quote_input_long_format_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.quote_input_long_format_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Quote Input Message: Quote input, sent by a market maker to Taifex to add, cancel, decrease,
-- reprice one side of or query a quote, naming its product in the short product format.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.quote_input_message = {}

-- Calculate size of: Quote Input Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.quote_input_message.size = function(buffer, offset)
  local index = 0

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.exec_type.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.cm_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_no.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.user_define.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_type.size

  -- Calculate runtime size of Sym Symbol X field
  local sym_symbol_x_offset = offset + index
  local sym_symbol_x_type = buffer(sym_symbol_x_offset - 1, 1):uint()
  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.sym_symbol_x.size(buffer, sym_symbol_x_offset, sym_symbol_x_type)

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.bid_px.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.offer_px.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.bid_size.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.offer_size.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_acno.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_flag.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.time_in_force.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.position_effect.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_source.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.info_source.size

  return index
end

-- Display: Quote Input Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.quote_input_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Input Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.quote_input_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Exec Type: char
  index, exec_type = taifex_taifexderivatives_orderentry_tmp_v2_18_8.exec_type.dissect(buffer, index, packet, parent)

  -- Cm Id: uint16
  index, cm_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.cm_id.dissect(buffer, index, packet, parent)

  -- Fcm Id: uint16
  index, fcm_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_id.dissect(buffer, index, packet, parent)

  -- Order No: char [5]
  index, order_no = taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_no.dissect(buffer, index, packet, parent)

  -- Ord Id: uint32
  index, ord_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_id.dissect(buffer, index, packet, parent)

  -- User Define: char [8]
  index, user_define = taifex_taifexderivatives_orderentry_tmp_v2_18_8.user_define.dissect(buffer, index, packet, parent)

  -- Symbol Type: uint8
  index, symbol_type = taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_type.dissect(buffer, index, packet, parent)

  -- Sym Symbol X: Runtime Type with 2 branches
  index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.sym_symbol_x.dissect(buffer, index, packet, parent, symbol_type)

  -- Bid Px: int32
  index, bid_px = taifex_taifexderivatives_orderentry_tmp_v2_18_8.bid_px.dissect(buffer, index, packet, parent)

  -- Offer Px: int32
  index, offer_px = taifex_taifexderivatives_orderentry_tmp_v2_18_8.offer_px.dissect(buffer, index, packet, parent)

  -- Bid Size: uint16
  index, bid_size = taifex_taifexderivatives_orderentry_tmp_v2_18_8.bid_size.dissect(buffer, index, packet, parent)

  -- Offer Size: uint16
  index, offer_size = taifex_taifexderivatives_orderentry_tmp_v2_18_8.offer_size.dissect(buffer, index, packet, parent)

  -- Investor Acno: uint32
  index, investor_acno = taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_acno.dissect(buffer, index, packet, parent)

  -- Investor Flag: char
  index, investor_flag = taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_flag.dissect(buffer, index, packet, parent)

  -- Time In Force: uint8
  index, time_in_force = taifex_taifexderivatives_orderentry_tmp_v2_18_8.time_in_force.dissect(buffer, index, packet, parent)

  -- Position Effect: char
  index, position_effect = taifex_taifexderivatives_orderentry_tmp_v2_18_8.position_effect.dissect(buffer, index, packet, parent)

  -- Order Source: char
  index, order_source = taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_source.dissect(buffer, index, packet, parent)

  -- Info Source: char [3]
  index, info_source = taifex_taifexderivatives_orderentry_tmp_v2_18_8.info_source.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote Input Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.quote_input_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.quote_input_message, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.quote_input_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.quote_input_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.quote_input_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Price Inquiry Reply Long Format Message: Price inquiry reply, with which Taifex answers a price
-- inquiry input, naming its product in the long product format.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.price_inquiry_reply_long_format_message = {}

-- Calculate size of: Price Inquiry Reply Long Format Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.price_inquiry_reply_long_format_message.size = function(buffer, offset)
  local index = 0

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.status_code.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_no.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_type.size

  -- Calculate runtime size of Sym Long Symbol X field
  local sym_long_symbol_x_offset = offset + index
  local sym_long_symbol_x_type = buffer(sym_long_symbol_x_offset - 1, 1):uint()
  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.sym_long_symbol_x.size(buffer, sym_long_symbol_x_offset, sym_long_symbol_x_type)

  return index
end

-- Display: Price Inquiry Reply Long Format Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.price_inquiry_reply_long_format_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Price Inquiry Reply Long Format Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.price_inquiry_reply_long_format_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Status Code: uint8
  index, status_code = taifex_taifexderivatives_orderentry_tmp_v2_18_8.status_code.dissect(buffer, index, packet, parent)

  -- Order No: char [5]
  index, order_no = taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_no.dissect(buffer, index, packet, parent)

  -- Ord Id: uint32
  index, ord_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_id.dissect(buffer, index, packet, parent)

  -- Fcm Id: uint16
  index, fcm_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_id.dissect(buffer, index, packet, parent)

  -- Symbol Type: uint8
  index, symbol_type = taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_type.dissect(buffer, index, packet, parent)

  -- Sym Long Symbol X: Runtime Type with 2 branches
  index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.sym_long_symbol_x.dissect(buffer, index, packet, parent, symbol_type)

  return index
end

-- Dissect: Price Inquiry Reply Long Format Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.price_inquiry_reply_long_format_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.price_inquiry_reply_long_format_message, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.price_inquiry_reply_long_format_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.price_inquiry_reply_long_format_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.price_inquiry_reply_long_format_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Price Inquiry Reply Message: Price inquiry reply, with which Taifex answers a price inquiry
-- input, naming its product in the short product format.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.price_inquiry_reply_message = {}

-- Calculate size of: Price Inquiry Reply Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.price_inquiry_reply_message.size = function(buffer, offset)
  local index = 0

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.status_code.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_no.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_type.size

  -- Calculate runtime size of Sym Symbol X field
  local sym_symbol_x_offset = offset + index
  local sym_symbol_x_type = buffer(sym_symbol_x_offset - 1, 1):uint()
  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.sym_symbol_x.size(buffer, sym_symbol_x_offset, sym_symbol_x_type)

  return index
end

-- Display: Price Inquiry Reply Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.price_inquiry_reply_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Price Inquiry Reply Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.price_inquiry_reply_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Status Code: uint8
  index, status_code = taifex_taifexderivatives_orderentry_tmp_v2_18_8.status_code.dissect(buffer, index, packet, parent)

  -- Order No: char [5]
  index, order_no = taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_no.dissect(buffer, index, packet, parent)

  -- Ord Id: uint32
  index, ord_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_id.dissect(buffer, index, packet, parent)

  -- Fcm Id: uint16
  index, fcm_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_id.dissect(buffer, index, packet, parent)

  -- Symbol Type: uint8
  index, symbol_type = taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_type.dissect(buffer, index, packet, parent)

  -- Sym Symbol X: Runtime Type with 2 branches
  index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.sym_symbol_x.dissect(buffer, index, packet, parent, symbol_type)

  return index
end

-- Dissect: Price Inquiry Reply Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.price_inquiry_reply_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.price_inquiry_reply_message, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.price_inquiry_reply_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.price_inquiry_reply_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.price_inquiry_reply_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Price Inquiry Input Long Format Message: Price inquiry input, sent by the futures commission
-- merchant to Taifex, naming its product in the long product format.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.price_inquiry_input_long_format_message = {}

-- Calculate size of: Price Inquiry Input Long Format Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.price_inquiry_input_long_format_message.size = function(buffer, offset)
  local index = 0

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_no.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_type.size

  -- Calculate runtime size of Sym Long Symbol X field
  local sym_long_symbol_x_offset = offset + index
  local sym_long_symbol_x_type = buffer(sym_long_symbol_x_offset - 1, 1):uint()
  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.sym_long_symbol_x.size(buffer, sym_long_symbol_x_offset, sym_long_symbol_x_type)

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_source.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.info_source.size

  return index
end

-- Display: Price Inquiry Input Long Format Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.price_inquiry_input_long_format_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Price Inquiry Input Long Format Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.price_inquiry_input_long_format_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order No: char [5]
  index, order_no = taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_no.dissect(buffer, index, packet, parent)

  -- Ord Id: uint32
  index, ord_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_id.dissect(buffer, index, packet, parent)

  -- Fcm Id: uint16
  index, fcm_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_id.dissect(buffer, index, packet, parent)

  -- Symbol Type: uint8
  index, symbol_type = taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_type.dissect(buffer, index, packet, parent)

  -- Sym Long Symbol X: Runtime Type with 2 branches
  index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.sym_long_symbol_x.dissect(buffer, index, packet, parent, symbol_type)

  -- Order Source: char
  index, order_source = taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_source.dissect(buffer, index, packet, parent)

  -- Info Source: char [3]
  index, info_source = taifex_taifexderivatives_orderentry_tmp_v2_18_8.info_source.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Price Inquiry Input Long Format Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.price_inquiry_input_long_format_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.price_inquiry_input_long_format_message, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.price_inquiry_input_long_format_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.price_inquiry_input_long_format_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.price_inquiry_input_long_format_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Price Inquiry Input Message: Price inquiry input, sent by the futures commission merchant to
-- Taifex, naming its product in the short product format.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.price_inquiry_input_message = {}

-- Calculate size of: Price Inquiry Input Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.price_inquiry_input_message.size = function(buffer, offset)
  local index = 0

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_no.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_type.size

  -- Calculate runtime size of Sym Symbol X field
  local sym_symbol_x_offset = offset + index
  local sym_symbol_x_type = buffer(sym_symbol_x_offset - 1, 1):uint()
  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.sym_symbol_x.size(buffer, sym_symbol_x_offset, sym_symbol_x_type)

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_source.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.info_source.size

  return index
end

-- Display: Price Inquiry Input Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.price_inquiry_input_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Price Inquiry Input Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.price_inquiry_input_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order No: char [5]
  index, order_no = taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_no.dissect(buffer, index, packet, parent)

  -- Ord Id: uint32
  index, ord_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_id.dissect(buffer, index, packet, parent)

  -- Fcm Id: uint16
  index, fcm_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_id.dissect(buffer, index, packet, parent)

  -- Symbol Type: uint8
  index, symbol_type = taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_type.dissect(buffer, index, packet, parent)

  -- Sym Symbol X: Runtime Type with 2 branches
  index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.sym_symbol_x.dissect(buffer, index, packet, parent, symbol_type)

  -- Order Source: char
  index, order_source = taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_source.dissect(buffer, index, packet, parent)

  -- Info Source: char [3]
  index, info_source = taifex_taifexderivatives_orderentry_tmp_v2_18_8.info_source.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Price Inquiry Input Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.price_inquiry_input_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.price_inquiry_input_message, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.price_inquiry_input_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.price_inquiry_input_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.price_inquiry_input_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Error Report Message: Error report, with which Taifex rejects an order, quote or inquiry the
-- futures commission merchant sent.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.error_report_message = {}

-- Size: Error Report Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.error_report_message.size =
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.status_code.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.exec_type.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_id.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_no.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_id.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.user_define.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.rpt_seq.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.side.size

-- Display: Error Report Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.error_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Error Report Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.error_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Status Code: uint8
  index, status_code = taifex_taifexderivatives_orderentry_tmp_v2_18_8.status_code.dissect(buffer, index, packet, parent)

  -- Exec Type: char
  index, exec_type = taifex_taifexderivatives_orderentry_tmp_v2_18_8.exec_type.dissect(buffer, index, packet, parent)

  -- Fcm Id: uint16
  index, fcm_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_id.dissect(buffer, index, packet, parent)

  -- Order No: char [5]
  index, order_no = taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_no.dissect(buffer, index, packet, parent)

  -- Ord Id: uint32
  index, ord_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_id.dissect(buffer, index, packet, parent)

  -- User Define: char [8]
  index, user_define = taifex_taifexderivatives_orderentry_tmp_v2_18_8.user_define.dissect(buffer, index, packet, parent)

  -- Rpt Seq: uint32
  index, rpt_seq = taifex_taifexderivatives_orderentry_tmp_v2_18_8.rpt_seq.dissect(buffer, index, packet, parent)

  -- Side: uint8
  index, side = taifex_taifexderivatives_orderentry_tmp_v2_18_8.side.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Error Report Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.error_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.error_report_message, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.error_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.error_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.error_report_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Status Report Long Format Message: Order status report, with which Taifex answers an order
-- input and reports each execution against it, naming its product in the long product format.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_status_report_long_format_message = {}

-- Calculate size of: Order Status Report Long Format Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_status_report_long_format_message.size = function(buffer, offset)
  local index = 0

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.status_code.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.exec_type.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.cm_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_no.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.user_define.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_type.size

  -- Calculate runtime size of Sym Long Symbol X field
  local sym_long_symbol_x_offset = offset + index
  local sym_long_symbol_x_type = buffer(sym_long_symbol_x_offset - 1, 1):uint()
  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.sym_long_symbol_x.size(buffer, sym_long_symbol_x_offset, sym_long_symbol_x_type)

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.price.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.qty.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_acno.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_flag.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.side.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_type.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.time_in_force.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.position_effect.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.last_px.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.last_qty.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.px_subtotal.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.cum_qty.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.leaves_qty.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.before_qty.size

  index = index + 2 * taifex_taifexderivatives_orderentry_tmp_v2_18_8.both_leg_sides.size

  index = index + 2 * taifex_taifexderivatives_orderentry_tmp_v2_18_8.both_leg_pxs.size

  index = index + 2 * taifex_taifexderivatives_orderentry_tmp_v2_18_8.both_leg_qtys.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.org_trans_time_msg_time.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.transact_time_msg_time.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.target_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.uniq_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.rpt_seq.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.protocol_type.size

  return index
end

-- Display: Order Status Report Long Format Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_status_report_long_format_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Status Report Long Format Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_status_report_long_format_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Status Code: uint8
  index, status_code = taifex_taifexderivatives_orderentry_tmp_v2_18_8.status_code.dissect(buffer, index, packet, parent)

  -- Exec Type: char
  index, exec_type = taifex_taifexderivatives_orderentry_tmp_v2_18_8.exec_type.dissect(buffer, index, packet, parent)

  -- Cm Id: uint16
  index, cm_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.cm_id.dissect(buffer, index, packet, parent)

  -- Fcm Id: uint16
  index, fcm_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_id.dissect(buffer, index, packet, parent)

  -- Order No: char [5]
  index, order_no = taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_no.dissect(buffer, index, packet, parent)

  -- Ord Id: uint32
  index, ord_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_id.dissect(buffer, index, packet, parent)

  -- User Define: char [8]
  index, user_define = taifex_taifexderivatives_orderentry_tmp_v2_18_8.user_define.dissect(buffer, index, packet, parent)

  -- Symbol Type: uint8
  index, symbol_type = taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_type.dissect(buffer, index, packet, parent)

  -- Sym Long Symbol X: Runtime Type with 2 branches
  index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.sym_long_symbol_x.dissect(buffer, index, packet, parent, symbol_type)

  -- Price: int32
  index, price = taifex_taifexderivatives_orderentry_tmp_v2_18_8.price.dissect(buffer, index, packet, parent)

  -- Qty: uint16
  index, qty = taifex_taifexderivatives_orderentry_tmp_v2_18_8.qty.dissect(buffer, index, packet, parent)

  -- Investor Acno: uint32
  index, investor_acno = taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_acno.dissect(buffer, index, packet, parent)

  -- Investor Flag: char
  index, investor_flag = taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_flag.dissect(buffer, index, packet, parent)

  -- Side: uint8
  index, side = taifex_taifexderivatives_orderentry_tmp_v2_18_8.side.dissect(buffer, index, packet, parent)

  -- Ord Type: uint8
  index, ord_type = taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_type.dissect(buffer, index, packet, parent)

  -- Time In Force: uint8
  index, time_in_force = taifex_taifexderivatives_orderentry_tmp_v2_18_8.time_in_force.dissect(buffer, index, packet, parent)

  -- Position Effect: char
  index, position_effect = taifex_taifexderivatives_orderentry_tmp_v2_18_8.position_effect.dissect(buffer, index, packet, parent)

  -- Last Px: int32
  index, last_px = taifex_taifexderivatives_orderentry_tmp_v2_18_8.last_px.dissect(buffer, index, packet, parent)

  -- Last Qty: uint16
  index, last_qty = taifex_taifexderivatives_orderentry_tmp_v2_18_8.last_qty.dissect(buffer, index, packet, parent)

  -- Px Subtotal: int64
  index, px_subtotal = taifex_taifexderivatives_orderentry_tmp_v2_18_8.px_subtotal.dissect(buffer, index, packet, parent)

  -- Cum Qty: uint16
  index, cum_qty = taifex_taifexderivatives_orderentry_tmp_v2_18_8.cum_qty.dissect(buffer, index, packet, parent)

  -- Leaves Qty: uint16
  index, leaves_qty = taifex_taifexderivatives_orderentry_tmp_v2_18_8.leaves_qty.dissect(buffer, index, packet, parent)

  -- Before Qty: uint16
  index, before_qty = taifex_taifexderivatives_orderentry_tmp_v2_18_8.before_qty.dissect(buffer, index, packet, parent)

  -- Array Of: Both Leg Sides
  for both_leg_sides_index = 1, 2 do
    index, both_leg_sides = taifex_taifexderivatives_orderentry_tmp_v2_18_8.both_leg_sides.dissect(buffer, index, packet, parent, both_leg_sides_index)
  end

  -- Array Of: Both Leg Pxs
  for both_leg_pxs_index = 1, 2 do
    index, both_leg_pxs = taifex_taifexderivatives_orderentry_tmp_v2_18_8.both_leg_pxs.dissect(buffer, index, packet, parent, both_leg_pxs_index)
  end

  -- Array Of: Both Leg Qtys
  for both_leg_qtys_index = 1, 2 do
    index, both_leg_qtys = taifex_taifexderivatives_orderentry_tmp_v2_18_8.both_leg_qtys.dissect(buffer, index, packet, parent, both_leg_qtys_index)
  end

  -- Org Trans Time Msg Time: Struct of 2 fields
  index, org_trans_time_msg_time = taifex_taifexderivatives_orderentry_tmp_v2_18_8.org_trans_time_msg_time.dissect(buffer, index, packet, parent)

  -- Transact Time Msg Time: Struct of 2 fields
  index, transact_time_msg_time = taifex_taifexderivatives_orderentry_tmp_v2_18_8.transact_time_msg_time.dissect(buffer, index, packet, parent)

  -- Target Id: uint8
  index, target_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.target_id.dissect(buffer, index, packet, parent)

  -- Uniq Id: uint32
  index, uniq_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.uniq_id.dissect(buffer, index, packet, parent)

  -- Rpt Seq: uint32
  index, rpt_seq = taifex_taifexderivatives_orderentry_tmp_v2_18_8.rpt_seq.dissect(buffer, index, packet, parent)

  -- Protocol Type: uint8
  index, protocol_type = taifex_taifexderivatives_orderentry_tmp_v2_18_8.protocol_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Status Report Long Format Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_status_report_long_format_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.order_status_report_long_format_message, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_status_report_long_format_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_status_report_long_format_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_status_report_long_format_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Status Report Message: Order status report, with which Taifex answers an order input and
-- reports each execution against it, naming its product in the short product format.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_status_report_message = {}

-- Calculate size of: Order Status Report Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_status_report_message.size = function(buffer, offset)
  local index = 0

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.status_code.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.exec_type.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.cm_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_no.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.user_define.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_type.size

  -- Calculate runtime size of Sym Symbol X field
  local sym_symbol_x_offset = offset + index
  local sym_symbol_x_type = buffer(sym_symbol_x_offset - 1, 1):uint()
  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.sym_symbol_x.size(buffer, sym_symbol_x_offset, sym_symbol_x_type)

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.price.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.qty.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_acno.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_flag.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.side.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_type.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.time_in_force.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.position_effect.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.last_px.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.last_qty.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.px_subtotal.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.cum_qty.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.leaves_qty.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.before_qty.size

  index = index + 2 * taifex_taifexderivatives_orderentry_tmp_v2_18_8.both_leg_sides.size

  index = index + 2 * taifex_taifexderivatives_orderentry_tmp_v2_18_8.both_leg_pxs.size

  index = index + 2 * taifex_taifexderivatives_orderentry_tmp_v2_18_8.both_leg_qtys.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.org_trans_time_msg_time.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.transact_time_msg_time.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.target_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.uniq_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.rpt_seq.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.protocol_type.size

  return index
end

-- Display: Order Status Report Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_status_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Status Report Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_status_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Status Code: uint8
  index, status_code = taifex_taifexderivatives_orderentry_tmp_v2_18_8.status_code.dissect(buffer, index, packet, parent)

  -- Exec Type: char
  index, exec_type = taifex_taifexderivatives_orderentry_tmp_v2_18_8.exec_type.dissect(buffer, index, packet, parent)

  -- Cm Id: uint16
  index, cm_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.cm_id.dissect(buffer, index, packet, parent)

  -- Fcm Id: uint16
  index, fcm_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_id.dissect(buffer, index, packet, parent)

  -- Order No: char [5]
  index, order_no = taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_no.dissect(buffer, index, packet, parent)

  -- Ord Id: uint32
  index, ord_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_id.dissect(buffer, index, packet, parent)

  -- User Define: char [8]
  index, user_define = taifex_taifexderivatives_orderentry_tmp_v2_18_8.user_define.dissect(buffer, index, packet, parent)

  -- Symbol Type: uint8
  index, symbol_type = taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_type.dissect(buffer, index, packet, parent)

  -- Sym Symbol X: Runtime Type with 2 branches
  index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.sym_symbol_x.dissect(buffer, index, packet, parent, symbol_type)

  -- Price: int32
  index, price = taifex_taifexderivatives_orderentry_tmp_v2_18_8.price.dissect(buffer, index, packet, parent)

  -- Qty: uint16
  index, qty = taifex_taifexderivatives_orderentry_tmp_v2_18_8.qty.dissect(buffer, index, packet, parent)

  -- Investor Acno: uint32
  index, investor_acno = taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_acno.dissect(buffer, index, packet, parent)

  -- Investor Flag: char
  index, investor_flag = taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_flag.dissect(buffer, index, packet, parent)

  -- Side: uint8
  index, side = taifex_taifexderivatives_orderentry_tmp_v2_18_8.side.dissect(buffer, index, packet, parent)

  -- Ord Type: uint8
  index, ord_type = taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_type.dissect(buffer, index, packet, parent)

  -- Time In Force: uint8
  index, time_in_force = taifex_taifexderivatives_orderentry_tmp_v2_18_8.time_in_force.dissect(buffer, index, packet, parent)

  -- Position Effect: char
  index, position_effect = taifex_taifexderivatives_orderentry_tmp_v2_18_8.position_effect.dissect(buffer, index, packet, parent)

  -- Last Px: int32
  index, last_px = taifex_taifexderivatives_orderentry_tmp_v2_18_8.last_px.dissect(buffer, index, packet, parent)

  -- Last Qty: uint16
  index, last_qty = taifex_taifexderivatives_orderentry_tmp_v2_18_8.last_qty.dissect(buffer, index, packet, parent)

  -- Px Subtotal: int64
  index, px_subtotal = taifex_taifexderivatives_orderentry_tmp_v2_18_8.px_subtotal.dissect(buffer, index, packet, parent)

  -- Cum Qty: uint16
  index, cum_qty = taifex_taifexderivatives_orderentry_tmp_v2_18_8.cum_qty.dissect(buffer, index, packet, parent)

  -- Leaves Qty: uint16
  index, leaves_qty = taifex_taifexderivatives_orderentry_tmp_v2_18_8.leaves_qty.dissect(buffer, index, packet, parent)

  -- Before Qty: uint16
  index, before_qty = taifex_taifexderivatives_orderentry_tmp_v2_18_8.before_qty.dissect(buffer, index, packet, parent)

  -- Array Of: Both Leg Sides
  for both_leg_sides_index = 1, 2 do
    index, both_leg_sides = taifex_taifexderivatives_orderentry_tmp_v2_18_8.both_leg_sides.dissect(buffer, index, packet, parent, both_leg_sides_index)
  end

  -- Array Of: Both Leg Pxs
  for both_leg_pxs_index = 1, 2 do
    index, both_leg_pxs = taifex_taifexderivatives_orderentry_tmp_v2_18_8.both_leg_pxs.dissect(buffer, index, packet, parent, both_leg_pxs_index)
  end

  -- Array Of: Both Leg Qtys
  for both_leg_qtys_index = 1, 2 do
    index, both_leg_qtys = taifex_taifexderivatives_orderentry_tmp_v2_18_8.both_leg_qtys.dissect(buffer, index, packet, parent, both_leg_qtys_index)
  end

  -- Org Trans Time Msg Time: Struct of 2 fields
  index, org_trans_time_msg_time = taifex_taifexderivatives_orderentry_tmp_v2_18_8.org_trans_time_msg_time.dissect(buffer, index, packet, parent)

  -- Transact Time Msg Time: Struct of 2 fields
  index, transact_time_msg_time = taifex_taifexderivatives_orderentry_tmp_v2_18_8.transact_time_msg_time.dissect(buffer, index, packet, parent)

  -- Target Id: uint8
  index, target_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.target_id.dissect(buffer, index, packet, parent)

  -- Uniq Id: uint32
  index, uniq_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.uniq_id.dissect(buffer, index, packet, parent)

  -- Rpt Seq: uint32
  index, rpt_seq = taifex_taifexderivatives_orderentry_tmp_v2_18_8.rpt_seq.dissect(buffer, index, packet, parent)

  -- Protocol Type: uint8
  index, protocol_type = taifex_taifexderivatives_orderentry_tmp_v2_18_8.protocol_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Status Report Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_status_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.order_status_report_message, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_status_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_status_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_status_report_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Input Long Format Message: Order input, sent by the futures commission merchant to Taifex
-- to add, cancel, decrease, reprice or query an order, naming its product in the long product
-- format.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_input_long_format_message = {}

-- Calculate size of: Order Input Long Format Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_input_long_format_message.size = function(buffer, offset)
  local index = 0

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.exec_type.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.cm_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_no.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.user_define.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_type.size

  -- Calculate runtime size of Sym Long Symbol X field
  local sym_long_symbol_x_offset = offset + index
  local sym_long_symbol_x_type = buffer(sym_long_symbol_x_offset - 1, 1):uint()
  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.sym_long_symbol_x.size(buffer, sym_long_symbol_x_offset, sym_long_symbol_x_type)

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.price.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.qty.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_acno.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_flag.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.side.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_type.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.time_in_force.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.position_effect.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_source.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.info_source.size

  return index
end

-- Display: Order Input Long Format Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_input_long_format_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Input Long Format Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_input_long_format_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Exec Type: char
  index, exec_type = taifex_taifexderivatives_orderentry_tmp_v2_18_8.exec_type.dissect(buffer, index, packet, parent)

  -- Cm Id: uint16
  index, cm_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.cm_id.dissect(buffer, index, packet, parent)

  -- Fcm Id: uint16
  index, fcm_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_id.dissect(buffer, index, packet, parent)

  -- Order No: char [5]
  index, order_no = taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_no.dissect(buffer, index, packet, parent)

  -- Ord Id: uint32
  index, ord_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_id.dissect(buffer, index, packet, parent)

  -- User Define: char [8]
  index, user_define = taifex_taifexderivatives_orderentry_tmp_v2_18_8.user_define.dissect(buffer, index, packet, parent)

  -- Symbol Type: uint8
  index, symbol_type = taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_type.dissect(buffer, index, packet, parent)

  -- Sym Long Symbol X: Runtime Type with 2 branches
  index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.sym_long_symbol_x.dissect(buffer, index, packet, parent, symbol_type)

  -- Price: int32
  index, price = taifex_taifexderivatives_orderentry_tmp_v2_18_8.price.dissect(buffer, index, packet, parent)

  -- Qty: uint16
  index, qty = taifex_taifexderivatives_orderentry_tmp_v2_18_8.qty.dissect(buffer, index, packet, parent)

  -- Investor Acno: uint32
  index, investor_acno = taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_acno.dissect(buffer, index, packet, parent)

  -- Investor Flag: char
  index, investor_flag = taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_flag.dissect(buffer, index, packet, parent)

  -- Side: uint8
  index, side = taifex_taifexderivatives_orderentry_tmp_v2_18_8.side.dissect(buffer, index, packet, parent)

  -- Ord Type: uint8
  index, ord_type = taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_type.dissect(buffer, index, packet, parent)

  -- Time In Force: uint8
  index, time_in_force = taifex_taifexderivatives_orderentry_tmp_v2_18_8.time_in_force.dissect(buffer, index, packet, parent)

  -- Position Effect: char
  index, position_effect = taifex_taifexderivatives_orderentry_tmp_v2_18_8.position_effect.dissect(buffer, index, packet, parent)

  -- Order Source: char
  index, order_source = taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_source.dissect(buffer, index, packet, parent)

  -- Info Source: char [3]
  index, info_source = taifex_taifexderivatives_orderentry_tmp_v2_18_8.info_source.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Input Long Format Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_input_long_format_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.order_input_long_format_message, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_input_long_format_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_input_long_format_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_input_long_format_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Input Message: Order input, sent by the futures commission merchant to Taifex to add,
-- cancel, decrease, reprice or query an order, naming its product in the short product format.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_input_message = {}

-- Calculate size of: Order Input Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_input_message.size = function(buffer, offset)
  local index = 0

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.exec_type.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.cm_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_no.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_id.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.user_define.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_type.size

  -- Calculate runtime size of Sym Symbol X field
  local sym_symbol_x_offset = offset + index
  local sym_symbol_x_type = buffer(sym_symbol_x_offset - 1, 1):uint()
  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.sym_symbol_x.size(buffer, sym_symbol_x_offset, sym_symbol_x_type)

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.price.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.qty.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_acno.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_flag.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.side.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_type.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.time_in_force.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.position_effect.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_source.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.info_source.size

  return index
end

-- Display: Order Input Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_input_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Input Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_input_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Exec Type: char
  index, exec_type = taifex_taifexderivatives_orderentry_tmp_v2_18_8.exec_type.dissect(buffer, index, packet, parent)

  -- Cm Id: uint16
  index, cm_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.cm_id.dissect(buffer, index, packet, parent)

  -- Fcm Id: uint16
  index, fcm_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_id.dissect(buffer, index, packet, parent)

  -- Order No: char [5]
  index, order_no = taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_no.dissect(buffer, index, packet, parent)

  -- Ord Id: uint32
  index, ord_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_id.dissect(buffer, index, packet, parent)

  -- User Define: char [8]
  index, user_define = taifex_taifexderivatives_orderentry_tmp_v2_18_8.user_define.dissect(buffer, index, packet, parent)

  -- Symbol Type: uint8
  index, symbol_type = taifex_taifexderivatives_orderentry_tmp_v2_18_8.symbol_type.dissect(buffer, index, packet, parent)

  -- Sym Symbol X: Runtime Type with 2 branches
  index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.sym_symbol_x.dissect(buffer, index, packet, parent, symbol_type)

  -- Price: int32
  index, price = taifex_taifexderivatives_orderentry_tmp_v2_18_8.price.dissect(buffer, index, packet, parent)

  -- Qty: uint16
  index, qty = taifex_taifexderivatives_orderentry_tmp_v2_18_8.qty.dissect(buffer, index, packet, parent)

  -- Investor Acno: uint32
  index, investor_acno = taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_acno.dissect(buffer, index, packet, parent)

  -- Investor Flag: char
  index, investor_flag = taifex_taifexderivatives_orderentry_tmp_v2_18_8.investor_flag.dissect(buffer, index, packet, parent)

  -- Side: uint8
  index, side = taifex_taifexderivatives_orderentry_tmp_v2_18_8.side.dissect(buffer, index, packet, parent)

  -- Ord Type: uint8
  index, ord_type = taifex_taifexderivatives_orderentry_tmp_v2_18_8.ord_type.dissect(buffer, index, packet, parent)

  -- Time In Force: uint8
  index, time_in_force = taifex_taifexderivatives_orderentry_tmp_v2_18_8.time_in_force.dissect(buffer, index, packet, parent)

  -- Position Effect: char
  index, position_effect = taifex_taifexderivatives_orderentry_tmp_v2_18_8.position_effect.dissect(buffer, index, packet, parent)

  -- Order Source: char
  index, order_source = taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_source.dissect(buffer, index, packet, parent)

  -- Info Source: char [3]
  index, info_source = taifex_taifexderivatives_orderentry_tmp_v2_18_8.info_source.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Input Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_input_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.order_input_message, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_input_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_input_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_input_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Session Status Report Message: Trade session status report, with which Taifex answers a
-- trade session status request and reports each subsequent change of status.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.trade_session_status_report_message = {}

-- Size: Trade Session Status Report Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.trade_session_status_report_message.size =
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.status_code.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.trade_req_id.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.flow_group_no.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.trade_status.size

-- Display: Trade Session Status Report Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.trade_session_status_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Session Status Report Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.trade_session_status_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Status Code: uint8
  index, status_code = taifex_taifexderivatives_orderentry_tmp_v2_18_8.status_code.dissect(buffer, index, packet, parent)

  -- Trade Req Id: uint16
  index, trade_req_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.trade_req_id.dissect(buffer, index, packet, parent)

  -- Flow Group No: uint8
  index, flow_group_no = taifex_taifexderivatives_orderentry_tmp_v2_18_8.flow_group_no.dissect(buffer, index, packet, parent)

  -- Trade Status: uint8
  index, trade_status = taifex_taifexderivatives_orderentry_tmp_v2_18_8.trade_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Session Status Report Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.trade_session_status_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.trade_session_status_report_message, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.trade_session_status_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.trade_session_status_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.trade_session_status_report_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Session Status Request Message: Trade session status request, with which a futures
-- commission merchant queries the trade session status and determines whether the trading system is
-- halted.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.trade_session_status_request_message = {}

-- Size: Trade Session Status Request Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.trade_session_status_request_message.size =
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.status_code.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.trade_req_id.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.flow_group_no.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.subscription_request_type.size

-- Display: Trade Session Status Request Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.trade_session_status_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Session Status Request Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.trade_session_status_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Status Code: uint8
  index, status_code = taifex_taifexderivatives_orderentry_tmp_v2_18_8.status_code.dissect(buffer, index, packet, parent)

  -- Trade Req Id: uint16
  index, trade_req_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.trade_req_id.dissect(buffer, index, packet, parent)

  -- Flow Group No: uint8
  index, flow_group_no = taifex_taifexderivatives_orderentry_tmp_v2_18_8.flow_group_no.dissect(buffer, index, packet, parent)

  -- Subscription Request Type: uint8
  index, subscription_request_type = taifex_taifexderivatives_orderentry_tmp_v2_18_8.subscription_request_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Session Status Request Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.trade_session_status_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.trade_session_status_request_message, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.trade_session_status_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.trade_session_status_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.trade_session_status_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Connection Confirmed Message: Connection confirmed message, with which a party answers the
-- confirm connection message of the other.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.connection_confirmed_message = {}

-- Size: Connection Confirmed Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.connection_confirmed_message.size =
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.status_code.size

-- Display: Connection Confirmed Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.connection_confirmed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Connection Confirmed Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.connection_confirmed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Status Code: uint8
  index, status_code = taifex_taifexderivatives_orderentry_tmp_v2_18_8.status_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Connection Confirmed Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.connection_confirmed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.connection_confirmed_message, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.connection_confirmed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.connection_confirmed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.connection_confirmed_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Confirm Connection Message: Confirm connection message, which either party sends when no new
-- message has arrived from the other after the number of seconds set in the HeartBtInt field of
-- L50.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.confirm_connection_message = {}

-- Size: Confirm Connection Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.confirm_connection_message.size =
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.status_code.size

-- Display: Confirm Connection Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.confirm_connection_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Confirm Connection Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.confirm_connection_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Status Code: uint8
  index, status_code = taifex_taifexderivatives_orderentry_tmp_v2_18_8.status_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Confirm Connection Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.confirm_connection_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.confirm_connection_message, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.confirm_connection_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.confirm_connection_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.confirm_connection_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Logout Confirmed Message: Logout confirmed message, sent by Taifex to the futures commission
-- merchant.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.logout_confirmed_message = {}

-- Size: Logout Confirmed Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.logout_confirmed_message.size =
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.status_code.size

-- Display: Logout Confirmed Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.logout_confirmed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logout Confirmed Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.logout_confirmed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Status Code: uint8
  index, status_code = taifex_taifexderivatives_orderentry_tmp_v2_18_8.status_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Logout Confirmed Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.logout_confirmed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.logout_confirmed_message, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.logout_confirmed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.logout_confirmed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.logout_confirmed_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Logout Message: Logout message, sent by the futures commission merchant to Taifex, and carrying
-- no field of its own beyond the common message header and the check sum.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.logout_message = {}

-- Display: Logout Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.logout_message.display = function(packet, parent, length)
  return "Logout Message"
end


-- Dissect: Logout Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.logout_message.dissect = function(buffer, offset, packet, parent)
  local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.logout_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Activate Application System Confirmed Message: Activate application system confirmed, from which
-- Taifex calculates the round trip time of the L50 message to determine the maximum peak flow per
-- second.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.activate_application_system_confirmed_message = {}

-- Size: Activate Application System Confirmed Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.activate_application_system_confirmed_message.size =
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.status_code.size

-- Display: Activate Application System Confirmed Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.activate_application_system_confirmed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Activate Application System Confirmed Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.activate_application_system_confirmed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Status Code: uint8
  index, status_code = taifex_taifexderivatives_orderentry_tmp_v2_18_8.status_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Activate Application System Confirmed Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.activate_application_system_confirmed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.activate_application_system_confirmed_message, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.activate_application_system_confirmed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.activate_application_system_confirmed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.activate_application_system_confirmed_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Activate Application System Message: Activate application system, sent by Taifex to the futures
-- commission merchant.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.activate_application_system_message = {}

-- Size: Activate Application System Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.activate_application_system_message.size =
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.status_code.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.heart_bt_int.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.max_flow_ctrl_cnt.size

-- Display: Activate Application System Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.activate_application_system_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Activate Application System Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.activate_application_system_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Status Code: uint8
  index, status_code = taifex_taifexderivatives_orderentry_tmp_v2_18_8.status_code.dissect(buffer, index, packet, parent)

  -- Heart Bt Int: uint8
  index, heart_bt_int = taifex_taifexderivatives_orderentry_tmp_v2_18_8.heart_bt_int.dissect(buffer, index, packet, parent)

  -- Max Flow Ctrl Cnt: uint16
  index, max_flow_ctrl_cnt = taifex_taifexderivatives_orderentry_tmp_v2_18_8.max_flow_ctrl_cnt.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Activate Application System Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.activate_application_system_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.activate_application_system_message, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.activate_application_system_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.activate_application_system_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.activate_application_system_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Resend Report Confirmed Message: Resend report message confirmed, sent by the futures commission
-- merchant to Taifex.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.resend_report_confirmed_message = {}

-- Size: Resend Report Confirmed Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.resend_report_confirmed_message.size =
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.status_code.size

-- Display: Resend Report Confirmed Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.resend_report_confirmed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Resend Report Confirmed Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.resend_report_confirmed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Status Code: uint8
  index, status_code = taifex_taifexderivatives_orderentry_tmp_v2_18_8.status_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Resend Report Confirmed Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.resend_report_confirmed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.resend_report_confirmed_message, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.resend_report_confirmed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.resend_report_confirmed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.resend_report_confirmed_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Resend Report Message: Resend report message, carrying the messages in the interval between
-- request_start_seq+1 and end_out_bound_num.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.resend_report_message = {}

-- Calculate size of: Resend Report Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.resend_report_message.size = function(buffer, offset)
  local index = 0

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.status_code.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.is_eof.size

  index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.file_size.size

  -- Parse runtime size of: Data Uint 8 Hdr Msg Length 156
  local msg_length = buffer(offset + index - 23, 2):uint()
  index = index + msg_length - 21

  return index
end

-- Display: Resend Report Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.resend_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Resend Report Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.resend_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Status Code: uint8
  index, status_code = taifex_taifexderivatives_orderentry_tmp_v2_18_8.status_code.dissect(buffer, index, packet, parent)

  -- Is Eof: uint8
  index, is_eof = taifex_taifexderivatives_orderentry_tmp_v2_18_8.is_eof.dissect(buffer, index, packet, parent)

  -- File Size: uint32
  index, file_size = taifex_taifexderivatives_orderentry_tmp_v2_18_8.file_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Msg Length
  local msg_length = buffer(offset - 17, 2):uint()

  -- Runtime Size Of: Data Uint 8 Hdr Msg Length 156
  local size_of_data_uint_8_hdr_msg_length_156 = msg_length - 21

  -- Data Uint 8 Hdr Msg Length 156: uint8
  index, data_uint_8_hdr_msg_length_156 = taifex_taifexderivatives_orderentry_tmp_v2_18_8.data_uint_8_hdr_msg_length_156.dissect(buffer, index, packet, parent, size_of_data_uint_8_hdr_msg_length_156)

  return index
end

-- Dissect: Resend Report Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.resend_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.resend_report_message, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.resend_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.resend_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.resend_report_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Request Logon Message: Request logon, sent by the futures commission merchant to Taifex with the
-- start sequence of the messages it requests Taifex to resend.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.request_logon_message = {}

-- Size: Request Logon Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.request_logon_message.size =
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.status_code.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.append_no.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_id.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.session_id.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.system_type.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.ap_code.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.key_value.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.request_start_seq.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.cancel_order_sec.size

-- Display: Request Logon Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.request_logon_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Request Logon Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.request_logon_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Status Code: uint8
  index, status_code = taifex_taifexderivatives_orderentry_tmp_v2_18_8.status_code.dissect(buffer, index, packet, parent)

  -- Append No: uint16
  index, append_no = taifex_taifexderivatives_orderentry_tmp_v2_18_8.append_no.dissect(buffer, index, packet, parent)

  -- Fcm Id: uint16
  index, fcm_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_id.dissect(buffer, index, packet, parent)

  -- Session Id: uint16
  index, session_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.session_id.dissect(buffer, index, packet, parent)

  -- System Type: uint8
  index, system_type = taifex_taifexderivatives_orderentry_tmp_v2_18_8.system_type.dissect(buffer, index, packet, parent)

  -- Ap Code: uint8
  index, ap_code = taifex_taifexderivatives_orderentry_tmp_v2_18_8.ap_code.dissect(buffer, index, packet, parent)

  -- Key Value: uint8
  index, key_value = taifex_taifexderivatives_orderentry_tmp_v2_18_8.key_value.dissect(buffer, index, packet, parent)

  -- Request Start Seq: uint32
  index, request_start_seq = taifex_taifexderivatives_orderentry_tmp_v2_18_8.request_start_seq.dissect(buffer, index, packet, parent)

  -- Cancel Order Sec: uint8
  index, cancel_order_sec = taifex_taifexderivatives_orderentry_tmp_v2_18_8.cancel_order_sec.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Request Logon Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.request_logon_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.request_logon_message, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.request_logon_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.request_logon_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.request_logon_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Final Sequential Number Notification For Group Message: Final Sequential Number Notification
-- Message for Group, transmitting the group's last report sequence number to the futures commission
-- merchant.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.final_sequential_number_notification_for_group_message = {}

-- Size: Final Sequential Number Notification For Group Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.final_sequential_number_notification_for_group_message.size =
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.sub_hdr.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.wide_status_code.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.part_id.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.end_out_bound_num.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_8.size

-- Display: Final Sequential Number Notification For Group Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.final_sequential_number_notification_for_group_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Final Sequential Number Notification For Group Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.final_sequential_number_notification_for_group_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sub Hdr: Struct of 3 fields
  index, sub_hdr = taifex_taifexderivatives_orderentry_tmp_v2_18_8.sub_hdr.dissect(buffer, index, packet, parent)

  -- Wide Status Code: uint16
  index, wide_status_code = taifex_taifexderivatives_orderentry_tmp_v2_18_8.wide_status_code.dissect(buffer, index, packet, parent)

  -- Part Id: uint8
  index, part_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.part_id.dissect(buffer, index, packet, parent)

  -- End Out Bound Num: uint32
  index, end_out_bound_num = taifex_taifexderivatives_orderentry_tmp_v2_18_8.end_out_bound_num.dissect(buffer, index, packet, parent)

  -- Reserved 8: uint8[8]
  if show.padding then
    index, reserved_8 = taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + taifex_taifexderivatives_orderentry_tmp_v2_18_8.reserved_8.size
  end

  return index
end

-- Dissect: Final Sequential Number Notification For Group Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.final_sequential_number_notification_for_group_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.final_sequential_number_notification_for_group_message, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.final_sequential_number_notification_for_group_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.final_sequential_number_notification_for_group_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.final_sequential_number_notification_for_group_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Logon Notice Message: Logon notice message, carrying the sequence No of the last message Taifex
-- sent the futures commission merchant in the session.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.logon_notice_message = {}

-- Size: Logon Notice Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.logon_notice_message.size =
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.status_code.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.append_no.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.end_out_bound_num.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.system_type.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.encrypt_method.size

-- Display: Logon Notice Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.logon_notice_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logon Notice Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.logon_notice_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Status Code: uint8
  index, status_code = taifex_taifexderivatives_orderentry_tmp_v2_18_8.status_code.dissect(buffer, index, packet, parent)

  -- Append No: uint16
  index, append_no = taifex_taifexderivatives_orderentry_tmp_v2_18_8.append_no.dissect(buffer, index, packet, parent)

  -- End Out Bound Num: uint32
  index, end_out_bound_num = taifex_taifexderivatives_orderentry_tmp_v2_18_8.end_out_bound_num.dissect(buffer, index, packet, parent)

  -- System Type: uint8
  index, system_type = taifex_taifexderivatives_orderentry_tmp_v2_18_8.system_type.dissect(buffer, index, packet, parent)

  -- Encrypt Method: uint8
  index, encrypt_method = taifex_taifexderivatives_orderentry_tmp_v2_18_8.encrypt_method.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Logon Notice Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.logon_notice_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.logon_notice_message, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.logon_notice_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.logon_notice_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.logon_notice_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Wake Up Call Confirmed Message: Wake up call confirmed message, sent by the futures commission
-- merchant to Taifex.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.wake_up_call_confirmed_message = {}

-- Size: Wake Up Call Confirmed Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.wake_up_call_confirmed_message.size =
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.version.size

-- Display: Wake Up Call Confirmed Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.wake_up_call_confirmed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Wake Up Call Confirmed Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.wake_up_call_confirmed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Version: uint8
  index, version = taifex_taifexderivatives_orderentry_tmp_v2_18_8.version.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Wake Up Call Confirmed Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.wake_up_call_confirmed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.wake_up_call_confirmed_message, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.wake_up_call_confirmed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.wake_up_call_confirmed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.wake_up_call_confirmed_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Wake Up Call Message: Wake up call message, which either Taifex or the futures commission
-- merchant may initiate in the logon phase of the Link Subsystem.

taifex_taifexderivatives_orderentry_tmp_v2_18_8.wake_up_call_message = {}

-- Size: Wake Up Call Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.wake_up_call_message.size =
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.status_code.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.start_in_bound_num.size

-- Display: Wake Up Call Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.wake_up_call_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Wake Up Call Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.wake_up_call_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Status Code: uint8
  index, status_code = taifex_taifexderivatives_orderentry_tmp_v2_18_8.status_code.dissect(buffer, index, packet, parent)

  -- Start In Bound Num: uint32
  index, start_in_bound_num = taifex_taifexderivatives_orderentry_tmp_v2_18_8.start_in_bound_num.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Wake Up Call Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.wake_up_call_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.wake_up_call_message, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.wake_up_call_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.wake_up_call_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.wake_up_call_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

taifex_taifexderivatives_orderentry_tmp_v2_18_8.payload = {}

-- Dispatch: Payload
taifex_taifexderivatives_orderentry_tmp_v2_18_8.payload.dispatch = {
  [10] = taifex_taifexderivatives_orderentry_tmp_v2_18_8.wake_up_call_message.dissect,
  [20] = taifex_taifexderivatives_orderentry_tmp_v2_18_8.wake_up_call_confirmed_message.dissect,
  [30] = taifex_taifexderivatives_orderentry_tmp_v2_18_8.logon_notice_message.dissect,
  [230] = taifex_taifexderivatives_orderentry_tmp_v2_18_8.final_sequential_number_notification_for_group_message.dissect,
  [40] = taifex_taifexderivatives_orderentry_tmp_v2_18_8.request_logon_message.dissect,
  [41] = taifex_taifexderivatives_orderentry_tmp_v2_18_8.resend_report_message.dissect,
  [42] = taifex_taifexderivatives_orderentry_tmp_v2_18_8.resend_report_confirmed_message.dissect,
  [50] = taifex_taifexderivatives_orderentry_tmp_v2_18_8.activate_application_system_message.dissect,
  [60] = taifex_taifexderivatives_orderentry_tmp_v2_18_8.activate_application_system_confirmed_message.dissect,
  [70] = taifex_taifexderivatives_orderentry_tmp_v2_18_8.logout_message.dissect,
  [80] = taifex_taifexderivatives_orderentry_tmp_v2_18_8.logout_confirmed_message.dissect,
  [104] = taifex_taifexderivatives_orderentry_tmp_v2_18_8.confirm_connection_message.dissect,
  [105] = taifex_taifexderivatives_orderentry_tmp_v2_18_8.connection_confirmed_message.dissect,
  [111] = taifex_taifexderivatives_orderentry_tmp_v2_18_8.trade_session_status_request_message.dissect,
  [112] = taifex_taifexderivatives_orderentry_tmp_v2_18_8.trade_session_status_report_message.dissect,
  [101] = taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_input_message.dissect,
  [131] = taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_input_long_format_message.dissect,
  [102] = taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_status_report_message.dissect,
  [132] = taifex_taifexderivatives_orderentry_tmp_v2_18_8.order_status_report_long_format_message.dissect,
  [103] = taifex_taifexderivatives_orderentry_tmp_v2_18_8.error_report_message.dissect,
  [107] = taifex_taifexderivatives_orderentry_tmp_v2_18_8.price_inquiry_input_message.dissect,
  [137] = taifex_taifexderivatives_orderentry_tmp_v2_18_8.price_inquiry_input_long_format_message.dissect,
  [108] = taifex_taifexderivatives_orderentry_tmp_v2_18_8.price_inquiry_reply_message.dissect,
  [138] = taifex_taifexderivatives_orderentry_tmp_v2_18_8.price_inquiry_reply_long_format_message.dissect,
  [109] = taifex_taifexderivatives_orderentry_tmp_v2_18_8.quote_input_message.dissect,
  [139] = taifex_taifexderivatives_orderentry_tmp_v2_18_8.quote_input_long_format_message.dissect,
  [122] = taifex_taifexderivatives_orderentry_tmp_v2_18_8.condensed_version_order_status_report_message.dissect,
  [106] = taifex_taifexderivatives_orderentry_tmp_v2_18_8.execution_report_including_head_office_and_branch_offices_message.dissect,
  [113] = taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_request_message.dissect,
  [114] = taifex_taifexderivatives_orderentry_tmp_v2_18_8.bulletin_report_message.dissect,
  [117] = taifex_taifexderivatives_orderentry_tmp_v2_18_8.system_setting_message.dissect,
  [118] = taifex_taifexderivatives_orderentry_tmp_v2_18_8.system_notification_message.dissect,
  [201] = taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_order_input_single_message.dissect,
  [207] = taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_price_inquiry_input_message.dissect,
  [209] = taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_quote_input_message.dissect,
  [240] = taifex_taifexderivatives_orderentry_tmp_v2_18_8.request_for_supplementary_flex_group_report_message.dissect,
  [242] = taifex_taifexderivatives_orderentry_tmp_v2_18_8.temporary_suspension_of_supplementary_flex_group_report_message.dissect,
  [219] = taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_product_definition_request_message.dissect,
  [202] = taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_order_status_report_message.dissect,
  [203] = taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_error_report_message.dissect,
  [208] = taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_price_inquiry_reply_message.dissect,
  [241] = taifex_taifexderivatives_orderentry_tmp_v2_18_8.send_flex_group_report_resend_message.dissect,
  [220] = taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_product_definition_message.dissect,
  [213] = taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_bulletin_request_message.dissect,
  [214] = taifex_taifexderivatives_orderentry_tmp_v2_18_8.flex_bulletin_report_message.dissect,
}

-- Dissect: Payload
taifex_taifexderivatives_orderentry_tmp_v2_18_8.payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = taifex_taifexderivatives_orderentry_tmp_v2_18_8.payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Header Time: Message time, the Tmp time format of section 2.1 carried by the common message
-- header

taifex_taifexderivatives_orderentry_tmp_v2_18_8.header_time = {}

-- Size: Header Time
taifex_taifexderivatives_orderentry_tmp_v2_18_8.header_time.size =
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.header_epoch_s.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.header_ms.size

-- Display: Header Time
taifex_taifexderivatives_orderentry_tmp_v2_18_8.header_time.display = function(packet, parent, value)
  -- Check null value
  if value == nil then
    return "No Value"

  end

  -- Parse unix millisecond timestamp
  local seconds = (value / UInt64(1000)):tonumber()
  local milliseconds = (value % UInt64(1000)):tonumber()

  local format = taifex_taifexderivatives_orderentry_tmp_v2_18_8.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return os.date(format, seconds)..string.format("%03d", milliseconds)
end

-- Dissect Fields: Header Time
taifex_taifexderivatives_orderentry_tmp_v2_18_8.header_time.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Header Epoch S: int32
  index, header_epoch_s = taifex_taifexderivatives_orderentry_tmp_v2_18_8.header_epoch_s.dissect(buffer, index, packet, parent)

  -- Header Ms: uint16
  index, header_ms = taifex_taifexderivatives_orderentry_tmp_v2_18_8.header_ms.dissect(buffer, index, packet, parent)

  -- Composite value
  local header_time = header_epoch_s * 1000 + header_ms

  return index, header_time
end

-- Dissect: Header Time
taifex_taifexderivatives_orderentry_tmp_v2_18_8.header_time.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- An absolute time item carries its value from the moment it is created,
    -- so the parts are read here rather than taken from the fields below it
    local header_epoch_s = buffer(offset, 4):int()
    local header_ms = buffer(offset + 4, 2):uint()
    local length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.header_time.size
    -- The preference picks the field declared in its time base
    local field = omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.header_time_utc
    if taifex_taifexderivatives_orderentry_tmp_v2_18_8.timestamp_format == 2 then field = omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.header_time end
    parent = tree.add(parent, field, buffer(offset, length), NSTime.new(header_epoch_s, header_ms * 1000000))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.header_time.fields(buffer, offset, packet, parent)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.header_time.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Hdr: Tmp Common message header, carried by every Tmp message

taifex_taifexderivatives_orderentry_tmp_v2_18_8.hdr = {}

-- Size: Hdr
taifex_taifexderivatives_orderentry_tmp_v2_18_8.hdr.size =
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_length.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_seq_num.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.header_time.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.message_type.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_id.size + 
  taifex_taifexderivatives_orderentry_tmp_v2_18_8.session_id.size

-- Display: Hdr
taifex_taifexderivatives_orderentry_tmp_v2_18_8.hdr.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Hdr
taifex_taifexderivatives_orderentry_tmp_v2_18_8.hdr.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Msg Length: uint16
  index, msg_length = taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_length.dissect(buffer, index, packet, parent)

  -- Msg Seq Num: uint32
  index, msg_seq_num = taifex_taifexderivatives_orderentry_tmp_v2_18_8.msg_seq_num.dissect(buffer, index, packet, parent)

  -- Header Time: Struct of 2 fields
  index, header_time = taifex_taifexderivatives_orderentry_tmp_v2_18_8.header_time.dissect(buffer, index, packet, parent)

  -- Message Type: uint8
  index, message_type = taifex_taifexderivatives_orderentry_tmp_v2_18_8.message_type.dissect(buffer, index, packet, parent)

  -- Fcm Id: uint16
  index, fcm_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.fcm_id.dissect(buffer, index, packet, parent)

  -- Session Id: uint16
  index, session_id = taifex_taifexderivatives_orderentry_tmp_v2_18_8.session_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Hdr
taifex_taifexderivatives_orderentry_tmp_v2_18_8.hdr.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.fields.hdr, buffer(offset, 0))
    local index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.hdr.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = taifex_taifexderivatives_orderentry_tmp_v2_18_8.hdr.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return taifex_taifexderivatives_orderentry_tmp_v2_18_8.hdr.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Tmp Message: Taifex Tmp Tcp Message, a common message header, a message body and a one byte check
-- sum

taifex_taifexderivatives_orderentry_tmp_v2_18_8.tmp_message = {}

-- Verify required size of Tcp packet
taifex_taifexderivatives_orderentry_tmp_v2_18_8.tmp_message.requiredsize = function(buffer)
  return buffer:len() >= taifex_taifexderivatives_orderentry_tmp_v2_18_8.hdr.size
end

-- Dissect Tmp Message
taifex_taifexderivatives_orderentry_tmp_v2_18_8.tmp_message.dissect = function(buffer, packet, parent)
  local index = 0

  -- Hdr: Struct of 6 fields
  index, hdr = taifex_taifexderivatives_orderentry_tmp_v2_18_8.hdr.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 5, 1):uint()

  -- Payload: Runtime Type with 45 branches
  index = taifex_taifexderivatives_orderentry_tmp_v2_18_8.payload.dissect(buffer, index, packet, parent, message_type)

  -- Message Tail: Struct of 1 fields
  index, message_tail = taifex_taifexderivatives_orderentry_tmp_v2_18_8.message_tail.dissect(buffer, index, packet, parent)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.init()
end

-- Dissector for Taifex TaifexDerivatives OrderEntry Tmp 2.18.8
function omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.name

  local length = buffer:len()
  local index = 0

  -- Dissect each message the segment carries
  while index < length do
    local remaining = length - index

    -- The message length lives in the header: wait for the header before reading it
    if remaining < taifex_taifexderivatives_orderentry_tmp_v2_18_8.hdr.size then
      packet.desegment_offset = index
      packet.desegment_len = DESEGMENT_ONE_MORE_SEGMENT
      return length
    end

    local size = buffer(index, 2):uint() + 3
    -- Stop where the size cannot hold what it is read from: no message after it can be found
    if size < 17 then
      parent:add_proto_expert_info(omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.experts.msg_length_too_small, "Tmp Message of "..size.." bytes ends inside its Hdr")
      return length
    end

    -- A message split across segments: ask TCP for exactly the bytes still missing
    if remaining < size then
      packet.desegment_offset = index
      packet.desegment_len = size - remaining
      return length
    end

    local protocol = tree.add(parent, omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8, buffer(index, size), omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.description, "("..size.." Bytes)")
    taifex_taifexderivatives_orderentry_tmp_v2_18_8.tmp_message.dissect(buffer(index, size):tvb(), packet, protocol)
    tree.set_len(protocol, size)
    index = index + size
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Tmp Message: would its message dispatch accept this frame?
taifex_taifexderivatives_orderentry_tmp_v2_18_8.tmp_message.fingerprint = function(buffer)
  if buffer:len() < 13 then
    return false
  end

  local message_type = buffer(12, 1):uint()

  -- Wake Up Call Message
  if message_type == 10 then
    return true
  end

  -- Wake Up Call Confirmed Message
  if message_type == 20 then
    return true
  end

  -- Logon Notice Message
  if message_type == 30 then
    return true
  end

  -- Final Sequential Number Notification For Group Message
  if message_type == 230 then
    return true
  end

  -- Request Logon Message
  if message_type == 40 then
    return true
  end

  -- Resend Report Message
  if message_type == 41 then
    return true
  end

  -- Resend Report Confirmed Message
  if message_type == 42 then
    return true
  end

  -- Activate Application System Message
  if message_type == 50 then
    return true
  end

  -- Activate Application System Confirmed Message
  if message_type == 60 then
    return true
  end

  -- Logout Message
  if message_type == 70 then
    return true
  end

  -- Logout Confirmed Message
  if message_type == 80 then
    return true
  end

  -- Confirm Connection Message
  if message_type == 104 then
    return true
  end

  -- Connection Confirmed Message
  if message_type == 105 then
    return true
  end

  -- Trade Session Status Request Message
  if message_type == 111 then
    return true
  end

  -- Trade Session Status Report Message
  if message_type == 112 then
    return true
  end

  -- Order Input Message
  if message_type == 101 then
    return true
  end

  -- Order Input Long Format Message
  if message_type == 131 then
    return true
  end

  -- Order Status Report Message
  if message_type == 102 then
    return true
  end

  -- Order Status Report Long Format Message
  if message_type == 132 then
    return true
  end

  -- Error Report Message
  if message_type == 103 then
    return true
  end

  -- Price Inquiry Input Message
  if message_type == 107 then
    return true
  end

  -- Price Inquiry Input Long Format Message
  if message_type == 137 then
    return true
  end

  -- Price Inquiry Reply Message
  if message_type == 108 then
    return true
  end

  -- Price Inquiry Reply Long Format Message
  if message_type == 138 then
    return true
  end

  -- Quote Input Message
  if message_type == 109 then
    return true
  end

  -- Quote Input Long Format Message
  if message_type == 139 then
    return true
  end

  -- Condensed Version Order Status Report Message
  if message_type == 122 then
    return true
  end

  -- Execution Report Including Head Office And Branch Offices Message
  if message_type == 106 then
    return true
  end

  -- Bulletin Request Message
  if message_type == 113 then
    return true
  end

  -- Bulletin Report Message
  if message_type == 114 then
    return true
  end

  -- System Setting Message
  if message_type == 117 then
    return true
  end

  -- System Notification Message
  if message_type == 118 then
    return true
  end

  -- Flex Order Input Single Message
  if message_type == 201 then
    return true
  end

  -- Flex Price Inquiry Input Message
  if message_type == 207 then
    return true
  end

  -- Flex Quote Input Message
  if message_type == 209 then
    return true
  end

  -- Request For Supplementary Flex Group Report Message
  if message_type == 240 then
    return true
  end

  -- Temporary Suspension Of Supplementary Flex Group Report Message
  if message_type == 242 then
    return true
  end

  -- Flex Product Definition Request Message
  if message_type == 219 then
    return true
  end

  -- Flex Order Status Report Message
  if message_type == 202 then
    return true
  end

  -- Flex Error Report Message
  if message_type == 203 then
    return true
  end

  -- Flex Price Inquiry Reply Message
  if message_type == 208 then
    return true
  end

  -- Send Flex Group Report Resend Message
  if message_type == 241 then
    return true
  end

  -- Flex Product Definition Message
  if message_type == 220 then
    return true
  end

  -- Flex Bulletin Request Message
  if message_type == 213 then
    return true
  end

  -- Flex Bulletin Report Message
  if message_type == 214 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Taifex TaifexDerivatives OrderEntry Tmp 2.18.8 (Tcp)
local function omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8_tcp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not taifex_taifexderivatives_orderentry_tmp_v2_18_8.tmp_message.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp tmp message message dispatch
  if not taifex_taifexderivatives_orderentry_tmp_v2_18_8.tmp_message.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8
  omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Taifex TaifexDerivatives OrderEntry Tmp 2.18.8
omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8:register_heuristic("tcp", omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8_tcp_heuristic)

-- Register Taifex TaifexDerivatives OrderEntry Tmp 2.18.8 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_taifex_taifexderivatives_orderentry_tmp_v2_18_8)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Taiwan Futures Exchange
--   Version: 2.18.8
--   Date: Wednesday, March 18, 2026
--   Specification: Taifex_TCPIP_TMP_v2.18.8.pdf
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
