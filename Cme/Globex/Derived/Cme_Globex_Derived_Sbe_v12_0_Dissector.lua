-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Cme Globex Derived Sbe 12.0 Protocol
local omi_cme_globex_derived_sbe_v12_0 = Proto("Omi.Cme.Globex.Derived.Sbe.v12.0", "Cme Globex Derived Sbe 12.0")

-- Protocol table
local cme_globex_derived_sbe_v12_0 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Cme Globex Derived Sbe 12.0 Fields
omi_cme_globex_derived_sbe_v12_0.fields.aggressor_side = ProtoField.new("Aggressor Side", "cme.globex.derived.sbe.v12.0.aggressorside", ftypes.UINT8, nil, nil, nil, "Indicates which side is aggressor of the trade")
omi_cme_globex_derived_sbe_v12_0.fields.block_length = ProtoField.new("Block Length", "cme.globex.derived.sbe.v12.0.blocklength", ftypes.UINT16)
omi_cme_globex_derived_sbe_v12_0.fields.encoding_type = ProtoField.new("Encoding Type", "cme.globex.derived.sbe.v12.0.encodingtype", ftypes.UINT16)
omi_cme_globex_derived_sbe_v12_0.fields.end_of_event = ProtoField.new("End Of Event", "cme.globex.derived.sbe.v12.0.endofevent", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80, "EndOfEvent")
omi_cme_globex_derived_sbe_v12_0.fields.financial_instrument_full_name = ProtoField.new("Financial Instrument Full Name", "cme.globex.derived.sbe.v12.0.financialinstrumentfullname", ftypes.STRING, nil, nil, nil, "Financial instrument long name")
omi_cme_globex_derived_sbe_v12_0.fields.group_size = ProtoField.new("Group Size", "cme.globex.derived.sbe.v12.0.groupsize", ftypes.STRING, nil, nil, nil, "Repeating group dimensions")
omi_cme_globex_derived_sbe_v12_0.fields.incremental_refresh_spectrum_group = ProtoField.new("Incremental Refresh Spectrum Group", "cme.globex.derived.sbe.v12.0.incrementalrefreshspectrumgroup", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message")
omi_cme_globex_derived_sbe_v12_0.fields.incremental_refresh_spectrum_groups = ProtoField.new("Incremental Refresh Spectrum Groups", "cme.globex.derived.sbe.v12.0.incrementalrefreshspectrumgroups", ftypes.STRING, nil, nil, nil, "NoMDEntries Block")
omi_cme_globex_derived_sbe_v12_0.fields.incremental_refresh_ticker_group = ProtoField.new("Incremental Refresh Ticker Group", "cme.globex.derived.sbe.v12.0.incrementalrefreshtickergroup", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message")
omi_cme_globex_derived_sbe_v12_0.fields.incremental_refresh_ticker_groups = ProtoField.new("Incremental Refresh Ticker Groups", "cme.globex.derived.sbe.v12.0.incrementalrefreshtickergroups", ftypes.STRING, nil, nil, nil, "NoMDEntries Block")
omi_cme_globex_derived_sbe_v12_0.fields.instrument_guid = ProtoField.new("Instrument Guid", "cme.globex.derived.sbe.v12.0.instrumentguid", ftypes.UINT64, nil, nil, nil, "External unique instrument ID")
omi_cme_globex_derived_sbe_v12_0.fields.match_event_indicator = ProtoField.new("Match Event Indicator", "cme.globex.derived.sbe.v12.0.matcheventindicator", ftypes.STRING, nil, nil, nil, "EventIndicator bit set")
omi_cme_globex_derived_sbe_v12_0.fields.md_entry_px = ProtoField.new("Md Entry Px", "cme.globex.derived.sbe.v12.0.mdentrypx", ftypes.DOUBLE, nil, nil, nil, "Market Data entry price")
omi_cme_globex_derived_sbe_v12_0.fields.md_entry_size = ProtoField.new("Md Entry Size", "cme.globex.derived.sbe.v12.0.mdentrysize", ftypes.UINT64, nil, nil, nil, "Market Data entry size")
omi_cme_globex_derived_sbe_v12_0.fields.md_entry_time_utc = ProtoField.new("Md Entry Time", "cme.globex.derived.sbe.v12.0.mdentrytime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time of the last market event that contributed to element calculation or publication")
omi_cme_globex_derived_sbe_v12_0.fields.md_entry_time = ProtoField.new("Md Entry Time", "cme.globex.derived.sbe.v12.0.mdentrytime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time of the last market event that contributed to element calculation or publication")
omi_cme_globex_derived_sbe_v12_0.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "cme.globex.derived.sbe.v12.0.messagesequencenumber", ftypes.UINT32, nil, nil, nil, "Packet Sequence Number")
omi_cme_globex_derived_sbe_v12_0.fields.message_size = ProtoField.new("Message Size", "cme.globex.derived.sbe.v12.0.messagesize", ftypes.UINT16)
omi_cme_globex_derived_sbe_v12_0.fields.num_in_group = ProtoField.new("Num In Group", "cme.globex.derived.sbe.v12.0.numingroup", ftypes.UINT8)
omi_cme_globex_derived_sbe_v12_0.fields.open_close_settl_flag = ProtoField.new("Open Close Settl Flag", "cme.globex.derived.sbe.v12.0.openclosesettlflag", ftypes.UINT8, nil, nil, nil, "Previous day elements, Global or Regional, will contain the value 4 - entry from previous business date")
omi_cme_globex_derived_sbe_v12_0.fields.packet_sequence_number = ProtoField.new("Packet Sequence Number", "cme.globex.derived.sbe.v12.0.packetsequencenumber", ftypes.UINT32)
omi_cme_globex_derived_sbe_v12_0.fields.recovery_message = ProtoField.new("Recovery Message", "cme.globex.derived.sbe.v12.0.recoverymessage", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40, "RecoveryMessage")
omi_cme_globex_derived_sbe_v12_0.fields.schema_id = ProtoField.new("Schema Id", "cme.globex.derived.sbe.v12.0.schemaid", ftypes.UINT16)
omi_cme_globex_derived_sbe_v12_0.fields.security_id = ProtoField.new("Security Id", "cme.globex.derived.sbe.v12.0.securityid", ftypes.INT32, nil, nil, nil, "SecurityID as referenced in MDP3 and Ilink3 protocols")
omi_cme_globex_derived_sbe_v12_0.fields.security_trading_event = ProtoField.new("Security Trading Event", "cme.globex.derived.sbe.v12.0.securitytradingevent", ftypes.UINT8, nil, nil, nil, "Signals the start of the next Global day or a Global day roll")
omi_cme_globex_derived_sbe_v12_0.fields.sending_time_utc = ProtoField.new("Sending Time", "cme.globex.derived.sbe.v12.0.sendingtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Packet Sending Time")
omi_cme_globex_derived_sbe_v12_0.fields.sending_time = ProtoField.new("Sending Time", "cme.globex.derived.sbe.v12.0.sendingtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Packet Sending Time")
omi_cme_globex_derived_sbe_v12_0.fields.simple_binary_header = ProtoField.new("Simple Binary Header", "cme.globex.derived.sbe.v12.0.simplebinaryheader", ftypes.STRING, nil, nil, nil, "Template ID and length of message root")
omi_cme_globex_derived_sbe_v12_0.fields.snapshot_refresh_spectrum_group = ProtoField.new("Snapshot Refresh Spectrum Group", "cme.globex.derived.sbe.v12.0.snapshotrefreshspectrumgroup", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message")
omi_cme_globex_derived_sbe_v12_0.fields.snapshot_refresh_spectrum_groups = ProtoField.new("Snapshot Refresh Spectrum Groups", "cme.globex.derived.sbe.v12.0.snapshotrefreshspectrumgroups", ftypes.STRING, nil, nil, nil, "NoMDEntries Block")
omi_cme_globex_derived_sbe_v12_0.fields.snapshot_refresh_ticker_group = ProtoField.new("Snapshot Refresh Ticker Group", "cme.globex.derived.sbe.v12.0.snapshotrefreshtickergroup", ftypes.STRING, nil, nil, nil, "Number of entries in Market Data message")
omi_cme_globex_derived_sbe_v12_0.fields.snapshot_refresh_ticker_groups = ProtoField.new("Snapshot Refresh Ticker Groups", "cme.globex.derived.sbe.v12.0.snapshotrefreshtickergroups", ftypes.STRING, nil, nil, nil, "NoMDEntries Block")
omi_cme_globex_derived_sbe_v12_0.fields.spectrum_md_entry_type = ProtoField.new("Spectrum Md Entry Type", "cme.globex.derived.sbe.v12.0.spectrummdentrytype", ftypes.STRING, nil, nil, nil, "Market Data entry type, identifies the element")
omi_cme_globex_derived_sbe_v12_0.fields.symbol = ProtoField.new("Symbol", "cme.globex.derived.sbe.v12.0.symbol", ftypes.STRING, nil, nil, nil, "Unique instrument symbol")
omi_cme_globex_derived_sbe_v12_0.fields.tcp_sending_time = ProtoField.new("Tcp Sending Time", "cme.globex.derived.sbe.v12.0.tcpsendingtime", ftypes.UINT64, nil, nil, nil, "Packet Sending Time")
omi_cme_globex_derived_sbe_v12_0.fields.template_id = ProtoField.new("Template Id", "cme.globex.derived.sbe.v12.0.templateid", ftypes.UINT16)
omi_cme_globex_derived_sbe_v12_0.fields.ticker_md_entry_type = ProtoField.new("Ticker Md Entry Type", "cme.globex.derived.sbe.v12.0.tickermdentrytype", ftypes.STRING, nil, nil, nil, "Market Data entry type, identifies the element")
omi_cme_globex_derived_sbe_v12_0.fields.trading_session_id = ProtoField.new("Trading Session Id", "cme.globex.derived.sbe.v12.0.tradingsessionid", ftypes.UINT8, nil, nil, nil, "The associated region market hours considered for the calculation of the element. The element is calculated from market events occurring during the region's open-close hours")
omi_cme_globex_derived_sbe_v12_0.fields.transact_time_utc = ProtoField.new("Transact Time", "cme.globex.derived.sbe.v12.0.transacttime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Publication event time, sent in number of nanoseconds since Unix epoch")
omi_cme_globex_derived_sbe_v12_0.fields.transact_time = ProtoField.new("Transact Time", "cme.globex.derived.sbe.v12.0.transacttime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Publication event time, sent in number of nanoseconds since Unix epoch")
omi_cme_globex_derived_sbe_v12_0.fields.unused_bits_1_to_6 = ProtoField.new("Unused Bits 1 To 6", "cme.globex.derived.sbe.v12.0.unusedbits1to6", ftypes.UINT8, nil, base.DEC, 0x3F, "6 unused bits")
omi_cme_globex_derived_sbe_v12_0.fields.version = ProtoField.new("Version", "cme.globex.derived.sbe.v12.0.version", ftypes.UINT16)

-- Cme Globex Derived Sbe 12.0 Framing
omi_cme_globex_derived_sbe_v12_0.fields.binary_packet_header = ProtoField.new("Binary Packet Header", "cme.globex.derived.sbe.v12.0.binarypacketheader", ftypes.STRING, nil, nil, nil, "Cme Mdp Packet Header")
omi_cme_globex_derived_sbe_v12_0.fields.mdp3_message = ProtoField.new("Mdp3 Message", "cme.globex.derived.sbe.v12.0.mdp3message", ftypes.STRING, nil, nil, nil, "Cme Market Data Message")
omi_cme_globex_derived_sbe_v12_0.fields.message_header = ProtoField.new("Message Header", "cme.globex.derived.sbe.v12.0.messageheader", ftypes.STRING, nil, nil, nil, "Message Size followed by the Simple Binary Header")
omi_cme_globex_derived_sbe_v12_0.fields.tcp_frame = ProtoField.new("Tcp Frame", "cme.globex.derived.sbe.v12.0.tcpframe", ftypes.STRING, nil, nil, nil, "One technical header framed Cme Sbe message")
omi_cme_globex_derived_sbe_v12_0.fields.tcp_message = ProtoField.new("Tcp Message", "cme.globex.derived.sbe.v12.0.tcpmessage", ftypes.STRING, nil, nil, nil, "Cme Market Data Message")
omi_cme_globex_derived_sbe_v12_0.fields.tcp_packet = ProtoField.new("Tcp Packet", "cme.globex.derived.sbe.v12.0.tcppacket", ftypes.STRING, nil, nil, nil, "Cme Sbe Tcp Packet")
omi_cme_globex_derived_sbe_v12_0.fields.technical_header = ProtoField.new("Technical Header", "cme.globex.derived.sbe.v12.0.technicalheader", ftypes.STRING, nil, nil, nil, "Cme Technical Header")
omi_cme_globex_derived_sbe_v12_0.fields.udp_packet = ProtoField.new("Udp Packet", "cme.globex.derived.sbe.v12.0.udppacket", ftypes.STRING, nil, nil, nil, "Cme Mdp Packet")

-- Cme Globex Derived 12.0 Session Messages
omi_cme_globex_derived_sbe_v12_0.fields.admin_heartbeat = ProtoField.new("Admin Heartbeat", "cme.globex.derived.sbe.v12.0.adminheartbeat", ftypes.BYTES, nil, nil, nil, "AdminHeartbeat")

-- Cme Globex Derived 12.0 Application Messages
omi_cme_globex_derived_sbe_v12_0.fields.global_day_roll = ProtoField.new("Global Day Roll", "cme.globex.derived.sbe.v12.0.globaldayroll", ftypes.STRING, nil, nil, nil, "GlobalDayRoll")
omi_cme_globex_derived_sbe_v12_0.fields.md_incremental_refresh_spectrum = ProtoField.new("Md Incremental Refresh Spectrum", "cme.globex.derived.sbe.v12.0.mdincrementalrefreshspectrum", ftypes.STRING, nil, nil, nil, "MDIncrementalRefreshSpectrum")
omi_cme_globex_derived_sbe_v12_0.fields.md_incremental_refresh_ticker = ProtoField.new("Md Incremental Refresh Ticker", "cme.globex.derived.sbe.v12.0.mdincrementalrefreshticker", ftypes.STRING, nil, nil, nil, "MDIncrementalRefreshTicker")
omi_cme_globex_derived_sbe_v12_0.fields.md_snapshot_refresh_spectrum = ProtoField.new("Md Snapshot Refresh Spectrum", "cme.globex.derived.sbe.v12.0.mdsnapshotrefreshspectrum", ftypes.STRING, nil, nil, nil, "MDSnapshotRefreshSpectrum")
omi_cme_globex_derived_sbe_v12_0.fields.md_snapshot_refresh_ticker = ProtoField.new("Md Snapshot Refresh Ticker", "cme.globex.derived.sbe.v12.0.mdsnapshotrefreshticker", ftypes.STRING, nil, nil, nil, "MDSnapshotRefreshTicker")

-- Cme Globex Derived Sbe 12.0 Generated Fields
omi_cme_globex_derived_sbe_v12_0.fields.incremental_refresh_spectrum_group_index = ProtoField.new("Incremental Refresh Spectrum Group Index", "cme.globex.derived.sbe.v12.0.incrementalrefreshspectrumgroupindex", ftypes.UINT16)
omi_cme_globex_derived_sbe_v12_0.fields.incremental_refresh_ticker_group_index = ProtoField.new("Incremental Refresh Ticker Group Index", "cme.globex.derived.sbe.v12.0.incrementalrefreshtickergroupindex", ftypes.UINT16)
omi_cme_globex_derived_sbe_v12_0.fields.snapshot_refresh_spectrum_group_index = ProtoField.new("Snapshot Refresh Spectrum Group Index", "cme.globex.derived.sbe.v12.0.snapshotrefreshspectrumgroupindex", ftypes.UINT16)
omi_cme_globex_derived_sbe_v12_0.fields.snapshot_refresh_ticker_group_index = ProtoField.new("Snapshot Refresh Ticker Group Index", "cme.globex.derived.sbe.v12.0.snapshotrefreshtickergroupindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_cme_globex_derived_sbe_v12_0.experts.undecoded = ProtoExpert.new("cme.globex.derived.sbe.v12.0.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_cme_globex_derived_sbe_v12_0.experts.trailing_bytes = ProtoExpert.new("cme.globex.derived.sbe.v12.0.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_cme_globex_derived_sbe_v12_0.experts.message_size_too_small = ProtoExpert.new("cme.globex.derived.sbe.v12.0.messagesizetoosmall", "Message Size too small to reach the end of its Message Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Cme Globex Derived Sbe 12.0 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
cme_globex_derived_sbe_v12_0.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Cme Globex Derived Sbe 12.0 Element Dissection Options
show.headers = true
show.application_messages = true
show.structs = true
show.repeating_groups = true
show.indexes = true

-- Register Cme Globex Derived Sbe 12.0 Show Options
omi_cme_globex_derived_sbe_v12_0.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_cme_globex_derived_sbe_v12_0.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_cme_globex_derived_sbe_v12_0.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_cme_globex_derived_sbe_v12_0.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_cme_globex_derived_sbe_v12_0.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_cme_globex_derived_sbe_v12_0.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_cme_globex_derived_sbe_v12_0.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_cme_globex_derived_sbe_v12_0.prefs.show_application_messages then
    show.application_messages = omi_cme_globex_derived_sbe_v12_0.prefs.show_application_messages
  end
  if show.headers ~= omi_cme_globex_derived_sbe_v12_0.prefs.show_headers then
    show.headers = omi_cme_globex_derived_sbe_v12_0.prefs.show_headers
  end
  if show.repeating_groups ~= omi_cme_globex_derived_sbe_v12_0.prefs.show_repeating_groups then
    show.repeating_groups = omi_cme_globex_derived_sbe_v12_0.prefs.show_repeating_groups
  end
  if show.structs ~= omi_cme_globex_derived_sbe_v12_0.prefs.show_structs then
    show.structs = omi_cme_globex_derived_sbe_v12_0.prefs.show_structs
  end
  if show.indexes ~= omi_cme_globex_derived_sbe_v12_0.prefs.show_indexes then
    show.indexes = omi_cme_globex_derived_sbe_v12_0.prefs.show_indexes
  end
  if cme_globex_derived_sbe_v12_0.timestamp_format ~= omi_cme_globex_derived_sbe_v12_0.prefs.timestamp_format then
    cme_globex_derived_sbe_v12_0.timestamp_format = omi_cme_globex_derived_sbe_v12_0.prefs.timestamp_format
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
-- Cme Globex Derived Sbe 12.0 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Aggressor Side: Indicates which side is aggressor of the trade

cme_globex_derived_sbe_v12_0.aggressor_side = {}

-- Size: Aggressor Side
cme_globex_derived_sbe_v12_0.aggressor_side.size = 1

-- Parse: Aggressor Side
cme_globex_derived_sbe_v12_0.aggressor_side.parse = TvbRange.uint

-- Display: Aggressor Side
cme_globex_derived_sbe_v12_0.aggressor_side.display = function(value)
  if value == 255 then
    return "Aggressor Side: No Value"
  end
  if value == 1 then
    return "Aggressor Side: Buy (1)"
  end
  if value == 2 then
    return "Aggressor Side: Sell (2)"
  end

  return "Aggressor Side: Unknown("..value..")"
end

-- Dissect: Aggressor Side
cme_globex_derived_sbe_v12_0.aggressor_side.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_derived_sbe_v12_0.aggressor_side.size
  local range = buffer(offset, length)
  local value = cme_globex_derived_sbe_v12_0.aggressor_side.parse(range)
  local display = cme_globex_derived_sbe_v12_0.aggressor_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_derived_sbe_v12_0.fields.aggressor_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Length

cme_globex_derived_sbe_v12_0.block_length = {}

-- Size: Block Length
cme_globex_derived_sbe_v12_0.block_length.size = 2

-- Parse: Block Length
cme_globex_derived_sbe_v12_0.block_length.parse = TvbRange.le_uint

-- Display: Block Length
cme_globex_derived_sbe_v12_0.block_length.display = function(value)
  return "Block Length: "..value
end

-- Dissect: Block Length
cme_globex_derived_sbe_v12_0.block_length.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_derived_sbe_v12_0.block_length.size
  local range = buffer(offset, length)
  local value = cme_globex_derived_sbe_v12_0.block_length.parse(range)
  local display = cme_globex_derived_sbe_v12_0.block_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_derived_sbe_v12_0.fields.block_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Encoding Type

cme_globex_derived_sbe_v12_0.encoding_type = {}

-- Size: Encoding Type
cme_globex_derived_sbe_v12_0.encoding_type.size = 2

-- Parse: Encoding Type
cme_globex_derived_sbe_v12_0.encoding_type.parse = TvbRange.le_uint

-- Display: Encoding Type
cme_globex_derived_sbe_v12_0.encoding_type.display = function(value)
  if value == 51966 then
    return "Encoding Type: Cme Sbe Message (51966)"
  end

  return "Encoding Type: Unknown("..value..")"
end

-- Dissect: Encoding Type
cme_globex_derived_sbe_v12_0.encoding_type.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_derived_sbe_v12_0.encoding_type.size
  local range = buffer(offset, length)
  local value = cme_globex_derived_sbe_v12_0.encoding_type.parse(range)
  local display = cme_globex_derived_sbe_v12_0.encoding_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_derived_sbe_v12_0.fields.encoding_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Financial Instrument Full Name: Financial instrument long name

cme_globex_derived_sbe_v12_0.financial_instrument_full_name = {}

-- Size: Financial Instrument Full Name
cme_globex_derived_sbe_v12_0.financial_instrument_full_name.size = 35

-- Display: Financial Instrument Full Name
cme_globex_derived_sbe_v12_0.financial_instrument_full_name.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Financial Instrument Full Name: No Value"
  end

  return "Financial Instrument Full Name: "..value
end

-- Dissect: Financial Instrument Full Name
cme_globex_derived_sbe_v12_0.financial_instrument_full_name.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_derived_sbe_v12_0.financial_instrument_full_name.size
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

  local display = cme_globex_derived_sbe_v12_0.financial_instrument_full_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_derived_sbe_v12_0.fields.financial_instrument_full_name, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Guid: External unique instrument ID

cme_globex_derived_sbe_v12_0.instrument_guid = {}

-- Size: Instrument Guid
cme_globex_derived_sbe_v12_0.instrument_guid.size = 8

-- Parse: Instrument Guid
cme_globex_derived_sbe_v12_0.instrument_guid.parse = TvbRange.le_uint64

-- Display: Instrument Guid
cme_globex_derived_sbe_v12_0.instrument_guid.display = function(value)
  return "Instrument Guid: "..value
end

-- Dissect: Instrument Guid
cme_globex_derived_sbe_v12_0.instrument_guid.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_derived_sbe_v12_0.instrument_guid.size
  local range = buffer(offset, length)
  local value = cme_globex_derived_sbe_v12_0.instrument_guid.parse(range)
  local display = cme_globex_derived_sbe_v12_0.instrument_guid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_derived_sbe_v12_0.fields.instrument_guid, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Entry Px: Market Data entry price

cme_globex_derived_sbe_v12_0.md_entry_px = {}

-- Size: Md Entry Px
cme_globex_derived_sbe_v12_0.md_entry_px.size = 8

-- Parse: Md Entry Px
cme_globex_derived_sbe_v12_0.md_entry_px.parse = TvbRange.le_int64

-- Display: Md Entry Px
cme_globex_derived_sbe_v12_0.md_entry_px.display = function(value)
  return "Md Entry Px: "..value
end

-- Translate: Md Entry Px
cme_globex_derived_sbe_v12_0.md_entry_px.translate = function(raw)
  return raw:tonumber()/1000000000
end

-- Dissect: Md Entry Px
cme_globex_derived_sbe_v12_0.md_entry_px.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_derived_sbe_v12_0.md_entry_px.size
  local range = buffer(offset, length)
  local raw = cme_globex_derived_sbe_v12_0.md_entry_px.parse(range)
  local value = cme_globex_derived_sbe_v12_0.md_entry_px.translate(raw)
  local display = cme_globex_derived_sbe_v12_0.md_entry_px.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_derived_sbe_v12_0.fields.md_entry_px, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Entry Size: Market Data entry size

cme_globex_derived_sbe_v12_0.md_entry_size = {}

-- Size: Md Entry Size
cme_globex_derived_sbe_v12_0.md_entry_size.size = 8

-- Parse: Md Entry Size
cme_globex_derived_sbe_v12_0.md_entry_size.parse = TvbRange.le_uint64

-- Display: Md Entry Size
cme_globex_derived_sbe_v12_0.md_entry_size.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Md Entry Size: No Value"
  end

  return "Md Entry Size: "..value
end

-- Dissect: Md Entry Size
cme_globex_derived_sbe_v12_0.md_entry_size.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_derived_sbe_v12_0.md_entry_size.size
  local range = buffer(offset, length)
  local value = cme_globex_derived_sbe_v12_0.md_entry_size.parse(range)
  local display = cme_globex_derived_sbe_v12_0.md_entry_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_derived_sbe_v12_0.fields.md_entry_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Entry Time: Time of the last market event that contributed to element calculation or
-- publication

cme_globex_derived_sbe_v12_0.md_entry_time = {}

-- Size: Md Entry Time
cme_globex_derived_sbe_v12_0.md_entry_time.size = 8

-- Parse: Md Entry Time
cme_globex_derived_sbe_v12_0.md_entry_time.parse = TvbRange.le_uint64

-- Dissect: Md Entry Time
cme_globex_derived_sbe_v12_0.md_entry_time.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_derived_sbe_v12_0.md_entry_time.size
  local range = buffer(offset, length)
  local value = cme_globex_derived_sbe_v12_0.md_entry_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cme_globex_derived_sbe_v12_0.fields.md_entry_time
  if cme_globex_derived_sbe_v12_0.timestamp_format == 3 then field = omi_cme_globex_derived_sbe_v12_0.fields.md_entry_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Message Sequence Number: Packet Sequence Number

cme_globex_derived_sbe_v12_0.message_sequence_number = {}

-- Size: Message Sequence Number
cme_globex_derived_sbe_v12_0.message_sequence_number.size = 4

-- Parse: Message Sequence Number
cme_globex_derived_sbe_v12_0.message_sequence_number.parse = TvbRange.le_uint

-- Display: Message Sequence Number
cme_globex_derived_sbe_v12_0.message_sequence_number.display = function(value)
  return "Message Sequence Number: "..value
end

-- Dissect: Message Sequence Number
cme_globex_derived_sbe_v12_0.message_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_derived_sbe_v12_0.message_sequence_number.size
  local range = buffer(offset, length)
  local value = cme_globex_derived_sbe_v12_0.message_sequence_number.parse(range)
  local display = cme_globex_derived_sbe_v12_0.message_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_derived_sbe_v12_0.fields.message_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Size

cme_globex_derived_sbe_v12_0.message_size = {}

-- Size: Message Size
cme_globex_derived_sbe_v12_0.message_size.size = 2

-- Parse: Message Size
cme_globex_derived_sbe_v12_0.message_size.parse = TvbRange.le_uint

-- Display: Message Size
cme_globex_derived_sbe_v12_0.message_size.display = function(value)
  return "Message Size: "..value
end

-- Dissect: Message Size
cme_globex_derived_sbe_v12_0.message_size.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_derived_sbe_v12_0.message_size.size
  local range = buffer(offset, length)
  local value = cme_globex_derived_sbe_v12_0.message_size.parse(range)
  local display = cme_globex_derived_sbe_v12_0.message_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_derived_sbe_v12_0.fields.message_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Num In Group

cme_globex_derived_sbe_v12_0.num_in_group = {}

-- Size: Num In Group
cme_globex_derived_sbe_v12_0.num_in_group.size = 1

-- Parse: Num In Group
cme_globex_derived_sbe_v12_0.num_in_group.parse = TvbRange.uint

-- Display: Num In Group
cme_globex_derived_sbe_v12_0.num_in_group.display = function(value)
  return "Num In Group: "..value
end

-- Dissect: Num In Group
cme_globex_derived_sbe_v12_0.num_in_group.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_derived_sbe_v12_0.num_in_group.size
  local range = buffer(offset, length)
  local value = cme_globex_derived_sbe_v12_0.num_in_group.parse(range)
  local display = cme_globex_derived_sbe_v12_0.num_in_group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_derived_sbe_v12_0.fields.num_in_group, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Open Close Settl Flag: Previous day elements, Global or Regional, will contain the value 4 -
-- entry from previous business date

cme_globex_derived_sbe_v12_0.open_close_settl_flag = {}

-- Size: Open Close Settl Flag
cme_globex_derived_sbe_v12_0.open_close_settl_flag.size = 1

-- Parse: Open Close Settl Flag
cme_globex_derived_sbe_v12_0.open_close_settl_flag.parse = TvbRange.uint

-- Display: Open Close Settl Flag
cme_globex_derived_sbe_v12_0.open_close_settl_flag.labels = {
  [0] = "Open Close Settl Flag: Current Day (0)",
  [4] = "Open Close Settl Flag: Previous Day (4)",
}

cme_globex_derived_sbe_v12_0.open_close_settl_flag.display = function(value)
  return cme_globex_derived_sbe_v12_0.open_close_settl_flag.labels[value] or "Open Close Settl Flag: Unknown("..value..")"
end

-- Dissect: Open Close Settl Flag
cme_globex_derived_sbe_v12_0.open_close_settl_flag.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_derived_sbe_v12_0.open_close_settl_flag.size
  local range = buffer(offset, length)
  local value = cme_globex_derived_sbe_v12_0.open_close_settl_flag.parse(range)
  local display = cme_globex_derived_sbe_v12_0.open_close_settl_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_derived_sbe_v12_0.fields.open_close_settl_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Packet Sequence Number

cme_globex_derived_sbe_v12_0.packet_sequence_number = {}

-- Size: Packet Sequence Number
cme_globex_derived_sbe_v12_0.packet_sequence_number.size = 4

-- Parse: Packet Sequence Number
cme_globex_derived_sbe_v12_0.packet_sequence_number.parse = TvbRange.le_uint

-- Display: Packet Sequence Number
cme_globex_derived_sbe_v12_0.packet_sequence_number.display = function(value)
  return "Packet Sequence Number: "..value
end

-- Dissect: Packet Sequence Number
cme_globex_derived_sbe_v12_0.packet_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_derived_sbe_v12_0.packet_sequence_number.size
  local range = buffer(offset, length)
  local value = cme_globex_derived_sbe_v12_0.packet_sequence_number.parse(range)
  local display = cme_globex_derived_sbe_v12_0.packet_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_derived_sbe_v12_0.fields.packet_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Schema Id

cme_globex_derived_sbe_v12_0.schema_id = {}

-- Size: Schema Id
cme_globex_derived_sbe_v12_0.schema_id.size = 2

-- Parse: Schema Id
cme_globex_derived_sbe_v12_0.schema_id.parse = TvbRange.le_uint

-- Display: Schema Id
cme_globex_derived_sbe_v12_0.schema_id.display = function(value)
  if value == 12 then
    return "Schema Id: Derivedmktdata (12)"
  end

  return "Schema Id: Unknown("..value..")"
end

-- Dissect: Schema Id
cme_globex_derived_sbe_v12_0.schema_id.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_derived_sbe_v12_0.schema_id.size
  local range = buffer(offset, length)
  local value = cme_globex_derived_sbe_v12_0.schema_id.parse(range)
  local display = cme_globex_derived_sbe_v12_0.schema_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_derived_sbe_v12_0.fields.schema_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Id: SecurityID as referenced in MDP3 and Ilink3 protocols

cme_globex_derived_sbe_v12_0.security_id = {}

-- Size: Security Id
cme_globex_derived_sbe_v12_0.security_id.size = 4

-- Parse: Security Id
cme_globex_derived_sbe_v12_0.security_id.parse = TvbRange.le_int

-- Display: Security Id
cme_globex_derived_sbe_v12_0.security_id.display = function(value)
  return "Security Id: "..value
end

-- Dissect: Security Id
cme_globex_derived_sbe_v12_0.security_id.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_derived_sbe_v12_0.security_id.size
  local range = buffer(offset, length)
  local value = cme_globex_derived_sbe_v12_0.security_id.parse(range)
  local display = cme_globex_derived_sbe_v12_0.security_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_derived_sbe_v12_0.fields.security_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Trading Event: Signals the start of the next Global day or a Global day roll

cme_globex_derived_sbe_v12_0.security_trading_event = {}

-- Size: Security Trading Event
cme_globex_derived_sbe_v12_0.security_trading_event.size = 1

-- Parse: Security Trading Event
cme_globex_derived_sbe_v12_0.security_trading_event.parse = TvbRange.uint

-- Display: Security Trading Event
cme_globex_derived_sbe_v12_0.security_trading_event.labels = {
  [4] = "Security Trading Event: Global Day Roll (4)",
}

cme_globex_derived_sbe_v12_0.security_trading_event.display = function(value)
  return cme_globex_derived_sbe_v12_0.security_trading_event.labels[value] or "Security Trading Event: Unknown("..value..")"
end

-- Dissect: Security Trading Event
cme_globex_derived_sbe_v12_0.security_trading_event.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_derived_sbe_v12_0.security_trading_event.size
  local range = buffer(offset, length)
  local value = cme_globex_derived_sbe_v12_0.security_trading_event.parse(range)
  local display = cme_globex_derived_sbe_v12_0.security_trading_event.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_derived_sbe_v12_0.fields.security_trading_event, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sending Time: Packet Sending Time

cme_globex_derived_sbe_v12_0.sending_time = {}

-- Size: Sending Time
cme_globex_derived_sbe_v12_0.sending_time.size = 8

-- Parse: Sending Time
cme_globex_derived_sbe_v12_0.sending_time.parse = TvbRange.le_uint64

-- Dissect: Sending Time
cme_globex_derived_sbe_v12_0.sending_time.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_derived_sbe_v12_0.sending_time.size
  local range = buffer(offset, length)
  local value = cme_globex_derived_sbe_v12_0.sending_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cme_globex_derived_sbe_v12_0.fields.sending_time
  if cme_globex_derived_sbe_v12_0.timestamp_format == 3 then field = omi_cme_globex_derived_sbe_v12_0.fields.sending_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Spectrum Md Entry Type: Market Data entry type, identifies the element

cme_globex_derived_sbe_v12_0.spectrum_md_entry_type = {}

-- Size: Spectrum Md Entry Type
cme_globex_derived_sbe_v12_0.spectrum_md_entry_type.size = 1

-- Display: Spectrum Md Entry Type
cme_globex_derived_sbe_v12_0.spectrum_md_entry_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Spectrum Md Entry Type: No Value"
  end

  if value == "9" then
    return "Spectrum Md Entry Type: Vwap (9)"
  end
  if value == "t" then
    return "Spectrum Md Entry Type: Twap (t)"
  end

  return "Spectrum Md Entry Type: Unknown("..value..")"
end

-- Dissect: Spectrum Md Entry Type
cme_globex_derived_sbe_v12_0.spectrum_md_entry_type.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_derived_sbe_v12_0.spectrum_md_entry_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cme_globex_derived_sbe_v12_0.spectrum_md_entry_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_derived_sbe_v12_0.fields.spectrum_md_entry_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol: Unique instrument symbol

cme_globex_derived_sbe_v12_0.symbol = {}

-- Size: Symbol
cme_globex_derived_sbe_v12_0.symbol.size = 20

-- Display: Symbol
cme_globex_derived_sbe_v12_0.symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Symbol: No Value"
  end

  return "Symbol: "..value
end

-- Dissect: Symbol
cme_globex_derived_sbe_v12_0.symbol.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_derived_sbe_v12_0.symbol.size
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

  local display = cme_globex_derived_sbe_v12_0.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_derived_sbe_v12_0.fields.symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tcp Sending Time: Packet Sending Time

cme_globex_derived_sbe_v12_0.tcp_sending_time = {}

-- Size: Tcp Sending Time
cme_globex_derived_sbe_v12_0.tcp_sending_time.size = 8

-- Parse: Tcp Sending Time
cme_globex_derived_sbe_v12_0.tcp_sending_time.parse = TvbRange.le_uint64

-- Display: Tcp Sending Time
cme_globex_derived_sbe_v12_0.tcp_sending_time.display = function(value)
  return "Tcp Sending Time: "..value
end

-- Dissect: Tcp Sending Time
cme_globex_derived_sbe_v12_0.tcp_sending_time.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_derived_sbe_v12_0.tcp_sending_time.size
  local range = buffer(offset, length)
  local value = cme_globex_derived_sbe_v12_0.tcp_sending_time.parse(range)
  local display = cme_globex_derived_sbe_v12_0.tcp_sending_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_derived_sbe_v12_0.fields.tcp_sending_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Template Id

cme_globex_derived_sbe_v12_0.template_id = {}

-- Size: Template Id
cme_globex_derived_sbe_v12_0.template_id.size = 2

-- Parse: Template Id
cme_globex_derived_sbe_v12_0.template_id.parse = TvbRange.le_uint

-- Display: Template Id
cme_globex_derived_sbe_v12_0.template_id.labels = {
  [302] = "Template Id: Admin Heartbeat (302)",
  [303] = "Template Id: Md Incremental Refresh Spectrum (303)",
  [304] = "Template Id: Md Incremental Refresh Ticker (304)",
  [305] = "Template Id: Md Snapshot Refresh Spectrum (305)",
  [306] = "Template Id: Md Snapshot Refresh Ticker (306)",
  [307] = "Template Id: Global Day Roll (307)",
}

cme_globex_derived_sbe_v12_0.template_id.display = function(value)
  return cme_globex_derived_sbe_v12_0.template_id.labels[value] or "Template Id: Unknown("..value..")"
end

-- Dissect: Template Id
cme_globex_derived_sbe_v12_0.template_id.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_derived_sbe_v12_0.template_id.size
  local range = buffer(offset, length)
  local value = cme_globex_derived_sbe_v12_0.template_id.parse(range)
  local display = cme_globex_derived_sbe_v12_0.template_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_derived_sbe_v12_0.fields.template_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ticker Md Entry Type: Market Data entry type, identifies the element

cme_globex_derived_sbe_v12_0.ticker_md_entry_type = {}

-- Size: Ticker Md Entry Type
cme_globex_derived_sbe_v12_0.ticker_md_entry_type.size = 1

-- Display: Ticker Md Entry Type
cme_globex_derived_sbe_v12_0.ticker_md_entry_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Ticker Md Entry Type: No Value"
  end

  if value == "k" then
    return "Ticker Md Entry Type: Touch High (k)"
  end
  if value == "l" then
    return "Ticker Md Entry Type: Touch Low (l)"
  end
  if value == "m" then
    return "Ticker Md Entry Type: Open Best Bid (m)"
  end
  if value == "n" then
    return "Ticker Md Entry Type: Open Best Offer (n)"
  end
  if value == "o" then
    return "Ticker Md Entry Type: Close Best Bid (o)"
  end
  if value == "p" then
    return "Ticker Md Entry Type: Close Best Offer (p)"
  end
  if value == "q" then
    return "Ticker Md Entry Type: Market High (q)"
  end
  if value == "r" then
    return "Ticker Md Entry Type: Market Low (r)"
  end
  if value == "w" then
    return "Ticker Md Entry Type: Market Best Offer (w)"
  end
  if value == "x" then
    return "Ticker Md Entry Type: Market Best Bid (x)"
  end
  if value == "y" then
    return "Ticker Md Entry Type: Paid (y)"
  end
  if value == "z" then
    return "Ticker Md Entry Type: Given (z)"
  end

  return "Ticker Md Entry Type: Unknown("..value..")"
end

-- Dissect: Ticker Md Entry Type
cme_globex_derived_sbe_v12_0.ticker_md_entry_type.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_derived_sbe_v12_0.ticker_md_entry_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cme_globex_derived_sbe_v12_0.ticker_md_entry_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_derived_sbe_v12_0.fields.ticker_md_entry_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Session Id: The associated region market hours considered for the calculation of the
-- element. The element is calculated from market events occurring during the region's open-close
-- hours

cme_globex_derived_sbe_v12_0.trading_session_id = {}

-- Size: Trading Session Id
cme_globex_derived_sbe_v12_0.trading_session_id.size = 1

-- Parse: Trading Session Id
cme_globex_derived_sbe_v12_0.trading_session_id.parse = TvbRange.uint

-- Display: Trading Session Id
cme_globex_derived_sbe_v12_0.trading_session_id.display = function(value)
  if value == 255 then
    return "Trading Session Id: No Value"
  end
  if value == 0 then
    return "Trading Session Id: Gl (0)"
  end
  if value == 1 then
    return "Trading Session Id: Sy (1)"
  end
  if value == 2 then
    return "Trading Session Id: Tk (2)"
  end
  if value == 3 then
    return "Trading Session Id: Hk (3)"
  end
  if value == 4 then
    return "Trading Session Id: Ln (4)"
  end
  if value == 5 then
    return "Trading Session Id: Ny (5)"
  end

  return "Trading Session Id: Unknown("..value..")"
end

-- Dissect: Trading Session Id
cme_globex_derived_sbe_v12_0.trading_session_id.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_derived_sbe_v12_0.trading_session_id.size
  local range = buffer(offset, length)
  local value = cme_globex_derived_sbe_v12_0.trading_session_id.parse(range)
  local display = cme_globex_derived_sbe_v12_0.trading_session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_derived_sbe_v12_0.fields.trading_session_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Transact Time: Publication event time, sent in number of nanoseconds since Unix epoch

cme_globex_derived_sbe_v12_0.transact_time = {}

-- Size: Transact Time
cme_globex_derived_sbe_v12_0.transact_time.size = 8

-- Parse: Transact Time
cme_globex_derived_sbe_v12_0.transact_time.parse = TvbRange.le_uint64

-- Dissect: Transact Time
cme_globex_derived_sbe_v12_0.transact_time.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_derived_sbe_v12_0.transact_time.size
  local range = buffer(offset, length)
  local value = cme_globex_derived_sbe_v12_0.transact_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cme_globex_derived_sbe_v12_0.fields.transact_time
  if cme_globex_derived_sbe_v12_0.timestamp_format == 3 then field = omi_cme_globex_derived_sbe_v12_0.fields.transact_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Version

cme_globex_derived_sbe_v12_0.version = {}

-- Size: Version
cme_globex_derived_sbe_v12_0.version.size = 2

-- Parse: Version
cme_globex_derived_sbe_v12_0.version.parse = TvbRange.le_uint

-- Display: Version
cme_globex_derived_sbe_v12_0.version.display = function(value)
  if value == 0 then
    return "Version: 0"
  end

  return "Version: Unknown("..value..")"
end

-- Dissect: Version
cme_globex_derived_sbe_v12_0.version.dissect = function(buffer, offset, packet, parent)
  local length = cme_globex_derived_sbe_v12_0.version.size
  local range = buffer(offset, length)
  local value = cme_globex_derived_sbe_v12_0.version.parse(range)
  local display = cme_globex_derived_sbe_v12_0.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cme_globex_derived_sbe_v12_0.fields.version, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Cme Globex Derived Sbe 12.0
-----------------------------------------------------------------------

-- ***********************************************************************
-- Global Day Roll

cme_globex_derived_sbe_v12_0.global_day_roll = {}

-- Size: Global Day Roll
cme_globex_derived_sbe_v12_0.global_day_roll.size =
  cme_globex_derived_sbe_v12_0.transact_time.size + 
  cme_globex_derived_sbe_v12_0.security_trading_event.size

-- Display: Global Day Roll
cme_globex_derived_sbe_v12_0.global_day_roll.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Global Day Roll
cme_globex_derived_sbe_v12_0.global_day_roll.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: uInt64
  index, transact_time = cme_globex_derived_sbe_v12_0.transact_time.dissect(buffer, index, packet, parent)

  -- Security Trading Event: SecurityTradingEvent
  index, security_trading_event = cme_globex_derived_sbe_v12_0.security_trading_event.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Global Day Roll
cme_globex_derived_sbe_v12_0.global_day_roll.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_derived_sbe_v12_0.fields.global_day_roll, buffer(offset, 0))
    local index = cme_globex_derived_sbe_v12_0.global_day_roll.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_derived_sbe_v12_0.global_day_roll.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_derived_sbe_v12_0.global_day_roll.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Snapshot Refresh Ticker Group: Number of entries in Market Data message

cme_globex_derived_sbe_v12_0.snapshot_refresh_ticker_group = {}

-- Size: Snapshot Refresh Ticker Group
cme_globex_derived_sbe_v12_0.snapshot_refresh_ticker_group.size =
  cme_globex_derived_sbe_v12_0.ticker_md_entry_type.size + 
  cme_globex_derived_sbe_v12_0.md_entry_px.size + 
  cme_globex_derived_sbe_v12_0.md_entry_size.size + 
  cme_globex_derived_sbe_v12_0.md_entry_time.size + 
  cme_globex_derived_sbe_v12_0.open_close_settl_flag.size + 
  cme_globex_derived_sbe_v12_0.trading_session_id.size + 
  cme_globex_derived_sbe_v12_0.aggressor_side.size

-- Display: Snapshot Refresh Ticker Group
cme_globex_derived_sbe_v12_0.snapshot_refresh_ticker_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Snapshot Refresh Ticker Group
cme_globex_derived_sbe_v12_0.snapshot_refresh_ticker_group.fields = function(buffer, offset, packet, parent, snapshot_refresh_ticker_group_index)
  local index = offset

  -- Implicit Snapshot Refresh Ticker Group Index
  if snapshot_refresh_ticker_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_derived_sbe_v12_0.fields.snapshot_refresh_ticker_group_index, snapshot_refresh_ticker_group_index)
    tree.set_generated(iteration)
  end

  -- Ticker Md Entry Type: TickerEntryType
  index, ticker_md_entry_type = cme_globex_derived_sbe_v12_0.ticker_md_entry_type.dissect(buffer, index, packet, parent)

  -- Md Entry Px: PRICE9
  index, md_entry_px = cme_globex_derived_sbe_v12_0.md_entry_px.dissect(buffer, index, packet, parent)

  -- Md Entry Size: uInt64NULL
  index, md_entry_size = cme_globex_derived_sbe_v12_0.md_entry_size.dissect(buffer, index, packet, parent)

  -- Md Entry Time: uInt64
  index, md_entry_time = cme_globex_derived_sbe_v12_0.md_entry_time.dissect(buffer, index, packet, parent)

  -- Open Close Settl Flag: PreviousDayFlag
  index, open_close_settl_flag = cme_globex_derived_sbe_v12_0.open_close_settl_flag.dissect(buffer, index, packet, parent)

  -- Trading Session Id: MarketHrs
  index, trading_session_id = cme_globex_derived_sbe_v12_0.trading_session_id.dissect(buffer, index, packet, parent)

  -- Aggressor Side: AggressorSide
  index, aggressor_side = cme_globex_derived_sbe_v12_0.aggressor_side.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Snapshot Refresh Ticker Group
cme_globex_derived_sbe_v12_0.snapshot_refresh_ticker_group.dissect = function(buffer, offset, packet, parent, snapshot_refresh_ticker_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_derived_sbe_v12_0.fields.snapshot_refresh_ticker_group, buffer(offset, 0))
    local index = cme_globex_derived_sbe_v12_0.snapshot_refresh_ticker_group.fields(buffer, offset, packet, parent, snapshot_refresh_ticker_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_derived_sbe_v12_0.snapshot_refresh_ticker_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_derived_sbe_v12_0.snapshot_refresh_ticker_group.fields(buffer, offset, packet, parent, snapshot_refresh_ticker_group_index)
  end
end

-- ***********************************************************************
-- Group Size: Repeating group dimensions

cme_globex_derived_sbe_v12_0.group_size = {}

-- Size: Group Size
cme_globex_derived_sbe_v12_0.group_size.size =
  cme_globex_derived_sbe_v12_0.block_length.size + 
  cme_globex_derived_sbe_v12_0.num_in_group.size

-- Display: Group Size
cme_globex_derived_sbe_v12_0.group_size.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Group Size
cme_globex_derived_sbe_v12_0.group_size.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Block Length: uint16
  index, block_length = cme_globex_derived_sbe_v12_0.block_length.dissect(buffer, index, packet, parent)

  -- Num In Group: uint8
  index, num_in_group = cme_globex_derived_sbe_v12_0.num_in_group.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Group Size
cme_globex_derived_sbe_v12_0.group_size.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_derived_sbe_v12_0.fields.group_size, buffer(offset, 0))
    local index = cme_globex_derived_sbe_v12_0.group_size.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_derived_sbe_v12_0.group_size.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_derived_sbe_v12_0.group_size.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Snapshot Refresh Ticker Groups: NoMDEntries Block

cme_globex_derived_sbe_v12_0.snapshot_refresh_ticker_groups = {}

-- Calculate size of: Snapshot Refresh Ticker Groups
cme_globex_derived_sbe_v12_0.snapshot_refresh_ticker_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_derived_sbe_v12_0.group_size.size

  -- Calculate field size from count
  local snapshot_refresh_ticker_group_count = buffer(offset + index - 1, 1):uint()
  index = index + snapshot_refresh_ticker_group_count * 28

  return index
end

-- Display: Snapshot Refresh Ticker Groups
cme_globex_derived_sbe_v12_0.snapshot_refresh_ticker_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Snapshot Refresh Ticker Groups
cme_globex_derived_sbe_v12_0.snapshot_refresh_ticker_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_derived_sbe_v12_0.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Snapshot Refresh Ticker Group
  for snapshot_refresh_ticker_group_index = 1, num_in_group do
    index, snapshot_refresh_ticker_group = cme_globex_derived_sbe_v12_0.snapshot_refresh_ticker_group.dissect(buffer, index, packet, parent, snapshot_refresh_ticker_group_index)
  end

  return index
end

-- Dissect: Snapshot Refresh Ticker Groups
cme_globex_derived_sbe_v12_0.snapshot_refresh_ticker_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_derived_sbe_v12_0.fields.snapshot_refresh_ticker_groups, buffer(offset, 0))
    local index = cme_globex_derived_sbe_v12_0.snapshot_refresh_ticker_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_derived_sbe_v12_0.snapshot_refresh_ticker_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_derived_sbe_v12_0.snapshot_refresh_ticker_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Match Event Indicator: EventIndicator bit set

cme_globex_derived_sbe_v12_0.match_event_indicator = {}

-- Size: Match Event Indicator
cme_globex_derived_sbe_v12_0.match_event_indicator.size = 1

-- Parse: Match Event Indicator
cme_globex_derived_sbe_v12_0.match_event_indicator.parse = TvbRange.le_uint

-- Display: Match Event Indicator
cme_globex_derived_sbe_v12_0.match_event_indicator.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Recovery Message flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Recovery Message"
  end
  -- Is End Of Event flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "End Of Event"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Match Event Indicator
cme_globex_derived_sbe_v12_0.match_event_indicator.bits = function(range, value, packet, parent)

  -- Unused Bits 1 To 6: 6 Bit
  tree.add(parent, omi_cme_globex_derived_sbe_v12_0.fields.unused_bits_1_to_6, range, value)

  -- Recovery Message: 1 Bit
  tree.add(parent, omi_cme_globex_derived_sbe_v12_0.fields.recovery_message, range, value)

  -- End Of Event: 1 Bit
  tree.add(parent, omi_cme_globex_derived_sbe_v12_0.fields.end_of_event, range, value)
end

-- Dissect: Match Event Indicator
cme_globex_derived_sbe_v12_0.match_event_indicator.dissect = function(buffer, offset, packet, parent)
  local size = cme_globex_derived_sbe_v12_0.match_event_indicator.size
  local range = buffer(offset, size)
  local value = cme_globex_derived_sbe_v12_0.match_event_indicator.parse(range)
  local display = cme_globex_derived_sbe_v12_0.match_event_indicator.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cme_globex_derived_sbe_v12_0.fields.match_event_indicator, range, display)

  if show.structs then
    cme_globex_derived_sbe_v12_0.match_event_indicator.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Md Snapshot Refresh Ticker

