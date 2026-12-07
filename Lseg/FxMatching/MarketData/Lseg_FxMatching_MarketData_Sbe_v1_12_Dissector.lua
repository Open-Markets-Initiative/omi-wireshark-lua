-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Lseg FxMatching MarketData Sbe 1.12 Protocol
local omi_lseg_fxmatching_marketdata_sbe_v1_12 = Proto("Omi.Lseg.FxMatching.MarketData.Sbe.v1.12", "Lseg FxMatching MarketData Sbe 1.12")

-- Protocol table
local lseg_fxmatching_marketdata_sbe_v1_12 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Lseg FxMatching MarketData Sbe 1.12 Fields
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.aggressor_side = ProtoField.new("Aggressor Side", "lseg.fxmatching.marketdata.sbe.v1.12.aggressorside", ftypes.UINT8, nil, nil, nil, "Buyside or Sellside")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.block_length = ProtoField.new("Block Length", "lseg.fxmatching.marketdata.sbe.v1.12.blocklength", ftypes.UINT16, nil, nil, nil, "Length of root of the message")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.book_depth_price_threshold = ProtoField.new("Book Depth Price Threshold", "lseg.fxmatching.marketdata.sbe.v1.12.bookdepthpricethreshold", ftypes.DOUBLE, nil, nil, nil, "The Book Depth Price Threshold for the instrument is the maximum price offset from TOB for which price updates are sent")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.cls = ProtoField.new("Cls", "lseg.fxmatching.marketdata.sbe.v1.12.cls", ftypes.UINT8, nil, nil, nil, "Indicates if the instrument is eligible for CLS")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.currency_1 = ProtoField.new("Currency 1", "lseg.fxmatching.marketdata.sbe.v1.12.currency1", ftypes.STRING, nil, nil, nil, "Identifies currency used for price")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.currency_2 = ProtoField.new("Currency 2", "lseg.fxmatching.marketdata.sbe.v1.12.currency2", ftypes.STRING, nil, nil, nil, "Identifies currency used for price")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.day = ProtoField.new("Day", "lseg.fxmatching.marketdata.sbe.v1.12.day", ftypes.UINT8, nil, nil, nil, "DD")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.depth_of_book = ProtoField.new("Depth Of Book", "lseg.fxmatching.marketdata.sbe.v1.12.depthofbook", ftypes.UINT8, nil, nil, nil, "the number of the price levels to be displayed in the Book for the instrument")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.global_seq_num = ProtoField.new("Global Seq Num", "lseg.fxmatching.marketdata.sbe.v1.12.globalseqnum", ftypes.INT32)
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.group_size = ProtoField.new("Group Size", "lseg.fxmatching.marketdata.sbe.v1.12.groupsize", ftypes.STRING, nil, nil, nil, "Repeating group dimensions")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.hdr_len = ProtoField.new("Hdr Len", "lseg.fxmatching.marketdata.sbe.v1.12.hdrlen", ftypes.UINT8, nil, nil, nil, "Length of the binary packet header, 20")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.hdr_ver = ProtoField.new("Hdr Ver", "lseg.fxmatching.marketdata.sbe.v1.12.hdrver", ftypes.UINT8, nil, nil, nil, "Version of the binary packet header, 1")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.hour = ProtoField.new("Hour", "lseg.fxmatching.marketdata.sbe.v1.12.hour", ftypes.UINT8, nil, nil, nil, "HH")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.inc_refresh_conflation_interval = ProtoField.new("Inc Refresh Conflation Interval", "lseg.fxmatching.marketdata.sbe.v1.12.increfreshconflationinterval", ftypes.STRING, nil, nil, nil, "Instrument list and definition")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.last_msg_seq_num_processed = ProtoField.new("Last Msg Seq Num Processed", "lseg.fxmatching.marketdata.sbe.v1.12.lastmsgseqnumprocessed", ftypes.UINT64, nil, nil, nil, "incremental refresh reference sequence number")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.last_update_time_utc = ProtoField.new("Last Update Time", "lseg.fxmatching.marketdata.sbe.v1.12.lastupdatetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date and Time of the Last Security Definition Add/Modify or Delete for the instrument")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.last_update_time = ProtoField.new("Last Update Time", "lseg.fxmatching.marketdata.sbe.v1.12.lastupdatetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date and Time of the Last Security Definition Add/Modify or Delete for the instrument")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.left_dps = ProtoField.new("Left Dps", "lseg.fxmatching.marketdata.sbe.v1.12.leftdps", ftypes.UINT8, nil, nil, nil, "The maximum number of permitted left decimal places")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.m_d_full_refresh_no_m_d_entries_group = ProtoField.new("M D Full Refresh No M D Entries Group", "lseg.fxmatching.marketdata.sbe.v1.12.mdfullrefreshnomdentriesgroup", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.m_d_full_refresh_no_m_d_entries_groups = ProtoField.new("M D Full Refresh No M D Entries Groups", "lseg.fxmatching.marketdata.sbe.v1.12.mdfullrefreshnomdentriesgroups", ftypes.STRING, nil, nil, nil, "NoMDEntries Block")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.m_d_incremental_refresh_no_m_d_entries_group = ProtoField.new("M D Incremental Refresh No M D Entries Group", "lseg.fxmatching.marketdata.sbe.v1.12.mdincrementalrefreshnomdentriesgroup", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.m_d_incremental_refresh_no_m_d_entries_groups = ProtoField.new("M D Incremental Refresh No M D Entries Groups", "lseg.fxmatching.marketdata.sbe.v1.12.mdincrementalrefreshnomdentriesgroups", ftypes.STRING, nil, nil, nil, "NoMDEntries Block")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.m_d_incremental_refresh_trades_no_m_d_entries_group = ProtoField.new("M D Incremental Refresh Trades No M D Entries Group", "lseg.fxmatching.marketdata.sbe.v1.12.mdincrementalrefreshtradesnomdentriesgroup", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.m_d_incremental_refresh_trades_no_m_d_entries_groups = ProtoField.new("M D Incremental Refresh Trades No M D Entries Groups", "lseg.fxmatching.marketdata.sbe.v1.12.mdincrementalrefreshtradesnomdentriesgroups", ftypes.STRING, nil, nil, nil, "NoMDEntries Block")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.m_d_statistic_no_m_d_entries_group = ProtoField.new("M D Statistic No M D Entries Group", "lseg.fxmatching.marketdata.sbe.v1.12.mdstatisticnomdentriesgroup", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.m_d_statistic_no_m_d_entries_groups = ProtoField.new("M D Statistic No M D Entries Groups", "lseg.fxmatching.marketdata.sbe.v1.12.mdstatisticnomdentriesgroups", ftypes.STRING, nil, nil, nil, "NoMDEntries Block")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.md_entry_px = ProtoField.new("Md Entry Px", "lseg.fxmatching.marketdata.sbe.v1.12.mdentrypx", ftypes.DOUBLE, nil, nil, nil, "Market Data entry price")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.md_entry_size = ProtoField.new("Md Entry Size", "lseg.fxmatching.marketdata.sbe.v1.12.mdentrysize", ftypes.INT64, nil, nil, nil, "Market Data entry size")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.md_entry_type = ProtoField.new("Md Entry Type", "lseg.fxmatching.marketdata.sbe.v1.12.mdentrytype", ftypes.STRING, nil, nil, nil, "Market Data entry type")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.md_statistic_end_date_utc = ProtoField.new("Md Statistic End Date", "lseg.fxmatching.marketdata.sbe.v1.12.mdstatisticenddate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "End time of range for which statistical data is collected")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.md_statistic_end_date = ProtoField.new("Md Statistic End Date", "lseg.fxmatching.marketdata.sbe.v1.12.mdstatisticenddate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "End time of range for which statistical data is collected")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.md_statistic_start_date_utc = ProtoField.new("Md Statistic Start Date", "lseg.fxmatching.marketdata.sbe.v1.12.mdstatisticstartdate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Start time of range for which statistical data is collected")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.md_statistic_start_date = ProtoField.new("Md Statistic Start Date", "lseg.fxmatching.marketdata.sbe.v1.12.mdstatisticstartdate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Start time of range for which statistical data is collected")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.md_update_action = ProtoField.new("Md Update Action", "lseg.fxmatching.marketdata.sbe.v1.12.mdupdateaction", ftypes.INT8, nil, nil, nil, "Market Data update action")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.millisecond = ProtoField.new("Millisecond", "lseg.fxmatching.marketdata.sbe.v1.12.millisecond", ftypes.UINT16, nil, nil, nil, "sss")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.minute = ProtoField.new("Minute", "lseg.fxmatching.marketdata.sbe.v1.12.minute", ftypes.UINT8, nil, nil, nil, "MM")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.month = ProtoField.new("Month", "lseg.fxmatching.marketdata.sbe.v1.12.month", ftypes.UINT8, nil, nil, nil, "MM")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.msg_seq_num = ProtoField.new("Msg Seq Num", "lseg.fxmatching.marketdata.sbe.v1.12.msgseqnum", ftypes.UINT64, nil, nil, nil, "Packet sequence number, unique per channel for packets carrying a business message and reset weekly")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.no_trades = ProtoField.new("No Trades", "lseg.fxmatching.marketdata.sbe.v1.12.notrades", ftypes.UINT32, nil, nil, nil, "Number of trades")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.num_in_group = ProtoField.new("Num In Group", "lseg.fxmatching.marketdata.sbe.v1.12.numingroup", ftypes.UINT16)
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.numberof_orders = ProtoField.new("Numberof Orders", "lseg.fxmatching.marketdata.sbe.v1.12.numberoforders", ftypes.UINT8, nil, nil, nil, "Number Of Orders")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.packet_len = ProtoField.new("Packet Len", "lseg.fxmatching.marketdata.sbe.v1.12.packetlen", ftypes.UINT16, nil, nil, nil, "Length of the packet")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.rate_precision = ProtoField.new("Rate Precision", "lseg.fxmatching.marketdata.sbe.v1.12.rateprecision", ftypes.UINT8, nil, nil, nil, "Integer value representing the highest decimal precision used to show prevailing prices in the currency pair specified by Symbol")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.right_dps = ProtoField.new("Right Dps", "lseg.fxmatching.marketdata.sbe.v1.12.rightdps", ftypes.UINT8, nil, nil, nil, "The maximum number of permitted right decimal places")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.schema_id = ProtoField.new("Schema Id", "lseg.fxmatching.marketdata.sbe.v1.12.schemaid", ftypes.UINT16, nil, nil, nil, "ID of the system publishing the message")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.second = ProtoField.new("Second", "lseg.fxmatching.marketdata.sbe.v1.12.second", ftypes.UINT8, nil, nil, nil, "SS")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.security_definition_conflation_interval = ProtoField.new("Security Definition Conflation Interval", "lseg.fxmatching.marketdata.sbe.v1.12.securitydefinitionconflationinterval", ftypes.STRING, nil, nil, nil, "Instrument list and definition")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.security_id = ProtoField.new("Security Id", "lseg.fxmatching.marketdata.sbe.v1.12.securityid", ftypes.INT32, nil, nil, nil, "Instrument ID")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.security_id_source = ProtoField.new("Security Id Source", "lseg.fxmatching.marketdata.sbe.v1.12.securityidsource", ftypes.UINT8)
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.security_type = ProtoField.new("Security Type", "lseg.fxmatching.marketdata.sbe.v1.12.securitytype", ftypes.INT8, nil, nil, nil, "Indicates type of security")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.security_update_action = ProtoField.new("Security Update Action", "lseg.fxmatching.marketdata.sbe.v1.12.securityupdateaction", ftypes.STRING)
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.sending_time_utc = ProtoField.new("Sending Time", "lseg.fxmatching.marketdata.sbe.v1.12.sendingtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Packet sending time")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.sending_time = ProtoField.new("Sending Time", "lseg.fxmatching.marketdata.sbe.v1.12.sendingtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Packet sending time")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.sequence_number = ProtoField.new("Sequence Number", "lseg.fxmatching.marketdata.sbe.v1.12.sequencenumber", ftypes.UINT64, nil, nil, nil, "Instrument sequence number")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.settl_date = ProtoField.new("Settl Date", "lseg.fxmatching.marketdata.sbe.v1.12.settldate", ftypes.STRING, nil, nil, nil, "Instrument list and definition")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.snapshot_conflation_interval = ProtoField.new("Snapshot Conflation Interval", "lseg.fxmatching.marketdata.sbe.v1.12.snapshotconflationinterval", ftypes.STRING, nil, nil, nil, "Instrument list and definition")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.symbol = ProtoField.new("Symbol", "lseg.fxmatching.marketdata.sbe.v1.12.symbol", ftypes.STRING, nil, nil, nil, "Instrument Name or Symbol")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.template_id = ProtoField.new("Template Id", "lseg.fxmatching.marketdata.sbe.v1.12.templateid", ftypes.UINT16, nil, nil, nil, "Template ID used to encode the message")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.trade_date = ProtoField.new("Trade Date", "lseg.fxmatching.marketdata.sbe.v1.12.tradedate", ftypes.STRING, nil, nil, nil, "Trade")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.trades_feed_conflation_interval = ProtoField.new("Trades Feed Conflation Interval", "lseg.fxmatching.marketdata.sbe.v1.12.tradesfeedconflationinterval", ftypes.STRING, nil, nil, nil, "Instrument list and definition")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.transact_time_utc = ProtoField.new("Transact Time", "lseg.fxmatching.marketdata.sbe.v1.12.transacttime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Start of event processing time in number of nanoseconds since Unix epoch")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.transact_time = ProtoField.new("Transact Time", "lseg.fxmatching.marketdata.sbe.v1.12.transacttime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Start of event processing time in number of nanoseconds since Unix epoch")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.version = ProtoField.new("Version", "lseg.fxmatching.marketdata.sbe.v1.12.version", ftypes.UINT16, nil, nil, nil, "Schema version")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.year = ProtoField.new("Year", "lseg.fxmatching.marketdata.sbe.v1.12.year", ftypes.UINT16, nil, nil, nil, "YYYY")

-- Lseg FxMatching MarketData Sbe 1.12 Framing
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.binary_packet_header = ProtoField.new("Binary Packet Header", "lseg.fxmatching.marketdata.sbe.v1.12.binarypacketheader", ftypes.STRING, nil, nil, nil, "Standard technical header included in all packets sent")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.message = ProtoField.new("Message", "lseg.fxmatching.marketdata.sbe.v1.12.message", ftypes.STRING, nil, nil, nil, "Lseg FX Matching Sbe Message")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.packet = ProtoField.new("Packet", "lseg.fxmatching.marketdata.sbe.v1.12.packet", ftypes.STRING, nil, nil, nil, "Lseg FX Matching Sbe Udp Packet")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.sbe_header = ProtoField.new("Sbe Header", "lseg.fxmatching.marketdata.sbe.v1.12.sbeheader", ftypes.STRING, nil, nil, nil, "Simple Binary Encoding Header")

-- Lseg FxMatching MarketData 1.12 Application Messages
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.admin_heartbeat = ProtoField.new("Admin Heartbeat", "lseg.fxmatching.marketdata.sbe.v1.12.adminheartbeat", ftypes.BYTES, nil, nil, nil, "AdminHeartbeat")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.end_marker = ProtoField.new("End Marker", "lseg.fxmatching.marketdata.sbe.v1.12.endmarker", ftypes.BYTES, nil, nil, nil, "End of Conflation marker")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.md_full_refresh = ProtoField.new("Md Full Refresh", "lseg.fxmatching.marketdata.sbe.v1.12.mdfullrefresh", ftypes.STRING, nil, nil, nil, "MDFullRefresh")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.md_incremental_refresh = ProtoField.new("Md Incremental Refresh", "lseg.fxmatching.marketdata.sbe.v1.12.mdincrementalrefresh", ftypes.STRING, nil, nil, nil, "MDIncrementalRefreshBook")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.md_incremental_refresh_trades = ProtoField.new("Md Incremental Refresh Trades", "lseg.fxmatching.marketdata.sbe.v1.12.mdincrementalrefreshtrades", ftypes.STRING, nil, nil, nil, "Trade")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.md_statistic = ProtoField.new("Md Statistic", "lseg.fxmatching.marketdata.sbe.v1.12.mdstatistic", ftypes.STRING, nil, nil, nil, "Market Data Statistics")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.security_definition = ProtoField.new("Security Definition", "lseg.fxmatching.marketdata.sbe.v1.12.securitydefinition", ftypes.STRING, nil, nil, nil, "Instrument list and definition")

-- Lseg FxMatching MarketData Sbe 1.12 Generated Fields
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.m_d_full_refresh_no_m_d_entries_group_index = ProtoField.new("M D Full Refresh No M D Entries Group Index", "lseg.fxmatching.marketdata.sbe.v1.12.mdfullrefreshnomdentriesgroupindex", ftypes.UINT16)
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.m_d_incremental_refresh_no_m_d_entries_group_index = ProtoField.new("M D Incremental Refresh No M D Entries Group Index", "lseg.fxmatching.marketdata.sbe.v1.12.mdincrementalrefreshnomdentriesgroupindex", ftypes.UINT16)
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.m_d_incremental_refresh_trades_no_m_d_entries_group_index = ProtoField.new("M D Incremental Refresh Trades No M D Entries Group Index", "lseg.fxmatching.marketdata.sbe.v1.12.mdincrementalrefreshtradesnomdentriesgroupindex", ftypes.UINT16)
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.m_d_statistic_no_m_d_entries_group_index = ProtoField.new("M D Statistic No M D Entries Group Index", "lseg.fxmatching.marketdata.sbe.v1.12.mdstatisticnomdentriesgroupindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Lseg FxMatching MarketData Sbe 1.12 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
lseg_fxmatching_marketdata_sbe_v1_12.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Lseg FxMatching MarketData Sbe 1.12 Element Dissection Options
show.headers = true
show.structs = true
show.repeating_groups = true
show.application_messages = true
show.indexes = true

-- Register Lseg FxMatching MarketData Sbe 1.12 Show Options
omi_lseg_fxmatching_marketdata_sbe_v1_12.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_lseg_fxmatching_marketdata_sbe_v1_12.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_lseg_fxmatching_marketdata_sbe_v1_12.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_lseg_fxmatching_marketdata_sbe_v1_12.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_lseg_fxmatching_marketdata_sbe_v1_12.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_lseg_fxmatching_marketdata_sbe_v1_12.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_lseg_fxmatching_marketdata_sbe_v1_12.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_lseg_fxmatching_marketdata_sbe_v1_12.prefs.show_application_messages then
    show.application_messages = omi_lseg_fxmatching_marketdata_sbe_v1_12.prefs.show_application_messages
  end
  if show.headers ~= omi_lseg_fxmatching_marketdata_sbe_v1_12.prefs.show_headers then
    show.headers = omi_lseg_fxmatching_marketdata_sbe_v1_12.prefs.show_headers
  end
  if show.repeating_groups ~= omi_lseg_fxmatching_marketdata_sbe_v1_12.prefs.show_repeating_groups then
    show.repeating_groups = omi_lseg_fxmatching_marketdata_sbe_v1_12.prefs.show_repeating_groups
  end
  if show.structs ~= omi_lseg_fxmatching_marketdata_sbe_v1_12.prefs.show_structs then
    show.structs = omi_lseg_fxmatching_marketdata_sbe_v1_12.prefs.show_structs
  end
  if show.indexes ~= omi_lseg_fxmatching_marketdata_sbe_v1_12.prefs.show_indexes then
    show.indexes = omi_lseg_fxmatching_marketdata_sbe_v1_12.prefs.show_indexes
  end
  if lseg_fxmatching_marketdata_sbe_v1_12.timestamp_format ~= omi_lseg_fxmatching_marketdata_sbe_v1_12.prefs.timestamp_format then
    lseg_fxmatching_marketdata_sbe_v1_12.timestamp_format = omi_lseg_fxmatching_marketdata_sbe_v1_12.prefs.timestamp_format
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
-- Lseg FxMatching MarketData Sbe 1.12 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Aggressor Side: Buyside or Sellside

lseg_fxmatching_marketdata_sbe_v1_12.aggressor_side = {}

-- Size: Aggressor Side
lseg_fxmatching_marketdata_sbe_v1_12.aggressor_side.size = 1

-- Parse: Aggressor Side
lseg_fxmatching_marketdata_sbe_v1_12.aggressor_side.parse = TvbRange.uint

-- Display: Aggressor Side
lseg_fxmatching_marketdata_sbe_v1_12.aggressor_side.labels = {
  [0] = "Aggressor Side: None (0)",
  [1] = "Aggressor Side: Buyside (1)",
  [2] = "Aggressor Side: Sellside (2)",
}

lseg_fxmatching_marketdata_sbe_v1_12.aggressor_side.display = function(value)
  return lseg_fxmatching_marketdata_sbe_v1_12.aggressor_side.labels[value] or "Aggressor Side: Unknown("..value..")"
end

-- Dissect: Aggressor Side
lseg_fxmatching_marketdata_sbe_v1_12.aggressor_side.dissect = function(buffer, offset, packet, parent)
  local length = lseg_fxmatching_marketdata_sbe_v1_12.aggressor_side.size
  local range = buffer(offset, length)
  local value = lseg_fxmatching_marketdata_sbe_v1_12.aggressor_side.parse(range)
  local display = lseg_fxmatching_marketdata_sbe_v1_12.aggressor_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.aggressor_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Length

lseg_fxmatching_marketdata_sbe_v1_12.block_length = {}

-- Size: Block Length
lseg_fxmatching_marketdata_sbe_v1_12.block_length.size = 2

-- Parse: Block Length
lseg_fxmatching_marketdata_sbe_v1_12.block_length.parse = TvbRange.le_uint

-- Display: Block Length
lseg_fxmatching_marketdata_sbe_v1_12.block_length.display = function(value)
  return "Block Length: "..value
end

-- Dissect: Block Length
lseg_fxmatching_marketdata_sbe_v1_12.block_length.dissect = function(buffer, offset, packet, parent)
  local length = lseg_fxmatching_marketdata_sbe_v1_12.block_length.size
  local range = buffer(offset, length)
  local value = lseg_fxmatching_marketdata_sbe_v1_12.block_length.parse(range)
  local display = lseg_fxmatching_marketdata_sbe_v1_12.block_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.block_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Book Depth Price Threshold: The Book Depth Price Threshold for the instrument is the maximum
-- price offset from TOB for which price updates are sent

lseg_fxmatching_marketdata_sbe_v1_12.book_depth_price_threshold = {}

-- Size: Book Depth Price Threshold
lseg_fxmatching_marketdata_sbe_v1_12.book_depth_price_threshold.size = 8

-- Parse: Book Depth Price Threshold
lseg_fxmatching_marketdata_sbe_v1_12.book_depth_price_threshold.parse = TvbRange.le_int64

-- Display: Book Depth Price Threshold
lseg_fxmatching_marketdata_sbe_v1_12.book_depth_price_threshold.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Book Depth Price Threshold: No Value"
  end

  return "Book Depth Price Threshold: "..value
end

-- Translate: Book Depth Price Threshold
lseg_fxmatching_marketdata_sbe_v1_12.book_depth_price_threshold.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Book Depth Price Threshold
lseg_fxmatching_marketdata_sbe_v1_12.book_depth_price_threshold.dissect = function(buffer, offset, packet, parent)
  local length = lseg_fxmatching_marketdata_sbe_v1_12.book_depth_price_threshold.size
  local range = buffer(offset, length)
  local raw = lseg_fxmatching_marketdata_sbe_v1_12.book_depth_price_threshold.parse(range)
  local value = lseg_fxmatching_marketdata_sbe_v1_12.book_depth_price_threshold.translate(raw)
  local display = lseg_fxmatching_marketdata_sbe_v1_12.book_depth_price_threshold.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.book_depth_price_threshold, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cls: Indicates if the instrument is eligible for CLS

lseg_fxmatching_marketdata_sbe_v1_12.cls = {}

-- Size: Cls
lseg_fxmatching_marketdata_sbe_v1_12.cls.size = 1

-- Parse: Cls
lseg_fxmatching_marketdata_sbe_v1_12.cls.parse = TvbRange.uint

-- Display: Cls
lseg_fxmatching_marketdata_sbe_v1_12.cls.display = function(value)
  return "Cls: "..value
end

-- Dissect: Cls
lseg_fxmatching_marketdata_sbe_v1_12.cls.dissect = function(buffer, offset, packet, parent)
  local length = lseg_fxmatching_marketdata_sbe_v1_12.cls.size
  local range = buffer(offset, length)
  local value = lseg_fxmatching_marketdata_sbe_v1_12.cls.parse(range)
  local display = lseg_fxmatching_marketdata_sbe_v1_12.cls.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.cls, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Currency 1: Identifies currency used for price

lseg_fxmatching_marketdata_sbe_v1_12.currency_1 = {}

-- Size: Currency 1
lseg_fxmatching_marketdata_sbe_v1_12.currency_1.size = 3

-- Display: Currency 1
lseg_fxmatching_marketdata_sbe_v1_12.currency_1.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Currency 1: No Value"
  end

  return "Currency 1: "..value
end

-- Dissect: Currency 1
lseg_fxmatching_marketdata_sbe_v1_12.currency_1.dissect = function(buffer, offset, packet, parent)
  local length = lseg_fxmatching_marketdata_sbe_v1_12.currency_1.size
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

  local display = lseg_fxmatching_marketdata_sbe_v1_12.currency_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.currency_1, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Currency 2: Identifies currency used for price

lseg_fxmatching_marketdata_sbe_v1_12.currency_2 = {}

-- Size: Currency 2
lseg_fxmatching_marketdata_sbe_v1_12.currency_2.size = 3

-- Display: Currency 2
lseg_fxmatching_marketdata_sbe_v1_12.currency_2.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Currency 2: No Value"
  end

  return "Currency 2: "..value
end

-- Dissect: Currency 2
lseg_fxmatching_marketdata_sbe_v1_12.currency_2.dissect = function(buffer, offset, packet, parent)
  local length = lseg_fxmatching_marketdata_sbe_v1_12.currency_2.size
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

  local display = lseg_fxmatching_marketdata_sbe_v1_12.currency_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.currency_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Day: DD

lseg_fxmatching_marketdata_sbe_v1_12.day = {}

-- Size: Day
lseg_fxmatching_marketdata_sbe_v1_12.day.size = 1

-- Parse: Day
lseg_fxmatching_marketdata_sbe_v1_12.day.parse = TvbRange.uint

-- Display: Day
lseg_fxmatching_marketdata_sbe_v1_12.day.display = function(value)
  return "Day: "..value
end

-- Dissect: Day
lseg_fxmatching_marketdata_sbe_v1_12.day.dissect = function(buffer, offset, packet, parent)
  local length = lseg_fxmatching_marketdata_sbe_v1_12.day.size
  local range = buffer(offset, length)
  local value = lseg_fxmatching_marketdata_sbe_v1_12.day.parse(range)
  local display = lseg_fxmatching_marketdata_sbe_v1_12.day.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.day, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Depth Of Book: the number of the price levels to be displayed in the Book for the instrument

lseg_fxmatching_marketdata_sbe_v1_12.depth_of_book = {}

-- Size: Depth Of Book
lseg_fxmatching_marketdata_sbe_v1_12.depth_of_book.size = 1

-- Parse: Depth Of Book
lseg_fxmatching_marketdata_sbe_v1_12.depth_of_book.parse = TvbRange.uint

-- Display: Depth Of Book
lseg_fxmatching_marketdata_sbe_v1_12.depth_of_book.display = function(value)
  return "Depth Of Book: "..value
end

-- Dissect: Depth Of Book
lseg_fxmatching_marketdata_sbe_v1_12.depth_of_book.dissect = function(buffer, offset, packet, parent)
  local length = lseg_fxmatching_marketdata_sbe_v1_12.depth_of_book.size
  local range = buffer(offset, length)
  local value = lseg_fxmatching_marketdata_sbe_v1_12.depth_of_book.parse(range)
  local display = lseg_fxmatching_marketdata_sbe_v1_12.depth_of_book.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.depth_of_book, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Global Seq Num

lseg_fxmatching_marketdata_sbe_v1_12.global_seq_num = {}

-- Size: Global Seq Num
lseg_fxmatching_marketdata_sbe_v1_12.global_seq_num.size = 4

-- Parse: Global Seq Num
lseg_fxmatching_marketdata_sbe_v1_12.global_seq_num.parse = TvbRange.le_int

-- Display: Global Seq Num
lseg_fxmatching_marketdata_sbe_v1_12.global_seq_num.display = function(value)
  return "Global Seq Num: "..value
end

-- Dissect: Global Seq Num
lseg_fxmatching_marketdata_sbe_v1_12.global_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = lseg_fxmatching_marketdata_sbe_v1_12.global_seq_num.size
  local range = buffer(offset, length)
  local value = lseg_fxmatching_marketdata_sbe_v1_12.global_seq_num.parse(range)
  local display = lseg_fxmatching_marketdata_sbe_v1_12.global_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.global_seq_num, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Hdr Len: Length of the binary packet header, 20

lseg_fxmatching_marketdata_sbe_v1_12.hdr_len = {}

-- Size: Hdr Len
lseg_fxmatching_marketdata_sbe_v1_12.hdr_len.size = 1

-- Parse: Hdr Len
lseg_fxmatching_marketdata_sbe_v1_12.hdr_len.parse = TvbRange.le_uint

-- Display: Hdr Len
lseg_fxmatching_marketdata_sbe_v1_12.hdr_len.display = function(value)
  return "Hdr Len: "..value
end

-- Dissect: Hdr Len
lseg_fxmatching_marketdata_sbe_v1_12.hdr_len.dissect = function(buffer, offset, packet, parent)
  local length = lseg_fxmatching_marketdata_sbe_v1_12.hdr_len.size
  local range = buffer(offset, length)
  local value = lseg_fxmatching_marketdata_sbe_v1_12.hdr_len.parse(range)
  local display = lseg_fxmatching_marketdata_sbe_v1_12.hdr_len.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.hdr_len, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Hdr Ver: Version of the binary packet header, 1

lseg_fxmatching_marketdata_sbe_v1_12.hdr_ver = {}

-- Size: Hdr Ver
lseg_fxmatching_marketdata_sbe_v1_12.hdr_ver.size = 1

-- Parse: Hdr Ver
lseg_fxmatching_marketdata_sbe_v1_12.hdr_ver.parse = TvbRange.le_uint

-- Display: Hdr Ver
lseg_fxmatching_marketdata_sbe_v1_12.hdr_ver.display = function(value)
  return "Hdr Ver: "..value
end

-- Dissect: Hdr Ver
lseg_fxmatching_marketdata_sbe_v1_12.hdr_ver.dissect = function(buffer, offset, packet, parent)
  local length = lseg_fxmatching_marketdata_sbe_v1_12.hdr_ver.size
  local range = buffer(offset, length)
  local value = lseg_fxmatching_marketdata_sbe_v1_12.hdr_ver.parse(range)
  local display = lseg_fxmatching_marketdata_sbe_v1_12.hdr_ver.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.hdr_ver, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Hour: HH

lseg_fxmatching_marketdata_sbe_v1_12.hour = {}

-- Size: Hour
lseg_fxmatching_marketdata_sbe_v1_12.hour.size = 1

-- Parse: Hour
lseg_fxmatching_marketdata_sbe_v1_12.hour.parse = TvbRange.uint

-- Display: Hour
lseg_fxmatching_marketdata_sbe_v1_12.hour.display = function(value)
  return "Hour: "..value
end

-- Dissect: Hour
lseg_fxmatching_marketdata_sbe_v1_12.hour.dissect = function(buffer, offset, packet, parent)
  local length = lseg_fxmatching_marketdata_sbe_v1_12.hour.size
  local range = buffer(offset, length)
  local value = lseg_fxmatching_marketdata_sbe_v1_12.hour.parse(range)
  local display = lseg_fxmatching_marketdata_sbe_v1_12.hour.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.hour, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Msg Seq Num Processed: incremental refresh reference sequence number

lseg_fxmatching_marketdata_sbe_v1_12.last_msg_seq_num_processed = {}

-- Size: Last Msg Seq Num Processed
lseg_fxmatching_marketdata_sbe_v1_12.last_msg_seq_num_processed.size = 8

-- Parse: Last Msg Seq Num Processed
lseg_fxmatching_marketdata_sbe_v1_12.last_msg_seq_num_processed.parse = TvbRange.le_uint64

-- Display: Last Msg Seq Num Processed
lseg_fxmatching_marketdata_sbe_v1_12.last_msg_seq_num_processed.display = function(value)
  return "Last Msg Seq Num Processed: "..value
end

-- Dissect: Last Msg Seq Num Processed
lseg_fxmatching_marketdata_sbe_v1_12.last_msg_seq_num_processed.dissect = function(buffer, offset, packet, parent)
  local length = lseg_fxmatching_marketdata_sbe_v1_12.last_msg_seq_num_processed.size
  local range = buffer(offset, length)
  local value = lseg_fxmatching_marketdata_sbe_v1_12.last_msg_seq_num_processed.parse(range)
  local display = lseg_fxmatching_marketdata_sbe_v1_12.last_msg_seq_num_processed.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.last_msg_seq_num_processed, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Update Time: Date and Time of the Last Security Definition Add/Modify or Delete for the
-- instrument

lseg_fxmatching_marketdata_sbe_v1_12.last_update_time = {}

-- Size: Last Update Time
lseg_fxmatching_marketdata_sbe_v1_12.last_update_time.size = 8

-- Parse: Last Update Time
lseg_fxmatching_marketdata_sbe_v1_12.last_update_time.parse = TvbRange.le_uint64

-- Dissect: Last Update Time
lseg_fxmatching_marketdata_sbe_v1_12.last_update_time.dissect = function(buffer, offset, packet, parent)
  local length = lseg_fxmatching_marketdata_sbe_v1_12.last_update_time.size
  local range = buffer(offset, length)
  local value = lseg_fxmatching_marketdata_sbe_v1_12.last_update_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.last_update_time
  if lseg_fxmatching_marketdata_sbe_v1_12.timestamp_format == 3 then field = omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.last_update_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Left Dps: The maximum number of permitted left decimal places

lseg_fxmatching_marketdata_sbe_v1_12.left_dps = {}

-- Size: Left Dps
lseg_fxmatching_marketdata_sbe_v1_12.left_dps.size = 1

-- Parse: Left Dps
lseg_fxmatching_marketdata_sbe_v1_12.left_dps.parse = TvbRange.uint

-- Display: Left Dps
lseg_fxmatching_marketdata_sbe_v1_12.left_dps.display = function(value)
  return "Left Dps: "..value
end

-- Dissect: Left Dps
lseg_fxmatching_marketdata_sbe_v1_12.left_dps.dissect = function(buffer, offset, packet, parent)
  local length = lseg_fxmatching_marketdata_sbe_v1_12.left_dps.size
  local range = buffer(offset, length)
  local value = lseg_fxmatching_marketdata_sbe_v1_12.left_dps.parse(range)
  local display = lseg_fxmatching_marketdata_sbe_v1_12.left_dps.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.left_dps, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Entry Px: Market Data entry price

lseg_fxmatching_marketdata_sbe_v1_12.md_entry_px = {}

-- Size: Md Entry Px
lseg_fxmatching_marketdata_sbe_v1_12.md_entry_px.size = 8

-- Parse: Md Entry Px
lseg_fxmatching_marketdata_sbe_v1_12.md_entry_px.parse = TvbRange.le_int64

-- Display: Md Entry Px
lseg_fxmatching_marketdata_sbe_v1_12.md_entry_px.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Md Entry Px: No Value"
  end

  return "Md Entry Px: "..value
end

-- Translate: Md Entry Px
lseg_fxmatching_marketdata_sbe_v1_12.md_entry_px.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Md Entry Px
lseg_fxmatching_marketdata_sbe_v1_12.md_entry_px.dissect = function(buffer, offset, packet, parent)
  local length = lseg_fxmatching_marketdata_sbe_v1_12.md_entry_px.size
  local range = buffer(offset, length)
  local raw = lseg_fxmatching_marketdata_sbe_v1_12.md_entry_px.parse(range)
  local value = lseg_fxmatching_marketdata_sbe_v1_12.md_entry_px.translate(raw)
  local display = lseg_fxmatching_marketdata_sbe_v1_12.md_entry_px.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.md_entry_px, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Entry Size: Market Data entry size

lseg_fxmatching_marketdata_sbe_v1_12.md_entry_size = {}

-- Size: Md Entry Size
lseg_fxmatching_marketdata_sbe_v1_12.md_entry_size.size = 8

-- Parse: Md Entry Size
lseg_fxmatching_marketdata_sbe_v1_12.md_entry_size.parse = TvbRange.le_int64

-- Display: Md Entry Size
lseg_fxmatching_marketdata_sbe_v1_12.md_entry_size.display = function(value)
  return "Md Entry Size: "..value
end

-- Dissect: Md Entry Size
lseg_fxmatching_marketdata_sbe_v1_12.md_entry_size.dissect = function(buffer, offset, packet, parent)
  local length = lseg_fxmatching_marketdata_sbe_v1_12.md_entry_size.size
  local range = buffer(offset, length)
  local value = lseg_fxmatching_marketdata_sbe_v1_12.md_entry_size.parse(range)
  local display = lseg_fxmatching_marketdata_sbe_v1_12.md_entry_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.md_entry_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Entry Type: Market Data entry type

lseg_fxmatching_marketdata_sbe_v1_12.md_entry_type = {}

-- Size: Md Entry Type
lseg_fxmatching_marketdata_sbe_v1_12.md_entry_type.size = 1

-- Display: Md Entry Type
lseg_fxmatching_marketdata_sbe_v1_12.md_entry_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Md Entry Type: No Value"
  end

  if value == "0" then
    return "Md Entry Type: Bid (0)"
  end
  if value == "1" then
    return "Md Entry Type: Offer (1)"
  end
  if value == "2" then
    return "Md Entry Type: Trade (2)"
  end
  if value == "4" then
    return "Md Entry Type: Openingprice (4)"
  end
  if value == "6" then
    return "Md Entry Type: Settlementprice (6)"
  end
  if value == "7" then
    return "Md Entry Type: Tradingsessionhighprice (7)"
  end
  if value == "8" then
    return "Md Entry Type: Tradingsessionlowprice (8)"
  end
  if value == "9" then
    return "Md Entry Type: Tradingsessionvwap (9)"
  end
  if value == "B" then
    return "Md Entry Type: Tradevolume (B)"
  end
  if value == "C" then
    return "Md Entry Type: Openinterest (C)"
  end
  if value == "E" then
    return "Md Entry Type: Impliedbid (E)"
  end
  if value == "F" then
    return "Md Entry Type: Impliedoffer (F)"
  end
  if value == "J" then
    return "Md Entry Type: Emptybook (J)"
  end
  if value == "N" then
    return "Md Entry Type: Sessionhighbid (N)"
  end
  if value == "O" then
    return "Md Entry Type: Sessionlowoffer (O)"
  end
  if value == "W" then
    return "Md Entry Type: Fixingprice (W)"
  end
  if value == "e" then
    return "Md Entry Type: Electronicvolume (e)"
  end
  if value == "g" then
    return "Md Entry Type: Thresholdlimitsandpricebandvariation (g)"
  end

  return "Md Entry Type: Unknown("..value..")"
end

-- Dissect: Md Entry Type
lseg_fxmatching_marketdata_sbe_v1_12.md_entry_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_fxmatching_marketdata_sbe_v1_12.md_entry_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = lseg_fxmatching_marketdata_sbe_v1_12.md_entry_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.md_entry_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Statistic End Date: End time of range for which statistical data is collected

lseg_fxmatching_marketdata_sbe_v1_12.md_statistic_end_date = {}

-- Size: Md Statistic End Date
lseg_fxmatching_marketdata_sbe_v1_12.md_statistic_end_date.size = 8

-- Parse: Md Statistic End Date
lseg_fxmatching_marketdata_sbe_v1_12.md_statistic_end_date.parse = TvbRange.le_int64

-- Dissect: Md Statistic End Date
lseg_fxmatching_marketdata_sbe_v1_12.md_statistic_end_date.dissect = function(buffer, offset, packet, parent)
  local length = lseg_fxmatching_marketdata_sbe_v1_12.md_statistic_end_date.size
  local range = buffer(offset, length)
  local value = lseg_fxmatching_marketdata_sbe_v1_12.md_statistic_end_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.md_statistic_end_date
  if lseg_fxmatching_marketdata_sbe_v1_12.timestamp_format == 3 then field = omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.md_statistic_end_date_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Md Statistic Start Date: Start time of range for which statistical data is collected

lseg_fxmatching_marketdata_sbe_v1_12.md_statistic_start_date = {}

-- Size: Md Statistic Start Date
lseg_fxmatching_marketdata_sbe_v1_12.md_statistic_start_date.size = 8

-- Parse: Md Statistic Start Date
lseg_fxmatching_marketdata_sbe_v1_12.md_statistic_start_date.parse = TvbRange.le_int64

-- Dissect: Md Statistic Start Date
lseg_fxmatching_marketdata_sbe_v1_12.md_statistic_start_date.dissect = function(buffer, offset, packet, parent)
  local length = lseg_fxmatching_marketdata_sbe_v1_12.md_statistic_start_date.size
  local range = buffer(offset, length)
  local value = lseg_fxmatching_marketdata_sbe_v1_12.md_statistic_start_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.md_statistic_start_date
  if lseg_fxmatching_marketdata_sbe_v1_12.timestamp_format == 3 then field = omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.md_statistic_start_date_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Md Update Action: Market Data update action

lseg_fxmatching_marketdata_sbe_v1_12.md_update_action = {}

-- Size: Md Update Action
lseg_fxmatching_marketdata_sbe_v1_12.md_update_action.size = 1

-- Parse: Md Update Action
lseg_fxmatching_marketdata_sbe_v1_12.md_update_action.parse = TvbRange.int

-- Display: Md Update Action
lseg_fxmatching_marketdata_sbe_v1_12.md_update_action.labels = {
  [0] = "Md Update Action: New (0)",
  [1] = "Md Update Action: Change (1)",
  [2] = "Md Update Action: Delete (2)",
}

lseg_fxmatching_marketdata_sbe_v1_12.md_update_action.display = function(value)
  return lseg_fxmatching_marketdata_sbe_v1_12.md_update_action.labels[value] or "Md Update Action: Unknown("..value..")"
end

-- Dissect: Md Update Action
lseg_fxmatching_marketdata_sbe_v1_12.md_update_action.dissect = function(buffer, offset, packet, parent)
  local length = lseg_fxmatching_marketdata_sbe_v1_12.md_update_action.size
  local range = buffer(offset, length)
  local value = lseg_fxmatching_marketdata_sbe_v1_12.md_update_action.parse(range)
  local display = lseg_fxmatching_marketdata_sbe_v1_12.md_update_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.md_update_action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Millisecond: sss

lseg_fxmatching_marketdata_sbe_v1_12.millisecond = {}

-- Size: Millisecond
lseg_fxmatching_marketdata_sbe_v1_12.millisecond.size = 2

-- Parse: Millisecond
lseg_fxmatching_marketdata_sbe_v1_12.millisecond.parse = TvbRange.le_uint

-- Display: Millisecond
lseg_fxmatching_marketdata_sbe_v1_12.millisecond.display = function(value)
  return "Millisecond: "..value
end

-- Dissect: Millisecond
lseg_fxmatching_marketdata_sbe_v1_12.millisecond.dissect = function(buffer, offset, packet, parent)
  local length = lseg_fxmatching_marketdata_sbe_v1_12.millisecond.size
  local range = buffer(offset, length)
  local value = lseg_fxmatching_marketdata_sbe_v1_12.millisecond.parse(range)
  local display = lseg_fxmatching_marketdata_sbe_v1_12.millisecond.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.millisecond, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Minute: MM

lseg_fxmatching_marketdata_sbe_v1_12.minute = {}

-- Size: Minute
lseg_fxmatching_marketdata_sbe_v1_12.minute.size = 1

-- Parse: Minute
lseg_fxmatching_marketdata_sbe_v1_12.minute.parse = TvbRange.uint

-- Display: Minute
lseg_fxmatching_marketdata_sbe_v1_12.minute.display = function(value)
  return "Minute: "..value
end

-- Dissect: Minute
lseg_fxmatching_marketdata_sbe_v1_12.minute.dissect = function(buffer, offset, packet, parent)
  local length = lseg_fxmatching_marketdata_sbe_v1_12.minute.size
  local range = buffer(offset, length)
  local value = lseg_fxmatching_marketdata_sbe_v1_12.minute.parse(range)
  local display = lseg_fxmatching_marketdata_sbe_v1_12.minute.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.minute, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Month: MM

lseg_fxmatching_marketdata_sbe_v1_12.month = {}

-- Size: Month
lseg_fxmatching_marketdata_sbe_v1_12.month.size = 1

-- Parse: Month
lseg_fxmatching_marketdata_sbe_v1_12.month.parse = TvbRange.uint

-- Display: Month
lseg_fxmatching_marketdata_sbe_v1_12.month.display = function(value)
  return "Month: "..value
end

-- Dissect: Month
lseg_fxmatching_marketdata_sbe_v1_12.month.dissect = function(buffer, offset, packet, parent)
  local length = lseg_fxmatching_marketdata_sbe_v1_12.month.size
  local range = buffer(offset, length)
  local value = lseg_fxmatching_marketdata_sbe_v1_12.month.parse(range)
  local display = lseg_fxmatching_marketdata_sbe_v1_12.month.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.month, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Msg Seq Num: Packet sequence number, unique per channel for packets carrying a business message
-- and reset weekly

lseg_fxmatching_marketdata_sbe_v1_12.msg_seq_num = {}

-- Size: Msg Seq Num
lseg_fxmatching_marketdata_sbe_v1_12.msg_seq_num.size = 8

-- Parse: Msg Seq Num
lseg_fxmatching_marketdata_sbe_v1_12.msg_seq_num.parse = TvbRange.le_uint64

-- Display: Msg Seq Num
lseg_fxmatching_marketdata_sbe_v1_12.msg_seq_num.display = function(value)
  return "Msg Seq Num: "..value
end

-- Dissect: Msg Seq Num
lseg_fxmatching_marketdata_sbe_v1_12.msg_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = lseg_fxmatching_marketdata_sbe_v1_12.msg_seq_num.size
  local range = buffer(offset, length)
  local value = lseg_fxmatching_marketdata_sbe_v1_12.msg_seq_num.parse(range)
  local display = lseg_fxmatching_marketdata_sbe_v1_12.msg_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.msg_seq_num, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- No Trades: Number of trades

lseg_fxmatching_marketdata_sbe_v1_12.no_trades = {}

-- Size: No Trades
lseg_fxmatching_marketdata_sbe_v1_12.no_trades.size = 4

-- Parse: No Trades
lseg_fxmatching_marketdata_sbe_v1_12.no_trades.parse = TvbRange.le_uint

-- Display: No Trades
lseg_fxmatching_marketdata_sbe_v1_12.no_trades.display = function(value)
  return "No Trades: "..value
end

-- Dissect: No Trades
lseg_fxmatching_marketdata_sbe_v1_12.no_trades.dissect = function(buffer, offset, packet, parent)
  local length = lseg_fxmatching_marketdata_sbe_v1_12.no_trades.size
  local range = buffer(offset, length)
  local value = lseg_fxmatching_marketdata_sbe_v1_12.no_trades.parse(range)
  local display = lseg_fxmatching_marketdata_sbe_v1_12.no_trades.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.no_trades, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Num In Group

lseg_fxmatching_marketdata_sbe_v1_12.num_in_group = {}

-- Size: Num In Group
lseg_fxmatching_marketdata_sbe_v1_12.num_in_group.size = 2

-- Parse: Num In Group
lseg_fxmatching_marketdata_sbe_v1_12.num_in_group.parse = TvbRange.le_uint

-- Display: Num In Group
lseg_fxmatching_marketdata_sbe_v1_12.num_in_group.display = function(value)
  return "Num In Group: "..value
end

-- Dissect: Num In Group
lseg_fxmatching_marketdata_sbe_v1_12.num_in_group.dissect = function(buffer, offset, packet, parent)
  local length = lseg_fxmatching_marketdata_sbe_v1_12.num_in_group.size
  local range = buffer(offset, length)
  local value = lseg_fxmatching_marketdata_sbe_v1_12.num_in_group.parse(range)
  local display = lseg_fxmatching_marketdata_sbe_v1_12.num_in_group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.num_in_group, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Numberof Orders

lseg_fxmatching_marketdata_sbe_v1_12.numberof_orders = {}

-- Size: Numberof Orders
lseg_fxmatching_marketdata_sbe_v1_12.numberof_orders.size = 1

-- Parse: Numberof Orders
lseg_fxmatching_marketdata_sbe_v1_12.numberof_orders.parse = TvbRange.uint

-- Display: Numberof Orders
lseg_fxmatching_marketdata_sbe_v1_12.numberof_orders.display = function(value)
  return "Numberof Orders: "..value
end

-- Dissect: Numberof Orders
lseg_fxmatching_marketdata_sbe_v1_12.numberof_orders.dissect = function(buffer, offset, packet, parent)
  local length = lseg_fxmatching_marketdata_sbe_v1_12.numberof_orders.size
  local range = buffer(offset, length)
  local value = lseg_fxmatching_marketdata_sbe_v1_12.numberof_orders.parse(range)
  local display = lseg_fxmatching_marketdata_sbe_v1_12.numberof_orders.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.numberof_orders, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Packet Len: Length of the packet

lseg_fxmatching_marketdata_sbe_v1_12.packet_len = {}

-- Size: Packet Len
lseg_fxmatching_marketdata_sbe_v1_12.packet_len.size = 2

-- Parse: Packet Len
lseg_fxmatching_marketdata_sbe_v1_12.packet_len.parse = TvbRange.le_uint

-- Display: Packet Len
lseg_fxmatching_marketdata_sbe_v1_12.packet_len.display = function(value)
  return "Packet Len: "..value
end

-- Dissect: Packet Len
lseg_fxmatching_marketdata_sbe_v1_12.packet_len.dissect = function(buffer, offset, packet, parent)
  local length = lseg_fxmatching_marketdata_sbe_v1_12.packet_len.size
  local range = buffer(offset, length)
  local value = lseg_fxmatching_marketdata_sbe_v1_12.packet_len.parse(range)
  local display = lseg_fxmatching_marketdata_sbe_v1_12.packet_len.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.packet_len, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Rate Precision: Integer value representing the highest decimal precision used to show prevailing
-- prices in the currency pair specified by Symbol

lseg_fxmatching_marketdata_sbe_v1_12.rate_precision = {}

-- Size: Rate Precision
lseg_fxmatching_marketdata_sbe_v1_12.rate_precision.size = 1

-- Parse: Rate Precision
lseg_fxmatching_marketdata_sbe_v1_12.rate_precision.parse = TvbRange.uint

-- Display: Rate Precision
lseg_fxmatching_marketdata_sbe_v1_12.rate_precision.display = function(value)
  return "Rate Precision: "..value
end

-- Dissect: Rate Precision
lseg_fxmatching_marketdata_sbe_v1_12.rate_precision.dissect = function(buffer, offset, packet, parent)
  local length = lseg_fxmatching_marketdata_sbe_v1_12.rate_precision.size
  local range = buffer(offset, length)
  local value = lseg_fxmatching_marketdata_sbe_v1_12.rate_precision.parse(range)
  local display = lseg_fxmatching_marketdata_sbe_v1_12.rate_precision.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.rate_precision, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Right Dps: The maximum number of permitted right decimal places

lseg_fxmatching_marketdata_sbe_v1_12.right_dps = {}

-- Size: Right Dps
lseg_fxmatching_marketdata_sbe_v1_12.right_dps.size = 1

-- Parse: Right Dps
lseg_fxmatching_marketdata_sbe_v1_12.right_dps.parse = TvbRange.uint

-- Display: Right Dps
lseg_fxmatching_marketdata_sbe_v1_12.right_dps.display = function(value)
  return "Right Dps: "..value
end

-- Dissect: Right Dps
lseg_fxmatching_marketdata_sbe_v1_12.right_dps.dissect = function(buffer, offset, packet, parent)
  local length = lseg_fxmatching_marketdata_sbe_v1_12.right_dps.size
  local range = buffer(offset, length)
  local value = lseg_fxmatching_marketdata_sbe_v1_12.right_dps.parse(range)
  local display = lseg_fxmatching_marketdata_sbe_v1_12.right_dps.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.right_dps, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Schema Id: ID of the system publishing the message

lseg_fxmatching_marketdata_sbe_v1_12.schema_id = {}

-- Size: Schema Id
lseg_fxmatching_marketdata_sbe_v1_12.schema_id.size = 2

-- Parse: Schema Id
lseg_fxmatching_marketdata_sbe_v1_12.schema_id.parse = TvbRange.le_uint

-- Display: Schema Id
lseg_fxmatching_marketdata_sbe_v1_12.schema_id.display = function(value)
  return "Schema Id: "..value
end

-- Dissect: Schema Id
lseg_fxmatching_marketdata_sbe_v1_12.schema_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_fxmatching_marketdata_sbe_v1_12.schema_id.size
  local range = buffer(offset, length)
  local value = lseg_fxmatching_marketdata_sbe_v1_12.schema_id.parse(range)
  local display = lseg_fxmatching_marketdata_sbe_v1_12.schema_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.schema_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Second: SS

lseg_fxmatching_marketdata_sbe_v1_12.second = {}

-- Size: Second
lseg_fxmatching_marketdata_sbe_v1_12.second.size = 1

-- Parse: Second
lseg_fxmatching_marketdata_sbe_v1_12.second.parse = TvbRange.uint

-- Display: Second
lseg_fxmatching_marketdata_sbe_v1_12.second.display = function(value)
  return "Second: "..value
end

-- Dissect: Second
lseg_fxmatching_marketdata_sbe_v1_12.second.dissect = function(buffer, offset, packet, parent)
  local length = lseg_fxmatching_marketdata_sbe_v1_12.second.size
  local range = buffer(offset, length)
  local value = lseg_fxmatching_marketdata_sbe_v1_12.second.parse(range)
  local display = lseg_fxmatching_marketdata_sbe_v1_12.second.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.second, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Id: Instrument ID

lseg_fxmatching_marketdata_sbe_v1_12.security_id = {}

-- Size: Security Id
lseg_fxmatching_marketdata_sbe_v1_12.security_id.size = 4

-- Parse: Security Id
lseg_fxmatching_marketdata_sbe_v1_12.security_id.parse = TvbRange.le_int

-- Display: Security Id
lseg_fxmatching_marketdata_sbe_v1_12.security_id.display = function(value)
  return "Security Id: "..value
end

-- Dissect: Security Id
lseg_fxmatching_marketdata_sbe_v1_12.security_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_fxmatching_marketdata_sbe_v1_12.security_id.size
  local range = buffer(offset, length)
  local value = lseg_fxmatching_marketdata_sbe_v1_12.security_id.parse(range)
  local display = lseg_fxmatching_marketdata_sbe_v1_12.security_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.security_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Id Source

lseg_fxmatching_marketdata_sbe_v1_12.security_id_source = {}

-- Size: Security Id Source
lseg_fxmatching_marketdata_sbe_v1_12.security_id_source.size = 1

-- Parse: Security Id Source
lseg_fxmatching_marketdata_sbe_v1_12.security_id_source.parse = TvbRange.uint

-- Display: Security Id Source
lseg_fxmatching_marketdata_sbe_v1_12.security_id_source.display = function(value)
  return "Security Id Source: "..value
end

-- Dissect: Security Id Source
lseg_fxmatching_marketdata_sbe_v1_12.security_id_source.dissect = function(buffer, offset, packet, parent)
  local length = lseg_fxmatching_marketdata_sbe_v1_12.security_id_source.size
  local range = buffer(offset, length)
  local value = lseg_fxmatching_marketdata_sbe_v1_12.security_id_source.parse(range)
  local display = lseg_fxmatching_marketdata_sbe_v1_12.security_id_source.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.security_id_source, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Type: Indicates type of security

lseg_fxmatching_marketdata_sbe_v1_12.security_type = {}

-- Size: Security Type
lseg_fxmatching_marketdata_sbe_v1_12.security_type.size = 1

-- Parse: Security Type
lseg_fxmatching_marketdata_sbe_v1_12.security_type.parse = TvbRange.int

-- Display: Security Type
lseg_fxmatching_marketdata_sbe_v1_12.security_type.labels = {
  [0] = "Security Type: Fxspot (0)",
  [1] = "Security Type: Fxndf (1)",
  [2] = "Security Type: Fxfwd (2)",
  [3] = "Security Type: Fxswap (3)",
  [4] = "Security Type: Fxnds (4)",
  [127] = "Security Type: Invalid (127)",
}

lseg_fxmatching_marketdata_sbe_v1_12.security_type.display = function(value)
  return lseg_fxmatching_marketdata_sbe_v1_12.security_type.labels[value] or "Security Type: Unknown("..value..")"
end

-- Dissect: Security Type
lseg_fxmatching_marketdata_sbe_v1_12.security_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_fxmatching_marketdata_sbe_v1_12.security_type.size
  local range = buffer(offset, length)
  local value = lseg_fxmatching_marketdata_sbe_v1_12.security_type.parse(range)
  local display = lseg_fxmatching_marketdata_sbe_v1_12.security_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.security_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Update Action

lseg_fxmatching_marketdata_sbe_v1_12.security_update_action = {}

-- Size: Security Update Action
lseg_fxmatching_marketdata_sbe_v1_12.security_update_action.size = 1

-- Display: Security Update Action
lseg_fxmatching_marketdata_sbe_v1_12.security_update_action.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Security Update Action: No Value"
  end

  if value == "A" then
    return "Security Update Action: Add (A)"
  end
  if value == "D" then
    return "Security Update Action: Delete (D)"
  end
  if value == "M" then
    return "Security Update Action: Modify (M)"
  end
  if value == "N" then
    return "Security Update Action: Nochange (N)"
  end

  return "Security Update Action: Unknown("..value..")"
end

-- Dissect: Security Update Action
lseg_fxmatching_marketdata_sbe_v1_12.security_update_action.dissect = function(buffer, offset, packet, parent)
  local length = lseg_fxmatching_marketdata_sbe_v1_12.security_update_action.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = lseg_fxmatching_marketdata_sbe_v1_12.security_update_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.security_update_action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sending Time: Packet sending time

lseg_fxmatching_marketdata_sbe_v1_12.sending_time = {}

-- Size: Sending Time
lseg_fxmatching_marketdata_sbe_v1_12.sending_time.size = 8

-- Parse: Sending Time
lseg_fxmatching_marketdata_sbe_v1_12.sending_time.parse = TvbRange.le_uint64

-- Dissect: Sending Time
lseg_fxmatching_marketdata_sbe_v1_12.sending_time.dissect = function(buffer, offset, packet, parent)
  local length = lseg_fxmatching_marketdata_sbe_v1_12.sending_time.size
  local range = buffer(offset, length)
  local value = lseg_fxmatching_marketdata_sbe_v1_12.sending_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.sending_time
  if lseg_fxmatching_marketdata_sbe_v1_12.timestamp_format == 3 then field = omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.sending_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Instrument sequence number

lseg_fxmatching_marketdata_sbe_v1_12.sequence_number = {}

-- Size: Sequence Number
lseg_fxmatching_marketdata_sbe_v1_12.sequence_number.size = 8

-- Parse: Sequence Number
lseg_fxmatching_marketdata_sbe_v1_12.sequence_number.parse = TvbRange.le_uint64

-- Display: Sequence Number
lseg_fxmatching_marketdata_sbe_v1_12.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
lseg_fxmatching_marketdata_sbe_v1_12.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = lseg_fxmatching_marketdata_sbe_v1_12.sequence_number.size
  local range = buffer(offset, length)
  local value = lseg_fxmatching_marketdata_sbe_v1_12.sequence_number.parse(range)
  local display = lseg_fxmatching_marketdata_sbe_v1_12.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol: Instrument Name or Symbol

lseg_fxmatching_marketdata_sbe_v1_12.symbol = {}

-- Size: Symbol
lseg_fxmatching_marketdata_sbe_v1_12.symbol.size = 16

-- Display: Symbol
lseg_fxmatching_marketdata_sbe_v1_12.symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Symbol: No Value"
  end

  return "Symbol: "..value
end

-- Dissect: Symbol
lseg_fxmatching_marketdata_sbe_v1_12.symbol.dissect = function(buffer, offset, packet, parent)
  local length = lseg_fxmatching_marketdata_sbe_v1_12.symbol.size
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

  local display = lseg_fxmatching_marketdata_sbe_v1_12.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Template Id: Template ID used to encode the message

lseg_fxmatching_marketdata_sbe_v1_12.template_id = {}

-- Size: Template Id
lseg_fxmatching_marketdata_sbe_v1_12.template_id.size = 2

-- Parse: Template Id
lseg_fxmatching_marketdata_sbe_v1_12.template_id.parse = TvbRange.le_uint

-- Display: Template Id
lseg_fxmatching_marketdata_sbe_v1_12.template_id.display = function(value)
  return "Template Id: "..value
end

-- Dissect: Template Id
lseg_fxmatching_marketdata_sbe_v1_12.template_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_fxmatching_marketdata_sbe_v1_12.template_id.size
  local range = buffer(offset, length)
  local value = lseg_fxmatching_marketdata_sbe_v1_12.template_id.parse(range)
  local display = lseg_fxmatching_marketdata_sbe_v1_12.template_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.template_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Transact Time: Start of event processing time in number of nanoseconds since Unix epoch

lseg_fxmatching_marketdata_sbe_v1_12.transact_time = {}

-- Size: Transact Time
lseg_fxmatching_marketdata_sbe_v1_12.transact_time.size = 8

-- Parse: Transact Time
lseg_fxmatching_marketdata_sbe_v1_12.transact_time.parse = TvbRange.le_uint64

-- Dissect: Transact Time
lseg_fxmatching_marketdata_sbe_v1_12.transact_time.dissect = function(buffer, offset, packet, parent)
  local length = lseg_fxmatching_marketdata_sbe_v1_12.transact_time.size
  local range = buffer(offset, length)
  local value = lseg_fxmatching_marketdata_sbe_v1_12.transact_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.transact_time
  if lseg_fxmatching_marketdata_sbe_v1_12.timestamp_format == 3 then field = omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.transact_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Version: Schema version

lseg_fxmatching_marketdata_sbe_v1_12.version = {}

-- Size: Version
lseg_fxmatching_marketdata_sbe_v1_12.version.size = 2

-- Parse: Version
lseg_fxmatching_marketdata_sbe_v1_12.version.parse = TvbRange.le_uint

-- Display: Version
lseg_fxmatching_marketdata_sbe_v1_12.version.display = function(value)
  return "Version: "..value
end

-- Dissect: Version
lseg_fxmatching_marketdata_sbe_v1_12.version.dissect = function(buffer, offset, packet, parent)
  local length = lseg_fxmatching_marketdata_sbe_v1_12.version.size
  local range = buffer(offset, length)
  local value = lseg_fxmatching_marketdata_sbe_v1_12.version.parse(range)
  local display = lseg_fxmatching_marketdata_sbe_v1_12.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.version, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Year: YYYY

lseg_fxmatching_marketdata_sbe_v1_12.year = {}

-- Size: Year
lseg_fxmatching_marketdata_sbe_v1_12.year.size = 2

-- Parse: Year
lseg_fxmatching_marketdata_sbe_v1_12.year.parse = TvbRange.le_uint

-- Display: Year
lseg_fxmatching_marketdata_sbe_v1_12.year.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Year: No Value"
  end

  return "Year: "..value
end

-- Dissect: Year
lseg_fxmatching_marketdata_sbe_v1_12.year.dissect = function(buffer, offset, packet, parent)
  local length = lseg_fxmatching_marketdata_sbe_v1_12.year.size
  local range = buffer(offset, length)
  local value = lseg_fxmatching_marketdata_sbe_v1_12.year.parse(range)
  local display = lseg_fxmatching_marketdata_sbe_v1_12.year.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.year, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Lseg FxMatching MarketData Sbe 1.12
-----------------------------------------------------------------------

-- ***********************************************************************
-- M D Statistic No M D Entries Group: Number of entries in Market Data message

lseg_fxmatching_marketdata_sbe_v1_12.m_d_statistic_no_m_d_entries_group = {}

-- Size: M D Statistic No M D Entries Group
lseg_fxmatching_marketdata_sbe_v1_12.m_d_statistic_no_m_d_entries_group.size =
  lseg_fxmatching_marketdata_sbe_v1_12.md_entry_type.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.transact_time.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.md_entry_px.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.md_entry_size.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.no_trades.size

-- Display: M D Statistic No M D Entries Group
lseg_fxmatching_marketdata_sbe_v1_12.m_d_statistic_no_m_d_entries_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: M D Statistic No M D Entries Group
lseg_fxmatching_marketdata_sbe_v1_12.m_d_statistic_no_m_d_entries_group.fields = function(buffer, offset, packet, parent, m_d_statistic_no_m_d_entries_group_index)
  local index = offset

  -- Implicit M D Statistic No M D Entries Group Index
  if m_d_statistic_no_m_d_entries_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.m_d_statistic_no_m_d_entries_group_index, m_d_statistic_no_m_d_entries_group_index)
    tree.set_generated(iteration)
  end

  -- Md Entry Type: MDEntryType
  index, md_entry_type = lseg_fxmatching_marketdata_sbe_v1_12.md_entry_type.dissect(buffer, index, packet, parent)

  -- Transact Time: TransactTime
  index, transact_time = lseg_fxmatching_marketdata_sbe_v1_12.transact_time.dissect(buffer, index, packet, parent)

  -- Md Entry Px: PriceNull
  index, md_entry_px = lseg_fxmatching_marketdata_sbe_v1_12.md_entry_px.dissect(buffer, index, packet, parent)

  -- Md Entry Size: MDEntrySize
  index, md_entry_size = lseg_fxmatching_marketdata_sbe_v1_12.md_entry_size.dissect(buffer, index, packet, parent)

  -- No Trades: uint32
  index, no_trades = lseg_fxmatching_marketdata_sbe_v1_12.no_trades.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: M D Statistic No M D Entries Group
lseg_fxmatching_marketdata_sbe_v1_12.m_d_statistic_no_m_d_entries_group.dissect = function(buffer, offset, packet, parent, m_d_statistic_no_m_d_entries_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.m_d_statistic_no_m_d_entries_group, buffer(offset, 0))
    local index = lseg_fxmatching_marketdata_sbe_v1_12.m_d_statistic_no_m_d_entries_group.fields(buffer, offset, packet, parent, m_d_statistic_no_m_d_entries_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_fxmatching_marketdata_sbe_v1_12.m_d_statistic_no_m_d_entries_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_fxmatching_marketdata_sbe_v1_12.m_d_statistic_no_m_d_entries_group.fields(buffer, offset, packet, parent, m_d_statistic_no_m_d_entries_group_index)
  end
end

-- ***********************************************************************
-- Group Size: Repeating group dimensions

lseg_fxmatching_marketdata_sbe_v1_12.group_size = {}

-- Size: Group Size
lseg_fxmatching_marketdata_sbe_v1_12.group_size.size =
  lseg_fxmatching_marketdata_sbe_v1_12.block_length.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.num_in_group.size

-- Display: Group Size
lseg_fxmatching_marketdata_sbe_v1_12.group_size.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Group Size
lseg_fxmatching_marketdata_sbe_v1_12.group_size.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Block Length: uint16
  index, block_length = lseg_fxmatching_marketdata_sbe_v1_12.block_length.dissect(buffer, index, packet, parent)

  -- Num In Group: uint16
  index, num_in_group = lseg_fxmatching_marketdata_sbe_v1_12.num_in_group.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Group Size
lseg_fxmatching_marketdata_sbe_v1_12.group_size.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.group_size, buffer(offset, 0))
    local index = lseg_fxmatching_marketdata_sbe_v1_12.group_size.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_fxmatching_marketdata_sbe_v1_12.group_size.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_fxmatching_marketdata_sbe_v1_12.group_size.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- M D Statistic No M D Entries Groups: NoMDEntries Block

lseg_fxmatching_marketdata_sbe_v1_12.m_d_statistic_no_m_d_entries_groups = {}

-- Calculate size of: M D Statistic No M D Entries Groups
lseg_fxmatching_marketdata_sbe_v1_12.m_d_statistic_no_m_d_entries_groups.size = function(buffer, offset)
  local index = 0

  index = index + lseg_fxmatching_marketdata_sbe_v1_12.group_size.size

  -- Calculate field size from count
  local m_d_statistic_no_m_d_entries_group_count = buffer(offset + index - 2, 2):le_uint()
  index = index + m_d_statistic_no_m_d_entries_group_count * 29

  return index
end

-- Display: M D Statistic No M D Entries Groups
lseg_fxmatching_marketdata_sbe_v1_12.m_d_statistic_no_m_d_entries_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: M D Statistic No M D Entries Groups
lseg_fxmatching_marketdata_sbe_v1_12.m_d_statistic_no_m_d_entries_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = lseg_fxmatching_marketdata_sbe_v1_12.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 2, 2):le_uint()

  -- Repeating: M D Statistic No M D Entries Group
  for m_d_statistic_no_m_d_entries_group_index = 1, num_in_group do
    index, m_d_statistic_no_m_d_entries_group = lseg_fxmatching_marketdata_sbe_v1_12.m_d_statistic_no_m_d_entries_group.dissect(buffer, index, packet, parent, m_d_statistic_no_m_d_entries_group_index)
  end

  return index
end

-- Dissect: M D Statistic No M D Entries Groups
lseg_fxmatching_marketdata_sbe_v1_12.m_d_statistic_no_m_d_entries_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.m_d_statistic_no_m_d_entries_groups, buffer(offset, 0))
    local index = lseg_fxmatching_marketdata_sbe_v1_12.m_d_statistic_no_m_d_entries_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_fxmatching_marketdata_sbe_v1_12.m_d_statistic_no_m_d_entries_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_fxmatching_marketdata_sbe_v1_12.m_d_statistic_no_m_d_entries_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Settl Date: Instrument list and definition

lseg_fxmatching_marketdata_sbe_v1_12.settl_date = {}

-- Size: Settl Date
lseg_fxmatching_marketdata_sbe_v1_12.settl_date.size =
  lseg_fxmatching_marketdata_sbe_v1_12.year.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.month.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.day.size

-- Display: Settl Date
lseg_fxmatching_marketdata_sbe_v1_12.settl_date.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Settl Date
lseg_fxmatching_marketdata_sbe_v1_12.settl_date.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Year: uint16
  index, year = lseg_fxmatching_marketdata_sbe_v1_12.year.dissect(buffer, index, packet, parent)

  -- Month: uint8
  index, month = lseg_fxmatching_marketdata_sbe_v1_12.month.dissect(buffer, index, packet, parent)

  -- Day: uint8
  index, day = lseg_fxmatching_marketdata_sbe_v1_12.day.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Settl Date
lseg_fxmatching_marketdata_sbe_v1_12.settl_date.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.settl_date, buffer(offset, 0))
    local index = lseg_fxmatching_marketdata_sbe_v1_12.settl_date.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_fxmatching_marketdata_sbe_v1_12.settl_date.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_fxmatching_marketdata_sbe_v1_12.settl_date.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Md Statistic: Market Data Statistics

lseg_fxmatching_marketdata_sbe_v1_12.md_statistic = {}

-- Calculate size of: Md Statistic
lseg_fxmatching_marketdata_sbe_v1_12.md_statistic.size = function(buffer, offset)
  local index = 0

  index = index + lseg_fxmatching_marketdata_sbe_v1_12.security_id.size

  index = index + lseg_fxmatching_marketdata_sbe_v1_12.last_update_time.size

  index = index + lseg_fxmatching_marketdata_sbe_v1_12.global_seq_num.size

  index = index + lseg_fxmatching_marketdata_sbe_v1_12.settl_date.size

  index = index + lseg_fxmatching_marketdata_sbe_v1_12.md_statistic_start_date.size

  index = index + lseg_fxmatching_marketdata_sbe_v1_12.md_statistic_end_date.size

  index = index + lseg_fxmatching_marketdata_sbe_v1_12.m_d_statistic_no_m_d_entries_groups.size(buffer, offset + index)

  return index
end

-- Display: Md Statistic
lseg_fxmatching_marketdata_sbe_v1_12.md_statistic.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Md Statistic
lseg_fxmatching_marketdata_sbe_v1_12.md_statistic.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Id: SecurityID
  index, security_id = lseg_fxmatching_marketdata_sbe_v1_12.security_id.dissect(buffer, index, packet, parent)

  -- Last Update Time: TransactTime
  index, last_update_time = lseg_fxmatching_marketdata_sbe_v1_12.last_update_time.dissect(buffer, index, packet, parent)

  -- Global Seq Num: GlobalSeqNum
  index, global_seq_num = lseg_fxmatching_marketdata_sbe_v1_12.global_seq_num.dissect(buffer, index, packet, parent)

  -- Settl Date: Struct of 3 fields
  index, settl_date = lseg_fxmatching_marketdata_sbe_v1_12.settl_date.dissect(buffer, index, packet, parent)

  -- Md Statistic Start Date: int64
  index, md_statistic_start_date = lseg_fxmatching_marketdata_sbe_v1_12.md_statistic_start_date.dissect(buffer, index, packet, parent)

  -- Md Statistic End Date: int64
  index, md_statistic_end_date = lseg_fxmatching_marketdata_sbe_v1_12.md_statistic_end_date.dissect(buffer, index, packet, parent)

  -- M D Statistic No M D Entries Groups: Struct of 2 fields
  index, m_d_statistic_no_m_d_entries_groups = lseg_fxmatching_marketdata_sbe_v1_12.m_d_statistic_no_m_d_entries_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Md Statistic
lseg_fxmatching_marketdata_sbe_v1_12.md_statistic.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.md_statistic, buffer(offset, 0))
    local index = lseg_fxmatching_marketdata_sbe_v1_12.md_statistic.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_fxmatching_marketdata_sbe_v1_12.md_statistic.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_fxmatching_marketdata_sbe_v1_12.md_statistic.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Definition Conflation Interval: Instrument list and definition

