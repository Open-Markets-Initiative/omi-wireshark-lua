-----------------------------------------------------------------------
-- Hkex HkexSecurities Index Omd v1.48 Lua Wireshark Dissector
--
-- Protocol:
--   Organization: Hong Kong Exchanges and Clearing
--   Version: 1.48
--   Date: Thursday, December 10, 2026
--   Model: "Hkex.HkexSecurities.Index.Omd.v1.48"
--   Specification: HKEX_OMDC_Binary_Interface_Specifications_v1.48.pdf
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
-- Protocol Compiler technologies used to produce this file are
-- the subject of patents owned by Scaled Sources LLC.  Those patent
-- rights are retained and are not transferred by this contribution:
--   https://patents.google.com/patent/US12101388B2/en
--   https://patents.google.com/patent/US20240419416A1/en
--   https://patents.google.com/patent/US20260368281A1/en
--
-----------------------------------------------------------------------

-- Hkex HkexSecurities Index Omd 1.48 Protocol
local omi_hkex_hkexsecurities_index_omd_v1_48 = Proto("Omi.Hkex.HkexSecurities.Index.Omd.v1.48", "Hkex HkexSecurities Index Omd 1.48")

-- Protocol table
local hkex_hkexsecurities_index_omd_v1_48 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Hkex HkexSecurities Index Omd 1.48 Fields
omi_hkex_hkexsecurities_index_omd_v1_48.fields.closing_value = ProtoField.new("Closing Value", "hkex.hkexsecurities.index.omd.v1.48.closingvalue", ftypes.DOUBLE, nil, nil, nil, "Last value for an index. 4 implied decimal places.")
omi_hkex_hkexsecurities_index_omd_v1_48.fields.currency_code = ProtoField.new("Currency Code", "hkex.hkexsecurities.index.omd.v1.48.currencycode", ftypes.STRING, nil, nil, nil, "Currency code of Index Turnover. Can be blank if not defined by third party index compilers.")
omi_hkex_hkexsecurities_index_omd_v1_48.fields.dr_status = ProtoField.new("Dr Status", "hkex.hkexsecurities.index.omd.v1.48.drstatus", ftypes.UINT32, nil, nil, nil, "Status during site failover.")
omi_hkex_hkexsecurities_index_omd_v1_48.fields.eas_value = ProtoField.new("Eas Value", "hkex.hkexsecurities.index.omd.v1.48.easvalue", ftypes.DOUBLE, nil, nil, nil, "Estimated Average Settlement Value. 2 implied decimal places.")
omi_hkex_hkexsecurities_index_omd_v1_48.fields.exception = ProtoField.new("Exception", "hkex.hkexsecurities.index.omd.v1.48.exception", ftypes.STRING, nil, nil, nil, "Exception indicator.")
omi_hkex_hkexsecurities_index_omd_v1_48.fields.filler = ProtoField.new("Filler", "hkex.hkexsecurities.index.omd.v1.48.filler", ftypes.BYTES, nil, nil, nil, "Reserved filler byte (OMD does not use payload compression)")
omi_hkex_hkexsecurities_index_omd_v1_48.fields.filler_1 = ProtoField.new("Filler 1", "hkex.hkexsecurities.index.omd.v1.48.filler1", ftypes.BYTES, nil, nil, nil, "Padding.")
omi_hkex_hkexsecurities_index_omd_v1_48.fields.filler_3 = ProtoField.new("Filler 3", "hkex.hkexsecurities.index.omd.v1.48.filler3", ftypes.BYTES, nil, nil, nil, "Padding.")
omi_hkex_hkexsecurities_index_omd_v1_48.fields.high_value = ProtoField.new("High Value", "hkex.hkexsecurities.index.omd.v1.48.highvalue", ftypes.DOUBLE, nil, nil, nil, "Highest value for an index. 4 implied decimal places.")
omi_hkex_hkexsecurities_index_omd_v1_48.fields.index_code = ProtoField.new("Index Code", "hkex.hkexsecurities.index.omd.v1.48.indexcode", ftypes.STRING, nil, nil, nil, "Upstream source's index code or market information identifier.")
omi_hkex_hkexsecurities_index_omd_v1_48.fields.index_source = ProtoField.new("Index Source", "hkex.hkexsecurities.index.omd.v1.48.indexsource", ftypes.STRING, nil, nil, nil, "Index or market information source.")
omi_hkex_hkexsecurities_index_omd_v1_48.fields.index_status = ProtoField.new("Index Status", "hkex.hkexsecurities.index.omd.v1.48.indexstatus", ftypes.STRING, nil, nil, nil, "Index status. Can be blank if not defined by third party index compilers.")
omi_hkex_hkexsecurities_index_omd_v1_48.fields.index_time_utc = ProtoField.new("Index Time", "hkex.hkexsecurities.index.omd.v1.48.indextime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Publisher timestamp. Nanoseconds since Unix epoch UTC, precision to the nearest second.")
omi_hkex_hkexsecurities_index_omd_v1_48.fields.index_time = ProtoField.new("Index Time", "hkex.hkexsecurities.index.omd.v1.48.indextime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Publisher timestamp. Nanoseconds since Unix epoch UTC, precision to the nearest second.")
omi_hkex_hkexsecurities_index_omd_v1_48.fields.index_turnover = ProtoField.new("Index Turnover", "hkex.hkexsecurities.index.omd.v1.48.indexturnover", ftypes.DOUBLE, nil, nil, nil, "Current turnover of underlying constituents. 4 implied decimal places.")
omi_hkex_hkexsecurities_index_omd_v1_48.fields.index_value = ProtoField.new("Index Value", "hkex.hkexsecurities.index.omd.v1.48.indexvalue", ftypes.DOUBLE, nil, nil, nil, "Current value of the index. 4 implied decimal places.")
omi_hkex_hkexsecurities_index_omd_v1_48.fields.index_volume = ProtoField.new("Index Volume", "hkex.hkexsecurities.index.omd.v1.48.indexvolume", ftypes.INT64, nil, nil, nil, "Index volume of underlying constituents. Only applicable for CSI and CES.")
omi_hkex_hkexsecurities_index_omd_v1_48.fields.last_seq_num = ProtoField.new("Last Seq Num", "hkex.hkexsecurities.index.omd.v1.48.lastseqnum", ftypes.UINT32, nil, nil, nil, "Sequence number with which the refresh is synchronized.")
omi_hkex_hkexsecurities_index_omd_v1_48.fields.low_value = ProtoField.new("Low Value", "hkex.hkexsecurities.index.omd.v1.48.lowvalue", ftypes.DOUBLE, nil, nil, nil, "Lowest value for an index. 4 implied decimal places.")
omi_hkex_hkexsecurities_index_omd_v1_48.fields.msg_count = ProtoField.new("Msg Count", "hkex.hkexsecurities.index.omd.v1.48.msgcount", ftypes.UINT8, nil, nil, nil, "Number of messages included in the packet")
omi_hkex_hkexsecurities_index_omd_v1_48.fields.msg_size = ProtoField.new("Msg Size", "hkex.hkexsecurities.index.omd.v1.48.msgsize", ftypes.UINT16, nil, nil, nil, "Length of the message including this field")
omi_hkex_hkexsecurities_index_omd_v1_48.fields.msg_type = ProtoField.new("Msg Type", "hkex.hkexsecurities.index.omd.v1.48.msgtype", ftypes.UINT16, nil, nil, nil, "Code identifying this message type")
omi_hkex_hkexsecurities_index_omd_v1_48.fields.net_chg_prev_day = ProtoField.new("Net Chg Prev Day", "hkex.hkexsecurities.index.omd.v1.48.netchgprevday", ftypes.DOUBLE, nil, nil, nil, "Net change of IndexValue from the previous close, as provided in index source. 4 implied decimal places.")
omi_hkex_hkexsecurities_index_omd_v1_48.fields.net_chg_prev_day_pct = ProtoField.new("Net Chg Prev Day Pct", "hkex.hkexsecurities.index.omd.v1.48.netchgprevdaypct", ftypes.DOUBLE, nil, nil, nil, "Percentage change of IndexValue from the previous close. 4 implied decimal places.")
omi_hkex_hkexsecurities_index_omd_v1_48.fields.new_seq_no = ProtoField.new("New Seq No", "hkex.hkexsecurities.index.omd.v1.48.newseqno", ftypes.UINT32, nil, nil, nil, "New sequence number. Always set to 1.")
omi_hkex_hkexsecurities_index_omd_v1_48.fields.opening_value = ProtoField.new("Opening Value", "hkex.hkexsecurities.index.omd.v1.48.openingvalue", ftypes.DOUBLE, nil, nil, nil, "First value for an index. 4 implied decimal places.")
omi_hkex_hkexsecurities_index_omd_v1_48.fields.pkt_size = ProtoField.new("Pkt Size", "hkex.hkexsecurities.index.omd.v1.48.pktsize", ftypes.UINT16, nil, nil, nil, "Size of the packet including this field")
omi_hkex_hkexsecurities_index_omd_v1_48.fields.previous_ses_close = ProtoField.new("Previous Ses Close", "hkex.hkexsecurities.index.omd.v1.48.previoussesclose", ftypes.DOUBLE, nil, nil, nil, "Previous session closing value (previous day for CSI, CES, S&P; previous session for HSI and TR). 4 implied decimal places.")
omi_hkex_hkexsecurities_index_omd_v1_48.fields.send_time_utc = ProtoField.new("Send Time", "hkex.hkexsecurities.index.omd.v1.48.sendtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Send time of the packet — nanoseconds since Unix epoch UTC (precision to millisecond)")
omi_hkex_hkexsecurities_index_omd_v1_48.fields.send_time = ProtoField.new("Send Time", "hkex.hkexsecurities.index.omd.v1.48.sendtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Send time of the packet — nanoseconds since Unix epoch UTC (precision to millisecond)")
omi_hkex_hkexsecurities_index_omd_v1_48.fields.seq_num = ProtoField.new("Seq Num", "hkex.hkexsecurities.index.omd.v1.48.seqnum", ftypes.UINT32, nil, nil, nil, "Sequence number of the first message in the packet")

