-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Cboe NeoEquities SpinServer Pitch 1.0.13 Protocol
local omi_cboe_neoequities_spinserver_pitch_v1_0_13 = Proto("Omi.Cboe.NeoEquities.SpinServer.Pitch.v1.0.13", "Cboe NeoEquities SpinServer Pitch 1.0.13")

-- Protocol table
local cboe_neoequities_spinserver_pitch_v1_0_13 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Cboe NeoEquities SpinServer Pitch 1.0.13 Fields
omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.filler = ProtoField.new("Filler", "cboe.neoequities.spinserver.pitch.v1.0.13.filler", ftypes.STRING, nil, nil, nil, "(space filled).")
omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.instrument_count = ProtoField.new("Instrument Count", "cboe.neoequities.spinserver.pitch.v1.0.13.instrumentcount", ftypes.UINT32, nil, nil, nil, "Number of Instrument Directory messages which will be contained in this spin.")
omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.length = ProtoField.new("Length", "cboe.neoequities.spinserver.pitch.v1.0.13.length", ftypes.UINT16, nil, nil, nil, "Length of entire block of messages. Includes this header and Message Count messages to follow")
omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.message_count = ProtoField.new("Message Count", "cboe.neoequities.spinserver.pitch.v1.0.13.messagecount", ftypes.UINT8, nil, nil, nil, "Number of messages to follow this header")
omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.message_length = ProtoField.new("Message Length", "cboe.neoequities.spinserver.pitch.v1.0.13.messagelength", ftypes.UINT8, nil, nil, nil, "Current Pitch message length")
omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.message_type = ProtoField.new("Message Type", "cboe.neoequities.spinserver.pitch.v1.0.13.messagetype", ftypes.UINT8, nil, nil, nil, "Code identifying this message type")
omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.order_count = ProtoField.new("Order Count", "cboe.neoequities.spinserver.pitch.v1.0.13.ordercount", ftypes.UINT32, nil, nil, nil, "Number of Add Order and Single Side Update messages which will be contained in this spin.")
omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.password = ProtoField.new("Password", "cboe.neoequities.spinserver.pitch.v1.0.13.password", ftypes.STRING, nil, nil, nil, "Password supplied by Cboe Canada.")
omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.sequence = ProtoField.new("Sequence", "cboe.neoequities.spinserver.pitch.v1.0.13.sequence", ftypes.UINT32, nil, nil, nil, "Spin is available which is current through this sequence number.")
omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.session_sub_id = ProtoField.new("Session Sub Id", "cboe.neoequities.spinserver.pitch.v1.0.13.sessionsubid", ftypes.STRING, nil, nil, nil, "SessionSubId supplied by Cboe Canada.")
omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.status = ProtoField.new("Status", "cboe.neoequities.spinserver.pitch.v1.0.13.status", ftypes.STRING, nil, nil, nil, "Accepted or reason for reject.")
omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.trade_count = ProtoField.new("Trade Count", "cboe.neoequities.spinserver.pitch.v1.0.13.tradecount", ftypes.UINT64, nil, nil, nil, "Number of Trade, Trade Break, and Trade Correction messages which will be contained in this spin.")
omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.unit = ProtoField.new("Unit", "cboe.neoequities.spinserver.pitch.v1.0.13.unit", ftypes.UINT8, nil, nil, nil, "Unit that applies to messages included in this header")
omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.username = ProtoField.new("Username", "cboe.neoequities.spinserver.pitch.v1.0.13.username", ftypes.STRING, nil, nil, nil, "Username supplied by Cboe Canada.")

-- Cboe NeoEquities SpinServer Pitch 1.0.13 Framing
omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.message = ProtoField.new("Message", "cboe.neoequities.spinserver.pitch.v1.0.13.message", ftypes.STRING)
omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.message_header = ProtoField.new("Message Header", "cboe.neoequities.spinserver.pitch.v1.0.13.messageheader", ftypes.STRING)
omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.packet = ProtoField.new("Packet", "cboe.neoequities.spinserver.pitch.v1.0.13.packet", ftypes.STRING, nil, nil, nil, "Pitch Tcp Packet")
omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.packet_header = ProtoField.new("Packet Header", "cboe.neoequities.spinserver.pitch.v1.0.13.packetheader", ftypes.STRING)

