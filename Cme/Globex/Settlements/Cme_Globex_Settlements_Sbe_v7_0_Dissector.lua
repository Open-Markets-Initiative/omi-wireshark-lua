-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Cme Globex Settlements Sbe 7.0 Protocol
local omi_cme_globex_settlements_sbe_v7_0 = Proto("Omi.Cme.Globex.Settlements.Sbe.v7.0", "Cme Globex Settlements Sbe 7.0")

-- Protocol table
local cme_globex_settlements_sbe_v7_0 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Cme Globex Settlements Sbe 7.0 Fields
omi_cme_globex_settlements_sbe_v7_0.fields.actual = ProtoField.new("Actual", "cme.globex.settlements.sbe.v7.0.actual", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02)
omi_cme_globex_settlements_sbe_v7_0.fields.block_length = ProtoField.new("Block Length", "cme.globex.settlements.sbe.v7.0.blocklength", ftypes.UINT16)
omi_cme_globex_settlements_sbe_v7_0.fields.cabinet = ProtoField.new("Cabinet", "cme.globex.settlements.sbe.v7.0.cabinet", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10)
omi_cme_globex_settlements_sbe_v7_0.fields.cleared_volume = ProtoField.new("Cleared Volume", "cme.globex.settlements.sbe.v7.0.clearedvolume", ftypes.UINT32, nil, nil, nil, "Cleared volume reported for prior trading session referenced in Tag 5796 TradingReferenceDate")
omi_cme_globex_settlements_sbe_v7_0.fields.clearing_product_code = ProtoField.new("Clearing Product Code", "cme.globex.settlements.sbe.v7.0.clearingproductcode", ftypes.STRING)
omi_cme_globex_settlements_sbe_v7_0.fields.day = ProtoField.new("Day", "cme.globex.settlements.sbe.v7.0.day", ftypes.UINT8, nil, nil, nil, "DD")
omi_cme_globex_settlements_sbe_v7_0.fields.encoding_type = ProtoField.new("Encoding Type", "cme.globex.settlements.sbe.v7.0.encodingtype", ftypes.UINT16)
omi_cme_globex_settlements_sbe_v7_0.fields.exponent = ProtoField.new("Exponent", "cme.globex.settlements.sbe.v7.0.exponent", ftypes.INT8)
omi_cme_globex_settlements_sbe_v7_0.fields.final_daily = ProtoField.new("Final Daily", "cme.globex.settlements.sbe.v7.0.finaldaily", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "FinalDaily")
omi_cme_globex_settlements_sbe_v7_0.fields.formatted_last_px = ProtoField.new("Formatted Last Px", "cme.globex.settlements.sbe.v7.0.formattedlastpx", ftypes.STRING, nil, nil, nil, "Number of data blocks")
omi_cme_globex_settlements_sbe_v7_0.fields.group_size = ProtoField.new("Group Size", "cme.globex.settlements.sbe.v7.0.groupsize", ftypes.STRING, nil, nil, nil, "Repeating group dimensions")
omi_cme_globex_settlements_sbe_v7_0.fields.high_px = ProtoField.new("High Px", "cme.globex.settlements.sbe.v7.0.highpx", ftypes.STRING, nil, nil, nil, "Number of data blocks")
omi_cme_globex_settlements_sbe_v7_0.fields.high_px_ind = ProtoField.new("High Px Ind", "cme.globex.settlements.sbe.v7.0.highpxind", ftypes.STRING, nil, nil, nil, "High price origin indicator")
omi_cme_globex_settlements_sbe_v7_0.fields.incremental_refresh_high_low_group = ProtoField.new("Incremental Refresh High Low Group", "cme.globex.settlements.sbe.v7.0.incrementalrefreshhighlowgroup", ftypes.STRING, nil, nil, nil, "Number of data blocks")
omi_cme_globex_settlements_sbe_v7_0.fields.incremental_refresh_high_low_groups = ProtoField.new("Incremental Refresh High Low Groups", "cme.globex.settlements.sbe.v7.0.incrementalrefreshhighlowgroups", ftypes.STRING, nil, nil, nil, "NoMDEntries Block")
omi_cme_globex_settlements_sbe_v7_0.fields.incremental_refresh_settle_group = ProtoField.new("Incremental Refresh Settle Group", "cme.globex.settlements.sbe.v7.0.incrementalrefreshsettlegroup", ftypes.STRING, nil, nil, nil, "Number of data blocks")
omi_cme_globex_settlements_sbe_v7_0.fields.incremental_refresh_settle_groups = ProtoField.new("Incremental Refresh Settle Groups", "cme.globex.settlements.sbe.v7.0.incrementalrefreshsettlegroups", ftypes.STRING, nil, nil, nil, "NoMDEntries Block")
omi_cme_globex_settlements_sbe_v7_0.fields.incremental_refresh_voi_group = ProtoField.new("Incremental Refresh Voi Group", "cme.globex.settlements.sbe.v7.0.incrementalrefreshvoigroup", ftypes.STRING, nil, nil, nil, "Number of data blocks")
omi_cme_globex_settlements_sbe_v7_0.fields.incremental_refresh_voi_groups = ProtoField.new("Incremental Refresh Voi Groups", "cme.globex.settlements.sbe.v7.0.incrementalrefreshvoigroups", ftypes.STRING, nil, nil, nil, "NoMDEntries Block")
omi_cme_globex_settlements_sbe_v7_0.fields.instrument_guid = ProtoField.new("Instrument Guid", "cme.globex.settlements.sbe.v7.0.instrumentguid", ftypes.UINT64, nil, nil, nil, "External unique instrument ID")
omi_cme_globex_settlements_sbe_v7_0.fields.intraday = ProtoField.new("Intraday", "cme.globex.settlements.sbe.v7.0.intraday", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08)
omi_cme_globex_settlements_sbe_v7_0.fields.low_px = ProtoField.new("Low Px", "cme.globex.settlements.sbe.v7.0.lowpx", ftypes.STRING, nil, nil, nil, "Number of data blocks")
omi_cme_globex_settlements_sbe_v7_0.fields.low_px_ind = ProtoField.new("Low Px Ind", "cme.globex.settlements.sbe.v7.0.lowpxind", ftypes.STRING, nil, nil, nil, "Low price origin indicator")
omi_cme_globex_settlements_sbe_v7_0.fields.mantissa = ProtoField.new("Mantissa", "cme.globex.settlements.sbe.v7.0.mantissa", ftypes.INT64)
omi_cme_globex_settlements_sbe_v7_0.fields.maturity_month_year = ProtoField.new("Maturity Month Year", "cme.globex.settlements.sbe.v7.0.maturitymonthyear", ftypes.STRING, nil, nil, nil, "Number of data blocks")
omi_cme_globex_settlements_sbe_v7_0.fields.md_entry_px = ProtoField.new("Md Entry Px", "cme.globex.settlements.sbe.v7.0.mdentrypx", ftypes.DOUBLE, nil, nil, nil, "Price in Globex decimal format. Sent only for the instruments listed on Globex")
omi_cme_globex_settlements_sbe_v7_0.fields.md_entry_type = ProtoField.new("Md Entry Type", "cme.globex.settlements.sbe.v7.0.mdentrytype", ftypes.STRING, nil, nil, nil, "Indicates the type of price")
omi_cme_globex_settlements_sbe_v7_0.fields.md_statistic_desc = ProtoField.new("Md Statistic Desc", "cme.globex.settlements.sbe.v7.0.mdstatisticdesc", ftypes.STRING, nil, nil, nil, "An optional textual description for a statistic")
omi_cme_globex_settlements_sbe_v7_0.fields.md_update_action = ProtoField.new("Md Update Action", "cme.globex.settlements.sbe.v7.0.mdupdateaction", ftypes.UINT8, nil, nil, nil, "Market Data update action")
omi_cme_globex_settlements_sbe_v7_0.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "cme.globex.settlements.sbe.v7.0.messagesequencenumber", ftypes.UINT32, nil, nil, nil, "Packet Sequence Number")
omi_cme_globex_settlements_sbe_v7_0.fields.message_size = ProtoField.new("Message Size", "cme.globex.settlements.sbe.v7.0.messagesize", ftypes.UINT16)
omi_cme_globex_settlements_sbe_v7_0.fields.month = ProtoField.new("Month", "cme.globex.settlements.sbe.v7.0.month", ftypes.UINT8, nil, nil, nil, "MM")
omi_cme_globex_settlements_sbe_v7_0.fields.null_value = ProtoField.new("Null Value", "cme.globex.settlements.sbe.v7.0.nullvalue", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80, "NullValue")
omi_cme_globex_settlements_sbe_v7_0.fields.num_in_group = ProtoField.new("Num In Group", "cme.globex.settlements.sbe.v7.0.numingroup", ftypes.UINT8)
omi_cme_globex_settlements_sbe_v7_0.fields.open_close_settl_flag = ProtoField.new("Open Close Settl Flag", "cme.globex.settlements.sbe.v7.0.openclosesettlflag", ftypes.UINT8, nil, nil, nil, "Estimated vs Actual flag")
omi_cme_globex_settlements_sbe_v7_0.fields.open_interest_qty = ProtoField.new("Open Interest Qty", "cme.globex.settlements.sbe.v7.0.openinterestqty", ftypes.UINT32, nil, nil, nil, "Open interest reported for prior trading session referenced in Tag 5796 TradingReferenceDate")
omi_cme_globex_settlements_sbe_v7_0.fields.packet_sequence_number = ProtoField.new("Packet Sequence Number", "cme.globex.settlements.sbe.v7.0.packetsequencenumber", ftypes.UINT32)
omi_cme_globex_settlements_sbe_v7_0.fields.product_guid = ProtoField.new("Product Guid", "cme.globex.settlements.sbe.v7.0.productguid", ftypes.UINT64)
omi_cme_globex_settlements_sbe_v7_0.fields.put_or_call = ProtoField.new("Put Or Call", "cme.globex.settlements.sbe.v7.0.putorcall", ftypes.UINT8, nil, nil, nil, "Put or call indicator")
omi_cme_globex_settlements_sbe_v7_0.fields.reserved_6_to_7 = ProtoField.new("Reserved 6 To 7", "cme.globex.settlements.sbe.v7.0.reserved6to7", ftypes.UINT8, nil, base.DEC, 0x60, "2 reserved bits")
omi_cme_globex_settlements_sbe_v7_0.fields.rounded = ProtoField.new("Rounded", "cme.globex.settlements.sbe.v7.0.rounded", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04)
omi_cme_globex_settlements_sbe_v7_0.fields.schema_id = ProtoField.new("Schema Id", "cme.globex.settlements.sbe.v7.0.schemaid", ftypes.UINT16)
omi_cme_globex_settlements_sbe_v7_0.fields.security_exchange = ProtoField.new("Security Exchange", "cme.globex.settlements.sbe.v7.0.securityexchange", ftypes.STRING)
omi_cme_globex_settlements_sbe_v7_0.fields.security_id = ProtoField.new("Security Id", "cme.globex.settlements.sbe.v7.0.securityid", ftypes.UINT32)
omi_cme_globex_settlements_sbe_v7_0.fields.security_type = ProtoField.new("Security Type", "cme.globex.settlements.sbe.v7.0.securitytype", ftypes.STRING)
omi_cme_globex_settlements_sbe_v7_0.fields.sending_time_utc = ProtoField.new("Sending Time", "cme.globex.settlements.sbe.v7.0.sendingtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Packet Sending Time")
omi_cme_globex_settlements_sbe_v7_0.fields.sending_time = ProtoField.new("Sending Time", "cme.globex.settlements.sbe.v7.0.sendingtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Packet Sending Time")
omi_cme_globex_settlements_sbe_v7_0.fields.settl_price_type = ProtoField.new("Settl Price Type", "cme.globex.settlements.sbe.v7.0.settlpricetype", ftypes.STRING, nil, nil, nil, "SettlPriceType bit set")
omi_cme_globex_settlements_sbe_v7_0.fields.simple_binary_header = ProtoField.new("Simple Binary Header", "cme.globex.settlements.sbe.v7.0.simplebinaryheader", ftypes.STRING, nil, nil, nil, "Template ID and length of message root")
omi_cme_globex_settlements_sbe_v7_0.fields.strike_price = ProtoField.new("Strike Price", "cme.globex.settlements.sbe.v7.0.strikeprice", ftypes.STRING, nil, nil, nil, "Number of data blocks")
omi_cme_globex_settlements_sbe_v7_0.fields.symbol = ProtoField.new("Symbol", "cme.globex.settlements.sbe.v7.0.symbol", ftypes.STRING, nil, nil, nil, "Contract name, symbol")
omi_cme_globex_settlements_sbe_v7_0.fields.tcp_sending_time = ProtoField.new("Tcp Sending Time", "cme.globex.settlements.sbe.v7.0.tcpsendingtime", ftypes.UINT64, nil, nil, nil, "Packet Sending Time")
omi_cme_globex_settlements_sbe_v7_0.fields.template_id = ProtoField.new("Template Id", "cme.globex.settlements.sbe.v7.0.templateid", ftypes.UINT16)
omi_cme_globex_settlements_sbe_v7_0.fields.trading_reference_date = ProtoField.new("Trading Reference Date", "cme.globex.settlements.sbe.v7.0.tradingreferencedate", ftypes.UINT16, nil, nil, nil, "Business date corresponding to a statistic entry")
omi_cme_globex_settlements_sbe_v7_0.fields.transact_time_utc = ProtoField.new("Transact Time", "cme.globex.settlements.sbe.v7.0.transacttime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Event processing time (UTC), sent in number of nanoseconds since Unix epoch")
omi_cme_globex_settlements_sbe_v7_0.fields.transact_time = ProtoField.new("Transact Time", "cme.globex.settlements.sbe.v7.0.transacttime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Event processing time (UTC), sent in number of nanoseconds since Unix epoch")
omi_cme_globex_settlements_sbe_v7_0.fields.underlying_clearing_product_code = ProtoField.new("Underlying Clearing Product Code", "cme.globex.settlements.sbe.v7.0.underlyingclearingproductcode", ftypes.STRING)
omi_cme_globex_settlements_sbe_v7_0.fields.underlying_maturity_month_year = ProtoField.new("Underlying Maturity Month Year", "cme.globex.settlements.sbe.v7.0.underlyingmaturitymonthyear", ftypes.STRING, nil, nil, nil, "Number of data blocks")
omi_cme_globex_settlements_sbe_v7_0.fields.underlying_product_guid = ProtoField.new("Underlying Product Guid", "cme.globex.settlements.sbe.v7.0.underlyingproductguid", ftypes.UINT64)
omi_cme_globex_settlements_sbe_v7_0.fields.underlying_security_exchange = ProtoField.new("Underlying Security Exchange", "cme.globex.settlements.sbe.v7.0.underlyingsecurityexchange", ftypes.STRING)
omi_cme_globex_settlements_sbe_v7_0.fields.underlying_security_type = ProtoField.new("Underlying Security Type", "cme.globex.settlements.sbe.v7.0.underlyingsecuritytype", ftypes.STRING)
omi_cme_globex_settlements_sbe_v7_0.fields.version = ProtoField.new("Version", "cme.globex.settlements.sbe.v7.0.version", ftypes.UINT16)
omi_cme_globex_settlements_sbe_v7_0.fields.week = ProtoField.new("Week", "cme.globex.settlements.sbe.v7.0.week", ftypes.UINT8, nil, nil, nil, "WW")
omi_cme_globex_settlements_sbe_v7_0.fields.year = ProtoField.new("Year", "cme.globex.settlements.sbe.v7.0.year", ftypes.UINT16, nil, nil, nil, "YYYY")