-- Hkex HkexSecurities Index Omd 1.48 Framing
omi_hkex_hkexsecurities_index_omd_v1_48.fields.message = ProtoField.new("Message", "hkex.hkexsecurities.index.omd.v1.48.message", ftypes.STRING)
omi_hkex_hkexsecurities_index_omd_v1_48.fields.msg_header = ProtoField.new("Msg Header", "hkex.hkexsecurities.index.omd.v1.48.msgheader", ftypes.STRING, nil, nil, nil, "Omd message header")
omi_hkex_hkexsecurities_index_omd_v1_48.fields.packet = ProtoField.new("Packet", "hkex.hkexsecurities.index.omd.v1.48.packet", ftypes.STRING, nil, nil, nil, "Omd Udp Packet")
omi_hkex_hkexsecurities_index_omd_v1_48.fields.packet_header = ProtoField.new("Packet Header", "hkex.hkexsecurities.index.omd.v1.48.packetheader", ftypes.STRING, nil, nil, nil, "Omd packet header (no payload compression; byte 3 is Filler)")

-- Hkex HkexSecurities Index 1.48 Application Messages
omi_hkex_hkexsecurities_index_omd_v1_48.fields.disaster_recovery_signal_message = ProtoField.new("Disaster Recovery Signal Message", "hkex.hkexsecurities.index.omd.v1.48.disasterrecoverysignalmessage", ftypes.STRING, nil, nil, nil, "The Disaster Recovery (DR) Signal message is sent on a dedicated multicast channel whenever a site failover scenario is triggered.")
omi_hkex_hkexsecurities_index_omd_v1_48.fields.index_data_message = ProtoField.new("Index Data Message", "hkex.hkexsecurities.index.omd.v1.48.indexdatamessage", ftypes.STRING, nil, nil, nil, "The Index Data message contains all the real-time data for a given index. Fields may be populated with null values to indicate when an update is not provided.")
omi_hkex_hkexsecurities_index_omd_v1_48.fields.index_definition_message = ProtoField.new("Index Definition Message", "hkex.hkexsecurities.index.omd.v1.48.indexdefinitionmessage", ftypes.STRING, nil, nil, nil, "The Index Definition message contains the static referential data for the given index and is generated at the start of the business day. May be re-disseminated during trading hours.")
omi_hkex_hkexsecurities_index_omd_v1_48.fields.refresh_complete_message = ProtoField.new("Refresh Complete Message", "hkex.hkexsecurities.index.omd.v1.48.refreshcompletemessage", ftypes.STRING, nil, nil, nil, "This message is published to mark the end of a refresh.")
omi_hkex_hkexsecurities_index_omd_v1_48.fields.sequence_reset_message = ProtoField.new("Sequence Reset Message", "hkex.hkexsecurities.index.omd.v1.48.sequenceresetmessage", ftypes.STRING, nil, nil, nil, "The Sequence Reset message is sent on each multicast channel at start of day. It may also be sent when there is a need for the rectification of stock reference data before market open.")