-- Cboe NeoEquities SpinServer 1.0.13 Application Messages
omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.instrument_definition_finished_message = ProtoField.new("Instrument Definition Finished Message", "cboe.neoequities.spinserver.pitch.v1.0.13.instrumentdefinitionfinishedmessage", ftypes.BYTES, nil, nil, nil, "Indicates that all messages for the spin requested have been sent. An Instrument Definition Finished message is only sent if an Instrument Definition Request was not rejected.")
omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.instrument_definition_request_message = ProtoField.new("Instrument Definition Request Message", "cboe.neoequities.spinserver.pitch.v1.0.13.instrumentdefinitionrequestmessage", ftypes.STRING, nil, nil, nil, "Used by a Member's process to request transmission of this unit's Instrument Directory messages.")
omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.instrument_definition_response_message = ProtoField.new("Instrument Definition Response Message", "cboe.neoequities.spinserver.pitch.v1.0.13.instrumentdefinitionresponsemessage", ftypes.STRING, nil, nil, nil, "Indicates whether a spin will be sent in response to a Member's Instrument Definition Request message.")
omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.login_message = ProtoField.new("Login Message", "cboe.neoequities.spinserver.pitch.v1.0.13.loginmessage", ftypes.STRING, nil, nil, nil, "The first message the Member process sends to the Spin Server after connection to the Spin Server is established. Failure to login before sending any other message type will result in the connection being dropped by the Spin Server. The format is identical to the GRP Login message.")
omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.login_response_message = ProtoField.new("Login Response Message", "cboe.neoequities.spinserver.pitch.v1.0.13.loginresponsemessage", ftypes.STRING, nil, nil, nil, "Sent by the Spin Server to a Member's process in response to a Login message. The Status field reflects an accepted login or the reason the session was not accepted. If login fails, the connection will be dropped after the Login Response message is sent.")
omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.spin_finished_message = ProtoField.new("Spin Finished Message", "cboe.neoequities.spinserver.pitch.v1.0.13.spinfinishedmessage", ftypes.STRING, nil, nil, nil, "Indicates that all messages for the spin requested have been sent. A Spin Finished message is only sent if a Spin Request was not rejected. Upon receipt of a Spin Finished message, any buffered multicast messages should be applied to the Member's copy of the book to make it current.")
omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.spin_image_available_message = ProtoField.new("Spin Image Available Message", "cboe.neoequities.spinserver.pitch.v1.0.13.spinimageavailablemessage", ftypes.STRING, nil, nil, nil, "Sent once per second and indicates through what sequence number a spin is available.")
omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.spin_request_message = ProtoField.new("Spin Request Message", "cboe.neoequities.spinserver.pitch.v1.0.13.spinrequestmessage", ftypes.STRING, nil, nil, nil, "Used by a Member's process to request transmission of a spin of the unit's order book.")
omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.spin_response_message = ProtoField.new("Spin Response Message", "cboe.neoequities.spinserver.pitch.v1.0.13.spinresponsemessage", ftypes.STRING, nil, nil, nil, "Sent in response to a Member's Spin Request message indicating whether a spin will be sent.")
omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.trade_replay_finished_message = ProtoField.new("Trade Replay Finished Message", "cboe.neoequities.spinserver.pitch.v1.0.13.tradereplayfinishedmessage", ftypes.BYTES, nil, nil, nil, "Indicates that all messages for the spin requested have been sent. A Trade Replay Finished message is only sent if a Trade Replay Request message was not rejected.")
omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.trade_replay_request_message = ProtoField.new("Trade Replay Request Message", "cboe.neoequities.spinserver.pitch.v1.0.13.tradereplayrequestmessage", ftypes.STRING, nil, nil, nil, "Used by a Member's process to request transmission of this unit's Trade, Trade Break, and Trade Correction messages. Note Order Executed messages will be converted to Trade messages.")
omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.trade_replay_response_message = ProtoField.new("Trade Replay Response Message", "cboe.neoequities.spinserver.pitch.v1.0.13.tradereplayresponsemessage", ftypes.STRING, nil, nil, nil, "Indicates whether a spin will be sent in response to a Member's Trade Replay Request message.")