lseg_fxmatching_marketdata_sbe_v1_12.security_definition_conflation_interval = {}

-- Size: Security Definition Conflation Interval
lseg_fxmatching_marketdata_sbe_v1_12.security_definition_conflation_interval.size =
  lseg_fxmatching_marketdata_sbe_v1_12.hour.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.minute.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.second.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.millisecond.size

-- Display: Security Definition Conflation Interval
lseg_fxmatching_marketdata_sbe_v1_12.security_definition_conflation_interval.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Definition Conflation Interval
lseg_fxmatching_marketdata_sbe_v1_12.security_definition_conflation_interval.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Hour: uint8
  index, hour = lseg_fxmatching_marketdata_sbe_v1_12.hour.dissect(buffer, index, packet, parent)

  -- Minute: uint8
  index, minute = lseg_fxmatching_marketdata_sbe_v1_12.minute.dissect(buffer, index, packet, parent)

  -- Second: uint8
  index, second = lseg_fxmatching_marketdata_sbe_v1_12.second.dissect(buffer, index, packet, parent)

  -- Millisecond: uint16
  index, millisecond = lseg_fxmatching_marketdata_sbe_v1_12.millisecond.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Definition Conflation Interval
lseg_fxmatching_marketdata_sbe_v1_12.security_definition_conflation_interval.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.security_definition_conflation_interval, buffer(offset, 0))
    local index = lseg_fxmatching_marketdata_sbe_v1_12.security_definition_conflation_interval.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_fxmatching_marketdata_sbe_v1_12.security_definition_conflation_interval.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_fxmatching_marketdata_sbe_v1_12.security_definition_conflation_interval.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trades Feed Conflation Interval: Instrument list and definition

