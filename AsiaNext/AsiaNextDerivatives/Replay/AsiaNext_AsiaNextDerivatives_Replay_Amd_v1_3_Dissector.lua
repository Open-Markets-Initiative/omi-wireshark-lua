-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- AsiaNext AsiaNextDerivatives Replay Amd 1.3 Protocol
local omi_asianext_asianextderivatives_replay_amd_v1_3 = Proto("Omi.AsiaNext.AsiaNextDerivatives.Replay.Amd.v1.3", "AsiaNext AsiaNextDerivatives Replay Amd 1.3")

-- Protocol table
local asianext_asianextderivatives_replay_amd_v1_3 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- AsiaNext AsiaNextDerivatives Replay Amd 1.3 Fields
omi_asianext_asianextderivatives_replay_amd_v1_3.fields.begin_seq_no = ProtoField.new("Begin Seq No", "asianext.asianextderivatives.replay.amd.v1.3.beginseqno", ftypes.UINT32, nil, nil, nil, "Stream seqNo of first message requested, 0 for the earliest available")
omi_asianext_asianextderivatives_replay_amd_v1_3.fields.end_seq_no = ProtoField.new("End Seq No", "asianext.asianextderivatives.replay.amd.v1.3.endseqno", ftypes.UINT32, nil, nil, nil, "Stream seqNo of last message requested, 0 for the last available")
omi_asianext_asianextderivatives_replay_amd_v1_3.fields.msg_length = ProtoField.new("Msg Length", "asianext.asianextderivatives.replay.amd.v1.3.msglength", ftypes.UINT8, nil, nil, nil, "Length of market data message, including header")
omi_asianext_asianextderivatives_replay_amd_v1_3.fields.msg_type = ProtoField.new("Msg Type", "asianext.asianextderivatives.replay.amd.v1.3.msgtype", ftypes.UINT8, nil, nil, nil, "Message type identifier")
omi_asianext_asianextderivatives_replay_amd_v1_3.fields.password = ProtoField.new("Password", "asianext.asianextderivatives.replay.amd.v1.3.password", ftypes.STRING, nil, nil, nil, "As assigned by AsiaNext for the recipient")
omi_asianext_asianextderivatives_replay_amd_v1_3.fields.response_code = ProtoField.new("Response Code", "asianext.asianextderivatives.replay.amd.v1.3.responsecode", ftypes.UINT8, nil, nil, nil, "Replay response code")
omi_asianext_asianextderivatives_replay_amd_v1_3.fields.seq_no = ProtoField.new("Seq No", "asianext.asianextderivatives.replay.amd.v1.3.seqno", ftypes.UINT32, nil, nil, nil, "Sequence number of this message in the market data stream for the current trading day")
omi_asianext_asianextderivatives_replay_amd_v1_3.fields.username = ProtoField.new("Username", "asianext.asianextderivatives.replay.amd.v1.3.username", ftypes.STRING, nil, nil, nil, "As assigned by AsiaNext for the recipient")

-- AsiaNext AsiaNextDerivatives Replay Amd 1.3 Framing
omi_asianext_asianextderivatives_replay_amd_v1_3.fields.message = ProtoField.new("Message", "asianext.asianextderivatives.replay.amd.v1.3.message", ftypes.STRING, nil, nil, nil, "Aquis Amd Message")
omi_asianext_asianextderivatives_replay_amd_v1_3.fields.message_header = ProtoField.new("Message Header", "asianext.asianextderivatives.replay.amd.v1.3.messageheader", ftypes.STRING, nil, nil, nil, "Aquis market data message header")
omi_asianext_asianextderivatives_replay_amd_v1_3.fields.packet = ProtoField.new("Packet", "asianext.asianextderivatives.replay.amd.v1.3.packet", ftypes.STRING, nil, nil, nil, "Aquis Tcp Packet")