cme_globex_derived_sbe_v12_0.md_snapshot_refresh_ticker = {}

-- Calculate size of: Md Snapshot Refresh Ticker
cme_globex_derived_sbe_v12_0.md_snapshot_refresh_ticker.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_derived_sbe_v12_0.transact_time.size

  index = index + cme_globex_derived_sbe_v12_0.match_event_indicator.size

  index = index + cme_globex_derived_sbe_v12_0.financial_instrument_full_name.size

  index = index + cme_globex_derived_sbe_v12_0.symbol.size

  index = index + cme_globex_derived_sbe_v12_0.instrument_guid.size

  index = index + cme_globex_derived_sbe_v12_0.security_id.size

  index = index + cme_globex_derived_sbe_v12_0.snapshot_refresh_ticker_groups.size(buffer, offset + index)

  return index
end

-- Display: Md Snapshot Refresh Ticker
cme_globex_derived_sbe_v12_0.md_snapshot_refresh_ticker.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Md Snapshot Refresh Ticker
cme_globex_derived_sbe_v12_0.md_snapshot_refresh_ticker.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: uInt64
  index, transact_time = cme_globex_derived_sbe_v12_0.transact_time.dissect(buffer, index, packet, parent)

  -- Match Event Indicator: Struct of 3 fields
  index, match_event_indicator = cme_globex_derived_sbe_v12_0.match_event_indicator.dissect(buffer, index, packet, parent)

  -- Financial Instrument Full Name: LongName
  index, financial_instrument_full_name = cme_globex_derived_sbe_v12_0.financial_instrument_full_name.dissect(buffer, index, packet, parent)

  -- Symbol: Symbol
  index, symbol = cme_globex_derived_sbe_v12_0.symbol.dissect(buffer, index, packet, parent)

  -- Instrument Guid: uInt64
  index, instrument_guid = cme_globex_derived_sbe_v12_0.instrument_guid.dissect(buffer, index, packet, parent)

  -- Security Id: Int32
  index, security_id = cme_globex_derived_sbe_v12_0.security_id.dissect(buffer, index, packet, parent)

  -- Snapshot Refresh Ticker Groups: Struct of 2 fields
  index, snapshot_refresh_ticker_groups = cme_globex_derived_sbe_v12_0.snapshot_refresh_ticker_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Md Snapshot Refresh Ticker