lseg_fxmatching_marketdata_sbe_v1_12.trades_feed_conflation_interval = {}

-- Size: Trades Feed Conflation Interval
lseg_fxmatching_marketdata_sbe_v1_12.trades_feed_conflation_interval.size =
  lseg_fxmatching_marketdata_sbe_v1_12.hour.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.minute.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.second.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.millisecond.size

-- Display: Trades Feed Conflation Interval
lseg_fxmatching_marketdata_sbe_v1_12.trades_feed_conflation_interval.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trades Feed Conflation Interval
lseg_fxmatching_marketdata_sbe_v1_12.trades_feed_conflation_interval.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Hour: uint8
  index, hour = lseg_fxmatching_marketdata_sbe_v1_12.hour.dissect(buffer, index, packet, parent)

  -- Minute: uint8
  index, minute = lseg_fxmatching_marketdata_sbe_v1_12.minute.dissect(buffer, index, packet, parent)

  -- Second: uint8
  index, second = lseg_fxmatching_marketdata_sbe_v1_12.second.dissect(buffer, index, packet, parent)

  -- Millisecond: uint16
  index, millisecond = lseg_fxmatching_marketdata_sbe_v1_12.millisecond.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trades Feed Conflation Interval
lseg_fxmatching_marketdata_sbe_v1_12.trades_feed_conflation_interval.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.trades_feed_conflation_interval, buffer(offset, 0))
    local index = lseg_fxmatching_marketdata_sbe_v1_12.trades_feed_conflation_interval.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_fxmatching_marketdata_sbe_v1_12.trades_feed_conflation_interval.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_fxmatching_marketdata_sbe_v1_12.trades_feed_conflation_interval.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Inc Refresh Conflation Interval: Instrument list and definition

