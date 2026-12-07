-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Cboe TitaniumConsolidated OneOptions Spin 1.0.10 Protocol
local omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10 = Proto("Omi.Cboe.TitaniumConsolidated.OneOptions.Spin.v1.0.10", "Cboe TitaniumConsolidated OneOptions Spin 1.0.10")

-- Protocol table
local cboe_titaniumconsolidated_oneoptions_spin_v1_0_10 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Cboe TitaniumConsolidated OneOptions Spin 1.0.10 Fields
omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.feed_symbol = ProtoField.new("Feed Symbol", "cboe.titaniumconsolidated.oneoptions.spin.v1.0.10.feedsymbol", ftypes.STRING, nil, nil, nil, "Symbol right padded with spaces.")
omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.filler = ProtoField.new("Filler", "cboe.titaniumconsolidated.oneoptions.spin.v1.0.10.filler", ftypes.STRING, nil, nil, nil, "(space filled)")
omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.instrument_count = ProtoField.new("Instrument Count", "cboe.titaniumconsolidated.oneoptions.spin.v1.0.10.instrumentcount", ftypes.UINT32, nil, nil, nil, "Number of Symbol Mapping messages which will be contained in this spin.")
omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.instrument_definition_response_status = ProtoField.new("Instrument Definition Response Status", "cboe.titaniumconsolidated.oneoptions.spin.v1.0.10.instrumentdefinitionresponsestatus", ftypes.STRING, nil, nil, nil, "Accepted or reason for reject.")
omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.length = ProtoField.new("Length", "cboe.titaniumconsolidated.oneoptions.spin.v1.0.10.length", ftypes.UINT16, nil, nil, nil, "Length of entire block of messages. Includes this header and Message Count messages to follow")
omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.login_response_status = ProtoField.new("Login Response Status", "cboe.titaniumconsolidated.oneoptions.spin.v1.0.10.loginresponsestatus", ftypes.STRING, nil, nil, nil, "Accepted or reason for reject.")
omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.message_count = ProtoField.new("Message Count", "cboe.titaniumconsolidated.oneoptions.spin.v1.0.10.messagecount", ftypes.UINT8, nil, nil, nil, "Number of messages to follow this header")
omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.message_length = ProtoField.new("Message Length", "cboe.titaniumconsolidated.oneoptions.spin.v1.0.10.messagelength", ftypes.UINT8, nil, nil, nil, "Current Pitch message length")
omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.message_type = ProtoField.new("Message Type", "cboe.titaniumconsolidated.oneoptions.spin.v1.0.10.messagetype", ftypes.UINT8, nil, nil, nil, "Code identifying this message type")
omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.order_count = ProtoField.new("Order Count", "cboe.titaniumconsolidated.oneoptions.spin.v1.0.10.ordercount", ftypes.UINT32, nil, nil, nil, "Always zero.")
omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.osi_symbol = ProtoField.new("Osi Symbol", "cboe.titaniumconsolidated.oneoptions.spin.v1.0.10.osisymbol", ftypes.STRING, nil, nil, nil, "OSI Symbol.")
omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.password = ProtoField.new("Password", "cboe.titaniumconsolidated.oneoptions.spin.v1.0.10.password", ftypes.STRING, nil, nil, nil, "Password supplied by Cboe.")
omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.sequence = ProtoField.new("Sequence", "cboe.titaniumconsolidated.oneoptions.spin.v1.0.10.sequence", ftypes.UINT32, nil, nil, nil, "Spin is available which is current through this sequence number.")
omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.session_sub_id = ProtoField.new("Session Sub Id", "cboe.titaniumconsolidated.oneoptions.spin.v1.0.10.sessionsubid", ftypes.STRING, nil, nil, nil, "SessionSubId supplied by Cboe.")
omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.spin_response_status = ProtoField.new("Spin Response Status", "cboe.titaniumconsolidated.oneoptions.spin.v1.0.10.spinresponsestatus", ftypes.STRING, nil, nil, nil, "Accepted or reason for reject.")
omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.symbol_condition = ProtoField.new("Symbol Condition", "cboe.titaniumconsolidated.oneoptions.spin.v1.0.10.symbolcondition", ftypes.STRING, nil, nil, nil, "Symbol condition indicator.")
omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.trade_replay_message_count = ProtoField.new("Trade Replay Message Count", "cboe.titaniumconsolidated.oneoptions.spin.v1.0.10.tradereplaymessagecount", ftypes.UINT64, nil, nil, nil, "Number of Trade and Trade Break messages which will be contained in this spin.")
omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.trade_replay_response_status = ProtoField.new("Trade Replay Response Status", "cboe.titaniumconsolidated.oneoptions.spin.v1.0.10.tradereplayresponsestatus", ftypes.STRING, nil, nil, nil, "Accepted or reason for reject.")
omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.underlying = ProtoField.new("Underlying", "cboe.titaniumconsolidated.oneoptions.spin.v1.0.10.underlying", ftypes.STRING, nil, nil, nil, "Symbol of underlying equity right padded with spaces.")
omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.unit = ProtoField.new("Unit", "cboe.titaniumconsolidated.oneoptions.spin.v1.0.10.unit", ftypes.UINT8, nil, nil, nil, "Unit that applies to messages included in this header")
omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.username = ProtoField.new("Username", "cboe.titaniumconsolidated.oneoptions.spin.v1.0.10.username", ftypes.STRING, nil, nil, nil, "Username supplied by Cboe.")

