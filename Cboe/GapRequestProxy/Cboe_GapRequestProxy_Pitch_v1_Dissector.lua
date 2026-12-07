-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Cboe GapRequestProxy Pitch 1 Protocol
local omi_cboe_gaprequestproxy_pitch_v1 = Proto("Omi.Cboe.GapRequestProxy.Pitch.v1", "Cboe GapRequestProxy Pitch 1")

-- Protocol table
local cboe_gaprequestproxy_pitch_v1 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Cboe GapRequestProxy Pitch 1 Fields
omi_cboe_gaprequestproxy_pitch_v1.fields.count = ProtoField.new("Count", "cboe.gaprequestproxy.pitch.v1.count", ftypes.UINT16, nil, nil, nil, "Count of messages requested.")
omi_cboe_gaprequestproxy_pitch_v1.fields.filler = ProtoField.new("Filler", "cboe.gaprequestproxy.pitch.v1.filler", ftypes.STRING, nil, nil, nil, "(space filled)")
omi_cboe_gaprequestproxy_pitch_v1.fields.gap_response_status = ProtoField.new("Gap Response Status", "cboe.gaprequestproxy.pitch.v1.gapresponsestatus", ftypes.STRING, nil, nil, nil, "Accepted or reason for reject. All non-'A' status codes should be interpreted as a reject.")
omi_cboe_gaprequestproxy_pitch_v1.fields.gap_sequence = ProtoField.new("Gap Sequence", "cboe.gaprequestproxy.pitch.v1.gapsequence", ftypes.UINT32, nil, nil, nil, "Sequence of first message, (lowest sequence in range).")
omi_cboe_gaprequestproxy_pitch_v1.fields.gap_unit = ProtoField.new("Gap Unit", "cboe.gaprequestproxy.pitch.v1.gapunit", ftypes.UINT8, nil, nil, nil, "Unit that the gap is requested for.")
omi_cboe_gaprequestproxy_pitch_v1.fields.length = ProtoField.new("Length", "cboe.gaprequestproxy.pitch.v1.length", ftypes.UINT16, nil, nil, nil, "Length of entire block of messages. Includes this header and Message Count messages to follow")
omi_cboe_gaprequestproxy_pitch_v1.fields.login_response_status = ProtoField.new("Login Response Status", "cboe.gaprequestproxy.pitch.v1.loginresponsestatus", ftypes.STRING, nil, nil, nil, "Accepted or reason for reject.")
omi_cboe_gaprequestproxy_pitch_v1.fields.message_count = ProtoField.new("Message Count", "cboe.gaprequestproxy.pitch.v1.messagecount", ftypes.UINT8, nil, nil, nil, "Number of messages to follow this header")
omi_cboe_gaprequestproxy_pitch_v1.fields.message_length = ProtoField.new("Message Length", "cboe.gaprequestproxy.pitch.v1.messagelength", ftypes.UINT8, nil, nil, nil, "Current Pitch message length")
omi_cboe_gaprequestproxy_pitch_v1.fields.message_type = ProtoField.new("Message Type", "cboe.gaprequestproxy.pitch.v1.messagetype", ftypes.UINT8, nil, nil, nil, "Code identifying this message type")
omi_cboe_gaprequestproxy_pitch_v1.fields.password = ProtoField.new("Password", "cboe.gaprequestproxy.pitch.v1.password", ftypes.STRING, nil, nil, nil, "Password supplied by Cboe.")
omi_cboe_gaprequestproxy_pitch_v1.fields.sequence = ProtoField.new("Sequence", "cboe.gaprequestproxy.pitch.v1.sequence", ftypes.UINT32, nil, nil, nil, "Sequence Number of the first message to follow this header")
omi_cboe_gaprequestproxy_pitch_v1.fields.session_sub_id = ProtoField.new("Session Sub Id", "cboe.gaprequestproxy.pitch.v1.sessionsubid", ftypes.STRING, nil, nil, nil, "SessionSubId supplied by Cboe.")
omi_cboe_gaprequestproxy_pitch_v1.fields.unit = ProtoField.new("Unit", "cboe.gaprequestproxy.pitch.v1.unit", ftypes.UINT8, nil, nil, nil, "Unit that applies to messages included in this header")
omi_cboe_gaprequestproxy_pitch_v1.fields.username = ProtoField.new("Username", "cboe.gaprequestproxy.pitch.v1.username", ftypes.STRING, nil, nil, nil, "Username supplied by Cboe.")