-- Cboe NeoEquities SpinServer Pitch 1.0.13 Generated Fields
omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.message_index = ProtoField.new("Message Index", "cboe.neoequities.spinserver.pitch.v1.0.13.messageindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_cboe_neoequities_spinserver_pitch_v1_0_13.experts.length_too_small = ProtoExpert.new("cboe.neoequities.spinserver.pitch.v1.0.13.lengthtoosmall", "Length too small to reach the end of its Packet Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Cboe NeoEquities SpinServer Pitch 1.0.13 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.indexes = true

-- Register Cboe NeoEquities SpinServer Pitch 1.0.13 Show Options
omi_cboe_neoequities_spinserver_pitch_v1_0_13.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_cboe_neoequities_spinserver_pitch_v1_0_13.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_cboe_neoequities_spinserver_pitch_v1_0_13.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_cboe_neoequities_spinserver_pitch_v1_0_13.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

-- Handle changed preferences
function omi_cboe_neoequities_spinserver_pitch_v1_0_13.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_cboe_neoequities_spinserver_pitch_v1_0_13.prefs.show_application_messages then
    show.application_messages = omi_cboe_neoequities_spinserver_pitch_v1_0_13.prefs.show_application_messages
  end
  if show.headers ~= omi_cboe_neoequities_spinserver_pitch_v1_0_13.prefs.show_headers then
    show.headers = omi_cboe_neoequities_spinserver_pitch_v1_0_13.prefs.show_headers
  end
  if show.structs ~= omi_cboe_neoequities_spinserver_pitch_v1_0_13.prefs.show_structs then
    show.structs = omi_cboe_neoequities_spinserver_pitch_v1_0_13.prefs.show_structs
  end
  if show.indexes ~= omi_cboe_neoequities_spinserver_pitch_v1_0_13.prefs.show_indexes then
    show.indexes = omi_cboe_neoequities_spinserver_pitch_v1_0_13.prefs.show_indexes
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
-- Cboe NeoEquities SpinServer Pitch 1.0.13 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Filler: (space filled).

cboe_neoequities_spinserver_pitch_v1_0_13.filler = {}

-- Size: Filler
cboe_neoequities_spinserver_pitch_v1_0_13.filler.size = 2

-- Display: Filler
cboe_neoequities_spinserver_pitch_v1_0_13.filler.display = function(value)
  return "Filler: "..value
end

-- Dissect: Filler
cboe_neoequities_spinserver_pitch_v1_0_13.filler.dissect = function(buffer, offset, packet, parent)
  local length = cboe_neoequities_spinserver_pitch_v1_0_13.filler.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_neoequities_spinserver_pitch_v1_0_13.filler.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.filler, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Count: Number of Instrument Directory messages which will be contained in this spin.

cboe_neoequities_spinserver_pitch_v1_0_13.instrument_count = {}

-- Size: Instrument Count
cboe_neoequities_spinserver_pitch_v1_0_13.instrument_count.size = 4

-- Parse: Instrument Count
cboe_neoequities_spinserver_pitch_v1_0_13.instrument_count.parse = TvbRange.le_uint

-- Display: Instrument Count
cboe_neoequities_spinserver_pitch_v1_0_13.instrument_count.display = function(value)
  return "Instrument Count: "..value
end

-- Dissect: Instrument Count
cboe_neoequities_spinserver_pitch_v1_0_13.instrument_count.dissect = function(buffer, offset, packet, parent)
  local length = cboe_neoequities_spinserver_pitch_v1_0_13.instrument_count.size
  local range = buffer(offset, length)
  local value = cboe_neoequities_spinserver_pitch_v1_0_13.instrument_count.parse(range)
  local display = cboe_neoequities_spinserver_pitch_v1_0_13.instrument_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.instrument_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Length: Length of entire block of messages. Includes this header and Message Count messages to
-- follow

cboe_neoequities_spinserver_pitch_v1_0_13.length = {}

-- Size: Length
cboe_neoequities_spinserver_pitch_v1_0_13.length.size = 2

-- Parse: Length
cboe_neoequities_spinserver_pitch_v1_0_13.length.parse = TvbRange.le_uint

-- Display: Length
cboe_neoequities_spinserver_pitch_v1_0_13.length.display = function(value)
  return "Length: "..value
end

-- Dissect: Length
cboe_neoequities_spinserver_pitch_v1_0_13.length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_neoequities_spinserver_pitch_v1_0_13.length.size
  local range = buffer(offset, length)
  local value = cboe_neoequities_spinserver_pitch_v1_0_13.length.parse(range)
  local display = cboe_neoequities_spinserver_pitch_v1_0_13.length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages to follow this header

cboe_neoequities_spinserver_pitch_v1_0_13.message_count = {}

-- Size: Message Count
cboe_neoequities_spinserver_pitch_v1_0_13.message_count.size = 1

-- Parse: Message Count
cboe_neoequities_spinserver_pitch_v1_0_13.message_count.parse = TvbRange.uint

-- Display: Message Count
cboe_neoequities_spinserver_pitch_v1_0_13.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
cboe_neoequities_spinserver_pitch_v1_0_13.message_count.dissect = function(buffer, offset, packet, parent)
  local length = cboe_neoequities_spinserver_pitch_v1_0_13.message_count.size
  local range = buffer(offset, length)
  local value = cboe_neoequities_spinserver_pitch_v1_0_13.message_count.parse(range)
  local display = cboe_neoequities_spinserver_pitch_v1_0_13.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Current Pitch message length

cboe_neoequities_spinserver_pitch_v1_0_13.message_length = {}

-- Size: Message Length
cboe_neoequities_spinserver_pitch_v1_0_13.message_length.size = 1

-- Parse: Message Length
cboe_neoequities_spinserver_pitch_v1_0_13.message_length.parse = TvbRange.uint

-- Display: Message Length
cboe_neoequities_spinserver_pitch_v1_0_13.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
cboe_neoequities_spinserver_pitch_v1_0_13.message_length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_neoequities_spinserver_pitch_v1_0_13.message_length.size
  local range = buffer(offset, length)
  local value = cboe_neoequities_spinserver_pitch_v1_0_13.message_length.parse(range)
  local display = cboe_neoequities_spinserver_pitch_v1_0_13.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

cboe_neoequities_spinserver_pitch_v1_0_13.message_type = {}

-- Size: Message Type
cboe_neoequities_spinserver_pitch_v1_0_13.message_type.size = 1

-- Parse: Message Type
cboe_neoequities_spinserver_pitch_v1_0_13.message_type.parse = TvbRange.uint

-- Display: Message Type
cboe_neoequities_spinserver_pitch_v1_0_13.message_type.display = function(value)
  if value == 0x01 then
    return "Message Type: Login Message (0x01)"
  end
  if value == 0x02 then
    return "Message Type: Login Response Message (0x02)"
  end
  if value == 0x80 then
    return "Message Type: Spin Image Available Message (0x80)"
  end
  if value == 0x81 then
    return "Message Type: Spin Request Message (0x81)"
  end
  if value == 0x82 then
    return "Message Type: Spin Response Message (0x82)"
  end
  if value == 0x83 then
    return "Message Type: Spin Finished Message (0x83)"
  end
  if value == 0x84 then
    return "Message Type: Instrument Definition Request Message (0x84)"
  end
  if value == 0x85 then
    return "Message Type: Instrument Definition Response Message (0x85)"
  end
  if value == 0x86 then
    return "Message Type: Instrument Definition Finished Message (0x86)"
  end
  if value == 0x87 then
    return "Message Type: Trade Replay Request Message (0x87)"
  end
  if value == 0x88 then
    return "Message Type: Trade Replay Response Message (0x88)"
  end
  if value == 0x89 then
    return "Message Type: Trade Replay Finished Message (0x89)"
  end

  return "Message Type: Unknown("..string.format("0x%02X", value)..")"
end

-- Dissect: Message Type
cboe_neoequities_spinserver_pitch_v1_0_13.message_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_neoequities_spinserver_pitch_v1_0_13.message_type.size
  local range = buffer(offset, length)
  local value = cboe_neoequities_spinserver_pitch_v1_0_13.message_type.parse(range)
  local display = cboe_neoequities_spinserver_pitch_v1_0_13.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Count: Number of Add Order and Single Side Update messages which will be contained in this
-- spin.

cboe_neoequities_spinserver_pitch_v1_0_13.order_count = {}

-- Size: Order Count
cboe_neoequities_spinserver_pitch_v1_0_13.order_count.size = 4

-- Parse: Order Count
cboe_neoequities_spinserver_pitch_v1_0_13.order_count.parse = TvbRange.le_uint

-- Display: Order Count
cboe_neoequities_spinserver_pitch_v1_0_13.order_count.display = function(value)
  return "Order Count: "..value
end

-- Dissect: Order Count
cboe_neoequities_spinserver_pitch_v1_0_13.order_count.dissect = function(buffer, offset, packet, parent)
  local length = cboe_neoequities_spinserver_pitch_v1_0_13.order_count.size
  local range = buffer(offset, length)
  local value = cboe_neoequities_spinserver_pitch_v1_0_13.order_count.parse(range)
  local display = cboe_neoequities_spinserver_pitch_v1_0_13.order_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.order_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Password: Password supplied by Cboe Canada.

cboe_neoequities_spinserver_pitch_v1_0_13.password = {}

-- Size: Password
cboe_neoequities_spinserver_pitch_v1_0_13.password.size = 10

-- Display: Password
cboe_neoequities_spinserver_pitch_v1_0_13.password.display = function(value)
  return "Password: "..value
end

-- Dissect: Password
cboe_neoequities_spinserver_pitch_v1_0_13.password.dissect = function(buffer, offset, packet, parent)
  local length = cboe_neoequities_spinserver_pitch_v1_0_13.password.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_neoequities_spinserver_pitch_v1_0_13.password.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.password, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence: Spin is available which is current through this sequence number.

cboe_neoequities_spinserver_pitch_v1_0_13.sequence = {}

-- Size: Sequence
cboe_neoequities_spinserver_pitch_v1_0_13.sequence.size = 4

-- Parse: Sequence
cboe_neoequities_spinserver_pitch_v1_0_13.sequence.parse = TvbRange.le_uint

-- Display: Sequence
cboe_neoequities_spinserver_pitch_v1_0_13.sequence.display = function(value)
  return "Sequence: "..value
end

-- Dissect: Sequence
cboe_neoequities_spinserver_pitch_v1_0_13.sequence.dissect = function(buffer, offset, packet, parent)
  local length = cboe_neoequities_spinserver_pitch_v1_0_13.sequence.size
  local range = buffer(offset, length)
  local value = cboe_neoequities_spinserver_pitch_v1_0_13.sequence.parse(range)
  local display = cboe_neoequities_spinserver_pitch_v1_0_13.sequence.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.sequence, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Sub Id: SessionSubId supplied by Cboe Canada.

cboe_neoequities_spinserver_pitch_v1_0_13.session_sub_id = {}

-- Size: Session Sub Id
cboe_neoequities_spinserver_pitch_v1_0_13.session_sub_id.size = 4

-- Display: Session Sub Id
cboe_neoequities_spinserver_pitch_v1_0_13.session_sub_id.display = function(value)
  return "Session Sub Id: "..value
end

-- Dissect: Session Sub Id
cboe_neoequities_spinserver_pitch_v1_0_13.session_sub_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_neoequities_spinserver_pitch_v1_0_13.session_sub_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_neoequities_spinserver_pitch_v1_0_13.session_sub_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.session_sub_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Status: Accepted or reason for reject.

cboe_neoequities_spinserver_pitch_v1_0_13.status = {}

-- Size: Status
cboe_neoequities_spinserver_pitch_v1_0_13.status.size = 1

-- Parse: Status
cboe_neoequities_spinserver_pitch_v1_0_13.status.parse = TvbRange.string

-- Display: Status
cboe_neoequities_spinserver_pitch_v1_0_13.status.labels = {
  ["A"] = "Status: Accepted Login Accepted (A)",
  ["N"] = "Status: Not Authorized Invalid Username Password (N)",
  ["B"] = "Status: Session In Use (B)",
  ["O"] = "Status: Out Of Range (O)",
  ["S"] = "Status: Invalid Session Spin Already In Progress (S)",
}

cboe_neoequities_spinserver_pitch_v1_0_13.status.display = function(value)
  return cboe_neoequities_spinserver_pitch_v1_0_13.status.labels[value] or "Status: Unknown("..value..")"
end

-- Dissect: Status
cboe_neoequities_spinserver_pitch_v1_0_13.status.dissect = function(buffer, offset, packet, parent)
  local length = cboe_neoequities_spinserver_pitch_v1_0_13.status.size
  local range = buffer(offset, length)
  local value = cboe_neoequities_spinserver_pitch_v1_0_13.status.parse(range)
  local display = cboe_neoequities_spinserver_pitch_v1_0_13.status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Count: Number of Trade, Trade Break, and Trade Correction messages which will be contained
-- in this spin.

cboe_neoequities_spinserver_pitch_v1_0_13.trade_count = {}

-- Size: Trade Count
cboe_neoequities_spinserver_pitch_v1_0_13.trade_count.size = 8

-- Parse: Trade Count
cboe_neoequities_spinserver_pitch_v1_0_13.trade_count.parse = TvbRange.le_uint64

-- Display: Trade Count
cboe_neoequities_spinserver_pitch_v1_0_13.trade_count.display = function(value)
  return "Trade Count: "..value
end

-- Dissect: Trade Count
cboe_neoequities_spinserver_pitch_v1_0_13.trade_count.dissect = function(buffer, offset, packet, parent)
  local length = cboe_neoequities_spinserver_pitch_v1_0_13.trade_count.size
  local range = buffer(offset, length)
  local value = cboe_neoequities_spinserver_pitch_v1_0_13.trade_count.parse(range)
  local display = cboe_neoequities_spinserver_pitch_v1_0_13.trade_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.trade_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unit: Unit that applies to messages included in this header

cboe_neoequities_spinserver_pitch_v1_0_13.unit = {}

-- Size: Unit
cboe_neoequities_spinserver_pitch_v1_0_13.unit.size = 1

-- Parse: Unit
cboe_neoequities_spinserver_pitch_v1_0_13.unit.parse = TvbRange.uint

-- Display: Unit
cboe_neoequities_spinserver_pitch_v1_0_13.unit.display = function(value)
  return "Unit: "..value
end

-- Dissect: Unit
cboe_neoequities_spinserver_pitch_v1_0_13.unit.dissect = function(buffer, offset, packet, parent)
  local length = cboe_neoequities_spinserver_pitch_v1_0_13.unit.size
  local range = buffer(offset, length)
  local value = cboe_neoequities_spinserver_pitch_v1_0_13.unit.parse(range)
  local display = cboe_neoequities_spinserver_pitch_v1_0_13.unit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.unit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Username: Username supplied by Cboe Canada.

cboe_neoequities_spinserver_pitch_v1_0_13.username = {}

-- Size: Username
cboe_neoequities_spinserver_pitch_v1_0_13.username.size = 4

-- Display: Username
cboe_neoequities_spinserver_pitch_v1_0_13.username.display = function(value)
  return "Username: "..value
end

-- Dissect: Username
cboe_neoequities_spinserver_pitch_v1_0_13.username.dissect = function(buffer, offset, packet, parent)
  local length = cboe_neoequities_spinserver_pitch_v1_0_13.username.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_neoequities_spinserver_pitch_v1_0_13.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.username, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Cboe NeoEquities SpinServer Pitch 1.0.13
-----------------------------------------------------------------------

-- ***********************************************************************
-- Trade Replay Finished Message: Indicates that all messages for the spin requested have been sent.
-- A Trade Replay Finished message is only sent if a Trade Replay Request message was not rejected.

cboe_neoequities_spinserver_pitch_v1_0_13.trade_replay_finished_message = {}

-- Display: Trade Replay Finished Message
cboe_neoequities_spinserver_pitch_v1_0_13.trade_replay_finished_message.display = function(packet, parent, length)
  return "Trade Replay Finished Message"
end


-- Dissect: Trade Replay Finished Message
cboe_neoequities_spinserver_pitch_v1_0_13.trade_replay_finished_message.dissect = function(buffer, offset, packet, parent)
  local display = cboe_neoequities_spinserver_pitch_v1_0_13.trade_replay_finished_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Trade Replay Response Message: Indicates whether a spin will be sent in response to a Member's
-- Trade Replay Request message.

cboe_neoequities_spinserver_pitch_v1_0_13.trade_replay_response_message = {}

-- Size: Trade Replay Response Message
cboe_neoequities_spinserver_pitch_v1_0_13.trade_replay_response_message.size =
  cboe_neoequities_spinserver_pitch_v1_0_13.sequence.size + 
  cboe_neoequities_spinserver_pitch_v1_0_13.trade_count.size + 
  cboe_neoequities_spinserver_pitch_v1_0_13.status.size

-- Display: Trade Replay Response Message
cboe_neoequities_spinserver_pitch_v1_0_13.trade_replay_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Replay Response Message
cboe_neoequities_spinserver_pitch_v1_0_13.trade_replay_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence: Binary
  index, sequence = cboe_neoequities_spinserver_pitch_v1_0_13.sequence.dissect(buffer, index, packet, parent)

  -- Trade Count: Binary
  index, trade_count = cboe_neoequities_spinserver_pitch_v1_0_13.trade_count.dissect(buffer, index, packet, parent)

  -- Status: Alphanumeric
  index, status = cboe_neoequities_spinserver_pitch_v1_0_13.status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Replay Response Message
cboe_neoequities_spinserver_pitch_v1_0_13.trade_replay_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.trade_replay_response_message, buffer(offset, 0))
    local index = cboe_neoequities_spinserver_pitch_v1_0_13.trade_replay_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_neoequities_spinserver_pitch_v1_0_13.trade_replay_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_neoequities_spinserver_pitch_v1_0_13.trade_replay_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Replay Request Message: Used by a Member's process to request transmission of this unit's