-- Hkex HkexSecurities Index Omd 1.48 Generated Fields
omi_hkex_hkexsecurities_index_omd_v1_48.fields.message_index = ProtoField.new("Message Index", "hkex.hkexsecurities.index.omd.v1.48.messageindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_hkex_hkexsecurities_index_omd_v1_48.experts.undecoded = ProtoExpert.new("hkex.hkexsecurities.index.omd.v1.48.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_hkex_hkexsecurities_index_omd_v1_48.experts.trailing_bytes = ProtoExpert.new("hkex.hkexsecurities.index.omd.v1.48.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)

-----------------------------------------------------------------------
-- Hkex HkexSecurities Index Omd 1.48 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
hkex_hkexsecurities_index_omd_v1_48.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Hkex HkexSecurities Index Omd 1.48 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.padding = false
show.indexes = true

-- Register Hkex HkexSecurities Index Omd 1.48 Show Options
omi_hkex_hkexsecurities_index_omd_v1_48.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_hkex_hkexsecurities_index_omd_v1_48.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_hkex_hkexsecurities_index_omd_v1_48.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_hkex_hkexsecurities_index_omd_v1_48.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_hkex_hkexsecurities_index_omd_v1_48.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_hkex_hkexsecurities_index_omd_v1_48.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_hkex_hkexsecurities_index_omd_v1_48.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_hkex_hkexsecurities_index_omd_v1_48.prefs.show_application_messages then
    show.application_messages = omi_hkex_hkexsecurities_index_omd_v1_48.prefs.show_application_messages
  end
  if show.headers ~= omi_hkex_hkexsecurities_index_omd_v1_48.prefs.show_headers then
    show.headers = omi_hkex_hkexsecurities_index_omd_v1_48.prefs.show_headers
  end
  if show.padding ~= omi_hkex_hkexsecurities_index_omd_v1_48.prefs.show_padding then
    show.padding = omi_hkex_hkexsecurities_index_omd_v1_48.prefs.show_padding
  end
  if show.structs ~= omi_hkex_hkexsecurities_index_omd_v1_48.prefs.show_structs then
    show.structs = omi_hkex_hkexsecurities_index_omd_v1_48.prefs.show_structs
  end
  if show.indexes ~= omi_hkex_hkexsecurities_index_omd_v1_48.prefs.show_indexes then
    show.indexes = omi_hkex_hkexsecurities_index_omd_v1_48.prefs.show_indexes
  end
  if hkex_hkexsecurities_index_omd_v1_48.timestamp_format ~= omi_hkex_hkexsecurities_index_omd_v1_48.prefs.timestamp_format then
    hkex_hkexsecurities_index_omd_v1_48.timestamp_format = omi_hkex_hkexsecurities_index_omd_v1_48.prefs.timestamp_format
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
-- Hkex HkexSecurities Index Omd 1.48 Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Closing Value: Last value for an index. 4 implied decimal places.

hkex_hkexsecurities_index_omd_v1_48.closing_value = {}

-- Size: Closing Value
hkex_hkexsecurities_index_omd_v1_48.closing_value.size = 8

-- Parse: Closing Value
hkex_hkexsecurities_index_omd_v1_48.closing_value.parse = TvbRange.le_int64

-- Display: Closing Value
hkex_hkexsecurities_index_omd_v1_48.closing_value.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Closing Value: No Value"
  end

  return "Closing Value: "..value
end

-- Translate: Closing Value
hkex_hkexsecurities_index_omd_v1_48.closing_value.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/10000
end

-- Dissect: Closing Value
hkex_hkexsecurities_index_omd_v1_48.closing_value.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_index_omd_v1_48.closing_value.size
  local range = buffer(offset, length)
  local raw = hkex_hkexsecurities_index_omd_v1_48.closing_value.parse(range)
  local value = hkex_hkexsecurities_index_omd_v1_48.closing_value.translate(raw)
  local display = hkex_hkexsecurities_index_omd_v1_48.closing_value.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_index_omd_v1_48.fields.closing_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Currency Code: Currency code of Index Turnover. Can be blank if not defined by third party index
-- compilers.

hkex_hkexsecurities_index_omd_v1_48.currency_code = {}

-- Size: Currency Code
hkex_hkexsecurities_index_omd_v1_48.currency_code.size = 3

-- Display: Currency Code
hkex_hkexsecurities_index_omd_v1_48.currency_code.display = function(value)
  return "Currency Code: "..value
end

-- Dissect: Currency Code
hkex_hkexsecurities_index_omd_v1_48.currency_code.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_index_omd_v1_48.currency_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = hkex_hkexsecurities_index_omd_v1_48.currency_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_index_omd_v1_48.fields.currency_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Dr Status: Status during site failover.

hkex_hkexsecurities_index_omd_v1_48.dr_status = {}

-- Size: Dr Status
hkex_hkexsecurities_index_omd_v1_48.dr_status.size = 4

-- Parse: Dr Status
hkex_hkexsecurities_index_omd_v1_48.dr_status.parse = TvbRange.le_uint

-- Display: Dr Status
hkex_hkexsecurities_index_omd_v1_48.dr_status.labels = {
  [1] = "Dr Status: Dr In Progress (1)",
  [2] = "Dr Status: Dr Completed (2)",
}

hkex_hkexsecurities_index_omd_v1_48.dr_status.display = function(value)
  return hkex_hkexsecurities_index_omd_v1_48.dr_status.labels[value] or "Dr Status: Unknown("..value..")"
end

-- Dissect: Dr Status
hkex_hkexsecurities_index_omd_v1_48.dr_status.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_index_omd_v1_48.dr_status.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_index_omd_v1_48.dr_status.parse(range)
  local display = hkex_hkexsecurities_index_omd_v1_48.dr_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_index_omd_v1_48.fields.dr_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Eas Value: Estimated Average Settlement Value. 2 implied decimal places.

hkex_hkexsecurities_index_omd_v1_48.eas_value = {}

-- Size: Eas Value
hkex_hkexsecurities_index_omd_v1_48.eas_value.size = 8

-- Parse: Eas Value
hkex_hkexsecurities_index_omd_v1_48.eas_value.parse = TvbRange.le_int64

-- Display: Eas Value
hkex_hkexsecurities_index_omd_v1_48.eas_value.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Eas Value: No Value"
  end

  return "Eas Value: "..value
end

-- Translate: Eas Value
hkex_hkexsecurities_index_omd_v1_48.eas_value.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/100
end

-- Dissect: Eas Value
hkex_hkexsecurities_index_omd_v1_48.eas_value.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_index_omd_v1_48.eas_value.size
  local range = buffer(offset, length)
  local raw = hkex_hkexsecurities_index_omd_v1_48.eas_value.parse(range)
  local value = hkex_hkexsecurities_index_omd_v1_48.eas_value.translate(raw)
  local display = hkex_hkexsecurities_index_omd_v1_48.eas_value.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_index_omd_v1_48.fields.eas_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exception: Exception indicator.

hkex_hkexsecurities_index_omd_v1_48.exception = {}

-- Size: Exception
hkex_hkexsecurities_index_omd_v1_48.exception.size = 1

-- Parse: Exception
hkex_hkexsecurities_index_omd_v1_48.exception.parse = TvbRange.string

-- Display: Exception
hkex_hkexsecurities_index_omd_v1_48.exception.display = function(value)
  if value == "#" then
    return "Exception: Index With Hsil Defined Exceptional Rule Applied (#)"
  end
  if value == " " then
    return "Exception: Normal Index (<whitespace>)"
  end

  return "Exception: Unknown("..value..")"
end

-- Dissect: Exception
hkex_hkexsecurities_index_omd_v1_48.exception.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_index_omd_v1_48.exception.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_index_omd_v1_48.exception.parse(range)
  local display = hkex_hkexsecurities_index_omd_v1_48.exception.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_index_omd_v1_48.fields.exception, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Filler: Reserved filler byte (OMD does not use payload compression)

hkex_hkexsecurities_index_omd_v1_48.filler = {}

-- Size: Filler
hkex_hkexsecurities_index_omd_v1_48.filler.size = 1

-- Parse: Filler
hkex_hkexsecurities_index_omd_v1_48.filler.parse = TvbRange.bytes

-- Display: Filler
hkex_hkexsecurities_index_omd_v1_48.filler.display = function(value)
  return "Filler: "..value
end

-- Dissect: Filler
hkex_hkexsecurities_index_omd_v1_48.filler.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_index_omd_v1_48.filler.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_index_omd_v1_48.filler.parse(range):tohex(false, " ")
  local display = hkex_hkexsecurities_index_omd_v1_48.filler.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_index_omd_v1_48.fields.filler, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Filler 1: Padding.

hkex_hkexsecurities_index_omd_v1_48.filler_1 = {}

-- Size: Filler 1
hkex_hkexsecurities_index_omd_v1_48.filler_1.size = 1

-- Parse: Filler 1
hkex_hkexsecurities_index_omd_v1_48.filler_1.parse = TvbRange.bytes

-- Display: Filler 1
hkex_hkexsecurities_index_omd_v1_48.filler_1.display = function(value)
  return "Filler 1: "..value
end

-- Dissect: Filler 1
hkex_hkexsecurities_index_omd_v1_48.filler_1.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_index_omd_v1_48.filler_1.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_index_omd_v1_48.filler_1.parse(range):tohex(false, " ")
  local display = hkex_hkexsecurities_index_omd_v1_48.filler_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_index_omd_v1_48.fields.filler_1, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Filler 3: Padding.

hkex_hkexsecurities_index_omd_v1_48.filler_3 = {}

-- Size: Filler 3
hkex_hkexsecurities_index_omd_v1_48.filler_3.size = 3

-- Parse: Filler 3
hkex_hkexsecurities_index_omd_v1_48.filler_3.parse = TvbRange.bytes

-- Display: Filler 3
hkex_hkexsecurities_index_omd_v1_48.filler_3.display = function(value)
  return "Filler 3: "..value
end

-- Dissect: Filler 3
hkex_hkexsecurities_index_omd_v1_48.filler_3.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_index_omd_v1_48.filler_3.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_index_omd_v1_48.filler_3.parse(range):tohex(false, " ")
  local display = hkex_hkexsecurities_index_omd_v1_48.filler_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_index_omd_v1_48.fields.filler_3, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- High Value: Highest value for an index. 4 implied decimal places.

hkex_hkexsecurities_index_omd_v1_48.high_value = {}

-- Size: High Value
hkex_hkexsecurities_index_omd_v1_48.high_value.size = 8

-- Parse: High Value
hkex_hkexsecurities_index_omd_v1_48.high_value.parse = TvbRange.le_int64

-- Display: High Value
hkex_hkexsecurities_index_omd_v1_48.high_value.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "High Value: No Value"
  end

  return "High Value: "..value
end

-- Translate: High Value
hkex_hkexsecurities_index_omd_v1_48.high_value.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/10000
end

-- Dissect: High Value
hkex_hkexsecurities_index_omd_v1_48.high_value.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_index_omd_v1_48.high_value.size
  local range = buffer(offset, length)
  local raw = hkex_hkexsecurities_index_omd_v1_48.high_value.parse(range)
  local value = hkex_hkexsecurities_index_omd_v1_48.high_value.translate(raw)
  local display = hkex_hkexsecurities_index_omd_v1_48.high_value.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_index_omd_v1_48.fields.high_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Index Code: Upstream source's index code or market information identifier.

hkex_hkexsecurities_index_omd_v1_48.index_code = {}

-- Size: Index Code
hkex_hkexsecurities_index_omd_v1_48.index_code.size = 11

-- Display: Index Code
hkex_hkexsecurities_index_omd_v1_48.index_code.labels = {
  ["CES120"] = "Index Code: Ces China 120 Index (CES120)",
  ["CESA80"] = "Index Code: Ces China A 80 Index (CESA80)",
  ["CESCPD"] = "Index Code: Ces China Mainland Property Developer Index (CESCPD)",
  ["CESFHY"] = "Index Code: Ces Forecast High Dividend Yield Index (CESFHY)",
  ["CESHKM"] = "Index Code: Ces China Hk Mainland Index (CESHKM)",
  ["CES280"] = "Index Code: Ces China 280 Index (CES280)",
  ["CESG10"] = "Index Code: Ces Gaming Top 10 Index (CESG10)",
  ["CES300"] = "Index Code: Ces Stock Connect 300 Index (CES300)",
  ["CES100"] = "Index Code: Ces Stock Connect Hong Kong Select 100 Index (CES100)",
  ["CESHKB"] = "Index Code: Ces Hk Biotechnology Index (CESHKB)",
  ["CESP50"] = "Index Code: Ces Stock Connect Hong Kong Premier 50 Index (CESP50)",
  ["990001"] = "Index Code: Ces China Semiconductor Chips Index (990001)",
  ["CSI300"] = "Index Code: Csi 300 Index (CSI300)",
  ["000942"] = "Index Code: Csi China Mainland Consumer Index (000942)",
  ["H11123"] = "Index Code: Csi Hong Kong Mainland Enterprises 50 Index (H11123)",
  ["H11100"] = "Index Code: Csi Hong Kong 100 Index (H11100)",
  ["H11140"] = "Index Code: Csi Hong Kong Dividend Index (H11140)",
  ["H11144"] = "Index Code: Csi Hong Kong Listed Tradable Mainland Consumption Index (H11144)",
  ["H11143"] = "Index Code: Csi Hong Kong Connect Mainland Real Estate Industry Index (H11143)",
  ["H11120"] = "Index Code: Csi Hong Kong Middle Cap Select Index (H11120)",
  ["H11152"] = "Index Code: Csi Hong Kong Private Owned Mainland Enterprises Index (H11152)",
  ["H11153"] = "Index Code: Csi Hong Kong State Owned Mainland Enterprises Index (H11153)",
  ["H11110"] = "Index Code: Csi Rafi Hong Kong 50 Index (H11110)",
  ["000016"] = "Index Code: Sse 50 Index (000016)",
  ["000021"] = "Index Code: Sse 180 Governance Index (000021)",
  ["000010"] = "Index Code: Sse 180 Index (000010)",
  ["000009"] = "Index Code: Sse 380 Index (000009)",
  ["000066"] = "Index Code: Sse Commodity Equity Index (000066)",
  ["000001"] = "Index Code: Sse Composite Index (000001)",
  ["000015"] = "Index Code: Sse Dividend Index (000015)",
  ["000043"] = "Index Code: Sse Mega Cap Index (000043)",
  ["000044"] = "Index Code: Sse Mid Cap Index (000044)",
  ["000065"] = "Index Code: Sse Industry Top Index (000065)",
  ["0001500"] = "Index Code: Hang Seng China Affiliated Corporations Index (0001500)",
  ["0001400"] = "Index Code: Hang Seng China Enterprises Index (0001400)",
  ["0000100"] = "Index Code: Hang Seng Index (0000100)",
  ["0000101"] = "Index Code: Hsi Sub Indices Finance (0000101)",
  ["0000102"] = "Index Code: Hsi Sub Indices Utilities (0000102)",
  ["0000103"] = "Index Code: Hsi Sub Indices Property (0000103)",
  ["0000104"] = "Index Code: Hsi Sub Indices Commerce Industry (0000104)",
  ["0105000"] = "Index Code: Hsi Volatility Index Vhsi (0105000)",
  ["0200700"] = "Index Code: Hang Seng Mainland Banks Index (0200700)",
  ["0200800"] = "Index Code: Hang Seng Mainland Properties Index (0200800)",
  ["0201000"] = "Index Code: Hang Seng Mainland Oil And Gas Index (0201000)",
  ["0205000"] = "Index Code: Hsi Esg Index (0205000)",
  ["0205100"] = "Index Code: Hscei Esg Index (0205100)",
  ["0207700"] = "Index Code: Hang Seng Biotech Index (0207700)",
  ["0208300"] = "Index Code: Hang Seng Tech Index (0208300)",
  ["0215000"] = "Index Code: Hsi Esg Enhanced Index (0215000)",
  ["0216200"] = "Index Code: Hang Seng Hkex Stock Connect China Enterprises Index (0216200)",
  ["1006800"] = "Index Code: Hang Seng Index Gross Total Return Index (1006800)",
  ["1006801"] = "Index Code: Hang Seng Finance Sub Index Gross Total Return Index (1006801)",
  ["1006802"] = "Index Code: Hang Seng Utilities Sub Index Gross Total Return Index (1006802)",
  ["1006803"] = "Index Code: Hang Seng Properties Sub Index Gross Total Return Index (1006803)",
  ["1006804"] = "Index Code: Hang Seng Index Commerce Industry Sub Index Gross Total Return Index (1006804)",
  ["1007200"] = "Index Code: Hang Seng China Enterprises Index Gross Total Return Index (1007200)",
  ["2006800"] = "Index Code: Hang Seng Index Net Total Return Index (2006800)",
  ["2006801"] = "Index Code: Hang Seng Finance Sub Index Net Total Return Index (2006801)",
  ["2006802"] = "Index Code: Hang Seng Utilities Sub Index Net Total Return Index (2006802)",
  ["2006803"] = "Index Code: Hang Seng Properties Sub Index Net Total Return Index (2006803)",
  ["2006804"] = "Index Code: Hang Seng Index Commerce Industry Sub Index Net Total Return Index (2006804)",
  ["2007200"] = "Index Code: Hang Seng China Enterprises Index Net Total Return Index (2007200)",
  ["HKEXT100"] = "Index Code: Hkex Tech 100 Index (HKEXT100)",
  ["HKEXTT"] = "Index Code: Hkex Tech 100 Total Return Index (HKEXTT)",
  ["HKEXTN"] = "Index Code: Hkex Tech 100 Net Total Return Index (HKEXTN)",
  ["HKEXTR"] = "Index Code: Hkex Tech 100 Index Cny (HKEXTR)",
  ["HKEXTU"] = "Index Code: Hkex Tech 100 Index Usd (HKEXTU)",
  ["HKEXTTR"] = "Index Code: Hkex Tech 100 Total Return Index Cny (HKEXTTR)",
  ["HKEXTTU"] = "Index Code: Hkex Tech 100 Total Return Index Usd (HKEXTTU)",
  ["HKEXTNR"] = "Index Code: Hkex Tech 100 Net Total Return Index Cny (HKEXTNR)",
  ["HKEXTNU"] = "Index Code: Hkex Tech 100 Net Total Return Index Usd (HKEXTNU)",
  ["HKEXUST"] = "Index Code: Hkex Tech Us Tech 100 Index (HKEXUST)",
  ["HKEXUSU"] = "Index Code: Hkex Tech Us Tech 100 Index Usd (HKEXUSU)",
  ["HKEXUSTT"] = "Index Code: Hkex Tech Us Tech 100 Total Return Index (HKEXUSTT)",
  ["HKEXUSTU"] = "Index Code: Hkex Tech Us Tech 100 Total Return Index Usd (HKEXUSTU)",
  ["HKEXUSTN"] = "Index Code: Hkex Tech Us Tech 100 Net Total Return Index (HKEXUSTN)",
  ["HKEXUSNU"] = "Index Code: Hkex Tech Us Tech 100 Net Total Return Index Usd (HKEXUSNU)",
  ["HKEXBML"] = "Index Code: Hkex Bursa Malaysia Large Cap Index (HKEXBML)",
  ["HKEXBMM"] = "Index Code: Hkex Bursa Malaysia Large Cap Index Myr (HKEXBMM)",
  ["HKEXBMU"] = "Index Code: Hkex Bursa Malaysia Large Cap Index Usd (HKEXBMU)",
  ["HKEXBMLT"] = "Index Code: Hkex Bursa Malaysia Large Cap Total Return Index (HKEXBMLT)",
  ["HKEXBMTM"] = "Index Code: Hkex Bursa Malaysia Large Cap Total Return Index Myr (HKEXBMTM)",
  ["HKEXBMTU"] = "Index Code: Hkex Bursa Malaysia Large Cap Total Return Index Usd (HKEXBMTU)",
  ["HKEXBMLN"] = "Index Code: Hkex Bursa Malaysia Large Cap Net Total Return Index (HKEXBMLN)",
  ["HKEXBMNM"] = "Index Code: Hkex Bursa Malaysia Large Cap Net Total Return Index Myr (HKEXBMNM)",
  ["HKEXBMNU"] = "Index Code: Hkex Bursa Malaysia Large Cap Net Total Return Index Usd (HKEXBMNU)",
  ["HKEXKRXS"] = "Index Code: Hkex Krx Semiconductor Index (HKEXKRXS)",
  ["HKEXKRW"] = "Index Code: Hkex Krx Semiconductor Index Krw (HKEXKRW)",
  ["HKEXKRU"] = "Index Code: Hkex Krx Semiconductor Index Usd (HKEXKRU)",
  ["HKEXKRXT"] = "Index Code: Hkex Krx Semiconductor Total Return Index (HKEXKRXT)",
  ["HKEXKRTW"] = "Index Code: Hkex Krx Semiconductor Total Return Index Krw (HKEXKRTW)",
  ["HKEXKRTU"] = "Index Code: Hkex Krx Semiconductor Total Return Index Usd (HKEXKRTU)",
  ["HKEXKRXN"] = "Index Code: Hkex Krx Semiconductor Net Total Return Index (HKEXKRXN)",
  ["HKEXKRNW"] = "Index Code: Hkex Krx Semiconductor Net Total Return Index Krw (HKEXKRNW)",
  ["HKEXKRNU"] = "Index Code: Hkex Krx Semiconductor Net Total Return Index Usd (HKEXKRNU)",
  ["HKEXAI"] = "Index Code: Hkex Artificial Intelligence Index (HKEXAI)",
  ["HKEXAIR"] = "Index Code: Hkex Artificial Intelligence Index Cny (HKEXAIR)",
  ["HKEXAIU"] = "Index Code: Hkex Artificial Intelligence Index Usd (HKEXAIU)",
  ["HKEXAIT"] = "Index Code: Hkex Artificial Intelligence Total Return Index (HKEXAIT)",
  ["HKEXAITR"] = "Index Code: Hkex Artificial Intelligence Total Return Index Cny (HKEXAITR)",
  ["HKEXAITU"] = "Index Code: Hkex Artificial Intelligence Total Return Index Usd (HKEXAITU)",
  ["HKEXAIN"] = "Index Code: Hkex Artificial Intelligence Net Total Return Index (HKEXAIN)",
  ["HKEXAINR"] = "Index Code: Hkex Artificial Intelligence Net Total Return Index Cny (HKEXAINR)",
  ["HKEXAINU"] = "Index Code: Hkex Artificial Intelligence Net Total Return Index Usd (HKEXAINU)",
  ["HKEXSEMI"] = "Index Code: Hkex Semiconductor Index (HKEXSEMI)",
  ["HKEXSER"] = "Index Code: Hkex Semiconductor Index Cny (HKEXSER)",
  ["HKEXSEU"] = "Index Code: Hkex Semiconductor Index Usd (HKEXSEU)",
  ["HKEXSET"] = "Index Code: Hkex Semiconductor Total Return Index (HKEXSET)",
  ["HKEXSETR"] = "Index Code: Hkex Semiconductor Total Return Index Cny (HKEXSETR)",
  ["HKEXSETU"] = "Index Code: Hkex Semiconductor Total Return Index Usd (HKEXSETU)",
  ["HKEXSEN"] = "Index Code: Hkex Semiconductor Net Total Return Index (HKEXSEN)",
  ["HKEXSENR"] = "Index Code: Hkex Semiconductor Net Total Return Index Cny (HKEXSENR)",
  ["HKEXSENU"] = "Index Code: Hkex Semiconductor Net Total Return Index Usd (HKEXSENU)",
}

hkex_hkexsecurities_index_omd_v1_48.index_code.display = function(value)
  return hkex_hkexsecurities_index_omd_v1_48.index_code.labels[value] or "Index Code: Unknown("..value..")"
end

-- Dissect: Index Code
hkex_hkexsecurities_index_omd_v1_48.index_code.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_index_omd_v1_48.index_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = hkex_hkexsecurities_index_omd_v1_48.index_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_index_omd_v1_48.fields.index_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Index Source: Index or market information source.

hkex_hkexsecurities_index_omd_v1_48.index_source = {}

-- Size: Index Source
hkex_hkexsecurities_index_omd_v1_48.index_source.size = 1

-- Parse: Index Source
hkex_hkexsecurities_index_omd_v1_48.index_source.parse = TvbRange.string

-- Display: Index Source
hkex_hkexsecurities_index_omd_v1_48.index_source.labels = {
  ["C"] = "Index Source: Csi And Ces (C)",
  ["H"] = "Index Source: Hsi (H)",
  ["X"] = "Index Source: Hkex (X)",
}

hkex_hkexsecurities_index_omd_v1_48.index_source.display = function(value)
  return hkex_hkexsecurities_index_omd_v1_48.index_source.labels[value] or "Index Source: Unknown("..value..")"
end

-- Dissect: Index Source
hkex_hkexsecurities_index_omd_v1_48.index_source.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_index_omd_v1_48.index_source.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_index_omd_v1_48.index_source.parse(range)
  local display = hkex_hkexsecurities_index_omd_v1_48.index_source.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_index_omd_v1_48.fields.index_source, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Index Status: Index status. Can be blank if not defined by third party index compilers.

hkex_hkexsecurities_index_omd_v1_48.index_status = {}

-- Size: Index Status
hkex_hkexsecurities_index_omd_v1_48.index_status.size = 1

-- Display: Index Status
hkex_hkexsecurities_index_omd_v1_48.index_status.labels = {
  ["C"] = "Index Status: Closing Value (C)",
  ["I"] = "Index Status: Indicative (I)",
  ["O"] = "Index Status: Opening Index (O)",
  ["P"] = "Index Status: Last Close Value Previous Session (P)",
  ["R"] = "Index Status: Preliminary Close (R)",
  ["S"] = "Index Status: Stop Loss Index (S)",
  ["T"] = "Index Status: Real Time Index Value (T)",
}

hkex_hkexsecurities_index_omd_v1_48.index_status.display = function(value)
  return hkex_hkexsecurities_index_omd_v1_48.index_status.labels[value] or "Index Status: Unknown("..value..")"
end

-- Dissect: Index Status
hkex_hkexsecurities_index_omd_v1_48.index_status.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_index_omd_v1_48.index_status.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = hkex_hkexsecurities_index_omd_v1_48.index_status.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Index Status: No Value"
  end

  tree.add(parent, omi_hkex_hkexsecurities_index_omd_v1_48.fields.index_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Index Time: Publisher timestamp. Nanoseconds since Unix epoch UTC, precision to the nearest
-- second.

hkex_hkexsecurities_index_omd_v1_48.index_time = {}

-- Size: Index Time
hkex_hkexsecurities_index_omd_v1_48.index_time.size = 8

-- Parse: Index Time
hkex_hkexsecurities_index_omd_v1_48.index_time.parse = TvbRange.le_int64

-- Dissect: Index Time
hkex_hkexsecurities_index_omd_v1_48.index_time.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_index_omd_v1_48.index_time.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_index_omd_v1_48.index_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_hkex_hkexsecurities_index_omd_v1_48.fields.index_time
  if hkex_hkexsecurities_index_omd_v1_48.timestamp_format == 3 then field = omi_hkex_hkexsecurities_index_omd_v1_48.fields.index_time_utc end

  if value == Int64(0x00000000, 0x80000000) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Index Time: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Index Turnover: Current turnover of underlying constituents. 4 implied decimal places.

hkex_hkexsecurities_index_omd_v1_48.index_turnover = {}

-- Size: Index Turnover
hkex_hkexsecurities_index_omd_v1_48.index_turnover.size = 8

-- Parse: Index Turnover
hkex_hkexsecurities_index_omd_v1_48.index_turnover.parse = TvbRange.le_int64

-- Display: Index Turnover
hkex_hkexsecurities_index_omd_v1_48.index_turnover.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Index Turnover: No Value"
  end

  return "Index Turnover: "..value
end

-- Translate: Index Turnover
hkex_hkexsecurities_index_omd_v1_48.index_turnover.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/10000
end

-- Dissect: Index Turnover
hkex_hkexsecurities_index_omd_v1_48.index_turnover.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_index_omd_v1_48.index_turnover.size
  local range = buffer(offset, length)
  local raw = hkex_hkexsecurities_index_omd_v1_48.index_turnover.parse(range)
  local value = hkex_hkexsecurities_index_omd_v1_48.index_turnover.translate(raw)
  local display = hkex_hkexsecurities_index_omd_v1_48.index_turnover.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_index_omd_v1_48.fields.index_turnover, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Index Value: Current value of the index. 4 implied decimal places.

hkex_hkexsecurities_index_omd_v1_48.index_value = {}

-- Size: Index Value
hkex_hkexsecurities_index_omd_v1_48.index_value.size = 8

-- Parse: Index Value
hkex_hkexsecurities_index_omd_v1_48.index_value.parse = TvbRange.le_int64

-- Display: Index Value
hkex_hkexsecurities_index_omd_v1_48.index_value.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Index Value: No Value"
  end

  return "Index Value: "..value
end

-- Translate: Index Value
hkex_hkexsecurities_index_omd_v1_48.index_value.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/10000
end

-- Dissect: Index Value
hkex_hkexsecurities_index_omd_v1_48.index_value.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_index_omd_v1_48.index_value.size
  local range = buffer(offset, length)
  local raw = hkex_hkexsecurities_index_omd_v1_48.index_value.parse(range)
  local value = hkex_hkexsecurities_index_omd_v1_48.index_value.translate(raw)
  local display = hkex_hkexsecurities_index_omd_v1_48.index_value.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_index_omd_v1_48.fields.index_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Index Volume: Index volume of underlying constituents. Only applicable for CSI and CES.

hkex_hkexsecurities_index_omd_v1_48.index_volume = {}

-- Size: Index Volume
hkex_hkexsecurities_index_omd_v1_48.index_volume.size = 8

-- Parse: Index Volume
hkex_hkexsecurities_index_omd_v1_48.index_volume.parse = TvbRange.le_int64

-- Display: Index Volume
hkex_hkexsecurities_index_omd_v1_48.index_volume.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Index Volume: No Value"
  end

  return "Index Volume: "..value
end

-- Dissect: Index Volume
hkex_hkexsecurities_index_omd_v1_48.index_volume.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_index_omd_v1_48.index_volume.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_index_omd_v1_48.index_volume.parse(range)
  local display = hkex_hkexsecurities_index_omd_v1_48.index_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_index_omd_v1_48.fields.index_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Seq Num: Sequence number with which the refresh is synchronized.

hkex_hkexsecurities_index_omd_v1_48.last_seq_num = {}

-- Size: Last Seq Num
hkex_hkexsecurities_index_omd_v1_48.last_seq_num.size = 4

-- Parse: Last Seq Num
hkex_hkexsecurities_index_omd_v1_48.last_seq_num.parse = TvbRange.le_uint

-- Display: Last Seq Num
hkex_hkexsecurities_index_omd_v1_48.last_seq_num.display = function(value)
  return "Last Seq Num: "..value
end

-- Dissect: Last Seq Num
hkex_hkexsecurities_index_omd_v1_48.last_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_index_omd_v1_48.last_seq_num.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_index_omd_v1_48.last_seq_num.parse(range)
  local display = hkex_hkexsecurities_index_omd_v1_48.last_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_index_omd_v1_48.fields.last_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Low Value: Lowest value for an index. 4 implied decimal places.

hkex_hkexsecurities_index_omd_v1_48.low_value = {}

-- Size: Low Value
hkex_hkexsecurities_index_omd_v1_48.low_value.size = 8

-- Parse: Low Value
hkex_hkexsecurities_index_omd_v1_48.low_value.parse = TvbRange.le_int64

-- Display: Low Value
hkex_hkexsecurities_index_omd_v1_48.low_value.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Low Value: No Value"
  end

  return "Low Value: "..value
end

-- Translate: Low Value
hkex_hkexsecurities_index_omd_v1_48.low_value.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/10000
end

-- Dissect: Low Value
hkex_hkexsecurities_index_omd_v1_48.low_value.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_index_omd_v1_48.low_value.size
  local range = buffer(offset, length)
  local raw = hkex_hkexsecurities_index_omd_v1_48.low_value.parse(range)
  local value = hkex_hkexsecurities_index_omd_v1_48.low_value.translate(raw)
  local display = hkex_hkexsecurities_index_omd_v1_48.low_value.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_index_omd_v1_48.fields.low_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Msg Count: Number of messages included in the packet

hkex_hkexsecurities_index_omd_v1_48.msg_count = {}

-- Size: Msg Count
hkex_hkexsecurities_index_omd_v1_48.msg_count.size = 1

-- Parse: Msg Count
hkex_hkexsecurities_index_omd_v1_48.msg_count.parse = TvbRange.uint

-- Display: Msg Count
hkex_hkexsecurities_index_omd_v1_48.msg_count.display = function(value)
  return "Msg Count: "..value
end

-- Dissect: Msg Count
hkex_hkexsecurities_index_omd_v1_48.msg_count.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_index_omd_v1_48.msg_count.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_index_omd_v1_48.msg_count.parse(range)
  local display = hkex_hkexsecurities_index_omd_v1_48.msg_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_index_omd_v1_48.fields.msg_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Msg Size: Length of the message including this field

hkex_hkexsecurities_index_omd_v1_48.msg_size = {}

-- Size: Msg Size
hkex_hkexsecurities_index_omd_v1_48.msg_size.size = 2

-- Parse: Msg Size
hkex_hkexsecurities_index_omd_v1_48.msg_size.parse = TvbRange.le_uint

-- Display: Msg Size
hkex_hkexsecurities_index_omd_v1_48.msg_size.display = function(value)
  return "Msg Size: "..value
end

-- Dissect: Msg Size
hkex_hkexsecurities_index_omd_v1_48.msg_size.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_index_omd_v1_48.msg_size.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_index_omd_v1_48.msg_size.parse(range)
  local display = hkex_hkexsecurities_index_omd_v1_48.msg_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_index_omd_v1_48.fields.msg_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Msg Type: Code identifying this message type

hkex_hkexsecurities_index_omd_v1_48.msg_type = {}

-- Size: Msg Type
hkex_hkexsecurities_index_omd_v1_48.msg_type.size = 2

-- Parse: Msg Type
hkex_hkexsecurities_index_omd_v1_48.msg_type.parse = TvbRange.le_uint

-- Display: Msg Type
hkex_hkexsecurities_index_omd_v1_48.msg_type.labels = {
  [100] = "Msg Type: Sequence Reset Message (100)",
  [105] = "Msg Type: Disaster Recovery Signal Message (105)",
  [70] = "Msg Type: Index Definition Message (70)",
  [71] = "Msg Type: Index Data Message (71)",
  [203] = "Msg Type: Refresh Complete Message (203)",
}

hkex_hkexsecurities_index_omd_v1_48.msg_type.display = function(value)
  return hkex_hkexsecurities_index_omd_v1_48.msg_type.labels[value] or "Msg Type: Unknown("..value..")"
end

-- Dissect: Msg Type
hkex_hkexsecurities_index_omd_v1_48.msg_type.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_index_omd_v1_48.msg_type.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_index_omd_v1_48.msg_type.parse(range)
  local display = hkex_hkexsecurities_index_omd_v1_48.msg_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_index_omd_v1_48.fields.msg_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Net Chg Prev Day: Net change of IndexValue from the previous close, as provided in index source.
-- 4 implied decimal places.

hkex_hkexsecurities_index_omd_v1_48.net_chg_prev_day = {}

-- Size: Net Chg Prev Day
hkex_hkexsecurities_index_omd_v1_48.net_chg_prev_day.size = 8

-- Parse: Net Chg Prev Day
hkex_hkexsecurities_index_omd_v1_48.net_chg_prev_day.parse = TvbRange.le_int64

-- Display: Net Chg Prev Day
hkex_hkexsecurities_index_omd_v1_48.net_chg_prev_day.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Net Chg Prev Day: No Value"
  end

  return "Net Chg Prev Day: "..value
end

-- Translate: Net Chg Prev Day
hkex_hkexsecurities_index_omd_v1_48.net_chg_prev_day.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/10000
end

-- Dissect: Net Chg Prev Day
hkex_hkexsecurities_index_omd_v1_48.net_chg_prev_day.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_index_omd_v1_48.net_chg_prev_day.size
  local range = buffer(offset, length)
  local raw = hkex_hkexsecurities_index_omd_v1_48.net_chg_prev_day.parse(range)
  local value = hkex_hkexsecurities_index_omd_v1_48.net_chg_prev_day.translate(raw)
  local display = hkex_hkexsecurities_index_omd_v1_48.net_chg_prev_day.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_index_omd_v1_48.fields.net_chg_prev_day, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Net Chg Prev Day Pct: Percentage change of IndexValue from the previous close. 4 implied decimal
-- places.

hkex_hkexsecurities_index_omd_v1_48.net_chg_prev_day_pct = {}

-- Size: Net Chg Prev Day Pct
hkex_hkexsecurities_index_omd_v1_48.net_chg_prev_day_pct.size = 4

-- Parse: Net Chg Prev Day Pct
hkex_hkexsecurities_index_omd_v1_48.net_chg_prev_day_pct.parse = TvbRange.le_int

-- Display: Net Chg Prev Day Pct
hkex_hkexsecurities_index_omd_v1_48.net_chg_prev_day_pct.display = function(value)
  return "Net Chg Prev Day Pct: "..value
end

-- Translate: Net Chg Prev Day Pct
hkex_hkexsecurities_index_omd_v1_48.net_chg_prev_day_pct.translate = function(raw)
  return raw/10000
end

-- Dissect: Net Chg Prev Day Pct
hkex_hkexsecurities_index_omd_v1_48.net_chg_prev_day_pct.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_index_omd_v1_48.net_chg_prev_day_pct.size
  local range = buffer(offset, length)
  local raw = hkex_hkexsecurities_index_omd_v1_48.net_chg_prev_day_pct.parse(range)
  local value = hkex_hkexsecurities_index_omd_v1_48.net_chg_prev_day_pct.translate(raw)
  local display = hkex_hkexsecurities_index_omd_v1_48.net_chg_prev_day_pct.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_index_omd_v1_48.fields.net_chg_prev_day_pct, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- New Seq No: New sequence number. Always set to 1.

hkex_hkexsecurities_index_omd_v1_48.new_seq_no = {}

-- Size: New Seq No
hkex_hkexsecurities_index_omd_v1_48.new_seq_no.size = 4

-- Parse: New Seq No
hkex_hkexsecurities_index_omd_v1_48.new_seq_no.parse = TvbRange.le_uint

-- Display: New Seq No
hkex_hkexsecurities_index_omd_v1_48.new_seq_no.display = function(value)
  return "New Seq No: "..value
end

-- Dissect: New Seq No
hkex_hkexsecurities_index_omd_v1_48.new_seq_no.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_index_omd_v1_48.new_seq_no.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_index_omd_v1_48.new_seq_no.parse(range)
  local display = hkex_hkexsecurities_index_omd_v1_48.new_seq_no.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_index_omd_v1_48.fields.new_seq_no, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Opening Value: First value for an index. 4 implied decimal places.

hkex_hkexsecurities_index_omd_v1_48.opening_value = {}

-- Size: Opening Value
hkex_hkexsecurities_index_omd_v1_48.opening_value.size = 8

-- Parse: Opening Value
hkex_hkexsecurities_index_omd_v1_48.opening_value.parse = TvbRange.le_int64

-- Display: Opening Value
hkex_hkexsecurities_index_omd_v1_48.opening_value.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Opening Value: No Value"
  end

  return "Opening Value: "..value
end

-- Translate: Opening Value
hkex_hkexsecurities_index_omd_v1_48.opening_value.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/10000
end

-- Dissect: Opening Value
hkex_hkexsecurities_index_omd_v1_48.opening_value.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_index_omd_v1_48.opening_value.size
  local range = buffer(offset, length)
  local raw = hkex_hkexsecurities_index_omd_v1_48.opening_value.parse(range)
  local value = hkex_hkexsecurities_index_omd_v1_48.opening_value.translate(raw)
  local display = hkex_hkexsecurities_index_omd_v1_48.opening_value.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_index_omd_v1_48.fields.opening_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Pkt Size: Size of the packet including this field

hkex_hkexsecurities_index_omd_v1_48.pkt_size = {}

-- Size: Pkt Size
hkex_hkexsecurities_index_omd_v1_48.pkt_size.size = 2

-- Parse: Pkt Size
hkex_hkexsecurities_index_omd_v1_48.pkt_size.parse = TvbRange.le_uint

-- Display: Pkt Size
hkex_hkexsecurities_index_omd_v1_48.pkt_size.display = function(value)
  return "Pkt Size: "..value
end

-- Dissect: Pkt Size
hkex_hkexsecurities_index_omd_v1_48.pkt_size.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_index_omd_v1_48.pkt_size.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_index_omd_v1_48.pkt_size.parse(range)
  local display = hkex_hkexsecurities_index_omd_v1_48.pkt_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_index_omd_v1_48.fields.pkt_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Previous Ses Close: Previous session closing value (previous day for CSI, CES, S&P; previous
-- session for HSI and TR). 4 implied decimal places.

hkex_hkexsecurities_index_omd_v1_48.previous_ses_close = {}

-- Size: Previous Ses Close
hkex_hkexsecurities_index_omd_v1_48.previous_ses_close.size = 8

-- Parse: Previous Ses Close
hkex_hkexsecurities_index_omd_v1_48.previous_ses_close.parse = TvbRange.le_int64

-- Display: Previous Ses Close
hkex_hkexsecurities_index_omd_v1_48.previous_ses_close.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Previous Ses Close: No Value"
  end

  return "Previous Ses Close: "..value
end

-- Translate: Previous Ses Close
hkex_hkexsecurities_index_omd_v1_48.previous_ses_close.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/10000
end

-- Dissect: Previous Ses Close
hkex_hkexsecurities_index_omd_v1_48.previous_ses_close.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_index_omd_v1_48.previous_ses_close.size
  local range = buffer(offset, length)
  local raw = hkex_hkexsecurities_index_omd_v1_48.previous_ses_close.parse(range)
  local value = hkex_hkexsecurities_index_omd_v1_48.previous_ses_close.translate(raw)
  local display = hkex_hkexsecurities_index_omd_v1_48.previous_ses_close.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_index_omd_v1_48.fields.previous_ses_close, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Send Time: Send time of the packet — nanoseconds since Unix epoch UTC (precision to millisecond)

hkex_hkexsecurities_index_omd_v1_48.send_time = {}

-- Size: Send Time
hkex_hkexsecurities_index_omd_v1_48.send_time.size = 8

-- Parse: Send Time
hkex_hkexsecurities_index_omd_v1_48.send_time.parse = TvbRange.le_uint64

-- Dissect: Send Time
hkex_hkexsecurities_index_omd_v1_48.send_time.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_index_omd_v1_48.send_time.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_index_omd_v1_48.send_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_hkex_hkexsecurities_index_omd_v1_48.fields.send_time
  if hkex_hkexsecurities_index_omd_v1_48.timestamp_format == 3 then field = omi_hkex_hkexsecurities_index_omd_v1_48.fields.send_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Seq Num: Sequence number of the first message in the packet

hkex_hkexsecurities_index_omd_v1_48.seq_num = {}

-- Size: Seq Num
hkex_hkexsecurities_index_omd_v1_48.seq_num.size = 4

-- Parse: Seq Num
hkex_hkexsecurities_index_omd_v1_48.seq_num.parse = TvbRange.le_uint

-- Display: Seq Num
hkex_hkexsecurities_index_omd_v1_48.seq_num.display = function(value)
  return "Seq Num: "..value
end

-- Dissect: Seq Num
hkex_hkexsecurities_index_omd_v1_48.seq_num.dissect = function(buffer, offset, packet, parent)
  local length = hkex_hkexsecurities_index_omd_v1_48.seq_num.size
  local range = buffer(offset, length)
  local value = hkex_hkexsecurities_index_omd_v1_48.seq_num.parse(range)
  local display = hkex_hkexsecurities_index_omd_v1_48.seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_hkex_hkexsecurities_index_omd_v1_48.fields.seq_num, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Hkex HkexSecurities Index Omd 1.48
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Refresh Complete Message: This message is published to mark the end of a refresh.

hkex_hkexsecurities_index_omd_v1_48.refresh_complete_message = {}

-- Size: Refresh Complete Message
hkex_hkexsecurities_index_omd_v1_48.refresh_complete_message.size =
  hkex_hkexsecurities_index_omd_v1_48.last_seq_num.size

-- Display: Refresh Complete Message
hkex_hkexsecurities_index_omd_v1_48.refresh_complete_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Refresh Complete Message
hkex_hkexsecurities_index_omd_v1_48.refresh_complete_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Last Seq Num: Uint32
  index, last_seq_num = hkex_hkexsecurities_index_omd_v1_48.last_seq_num.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Refresh Complete Message
hkex_hkexsecurities_index_omd_v1_48.refresh_complete_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexsecurities_index_omd_v1_48.fields.refresh_complete_message, buffer(offset, 0))
    local index = hkex_hkexsecurities_index_omd_v1_48.refresh_complete_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexsecurities_index_omd_v1_48.refresh_complete_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexsecurities_index_omd_v1_48.refresh_complete_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Index Data Message: The Index Data message contains all the real-time data for a given index.
-- Fields may be populated with null values to indicate when an update is not provided.

hkex_hkexsecurities_index_omd_v1_48.index_data_message = {}

-- Size: Index Data Message
hkex_hkexsecurities_index_omd_v1_48.index_data_message.size =
  hkex_hkexsecurities_index_omd_v1_48.index_code.size + 
  hkex_hkexsecurities_index_omd_v1_48.index_status.size + 
  hkex_hkexsecurities_index_omd_v1_48.index_time.size + 
  hkex_hkexsecurities_index_omd_v1_48.index_value.size + 
  hkex_hkexsecurities_index_omd_v1_48.net_chg_prev_day.size + 
  hkex_hkexsecurities_index_omd_v1_48.high_value.size + 
  hkex_hkexsecurities_index_omd_v1_48.low_value.size + 
  hkex_hkexsecurities_index_omd_v1_48.eas_value.size + 
  hkex_hkexsecurities_index_omd_v1_48.index_turnover.size + 
  hkex_hkexsecurities_index_omd_v1_48.opening_value.size + 
  hkex_hkexsecurities_index_omd_v1_48.closing_value.size + 
  hkex_hkexsecurities_index_omd_v1_48.previous_ses_close.size + 
  hkex_hkexsecurities_index_omd_v1_48.index_volume.size + 
  hkex_hkexsecurities_index_omd_v1_48.net_chg_prev_day_pct.size + 
  hkex_hkexsecurities_index_omd_v1_48.exception.size + 
  hkex_hkexsecurities_index_omd_v1_48.filler_3.size

-- Display: Index Data Message
hkex_hkexsecurities_index_omd_v1_48.index_data_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Index Data Message
hkex_hkexsecurities_index_omd_v1_48.index_data_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Index Code: String
  index, index_code = hkex_hkexsecurities_index_omd_v1_48.index_code.dissect(buffer, index, packet, parent)

  -- Index Status: String
  index, index_status = hkex_hkexsecurities_index_omd_v1_48.index_status.dissect(buffer, index, packet, parent)

  -- Index Time: Int64
  index, index_time = hkex_hkexsecurities_index_omd_v1_48.index_time.dissect(buffer, index, packet, parent)

  -- Index Value: Int64
  index, index_value = hkex_hkexsecurities_index_omd_v1_48.index_value.dissect(buffer, index, packet, parent)

  -- Net Chg Prev Day: Int64
  index, net_chg_prev_day = hkex_hkexsecurities_index_omd_v1_48.net_chg_prev_day.dissect(buffer, index, packet, parent)

  -- High Value: Int64
  index, high_value = hkex_hkexsecurities_index_omd_v1_48.high_value.dissect(buffer, index, packet, parent)

  -- Low Value: Int64
  index, low_value = hkex_hkexsecurities_index_omd_v1_48.low_value.dissect(buffer, index, packet, parent)

  -- Eas Value: Int64
  index, eas_value = hkex_hkexsecurities_index_omd_v1_48.eas_value.dissect(buffer, index, packet, parent)

  -- Index Turnover: Int64
  index, index_turnover = hkex_hkexsecurities_index_omd_v1_48.index_turnover.dissect(buffer, index, packet, parent)

  -- Opening Value: Int64
  index, opening_value = hkex_hkexsecurities_index_omd_v1_48.opening_value.dissect(buffer, index, packet, parent)

  -- Closing Value: Int64
  index, closing_value = hkex_hkexsecurities_index_omd_v1_48.closing_value.dissect(buffer, index, packet, parent)

  -- Previous Ses Close: Int64
  index, previous_ses_close = hkex_hkexsecurities_index_omd_v1_48.previous_ses_close.dissect(buffer, index, packet, parent)

  -- Index Volume: Int64
  index, index_volume = hkex_hkexsecurities_index_omd_v1_48.index_volume.dissect(buffer, index, packet, parent)

  -- Net Chg Prev Day Pct: Int32
  index, net_chg_prev_day_pct = hkex_hkexsecurities_index_omd_v1_48.net_chg_prev_day_pct.dissect(buffer, index, packet, parent)

  -- Exception: String
  index, exception = hkex_hkexsecurities_index_omd_v1_48.exception.dissect(buffer, index, packet, parent)

  -- Filler 3: String
  if show.padding then
    index, filler_3 = hkex_hkexsecurities_index_omd_v1_48.filler_3.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexsecurities_index_omd_v1_48.filler_3.size
  end

  return index
end

-- Dissect: Index Data Message
hkex_hkexsecurities_index_omd_v1_48.index_data_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexsecurities_index_omd_v1_48.fields.index_data_message, buffer(offset, 0))
    local index = hkex_hkexsecurities_index_omd_v1_48.index_data_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexsecurities_index_omd_v1_48.index_data_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexsecurities_index_omd_v1_48.index_data_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Index Definition Message: The Index Definition message contains the static referential data for
-- the given index and is generated at the start of the business day. May be re-disseminated during
-- trading hours.

hkex_hkexsecurities_index_omd_v1_48.index_definition_message = {}

-- Size: Index Definition Message
hkex_hkexsecurities_index_omd_v1_48.index_definition_message.size =
  hkex_hkexsecurities_index_omd_v1_48.index_code.size + 
  hkex_hkexsecurities_index_omd_v1_48.index_source.size + 
  hkex_hkexsecurities_index_omd_v1_48.currency_code.size + 
  hkex_hkexsecurities_index_omd_v1_48.filler_1.size

-- Display: Index Definition Message
hkex_hkexsecurities_index_omd_v1_48.index_definition_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Index Definition Message
hkex_hkexsecurities_index_omd_v1_48.index_definition_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Index Code: String
  index, index_code = hkex_hkexsecurities_index_omd_v1_48.index_code.dissect(buffer, index, packet, parent)

  -- Index Source: String
  index, index_source = hkex_hkexsecurities_index_omd_v1_48.index_source.dissect(buffer, index, packet, parent)

  -- Currency Code: String
  index, currency_code = hkex_hkexsecurities_index_omd_v1_48.currency_code.dissect(buffer, index, packet, parent)

  -- Filler 1: String
  if show.padding then
    index, filler_1 = hkex_hkexsecurities_index_omd_v1_48.filler_1.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexsecurities_index_omd_v1_48.filler_1.size
  end

  return index
end

-- Dissect: Index Definition Message
hkex_hkexsecurities_index_omd_v1_48.index_definition_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexsecurities_index_omd_v1_48.fields.index_definition_message, buffer(offset, 0))
    local index = hkex_hkexsecurities_index_omd_v1_48.index_definition_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexsecurities_index_omd_v1_48.index_definition_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexsecurities_index_omd_v1_48.index_definition_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Disaster Recovery Signal Message: The Disaster Recovery (DR) Signal message is sent on a