-- AsiaNext AsiaNextDerivatives Replay 1.3 Application Messages
omi_asianext_asianextderivatives_replay_amd_v1_3.fields.login_message = ProtoField.new("Login Message", "asianext.asianextderivatives.replay.amd.v1.3.loginmessage", ftypes.STRING, nil, nil, nil, "If a recipient wishes to use the message replay service, they must first be authenticated by sending a Login message to the relevant replay server.")
omi_asianext_asianextderivatives_replay_amd_v1_3.fields.replay_request_message = ProtoField.new("Replay Request Message", "asianext.asianextderivatives.replay.amd.v1.3.replayrequestmessage", ftypes.STRING, nil, nil, nil, "The recipient sends a Replay Request message to request a particular message or range of messages from the replay server.")
omi_asianext_asianextderivatives_replay_amd_v1_3.fields.replay_response_message = ProtoField.new("Replay Response Message", "asianext.asianextderivatives.replay.amd.v1.3.replayresponsemessage", ftypes.STRING, nil, nil, nil, "AsiaNext will send a Replay Response message to the recipient to acknowledge a successful Login or to report problems with a Resend Request.")

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_asianext_asianextderivatives_replay_amd_v1_3.experts.undecoded = ProtoExpert.new("asianext.asianextderivatives.replay.amd.v1.3.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_asianext_asianextderivatives_replay_amd_v1_3.experts.trailing_bytes = ProtoExpert.new("asianext.asianextderivatives.replay.amd.v1.3.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_asianext_asianextderivatives_replay_amd_v1_3.experts.msg_length_too_small = ProtoExpert.new("asianext.asianextderivatives.replay.amd.v1.3.msglengthtoosmall", "Msg Length too small to reach the end of its Message Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- AsiaNext AsiaNextDerivatives Replay Amd 1.3 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true

-- Register AsiaNext AsiaNextDerivatives Replay Amd 1.3 Show Options
omi_asianext_asianextderivatives_replay_amd_v1_3.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_asianext_asianextderivatives_replay_amd_v1_3.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_asianext_asianextderivatives_replay_amd_v1_3.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")

-- Handle changed preferences
function omi_asianext_asianextderivatives_replay_amd_v1_3.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_asianext_asianextderivatives_replay_amd_v1_3.prefs.show_application_messages then
    show.application_messages = omi_asianext_asianextderivatives_replay_amd_v1_3.prefs.show_application_messages
  end
  if show.headers ~= omi_asianext_asianextderivatives_replay_amd_v1_3.prefs.show_headers then
    show.headers = omi_asianext_asianextderivatives_replay_amd_v1_3.prefs.show_headers
  end
  if show.structs ~= omi_asianext_asianextderivatives_replay_amd_v1_3.prefs.show_structs then
    show.structs = omi_asianext_asianextderivatives_replay_amd_v1_3.prefs.show_structs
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
-- AsiaNext AsiaNextDerivatives Replay Amd 1.3 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Begin Seq No: Stream seqNo of first message requested, 0 for the earliest available

asianext_asianextderivatives_replay_amd_v1_3.begin_seq_no = {}

-- Size: Begin Seq No
asianext_asianextderivatives_replay_amd_v1_3.begin_seq_no.size = 4

-- Parse: Begin Seq No
asianext_asianextderivatives_replay_amd_v1_3.begin_seq_no.parse = TvbRange.le_uint

-- Display: Begin Seq No
asianext_asianextderivatives_replay_amd_v1_3.begin_seq_no.display = function(value)
  return "Begin Seq No: "..value
end

-- Dissect: Begin Seq No
asianext_asianextderivatives_replay_amd_v1_3.begin_seq_no.dissect = function(buffer, offset, packet, parent)
  local length = asianext_asianextderivatives_replay_amd_v1_3.begin_seq_no.size
  local range = buffer(offset, length)
  local value = asianext_asianextderivatives_replay_amd_v1_3.begin_seq_no.parse(range)
  local display = asianext_asianextderivatives_replay_amd_v1_3.begin_seq_no.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asianext_asianextderivatives_replay_amd_v1_3.fields.begin_seq_no, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- End Seq No: Stream seqNo of last message requested, 0 for the last available

asianext_asianextderivatives_replay_amd_v1_3.end_seq_no = {}

-- Size: End Seq No
asianext_asianextderivatives_replay_amd_v1_3.end_seq_no.size = 4

-- Parse: End Seq No
asianext_asianextderivatives_replay_amd_v1_3.end_seq_no.parse = TvbRange.le_uint

-- Display: End Seq No
asianext_asianextderivatives_replay_amd_v1_3.end_seq_no.display = function(value)
  return "End Seq No: "..value
end

-- Dissect: End Seq No
asianext_asianextderivatives_replay_amd_v1_3.end_seq_no.dissect = function(buffer, offset, packet, parent)
  local length = asianext_asianextderivatives_replay_amd_v1_3.end_seq_no.size
  local range = buffer(offset, length)
  local value = asianext_asianextderivatives_replay_amd_v1_3.end_seq_no.parse(range)
  local display = asianext_asianextderivatives_replay_amd_v1_3.end_seq_no.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asianext_asianextderivatives_replay_amd_v1_3.fields.end_seq_no, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Msg Length: Length of market data message, including header

asianext_asianextderivatives_replay_amd_v1_3.msg_length = {}

-- Size: Msg Length
asianext_asianextderivatives_replay_amd_v1_3.msg_length.size = 1

-- Parse: Msg Length
asianext_asianextderivatives_replay_amd_v1_3.msg_length.parse = TvbRange.uint

-- Display: Msg Length
asianext_asianextderivatives_replay_amd_v1_3.msg_length.display = function(value)
  return "Msg Length: "..value
end

-- Dissect: Msg Length
asianext_asianextderivatives_replay_amd_v1_3.msg_length.dissect = function(buffer, offset, packet, parent)
  local length = asianext_asianextderivatives_replay_amd_v1_3.msg_length.size
  local range = buffer(offset, length)
  local value = asianext_asianextderivatives_replay_amd_v1_3.msg_length.parse(range)
  local display = asianext_asianextderivatives_replay_amd_v1_3.msg_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asianext_asianextderivatives_replay_amd_v1_3.fields.msg_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Msg Type: Message type identifier

asianext_asianextderivatives_replay_amd_v1_3.msg_type = {}

-- Size: Msg Type
asianext_asianextderivatives_replay_amd_v1_3.msg_type.size = 1

-- Parse: Msg Type
asianext_asianextderivatives_replay_amd_v1_3.msg_type.parse = TvbRange.uint

-- Display: Msg Type
asianext_asianextderivatives_replay_amd_v1_3.msg_type.labels = {
  [13] = "Msg Type: Login Message (13)",
  [14] = "Msg Type: Replay Request Message (14)",
  [15] = "Msg Type: Replay Response Message (15)",
}

asianext_asianextderivatives_replay_amd_v1_3.msg_type.display = function(value)
  return asianext_asianextderivatives_replay_amd_v1_3.msg_type.labels[value] or "Msg Type: Unknown("..value..")"
end

-- Dissect: Msg Type
asianext_asianextderivatives_replay_amd_v1_3.msg_type.dissect = function(buffer, offset, packet, parent)
  local length = asianext_asianextderivatives_replay_amd_v1_3.msg_type.size
  local range = buffer(offset, length)
  local value = asianext_asianextderivatives_replay_amd_v1_3.msg_type.parse(range)
  local display = asianext_asianextderivatives_replay_amd_v1_3.msg_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asianext_asianextderivatives_replay_amd_v1_3.fields.msg_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Password: As assigned by AsiaNext for the recipient

asianext_asianextderivatives_replay_amd_v1_3.password = {}

-- Size: Password
asianext_asianextderivatives_replay_amd_v1_3.password.size = 10

-- Display: Password
asianext_asianextderivatives_replay_amd_v1_3.password.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Password: No Value"
  end

  return "Password: "..value
end

-- Dissect: Password
asianext_asianextderivatives_replay_amd_v1_3.password.dissect = function(buffer, offset, packet, parent)
  local length = asianext_asianextderivatives_replay_amd_v1_3.password.size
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

  local display = asianext_asianextderivatives_replay_amd_v1_3.password.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asianext_asianextderivatives_replay_amd_v1_3.fields.password, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Response Code: Replay response code

asianext_asianextderivatives_replay_amd_v1_3.response_code = {}

-- Size: Response Code
asianext_asianextderivatives_replay_amd_v1_3.response_code.size = 1

-- Parse: Response Code
asianext_asianextderivatives_replay_amd_v1_3.response_code.parse = TvbRange.uint

-- Display: Response Code
asianext_asianextderivatives_replay_amd_v1_3.response_code.labels = {
  [0] = "Response Code: Login Successful (0)",
  [1] = "Response Code: Bad Begin Seq No In Resend Request (1)",
  [2] = "Response Code: Bad End Seq No In Resend Request (2)",
  [3] = "Response Code: Max Replay Quota Encountered (3)",
}

asianext_asianextderivatives_replay_amd_v1_3.response_code.display = function(value)
  return asianext_asianextderivatives_replay_amd_v1_3.response_code.labels[value] or "Response Code: Unknown("..value..")"
end

-- Dissect: Response Code
asianext_asianextderivatives_replay_amd_v1_3.response_code.dissect = function(buffer, offset, packet, parent)
  local length = asianext_asianextderivatives_replay_amd_v1_3.response_code.size
  local range = buffer(offset, length)
  local value = asianext_asianextderivatives_replay_amd_v1_3.response_code.parse(range)
  local display = asianext_asianextderivatives_replay_amd_v1_3.response_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asianext_asianextderivatives_replay_amd_v1_3.fields.response_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Seq No: Sequence number of this message in the market data stream for the current trading day

asianext_asianextderivatives_replay_amd_v1_3.seq_no = {}

-- Size: Seq No
asianext_asianextderivatives_replay_amd_v1_3.seq_no.size = 4

-- Parse: Seq No
asianext_asianextderivatives_replay_amd_v1_3.seq_no.parse = TvbRange.le_uint

-- Display: Seq No
asianext_asianextderivatives_replay_amd_v1_3.seq_no.display = function(value)
  return "Seq No: "..value
end

-- Dissect: Seq No
asianext_asianextderivatives_replay_amd_v1_3.seq_no.dissect = function(buffer, offset, packet, parent)
  local length = asianext_asianextderivatives_replay_amd_v1_3.seq_no.size
  local range = buffer(offset, length)
  local value = asianext_asianextderivatives_replay_amd_v1_3.seq_no.parse(range)
  local display = asianext_asianextderivatives_replay_amd_v1_3.seq_no.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asianext_asianextderivatives_replay_amd_v1_3.fields.seq_no, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Username: As assigned by AsiaNext for the recipient

asianext_asianextderivatives_replay_amd_v1_3.username = {}

-- Size: Username
asianext_asianextderivatives_replay_amd_v1_3.username.size = 10

-- Display: Username
asianext_asianextderivatives_replay_amd_v1_3.username.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Username: No Value"
  end

  return "Username: "..value
end

-- Dissect: Username
asianext_asianextderivatives_replay_amd_v1_3.username.dissect = function(buffer, offset, packet, parent)
  local length = asianext_asianextderivatives_replay_amd_v1_3.username.size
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

  local display = asianext_asianextderivatives_replay_amd_v1_3.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_asianext_asianextderivatives_replay_amd_v1_3.fields.username, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect AsiaNext AsiaNextDerivatives Replay Amd 1.3
-----------------------------------------------------------------------

-- ***********************************************************************
-- Replay Response Message: AsiaNext will send a Replay Response message to the recipient to
-- acknowledge a successful Login or to report problems with a Resend Request.

asianext_asianextderivatives_replay_amd_v1_3.replay_response_message = {}

-- Size: Replay Response Message
asianext_asianextderivatives_replay_amd_v1_3.replay_response_message.size =
  asianext_asianextderivatives_replay_amd_v1_3.response_code.size

-- Display: Replay Response Message
asianext_asianextderivatives_replay_amd_v1_3.replay_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Replay Response Message
asianext_asianextderivatives_replay_amd_v1_3.replay_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Response Code: u8
  index, response_code = asianext_asianextderivatives_replay_amd_v1_3.response_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Replay Response Message
asianext_asianextderivatives_replay_amd_v1_3.replay_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asianext_asianextderivatives_replay_amd_v1_3.fields.replay_response_message, buffer(offset, 0))
    local index = asianext_asianextderivatives_replay_amd_v1_3.replay_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asianext_asianextderivatives_replay_amd_v1_3.replay_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asianext_asianextderivatives_replay_amd_v1_3.replay_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Replay Request Message: The recipient sends a Replay Request message to request a particular
-- message or range of messages from the replay server.

asianext_asianextderivatives_replay_amd_v1_3.replay_request_message = {}

-- Size: Replay Request Message
asianext_asianextderivatives_replay_amd_v1_3.replay_request_message.size =
  asianext_asianextderivatives_replay_amd_v1_3.begin_seq_no.size + 
  asianext_asianextderivatives_replay_amd_v1_3.end_seq_no.size

-- Display: Replay Request Message
asianext_asianextderivatives_replay_amd_v1_3.replay_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Replay Request Message
asianext_asianextderivatives_replay_amd_v1_3.replay_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Begin Seq No: u32
  index, begin_seq_no = asianext_asianextderivatives_replay_amd_v1_3.begin_seq_no.dissect(buffer, index, packet, parent)

  -- End Seq No: u32
  index, end_seq_no = asianext_asianextderivatives_replay_amd_v1_3.end_seq_no.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Replay Request Message
asianext_asianextderivatives_replay_amd_v1_3.replay_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asianext_asianextderivatives_replay_amd_v1_3.fields.replay_request_message, buffer(offset, 0))
    local index = asianext_asianextderivatives_replay_amd_v1_3.replay_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asianext_asianextderivatives_replay_amd_v1_3.replay_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asianext_asianextderivatives_replay_amd_v1_3.replay_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Message: If a recipient wishes to use the message replay service, they must first be