-- Cboe TitaniumConsolidated OneOptions Spin 1.0.10 Framing
omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.message = ProtoField.new("Message", "cboe.titaniumconsolidated.oneoptions.spin.v1.0.10.message", ftypes.STRING)
omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.message_header = ProtoField.new("Message Header", "cboe.titaniumconsolidated.oneoptions.spin.v1.0.10.messageheader", ftypes.STRING)
omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.packet = ProtoField.new("Packet", "cboe.titaniumconsolidated.oneoptions.spin.v1.0.10.packet", ftypes.STRING, nil, nil, nil, "Pitch Tcp Packet")
omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.packet_header = ProtoField.new("Packet Header", "cboe.titaniumconsolidated.oneoptions.spin.v1.0.10.packetheader", ftypes.STRING)

-- Cboe TitaniumConsolidated OneOptions 1.0.10 Application Messages
omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.instrument_definition_finished_message = ProtoField.new("Instrument Definition Finished Message", "cboe.titaniumconsolidated.oneoptions.spin.v1.0.10.instrumentdefinitionfinishedmessage", ftypes.BYTES, nil, nil, nil, "The Instrument Definition Finished message is sent to indicate that all Symbol Mapping messages for this unit have been sent. An Instrument Definition Finished message is only sent if an Instrument Definition Request message was not rejected.")
omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.instrument_definition_request_message = ProtoField.new("Instrument Definition Request Message", "cboe.titaniumconsolidated.oneoptions.spin.v1.0.10.instrumentdefinitionrequestmessage", ftypes.STRING, nil, nil, nil, "The Instrument Definition Request message is used by a user's process to request transmission of this unit's Symbol Mappings.")
omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.instrument_definition_response_message = ProtoField.new("Instrument Definition Response Message", "cboe.titaniumconsolidated.oneoptions.spin.v1.0.10.instrumentdefinitionresponsemessage", ftypes.STRING, nil, nil, nil, "The Instrument Definition Response message is sent in response to a user's Instrument Definition Request message indicating whether a spin will be sent.")
omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.login_message = ProtoField.new("Login Message", "cboe.titaniumconsolidated.oneoptions.spin.v1.0.10.loginmessage", ftypes.STRING, nil, nil, nil, "The Login message is the first message sent to the Spin Server by a user's process after the connection to the Spin Server is established. Failure to login before sending any other message type will result in the connection being dropped by the Spin Server. The format of the Login message for the Spin Server is identical to that of the GRP.")
omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.login_response_message = ProtoField.new("Login Response Message", "cboe.titaniumconsolidated.oneoptions.spin.v1.0.10.loginresponsemessage", ftypes.STRING, nil, nil, nil, "The Login Response message is sent by the Spin Server to a user's process in response to a Login message. The status field is used to reflect an accepted login or the reason the session was not accepted. If login fails, the connection will be dropped after the Login Response message is sent.")
omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.spin_finished_message = ProtoField.new("Spin Finished Message", "cboe.titaniumconsolidated.oneoptions.spin.v1.0.10.spinfinishedmessage", ftypes.STRING, nil, nil, nil, "The Spin Finished message is sent to indicate that all messages for the spin requested have been sent. A Spin Finished message is only sent if a Spin Request message was not rejected.")
omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.spin_image_available_message = ProtoField.new("Spin Image Available Message", "cboe.titaniumconsolidated.oneoptions.spin.v1.0.10.spinimageavailablemessage", ftypes.STRING, nil, nil, nil, "The Spin Image Available message is sent once per second and indicates through what sequence number a spin is available.")
omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.spin_request_message = ProtoField.new("Spin Request Message", "cboe.titaniumconsolidated.oneoptions.spin.v1.0.10.spinrequestmessage", ftypes.STRING, nil, nil, nil, "The Spin Request message is used by a user's process to request transmission of a spin of the unit's order book.")
omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.spin_response_message = ProtoField.new("Spin Response Message", "cboe.titaniumconsolidated.oneoptions.spin.v1.0.10.spinresponsemessage", ftypes.STRING, nil, nil, nil, "The Spin Response message is sent in response to a user's Spin Request message indicating whether a spin will be sent.")
omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.symbol_mapping_message = ProtoField.new("Symbol Mapping Message", "cboe.titaniumconsolidated.oneoptions.spin.v1.0.10.symbolmappingmessage", ftypes.STRING, nil, nil, nil, "Symbol Mapping messages are sent in response to an Accepted Instrument Definition Request message.")
omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.trade_replay_finished_message = ProtoField.new("Trade Replay Finished Message", "cboe.titaniumconsolidated.oneoptions.spin.v1.0.10.tradereplayfinishedmessage", ftypes.BYTES, nil, nil, nil, "The Trade Replay Finished message is sent to indicate that all Trade and Trade Break messages for this unit have been sent. A Trade Replay Finished message is only sent if a Trade Replay Request message was not rejected.")
omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.trade_replay_request_message = ProtoField.new("Trade Replay Request Message", "cboe.titaniumconsolidated.oneoptions.spin.v1.0.10.tradereplayrequestmessage", ftypes.STRING, nil, nil, nil, "The Trade Replay Request message is used by a user's process to request transmission of all Trade and Trade Break messages previously emitted by this unit prior to receiving the user's Trade Replay Request message.")
omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.trade_replay_response_message = ProtoField.new("Trade Replay Response Message", "cboe.titaniumconsolidated.oneoptions.spin.v1.0.10.tradereplayresponsemessage", ftypes.STRING, nil, nil, nil, "The Trade Replay Response message is sent in response to a user's Trade Replay Request message indicating whether a spin will be sent.")

