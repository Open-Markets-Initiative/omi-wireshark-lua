-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Iex IexOptions Session Sbe 1.01 Protocol
local omi_iex_iexoptions_session_sbe_v1_01 = Proto("Omi.Iex.IexOptions.Session.Sbe.v1.01", "Iex IexOptions Session Sbe 1.01")

-- Protocol table
local iex_iexoptions_session_sbe_v1_01 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Iex IexOptions Session Sbe 1.01 Fields
omi_iex_iexoptions_session_sbe_v1_01.fields.block_length = ProtoField.new("Block Length", "iex.iexoptions.session.sbe.v1.01.blocklength", ftypes.UINT16, nil, nil, nil, "Length of the message root before repeating groups or variable-length fields")
omi_iex_iexoptions_session_sbe_v1_01.fields.block_length_short = ProtoField.new("Block Length Short", "iex.iexoptions.session.sbe.v1.01.blocklengthshort", ftypes.UINT8, nil, nil, nil, "blockLength")
omi_iex_iexoptions_session_sbe_v1_01.fields.client_sbe_message = ProtoField.new("Client Sbe Message", "iex.iexoptions.session.sbe.v1.01.clientsbemessage", ftypes.STRING, nil, nil, nil, "Iex Options length-framed Sbe Message sent by the User to Iex Options")
omi_iex_iexoptions_session_sbe_v1_01.fields.end_sequence = ProtoField.new("End Sequence", "iex.iexoptions.session.sbe.v1.01.endsequence", ftypes.UINT32, nil, nil, nil, "endSequence")
omi_iex_iexoptions_session_sbe_v1_01.fields.joined = ProtoField.new("Joined", "iex.iexoptions.session.sbe.v1.01.joined", ftypes.UINT8)
omi_iex_iexoptions_session_sbe_v1_01.fields.keep_alive = ProtoField.new("Keep Alive", "iex.iexoptions.session.sbe.v1.01.keepalive", ftypes.UINT8, nil, nil, nil, "keepAlive")
omi_iex_iexoptions_session_sbe_v1_01.fields.logon_id = ProtoField.new("Logon Id", "iex.iexoptions.session.sbe.v1.01.logonid", ftypes.STRING, nil, nil, nil, "logonId")
omi_iex_iexoptions_session_sbe_v1_01.fields.next_seq_no = ProtoField.new("Next Seq No", "iex.iexoptions.session.sbe.v1.01.nextseqno", ftypes.UINT32, nil, nil, nil, "nextSeqNo")
omi_iex_iexoptions_session_sbe_v1_01.fields.num_in_group = ProtoField.new("Num In Group", "iex.iexoptions.session.sbe.v1.01.numingroup", ftypes.UINT8, nil, nil, nil, "numInGroup")
omi_iex_iexoptions_session_sbe_v1_01.fields.packet_length = ProtoField.new("Packet Length", "iex.iexoptions.session.sbe.v1.01.packetlength", ftypes.UINT16, nil, nil, nil, "Number of bytes after this field until the next packet")
omi_iex_iexoptions_session_sbe_v1_01.fields.reason = ProtoField.new("Reason", "iex.iexoptions.session.sbe.v1.01.reason", ftypes.UINT8)
omi_iex_iexoptions_session_sbe_v1_01.fields.schema_id = ProtoField.new("Schema Id", "iex.iexoptions.session.sbe.v1.01.schemaid", ftypes.UINT16, nil, nil, nil, "Identifier of the schema publishing the message (10000 market data, 20000 session, 20001 order entry business)")
omi_iex_iexoptions_session_sbe_v1_01.fields.sequence = ProtoField.new("Sequence", "iex.iexoptions.session.sbe.v1.01.sequence", ftypes.UINT32)
omi_iex_iexoptions_session_sbe_v1_01.fields.server_sbe_message = ProtoField.new("Server Sbe Message", "iex.iexoptions.session.sbe.v1.01.serversbemessage", ftypes.STRING, nil, nil, nil, "Iex Options length-framed Sbe Message sent by Iex Options to the User")
omi_iex_iexoptions_session_sbe_v1_01.fields.session_info_group_encoding = ProtoField.new("Session Info Group Encoding", "iex.iexoptions.session.sbe.v1.01.sessioninfogroupencoding", ftypes.STRING, nil, nil, nil, "sessionInfoGroupEncoding")
omi_iex_iexoptions_session_sbe_v1_01.fields.start_sequence = ProtoField.new("Start Sequence", "iex.iexoptions.session.sbe.v1.01.startsequence", ftypes.UINT32, nil, nil, nil, "startSequence")
omi_iex_iexoptions_session_sbe_v1_01.fields.status = ProtoField.new("Status", "iex.iexoptions.session.sbe.v1.01.status", ftypes.UINT8)
omi_iex_iexoptions_session_sbe_v1_01.fields.sub_sessions_group = ProtoField.new("Sub Sessions Group", "iex.iexoptions.session.sbe.v1.01.subsessionsgroup", ftypes.STRING, nil, nil, nil, "SubSessions")
omi_iex_iexoptions_session_sbe_v1_01.fields.sub_sessions_groups = ProtoField.new("Sub Sessions Groups", "iex.iexoptions.session.sbe.v1.01.subsessionsgroups", ftypes.STRING, nil, nil, nil, "SubSessions Block")
omi_iex_iexoptions_session_sbe_v1_01.fields.subsession_id = ProtoField.new("Subsession Id", "iex.iexoptions.session.sbe.v1.01.subsessionid", ftypes.UINT64, nil, nil, nil, "subsessionId")
omi_iex_iexoptions_session_sbe_v1_01.fields.subsession_type = ProtoField.new("Subsession Type", "iex.iexoptions.session.sbe.v1.01.subsessiontype", ftypes.INT8, nil, nil, nil, "subsessionType")
omi_iex_iexoptions_session_sbe_v1_01.fields.template_id = ProtoField.new("Template Id", "iex.iexoptions.session.sbe.v1.01.templateid", ftypes.UINT16, nil, nil, nil, "Template ID used to encode the message")
omi_iex_iexoptions_session_sbe_v1_01.fields.timestamp_utc = ProtoField.new("Timestamp", "iex.iexoptions.session.sbe.v1.01.timestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_iex_iexoptions_session_sbe_v1_01.fields.timestamp = ProtoField.new("Timestamp", "iex.iexoptions.session.sbe.v1.01.timestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_iex_iexoptions_session_sbe_v1_01.fields.token = ProtoField.new("Token", "iex.iexoptions.session.sbe.v1.01.token", ftypes.STRING)
omi_iex_iexoptions_session_sbe_v1_01.fields.version = ProtoField.new("Version", "iex.iexoptions.session.sbe.v1.01.version", ftypes.UINT16, nil, nil, nil, "Schema version")

-- Iex IexOptions Session Sbe 1.01 Framing
omi_iex_iexoptions_session_sbe_v1_01.fields.client_packet = ProtoField.new("Client Packet", "iex.iexoptions.session.sbe.v1.01.clientpacket", ftypes.STRING, nil, nil, nil, "Iex Options Binary Session Tcp Packet sent by the User to Iex Options")
omi_iex_iexoptions_session_sbe_v1_01.fields.message_header = ProtoField.new("Message Header", "iex.iexoptions.session.sbe.v1.01.messageheader", ftypes.STRING, nil, nil, nil, "Iex Options Sbe message header — message identifiers and length of message root")
omi_iex_iexoptions_session_sbe_v1_01.fields.server_packet = ProtoField.new("Server Packet", "iex.iexoptions.session.sbe.v1.01.serverpacket", ftypes.STRING, nil, nil, nil, "Iex Options Binary Session Tcp Packet sent by Iex Options to the User")

-- Iex IexOptions Session 1.01 Session Messages
omi_iex_iexoptions_session_sbe_v1_01.fields.client_heartbeat_message = ProtoField.new("Client Heartbeat Message", "iex.iexoptions.session.sbe.v1.01.clientheartbeatmessage", ftypes.BYTES, nil, nil, nil, "ClientHeartbeatMessage")
omi_iex_iexoptions_session_sbe_v1_01.fields.logout_request_message = ProtoField.new("Logout Request Message", "iex.iexoptions.session.sbe.v1.01.logoutrequestmessage", ftypes.BYTES, nil, nil, nil, "LogoutRequestMessage")

-- Iex IexOptions Session 1.01 Schema Messages
omi_iex_iexoptions_session_sbe_v1_01.fields.client_session_message = ProtoField.new("Client Session Message", "iex.iexoptions.session.sbe.v1.01.clientsessionmessage", ftypes.STRING, nil, nil, nil, "Message of sbe schema iex.options.boe.session (schema id 20000)")
omi_iex_iexoptions_session_sbe_v1_01.fields.server_session_message = ProtoField.new("Server Session Message", "iex.iexoptions.session.sbe.v1.01.serversessionmessage", ftypes.STRING, nil, nil, nil, "Message of sbe schema iex.options.boe.session (schema id 20000)")

-- Iex IexOptions Session 1.01 Application Messages
omi_iex_iexoptions_session_sbe_v1_01.fields.gateway_heartbeat_message = ProtoField.new("Gateway Heartbeat Message", "iex.iexoptions.session.sbe.v1.01.gatewayheartbeatmessage", ftypes.STRING, nil, nil, nil, "GatewayHeartbeatMessage")
omi_iex_iexoptions_session_sbe_v1_01.fields.login_request_message = ProtoField.new("Login Request Message", "iex.iexoptions.session.sbe.v1.01.loginrequestmessage", ftypes.STRING, nil, nil, nil, "LoginRequestMessage")
omi_iex_iexoptions_session_sbe_v1_01.fields.login_response_message = ProtoField.new("Login Response Message", "iex.iexoptions.session.sbe.v1.01.loginresponsemessage", ftypes.STRING, nil, nil, nil, "LoginResponseMessage")
omi_iex_iexoptions_session_sbe_v1_01.fields.sequenced_message_header_message = ProtoField.new("Sequenced Message Header Message", "iex.iexoptions.session.sbe.v1.01.sequencedmessageheadermessage", ftypes.STRING, nil, nil, nil, "SequencedMessageHeaderMessage")
omi_iex_iexoptions_session_sbe_v1_01.fields.subsession_join_message = ProtoField.new("Subsession Join Message", "iex.iexoptions.session.sbe.v1.01.subsessionjoinmessage", ftypes.STRING, nil, nil, nil, "SubsessionJoinMessage")
omi_iex_iexoptions_session_sbe_v1_01.fields.subsession_join_response_message = ProtoField.new("Subsession Join Response Message", "iex.iexoptions.session.sbe.v1.01.subsessionjoinresponsemessage", ftypes.STRING, nil, nil, nil, "SubsessionJoinResponseMessage")
omi_iex_iexoptions_session_sbe_v1_01.fields.subsession_leave_message = ProtoField.new("Subsession Leave Message", "iex.iexoptions.session.sbe.v1.01.subsessionleavemessage", ftypes.STRING, nil, nil, nil, "SubsessionLeaveMessage")
omi_iex_iexoptions_session_sbe_v1_01.fields.subsession_leave_response_message = ProtoField.new("Subsession Leave Response Message", "iex.iexoptions.session.sbe.v1.01.subsessionleaveresponsemessage", ftypes.STRING, nil, nil, nil, "SubsessionLeaveResponseMessage")
omi_iex_iexoptions_session_sbe_v1_01.fields.terminate_message = ProtoField.new("Terminate Message", "iex.iexoptions.session.sbe.v1.01.terminatemessage", ftypes.STRING, nil, nil, nil, "TerminateMessage")

-- Iex IexOptions Session Sbe 1.01 Generated Fields
omi_iex_iexoptions_session_sbe_v1_01.fields.sub_sessions_group_index = ProtoField.new("Sub Sessions Group Index", "iex.iexoptions.session.sbe.v1.01.subsessionsgroupindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_iex_iexoptions_session_sbe_v1_01.experts.undecoded = ProtoExpert.new("iex.iexoptions.session.sbe.v1.01.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_iex_iexoptions_session_sbe_v1_01.experts.trailing_bytes = ProtoExpert.new("iex.iexoptions.session.sbe.v1.01.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_iex_iexoptions_session_sbe_v1_01.experts.packet_length_too_small = ProtoExpert.new("iex.iexoptions.session.sbe.v1.01.packetlengthtoosmall", "Packet Length too small to cover itself", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Iex IexOptions Session Sbe 1.01 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
iex_iexoptions_session_sbe_v1_01.timestamp_format = 3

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

-- Iex IexOptions Session Sbe 1.01 Element Dissection Options
show.structs = true
show.schema_messages = true
show.application_messages = true
show.headers = true
show.repeating_groups = true
show.indexes = true

-- Register Iex IexOptions Session Sbe 1.01 Show Options
omi_iex_iexoptions_session_sbe_v1_01.prefs.acceptor_port = Pref.uint("Acceptor Port", 0, "Port the acceptor listens on; 0 resolves each frame's role from its conversation")
omi_iex_iexoptions_session_sbe_v1_01.prefs.assume_role = Pref.enum("Assume Role", 0, "Connection role assumed for every frame, for captures that start mid conversation", role_enum, false)
omi_iex_iexoptions_session_sbe_v1_01.prefs.swap_sides = Pref.bool("Swap Sides", false, "The first frame seen of each conversation was the acceptor's, not the initiator's; for captures that start mid conversation")
omi_iex_iexoptions_session_sbe_v1_01.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_iex_iexoptions_session_sbe_v1_01.prefs.show_schema_messages = Pref.bool("Show Schema Messages", show.schema_messages, "Parse and add Schema Messages to protocol tree")
omi_iex_iexoptions_session_sbe_v1_01.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_iex_iexoptions_session_sbe_v1_01.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_iex_iexoptions_session_sbe_v1_01.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_iex_iexoptions_session_sbe_v1_01.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_iex_iexoptions_session_sbe_v1_01.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_iex_iexoptions_session_sbe_v1_01.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_iex_iexoptions_session_sbe_v1_01.prefs.show_application_messages then
    show.application_messages = omi_iex_iexoptions_session_sbe_v1_01.prefs.show_application_messages
  end
  if show.headers ~= omi_iex_iexoptions_session_sbe_v1_01.prefs.show_headers then
    show.headers = omi_iex_iexoptions_session_sbe_v1_01.prefs.show_headers
  end
  if show.repeating_groups ~= omi_iex_iexoptions_session_sbe_v1_01.prefs.show_repeating_groups then
    show.repeating_groups = omi_iex_iexoptions_session_sbe_v1_01.prefs.show_repeating_groups
  end
  if show.schema_messages ~= omi_iex_iexoptions_session_sbe_v1_01.prefs.show_schema_messages then
    show.schema_messages = omi_iex_iexoptions_session_sbe_v1_01.prefs.show_schema_messages
  end
  if show.structs ~= omi_iex_iexoptions_session_sbe_v1_01.prefs.show_structs then
    show.structs = omi_iex_iexoptions_session_sbe_v1_01.prefs.show_structs
  end
  if show.indexes ~= omi_iex_iexoptions_session_sbe_v1_01.prefs.show_indexes then
    show.indexes = omi_iex_iexoptions_session_sbe_v1_01.prefs.show_indexes
  end
  if iex_iexoptions_session_sbe_v1_01.timestamp_format ~= omi_iex_iexoptions_session_sbe_v1_01.prefs.timestamp_format then
    iex_iexoptions_session_sbe_v1_01.timestamp_format = omi_iex_iexoptions_session_sbe_v1_01.prefs.timestamp_format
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
-- Iex IexOptions Session Sbe 1.01 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Block Length: Length of the message root before repeating groups or variable-length fields

iex_iexoptions_session_sbe_v1_01.block_length = {}

-- Size: Block Length
iex_iexoptions_session_sbe_v1_01.block_length.size = 2

-- Parse: Block Length
iex_iexoptions_session_sbe_v1_01.block_length.parse = TvbRange.le_uint

-- Display: Block Length
iex_iexoptions_session_sbe_v1_01.block_length.display = function(value)
  return "Block Length: "..value
end

-- Dissect: Block Length
iex_iexoptions_session_sbe_v1_01.block_length.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_session_sbe_v1_01.block_length.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_session_sbe_v1_01.block_length.parse(range)
  local display = iex_iexoptions_session_sbe_v1_01.block_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_session_sbe_v1_01.fields.block_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Length Short: blockLength

iex_iexoptions_session_sbe_v1_01.block_length_short = {}

-- Size: Block Length Short
iex_iexoptions_session_sbe_v1_01.block_length_short.size = 1

-- Parse: Block Length Short
iex_iexoptions_session_sbe_v1_01.block_length_short.parse = TvbRange.uint

-- Display: Block Length Short
iex_iexoptions_session_sbe_v1_01.block_length_short.display = function(value)
  return "Block Length Short: "..value
end

-- Dissect: Block Length Short
iex_iexoptions_session_sbe_v1_01.block_length_short.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_session_sbe_v1_01.block_length_short.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_session_sbe_v1_01.block_length_short.parse(range)
  local display = iex_iexoptions_session_sbe_v1_01.block_length_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_session_sbe_v1_01.fields.block_length_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- End Sequence

iex_iexoptions_session_sbe_v1_01.end_sequence = {}

-- Size: End Sequence
iex_iexoptions_session_sbe_v1_01.end_sequence.size = 4

-- Parse: End Sequence
iex_iexoptions_session_sbe_v1_01.end_sequence.parse = TvbRange.le_uint

-- Display: End Sequence
iex_iexoptions_session_sbe_v1_01.end_sequence.display = function(value)
  return "End Sequence: "..value
end

-- Dissect: End Sequence
iex_iexoptions_session_sbe_v1_01.end_sequence.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_session_sbe_v1_01.end_sequence.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_session_sbe_v1_01.end_sequence.parse(range)
  local display = iex_iexoptions_session_sbe_v1_01.end_sequence.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_session_sbe_v1_01.fields.end_sequence, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Joined

iex_iexoptions_session_sbe_v1_01.joined = {}

-- Size: Joined
iex_iexoptions_session_sbe_v1_01.joined.size = 1

-- Parse: Joined
iex_iexoptions_session_sbe_v1_01.joined.parse = TvbRange.uint

-- Display: Joined
iex_iexoptions_session_sbe_v1_01.joined.labels = {
  [0] = "Joined: False (0)",
  [1] = "Joined: True (1)",
}

iex_iexoptions_session_sbe_v1_01.joined.display = function(value)
  return iex_iexoptions_session_sbe_v1_01.joined.labels[value] or "Joined: Unknown("..value..")"
end

-- Dissect: Joined
iex_iexoptions_session_sbe_v1_01.joined.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_session_sbe_v1_01.joined.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_session_sbe_v1_01.joined.parse(range)
  local display = iex_iexoptions_session_sbe_v1_01.joined.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_session_sbe_v1_01.fields.joined, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Keep Alive

iex_iexoptions_session_sbe_v1_01.keep_alive = {}

-- Size: Keep Alive
iex_iexoptions_session_sbe_v1_01.keep_alive.size = 1

-- Parse: Keep Alive
iex_iexoptions_session_sbe_v1_01.keep_alive.parse = TvbRange.uint

-- Display: Keep Alive
iex_iexoptions_session_sbe_v1_01.keep_alive.labels = {
  [0] = "Keep Alive: False (0)",
  [1] = "Keep Alive: True (1)",
}

iex_iexoptions_session_sbe_v1_01.keep_alive.display = function(value)
  return iex_iexoptions_session_sbe_v1_01.keep_alive.labels[value] or "Keep Alive: Unknown("..value..")"
end

-- Dissect: Keep Alive
iex_iexoptions_session_sbe_v1_01.keep_alive.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_session_sbe_v1_01.keep_alive.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_session_sbe_v1_01.keep_alive.parse(range)
  local display = iex_iexoptions_session_sbe_v1_01.keep_alive.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_session_sbe_v1_01.fields.keep_alive, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Logon Id

iex_iexoptions_session_sbe_v1_01.logon_id = {}

-- Size: Logon Id
iex_iexoptions_session_sbe_v1_01.logon_id.size = 16

-- Display: Logon Id
iex_iexoptions_session_sbe_v1_01.logon_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Logon Id: No Value"
  end

  return "Logon Id: "..value
end

-- Dissect: Logon Id
iex_iexoptions_session_sbe_v1_01.logon_id.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_session_sbe_v1_01.logon_id.size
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

  local display = iex_iexoptions_session_sbe_v1_01.logon_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_session_sbe_v1_01.fields.logon_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Next Seq No

iex_iexoptions_session_sbe_v1_01.next_seq_no = {}

-- Size: Next Seq No
iex_iexoptions_session_sbe_v1_01.next_seq_no.size = 4

-- Parse: Next Seq No
iex_iexoptions_session_sbe_v1_01.next_seq_no.parse = TvbRange.le_uint

-- Display: Next Seq No
iex_iexoptions_session_sbe_v1_01.next_seq_no.display = function(value)
  return "Next Seq No: "..value
end

-- Dissect: Next Seq No
iex_iexoptions_session_sbe_v1_01.next_seq_no.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_session_sbe_v1_01.next_seq_no.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_session_sbe_v1_01.next_seq_no.parse(range)
  local display = iex_iexoptions_session_sbe_v1_01.next_seq_no.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_session_sbe_v1_01.fields.next_seq_no, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Num In Group

iex_iexoptions_session_sbe_v1_01.num_in_group = {}

-- Size: Num In Group
iex_iexoptions_session_sbe_v1_01.num_in_group.size = 1

-- Parse: Num In Group
iex_iexoptions_session_sbe_v1_01.num_in_group.parse = TvbRange.uint

-- Display: Num In Group
iex_iexoptions_session_sbe_v1_01.num_in_group.display = function(value)
  return "Num In Group: "..value
end

-- Dissect: Num In Group
iex_iexoptions_session_sbe_v1_01.num_in_group.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_session_sbe_v1_01.num_in_group.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_session_sbe_v1_01.num_in_group.parse(range)
  local display = iex_iexoptions_session_sbe_v1_01.num_in_group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_session_sbe_v1_01.fields.num_in_group, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Packet Length: Number of bytes after this field until the next packet

iex_iexoptions_session_sbe_v1_01.packet_length = {}

-- Size: Packet Length
iex_iexoptions_session_sbe_v1_01.packet_length.size = 2

-- Parse: Packet Length
iex_iexoptions_session_sbe_v1_01.packet_length.parse = TvbRange.le_uint

-- Display: Packet Length
iex_iexoptions_session_sbe_v1_01.packet_length.display = function(value)
  return "Packet Length: "..value
end

-- Dissect: Packet Length
iex_iexoptions_session_sbe_v1_01.packet_length.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_session_sbe_v1_01.packet_length.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_session_sbe_v1_01.packet_length.parse(range)
  local display = iex_iexoptions_session_sbe_v1_01.packet_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_session_sbe_v1_01.fields.packet_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reason

iex_iexoptions_session_sbe_v1_01.reason = {}

-- Size: Reason
iex_iexoptions_session_sbe_v1_01.reason.size = 1

-- Parse: Reason
iex_iexoptions_session_sbe_v1_01.reason.parse = TvbRange.uint

-- Display: Reason
iex_iexoptions_session_sbe_v1_01.reason.labels = {
  [0] = "Reason: Success (0)",
  [1] = "Reason: Session Level Reject (1)",
  [2] = "Reason: Logout Requested (2)",
  [3] = "Reason: Unknown (3)",
  [4] = "Reason: Invalid Logon Id (4)",
  [5] = "Reason: Invalid Token (5)",
  [6] = "Reason: Already Logged In (6)",
  [7] = "Reason: Login Timeout (7)",
  [8] = "Reason: Invalid Packet Length (8)",
  [9] = "Reason: Invalid Message (9)",
  [10] = "Reason: Join Revoked (10)",
  [11] = "Reason: Heartbeat Timeout (11)",
  [12] = "Reason: Message Out Of Sequence (12)",
  [13] = "Reason: Invalid Subsession Id (13)",
  [14] = "Reason: Subsession Not Joined (14)",
  [15] = "Reason: Denial Of Service (15)",
  [16] = "Reason: Invalid Argument (16)",
  [17] = "Reason: Already Joined (17)",
}

iex_iexoptions_session_sbe_v1_01.reason.display = function(value)
  return iex_iexoptions_session_sbe_v1_01.reason.labels[value] or "Reason: Unknown("..value..")"
end

-- Dissect: Reason
iex_iexoptions_session_sbe_v1_01.reason.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_session_sbe_v1_01.reason.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_session_sbe_v1_01.reason.parse(range)
  local display = iex_iexoptions_session_sbe_v1_01.reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_session_sbe_v1_01.fields.reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Schema Id: Identifier of the schema publishing the message (10000 market data, 20000 session,
-- 20001 order entry business)

iex_iexoptions_session_sbe_v1_01.schema_id = {}

-- Size: Schema Id
iex_iexoptions_session_sbe_v1_01.schema_id.size = 2

-- Parse: Schema Id
iex_iexoptions_session_sbe_v1_01.schema_id.parse = TvbRange.le_uint

-- Display: Schema Id
iex_iexoptions_session_sbe_v1_01.schema_id.labels = {
  [20000] = "Schema Id: Session (20000)",
}

iex_iexoptions_session_sbe_v1_01.schema_id.display = function(value)
  return iex_iexoptions_session_sbe_v1_01.schema_id.labels[value] or "Schema Id: Unknown("..value..")"
end

-- Dissect: Schema Id
iex_iexoptions_session_sbe_v1_01.schema_id.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_session_sbe_v1_01.schema_id.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_session_sbe_v1_01.schema_id.parse(range)
  local display = iex_iexoptions_session_sbe_v1_01.schema_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_session_sbe_v1_01.fields.schema_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence

iex_iexoptions_session_sbe_v1_01.sequence = {}

-- Size: Sequence
iex_iexoptions_session_sbe_v1_01.sequence.size = 4

-- Parse: Sequence
iex_iexoptions_session_sbe_v1_01.sequence.parse = TvbRange.le_uint

-- Display: Sequence
iex_iexoptions_session_sbe_v1_01.sequence.display = function(value)
  return "Sequence: "..value
end

-- Dissect: Sequence
iex_iexoptions_session_sbe_v1_01.sequence.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_session_sbe_v1_01.sequence.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_session_sbe_v1_01.sequence.parse(range)
  local display = iex_iexoptions_session_sbe_v1_01.sequence.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_session_sbe_v1_01.fields.sequence, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Start Sequence

iex_iexoptions_session_sbe_v1_01.start_sequence = {}

-- Size: Start Sequence
iex_iexoptions_session_sbe_v1_01.start_sequence.size = 4

-- Parse: Start Sequence
iex_iexoptions_session_sbe_v1_01.start_sequence.parse = TvbRange.le_uint

-- Display: Start Sequence
iex_iexoptions_session_sbe_v1_01.start_sequence.display = function(value)
  return "Start Sequence: "..value
end

-- Dissect: Start Sequence
iex_iexoptions_session_sbe_v1_01.start_sequence.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_session_sbe_v1_01.start_sequence.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_session_sbe_v1_01.start_sequence.parse(range)
  local display = iex_iexoptions_session_sbe_v1_01.start_sequence.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_session_sbe_v1_01.fields.start_sequence, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Status

iex_iexoptions_session_sbe_v1_01.status = {}

-- Size: Status
iex_iexoptions_session_sbe_v1_01.status.size = 1

-- Parse: Status
iex_iexoptions_session_sbe_v1_01.status.parse = TvbRange.uint

-- Display: Status
iex_iexoptions_session_sbe_v1_01.status.labels = {
  [0] = "Status: Success (0)",
  [1] = "Status: Session Level Reject (1)",
  [2] = "Status: Logout Requested (2)",
  [3] = "Status: Unknown (3)",
  [4] = "Status: Invalid Logon Id (4)",
  [5] = "Status: Invalid Token (5)",
  [6] = "Status: Already Logged In (6)",
  [7] = "Status: Login Timeout (7)",
  [8] = "Status: Invalid Packet Length (8)",
  [9] = "Status: Invalid Message (9)",
  [10] = "Status: Join Revoked (10)",
  [11] = "Status: Heartbeat Timeout (11)",
  [12] = "Status: Message Out Of Sequence (12)",
  [13] = "Status: Invalid Subsession Id (13)",
  [14] = "Status: Subsession Not Joined (14)",
  [15] = "Status: Denial Of Service (15)",
  [16] = "Status: Invalid Argument (16)",
  [17] = "Status: Already Joined (17)",
}

iex_iexoptions_session_sbe_v1_01.status.display = function(value)
  return iex_iexoptions_session_sbe_v1_01.status.labels[value] or "Status: Unknown("..value..")"
end

-- Dissect: Status
iex_iexoptions_session_sbe_v1_01.status.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_session_sbe_v1_01.status.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_session_sbe_v1_01.status.parse(range)
  local display = iex_iexoptions_session_sbe_v1_01.status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_session_sbe_v1_01.fields.status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Subsession Id

iex_iexoptions_session_sbe_v1_01.subsession_id = {}

-- Size: Subsession Id
iex_iexoptions_session_sbe_v1_01.subsession_id.size = 8

-- Parse: Subsession Id
iex_iexoptions_session_sbe_v1_01.subsession_id.parse = TvbRange.le_uint64

-- Display: Subsession Id
iex_iexoptions_session_sbe_v1_01.subsession_id.display = function(value)
  return "Subsession Id: "..value
end

-- Dissect: Subsession Id
iex_iexoptions_session_sbe_v1_01.subsession_id.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_session_sbe_v1_01.subsession_id.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_session_sbe_v1_01.subsession_id.parse(range)
  local display = iex_iexoptions_session_sbe_v1_01.subsession_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_session_sbe_v1_01.fields.subsession_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Subsession Type

iex_iexoptions_session_sbe_v1_01.subsession_type = {}

-- Size: Subsession Type
iex_iexoptions_session_sbe_v1_01.subsession_type.size = 1

-- Parse: Subsession Type
iex_iexoptions_session_sbe_v1_01.subsession_type.parse = TvbRange.int

-- Display: Subsession Type
iex_iexoptions_session_sbe_v1_01.subsession_type.labels = {
  [0] = "Subsession Type: Client To Gateway (0)",
  [1] = "Subsession Type: Gateway To Client (1)",
  [2] = "Subsession Type: Reference Data (2)",
}

iex_iexoptions_session_sbe_v1_01.subsession_type.display = function(value)
  return iex_iexoptions_session_sbe_v1_01.subsession_type.labels[value] or "Subsession Type: Unknown("..value..")"
end

-- Dissect: Subsession Type
iex_iexoptions_session_sbe_v1_01.subsession_type.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_session_sbe_v1_01.subsession_type.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_session_sbe_v1_01.subsession_type.parse(range)
  local display = iex_iexoptions_session_sbe_v1_01.subsession_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_session_sbe_v1_01.fields.subsession_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Template Id: Template ID used to encode the message

iex_iexoptions_session_sbe_v1_01.template_id = {}

-- Size: Template Id
iex_iexoptions_session_sbe_v1_01.template_id.size = 2

-- Parse: Template Id
iex_iexoptions_session_sbe_v1_01.template_id.parse = TvbRange.le_uint

-- Display: Template Id
iex_iexoptions_session_sbe_v1_01.template_id.labels = {
  [1] = "Template Id: Login Request Message (1)",
  [2] = "Template Id: Login Response Message (2)",
  [3] = "Template Id: Gateway Heartbeat Message (3)",
  [4] = "Template Id: Client Heartbeat Message (4)",
  [5] = "Template Id: Logout Request Message (5)",
  [6] = "Template Id: Terminate Message (6)",
  [7] = "Template Id: Sequenced Message Header Message (7)",
  [8] = "Template Id: Subsession Join Message (8)",
  [9] = "Template Id: Subsession Join Response Message (9)",
  [10] = "Template Id: Subsession Leave Message (10)",
  [11] = "Template Id: Subsession Leave Response Message (11)",
}

iex_iexoptions_session_sbe_v1_01.template_id.display = function(value)
  return iex_iexoptions_session_sbe_v1_01.template_id.labels[value] or "Template Id: Unknown("..value..")"
end

-- Dissect: Template Id
iex_iexoptions_session_sbe_v1_01.template_id.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_session_sbe_v1_01.template_id.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_session_sbe_v1_01.template_id.parse(range)
  local display = iex_iexoptions_session_sbe_v1_01.template_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_session_sbe_v1_01.fields.template_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp

iex_iexoptions_session_sbe_v1_01.timestamp = {}

-- Size: Timestamp
iex_iexoptions_session_sbe_v1_01.timestamp.size = 8

-- Parse: Timestamp
iex_iexoptions_session_sbe_v1_01.timestamp.parse = TvbRange.le_uint64

-- Dissect: Timestamp
iex_iexoptions_session_sbe_v1_01.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_session_sbe_v1_01.timestamp.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_session_sbe_v1_01.timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_iex_iexoptions_session_sbe_v1_01.fields.timestamp
  if iex_iexoptions_session_sbe_v1_01.timestamp_format == 3 then field = omi_iex_iexoptions_session_sbe_v1_01.fields.timestamp_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Token

iex_iexoptions_session_sbe_v1_01.token = {}

-- Size: Token
iex_iexoptions_session_sbe_v1_01.token.size = 32

-- Display: Token
iex_iexoptions_session_sbe_v1_01.token.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Token: No Value"
  end

  return "Token: "..value
end

-- Dissect: Token
iex_iexoptions_session_sbe_v1_01.token.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_session_sbe_v1_01.token.size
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

  local display = iex_iexoptions_session_sbe_v1_01.token.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_session_sbe_v1_01.fields.token, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Version: Schema version

iex_iexoptions_session_sbe_v1_01.version = {}

-- Size: Version
iex_iexoptions_session_sbe_v1_01.version.size = 2

-- Parse: Version
iex_iexoptions_session_sbe_v1_01.version.parse = TvbRange.le_uint

-- Display: Version
iex_iexoptions_session_sbe_v1_01.version.display = function(value)
  if value == 0 then
    return "Version: 0"
  end

  return "Version: Unknown("..value..")"
end

-- Dissect: Version
iex_iexoptions_session_sbe_v1_01.version.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_session_sbe_v1_01.version.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_session_sbe_v1_01.version.parse(range)
  local display = iex_iexoptions_session_sbe_v1_01.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_session_sbe_v1_01.fields.version, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Iex IexOptions Session Sbe 1.01
-----------------------------------------------------------------------

-- ***********************************************************************
-- Subsession Leave Response Message

iex_iexoptions_session_sbe_v1_01.subsession_leave_response_message = {}

-- Size: Subsession Leave Response Message
iex_iexoptions_session_sbe_v1_01.subsession_leave_response_message.size =
  iex_iexoptions_session_sbe_v1_01.subsession_id.size + 
  iex_iexoptions_session_sbe_v1_01.reason.size

-- Display: Subsession Leave Response Message
iex_iexoptions_session_sbe_v1_01.subsession_leave_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Subsession Leave Response Message
iex_iexoptions_session_sbe_v1_01.subsession_leave_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Subsession Id: SubsessionId
  index, subsession_id = iex_iexoptions_session_sbe_v1_01.subsession_id.dissect(buffer, index, packet, parent)

  -- Reason: Status
  index, reason = iex_iexoptions_session_sbe_v1_01.reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Subsession Leave Response Message
iex_iexoptions_session_sbe_v1_01.subsession_leave_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_session_sbe_v1_01.fields.subsession_leave_response_message, buffer(offset, 0))
    local index = iex_iexoptions_session_sbe_v1_01.subsession_leave_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_session_sbe_v1_01.subsession_leave_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_session_sbe_v1_01.subsession_leave_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Subsession Join Response Message

iex_iexoptions_session_sbe_v1_01.subsession_join_response_message = {}

-- Size: Subsession Join Response Message
iex_iexoptions_session_sbe_v1_01.subsession_join_response_message.size =
  iex_iexoptions_session_sbe_v1_01.subsession_id.size + 
  iex_iexoptions_session_sbe_v1_01.status.size

-- Display: Subsession Join Response Message
iex_iexoptions_session_sbe_v1_01.subsession_join_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Subsession Join Response Message
iex_iexoptions_session_sbe_v1_01.subsession_join_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Subsession Id: SubsessionId
  index, subsession_id = iex_iexoptions_session_sbe_v1_01.subsession_id.dissect(buffer, index, packet, parent)

  -- Status: Status
  index, status = iex_iexoptions_session_sbe_v1_01.status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Subsession Join Response Message
iex_iexoptions_session_sbe_v1_01.subsession_join_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_session_sbe_v1_01.fields.subsession_join_response_message, buffer(offset, 0))
    local index = iex_iexoptions_session_sbe_v1_01.subsession_join_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_session_sbe_v1_01.subsession_join_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_session_sbe_v1_01.subsession_join_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sequenced Message Header Message

iex_iexoptions_session_sbe_v1_01.sequenced_message_header_message = {}

-- Size: Sequenced Message Header Message
iex_iexoptions_session_sbe_v1_01.sequenced_message_header_message.size =
  iex_iexoptions_session_sbe_v1_01.subsession_id.size + 
  iex_iexoptions_session_sbe_v1_01.sequence.size + 
  iex_iexoptions_session_sbe_v1_01.timestamp.size

-- Display: Sequenced Message Header Message
iex_iexoptions_session_sbe_v1_01.sequenced_message_header_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Message Header Message
iex_iexoptions_session_sbe_v1_01.sequenced_message_header_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Subsession Id: SubsessionId
  index, subsession_id = iex_iexoptions_session_sbe_v1_01.subsession_id.dissect(buffer, index, packet, parent)

  -- Sequence: SequenceNumber
  index, sequence = iex_iexoptions_session_sbe_v1_01.sequence.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = iex_iexoptions_session_sbe_v1_01.timestamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sequenced Message Header Message
iex_iexoptions_session_sbe_v1_01.sequenced_message_header_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_session_sbe_v1_01.fields.sequenced_message_header_message, buffer(offset, 0))
    local index = iex_iexoptions_session_sbe_v1_01.sequenced_message_header_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_session_sbe_v1_01.sequenced_message_header_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_session_sbe_v1_01.sequenced_message_header_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Terminate Message