-- Cboe GapRequestProxy Pitch 1 Framing
omi_cboe_gaprequestproxy_pitch_v1.fields.message = ProtoField.new("Message", "cboe.gaprequestproxy.pitch.v1.message", ftypes.STRING)
omi_cboe_gaprequestproxy_pitch_v1.fields.message_header = ProtoField.new("Message Header", "cboe.gaprequestproxy.pitch.v1.messageheader", ftypes.STRING)
omi_cboe_gaprequestproxy_pitch_v1.fields.packet = ProtoField.new("Packet", "cboe.gaprequestproxy.pitch.v1.packet", ftypes.STRING, nil, nil, nil, "Pitch Tcp Packet")
omi_cboe_gaprequestproxy_pitch_v1.fields.packet_header = ProtoField.new("Packet Header", "cboe.gaprequestproxy.pitch.v1.packetheader", ftypes.STRING)

-- Cboe GapRequestProxy 1 Application Messages
omi_cboe_gaprequestproxy_pitch_v1.fields.gap_request_message = ProtoField.new("Gap Request Message", "cboe.gaprequestproxy.pitch.v1.gaprequestmessage", ftypes.STRING, nil, nil, nil, "The Gap Request message is used by a user's process to request retransmission of a sequenced message (or messages) by one of Cboe's gap servers.")
omi_cboe_gaprequestproxy_pitch_v1.fields.gap_response_message = ProtoField.new("Gap Response Message", "cboe.gaprequestproxy.pitch.v1.gapresponsemessage", ftypes.STRING, nil, nil, nil, "The Gap Response message is sent by the Gap Request Proxy in response to a Gap Request message. The Unit and Sequence fields will match the values supplied in the Gap Request message. A Gap Response message, with a Status of Accepted or reason for failure, will be sent for each Gap Request message received by the Gap Request Proxy.")
omi_cboe_gaprequestproxy_pitch_v1.fields.login_message = ProtoField.new("Login Message", "cboe.gaprequestproxy.pitch.v1.loginmessage", ftypes.STRING, nil, nil, nil, "The Login message is the first message sent to the Gap Request Proxy by a user's process after the connection is established. Failure to login before sending any other message type will result in the connection being dropped by the Gap Request Proxy.")
omi_cboe_gaprequestproxy_pitch_v1.fields.login_response_message = ProtoField.new("Login Response Message", "cboe.gaprequestproxy.pitch.v1.loginresponsemessage", ftypes.STRING, nil, nil, nil, "The Login Response message is sent by the Gap Request Proxy to a user's process in response to a Login message. The status field is used to reflect an accepted login or the reason the session was not accepted. If login fails, the connection will be dropped after the Login Response message is sent.")