-- dedicated multicast channel whenever a site failover scenario is triggered.

hkex_hkexsecurities_index_omd_v1_48.disaster_recovery_signal_message = {}

-- Size: Disaster Recovery Signal Message
hkex_hkexsecurities_index_omd_v1_48.disaster_recovery_signal_message.size =
  hkex_hkexsecurities_index_omd_v1_48.dr_status.size

-- Display: Disaster Recovery Signal Message
hkex_hkexsecurities_index_omd_v1_48.disaster_recovery_signal_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Disaster Recovery Signal Message
hkex_hkexsecurities_index_omd_v1_48.disaster_recovery_signal_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dr Status: Uint32
  index, dr_status = hkex_hkexsecurities_index_omd_v1_48.dr_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Disaster Recovery Signal Message
hkex_hkexsecurities_index_omd_v1_48.disaster_recovery_signal_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexsecurities_index_omd_v1_48.fields.disaster_recovery_signal_message, buffer(offset, 0))
    local index = hkex_hkexsecurities_index_omd_v1_48.disaster_recovery_signal_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexsecurities_index_omd_v1_48.disaster_recovery_signal_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexsecurities_index_omd_v1_48.disaster_recovery_signal_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Sequence Reset Message: The Sequence Reset message is sent on each multicast channel at start of