iex_iexoptions_session_sbe_v1_01.terminate_message = {}

-- Size: Terminate Message
iex_iexoptions_session_sbe_v1_01.terminate_message.size =
  iex_iexoptions_session_sbe_v1_01.reason.size

-- Display: Terminate Message
iex_iexoptions_session_sbe_v1_01.terminate_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Terminate Message
iex_iexoptions_session_sbe_v1_01.terminate_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reason: Status
  index, reason = iex_iexoptions_session_sbe_v1_01.reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Terminate Message
iex_iexoptions_session_sbe_v1_01.terminate_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_session_sbe_v1_01.fields.terminate_message, buffer(offset, 0))
    local index = iex_iexoptions_session_sbe_v1_01.terminate_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_session_sbe_v1_01.terminate_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_session_sbe_v1_01.terminate_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sub Sessions Group: SubSessions

iex_iexoptions_session_sbe_v1_01.sub_sessions_group = {}

-- Size: Sub Sessions Group
iex_iexoptions_session_sbe_v1_01.sub_sessions_group.size =
  iex_iexoptions_session_sbe_v1_01.subsession_type.size + 
  iex_iexoptions_session_sbe_v1_01.subsession_id.size + 
  iex_iexoptions_session_sbe_v1_01.joined.size + 
  iex_iexoptions_session_sbe_v1_01.next_seq_no.size