-- Trade, Trade Break, and Trade Correction messages. Note Order Executed messages will be converted
-- to Trade messages.

cboe_neoequities_spinserver_pitch_v1_0_13.trade_replay_request_message = {}

-- Size: Trade Replay Request Message
cboe_neoequities_spinserver_pitch_v1_0_13.trade_replay_request_message.size =
  cboe_neoequities_spinserver_pitch_v1_0_13.sequence.size

-- Display: Trade Replay Request Message
cboe_neoequities_spinserver_pitch_v1_0_13.trade_replay_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Replay Request Message
cboe_neoequities_spinserver_pitch_v1_0_13.trade_replay_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence: Binary
  index, sequence = cboe_neoequities_spinserver_pitch_v1_0_13.sequence.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Replay Request Message
cboe_neoequities_spinserver_pitch_v1_0_13.trade_replay_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.trade_replay_request_message, buffer(offset, 0))
    local index = cboe_neoequities_spinserver_pitch_v1_0_13.trade_replay_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_neoequities_spinserver_pitch_v1_0_13.trade_replay_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_neoequities_spinserver_pitch_v1_0_13.trade_replay_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Instrument Definition Finished Message: Indicates that all messages for the spin requested have
-- been sent. An Instrument Definition Finished message is only sent if an Instrument Definition
-- Request was not rejected.