lseg_fxmatching_marketdata_sbe_v1_12.inc_refresh_conflation_interval = {}

-- Size: Inc Refresh Conflation Interval
lseg_fxmatching_marketdata_sbe_v1_12.inc_refresh_conflation_interval.size =
  lseg_fxmatching_marketdata_sbe_v1_12.hour.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.minute.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.second.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.millisecond.size

-- Display: Inc Refresh Conflation Interval
lseg_fxmatching_marketdata_sbe_v1_12.inc_refresh_conflation_interval.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Inc Refresh Conflation Interval
lseg_fxmatching_marketdata_sbe_v1_12.inc_refresh_conflation_interval.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Hour: uint8
  index, hour = lseg_fxmatching_marketdata_sbe_v1_12.hour.dissect(buffer, index, packet, parent)

  -- Minute: uint8
  index, minute = lseg_fxmatching_marketdata_sbe_v1_12.minute.dissect(buffer, index, packet, parent)

  -- Second: uint8
  index, second = lseg_fxmatching_marketdata_sbe_v1_12.second.dissect(buffer, index, packet, parent)

  -- Millisecond: uint16
  index, millisecond = lseg_fxmatching_marketdata_sbe_v1_12.millisecond.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Inc Refresh Conflation Interval
lseg_fxmatching_marketdata_sbe_v1_12.inc_refresh_conflation_interval.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.inc_refresh_conflation_interval, buffer(offset, 0))
    local index = lseg_fxmatching_marketdata_sbe_v1_12.inc_refresh_conflation_interval.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_fxmatching_marketdata_sbe_v1_12.inc_refresh_conflation_interval.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_fxmatching_marketdata_sbe_v1_12.inc_refresh_conflation_interval.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Snapshot Conflation Interval: Instrument list and definition