-- Display: Sub Sessions Group
iex_iexoptions_session_sbe_v1_01.sub_sessions_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sub Sessions Group
iex_iexoptions_session_sbe_v1_01.sub_sessions_group.fields = function(buffer, offset, packet, parent, sub_sessions_group_index)
  local index = offset

  -- Implicit Sub Sessions Group Index
  if sub_sessions_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_iex_iexoptions_session_sbe_v1_01.fields.sub_sessions_group_index, sub_sessions_group_index)
    tree.set_generated(iteration)
  end

  -- Subsession Type: Subsession
  index, subsession_type = iex_iexoptions_session_sbe_v1_01.subsession_type.dissect(buffer, index, packet, parent)

  -- Subsession Id: SubsessionId
  index, subsession_id = iex_iexoptions_session_sbe_v1_01.subsession_id.dissect(buffer, index, packet, parent)

  -- Joined: Boolean
  index, joined = iex_iexoptions_session_sbe_v1_01.joined.dissect(buffer, index, packet, parent)

  -- Next Seq No: SequenceNumber
  index, next_seq_no = iex_iexoptions_session_sbe_v1_01.next_seq_no.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sub Sessions Group
iex_iexoptions_session_sbe_v1_01.sub_sessions_group.dissect = function(buffer, offset, packet, parent, sub_sessions_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_session_sbe_v1_01.fields.sub_sessions_group, buffer(offset, 0))
    local index = iex_iexoptions_session_sbe_v1_01.sub_sessions_group.fields(buffer, offset, packet, parent, sub_sessions_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_session_sbe_v1_01.sub_sessions_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_session_sbe_v1_01.sub_sessions_group.fields(buffer, offset, packet, parent, sub_sessions_group_index)
  end
end

-- ***********************************************************************
-- Session Info Group Encoding

iex_iexoptions_session_sbe_v1_01.session_info_group_encoding = {}

-- Size: Session Info Group Encoding
iex_iexoptions_session_sbe_v1_01.session_info_group_encoding.size =
  iex_iexoptions_session_sbe_v1_01.block_length_short.size + 
  iex_iexoptions_session_sbe_v1_01.num_in_group.size

-- Display: Session Info Group Encoding
iex_iexoptions_session_sbe_v1_01.session_info_group_encoding.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Session Info Group Encoding
iex_iexoptions_session_sbe_v1_01.session_info_group_encoding.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Block Length Short: uint8
  index, block_length_short = iex_iexoptions_session_sbe_v1_01.block_length_short.dissect(buffer, index, packet, parent)

  -- Num In Group: uint8
  index, num_in_group = iex_iexoptions_session_sbe_v1_01.num_in_group.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Session Info Group Encoding
iex_iexoptions_session_sbe_v1_01.session_info_group_encoding.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_session_sbe_v1_01.fields.session_info_group_encoding, buffer(offset, 0))
    local index = iex_iexoptions_session_sbe_v1_01.session_info_group_encoding.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_session_sbe_v1_01.session_info_group_encoding.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_session_sbe_v1_01.session_info_group_encoding.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sub Sessions Groups: SubSessions Block