cme_globex_derived_sbe_v12_0.md_snapshot_refresh_ticker.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_derived_sbe_v12_0.fields.md_snapshot_refresh_ticker, buffer(offset, 0))
    local index = cme_globex_derived_sbe_v12_0.md_snapshot_refresh_ticker.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_derived_sbe_v12_0.md_snapshot_refresh_ticker.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_derived_sbe_v12_0.md_snapshot_refresh_ticker.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Snapshot Refresh Spectrum Group: Number of entries in Market Data message

cme_globex_derived_sbe_v12_0.snapshot_refresh_spectrum_group = {}

-- Size: Snapshot Refresh Spectrum Group
cme_globex_derived_sbe_v12_0.snapshot_refresh_spectrum_group.size =
  cme_globex_derived_sbe_v12_0.spectrum_md_entry_type.size + 
  cme_globex_derived_sbe_v12_0.md_entry_px.size + 
  cme_globex_derived_sbe_v12_0.md_entry_size.size + 
  cme_globex_derived_sbe_v12_0.md_entry_time.size

-- Display: Snapshot Refresh Spectrum Group
cme_globex_derived_sbe_v12_0.snapshot_refresh_spectrum_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Snapshot Refresh Spectrum Group
cme_globex_derived_sbe_v12_0.snapshot_refresh_spectrum_group.fields = function(buffer, offset, packet, parent, snapshot_refresh_spectrum_group_index)
  local index = offset

  -- Implicit Snapshot Refresh Spectrum Group Index
  if snapshot_refresh_spectrum_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_derived_sbe_v12_0.fields.snapshot_refresh_spectrum_group_index, snapshot_refresh_spectrum_group_index)
    tree.set_generated(iteration)
  end

  -- Spectrum Md Entry Type: SpectrumEntryType
  index, spectrum_md_entry_type = cme_globex_derived_sbe_v12_0.spectrum_md_entry_type.dissect(buffer, index, packet, parent)

  -- Md Entry Px: PRICE9
  index, md_entry_px = cme_globex_derived_sbe_v12_0.md_entry_px.dissect(buffer, index, packet, parent)

  -- Md Entry Size: uInt64NULL
  index, md_entry_size = cme_globex_derived_sbe_v12_0.md_entry_size.dissect(buffer, index, packet, parent)

  -- Md Entry Time: uInt64
  index, md_entry_time = cme_globex_derived_sbe_v12_0.md_entry_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Snapshot Refresh Spectrum Group