-- Cboe GapRequestProxy Pitch 1 Generated Fields
omi_cboe_gaprequestproxy_pitch_v1.fields.message_index = ProtoField.new("Message Index", "cboe.gaprequestproxy.pitch.v1.messageindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_cboe_gaprequestproxy_pitch_v1.experts.length_too_small = ProtoExpert.new("cboe.gaprequestproxy.pitch.v1.lengthtoosmall", "Length too small to reach the end of its Packet Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Cboe GapRequestProxy Pitch 1 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.indexes = true

-- Register Cboe GapRequestProxy Pitch 1 Show Options
omi_cboe_gaprequestproxy_pitch_v1.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_cboe_gaprequestproxy_pitch_v1.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_cboe_gaprequestproxy_pitch_v1.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_cboe_gaprequestproxy_pitch_v1.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

-- Handle changed preferences
function omi_cboe_gaprequestproxy_pitch_v1.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_cboe_gaprequestproxy_pitch_v1.prefs.show_application_messages then
    show.application_messages = omi_cboe_gaprequestproxy_pitch_v1.prefs.show_application_messages
  end
  if show.headers ~= omi_cboe_gaprequestproxy_pitch_v1.prefs.show_headers then
    show.headers = omi_cboe_gaprequestproxy_pitch_v1.prefs.show_headers
  end
  if show.structs ~= omi_cboe_gaprequestproxy_pitch_v1.prefs.show_structs then
    show.structs = omi_cboe_gaprequestproxy_pitch_v1.prefs.show_structs
  end
  if show.indexes ~= omi_cboe_gaprequestproxy_pitch_v1.prefs.show_indexes then
    show.indexes = omi_cboe_gaprequestproxy_pitch_v1.prefs.show_indexes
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


-----------------------------------------------------------------------
-- Cboe GapRequestProxy Pitch 1 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Count: Count of messages requested.

cboe_gaprequestproxy_pitch_v1.count = {}

-- Size: Count
cboe_gaprequestproxy_pitch_v1.count.size = 2

-- Parse: Count
cboe_gaprequestproxy_pitch_v1.count.parse = TvbRange.le_uint

-- Display: Count
cboe_gaprequestproxy_pitch_v1.count.display = function(value)
  return "Count: "..value
end

-- Dissect: Count
cboe_gaprequestproxy_pitch_v1.count.dissect = function(buffer, offset, packet, parent)
  local length = cboe_gaprequestproxy_pitch_v1.count.size
  local range = buffer(offset, length)
  local value = cboe_gaprequestproxy_pitch_v1.count.parse(range)
  local display = cboe_gaprequestproxy_pitch_v1.count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_gaprequestproxy_pitch_v1.fields.count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Filler: (space filled)

cboe_gaprequestproxy_pitch_v1.filler = {}

-- Size: Filler
cboe_gaprequestproxy_pitch_v1.filler.size = 2

-- Display: Filler
cboe_gaprequestproxy_pitch_v1.filler.display = function(value)
  return "Filler: "..value
end

-- Dissect: Filler
cboe_gaprequestproxy_pitch_v1.filler.dissect = function(buffer, offset, packet, parent)
  local length = cboe_gaprequestproxy_pitch_v1.filler.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_gaprequestproxy_pitch_v1.filler.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_gaprequestproxy_pitch_v1.fields.filler, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Gap Response Status: Accepted or reason for reject. All non-'A' status codes should be
-- interpreted as a reject.

cboe_gaprequestproxy_pitch_v1.gap_response_status = {}

-- Size: Gap Response Status
cboe_gaprequestproxy_pitch_v1.gap_response_status.size = 1

-- Parse: Gap Response Status
cboe_gaprequestproxy_pitch_v1.gap_response_status.parse = TvbRange.string

-- Display: Gap Response Status
cboe_gaprequestproxy_pitch_v1.gap_response_status.labels = {
  ["A"] = "Gap Response Status: Accepted (A)",
  ["O"] = "Gap Response Status: Out Of Range Ahead Of Sequence Or Too Far Behind (O)",
  ["D"] = "Gap Response Status: Daily Gap Request Allocation Exhausted (D)",
  ["M"] = "Gap Response Status: Minute Gap Request Allocation Exhausted (M)",
  ["S"] = "Gap Response Status: Second Gap Request Allocation Exhausted (S)",
  ["C"] = "Gap Response Status: Count Request Limit For One Gap Request Exceeded (C)",
  ["I"] = "Gap Response Status: Invalid Unit Specified In Request (I)",
  ["U"] = "Gap Response Status: Unit Is Currently Unavailable (U)",
}

cboe_gaprequestproxy_pitch_v1.gap_response_status.display = function(value)
  return cboe_gaprequestproxy_pitch_v1.gap_response_status.labels[value] or "Gap Response Status: Unknown("..value..")"
end

-- Dissect: Gap Response Status
cboe_gaprequestproxy_pitch_v1.gap_response_status.dissect = function(buffer, offset, packet, parent)
  local length = cboe_gaprequestproxy_pitch_v1.gap_response_status.size
  local range = buffer(offset, length)
  local value = cboe_gaprequestproxy_pitch_v1.gap_response_status.parse(range)
  local display = cboe_gaprequestproxy_pitch_v1.gap_response_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_gaprequestproxy_pitch_v1.fields.gap_response_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Gap Sequence: Sequence of first message, (lowest sequence in range).

cboe_gaprequestproxy_pitch_v1.gap_sequence = {}

-- Size: Gap Sequence
cboe_gaprequestproxy_pitch_v1.gap_sequence.size = 4

-- Parse: Gap Sequence
cboe_gaprequestproxy_pitch_v1.gap_sequence.parse = TvbRange.le_uint

-- Display: Gap Sequence
cboe_gaprequestproxy_pitch_v1.gap_sequence.display = function(value)
  return "Gap Sequence: "..value
end

-- Dissect: Gap Sequence
cboe_gaprequestproxy_pitch_v1.gap_sequence.dissect = function(buffer, offset, packet, parent)
  local length = cboe_gaprequestproxy_pitch_v1.gap_sequence.size
  local range = buffer(offset, length)
  local value = cboe_gaprequestproxy_pitch_v1.gap_sequence.parse(range)
  local display = cboe_gaprequestproxy_pitch_v1.gap_sequence.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_gaprequestproxy_pitch_v1.fields.gap_sequence, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Gap Unit: Unit that the gap is requested for.

cboe_gaprequestproxy_pitch_v1.gap_unit = {}

-- Size: Gap Unit
cboe_gaprequestproxy_pitch_v1.gap_unit.size = 1

-- Parse: Gap Unit
cboe_gaprequestproxy_pitch_v1.gap_unit.parse = TvbRange.uint

-- Display: Gap Unit
cboe_gaprequestproxy_pitch_v1.gap_unit.display = function(value)
  return "Gap Unit: "..value
end

-- Dissect: Gap Unit
cboe_gaprequestproxy_pitch_v1.gap_unit.dissect = function(buffer, offset, packet, parent)
  local length = cboe_gaprequestproxy_pitch_v1.gap_unit.size
  local range = buffer(offset, length)
  local value = cboe_gaprequestproxy_pitch_v1.gap_unit.parse(range)
  local display = cboe_gaprequestproxy_pitch_v1.gap_unit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_gaprequestproxy_pitch_v1.fields.gap_unit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Length: Length of entire block of messages. Includes this header and Message Count messages to
-- follow

cboe_gaprequestproxy_pitch_v1.length = {}

-- Size: Length
cboe_gaprequestproxy_pitch_v1.length.size = 2

-- Parse: Length
cboe_gaprequestproxy_pitch_v1.length.parse = TvbRange.le_uint

-- Display: Length
cboe_gaprequestproxy_pitch_v1.length.display = function(value)
  return "Length: "..value
end

-- Dissect: Length
cboe_gaprequestproxy_pitch_v1.length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_gaprequestproxy_pitch_v1.length.size
  local range = buffer(offset, length)
  local value = cboe_gaprequestproxy_pitch_v1.length.parse(range)
  local display = cboe_gaprequestproxy_pitch_v1.length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_gaprequestproxy_pitch_v1.fields.length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Login Response Status: Accepted or reason for reject.

cboe_gaprequestproxy_pitch_v1.login_response_status = {}

-- Size: Login Response Status
cboe_gaprequestproxy_pitch_v1.login_response_status.size = 1

-- Parse: Login Response Status
cboe_gaprequestproxy_pitch_v1.login_response_status.parse = TvbRange.string

-- Display: Login Response Status
cboe_gaprequestproxy_pitch_v1.login_response_status.labels = {
  ["A"] = "Login Response Status: Login Accepted (A)",
  ["N"] = "Login Response Status: Not Authorized Invalid Username Password (N)",
  ["B"] = "Login Response Status: Session In Use (B)",
  ["S"] = "Login Response Status: Invalid Session (S)",
}

cboe_gaprequestproxy_pitch_v1.login_response_status.display = function(value)
  return cboe_gaprequestproxy_pitch_v1.login_response_status.labels[value] or "Login Response Status: Unknown("..value..")"
end

-- Dissect: Login Response Status
cboe_gaprequestproxy_pitch_v1.login_response_status.dissect = function(buffer, offset, packet, parent)
  local length = cboe_gaprequestproxy_pitch_v1.login_response_status.size
  local range = buffer(offset, length)
  local value = cboe_gaprequestproxy_pitch_v1.login_response_status.parse(range)
  local display = cboe_gaprequestproxy_pitch_v1.login_response_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_gaprequestproxy_pitch_v1.fields.login_response_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages to follow this header

cboe_gaprequestproxy_pitch_v1.message_count = {}

-- Size: Message Count
cboe_gaprequestproxy_pitch_v1.message_count.size = 1

-- Parse: Message Count
cboe_gaprequestproxy_pitch_v1.message_count.parse = TvbRange.uint

-- Display: Message Count
cboe_gaprequestproxy_pitch_v1.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
cboe_gaprequestproxy_pitch_v1.message_count.dissect = function(buffer, offset, packet, parent)
  local length = cboe_gaprequestproxy_pitch_v1.message_count.size
  local range = buffer(offset, length)
  local value = cboe_gaprequestproxy_pitch_v1.message_count.parse(range)
  local display = cboe_gaprequestproxy_pitch_v1.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_gaprequestproxy_pitch_v1.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Current Pitch message length

cboe_gaprequestproxy_pitch_v1.message_length = {}

-- Size: Message Length
cboe_gaprequestproxy_pitch_v1.message_length.size = 1

-- Parse: Message Length
cboe_gaprequestproxy_pitch_v1.message_length.parse = TvbRange.uint

-- Display: Message Length
cboe_gaprequestproxy_pitch_v1.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
cboe_gaprequestproxy_pitch_v1.message_length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_gaprequestproxy_pitch_v1.message_length.size
  local range = buffer(offset, length)
  local value = cboe_gaprequestproxy_pitch_v1.message_length.parse(range)
  local display = cboe_gaprequestproxy_pitch_v1.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_gaprequestproxy_pitch_v1.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

cboe_gaprequestproxy_pitch_v1.message_type = {}

-- Size: Message Type
cboe_gaprequestproxy_pitch_v1.message_type.size = 1

-- Parse: Message Type
cboe_gaprequestproxy_pitch_v1.message_type.parse = TvbRange.uint

-- Display: Message Type
cboe_gaprequestproxy_pitch_v1.message_type.display = function(value)
  if value == 0x01 then
    return "Message Type: Login Message (0x01)"
  end
  if value == 0x02 then
    return "Message Type: Login Response Message (0x02)"
  end
  if value == 0x03 then
    return "Message Type: Gap Request Message (0x03)"
  end
  if value == 0x04 then
    return "Message Type: Gap Response Message (0x04)"
  end

  return "Message Type: Unknown("..string.format("0x%02X", value)..")"
end

-- Dissect: Message Type
cboe_gaprequestproxy_pitch_v1.message_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_gaprequestproxy_pitch_v1.message_type.size
  local range = buffer(offset, length)
  local value = cboe_gaprequestproxy_pitch_v1.message_type.parse(range)
  local display = cboe_gaprequestproxy_pitch_v1.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_gaprequestproxy_pitch_v1.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Password: Password supplied by Cboe.

cboe_gaprequestproxy_pitch_v1.password = {}

-- Size: Password
cboe_gaprequestproxy_pitch_v1.password.size = 10

-- Display: Password
cboe_gaprequestproxy_pitch_v1.password.display = function(value)
  return "Password: "..value
end

-- Dissect: Password
cboe_gaprequestproxy_pitch_v1.password.dissect = function(buffer, offset, packet, parent)
  local length = cboe_gaprequestproxy_pitch_v1.password.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_gaprequestproxy_pitch_v1.password.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_gaprequestproxy_pitch_v1.fields.password, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence: Sequence Number of the first message to follow this header

cboe_gaprequestproxy_pitch_v1.sequence = {}

-- Size: Sequence
cboe_gaprequestproxy_pitch_v1.sequence.size = 4

-- Parse: Sequence
cboe_gaprequestproxy_pitch_v1.sequence.parse = TvbRange.le_uint

-- Display: Sequence
cboe_gaprequestproxy_pitch_v1.sequence.display = function(value)
  return "Sequence: "..value
end

-- Dissect: Sequence
cboe_gaprequestproxy_pitch_v1.sequence.dissect = function(buffer, offset, packet, parent)
  local length = cboe_gaprequestproxy_pitch_v1.sequence.size
  local range = buffer(offset, length)
  local value = cboe_gaprequestproxy_pitch_v1.sequence.parse(range)
  local display = cboe_gaprequestproxy_pitch_v1.sequence.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_gaprequestproxy_pitch_v1.fields.sequence, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Sub Id: SessionSubId supplied by Cboe.

cboe_gaprequestproxy_pitch_v1.session_sub_id = {}

-- Size: Session Sub Id
cboe_gaprequestproxy_pitch_v1.session_sub_id.size = 4

-- Display: Session Sub Id
cboe_gaprequestproxy_pitch_v1.session_sub_id.display = function(value)
  return "Session Sub Id: "..value
end

-- Dissect: Session Sub Id
cboe_gaprequestproxy_pitch_v1.session_sub_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_gaprequestproxy_pitch_v1.session_sub_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_gaprequestproxy_pitch_v1.session_sub_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_gaprequestproxy_pitch_v1.fields.session_sub_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unit: Unit that applies to messages included in this header

cboe_gaprequestproxy_pitch_v1.unit = {}

-- Size: Unit
cboe_gaprequestproxy_pitch_v1.unit.size = 1

-- Parse: Unit
cboe_gaprequestproxy_pitch_v1.unit.parse = TvbRange.uint

-- Display: Unit
cboe_gaprequestproxy_pitch_v1.unit.display = function(value)
  return "Unit: "..value
end

-- Dissect: Unit
cboe_gaprequestproxy_pitch_v1.unit.dissect = function(buffer, offset, packet, parent)
  local length = cboe_gaprequestproxy_pitch_v1.unit.size
  local range = buffer(offset, length)
  local value = cboe_gaprequestproxy_pitch_v1.unit.parse(range)
  local display = cboe_gaprequestproxy_pitch_v1.unit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_gaprequestproxy_pitch_v1.fields.unit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Username: Username supplied by Cboe.

cboe_gaprequestproxy_pitch_v1.username = {}

-- Size: Username
cboe_gaprequestproxy_pitch_v1.username.size = 4

-- Display: Username
cboe_gaprequestproxy_pitch_v1.username.display = function(value)
  return "Username: "..value
end

-- Dissect: Username
cboe_gaprequestproxy_pitch_v1.username.dissect = function(buffer, offset, packet, parent)
  local length = cboe_gaprequestproxy_pitch_v1.username.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_gaprequestproxy_pitch_v1.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_gaprequestproxy_pitch_v1.fields.username, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Cboe GapRequestProxy Pitch 1
-----------------------------------------------------------------------

-- ***********************************************************************
-- Gap Response Message: The Gap Response message is sent by the Gap Request Proxy in response to a
-- Gap Request message. The Unit and Sequence fields will match the values supplied in the Gap
-- Request message. A Gap Response message, with a Status of Accepted or reason for failure, will be
-- sent for each Gap Request message received by the Gap Request Proxy.

cboe_gaprequestproxy_pitch_v1.gap_response_message = {}

-- Size: Gap Response Message
cboe_gaprequestproxy_pitch_v1.gap_response_message.size =
  cboe_gaprequestproxy_pitch_v1.gap_unit.size + 
  cboe_gaprequestproxy_pitch_v1.gap_sequence.size + 
  cboe_gaprequestproxy_pitch_v1.count.size + 
  cboe_gaprequestproxy_pitch_v1.gap_response_status.size

-- Display: Gap Response Message
cboe_gaprequestproxy_pitch_v1.gap_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Gap Response Message
cboe_gaprequestproxy_pitch_v1.gap_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Gap Unit: Binary
  index, gap_unit = cboe_gaprequestproxy_pitch_v1.gap_unit.dissect(buffer, index, packet, parent)

  -- Gap Sequence: Binary
  index, gap_sequence = cboe_gaprequestproxy_pitch_v1.gap_sequence.dissect(buffer, index, packet, parent)

  -- Count: Binary
  index, count = cboe_gaprequestproxy_pitch_v1.count.dissect(buffer, index, packet, parent)

  -- Gap Response Status: Alphanumeric
  index, gap_response_status = cboe_gaprequestproxy_pitch_v1.gap_response_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Gap Response Message
cboe_gaprequestproxy_pitch_v1.gap_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_gaprequestproxy_pitch_v1.fields.gap_response_message, buffer(offset, 0))
    local index = cboe_gaprequestproxy_pitch_v1.gap_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_gaprequestproxy_pitch_v1.gap_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_gaprequestproxy_pitch_v1.gap_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Gap Request Message: The Gap Request message is used by a user's process to request