iex_iexoptions_session_sbe_v1_01.sub_sessions_groups = {}

-- Calculate size of: Sub Sessions Groups
iex_iexoptions_session_sbe_v1_01.sub_sessions_groups.size = function(buffer, offset)
  local index = 0

  index = index + iex_iexoptions_session_sbe_v1_01.session_info_group_encoding.size

  -- Calculate field size from count
  local sub_sessions_group_count = buffer(offset + index - 1, 1):uint()
  index = index + sub_sessions_group_count * 14

  return index
end

-- Display: Sub Sessions Groups
iex_iexoptions_session_sbe_v1_01.sub_sessions_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sub Sessions Groups
iex_iexoptions_session_sbe_v1_01.sub_sessions_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Info Group Encoding: Struct of 2 fields
  index, session_info_group_encoding = iex_iexoptions_session_sbe_v1_01.session_info_group_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Sub Sessions Group
  for sub_sessions_group_index = 1, num_in_group do
    index, sub_sessions_group = iex_iexoptions_session_sbe_v1_01.sub_sessions_group.dissect(buffer, index, packet, parent, sub_sessions_group_index)
  end

  return index
end

-- Dissect: Sub Sessions Groups
iex_iexoptions_session_sbe_v1_01.sub_sessions_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_session_sbe_v1_01.fields.sub_sessions_groups, buffer(offset, 0))
    local index = iex_iexoptions_session_sbe_v1_01.sub_sessions_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_session_sbe_v1_01.sub_sessions_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_session_sbe_v1_01.sub_sessions_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Gateway Heartbeat Message