-- Cboe TitaniumConsolidated OneOptions Spin 1.0.10 Generated Fields
omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.message_index = ProtoField.new("Message Index", "cboe.titaniumconsolidated.oneoptions.spin.v1.0.10.messageindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.experts.length_too_small = ProtoExpert.new("cboe.titaniumconsolidated.oneoptions.spin.v1.0.10.lengthtoosmall", "Length too small to reach the end of its Packet Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Cboe TitaniumConsolidated OneOptions Spin 1.0.10 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.indexes = true

-- Register Cboe TitaniumConsolidated OneOptions Spin 1.0.10 Show Options
omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

-- Handle changed preferences
function omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.prefs.show_application_messages then
    show.application_messages = omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.prefs.show_application_messages
  end
  if show.headers ~= omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.prefs.show_headers then
    show.headers = omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.prefs.show_headers
  end
  if show.structs ~= omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.prefs.show_structs then
    show.structs = omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.prefs.show_structs
  end
  if show.indexes ~= omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.prefs.show_indexes then
    show.indexes = omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.prefs.show_indexes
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
-- Cboe TitaniumConsolidated OneOptions Spin 1.0.10 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Feed Symbol: Symbol right padded with spaces.

cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.feed_symbol = {}

-- Size: Feed Symbol
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.feed_symbol.size = 6

-- Display: Feed Symbol
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.feed_symbol.display = function(value)
  return "Feed Symbol: "..value
end

-- Dissect: Feed Symbol
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.feed_symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.feed_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.feed_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.feed_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Filler: (space filled)

cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.filler = {}

-- Size: Filler
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.filler.size = 2

-- Display: Filler
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.filler.display = function(value)
  return "Filler: "..value
end

-- Dissect: Filler
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.filler.dissect = function(buffer, offset, packet, parent)
  local length = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.filler.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.filler.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.filler, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Count: Number of Symbol Mapping messages which will be contained in this spin.

cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.instrument_count = {}

-- Size: Instrument Count
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.instrument_count.size = 4

-- Parse: Instrument Count
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.instrument_count.parse = TvbRange.le_uint

-- Display: Instrument Count
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.instrument_count.display = function(value)
  return "Instrument Count: "..value
end

-- Dissect: Instrument Count
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.instrument_count.dissect = function(buffer, offset, packet, parent)
  local length = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.instrument_count.size
  local range = buffer(offset, length)
  local value = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.instrument_count.parse(range)
  local display = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.instrument_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.instrument_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Definition Response Status: Accepted or reason for reject.

cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.instrument_definition_response_status = {}

-- Size: Instrument Definition Response Status
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.instrument_definition_response_status.size = 1

-- Parse: Instrument Definition Response Status
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.instrument_definition_response_status.parse = TvbRange.string

-- Display: Instrument Definition Response Status
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.instrument_definition_response_status.labels = {
  ["A"] = "Instrument Definition Response Status: Accepted (A)",
  ["O"] = "Instrument Definition Response Status: Out Of Range Sequence Must Be 0 (O)",
  ["S"] = "Instrument Definition Response Status: Spin Already In Progress Only One Spin Can Be Running At A Time (S)",
}

cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.instrument_definition_response_status.display = function(value)
  return cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.instrument_definition_response_status.labels[value] or "Instrument Definition Response Status: Unknown("..value..")"
end

-- Dissect: Instrument Definition Response Status
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.instrument_definition_response_status.dissect = function(buffer, offset, packet, parent)
  local length = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.instrument_definition_response_status.size
  local range = buffer(offset, length)
  local value = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.instrument_definition_response_status.parse(range)
  local display = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.instrument_definition_response_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.instrument_definition_response_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Length: Length of entire block of messages. Includes this header and Message Count messages to
-- follow

cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.length = {}

-- Size: Length
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.length.size = 2

-- Parse: Length
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.length.parse = TvbRange.le_uint

-- Display: Length
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.length.display = function(value)
  return "Length: "..value
end

-- Dissect: Length
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.length.size
  local range = buffer(offset, length)
  local value = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.length.parse(range)
  local display = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Login Response Status: Accepted or reason for reject.

cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.login_response_status = {}

-- Size: Login Response Status
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.login_response_status.size = 1

-- Parse: Login Response Status
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.login_response_status.parse = TvbRange.string

-- Display: Login Response Status
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.login_response_status.labels = {
  ["A"] = "Login Response Status: Login Accepted (A)",
  ["N"] = "Login Response Status: Not Authorized Invalid Username Password (N)",
  ["B"] = "Login Response Status: Session In Use (B)",
  ["S"] = "Login Response Status: Invalid Session (S)",
}

cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.login_response_status.display = function(value)
  return cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.login_response_status.labels[value] or "Login Response Status: Unknown("..value..")"
end

-- Dissect: Login Response Status
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.login_response_status.dissect = function(buffer, offset, packet, parent)
  local length = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.login_response_status.size
  local range = buffer(offset, length)
  local value = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.login_response_status.parse(range)
  local display = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.login_response_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.login_response_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages to follow this header

cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.message_count = {}

-- Size: Message Count
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.message_count.size = 1

-- Parse: Message Count
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.message_count.parse = TvbRange.uint

-- Display: Message Count
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.message_count.dissect = function(buffer, offset, packet, parent)
  local length = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.message_count.size
  local range = buffer(offset, length)
  local value = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.message_count.parse(range)
  local display = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Current Pitch message length

cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.message_length = {}

-- Size: Message Length
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.message_length.size = 1

-- Parse: Message Length
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.message_length.parse = TvbRange.uint

-- Display: Message Length
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.message_length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.message_length.size
  local range = buffer(offset, length)
  local value = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.message_length.parse(range)
  local display = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.message_type = {}

-- Size: Message Type
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.message_type.size = 1

-- Parse: Message Type
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.message_type.parse = TvbRange.uint

-- Display: Message Type
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.message_type.display = function(value)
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
  if value == 0x2E then
    return "Message Type: Symbol Mapping Message (0x2E)"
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
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.message_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.message_type.size
  local range = buffer(offset, length)
  local value = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.message_type.parse(range)
  local display = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Count: Always zero.

cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.order_count = {}

-- Size: Order Count
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.order_count.size = 4

-- Parse: Order Count
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.order_count.parse = TvbRange.le_uint

-- Display: Order Count
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.order_count.display = function(value)
  return "Order Count: "..value
end

-- Dissect: Order Count
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.order_count.dissect = function(buffer, offset, packet, parent)
  local length = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.order_count.size
  local range = buffer(offset, length)
  local value = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.order_count.parse(range)
  local display = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.order_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.order_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Osi Symbol: OSI Symbol.

cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.osi_symbol = {}

-- Size: Osi Symbol
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.osi_symbol.size = 21

-- Display: Osi Symbol
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.osi_symbol.display = function(value)
  return "Osi Symbol: "..value
end

-- Dissect: Osi Symbol
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.osi_symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.osi_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.osi_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.osi_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Password: Password supplied by Cboe.

cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.password = {}

-- Size: Password
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.password.size = 10

-- Display: Password
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.password.display = function(value)
  return "Password: "..value
end

-- Dissect: Password
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.password.dissect = function(buffer, offset, packet, parent)
  local length = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.password.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.password.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.password, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence: Spin is available which is current through this sequence number.

cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.sequence = {}

-- Size: Sequence
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.sequence.size = 4

-- Parse: Sequence
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.sequence.parse = TvbRange.le_uint

-- Display: Sequence
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.sequence.display = function(value)
  return "Sequence: "..value
end

-- Dissect: Sequence
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.sequence.dissect = function(buffer, offset, packet, parent)
  local length = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.sequence.size
  local range = buffer(offset, length)
  local value = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.sequence.parse(range)
  local display = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.sequence.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.sequence, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Sub Id: SessionSubId supplied by Cboe.

cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.session_sub_id = {}

-- Size: Session Sub Id
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.session_sub_id.size = 4

-- Display: Session Sub Id
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.session_sub_id.display = function(value)
  return "Session Sub Id: "..value
end

-- Dissect: Session Sub Id
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.session_sub_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.session_sub_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.session_sub_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.session_sub_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Spin Response Status: Accepted or reason for reject.

cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.spin_response_status = {}

-- Size: Spin Response Status
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.spin_response_status.size = 1

-- Parse: Spin Response Status
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.spin_response_status.parse = TvbRange.string

-- Display: Spin Response Status
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.spin_response_status.labels = {
  ["A"] = "Spin Response Status: Accepted (A)",
  ["O"] = "Spin Response Status: Out Of Range Sequence Requested Is Greater Than Sequence Available By The Next Spin (O)",
  ["S"] = "Spin Response Status: Spin Already In Progress Only One Spin Can Be Running At A Time (S)",
}

cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.spin_response_status.display = function(value)
  return cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.spin_response_status.labels[value] or "Spin Response Status: Unknown("..value..")"
end

-- Dissect: Spin Response Status
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.spin_response_status.dissect = function(buffer, offset, packet, parent)
  local length = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.spin_response_status.size
  local range = buffer(offset, length)
  local value = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.spin_response_status.parse(range)
  local display = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.spin_response_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.spin_response_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Condition: Symbol condition indicator.

cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.symbol_condition = {}

-- Size: Symbol Condition
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.symbol_condition.size = 1

-- Parse: Symbol Condition
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.symbol_condition.parse = TvbRange.string

-- Display: Symbol Condition
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.symbol_condition.labels = {
  ["N"] = "Symbol Condition: Normal (N)",
  ["C"] = "Symbol Condition: Closing Only (C)",
}

cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.symbol_condition.display = function(value)
  return cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.symbol_condition.labels[value] or "Symbol Condition: Unknown("..value..")"
end

-- Dissect: Symbol Condition
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.symbol_condition.dissect = function(buffer, offset, packet, parent)
  local length = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.symbol_condition.size
  local range = buffer(offset, length)
  local value = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.symbol_condition.parse(range)
  local display = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.symbol_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.symbol_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Replay Message Count: Number of Trade and Trade Break messages which will be contained in
-- this spin.

cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.trade_replay_message_count = {}

-- Size: Trade Replay Message Count
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.trade_replay_message_count.size = 8

-- Parse: Trade Replay Message Count
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.trade_replay_message_count.parse = TvbRange.le_uint64

-- Display: Trade Replay Message Count
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.trade_replay_message_count.display = function(value)
  return "Trade Replay Message Count: "..value
end

-- Dissect: Trade Replay Message Count
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.trade_replay_message_count.dissect = function(buffer, offset, packet, parent)
  local length = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.trade_replay_message_count.size
  local range = buffer(offset, length)
  local value = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.trade_replay_message_count.parse(range)
  local display = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.trade_replay_message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.trade_replay_message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Replay Response Status: Accepted or reason for reject.

cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.trade_replay_response_status = {}

-- Size: Trade Replay Response Status
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.trade_replay_response_status.size = 1

-- Parse: Trade Replay Response Status
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.trade_replay_response_status.parse = TvbRange.string

-- Display: Trade Replay Response Status
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.trade_replay_response_status.labels = {
  ["A"] = "Trade Replay Response Status: Accepted (A)",
  ["O"] = "Trade Replay Response Status: Out Of Range Sequence Must Be 0 (O)",
  ["U"] = "Trade Replay Response Status: Trade Replay Functionality Is Not Available On This Unit (U)",
  ["S"] = "Trade Replay Response Status: Spin Already In Progress Only One Spin Can Be Running At A Time (S)",
}

cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.trade_replay_response_status.display = function(value)
  return cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.trade_replay_response_status.labels[value] or "Trade Replay Response Status: Unknown("..value..")"
end

-- Dissect: Trade Replay Response Status
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.trade_replay_response_status.dissect = function(buffer, offset, packet, parent)
  local length = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.trade_replay_response_status.size
  local range = buffer(offset, length)
  local value = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.trade_replay_response_status.parse(range)
  local display = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.trade_replay_response_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.trade_replay_response_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying: Symbol of underlying equity right padded with spaces.

cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.underlying = {}

-- Size: Underlying
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.underlying.size = 8

-- Display: Underlying
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.underlying.display = function(value)
  return "Underlying: "..value
end

-- Dissect: Underlying
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.underlying.dissect = function(buffer, offset, packet, parent)
  local length = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.underlying.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.underlying.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.underlying, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unit: Unit that applies to messages included in this header

cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.unit = {}

-- Size: Unit
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.unit.size = 1

-- Parse: Unit
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.unit.parse = TvbRange.uint

-- Display: Unit
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.unit.display = function(value)
  return "Unit: "..value
end

-- Dissect: Unit
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.unit.dissect = function(buffer, offset, packet, parent)
  local length = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.unit.size
  local range = buffer(offset, length)
  local value = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.unit.parse(range)
  local display = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.unit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.unit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Username: Username supplied by Cboe.

cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.username = {}

-- Size: Username
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.username.size = 4

-- Display: Username
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.username.display = function(value)
  return "Username: "..value
end

-- Dissect: Username
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.username.dissect = function(buffer, offset, packet, parent)
  local length = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.username.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.username, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Cboe TitaniumConsolidated OneOptions Spin 1.0.10
-----------------------------------------------------------------------

-- ***********************************************************************
-- Trade Replay Finished Message: The Trade Replay Finished message is sent to indicate that all
-- Trade and Trade Break messages for this unit have been sent. A Trade Replay Finished message is
-- only sent if a Trade Replay Request message was not rejected.

cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.trade_replay_finished_message = {}

-- Display: Trade Replay Finished Message
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.trade_replay_finished_message.display = function(packet, parent, length)
  return "Trade Replay Finished Message"
end


-- Dissect: Trade Replay Finished Message
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.trade_replay_finished_message.dissect = function(buffer, offset, packet, parent)
  local display = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.trade_replay_finished_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Trade Replay Response Message: The Trade Replay Response message is sent in response to a user's
-- Trade Replay Request message indicating whether a spin will be sent.

cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.trade_replay_response_message = {}

-- Size: Trade Replay Response Message
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.trade_replay_response_message.size =
  cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.sequence.size + 
  cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.trade_replay_message_count.size + 
  cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.trade_replay_response_status.size

-- Display: Trade Replay Response Message
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.trade_replay_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Replay Response Message
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.trade_replay_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence: Binary
  index, sequence = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.sequence.dissect(buffer, index, packet, parent)

  -- Trade Replay Message Count: Binary
  index, trade_replay_message_count = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.trade_replay_message_count.dissect(buffer, index, packet, parent)

  -- Trade Replay Response Status: Alphanumeric
  index, trade_replay_response_status = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.trade_replay_response_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Replay Response Message
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.trade_replay_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.trade_replay_response_message, buffer(offset, 0))
    local index = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.trade_replay_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.trade_replay_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.trade_replay_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Replay Request Message: The Trade Replay Request message is used by a user's process to