cme_globex_derived_sbe_v12_0.snapshot_refresh_spectrum_group.dissect = function(buffer, offset, packet, parent, snapshot_refresh_spectrum_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_derived_sbe_v12_0.fields.snapshot_refresh_spectrum_group, buffer(offset, 0))
    local index = cme_globex_derived_sbe_v12_0.snapshot_refresh_spectrum_group.fields(buffer, offset, packet, parent, snapshot_refresh_spectrum_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_derived_sbe_v12_0.snapshot_refresh_spectrum_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_derived_sbe_v12_0.snapshot_refresh_spectrum_group.fields(buffer, offset, packet, parent, snapshot_refresh_spectrum_group_index)
  end
end

-- ***********************************************************************
-- Snapshot Refresh Spectrum Groups: NoMDEntries Block

cme_globex_derived_sbe_v12_0.snapshot_refresh_spectrum_groups = {}

-- Calculate size of: Snapshot Refresh Spectrum Groups
cme_globex_derived_sbe_v12_0.snapshot_refresh_spectrum_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_derived_sbe_v12_0.group_size.size

  -- Calculate field size from count
  local snapshot_refresh_spectrum_group_count = buffer(offset + index - 1, 1):uint()
  index = index + snapshot_refresh_spectrum_group_count * 25

  return index
end

-- Display: Snapshot Refresh Spectrum Groups
cme_globex_derived_sbe_v12_0.snapshot_refresh_spectrum_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Snapshot Refresh Spectrum Groups
cme_globex_derived_sbe_v12_0.snapshot_refresh_spectrum_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_derived_sbe_v12_0.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Snapshot Refresh Spectrum Group
  for snapshot_refresh_spectrum_group_index = 1, num_in_group do
    index, snapshot_refresh_spectrum_group = cme_globex_derived_sbe_v12_0.snapshot_refresh_spectrum_group.dissect(buffer, index, packet, parent, snapshot_refresh_spectrum_group_index)
  end

  return index
end

-- Dissect: Snapshot Refresh Spectrum Groups
cme_globex_derived_sbe_v12_0.snapshot_refresh_spectrum_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_derived_sbe_v12_0.fields.snapshot_refresh_spectrum_groups, buffer(offset, 0))
    local index = cme_globex_derived_sbe_v12_0.snapshot_refresh_spectrum_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_derived_sbe_v12_0.snapshot_refresh_spectrum_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_derived_sbe_v12_0.snapshot_refresh_spectrum_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Md Snapshot Refresh Spectrum