cboe_neoequities_spinserver_pitch_v1_0_13.instrument_definition_finished_message = {}

-- Display: Instrument Definition Finished Message
cboe_neoequities_spinserver_pitch_v1_0_13.instrument_definition_finished_message.display = function(packet, parent, length)
  return "Instrument Definition Finished Message"
end


-- Dissect: Instrument Definition Finished Message
cboe_neoequities_spinserver_pitch_v1_0_13.instrument_definition_finished_message.dissect = function(buffer, offset, packet, parent)
  local display = cboe_neoequities_spinserver_pitch_v1_0_13.instrument_definition_finished_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Instrument Definition Response Message: Indicates whether a spin will be sent in response to a
-- Member's Instrument Definition Request message.

cboe_neoequities_spinserver_pitch_v1_0_13.instrument_definition_response_message = {}

-- Size: Instrument Definition Response Message
cboe_neoequities_spinserver_pitch_v1_0_13.instrument_definition_response_message.size =
  cboe_neoequities_spinserver_pitch_v1_0_13.sequence.size + 
  cboe_neoequities_spinserver_pitch_v1_0_13.instrument_count.size + 
  cboe_neoequities_spinserver_pitch_v1_0_13.status.size

-- Display: Instrument Definition Response Message
cboe_neoequities_spinserver_pitch_v1_0_13.instrument_definition_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument Definition Response Message
cboe_neoequities_spinserver_pitch_v1_0_13.instrument_definition_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence: Binary
  index, sequence = cboe_neoequities_spinserver_pitch_v1_0_13.sequence.dissect(buffer, index, packet, parent)

  -- Instrument Count: Binary
  index, instrument_count = cboe_neoequities_spinserver_pitch_v1_0_13.instrument_count.dissect(buffer, index, packet, parent)

  -- Status: Alphanumeric
  index, status = cboe_neoequities_spinserver_pitch_v1_0_13.status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Instrument Definition Response Message
cboe_neoequities_spinserver_pitch_v1_0_13.instrument_definition_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.instrument_definition_response_message, buffer(offset, 0))
    local index = cboe_neoequities_spinserver_pitch_v1_0_13.instrument_definition_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_neoequities_spinserver_pitch_v1_0_13.instrument_definition_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_neoequities_spinserver_pitch_v1_0_13.instrument_definition_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Instrument Definition Request Message: Used by a Member's process to request transmission of this
-- unit's Instrument Directory messages.

cboe_neoequities_spinserver_pitch_v1_0_13.instrument_definition_request_message = {}

-- Size: Instrument Definition Request Message
cboe_neoequities_spinserver_pitch_v1_0_13.instrument_definition_request_message.size =
  cboe_neoequities_spinserver_pitch_v1_0_13.sequence.size

-- Display: Instrument Definition Request Message
cboe_neoequities_spinserver_pitch_v1_0_13.instrument_definition_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument Definition Request Message
cboe_neoequities_spinserver_pitch_v1_0_13.instrument_definition_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence: Binary
  index, sequence = cboe_neoequities_spinserver_pitch_v1_0_13.sequence.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Instrument Definition Request Message
