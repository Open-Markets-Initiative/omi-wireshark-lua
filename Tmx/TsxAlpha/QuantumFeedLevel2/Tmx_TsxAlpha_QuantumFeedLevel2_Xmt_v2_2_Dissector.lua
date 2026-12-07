-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Tmx TsxAlpha QuantumFeedLevel2 Xmt 2.2 Protocol
local omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2 = Proto("Omi.Tmx.TsxAlpha.QuantumFeedLevel2.Xmt.v2.2", "Tmx TsxAlpha QuantumFeedLevel2 Xmt 2.2")

-- Protocol table
local tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Tmx TsxAlpha QuantumFeedLevel2 Xmt 2.2 Fields
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.ack_required_poss_dup = ProtoField.new("Ack Required Poss Dup", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.ackrequiredpossdup", ftypes.STRING)
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.admin_body = ProtoField.new("Admin Body", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.adminbody", ftypes.STRING)
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.admin_id = ProtoField.new("Admin Id", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.adminid", ftypes.UINT8, nil, nil, nil, "Admin ID for short window (1 to 255). Note: 0 is not allowed as a value.")
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.board_lot = ProtoField.new("Board Lot", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.boardlot", ftypes.UINT16, nil, nil, nil, "Contains The Board Lot Size")
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.broker_number = ProtoField.new("Broker Number", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.brokernumber", ftypes.UINT16, nil, nil, nil, "An Exchange Assigned Public Number Uniquely Identifying A Participating Organization")
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.business_bodies = ProtoField.new("Business Bodies", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.businessbodies", ftypes.STRING)
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.buy_broker_number = ProtoField.new("Buy Broker Number", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.buybrokernumber", ftypes.UINT16, nil, nil, nil, "An Exchange Assigned Public Number Uniquely Identifying A Partici Pating Organization Associated With A Buy Order")
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.buy_display_volume = ProtoField.new("Buy Display Volume", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.buydisplayvolume", ftypes.UINT32, nil, nil, nil, "Public Remaining Display Volume For The Buy Order")
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.buy_order_id = ProtoField.new("Buy Order Id", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.buyorderid", ftypes.UINT64, nil, nil, nil, "Public Numeric Identifier Assigned To The Buy Order By The Trading System")
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.bypass = ProtoField.new("Bypass", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.bypass", ftypes.STRING, nil, nil, nil, "An Indicator For Bypass Crosses Which Can Be Printed Outside Of The Protected Nbbo And Are Not Subject To Cross Interference")
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.comment = ProtoField.new("Comment", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.comment", ftypes.STRING, nil, nil, nil, "A Text Field Corresponding To A Reason Code Entered When A Stock Is Halted Or The Initiator Of A Delayed Opening On A Stock Or When There Is A Change To The Oddlot Trader On A Stock")
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.cross_type = ProtoField.new("Cross Type", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.crosstype", ftypes.STRING, nil, nil, nil, "Type Of Crosses Originating From A Participating Organization Between Managed Accounts That Have The Same Manager")
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.currency = ProtoField.new("Currency", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.currency", ftypes.STRING, nil, nil, nil, "The Currency Associated With A Reported Price")
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.cusip = ProtoField.new("Cusip", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.cusip", ftypes.STRING, nil, nil, nil, "Clearing And Settlement Registration Number")
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.face_value = ProtoField.new("Face Value", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.facevalue", ftypes.DOUBLE, nil, nil, nil, "The Face Value Of A Debenture")
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.hb_interval = ProtoField.new("Hb Interval", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.hbinterval", ftypes.UINT16, nil, nil, nil, "Heartbeat interval in milliseconds (1 to 65536).")
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.initiated_by = ProtoField.new("Initiated By", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.initiatedby", ftypes.STRING, nil, nil, nil, "Indicates Which Side Initiated The Trade Correction")
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.is_dark = ProtoField.new("Is Dark", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.isdark", ftypes.STRING, nil, nil, nil, "Indicates At Least One Side Of The Trade Is Dark")
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.last_sale = ProtoField.new("Last Sale", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.lastsale", ftypes.DOUBLE, nil, nil, nil, "Last Sale Price Of A Stock")
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.listing_market = ProtoField.new("Listing Market", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.listingmarket", ftypes.STRING, nil, nil, nil, "The Market On Which A Security Is Listed")
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.market_state = ProtoField.new("Market State", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.marketstate", ftypes.STRING, nil, nil, nil, "Indicates The Current Market State")
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.message_length = ProtoField.new("Message Length", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.messagelength", ftypes.UINT16, nil, nil, nil, "Length of message from Header to Body inclusive")
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.min_po_qty = ProtoField.new("Min Po Qty", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.minpoqty", ftypes.UINT32, nil, nil, nil, "The Minimum Volume Required For Post Only Orders")
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.msg_length = ProtoField.new("Msg Length", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.msglength", ftypes.UINT16, nil, nil, nil, "Length of this message")
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.msg_type = ProtoField.new("Msg Type", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.msgtype", ftypes.STRING)
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.msg_version = ProtoField.new("Msg Version", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.msgversion", ftypes.UINT8, nil, nil, nil, "Message version number")
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.num_body = ProtoField.new("Num Body", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.numbody", ftypes.UINT8)
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.order_id = ProtoField.new("Order Id", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.orderid", ftypes.UINT64, nil, nil, nil, "Public Numeric Identifier Assigned To An Order By The Trading System")
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.order_side = ProtoField.new("Order Side", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.orderside", ftypes.STRING, nil, nil, nil, "Market Side Of An Order")
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.orig_trade_number = ProtoField.new("Orig Trade Number", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.origtradenumber", ftypes.UINT32, nil, nil, nil, "Used With Trade Corrections To Reference Previously Reported Executions")
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.price = ProtoField.new("Price", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.price", ftypes.DOUBLE, nil, nil, nil, "The Price In A Valid Currency")
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.priority_time_stamp_utc = ProtoField.new("Priority Time Stamp", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.prioritytimestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time Stamp Assigned By The Trading Engine To Specify Time Priority Of An Order Orders Are Sequenced In The Order Book Based On Symbol Price And Priority Time Stamp")
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.priority_time_stamp = ProtoField.new("Priority Time Stamp", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.prioritytimestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time Stamp Assigned By The Trading Engine To Specify Time Priority Of An Order Orders Are Sequenced In The Order Book Based On Symbol Price And Priority Time Stamp")
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.product_type = ProtoField.new("Product Type", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.producttype", ftypes.STRING, nil, nil, nil, "The Product Type Of The Symbol")
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.protocol_name = ProtoField.new("Protocol Name", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.protocolname", ftypes.STRING)
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.protocol_version = ProtoField.new("Protocol Version", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.protocolversion", ftypes.UINT8, nil, nil, nil, "Protocol major version number")
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.sell_broker_number = ProtoField.new("Sell Broker Number", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.sellbrokernumber", ftypes.UINT16, nil, nil, nil, "An Exchange Assigned Number Uniquely Identifying A Participating Organ Ization Associated With A Sell Order")
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.sell_display_volume = ProtoField.new("Sell Display Volume", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.selldisplayvolume", ftypes.UINT32, nil, nil, nil, "Public Remaining Volume For The Sell Order")
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.sell_order_id = ProtoField.new("Sell Order Id", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.sellorderid", ftypes.UINT64, nil, nil, nil, "Public Numeric Identifier Assigned To A Sell Order By The Trading System")
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.sequence_0 = ProtoField.new("Sequence 0", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.sequence0", ftypes.UINT8, nil, nil, nil, "Reserved for future expansion, Value is 0")
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.sequence_1 = ProtoField.new("Sequence 1", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.sequence1", ftypes.UINT32, nil, nil, nil, "Sequence per Stream Id of the Business message")
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.session_id = ProtoField.new("Session Id", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.sessionid", ftypes.UINT32, nil, nil, nil, "Constant Session Id")
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.settlement_date = ProtoField.new("Settlement Date", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.settlementdate", ftypes.UINT32, nil, nil, nil, "Settlement Date Associated With The Order")
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.settlement_terms = ProtoField.new("Settlement Terms", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.settlementterms", ftypes.STRING, nil, nil, nil, "Settlement Terms Associated With The Order")
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.source_id = ProtoField.new("Source Id", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.sourceid", ftypes.STRING, nil, nil, nil, "Source Id of the Business message")
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.start_of_frame = ProtoField.new("Start Of Frame", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.startofframe", ftypes.UINT8)
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.stock_group = ProtoField.new("Stock Group", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.stockgroup", ftypes.UINT8, nil, nil, nil, "An Identifier Of The Stock Group")
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.stock_state = ProtoField.new("Stock State", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.stockstate", ftypes.STRING, nil, nil, nil, "The State Of The Stock")
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.stream_id = ProtoField.new("Stream Id", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.streamid", ftypes.UINT16, nil, nil, nil, "Stream Id per Source Id of the Business message")
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.symbol = ProtoField.new("Symbol", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.symbol", ftypes.STRING, nil, nil, nil, "A Unique Alphanumeric Identifier For A Security")
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.test_symbol = ProtoField.new("Test Symbol", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.testsymbol", ftypes.STRING, nil, nil, nil, "Indicates The Symbol Is A Test Symbol")
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.trade_number = ProtoField.new("Trade Number", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.tradenumber", ftypes.UINT32, nil, nil, nil, "Unique Identifier Assigned To Each Trade On A Per Stock Basis")
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.trade_time_stamp = ProtoField.new("Trade Time Stamp", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.tradetimestamp", ftypes.UINT32, nil, nil, nil, "The Time At Which The Trade Occurred Manually Set When A Trade Is Added")
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.trading_system_time_stamp_utc = ProtoField.new("Trading System Time Stamp", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.tradingsystemtimestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The Time At Which The Event Being Reported Occurred In The Trading Engine")
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.trading_system_time_stamp = ProtoField.new("Trading System Time Stamp", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.tradingsystemtimestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The Time At Which The Event Being Reported Occurred In The Trading Engine")
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.volume = ProtoField.new("Volume", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.volume", ftypes.UINT32, nil, nil, nil, "The Quantity Of Shares For An Order Or Fill")

-- Tmx TsxAlpha QuantumFeedLevel2 Xmt 2.2 Framing
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.body = ProtoField.new("Body", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.body", ftypes.STRING, nil, nil, nil, "Xmt Body")
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.body_header = ProtoField.new("Body Header", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.bodyheader", ftypes.STRING, nil, nil, nil, "Xmt Body Header")
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.body_message = ProtoField.new("Body Message", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.bodymessage", ftypes.STRING, nil, nil, nil, "Xmt Body Header")
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.business_header = ProtoField.new("Business Header", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.businessheader", ftypes.STRING, nil, nil, nil, "Xmt Business Header")
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.frame_header = ProtoField.new("Frame Header", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.frameheader", ftypes.STRING, nil, nil, nil, "Xmt Udp Packet Frame Header")
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.heartbeat_body = ProtoField.new("Heartbeat Body", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.heartbeatbody", ftypes.STRING)
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.packet = ProtoField.new("Packet", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.packet", ftypes.STRING, nil, nil, nil, "Xmt Udp Packet")

-- Tmx TsxAlpha QuantumFeedLevel2 2.2 Session Messages
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.heartbeat_body = ProtoField.new("Heartbeat Body", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.heartbeatbody", ftypes.STRING)

-- Tmx TsxAlpha QuantumFeedLevel2 2.2 Application Messages
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.market_state_update_message = ProtoField.new("Market State Update Message", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.marketstateupdatemessage", ftypes.STRING)
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.order_book_message = ProtoField.new("Order Book Message", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.orderbookmessage", ftypes.STRING)
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.order_booked_message = ProtoField.new("Order Booked Message", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.orderbookedmessage", ftypes.STRING)
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.order_cancelled_message = ProtoField.new("Order Cancelled Message", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.ordercancelledmessage", ftypes.STRING)
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.order_price_time_assigned_message = ProtoField.new("Order Price Time Assigned Message", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.orderpricetimeassignedmessage", ftypes.STRING)
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.stock_status_message = ProtoField.new("Stock Status Message", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.stockstatusmessage", ftypes.STRING)
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.symbol_status_message = ProtoField.new("Symbol Status Message", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.symbolstatusmessage", ftypes.STRING)
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.trade_cancelled_message = ProtoField.new("Trade Cancelled Message", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.tradecancelledmessage", ftypes.STRING)
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.trade_cancelled_terms_message = ProtoField.new("Trade Cancelled Terms Message", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.tradecancelledtermsmessage", ftypes.STRING)
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.trade_correction_message = ProtoField.new("Trade Correction Message", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.tradecorrectionmessage", ftypes.STRING)
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.trade_correction_terms_message = ProtoField.new("Trade Correction Terms Message", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.tradecorrectiontermsmessage", ftypes.STRING)
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.trade_report_message = ProtoField.new("Trade Report Message", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.tradereportmessage", ftypes.STRING)
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.trade_report_terms_message = ProtoField.new("Trade Report Terms Message", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.tradereporttermsmessage", ftypes.STRING)

-- Tmx TsxAlpha QuantumFeedLevel2 Xmt 2.2 Generated Fields
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.admin_body_index = ProtoField.new("Admin Body Index", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.adminbodyindex", ftypes.UINT16)
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.body_index = ProtoField.new("Body Index", "tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.bodyindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.experts.not_a_number = ProtoExpert.new("tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.notanumber", "Ascii digits field holding no number", expert.group.PROTOCOL, expert.severity.WARN)
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.experts.undecoded = ProtoExpert.new("tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.experts.trailing_bytes = ProtoExpert.new("tmx.tsxalpha.quantumfeedlevel2.xmt.v2.2.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)

-----------------------------------------------------------------------
-- Tmx TsxAlpha QuantumFeedLevel2 Xmt 2.2 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Tmx TsxAlpha QuantumFeedLevel2 Xmt 2.2 Element Dissection Options
show.structs = true
show.headers = true
show.session_messages = true
show.application_messages = true
show.indexes = true

-- Register Tmx TsxAlpha QuantumFeedLevel2 Xmt 2.2 Show Options
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.prefs.show_session_messages = Pref.bool("Show Session Messages", show.session_messages, "Parse and add Session Messages to protocol tree")
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.prefs.show_application_messages then
    show.application_messages = omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.prefs.show_application_messages
  end
  if show.headers ~= omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.prefs.show_headers then
    show.headers = omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.prefs.show_headers
  end
  if show.session_messages ~= omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.prefs.show_session_messages then
    show.session_messages = omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.prefs.show_session_messages
  end
  if show.structs ~= omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.prefs.show_structs then
    show.structs = omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.prefs.show_structs
  end
  if show.indexes ~= omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.prefs.show_indexes then
    show.indexes = omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.prefs.show_indexes
  end
  if tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.timestamp_format ~= omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.prefs.timestamp_format then
    tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.timestamp_format = omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.prefs.timestamp_format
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
-- Tmx TsxAlpha QuantumFeedLevel2 Xmt 2.2 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Ack Required Poss Dup

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.ack_required_poss_dup = {}

-- Size: Ack Required Poss Dup
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.ack_required_poss_dup.size = 1

-- Parse: Ack Required Poss Dup
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.ack_required_poss_dup.parse = TvbRange.string

-- Display: Ack Required Poss Dup
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.ack_required_poss_dup.labels = {
  ["0"] = "Ack Required Poss Dup: Unused (0)",
  ["A"] = "Ack Required Poss Dup: Ack Required (A)",
  ["D"] = "Ack Required Poss Dup: Poss Dup (D)",
}

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.ack_required_poss_dup.display = function(value)
  return tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.ack_required_poss_dup.labels[value] or "Ack Required Poss Dup: Unknown("..value..")"
end

-- Dissect: Ack Required Poss Dup
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.ack_required_poss_dup.dissect = function(buffer, offset, packet, parent)
  local length = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.ack_required_poss_dup.size
  local range = buffer(offset, length)
  local value = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.ack_required_poss_dup.parse(range)
  local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.ack_required_poss_dup.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.ack_required_poss_dup, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Admin Id: Admin ID for short window (1 to 255). Note: 0 is not allowed as a value.

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.admin_id = {}

-- Size: Admin Id
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.admin_id.size = 1

-- Parse: Admin Id
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.admin_id.parse = TvbRange.uint

-- Display: Admin Id
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.admin_id.display = function(value)
  return "Admin Id: "..value
end

-- Dissect: Admin Id
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.admin_id.dissect = function(buffer, offset, packet, parent)
  local length = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.admin_id.size
  local range = buffer(offset, length)
  local value = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.admin_id.parse(range)
  local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.admin_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.admin_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Board Lot: Contains The Board Lot Size

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.board_lot = {}

-- Size: Board Lot
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.board_lot.size = 2

-- Parse: Board Lot
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.board_lot.parse = TvbRange.le_uint

-- Display: Board Lot
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.board_lot.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Board Lot: No Value"
  end

  return "Board Lot: "..value
end

-- Dissect: Board Lot
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.board_lot.dissect = function(buffer, offset, packet, parent)
  local length = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.board_lot.size
  local range = buffer(offset, length)
  local value = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.board_lot.parse(range)
  local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.board_lot.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.board_lot, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Broker Number: An Exchange Assigned Public Number Uniquely Identifying A Participating
-- Organization

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.broker_number = {}

-- Size: Broker Number
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.broker_number.size = 2

-- Parse: Broker Number
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.broker_number.parse = TvbRange.le_uint

-- Display: Broker Number
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.broker_number.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Broker Number: No Value"
  end

  return "Broker Number: "..value
end

-- Dissect: Broker Number
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.broker_number.dissect = function(buffer, offset, packet, parent)
  local length = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.broker_number.size
  local range = buffer(offset, length)
  local value = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.broker_number.parse(range)
  local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.broker_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.broker_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Buy Broker Number: An Exchange Assigned Public Number Uniquely Identifying A Partici Pating
-- Organization Associated With A Buy Order

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.buy_broker_number = {}

-- Size: Buy Broker Number
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.buy_broker_number.size = 2

-- Parse: Buy Broker Number
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.buy_broker_number.parse = TvbRange.le_uint

-- Display: Buy Broker Number
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.buy_broker_number.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Buy Broker Number: No Value"
  end

  return "Buy Broker Number: "..value
end

-- Dissect: Buy Broker Number
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.buy_broker_number.dissect = function(buffer, offset, packet, parent)
  local length = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.buy_broker_number.size
  local range = buffer(offset, length)
  local value = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.buy_broker_number.parse(range)
  local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.buy_broker_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.buy_broker_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Buy Display Volume: Public Remaining Display Volume For The Buy Order

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.buy_display_volume = {}

-- Size: Buy Display Volume
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.buy_display_volume.size = 4

-- Parse: Buy Display Volume
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.buy_display_volume.parse = TvbRange.le_uint

-- Display: Buy Display Volume
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.buy_display_volume.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Buy Display Volume: No Value"
  end

  return "Buy Display Volume: "..value
end

-- Dissect: Buy Display Volume
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.buy_display_volume.dissect = function(buffer, offset, packet, parent)
  local length = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.buy_display_volume.size
  local range = buffer(offset, length)
  local value = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.buy_display_volume.parse(range)
  local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.buy_display_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.buy_display_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Buy Order Id: Public Numeric Identifier Assigned To The Buy Order By The Trading System

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.buy_order_id = {}

-- Size: Buy Order Id
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.buy_order_id.size = 8

-- Parse: Buy Order Id
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.buy_order_id.parse = TvbRange.le_uint64

-- Display: Buy Order Id
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.buy_order_id.display = function(value)
  -- Check if field has value
  if value == UInt64(0x00000000, 0x00000000) then
    return "Buy Order Id: No Value"
  end

  return "Buy Order Id: "..value
end

-- Dissect: Buy Order Id
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.buy_order_id.dissect = function(buffer, offset, packet, parent)
  local length = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.buy_order_id.size
  local range = buffer(offset, length)
  local value = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.buy_order_id.parse(range)
  local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.buy_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.buy_order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bypass: An Indicator For Bypass Crosses Which Can Be Printed Outside Of The Protected Nbbo And
-- Are Not Subject To Cross Interference

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.bypass = {}

-- Size: Bypass
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.bypass.size = 1

-- Parse: Bypass
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.bypass.parse = TvbRange.string

-- Display: Bypass
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.bypass.labels = {
  ["Y"] = "Bypass: Yes (Y)",
  ["N"] = "Bypass: No (N)",
}

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.bypass.display = function(value)
  return tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.bypass.labels[value] or "Bypass: Unknown("..value..")"
end

-- Dissect: Bypass
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.bypass.dissect = function(buffer, offset, packet, parent)
  local length = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.bypass.size
  local range = buffer(offset, length)
  local value = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.bypass.parse(range)
  local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.bypass.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.bypass, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Comment: A Text Field Corresponding To A Reason Code Entered When A Stock Is Halted Or The
-- Initiator Of A Delayed Opening On A Stock Or When There Is A Change To The Oddlot Trader On A
-- Stock

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.comment = {}

-- Size: Comment
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.comment.size = 40

-- Display: Comment
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.comment.display = function(value)
  return "Comment: "..value
end

-- Dissect: Comment
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.comment.dissect = function(buffer, offset, packet, parent)
  local length = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.comment.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.comment.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.comment, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cross Type: Type Of Crosses Originating From A Participating Organization Between Managed
-- Accounts That Have The Same Manager

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.cross_type = {}

-- Size: Cross Type
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.cross_type.size = 1

-- Parse: Cross Type
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.cross_type.parse = TvbRange.string

-- Display: Cross Type
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.cross_type.display = function(value)
  if value == "I" then
    return "Cross Type: Internal (I)"
  end
  if value == "B" then
    return "Cross Type: Basis (B)"
  end
  if value == "C" then
    return "Cross Type: Contingent (C)"
  end
  if value == "D" then
    return "Cross Type: Derivative Related (D)"
  end
  if value == "R" then
    return "Cross Type: Regular (R)"
  end
  if value == "V" then
    return "Cross Type: Volume Weighted Average Price (V)"
  end
  if value == " " then
    return "Cross Type: Default (<whitespace>)"
  end

  return "Cross Type: Unknown("..value..")"
end

-- Dissect: Cross Type
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.cross_type.dissect = function(buffer, offset, packet, parent)
  local length = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.cross_type.size
  local range = buffer(offset, length)
  local value = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.cross_type.parse(range)
  local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.cross_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.cross_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Currency: The Currency Associated With A Reported Price

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.currency = {}

-- Size: Currency
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.currency.size = 1

-- Parse: Currency
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.currency.parse = TvbRange.string

-- Display: Currency
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.currency.labels = {
  ["U"] = "Currency: Usd (U)",
  ["C"] = "Currency: Cad (C)",
}

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.currency.display = function(value)
  return tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.currency.labels[value] or "Currency: Unknown("..value..")"
end

-- Dissect: Currency
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.currency.dissect = function(buffer, offset, packet, parent)
  local length = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.currency.size
  local range = buffer(offset, length)
  local value = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.currency.parse(range)
  local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cusip: Clearing And Settlement Registration Number

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.cusip = {}

-- Size: Cusip
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.cusip.size = 12

-- Display: Cusip
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.cusip.display = function(value)
  return "Cusip: "..value
end

-- Dissect: Cusip
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.cusip.dissect = function(buffer, offset, packet, parent)
  local length = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.cusip.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.cusip.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.cusip, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Face Value: The Face Value Of A Debenture

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.face_value = {}

-- Size: Face Value
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.face_value.size = 8

-- Parse: Face Value
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.face_value.parse = TvbRange.le_uint64

-- Display: Face Value
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.face_value.display = function(raw, value)
  -- Check null sentinel value
  if raw == UInt64(0x00000000, 0x00000000) then
    return "Face Value: No Value"
  end

  return "Face Value: "..value
end

-- Translate: Face Value
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.face_value.translate = function(raw)
  -- Check null sentinel value
  if raw == UInt64(0x00000000, 0x00000000) then
    return 0/0
  end

  return raw:tonumber()/1000000
end

-- Dissect: Face Value
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.face_value.dissect = function(buffer, offset, packet, parent)
  local length = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.face_value.size
  local range = buffer(offset, length)
  local raw = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.face_value.parse(range)
  local value = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.face_value.translate(raw)
  local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.face_value.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.face_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Hb Interval: Heartbeat interval in milliseconds (1 to 65536).

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.hb_interval = {}

-- Size: Hb Interval
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.hb_interval.size = 2

-- Parse: Hb Interval
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.hb_interval.parse = TvbRange.le_uint

-- Display: Hb Interval
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.hb_interval.display = function(value)
  return "Hb Interval: "..value
end

-- Dissect: Hb Interval
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.hb_interval.dissect = function(buffer, offset, packet, parent)
  local length = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.hb_interval.size
  local range = buffer(offset, length)
  local value = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.hb_interval.parse(range)
  local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.hb_interval.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.hb_interval, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Initiated By: Indicates Which Side Initiated The Trade Correction

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.initiated_by = {}

-- Size: Initiated By
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.initiated_by.size = 1

-- Parse: Initiated By
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.initiated_by.parse = TvbRange.string

-- Display: Initiated By
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.initiated_by.labels = {
  ["B"] = "Initiated By: Buy Side (B)",
  ["S"] = "Initiated By: Sell Side (S)",
  ["C"] = "Initiated By: Both Sides (C)",
}

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.initiated_by.display = function(value)
  return tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.initiated_by.labels[value] or "Initiated By: Unknown("..value..")"
end

-- Dissect: Initiated By
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.initiated_by.dissect = function(buffer, offset, packet, parent)
  local length = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.initiated_by.size
  local range = buffer(offset, length)
  local value = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.initiated_by.parse(range)
  local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.initiated_by.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.initiated_by, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Is Dark: Indicates At Least One Side Of The Trade Is Dark

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.is_dark = {}

-- Size: Is Dark
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.is_dark.size = 1

-- Parse: Is Dark
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.is_dark.parse = TvbRange.string

-- Display: Is Dark
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.is_dark.display = function(value)
  return "Is Dark: "..value
end

-- Dissect: Is Dark
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.is_dark.dissect = function(buffer, offset, packet, parent)
  local length = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.is_dark.size
  local range = buffer(offset, length)
  local value = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.is_dark.parse(range)
  local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.is_dark.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.is_dark, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Sale: Last Sale Price Of A Stock

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.last_sale = {}

-- Size: Last Sale
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.last_sale.size = 8

-- Parse: Last Sale
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.last_sale.parse = TvbRange.le_uint64

-- Display: Last Sale
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.last_sale.display = function(raw, value)
  -- Check null sentinel value
  if raw == UInt64(0x00000000, 0x00000000) then
    return "Last Sale: No Value"
  end

  return "Last Sale: "..value
end

-- Translate: Last Sale
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.last_sale.translate = function(raw)
  -- Check null sentinel value
  if raw == UInt64(0x00000000, 0x00000000) then
    return 0/0
  end

  return raw:tonumber()/1000000
end

-- Dissect: Last Sale
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.last_sale.dissect = function(buffer, offset, packet, parent)
  local length = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.last_sale.size
  local range = buffer(offset, length)
  local raw = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.last_sale.parse(range)
  local value = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.last_sale.translate(raw)
  local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.last_sale.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.last_sale, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Listing Market: The Market On Which A Security Is Listed

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.listing_market = {}

-- Size: Listing Market
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.listing_market.size = 1

-- Parse: Listing Market
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.listing_market.parse = TvbRange.string

-- Display: Listing Market
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.listing_market.labels = {
  ["T"] = "Listing Market: Tsx (T)",
  ["V"] = "Listing Market: Tsxv (V)",
}

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.listing_market.display = function(value)
  return tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.listing_market.labels[value] or "Listing Market: Unknown("..value..")"
end

-- Dissect: Listing Market
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.listing_market.dissect = function(buffer, offset, packet, parent)
  local length = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.listing_market.size
  local range = buffer(offset, length)
  local value = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.listing_market.parse(range)
  local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.listing_market.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.listing_market, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market State: Indicates The Current Market State

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.market_state = {}

-- Size: Market State
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.market_state.size = 1

-- Parse: Market State
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.market_state.parse = TvbRange.string

-- Display: Market State
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.market_state.labels = {
  ["P"] = "Market State: Pre Open (P)",
  ["O"] = "Market State: Opening (O)",
  ["S"] = "Market State: Open (S)",
  ["C"] = "Market State: Closed (C)",
  ["R"] = "Market State: Extended Hours Open (R)",
  ["F"] = "Market State: Extended Hours Close (F)",
  ["N"] = "Market State: Extended Hours Cxls (N)",
  ["M"] = "Market State: Moc Imbalance (M)",
  ["A"] = "Market State: Ccp Determination (A)",
  ["E"] = "Market State: Price Movement Extension (E)",
  ["L"] = "Market State: Closing (L)",
}

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.market_state.display = function(value)
  return tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.market_state.labels[value] or "Market State: Unknown("..value..")"
end

-- Dissect: Market State
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.market_state.dissect = function(buffer, offset, packet, parent)
  local length = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.market_state.size
  local range = buffer(offset, length)
  local value = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.market_state.parse(range)
  local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.market_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.market_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Length of message from Header to Body inclusive

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.message_length = {}

-- Size: Message Length
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.message_length.size = 2

-- Parse: Message Length
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.message_length.parse = TvbRange.le_uint

-- Display: Message Length
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.message_length.dissect = function(buffer, offset, packet, parent)
  local length = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.message_length.size
  local range = buffer(offset, length)
  local value = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.message_length.parse(range)
  local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Min Po Qty: The Minimum Volume Required For Post Only Orders

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.min_po_qty = {}

-- Size: Min Po Qty
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.min_po_qty.size = 4

-- Parse: Min Po Qty
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.min_po_qty.parse = TvbRange.le_uint

-- Display: Min Po Qty
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.min_po_qty.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Min Po Qty: No Value"
  end

  return "Min Po Qty: "..value
end

-- Dissect: Min Po Qty
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.min_po_qty.dissect = function(buffer, offset, packet, parent)
  local length = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.min_po_qty.size
  local range = buffer(offset, length)
  local value = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.min_po_qty.parse(range)
  local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.min_po_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.min_po_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Msg Length: Length of this message

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.msg_length = {}

-- Size: Msg Length
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.msg_length.size = 2

-- Parse: Msg Length
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.msg_length.parse = TvbRange.le_uint

-- Display: Msg Length
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.msg_length.display = function(value)
  return "Msg Length: "..value
end

-- Dissect: Msg Length
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.msg_length.dissect = function(buffer, offset, packet, parent)
  local length = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.msg_length.size
  local range = buffer(offset, length)
  local value = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.msg_length.parse(range)
  local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.msg_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.msg_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Msg Type

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.msg_type = {}

-- Size: Msg Type
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.msg_type.size = 1

-- Parse: Msg Type
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.msg_type.parse = TvbRange.string

-- Display: Msg Type
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.msg_type.labels = {
  ["0"] = "Msg Type: Heartbeat (0)",
  ["J"] = "Msg Type: Symbol Status Message (J)",
  ["G"] = "Msg Type: Order Book Message (G)",
  ["E"] = "Msg Type: Market State Update Message (E)",
  ["P"] = "Msg Type: Order Booked Message (P)",
  ["Q"] = "Msg Type: Order Cancelled Message (Q)",
  ["R"] = "Msg Type: Order Price Time Assigned Message (R)",
  ["I"] = "Msg Type: Stock Status Message (I)",
  ["S"] = "Msg Type: Trade Report Message (S)",
  ["p"] = "Msg Type: Trade Report Terms Message (p)",
  ["T"] = "Msg Type: Trade Cancelled Message (T)",
  ["q"] = "Msg Type: Trade Cancelled Terms Message (q)",
  ["U"] = "Msg Type: Trade Correction Message (U)",
  ["r"] = "Msg Type: Trade Correction Terms Message (r)",
}

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.msg_type.display = function(value)
  return tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.msg_type.labels[value] or "Msg Type: Unknown("..value..")"
end

-- Dissect: Msg Type
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.msg_type.dissect = function(buffer, offset, packet, parent)
  local length = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.msg_type.size
  local range = buffer(offset, length)
  local value = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.msg_type.parse(range)
  local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.msg_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.msg_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Msg Version: Message version number

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.msg_version = {}

-- Size: Msg Version
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.msg_version.size = 1

-- Parse: Msg Version
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.msg_version.parse = TvbRange.uint

-- Display: Msg Version
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.msg_version.display = function(value)
  return "Msg Version: "..value
end

-- Dissect: Msg Version
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.msg_version.dissect = function(buffer, offset, packet, parent)
  local length = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.msg_version.size
  local range = buffer(offset, length)
  local value = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.msg_version.parse(range)
  local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.msg_version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.msg_version, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Num Body

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.num_body = {}

-- Size: Num Body
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.num_body.size = 1

-- Parse: Num Body
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.num_body.parse = TvbRange.uint

-- Display: Num Body
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.num_body.display = function(value)
  return "Num Body: "..value
end

-- Dissect: Num Body
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.num_body.dissect = function(buffer, offset, packet, parent)
  local length = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.num_body.size
  local range = buffer(offset, length)
  local value = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.num_body.parse(range)
  local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.num_body.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.num_body, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Id: Public Numeric Identifier Assigned To An Order By The Trading System

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_id = {}

-- Size: Order Id
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_id.size = 8

-- Parse: Order Id
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_id.parse = TvbRange.le_uint64

-- Display: Order Id
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_id.display = function(value)
  -- Check if field has value
  if value == UInt64(0x00000000, 0x00000000) then
    return "Order Id: No Value"
  end

  return "Order Id: "..value
end

-- Dissect: Order Id
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_id.dissect = function(buffer, offset, packet, parent)
  local length = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_id.size
  local range = buffer(offset, length)
  local value = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_id.parse(range)
  local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Side: Market Side Of An Order

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_side = {}

-- Size: Order Side
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_side.size = 1

-- Parse: Order Side
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_side.parse = TvbRange.string

-- Display: Order Side
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_side.labels = {
  ["B"] = "Order Side: Buy (B)",
  ["S"] = "Order Side: Sell (S)",
}

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_side.display = function(value)
  return tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_side.labels[value] or "Order Side: Unknown("..value..")"
end

-- Dissect: Order Side
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_side.dissect = function(buffer, offset, packet, parent)
  local length = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_side.size
  local range = buffer(offset, length)
  local value = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_side.parse(range)
  local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.order_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Orig Trade Number: Used With Trade Corrections To Reference Previously Reported Executions

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.orig_trade_number = {}

-- Size: Orig Trade Number
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.orig_trade_number.size = 4

-- Parse: Orig Trade Number
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.orig_trade_number.parse = TvbRange.le_uint

-- Display: Orig Trade Number
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.orig_trade_number.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Orig Trade Number: No Value"
  end

  return "Orig Trade Number: "..value
end

-- Dissect: Orig Trade Number
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.orig_trade_number.dissect = function(buffer, offset, packet, parent)
  local length = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.orig_trade_number.size
  local range = buffer(offset, length)
  local value = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.orig_trade_number.parse(range)
  local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.orig_trade_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.orig_trade_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: The Price In A Valid Currency

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.price = {}

-- Size: Price
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.price.size = 8

-- Parse: Price
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.price.parse = TvbRange.le_uint64

-- Display: Price
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.price.display = function(raw, value)
  -- Check null sentinel value
  if raw == UInt64(0x00000000, 0x00000000) then
    return "Price: No Value"
  end

  return "Price: "..value
end

-- Translate: Price
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.price.translate = function(raw)
  -- Check null sentinel value
  if raw == UInt64(0x00000000, 0x00000000) then
    return 0/0
  end

  return raw:tonumber()/1000000
end

-- Dissect: Price
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.price.dissect = function(buffer, offset, packet, parent)
  local length = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.price.size
  local range = buffer(offset, length)
  local raw = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.price.parse(range)
  local value = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.price.translate(raw)
  local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Priority Time Stamp: Time Stamp Assigned By The Trading Engine To Specify Time Priority Of An
-- Order Orders Are Sequenced In The Order Book Based On Symbol Price And Priority Time Stamp

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.priority_time_stamp = {}

-- Size: Priority Time Stamp
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.priority_time_stamp.size = 8

-- Parse: Priority Time Stamp
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.priority_time_stamp.parse = TvbRange.le_uint64

-- Dissect: Priority Time Stamp
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.priority_time_stamp.dissect = function(buffer, offset, packet, parent)
  local length = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.priority_time_stamp.size
  local range = buffer(offset, length)
  local value = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.priority_time_stamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.priority_time_stamp
  if tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.timestamp_format == 3 then field = omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.priority_time_stamp_utc end

  if value == UInt64(0x00000000, 0x00000000) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Priority Time Stamp: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000)):tonumber()
  local nanos = (value % UInt64(1000000)):tonumber() * 1000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Product Type: The Product Type Of The Symbol

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.product_type = {}

-- Size: Product Type
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.product_type.size = 1

-- Parse: Product Type
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.product_type.parse = TvbRange.string

-- Display: Product Type
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.product_type.labels = {
  ["B"] = "Product Type: Debenture (B)",
  ["E"] = "Product Type: Equity (E)",
  ["M"] = "Product Type: Mutual Fund (M)",
  ["F"] = "Product Type: Etf (F)",
}

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.product_type.display = function(value)
  return tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.product_type.labels[value] or "Product Type: Unknown("..value..")"
end

-- Dissect: Product Type
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.product_type.dissect = function(buffer, offset, packet, parent)
  local length = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.product_type.size
  local range = buffer(offset, length)
  local value = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.product_type.parse(range)
  local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.product_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.product_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Protocol Name

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.protocol_name = {}

-- Size: Protocol Name
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.protocol_name.size = 1

-- Parse: Protocol Name
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.protocol_name.parse = TvbRange.string

-- Display: Protocol Name
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.protocol_name.display = function(value)
  if value == "X" then
    return "Protocol Name: Xmt (X)"
  end

  return "Protocol Name: Unknown("..value..")"
end

-- Dissect: Protocol Name
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.protocol_name.dissect = function(buffer, offset, packet, parent)
  local length = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.protocol_name.size
  local range = buffer(offset, length)
  local value = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.protocol_name.parse(range)
  local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.protocol_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.protocol_name, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Protocol Version: Protocol major version number

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.protocol_version = {}

-- Size: Protocol Version
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.protocol_version.size = 1

-- Display: Protocol Version
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.protocol_version.display = function(value)
  return "Protocol Version: "..value
end

-- Dissect: Protocol Version
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.protocol_version.dissect = function(buffer, offset, packet, parent)
  local length = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.protocol_version.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.protocol_version, range, value, "Protocol Version: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.protocol_version, range, value, "Protocol Version: Not Applicable")
    item:add_proto_expert_info(omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.experts.not_a_number, "Protocol Version is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.protocol_version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.protocol_version, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sell Broker Number: An Exchange Assigned Number Uniquely Identifying A Participating Organ
-- Ization Associated With A Sell Order

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sell_broker_number = {}

-- Size: Sell Broker Number
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sell_broker_number.size = 2

-- Parse: Sell Broker Number
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sell_broker_number.parse = TvbRange.le_uint

-- Display: Sell Broker Number
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sell_broker_number.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Sell Broker Number: No Value"
  end

  return "Sell Broker Number: "..value
end

-- Dissect: Sell Broker Number
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sell_broker_number.dissect = function(buffer, offset, packet, parent)
  local length = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sell_broker_number.size
  local range = buffer(offset, length)
  local value = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sell_broker_number.parse(range)
  local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sell_broker_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.sell_broker_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sell Display Volume: Public Remaining Volume For The Sell Order

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sell_display_volume = {}

-- Size: Sell Display Volume
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sell_display_volume.size = 4

-- Parse: Sell Display Volume
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sell_display_volume.parse = TvbRange.le_uint

-- Display: Sell Display Volume
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sell_display_volume.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Sell Display Volume: No Value"
  end

  return "Sell Display Volume: "..value
end

-- Dissect: Sell Display Volume
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sell_display_volume.dissect = function(buffer, offset, packet, parent)
  local length = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sell_display_volume.size
  local range = buffer(offset, length)
  local value = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sell_display_volume.parse(range)
  local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sell_display_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.sell_display_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sell Order Id: Public Numeric Identifier Assigned To A Sell Order By The Trading System

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sell_order_id = {}

-- Size: Sell Order Id
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sell_order_id.size = 8

-- Parse: Sell Order Id
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sell_order_id.parse = TvbRange.le_uint64

-- Display: Sell Order Id
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sell_order_id.display = function(value)
  -- Check if field has value
  if value == UInt64(0x00000000, 0x00000000) then
    return "Sell Order Id: No Value"
  end

  return "Sell Order Id: "..value
end

-- Dissect: Sell Order Id
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sell_order_id.dissect = function(buffer, offset, packet, parent)
  local length = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sell_order_id.size
  local range = buffer(offset, length)
  local value = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sell_order_id.parse(range)
  local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sell_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.sell_order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence 0: Reserved for future expansion, Value is 0

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sequence_0 = {}

-- Size: Sequence 0
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sequence_0.size = 1

-- Parse: Sequence 0
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sequence_0.parse = TvbRange.uint

-- Display: Sequence 0
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sequence_0.display = function(value)
  if value == 0 then
    return "Sequence 0: Reserved (0)"
  end

  return "Sequence 0: Unknown("..value..")"
end

-- Dissect: Sequence 0
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sequence_0.dissect = function(buffer, offset, packet, parent)
  local length = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sequence_0.size
  local range = buffer(offset, length)
  local value = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sequence_0.parse(range)
  local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sequence_0.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.sequence_0, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence 1: Sequence per Stream Id of the Business message

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sequence_1 = {}

-- Size: Sequence 1
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sequence_1.size = 4

-- Parse: Sequence 1
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sequence_1.parse = TvbRange.le_uint

-- Display: Sequence 1
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sequence_1.display = function(value)
  return "Sequence 1: "..value
end

-- Dissect: Sequence 1
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sequence_1.dissect = function(buffer, offset, packet, parent)
  local length = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sequence_1.size
  local range = buffer(offset, length)
  local value = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sequence_1.parse(range)
  local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sequence_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.sequence_1, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Id: Constant Session Id

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.session_id = {}

-- Size: Session Id
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.session_id.size = 4

-- Parse: Session Id
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.session_id.parse = TvbRange.le_uint

-- Display: Session Id
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.session_id.display = function(value)
  return "Session Id: "..value
end

-- Dissect: Session Id
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.session_id.dissect = function(buffer, offset, packet, parent)
  local length = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.session_id.size
  local range = buffer(offset, length)
  local value = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.session_id.parse(range)
  local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.session_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settlement Date: Settlement Date Associated With The Order

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.settlement_date = {}

-- Size: Settlement Date
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.settlement_date.size = 4

-- Parse: Settlement Date
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.settlement_date.parse = TvbRange.le_uint

-- Display: Settlement Date
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.settlement_date.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Settlement Date: No Value"
  end

  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Settlement Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Settlement Date
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.settlement_date.dissect = function(buffer, offset, packet, parent)
  local length = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.settlement_date.size
  local range = buffer(offset, length)
  local value = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.settlement_date.parse(range)
  local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.settlement_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.settlement_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settlement Terms: Settlement Terms Associated With The Order

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.settlement_terms = {}

-- Size: Settlement Terms
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.settlement_terms.size = 1

-- Parse: Settlement Terms
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.settlement_terms.parse = TvbRange.string

-- Display: Settlement Terms
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.settlement_terms.display = function(value)
  if value == "C" then
    return "Settlement Terms: Cash (C)"
  end
  if value == "N" then
    return "Settlement Terms: Nn (N)"
  end
  if value == "M" then
    return "Settlement Terms: Ms (M)"
  end
  if value == "T" then
    return "Settlement Terms: Ct (T)"
  end
  if value == "D" then
    return "Settlement Terms: Valid Settlement Date (D)"
  end
  if value == " " then
    return "Settlement Terms: No Settlement Terms (<whitespace>)"
  end

  return "Settlement Terms: Unknown("..value..")"
end

-- Dissect: Settlement Terms
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.settlement_terms.dissect = function(buffer, offset, packet, parent)
  local length = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.settlement_terms.size
  local range = buffer(offset, length)
  local value = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.settlement_terms.parse(range)
  local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.settlement_terms.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.settlement_terms, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Source Id: Source Id of the Business message

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.source_id = {}

-- Size: Source Id
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.source_id.size = 1

-- Parse: Source Id
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.source_id.parse = TvbRange.string

-- Display: Source Id
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.source_id.labels = {
  ["0"] = "Source Id: Non Source Related (0)",
  ["Q"] = "Source Id: TSX (Q)",
  ["V"] = "Source Id: TSX Venture (V)",
  ["A"] = "Source Id: Alpha (A)",
}

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.source_id.display = function(value)
  return tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.source_id.labels[value] or "Source Id: Unknown("..value..")"
end

-- Dissect: Source Id
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.source_id.dissect = function(buffer, offset, packet, parent)
  local length = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.source_id.size
  local range = buffer(offset, length)
  local value = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.source_id.parse(range)
  local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.source_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.source_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Start Of Frame

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.start_of_frame = {}

-- Size: Start Of Frame
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.start_of_frame.size = 1

-- Parse: Start Of Frame
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.start_of_frame.parse = TvbRange.uint

-- Display: Start Of Frame
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.start_of_frame.display = function(value)
  if value == 2 then
    return "Start Of Frame: New Frame (2)"
  end

  return "Start Of Frame: Unknown("..value..")"
end

-- Dissect: Start Of Frame
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.start_of_frame.dissect = function(buffer, offset, packet, parent)
  local length = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.start_of_frame.size
  local range = buffer(offset, length)
  local value = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.start_of_frame.parse(range)
  local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.start_of_frame.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.start_of_frame, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Stock Group: An Identifier Of The Stock Group

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.stock_group = {}

-- Size: Stock Group
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.stock_group.size = 1

-- Parse: Stock Group
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.stock_group.parse = TvbRange.uint

-- Display: Stock Group
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.stock_group.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Stock Group: No Value"
  end

  return "Stock Group: "..value
end

-- Dissect: Stock Group
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.stock_group.dissect = function(buffer, offset, packet, parent)
  local length = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.stock_group.size
  local range = buffer(offset, length)
  local value = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.stock_group.parse(range)
  local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.stock_group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.stock_group, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Stock State: The State Of The Stock

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.stock_state = {}

-- Size: Stock State
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.stock_state.size = 2

-- Display: Stock State
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.stock_state.labels = {
  ["AS"] = "Stock State: Authorized Halted (AS)",
  ["IS"] = "Stock State: Inhibited Halted (IS)",
  ["A"] = "Stock State: Authorized (A)",
  ["I"] = "Stock State: Inhibited (I)",
}

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.stock_state.display = function(value)
  return tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.stock_state.labels[value] or "Stock State: Unknown("..value..")"
end

-- Dissect: Stock State
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.stock_state.dissect = function(buffer, offset, packet, parent)
  local length = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.stock_state.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.stock_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.stock_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Stream Id: Stream Id per Source Id of the Business message

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.stream_id = {}

-- Size: Stream Id
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.stream_id.size = 2

-- Parse: Stream Id
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.stream_id.parse = TvbRange.le_uint

-- Display: Stream Id
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.stream_id.display = function(value)
  return "Stream Id: "..value
end

-- Dissect: Stream Id
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.stream_id.dissect = function(buffer, offset, packet, parent)
  local length = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.stream_id.size
  local range = buffer(offset, length)
  local value = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.stream_id.parse(range)
  local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.stream_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.stream_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol: A Unique Alphanumeric Identifier For A Security

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.symbol = {}

-- Size: Symbol
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.symbol.size = 12

-- Display: Symbol
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.symbol.display = function(value)
  return "Symbol: "..value
end

-- Dissect: Symbol
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.symbol.dissect = function(buffer, offset, packet, parent)
  local length = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Test Symbol: Indicates The Symbol Is A Test Symbol

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.test_symbol = {}

-- Size: Test Symbol
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.test_symbol.size = 1

-- Parse: Test Symbol
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.test_symbol.parse = TvbRange.string

-- Display: Test Symbol
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.test_symbol.labels = {
  ["Y"] = "Test Symbol: Yes (Y)",
  ["N"] = "Test Symbol: No (N)",
}

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.test_symbol.display = function(value)
  return tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.test_symbol.labels[value] or "Test Symbol: Unknown("..value..")"
end

-- Dissect: Test Symbol
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.test_symbol.dissect = function(buffer, offset, packet, parent)
  local length = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.test_symbol.size
  local range = buffer(offset, length)
  local value = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.test_symbol.parse(range)
  local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.test_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.test_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Number: Unique Identifier Assigned To Each Trade On A Per Stock Basis

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_number = {}

-- Size: Trade Number
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_number.size = 4

-- Parse: Trade Number
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_number.parse = TvbRange.le_uint

-- Display: Trade Number
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_number.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Trade Number: No Value"
  end

  return "Trade Number: "..value
end

-- Dissect: Trade Number
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_number.dissect = function(buffer, offset, packet, parent)
  local length = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_number.size
  local range = buffer(offset, length)
  local value = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_number.parse(range)
  local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.trade_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Time Stamp: The Time At Which The Trade Occurred Manually Set When A Trade Is Added

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_time_stamp = {}

-- Size: Trade Time Stamp
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_time_stamp.size = 4

-- Parse: Trade Time Stamp
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_time_stamp.parse = TvbRange.le_uint

-- Display: Trade Time Stamp
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_time_stamp.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Trade Time Stamp: No Value"
  end

  local hour = math.floor(value / 10000)
  local minute = math.floor(value / 100) % 100
  local second = value % 100

  return string.format("Trade Time Stamp: %02d:%02d:%02d", hour, minute, second).." America/Toronto"
end

-- Dissect: Trade Time Stamp
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_time_stamp.dissect = function(buffer, offset, packet, parent)
  local length = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_time_stamp.size
  local range = buffer(offset, length)
  local value = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_time_stamp.parse(range)
  local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_time_stamp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.trade_time_stamp, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading System Time Stamp: The Time At Which The Event Being Reported Occurred In The Trading
-- Engine

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trading_system_time_stamp = {}

-- Size: Trading System Time Stamp
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trading_system_time_stamp.size = 8

-- Parse: Trading System Time Stamp
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trading_system_time_stamp.parse = TvbRange.le_uint64

-- Dissect: Trading System Time Stamp
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trading_system_time_stamp.dissect = function(buffer, offset, packet, parent)
  local length = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trading_system_time_stamp.size
  local range = buffer(offset, length)
  local value = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trading_system_time_stamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.trading_system_time_stamp
  if tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.timestamp_format == 3 then field = omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.trading_system_time_stamp_utc end

  if value == UInt64(0x00000000, 0x00000000) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Trading System Time Stamp: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Volume: The Quantity Of Shares For An Order Or Fill

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.volume = {}

-- Size: Volume
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.volume.size = 4

-- Parse: Volume
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.volume.parse = TvbRange.le_uint

-- Display: Volume
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.volume.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Volume: No Value"
  end

  return "Volume: "..value
end

-- Dissect: Volume
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.volume.dissect = function(buffer, offset, packet, parent)
  local length = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.volume.size
  local range = buffer(offset, length)
  local value = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.volume.parse(range)
  local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.volume, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Tmx TsxAlpha QuantumFeedLevel2 Xmt 2.2
-----------------------------------------------------------------------

-- ***********************************************************************
-- Trade Correction Terms Message

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_correction_terms_message = {}

-- Size: Trade Correction Terms Message
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_correction_terms_message.size =
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.symbol.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_number.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.price.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.volume.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.buy_broker_number.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sell_broker_number.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.initiated_by.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.orig_trade_number.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_time_stamp.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.settlement_terms.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.settlement_date.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.cross_type.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trading_system_time_stamp.size

-- Display: Trade Correction Terms Message
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_correction_terms_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Correction Terms Message
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_correction_terms_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol: 12 Byte Ascii String
  index, symbol = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.symbol.dissect(buffer, index, packet, parent)

  -- Trade Number: 4 Byte Unsigned Fixed Width Integer Nullable
  index, trade_number = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_number.dissect(buffer, index, packet, parent)

  -- Price: 8 Byte Unsigned Fixed Width Integer Nullable
  index, price = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.price.dissect(buffer, index, packet, parent)

  -- Volume: 4 Byte Unsigned Fixed Width Integer Nullable
  index, volume = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.volume.dissect(buffer, index, packet, parent)

  -- Buy Broker Number: 2 Byte Unsigned Fixed Width Integer Nullable
  index, buy_broker_number = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.buy_broker_number.dissect(buffer, index, packet, parent)

  -- Sell Broker Number: 2 Byte Unsigned Fixed Width Integer Nullable
  index, sell_broker_number = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sell_broker_number.dissect(buffer, index, packet, parent)

  -- Initiated By: 1 Byte Ascii String Enum with 3 values
  index, initiated_by = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.initiated_by.dissect(buffer, index, packet, parent)

  -- Orig Trade Number: 4 Byte Unsigned Fixed Width Integer Nullable
  index, orig_trade_number = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.orig_trade_number.dissect(buffer, index, packet, parent)

  -- Trade Time Stamp: 4 Byte Unsigned Fixed Width Integer Nullable
  index, trade_time_stamp = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_time_stamp.dissect(buffer, index, packet, parent)

  -- Settlement Terms: 1 Byte Ascii String Enum with 6 values
  index, settlement_terms = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.settlement_terms.dissect(buffer, index, packet, parent)

  -- Settlement Date: 4 Byte Unsigned Fixed Width Integer Nullable
  index, settlement_date = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.settlement_date.dissect(buffer, index, packet, parent)

  -- Cross Type: 1 Byte Ascii String Enum with 7 values
  index, cross_type = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.cross_type.dissect(buffer, index, packet, parent)

  -- Trading System Time Stamp: 8 Byte Unsigned Fixed Width Integer Nullable
  index, trading_system_time_stamp = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trading_system_time_stamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Correction Terms Message
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_correction_terms_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.trade_correction_terms_message, buffer(offset, 0))
    local index = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_correction_terms_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_correction_terms_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_correction_terms_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Correction Message

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_correction_message = {}

-- Size: Trade Correction Message
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_correction_message.size =
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.symbol.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_number.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.price.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.volume.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.buy_broker_number.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sell_broker_number.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.initiated_by.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.orig_trade_number.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.bypass.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_time_stamp.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.cross_type.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.is_dark.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trading_system_time_stamp.size

-- Display: Trade Correction Message
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_correction_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Correction Message
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_correction_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol: 12 Byte Ascii String
  index, symbol = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.symbol.dissect(buffer, index, packet, parent)

  -- Trade Number: 4 Byte Unsigned Fixed Width Integer Nullable
  index, trade_number = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_number.dissect(buffer, index, packet, parent)

  -- Price: 8 Byte Unsigned Fixed Width Integer Nullable
  index, price = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.price.dissect(buffer, index, packet, parent)

  -- Volume: 4 Byte Unsigned Fixed Width Integer Nullable
  index, volume = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.volume.dissect(buffer, index, packet, parent)

  -- Buy Broker Number: 2 Byte Unsigned Fixed Width Integer Nullable
  index, buy_broker_number = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.buy_broker_number.dissect(buffer, index, packet, parent)

  -- Sell Broker Number: 2 Byte Unsigned Fixed Width Integer Nullable
  index, sell_broker_number = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sell_broker_number.dissect(buffer, index, packet, parent)

  -- Initiated By: 1 Byte Ascii String Enum with 3 values
  index, initiated_by = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.initiated_by.dissect(buffer, index, packet, parent)

  -- Orig Trade Number: 4 Byte Unsigned Fixed Width Integer Nullable
  index, orig_trade_number = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.orig_trade_number.dissect(buffer, index, packet, parent)

  -- Bypass: 1 Byte Ascii String Enum with 2 values
  index, bypass = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.bypass.dissect(buffer, index, packet, parent)

  -- Trade Time Stamp: 4 Byte Unsigned Fixed Width Integer Nullable
  index, trade_time_stamp = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_time_stamp.dissect(buffer, index, packet, parent)

  -- Cross Type: 1 Byte Ascii String Enum with 7 values
  index, cross_type = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.cross_type.dissect(buffer, index, packet, parent)

  -- Is Dark: 1 Byte Ascii String
  index, is_dark = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.is_dark.dissect(buffer, index, packet, parent)

  -- Trading System Time Stamp: 8 Byte Unsigned Fixed Width Integer Nullable
  index, trading_system_time_stamp = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trading_system_time_stamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Correction Message
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_correction_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.trade_correction_message, buffer(offset, 0))
    local index = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_correction_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_correction_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_correction_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Cancelled Terms Message

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_cancelled_terms_message = {}

-- Size: Trade Cancelled Terms Message
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_cancelled_terms_message.size =
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.symbol.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_number.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trading_system_time_stamp.size

-- Display: Trade Cancelled Terms Message
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_cancelled_terms_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Cancelled Terms Message
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_cancelled_terms_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol: 12 Byte Ascii String
  index, symbol = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.symbol.dissect(buffer, index, packet, parent)

  -- Trade Number: 4 Byte Unsigned Fixed Width Integer Nullable
  index, trade_number = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_number.dissect(buffer, index, packet, parent)

  -- Trading System Time Stamp: 8 Byte Unsigned Fixed Width Integer Nullable
  index, trading_system_time_stamp = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trading_system_time_stamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Cancelled Terms Message
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_cancelled_terms_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.trade_cancelled_terms_message, buffer(offset, 0))
    local index = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_cancelled_terms_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_cancelled_terms_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_cancelled_terms_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Cancelled Message

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_cancelled_message = {}

-- Size: Trade Cancelled Message
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_cancelled_message.size =
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.symbol.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_number.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trading_system_time_stamp.size

-- Display: Trade Cancelled Message
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_cancelled_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Cancelled Message
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_cancelled_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol: 12 Byte Ascii String
  index, symbol = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.symbol.dissect(buffer, index, packet, parent)

  -- Trade Number: 4 Byte Unsigned Fixed Width Integer Nullable
  index, trade_number = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_number.dissect(buffer, index, packet, parent)

  -- Trading System Time Stamp: 8 Byte Unsigned Fixed Width Integer Nullable
  index, trading_system_time_stamp = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trading_system_time_stamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Cancelled Message
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_cancelled_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.trade_cancelled_message, buffer(offset, 0))
    local index = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_cancelled_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_cancelled_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_cancelled_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Report Terms Message

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_report_terms_message = {}

-- Size: Trade Report Terms Message
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_report_terms_message.size =
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.symbol.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_number.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.price.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.volume.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.buy_broker_number.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.buy_order_id.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.buy_display_volume.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sell_broker_number.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sell_order_id.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sell_display_volume.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_time_stamp.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.settlement_terms.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.settlement_date.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.cross_type.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trading_system_time_stamp.size

-- Display: Trade Report Terms Message
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_report_terms_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Report Terms Message
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_report_terms_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol: 12 Byte Ascii String
  index, symbol = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.symbol.dissect(buffer, index, packet, parent)

  -- Trade Number: 4 Byte Unsigned Fixed Width Integer Nullable
  index, trade_number = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_number.dissect(buffer, index, packet, parent)

  -- Price: 8 Byte Unsigned Fixed Width Integer Nullable
  index, price = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.price.dissect(buffer, index, packet, parent)

  -- Volume: 4 Byte Unsigned Fixed Width Integer Nullable
  index, volume = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.volume.dissect(buffer, index, packet, parent)

  -- Buy Broker Number: 2 Byte Unsigned Fixed Width Integer Nullable
  index, buy_broker_number = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.buy_broker_number.dissect(buffer, index, packet, parent)

  -- Buy Order Id: 8 Byte Unsigned Fixed Width Integer Nullable
  index, buy_order_id = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.buy_order_id.dissect(buffer, index, packet, parent)

  -- Buy Display Volume: 4 Byte Unsigned Fixed Width Integer Nullable
  index, buy_display_volume = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.buy_display_volume.dissect(buffer, index, packet, parent)

  -- Sell Broker Number: 2 Byte Unsigned Fixed Width Integer Nullable
  index, sell_broker_number = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sell_broker_number.dissect(buffer, index, packet, parent)

  -- Sell Order Id: 8 Byte Unsigned Fixed Width Integer Nullable
  index, sell_order_id = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sell_order_id.dissect(buffer, index, packet, parent)

  -- Sell Display Volume: 4 Byte Unsigned Fixed Width Integer Nullable
  index, sell_display_volume = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sell_display_volume.dissect(buffer, index, packet, parent)

  -- Trade Time Stamp: 4 Byte Unsigned Fixed Width Integer Nullable
  index, trade_time_stamp = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_time_stamp.dissect(buffer, index, packet, parent)

  -- Settlement Terms: 1 Byte Ascii String Enum with 6 values
  index, settlement_terms = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.settlement_terms.dissect(buffer, index, packet, parent)

  -- Settlement Date: 4 Byte Unsigned Fixed Width Integer Nullable
  index, settlement_date = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.settlement_date.dissect(buffer, index, packet, parent)

  -- Cross Type: 1 Byte Ascii String Enum with 7 values
  index, cross_type = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.cross_type.dissect(buffer, index, packet, parent)

  -- Trading System Time Stamp: 8 Byte Unsigned Fixed Width Integer Nullable
  index, trading_system_time_stamp = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trading_system_time_stamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Report Terms Message
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_report_terms_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.trade_report_terms_message, buffer(offset, 0))
    local index = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_report_terms_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_report_terms_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_report_terms_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Report Message

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_report_message = {}

-- Size: Trade Report Message
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_report_message.size =
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.symbol.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_number.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.price.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.volume.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.buy_broker_number.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.buy_order_id.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.buy_display_volume.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sell_broker_number.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sell_order_id.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sell_display_volume.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.bypass.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_time_stamp.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.cross_type.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.is_dark.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trading_system_time_stamp.size

-- Display: Trade Report Message
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Report Message
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol: 12 Byte Ascii String
  index, symbol = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.symbol.dissect(buffer, index, packet, parent)

  -- Trade Number: 4 Byte Unsigned Fixed Width Integer Nullable
  index, trade_number = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_number.dissect(buffer, index, packet, parent)

  -- Price: 8 Byte Unsigned Fixed Width Integer Nullable
  index, price = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.price.dissect(buffer, index, packet, parent)

  -- Volume: 4 Byte Unsigned Fixed Width Integer Nullable
  index, volume = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.volume.dissect(buffer, index, packet, parent)

  -- Buy Broker Number: 2 Byte Unsigned Fixed Width Integer Nullable
  index, buy_broker_number = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.buy_broker_number.dissect(buffer, index, packet, parent)

  -- Buy Order Id: 8 Byte Unsigned Fixed Width Integer Nullable
  index, buy_order_id = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.buy_order_id.dissect(buffer, index, packet, parent)

  -- Buy Display Volume: 4 Byte Unsigned Fixed Width Integer Nullable
  index, buy_display_volume = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.buy_display_volume.dissect(buffer, index, packet, parent)

  -- Sell Broker Number: 2 Byte Unsigned Fixed Width Integer Nullable
  index, sell_broker_number = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sell_broker_number.dissect(buffer, index, packet, parent)

  -- Sell Order Id: 8 Byte Unsigned Fixed Width Integer Nullable
  index, sell_order_id = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sell_order_id.dissect(buffer, index, packet, parent)

  -- Sell Display Volume: 4 Byte Unsigned Fixed Width Integer Nullable
  index, sell_display_volume = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sell_display_volume.dissect(buffer, index, packet, parent)

  -- Bypass: 1 Byte Ascii String Enum with 2 values
  index, bypass = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.bypass.dissect(buffer, index, packet, parent)

  -- Trade Time Stamp: 4 Byte Unsigned Fixed Width Integer Nullable
  index, trade_time_stamp = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_time_stamp.dissect(buffer, index, packet, parent)

  -- Cross Type: 1 Byte Ascii String Enum with 7 values
  index, cross_type = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.cross_type.dissect(buffer, index, packet, parent)

  -- Is Dark: 1 Byte Ascii String
  index, is_dark = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.is_dark.dissect(buffer, index, packet, parent)

  -- Trading System Time Stamp: 8 Byte Unsigned Fixed Width Integer Nullable
  index, trading_system_time_stamp = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trading_system_time_stamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Report Message
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.trade_report_message, buffer(offset, 0))
    local index = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_report_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Stock Status Message

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.stock_status_message = {}

-- Size: Stock Status Message
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.stock_status_message.size =
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.symbol.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.comment.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.stock_state.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trading_system_time_stamp.size

-- Display: Stock Status Message
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.stock_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stock Status Message
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.stock_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol: 12 Byte Ascii String
  index, symbol = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.symbol.dissect(buffer, index, packet, parent)

  -- Comment: 40 Byte Ascii String
  index, comment = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.comment.dissect(buffer, index, packet, parent)

  -- Stock State: 2 Byte Ascii String Enum with 4 values
  index, stock_state = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.stock_state.dissect(buffer, index, packet, parent)

  -- Trading System Time Stamp: 8 Byte Unsigned Fixed Width Integer Nullable
  index, trading_system_time_stamp = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trading_system_time_stamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Stock Status Message
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.stock_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.stock_status_message, buffer(offset, 0))
    local index = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.stock_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.stock_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.stock_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Price Time Assigned Message

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_price_time_assigned_message = {}

-- Size: Order Price Time Assigned Message
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_price_time_assigned_message.size =
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.symbol.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.broker_number.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_side.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_id.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.price.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.volume.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.priority_time_stamp.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trading_system_time_stamp.size

-- Display: Order Price Time Assigned Message
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_price_time_assigned_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Price Time Assigned Message
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_price_time_assigned_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol: 12 Byte Ascii String
  index, symbol = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.symbol.dissect(buffer, index, packet, parent)

  -- Broker Number: 2 Byte Unsigned Fixed Width Integer Nullable
  index, broker_number = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.broker_number.dissect(buffer, index, packet, parent)

  -- Order Side: 1 Byte Ascii String Enum with 2 values
  index, order_side = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_side.dissect(buffer, index, packet, parent)

  -- Order Id: 8 Byte Unsigned Fixed Width Integer Nullable
  index, order_id = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_id.dissect(buffer, index, packet, parent)

  -- Price: 8 Byte Unsigned Fixed Width Integer Nullable
  index, price = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.price.dissect(buffer, index, packet, parent)

  -- Volume: 4 Byte Unsigned Fixed Width Integer Nullable
  index, volume = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.volume.dissect(buffer, index, packet, parent)

  -- Priority Time Stamp: 8 Byte Unsigned Fixed Width Integer Nullable
  index, priority_time_stamp = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.priority_time_stamp.dissect(buffer, index, packet, parent)

  -- Trading System Time Stamp: 8 Byte Unsigned Fixed Width Integer Nullable
  index, trading_system_time_stamp = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trading_system_time_stamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Price Time Assigned Message
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_price_time_assigned_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.order_price_time_assigned_message, buffer(offset, 0))
    local index = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_price_time_assigned_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_price_time_assigned_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_price_time_assigned_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Cancelled Message

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_cancelled_message = {}

-- Size: Order Cancelled Message
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_cancelled_message.size =
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.symbol.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.broker_number.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_side.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_id.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trading_system_time_stamp.size

-- Display: Order Cancelled Message
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_cancelled_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Cancelled Message
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_cancelled_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol: 12 Byte Ascii String
  index, symbol = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.symbol.dissect(buffer, index, packet, parent)

  -- Broker Number: 2 Byte Unsigned Fixed Width Integer Nullable
  index, broker_number = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.broker_number.dissect(buffer, index, packet, parent)

  -- Order Side: 1 Byte Ascii String Enum with 2 values
  index, order_side = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_side.dissect(buffer, index, packet, parent)

  -- Order Id: 8 Byte Unsigned Fixed Width Integer Nullable
  index, order_id = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_id.dissect(buffer, index, packet, parent)

  -- Trading System Time Stamp: 8 Byte Unsigned Fixed Width Integer Nullable
  index, trading_system_time_stamp = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trading_system_time_stamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Cancelled Message
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_cancelled_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.order_cancelled_message, buffer(offset, 0))
    local index = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_cancelled_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_cancelled_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_cancelled_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Booked Message

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_booked_message = {}

-- Size: Order Booked Message
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_booked_message.size =
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.symbol.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.broker_number.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_side.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_id.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.price.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.volume.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.priority_time_stamp.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trading_system_time_stamp.size

-- Display: Order Booked Message
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_booked_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Booked Message
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_booked_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol: 12 Byte Ascii String
  index, symbol = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.symbol.dissect(buffer, index, packet, parent)

  -- Broker Number: 2 Byte Unsigned Fixed Width Integer Nullable
  index, broker_number = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.broker_number.dissect(buffer, index, packet, parent)

  -- Order Side: 1 Byte Ascii String Enum with 2 values
  index, order_side = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_side.dissect(buffer, index, packet, parent)

  -- Order Id: 8 Byte Unsigned Fixed Width Integer Nullable
  index, order_id = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_id.dissect(buffer, index, packet, parent)

  -- Price: 8 Byte Unsigned Fixed Width Integer Nullable
  index, price = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.price.dissect(buffer, index, packet, parent)

  -- Volume: 4 Byte Unsigned Fixed Width Integer Nullable
  index, volume = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.volume.dissect(buffer, index, packet, parent)

  -- Priority Time Stamp: 8 Byte Unsigned Fixed Width Integer Nullable
  index, priority_time_stamp = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.priority_time_stamp.dissect(buffer, index, packet, parent)

  -- Trading System Time Stamp: 8 Byte Unsigned Fixed Width Integer Nullable
  index, trading_system_time_stamp = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trading_system_time_stamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Booked Message
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_booked_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.order_booked_message, buffer(offset, 0))
    local index = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_booked_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_booked_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_booked_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market State Update Message

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.market_state_update_message = {}

-- Size: Market State Update Message
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.market_state_update_message.size =
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.market_state.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.stock_group.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trading_system_time_stamp.size

-- Display: Market State Update Message
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.market_state_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market State Update Message
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.market_state_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Market State: 1 Byte Ascii String Enum with 11 values
  index, market_state = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.market_state.dissect(buffer, index, packet, parent)

  -- Stock Group: 1 Byte Unsigned Fixed Width Integer Nullable
  index, stock_group = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.stock_group.dissect(buffer, index, packet, parent)

  -- Trading System Time Stamp: 8 Byte Unsigned Fixed Width Integer Nullable
  index, trading_system_time_stamp = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trading_system_time_stamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market State Update Message
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.market_state_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.market_state_update_message, buffer(offset, 0))
    local index = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.market_state_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.market_state_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.market_state_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Book Message

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_book_message = {}

-- Size: Order Book Message
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_book_message.size =
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.symbol.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.broker_number.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_side.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_id.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.price.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.volume.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.priority_time_stamp.size

-- Display: Order Book Message
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_book_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Book Message
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_book_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol: 12 Byte Ascii String
  index, symbol = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.symbol.dissect(buffer, index, packet, parent)

  -- Broker Number: 2 Byte Unsigned Fixed Width Integer Nullable
  index, broker_number = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.broker_number.dissect(buffer, index, packet, parent)

  -- Order Side: 1 Byte Ascii String Enum with 2 values
  index, order_side = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_side.dissect(buffer, index, packet, parent)

  -- Order Id: 8 Byte Unsigned Fixed Width Integer Nullable
  index, order_id = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_id.dissect(buffer, index, packet, parent)

  -- Price: 8 Byte Unsigned Fixed Width Integer Nullable
  index, price = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.price.dissect(buffer, index, packet, parent)

  -- Volume: 4 Byte Unsigned Fixed Width Integer Nullable
  index, volume = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.volume.dissect(buffer, index, packet, parent)

  -- Priority Time Stamp: 8 Byte Unsigned Fixed Width Integer Nullable
  index, priority_time_stamp = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.priority_time_stamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Book Message
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_book_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.order_book_message, buffer(offset, 0))
    local index = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_book_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_book_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_book_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Symbol Status Message

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.symbol_status_message = {}

-- Size: Symbol Status Message
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.symbol_status_message.size =
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.symbol.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.stock_group.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.listing_market.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.product_type.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.cusip.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.board_lot.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.currency.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.face_value.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.last_sale.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.min_po_qty.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.stock_state.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.test_symbol.size

-- Display: Symbol Status Message
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.symbol_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Status Message
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.symbol_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol: 12 Byte Ascii String
  index, symbol = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.symbol.dissect(buffer, index, packet, parent)

  -- Stock Group: 1 Byte Unsigned Fixed Width Integer Nullable
  index, stock_group = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.stock_group.dissect(buffer, index, packet, parent)

  -- Listing Market: 1 Byte Ascii String Enum with 2 values
  index, listing_market = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.listing_market.dissect(buffer, index, packet, parent)

  -- Product Type: 1 Byte Ascii String Enum with 4 values
  index, product_type = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.product_type.dissect(buffer, index, packet, parent)

  -- Cusip: 12 Byte Ascii String
  index, cusip = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.cusip.dissect(buffer, index, packet, parent)

  -- Board Lot: 2 Byte Unsigned Fixed Width Integer Nullable
  index, board_lot = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.board_lot.dissect(buffer, index, packet, parent)

  -- Currency: 1 Byte Ascii String Enum with 2 values
  index, currency = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.currency.dissect(buffer, index, packet, parent)

  -- Face Value: 8 Byte Unsigned Fixed Width Integer Nullable
  index, face_value = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.face_value.dissect(buffer, index, packet, parent)

  -- Last Sale: 8 Byte Unsigned Fixed Width Integer Nullable
  index, last_sale = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.last_sale.dissect(buffer, index, packet, parent)

  -- Min Po Qty: 4 Byte Unsigned Fixed Width Integer Nullable
  index, min_po_qty = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.min_po_qty.dissect(buffer, index, packet, parent)

  -- Stock State: 2 Byte Ascii String Enum with 4 values
  index, stock_state = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.stock_state.dissect(buffer, index, packet, parent)

  -- Test Symbol: 1 Byte Ascii String Enum with 2 values
  index, test_symbol = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.test_symbol.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Symbol Status Message
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.symbol_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.symbol_status_message, buffer(offset, 0))
    local index = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.symbol_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.symbol_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.symbol_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Business Message: Branch

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.business_message = {}

-- Dispatch: Business Message
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.business_message.dispatch = {
  ["J"] = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.symbol_status_message.dissect,
  ["G"] = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_book_message.dissect,
  ["E"] = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.market_state_update_message.dissect,
  ["P"] = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_booked_message.dissect,
  ["Q"] = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_cancelled_message.dissect,
  ["R"] = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.order_price_time_assigned_message.dissect,
  ["I"] = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.stock_status_message.dissect,
  ["S"] = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_report_message.dissect,
  ["p"] = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_report_terms_message.dissect,
  ["T"] = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_cancelled_message.dissect,
  ["q"] = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_cancelled_terms_message.dissect,
  ["U"] = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_correction_message.dissect,
  ["r"] = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.trade_correction_terms_message.dissect,
}

-- Dissect: Business Message
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.business_message.dissect = function(buffer, offset, packet, parent, msg_type)
  local dissect = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.business_message.dispatch[msg_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Business Header: Xmt Business Header

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.business_header = {}

-- Size: Business Header
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.business_header.size =
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.msg_version.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.source_id.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.stream_id.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sequence_0.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sequence_1.size

-- Display: Business Header
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.business_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Business Header
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.business_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Msg Version: B
  index, msg_version = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.msg_version.dissect(buffer, index, packet, parent)

  -- Source Id: A
  index, source_id = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.source_id.dissect(buffer, index, packet, parent)

  -- Stream Id: B
  index, stream_id = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.stream_id.dissect(buffer, index, packet, parent)

  -- Sequence 0: B
  index, sequence_0 = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sequence_0.dissect(buffer, index, packet, parent)

  -- Sequence 1: B
  index, sequence_1 = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sequence_1.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Business Header
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.business_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.business_header, buffer(offset, 0))
    local index = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.business_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.business_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.business_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Body Message: Xmt Body Header

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.body_message = {}

-- Display: Body Message
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.body_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Body Message
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.body_message.fields = function(buffer, offset, packet, parent, size_of_body_message)
  local index = offset

  -- Business Header: Struct of 5 fields
  index, business_header = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.business_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Msg Type
  local msg_type = buffer(offset - 1, 1):string()

  -- Business Message: Runtime Type with 13 branches
  index = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.business_message.dissect(buffer, index, packet, parent, msg_type)

  return index
end

-- Dissect: Body Message
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.body_message.dissect = function(buffer, offset, packet, parent, size_of_body_message)
  local index = offset + size_of_body_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.body_message, buffer(offset, 0))
    local decoded, failure = pcall(tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.body_message.fields, bounded, offset, packet, parent, size_of_body_message)
    if not decoded then
      undecoded(failure, parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.experts.undecoded, "Body Message does not decode within its "..size_of_body_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Body Message reads "..(failure - offset).." of its "..size_of_body_message.." bytes")
    end
    tree.set_len(parent, size_of_body_message)
    local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.body_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.body_message.fields, bounded, offset, packet, parent, size_of_body_message)
    if not decoded then
      undecoded(failure, parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.experts.undecoded, "Body Message does not decode within its "..size_of_body_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Body Message reads "..(failure - offset).." of its "..size_of_body_message.." bytes")
    end

    return index
  end
end

-- ***********************************************************************
-- Body Header: Xmt Body Header

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.body_header = {}

-- Size: Body Header
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.body_header.size =
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.msg_length.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.msg_type.size

-- Display: Body Header
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.body_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Body Header
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.body_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Msg Length: B
  index, msg_length = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.msg_length.dissect(buffer, index, packet, parent)

  -- Msg Type: B
  index, msg_type = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.msg_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Body Header
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.body_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.body_header, buffer(offset, 0))
    local index = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.body_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.body_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.body_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Body: Xmt Body

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.body = {}

-- Display: Body
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.body.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Body
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.body.fields = function(buffer, offset, packet, parent, size_of_body, body_index)
  local index = offset

  -- Implicit Body Index
  if body_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.body_index, body_index)
    tree.set_generated(iteration)
  end

  -- Body Header: Struct of 2 fields
  index, body_header = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.body_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Msg Length
  local msg_length = buffer(index - 3, 2):le_uint()

  -- Runtime Size Of: Body Message
  local size_of_body_message = msg_length - 3

  -- Body Message: Struct of 2 fields
  index, body_message = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.body_message.dissect(buffer, index, packet, parent, size_of_body_message)

  return index
end

-- Dissect: Body
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.body.dissect = function(buffer, offset, packet, parent, size_of_body, body_index)
  local index = offset + size_of_body

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.body, buffer(offset, 0))
    local decoded, failure = pcall(tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.body.fields, bounded, offset, packet, parent, size_of_body, body_index)
    if not decoded then
      undecoded(failure, parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.experts.undecoded, "Body does not decode within its "..size_of_body.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Body reads "..(failure - offset).." of its "..size_of_body.." bytes")
    end
    tree.set_len(parent, size_of_body)
    local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.body.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.body.fields, bounded, offset, packet, parent, size_of_body, body_index)
    if not decoded then
      undecoded(failure, parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.experts.undecoded, "Body does not decode within its "..size_of_body.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Body reads "..(failure - offset).." of its "..size_of_body.." bytes")
    end

    return index
  end
end

-- ***********************************************************************
-- Business Bodies

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.business_bodies = {}

-- Calculate size of: Business Bodies
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.business_bodies.size = function(buffer, offset)
  local index = 0

  -- Parse runtime size of: Body
  index = index + buffer(offset + index - 0, 2):le_uint()

  return index
end

-- Display: Business Bodies
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.business_bodies.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Business Bodies
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.business_bodies.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Num Body
  local num_body = buffer(offset - 1, 1):uint()

  -- Repeating: Body
  for body_index = 1, num_body do

    -- Dependency element: Msg Length
    local msg_length = buffer(index, 2):le_uint()

    -- Runtime Size Of: Body
    index, body = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.body.dissect(buffer, index, packet, parent, msg_length, body_index)
  end

  return index
end

-- Dissect: Business Bodies
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.business_bodies.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.business_bodies, buffer(offset, 0))
    local index = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.business_bodies.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.business_bodies.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.business_bodies.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Admin Body

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.admin_body = {}

-- Size: Admin Body
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.admin_body.size =
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.source_id.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.stream_id.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sequence_0.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sequence_1.size

-- Display: Admin Body
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.admin_body.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Admin Body
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.admin_body.fields = function(buffer, offset, packet, parent, admin_body_index)
  local index = offset

  -- Implicit Admin Body Index
  if admin_body_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.admin_body_index, admin_body_index)
    tree.set_generated(iteration)
  end

  -- Source Id: A
  index, source_id = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.source_id.dissect(buffer, index, packet, parent)

  -- Stream Id: B
  index, stream_id = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.stream_id.dissect(buffer, index, packet, parent)

  -- Sequence 0: B
  index, sequence_0 = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sequence_0.dissect(buffer, index, packet, parent)

  -- Sequence 1: B
  index, sequence_1 = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.sequence_1.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Admin Body
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.admin_body.dissect = function(buffer, offset, packet, parent, admin_body_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.admin_body, buffer(offset, 0))
    local index = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.admin_body.fields(buffer, offset, packet, parent, admin_body_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.admin_body.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.admin_body.fields(buffer, offset, packet, parent, admin_body_index)
  end
end

-- ***********************************************************************
-- Heartbeat Body

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.heartbeat_body = {}

-- Read runtime size of: Heartbeat Body
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.heartbeat_body.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Msg Length
  local msg_length = buffer(offset, 2):le_uint()

  return msg_length
end

-- Display: Heartbeat Body
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.heartbeat_body.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Heartbeat Body
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.heartbeat_body.fields = function(buffer, offset, packet, parent, size_of_heartbeat_body)
  local index = offset

  -- Body Header: Struct of 2 fields
  index, body_header = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.body_header.dissect(buffer, index, packet, parent)

  -- Admin Id: B
  index, admin_id = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.admin_id.dissect(buffer, index, packet, parent)

  -- Hb Interval: B
  index, hb_interval = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.hb_interval.dissect(buffer, index, packet, parent)

  -- Dependency element: Num Body
  local num_body = buffer(offset - 1, 1):uint()

  -- Repeating: Admin Body
  for admin_body_index = 1, num_body do
    index, admin_body = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.admin_body.dissect(buffer, index, packet, parent, admin_body_index)
  end

  return index
end

-- Dissect: Heartbeat Body
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.heartbeat_body.dissect = function(buffer, offset, packet, parent, size_of_heartbeat_body)
  local size_of_heartbeat_body = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.heartbeat_body.size(buffer, offset)
  local index = offset + size_of_heartbeat_body

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.heartbeat_body, buffer(offset, 0))
    local current = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.heartbeat_body.fields(buffer, offset, packet, parent, size_of_heartbeat_body)
    tree.set_len(parent, size_of_heartbeat_body)
    local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.heartbeat_body.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.heartbeat_body.fields(buffer, offset, packet, parent, size_of_heartbeat_body)

    return index
  end
end

-- ***********************************************************************
-- Packet Body: Branch

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.packet_body = {}

-- Dispatch: Packet Body
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.packet_body.dispatch = {
  ["0"] = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.heartbeat_body.dissect,
}

-- Dissect: Packet Body
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.packet_body.dissect = function(buffer, offset, packet, parent)
  local msg_type = buffer(offset + 2, 1):string()
  local dissect = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.packet_body.dispatch[msg_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Dissect Business Bodies
  return tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.business_bodies.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Frame Header: Xmt Udp Packet Frame Header

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.frame_header = {}

-- Size: Frame Header
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.frame_header.size =
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.start_of_frame.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.protocol_name.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.protocol_version.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.message_length.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.session_id.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.ack_required_poss_dup.size + 
  tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.num_body.size

-- Display: Frame Header
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.frame_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Frame Header
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.frame_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Start Of Frame: B
  index, start_of_frame = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.start_of_frame.dissect(buffer, index, packet, parent)

  -- Protocol Name: A
  index, protocol_name = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.protocol_name.dissect(buffer, index, packet, parent)

  -- Protocol Version: N
  index, protocol_version = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.protocol_version.dissect(buffer, index, packet, parent)

  -- Message Length: B
  index, message_length = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.message_length.dissect(buffer, index, packet, parent)

  -- Session Id: B
  index, session_id = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.session_id.dissect(buffer, index, packet, parent)

  -- Ack Required Poss Dup: A
  index, ack_required_poss_dup = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.ack_required_poss_dup.dissect(buffer, index, packet, parent)

  -- Num Body: B
  index, num_body = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.num_body.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Frame Header
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.frame_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.fields.frame_header, buffer(offset, 0))
    local index = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.frame_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.frame_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.frame_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Xmt Udp Packet

tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.packet = {}

-- Verify required size of Udp packet
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.packet.requiredsize = function(buffer)
  return buffer:len() >= tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.frame_header.size + 2 + tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.msg_type.size
end

-- Dissect Packet
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Packet
  local end_of_payload = buffer:len()

  while index < end_of_payload do

    -- Frame Header: Struct of 7 fields
    index, frame_header = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.frame_header.dissect(buffer, index, packet, parent)

    -- Dependency element: Message Length
    local message_length = buffer(index - 8, 2):le_uint()

    -- Runtime optional field: Packet Body
    local packet_body = nil

    local packet_body_exists = message_length > 6

    if packet_body_exists then

      -- Packet Body: Runtime Type with 2 branches
      index = tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.packet_body.dissect(buffer, index, packet, parent)
    end
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.init()
end

-- Dissector for Tmx TsxAlpha QuantumFeedLevel2 Xmt 2.2
function omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2, buffer(), omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.description, "("..buffer:len().." Bytes)")
  return tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Verify Start Of Frame Field
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.start_of_frame.verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 0 + 1 then
    return false
  end

  -- Attempt to read field
  local value = buffer(0, 1):uint()

  if value == 2 then
    return true
  end

  return false
end

-- Verify Protocol Name Field
tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.protocol_name.verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 1 + 1 then
    return false
  end

  -- Attempt to read field
  local value = buffer(1, 1):string()

  if value == "X" then
    return true
  end

  return false
end

-- Dissector Heuristic for Tmx TsxAlpha QuantumFeedLevel2 Xmt 2.2 (Udp)
local function omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.packet.requiredsize(buffer) then return false end

  -- Verify Start Of Frame
  if not tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.start_of_frame.verify(buffer) then return false end

  -- Verify Protocol Name
  if not tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.protocol_name.verify(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2
  omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Tmx TsxAlpha QuantumFeedLevel2 Xmt 2.2
omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2:register_heuristic("udp", omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2_udp_heuristic)

-- Register Tmx TsxAlpha QuantumFeedLevel2 Xmt 2.2 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_tmx_tsxalpha_quantumfeedlevel2_xmt_v2_2)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: TMX Group
--   Version: 2.2
--   Date: Monday, April 17, 2023
--   Specification: alpha_level_2_tmx_quantumfeed_business_message_specifications-v2-2-0.pdf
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