cme_globex_derived_sbe_v12_0.md_snapshot_refresh_spectrum = {}

-- Calculate size of: Md Snapshot Refresh Spectrum
cme_globex_derived_sbe_v12_0.md_snapshot_refresh_spectrum.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_derived_sbe_v12_0.transact_time.size

  index = index + cme_globex_derived_sbe_v12_0.match_event_indicator.size

  index = index + cme_globex_derived_sbe_v12_0.financial_instrument_full_name.size

  index = index + cme_globex_derived_sbe_v12_0.symbol.size

  index = index + cme_globex_derived_sbe_v12_0.instrument_guid.size

  index = index + cme_globex_derived_sbe_v12_0.security_id.size

  index = index + cme_globex_derived_sbe_v12_0.snapshot_refresh_spectrum_groups.size(buffer, offset + index)

  return index
end

-- Display: Md Snapshot Refresh Spectrum
cme_globex_derived_sbe_v12_0.md_snapshot_refresh_spectrum.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Md Snapshot Refresh Spectrum
cme_globex_derived_sbe_v12_0.md_snapshot_refresh_spectrum.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: uInt64
  index, transact_time = cme_globex_derived_sbe_v12_0.transact_time.dissect(buffer, index, packet, parent)

  -- Match Event Indicator: Struct of 3 fields
  index, match_event_indicator = cme_globex_derived_sbe_v12_0.match_event_indicator.dissect(buffer, index, packet, parent)

  -- Financial Instrument Full Name: LongName
  index, financial_instrument_full_name = cme_globex_derived_sbe_v12_0.financial_instrument_full_name.dissect(buffer, index, packet, parent)

  -- Symbol: Symbol
  index, symbol = cme_globex_derived_sbe_v12_0.symbol.dissect(buffer, index, packet, parent)

  -- Instrument Guid: uInt64
  index, instrument_guid = cme_globex_derived_sbe_v12_0.instrument_guid.dissect(buffer, index, packet, parent)

  -- Security Id: Int32
  index, security_id = cme_globex_derived_sbe_v12_0.security_id.dissect(buffer, index, packet, parent)

  -- Snapshot Refresh Spectrum Groups: Struct of 2 fields
  index, snapshot_refresh_spectrum_groups = cme_globex_derived_sbe_v12_0.snapshot_refresh_spectrum_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Md Snapshot Refresh Spectrum