-- Cme Globex Settlements Sbe 7.0 Framing
omi_cme_globex_settlements_sbe_v7_0.fields.binary_packet_header = ProtoField.new("Binary Packet Header", "cme.globex.settlements.sbe.v7.0.binarypacketheader", ftypes.STRING, nil, nil, nil, "Cme Mdp Packet Header")
omi_cme_globex_settlements_sbe_v7_0.fields.mdp3_message = ProtoField.new("Mdp3 Message", "cme.globex.settlements.sbe.v7.0.mdp3message", ftypes.STRING, nil, nil, nil, "Cme Market Data Message")
omi_cme_globex_settlements_sbe_v7_0.fields.message_header = ProtoField.new("Message Header", "cme.globex.settlements.sbe.v7.0.messageheader", ftypes.STRING, nil, nil, nil, "Message Size followed by the Simple Binary Header")
omi_cme_globex_settlements_sbe_v7_0.fields.tcp_frame = ProtoField.new("Tcp Frame", "cme.globex.settlements.sbe.v7.0.tcpframe", ftypes.STRING, nil, nil, nil, "One technical header framed Cme Sbe message")
omi_cme_globex_settlements_sbe_v7_0.fields.tcp_message = ProtoField.new("Tcp Message", "cme.globex.settlements.sbe.v7.0.tcpmessage", ftypes.STRING, nil, nil, nil, "Cme Market Data Message")
omi_cme_globex_settlements_sbe_v7_0.fields.tcp_packet = ProtoField.new("Tcp Packet", "cme.globex.settlements.sbe.v7.0.tcppacket", ftypes.STRING, nil, nil, nil, "Cme Sbe Tcp Packet")
omi_cme_globex_settlements_sbe_v7_0.fields.technical_header = ProtoField.new("Technical Header", "cme.globex.settlements.sbe.v7.0.technicalheader", ftypes.STRING, nil, nil, nil, "Cme Technical Header")
omi_cme_globex_settlements_sbe_v7_0.fields.udp_packet = ProtoField.new("Udp Packet", "cme.globex.settlements.sbe.v7.0.udppacket", ftypes.STRING, nil, nil, nil, "Cme Mdp Packet")

-- Cme Globex Settlements 7.0 Session Messages
omi_cme_globex_settlements_sbe_v7_0.fields.admin_heartbeat = ProtoField.new("Admin Heartbeat", "cme.globex.settlements.sbe.v7.0.adminheartbeat", ftypes.BYTES, nil, nil, nil, "AdminHeartbeat")

-- Cme Globex Settlements 7.0 Application Messages
omi_cme_globex_settlements_sbe_v7_0.fields.md_incremental_refresh_high_low = ProtoField.new("Md Incremental Refresh High Low", "cme.globex.settlements.sbe.v7.0.mdincrementalrefreshhighlow", ftypes.STRING, nil, nil, nil, "MDIncrementalRefreshHighLow")
omi_cme_globex_settlements_sbe_v7_0.fields.md_incremental_refresh_settle = ProtoField.new("Md Incremental Refresh Settle", "cme.globex.settlements.sbe.v7.0.mdincrementalrefreshsettle", ftypes.STRING, nil, nil, nil, "MDIncrementalRefreshSettle")
omi_cme_globex_settlements_sbe_v7_0.fields.md_incremental_refresh_voi = ProtoField.new("Md Incremental Refresh Voi", "cme.globex.settlements.sbe.v7.0.mdincrementalrefreshvoi", ftypes.STRING, nil, nil, nil, "MDIncrementalRefreshVOI")