iex_iexoptions_session_sbe_v1_01.gateway_heartbeat_message = {}

-- Calculate size of: Gateway Heartbeat Message
iex_iexoptions_session_sbe_v1_01.gateway_heartbeat_message.size = function(buffer, offset)
  local index = 0

  index = index + iex_iexoptions_session_sbe_v1_01.keep_alive.size

  index = index + iex_iexoptions_session_sbe_v1_01.sub_sessions_groups.size(buffer, offset + index)

  return index
end

-- Display: Gateway Heartbeat Message
iex_iexoptions_session_sbe_v1_01.gateway_heartbeat_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Gateway Heartbeat Message
iex_iexoptions_session_sbe_v1_01.gateway_heartbeat_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Keep Alive: Boolean
  index, keep_alive = iex_iexoptions_session_sbe_v1_01.keep_alive.dissect(buffer, index, packet, parent)

  -- Sub Sessions Groups: Struct of 2 fields
  index, sub_sessions_groups = iex_iexoptions_session_sbe_v1_01.sub_sessions_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Gateway Heartbeat Message
iex_iexoptions_session_sbe_v1_01.gateway_heartbeat_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_session_sbe_v1_01.fields.gateway_heartbeat_message, buffer(offset, 0))
    local index = iex_iexoptions_session_sbe_v1_01.gateway_heartbeat_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_session_sbe_v1_01.gateway_heartbeat_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_session_sbe_v1_01.gateway_heartbeat_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Response Message

iex_iexoptions_session_sbe_v1_01.login_response_message = {}

-- Size: Login Response Message
iex_iexoptions_session_sbe_v1_01.login_response_message.size =
  iex_iexoptions_session_sbe_v1_01.logon_id.size + 
  iex_iexoptions_session_sbe_v1_01.status.size