cboe_neoequities_spinserver_pitch_v1_0_13.instrument_definition_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.instrument_definition_request_message, buffer(offset, 0))
    local index = cboe_neoequities_spinserver_pitch_v1_0_13.instrument_definition_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_neoequities_spinserver_pitch_v1_0_13.instrument_definition_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_neoequities_spinserver_pitch_v1_0_13.instrument_definition_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Spin Finished Message: Indicates that all messages for the spin requested have been sent. A Spin
-- Finished message is only sent if a Spin Request was not rejected. Upon receipt of a Spin Finished
-- message, any buffered multicast messages should be applied to the Member's copy of the book to
-- make it current.

cboe_neoequities_spinserver_pitch_v1_0_13.spin_finished_message = {}

-- Size: Spin Finished Message
cboe_neoequities_spinserver_pitch_v1_0_13.spin_finished_message.size =
  cboe_neoequities_spinserver_pitch_v1_0_13.sequence.size

-- Display: Spin Finished Message
cboe_neoequities_spinserver_pitch_v1_0_13.spin_finished_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Spin Finished Message
cboe_neoequities_spinserver_pitch_v1_0_13.spin_finished_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence: Binary
  index, sequence = cboe_neoequities_spinserver_pitch_v1_0_13.sequence.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Spin Finished Message
cboe_neoequities_spinserver_pitch_v1_0_13.spin_finished_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.spin_finished_message, buffer(offset, 0))
    local index = cboe_neoequities_spinserver_pitch_v1_0_13.spin_finished_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_neoequities_spinserver_pitch_v1_0_13.spin_finished_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_neoequities_spinserver_pitch_v1_0_13.spin_finished_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Spin Response Message: Sent in response to a Member's Spin Request message indicating whether a
-- spin will be sent.

cboe_neoequities_spinserver_pitch_v1_0_13.spin_response_message = {}

-- Size: Spin Response Message
cboe_neoequities_spinserver_pitch_v1_0_13.spin_response_message.size =
  cboe_neoequities_spinserver_pitch_v1_0_13.sequence.size + 
  cboe_neoequities_spinserver_pitch_v1_0_13.order_count.size + 
  cboe_neoequities_spinserver_pitch_v1_0_13.status.size

-- Display: Spin Response Message
cboe_neoequities_spinserver_pitch_v1_0_13.spin_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Spin Response Message
cboe_neoequities_spinserver_pitch_v1_0_13.spin_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence: Binary
  index, sequence = cboe_neoequities_spinserver_pitch_v1_0_13.sequence.dissect(buffer, index, packet, parent)

  -- Order Count: Binary
  index, order_count = cboe_neoequities_spinserver_pitch_v1_0_13.order_count.dissect(buffer, index, packet, parent)

  -- Status: Alphanumeric
  index, status = cboe_neoequities_spinserver_pitch_v1_0_13.status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Spin Response Message
cboe_neoequities_spinserver_pitch_v1_0_13.spin_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.spin_response_message, buffer(offset, 0))
    local index = cboe_neoequities_spinserver_pitch_v1_0_13.spin_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_neoequities_spinserver_pitch_v1_0_13.spin_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_neoequities_spinserver_pitch_v1_0_13.spin_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Spin Request Message: Used by a Member's process to request transmission of a spin of the unit's
-- order book.

cboe_neoequities_spinserver_pitch_v1_0_13.spin_request_message = {}

-- Size: Spin Request Message
cboe_neoequities_spinserver_pitch_v1_0_13.spin_request_message.size =
  cboe_neoequities_spinserver_pitch_v1_0_13.sequence.size

-- Display: Spin Request Message
cboe_neoequities_spinserver_pitch_v1_0_13.spin_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Spin Request Message
cboe_neoequities_spinserver_pitch_v1_0_13.spin_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence: Binary
  index, sequence = cboe_neoequities_spinserver_pitch_v1_0_13.sequence.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Spin Request Message
cboe_neoequities_spinserver_pitch_v1_0_13.spin_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.spin_request_message, buffer(offset, 0))
    local index = cboe_neoequities_spinserver_pitch_v1_0_13.spin_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_neoequities_spinserver_pitch_v1_0_13.spin_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_neoequities_spinserver_pitch_v1_0_13.spin_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Spin Image Available Message: Sent once per second and indicates through what sequence number a
-- spin is available.

cboe_neoequities_spinserver_pitch_v1_0_13.spin_image_available_message = {}

-- Size: Spin Image Available Message
cboe_neoequities_spinserver_pitch_v1_0_13.spin_image_available_message.size =
  cboe_neoequities_spinserver_pitch_v1_0_13.sequence.size

-- Display: Spin Image Available Message
cboe_neoequities_spinserver_pitch_v1_0_13.spin_image_available_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Spin Image Available Message
cboe_neoequities_spinserver_pitch_v1_0_13.spin_image_available_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence: Binary
  index, sequence = cboe_neoequities_spinserver_pitch_v1_0_13.sequence.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Spin Image Available Message
cboe_neoequities_spinserver_pitch_v1_0_13.spin_image_available_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.spin_image_available_message, buffer(offset, 0))
    local index = cboe_neoequities_spinserver_pitch_v1_0_13.spin_image_available_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_neoequities_spinserver_pitch_v1_0_13.spin_image_available_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_neoequities_spinserver_pitch_v1_0_13.spin_image_available_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Response Message: Sent by the Spin Server to a Member's process in response to a Login
-- message. The Status field reflects an accepted login or the reason the session was not accepted.
-- If login fails, the connection will be dropped after the Login Response message is sent.

cboe_neoequities_spinserver_pitch_v1_0_13.login_response_message = {}

-- Size: Login Response Message
cboe_neoequities_spinserver_pitch_v1_0_13.login_response_message.size =
  cboe_neoequities_spinserver_pitch_v1_0_13.status.size

-- Display: Login Response Message
cboe_neoequities_spinserver_pitch_v1_0_13.login_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Response Message
cboe_neoequities_spinserver_pitch_v1_0_13.login_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Status: Alphanumeric
  index, status = cboe_neoequities_spinserver_pitch_v1_0_13.status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Response Message