cme_globex_derived_sbe_v12_0.md_snapshot_refresh_spectrum.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_derived_sbe_v12_0.fields.md_snapshot_refresh_spectrum, buffer(offset, 0))
    local index = cme_globex_derived_sbe_v12_0.md_snapshot_refresh_spectrum.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_derived_sbe_v12_0.md_snapshot_refresh_spectrum.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_derived_sbe_v12_0.md_snapshot_refresh_spectrum.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Incremental Refresh Ticker Group: Number of entries in Market Data message

cme_globex_derived_sbe_v12_0.incremental_refresh_ticker_group = {}

-- Size: Incremental Refresh Ticker Group
cme_globex_derived_sbe_v12_0.incremental_refresh_ticker_group.size =
  cme_globex_derived_sbe_v12_0.ticker_md_entry_type.size + 
  cme_globex_derived_sbe_v12_0.security_id.size + 
  cme_globex_derived_sbe_v12_0.symbol.size + 
  cme_globex_derived_sbe_v12_0.instrument_guid.size + 
  cme_globex_derived_sbe_v12_0.financial_instrument_full_name.size + 
  cme_globex_derived_sbe_v12_0.md_entry_px.size + 
  cme_globex_derived_sbe_v12_0.md_entry_size.size + 
  cme_globex_derived_sbe_v12_0.md_entry_time.size + 
  cme_globex_derived_sbe_v12_0.open_close_settl_flag.size + 
  cme_globex_derived_sbe_v12_0.trading_session_id.size + 
  cme_globex_derived_sbe_v12_0.aggressor_side.size

-- Display: Incremental Refresh Ticker Group
cme_globex_derived_sbe_v12_0.incremental_refresh_ticker_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Incremental Refresh Ticker Group
cme_globex_derived_sbe_v12_0.incremental_refresh_ticker_group.fields = function(buffer, offset, packet, parent, incremental_refresh_ticker_group_index)
  local index = offset

  -- Implicit Incremental Refresh Ticker Group Index
  if incremental_refresh_ticker_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_derived_sbe_v12_0.fields.incremental_refresh_ticker_group_index, incremental_refresh_ticker_group_index)
    tree.set_generated(iteration)
  end

  -- Ticker Md Entry Type: TickerEntryType
  index, ticker_md_entry_type = cme_globex_derived_sbe_v12_0.ticker_md_entry_type.dissect(buffer, index, packet, parent)

  -- Security Id: Int32
  index, security_id = cme_globex_derived_sbe_v12_0.security_id.dissect(buffer, index, packet, parent)

  -- Symbol: Symbol
  index, symbol = cme_globex_derived_sbe_v12_0.symbol.dissect(buffer, index, packet, parent)

  -- Instrument Guid: uInt64
  index, instrument_guid = cme_globex_derived_sbe_v12_0.instrument_guid.dissect(buffer, index, packet, parent)

  -- Financial Instrument Full Name: LongName
  index, financial_instrument_full_name = cme_globex_derived_sbe_v12_0.financial_instrument_full_name.dissect(buffer, index, packet, parent)

  -- Md Entry Px: PRICE9
  index, md_entry_px = cme_globex_derived_sbe_v12_0.md_entry_px.dissect(buffer, index, packet, parent)

  -- Md Entry Size: uInt64NULL
  index, md_entry_size = cme_globex_derived_sbe_v12_0.md_entry_size.dissect(buffer, index, packet, parent)

  -- Md Entry Time: uInt64
  index, md_entry_time = cme_globex_derived_sbe_v12_0.md_entry_time.dissect(buffer, index, packet, parent)

  -- Open Close Settl Flag: PreviousDayFlag
  index, open_close_settl_flag = cme_globex_derived_sbe_v12_0.open_close_settl_flag.dissect(buffer, index, packet, parent)

  -- Trading Session Id: MarketHrs
  index, trading_session_id = cme_globex_derived_sbe_v12_0.trading_session_id.dissect(buffer, index, packet, parent)

  -- Aggressor Side: AggressorSide
  index, aggressor_side = cme_globex_derived_sbe_v12_0.aggressor_side.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Incremental Refresh Ticker Group
cme_globex_derived_sbe_v12_0.incremental_refresh_ticker_group.dissect = function(buffer, offset, packet, parent, incremental_refresh_ticker_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_derived_sbe_v12_0.fields.incremental_refresh_ticker_group, buffer(offset, 0))
    local index = cme_globex_derived_sbe_v12_0.incremental_refresh_ticker_group.fields(buffer, offset, packet, parent, incremental_refresh_ticker_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_derived_sbe_v12_0.incremental_refresh_ticker_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_derived_sbe_v12_0.incremental_refresh_ticker_group.fields(buffer, offset, packet, parent, incremental_refresh_ticker_group_index)
  end
end

-- ***********************************************************************
-- Incremental Refresh Ticker Groups: NoMDEntries Block

cme_globex_derived_sbe_v12_0.incremental_refresh_ticker_groups = {}

-- Calculate size of: Incremental Refresh Ticker Groups
cme_globex_derived_sbe_v12_0.incremental_refresh_ticker_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_derived_sbe_v12_0.group_size.size

  -- Calculate field size from count
  local incremental_refresh_ticker_group_count = buffer(offset + index - 1, 1):uint()
  index = index + incremental_refresh_ticker_group_count * 95

  return index
end

-- Display: Incremental Refresh Ticker Groups
cme_globex_derived_sbe_v12_0.incremental_refresh_ticker_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Incremental Refresh Ticker Groups
cme_globex_derived_sbe_v12_0.incremental_refresh_ticker_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_derived_sbe_v12_0.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Incremental Refresh Ticker Group
  for incremental_refresh_ticker_group_index = 1, num_in_group do
    index, incremental_refresh_ticker_group = cme_globex_derived_sbe_v12_0.incremental_refresh_ticker_group.dissect(buffer, index, packet, parent, incremental_refresh_ticker_group_index)
  end

  return index
end

-- Dissect: Incremental Refresh Ticker Groups
cme_globex_derived_sbe_v12_0.incremental_refresh_ticker_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_derived_sbe_v12_0.fields.incremental_refresh_ticker_groups, buffer(offset, 0))
    local index = cme_globex_derived_sbe_v12_0.incremental_refresh_ticker_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_derived_sbe_v12_0.incremental_refresh_ticker_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_derived_sbe_v12_0.incremental_refresh_ticker_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Md Incremental Refresh Ticker

cme_globex_derived_sbe_v12_0.md_incremental_refresh_ticker = {}

-- Calculate size of: Md Incremental Refresh Ticker
cme_globex_derived_sbe_v12_0.md_incremental_refresh_ticker.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_derived_sbe_v12_0.transact_time.size

  index = index + cme_globex_derived_sbe_v12_0.match_event_indicator.size

  index = index + cme_globex_derived_sbe_v12_0.incremental_refresh_ticker_groups.size(buffer, offset + index)

  return index
end

-- Display: Md Incremental Refresh Ticker
cme_globex_derived_sbe_v12_0.md_incremental_refresh_ticker.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Md Incremental Refresh Ticker
cme_globex_derived_sbe_v12_0.md_incremental_refresh_ticker.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: uInt64
  index, transact_time = cme_globex_derived_sbe_v12_0.transact_time.dissect(buffer, index, packet, parent)

  -- Match Event Indicator: Struct of 3 fields
  index, match_event_indicator = cme_globex_derived_sbe_v12_0.match_event_indicator.dissect(buffer, index, packet, parent)

  -- Incremental Refresh Ticker Groups: Struct of 2 fields
  index, incremental_refresh_ticker_groups = cme_globex_derived_sbe_v12_0.incremental_refresh_ticker_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Md Incremental Refresh Ticker
cme_globex_derived_sbe_v12_0.md_incremental_refresh_ticker.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_derived_sbe_v12_0.fields.md_incremental_refresh_ticker, buffer(offset, 0))
    local index = cme_globex_derived_sbe_v12_0.md_incremental_refresh_ticker.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_derived_sbe_v12_0.md_incremental_refresh_ticker.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_derived_sbe_v12_0.md_incremental_refresh_ticker.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Incremental Refresh Spectrum Group: Number of entries in Market Data message

cme_globex_derived_sbe_v12_0.incremental_refresh_spectrum_group = {}

-- Size: Incremental Refresh Spectrum Group
cme_globex_derived_sbe_v12_0.incremental_refresh_spectrum_group.size =
  cme_globex_derived_sbe_v12_0.spectrum_md_entry_type.size + 
  cme_globex_derived_sbe_v12_0.financial_instrument_full_name.size + 
  cme_globex_derived_sbe_v12_0.symbol.size + 
  cme_globex_derived_sbe_v12_0.instrument_guid.size + 
  cme_globex_derived_sbe_v12_0.security_id.size + 
  cme_globex_derived_sbe_v12_0.md_entry_px.size + 
  cme_globex_derived_sbe_v12_0.md_entry_size.size + 
  cme_globex_derived_sbe_v12_0.md_entry_time.size

-- Display: Incremental Refresh Spectrum Group
cme_globex_derived_sbe_v12_0.incremental_refresh_spectrum_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Incremental Refresh Spectrum Group
cme_globex_derived_sbe_v12_0.incremental_refresh_spectrum_group.fields = function(buffer, offset, packet, parent, incremental_refresh_spectrum_group_index)
  local index = offset

  -- Implicit Incremental Refresh Spectrum Group Index
  if incremental_refresh_spectrum_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cme_globex_derived_sbe_v12_0.fields.incremental_refresh_spectrum_group_index, incremental_refresh_spectrum_group_index)
    tree.set_generated(iteration)
  end

  -- Spectrum Md Entry Type: SpectrumEntryType
  index, spectrum_md_entry_type = cme_globex_derived_sbe_v12_0.spectrum_md_entry_type.dissect(buffer, index, packet, parent)

  -- Financial Instrument Full Name: LongName
  index, financial_instrument_full_name = cme_globex_derived_sbe_v12_0.financial_instrument_full_name.dissect(buffer, index, packet, parent)

  -- Symbol: Symbol
  index, symbol = cme_globex_derived_sbe_v12_0.symbol.dissect(buffer, index, packet, parent)

  -- Instrument Guid: uInt64
  index, instrument_guid = cme_globex_derived_sbe_v12_0.instrument_guid.dissect(buffer, index, packet, parent)

  -- Security Id: Int32
  index, security_id = cme_globex_derived_sbe_v12_0.security_id.dissect(buffer, index, packet, parent)

  -- Md Entry Px: PRICE9
  index, md_entry_px = cme_globex_derived_sbe_v12_0.md_entry_px.dissect(buffer, index, packet, parent)

  -- Md Entry Size: uInt64NULL
  index, md_entry_size = cme_globex_derived_sbe_v12_0.md_entry_size.dissect(buffer, index, packet, parent)

  -- Md Entry Time: uInt64
  index, md_entry_time = cme_globex_derived_sbe_v12_0.md_entry_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Incremental Refresh Spectrum Group