-- day. It may also be sent when there is a need for the rectification of stock reference data
-- before market open.

hkex_hkexsecurities_index_omd_v1_48.sequence_reset_message = {}

-- Size: Sequence Reset Message
hkex_hkexsecurities_index_omd_v1_48.sequence_reset_message.size =
  hkex_hkexsecurities_index_omd_v1_48.new_seq_no.size

-- Display: Sequence Reset Message
hkex_hkexsecurities_index_omd_v1_48.sequence_reset_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequence Reset Message
hkex_hkexsecurities_index_omd_v1_48.sequence_reset_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- New Seq No: Uint32
  index, new_seq_no = hkex_hkexsecurities_index_omd_v1_48.new_seq_no.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sequence Reset Message
hkex_hkexsecurities_index_omd_v1_48.sequence_reset_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexsecurities_index_omd_v1_48.fields.sequence_reset_message, buffer(offset, 0))
    local index = hkex_hkexsecurities_index_omd_v1_48.sequence_reset_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexsecurities_index_omd_v1_48.sequence_reset_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexsecurities_index_omd_v1_48.sequence_reset_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Payload: Branch

hkex_hkexsecurities_index_omd_v1_48.payload = {}

-- Dispatch: Payload
hkex_hkexsecurities_index_omd_v1_48.payload.dispatch = {
  [100] = hkex_hkexsecurities_index_omd_v1_48.sequence_reset_message.dissect,
  [105] = hkex_hkexsecurities_index_omd_v1_48.disaster_recovery_signal_message.dissect,
  [70] = hkex_hkexsecurities_index_omd_v1_48.index_definition_message.dissect,
  [71] = hkex_hkexsecurities_index_omd_v1_48.index_data_message.dissect,
  [203] = hkex_hkexsecurities_index_omd_v1_48.refresh_complete_message.dissect,
}