-- Display: Login Response Message
iex_iexoptions_session_sbe_v1_01.login_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Response Message
iex_iexoptions_session_sbe_v1_01.login_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Logon Id: LogonId
  index, logon_id = iex_iexoptions_session_sbe_v1_01.logon_id.dissect(buffer, index, packet, parent)

  -- Status: Status
  index, status = iex_iexoptions_session_sbe_v1_01.status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Response Message
iex_iexoptions_session_sbe_v1_01.login_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_session_sbe_v1_01.fields.login_response_message, buffer(offset, 0))
    local index = iex_iexoptions_session_sbe_v1_01.login_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_session_sbe_v1_01.login_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_session_sbe_v1_01.login_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Session Payload: Branch

iex_iexoptions_session_sbe_v1_01.server_session_payload = {}

-- Dispatch: Server Session Payload
iex_iexoptions_session_sbe_v1_01.server_session_payload.dispatch = {
  [2] = iex_iexoptions_session_sbe_v1_01.login_response_message.dissect,
  [3] = iex_iexoptions_session_sbe_v1_01.gateway_heartbeat_message.dissect,
  [6] = iex_iexoptions_session_sbe_v1_01.terminate_message.dissect,
  [7] = iex_iexoptions_session_sbe_v1_01.sequenced_message_header_message.dissect,
  [9] = iex_iexoptions_session_sbe_v1_01.subsession_join_response_message.dissect,
  [11] = iex_iexoptions_session_sbe_v1_01.subsession_leave_response_message.dissect,
}

-- Dissect: Server Session Payload
iex_iexoptions_session_sbe_v1_01.server_session_payload.dissect = function(buffer, offset, packet, parent, template_id)
  local dissect = iex_iexoptions_session_sbe_v1_01.server_session_payload.dispatch[template_id]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Server Session Message: Message of sbe schema iex.options.boe.session (schema id 20000)

iex_iexoptions_session_sbe_v1_01.server_session_message = {}

-- Calculate size of: Server Session Message
iex_iexoptions_session_sbe_v1_01.server_session_message.size = function(buffer, offset)
  local index = 0

  -- Calculate runtime size of Server Session Payload field
  local server_session_payload_offset = offset + index
  local server_session_payload_type = buffer(server_session_payload_offset - 6, 2):le_uint()
  index = index + iex_iexoptions_session_sbe_v1_01.server_session_payload.size(buffer, server_session_payload_offset, server_session_payload_type)

  return index
end

-- Display: Server Session Message
iex_iexoptions_session_sbe_v1_01.server_session_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Session Message
iex_iexoptions_session_sbe_v1_01.server_session_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Template Id
  local template_id = buffer(offset - 6, 2):le_uint()

  -- Server Session Payload: Runtime Type with 6 branches
  index = iex_iexoptions_session_sbe_v1_01.server_session_payload.dissect(buffer, index, packet, parent, template_id)

  return index
end

-- Dissect: Server Session Message
iex_iexoptions_session_sbe_v1_01.server_session_message.dissect = function(buffer, offset, packet, parent)
  if show.schema_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_session_sbe_v1_01.fields.server_session_message, buffer(offset, 0))
    local index = iex_iexoptions_session_sbe_v1_01.server_session_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    if length == 0 then
      parent:set_hidden(true)
    end
    local display = iex_iexoptions_session_sbe_v1_01.server_session_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_session_sbe_v1_01.server_session_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Payload: Branch

iex_iexoptions_session_sbe_v1_01.server_payload = {}

-- Dispatch: Server Payload
iex_iexoptions_session_sbe_v1_01.server_payload.dispatch = {
  [20000] = iex_iexoptions_session_sbe_v1_01.server_session_message.dissect,
}

-- Dissect: Server Payload
iex_iexoptions_session_sbe_v1_01.server_payload.dissect = function(buffer, offset, packet, parent, schema_id)
  local dissect = iex_iexoptions_session_sbe_v1_01.server_payload.dispatch[schema_id]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Iex Options Sbe message header — message identifiers and length of message root

iex_iexoptions_session_sbe_v1_01.message_header = {}

-- Size: Message Header
iex_iexoptions_session_sbe_v1_01.message_header.size =
  iex_iexoptions_session_sbe_v1_01.block_length.size + 
  iex_iexoptions_session_sbe_v1_01.template_id.size + 
  iex_iexoptions_session_sbe_v1_01.schema_id.size + 
  iex_iexoptions_session_sbe_v1_01.version.size

-- Display: Message Header
iex_iexoptions_session_sbe_v1_01.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
iex_iexoptions_session_sbe_v1_01.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Block Length: uint16
  index, block_length = iex_iexoptions_session_sbe_v1_01.block_length.dissect(buffer, index, packet, parent)

  -- Template Id: uint16
  index, template_id = iex_iexoptions_session_sbe_v1_01.template_id.dissect(buffer, index, packet, parent)

  -- Schema Id: uint16
  index, schema_id = iex_iexoptions_session_sbe_v1_01.schema_id.dissect(buffer, index, packet, parent)

  -- Version: uint16
  index, version = iex_iexoptions_session_sbe_v1_01.version.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
iex_iexoptions_session_sbe_v1_01.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_session_sbe_v1_01.fields.message_header, buffer(offset, 0))
    local index = iex_iexoptions_session_sbe_v1_01.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_session_sbe_v1_01.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_session_sbe_v1_01.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Sbe Message: Iex Options length-framed Sbe Message sent by Iex Options to the User

iex_iexoptions_session_sbe_v1_01.server_sbe_message = {}

-- Display: Server Sbe Message
iex_iexoptions_session_sbe_v1_01.server_sbe_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Sbe Message
iex_iexoptions_session_sbe_v1_01.server_sbe_message.fields = function(buffer, offset, packet, parent, size_of_server_sbe_message)
  local index = offset

  -- Packet Length: uint16
  index, packet_length = iex_iexoptions_session_sbe_v1_01.packet_length.dissect(buffer, index, packet, parent)

  -- Message Header: Struct of 4 fields
  index, message_header = iex_iexoptions_session_sbe_v1_01.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Schema Id
  local schema_id = buffer(index - 4, 2):le_uint()

  -- Server Payload: Runtime Type with 1 branches
  index = iex_iexoptions_session_sbe_v1_01.server_payload.dissect(buffer, index, packet, parent, schema_id)

  return index
end

-- Dissect: Server Sbe Message
iex_iexoptions_session_sbe_v1_01.server_sbe_message.dissect = function(buffer, offset, packet, parent, size_of_server_sbe_message)
  local index = offset + size_of_server_sbe_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_iex_iexoptions_session_sbe_v1_01.fields.server_sbe_message, buffer(offset, 0))
    local decoded, failure = pcall(iex_iexoptions_session_sbe_v1_01.server_sbe_message.fields, bounded, offset, packet, parent, size_of_server_sbe_message)
    if not decoded then
      undecoded(failure, parent, omi_iex_iexoptions_session_sbe_v1_01.experts.undecoded, "Server Sbe Message does not decode within its "..size_of_server_sbe_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_iex_iexoptions_session_sbe_v1_01.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Sbe Message reads "..(failure - offset).." of its "..size_of_server_sbe_message.." bytes")
    end
    tree.set_len(parent, size_of_server_sbe_message)
    local display = iex_iexoptions_session_sbe_v1_01.server_sbe_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(iex_iexoptions_session_sbe_v1_01.server_sbe_message.fields, bounded, offset, packet, parent, size_of_server_sbe_message)
    if not decoded then
      undecoded(failure, parent, omi_iex_iexoptions_session_sbe_v1_01.experts.undecoded, "Server Sbe Message does not decode within its "..size_of_server_sbe_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_iex_iexoptions_session_sbe_v1_01.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Sbe Message reads "..(failure - offset).." of its "..size_of_server_sbe_message.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Server Sbe Message
local server_sbe_message_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < iex_iexoptions_session_sbe_v1_01.server_sbe_message.size then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- Parse runtime size
  local current = buffer(index, 2):le_uint()

  -- Check if enough bytes remain
  if remaining < current then
    return -(current - remaining)
  end

  return remaining, current
end

-- ***********************************************************************
-- Server Packet: Iex Options Binary Session Tcp Packet sent by Iex Options to the User

iex_iexoptions_session_sbe_v1_01.server_packet = {}

-- Verify required size of Tcp packet
iex_iexoptions_session_sbe_v1_01.server_packet.requiredsize = function(buffer)
  return buffer:len() >= iex_iexoptions_session_sbe_v1_01.packet_length.size + iex_iexoptions_session_sbe_v1_01.message_header.size
end

-- Dissect Server Packet
iex_iexoptions_session_sbe_v1_01.server_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Server Sbe Message
  local end_of_payload = buffer:len()

  -- Server Sbe Message: Struct of 3 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_server_sbe_message = server_sbe_message_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_server_sbe_message < 2 then
      parent:add_proto_expert_info(omi_iex_iexoptions_session_sbe_v1_01.experts.packet_length_too_small, "Server Sbe Message of "..size_of_server_sbe_message.." bytes ends inside its Packet Length")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_server_sbe_message):tvb()
      index = iex_iexoptions_session_sbe_v1_01.server_sbe_message.dissect(frame, index, packet, parent, size_of_server_sbe_message)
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
-- Subsession Leave Message

iex_iexoptions_session_sbe_v1_01.subsession_leave_message = {}

-- Size: Subsession Leave Message
iex_iexoptions_session_sbe_v1_01.subsession_leave_message.size =
  iex_iexoptions_session_sbe_v1_01.subsession_id.size

-- Display: Subsession Leave Message
iex_iexoptions_session_sbe_v1_01.subsession_leave_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Subsession Leave Message
iex_iexoptions_session_sbe_v1_01.subsession_leave_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Subsession Id: SubsessionId
  index, subsession_id = iex_iexoptions_session_sbe_v1_01.subsession_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Subsession Leave Message
iex_iexoptions_session_sbe_v1_01.subsession_leave_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_session_sbe_v1_01.fields.subsession_leave_message, buffer(offset, 0))
    local index = iex_iexoptions_session_sbe_v1_01.subsession_leave_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_session_sbe_v1_01.subsession_leave_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_session_sbe_v1_01.subsession_leave_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Subsession Join Message