cme_globex_derived_sbe_v12_0.incremental_refresh_spectrum_group.dissect = function(buffer, offset, packet, parent, incremental_refresh_spectrum_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_derived_sbe_v12_0.fields.incremental_refresh_spectrum_group, buffer(offset, 0))
    local index = cme_globex_derived_sbe_v12_0.incremental_refresh_spectrum_group.fields(buffer, offset, packet, parent, incremental_refresh_spectrum_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_derived_sbe_v12_0.incremental_refresh_spectrum_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_derived_sbe_v12_0.incremental_refresh_spectrum_group.fields(buffer, offset, packet, parent, incremental_refresh_spectrum_group_index)
  end
end

-- ***********************************************************************
-- Incremental Refresh Spectrum Groups: NoMDEntries Block

cme_globex_derived_sbe_v12_0.incremental_refresh_spectrum_groups = {}

-- Calculate size of: Incremental Refresh Spectrum Groups
cme_globex_derived_sbe_v12_0.incremental_refresh_spectrum_groups.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_derived_sbe_v12_0.group_size.size

  -- Calculate field size from count
  local incremental_refresh_spectrum_group_count = buffer(offset + index - 1, 1):uint()
  index = index + incremental_refresh_spectrum_group_count * 92

  return index
end

-- Display: Incremental Refresh Spectrum Groups
cme_globex_derived_sbe_v12_0.incremental_refresh_spectrum_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Incremental Refresh Spectrum Groups
cme_globex_derived_sbe_v12_0.incremental_refresh_spectrum_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group Size: Struct of 2 fields
  index, group_size = cme_globex_derived_sbe_v12_0.group_size.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Incremental Refresh Spectrum Group
  for incremental_refresh_spectrum_group_index = 1, num_in_group do
    index, incremental_refresh_spectrum_group = cme_globex_derived_sbe_v12_0.incremental_refresh_spectrum_group.dissect(buffer, index, packet, parent, incremental_refresh_spectrum_group_index)
  end

  return index
end

-- Dissect: Incremental Refresh Spectrum Groups
cme_globex_derived_sbe_v12_0.incremental_refresh_spectrum_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_derived_sbe_v12_0.fields.incremental_refresh_spectrum_groups, buffer(offset, 0))
    local index = cme_globex_derived_sbe_v12_0.incremental_refresh_spectrum_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_derived_sbe_v12_0.incremental_refresh_spectrum_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_derived_sbe_v12_0.incremental_refresh_spectrum_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Md Incremental Refresh Spectrum

cme_globex_derived_sbe_v12_0.md_incremental_refresh_spectrum = {}

-- Calculate size of: Md Incremental Refresh Spectrum
cme_globex_derived_sbe_v12_0.md_incremental_refresh_spectrum.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_derived_sbe_v12_0.transact_time.size

  index = index + cme_globex_derived_sbe_v12_0.match_event_indicator.size

  index = index + cme_globex_derived_sbe_v12_0.incremental_refresh_spectrum_groups.size(buffer, offset + index)

  return index
end

-- Display: Md Incremental Refresh Spectrum
cme_globex_derived_sbe_v12_0.md_incremental_refresh_spectrum.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Md Incremental Refresh Spectrum
cme_globex_derived_sbe_v12_0.md_incremental_refresh_spectrum.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: uInt64
  index, transact_time = cme_globex_derived_sbe_v12_0.transact_time.dissect(buffer, index, packet, parent)

  -- Match Event Indicator: Struct of 3 fields
  index, match_event_indicator = cme_globex_derived_sbe_v12_0.match_event_indicator.dissect(buffer, index, packet, parent)

  -- Incremental Refresh Spectrum Groups: Struct of 2 fields
  index, incremental_refresh_spectrum_groups = cme_globex_derived_sbe_v12_0.incremental_refresh_spectrum_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Md Incremental Refresh Spectrum
cme_globex_derived_sbe_v12_0.md_incremental_refresh_spectrum.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_derived_sbe_v12_0.fields.md_incremental_refresh_spectrum, buffer(offset, 0))
    local index = cme_globex_derived_sbe_v12_0.md_incremental_refresh_spectrum.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_derived_sbe_v12_0.md_incremental_refresh_spectrum.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_derived_sbe_v12_0.md_incremental_refresh_spectrum.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Admin Heartbeat

cme_globex_derived_sbe_v12_0.admin_heartbeat = {}

-- Display: Admin Heartbeat
cme_globex_derived_sbe_v12_0.admin_heartbeat.display = function(packet, parent, length)
  return "Admin Heartbeat"
end


-- Dissect: Admin Heartbeat
cme_globex_derived_sbe_v12_0.admin_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = cme_globex_derived_sbe_v12_0.admin_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Payload: Branch

cme_globex_derived_sbe_v12_0.payload = {}

-- Dispatch: Payload
cme_globex_derived_sbe_v12_0.payload.dispatch = {
  [302] = cme_globex_derived_sbe_v12_0.admin_heartbeat.dissect,
  [303] = cme_globex_derived_sbe_v12_0.md_incremental_refresh_spectrum.dissect,
  [304] = cme_globex_derived_sbe_v12_0.md_incremental_refresh_ticker.dissect,
  [305] = cme_globex_derived_sbe_v12_0.md_snapshot_refresh_spectrum.dissect,
  [306] = cme_globex_derived_sbe_v12_0.md_snapshot_refresh_ticker.dissect,
  [307] = cme_globex_derived_sbe_v12_0.global_day_roll.dissect,
}

-- Dissect: Payload
cme_globex_derived_sbe_v12_0.payload.dissect = function(buffer, offset, packet, parent, template_id)
  local dissect = cme_globex_derived_sbe_v12_0.payload.dispatch[template_id]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Simple Binary Header: Template ID and length of message root

cme_globex_derived_sbe_v12_0.simple_binary_header = {}

-- Size: Simple Binary Header
cme_globex_derived_sbe_v12_0.simple_binary_header.size =
  cme_globex_derived_sbe_v12_0.block_length.size + 
  cme_globex_derived_sbe_v12_0.template_id.size + 
  cme_globex_derived_sbe_v12_0.schema_id.size + 
  cme_globex_derived_sbe_v12_0.version.size

-- Display: Simple Binary Header
cme_globex_derived_sbe_v12_0.simple_binary_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Simple Binary Header
cme_globex_derived_sbe_v12_0.simple_binary_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Block Length: uint16
  index, block_length = cme_globex_derived_sbe_v12_0.block_length.dissect(buffer, index, packet, parent)

  -- Template Id: uint16
  index, template_id = cme_globex_derived_sbe_v12_0.template_id.dissect(buffer, index, packet, parent)

  -- Schema Id: uint16
  index, schema_id = cme_globex_derived_sbe_v12_0.schema_id.dissect(buffer, index, packet, parent)

  -- Version: uint16
  index, version = cme_globex_derived_sbe_v12_0.version.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Simple Binary Header
cme_globex_derived_sbe_v12_0.simple_binary_header.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_derived_sbe_v12_0.fields.simple_binary_header, buffer(offset, 0))
    local index = cme_globex_derived_sbe_v12_0.simple_binary_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_derived_sbe_v12_0.simple_binary_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_derived_sbe_v12_0.simple_binary_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message Header: Message Size followed by the Simple Binary Header

cme_globex_derived_sbe_v12_0.message_header = {}

-- Size: Message Header
cme_globex_derived_sbe_v12_0.message_header.size =
  cme_globex_derived_sbe_v12_0.message_size.size + 
  cme_globex_derived_sbe_v12_0.simple_binary_header.size

-- Display: Message Header
cme_globex_derived_sbe_v12_0.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
cme_globex_derived_sbe_v12_0.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Size: 2 Byte Unsigned Fixed Width Integer
  index, message_size = cme_globex_derived_sbe_v12_0.message_size.dissect(buffer, index, packet, parent)

  -- Simple Binary Header: Struct of 4 fields
  index, simple_binary_header = cme_globex_derived_sbe_v12_0.simple_binary_header.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
cme_globex_derived_sbe_v12_0.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_derived_sbe_v12_0.fields.message_header, buffer(offset, 0))
    local index = cme_globex_derived_sbe_v12_0.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_derived_sbe_v12_0.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_derived_sbe_v12_0.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Tcp Message: Cme Market Data Message

cme_globex_derived_sbe_v12_0.tcp_message = {}

-- Calculate size of: Tcp Message
cme_globex_derived_sbe_v12_0.tcp_message.size = function(buffer, offset)
  local index = 0

  index = index + cme_globex_derived_sbe_v12_0.message_header.size

  -- Calculate runtime size of Payload field
  local payload_offset = offset + index
  local payload_type = buffer(payload_offset - 6, 2):le_uint()
  index = index + cme_globex_derived_sbe_v12_0.payload.size(buffer, payload_offset, payload_type)

  return index
end

-- Display: Tcp Message
cme_globex_derived_sbe_v12_0.tcp_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Tcp Message
cme_globex_derived_sbe_v12_0.tcp_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Header: Struct of 2 fields
  index, message_header = cme_globex_derived_sbe_v12_0.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Template Id
  local template_id = buffer(index - 6, 2):le_uint()

  -- Payload: Runtime Type with 6 branches
  index = cme_globex_derived_sbe_v12_0.payload.dissect(buffer, index, packet, parent, template_id)

  return index
end

-- Dissect: Tcp Message
cme_globex_derived_sbe_v12_0.tcp_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_derived_sbe_v12_0.fields.tcp_message, buffer(offset, 0))
    local index = cme_globex_derived_sbe_v12_0.tcp_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_derived_sbe_v12_0.tcp_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_derived_sbe_v12_0.tcp_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Technical Header: Cme Technical Header

cme_globex_derived_sbe_v12_0.technical_header = {}

-- Size: Technical Header
cme_globex_derived_sbe_v12_0.technical_header.size =
  cme_globex_derived_sbe_v12_0.encoding_type.size + 
  cme_globex_derived_sbe_v12_0.message_sequence_number.size + 
  cme_globex_derived_sbe_v12_0.tcp_sending_time.size

-- Display: Technical Header
cme_globex_derived_sbe_v12_0.technical_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Technical Header
cme_globex_derived_sbe_v12_0.technical_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Encoding Type: 2 Byte Unsigned Fixed Width Integer Static
  index, encoding_type = cme_globex_derived_sbe_v12_0.encoding_type.dissect(buffer, index, packet, parent)

  -- Message Sequence Number: 4 Byte Unsigned Fixed Width Integer
  index, message_sequence_number = cme_globex_derived_sbe_v12_0.message_sequence_number.dissect(buffer, index, packet, parent)

  -- Tcp Sending Time: 8 Byte Unsigned Fixed Width Integer
  index, tcp_sending_time = cme_globex_derived_sbe_v12_0.tcp_sending_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Technical Header
cme_globex_derived_sbe_v12_0.technical_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_derived_sbe_v12_0.fields.technical_header, buffer(offset, 0))
    local index = cme_globex_derived_sbe_v12_0.technical_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_derived_sbe_v12_0.technical_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_derived_sbe_v12_0.technical_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Tcp Frame: One technical header framed Cme Sbe message

cme_globex_derived_sbe_v12_0.tcp_frame = {}

-- Display: Tcp Frame
cme_globex_derived_sbe_v12_0.tcp_frame.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Tcp Frame
cme_globex_derived_sbe_v12_0.tcp_frame.fields = function(buffer, offset, packet, parent, size_of_tcp_frame)
  local index = offset

  -- Technical Header: Struct of 3 fields
  index, technical_header = cme_globex_derived_sbe_v12_0.technical_header.dissect(buffer, index, packet, parent)

  -- Tcp Message: Struct of 2 fields
  index, tcp_message = cme_globex_derived_sbe_v12_0.tcp_message.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Tcp Frame