-- request transmission of all Trade and Trade Break messages previously emitted by this unit prior
-- to receiving the user's Trade Replay Request message.

cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.trade_replay_request_message = {}

-- Size: Trade Replay Request Message
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.trade_replay_request_message.size =
  cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.sequence.size

-- Display: Trade Replay Request Message
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.trade_replay_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Replay Request Message
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.trade_replay_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence: Binary
  index, sequence = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.sequence.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Replay Request Message
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.trade_replay_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.trade_replay_request_message, buffer(offset, 0))
    local index = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.trade_replay_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.trade_replay_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.trade_replay_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Symbol Mapping Message: Symbol Mapping messages are sent in response to an Accepted Instrument
-- Definition Request message.

cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.symbol_mapping_message = {}

-- Size: Symbol Mapping Message
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.symbol_mapping_message.size =
  cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.feed_symbol.size + 
  cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.osi_symbol.size + 
  cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.symbol_condition.size + 
  cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.underlying.size

-- Display: Symbol Mapping Message
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.symbol_mapping_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Mapping Message
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.symbol_mapping_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Feed Symbol: Printable ASCII
  index, feed_symbol = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.feed_symbol.dissect(buffer, index, packet, parent)

  -- Osi Symbol: Printable ASCII
  index, osi_symbol = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.osi_symbol.dissect(buffer, index, packet, parent)

  -- Symbol Condition: Alphanumeric
  index, symbol_condition = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.symbol_condition.dissect(buffer, index, packet, parent)

  -- Underlying: Alphanumeric
  index, underlying = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.underlying.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Symbol Mapping Message
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.symbol_mapping_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.symbol_mapping_message, buffer(offset, 0))
    local index = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.symbol_mapping_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.symbol_mapping_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.symbol_mapping_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Instrument Definition Finished Message: The Instrument Definition Finished message is sent to