-- Cme Globex Settlements Sbe 7.0 Generated Fields
omi_cme_globex_settlements_sbe_v7_0.fields.incremental_refresh_high_low_group_index = ProtoField.new("Incremental Refresh High Low Group Index", "cme.globex.settlements.sbe.v7.0.incrementalrefreshhighlowgroupindex", ftypes.UINT16)
omi_cme_globex_settlements_sbe_v7_0.fields.incremental_refresh_settle_group_index = ProtoField.new("Incremental Refresh Settle Group Index", "cme.globex.settlements.sbe.v7.0.incrementalrefreshsettlegroupindex", ftypes.UINT16)
omi_cme_globex_settlements_sbe_v7_0.fields.incremental_refresh_voi_group_index = ProtoField.new("Incremental Refresh Voi Group Index", "cme.globex.settlements.sbe.v7.0.incrementalrefreshvoigroupindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_cme_globex_settlements_sbe_v7_0.experts.undecoded = ProtoExpert.new("cme.globex.settlements.sbe.v7.0.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_cme_globex_settlements_sbe_v7_0.experts.trailing_bytes = ProtoExpert.new("cme.globex.settlements.sbe.v7.0.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_cme_globex_settlements_sbe_v7_0.experts.message_size_too_small = ProtoExpert.new("cme.globex.settlements.sbe.v7.0.messagesizetoosmall", "Message Size too small to reach the end of its Message Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Cme Globex Settlements Sbe 7.0 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
cme_globex_settlements_sbe_v7_0.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Cme Globex Settlements Sbe 7.0 Element Dissection Options
show.headers = true
show.structs = true
show.repeating_groups = true
show.application_messages = true
show.indexes = true

-- Register Cme Globex Settlements Sbe 7.0 Show Options
omi_cme_globex_settlements_sbe_v7_0.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_cme_globex_settlements_sbe_v7_0.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_cme_globex_settlements_sbe_v7_0.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_cme_globex_settlements_sbe_v7_0.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_cme_globex_settlements_sbe_v7_0.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_cme_globex_settlements_sbe_v7_0.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_cme_globex_settlements_sbe_v7_0.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_cme_globex_settlements_sbe_v7_0.prefs.show_application_messages then
    show.application_messages = omi_cme_globex_settlements_sbe_v7_0.prefs.show_application_messages
  end
  if show.headers ~= omi_cme_globex_settlements_sbe_v7_0.prefs.show_headers then
    show.headers = omi_cme_globex_settlements_sbe_v7_0.prefs.show_headers
  end
  if show.repeating_groups ~= omi_cme_globex_settlements_sbe_v7_0.prefs.show_repeating_groups then
    show.repeating_groups = omi_cme_globex_settlements_sbe_v7_0.prefs.show_repeating_groups
  end
  if show.structs ~= omi_cme_globex_settlements_sbe_v7_0.prefs.show_structs then
    show.structs = omi_cme_globex_settlements_sbe_v7_0.prefs.show_structs
  end
  if show.indexes ~= omi_cme_globex_settlements_sbe_v7_0.prefs.show_indexes then
    show.indexes = omi_cme_globex_settlements_sbe_v7_0.prefs.show_indexes
  end
  if cme_globex_settlements_sbe_v7_0.timestamp_format ~= omi_cme_globex_settlements_sbe_v7_0.prefs.timestamp_format then
    cme_globex_settlements_sbe_v7_0.timestamp_format = omi_cme_globex_settlements_sbe_v7_0.prefs.timestamp_format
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
-- Cme Globex Settlements Sbe 7.0 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Block Length

cme_globex_settlements_sbe_v7_0.block_length = {}

-- Size: Block Length
cme_globex_settlements_sbe_v7_0.block_length.size = 2

-- Parse: Block Length
cme_globex_settlements_sbe_v7_0.block_length.parse = TvbRange.le_uint

-- Display: Block Length
cme_globex_settlements_sbe_v7_0.block_length.display = function(value)
  return "Block Length: "..value
end

-- Dissect: Block Length
cme_globex_settlements_sbe_v7_0.block_length.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_settlements_sbe_v7_0.block_length.size
  local range = buffer(offset, length)
  local value = cme_globex_settlements_sbe_v7_0.block_length.parse(range)
  local display = cme_globex_settlements_sbe_v7_0.block_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.block_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cleared Volume: Cleared volume reported for prior trading session referenced in Tag 5796
-- TradingReferenceDate

cme_globex_settlements_sbe_v7_0.cleared_volume = {}

-- Size: Cleared Volume
cme_globex_settlements_sbe_v7_0.cleared_volume.size = 4

-- Parse: Cleared Volume
cme_globex_settlements_sbe_v7_0.cleared_volume.parse = TvbRange.le_uint

-- Display: Cleared Volume
cme_globex_settlements_sbe_v7_0.cleared_volume.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Cleared Volume: No Value"
  end

  return "Cleared Volume: "..value
end

-- Dissect: Cleared Volume
cme_globex_settlements_sbe_v7_0.cleared_volume.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_settlements_sbe_v7_0.cleared_volume.size
  local range = buffer(offset, length)
  local value = cme_globex_settlements_sbe_v7_0.cleared_volume.parse(range)
  local display = cme_globex_settlements_sbe_v7_0.cleared_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.cleared_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Clearing Product Code

cme_globex_settlements_sbe_v7_0.clearing_product_code = {}

-- Size: Clearing Product Code
cme_globex_settlements_sbe_v7_0.clearing_product_code.size = 12

-- Display: Clearing Product Code
cme_globex_settlements_sbe_v7_0.clearing_product_code.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Clearing Product Code: No Value"
  end

  return "Clearing Product Code: "..value
end

-- Dissect: Clearing Product Code
cme_globex_settlements_sbe_v7_0.clearing_product_code.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_settlements_sbe_v7_0.clearing_product_code.size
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

  local display = cme_globex_settlements_sbe_v7_0.clearing_product_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.clearing_product_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Day: DD

cme_globex_settlements_sbe_v7_0.day = {}

-- Size: Day
cme_globex_settlements_sbe_v7_0.day.size = 1

-- Parse: Day
cme_globex_settlements_sbe_v7_0.day.parse = TvbRange.uint

-- Display: Day
cme_globex_settlements_sbe_v7_0.day.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Day: No Value"
  end

  return "Day: "..value
end

-- Dissect: Day
cme_globex_settlements_sbe_v7_0.day.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_settlements_sbe_v7_0.day.size
  local range = buffer(offset, length)
  local value = cme_globex_settlements_sbe_v7_0.day.parse(range)
  local display = cme_globex_settlements_sbe_v7_0.day.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.day, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Encoding Type

cme_globex_settlements_sbe_v7_0.encoding_type = {}

-- Size: Encoding Type
cme_globex_settlements_sbe_v7_0.encoding_type.size = 2

-- Parse: Encoding Type
cme_globex_settlements_sbe_v7_0.encoding_type.parse = TvbRange.le_uint

-- Display: Encoding Type
cme_globex_settlements_sbe_v7_0.encoding_type.display = function(value)
  if value == 51966 then
    return "Encoding Type: Cme Sbe Message (51966)"
  end

  return "Encoding Type: Unknown("..value..")"
end

-- Dissect: Encoding Type
cme_globex_settlements_sbe_v7_0.encoding_type.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_settlements_sbe_v7_0.encoding_type.size
  local range = buffer(offset, length)
  local value = cme_globex_settlements_sbe_v7_0.encoding_type.parse(range)
  local display = cme_globex_settlements_sbe_v7_0.encoding_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.encoding_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exponent

cme_globex_settlements_sbe_v7_0.exponent = {}

-- Size: Exponent
cme_globex_settlements_sbe_v7_0.exponent.size = 1

-- Parse: Exponent
cme_globex_settlements_sbe_v7_0.exponent.parse = TvbRange.int

-- Display: Exponent
cme_globex_settlements_sbe_v7_0.exponent.display = function(value)
  -- Check if field has value
  if value == -128 then
    return "Exponent: No Value"
  end

  return "Exponent: "..value
end

-- Dissect: Exponent
cme_globex_settlements_sbe_v7_0.exponent.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_settlements_sbe_v7_0.exponent.size
  local range = buffer(offset, length)
  local value = cme_globex_settlements_sbe_v7_0.exponent.parse(range)
  local display = cme_globex_settlements_sbe_v7_0.exponent.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.exponent, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- High Px Ind: High price origin indicator

cme_globex_settlements_sbe_v7_0.high_px_ind = {}

-- Size: High Px Ind
cme_globex_settlements_sbe_v7_0.high_px_ind.size = 1

-- Display: High Px Ind
cme_globex_settlements_sbe_v7_0.high_px_ind.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "High Px Ind: No Value"
  end

  if value == "A" then
    return "High Px Ind: Ask (A)"
  end
  if value == "B" then
    return "High Px Ind: Bid (B)"
  end
  if value == "T" then
    return "High Px Ind: Trade (T)"
  end

  return "High Px Ind: Unknown("..value..")"
end

-- Dissect: High Px Ind
cme_globex_settlements_sbe_v7_0.high_px_ind.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_settlements_sbe_v7_0.high_px_ind.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cme_globex_settlements_sbe_v7_0.high_px_ind.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.high_px_ind, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Guid: External unique instrument ID

cme_globex_settlements_sbe_v7_0.instrument_guid = {}

-- Size: Instrument Guid
cme_globex_settlements_sbe_v7_0.instrument_guid.size = 8

-- Parse: Instrument Guid
cme_globex_settlements_sbe_v7_0.instrument_guid.parse = TvbRange.le_uint64

-- Display: Instrument Guid
cme_globex_settlements_sbe_v7_0.instrument_guid.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Instrument Guid: No Value"
  end

  return "Instrument Guid: "..value
end

-- Dissect: Instrument Guid
cme_globex_settlements_sbe_v7_0.instrument_guid.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_settlements_sbe_v7_0.instrument_guid.size
  local range = buffer(offset, length)
  local value = cme_globex_settlements_sbe_v7_0.instrument_guid.parse(range)
  local display = cme_globex_settlements_sbe_v7_0.instrument_guid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.instrument_guid, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Low Px Ind: Low price origin indicator

cme_globex_settlements_sbe_v7_0.low_px_ind = {}

-- Size: Low Px Ind
cme_globex_settlements_sbe_v7_0.low_px_ind.size = 1

-- Display: Low Px Ind
cme_globex_settlements_sbe_v7_0.low_px_ind.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Low Px Ind: No Value"
  end

  if value == "A" then
    return "Low Px Ind: Ask (A)"
  end
  if value == "B" then
    return "Low Px Ind: Bid (B)"
  end
  if value == "T" then
    return "Low Px Ind: Trade (T)"
  end

  return "Low Px Ind: Unknown("..value..")"
end

-- Dissect: Low Px Ind
cme_globex_settlements_sbe_v7_0.low_px_ind.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_settlements_sbe_v7_0.low_px_ind.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cme_globex_settlements_sbe_v7_0.low_px_ind.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.low_px_ind, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mantissa

cme_globex_settlements_sbe_v7_0.mantissa = {}

-- Size: Mantissa
cme_globex_settlements_sbe_v7_0.mantissa.size = 8

-- Parse: Mantissa
cme_globex_settlements_sbe_v7_0.mantissa.parse = TvbRange.le_int64

-- Display: Mantissa
cme_globex_settlements_sbe_v7_0.mantissa.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Mantissa: No Value"
  end

  return "Mantissa: "..value
end

-- Dissect: Mantissa
cme_globex_settlements_sbe_v7_0.mantissa.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_settlements_sbe_v7_0.mantissa.size
  local range = buffer(offset, length)
  local value = cme_globex_settlements_sbe_v7_0.mantissa.parse(range)
  local display = cme_globex_settlements_sbe_v7_0.mantissa.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.mantissa, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Entry Px: Price in Globex decimal format. Sent only for the instruments listed on Globex

cme_globex_settlements_sbe_v7_0.md_entry_px = {}

-- Size: Md Entry Px
cme_globex_settlements_sbe_v7_0.md_entry_px.size = 8

-- Parse: Md Entry Px
cme_globex_settlements_sbe_v7_0.md_entry_px.parse = TvbRange.le_int64

-- Display: Md Entry Px
cme_globex_settlements_sbe_v7_0.md_entry_px.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return "Md Entry Px: No Value"
  end

  return "Md Entry Px: "..value
end

-- Translate: Md Entry Px
cme_globex_settlements_sbe_v7_0.md_entry_px.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0xFFFFFFFF, 0x7FFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/1000000000
end

-- Dissect: Md Entry Px
cme_globex_settlements_sbe_v7_0.md_entry_px.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_settlements_sbe_v7_0.md_entry_px.size
  local range = buffer(offset, length)
  local raw = cme_globex_settlements_sbe_v7_0.md_entry_px.parse(range)
  local value = cme_globex_settlements_sbe_v7_0.md_entry_px.translate(raw)
  local display = cme_globex_settlements_sbe_v7_0.md_entry_px.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.md_entry_px, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Entry Type: Indicates the type of price

cme_globex_settlements_sbe_v7_0.md_entry_type = {}

-- Size: Md Entry Type
cme_globex_settlements_sbe_v7_0.md_entry_type.size = 1

-- Display: Md Entry Type
cme_globex_settlements_sbe_v7_0.md_entry_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Md Entry Type: No Value"
  end

  return "Md Entry Type: "..value
end

-- Dissect: Md Entry Type
cme_globex_settlements_sbe_v7_0.md_entry_type.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_settlements_sbe_v7_0.md_entry_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cme_globex_settlements_sbe_v7_0.md_entry_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.md_entry_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Statistic Desc: An optional textual description for a statistic

cme_globex_settlements_sbe_v7_0.md_statistic_desc = {}

-- Size: Md Statistic Desc
cme_globex_settlements_sbe_v7_0.md_statistic_desc.size = 40

-- Display: Md Statistic Desc
cme_globex_settlements_sbe_v7_0.md_statistic_desc.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Md Statistic Desc: No Value"
  end

  return "Md Statistic Desc: "..value
end

-- Dissect: Md Statistic Desc
cme_globex_settlements_sbe_v7_0.md_statistic_desc.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_settlements_sbe_v7_0.md_statistic_desc.size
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

  local display = cme_globex_settlements_sbe_v7_0.md_statistic_desc.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.md_statistic_desc, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Update Action: Market Data update action

cme_globex_settlements_sbe_v7_0.md_update_action = {}

-- Size: Md Update Action
cme_globex_settlements_sbe_v7_0.md_update_action.size = 1

-- Parse: Md Update Action
cme_globex_settlements_sbe_v7_0.md_update_action.parse = TvbRange.uint

-- Display: Md Update Action
cme_globex_settlements_sbe_v7_0.md_update_action.labels = {
  [0] = "Md Update Action: New (0)",
  [1] = "Md Update Action: Change (1)",
  [2] = "Md Update Action: Delete (2)",
}

cme_globex_settlements_sbe_v7_0.md_update_action.display = function(value)
  return cme_globex_settlements_sbe_v7_0.md_update_action.labels[value] or "Md Update Action: Unknown("..value..")"
end

-- Dissect: Md Update Action
cme_globex_settlements_sbe_v7_0.md_update_action.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_settlements_sbe_v7_0.md_update_action.size
  local range = buffer(offset, length)
  local value = cme_globex_settlements_sbe_v7_0.md_update_action.parse(range)
  local display = cme_globex_settlements_sbe_v7_0.md_update_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.md_update_action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Sequence Number: Packet Sequence Number

cme_globex_settlements_sbe_v7_0.message_sequence_number = {}

-- Size: Message Sequence Number
cme_globex_settlements_sbe_v7_0.message_sequence_number.size = 4

-- Parse: Message Sequence Number
cme_globex_settlements_sbe_v7_0.message_sequence_number.parse = TvbRange.le_uint

-- Display: Message Sequence Number
cme_globex_settlements_sbe_v7_0.message_sequence_number.display = function(value)
  return "Message Sequence Number: "..value
end

-- Dissect: Message Sequence Number
cme_globex_settlements_sbe_v7_0.message_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_settlements_sbe_v7_0.message_sequence_number.size
  local range = buffer(offset, length)
  local value = cme_globex_settlements_sbe_v7_0.message_sequence_number.parse(range)
  local display = cme_globex_settlements_sbe_v7_0.message_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.message_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Size

cme_globex_settlements_sbe_v7_0.message_size = {}

-- Size: Message Size
cme_globex_settlements_sbe_v7_0.message_size.size = 2

-- Parse: Message Size
cme_globex_settlements_sbe_v7_0.message_size.parse = TvbRange.le_uint

-- Display: Message Size
cme_globex_settlements_sbe_v7_0.message_size.display = function(value)
  return "Message Size: "..value
end

-- Dissect: Message Size
cme_globex_settlements_sbe_v7_0.message_size.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_settlements_sbe_v7_0.message_size.size
  local range = buffer(offset, length)
  local value = cme_globex_settlements_sbe_v7_0.message_size.parse(range)
  local display = cme_globex_settlements_sbe_v7_0.message_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.message_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Month: MM

cme_globex_settlements_sbe_v7_0.month = {}

-- Size: Month
cme_globex_settlements_sbe_v7_0.month.size = 1

-- Parse: Month
cme_globex_settlements_sbe_v7_0.month.parse = TvbRange.uint

-- Display: Month
cme_globex_settlements_sbe_v7_0.month.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Month: No Value"
  end

  return "Month: "..value
end

-- Dissect: Month
cme_globex_settlements_sbe_v7_0.month.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_settlements_sbe_v7_0.month.size
  local range = buffer(offset, length)
  local value = cme_globex_settlements_sbe_v7_0.month.parse(range)
  local display = cme_globex_settlements_sbe_v7_0.month.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.month, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Num In Group

cme_globex_settlements_sbe_v7_0.num_in_group = {}

-- Size: Num In Group
cme_globex_settlements_sbe_v7_0.num_in_group.size = 1

-- Parse: Num In Group
cme_globex_settlements_sbe_v7_0.num_in_group.parse = TvbRange.uint

-- Display: Num In Group
cme_globex_settlements_sbe_v7_0.num_in_group.display = function(value)
  return "Num In Group: "..value
end

-- Dissect: Num In Group
cme_globex_settlements_sbe_v7_0.num_in_group.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_settlements_sbe_v7_0.num_in_group.size
  local range = buffer(offset, length)
  local value = cme_globex_settlements_sbe_v7_0.num_in_group.parse(range)
  local display = cme_globex_settlements_sbe_v7_0.num_in_group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.num_in_group, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Open Close Settl Flag: Estimated vs Actual flag

cme_globex_settlements_sbe_v7_0.open_close_settl_flag = {}

-- Size: Open Close Settl Flag
cme_globex_settlements_sbe_v7_0.open_close_settl_flag.size = 1

-- Parse: Open Close Settl Flag
cme_globex_settlements_sbe_v7_0.open_close_settl_flag.parse = TvbRange.uint

-- Display: Open Close Settl Flag
cme_globex_settlements_sbe_v7_0.open_close_settl_flag.labels = {
  [3] = "Open Close Settl Flag: Estimated (3)",
  [4] = "Open Close Settl Flag: Actual Adjusted (4)",
}

cme_globex_settlements_sbe_v7_0.open_close_settl_flag.display = function(value)
  return cme_globex_settlements_sbe_v7_0.open_close_settl_flag.labels[value] or "Open Close Settl Flag: Unknown("..value..")"
end

-- Dissect: Open Close Settl Flag
cme_globex_settlements_sbe_v7_0.open_close_settl_flag.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_settlements_sbe_v7_0.open_close_settl_flag.size
  local range = buffer(offset, length)
  local value = cme_globex_settlements_sbe_v7_0.open_close_settl_flag.parse(range)
  local display = cme_globex_settlements_sbe_v7_0.open_close_settl_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.open_close_settl_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Open Interest Qty: Open interest reported for prior trading session referenced in Tag 5796
-- TradingReferenceDate

cme_globex_settlements_sbe_v7_0.open_interest_qty = {}

-- Size: Open Interest Qty
cme_globex_settlements_sbe_v7_0.open_interest_qty.size = 4

-- Parse: Open Interest Qty
cme_globex_settlements_sbe_v7_0.open_interest_qty.parse = TvbRange.le_uint

-- Display: Open Interest Qty
cme_globex_settlements_sbe_v7_0.open_interest_qty.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Open Interest Qty: No Value"
  end

  return "Open Interest Qty: "..value
end

-- Dissect: Open Interest Qty
cme_globex_settlements_sbe_v7_0.open_interest_qty.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_settlements_sbe_v7_0.open_interest_qty.size
  local range = buffer(offset, length)
  local value = cme_globex_settlements_sbe_v7_0.open_interest_qty.parse(range)
  local display = cme_globex_settlements_sbe_v7_0.open_interest_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.open_interest_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Packet Sequence Number

cme_globex_settlements_sbe_v7_0.packet_sequence_number = {}

-- Size: Packet Sequence Number
cme_globex_settlements_sbe_v7_0.packet_sequence_number.size = 4

-- Parse: Packet Sequence Number
cme_globex_settlements_sbe_v7_0.packet_sequence_number.parse = TvbRange.le_uint

-- Display: Packet Sequence Number
cme_globex_settlements_sbe_v7_0.packet_sequence_number.display = function(value)
  return "Packet Sequence Number: "..value
end

-- Dissect: Packet Sequence Number
cme_globex_settlements_sbe_v7_0.packet_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_settlements_sbe_v7_0.packet_sequence_number.size
  local range = buffer(offset, length)
  local value = cme_globex_settlements_sbe_v7_0.packet_sequence_number.parse(range)
  local display = cme_globex_settlements_sbe_v7_0.packet_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.packet_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Product Guid

cme_globex_settlements_sbe_v7_0.product_guid = {}

-- Size: Product Guid
cme_globex_settlements_sbe_v7_0.product_guid.size = 8

-- Parse: Product Guid
cme_globex_settlements_sbe_v7_0.product_guid.parse = TvbRange.le_uint64

-- Display: Product Guid
cme_globex_settlements_sbe_v7_0.product_guid.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Product Guid: No Value"
  end

  return "Product Guid: "..value
end

-- Dissect: Product Guid
cme_globex_settlements_sbe_v7_0.product_guid.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_settlements_sbe_v7_0.product_guid.size
  local range = buffer(offset, length)
  local value = cme_globex_settlements_sbe_v7_0.product_guid.parse(range)
  local display = cme_globex_settlements_sbe_v7_0.product_guid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.product_guid, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Put Or Call: Put or call indicator

cme_globex_settlements_sbe_v7_0.put_or_call = {}

-- Size: Put Or Call
cme_globex_settlements_sbe_v7_0.put_or_call.size = 1

-- Parse: Put Or Call
cme_globex_settlements_sbe_v7_0.put_or_call.parse = TvbRange.uint

-- Display: Put Or Call
cme_globex_settlements_sbe_v7_0.put_or_call.display = function(value)
  if value == 255 then
    return "Put Or Call: No Value"
  end
  if value == 0 then
    return "Put Or Call: Put (0)"
  end
  if value == 1 then
    return "Put Or Call: Call (1)"
  end

  return "Put Or Call: Unknown("..value..")"
end

-- Dissect: Put Or Call
cme_globex_settlements_sbe_v7_0.put_or_call.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_settlements_sbe_v7_0.put_or_call.size
  local range = buffer(offset, length)
  local value = cme_globex_settlements_sbe_v7_0.put_or_call.parse(range)
  local display = cme_globex_settlements_sbe_v7_0.put_or_call.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.put_or_call, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Schema Id

cme_globex_settlements_sbe_v7_0.schema_id = {}

-- Size: Schema Id
cme_globex_settlements_sbe_v7_0.schema_id.size = 2

-- Parse: Schema Id
cme_globex_settlements_sbe_v7_0.schema_id.parse = TvbRange.le_uint

-- Display: Schema Id
cme_globex_settlements_sbe_v7_0.schema_id.display = function(value)
  if value == 7 then
    return "Schema Id: Svstreammktdata (7)"
  end

  return "Schema Id: Unknown("..value..")"
end

-- Dissect: Schema Id
cme_globex_settlements_sbe_v7_0.schema_id.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_settlements_sbe_v7_0.schema_id.size
  local range = buffer(offset, length)
  local value = cme_globex_settlements_sbe_v7_0.schema_id.parse(range)
  local display = cme_globex_settlements_sbe_v7_0.schema_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.schema_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Exchange

cme_globex_settlements_sbe_v7_0.security_exchange = {}

-- Size: Security Exchange
cme_globex_settlements_sbe_v7_0.security_exchange.size = 8

-- Display: Security Exchange
cme_globex_settlements_sbe_v7_0.security_exchange.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Security Exchange: No Value"
  end

  return "Security Exchange: "..value
end

-- Dissect: Security Exchange
cme_globex_settlements_sbe_v7_0.security_exchange.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_settlements_sbe_v7_0.security_exchange.size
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

  local display = cme_globex_settlements_sbe_v7_0.security_exchange.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.security_exchange, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Id

cme_globex_settlements_sbe_v7_0.security_id = {}

-- Size: Security Id
cme_globex_settlements_sbe_v7_0.security_id.size = 4

-- Parse: Security Id
cme_globex_settlements_sbe_v7_0.security_id.parse = TvbRange.le_uint

-- Display: Security Id
cme_globex_settlements_sbe_v7_0.security_id.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Security Id: No Value"
  end

  return "Security Id: "..value
end

-- Dissect: Security Id
cme_globex_settlements_sbe_v7_0.security_id.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_settlements_sbe_v7_0.security_id.size
  local range = buffer(offset, length)
  local value = cme_globex_settlements_sbe_v7_0.security_id.parse(range)
  local display = cme_globex_settlements_sbe_v7_0.security_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.security_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Type

cme_globex_settlements_sbe_v7_0.security_type = {}

-- Size: Security Type
cme_globex_settlements_sbe_v7_0.security_type.size = 6

-- Display: Security Type
cme_globex_settlements_sbe_v7_0.security_type.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Security Type: No Value"
  end

  return "Security Type: "..value
end

-- Dissect: Security Type
cme_globex_settlements_sbe_v7_0.security_type.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_settlements_sbe_v7_0.security_type.size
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

  local display = cme_globex_settlements_sbe_v7_0.security_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.security_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sending Time: Packet Sending Time

cme_globex_settlements_sbe_v7_0.sending_time = {}

-- Size: Sending Time
cme_globex_settlements_sbe_v7_0.sending_time.size = 8

-- Parse: Sending Time
cme_globex_settlements_sbe_v7_0.sending_time.parse = TvbRange.le_uint64

-- Dissect: Sending Time
cme_globex_settlements_sbe_v7_0.sending_time.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_settlements_sbe_v7_0.sending_time.size
  local range = buffer(offset, length)
  local value = cme_globex_settlements_sbe_v7_0.sending_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cme_globex_settlements_sbe_v7_0.fields.sending_time
  if cme_globex_settlements_sbe_v7_0.timestamp_format == 3 then field = omi_cme_globex_settlements_sbe_v7_0.fields.sending_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Symbol: Contract name, symbol

cme_globex_settlements_sbe_v7_0.symbol = {}

-- Size: Symbol
cme_globex_settlements_sbe_v7_0.symbol.size = 20

-- Display: Symbol
cme_globex_settlements_sbe_v7_0.symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Symbol: No Value"
  end

  return "Symbol: "..value
end

-- Dissect: Symbol
cme_globex_settlements_sbe_v7_0.symbol.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_settlements_sbe_v7_0.symbol.size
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

  local display = cme_globex_settlements_sbe_v7_0.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tcp Sending Time: Packet Sending Time

cme_globex_settlements_sbe_v7_0.tcp_sending_time = {}

-- Size: Tcp Sending Time
cme_globex_settlements_sbe_v7_0.tcp_sending_time.size = 8

-- Parse: Tcp Sending Time
cme_globex_settlements_sbe_v7_0.tcp_sending_time.parse = TvbRange.le_uint64

-- Display: Tcp Sending Time
cme_globex_settlements_sbe_v7_0.tcp_sending_time.display = function(value)
  return "Tcp Sending Time: "..value
end

-- Dissect: Tcp Sending Time
cme_globex_settlements_sbe_v7_0.tcp_sending_time.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_settlements_sbe_v7_0.tcp_sending_time.size
  local range = buffer(offset, length)
  local value = cme_globex_settlements_sbe_v7_0.tcp_sending_time.parse(range)
  local display = cme_globex_settlements_sbe_v7_0.tcp_sending_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.tcp_sending_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Template Id

cme_globex_settlements_sbe_v7_0.template_id = {}

-- Size: Template Id
cme_globex_settlements_sbe_v7_0.template_id.size = 2

-- Parse: Template Id
cme_globex_settlements_sbe_v7_0.template_id.parse = TvbRange.le_uint

-- Display: Template Id
cme_globex_settlements_sbe_v7_0.template_id.labels = {
  [401] = "Template Id: Md Incremental Refresh Settle (401)",
  [402] = "Template Id: Md Incremental Refresh Voi (402)",
  [403] = "Template Id: Md Incremental Refresh High Low (403)",
  [407] = "Template Id: Admin Heartbeat (407)",
}

cme_globex_settlements_sbe_v7_0.template_id.display = function(value)
  return cme_globex_settlements_sbe_v7_0.template_id.labels[value] or "Template Id: Unknown("..value..")"
end

-- Dissect: Template Id
cme_globex_settlements_sbe_v7_0.template_id.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_settlements_sbe_v7_0.template_id.size
  local range = buffer(offset, length)
  local value = cme_globex_settlements_sbe_v7_0.template_id.parse(range)
  local display = cme_globex_settlements_sbe_v7_0.template_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.template_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Reference Date: Business date corresponding to a statistic entry

cme_globex_settlements_sbe_v7_0.trading_reference_date = {}

-- Size: Trading Reference Date
cme_globex_settlements_sbe_v7_0.trading_reference_date.size = 2

-- Parse: Trading Reference Date
cme_globex_settlements_sbe_v7_0.trading_reference_date.parse = TvbRange.le_uint

-- Display: Trading Reference Date
cme_globex_settlements_sbe_v7_0.trading_reference_date.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Trading Reference Date: No Value"
  end

  return string.format("Trading Reference Date: %s", os.date("!%Y-%m-%d", value * 86400))
end

-- Dissect: Trading Reference Date
cme_globex_settlements_sbe_v7_0.trading_reference_date.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_settlements_sbe_v7_0.trading_reference_date.size
  local range = buffer(offset, length)
  local value = cme_globex_settlements_sbe_v7_0.trading_reference_date.parse(range)
  local display = cme_globex_settlements_sbe_v7_0.trading_reference_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.trading_reference_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Transact Time: Event processing time (UTC), sent in number of nanoseconds since Unix epoch

cme_globex_settlements_sbe_v7_0.transact_time = {}

-- Size: Transact Time
cme_globex_settlements_sbe_v7_0.transact_time.size = 8

-- Parse: Transact Time
cme_globex_settlements_sbe_v7_0.transact_time.parse = TvbRange.le_uint64

-- Dissect: Transact Time
cme_globex_settlements_sbe_v7_0.transact_time.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_settlements_sbe_v7_0.transact_time.size
  local range = buffer(offset, length)
  local value = cme_globex_settlements_sbe_v7_0.transact_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cme_globex_settlements_sbe_v7_0.fields.transact_time
  if cme_globex_settlements_sbe_v7_0.timestamp_format == 3 then field = omi_cme_globex_settlements_sbe_v7_0.fields.transact_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Clearing Product Code

cme_globex_settlements_sbe_v7_0.underlying_clearing_product_code = {}

-- Size: Underlying Clearing Product Code
cme_globex_settlements_sbe_v7_0.underlying_clearing_product_code.size = 12

-- Display: Underlying Clearing Product Code
cme_globex_settlements_sbe_v7_0.underlying_clearing_product_code.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Underlying Clearing Product Code: No Value"
  end

  return "Underlying Clearing Product Code: "..value
end

-- Dissect: Underlying Clearing Product Code
cme_globex_settlements_sbe_v7_0.underlying_clearing_product_code.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_settlements_sbe_v7_0.underlying_clearing_product_code.size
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

  local display = cme_globex_settlements_sbe_v7_0.underlying_clearing_product_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.underlying_clearing_product_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Product Guid

cme_globex_settlements_sbe_v7_0.underlying_product_guid = {}

-- Size: Underlying Product Guid
cme_globex_settlements_sbe_v7_0.underlying_product_guid.size = 8

-- Parse: Underlying Product Guid
cme_globex_settlements_sbe_v7_0.underlying_product_guid.parse = TvbRange.le_uint64

-- Display: Underlying Product Guid
cme_globex_settlements_sbe_v7_0.underlying_product_guid.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Underlying Product Guid: No Value"
  end

  return "Underlying Product Guid: "..value
end

-- Dissect: Underlying Product Guid
cme_globex_settlements_sbe_v7_0.underlying_product_guid.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_settlements_sbe_v7_0.underlying_product_guid.size
  local range = buffer(offset, length)
  local value = cme_globex_settlements_sbe_v7_0.underlying_product_guid.parse(range)
  local display = cme_globex_settlements_sbe_v7_0.underlying_product_guid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.underlying_product_guid, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Security Exchange

cme_globex_settlements_sbe_v7_0.underlying_security_exchange = {}

-- Size: Underlying Security Exchange
cme_globex_settlements_sbe_v7_0.underlying_security_exchange.size = 8

-- Display: Underlying Security Exchange
cme_globex_settlements_sbe_v7_0.underlying_security_exchange.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Underlying Security Exchange: No Value"
  end

  return "Underlying Security Exchange: "..value
end

-- Dissect: Underlying Security Exchange
cme_globex_settlements_sbe_v7_0.underlying_security_exchange.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_settlements_sbe_v7_0.underlying_security_exchange.size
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

  local display = cme_globex_settlements_sbe_v7_0.underlying_security_exchange.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.underlying_security_exchange, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Security Type

cme_globex_settlements_sbe_v7_0.underlying_security_type = {}

-- Size: Underlying Security Type
cme_globex_settlements_sbe_v7_0.underlying_security_type.size = 6

-- Display: Underlying Security Type
cme_globex_settlements_sbe_v7_0.underlying_security_type.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Underlying Security Type: No Value"
  end

  return "Underlying Security Type: "..value
end

-- Dissect: Underlying Security Type
cme_globex_settlements_sbe_v7_0.underlying_security_type.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_settlements_sbe_v7_0.underlying_security_type.size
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

  local display = cme_globex_settlements_sbe_v7_0.underlying_security_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.underlying_security_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Version

cme_globex_settlements_sbe_v7_0.version = {}

-- Size: Version
cme_globex_settlements_sbe_v7_0.version.size = 2

-- Parse: Version
cme_globex_settlements_sbe_v7_0.version.parse = TvbRange.le_uint

-- Display: Version
cme_globex_settlements_sbe_v7_0.version.display = function(value)
  if value == 0 then
    return "Version: 0"
  end

  return "Version: Unknown("..value..")"
end

-- Dissect: Version
cme_globex_settlements_sbe_v7_0.version.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_settlements_sbe_v7_0.version.size
  local range = buffer(offset, length)
  local value = cme_globex_settlements_sbe_v7_0.version.parse(range)
  local display = cme_globex_settlements_sbe_v7_0.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.version, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Week: WW

cme_globex_settlements_sbe_v7_0.week = {}

-- Size: Week
cme_globex_settlements_sbe_v7_0.week.size = 1

-- Parse: Week
cme_globex_settlements_sbe_v7_0.week.parse = TvbRange.uint

-- Display: Week
cme_globex_settlements_sbe_v7_0.week.display = function(value)
  -- Check if field has value
  if value == 255 then
    return "Week: No Value"
  end

  return "Week: "..value
end

-- Dissect: Week
cme_globex_settlements_sbe_v7_0.week.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_settlements_sbe_v7_0.week.size
  local range = buffer(offset, length)
  local value = cme_globex_settlements_sbe_v7_0.week.parse(range)
  local display = cme_globex_settlements_sbe_v7_0.week.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.week, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Year: YYYY

cme_globex_settlements_sbe_v7_0.year = {}

-- Size: Year
cme_globex_settlements_sbe_v7_0.year.size = 2

-- Parse: Year
cme_globex_settlements_sbe_v7_0.year.parse = TvbRange.le_uint

-- Display: Year
cme_globex_settlements_sbe_v7_0.year.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Year: No Value"
  end

  return "Year: "..value
end

-- Dissect: Year
cme_globex_settlements_sbe_v7_0.year.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_settlements_sbe_v7_0.year.size
  local range = buffer(offset, length)
  local value = cme_globex_settlements_sbe_v7_0.year.parse(range)
  local display = cme_globex_settlements_sbe_v7_0.year.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.year, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Cme Globex Settlements Sbe 7.0
-----------------------------------------------------------------------

-- ***********************************************************************
-- Admin Heartbeat

cme_globex_settlements_sbe_v7_0.admin_heartbeat = {}

-- Display: Admin Heartbeat
cme_globex_settlements_sbe_v7_0.admin_heartbeat.display = function(packet, parent, length)
  return "Admin Heartbeat"
end


-- Dissect: Admin Heartbeat
cme_globex_settlements_sbe_v7_0.admin_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = cme_globex_settlements_sbe_v7_0.admin_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- High Px: Number of data blocks

cme_globex_settlements_sbe_v7_0.high_px = {}

-- Size: High Px
cme_globex_settlements_sbe_v7_0.high_px.size =
  cme_globex_settlements_sbe_v7_0.mantissa.size + 
  cme_globex_settlements_sbe_v7_0.exponent.size

-- Display: High Px
cme_globex_settlements_sbe_v7_0.high_px.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: High Px
cme_globex_settlements_sbe_v7_0.high_px.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mantissa: int64
  index, mantissa = cme_globex_settlements_sbe_v7_0.mantissa.dissect(buffer, index, packet, parent)

  -- Exponent: int8
  index, exponent = cme_globex_settlements_sbe_v7_0.exponent.dissect(buffer, index, packet, parent)

  -- Composite value
  local high_px = mantissa:tonumber() * 10 ^ exponent

  -- Null check (composite is null when child is null sentinel)
  if mantissa == Int64(0x00000000, 0x80000000) then high_px = nil end

  return index, high_px
end

-- Dissect: High Px
cme_globex_settlements_sbe_v7_0.high_px.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.high_px, buffer(offset, 0))
    local index, value = cme_globex_settlements_sbe_v7_0.high_px.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_settlements_sbe_v7_0.high_px.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_settlements_sbe_v7_0.high_px.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Low Px: Number of data blocks

cme_globex_settlements_sbe_v7_0.low_px = {}

-- Size: Low Px
cme_globex_settlements_sbe_v7_0.low_px.size =
  cme_globex_settlements_sbe_v7_0.mantissa.size + 
  cme_globex_settlements_sbe_v7_0.exponent.size

-- Display: Low Px
cme_globex_settlements_sbe_v7_0.low_px.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: Low Px
cme_globex_settlements_sbe_v7_0.low_px.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mantissa: int64
  index, mantissa = cme_globex_settlements_sbe_v7_0.mantissa.dissect(buffer, index, packet, parent)

  -- Exponent: int8
  index, exponent = cme_globex_settlements_sbe_v7_0.exponent.dissect(buffer, index, packet, parent)

  -- Composite value
  local low_px = mantissa:tonumber() * 10 ^ exponent

  -- Null check (composite is null when child is null sentinel)
  if mantissa == Int64(0x00000000, 0x80000000) then low_px = nil end

  return index, low_px
end

-- Dissect: Low Px
cme_globex_settlements_sbe_v7_0.low_px.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.low_px, buffer(offset, 0))
    local index, value = cme_globex_settlements_sbe_v7_0.low_px.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_settlements_sbe_v7_0.low_px.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_settlements_sbe_v7_0.low_px.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Underlying Maturity Month Year: Number of data blocks