-- Dissect: Payload
hkex_hkexsecurities_index_omd_v1_48.payload.dissect = function(buffer, offset, packet, parent, msg_type)
  local dissect = hkex_hkexsecurities_index_omd_v1_48.payload.dispatch[msg_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Msg Header: Omd message header

hkex_hkexsecurities_index_omd_v1_48.msg_header = {}

-- Size: Msg Header
hkex_hkexsecurities_index_omd_v1_48.msg_header.size =
  hkex_hkexsecurities_index_omd_v1_48.msg_size.size + 
  hkex_hkexsecurities_index_omd_v1_48.msg_type.size

-- Display: Msg Header
hkex_hkexsecurities_index_omd_v1_48.msg_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Msg Header
hkex_hkexsecurities_index_omd_v1_48.msg_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Msg Size: 2 Byte Unsigned Fixed Width Integer
  index, msg_size = hkex_hkexsecurities_index_omd_v1_48.msg_size.dissect(buffer, index, packet, parent)

  -- Msg Type: 2 Byte Unsigned Fixed Width Integer Enum with 5 values
  index, msg_type = hkex_hkexsecurities_index_omd_v1_48.msg_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Msg Header
hkex_hkexsecurities_index_omd_v1_48.msg_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexsecurities_index_omd_v1_48.fields.msg_header, buffer(offset, 0))
    local index = hkex_hkexsecurities_index_omd_v1_48.msg_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexsecurities_index_omd_v1_48.msg_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexsecurities_index_omd_v1_48.msg_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Message