-- retransmission of a sequenced message (or messages) by one of Cboe's gap servers.

cboe_gaprequestproxy_pitch_v1.gap_request_message = {}

-- Size: Gap Request Message
cboe_gaprequestproxy_pitch_v1.gap_request_message.size =
  cboe_gaprequestproxy_pitch_v1.gap_unit.size + 
  cboe_gaprequestproxy_pitch_v1.gap_sequence.size + 
  cboe_gaprequestproxy_pitch_v1.count.size

-- Display: Gap Request Message
cboe_gaprequestproxy_pitch_v1.gap_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Gap Request Message
cboe_gaprequestproxy_pitch_v1.gap_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Gap Unit: Binary
  index, gap_unit = cboe_gaprequestproxy_pitch_v1.gap_unit.dissect(buffer, index, packet, parent)

  -- Gap Sequence: Binary
  index, gap_sequence = cboe_gaprequestproxy_pitch_v1.gap_sequence.dissect(buffer, index, packet, parent)

  -- Count: Binary
  index, count = cboe_gaprequestproxy_pitch_v1.count.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Gap Request Message
cboe_gaprequestproxy_pitch_v1.gap_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_gaprequestproxy_pitch_v1.fields.gap_request_message, buffer(offset, 0))
    local index = cboe_gaprequestproxy_pitch_v1.gap_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_gaprequestproxy_pitch_v1.gap_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_gaprequestproxy_pitch_v1.gap_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Response Message: The Login Response message is sent by the Gap Request Proxy to a user's