cme_globex_settlements_sbe_v7_0.underlying_maturity_month_year = {}

-- Size: Underlying Maturity Month Year
cme_globex_settlements_sbe_v7_0.underlying_maturity_month_year.size =
  cme_globex_settlements_sbe_v7_0.year.size + 
  cme_globex_settlements_sbe_v7_0.month.size + 
  cme_globex_settlements_sbe_v7_0.day.size + 
  cme_globex_settlements_sbe_v7_0.week.size

-- Display: Underlying Maturity Month Year
cme_globex_settlements_sbe_v7_0.underlying_maturity_month_year.display = function(packet, parent, year, month, day, week)
  if year == 65535 then
    return "No Value"
  end

  local text = string.format("%04d", year)
  if month ~= 255 then text = text..string.format("-%02d", month) end
  if day ~= 255 then text = text..string.format("-%02d", day) end
  if week ~= 255 then text = text.." week "..week end

  return text
end

-- Dissect Fields: Underlying Maturity Month Year
cme_globex_settlements_sbe_v7_0.underlying_maturity_month_year.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Year: uint16
  index, year = cme_globex_settlements_sbe_v7_0.year.dissect(buffer, index, packet, parent)

  -- Month: uint8
  index, month = cme_globex_settlements_sbe_v7_0.month.dissect(buffer, index, packet, parent)

  -- Day: uint8
  index, day = cme_globex_settlements_sbe_v7_0.day.dissect(buffer, index, packet, parent)

  -- Week: uint8
  index, week = cme_globex_settlements_sbe_v7_0.week.dissect(buffer, index, packet, parent)

  return index, year, month, day, week