cme_globex_derived_sbe_v12_0.tcp_frame.dissect = function(buffer, offset, packet, parent, size_of_tcp_frame)
  local index = offset + size_of_tcp_frame

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_cme_globex_derived_sbe_v12_0.fields.tcp_frame, buffer(offset, 0))
    local decoded, failure = pcall(cme_globex_derived_sbe_v12_0.tcp_frame.fields, bounded, offset, packet, parent, size_of_tcp_frame)
    if not decoded then
      undecoded(failure, parent, omi_cme_globex_derived_sbe_v12_0.experts.undecoded, "Tcp Frame does not decode within its "..size_of_tcp_frame.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_cme_globex_derived_sbe_v12_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Tcp Frame reads "..(failure - offset).." of its "..size_of_tcp_frame.." bytes")
    end
    tree.set_len(parent, size_of_tcp_frame)
    local display = cme_globex_derived_sbe_v12_0.tcp_frame.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(cme_globex_derived_sbe_v12_0.tcp_frame.fields, bounded, offset, packet, parent, size_of_tcp_frame)
    if not decoded then
      undecoded(failure, parent, omi_cme_globex_derived_sbe_v12_0.experts.undecoded, "Tcp Frame does not decode within its "..size_of_tcp_frame.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_cme_globex_derived_sbe_v12_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Tcp Frame reads "..(failure - offset).." of its "..size_of_tcp_frame.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Tcp Frame
local tcp_frame_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < 14 + cme_globex_derived_sbe_v12_0.message_header.size then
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

cme_globex_derived_sbe_v12_0.tcp_packet = {}

-- Verify required size of Tcp packet
cme_globex_derived_sbe_v12_0.tcp_packet.requiredsize = function(buffer)
  return buffer:len() >= cme_globex_derived_sbe_v12_0.technical_header.size + cme_globex_derived_sbe_v12_0.message_header.size
end

-- Dissect Tcp Packet
cme_globex_derived_sbe_v12_0.tcp_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Tcp Frame
  local end_of_payload = buffer:len()

  -- Tcp Frame: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_tcp_frame = tcp_frame_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_tcp_frame < 24 then
      parent:add_proto_expert_info(omi_cme_globex_derived_sbe_v12_0.experts.message_size_too_small, "Tcp Frame of "..size_of_tcp_frame.." bytes ends inside its Message Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_tcp_frame):tvb()
      index = cme_globex_derived_sbe_v12_0.tcp_frame.dissect(frame, index, packet, parent, size_of_tcp_frame)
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

cme_globex_derived_sbe_v12_0.mdp3_message = {}

-- Display: Mdp3 Message
cme_globex_derived_sbe_v12_0.mdp3_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mdp3 Message
cme_globex_derived_sbe_v12_0.mdp3_message.fields = function(buffer, offset, packet, parent, size_of_mdp3_message)
  local index = offset

  -- Message Header: Struct of 2 fields
  index, message_header = cme_globex_derived_sbe_v12_0.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Template Id
  local template_id = buffer(index - 6, 2):le_uint()

  -- Payload: Runtime Type with 6 branches
  index = cme_globex_derived_sbe_v12_0.payload.dissect(buffer, index, packet, parent, template_id)

  return index
end

-- Dissect: Mdp3 Message
cme_globex_derived_sbe_v12_0.mdp3_message.dissect = function(buffer, offset, packet, parent, size_of_mdp3_message)
  local index = offset + size_of_mdp3_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_cme_globex_derived_sbe_v12_0.fields.mdp3_message, buffer(offset, 0))
    local decoded, failure = pcall(cme_globex_derived_sbe_v12_0.mdp3_message.fields, bounded, offset, packet, parent, size_of_mdp3_message)
    if not decoded then
      undecoded(failure, parent, omi_cme_globex_derived_sbe_v12_0.experts.undecoded, "Mdp3 Message does not decode within its "..size_of_mdp3_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_cme_globex_derived_sbe_v12_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Mdp3 Message reads "..(failure - offset).." of its "..size_of_mdp3_message.." bytes")
    end
    tree.set_len(parent, size_of_mdp3_message)
    local display = cme_globex_derived_sbe_v12_0.mdp3_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(cme_globex_derived_sbe_v12_0.mdp3_message.fields, bounded, offset, packet, parent, size_of_mdp3_message)
    if not decoded then
      undecoded(failure, parent, omi_cme_globex_derived_sbe_v12_0.experts.undecoded, "Mdp3 Message does not decode within its "..size_of_mdp3_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_cme_globex_derived_sbe_v12_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Mdp3 Message reads "..(failure - offset).." of its "..size_of_mdp3_message.." bytes")
    end

    return index
  end
end

-- ***********************************************************************
-- Binary Packet Header: Cme Mdp Packet Header

cme_globex_derived_sbe_v12_0.binary_packet_header = {}

-- Size: Binary Packet Header
cme_globex_derived_sbe_v12_0.binary_packet_header.size =
  cme_globex_derived_sbe_v12_0.packet_sequence_number.size + 
  cme_globex_derived_sbe_v12_0.sending_time.size

-- Display: Binary Packet Header
cme_globex_derived_sbe_v12_0.binary_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Binary Packet Header
cme_globex_derived_sbe_v12_0.binary_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Sequence Number: 4 Byte Unsigned Fixed Width Integer
  index, packet_sequence_number = cme_globex_derived_sbe_v12_0.packet_sequence_number.dissect(buffer, index, packet, parent)

  -- Sending Time: 8 Byte Unsigned Fixed Width Integer
  index, sending_time = cme_globex_derived_sbe_v12_0.sending_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Binary Packet Header
cme_globex_derived_sbe_v12_0.binary_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cme_globex_derived_sbe_v12_0.fields.binary_packet_header, buffer(offset, 0))
    local index = cme_globex_derived_sbe_v12_0.binary_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cme_globex_derived_sbe_v12_0.binary_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cme_globex_derived_sbe_v12_0.binary_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Udp Packet: Cme Mdp Packet

cme_globex_derived_sbe_v12_0.udp_packet = {}

-- Verify required size of Udp packet
cme_globex_derived_sbe_v12_0.udp_packet.requiredsize = function(buffer)
  return buffer:len() >= cme_globex_derived_sbe_v12_0.binary_packet_header.size + cme_globex_derived_sbe_v12_0.message_header.size
end

-- Dissect Udp Packet
cme_globex_derived_sbe_v12_0.udp_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Binary Packet Header: Struct of 2 fields
  index, binary_packet_header = cme_globex_derived_sbe_v12_0.binary_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency for Mdp3 Message
  local end_of_payload = buffer:len()

  -- Mdp3 Message: Struct of 2 fields
  local message_index = 0
  while index < end_of_payload do
    message_index = message_index + 1
    local start_of_entry = index

    -- Stop where the payload ends inside the next size
    if index + 2 > end_of_payload then
      parent:add_proto_expert_info(omi_cme_globex_derived_sbe_v12_0.experts.undecoded, "Message Size runs past the end of the payload")
      break
    end

    -- Dependency element: Message Size
    local message_size = buffer(index, 2):le_uint()

    -- Stop where the size cannot hold what it is read from
    if message_size < 10 then
      parent:add_proto_expert_info(omi_cme_globex_derived_sbe_v12_0.experts.message_size_too_small, "Mdp3 Message of "..message_size.." bytes ends inside its Message Header")
      break
    end

    -- Runtime Size Of: Mdp3 Message
    index, mdp3_message = cme_globex_derived_sbe_v12_0.mdp3_message.dissect(buffer, index, packet, parent, message_size)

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
function omi_cme_globex_derived_sbe_v12_0.init()
end

-- Dissector for Cme Globex Derived Sbe 12.0
function omi_cme_globex_derived_sbe_v12_0.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_cme_globex_derived_sbe_v12_0.name

  if packet.port_type == 3 then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_cme_globex_derived_sbe_v12_0, buffer(), omi_cme_globex_derived_sbe_v12_0.description, "("..buffer:len().." Bytes)")
    return cme_globex_derived_sbe_v12_0.udp_packet.dissect(buffer, packet, protocol)
  end

  if packet.port_type == 2 then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_cme_globex_derived_sbe_v12_0, buffer(), omi_cme_globex_derived_sbe_v12_0.description, "("..buffer:len().." Bytes)")
    return cme_globex_derived_sbe_v12_0.tcp_packet.dissect(buffer, packet, protocol)
  end
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Udp Packet: would its message dispatch accept this frame?
cme_globex_derived_sbe_v12_0.udp_packet.fingerprint = function(buffer)
  if buffer:len() < 18 then
    return false
  end

  local template_id = buffer(16, 2):le_uint()

  -- Admin Heartbeat
  if template_id == 302 then
    return true
  end

  -- Md Incremental Refresh Spectrum
  if template_id == 303 then
    return true
  end

  -- Md Incremental Refresh Ticker
  if template_id == 304 then
    return true
  end

  -- Md Snapshot Refresh Spectrum
  if template_id == 305 then
    return true
  end

  -- Md Snapshot Refresh Ticker
  if template_id == 306 then
    return true
  end

  -- Global Day Roll
  if template_id == 307 then
    return true
  end

  return false
end

-- Fingerprint of Tcp Packet: would its message dispatch accept this frame?
cme_globex_derived_sbe_v12_0.tcp_packet.fingerprint = function(buffer)
  if buffer:len() < 20 then
    return false
  end

  local template_id = buffer(18, 2):le_uint()

  -- Admin Heartbeat
  if template_id == 302 then
    return true
  end

  -- Md Incremental Refresh Spectrum
  if template_id == 303 then
    return true
  end

  -- Md Incremental Refresh Ticker
  if template_id == 304 then
    return true
  end

  -- Md Snapshot Refresh Spectrum
  if template_id == 305 then
    return true
  end

  -- Md Snapshot Refresh Ticker
  if template_id == 306 then
    return true
  end

  -- Global Day Roll
  if template_id == 307 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Verify Schema Id Field
cme_globex_derived_sbe_v12_0.schema_id.udp_packet_verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 18 + 2 then
    return false
  end

  -- Attempt to read field
  local value = buffer(18, 2):le_uint()

  if value == 12 then
    return true
  end

  return false
end

-- Verify Version Field
cme_globex_derived_sbe_v12_0.version.udp_packet_verify = function(buffer)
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
cme_globex_derived_sbe_v12_0.encoding_type.tcp_packet_verify = function(buffer)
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
cme_globex_derived_sbe_v12_0.schema_id.tcp_packet_verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 20 + 2 then
    return false
  end

  -- Attempt to read field
  local value = buffer(20, 2):le_uint()

  if value == 12 then
    return true
  end

  return false
end

-- Verify Version Field
cme_globex_derived_sbe_v12_0.version.tcp_packet_verify = function(buffer)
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

-- Dissector Heuristic for Cme Globex Derived Sbe 12.0 (Udp)
local function omi_cme_globex_derived_sbe_v12_0_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not cme_globex_derived_sbe_v12_0.udp_packet.requiredsize(buffer) then return false end

  -- Verify Schema Id
  if not cme_globex_derived_sbe_v12_0.schema_id.udp_packet_verify(buffer) then return false end

  -- Verify Version
  if not cme_globex_derived_sbe_v12_0.version.udp_packet_verify(buffer) then return false end

  -- Verify the frame matches this udp udp packet message dispatch
  if not cme_globex_derived_sbe_v12_0.udp_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_cme_globex_derived_sbe_v12_0
  omi_cme_globex_derived_sbe_v12_0.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Cme Globex Derived Sbe 12.0 (Tcp)
local function omi_cme_globex_derived_sbe_v12_0_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not cme_globex_derived_sbe_v12_0.tcp_packet.requiredsize(buffer) then return false end

  -- Verify Encoding Type
  if not cme_globex_derived_sbe_v12_0.encoding_type.tcp_packet_verify(buffer) then return false end

  -- Verify Schema Id
  if not cme_globex_derived_sbe_v12_0.schema_id.tcp_packet_verify(buffer) then return false end

  -- Verify Version
  if not cme_globex_derived_sbe_v12_0.version.tcp_packet_verify(buffer) then return false end

  -- Verify the frame matches this tcp tcp packet message dispatch
  if not cme_globex_derived_sbe_v12_0.tcp_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_cme_globex_derived_sbe_v12_0
  omi_cme_globex_derived_sbe_v12_0.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristics for Cme Globex Derived Sbe 12.0
omi_cme_globex_derived_sbe_v12_0:register_heuristic("udp", omi_cme_globex_derived_sbe_v12_0_udp_heuristic)
omi_cme_globex_derived_sbe_v12_0:register_heuristic("tcp", omi_cme_globex_derived_sbe_v12_0_tcp_acceptor_heuristic)

-- Register Cme Globex Derived Sbe 12.0 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_cme_globex_derived_sbe_v12_0)

-- Register Cme Globex Derived Sbe 12.0 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_cme_globex_derived_sbe_v12_0)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: CME Group
--   Version: 12.0
--   Date: Saturday, January 4, 2020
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