lseg_fxmatching_marketdata_sbe_v1_12.snapshot_conflation_interval = {}

-- Size: Snapshot Conflation Interval
lseg_fxmatching_marketdata_sbe_v1_12.snapshot_conflation_interval.size =
  lseg_fxmatching_marketdata_sbe_v1_12.hour.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.minute.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.second.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.millisecond.size

-- Display: Snapshot Conflation Interval
lseg_fxmatching_marketdata_sbe_v1_12.snapshot_conflation_interval.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Snapshot Conflation Interval
lseg_fxmatching_marketdata_sbe_v1_12.snapshot_conflation_interval.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Hour: uint8
  index, hour = lseg_fxmatching_marketdata_sbe_v1_12.hour.dissect(buffer, index, packet, parent)

  -- Minute: uint8
  index, minute = lseg_fxmatching_marketdata_sbe_v1_12.minute.dissect(buffer, index, packet, parent)

  -- Second: uint8
  index, second = lseg_fxmatching_marketdata_sbe_v1_12.second.dissect(buffer, index, packet, parent)

  -- Millisecond: uint16
  index, millisecond = lseg_fxmatching_marketdata_sbe_v1_12.millisecond.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Snapshot Conflation Interval
lseg_fxmatching_marketdata_sbe_v1_12.snapshot_conflation_interval.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.snapshot_conflation_interval, buffer(offset, 0))
    local index = lseg_fxmatching_marketdata_sbe_v1_12.snapshot_conflation_interval.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_fxmatching_marketdata_sbe_v1_12.snapshot_conflation_interval.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_fxmatching_marketdata_sbe_v1_12.snapshot_conflation_interval.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Definition: Instrument list and definition