-- authenticated by sending a Login message to the relevant replay server.

asianext_asianextderivatives_replay_amd_v1_3.login_message = {}

-- Size: Login Message
asianext_asianextderivatives_replay_amd_v1_3.login_message.size =
  asianext_asianextderivatives_replay_amd_v1_3.username.size + 
  asianext_asianextderivatives_replay_amd_v1_3.password.size

-- Display: Login Message
asianext_asianextderivatives_replay_amd_v1_3.login_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Message
asianext_asianextderivatives_replay_amd_v1_3.login_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Username: char(10)
  index, username = asianext_asianextderivatives_replay_amd_v1_3.username.dissect(buffer, index, packet, parent)

  -- Password: char(10)
  index, password = asianext_asianextderivatives_replay_amd_v1_3.password.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Message
asianext_asianextderivatives_replay_amd_v1_3.login_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asianext_asianextderivatives_replay_amd_v1_3.fields.login_message, buffer(offset, 0))
    local index = asianext_asianextderivatives_replay_amd_v1_3.login_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asianext_asianextderivatives_replay_amd_v1_3.login_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asianext_asianextderivatives_replay_amd_v1_3.login_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

asianext_asianextderivatives_replay_amd_v1_3.payload = {}

-- Dispatch: Payload
asianext_asianextderivatives_replay_amd_v1_3.payload.dispatch = {
  [13] = asianext_asianextderivatives_replay_amd_v1_3.login_message.dissect,
  [14] = asianext_asianextderivatives_replay_amd_v1_3.replay_request_message.dissect,
  [15] = asianext_asianextderivatives_replay_amd_v1_3.replay_response_message.dissect,
}