end

-- Dissect: Underlying Maturity Month Year
cme_globex_settlements_sbe_v7_0.underlying_maturity_month_year.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.underlying_maturity_month_year, buffer(offset, 0))
    local index, year, month, day, week = cme_globex_settlements_sbe_v7_0.underlying_maturity_month_year.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_settlements_sbe_v7_0.underlying_maturity_month_year.display(packet, parent, year, month, day, week)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_settlements_sbe_v7_0.underlying_maturity_month_year.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Strike Price: Number of data blocks

cme_globex_settlements_sbe_v7_0.strike_price = {}

-- Size: Strike Price
cme_globex_settlements_sbe_v7_0.strike_price.size =
  cme_globex_settlements_sbe_v7_0.mantissa.size + 
  cme_globex_settlements_sbe_v7_0.exponent.size

-- Display: Strike Price
cme_globex_settlements_sbe_v7_0.strike_price.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: Strike Price
cme_globex_settlements_sbe_v7_0.strike_price.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mantissa: int64
  index, mantissa = cme_globex_settlements_sbe_v7_0.mantissa.dissect(buffer, index, packet, parent)

  -- Exponent: int8
  index, exponent = cme_globex_settlements_sbe_v7_0.exponent.dissect(buffer, index, packet, parent)

  -- Composite value
  local strike_price = mantissa:tonumber() * 10 ^ exponent

  -- Null check (composite is null when child is null sentinel)
  if mantissa == Int64(0x00000000, 0x80000000) then strike_price = nil end

  return index, strike_price
end

-- Dissect: Strike Price
cme_globex_settlements_sbe_v7_0.strike_price.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.strike_price, buffer(offset, 0))
    local index, value = cme_globex_settlements_sbe_v7_0.strike_price.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_settlements_sbe_v7_0.strike_price.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_settlements_sbe_v7_0.strike_price.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Maturity Month Year: Number of data blocks

cme_globex_settlements_sbe_v7_0.maturity_month_year = {}

-- Size: Maturity Month Year
cme_globex_settlements_sbe_v7_0.maturity_month_year.size =
  cme_globex_settlements_sbe_v7_0.year.size + 
  cme_globex_settlements_sbe_v7_0.month.size + 
  cme_globex_settlements_sbe_v7_0.day.size + 
  cme_globex_settlements_sbe_v7_0.week.size

-- Display: Maturity Month Year
cme_globex_settlements_sbe_v7_0.maturity_month_year.display = function(packet, parent, year, month, day, week)
  if year == 65535 then
    return "No Value"
  end

  local text = string.format("%04d", year)
  if month ~= 255 then text = text..string.format("-%02d", month) end
  if day ~= 255 then text = text..string.format("-%02d", day) end
  if week ~= 255 then text = text.." week "..week end

  return text
end

-- Dissect Fields: Maturity Month Year
cme_globex_settlements_sbe_v7_0.maturity_month_year.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Year: uint16
  index, year = cme_globex_settlements_sbe_v7_0.year.dissect(buffer, index, packet, parent)

  -- Month: uint8
  index, month = cme_globex_settlements_sbe_v7_0.month.dissect(buffer, index, packet, parent)

  -- Day: uint8
  index, day = cme_globex_settlements_sbe_v7_0.day.dissect(buffer, index, packet, parent)

  -- Week: uint8
  index, week = cme_globex_settlements_sbe_v7_0.week.dissect(buffer, index, packet, parent)

  return index, year, month, day, week
end

-- Dissect: Maturity Month Year
cme_globex_settlements_sbe_v7_0.maturity_month_year.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.maturity_month_year, buffer(offset, 0))
    local index, year, month, day, week = cme_globex_settlements_sbe_v7_0.maturity_month_year.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_settlements_sbe_v7_0.maturity_month_year.display(packet, parent, year, month, day, week)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_settlements_sbe_v7_0.maturity_month_year.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Incremental Refresh High Low Group: Number of data blocks

cme_globex_settlements_sbe_v7_0.incremental_refresh_high_low_group = {}

-- Size: Incremental Refresh High Low Group
cme_globex_settlements_sbe_v7_0.incremental_refresh_high_low_group.size =
  cme_globex_settlements_sbe_v7_0.product_guid.size + 
  cme_globex_settlements_sbe_v7_0.clearing_product_code.size + 
  cme_globex_settlements_sbe_v7_0.security_type.size + 
  cme_globex_settlements_sbe_v7_0.security_exchange.size + 
  cme_globex_settlements_sbe_v7_0.maturity_month_year.size + 
  cme_globex_settlements_sbe_v7_0.put_or_call.size + 
  cme_globex_settlements_sbe_v7_0.strike_price.size + 
  cme_globex_settlements_sbe_v7_0.underlying_product_guid.size + 
  cme_globex_settlements_sbe_v7_0.underlying_clearing_product_code.size + 
  cme_globex_settlements_sbe_v7_0.underlying_security_type.size + 
  cme_globex_settlements_sbe_v7_0.underlying_security_exchange.size + 
  cme_globex_settlements_sbe_v7_0.underlying_maturity_month_year.size + 
  cme_globex_settlements_sbe_v7_0.symbol.size + 
  cme_globex_settlements_sbe_v7_0.instrument_guid.size + 
  cme_globex_settlements_sbe_v7_0.security_id.size + 
  cme_globex_settlements_sbe_v7_0.low_px.size + 
  cme_globex_settlements_sbe_v7_0.low_px_ind.size + 
  cme_globex_settlements_sbe_v7_0.high_px.size + 
  cme_globex_settlements_sbe_v7_0.high_px_ind.size + 
  cme_globex_settlements_sbe_v7_0.trading_reference_date.size

-- Display: Incremental Refresh High Low Group
cme_globex_settlements_sbe_v7_0.incremental_refresh_high_low_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Incremental Refresh High Low Group
cme_globex_settlements_sbe_v7_0.incremental_refresh_high_low_group.fields = function(buffer, offset, packet, parent, incremental_refresh_high_low_group_index)
  local index = offset

  -- Implicit Incremental Refresh High Low Group Index
  if incremental_refresh_high_low_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.incremental_refresh_high_low_group_index, incremental_refresh_high_low_group_index)
    tree.set_generated(iteration)
  end

  -- Product Guid: uInt64NULL
  index, product_guid = cme_globex_settlements_sbe_v7_0.product_guid.dissect(buffer, index, packet, parent)

  -- Clearing Product Code: String12
  index, clearing_product_code = cme_globex_settlements_sbe_v7_0.clearing_product_code.dissect(buffer, index, packet, parent)

  -- Security Type: SecurityType
  index, security_type = cme_globex_settlements_sbe_v7_0.security_type.dissect(buffer, index, packet, parent)

  -- Security Exchange: Exchange
  index, security_exchange = cme_globex_settlements_sbe_v7_0.security_exchange.dissect(buffer, index, packet, parent)

  -- Maturity Month Year: Struct of 4 fields
  index, maturity_month_year = cme_globex_settlements_sbe_v7_0.maturity_month_year.dissect(buffer, index, packet, parent)

  -- Put Or Call: PutOrCall
  index, put_or_call = cme_globex_settlements_sbe_v7_0.put_or_call.dissect(buffer, index, packet, parent)

  -- Strike Price: Struct of 2 fields
  index, strike_price = cme_globex_settlements_sbe_v7_0.strike_price.dissect(buffer, index, packet, parent)

  -- Underlying Product Guid: uInt64NULL
  index, underlying_product_guid = cme_globex_settlements_sbe_v7_0.underlying_product_guid.dissect(buffer, index, packet, parent)

  -- Underlying Clearing Product Code: String12
  index, underlying_clearing_product_code = cme_globex_settlements_sbe_v7_0.underlying_clearing_product_code.dissect(buffer, index, packet, parent)

  -- Underlying Security Type: SecurityType
  index, underlying_security_type = cme_globex_settlements_sbe_v7_0.underlying_security_type.dissect(buffer, index, packet, parent)

  -- Underlying Security Exchange: Exchange
  index, underlying_security_exchange = cme_globex_settlements_sbe_v7_0.underlying_security_exchange.dissect(buffer, index, packet, parent)

  -- Underlying Maturity Month Year: Struct of 4 fields
  index, underlying_maturity_month_year = cme_globex_settlements_sbe_v7_0.underlying_maturity_month_year.dissect(buffer, index, packet, parent)

  -- Symbol: Symbol
  index, symbol = cme_globex_settlements_sbe_v7_0.symbol.dissect(buffer, index, packet, parent)

  -- Instrument Guid: uInt64NULL
  index, instrument_guid = cme_globex_settlements_sbe_v7_0.instrument_guid.dissect(buffer, index, packet, parent)

  -- Security Id: uInt32NULL
  index, security_id = cme_globex_settlements_sbe_v7_0.security_id.dissect(buffer, index, packet, parent)

  -- Low Px: Struct of 2 fields
  index, low_px = cme_globex_settlements_sbe_v7_0.low_px.dissect(buffer, index, packet, parent)

  -- Low Px Ind: PxInd
  index, low_px_ind = cme_globex_settlements_sbe_v7_0.low_px_ind.dissect(buffer, index, packet, parent)

  -- High Px: Struct of 2 fields
  index, high_px = cme_globex_settlements_sbe_v7_0.high_px.dissect(buffer, index, packet, parent)

  -- High Px Ind: PxInd
  index, high_px_ind = cme_globex_settlements_sbe_v7_0.high_px_ind.dissect(buffer, index, packet, parent)

  -- Trading Reference Date: LocalMktDate
  index, trading_reference_date = cme_globex_settlements_sbe_v7_0.trading_reference_date.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Incremental Refresh High Low Group
cme_globex_settlements_sbe_v7_0.incremental_refresh_high_low_group.dissect = function(buffer, offset, packet, parent, incremental_refresh_high_low_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.incremental_refresh_high_low_group, buffer(offset, 0))
    local index = cme_globex_settlements_sbe_v7_0.incremental_refresh_high_low_group.fields(buffer, offset, packet, parent, incremental_refresh_high_low_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_settlements_sbe_v7_0.incremental_refresh_high_low_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_settlements_sbe_v7_0.incremental_refresh_high_low_group.fields(buffer, offset, packet, parent, incremental_refresh_high_low_group_index)
  end
end

-- ***********************************************************************
-- Group Size: Repeating group dimensions

cme_globex_settlements_sbe_v7_0.group_size = {}

-- Size: Group Size
cme_globex_settlements_sbe_v7_0.group_size.size =
  cme_globex_settlements_sbe_v7_0.block_length.size + 
  cme_globex_settlements_sbe_v7_0.num_in_group.size

-- Display: Group Size
cme_globex_settlements_sbe_v7_0.group_size.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Group Size
cme_globex_settlements_sbe_v7_0.group_size.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Block Length: uint16
  index, block_length = cme_globex_settlements_sbe_v7_0.block_length.dissect(buffer, index, packet, parent)

  -- Num In Group: uint8
  index, num_in_group = cme_globex_settlements_sbe_v7_0.num_in_group.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Group Size
cme_globex_settlements_sbe_v7_0.group_size.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.group_size, buffer(offset, 0))
    local index = cme_globex_settlements_sbe_v7_0.group_size.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_settlements_sbe_v7_0.group_size.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_settlements_sbe_v7_0.group_size.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Incremental Refresh High Low Groups: NoMDEntries Block

cme_globex_settlements_sbe_v7_0.incremental_refresh_high_low_groups = {}

-- Calculate size of: Incremental Refresh High Low Groups
cme_globex_settlements_sbe_v7_0.incremental_refresh_high_low_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_settlements_sbe_v7_0.group_size.size

  -- Calculate field size from count
  local incremental_refresh_high_low_group_count = buffer(offset + index - 1, 1):uint()
  index = index + incremental_refresh_high_low_group_count * 142

  return index
end

-- Display: Incremental Refresh High Low Groups
cme_globex_settlements_sbe_v7_0.incremental_refresh_high_low_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Incremental Refresh High Low Groups
cme_globex_settlements_sbe_v7_0.incremental_refresh_high_low_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_settlements_sbe_v7_0.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Incremental Refresh High Low Group
  for incremental_refresh_high_low_group_index = 1, num_in_group do
    index, incremental_refresh_high_low_group = cme_globex_settlements_sbe_v7_0.incremental_refresh_high_low_group.dissect(buffer, index, packet, parent, incremental_refresh_high_low_group_index)
  end

  return index
end

-- Dissect: Incremental Refresh High Low Groups
cme_globex_settlements_sbe_v7_0.incremental_refresh_high_low_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.incremental_refresh_high_low_groups, buffer(offset, 0))
    local index = cme_globex_settlements_sbe_v7_0.incremental_refresh_high_low_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_settlements_sbe_v7_0.incremental_refresh_high_low_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_settlements_sbe_v7_0.incremental_refresh_high_low_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Md Incremental Refresh High Low

cme_globex_settlements_sbe_v7_0.md_incremental_refresh_high_low = {}