-- indicate that all Symbol Mapping messages for this unit have been sent. An Instrument Definition
-- Finished message is only sent if an Instrument Definition Request message was not rejected.

cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.instrument_definition_finished_message = {}

-- Display: Instrument Definition Finished Message
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.instrument_definition_finished_message.display = function(packet, parent, length)
  return "Instrument Definition Finished Message"
end


-- Dissect: Instrument Definition Finished Message
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.instrument_definition_finished_message.dissect = function(buffer, offset, packet, parent)
  local display = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.instrument_definition_finished_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Instrument Definition Response Message: The Instrument Definition Response message is sent in
-- response to a user's Instrument Definition Request message indicating whether a spin will be
-- sent.

cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.instrument_definition_response_message = {}

-- Size: Instrument Definition Response Message
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.instrument_definition_response_message.size =
  cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.sequence.size + 
  cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.instrument_count.size + 
  cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.instrument_definition_response_status.size

-- Display: Instrument Definition Response Message
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.instrument_definition_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument Definition Response Message
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.instrument_definition_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence: Binary
  index, sequence = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.sequence.dissect(buffer, index, packet, parent)

  -- Instrument Count: Binary
  index, instrument_count = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.instrument_count.dissect(buffer, index, packet, parent)

  -- Instrument Definition Response Status: Alphanumeric
  index, instrument_definition_response_status = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.instrument_definition_response_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Instrument Definition Response Message
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.instrument_definition_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.instrument_definition_response_message, buffer(offset, 0))
    local index = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.instrument_definition_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.instrument_definition_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.instrument_definition_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Instrument Definition Request Message: The Instrument Definition Request message is used by a