-- Dissect: Payload
asianext_asianextderivatives_replay_amd_v1_3.payload.dissect = function(buffer, offset, packet, parent, msg_type)
  local dissect = asianext_asianextderivatives_replay_amd_v1_3.payload.dispatch[msg_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Aquis market data message header

asianext_asianextderivatives_replay_amd_v1_3.message_header = {}

-- Size: Message Header
asianext_asianextderivatives_replay_amd_v1_3.message_header.size =
  asianext_asianextderivatives_replay_amd_v1_3.msg_type.size + 
  asianext_asianextderivatives_replay_amd_v1_3.msg_length.size + 
  asianext_asianextderivatives_replay_amd_v1_3.seq_no.size

-- Display: Message Header
asianext_asianextderivatives_replay_amd_v1_3.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
asianext_asianextderivatives_replay_amd_v1_3.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Msg Type: u8
  index, msg_type = asianext_asianextderivatives_replay_amd_v1_3.msg_type.dissect(buffer, index, packet, parent)

  -- Msg Length: u8
  index, msg_length = asianext_asianextderivatives_replay_amd_v1_3.msg_length.dissect(buffer, index, packet, parent)

  -- Seq No: u32
  index, seq_no = asianext_asianextderivatives_replay_amd_v1_3.seq_no.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
asianext_asianextderivatives_replay_amd_v1_3.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_asianext_asianextderivatives_replay_amd_v1_3.fields.message_header, buffer(offset, 0))
    local index = asianext_asianextderivatives_replay_amd_v1_3.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = asianext_asianextderivatives_replay_amd_v1_3.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return asianext_asianextderivatives_replay_amd_v1_3.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: Aquis Amd Message