-- Calculate size of: Md Incremental Refresh High Low
cme_globex_settlements_sbe_v7_0.md_incremental_refresh_high_low.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_settlements_sbe_v7_0.transact_time.size

  index = index + cme_globex_settlements_sbe_v7_0.incremental_refresh_high_low_groups.size(buffer, offset + index)

  return index
end

-- Display: Md Incremental Refresh High Low
cme_globex_settlements_sbe_v7_0.md_incremental_refresh_high_low.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Md Incremental Refresh High Low
cme_globex_settlements_sbe_v7_0.md_incremental_refresh_high_low.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: uInt64
  index, transact_time = cme_globex_settlements_sbe_v7_0.transact_time.dissect(buffer, index, packet, parent)

  -- Incremental Refresh High Low Groups: Struct of 2 fields
  index, incremental_refresh_high_low_groups = cme_globex_settlements_sbe_v7_0.incremental_refresh_high_low_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Md Incremental Refresh High Low
cme_globex_settlements_sbe_v7_0.md_incremental_refresh_high_low.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.md_incremental_refresh_high_low, buffer(offset, 0))
    local index = cme_globex_settlements_sbe_v7_0.md_incremental_refresh_high_low.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_settlements_sbe_v7_0.md_incremental_refresh_high_low.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_settlements_sbe_v7_0.md_incremental_refresh_high_low.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Incremental Refresh Voi Group: Number of data blocks

cme_globex_settlements_sbe_v7_0.incremental_refresh_voi_group = {}

-- Size: Incremental Refresh Voi Group
cme_globex_settlements_sbe_v7_0.incremental_refresh_voi_group.size =
  cme_globex_settlements_sbe_v7_0.product_guid.size + 
  cme_globex_settlements_sbe_v7_0.clearing_product_code.size + 
  cme_globex_settlements_sbe_v7_0.security_type.size + 
  cme_globex_settlements_sbe_v7_0.security_exchange.size + 
  cme_globex_settlements_sbe_v7_0.maturity_month_year.size + 
  cme_globex_settlements_sbe_v7_0.put_or_call.size + 
  cme_globex_settlements_sbe_v7_0.strike_price.size + 
  cme_globex_settlements_sbe_v7_0.underlying_product_guid.size + 
  cme_globex_settlements_sbe_v7_0.underlying_clearing_product_code.size + 
  cme_globex_settlements_sbe_v7_0.underlying_security_type.size + 
  cme_globex_settlements_sbe_v7_0.underlying_security_exchange.size + 
  cme_globex_settlements_sbe_v7_0.underlying_maturity_month_year.size + 
  cme_globex_settlements_sbe_v7_0.symbol.size + 
  cme_globex_settlements_sbe_v7_0.instrument_guid.size + 
  cme_globex_settlements_sbe_v7_0.security_id.size + 
  cme_globex_settlements_sbe_v7_0.cleared_volume.size + 
  cme_globex_settlements_sbe_v7_0.open_interest_qty.size + 
  cme_globex_settlements_sbe_v7_0.open_close_settl_flag.size + 
  cme_globex_settlements_sbe_v7_0.trading_reference_date.size

-- Display: Incremental Refresh Voi Group
cme_globex_settlements_sbe_v7_0.incremental_refresh_voi_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Incremental Refresh Voi Group
cme_globex_settlements_sbe_v7_0.incremental_refresh_voi_group.fields = function(buffer, offset, packet, parent, incremental_refresh_voi_group_index)
  local index = offset

  -- Implicit Incremental Refresh Voi Group Index
  if incremental_refresh_voi_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.incremental_refresh_voi_group_index, incremental_refresh_voi_group_index)
    tree.set_generated(iteration)
  end

  -- Product Guid: uInt64NULL
  index, product_guid = cme_globex_settlements_sbe_v7_0.product_guid.dissect(buffer, index, packet, parent)

  -- Clearing Product Code: String12
  index, clearing_product_code = cme_globex_settlements_sbe_v7_0.clearing_product_code.dissect(buffer, index, packet, parent)

  -- Security Type: SecurityType
  index, security_type = cme_globex_settlements_sbe_v7_0.security_type.dissect(buffer, index, packet, parent)

  -- Security Exchange: Exchange
  index, security_exchange = cme_globex_settlements_sbe_v7_0.security_exchange.dissect(buffer, index, packet, parent)

  -- Maturity Month Year: Struct of 4 fields
  index, maturity_month_year = cme_globex_settlements_sbe_v7_0.maturity_month_year.dissect(buffer, index, packet, parent)

  -- Put Or Call: PutOrCall
  index, put_or_call = cme_globex_settlements_sbe_v7_0.put_or_call.dissect(buffer, index, packet, parent)

  -- Strike Price: Struct of 2 fields
  index, strike_price = cme_globex_settlements_sbe_v7_0.strike_price.dissect(buffer, index, packet, parent)

  -- Underlying Product Guid: uInt64NULL
  index, underlying_product_guid = cme_globex_settlements_sbe_v7_0.underlying_product_guid.dissect(buffer, index, packet, parent)

  -- Underlying Clearing Product Code: String12
  index, underlying_clearing_product_code = cme_globex_settlements_sbe_v7_0.underlying_clearing_product_code.dissect(buffer, index, packet, parent)

  -- Underlying Security Type: SecurityType
  index, underlying_security_type = cme_globex_settlements_sbe_v7_0.underlying_security_type.dissect(buffer, index, packet, parent)

  -- Underlying Security Exchange: Exchange
  index, underlying_security_exchange = cme_globex_settlements_sbe_v7_0.underlying_security_exchange.dissect(buffer, index, packet, parent)

  -- Underlying Maturity Month Year: Struct of 4 fields
  index, underlying_maturity_month_year = cme_globex_settlements_sbe_v7_0.underlying_maturity_month_year.dissect(buffer, index, packet, parent)

  -- Symbol: Symbol
  index, symbol = cme_globex_settlements_sbe_v7_0.symbol.dissect(buffer, index, packet, parent)

  -- Instrument Guid: uInt64NULL
  index, instrument_guid = cme_globex_settlements_sbe_v7_0.instrument_guid.dissect(buffer, index, packet, parent)

  -- Security Id: uInt32NULL
  index, security_id = cme_globex_settlements_sbe_v7_0.security_id.dissect(buffer, index, packet, parent)

  -- Cleared Volume: uInt32NULL
  index, cleared_volume = cme_globex_settlements_sbe_v7_0.cleared_volume.dissect(buffer, index, packet, parent)

  -- Open Interest Qty: uInt32NULL
  index, open_interest_qty = cme_globex_settlements_sbe_v7_0.open_interest_qty.dissect(buffer, index, packet, parent)

  -- Open Close Settl Flag: CycleFlag
  index, open_close_settl_flag = cme_globex_settlements_sbe_v7_0.open_close_settl_flag.dissect(buffer, index, packet, parent)

  -- Trading Reference Date: LocalMktDate
  index, trading_reference_date = cme_globex_settlements_sbe_v7_0.trading_reference_date.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Incremental Refresh Voi Group
cme_globex_settlements_sbe_v7_0.incremental_refresh_voi_group.dissect = function(buffer, offset, packet, parent, incremental_refresh_voi_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.incremental_refresh_voi_group, buffer(offset, 0))
    local index = cme_globex_settlements_sbe_v7_0.incremental_refresh_voi_group.fields(buffer, offset, packet, parent, incremental_refresh_voi_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_settlements_sbe_v7_0.incremental_refresh_voi_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_settlements_sbe_v7_0.incremental_refresh_voi_group.fields(buffer, offset, packet, parent, incremental_refresh_voi_group_index)
  end
end

-- ***********************************************************************
-- Incremental Refresh Voi Groups: NoMDEntries Block

cme_globex_settlements_sbe_v7_0.incremental_refresh_voi_groups = {}

-- Calculate size of: Incremental Refresh Voi Groups
cme_globex_settlements_sbe_v7_0.incremental_refresh_voi_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_settlements_sbe_v7_0.group_size.size

  -- Calculate field size from count
  local incremental_refresh_voi_group_count = buffer(offset + index - 1, 1):uint()
  index = index + incremental_refresh_voi_group_count * 131

  return index
end

-- Display: Incremental Refresh Voi Groups
cme_globex_settlements_sbe_v7_0.incremental_refresh_voi_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Incremental Refresh Voi Groups
cme_globex_settlements_sbe_v7_0.incremental_refresh_voi_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_settlements_sbe_v7_0.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Incremental Refresh Voi Group
  for incremental_refresh_voi_group_index = 1, num_in_group do
    index, incremental_refresh_voi_group = cme_globex_settlements_sbe_v7_0.incremental_refresh_voi_group.dissect(buffer, index, packet, parent, incremental_refresh_voi_group_index)
  end

  return index
end

-- Dissect: Incremental Refresh Voi Groups
cme_globex_settlements_sbe_v7_0.incremental_refresh_voi_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.incremental_refresh_voi_groups, buffer(offset, 0))
    local index = cme_globex_settlements_sbe_v7_0.incremental_refresh_voi_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_settlements_sbe_v7_0.incremental_refresh_voi_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_settlements_sbe_v7_0.incremental_refresh_voi_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Md Incremental Refresh Voi

cme_globex_settlements_sbe_v7_0.md_incremental_refresh_voi = {}

-- Calculate size of: Md Incremental Refresh Voi
cme_globex_settlements_sbe_v7_0.md_incremental_refresh_voi.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_settlements_sbe_v7_0.transact_time.size

  index = index + cme_globex_settlements_sbe_v7_0.incremental_refresh_voi_groups.size(buffer, offset + index)

  return index
end

-- Display: Md Incremental Refresh Voi
cme_globex_settlements_sbe_v7_0.md_incremental_refresh_voi.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Md Incremental Refresh Voi
cme_globex_settlements_sbe_v7_0.md_incremental_refresh_voi.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: uInt64
  index, transact_time = cme_globex_settlements_sbe_v7_0.transact_time.dissect(buffer, index, packet, parent)

  -- Incremental Refresh Voi Groups: Struct of 2 fields
  index, incremental_refresh_voi_groups = cme_globex_settlements_sbe_v7_0.incremental_refresh_voi_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Md Incremental Refresh Voi
cme_globex_settlements_sbe_v7_0.md_incremental_refresh_voi.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.md_incremental_refresh_voi, buffer(offset, 0))
    local index = cme_globex_settlements_sbe_v7_0.md_incremental_refresh_voi.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_settlements_sbe_v7_0.md_incremental_refresh_voi.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_settlements_sbe_v7_0.md_incremental_refresh_voi.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Settl Price Type: SettlPriceType bit set

cme_globex_settlements_sbe_v7_0.settl_price_type = {}

-- Size: Settl Price Type
cme_globex_settlements_sbe_v7_0.settl_price_type.size = 1

-- Parse: Settl Price Type
cme_globex_settlements_sbe_v7_0.settl_price_type.parse = TvbRange.le_uint

-- Display: Settl Price Type
cme_globex_settlements_sbe_v7_0.settl_price_type.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Final Daily flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Final Daily"
  end
  -- Is Actual flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Actual"
  end
  -- Is Rounded flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Rounded"
  end
  -- Is Intraday flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Intraday"
  end
  -- Is Cabinet flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Cabinet"
  end
  -- Is Null Value flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Null Value"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Settl Price Type
cme_globex_settlements_sbe_v7_0.settl_price_type.bits = function(range, value, packet, parent)

  -- Final Daily: 1 Bit
  tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.final_daily, range, value)

  -- Actual: 1 Bit
  tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.actual, range, value)

  -- Rounded: 1 Bit
  tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.rounded, range, value)

  -- Intraday: 1 Bit
  tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.intraday, range, value)

  -- Cabinet: 1 Bit
  tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.cabinet, range, value)

  -- Reserved 6 To 7: 2 Bit
  tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.reserved_6_to_7, range, value)

  -- Null Value: 1 Bit
  tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.null_value, range, value)
end

-- Dissect: Settl Price Type
cme_globex_settlements_sbe_v7_0.settl_price_type.dissect = function(buffer, offset, packet, parent)
  local size = cme_globex_settlements_sbe_v7_0.settl_price_type.size
  local range = buffer(offset, size)
  local value = cme_globex_settlements_sbe_v7_0.settl_price_type.parse(range)
  local display = cme_globex_settlements_sbe_v7_0.settl_price_type.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.settl_price_type, range, display)

  if show.structs then
    cme_globex_settlements_sbe_v7_0.settl_price_type.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Formatted Last Px: Number of data blocks

cme_globex_settlements_sbe_v7_0.formatted_last_px = {}

-- Size: Formatted Last Px
cme_globex_settlements_sbe_v7_0.formatted_last_px.size =
  cme_globex_settlements_sbe_v7_0.mantissa.size + 
  cme_globex_settlements_sbe_v7_0.exponent.size

-- Display: Formatted Last Px
cme_globex_settlements_sbe_v7_0.formatted_last_px.display = function(packet, parent, value, length)
  if value == nil then
    return "No Value"
  end

  return tostring(value)
end

-- Dissect Fields: Formatted Last Px
cme_globex_settlements_sbe_v7_0.formatted_last_px.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mantissa: int64
  index, mantissa = cme_globex_settlements_sbe_v7_0.mantissa.dissect(buffer, index, packet, parent)

  -- Exponent: int8
  index, exponent = cme_globex_settlements_sbe_v7_0.exponent.dissect(buffer, index, packet, parent)

  -- Composite value
  local formatted_last_px = mantissa:tonumber() * 10 ^ exponent

  -- Null check (composite is null when child is null sentinel)
  if mantissa == Int64(0x00000000, 0x80000000) then formatted_last_px = nil end

  return index, formatted_last_px
end

-- Dissect: Formatted Last Px
cme_globex_settlements_sbe_v7_0.formatted_last_px.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.formatted_last_px, buffer(offset, 0))
    local index, value = cme_globex_settlements_sbe_v7_0.formatted_last_px.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_settlements_sbe_v7_0.formatted_last_px.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_settlements_sbe_v7_0.formatted_last_px.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Incremental Refresh Settle Group: Number of data blocks

cme_globex_settlements_sbe_v7_0.incremental_refresh_settle_group = {}

