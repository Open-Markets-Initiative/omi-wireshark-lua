-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Coinbase CoinbaseDerivatives Session Tcp 1.2 Protocol
local omi_coinbase_coinbasederivatives_session_tcp_v1_2 = Proto("Omi.Coinbase.CoinbaseDerivatives.Session.Tcp.v1.2", "Coinbase CoinbaseDerivatives Session Tcp 1.2")

-- Protocol table
local coinbase_coinbasederivatives_session_tcp_v1_2 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Coinbase CoinbaseDerivatives Session Tcp 1.2 Fields
omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.block_length = ProtoField.new("Block Length", "coinbase.coinbasederivatives.session.tcp.v1.2.blocklength", ftypes.UINT16, nil, nil, nil, "Length of the root of the message contained before repeating groups or variable-length fields")
omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.correlation_id = ProtoField.new("Correlation Id", "coinbase.coinbasederivatives.session.tcp.v1.2.correlationid", ftypes.INT64, nil, nil, nil, "correlationId")
omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.details = ProtoField.new("Details", "coinbase.coinbasederivatives.session.tcp.v1.2.details", ftypes.STRING, nil, nil, nil, "Logout details")
omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.from_sequence_number = ProtoField.new("From Sequence Number", "coinbase.coinbasederivatives.session.tcp.v1.2.fromsequencenumber", ftypes.UINT32, nil, nil, nil, "fromSequenceNumber")
omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.gap_fill_padding = ProtoField.new("Gap Fill Padding", "coinbase.coinbasederivatives.session.tcp.v1.2.gapfillpadding", ftypes.UINT32, nil, nil, nil, "padding")
omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.heartbeat_interval_seconds = ProtoField.new("Heartbeat Interval Seconds", "coinbase.coinbasederivatives.session.tcp.v1.2.heartbeatintervalseconds", ftypes.INT32, nil, nil, nil, "heartbeatIntervalSeconds")
omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.is_resend = ProtoField.new("Is Resend", "coinbase.coinbasederivatives.session.tcp.v1.2.isresend", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Possibly resent message indicator (Bit 0)")
omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.last_processed_seq_no = ProtoField.new("Last Processed Seq No", "coinbase.coinbasederivatives.session.tcp.v1.2.lastprocessedseqno", ftypes.UINT32, nil, nil, nil, "Highest sequence number the sender has processed from the counterparty")
omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.logout_reason = ProtoField.new("Logout Reason", "coinbase.coinbasederivatives.session.tcp.v1.2.logoutreason", ftypes.STRING, nil, nil, nil, "reason")
omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.message_length = ProtoField.new("Message Length", "coinbase.coinbasederivatives.session.tcp.v1.2.messagelength", ftypes.UINT16, nil, nil, nil, "Total message length in bytes including this header")
omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.new_sequence_number = ProtoField.new("New Sequence Number", "coinbase.coinbasederivatives.session.tcp.v1.2.newsequencenumber", ftypes.UINT32, nil, nil, nil, "newSequenceNumber")
omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.padding = ProtoField.new("Padding", "coinbase.coinbasederivatives.session.tcp.v1.2.padding", ftypes.BYTES, nil, nil, nil, "Tcp sbe alignment padding")
omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.password = ProtoField.new("Password", "coinbase.coinbasederivatives.session.tcp.v1.2.password", ftypes.STRING, nil, nil, nil, "Logon password")
omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.protocol_id = ProtoField.new("Protocol Id", "coinbase.coinbasederivatives.session.tcp.v1.2.protocolid", ftypes.UINT8, nil, nil, nil, "Coinbase protocol identifier")
omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.ref_sequence_number = ProtoField.new("Ref Sequence Number", "coinbase.coinbasederivatives.session.tcp.v1.2.refsequencenumber", ftypes.UINT32, nil, nil, nil, "refSequenceNumber")
omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.reject_reason = ProtoField.new("Reject Reason", "coinbase.coinbasederivatives.session.tcp.v1.2.rejectreason", ftypes.INT32, nil, nil, nil, "reason")
omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.reserved = ProtoField.new("Reserved", "coinbase.coinbasederivatives.session.tcp.v1.2.reserved", ftypes.UINT32, nil, nil, nil, "Reserved for future use")
omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.reserved_bits = ProtoField.new("Reserved Bits", "coinbase.coinbasederivatives.session.tcp.v1.2.reservedbits", ftypes.UINT8, nil, base.DEC, 0xFE, "Bits reserved for future use")
omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.reset_seq_num = ProtoField.new("Reset Seq Num", "coinbase.coinbasederivatives.session.tcp.v1.2.resetseqnum", ftypes.INT8, nil, nil, nil, "resetSeqNum")
omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.schema_id = ProtoField.new("Schema Id", "coinbase.coinbasederivatives.session.tcp.v1.2.schemaid", ftypes.UINT16, nil, nil, nil, "Identifier of the schema publishing the message")
omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.send_time_epoch_nanos_utc = ProtoField.new("Send Time Epoch Nanos", "coinbase.coinbasederivatives.session.tcp.v1.2.sendtimeepochnanos.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "sendTimeEpochNanos")
omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.send_time_epoch_nanos = ProtoField.new("Send Time Epoch Nanos", "coinbase.coinbasederivatives.session.tcp.v1.2.sendtimeepochnanos", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "sendTimeEpochNanos")
omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.sequence_number = ProtoField.new("Sequence Number", "coinbase.coinbasederivatives.session.tcp.v1.2.sequencenumber", ftypes.UINT32, nil, nil, nil, "Outbound sequence number per session")
omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.session_flags = ProtoField.new("Session Flags", "coinbase.coinbasederivatives.session.tcp.v1.2.sessionflags", ftypes.STRING, nil, nil, nil, "Uint8 bit set carrying the isResend indicator")
omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.template_id = ProtoField.new("Template Id", "coinbase.coinbasederivatives.session.tcp.v1.2.templateid", ftypes.UINT16, nil, nil, nil, "Template ID used to encode the message")
omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.to_sequence_number = ProtoField.new("To Sequence Number", "coinbase.coinbasederivatives.session.tcp.v1.2.tosequencenumber", ftypes.UINT32, nil, nil, nil, "toSequenceNumber")
omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.username = ProtoField.new("Username", "coinbase.coinbasederivatives.session.tcp.v1.2.username", ftypes.STRING, nil, nil, nil, "Logon username")
omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.version = ProtoField.new("Version", "coinbase.coinbasederivatives.session.tcp.v1.2.version", ftypes.UINT16, nil, nil, nil, "Schema version")

-- Coinbase CoinbaseDerivatives Session Tcp 1.2 Framing
omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.message_header = ProtoField.new("Message Header", "coinbase.coinbasederivatives.session.tcp.v1.2.messageheader", ftypes.STRING, nil, nil, nil, "Coinbase Orders Api Sbe message header — FIX session fields plus standard SBE header")
omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.packet = ProtoField.new("Packet", "coinbase.coinbasederivatives.session.tcp.v1.2.packet", ftypes.STRING, nil, nil, nil, "Coinbase Tcp Message Block")
omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.sbe_message = ProtoField.new("Sbe Message", "coinbase.coinbasederivatives.session.tcp.v1.2.sbemessage", ftypes.STRING, nil, nil, nil, "Coinbase Sbe Message")

-- Coinbase CoinbaseDerivatives Session 1.2 Application Messages
omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.gap_fill_message = ProtoField.new("Gap Fill Message", "coinbase.coinbasederivatives.session.tcp.v1.2.gapfillmessage", ftypes.STRING, nil, nil, nil, "GapFillMessage")
omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.heartbeat_message = ProtoField.new("Heartbeat Message", "coinbase.coinbasederivatives.session.tcp.v1.2.heartbeatmessage", ftypes.STRING, nil, nil, nil, "HeartbeatMessage")
omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.logged_out_message = ProtoField.new("Logged Out Message", "coinbase.coinbasederivatives.session.tcp.v1.2.loggedoutmessage", ftypes.STRING, nil, nil, nil, "LoggedOutMessage")
omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.logon_conf_message = ProtoField.new("Logon Conf Message", "coinbase.coinbasederivatives.session.tcp.v1.2.logonconfmessage", ftypes.STRING, nil, nil, nil, "LogonConfMessage")
omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.logon_message = ProtoField.new("Logon Message", "coinbase.coinbasederivatives.session.tcp.v1.2.logonmessage", ftypes.STRING, nil, nil, nil, "LogonMessage")
omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.logout_message = ProtoField.new("Logout Message", "coinbase.coinbasederivatives.session.tcp.v1.2.logoutmessage", ftypes.STRING, nil, nil, nil, "LogoutMessage")
omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.reject_message = ProtoField.new("Reject Message", "coinbase.coinbasederivatives.session.tcp.v1.2.rejectmessage", ftypes.STRING, nil, nil, nil, "RejectMessage")
omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.resend_request_message = ProtoField.new("Resend Request Message", "coinbase.coinbasederivatives.session.tcp.v1.2.resendrequestmessage", ftypes.STRING, nil, nil, nil, "ResendRequestMessage")
omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.test_request_message = ProtoField.new("Test Request Message", "coinbase.coinbasederivatives.session.tcp.v1.2.testrequestmessage", ftypes.STRING, nil, nil, nil, "TestRequestMessage")

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_coinbase_coinbasederivatives_session_tcp_v1_2.experts.undecoded = ProtoExpert.new("coinbase.coinbasederivatives.session.tcp.v1.2.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_coinbase_coinbasederivatives_session_tcp_v1_2.experts.trailing_bytes = ProtoExpert.new("coinbase.coinbasederivatives.session.tcp.v1.2.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_coinbase_coinbasederivatives_session_tcp_v1_2.experts.message_length_too_small = ProtoExpert.new("coinbase.coinbasederivatives.session.tcp.v1.2.messagelengthtoosmall", "Message Length too small to reach the end of its Message Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Coinbase CoinbaseDerivatives Session Tcp 1.2 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
coinbase_coinbasederivatives_session_tcp_v1_2.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Coinbase CoinbaseDerivatives Session Tcp 1.2 Element Dissection Options
show.application_messages = true
show.headers = true
show.structs = true

-- Register Coinbase CoinbaseDerivatives Session Tcp 1.2 Show Options
omi_coinbase_coinbasederivatives_session_tcp_v1_2.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_coinbase_coinbasederivatives_session_tcp_v1_2.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_coinbase_coinbasederivatives_session_tcp_v1_2.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")

omi_coinbase_coinbasederivatives_session_tcp_v1_2.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_coinbase_coinbasederivatives_session_tcp_v1_2.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_coinbase_coinbasederivatives_session_tcp_v1_2.prefs.show_application_messages then
    show.application_messages = omi_coinbase_coinbasederivatives_session_tcp_v1_2.prefs.show_application_messages
  end
  if show.headers ~= omi_coinbase_coinbasederivatives_session_tcp_v1_2.prefs.show_headers then
    show.headers = omi_coinbase_coinbasederivatives_session_tcp_v1_2.prefs.show_headers
  end
  if show.structs ~= omi_coinbase_coinbasederivatives_session_tcp_v1_2.prefs.show_structs then
    show.structs = omi_coinbase_coinbasederivatives_session_tcp_v1_2.prefs.show_structs
  end
  if coinbase_coinbasederivatives_session_tcp_v1_2.timestamp_format ~= omi_coinbase_coinbasederivatives_session_tcp_v1_2.prefs.timestamp_format then
    coinbase_coinbasederivatives_session_tcp_v1_2.timestamp_format = omi_coinbase_coinbasederivatives_session_tcp_v1_2.prefs.timestamp_format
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
-- Coinbase CoinbaseDerivatives Session Tcp 1.2 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Block Length: Length of the root of the message contained before repeating groups or
-- variable-length fields

coinbase_coinbasederivatives_session_tcp_v1_2.block_length = {}

-- Size: Block Length
coinbase_coinbasederivatives_session_tcp_v1_2.block_length.size = 2

-- Parse: Block Length
coinbase_coinbasederivatives_session_tcp_v1_2.block_length.parse = TvbRange.le_uint

-- Display: Block Length
coinbase_coinbasederivatives_session_tcp_v1_2.block_length.display = function(value)
  return "Block Length: "..value
end

-- Dissect: Block Length
coinbase_coinbasederivatives_session_tcp_v1_2.block_length.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_session_tcp_v1_2.block_length.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_session_tcp_v1_2.block_length.parse(range)
  local display = coinbase_coinbasederivatives_session_tcp_v1_2.block_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.block_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Correlation Id

coinbase_coinbasederivatives_session_tcp_v1_2.correlation_id = {}

-- Size: Correlation Id
coinbase_coinbasederivatives_session_tcp_v1_2.correlation_id.size = 8

-- Parse: Correlation Id
coinbase_coinbasederivatives_session_tcp_v1_2.correlation_id.parse = TvbRange.le_int64

-- Display: Correlation Id
coinbase_coinbasederivatives_session_tcp_v1_2.correlation_id.display = function(value)
  return "Correlation Id: "..value
end

-- Dissect: Correlation Id
coinbase_coinbasederivatives_session_tcp_v1_2.correlation_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_session_tcp_v1_2.correlation_id.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_session_tcp_v1_2.correlation_id.parse(range)
  local display = coinbase_coinbasederivatives_session_tcp_v1_2.correlation_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.correlation_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Details: Logout details

coinbase_coinbasederivatives_session_tcp_v1_2.details = {}

-- Size: Details
coinbase_coinbasederivatives_session_tcp_v1_2.details.size = 64

-- Display: Details
coinbase_coinbasederivatives_session_tcp_v1_2.details.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Details: No Value"
  end

  return "Details: "..value
end

-- Dissect: Details
coinbase_coinbasederivatives_session_tcp_v1_2.details.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_session_tcp_v1_2.details.size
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

  local display = coinbase_coinbasederivatives_session_tcp_v1_2.details.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.details, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- From Sequence Number

coinbase_coinbasederivatives_session_tcp_v1_2.from_sequence_number = {}

-- Size: From Sequence Number
coinbase_coinbasederivatives_session_tcp_v1_2.from_sequence_number.size = 4

-- Parse: From Sequence Number
coinbase_coinbasederivatives_session_tcp_v1_2.from_sequence_number.parse = TvbRange.le_uint

-- Display: From Sequence Number
coinbase_coinbasederivatives_session_tcp_v1_2.from_sequence_number.display = function(value)
  return "From Sequence Number: "..value
end

-- Dissect: From Sequence Number
coinbase_coinbasederivatives_session_tcp_v1_2.from_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_session_tcp_v1_2.from_sequence_number.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_session_tcp_v1_2.from_sequence_number.parse(range)
  local display = coinbase_coinbasederivatives_session_tcp_v1_2.from_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.from_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Gap Fill Padding: padding

coinbase_coinbasederivatives_session_tcp_v1_2.gap_fill_padding = {}

-- Size: Gap Fill Padding
coinbase_coinbasederivatives_session_tcp_v1_2.gap_fill_padding.size = 4

-- Parse: Gap Fill Padding
coinbase_coinbasederivatives_session_tcp_v1_2.gap_fill_padding.parse = TvbRange.le_uint

-- Display: Gap Fill Padding
coinbase_coinbasederivatives_session_tcp_v1_2.gap_fill_padding.display = function(value)
  return "Gap Fill Padding: "..value
end

-- Dissect: Gap Fill Padding
coinbase_coinbasederivatives_session_tcp_v1_2.gap_fill_padding.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_session_tcp_v1_2.gap_fill_padding.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_session_tcp_v1_2.gap_fill_padding.parse(range)
  local display = coinbase_coinbasederivatives_session_tcp_v1_2.gap_fill_padding.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.gap_fill_padding, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Heartbeat Interval Seconds

coinbase_coinbasederivatives_session_tcp_v1_2.heartbeat_interval_seconds = {}

-- Size: Heartbeat Interval Seconds
coinbase_coinbasederivatives_session_tcp_v1_2.heartbeat_interval_seconds.size = 4

-- Parse: Heartbeat Interval Seconds
coinbase_coinbasederivatives_session_tcp_v1_2.heartbeat_interval_seconds.parse = TvbRange.le_int

-- Display: Heartbeat Interval Seconds
coinbase_coinbasederivatives_session_tcp_v1_2.heartbeat_interval_seconds.display = function(value)
  return "Heartbeat Interval Seconds: "..value
end

-- Dissect: Heartbeat Interval Seconds
coinbase_coinbasederivatives_session_tcp_v1_2.heartbeat_interval_seconds.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_session_tcp_v1_2.heartbeat_interval_seconds.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_session_tcp_v1_2.heartbeat_interval_seconds.parse(range)
  local display = coinbase_coinbasederivatives_session_tcp_v1_2.heartbeat_interval_seconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.heartbeat_interval_seconds, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Processed Seq No: Highest sequence number the sender has processed from the counterparty

coinbase_coinbasederivatives_session_tcp_v1_2.last_processed_seq_no = {}

-- Size: Last Processed Seq No
coinbase_coinbasederivatives_session_tcp_v1_2.last_processed_seq_no.size = 4

-- Parse: Last Processed Seq No
coinbase_coinbasederivatives_session_tcp_v1_2.last_processed_seq_no.parse = TvbRange.le_uint

-- Display: Last Processed Seq No
coinbase_coinbasederivatives_session_tcp_v1_2.last_processed_seq_no.display = function(value)
  return "Last Processed Seq No: "..value
end

-- Dissect: Last Processed Seq No
coinbase_coinbasederivatives_session_tcp_v1_2.last_processed_seq_no.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_session_tcp_v1_2.last_processed_seq_no.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_session_tcp_v1_2.last_processed_seq_no.parse(range)
  local display = coinbase_coinbasederivatives_session_tcp_v1_2.last_processed_seq_no.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.last_processed_seq_no, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Logout Reason: reason

coinbase_coinbasederivatives_session_tcp_v1_2.logout_reason = {}

-- Size: Logout Reason
coinbase_coinbasederivatives_session_tcp_v1_2.logout_reason.size = 64

-- Display: Logout Reason
coinbase_coinbasederivatives_session_tcp_v1_2.logout_reason.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Logout Reason: No Value"
  end

  return "Logout Reason: "..value
end

-- Dissect: Logout Reason
coinbase_coinbasederivatives_session_tcp_v1_2.logout_reason.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_session_tcp_v1_2.logout_reason.size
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

  local display = coinbase_coinbasederivatives_session_tcp_v1_2.logout_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.logout_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Total message length in bytes including this header

coinbase_coinbasederivatives_session_tcp_v1_2.message_length = {}

-- Size: Message Length
coinbase_coinbasederivatives_session_tcp_v1_2.message_length.size = 2

-- Parse: Message Length
coinbase_coinbasederivatives_session_tcp_v1_2.message_length.parse = TvbRange.le_uint

-- Display: Message Length
coinbase_coinbasederivatives_session_tcp_v1_2.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
coinbase_coinbasederivatives_session_tcp_v1_2.message_length.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_session_tcp_v1_2.message_length.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_session_tcp_v1_2.message_length.parse(range)
  local display = coinbase_coinbasederivatives_session_tcp_v1_2.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- New Sequence Number

coinbase_coinbasederivatives_session_tcp_v1_2.new_sequence_number = {}

-- Size: New Sequence Number
coinbase_coinbasederivatives_session_tcp_v1_2.new_sequence_number.size = 4

-- Parse: New Sequence Number
coinbase_coinbasederivatives_session_tcp_v1_2.new_sequence_number.parse = TvbRange.le_uint

-- Display: New Sequence Number
coinbase_coinbasederivatives_session_tcp_v1_2.new_sequence_number.display = function(value)
  return "New Sequence Number: "..value
end

-- Dissect: New Sequence Number
coinbase_coinbasederivatives_session_tcp_v1_2.new_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_session_tcp_v1_2.new_sequence_number.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_session_tcp_v1_2.new_sequence_number.parse(range)
  local display = coinbase_coinbasederivatives_session_tcp_v1_2.new_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.new_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Padding: Tcp sbe alignment padding

coinbase_coinbasederivatives_session_tcp_v1_2.padding = {}

-- Display: Padding
coinbase_coinbasederivatives_session_tcp_v1_2.padding.display = function(value)
  return "Padding: "..value
end

-- Dissect runtime sized field: Padding
coinbase_coinbasederivatives_session_tcp_v1_2.padding.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:bytes():tohex(false, " ")
  local display = coinbase_coinbasederivatives_session_tcp_v1_2.padding.display(value, packet, parent, size)

  tree.add(parent, omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.padding, range, range:raw(), display)

  return offset + size, value
end

-- ***********************************************************************
-- Password: Logon password

coinbase_coinbasederivatives_session_tcp_v1_2.password = {}

-- Size: Password
coinbase_coinbasederivatives_session_tcp_v1_2.password.size = 32

-- Display: Password
coinbase_coinbasederivatives_session_tcp_v1_2.password.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Password: No Value"
  end

  return "Password: "..value
end

-- Dissect: Password
coinbase_coinbasederivatives_session_tcp_v1_2.password.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_session_tcp_v1_2.password.size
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

  local display = coinbase_coinbasederivatives_session_tcp_v1_2.password.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.password, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Protocol Id: Coinbase protocol identifier

coinbase_coinbasederivatives_session_tcp_v1_2.protocol_id = {}

-- Size: Protocol Id
coinbase_coinbasederivatives_session_tcp_v1_2.protocol_id.size = 1

-- Parse: Protocol Id
coinbase_coinbasederivatives_session_tcp_v1_2.protocol_id.parse = TvbRange.uint

-- Display: Protocol Id
coinbase_coinbasederivatives_session_tcp_v1_2.protocol_id.display = function(value)
  if value == 241 then
    return "Protocol Id: Orders Api (241)"
  end

  return "Protocol Id: Unknown("..value..")"
end

-- Dissect: Protocol Id
coinbase_coinbasederivatives_session_tcp_v1_2.protocol_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_session_tcp_v1_2.protocol_id.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_session_tcp_v1_2.protocol_id.parse(range)
  local display = coinbase_coinbasederivatives_session_tcp_v1_2.protocol_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.protocol_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ref Sequence Number

coinbase_coinbasederivatives_session_tcp_v1_2.ref_sequence_number = {}

-- Size: Ref Sequence Number
coinbase_coinbasederivatives_session_tcp_v1_2.ref_sequence_number.size = 4

-- Parse: Ref Sequence Number
coinbase_coinbasederivatives_session_tcp_v1_2.ref_sequence_number.parse = TvbRange.le_uint

-- Display: Ref Sequence Number
coinbase_coinbasederivatives_session_tcp_v1_2.ref_sequence_number.display = function(value)
  return "Ref Sequence Number: "..value
end

-- Dissect: Ref Sequence Number
coinbase_coinbasederivatives_session_tcp_v1_2.ref_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_session_tcp_v1_2.ref_sequence_number.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_session_tcp_v1_2.ref_sequence_number.parse(range)
  local display = coinbase_coinbasederivatives_session_tcp_v1_2.ref_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.ref_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reject Reason: reason

coinbase_coinbasederivatives_session_tcp_v1_2.reject_reason = {}

-- Size: Reject Reason
coinbase_coinbasederivatives_session_tcp_v1_2.reject_reason.size = 4

-- Parse: Reject Reason
coinbase_coinbasederivatives_session_tcp_v1_2.reject_reason.parse = TvbRange.le_int

-- Display: Reject Reason
coinbase_coinbasederivatives_session_tcp_v1_2.reject_reason.labels = {
  [1] = "Reject Reason: Invalid Schema Id (1)",
  [2] = "Reject Reason: Invalid Template Id (2)",
  [3] = "Reject Reason: Invalid Block Length (3)",
  [4] = "Reject Reason: Invalid Field Value (4)",
}

coinbase_coinbasederivatives_session_tcp_v1_2.reject_reason.display = function(value)
  return coinbase_coinbasederivatives_session_tcp_v1_2.reject_reason.labels[value] or "Reject Reason: Unknown("..value..")"
end

-- Dissect: Reject Reason
coinbase_coinbasederivatives_session_tcp_v1_2.reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_session_tcp_v1_2.reject_reason.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_session_tcp_v1_2.reject_reason.parse(range)
  local display = coinbase_coinbasederivatives_session_tcp_v1_2.reject_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.reject_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved: Reserved for future use

coinbase_coinbasederivatives_session_tcp_v1_2.reserved = {}

-- Size: Reserved
coinbase_coinbasederivatives_session_tcp_v1_2.reserved.size = 4

-- Parse: Reserved
coinbase_coinbasederivatives_session_tcp_v1_2.reserved.parse = TvbRange.le_uint

-- Display: Reserved
coinbase_coinbasederivatives_session_tcp_v1_2.reserved.display = function(value)
  return "Reserved: "..value
end

-- Dissect: Reserved
coinbase_coinbasederivatives_session_tcp_v1_2.reserved.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_session_tcp_v1_2.reserved.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_session_tcp_v1_2.reserved.parse(range)
  local display = coinbase_coinbasederivatives_session_tcp_v1_2.reserved.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.reserved, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reset Seq Num

coinbase_coinbasederivatives_session_tcp_v1_2.reset_seq_num = {}

-- Size: Reset Seq Num
coinbase_coinbasederivatives_session_tcp_v1_2.reset_seq_num.size = 1

-- Parse: Reset Seq Num
coinbase_coinbasederivatives_session_tcp_v1_2.reset_seq_num.parse = TvbRange.int

-- Display: Reset Seq Num
coinbase_coinbasederivatives_session_tcp_v1_2.reset_seq_num.labels = {
  [0] = "Reset Seq Num: False (0)",
  [1] = "Reset Seq Num: True (1)",
}

coinbase_coinbasederivatives_session_tcp_v1_2.reset_seq_num.display = function(value)
  return coinbase_coinbasederivatives_session_tcp_v1_2.reset_seq_num.labels[value] or "Reset Seq Num: Unknown("..value..")"
end

-- Dissect: Reset Seq Num
coinbase_coinbasederivatives_session_tcp_v1_2.reset_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_session_tcp_v1_2.reset_seq_num.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_session_tcp_v1_2.reset_seq_num.parse(range)
  local display = coinbase_coinbasederivatives_session_tcp_v1_2.reset_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.reset_seq_num, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Schema Id: Identifier of the schema publishing the message

coinbase_coinbasederivatives_session_tcp_v1_2.schema_id = {}

-- Size: Schema Id
coinbase_coinbasederivatives_session_tcp_v1_2.schema_id.size = 2

-- Parse: Schema Id
coinbase_coinbasederivatives_session_tcp_v1_2.schema_id.parse = TvbRange.le_uint

-- Display: Schema Id
coinbase_coinbasederivatives_session_tcp_v1_2.schema_id.display = function(value)
  if value == 1100 then
    return "Schema Id: Fairx Gateway Sbe Codec Session (1100)"
  end

  return "Schema Id: Unknown("..value..")"
end

-- Dissect: Schema Id
coinbase_coinbasederivatives_session_tcp_v1_2.schema_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_session_tcp_v1_2.schema_id.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_session_tcp_v1_2.schema_id.parse(range)
  local display = coinbase_coinbasederivatives_session_tcp_v1_2.schema_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.schema_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Send Time Epoch Nanos

coinbase_coinbasederivatives_session_tcp_v1_2.send_time_epoch_nanos = {}

-- Size: Send Time Epoch Nanos
coinbase_coinbasederivatives_session_tcp_v1_2.send_time_epoch_nanos.size = 8

-- Parse: Send Time Epoch Nanos
coinbase_coinbasederivatives_session_tcp_v1_2.send_time_epoch_nanos.parse = TvbRange.le_int64

-- Dissect: Send Time Epoch Nanos
coinbase_coinbasederivatives_session_tcp_v1_2.send_time_epoch_nanos.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_session_tcp_v1_2.send_time_epoch_nanos.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_session_tcp_v1_2.send_time_epoch_nanos.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.send_time_epoch_nanos
  if coinbase_coinbasederivatives_session_tcp_v1_2.timestamp_format == 3 then field = omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.send_time_epoch_nanos_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Outbound sequence number per session

coinbase_coinbasederivatives_session_tcp_v1_2.sequence_number = {}

-- Size: Sequence Number
coinbase_coinbasederivatives_session_tcp_v1_2.sequence_number.size = 4

-- Parse: Sequence Number
coinbase_coinbasederivatives_session_tcp_v1_2.sequence_number.parse = TvbRange.le_uint

-- Display: Sequence Number
coinbase_coinbasederivatives_session_tcp_v1_2.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
coinbase_coinbasederivatives_session_tcp_v1_2.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_session_tcp_v1_2.sequence_number.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_session_tcp_v1_2.sequence_number.parse(range)
  local display = coinbase_coinbasederivatives_session_tcp_v1_2.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Template Id: Template ID used to encode the message

coinbase_coinbasederivatives_session_tcp_v1_2.template_id = {}

-- Size: Template Id
coinbase_coinbasederivatives_session_tcp_v1_2.template_id.size = 2

-- Parse: Template Id
coinbase_coinbasederivatives_session_tcp_v1_2.template_id.parse = TvbRange.le_uint

-- Display: Template Id
coinbase_coinbasederivatives_session_tcp_v1_2.template_id.labels = {
  [100] = "Template Id: Session Logon Message (100)",
  [200] = "Template Id: Session Logon Conf Message (200)",
  [101] = "Template Id: Session Logout Message (101)",
  [201] = "Template Id: Session Logged Out Message (201)",
  [10] = "Template Id: Session Heartbeat Message (10)",
  [11] = "Template Id: Session Test Request Message (11)",
  [102] = "Template Id: Session Resend Request Message (102)",
  [202] = "Template Id: Session Gap Fill Message (202)",
  [210] = "Template Id: Reject Message (210)",
}

coinbase_coinbasederivatives_session_tcp_v1_2.template_id.display = function(value)
  return coinbase_coinbasederivatives_session_tcp_v1_2.template_id.labels[value] or "Template Id: Unknown("..value..")"
end

-- Dissect: Template Id
coinbase_coinbasederivatives_session_tcp_v1_2.template_id.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_session_tcp_v1_2.template_id.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_session_tcp_v1_2.template_id.parse(range)
  local display = coinbase_coinbasederivatives_session_tcp_v1_2.template_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.template_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- To Sequence Number

coinbase_coinbasederivatives_session_tcp_v1_2.to_sequence_number = {}

-- Size: To Sequence Number
coinbase_coinbasederivatives_session_tcp_v1_2.to_sequence_number.size = 4

-- Parse: To Sequence Number
coinbase_coinbasederivatives_session_tcp_v1_2.to_sequence_number.parse = TvbRange.le_uint

-- Display: To Sequence Number
coinbase_coinbasederivatives_session_tcp_v1_2.to_sequence_number.display = function(value)
  return "To Sequence Number: "..value
end

-- Dissect: To Sequence Number
coinbase_coinbasederivatives_session_tcp_v1_2.to_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_session_tcp_v1_2.to_sequence_number.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_session_tcp_v1_2.to_sequence_number.parse(range)
  local display = coinbase_coinbasederivatives_session_tcp_v1_2.to_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.to_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Username: Logon username

coinbase_coinbasederivatives_session_tcp_v1_2.username = {}

-- Size: Username
coinbase_coinbasederivatives_session_tcp_v1_2.username.size = 16

-- Display: Username
coinbase_coinbasederivatives_session_tcp_v1_2.username.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Username: No Value"
  end

  return "Username: "..value
end

-- Dissect: Username
coinbase_coinbasederivatives_session_tcp_v1_2.username.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_session_tcp_v1_2.username.size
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

  local display = coinbase_coinbasederivatives_session_tcp_v1_2.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.username, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Version: Schema version

coinbase_coinbasederivatives_session_tcp_v1_2.version = {}

-- Size: Version
coinbase_coinbasederivatives_session_tcp_v1_2.version.size = 2

-- Parse: Version
coinbase_coinbasederivatives_session_tcp_v1_2.version.parse = TvbRange.le_uint

-- Display: Version
coinbase_coinbasederivatives_session_tcp_v1_2.version.display = function(value)
  if value == 2 then
    return "Version: 2"
  end

  return "Version: Unknown("..value..")"
end

-- Dissect: Version
coinbase_coinbasederivatives_session_tcp_v1_2.version.dissect = function(buffer, offset, packet, parent)
  local length = coinbase_coinbasederivatives_session_tcp_v1_2.version.size
  local range = buffer(offset, length)
  local value = coinbase_coinbasederivatives_session_tcp_v1_2.version.parse(range)
  local display = coinbase_coinbasederivatives_session_tcp_v1_2.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.version, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Coinbase CoinbaseDerivatives Session Tcp 1.2
-----------------------------------------------------------------------

-- ***********************************************************************
-- Reject Message

coinbase_coinbasederivatives_session_tcp_v1_2.reject_message = {}

-- Size: Reject Message
coinbase_coinbasederivatives_session_tcp_v1_2.reject_message.size =
  coinbase_coinbasederivatives_session_tcp_v1_2.ref_sequence_number.size + 
  coinbase_coinbasederivatives_session_tcp_v1_2.reject_reason.size + 
  coinbase_coinbasederivatives_session_tcp_v1_2.details.size

-- Display: Reject Message
coinbase_coinbasederivatives_session_tcp_v1_2.reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reject Message
coinbase_coinbasederivatives_session_tcp_v1_2.reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Ref Sequence Number: uint32
  index, ref_sequence_number = coinbase_coinbasederivatives_session_tcp_v1_2.ref_sequence_number.dissect(buffer, index, packet, parent)

  -- Reject Reason: RejectReason
  index, reject_reason = coinbase_coinbasederivatives_session_tcp_v1_2.reject_reason.dissect(buffer, index, packet, parent)

  -- Details: String64
  index, details = coinbase_coinbasederivatives_session_tcp_v1_2.details.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reject Message
coinbase_coinbasederivatives_session_tcp_v1_2.reject_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.reject_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_session_tcp_v1_2.reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_session_tcp_v1_2.reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_session_tcp_v1_2.reject_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Gap Fill Message

coinbase_coinbasederivatives_session_tcp_v1_2.gap_fill_message = {}

-- Size: Gap Fill Message
coinbase_coinbasederivatives_session_tcp_v1_2.gap_fill_message.size =
  coinbase_coinbasederivatives_session_tcp_v1_2.new_sequence_number.size + 
  coinbase_coinbasederivatives_session_tcp_v1_2.gap_fill_padding.size

-- Display: Gap Fill Message
coinbase_coinbasederivatives_session_tcp_v1_2.gap_fill_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Gap Fill Message
coinbase_coinbasederivatives_session_tcp_v1_2.gap_fill_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- New Sequence Number: uint32
  index, new_sequence_number = coinbase_coinbasederivatives_session_tcp_v1_2.new_sequence_number.dissect(buffer, index, packet, parent)

  -- Gap Fill Padding: uint32
  index, gap_fill_padding = coinbase_coinbasederivatives_session_tcp_v1_2.gap_fill_padding.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Gap Fill Message
coinbase_coinbasederivatives_session_tcp_v1_2.gap_fill_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.gap_fill_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_session_tcp_v1_2.gap_fill_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_session_tcp_v1_2.gap_fill_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_session_tcp_v1_2.gap_fill_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Resend Request Message

coinbase_coinbasederivatives_session_tcp_v1_2.resend_request_message = {}

-- Size: Resend Request Message
coinbase_coinbasederivatives_session_tcp_v1_2.resend_request_message.size =
  coinbase_coinbasederivatives_session_tcp_v1_2.from_sequence_number.size + 
  coinbase_coinbasederivatives_session_tcp_v1_2.to_sequence_number.size

-- Display: Resend Request Message
coinbase_coinbasederivatives_session_tcp_v1_2.resend_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Resend Request Message
coinbase_coinbasederivatives_session_tcp_v1_2.resend_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- From Sequence Number: uint32
  index, from_sequence_number = coinbase_coinbasederivatives_session_tcp_v1_2.from_sequence_number.dissect(buffer, index, packet, parent)

  -- To Sequence Number: uint32
  index, to_sequence_number = coinbase_coinbasederivatives_session_tcp_v1_2.to_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Resend Request Message
coinbase_coinbasederivatives_session_tcp_v1_2.resend_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.resend_request_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_session_tcp_v1_2.resend_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_session_tcp_v1_2.resend_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_session_tcp_v1_2.resend_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Test Request Message

coinbase_coinbasederivatives_session_tcp_v1_2.test_request_message = {}

-- Size: Test Request Message
coinbase_coinbasederivatives_session_tcp_v1_2.test_request_message.size =
  coinbase_coinbasederivatives_session_tcp_v1_2.correlation_id.size

-- Display: Test Request Message
coinbase_coinbasederivatives_session_tcp_v1_2.test_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Test Request Message
coinbase_coinbasederivatives_session_tcp_v1_2.test_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Correlation Id: int64
  index, correlation_id = coinbase_coinbasederivatives_session_tcp_v1_2.correlation_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Test Request Message
coinbase_coinbasederivatives_session_tcp_v1_2.test_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.test_request_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_session_tcp_v1_2.test_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_session_tcp_v1_2.test_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_session_tcp_v1_2.test_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Heartbeat Message

coinbase_coinbasederivatives_session_tcp_v1_2.heartbeat_message = {}

-- Size: Heartbeat Message
coinbase_coinbasederivatives_session_tcp_v1_2.heartbeat_message.size =
  coinbase_coinbasederivatives_session_tcp_v1_2.correlation_id.size

-- Display: Heartbeat Message
coinbase_coinbasederivatives_session_tcp_v1_2.heartbeat_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Heartbeat Message
coinbase_coinbasederivatives_session_tcp_v1_2.heartbeat_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Correlation Id: int64
  index, correlation_id = coinbase_coinbasederivatives_session_tcp_v1_2.correlation_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Heartbeat Message
coinbase_coinbasederivatives_session_tcp_v1_2.heartbeat_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.heartbeat_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_session_tcp_v1_2.heartbeat_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_session_tcp_v1_2.heartbeat_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_session_tcp_v1_2.heartbeat_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Logged Out Message

coinbase_coinbasederivatives_session_tcp_v1_2.logged_out_message = {}

-- Size: Logged Out Message
coinbase_coinbasederivatives_session_tcp_v1_2.logged_out_message.size =
  coinbase_coinbasederivatives_session_tcp_v1_2.logout_reason.size

-- Display: Logged Out Message
coinbase_coinbasederivatives_session_tcp_v1_2.logged_out_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logged Out Message
coinbase_coinbasederivatives_session_tcp_v1_2.logged_out_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Logout Reason: String64
  index, logout_reason = coinbase_coinbasederivatives_session_tcp_v1_2.logout_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Logged Out Message
coinbase_coinbasederivatives_session_tcp_v1_2.logged_out_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.logged_out_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_session_tcp_v1_2.logged_out_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_session_tcp_v1_2.logged_out_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_session_tcp_v1_2.logged_out_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Logout Message

coinbase_coinbasederivatives_session_tcp_v1_2.logout_message = {}

-- Size: Logout Message
coinbase_coinbasederivatives_session_tcp_v1_2.logout_message.size =
  coinbase_coinbasederivatives_session_tcp_v1_2.logout_reason.size

-- Display: Logout Message
coinbase_coinbasederivatives_session_tcp_v1_2.logout_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logout Message
coinbase_coinbasederivatives_session_tcp_v1_2.logout_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Logout Reason: String64
  index, logout_reason = coinbase_coinbasederivatives_session_tcp_v1_2.logout_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Logout Message
coinbase_coinbasederivatives_session_tcp_v1_2.logout_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.logout_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_session_tcp_v1_2.logout_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_session_tcp_v1_2.logout_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_session_tcp_v1_2.logout_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Logon Conf Message

coinbase_coinbasederivatives_session_tcp_v1_2.logon_conf_message = {}

-- Size: Logon Conf Message
coinbase_coinbasederivatives_session_tcp_v1_2.logon_conf_message.size =
  coinbase_coinbasederivatives_session_tcp_v1_2.heartbeat_interval_seconds.size

-- Display: Logon Conf Message
coinbase_coinbasederivatives_session_tcp_v1_2.logon_conf_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logon Conf Message
coinbase_coinbasederivatives_session_tcp_v1_2.logon_conf_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Heartbeat Interval Seconds: int32
  index, heartbeat_interval_seconds = coinbase_coinbasederivatives_session_tcp_v1_2.heartbeat_interval_seconds.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Logon Conf Message
coinbase_coinbasederivatives_session_tcp_v1_2.logon_conf_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.logon_conf_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_session_tcp_v1_2.logon_conf_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_session_tcp_v1_2.logon_conf_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_session_tcp_v1_2.logon_conf_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Logon Message

coinbase_coinbasederivatives_session_tcp_v1_2.logon_message = {}

-- Size: Logon Message
coinbase_coinbasederivatives_session_tcp_v1_2.logon_message.size =
  coinbase_coinbasederivatives_session_tcp_v1_2.username.size + 
  coinbase_coinbasederivatives_session_tcp_v1_2.password.size + 
  coinbase_coinbasederivatives_session_tcp_v1_2.reset_seq_num.size

-- Display: Logon Message
coinbase_coinbasederivatives_session_tcp_v1_2.logon_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logon Message
coinbase_coinbasederivatives_session_tcp_v1_2.logon_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Username: String16
  index, username = coinbase_coinbasederivatives_session_tcp_v1_2.username.dissect(buffer, index, packet, parent)

  -- Password: String32
  index, password = coinbase_coinbasederivatives_session_tcp_v1_2.password.dissect(buffer, index, packet, parent)

  -- Reset Seq Num: Bool
  index, reset_seq_num = coinbase_coinbasederivatives_session_tcp_v1_2.reset_seq_num.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Logon Message
coinbase_coinbasederivatives_session_tcp_v1_2.logon_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.logon_message, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_session_tcp_v1_2.logon_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_session_tcp_v1_2.logon_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_session_tcp_v1_2.logon_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

coinbase_coinbasederivatives_session_tcp_v1_2.payload = {}

-- Dispatch: Payload
coinbase_coinbasederivatives_session_tcp_v1_2.payload.dispatch = {
  [100] = coinbase_coinbasederivatives_session_tcp_v1_2.logon_message.dissect,
  [200] = coinbase_coinbasederivatives_session_tcp_v1_2.logon_conf_message.dissect,
  [101] = coinbase_coinbasederivatives_session_tcp_v1_2.logout_message.dissect,
  [201] = coinbase_coinbasederivatives_session_tcp_v1_2.logged_out_message.dissect,
  [10] = coinbase_coinbasederivatives_session_tcp_v1_2.heartbeat_message.dissect,
  [11] = coinbase_coinbasederivatives_session_tcp_v1_2.test_request_message.dissect,
  [102] = coinbase_coinbasederivatives_session_tcp_v1_2.resend_request_message.dissect,
  [202] = coinbase_coinbasederivatives_session_tcp_v1_2.gap_fill_message.dissect,
  [210] = coinbase_coinbasederivatives_session_tcp_v1_2.reject_message.dissect,
}

-- Dissect: Payload
coinbase_coinbasederivatives_session_tcp_v1_2.payload.dissect = function(buffer, offset, packet, parent, template_id)
  local dissect = coinbase_coinbasederivatives_session_tcp_v1_2.payload.dispatch[template_id]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Session Flags: Uint8 bit set carrying the isResend indicator

coinbase_coinbasederivatives_session_tcp_v1_2.session_flags = {}

-- Size: Session Flags
coinbase_coinbasederivatives_session_tcp_v1_2.session_flags.size = 1

-- Parse: Session Flags
coinbase_coinbasederivatives_session_tcp_v1_2.session_flags.parse = TvbRange.le_uint

-- Display: Session Flags
coinbase_coinbasederivatives_session_tcp_v1_2.session_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Is Resend flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Is Resend"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Session Flags
coinbase_coinbasederivatives_session_tcp_v1_2.session_flags.bits = function(range, value, packet, parent)

  -- Is Resend: choice
  tree.add(parent, omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.is_resend, range, value)

  -- Reserved Bits: 7 Bit
  tree.add(parent, omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.reserved_bits, range, value)
end

-- Dissect: Session Flags
coinbase_coinbasederivatives_session_tcp_v1_2.session_flags.dissect = function(buffer, offset, packet, parent)
  local size = coinbase_coinbasederivatives_session_tcp_v1_2.session_flags.size
  local range = buffer(offset, size)
  local value = coinbase_coinbasederivatives_session_tcp_v1_2.session_flags.parse(range)
  local display = coinbase_coinbasederivatives_session_tcp_v1_2.session_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.session_flags, range, display)

  if show.structs then
    coinbase_coinbasederivatives_session_tcp_v1_2.session_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Message Header: Coinbase Orders Api Sbe message header — FIX session fields plus standard SBE
-- header

coinbase_coinbasederivatives_session_tcp_v1_2.message_header = {}

-- Size: Message Header
coinbase_coinbasederivatives_session_tcp_v1_2.message_header.size =
  coinbase_coinbasederivatives_session_tcp_v1_2.protocol_id.size + 
  coinbase_coinbasederivatives_session_tcp_v1_2.session_flags.size + 
  coinbase_coinbasederivatives_session_tcp_v1_2.message_length.size + 
  coinbase_coinbasederivatives_session_tcp_v1_2.sequence_number.size + 
  coinbase_coinbasederivatives_session_tcp_v1_2.last_processed_seq_no.size + 
  coinbase_coinbasederivatives_session_tcp_v1_2.reserved.size + 
  coinbase_coinbasederivatives_session_tcp_v1_2.send_time_epoch_nanos.size + 
  coinbase_coinbasederivatives_session_tcp_v1_2.block_length.size + 
  coinbase_coinbasederivatives_session_tcp_v1_2.template_id.size + 
  coinbase_coinbasederivatives_session_tcp_v1_2.schema_id.size + 
  coinbase_coinbasederivatives_session_tcp_v1_2.version.size

-- Display: Message Header
coinbase_coinbasederivatives_session_tcp_v1_2.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
coinbase_coinbasederivatives_session_tcp_v1_2.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Protocol Id: uint8
  index, protocol_id = coinbase_coinbasederivatives_session_tcp_v1_2.protocol_id.dissect(buffer, index, packet, parent)

  -- Session Flags: Struct of 2 fields
  index, session_flags = coinbase_coinbasederivatives_session_tcp_v1_2.session_flags.dissect(buffer, index, packet, parent)

  -- Message Length: uint16
  index, message_length = coinbase_coinbasederivatives_session_tcp_v1_2.message_length.dissect(buffer, index, packet, parent)

  -- Sequence Number: uint32
  index, sequence_number = coinbase_coinbasederivatives_session_tcp_v1_2.sequence_number.dissect(buffer, index, packet, parent)

  -- Last Processed Seq No: uint32
  index, last_processed_seq_no = coinbase_coinbasederivatives_session_tcp_v1_2.last_processed_seq_no.dissect(buffer, index, packet, parent)

  -- Reserved: uint32
  index, reserved = coinbase_coinbasederivatives_session_tcp_v1_2.reserved.dissect(buffer, index, packet, parent)

  -- Send Time Epoch Nanos: 8 Byte Signed Fixed Width Integer
  index, send_time_epoch_nanos = coinbase_coinbasederivatives_session_tcp_v1_2.send_time_epoch_nanos.dissect(buffer, index, packet, parent)

  -- Block Length: uint16
  index, block_length = coinbase_coinbasederivatives_session_tcp_v1_2.block_length.dissect(buffer, index, packet, parent)

  -- Template Id: uint16
  index, template_id = coinbase_coinbasederivatives_session_tcp_v1_2.template_id.dissect(buffer, index, packet, parent)

  -- Schema Id: uint16
  index, schema_id = coinbase_coinbasederivatives_session_tcp_v1_2.schema_id.dissect(buffer, index, packet, parent)

  -- Version: uint16
  index, version = coinbase_coinbasederivatives_session_tcp_v1_2.version.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
coinbase_coinbasederivatives_session_tcp_v1_2.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.message_header, buffer(offset, 0))
    local index = coinbase_coinbasederivatives_session_tcp_v1_2.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = coinbase_coinbasederivatives_session_tcp_v1_2.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return coinbase_coinbasederivatives_session_tcp_v1_2.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sbe Message: Coinbase Sbe Message

coinbase_coinbasederivatives_session_tcp_v1_2.sbe_message = {}

-- Display: Sbe Message
coinbase_coinbasederivatives_session_tcp_v1_2.sbe_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sbe Message
coinbase_coinbasederivatives_session_tcp_v1_2.sbe_message.fields = function(buffer, offset, packet, parent, size_of_sbe_message)
  local index = offset

  -- Message Header: Struct of 11 fields
  index, message_header = coinbase_coinbasederivatives_session_tcp_v1_2.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Template Id
  local template_id = buffer(index - 6, 2):le_uint()

  -- Payload: Runtime Type with 9 branches
  index = coinbase_coinbasederivatives_session_tcp_v1_2.payload.dissect(buffer, index, packet, parent, template_id)

  -- Dependency element: Message Length
  local message_length = buffer(offset + 2, 2):le_uint()

  -- Runtime optional field: Padding
  local padding = nil

  local padding_exists = message_length - (index - offset) > 0

  if padding_exists then

    -- Runtime Size Of: Padding
    local size_of_padding = message_length - (index - offset)

    -- Padding: 0 Byte
    index, padding = coinbase_coinbasederivatives_session_tcp_v1_2.padding.dissect(buffer, index, packet, parent, size_of_padding)
  end

  return index
end

-- Dissect: Sbe Message
coinbase_coinbasederivatives_session_tcp_v1_2.sbe_message.dissect = function(buffer, offset, packet, parent, size_of_sbe_message)
  local index = offset + size_of_sbe_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_coinbase_coinbasederivatives_session_tcp_v1_2.fields.sbe_message, buffer(offset, 0))
    local decoded, failure = pcall(coinbase_coinbasederivatives_session_tcp_v1_2.sbe_message.fields, bounded, offset, packet, parent, size_of_sbe_message)
    if not decoded then
      undecoded(failure, parent, omi_coinbase_coinbasederivatives_session_tcp_v1_2.experts.undecoded, "Sbe Message does not decode within its "..size_of_sbe_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_coinbase_coinbasederivatives_session_tcp_v1_2.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Sbe Message reads "..(failure - offset).." of its "..size_of_sbe_message.." bytes")
    end
    tree.set_len(parent, size_of_sbe_message)
    local display = coinbase_coinbasederivatives_session_tcp_v1_2.sbe_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(coinbase_coinbasederivatives_session_tcp_v1_2.sbe_message.fields, bounded, offset, packet, parent, size_of_sbe_message)
    if not decoded then
      undecoded(failure, parent, omi_coinbase_coinbasederivatives_session_tcp_v1_2.experts.undecoded, "Sbe Message does not decode within its "..size_of_sbe_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_coinbase_coinbasederivatives_session_tcp_v1_2.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Sbe Message reads "..(failure - offset).." of its "..size_of_sbe_message.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Sbe Message
local sbe_message_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < coinbase_coinbasederivatives_session_tcp_v1_2.message_header.size then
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

coinbase_coinbasederivatives_session_tcp_v1_2.packet = {}

-- Verify required size of Tcp packet
coinbase_coinbasederivatives_session_tcp_v1_2.packet.requiredsize = function(buffer)
  return buffer:len() >= coinbase_coinbasederivatives_session_tcp_v1_2.message_header.size
end

-- Dissect Packet
coinbase_coinbasederivatives_session_tcp_v1_2.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Sbe Message
  local end_of_payload = buffer:len()

  -- Sbe Message: Struct of 3 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_sbe_message = sbe_message_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_sbe_message < 31 then
      parent:add_proto_expert_info(omi_coinbase_coinbasederivatives_session_tcp_v1_2.experts.message_length_too_small, "Sbe Message of "..size_of_sbe_message.." bytes ends inside its Message Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_sbe_message):tvb()
      index = coinbase_coinbasederivatives_session_tcp_v1_2.sbe_message.dissect(frame, index, packet, parent, size_of_sbe_message)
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
function omi_coinbase_coinbasederivatives_session_tcp_v1_2.init()
end

-- Dissector for Coinbase CoinbaseDerivatives Session Tcp 1.2
function omi_coinbase_coinbasederivatives_session_tcp_v1_2.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_coinbase_coinbasederivatives_session_tcp_v1_2.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_coinbase_coinbasederivatives_session_tcp_v1_2, buffer(), omi_coinbase_coinbasederivatives_session_tcp_v1_2.description, "("..buffer:len().." Bytes)")
  return coinbase_coinbasederivatives_session_tcp_v1_2.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
coinbase_coinbasederivatives_session_tcp_v1_2.packet.fingerprint = function(buffer)
  if buffer:len() < 28 then
    return false
  end

  local template_id = buffer(26, 2):le_uint()

  -- Logon Message
  if template_id == 100 then
    return true
  end

  -- Logon Conf Message
  if template_id == 200 then
    return true
  end

  -- Logout Message
  if template_id == 101 then
    return true
  end

  -- Logged Out Message
  if template_id == 201 then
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
  if template_id == 102 then
    return true
  end

  -- Gap Fill Message
  if template_id == 202 then
    return true
  end

  -- Reject Message
  if template_id == 210 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Verify Protocol Id Field
coinbase_coinbasederivatives_session_tcp_v1_2.protocol_id.verify = function(buffer)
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

-- Verify Schema Id Field
coinbase_coinbasederivatives_session_tcp_v1_2.schema_id.verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 28 + 2 then
    return false
  end

  -- Attempt to read field
  local value = buffer(28, 2):le_uint()

  if value == 1100 then
    return true
  end

  return false
end

-- Verify Version Field
coinbase_coinbasederivatives_session_tcp_v1_2.version.verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 30 + 2 then
    return false
  end

  -- Attempt to read field
  local value = buffer(30, 2):le_uint()

  if value == 2 then
    return true
  end

  return false
end

-- Dissector Heuristic for Coinbase CoinbaseDerivatives Session Tcp 1.2 (Tcp)
local function omi_coinbase_coinbasederivatives_session_tcp_v1_2_tcp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not coinbase_coinbasederivatives_session_tcp_v1_2.packet.requiredsize(buffer) then return false end

  -- Verify Protocol Id
  if not coinbase_coinbasederivatives_session_tcp_v1_2.protocol_id.verify(buffer) then return false end

  -- Verify Schema Id
  if not coinbase_coinbasederivatives_session_tcp_v1_2.schema_id.verify(buffer) then return false end

  -- Verify Version
  if not coinbase_coinbasederivatives_session_tcp_v1_2.version.verify(buffer) then return false end

  -- Verify the frame matches this tcp packet message dispatch
  if not coinbase_coinbasederivatives_session_tcp_v1_2.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_coinbase_coinbasederivatives_session_tcp_v1_2
  omi_coinbase_coinbasederivatives_session_tcp_v1_2.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Coinbase CoinbaseDerivatives Session Tcp 1.2
omi_coinbase_coinbasederivatives_session_tcp_v1_2:register_heuristic("tcp", omi_coinbase_coinbasederivatives_session_tcp_v1_2_tcp_heuristic)

-- Register Coinbase CoinbaseDerivatives Session Tcp 1.2 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_coinbase_coinbasederivatives_session_tcp_v1_2)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Coinbase
--   Version: 1.2
--   Date: Monday, July 27, 2020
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