asianext_asianextderivatives_replay_amd_v1_3.message = {}

-- Display: Message
asianext_asianextderivatives_replay_amd_v1_3.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
asianext_asianextderivatives_replay_amd_v1_3.message.fields = function(buffer, offset, packet, parent, size_of_message)
  local index = offset

  -- Message Header: Struct of 3 fields
  index, message_header = asianext_asianextderivatives_replay_amd_v1_3.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Msg Type
  local msg_type = buffer(index - 6, 1):uint()

  -- Payload: Runtime Type with 3 branches
  index = asianext_asianextderivatives_replay_amd_v1_3.payload.dissect(buffer, index, packet, parent, msg_type)

  return index
end

-- Dissect: Message
asianext_asianextderivatives_replay_amd_v1_3.message.dissect = function(buffer, offset, packet, parent, size_of_message)
  local index = offset + size_of_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_asianext_asianextderivatives_replay_amd_v1_3.fields.message, buffer(offset, 0))
    local decoded, failure = pcall(asianext_asianextderivatives_replay_amd_v1_3.message.fields, bounded, offset, packet, parent, size_of_message)
    if not decoded then
      undecoded(failure, parent, omi_asianext_asianextderivatives_replay_amd_v1_3.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_asianext_asianextderivatives_replay_amd_v1_3.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end
    tree.set_len(parent, size_of_message)
    local display = asianext_asianextderivatives_replay_amd_v1_3.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(asianext_asianextderivatives_replay_amd_v1_3.message.fields, bounded, offset, packet, parent, size_of_message)
    if not decoded then
      undecoded(failure, parent, omi_asianext_asianextderivatives_replay_amd_v1_3.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_asianext_asianextderivatives_replay_amd_v1_3.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Message
local message_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < asianext_asianextderivatives_replay_amd_v1_3.message_header.size then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- Parse runtime size
  local current = buffer(index + 1, 1):uint()

  -- Check if enough bytes remain
  if remaining < current then
    return -(current - remaining)
  end

  return remaining, current
end

-- ***********************************************************************
-- Packet: Aquis Tcp Packet

asianext_asianextderivatives_replay_amd_v1_3.packet = {}

-- Verify required size of Tcp packet
asianext_asianextderivatives_replay_amd_v1_3.packet.requiredsize = function(buffer)
  return buffer:len() >= asianext_asianextderivatives_replay_amd_v1_3.message_header.size
end

-- Dissect Packet
asianext_asianextderivatives_replay_amd_v1_3.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Message
  local end_of_payload = buffer:len()

  -- Message: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_message = message_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_message < 6 then
      parent:add_proto_expert_info(omi_asianext_asianextderivatives_replay_amd_v1_3.experts.msg_length_too_small, "Message of "..size_of_message.." bytes ends inside its Message Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_message):tvb()
      index = asianext_asianextderivatives_replay_amd_v1_3.message.dissect(frame, index, packet, parent, size_of_message)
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
function omi_asianext_asianextderivatives_replay_amd_v1_3.init()
end

-- Dissector for AsiaNext AsiaNextDerivatives Replay Amd 1.3
function omi_asianext_asianextderivatives_replay_amd_v1_3.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_asianext_asianextderivatives_replay_amd_v1_3.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_asianext_asianextderivatives_replay_amd_v1_3, buffer(), omi_asianext_asianextderivatives_replay_amd_v1_3.description, "("..buffer:len().." Bytes)")
  return asianext_asianextderivatives_replay_amd_v1_3.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
asianext_asianextderivatives_replay_amd_v1_3.packet.fingerprint = function(buffer)
  if buffer:len() < 1 then
    return false
  end

  local msg_type = buffer(0, 1):uint()

  -- Login Message
  if msg_type == 13 then
    return true
  end

  -- Replay Request Message
  if msg_type == 14 then
    return true
  end

  -- Replay Response Message
  if msg_type == 15 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for AsiaNext AsiaNextDerivatives Replay Amd 1.3 (Tcp)
local function omi_asianext_asianextderivatives_replay_amd_v1_3_tcp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not asianext_asianextderivatives_replay_amd_v1_3.packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp packet message dispatch
  if not asianext_asianextderivatives_replay_amd_v1_3.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_asianext_asianextderivatives_replay_amd_v1_3
  omi_asianext_asianextderivatives_replay_amd_v1_3.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for AsiaNext AsiaNextDerivatives Replay Amd 1.3
omi_asianext_asianextderivatives_replay_amd_v1_3:register_heuristic("tcp", omi_asianext_asianextderivatives_replay_amd_v1_3_tcp_heuristic)

-- Register AsiaNext AsiaNextDerivatives Replay Amd 1.3 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_asianext_asianextderivatives_replay_amd_v1_3)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: AsiaNext
--   Version: 1.3
--   Date: Friday, November 6, 2026
--   Specification: AsiaNext-Market-Data-Technical-Specification-v1.3.pdf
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