-- user's process to request transmission of this unit's Symbol Mappings.

cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.instrument_definition_request_message = {}

-- Size: Instrument Definition Request Message
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.instrument_definition_request_message.size =
  cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.sequence.size

-- Display: Instrument Definition Request Message
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.instrument_definition_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument Definition Request Message
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.instrument_definition_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence: Binary
  index, sequence = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.sequence.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Instrument Definition Request Message
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.instrument_definition_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.instrument_definition_request_message, buffer(offset, 0))
    local index = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.instrument_definition_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.instrument_definition_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.instrument_definition_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Spin Finished Message: The Spin Finished message is sent to indicate that all messages for the
-- spin requested have been sent. A Spin Finished message is only sent if a Spin Request message was
-- not rejected.

cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.spin_finished_message = {}

-- Size: Spin Finished Message
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.spin_finished_message.size =
  cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.sequence.size

-- Display: Spin Finished Message
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.spin_finished_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Spin Finished Message
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.spin_finished_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence: Binary
  index, sequence = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.sequence.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Spin Finished Message
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.spin_finished_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.spin_finished_message, buffer(offset, 0))
    local index = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.spin_finished_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.spin_finished_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.spin_finished_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Spin Response Message: The Spin Response message is sent in response to a user's Spin Request