-- Size: Incremental Refresh Settle Group
cme_globex_settlements_sbe_v7_0.incremental_refresh_settle_group.size =
  cme_globex_settlements_sbe_v7_0.md_update_action.size + 
  cme_globex_settlements_sbe_v7_0.md_entry_type.size + 
  cme_globex_settlements_sbe_v7_0.product_guid.size + 
  cme_globex_settlements_sbe_v7_0.clearing_product_code.size + 
  cme_globex_settlements_sbe_v7_0.security_type.size + 
  cme_globex_settlements_sbe_v7_0.security_exchange.size + 
  cme_globex_settlements_sbe_v7_0.maturity_month_year.size + 
  cme_globex_settlements_sbe_v7_0.put_or_call.size + 
  cme_globex_settlements_sbe_v7_0.strike_price.size + 
  cme_globex_settlements_sbe_v7_0.underlying_product_guid.size + 
  cme_globex_settlements_sbe_v7_0.underlying_clearing_product_code.size + 
  cme_globex_settlements_sbe_v7_0.underlying_security_type.size + 
  cme_globex_settlements_sbe_v7_0.underlying_security_exchange.size + 
  cme_globex_settlements_sbe_v7_0.underlying_maturity_month_year.size + 
  cme_globex_settlements_sbe_v7_0.symbol.size + 
  cme_globex_settlements_sbe_v7_0.instrument_guid.size + 
  cme_globex_settlements_sbe_v7_0.security_id.size + 
  cme_globex_settlements_sbe_v7_0.formatted_last_px.size + 
  cme_globex_settlements_sbe_v7_0.md_entry_px.size + 
  cme_globex_settlements_sbe_v7_0.settl_price_type.size + 
  cme_globex_settlements_sbe_v7_0.trading_reference_date.size + 
  cme_globex_settlements_sbe_v7_0.md_statistic_desc.size

-- Display: Incremental Refresh Settle Group
cme_globex_settlements_sbe_v7_0.incremental_refresh_settle_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Incremental Refresh Settle Group
cme_globex_settlements_sbe_v7_0.incremental_refresh_settle_group.fields = function(buffer, offset, packet, parent, incremental_refresh_settle_group_index)
  local index = offset

  -- Implicit Incremental Refresh Settle Group Index
  if incremental_refresh_settle_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.incremental_refresh_settle_group_index, incremental_refresh_settle_group_index)
    tree.set_generated(iteration)
  end

  -- Md Update Action: MDUpdateAction
  index, md_update_action = cme_globex_settlements_sbe_v7_0.md_update_action.dissect(buffer, index, packet, parent)

  -- Md Entry Type: CHAR
  index, md_entry_type = cme_globex_settlements_sbe_v7_0.md_entry_type.dissect(buffer, index, packet, parent)

  -- Product Guid: uInt64NULL
  index, product_guid = cme_globex_settlements_sbe_v7_0.product_guid.dissect(buffer, index, packet, parent)

  -- Clearing Product Code: String12
  index, clearing_product_code = cme_globex_settlements_sbe_v7_0.clearing_product_code.dissect(buffer, index, packet, parent)

  -- Security Type: SecurityType
  index, security_type = cme_globex_settlements_sbe_v7_0.security_type.dissect(buffer, index, packet, parent)

  -- Security Exchange: Exchange
  index, security_exchange = cme_globex_settlements_sbe_v7_0.security_exchange.dissect(buffer, index, packet, parent)

  -- Maturity Month Year: Struct of 4 fields
  index, maturity_month_year = cme_globex_settlements_sbe_v7_0.maturity_month_year.dissect(buffer, index, packet, parent)

  -- Put Or Call: PutOrCall
  index, put_or_call = cme_globex_settlements_sbe_v7_0.put_or_call.dissect(buffer, index, packet, parent)

  -- Strike Price: Struct of 2 fields
  index, strike_price = cme_globex_settlements_sbe_v7_0.strike_price.dissect(buffer, index, packet, parent)

  -- Underlying Product Guid: uInt64NULL
  index, underlying_product_guid = cme_globex_settlements_sbe_v7_0.underlying_product_guid.dissect(buffer, index, packet, parent)

  -- Underlying Clearing Product Code: String12
  index, underlying_clearing_product_code = cme_globex_settlements_sbe_v7_0.underlying_clearing_product_code.dissect(buffer, index, packet, parent)

  -- Underlying Security Type: SecurityType
  index, underlying_security_type = cme_globex_settlements_sbe_v7_0.underlying_security_type.dissect(buffer, index, packet, parent)

  -- Underlying Security Exchange: Exchange
  index, underlying_security_exchange = cme_globex_settlements_sbe_v7_0.underlying_security_exchange.dissect(buffer, index, packet, parent)

  -- Underlying Maturity Month Year: Struct of 4 fields
  index, underlying_maturity_month_year = cme_globex_settlements_sbe_v7_0.underlying_maturity_month_year.dissect(buffer, index, packet, parent)

  -- Symbol: Symbol
  index, symbol = cme_globex_settlements_sbe_v7_0.symbol.dissect(buffer, index, packet, parent)

  -- Instrument Guid: uInt64NULL
  index, instrument_guid = cme_globex_settlements_sbe_v7_0.instrument_guid.dissect(buffer, index, packet, parent)

  -- Security Id: uInt32NULL
  index, security_id = cme_globex_settlements_sbe_v7_0.security_id.dissect(buffer, index, packet, parent)

  -- Formatted Last Px: Struct of 2 fields
  index, formatted_last_px = cme_globex_settlements_sbe_v7_0.formatted_last_px.dissect(buffer, index, packet, parent)

  -- Md Entry Px: PRICENULL9
  index, md_entry_px = cme_globex_settlements_sbe_v7_0.md_entry_px.dissect(buffer, index, packet, parent)

  -- Settl Price Type: Struct of 7 fields
  index, settl_price_type = cme_globex_settlements_sbe_v7_0.settl_price_type.dissect(buffer, index, packet, parent)

  -- Trading Reference Date: LocalMktDate
  index, trading_reference_date = cme_globex_settlements_sbe_v7_0.trading_reference_date.dissect(buffer, index, packet, parent)

  -- Md Statistic Desc: String40
  index, md_statistic_desc = cme_globex_settlements_sbe_v7_0.md_statistic_desc.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Incremental Refresh Settle Group
cme_globex_settlements_sbe_v7_0.incremental_refresh_settle_group.dissect = function(buffer, offset, packet, parent, incremental_refresh_settle_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.incremental_refresh_settle_group, buffer(offset, 0))
    local index = cme_globex_settlements_sbe_v7_0.incremental_refresh_settle_group.fields(buffer, offset, packet, parent, incremental_refresh_settle_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_settlements_sbe_v7_0.incremental_refresh_settle_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_settlements_sbe_v7_0.incremental_refresh_settle_group.fields(buffer, offset, packet, parent, incremental_refresh_settle_group_index)
  end
end

-- ***********************************************************************
-- Incremental Refresh Settle Groups: NoMDEntries Block

cme_globex_settlements_sbe_v7_0.incremental_refresh_settle_groups = {}

-- Calculate size of: Incremental Refresh Settle Groups
cme_globex_settlements_sbe_v7_0.incremental_refresh_settle_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_settlements_sbe_v7_0.group_size.size

  -- Calculate field size from count
  local incremental_refresh_settle_group_count = buffer(offset + index - 1, 1):uint()
  index = index + incremental_refresh_settle_group_count * 182

  return index
end

-- Display: Incremental Refresh Settle Groups
cme_globex_settlements_sbe_v7_0.incremental_refresh_settle_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Incremental Refresh Settle Groups
cme_globex_settlements_sbe_v7_0.incremental_refresh_settle_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_settlements_sbe_v7_0.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Incremental Refresh Settle Group
  for incremental_refresh_settle_group_index = 1, num_in_group do
    index, incremental_refresh_settle_group = cme_globex_settlements_sbe_v7_0.incremental_refresh_settle_group.dissect(buffer, index, packet, parent, incremental_refresh_settle_group_index)
  end

  return index
end

-- Dissect: Incremental Refresh Settle Groups
cme_globex_settlements_sbe_v7_0.incremental_refresh_settle_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.incremental_refresh_settle_groups, buffer(offset, 0))
    local index = cme_globex_settlements_sbe_v7_0.incremental_refresh_settle_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_settlements_sbe_v7_0.incremental_refresh_settle_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_settlements_sbe_v7_0.incremental_refresh_settle_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Md Incremental Refresh Settle

cme_globex_settlements_sbe_v7_0.md_incremental_refresh_settle = {}

-- Calculate size of: Md Incremental Refresh Settle
cme_globex_settlements_sbe_v7_0.md_incremental_refresh_settle.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_settlements_sbe_v7_0.transact_time.size

  index = index + cme_globex_settlements_sbe_v7_0.incremental_refresh_settle_groups.size(buffer, offset + index)

  return index
end

-- Display: Md Incremental Refresh Settle
cme_globex_settlements_sbe_v7_0.md_incremental_refresh_settle.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Md Incremental Refresh Settle
cme_globex_settlements_sbe_v7_0.md_incremental_refresh_settle.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: uInt64
  index, transact_time = cme_globex_settlements_sbe_v7_0.transact_time.dissect(buffer, index, packet, parent)

  -- Incremental Refresh Settle Groups: Struct of 2 fields
  index, incremental_refresh_settle_groups = cme_globex_settlements_sbe_v7_0.incremental_refresh_settle_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Md Incremental Refresh Settle
cme_globex_settlements_sbe_v7_0.md_incremental_refresh_settle.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.md_incremental_refresh_settle, buffer(offset, 0))
    local index = cme_globex_settlements_sbe_v7_0.md_incremental_refresh_settle.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_settlements_sbe_v7_0.md_incremental_refresh_settle.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_settlements_sbe_v7_0.md_incremental_refresh_settle.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

cme_globex_settlements_sbe_v7_0.payload = {}

-- Dispatch: Payload
cme_globex_settlements_sbe_v7_0.payload.dispatch = {
  [401] = cme_globex_settlements_sbe_v7_0.md_incremental_refresh_settle.dissect,
  [402] = cme_globex_settlements_sbe_v7_0.md_incremental_refresh_voi.dissect,
  [403] = cme_globex_settlements_sbe_v7_0.md_incremental_refresh_high_low.dissect,
  [407] = cme_globex_settlements_sbe_v7_0.admin_heartbeat.dissect,
}

-- Dissect: Payload
cme_globex_settlements_sbe_v7_0.payload.dissect = function(buffer, offset, packet, parent, template_id)
  local dissect = cme_globex_settlements_sbe_v7_0.payload.dispatch[template_id]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Simple Binary Header: Template ID and length of message root

cme_globex_settlements_sbe_v7_0.simple_binary_header = {}

-- Size: Simple Binary Header
cme_globex_settlements_sbe_v7_0.simple_binary_header.size =
  cme_globex_settlements_sbe_v7_0.block_length.size + 
  cme_globex_settlements_sbe_v7_0.template_id.size + 
  cme_globex_settlements_sbe_v7_0.schema_id.size + 
  cme_globex_settlements_sbe_v7_0.version.size

-- Display: Simple Binary Header
cme_globex_settlements_sbe_v7_0.simple_binary_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Simple Binary Header
cme_globex_settlements_sbe_v7_0.simple_binary_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Block Length: uint16
  index, block_length = cme_globex_settlements_sbe_v7_0.block_length.dissect(buffer, index, packet, parent)

  -- Template Id: uint16
  index, template_id = cme_globex_settlements_sbe_v7_0.template_id.dissect(buffer, index, packet, parent)

  -- Schema Id: uint16
  index, schema_id = cme_globex_settlements_sbe_v7_0.schema_id.dissect(buffer, index, packet, parent)

  -- Version: uint16
  index, version = cme_globex_settlements_sbe_v7_0.version.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Simple Binary Header
cme_globex_settlements_sbe_v7_0.simple_binary_header.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.simple_binary_header, buffer(offset, 0))
    local index = cme_globex_settlements_sbe_v7_0.simple_binary_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_settlements_sbe_v7_0.simple_binary_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_settlements_sbe_v7_0.simple_binary_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message Header: Message Size followed by the Simple Binary Header

cme_globex_settlements_sbe_v7_0.message_header = {}

-- Size: Message Header
cme_globex_settlements_sbe_v7_0.message_header.size =
  cme_globex_settlements_sbe_v7_0.message_size.size + 
  cme_globex_settlements_sbe_v7_0.simple_binary_header.size

-- Display: Message Header
cme_globex_settlements_sbe_v7_0.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
cme_globex_settlements_sbe_v7_0.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Size: 2 Byte Unsigned Fixed Width Integer
  index, message_size = cme_globex_settlements_sbe_v7_0.message_size.dissect(buffer, index, packet, parent)

  -- Simple Binary Header: Struct of 4 fields
  index, simple_binary_header = cme_globex_settlements_sbe_v7_0.simple_binary_header.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
cme_globex_settlements_sbe_v7_0.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.message_header, buffer(offset, 0))
    local index = cme_globex_settlements_sbe_v7_0.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_settlements_sbe_v7_0.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_settlements_sbe_v7_0.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Tcp Message: Cme Market Data Message

cme_globex_settlements_sbe_v7_0.tcp_message = {}

-- Calculate size of: Tcp Message
cme_globex_settlements_sbe_v7_0.tcp_message.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_settlements_sbe_v7_0.message_header.size

  -- Calculate runtime size of Payload field
  local payload_offset = offset + index
  local payload_type = buffer(payload_offset - 6, 2):le_uint()
  index = index + cme_globex_settlements_sbe_v7_0.payload.size(buffer, payload_offset, payload_type)

  return index
end

-- Display: Tcp Message
cme_globex_settlements_sbe_v7_0.tcp_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Tcp Message
cme_globex_settlements_sbe_v7_0.tcp_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Header: Struct of 2 fields
  index, message_header = cme_globex_settlements_sbe_v7_0.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Template Id
  local template_id = buffer(index - 6, 2):le_uint()

  -- Payload: Runtime Type with 4 branches
  index = cme_globex_settlements_sbe_v7_0.payload.dissect(buffer, index, packet, parent, template_id)

  return index
end

-- Dissect: Tcp Message
cme_globex_settlements_sbe_v7_0.tcp_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.tcp_message, buffer(offset, 0))
    local index = cme_globex_settlements_sbe_v7_0.tcp_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_settlements_sbe_v7_0.tcp_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_settlements_sbe_v7_0.tcp_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Technical Header: Cme Technical Header

cme_globex_settlements_sbe_v7_0.technical_header = {}

-- Size: Technical Header
cme_globex_settlements_sbe_v7_0.technical_header.size =
  cme_globex_settlements_sbe_v7_0.encoding_type.size + 
  cme_globex_settlements_sbe_v7_0.message_sequence_number.size + 
  cme_globex_settlements_sbe_v7_0.tcp_sending_time.size

-- Display: Technical Header
cme_globex_settlements_sbe_v7_0.technical_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Technical Header
cme_globex_settlements_sbe_v7_0.technical_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Encoding Type: 2 Byte Unsigned Fixed Width Integer Static
  index, encoding_type = cme_globex_settlements_sbe_v7_0.encoding_type.dissect(buffer, index, packet, parent)

  -- Message Sequence Number: 4 Byte Unsigned Fixed Width Integer
  index, message_sequence_number = cme_globex_settlements_sbe_v7_0.message_sequence_number.dissect(buffer, index, packet, parent)

  -- Tcp Sending Time: 8 Byte Unsigned Fixed Width Integer
  index, tcp_sending_time = cme_globex_settlements_sbe_v7_0.tcp_sending_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Technical Header