cboe_neoequities_spinserver_pitch_v1_0_13.login_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.login_response_message, buffer(offset, 0))
    local index = cboe_neoequities_spinserver_pitch_v1_0_13.login_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_neoequities_spinserver_pitch_v1_0_13.login_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_neoequities_spinserver_pitch_v1_0_13.login_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Message: The first message the Member process sends to the Spin Server after connection to
-- the Spin Server is established. Failure to login before sending any other message type will
-- result in the connection being dropped by the Spin Server. The format is identical to the GRP
-- Login message.

cboe_neoequities_spinserver_pitch_v1_0_13.login_message = {}

-- Size: Login Message
cboe_neoequities_spinserver_pitch_v1_0_13.login_message.size =
  cboe_neoequities_spinserver_pitch_v1_0_13.session_sub_id.size + 
  cboe_neoequities_spinserver_pitch_v1_0_13.username.size + 
  cboe_neoequities_spinserver_pitch_v1_0_13.filler.size + 
  cboe_neoequities_spinserver_pitch_v1_0_13.password.size

-- Display: Login Message
cboe_neoequities_spinserver_pitch_v1_0_13.login_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Message
cboe_neoequities_spinserver_pitch_v1_0_13.login_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Sub Id: Alphanumeric
  index, session_sub_id = cboe_neoequities_spinserver_pitch_v1_0_13.session_sub_id.dissect(buffer, index, packet, parent)

  -- Username: Alphanumeric
  index, username = cboe_neoequities_spinserver_pitch_v1_0_13.username.dissect(buffer, index, packet, parent)

  -- Filler: Alphanumeric
  index, filler = cboe_neoequities_spinserver_pitch_v1_0_13.filler.dissect(buffer, index, packet, parent)

  -- Password: Alphanumeric
  index, password = cboe_neoequities_spinserver_pitch_v1_0_13.password.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Message
cboe_neoequities_spinserver_pitch_v1_0_13.login_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.login_message, buffer(offset, 0))
    local index = cboe_neoequities_spinserver_pitch_v1_0_13.login_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_neoequities_spinserver_pitch_v1_0_13.login_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_neoequities_spinserver_pitch_v1_0_13.login_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

cboe_neoequities_spinserver_pitch_v1_0_13.payload = {}

-- Dissect: Payload
cboe_neoequities_spinserver_pitch_v1_0_13.payload.dissect = function(buffer, offset, packet, parent, message_type)
  -- Dissect Login Message
  if message_type == 0x01 then
    return cboe_neoequities_spinserver_pitch_v1_0_13.login_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Login Response Message
  if message_type == 0x02 then
    return cboe_neoequities_spinserver_pitch_v1_0_13.login_response_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Spin Image Available Message
  if message_type == 0x80 then
    return cboe_neoequities_spinserver_pitch_v1_0_13.spin_image_available_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Spin Request Message
  if message_type == 0x81 then
    return cboe_neoequities_spinserver_pitch_v1_0_13.spin_request_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Spin Response Message
  if message_type == 0x82 then
    return cboe_neoequities_spinserver_pitch_v1_0_13.spin_response_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Spin Finished Message
  if message_type == 0x83 then
    return cboe_neoequities_spinserver_pitch_v1_0_13.spin_finished_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Instrument Definition Request Message
  if message_type == 0x84 then
    return cboe_neoequities_spinserver_pitch_v1_0_13.instrument_definition_request_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Instrument Definition Response Message
  if message_type == 0x85 then
    return cboe_neoequities_spinserver_pitch_v1_0_13.instrument_definition_response_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Instrument Definition Finished Message
  if message_type == 0x86 then
    return cboe_neoequities_spinserver_pitch_v1_0_13.instrument_definition_finished_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Replay Request Message
  if message_type == 0x87 then
    return cboe_neoequities_spinserver_pitch_v1_0_13.trade_replay_request_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Replay Response Message
  if message_type == 0x88 then
    return cboe_neoequities_spinserver_pitch_v1_0_13.trade_replay_response_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Replay Finished Message
  if message_type == 0x89 then
    return cboe_neoequities_spinserver_pitch_v1_0_13.trade_replay_finished_message.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header

cboe_neoequities_spinserver_pitch_v1_0_13.message_header = {}

-- Size: Message Header
cboe_neoequities_spinserver_pitch_v1_0_13.message_header.size =
  cboe_neoequities_spinserver_pitch_v1_0_13.message_length.size + 
  cboe_neoequities_spinserver_pitch_v1_0_13.message_type.size

-- Display: Message Header
cboe_neoequities_spinserver_pitch_v1_0_13.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
cboe_neoequities_spinserver_pitch_v1_0_13.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 1 Byte Unsigned Fixed Width Integer
  index, message_length = cboe_neoequities_spinserver_pitch_v1_0_13.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Unsigned Fixed Width Integer Enum with 12 values
  index, message_type = cboe_neoequities_spinserver_pitch_v1_0_13.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
cboe_neoequities_spinserver_pitch_v1_0_13.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.message_header, buffer(offset, 0))
    local index = cboe_neoequities_spinserver_pitch_v1_0_13.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_neoequities_spinserver_pitch_v1_0_13.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_neoequities_spinserver_pitch_v1_0_13.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message

cboe_neoequities_spinserver_pitch_v1_0_13.message = {}

-- Read runtime size of: Message
cboe_neoequities_spinserver_pitch_v1_0_13.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 1):uint()

  return message_length
end

-- Display: Message
cboe_neoequities_spinserver_pitch_v1_0_13.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
cboe_neoequities_spinserver_pitch_v1_0_13.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = cboe_neoequities_spinserver_pitch_v1_0_13.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):uint()

  -- Payload: Runtime Type with 12 branches
  index = cboe_neoequities_spinserver_pitch_v1_0_13.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
cboe_neoequities_spinserver_pitch_v1_0_13.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = cboe_neoequities_spinserver_pitch_v1_0_13.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.message, buffer(offset, 0))
    local current = cboe_neoequities_spinserver_pitch_v1_0_13.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = cboe_neoequities_spinserver_pitch_v1_0_13.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    cboe_neoequities_spinserver_pitch_v1_0_13.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- Heartbeat: Cboe Pitch heartbeat packet