-- process in response to a Login message. The status field is used to reflect an accepted login or
-- the reason the session was not accepted. If login fails, the connection will be dropped after the
-- Login Response message is sent.

cboe_gaprequestproxy_pitch_v1.login_response_message = {}

-- Size: Login Response Message
cboe_gaprequestproxy_pitch_v1.login_response_message.size =
  cboe_gaprequestproxy_pitch_v1.login_response_status.size

-- Display: Login Response Message
cboe_gaprequestproxy_pitch_v1.login_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Response Message
cboe_gaprequestproxy_pitch_v1.login_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Login Response Status: Alphanumeric
  index, login_response_status = cboe_gaprequestproxy_pitch_v1.login_response_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Response Message
cboe_gaprequestproxy_pitch_v1.login_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_gaprequestproxy_pitch_v1.fields.login_response_message, buffer(offset, 0))
    local index = cboe_gaprequestproxy_pitch_v1.login_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_gaprequestproxy_pitch_v1.login_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_gaprequestproxy_pitch_v1.login_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Message: The Login message is the first message sent to the Gap Request Proxy by a user's
-- process after the connection is established. Failure to login before sending any other message
-- type will result in the connection being dropped by the Gap Request Proxy.

cboe_gaprequestproxy_pitch_v1.login_message = {}