hkex_hkexsecurities_index_omd_v1_48.message = {}

-- Display: Message
hkex_hkexsecurities_index_omd_v1_48.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
hkex_hkexsecurities_index_omd_v1_48.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_hkex_hkexsecurities_index_omd_v1_48.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Msg Header: Struct of 2 fields
  index, msg_header = hkex_hkexsecurities_index_omd_v1_48.msg_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Msg Type
  local msg_type = buffer(index - 2, 2):le_uint()

  -- Payload: Runtime Type with 5 branches
  index = hkex_hkexsecurities_index_omd_v1_48.payload.dissect(buffer, index, packet, parent, msg_type)

  return index
end

-- Dissect: Message
hkex_hkexsecurities_index_omd_v1_48.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset + size_of_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_hkex_hkexsecurities_index_omd_v1_48.fields.message, buffer(offset, 0))
    local decoded, failure = pcall(hkex_hkexsecurities_index_omd_v1_48.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_hkex_hkexsecurities_index_omd_v1_48.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_hkex_hkexsecurities_index_omd_v1_48.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end
    tree.set_len(parent, size_of_message)
    local display = hkex_hkexsecurities_index_omd_v1_48.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(hkex_hkexsecurities_index_omd_v1_48.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_hkex_hkexsecurities_index_omd_v1_48.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_hkex_hkexsecurities_index_omd_v1_48.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end

    return index
  end
end

-----------------------------------------------------------------------
-- Packet Header: Omd packet header (no payload compression; byte 3 is Filler)

hkex_hkexsecurities_index_omd_v1_48.packet_header = {}

-- Size: Packet Header
hkex_hkexsecurities_index_omd_v1_48.packet_header.size =
  hkex_hkexsecurities_index_omd_v1_48.pkt_size.size + 
  hkex_hkexsecurities_index_omd_v1_48.msg_count.size + 
  hkex_hkexsecurities_index_omd_v1_48.filler.size + 
  hkex_hkexsecurities_index_omd_v1_48.seq_num.size + 
  hkex_hkexsecurities_index_omd_v1_48.send_time.size

-- Display: Packet Header
hkex_hkexsecurities_index_omd_v1_48.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
hkex_hkexsecurities_index_omd_v1_48.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Pkt Size: 2 Byte Unsigned Fixed Width Integer
  index, pkt_size = hkex_hkexsecurities_index_omd_v1_48.pkt_size.dissect(buffer, index, packet, parent)

  -- Msg Count: 1 Byte Unsigned Fixed Width Integer
  index, msg_count = hkex_hkexsecurities_index_omd_v1_48.msg_count.dissect(buffer, index, packet, parent)

  -- Filler: 1 Byte
  if show.padding then
    index, filler = hkex_hkexsecurities_index_omd_v1_48.filler.dissect(buffer, index, packet, parent)
  else
    index = index + hkex_hkexsecurities_index_omd_v1_48.filler.size
  end

  -- Seq Num: 4 Byte Unsigned Fixed Width Integer
  index, seq_num = hkex_hkexsecurities_index_omd_v1_48.seq_num.dissect(buffer, index, packet, parent)

  -- Send Time: 8 Byte Unsigned Fixed Width Integer
  index, send_time = hkex_hkexsecurities_index_omd_v1_48.send_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Packet Header
hkex_hkexsecurities_index_omd_v1_48.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_hkex_hkexsecurities_index_omd_v1_48.fields.packet_header, buffer(offset, 0))
    local index = hkex_hkexsecurities_index_omd_v1_48.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = hkex_hkexsecurities_index_omd_v1_48.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return hkex_hkexsecurities_index_omd_v1_48.packet_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Packet: Omd Udp Packet

hkex_hkexsecurities_index_omd_v1_48.packet = {}

-- Verify required size of Udp packet
hkex_hkexsecurities_index_omd_v1_48.packet.requiredsize = function(buffer)
  return buffer:len() >= hkex_hkexsecurities_index_omd_v1_48.packet_header.size
end

-- Dissect Packet
hkex_hkexsecurities_index_omd_v1_48.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Packet Header: Struct of 5 fields
  index, packet_header = hkex_hkexsecurities_index_omd_v1_48.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Msg Count
  local msg_count = buffer(index - 14, 1):uint()

  -- Repeating: Message
  for message_index = 1, msg_count do

    -- Dependency element: Msg Size
    local msg_size = buffer(index, 2):le_uint()

    -- Runtime Size Of: Message
    index, message = hkex_hkexsecurities_index_omd_v1_48.message.dissect(buffer, index, packet, parent, msg_size, message_index)
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_hkex_hkexsecurities_index_omd_v1_48.init()
end

-- Dissector for Hkex HkexSecurities Index Omd 1.48
function omi_hkex_hkexsecurities_index_omd_v1_48.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_hkex_hkexsecurities_index_omd_v1_48.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_hkex_hkexsecurities_index_omd_v1_48, buffer(), omi_hkex_hkexsecurities_index_omd_v1_48.description, "("..buffer:len().." Bytes)")
  return hkex_hkexsecurities_index_omd_v1_48.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