cboe_neoequities_spinserver_pitch_v1_0_13.heartbeat = {}

-- Display: Heartbeat
cboe_neoequities_spinserver_pitch_v1_0_13.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
cboe_neoequities_spinserver_pitch_v1_0_13.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = cboe_neoequities_spinserver_pitch_v1_0_13.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Messages: Branch

cboe_neoequities_spinserver_pitch_v1_0_13.messages = {}

-- Dispatch: Messages
cboe_neoequities_spinserver_pitch_v1_0_13.messages.dispatch = {
  [0] = cboe_neoequities_spinserver_pitch_v1_0_13.heartbeat.dissect,
}

-- Dissect: Messages
cboe_neoequities_spinserver_pitch_v1_0_13.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = cboe_neoequities_spinserver_pitch_v1_0_13.messages.dispatch[message_count]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Repeating: Message
  for message_index = 1, message_count do

    -- Dependency element: Message Length
    local message_length = buffer(offset, 1):uint()

    -- Message: Struct of 2 fields
    offset = cboe_neoequities_spinserver_pitch_v1_0_13.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-- ***********************************************************************
-- Packet Header

cboe_neoequities_spinserver_pitch_v1_0_13.packet_header = {}

-- Size: Packet Header
cboe_neoequities_spinserver_pitch_v1_0_13.packet_header.size =
  cboe_neoequities_spinserver_pitch_v1_0_13.length.size + 
  cboe_neoequities_spinserver_pitch_v1_0_13.message_count.size + 
  cboe_neoequities_spinserver_pitch_v1_0_13.unit.size + 
  cboe_neoequities_spinserver_pitch_v1_0_13.sequence.size

-- Display: Packet Header
cboe_neoequities_spinserver_pitch_v1_0_13.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
cboe_neoequities_spinserver_pitch_v1_0_13.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Length: 2 Byte Unsigned Fixed Width Integer
  index, length = cboe_neoequities_spinserver_pitch_v1_0_13.length.dissect(buffer, index, packet, parent)

  -- Message Count: 1 Byte Unsigned Fixed Width Integer
  index, message_count = cboe_neoequities_spinserver_pitch_v1_0_13.message_count.dissect(buffer, index, packet, parent)

  -- Unit: 1 Byte Unsigned Fixed Width Integer
  index, unit = cboe_neoequities_spinserver_pitch_v1_0_13.unit.dissect(buffer, index, packet, parent)

  -- Sequence: Binary
  index, sequence = cboe_neoequities_spinserver_pitch_v1_0_13.sequence.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Packet Header
cboe_neoequities_spinserver_pitch_v1_0_13.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_neoequities_spinserver_pitch_v1_0_13.fields.packet_header, buffer(offset, 0))
    local index = cboe_neoequities_spinserver_pitch_v1_0_13.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_neoequities_spinserver_pitch_v1_0_13.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_neoequities_spinserver_pitch_v1_0_13.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Pitch Tcp Packet

cboe_neoequities_spinserver_pitch_v1_0_13.packet = {}

-- Verify required size of Tcp packet
cboe_neoequities_spinserver_pitch_v1_0_13.packet.requiredsize = function(buffer)
  return buffer:len() >= cboe_neoequities_spinserver_pitch_v1_0_13.packet_header.size
end

-- Dissect Packet
cboe_neoequities_spinserver_pitch_v1_0_13.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Packet Header: Struct of 4 fields
  index, packet_header = cboe_neoequities_spinserver_pitch_v1_0_13.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 6, 1):uint()

  -- Messages: Runtime Type with 2 branches
  index = cboe_neoequities_spinserver_pitch_v1_0_13.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_cboe_neoequities_spinserver_pitch_v1_0_13.init()
end

-- Dissector for Cboe NeoEquities SpinServer Pitch 1.0.13
function omi_cboe_neoequities_spinserver_pitch_v1_0_13.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_cboe_neoequities_spinserver_pitch_v1_0_13.name

  local length = buffer:len()
  local index = 0

  -- Dissect each message the segment carries
  while index < length do
    local remaining = length - index

    -- The message length lives in the header: wait for the header before reading it
    if remaining < cboe_neoequities_spinserver_pitch_v1_0_13.packet_header.size then
      packet.desegment_offset = index
      packet.desegment_len = DESEGMENT_ONE_MORE_SEGMENT
      return length
    end

    local size = buffer(index, 2):le_uint()
    -- Stop where the size cannot hold what it is read from: no message after it can be found
    if size < 8 then
      parent:add_proto_expert_info(omi_cboe_neoequities_spinserver_pitch_v1_0_13.experts.length_too_small, "Packet of "..size.." bytes ends inside its Packet Header")
      return length
    end

    -- A message split across segments: ask TCP for exactly the bytes still missing
    if remaining < size then
      packet.desegment_offset = index
      packet.desegment_len = size - remaining
      return length
    end

    local protocol = tree.add(parent, omi_cboe_neoequities_spinserver_pitch_v1_0_13, buffer(index, size), omi_cboe_neoequities_spinserver_pitch_v1_0_13.description, "("..size.." Bytes)")
    cboe_neoequities_spinserver_pitch_v1_0_13.packet.dissect(buffer(index, size):tvb(), packet, protocol)
    tree.set_len(protocol, size)
    index = index + size
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Cboe NeoEquities SpinServer Pitch 1.0.13 (Tcp)
local function omi_cboe_neoequities_spinserver_pitch_v1_0_13_tcp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not cboe_neoequities_spinserver_pitch_v1_0_13.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_cboe_neoequities_spinserver_pitch_v1_0_13
  omi_cboe_neoequities_spinserver_pitch_v1_0_13.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Cboe NeoEquities SpinServer Pitch 1.0.13
omi_cboe_neoequities_spinserver_pitch_v1_0_13:register_heuristic("tcp", omi_cboe_neoequities_spinserver_pitch_v1_0_13_tcp_heuristic)

-- Register Cboe NeoEquities SpinServer Pitch 1.0.13 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_cboe_neoequities_spinserver_pitch_v1_0_13)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Chicago Board Options Exchange
--   Version: 1.0.13
--   Date: Monday, October 27, 2025
--   Specification: Cboe Canada Equities Multicast PITCH Specification.pdf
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