-- Size: Login Message
cboe_gaprequestproxy_pitch_v1.login_message.size =
  cboe_gaprequestproxy_pitch_v1.session_sub_id.size + 
  cboe_gaprequestproxy_pitch_v1.username.size + 
  cboe_gaprequestproxy_pitch_v1.filler.size + 
  cboe_gaprequestproxy_pitch_v1.password.size

-- Display: Login Message
cboe_gaprequestproxy_pitch_v1.login_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Message
cboe_gaprequestproxy_pitch_v1.login_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Sub Id: Alphanumeric
  index, session_sub_id = cboe_gaprequestproxy_pitch_v1.session_sub_id.dissect(buffer, index, packet, parent)

  -- Username: Alphanumeric
  index, username = cboe_gaprequestproxy_pitch_v1.username.dissect(buffer, index, packet, parent)

  -- Filler: Alphanumeric
  index, filler = cboe_gaprequestproxy_pitch_v1.filler.dissect(buffer, index, packet, parent)

  -- Password: Alphanumeric
  index, password = cboe_gaprequestproxy_pitch_v1.password.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Message
cboe_gaprequestproxy_pitch_v1.login_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_gaprequestproxy_pitch_v1.fields.login_message, buffer(offset, 0))
    local index = cboe_gaprequestproxy_pitch_v1.login_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_gaprequestproxy_pitch_v1.login_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_gaprequestproxy_pitch_v1.login_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