lseg_fxmatching_marketdata_sbe_v1_12.security_definition = {}

-- Size: Security Definition
lseg_fxmatching_marketdata_sbe_v1_12.security_definition.size =
  lseg_fxmatching_marketdata_sbe_v1_12.security_update_action.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.last_update_time.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.symbol.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.security_id.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.security_id_source.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.security_type.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.settl_date.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.currency_1.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.currency_2.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.rate_precision.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.left_dps.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.right_dps.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.cls.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.book_depth_price_threshold.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.snapshot_conflation_interval.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.inc_refresh_conflation_interval.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.trades_feed_conflation_interval.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.security_definition_conflation_interval.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.depth_of_book.size

-- Display: Security Definition
lseg_fxmatching_marketdata_sbe_v1_12.security_definition.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Definition
lseg_fxmatching_marketdata_sbe_v1_12.security_definition.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Update Action: SecurityUpdateAction
  index, security_update_action = lseg_fxmatching_marketdata_sbe_v1_12.security_update_action.dissect(buffer, index, packet, parent)

  -- Last Update Time: TransactTime
  index, last_update_time = lseg_fxmatching_marketdata_sbe_v1_12.last_update_time.dissect(buffer, index, packet, parent)

  -- Symbol: Symbol
  index, symbol = lseg_fxmatching_marketdata_sbe_v1_12.symbol.dissect(buffer, index, packet, parent)

  -- Security Id: SecurityID
  index, security_id = lseg_fxmatching_marketdata_sbe_v1_12.security_id.dissect(buffer, index, packet, parent)

  -- Security Id Source: SecurityIDSource
  index, security_id_source = lseg_fxmatching_marketdata_sbe_v1_12.security_id_source.dissect(buffer, index, packet, parent)

  -- Security Type: MarketDataType
  index, security_type = lseg_fxmatching_marketdata_sbe_v1_12.security_type.dissect(buffer, index, packet, parent)

  -- Settl Date: Struct of 3 fields
  index, settl_date = lseg_fxmatching_marketdata_sbe_v1_12.settl_date.dissect(buffer, index, packet, parent)

  -- Currency 1: Currency
  index, currency_1 = lseg_fxmatching_marketdata_sbe_v1_12.currency_1.dissect(buffer, index, packet, parent)

  -- Currency 2: Currency
  index, currency_2 = lseg_fxmatching_marketdata_sbe_v1_12.currency_2.dissect(buffer, index, packet, parent)

  -- Rate Precision: RatePrecision
  index, rate_precision = lseg_fxmatching_marketdata_sbe_v1_12.rate_precision.dissect(buffer, index, packet, parent)

  -- Left Dps: LeftDps
  index, left_dps = lseg_fxmatching_marketdata_sbe_v1_12.left_dps.dissect(buffer, index, packet, parent)

  -- Right Dps: RightDps
  index, right_dps = lseg_fxmatching_marketdata_sbe_v1_12.right_dps.dissect(buffer, index, packet, parent)

  -- Cls: CLS
  index, cls = lseg_fxmatching_marketdata_sbe_v1_12.cls.dissect(buffer, index, packet, parent)

  -- Book Depth Price Threshold: PriceNull
  index, book_depth_price_threshold = lseg_fxmatching_marketdata_sbe_v1_12.book_depth_price_threshold.dissect(buffer, index, packet, parent)

  -- Snapshot Conflation Interval: Struct of 4 fields
  index, snapshot_conflation_interval = lseg_fxmatching_marketdata_sbe_v1_12.snapshot_conflation_interval.dissect(buffer, index, packet, parent)

  -- Inc Refresh Conflation Interval: Struct of 4 fields
  index, inc_refresh_conflation_interval = lseg_fxmatching_marketdata_sbe_v1_12.inc_refresh_conflation_interval.dissect(buffer, index, packet, parent)

  -- Trades Feed Conflation Interval: Struct of 4 fields
  index, trades_feed_conflation_interval = lseg_fxmatching_marketdata_sbe_v1_12.trades_feed_conflation_interval.dissect(buffer, index, packet, parent)

  -- Security Definition Conflation Interval: Struct of 4 fields
  index, security_definition_conflation_interval = lseg_fxmatching_marketdata_sbe_v1_12.security_definition_conflation_interval.dissect(buffer, index, packet, parent)

  -- Depth Of Book: DepthOfBook
  index, depth_of_book = lseg_fxmatching_marketdata_sbe_v1_12.depth_of_book.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Definition
lseg_fxmatching_marketdata_sbe_v1_12.security_definition.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.security_definition, buffer(offset, 0))
    local index = lseg_fxmatching_marketdata_sbe_v1_12.security_definition.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_fxmatching_marketdata_sbe_v1_12.security_definition.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_fxmatching_marketdata_sbe_v1_12.security_definition.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- M D Incremental Refresh Trades No M D Entries Group: Number of entries in Market Data message

lseg_fxmatching_marketdata_sbe_v1_12.m_d_incremental_refresh_trades_no_m_d_entries_group = {}

-- Size: M D Incremental Refresh Trades No M D Entries Group
lseg_fxmatching_marketdata_sbe_v1_12.m_d_incremental_refresh_trades_no_m_d_entries_group.size =
  lseg_fxmatching_marketdata_sbe_v1_12.transact_time.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.settl_date.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.md_entry_px.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.md_entry_size.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.aggressor_side.size

-- Display: M D Incremental Refresh Trades No M D Entries Group
lseg_fxmatching_marketdata_sbe_v1_12.m_d_incremental_refresh_trades_no_m_d_entries_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: M D Incremental Refresh Trades No M D Entries Group
lseg_fxmatching_marketdata_sbe_v1_12.m_d_incremental_refresh_trades_no_m_d_entries_group.fields = function(buffer, offset, packet, parent, m_d_incremental_refresh_trades_no_m_d_entries_group_index)
  local index = offset

  -- Implicit M D Incremental Refresh Trades No M D Entries Group Index
  if m_d_incremental_refresh_trades_no_m_d_entries_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.m_d_incremental_refresh_trades_no_m_d_entries_group_index, m_d_incremental_refresh_trades_no_m_d_entries_group_index)
    tree.set_generated(iteration)
  end

  -- Transact Time: TransactTime
  index, transact_time = lseg_fxmatching_marketdata_sbe_v1_12.transact_time.dissect(buffer, index, packet, parent)

  -- Settl Date: Struct of 3 fields
  index, settl_date = lseg_fxmatching_marketdata_sbe_v1_12.settl_date.dissect(buffer, index, packet, parent)

  -- Md Entry Px: PriceNull
  index, md_entry_px = lseg_fxmatching_marketdata_sbe_v1_12.md_entry_px.dissect(buffer, index, packet, parent)

  -- Md Entry Size: MDEntrySize
  index, md_entry_size = lseg_fxmatching_marketdata_sbe_v1_12.md_entry_size.dissect(buffer, index, packet, parent)

  -- Aggressor Side: AggressorSide
  index, aggressor_side = lseg_fxmatching_marketdata_sbe_v1_12.aggressor_side.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: M D Incremental Refresh Trades No M D Entries Group
lseg_fxmatching_marketdata_sbe_v1_12.m_d_incremental_refresh_trades_no_m_d_entries_group.dissect = function(buffer, offset, packet, parent, m_d_incremental_refresh_trades_no_m_d_entries_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.m_d_incremental_refresh_trades_no_m_d_entries_group, buffer(offset, 0))
    local index = lseg_fxmatching_marketdata_sbe_v1_12.m_d_incremental_refresh_trades_no_m_d_entries_group.fields(buffer, offset, packet, parent, m_d_incremental_refresh_trades_no_m_d_entries_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_fxmatching_marketdata_sbe_v1_12.m_d_incremental_refresh_trades_no_m_d_entries_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_fxmatching_marketdata_sbe_v1_12.m_d_incremental_refresh_trades_no_m_d_entries_group.fields(buffer, offset, packet, parent, m_d_incremental_refresh_trades_no_m_d_entries_group_index)
  end
end

-- ***********************************************************************
-- M D Incremental Refresh Trades No M D Entries Groups: NoMDEntries Block

lseg_fxmatching_marketdata_sbe_v1_12.m_d_incremental_refresh_trades_no_m_d_entries_groups = {}

-- Calculate size of: M D Incremental Refresh Trades No M D Entries Groups
lseg_fxmatching_marketdata_sbe_v1_12.m_d_incremental_refresh_trades_no_m_d_entries_groups.size = function(buffer, offset)
  local index = 0

  index = index + lseg_fxmatching_marketdata_sbe_v1_12.group_size.size

  -- Calculate field size from count
  local m_d_incremental_refresh_trades_no_m_d_entries_group_count = buffer(offset + index - 2, 2):le_uint()
  index = index + m_d_incremental_refresh_trades_no_m_d_entries_group_count * 29

  return index
end

-- Display: M D Incremental Refresh Trades No M D Entries Groups
lseg_fxmatching_marketdata_sbe_v1_12.m_d_incremental_refresh_trades_no_m_d_entries_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: M D Incremental Refresh Trades No M D Entries Groups
lseg_fxmatching_marketdata_sbe_v1_12.m_d_incremental_refresh_trades_no_m_d_entries_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = lseg_fxmatching_marketdata_sbe_v1_12.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 2, 2):le_uint()

  -- Repeating: M D Incremental Refresh Trades No M D Entries Group
  for m_d_incremental_refresh_trades_no_m_d_entries_group_index = 1, num_in_group do
    index, m_d_incremental_refresh_trades_no_m_d_entries_group = lseg_fxmatching_marketdata_sbe_v1_12.m_d_incremental_refresh_trades_no_m_d_entries_group.dissect(buffer, index, packet, parent, m_d_incremental_refresh_trades_no_m_d_entries_group_index)
  end

  return index