cme_globex_settlements_sbe_v7_0.technical_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.technical_header, buffer(offset, 0))
    local index = cme_globex_settlements_sbe_v7_0.technical_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_settlements_sbe_v7_0.technical_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_settlements_sbe_v7_0.technical_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Tcp Frame: One technical header framed Cme Sbe message

cme_globex_settlements_sbe_v7_0.tcp_frame = {}

-- Display: Tcp Frame
cme_globex_settlements_sbe_v7_0.tcp_frame.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Tcp Frame
cme_globex_settlements_sbe_v7_0.tcp_frame.fields = function(buffer, offset, packet, parent, size_of_tcp_frame)
  local index = offset

  -- Technical Header: Struct of 3 fields
  index, technical_header = cme_globex_settlements_sbe_v7_0.technical_header.dissect(buffer, index, packet, parent)

  -- Tcp Message: Struct of 2 fields
  index, tcp_message = cme_globex_settlements_sbe_v7_0.tcp_message.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Tcp Frame
cme_globex_settlements_sbe_v7_0.tcp_frame.dissect = function(buffer, offset, packet, parent, size_of_tcp_frame)
  local index = offset + size_of_tcp_frame

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.tcp_frame, buffer(offset, 0))
    local decoded, failure = pcall(cme_globex_settlements_sbe_v7_0.tcp_frame.fields, bounded, offset, packet, parent, size_of_tcp_frame)
    if not decoded then
      undecoded(failure, parent, omi_cme_globex_settlements_sbe_v7_0.experts.undecoded, "Tcp Frame does not decode within its "..size_of_tcp_frame.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_cme_globex_settlements_sbe_v7_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Tcp Frame reads "..(failure - offset).." of its "..size_of_tcp_frame.." bytes")
    end
    tree.set_len(parent, size_of_tcp_frame)
    local display = cme_globex_settlements_sbe_v7_0.tcp_frame.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(cme_globex_settlements_sbe_v7_0.tcp_frame.fields, bounded, offset, packet, parent, size_of_tcp_frame)
    if not decoded then
      undecoded(failure, parent, omi_cme_globex_settlements_sbe_v7_0.experts.undecoded, "Tcp Frame does not decode within its "..size_of_tcp_frame.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_cme_globex_settlements_sbe_v7_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Tcp Frame reads "..(failure - offset).." of its "..size_of_tcp_frame.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Tcp Frame
local tcp_frame_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < 14 + cme_globex_settlements_sbe_v7_0.message_header.size then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- Parse runtime size
  local current = buffer(index + 14, 2):le_uint() + 14

  -- Check if enough bytes remain
  if remaining < current then
    return -(current - remaining)
  end

  return remaining, current
end

-- ***********************************************************************
-- Tcp Packet: Cme Sbe Tcp Packet

cme_globex_settlements_sbe_v7_0.tcp_packet = {}

-- Verify required size of Tcp packet
cme_globex_settlements_sbe_v7_0.tcp_packet.requiredsize = function(buffer)
  return buffer:len() >= cme_globex_settlements_sbe_v7_0.technical_header.size + cme_globex_settlements_sbe_v7_0.message_header.size
end

-- Dissect Tcp Packet
cme_globex_settlements_sbe_v7_0.tcp_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Tcp Frame
  local end_of_payload = buffer:len()

  -- Tcp Frame: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_tcp_frame = tcp_frame_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_tcp_frame < 24 then
      parent:add_proto_expert_info(omi_cme_globex_settlements_sbe_v7_0.experts.message_size_too_small, "Tcp Frame of "..size_of_tcp_frame.." bytes ends inside its Message Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_tcp_frame):tvb()
      index = cme_globex_settlements_sbe_v7_0.tcp_frame.dissect(frame, index, packet, parent, size_of_tcp_frame)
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
-- Mdp3 Message: Cme Market Data Message

cme_globex_settlements_sbe_v7_0.mdp3_message = {}

-- Display: Mdp3 Message
cme_globex_settlements_sbe_v7_0.mdp3_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mdp3 Message
cme_globex_settlements_sbe_v7_0.mdp3_message.fields = function(buffer, offset, packet, parent, size_of_mdp3_message)
  local index = offset

  -- Message Header: Struct of 2 fields
  index, message_header = cme_globex_settlements_sbe_v7_0.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Template Id
  local template_id = buffer(index - 6, 2):le_uint()

  -- Payload: Runtime Type with 4 branches
  index = cme_globex_settlements_sbe_v7_0.payload.dissect(buffer, index, packet, parent, template_id)

  return index
end

-- Dissect: Mdp3 Message
cme_globex_settlements_sbe_v7_0.mdp3_message.dissect = function(buffer, offset, packet, parent, size_of_mdp3_message)
  local index = offset + size_of_mdp3_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.mdp3_message, buffer(offset, 0))
    local decoded, failure = pcall(cme_globex_settlements_sbe_v7_0.mdp3_message.fields, bounded, offset, packet, parent, size_of_mdp3_message)
    if not decoded then
      undecoded(failure, parent, omi_cme_globex_settlements_sbe_v7_0.experts.undecoded, "Mdp3 Message does not decode within its "..size_of_mdp3_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_cme_globex_settlements_sbe_v7_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Mdp3 Message reads "..(failure - offset).." of its "..size_of_mdp3_message.." bytes")
    end
    tree.set_len(parent, size_of_mdp3_message)
    local display = cme_globex_settlements_sbe_v7_0.mdp3_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(cme_globex_settlements_sbe_v7_0.mdp3_message.fields, bounded, offset, packet, parent, size_of_mdp3_message)
    if not decoded then
      undecoded(failure, parent, omi_cme_globex_settlements_sbe_v7_0.experts.undecoded, "Mdp3 Message does not decode within its "..size_of_mdp3_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_cme_globex_settlements_sbe_v7_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Mdp3 Message reads "..(failure - offset).." of its "..size_of_mdp3_message.." bytes")
    end

    return index
  end
end

-- ***********************************************************************
-- Binary Packet Header: Cme Mdp Packet Header

cme_globex_settlements_sbe_v7_0.binary_packet_header = {}

-- Size: Binary Packet Header
cme_globex_settlements_sbe_v7_0.binary_packet_header.size =
  cme_globex_settlements_sbe_v7_0.packet_sequence_number.size + 
  cme_globex_settlements_sbe_v7_0.sending_time.size

-- Display: Binary Packet Header
cme_globex_settlements_sbe_v7_0.binary_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Binary Packet Header
cme_globex_settlements_sbe_v7_0.binary_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Sequence Number: 4 Byte Unsigned Fixed Width Integer
  index, packet_sequence_number = cme_globex_settlements_sbe_v7_0.packet_sequence_number.dissect(buffer, index, packet, parent)

  -- Sending Time: 8 Byte Unsigned Fixed Width Integer
  index, sending_time = cme_globex_settlements_sbe_v7_0.sending_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Binary Packet Header
cme_globex_settlements_sbe_v7_0.binary_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_settlements_sbe_v7_0.fields.binary_packet_header, buffer(offset, 0))
    local index = cme_globex_settlements_sbe_v7_0.binary_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_settlements_sbe_v7_0.binary_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_settlements_sbe_v7_0.binary_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Udp Packet: Cme Mdp Packet

cme_globex_settlements_sbe_v7_0.udp_packet = {}

-- Verify required size of Udp packet
cme_globex_settlements_sbe_v7_0.udp_packet.requiredsize = function(buffer)
  return buffer:len() >= cme_globex_settlements_sbe_v7_0.binary_packet_header.size + cme_globex_settlements_sbe_v7_0.message_header.size
end

-- Dissect Udp Packet
cme_globex_settlements_sbe_v7_0.udp_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Binary Packet Header: Struct of 2 fields
  index, binary_packet_header = cme_globex_settlements_sbe_v7_0.binary_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency for Mdp3 Message
  local end_of_payload = buffer:len()

  -- Mdp3 Message: Struct of 2 fields
  local message_index = 0
  while index < end_of_payload do
    message_index = message_index + 1
    local start_of_entry = index

    -- Stop where the payload ends inside the next size
    if index + 2 > end_of_payload then
      parent:add_proto_expert_info(omi_cme_globex_settlements_sbe_v7_0.experts.undecoded, "Message Size runs past the end of the payload")
      break
    end

    -- Dependency element: Message Size
    local message_size = buffer(index, 2):le_uint()

    -- Stop where the size cannot hold what it is read from
    if message_size < 10 then
      parent:add_proto_expert_info(omi_cme_globex_settlements_sbe_v7_0.experts.message_size_too_small, "Mdp3 Message of "..message_size.." bytes ends inside its Message Header")
      break
    end

    -- Runtime Size Of: Mdp3 Message
    index, mdp3_message = cme_globex_settlements_sbe_v7_0.mdp3_message.dissect(buffer, index, packet, parent, message_size)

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
function omi_cme_globex_settlements_sbe_v7_0.init()
end

-- Dissector for Cme Globex Settlements Sbe 7.0
function omi_cme_globex_settlements_sbe_v7_0.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_cme_globex_settlements_sbe_v7_0.name

  if packet.port_type == 3 then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_cme_globex_settlements_sbe_v7_0, buffer(), omi_cme_globex_settlements_sbe_v7_0.description, "("..buffer:len().." Bytes)")
    return cme_globex_settlements_sbe_v7_0.udp_packet.dissect(buffer, packet, protocol)
  end

  if packet.port_type == 2 then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_cme_globex_settlements_sbe_v7_0, buffer(), omi_cme_globex_settlements_sbe_v7_0.description, "("..buffer:len().." Bytes)")
    return cme_globex_settlements_sbe_v7_0.tcp_packet.dissect(buffer, packet, protocol)
  end
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Udp Packet: would its message dispatch accept this frame?
cme_globex_settlements_sbe_v7_0.udp_packet.fingerprint = function(buffer)
  if buffer:len() < 18 then
    return false
  end

  local template_id = buffer(16, 2):le_uint()

  -- Md Incremental Refresh Settle
  if template_id == 401 then
    return true
  end

  -- Md Incremental Refresh Voi
  if template_id == 402 then
    return true
  end

  -- Md Incremental Refresh High Low
  if template_id == 403 then
    return true
  end

  -- Admin Heartbeat
  if template_id == 407 then
    return true
  end

  return false
end

-- Fingerprint of Tcp Packet: would its message dispatch accept this frame?
cme_globex_settlements_sbe_v7_0.tcp_packet.fingerprint = function(buffer)
  if buffer:len() < 20 then
    return false
  end

  local template_id = buffer(18, 2):le_uint()

  -- Md Incremental Refresh Settle
  if template_id == 401 then
    return true
  end

  -- Md Incremental Refresh Voi
  if template_id == 402 then
    return true
  end

  -- Md Incremental Refresh High Low
  if template_id == 403 then
    return true
  end

  -- Admin Heartbeat
  if template_id == 407 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Verify Schema Id Field
cme_globex_settlements_sbe_v7_0.schema_id.udp_packet_verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 18 + 2 then
    return false
  end

  -- Attempt to read field
  local value = buffer(18, 2):le_uint()

  if value == 7 then
    return true
  end

  return false
end

-- Verify Version Field
cme_globex_settlements_sbe_v7_0.version.udp_packet_verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 20 + 2 then
    return false
  end

  -- Attempt to read field
  local value = buffer(20, 2):le_uint()

  if value == 0 then
    return true
  end

  return false
end

-- Verify Encoding Type Field
cme_globex_settlements_sbe_v7_0.encoding_type.tcp_packet_verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 0 + 2 then
    return false
  end

  -- Attempt to read field
  local value = buffer(0, 2):le_uint()

  if value == 51966 then
    return true
  end

  return false
end

-- Verify Schema Id Field
cme_globex_settlements_sbe_v7_0.schema_id.tcp_packet_verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 20 + 2 then
    return false
  end

  -- Attempt to read field
  local value = buffer(20, 2):le_uint()

  if value == 7 then
    return true
  end

  return false
end

-- Verify Version Field
cme_globex_settlements_sbe_v7_0.version.tcp_packet_verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 22 + 2 then
    return false
  end

  -- Attempt to read field
  local value = buffer(22, 2):le_uint()

  if value == 0 then
    return true
  end

  return false
end

-- Dissector Heuristic for Cme Globex Settlements Sbe 7.0 (Udp)
local function omi_cme_globex_settlements_sbe_v7_0_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not cme_globex_settlements_sbe_v7_0.udp_packet.requiredsize(buffer) then return false end

  -- Verify Schema Id
  if not cme_globex_settlements_sbe_v7_0.schema_id.udp_packet_verify(buffer) then return false end

  -- Verify Version
  if not cme_globex_settlements_sbe_v7_0.version.udp_packet_verify(buffer) then return false end

  -- Verify the frame matches this udp udp packet message dispatch
  if not cme_globex_settlements_sbe_v7_0.udp_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_cme_globex_settlements_sbe_v7_0
  omi_cme_globex_settlements_sbe_v7_0.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Cme Globex Settlements Sbe 7.0 (Tcp)
local function omi_cme_globex_settlements_sbe_v7_0_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not cme_globex_settlements_sbe_v7_0.tcp_packet.requiredsize(buffer) then return false end

  -- Verify Encoding Type
  if not cme_globex_settlements_sbe_v7_0.encoding_type.tcp_packet_verify(buffer) then return false end

  -- Verify Schema Id
  if not cme_globex_settlements_sbe_v7_0.schema_id.tcp_packet_verify(buffer) then return false end

  -- Verify Version
  if not cme_globex_settlements_sbe_v7_0.version.tcp_packet_verify(buffer) then return false end

  -- Verify the frame matches this tcp tcp packet message dispatch
  if not cme_globex_settlements_sbe_v7_0.tcp_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_cme_globex_settlements_sbe_v7_0
  omi_cme_globex_settlements_sbe_v7_0.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristics for Cme Globex Settlements Sbe 7.0
omi_cme_globex_settlements_sbe_v7_0:register_heuristic("udp", omi_cme_globex_settlements_sbe_v7_0_udp_heuristic)
omi_cme_globex_settlements_sbe_v7_0:register_heuristic("tcp", omi_cme_globex_settlements_sbe_v7_0_tcp_acceptor_heuristic)

-- Register Cme Globex Settlements Sbe 7.0 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_cme_globex_settlements_sbe_v7_0)

-- Register Cme Globex Settlements Sbe 7.0 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_cme_globex_settlements_sbe_v7_0)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: CME Group
--   Version: 7.0
--   Date: Monday, December 3, 2018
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