cboe_gaprequestproxy_pitch_v1.payload = {}

-- Dissect: Payload
cboe_gaprequestproxy_pitch_v1.payload.dissect = function(buffer, offset, packet, parent, message_type)
  -- Dissect Login Message
  if message_type == 0x01 then
    return cboe_gaprequestproxy_pitch_v1.login_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Login Response Message
  if message_type == 0x02 then
    return cboe_gaprequestproxy_pitch_v1.login_response_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Gap Request Message
  if message_type == 0x03 then
    return cboe_gaprequestproxy_pitch_v1.gap_request_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Gap Response Message
  if message_type == 0x04 then
    return cboe_gaprequestproxy_pitch_v1.gap_response_message.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header

cboe_gaprequestproxy_pitch_v1.message_header = {}

-- Size: Message Header
cboe_gaprequestproxy_pitch_v1.message_header.size =
  cboe_gaprequestproxy_pitch_v1.message_length.size + 
  cboe_gaprequestproxy_pitch_v1.message_type.size

-- Display: Message Header
cboe_gaprequestproxy_pitch_v1.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
cboe_gaprequestproxy_pitch_v1.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 1 Byte Unsigned Fixed Width Integer
  index, message_length = cboe_gaprequestproxy_pitch_v1.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Unsigned Fixed Width Integer Enum with 4 values
  index, message_type = cboe_gaprequestproxy_pitch_v1.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
cboe_gaprequestproxy_pitch_v1.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_gaprequestproxy_pitch_v1.fields.message_header, buffer(offset, 0))
    local index = cboe_gaprequestproxy_pitch_v1.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_gaprequestproxy_pitch_v1.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_gaprequestproxy_pitch_v1.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message

cboe_gaprequestproxy_pitch_v1.message = {}

-- Read runtime size of: Message
cboe_gaprequestproxy_pitch_v1.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 1):uint()

  return message_length
end

-- Display: Message
cboe_gaprequestproxy_pitch_v1.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
cboe_gaprequestproxy_pitch_v1.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_gaprequestproxy_pitch_v1.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = cboe_gaprequestproxy_pitch_v1.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):uint()

  -- Payload: Runtime Type with 4 branches
  index = cboe_gaprequestproxy_pitch_v1.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
cboe_gaprequestproxy_pitch_v1.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = cboe_gaprequestproxy_pitch_v1.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_cboe_gaprequestproxy_pitch_v1.fields.message, buffer(offset, 0))
    local current = cboe_gaprequestproxy_pitch_v1.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = cboe_gaprequestproxy_pitch_v1.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    cboe_gaprequestproxy_pitch_v1.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- Heartbeat: Cboe Pitch heartbeat packet

cboe_gaprequestproxy_pitch_v1.heartbeat = {}

-- Display: Heartbeat
cboe_gaprequestproxy_pitch_v1.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
cboe_gaprequestproxy_pitch_v1.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = cboe_gaprequestproxy_pitch_v1.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Messages: Branch

cboe_gaprequestproxy_pitch_v1.messages = {}

-- Dispatch: Messages
cboe_gaprequestproxy_pitch_v1.messages.dispatch = {
  [0] = cboe_gaprequestproxy_pitch_v1.heartbeat.dissect,
}

-- Dissect: Messages
cboe_gaprequestproxy_pitch_v1.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = cboe_gaprequestproxy_pitch_v1.messages.dispatch[message_count]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Repeating: Message
  for message_index = 1, message_count do

    -- Dependency element: Message Length
    local message_length = buffer(offset, 1):uint()

    -- Message: Struct of 2 fields
    offset = cboe_gaprequestproxy_pitch_v1.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-- ***********************************************************************