end

-- Dissect: M D Incremental Refresh Trades No M D Entries Groups
lseg_fxmatching_marketdata_sbe_v1_12.m_d_incremental_refresh_trades_no_m_d_entries_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.m_d_incremental_refresh_trades_no_m_d_entries_groups, buffer(offset, 0))
    local index = lseg_fxmatching_marketdata_sbe_v1_12.m_d_incremental_refresh_trades_no_m_d_entries_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_fxmatching_marketdata_sbe_v1_12.m_d_incremental_refresh_trades_no_m_d_entries_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_fxmatching_marketdata_sbe_v1_12.m_d_incremental_refresh_trades_no_m_d_entries_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Date: Trade

lseg_fxmatching_marketdata_sbe_v1_12.trade_date = {}

-- Size: Trade Date
lseg_fxmatching_marketdata_sbe_v1_12.trade_date.size =
  lseg_fxmatching_marketdata_sbe_v1_12.year.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.month.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.day.size

-- Display: Trade Date
lseg_fxmatching_marketdata_sbe_v1_12.trade_date.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Date
lseg_fxmatching_marketdata_sbe_v1_12.trade_date.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Year: uint16
  index, year = lseg_fxmatching_marketdata_sbe_v1_12.year.dissect(buffer, index, packet, parent)

  -- Month: uint8
  index, month = lseg_fxmatching_marketdata_sbe_v1_12.month.dissect(buffer, index, packet, parent)

  -- Day: uint8
  index, day = lseg_fxmatching_marketdata_sbe_v1_12.day.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Date
lseg_fxmatching_marketdata_sbe_v1_12.trade_date.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.trade_date, buffer(offset, 0))
    local index = lseg_fxmatching_marketdata_sbe_v1_12.trade_date.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_fxmatching_marketdata_sbe_v1_12.trade_date.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_fxmatching_marketdata_sbe_v1_12.trade_date.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Md Incremental Refresh Trades: Trade

lseg_fxmatching_marketdata_sbe_v1_12.md_incremental_refresh_trades = {}

-- Calculate size of: Md Incremental Refresh Trades
lseg_fxmatching_marketdata_sbe_v1_12.md_incremental_refresh_trades.size = function(buffer, offset)
  local index = 0

  index = index + lseg_fxmatching_marketdata_sbe_v1_12.security_id.size

  index = index + lseg_fxmatching_marketdata_sbe_v1_12.trade_date.size

  index = index + lseg_fxmatching_marketdata_sbe_v1_12.global_seq_num.size

  index = index + lseg_fxmatching_marketdata_sbe_v1_12.m_d_incremental_refresh_trades_no_m_d_entries_groups.size(buffer, offset + index)

  return index
end

-- Display: Md Incremental Refresh Trades
lseg_fxmatching_marketdata_sbe_v1_12.md_incremental_refresh_trades.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Md Incremental Refresh Trades
lseg_fxmatching_marketdata_sbe_v1_12.md_incremental_refresh_trades.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Id: SecurityID
  index, security_id = lseg_fxmatching_marketdata_sbe_v1_12.security_id.dissect(buffer, index, packet, parent)

  -- Trade Date: Struct of 3 fields
  index, trade_date = lseg_fxmatching_marketdata_sbe_v1_12.trade_date.dissect(buffer, index, packet, parent)

  -- Global Seq Num: GlobalSeqNum
  index, global_seq_num = lseg_fxmatching_marketdata_sbe_v1_12.global_seq_num.dissect(buffer, index, packet, parent)

  -- M D Incremental Refresh Trades No M D Entries Groups: Struct of 2 fields
  index, m_d_incremental_refresh_trades_no_m_d_entries_groups = lseg_fxmatching_marketdata_sbe_v1_12.m_d_incremental_refresh_trades_no_m_d_entries_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Md Incremental Refresh Trades
lseg_fxmatching_marketdata_sbe_v1_12.md_incremental_refresh_trades.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.md_incremental_refresh_trades, buffer(offset, 0))
    local index = lseg_fxmatching_marketdata_sbe_v1_12.md_incremental_refresh_trades.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_fxmatching_marketdata_sbe_v1_12.md_incremental_refresh_trades.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_fxmatching_marketdata_sbe_v1_12.md_incremental_refresh_trades.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- M D Incremental Refresh No M D Entries Group: Number of entries in Market Data message

lseg_fxmatching_marketdata_sbe_v1_12.m_d_incremental_refresh_no_m_d_entries_group = {}

-- Size: M D Incremental Refresh No M D Entries Group
lseg_fxmatching_marketdata_sbe_v1_12.m_d_incremental_refresh_no_m_d_entries_group.size =
  lseg_fxmatching_marketdata_sbe_v1_12.md_update_action.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.md_entry_type.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.md_entry_px.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.md_entry_size.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.numberof_orders.size

-- Display: M D Incremental Refresh No M D Entries Group
lseg_fxmatching_marketdata_sbe_v1_12.m_d_incremental_refresh_no_m_d_entries_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: M D Incremental Refresh No M D Entries Group
lseg_fxmatching_marketdata_sbe_v1_12.m_d_incremental_refresh_no_m_d_entries_group.fields = function(buffer, offset, packet, parent, m_d_incremental_refresh_no_m_d_entries_group_index)
  local index = offset

  -- Implicit M D Incremental Refresh No M D Entries Group Index
  if m_d_incremental_refresh_no_m_d_entries_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.m_d_incremental_refresh_no_m_d_entries_group_index, m_d_incremental_refresh_no_m_d_entries_group_index)
    tree.set_generated(iteration)
  end

  -- Md Update Action: MDUpdateAction
  index, md_update_action = lseg_fxmatching_marketdata_sbe_v1_12.md_update_action.dissect(buffer, index, packet, parent)

  -- Md Entry Type: MDEntryType
  index, md_entry_type = lseg_fxmatching_marketdata_sbe_v1_12.md_entry_type.dissect(buffer, index, packet, parent)

  -- Md Entry Px: PriceNull
  index, md_entry_px = lseg_fxmatching_marketdata_sbe_v1_12.md_entry_px.dissect(buffer, index, packet, parent)

  -- Md Entry Size: MDEntrySize
  index, md_entry_size = lseg_fxmatching_marketdata_sbe_v1_12.md_entry_size.dissect(buffer, index, packet, parent)

  -- Numberof Orders: NumberofOrders
  index, numberof_orders = lseg_fxmatching_marketdata_sbe_v1_12.numberof_orders.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: M D Incremental Refresh No M D Entries Group
lseg_fxmatching_marketdata_sbe_v1_12.m_d_incremental_refresh_no_m_d_entries_group.dissect = function(buffer, offset, packet, parent, m_d_incremental_refresh_no_m_d_entries_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.m_d_incremental_refresh_no_m_d_entries_group, buffer(offset, 0))
    local index = lseg_fxmatching_marketdata_sbe_v1_12.m_d_incremental_refresh_no_m_d_entries_group.fields(buffer, offset, packet, parent, m_d_incremental_refresh_no_m_d_entries_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_fxmatching_marketdata_sbe_v1_12.m_d_incremental_refresh_no_m_d_entries_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_fxmatching_marketdata_sbe_v1_12.m_d_incremental_refresh_no_m_d_entries_group.fields(buffer, offset, packet, parent, m_d_incremental_refresh_no_m_d_entries_group_index)
  end
end

-- ***********************************************************************
-- M D Incremental Refresh No M D Entries Groups: NoMDEntries Block

lseg_fxmatching_marketdata_sbe_v1_12.m_d_incremental_refresh_no_m_d_entries_groups = {}

-- Calculate size of: M D Incremental Refresh No M D Entries Groups
lseg_fxmatching_marketdata_sbe_v1_12.m_d_incremental_refresh_no_m_d_entries_groups.size = function(buffer, offset)
  local index = 0

  index = index + lseg_fxmatching_marketdata_sbe_v1_12.group_size.size

  -- Calculate field size from count
  local m_d_incremental_refresh_no_m_d_entries_group_count = buffer(offset + index - 2, 2):le_uint()
  index = index + m_d_incremental_refresh_no_m_d_entries_group_count * 19

  return index
end

-- Display: M D Incremental Refresh No M D Entries Groups
lseg_fxmatching_marketdata_sbe_v1_12.m_d_incremental_refresh_no_m_d_entries_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: M D Incremental Refresh No M D Entries Groups
lseg_fxmatching_marketdata_sbe_v1_12.m_d_incremental_refresh_no_m_d_entries_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = lseg_fxmatching_marketdata_sbe_v1_12.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 2, 2):le_uint()

  -- Repeating: M D Incremental Refresh No M D Entries Group
  for m_d_incremental_refresh_no_m_d_entries_group_index = 1, num_in_group do
    index, m_d_incremental_refresh_no_m_d_entries_group = lseg_fxmatching_marketdata_sbe_v1_12.m_d_incremental_refresh_no_m_d_entries_group.dissect(buffer, index, packet, parent, m_d_incremental_refresh_no_m_d_entries_group_index)
  end

  return index
end

-- Dissect: M D Incremental Refresh No M D Entries Groups
lseg_fxmatching_marketdata_sbe_v1_12.m_d_incremental_refresh_no_m_d_entries_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.m_d_incremental_refresh_no_m_d_entries_groups, buffer(offset, 0))
    local index = lseg_fxmatching_marketdata_sbe_v1_12.m_d_incremental_refresh_no_m_d_entries_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_fxmatching_marketdata_sbe_v1_12.m_d_incremental_refresh_no_m_d_entries_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_fxmatching_marketdata_sbe_v1_12.m_d_incremental_refresh_no_m_d_entries_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Md Incremental Refresh: MDIncrementalRefreshBook

lseg_fxmatching_marketdata_sbe_v1_12.md_incremental_refresh = {}

-- Calculate size of: Md Incremental Refresh
lseg_fxmatching_marketdata_sbe_v1_12.md_incremental_refresh.size = function(buffer, offset)
  local index = 0

  index = index + lseg_fxmatching_marketdata_sbe_v1_12.security_id.size

  index = index + lseg_fxmatching_marketdata_sbe_v1_12.sequence_number.size

  index = index + lseg_fxmatching_marketdata_sbe_v1_12.transact_time.size

  index = index + lseg_fxmatching_marketdata_sbe_v1_12.global_seq_num.size

  index = index + lseg_fxmatching_marketdata_sbe_v1_12.m_d_incremental_refresh_no_m_d_entries_groups.size(buffer, offset + index)

  return index
end

-- Display: Md Incremental Refresh
lseg_fxmatching_marketdata_sbe_v1_12.md_incremental_refresh.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Md Incremental Refresh
lseg_fxmatching_marketdata_sbe_v1_12.md_incremental_refresh.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Id: SecurityID
  index, security_id = lseg_fxmatching_marketdata_sbe_v1_12.security_id.dissect(buffer, index, packet, parent)

  -- Sequence Number: SequenceNumber
  index, sequence_number = lseg_fxmatching_marketdata_sbe_v1_12.sequence_number.dissect(buffer, index, packet, parent)

  -- Transact Time: TransactTime
  index, transact_time = lseg_fxmatching_marketdata_sbe_v1_12.transact_time.dissect(buffer, index, packet, parent)

  -- Global Seq Num: GlobalSeqNum
  index, global_seq_num = lseg_fxmatching_marketdata_sbe_v1_12.global_seq_num.dissect(buffer, index, packet, parent)

  -- M D Incremental Refresh No M D Entries Groups: Struct of 2 fields
  index, m_d_incremental_refresh_no_m_d_entries_groups = lseg_fxmatching_marketdata_sbe_v1_12.m_d_incremental_refresh_no_m_d_entries_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Md Incremental Refresh
lseg_fxmatching_marketdata_sbe_v1_12.md_incremental_refresh.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.md_incremental_refresh, buffer(offset, 0))
    local index = lseg_fxmatching_marketdata_sbe_v1_12.md_incremental_refresh.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_fxmatching_marketdata_sbe_v1_12.md_incremental_refresh.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_fxmatching_marketdata_sbe_v1_12.md_incremental_refresh.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- M D Full Refresh No M D Entries Group: Number of entries in Market Data message

lseg_fxmatching_marketdata_sbe_v1_12.m_d_full_refresh_no_m_d_entries_group = {}

-- Size: M D Full Refresh No M D Entries Group
lseg_fxmatching_marketdata_sbe_v1_12.m_d_full_refresh_no_m_d_entries_group.size =
  lseg_fxmatching_marketdata_sbe_v1_12.md_entry_type.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.md_entry_px.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.md_entry_size.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.numberof_orders.size

-- Display: M D Full Refresh No M D Entries Group
lseg_fxmatching_marketdata_sbe_v1_12.m_d_full_refresh_no_m_d_entries_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: M D Full Refresh No M D Entries Group
lseg_fxmatching_marketdata_sbe_v1_12.m_d_full_refresh_no_m_d_entries_group.fields = function(buffer, offset, packet, parent, m_d_full_refresh_no_m_d_entries_group_index)
  local index = offset

  -- Implicit M D Full Refresh No M D Entries Group Index
  if m_d_full_refresh_no_m_d_entries_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.m_d_full_refresh_no_m_d_entries_group_index, m_d_full_refresh_no_m_d_entries_group_index)
    tree.set_generated(iteration)
  end

  -- Md Entry Type: MDEntryType
  index, md_entry_type = lseg_fxmatching_marketdata_sbe_v1_12.md_entry_type.dissect(buffer, index, packet, parent)

  -- Md Entry Px: PriceNull
  index, md_entry_px = lseg_fxmatching_marketdata_sbe_v1_12.md_entry_px.dissect(buffer, index, packet, parent)

  -- Md Entry Size: MDEntrySize
  index, md_entry_size = lseg_fxmatching_marketdata_sbe_v1_12.md_entry_size.dissect(buffer, index, packet, parent)

  -- Numberof Orders: NumberofOrders
  index, numberof_orders = lseg_fxmatching_marketdata_sbe_v1_12.numberof_orders.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: M D Full Refresh No M D Entries Group
lseg_fxmatching_marketdata_sbe_v1_12.m_d_full_refresh_no_m_d_entries_group.dissect = function(buffer, offset, packet, parent, m_d_full_refresh_no_m_d_entries_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.m_d_full_refresh_no_m_d_entries_group, buffer(offset, 0))
    local index = lseg_fxmatching_marketdata_sbe_v1_12.m_d_full_refresh_no_m_d_entries_group.fields(buffer, offset, packet, parent, m_d_full_refresh_no_m_d_entries_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_fxmatching_marketdata_sbe_v1_12.m_d_full_refresh_no_m_d_entries_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_fxmatching_marketdata_sbe_v1_12.m_d_full_refresh_no_m_d_entries_group.fields(buffer, offset, packet, parent, m_d_full_refresh_no_m_d_entries_group_index)
  end
end

-- ***********************************************************************
-- M D Full Refresh No M D Entries Groups: NoMDEntries Block

lseg_fxmatching_marketdata_sbe_v1_12.m_d_full_refresh_no_m_d_entries_groups = {}

-- Calculate size of: M D Full Refresh No M D Entries Groups
lseg_fxmatching_marketdata_sbe_v1_12.m_d_full_refresh_no_m_d_entries_groups.size = function(buffer, offset)
  local index = 0

  index = index + lseg_fxmatching_marketdata_sbe_v1_12.group_size.size

  -- Calculate field size from count
  local m_d_full_refresh_no_m_d_entries_group_count = buffer(offset + index - 2, 2):le_uint()
  index = index + m_d_full_refresh_no_m_d_entries_group_count * 18

  return index
end

-- Display: M D Full Refresh No M D Entries Groups
lseg_fxmatching_marketdata_sbe_v1_12.m_d_full_refresh_no_m_d_entries_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: M D Full Refresh No M D Entries Groups
lseg_fxmatching_marketdata_sbe_v1_12.m_d_full_refresh_no_m_d_entries_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = lseg_fxmatching_marketdata_sbe_v1_12.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 2, 2):le_uint()

  -- Repeating: M D Full Refresh No M D Entries Group
  for m_d_full_refresh_no_m_d_entries_group_index = 1, num_in_group do
    index, m_d_full_refresh_no_m_d_entries_group = lseg_fxmatching_marketdata_sbe_v1_12.m_d_full_refresh_no_m_d_entries_group.dissect(buffer, index, packet, parent, m_d_full_refresh_no_m_d_entries_group_index)
  end

  return index