iex_iexoptions_session_sbe_v1_01.subsession_join_message = {}

-- Size: Subsession Join Message
iex_iexoptions_session_sbe_v1_01.subsession_join_message.size =
  iex_iexoptions_session_sbe_v1_01.subsession_id.size + 
  iex_iexoptions_session_sbe_v1_01.start_sequence.size + 
  iex_iexoptions_session_sbe_v1_01.end_sequence.size

-- Display: Subsession Join Message
iex_iexoptions_session_sbe_v1_01.subsession_join_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Subsession Join Message
iex_iexoptions_session_sbe_v1_01.subsession_join_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Subsession Id: SubsessionId
  index, subsession_id = iex_iexoptions_session_sbe_v1_01.subsession_id.dissect(buffer, index, packet, parent)

  -- Start Sequence: SequenceNumber
  index, start_sequence = iex_iexoptions_session_sbe_v1_01.start_sequence.dissect(buffer, index, packet, parent)

  -- End Sequence: SequenceNumber
  index, end_sequence = iex_iexoptions_session_sbe_v1_01.end_sequence.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Subsession Join Message
iex_iexoptions_session_sbe_v1_01.subsession_join_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_session_sbe_v1_01.fields.subsession_join_message, buffer(offset, 0))
    local index = iex_iexoptions_session_sbe_v1_01.subsession_join_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_session_sbe_v1_01.subsession_join_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_session_sbe_v1_01.subsession_join_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Logout Request Message

iex_iexoptions_session_sbe_v1_01.logout_request_message = {}

-- Display: Logout Request Message
iex_iexoptions_session_sbe_v1_01.logout_request_message.display = function(packet, parent, length)
  return "Logout Request Message"
end


-- Dissect: Logout Request Message
iex_iexoptions_session_sbe_v1_01.logout_request_message.dissect = function(buffer, offset, packet, parent)
  local display = iex_iexoptions_session_sbe_v1_01.logout_request_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Client Heartbeat Message

iex_iexoptions_session_sbe_v1_01.client_heartbeat_message = {}

-- Display: Client Heartbeat Message
iex_iexoptions_session_sbe_v1_01.client_heartbeat_message.display = function(packet, parent, length)
  return "Client Heartbeat Message"
end


-- Dissect: Client Heartbeat Message
iex_iexoptions_session_sbe_v1_01.client_heartbeat_message.dissect = function(buffer, offset, packet, parent)
  local display = iex_iexoptions_session_sbe_v1_01.client_heartbeat_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Login Request Message

iex_iexoptions_session_sbe_v1_01.login_request_message = {}

-- Size: Login Request Message
iex_iexoptions_session_sbe_v1_01.login_request_message.size =
  iex_iexoptions_session_sbe_v1_01.logon_id.size + 
  iex_iexoptions_session_sbe_v1_01.token.size

-- Display: Login Request Message
iex_iexoptions_session_sbe_v1_01.login_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request Message
iex_iexoptions_session_sbe_v1_01.login_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Logon Id: LogonId
  index, logon_id = iex_iexoptions_session_sbe_v1_01.logon_id.dissect(buffer, index, packet, parent)

  -- Token: Token
  index, token = iex_iexoptions_session_sbe_v1_01.token.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Request Message
iex_iexoptions_session_sbe_v1_01.login_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_session_sbe_v1_01.fields.login_request_message, buffer(offset, 0))
    local index = iex_iexoptions_session_sbe_v1_01.login_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_session_sbe_v1_01.login_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_session_sbe_v1_01.login_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Session Payload: Branch

iex_iexoptions_session_sbe_v1_01.client_session_payload = {}

-- Dispatch: Client Session Payload
iex_iexoptions_session_sbe_v1_01.client_session_payload.dispatch = {
  [1] = iex_iexoptions_session_sbe_v1_01.login_request_message.dissect,
  [4] = iex_iexoptions_session_sbe_v1_01.client_heartbeat_message.dissect,
  [5] = iex_iexoptions_session_sbe_v1_01.logout_request_message.dissect,
  [7] = iex_iexoptions_session_sbe_v1_01.sequenced_message_header_message.dissect,
  [8] = iex_iexoptions_session_sbe_v1_01.subsession_join_message.dissect,
  [10] = iex_iexoptions_session_sbe_v1_01.subsession_leave_message.dissect,
}

-- Dissect: Client Session Payload
iex_iexoptions_session_sbe_v1_01.client_session_payload.dissect = function(buffer, offset, packet, parent, template_id)
  local dissect = iex_iexoptions_session_sbe_v1_01.client_session_payload.dispatch[template_id]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Client Session Message: Message of sbe schema iex.options.boe.session (schema id 20000)

iex_iexoptions_session_sbe_v1_01.client_session_message = {}

-- Calculate size of: Client Session Message
iex_iexoptions_session_sbe_v1_01.client_session_message.size = function(buffer, offset)
  local index = 0

  -- Calculate runtime size of Client Session Payload field
  local client_session_payload_offset = offset + index
  local client_session_payload_type = buffer(client_session_payload_offset - 6, 2):le_uint()
  index = index + iex_iexoptions_session_sbe_v1_01.client_session_payload.size(buffer, client_session_payload_offset, client_session_payload_type)

  return index
end

-- Display: Client Session Message
iex_iexoptions_session_sbe_v1_01.client_session_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Session Message
iex_iexoptions_session_sbe_v1_01.client_session_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Template Id
  local template_id = buffer(offset - 6, 2):le_uint()

  -- Client Session Payload: Runtime Type with 6 branches
  index = iex_iexoptions_session_sbe_v1_01.client_session_payload.dissect(buffer, index, packet, parent, template_id)

  return index
end

-- Dissect: Client Session Message
iex_iexoptions_session_sbe_v1_01.client_session_message.dissect = function(buffer, offset, packet, parent)
  if show.schema_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_session_sbe_v1_01.fields.client_session_message, buffer(offset, 0))
    local index = iex_iexoptions_session_sbe_v1_01.client_session_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    if length == 0 then
      parent:set_hidden(true)
    end
    local display = iex_iexoptions_session_sbe_v1_01.client_session_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_session_sbe_v1_01.client_session_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Payload: Branch

iex_iexoptions_session_sbe_v1_01.client_payload = {}

-- Dispatch: Client Payload
iex_iexoptions_session_sbe_v1_01.client_payload.dispatch = {
  [20000] = iex_iexoptions_session_sbe_v1_01.client_session_message.dissect,
}

-- Dissect: Client Payload
iex_iexoptions_session_sbe_v1_01.client_payload.dissect = function(buffer, offset, packet, parent, schema_id)
  local dissect = iex_iexoptions_session_sbe_v1_01.client_payload.dispatch[schema_id]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Client Sbe Message: Iex Options length-framed Sbe Message sent by the User to Iex Options

iex_iexoptions_session_sbe_v1_01.client_sbe_message = {}

-- Display: Client Sbe Message
iex_iexoptions_session_sbe_v1_01.client_sbe_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Sbe Message
iex_iexoptions_session_sbe_v1_01.client_sbe_message.fields = function(buffer, offset, packet, parent, size_of_client_sbe_message)
  local index = offset

  -- Packet Length: uint16
  index, packet_length = iex_iexoptions_session_sbe_v1_01.packet_length.dissect(buffer, index, packet, parent)

  -- Message Header: Struct of 4 fields
  index, message_header = iex_iexoptions_session_sbe_v1_01.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Schema Id
  local schema_id = buffer(index - 4, 2):le_uint()

  -- Client Payload: Runtime Type with 1 branches
  index = iex_iexoptions_session_sbe_v1_01.client_payload.dissect(buffer, index, packet, parent, schema_id)

  return index
end