-- Packet Header

cboe_gaprequestproxy_pitch_v1.packet_header = {}

-- Size: Packet Header
cboe_gaprequestproxy_pitch_v1.packet_header.size =
  cboe_gaprequestproxy_pitch_v1.length.size + 
  cboe_gaprequestproxy_pitch_v1.message_count.size + 
  cboe_gaprequestproxy_pitch_v1.unit.size + 
  cboe_gaprequestproxy_pitch_v1.sequence.size

-- Display: Packet Header
cboe_gaprequestproxy_pitch_v1.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
cboe_gaprequestproxy_pitch_v1.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Length: 2 Byte Unsigned Fixed Width Integer
  index, length = cboe_gaprequestproxy_pitch_v1.length.dissect(buffer, index, packet, parent)

  -- Message Count: 1 Byte Unsigned Fixed Width Integer
  index, message_count = cboe_gaprequestproxy_pitch_v1.message_count.dissect(buffer, index, packet, parent)

  -- Unit: 1 Byte Unsigned Fixed Width Integer
  index, unit = cboe_gaprequestproxy_pitch_v1.unit.dissect(buffer, index, packet, parent)

  -- Sequence: 4 Byte Unsigned Fixed Width Integer
  index, sequence = cboe_gaprequestproxy_pitch_v1.sequence.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Packet Header
cboe_gaprequestproxy_pitch_v1.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_gaprequestproxy_pitch_v1.fields.packet_header, buffer(offset, 0))
    local index = cboe_gaprequestproxy_pitch_v1.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_gaprequestproxy_pitch_v1.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_gaprequestproxy_pitch_v1.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Pitch Tcp Packet

cboe_gaprequestproxy_pitch_v1.packet = {}

-- Verify required size of Tcp packet
cboe_gaprequestproxy_pitch_v1.packet.requiredsize = function(buffer)
  return buffer:len() >= cboe_gaprequestproxy_pitch_v1.packet_header.size
end

-- Dissect Packet
cboe_gaprequestproxy_pitch_v1.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Packet Header: Struct of 4 fields
  index, packet_header = cboe_gaprequestproxy_pitch_v1.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 6, 1):uint()

  -- Messages: Runtime Type with 2 branches
  index = cboe_gaprequestproxy_pitch_v1.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_cboe_gaprequestproxy_pitch_v1.init()
end

-- Dissector for Cboe GapRequestProxy Pitch 1
function omi_cboe_gaprequestproxy_pitch_v1.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_cboe_gaprequestproxy_pitch_v1.name

  local length = buffer:len()
  local index = 0

  -- Dissect each message the segment carries
  while index < length do
    local remaining = length - index

    -- The message length lives in the header: wait for the header before reading it
    if remaining < cboe_gaprequestproxy_pitch_v1.packet_header.size then
      packet.desegment_offset = index
      packet.desegment_len = DESEGMENT_ONE_MORE_SEGMENT
      return length
    end

    local size = buffer(index, 2):le_uint()
    -- Stop where the size cannot hold what it is read from: no message after it can be found
    if size < 8 then
      parent:add_proto_expert_info(omi_cboe_gaprequestproxy_pitch_v1.experts.length_too_small, "Packet of "..size.." bytes ends inside its Packet Header")
      return length
    end

    -- A message split across segments: ask TCP for exactly the bytes still missing
    if remaining < size then
      packet.desegment_offset = index
      packet.desegment_len = size - remaining
      return length
    end

    local protocol = tree.add(parent, omi_cboe_gaprequestproxy_pitch_v1, buffer(index, size), omi_cboe_gaprequestproxy_pitch_v1.description, "("..size.." Bytes)")
    cboe_gaprequestproxy_pitch_v1.packet.dissect(buffer(index, size):tvb(), packet, protocol)
    tree.set_len(protocol, size)
    index = index + size
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Cboe GapRequestProxy Pitch 1 (Tcp)
local function omi_cboe_gaprequestproxy_pitch_v1_tcp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not cboe_gaprequestproxy_pitch_v1.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_cboe_gaprequestproxy_pitch_v1
  omi_cboe_gaprequestproxy_pitch_v1.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Cboe GapRequestProxy Pitch 1
omi_cboe_gaprequestproxy_pitch_v1:register_heuristic("tcp", omi_cboe_gaprequestproxy_pitch_v1_tcp_heuristic)

-- Register Cboe GapRequestProxy Pitch 1 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_cboe_gaprequestproxy_pitch_v1)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Chicago Board Options Exchange
--   Version: 1
--   Date: Wednesday, April 1, 2026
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