end

-- Dissect: M D Full Refresh No M D Entries Groups
lseg_fxmatching_marketdata_sbe_v1_12.m_d_full_refresh_no_m_d_entries_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.m_d_full_refresh_no_m_d_entries_groups, buffer(offset, 0))
    local index = lseg_fxmatching_marketdata_sbe_v1_12.m_d_full_refresh_no_m_d_entries_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_fxmatching_marketdata_sbe_v1_12.m_d_full_refresh_no_m_d_entries_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_fxmatching_marketdata_sbe_v1_12.m_d_full_refresh_no_m_d_entries_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Md Full Refresh

lseg_fxmatching_marketdata_sbe_v1_12.md_full_refresh = {}

-- Calculate size of: Md Full Refresh
lseg_fxmatching_marketdata_sbe_v1_12.md_full_refresh.size = function(buffer, offset)
  local index = 0

  index = index + lseg_fxmatching_marketdata_sbe_v1_12.last_msg_seq_num_processed.size

  index = index + lseg_fxmatching_marketdata_sbe_v1_12.security_id.size

  index = index + lseg_fxmatching_marketdata_sbe_v1_12.sequence_number.size

  index = index + lseg_fxmatching_marketdata_sbe_v1_12.transact_time.size

  index = index + lseg_fxmatching_marketdata_sbe_v1_12.security_type.size

  index = index + lseg_fxmatching_marketdata_sbe_v1_12.global_seq_num.size

  index = index + lseg_fxmatching_marketdata_sbe_v1_12.m_d_full_refresh_no_m_d_entries_groups.size(buffer, offset + index)

  return index
end

-- Display: Md Full Refresh
lseg_fxmatching_marketdata_sbe_v1_12.md_full_refresh.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Md Full Refresh
lseg_fxmatching_marketdata_sbe_v1_12.md_full_refresh.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Last Msg Seq Num Processed: LastMsgSeqNumProcessed
  index, last_msg_seq_num_processed = lseg_fxmatching_marketdata_sbe_v1_12.last_msg_seq_num_processed.dissect(buffer, index, packet, parent)

  -- Security Id: SecurityID
  index, security_id = lseg_fxmatching_marketdata_sbe_v1_12.security_id.dissect(buffer, index, packet, parent)

  -- Sequence Number: SequenceNumber
  index, sequence_number = lseg_fxmatching_marketdata_sbe_v1_12.sequence_number.dissect(buffer, index, packet, parent)

  -- Transact Time: TransactTime
  index, transact_time = lseg_fxmatching_marketdata_sbe_v1_12.transact_time.dissect(buffer, index, packet, parent)

  -- Security Type: MarketDataType
  index, security_type = lseg_fxmatching_marketdata_sbe_v1_12.security_type.dissect(buffer, index, packet, parent)

  -- Global Seq Num: GlobalSeqNum
  index, global_seq_num = lseg_fxmatching_marketdata_sbe_v1_12.global_seq_num.dissect(buffer, index, packet, parent)

  -- M D Full Refresh No M D Entries Groups: Struct of 2 fields
  index, m_d_full_refresh_no_m_d_entries_groups = lseg_fxmatching_marketdata_sbe_v1_12.m_d_full_refresh_no_m_d_entries_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Md Full Refresh
lseg_fxmatching_marketdata_sbe_v1_12.md_full_refresh.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.md_full_refresh, buffer(offset, 0))
    local index = lseg_fxmatching_marketdata_sbe_v1_12.md_full_refresh.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_fxmatching_marketdata_sbe_v1_12.md_full_refresh.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_fxmatching_marketdata_sbe_v1_12.md_full_refresh.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- End Marker: End of Conflation marker

lseg_fxmatching_marketdata_sbe_v1_12.end_marker = {}

-- Display: End Marker
lseg_fxmatching_marketdata_sbe_v1_12.end_marker.display = function(packet, parent, length)
  return "End Marker"
end


-- Dissect: End Marker
lseg_fxmatching_marketdata_sbe_v1_12.end_marker.dissect = function(buffer, offset, packet, parent)
  local display = lseg_fxmatching_marketdata_sbe_v1_12.end_marker.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Admin Heartbeat

lseg_fxmatching_marketdata_sbe_v1_12.admin_heartbeat = {}

-- Display: Admin Heartbeat
lseg_fxmatching_marketdata_sbe_v1_12.admin_heartbeat.display = function(packet, parent, length)
  return "Admin Heartbeat"
end


-- Dissect: Admin Heartbeat
lseg_fxmatching_marketdata_sbe_v1_12.admin_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = lseg_fxmatching_marketdata_sbe_v1_12.admin_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Payload: Branch

lseg_fxmatching_marketdata_sbe_v1_12.payload = {}

-- Dispatch: Payload
lseg_fxmatching_marketdata_sbe_v1_12.payload.dispatch = {
  [10] = lseg_fxmatching_marketdata_sbe_v1_12.admin_heartbeat.dissect,
  [110] = lseg_fxmatching_marketdata_sbe_v1_12.end_marker.dissect,
  [20] = lseg_fxmatching_marketdata_sbe_v1_12.md_full_refresh.dissect,
  [21] = lseg_fxmatching_marketdata_sbe_v1_12.md_incremental_refresh.dissect,
  [111] = lseg_fxmatching_marketdata_sbe_v1_12.md_incremental_refresh_trades.dissect,
  [18] = lseg_fxmatching_marketdata_sbe_v1_12.security_definition.dissect,
  [30] = lseg_fxmatching_marketdata_sbe_v1_12.md_statistic.dissect,
}

-- Dissect: Payload
lseg_fxmatching_marketdata_sbe_v1_12.payload.dissect = function(buffer, offset, packet, parent, template_id)
  local dissect = lseg_fxmatching_marketdata_sbe_v1_12.payload.dispatch[template_id]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Sbe Header: Simple Binary Encoding Header

lseg_fxmatching_marketdata_sbe_v1_12.sbe_header = {}

-- Size: Sbe Header
lseg_fxmatching_marketdata_sbe_v1_12.sbe_header.size =
  lseg_fxmatching_marketdata_sbe_v1_12.block_length.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.template_id.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.schema_id.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.version.size

-- Display: Sbe Header
lseg_fxmatching_marketdata_sbe_v1_12.sbe_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sbe Header
lseg_fxmatching_marketdata_sbe_v1_12.sbe_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Block Length: 2 Byte Unsigned Fixed Width Integer
  index, block_length = lseg_fxmatching_marketdata_sbe_v1_12.block_length.dissect(buffer, index, packet, parent)

  -- Template Id: 2 Byte Unsigned Fixed Width Integer
  index, template_id = lseg_fxmatching_marketdata_sbe_v1_12.template_id.dissect(buffer, index, packet, parent)

  -- Schema Id: 2 Byte Unsigned Fixed Width Integer
  index, schema_id = lseg_fxmatching_marketdata_sbe_v1_12.schema_id.dissect(buffer, index, packet, parent)

  -- Version: 2 Byte Unsigned Fixed Width Integer
  index, version = lseg_fxmatching_marketdata_sbe_v1_12.version.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sbe Header
lseg_fxmatching_marketdata_sbe_v1_12.sbe_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.sbe_header, buffer(offset, 0))
    local index = lseg_fxmatching_marketdata_sbe_v1_12.sbe_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_fxmatching_marketdata_sbe_v1_12.sbe_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_fxmatching_marketdata_sbe_v1_12.sbe_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: Lseg FX Matching Sbe Message

lseg_fxmatching_marketdata_sbe_v1_12.message = {}

-- Calculate size of: Message
lseg_fxmatching_marketdata_sbe_v1_12.message.size = function(buffer, offset)
  local index = 0

  index = index + lseg_fxmatching_marketdata_sbe_v1_12.sbe_header.size

  -- Calculate runtime size of Payload field
  local payload_offset = offset + index
  local payload_type = buffer(payload_offset - 6, 2):le_uint()
  index = index + lseg_fxmatching_marketdata_sbe_v1_12.payload.size(buffer, payload_offset, payload_type)

  return index
end

-- Display: Message
lseg_fxmatching_marketdata_sbe_v1_12.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
lseg_fxmatching_marketdata_sbe_v1_12.message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sbe Header: Struct of 4 fields
  index, sbe_header = lseg_fxmatching_marketdata_sbe_v1_12.sbe_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Template Id
  local template_id = buffer(index - 6, 2):le_uint()

  -- Payload: Runtime Type with 7 branches
  index = lseg_fxmatching_marketdata_sbe_v1_12.payload.dissect(buffer, index, packet, parent, template_id)

  return index
end

-- Dissect: Message
lseg_fxmatching_marketdata_sbe_v1_12.message.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.message, buffer(offset, 0))
    local index = lseg_fxmatching_marketdata_sbe_v1_12.message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_fxmatching_marketdata_sbe_v1_12.message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_fxmatching_marketdata_sbe_v1_12.message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Binary Packet Header: Standard technical header included in all packets sent

lseg_fxmatching_marketdata_sbe_v1_12.binary_packet_header = {}

-- Size: Binary Packet Header
lseg_fxmatching_marketdata_sbe_v1_12.binary_packet_header.size =
  lseg_fxmatching_marketdata_sbe_v1_12.msg_seq_num.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.sending_time.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.hdr_len.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.hdr_ver.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.packet_len.size

-- Display: Binary Packet Header
lseg_fxmatching_marketdata_sbe_v1_12.binary_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Binary Packet Header
lseg_fxmatching_marketdata_sbe_v1_12.binary_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Msg Seq Num: 8 Byte Unsigned Fixed Width Integer
  index, msg_seq_num = lseg_fxmatching_marketdata_sbe_v1_12.msg_seq_num.dissect(buffer, index, packet, parent)

  -- Sending Time: 8 Byte Unsigned Fixed Width Integer
  index, sending_time = lseg_fxmatching_marketdata_sbe_v1_12.sending_time.dissect(buffer, index, packet, parent)

  -- Hdr Len: 1 Byte Unsigned Fixed Width Integer
  index, hdr_len = lseg_fxmatching_marketdata_sbe_v1_12.hdr_len.dissect(buffer, index, packet, parent)

  -- Hdr Ver: 1 Byte Unsigned Fixed Width Integer
  index, hdr_ver = lseg_fxmatching_marketdata_sbe_v1_12.hdr_ver.dissect(buffer, index, packet, parent)

  -- Packet Len: 2 Byte Unsigned Fixed Width Integer
  index, packet_len = lseg_fxmatching_marketdata_sbe_v1_12.packet_len.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Binary Packet Header
lseg_fxmatching_marketdata_sbe_v1_12.binary_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.binary_packet_header, buffer(offset, 0))
    local index = lseg_fxmatching_marketdata_sbe_v1_12.binary_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_fxmatching_marketdata_sbe_v1_12.binary_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_fxmatching_marketdata_sbe_v1_12.binary_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Lseg FX Matching Sbe Udp Packet

lseg_fxmatching_marketdata_sbe_v1_12.packet = {}

-- Verify required size of Udp packet
lseg_fxmatching_marketdata_sbe_v1_12.packet.requiredsize = function(buffer)
  return buffer:len() >= lseg_fxmatching_marketdata_sbe_v1_12.binary_packet_header.size + lseg_fxmatching_marketdata_sbe_v1_12.sbe_header.size
end

-- Dissect Packet
lseg_fxmatching_marketdata_sbe_v1_12.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Binary Packet Header: Struct of 5 fields
  index, binary_packet_header = lseg_fxmatching_marketdata_sbe_v1_12.binary_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency for Message
  local end_of_payload = buffer:len()

  -- Message: Struct of 2 fields
  local message_index = 0
  while index < end_of_payload do
    message_index = message_index + 1
    local start_of_entry = index
    index, message = lseg_fxmatching_marketdata_sbe_v1_12.message.dissect(buffer, index, packet, parent)

    -- Stop where the entry read nothing, which would never reach the end
    if index <= start_of_entry then
      break
    end
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_lseg_fxmatching_marketdata_sbe_v1_12.init()
end

-- Dissector for Lseg FxMatching MarketData Sbe 1.12
function omi_lseg_fxmatching_marketdata_sbe_v1_12.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_lseg_fxmatching_marketdata_sbe_v1_12.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_lseg_fxmatching_marketdata_sbe_v1_12, buffer(), omi_lseg_fxmatching_marketdata_sbe_v1_12.description, "("..buffer:len().." Bytes)")
  return lseg_fxmatching_marketdata_sbe_v1_12.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
lseg_fxmatching_marketdata_sbe_v1_12.packet.fingerprint = function(buffer)
  if buffer:len() < 24 then
    return false
  end

  local template_id = buffer(22, 2):le_uint()

  -- Admin Heartbeat
  if template_id == 10 then
    return true
  end

  -- End Marker
  if template_id == 110 then
    return true
  end

  -- Md Full Refresh
  if template_id == 20 then
    return true
  end

  -- Md Incremental Refresh
  if template_id == 21 then
    return true
  end

  -- Md Incremental Refresh Trades
  if template_id == 111 then
    return true
  end

  -- Security Definition
  if template_id == 18 then
    return true
  end

  -- Md Statistic
  if template_id == 30 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Lseg FxMatching MarketData Sbe 1.12 (Udp)
local function omi_lseg_fxmatching_marketdata_sbe_v1_12_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not lseg_fxmatching_marketdata_sbe_v1_12.packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this udp packet message dispatch
  if not lseg_fxmatching_marketdata_sbe_v1_12.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_lseg_fxmatching_marketdata_sbe_v1_12
  omi_lseg_fxmatching_marketdata_sbe_v1_12.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Lseg FxMatching MarketData Sbe 1.12
omi_lseg_fxmatching_marketdata_sbe_v1_12:register_heuristic("udp", omi_lseg_fxmatching_marketdata_sbe_v1_12_udp_heuristic)

-- Register Lseg FxMatching MarketData Sbe 1.12 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_lseg_fxmatching_marketdata_sbe_v1_12)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: London Stock Exchange
--   Version: 1.12
--   Date: Tuesday, June 30, 2026
--   Specification: LSEG SBE Market Data Interface Spec 1.12.pdf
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