-- Dissect: Client Sbe Message
iex_iexoptions_session_sbe_v1_01.client_sbe_message.dissect = function(buffer, offset, packet, parent, size_of_client_sbe_message)
  local index = offset + size_of_client_sbe_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_iex_iexoptions_session_sbe_v1_01.fields.client_sbe_message, buffer(offset, 0))
    local decoded, failure = pcall(iex_iexoptions_session_sbe_v1_01.client_sbe_message.fields, bounded, offset, packet, parent, size_of_client_sbe_message)
    if not decoded then
      undecoded(failure, parent, omi_iex_iexoptions_session_sbe_v1_01.experts.undecoded, "Client Sbe Message does not decode within its "..size_of_client_sbe_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_iex_iexoptions_session_sbe_v1_01.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Sbe Message reads "..(failure - offset).." of its "..size_of_client_sbe_message.." bytes")
    end
    tree.set_len(parent, size_of_client_sbe_message)
    local display = iex_iexoptions_session_sbe_v1_01.client_sbe_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(iex_iexoptions_session_sbe_v1_01.client_sbe_message.fields, bounded, offset, packet, parent, size_of_client_sbe_message)
    if not decoded then
      undecoded(failure, parent, omi_iex_iexoptions_session_sbe_v1_01.experts.undecoded, "Client Sbe Message does not decode within its "..size_of_client_sbe_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_iex_iexoptions_session_sbe_v1_01.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Sbe Message reads "..(failure - offset).." of its "..size_of_client_sbe_message.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Client Sbe Message
local client_sbe_message_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < iex_iexoptions_session_sbe_v1_01.client_sbe_message.size then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- Parse runtime size
  local current = buffer(index, 2):le_uint()

  -- Check if enough bytes remain
  if remaining < current then
    return -(current - remaining)
  end

  return remaining, current
end

-- ***********************************************************************
-- Client Packet: Iex Options Binary Session Tcp Packet sent by the User to Iex Options

iex_iexoptions_session_sbe_v1_01.client_packet = {}

-- Verify required size of Tcp packet
iex_iexoptions_session_sbe_v1_01.client_packet.requiredsize = function(buffer)
  return buffer:len() >= iex_iexoptions_session_sbe_v1_01.packet_length.size + iex_iexoptions_session_sbe_v1_01.message_header.size
end

-- Dissect Client Packet
iex_iexoptions_session_sbe_v1_01.client_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Client Sbe Message
  local end_of_payload = buffer:len()

  -- Client Sbe Message: Struct of 3 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_client_sbe_message = client_sbe_message_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_client_sbe_message < 2 then
      parent:add_proto_expert_info(omi_iex_iexoptions_session_sbe_v1_01.experts.packet_length_too_small, "Client Sbe Message of "..size_of_client_sbe_message.." bytes ends inside its Packet Length")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_client_sbe_message):tvb()
      index = iex_iexoptions_session_sbe_v1_01.client_sbe_message.dissect(frame, index, packet, parent, size_of_client_sbe_message)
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
function omi_iex_iexoptions_session_sbe_v1_01.init()
end

-- Connection roles for Iex IexOptions Session Sbe 1.01: Client is the initiator, Exchange is the acceptor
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
iex_iexoptions_session_sbe_v1_01.role = function(packet, buffer)
  if omi_iex_iexoptions_session_sbe_v1_01.prefs.assume_role == 1 then
    return "initiator"
  end

  if omi_iex_iexoptions_session_sbe_v1_01.prefs.assume_role == 2 then
    return "acceptor"
  end

  local acceptor_port = omi_iex_iexoptions_session_sbe_v1_01.prefs.acceptor_port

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
    if buffer ~= nil and not iex_iexoptions_session_sbe_v1_01.client_packet.fingerprint(buffer) and iex_iexoptions_session_sbe_v1_01.server_packet.fingerprint(buffer) then
      swapped[key] = true
    end
  end

  local sender_initiated = initiators[key] == sender

  if omi_iex_iexoptions_session_sbe_v1_01.prefs.swap_sides then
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
iex_iexoptions_session_sbe_v1_01.swap = function(packet)
  local key = conversation(packet)
  swapped[key] = not swapped[key]
end


-- Dissector for Iex IexOptions Session Sbe 1.01
function omi_iex_iexoptions_session_sbe_v1_01.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_iex_iexoptions_session_sbe_v1_01.name

  local role = iex_iexoptions_session_sbe_v1_01.role(packet, buffer)

  if role == "initiator" then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_iex_iexoptions_session_sbe_v1_01, buffer(), omi_iex_iexoptions_session_sbe_v1_01.description, "("..buffer:len().." Bytes)")
    return iex_iexoptions_session_sbe_v1_01.client_packet.dissect(buffer, packet, protocol)
  end

  -- Dissect protocol
  local protocol = tree.add(parent, omi_iex_iexoptions_session_sbe_v1_01, buffer(), omi_iex_iexoptions_session_sbe_v1_01.description, "("..buffer:len().." Bytes)")
  return iex_iexoptions_session_sbe_v1_01.server_packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Client Packet: would its message dispatch accept this frame?
iex_iexoptions_session_sbe_v1_01.client_packet.fingerprint = function(buffer)
  if buffer:len() < 8 then
    return false
  end

  local schema_id = buffer(6, 2):le_uint()

  -- Client Session Message: carries the application messages, which tell this protocol from others sharing the session framing
  if schema_id == 20000 then
    if buffer:len() < 6 then
      return false
    end

    local template_id = buffer(4, 2):le_uint()

    -- Login Request Message
    if template_id == 1 then
      return true
    end

    -- Client Heartbeat Message
    if template_id == 4 then
      return true
    end

    -- Logout Request Message
    if template_id == 5 then
      return true
    end

    -- Sequenced Message Header Message
    if template_id == 7 then
      return true
    end

    -- Subsession Join Message
    if template_id == 8 then
      return true
    end

    -- Subsession Leave Message
    if template_id == 10 then
      return true
    end

    return false
  end

  return false
end

-- Fingerprint of Server Packet: would its message dispatch accept this frame?
iex_iexoptions_session_sbe_v1_01.server_packet.fingerprint = function(buffer)
  if buffer:len() < 8 then
    return false
  end

  local schema_id = buffer(6, 2):le_uint()

  -- Server Session Message: carries the application messages, which tell this protocol from others sharing the session framing
  if schema_id == 20000 then
    if buffer:len() < 6 then
      return false
    end

    local template_id = buffer(4, 2):le_uint()

    -- Login Response Message
    if template_id == 2 then
      return true
    end

    -- Gateway Heartbeat Message
    if template_id == 3 then
      return true
    end

    -- Terminate Message
    if template_id == 6 then
      return true
    end

    -- Sequenced Message Header Message
    if template_id == 7 then
      return true
    end

    -- Subsession Join Response Message
    if template_id == 9 then
      return true
    end

    -- Subsession Leave Response Message
    if template_id == 11 then
      return true
    end

    return false
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Verify Version Field
iex_iexoptions_session_sbe_v1_01.version.client_packet_verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 8 + 2 then
    return false
  end

  -- Attempt to read field
  local value = buffer(8, 2):le_uint()

  if value == 0 then
    return true
  end

  return false
end

-- Verify Version Field
iex_iexoptions_session_sbe_v1_01.version.server_packet_verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 8 + 2 then
    return false
  end

  -- Attempt to read field
  local value = buffer(8, 2):le_uint()

  if value == 0 then
    return true
  end

  return false
end

-- Dissector Heuristic for Iex IexOptions Session Sbe 1.01 (Tcp)
local function omi_iex_iexoptions_session_sbe_v1_01_tcp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not iex_iexoptions_session_sbe_v1_01.client_packet.requiredsize(buffer) then return false end

  -- Verify Version
  if not iex_iexoptions_session_sbe_v1_01.version.client_packet_verify(buffer) then return false end

  -- Verify the frame matches this tcp client packet message dispatch
  if not iex_iexoptions_session_sbe_v1_01.client_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_iex_iexoptions_session_sbe_v1_01
  omi_iex_iexoptions_session_sbe_v1_01.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Iex IexOptions Session Sbe 1.01 (Tcp)
local function omi_iex_iexoptions_session_sbe_v1_01_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not iex_iexoptions_session_sbe_v1_01.server_packet.requiredsize(buffer) then return false end

  -- Verify Version
  if not iex_iexoptions_session_sbe_v1_01.version.server_packet_verify(buffer) then return false end

  -- Verify the frame matches this tcp server packet message dispatch
  if not iex_iexoptions_session_sbe_v1_01.server_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_iex_iexoptions_session_sbe_v1_01
  omi_iex_iexoptions_session_sbe_v1_01.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Iex IexOptions Session Sbe 1.01 (Tcp): apply the heuristic of the sender's connection role
local function omi_iex_iexoptions_session_sbe_v1_01_tcp_heuristic(buffer, packet, parent)
  local role = iex_iexoptions_session_sbe_v1_01.role(packet)
  local initiator = omi_iex_iexoptions_session_sbe_v1_01_tcp_initiator_heuristic
  local acceptor = omi_iex_iexoptions_session_sbe_v1_01_tcp_acceptor_heuristic

  local first, second = initiator, acceptor

  if role == "acceptor" then
    first, second = acceptor, initiator
  end

  if first(buffer, packet, parent) then
    return true
  end

  -- The other side may have sent this conversation's first frame: swap, and swap back if it cannot claim either
  iex_iexoptions_session_sbe_v1_01.swap(packet)

  if second(buffer, packet, parent) then
    return true
  end

  iex_iexoptions_session_sbe_v1_01.swap(packet)

  return false
end

-- Register Heuristics for Iex IexOptions Session Sbe 1.01
omi_iex_iexoptions_session_sbe_v1_01:register_heuristic("tcp", omi_iex_iexoptions_session_sbe_v1_01_tcp_heuristic)

-- Register Iex IexOptions Session Sbe 1.01 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_iex_iexoptions_session_sbe_v1_01)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Investors Exchange
--   Version: 1.01
--   Since: 1.00
--   Date: Friday, July 17, 2026
--   Specification: IEX Options Binary Session Protocol Specification.pdf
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