hkex_hkexsecurities_index_omd_v1_48.packet.fingerprint = function(buffer)
  if buffer:len() < 20 then
    return false
  end

  local msg_type = buffer(18, 2):le_uint()

  -- Sequence Reset Message
  if msg_type == 100 then
    return true
  end

  -- Disaster Recovery Signal Message
  if msg_type == 105 then
    return true
  end

  -- Index Definition Message
  if msg_type == 70 then
    return true
  end

  -- Index Data Message
  if msg_type == 71 then
    return true
  end

  -- Refresh Complete Message
  if msg_type == 203 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Hkex HkexSecurities Index Omd 1.48 (Udp)
local function omi_hkex_hkexsecurities_index_omd_v1_48_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not hkex_hkexsecurities_index_omd_v1_48.packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this udp packet message dispatch
  if not hkex_hkexsecurities_index_omd_v1_48.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_hkex_hkexsecurities_index_omd_v1_48
  omi_hkex_hkexsecurities_index_omd_v1_48.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Hkex HkexSecurities Index Omd 1.48
omi_hkex_hkexsecurities_index_omd_v1_48:register_heuristic("udp", omi_hkex_hkexsecurities_index_omd_v1_48_udp_heuristic)

-- Register Hkex HkexSecurities Index Omd 1.48 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_hkex_hkexsecurities_index_omd_v1_48)