-- message indicating whether a spin will be sent.

cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.spin_response_message = {}

-- Size: Spin Response Message
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.spin_response_message.size =
  cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.sequence.size + 
  cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.order_count.size + 
  cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.spin_response_status.size

-- Display: Spin Response Message
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.spin_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Spin Response Message
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.spin_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence: Binary
  index, sequence = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.sequence.dissect(buffer, index, packet, parent)

  -- Order Count: Binary
  index, order_count = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.order_count.dissect(buffer, index, packet, parent)

  -- Spin Response Status: Alphanumeric
  index, spin_response_status = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.spin_response_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Spin Response Message
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.spin_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.spin_response_message, buffer(offset, 0))
    local index = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.spin_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.spin_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.spin_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Spin Request Message: The Spin Request message is used by a user's process to request
-- transmission of a spin of the unit's order book.

cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.spin_request_message = {}

-- Size: Spin Request Message
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.spin_request_message.size =
  cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.sequence.size

-- Display: Spin Request Message
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.spin_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Spin Request Message
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.spin_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence: Binary
  index, sequence = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.sequence.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Spin Request Message
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.spin_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.spin_request_message, buffer(offset, 0))
    local index = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.spin_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.spin_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.spin_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Spin Image Available Message: The Spin Image Available message is sent once per second and
-- indicates through what sequence number a spin is available.

cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.spin_image_available_message = {}

-- Size: Spin Image Available Message
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.spin_image_available_message.size =
  cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.sequence.size

-- Display: Spin Image Available Message
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.spin_image_available_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Spin Image Available Message
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.spin_image_available_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence: Binary
  index, sequence = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.sequence.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Spin Image Available Message
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.spin_image_available_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.spin_image_available_message, buffer(offset, 0))
    local index = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.spin_image_available_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.spin_image_available_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.spin_image_available_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Response Message: The Login Response message is sent by the Spin Server to a user's process
-- in response to a Login message. The status field is used to reflect an accepted login or the
-- reason the session was not accepted. If login fails, the connection will be dropped after the
-- Login Response message is sent.

cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.login_response_message = {}

-- Size: Login Response Message
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.login_response_message.size =
  cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.login_response_status.size

-- Display: Login Response Message
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.login_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Response Message
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.login_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Login Response Status: Alphanumeric
  index, login_response_status = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.login_response_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Response Message
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.login_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.login_response_message, buffer(offset, 0))
    local index = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.login_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.login_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.login_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Message: The Login message is the first message sent to the Spin Server by a user's process
-- after the connection to the Spin Server is established. Failure to login before sending any other
-- message type will result in the connection being dropped by the Spin Server. The format of the
-- Login message for the Spin Server is identical to that of the GRP.

cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.login_message = {}

-- Size: Login Message
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.login_message.size =
  cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.session_sub_id.size + 
  cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.username.size + 
  cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.filler.size + 
  cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.password.size

-- Display: Login Message
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.login_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Message
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.login_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Sub Id: Alphanumeric
  index, session_sub_id = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.session_sub_id.dissect(buffer, index, packet, parent)

  -- Username: Alphanumeric
  index, username = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.username.dissect(buffer, index, packet, parent)

  -- Filler: Alphanumeric
  index, filler = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.filler.dissect(buffer, index, packet, parent)

  -- Password: Alphanumeric
  index, password = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.password.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Message
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.login_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.login_message, buffer(offset, 0))
    local index = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.login_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.login_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.login_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.payload = {}

-- Dissect: Payload
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.payload.dissect = function(buffer, offset, packet, parent, message_type)
  -- Dissect Login Message
  if message_type == 0x01 then
    return cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.login_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Login Response Message
  if message_type == 0x02 then
    return cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.login_response_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Spin Image Available Message
  if message_type == 0x80 then
    return cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.spin_image_available_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Spin Request Message
  if message_type == 0x81 then
    return cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.spin_request_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Spin Response Message
  if message_type == 0x82 then
    return cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.spin_response_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Spin Finished Message
  if message_type == 0x83 then
    return cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.spin_finished_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Instrument Definition Request Message
  if message_type == 0x84 then
    return cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.instrument_definition_request_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Instrument Definition Response Message
  if message_type == 0x85 then
    return cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.instrument_definition_response_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Instrument Definition Finished Message
  if message_type == 0x86 then
    return cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.instrument_definition_finished_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Symbol Mapping Message
  if message_type == 0x2E then
    return cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.symbol_mapping_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Replay Request Message
  if message_type == 0x87 then
    return cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.trade_replay_request_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Replay Response Message
  if message_type == 0x88 then
    return cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.trade_replay_response_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Replay Finished Message
  if message_type == 0x89 then
    return cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.trade_replay_finished_message.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header

cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.message_header = {}

-- Size: Message Header
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.message_header.size =
  cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.message_length.size + 
  cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.message_type.size

-- Display: Message Header
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 1 Byte Unsigned Fixed Width Integer
  index, message_length = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Unsigned Fixed Width Integer Enum with 13 values
  index, message_type = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.message_header, buffer(offset, 0))
    local index = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message

cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.message = {}

-- Read runtime size of: Message
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 1):uint()

  return message_length
end

-- Display: Message
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):uint()

  -- Payload: Runtime Type with 13 branches
  index = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.message, buffer(offset, 0))
    local current = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- Heartbeat: Cboe Pitch heartbeat packet

cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.heartbeat = {}

-- Display: Heartbeat
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Messages: Branch

cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.messages = {}

-- Dispatch: Messages
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.messages.dispatch = {
  [0] = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.heartbeat.dissect,
}

-- Dissect: Messages
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.messages.dispatch[message_count]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Repeating: Message
  for message_index = 1, message_count do

    -- Dependency element: Message Length
    local message_length = buffer(offset, 1):uint()

    -- Message: Struct of 2 fields
    offset = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-- ***********************************************************************
-- Packet Header

cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.packet_header = {}

-- Size: Packet Header
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.packet_header.size =
  cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.length.size + 
  cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.message_count.size + 
  cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.unit.size + 
  cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.sequence.size

-- Display: Packet Header
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Length: 2 Byte Unsigned Fixed Width Integer
  index, length = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.length.dissect(buffer, index, packet, parent)

  -- Message Count: 1 Byte Unsigned Fixed Width Integer
  index, message_count = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.message_count.dissect(buffer, index, packet, parent)

  -- Unit: 1 Byte Unsigned Fixed Width Integer
  index, unit = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.unit.dissect(buffer, index, packet, parent)

  -- Sequence: Binary
  index, sequence = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.sequence.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Packet Header
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.fields.packet_header, buffer(offset, 0))
    local index = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Pitch Tcp Packet

cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.packet = {}

-- Verify required size of Tcp packet
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.packet.requiredsize = function(buffer)
  return buffer:len() >= cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.packet_header.size
end

-- Dissect Packet
cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Packet Header: Struct of 4 fields
  index, packet_header = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 6, 1):uint()

  -- Messages: Runtime Type with 2 branches
  index = cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.init()
end

-- Dissector for Cboe TitaniumConsolidated OneOptions Spin 1.0.10
function omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.name

  local length = buffer:len()
  local index = 0

  -- Dissect each message the segment carries
  while index < length do
    local remaining = length - index

    -- The message length lives in the header: wait for the header before reading it
    if remaining < cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.packet_header.size then
      packet.desegment_offset = index
      packet.desegment_len = DESEGMENT_ONE_MORE_SEGMENT
      return length
    end

    local size = buffer(index, 2):le_uint()
    -- Stop where the size cannot hold what it is read from: no message after it can be found
    if size < 8 then
      parent:add_proto_expert_info(omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.experts.length_too_small, "Packet of "..size.." bytes ends inside its Packet Header")
      return length
    end

    -- A message split across segments: ask TCP for exactly the bytes still missing
    if remaining < size then
      packet.desegment_offset = index
      packet.desegment_len = size - remaining
      return length
    end

    local protocol = tree.add(parent, omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10, buffer(index, size), omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.description, "("..size.." Bytes)")
    cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.packet.dissect(buffer(index, size):tvb(), packet, protocol)
    tree.set_len(protocol, size)
    index = index + size
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Cboe TitaniumConsolidated OneOptions Spin 1.0.10 (Tcp)
local function omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10_tcp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10
  omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Cboe TitaniumConsolidated OneOptions Spin 1.0.10
omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10:register_heuristic("tcp", omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10_tcp_heuristic)

-- Register Cboe TitaniumConsolidated OneOptions Spin 1.0.10 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_cboe_titaniumconsolidated_oneoptions_spin_v1_0_10)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Chicago Board Options Exchange
--   Version: 1.0.10
--   Date: Wednesday, April 1, 2026
--   Specification: Cboe_Options_One_Feed_Specification.pdf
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
