-----------------------------------------------------------------------
-- Memx MemxEquities CommonHeader Tcp v1.2 Lua Wireshark Dissector
--
-- Protocol:
--   Organization: The Members Exchange
--   Version: 1.2
--   Publication: Thursday, October 23, 2025
--   Model: Memx.MemxEquities.CommonHeader.Tcp.v1.2
--   Specification: MEMX-TCP-v1_2.pdf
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
-----------------------------------------------------------------------

-- Memx MemxEquities CommonHeader Tcp 1.2 Protocol
local omi_memx_memxequities_commonheader_tcp_v1_2 = Proto("Omi.Memx.MemxEquities.CommonHeader.Tcp.v1.2", "Memx MemxEquities CommonHeader Tcp 1.2")

-- Protocol table
local memx_memxequities_commonheader_tcp_v1_2 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Memx MemxEquities CommonHeader Tcp 1.2 Fields
omi_memx_memxequities_commonheader_tcp_v1_2.fields.client_sbe_message = ProtoField.new("Client Sbe Message", "memx.memxequities.commonheader.tcp.v1.2.clientsbemessage", ftypes.BYTES, nil, nil, nil, "The wrapped protocol's sbe message, read as the bytes remaining in the frame")
omi_memx_memxequities_commonheader_tcp_v1_2.fields.count = ProtoField.new("Count", "memx.memxequities.commonheader.tcp.v1.2.count", ftypes.UINT32, nil, nil, nil, "Total number of messages to include in the replay")
omi_memx_memxequities_commonheader_tcp_v1_2.fields.login_reject_code = ProtoField.new("Login Reject Code", "memx.memxequities.commonheader.tcp.v1.2.loginrejectcode", ftypes.STRING, nil, nil, nil, "The code for the rejection type")
omi_memx_memxequities_commonheader_tcp_v1_2.fields.max_sequence_number = ProtoField.new("Max Sequence Number", "memx.memxequities.commonheader.tcp.v1.2.maxsequencenumber", ftypes.UINT64, nil, nil, nil, "The maximum sequence number currently published on this stream")
omi_memx_memxequities_commonheader_tcp_v1_2.fields.message_count = ProtoField.new("Message Count", "memx.memxequities.commonheader.tcp.v1.2.messagecount", ftypes.UINT32, nil, nil, nil, "The number of messages which were sent in the replay")
omi_memx_memxequities_commonheader_tcp_v1_2.fields.message_length = ProtoField.new("Message Length", "memx.memxequities.commonheader.tcp.v1.2.messagelength", ftypes.UINT16, nil, nil, nil, "Total bytes following the header (does not include this header)")
omi_memx_memxequities_commonheader_tcp_v1_2.fields.message_type = ProtoField.new("Message Type", "memx.memxequities.commonheader.tcp.v1.2.messagetype", ftypes.UINT8, nil, nil, nil, "Code identifying this message type")
omi_memx_memxequities_commonheader_tcp_v1_2.fields.next_sequence_number = ProtoField.new("Next Sequence Number", "memx.memxequities.commonheader.tcp.v1.2.nextsequencenumber", ftypes.UINT64, nil, nil, nil, "The first requested sequence number")
omi_memx_memxequities_commonheader_tcp_v1_2.fields.pending_message_count = ProtoField.new("Pending Message Count", "memx.memxequities.commonheader.tcp.v1.2.pendingmessagecount", ftypes.UINT32, nil, nil, nil, "The number of messages to be delivered in this replay")
omi_memx_memxequities_commonheader_tcp_v1_2.fields.replay_reject_code = ProtoField.new("Replay Reject Code", "memx.memxequities.commonheader.tcp.v1.2.replayrejectcode", ftypes.STRING, nil, nil, nil, "The code for the rejection type")
omi_memx_memxequities_commonheader_tcp_v1_2.fields.server_sbe_message = ProtoField.new("Server Sbe Message", "memx.memxequities.commonheader.tcp.v1.2.serversbemessage", ftypes.BYTES, nil, nil, nil, "The wrapped protocol's sbe message, read as the bytes remaining in the frame")
omi_memx_memxequities_commonheader_tcp_v1_2.fields.session_id = ProtoField.new("Session Id", "memx.memxequities.commonheader.tcp.v1.2.sessionid", ftypes.UINT64, nil, nil, nil, "The identifier for the session for which data is desired")
omi_memx_memxequities_commonheader_tcp_v1_2.fields.stream_reject_code = ProtoField.new("Stream Reject Code", "memx.memxequities.commonheader.tcp.v1.2.streamrejectcode", ftypes.STRING, nil, nil, nil, "The code for the rejection type")
omi_memx_memxequities_commonheader_tcp_v1_2.fields.supported_request_mode = ProtoField.new("Supported Request Mode", "memx.memxequities.commonheader.tcp.v1.2.supportedrequestmode", ftypes.STRING, nil, nil, nil, "The request mode that this connection supports")
omi_memx_memxequities_commonheader_tcp_v1_2.fields.token = ProtoField.new("Token", "memx.memxequities.commonheader.tcp.v1.2.token", ftypes.STRING, nil, nil, nil, "Login Token")
omi_memx_memxequities_commonheader_tcp_v1_2.fields.token_type = ProtoField.new("Token Type", "memx.memxequities.commonheader.tcp.v1.2.tokentype", ftypes.STRING, nil, nil, nil, "Login Token type")
omi_memx_memxequities_commonheader_tcp_v1_2.fields.total_sequence_count = ProtoField.new("Total Sequence Count", "memx.memxequities.commonheader.tcp.v1.2.totalsequencecount", ftypes.UINT64, nil, nil, nil, "The count of messages that were sent on this stream")

-- Memx MemxEquities CommonHeader Tcp 1.2 Framing
omi_memx_memxequities_commonheader_tcp_v1_2.fields.client_packet = ProtoField.new("Client Packet", "memx.memxequities.commonheader.tcp.v1.2.clientpacket", ftypes.STRING, nil, nil, nil, "Memx Tcp packet sent by the firm to Memx")
omi_memx_memxequities_commonheader_tcp_v1_2.fields.common_header = ProtoField.new("Common Header", "memx.memxequities.commonheader.tcp.v1.2.commonheader", ftypes.STRING, nil, nil, nil, "Tcp Common Header")
omi_memx_memxequities_commonheader_tcp_v1_2.fields.server_packet = ProtoField.new("Server Packet", "memx.memxequities.commonheader.tcp.v1.2.serverpacket", ftypes.STRING, nil, nil, nil, "Memx Tcp packet sent by Memx to the firm")

-- Memx MemxEquities CommonHeader 1.2 Session Messages
omi_memx_memxequities_commonheader_tcp_v1_2.fields.end_of_session_message = ProtoField.new("End Of Session Message", "memx.memxequities.commonheader.tcp.v1.2.endofsessionmessage", ftypes.BYTES, nil, nil, nil, "No additional messages will be received on the previously active session once this message has been received")
omi_memx_memxequities_commonheader_tcp_v1_2.fields.heartbeat_message = ProtoField.new("Heartbeat Message", "memx.memxequities.commonheader.tcp.v1.2.heartbeatmessage", ftypes.BYTES, nil, nil, nil, "Heartbeats are sent from the client to the server, and the server to the client periodically")
omi_memx_memxequities_commonheader_tcp_v1_2.fields.login_accepted_message = ProtoField.new("Login Accepted Message", "memx.memxequities.commonheader.tcp.v1.2.loginacceptedmessage", ftypes.STRING, nil, nil, nil, "Memx Tcp Login Accepted Message")
omi_memx_memxequities_commonheader_tcp_v1_2.fields.login_rejected_message = ProtoField.new("Login Rejected Message", "memx.memxequities.commonheader.tcp.v1.2.loginrejectedmessage", ftypes.STRING, nil, nil, nil, "Memx Tcp Login Rejected Message")
omi_memx_memxequities_commonheader_tcp_v1_2.fields.login_request_message = ProtoField.new("Login Request Message", "memx.memxequities.commonheader.tcp.v1.2.loginrequestmessage", ftypes.STRING, nil, nil, nil, "Memx Tcp Login message")
omi_memx_memxequities_commonheader_tcp_v1_2.fields.replay_all_request_message = ProtoField.new("Replay All Request Message", "memx.memxequities.commonheader.tcp.v1.2.replayallrequestmessage", ftypes.STRING, nil, nil, nil, "Memx Tcp Replay All Request message")
omi_memx_memxequities_commonheader_tcp_v1_2.fields.replay_begin_message = ProtoField.new("Replay Begin Message", "memx.memxequities.commonheader.tcp.v1.2.replaybeginmessage", ftypes.STRING, nil, nil, nil, "Memx Tcp Replay Begin Message")
omi_memx_memxequities_commonheader_tcp_v1_2.fields.replay_complete_message = ProtoField.new("Replay Complete Message", "memx.memxequities.commonheader.tcp.v1.2.replaycompletemessage", ftypes.STRING, nil, nil, nil, "Memx Tcp Replay Complete Message")
omi_memx_memxequities_commonheader_tcp_v1_2.fields.replay_rejected_message = ProtoField.new("Replay Rejected Message", "memx.memxequities.commonheader.tcp.v1.2.replayrejectedmessage", ftypes.STRING, nil, nil, nil, "Memx Tcp Replay Rejected Message")
omi_memx_memxequities_commonheader_tcp_v1_2.fields.replay_request_message = ProtoField.new("Replay Request Message", "memx.memxequities.commonheader.tcp.v1.2.replayrequestmessage", ftypes.STRING, nil, nil, nil, "Memx Tcp Replay Request message")
omi_memx_memxequities_commonheader_tcp_v1_2.fields.sequenced_message = ProtoField.new("Sequenced Message", "memx.memxequities.commonheader.tcp.v1.2.sequencedmessage", ftypes.STRING, nil, nil, nil, "Memx Tcp sequenced message")
omi_memx_memxequities_commonheader_tcp_v1_2.fields.start_of_session_message = ProtoField.new("Start Of Session Message", "memx.memxequities.commonheader.tcp.v1.2.startofsessionmessage", ftypes.STRING, nil, nil, nil, "Memx Tcp Start of Session Message")
omi_memx_memxequities_commonheader_tcp_v1_2.fields.stream_begin_message = ProtoField.new("Stream Begin Message", "memx.memxequities.commonheader.tcp.v1.2.streambeginmessage", ftypes.STRING, nil, nil, nil, "Memx Tcp Stream Begin Message")
omi_memx_memxequities_commonheader_tcp_v1_2.fields.stream_complete_message = ProtoField.new("Stream Complete Message", "memx.memxequities.commonheader.tcp.v1.2.streamcompletemessage", ftypes.STRING, nil, nil, nil, "Memx Tcp Stream Complete Message")
omi_memx_memxequities_commonheader_tcp_v1_2.fields.stream_rejected_message = ProtoField.new("Stream Rejected Message", "memx.memxequities.commonheader.tcp.v1.2.streamrejectedmessage", ftypes.STRING, nil, nil, nil, "Memx Tcp Stream Rejected Message")
omi_memx_memxequities_commonheader_tcp_v1_2.fields.stream_request_message = ProtoField.new("Stream Request Message", "memx.memxequities.commonheader.tcp.v1.2.streamrequestmessage", ftypes.STRING, nil, nil, nil, "Memx Tcp Stream Request message")
omi_memx_memxequities_commonheader_tcp_v1_2.fields.unsequenced_message = ProtoField.new("Unsequenced Message", "memx.memxequities.commonheader.tcp.v1.2.unsequencedmessage", ftypes.STRING, nil, nil, nil, "Memx Tcp unsequenced message")

-----------------------------------------------------------------------
-- Memx MemxEquities CommonHeader Tcp 1.2 Formatting
-----------------------------------------------------------------------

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

-- Memx MemxEquities CommonHeader Tcp 1.2 Element Dissection Options
show.structs = true
show.headers = true
show.session_messages = true

-- Register Memx MemxEquities CommonHeader Tcp 1.2 Show Options
omi_memx_memxequities_commonheader_tcp_v1_2.prefs.acceptor_port = Pref.uint("Acceptor Port", 0, "Port the acceptor listens on; 0 resolves each frame's role from its conversation")
omi_memx_memxequities_commonheader_tcp_v1_2.prefs.assume_role = Pref.enum("Assume Role", 0, "Connection role assumed for every frame, for captures that start mid conversation", role_enum, false)
omi_memx_memxequities_commonheader_tcp_v1_2.prefs.swap_sides = Pref.bool("Swap Sides", false, "The first frame seen of each conversation was the acceptor's, not the initiator's; for captures that start mid conversation")
omi_memx_memxequities_commonheader_tcp_v1_2.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_memx_memxequities_commonheader_tcp_v1_2.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_memx_memxequities_commonheader_tcp_v1_2.prefs.show_session_messages = Pref.bool("Show Session Messages", show.session_messages, "Parse and add Session Messages to protocol tree")

-- Handle changed preferences
function omi_memx_memxequities_commonheader_tcp_v1_2.prefs_changed()

  -- Check if preferences have changed
  if show.headers ~= omi_memx_memxequities_commonheader_tcp_v1_2.prefs.show_headers then
    show.headers = omi_memx_memxequities_commonheader_tcp_v1_2.prefs.show_headers
  end
  if show.session_messages ~= omi_memx_memxequities_commonheader_tcp_v1_2.prefs.show_session_messages then
    show.session_messages = omi_memx_memxequities_commonheader_tcp_v1_2.prefs.show_session_messages
  end
  if show.structs ~= omi_memx_memxequities_commonheader_tcp_v1_2.prefs.show_structs then
    show.structs = omi_memx_memxequities_commonheader_tcp_v1_2.prefs.show_structs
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
-- Memx MemxEquities CommonHeader Tcp 1.2 Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Client Sbe Message: The wrapped protocol's sbe message, read as the bytes remaining in the frame

memx_memxequities_commonheader_tcp_v1_2.client_sbe_message = {}

-- Display: Client Sbe Message
memx_memxequities_commonheader_tcp_v1_2.client_sbe_message.display = function(value)
  return "Client Sbe Message: "..value
end

-- Dissect runtime sized field: Client Sbe Message
memx_memxequities_commonheader_tcp_v1_2.client_sbe_message.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:bytes():tohex(false, " ")
  local display = memx_memxequities_commonheader_tcp_v1_2.client_sbe_message.display(value, packet, parent, size)

  tree.add(parent, omi_memx_memxequities_commonheader_tcp_v1_2.fields.client_sbe_message, range, range:raw(), display)

  return offset + size, value
end

-----------------------------------------------------------------------
-- Count: Total number of messages to include in the replay

memx_memxequities_commonheader_tcp_v1_2.count = {}

-- Size: Count
memx_memxequities_commonheader_tcp_v1_2.count.size = 4

-- Parse: Count
memx_memxequities_commonheader_tcp_v1_2.count.parse = TvbRange.uint

-- Display: Count
memx_memxequities_commonheader_tcp_v1_2.count.display = function(value)
  return "Count: "..value
end

-- Dissect: Count
memx_memxequities_commonheader_tcp_v1_2.count.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_commonheader_tcp_v1_2.count.size
  local range = buffer(offset, length)
  local value = memx_memxequities_commonheader_tcp_v1_2.count.parse(range)
  local display = memx_memxequities_commonheader_tcp_v1_2.count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_commonheader_tcp_v1_2.fields.count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Login Reject Code: The code for the rejection type

memx_memxequities_commonheader_tcp_v1_2.login_reject_code = {}

-- Size: Login Reject Code
memx_memxequities_commonheader_tcp_v1_2.login_reject_code.size = 1

-- Parse: Login Reject Code
memx_memxequities_commonheader_tcp_v1_2.login_reject_code.parse = TvbRange.string

-- Display: Login Reject Code
memx_memxequities_commonheader_tcp_v1_2.login_reject_code.labels = {
  ["T"] = "Login Reject Code: Malformed Token (T)",
  ["U"] = "Login Reject Code: Token Type Unsupported (U)",
  ["V"] = "Login Reject Code: Token Type Invalid (V)",
  ["A"] = "Login Reject Code: Authorization Failed (A)",
}

memx_memxequities_commonheader_tcp_v1_2.login_reject_code.display = function(value)
  return memx_memxequities_commonheader_tcp_v1_2.login_reject_code.labels[value] or "Login Reject Code: Unknown("..value..")"
end

-- Dissect: Login Reject Code
memx_memxequities_commonheader_tcp_v1_2.login_reject_code.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_commonheader_tcp_v1_2.login_reject_code.size
  local range = buffer(offset, length)
  local value = memx_memxequities_commonheader_tcp_v1_2.login_reject_code.parse(range)
  local display = memx_memxequities_commonheader_tcp_v1_2.login_reject_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_commonheader_tcp_v1_2.fields.login_reject_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Max Sequence Number: The maximum sequence number currently published on this stream

memx_memxequities_commonheader_tcp_v1_2.max_sequence_number = {}

-- Size: Max Sequence Number
memx_memxequities_commonheader_tcp_v1_2.max_sequence_number.size = 8

-- Parse: Max Sequence Number
memx_memxequities_commonheader_tcp_v1_2.max_sequence_number.parse = TvbRange.uint64

-- Display: Max Sequence Number
memx_memxequities_commonheader_tcp_v1_2.max_sequence_number.display = function(value)
  return "Max Sequence Number: "..value
end

-- Dissect: Max Sequence Number
memx_memxequities_commonheader_tcp_v1_2.max_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_commonheader_tcp_v1_2.max_sequence_number.size
  local range = buffer(offset, length)
  local value = memx_memxequities_commonheader_tcp_v1_2.max_sequence_number.parse(range)
  local display = memx_memxequities_commonheader_tcp_v1_2.max_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_commonheader_tcp_v1_2.fields.max_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Count: The number of messages which were sent in the replay

memx_memxequities_commonheader_tcp_v1_2.message_count = {}

-- Size: Message Count
memx_memxequities_commonheader_tcp_v1_2.message_count.size = 4

-- Parse: Message Count
memx_memxequities_commonheader_tcp_v1_2.message_count.parse = TvbRange.uint

-- Display: Message Count
memx_memxequities_commonheader_tcp_v1_2.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
memx_memxequities_commonheader_tcp_v1_2.message_count.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_commonheader_tcp_v1_2.message_count.size
  local range = buffer(offset, length)
  local value = memx_memxequities_commonheader_tcp_v1_2.message_count.parse(range)
  local display = memx_memxequities_commonheader_tcp_v1_2.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_commonheader_tcp_v1_2.fields.message_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Length: Total bytes following the header (does not include this header)

memx_memxequities_commonheader_tcp_v1_2.message_length = {}

-- Size: Message Length
memx_memxequities_commonheader_tcp_v1_2.message_length.size = 2

-- Parse: Message Length
memx_memxequities_commonheader_tcp_v1_2.message_length.parse = TvbRange.uint

-- Display: Message Length
memx_memxequities_commonheader_tcp_v1_2.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
memx_memxequities_commonheader_tcp_v1_2.message_length.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_commonheader_tcp_v1_2.message_length.size
  local range = buffer(offset, length)
  local value = memx_memxequities_commonheader_tcp_v1_2.message_length.parse(range)
  local display = memx_memxequities_commonheader_tcp_v1_2.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_commonheader_tcp_v1_2.fields.message_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Type: Code identifying this message type

memx_memxequities_commonheader_tcp_v1_2.message_type = {}

-- Size: Message Type
memx_memxequities_commonheader_tcp_v1_2.message_type.size = 1

-- Parse: Message Type
memx_memxequities_commonheader_tcp_v1_2.message_type.parse = TvbRange.uint

-- Display: Message Type
memx_memxequities_commonheader_tcp_v1_2.message_type.labels = {
  [0] = "Message Type: Heartbeat (0)",
  [100] = "Message Type: Login Request (100)",
  [101] = "Message Type: Replay Request (101)",
  [102] = "Message Type: Replay All Request (102)",
  [103] = "Message Type: Stream Request (103)",
  [104] = "Message Type: Unsequenced Message (104)",
  [1] = "Message Type: Login Accepted (1)",
  [2] = "Message Type: Login Rejected (2)",
  [3] = "Message Type: Start Of Session (3)",
  [4] = "Message Type: End Of Session (4)",
  [5] = "Message Type: Replay Begin (5)",
  [6] = "Message Type: Replay Rejected (6)",
  [7] = "Message Type: Replay Complete (7)",
  [8] = "Message Type: Stream Begin (8)",
  [9] = "Message Type: Stream Rejected (9)",
  [10] = "Message Type: Stream Complete (10)",
  [11] = "Message Type: Sequenced Message (11)",
}

memx_memxequities_commonheader_tcp_v1_2.message_type.display = function(value)
  return memx_memxequities_commonheader_tcp_v1_2.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
memx_memxequities_commonheader_tcp_v1_2.message_type.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_commonheader_tcp_v1_2.message_type.size
  local range = buffer(offset, length)
  local value = memx_memxequities_commonheader_tcp_v1_2.message_type.parse(range)
  local display = memx_memxequities_commonheader_tcp_v1_2.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_commonheader_tcp_v1_2.fields.message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Next Sequence Number: The first requested sequence number

memx_memxequities_commonheader_tcp_v1_2.next_sequence_number = {}

-- Size: Next Sequence Number
memx_memxequities_commonheader_tcp_v1_2.next_sequence_number.size = 8

-- Parse: Next Sequence Number
memx_memxequities_commonheader_tcp_v1_2.next_sequence_number.parse = TvbRange.uint64

-- Display: Next Sequence Number
memx_memxequities_commonheader_tcp_v1_2.next_sequence_number.display = function(value)
  return "Next Sequence Number: "..value
end

-- Dissect: Next Sequence Number
memx_memxequities_commonheader_tcp_v1_2.next_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_commonheader_tcp_v1_2.next_sequence_number.size
  local range = buffer(offset, length)
  local value = memx_memxequities_commonheader_tcp_v1_2.next_sequence_number.parse(range)
  local display = memx_memxequities_commonheader_tcp_v1_2.next_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_commonheader_tcp_v1_2.fields.next_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Pending Message Count: The number of messages to be delivered in this replay

memx_memxequities_commonheader_tcp_v1_2.pending_message_count = {}

-- Size: Pending Message Count
memx_memxequities_commonheader_tcp_v1_2.pending_message_count.size = 4

-- Parse: Pending Message Count
memx_memxequities_commonheader_tcp_v1_2.pending_message_count.parse = TvbRange.uint

-- Display: Pending Message Count
memx_memxequities_commonheader_tcp_v1_2.pending_message_count.display = function(value)
  return "Pending Message Count: "..value
end

-- Dissect: Pending Message Count
memx_memxequities_commonheader_tcp_v1_2.pending_message_count.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_commonheader_tcp_v1_2.pending_message_count.size
  local range = buffer(offset, length)
  local value = memx_memxequities_commonheader_tcp_v1_2.pending_message_count.parse(range)
  local display = memx_memxequities_commonheader_tcp_v1_2.pending_message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_commonheader_tcp_v1_2.fields.pending_message_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Replay Reject Code: The code for the rejection type

memx_memxequities_commonheader_tcp_v1_2.replay_reject_code = {}

-- Size: Replay Reject Code
memx_memxequities_commonheader_tcp_v1_2.replay_reject_code.size = 1

-- Parse: Replay Reject Code
memx_memxequities_commonheader_tcp_v1_2.replay_reject_code.parse = TvbRange.string

-- Display: Replay Reject Code
memx_memxequities_commonheader_tcp_v1_2.replay_reject_code.labels = {
  ["R"] = "Replay Reject Code: Replay Requests Are Not Allowed (R)",
  ["A"] = "Replay Reject Code: Replay All Requests Are Not Allowed (A)",
  ["P"] = "Replay Reject Code: Not The Active Session (P)",
  ["S"] = "Replay Reject Code: Sequence Number Out Of Range (S)",
}

memx_memxequities_commonheader_tcp_v1_2.replay_reject_code.display = function(value)
  return memx_memxequities_commonheader_tcp_v1_2.replay_reject_code.labels[value] or "Replay Reject Code: Unknown("..value..")"
end

-- Dissect: Replay Reject Code
memx_memxequities_commonheader_tcp_v1_2.replay_reject_code.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_commonheader_tcp_v1_2.replay_reject_code.size
  local range = buffer(offset, length)
  local value = memx_memxequities_commonheader_tcp_v1_2.replay_reject_code.parse(range)
  local display = memx_memxequities_commonheader_tcp_v1_2.replay_reject_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_commonheader_tcp_v1_2.fields.replay_reject_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Server Sbe Message: The wrapped protocol's sbe message, read as the bytes remaining in the frame

memx_memxequities_commonheader_tcp_v1_2.server_sbe_message = {}

-- Display: Server Sbe Message
memx_memxequities_commonheader_tcp_v1_2.server_sbe_message.display = function(value)
  return "Server Sbe Message: "..value
end

-- Dissect runtime sized field: Server Sbe Message
memx_memxequities_commonheader_tcp_v1_2.server_sbe_message.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:bytes():tohex(false, " ")
  local display = memx_memxequities_commonheader_tcp_v1_2.server_sbe_message.display(value, packet, parent, size)

  tree.add(parent, omi_memx_memxequities_commonheader_tcp_v1_2.fields.server_sbe_message, range, range:raw(), display)

  return offset + size, value
end

-----------------------------------------------------------------------
-- Session Id: The identifier for the session for which data is desired

memx_memxequities_commonheader_tcp_v1_2.session_id = {}

-- Size: Session Id
memx_memxequities_commonheader_tcp_v1_2.session_id.size = 8

-- Parse: Session Id
memx_memxequities_commonheader_tcp_v1_2.session_id.parse = TvbRange.uint64

-- Display: Session Id
memx_memxequities_commonheader_tcp_v1_2.session_id.display = function(value)
  return "Session Id: "..value
end

-- Dissect: Session Id
memx_memxequities_commonheader_tcp_v1_2.session_id.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_commonheader_tcp_v1_2.session_id.size
  local range = buffer(offset, length)
  local value = memx_memxequities_commonheader_tcp_v1_2.session_id.parse(range)
  local display = memx_memxequities_commonheader_tcp_v1_2.session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_commonheader_tcp_v1_2.fields.session_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Stream Reject Code: The code for the rejection type

memx_memxequities_commonheader_tcp_v1_2.stream_reject_code = {}

-- Size: Stream Reject Code
memx_memxequities_commonheader_tcp_v1_2.stream_reject_code.size = 1

-- Parse: Stream Reject Code
memx_memxequities_commonheader_tcp_v1_2.stream_reject_code.parse = TvbRange.string

-- Display: Stream Reject Code
memx_memxequities_commonheader_tcp_v1_2.stream_reject_code.labels = {
  ["R"] = "Stream Reject Code: Stream Requests Are Not Allowed (R)",
  ["P"] = "Stream Reject Code: Not The Active Session (P)",
  ["S"] = "Stream Reject Code: Sequence Number Out Of Range (S)",
}

memx_memxequities_commonheader_tcp_v1_2.stream_reject_code.display = function(value)
  return memx_memxequities_commonheader_tcp_v1_2.stream_reject_code.labels[value] or "Stream Reject Code: Unknown("..value..")"
end

-- Dissect: Stream Reject Code
memx_memxequities_commonheader_tcp_v1_2.stream_reject_code.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_commonheader_tcp_v1_2.stream_reject_code.size
  local range = buffer(offset, length)
  local value = memx_memxequities_commonheader_tcp_v1_2.stream_reject_code.parse(range)
  local display = memx_memxequities_commonheader_tcp_v1_2.stream_reject_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_commonheader_tcp_v1_2.fields.stream_reject_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Supported Request Mode: The request mode that this connection supports

memx_memxequities_commonheader_tcp_v1_2.supported_request_mode = {}

-- Size: Supported Request Mode
memx_memxequities_commonheader_tcp_v1_2.supported_request_mode.size = 1

-- Parse: Supported Request Mode
memx_memxequities_commonheader_tcp_v1_2.supported_request_mode.parse = TvbRange.string

-- Display: Supported Request Mode
memx_memxequities_commonheader_tcp_v1_2.supported_request_mode.labels = {
  ["S"] = "Supported Request Mode: Stream (S)",
  ["R"] = "Supported Request Mode: Replay (R)",
  ["T"] = "Supported Request Mode: Snapshot Mode (T)",
}

memx_memxequities_commonheader_tcp_v1_2.supported_request_mode.display = function(value)
  return memx_memxequities_commonheader_tcp_v1_2.supported_request_mode.labels[value] or "Supported Request Mode: Unknown("..value..")"
end

-- Dissect: Supported Request Mode
memx_memxequities_commonheader_tcp_v1_2.supported_request_mode.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_commonheader_tcp_v1_2.supported_request_mode.size
  local range = buffer(offset, length)
  local value = memx_memxequities_commonheader_tcp_v1_2.supported_request_mode.parse(range)
  local display = memx_memxequities_commonheader_tcp_v1_2.supported_request_mode.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_commonheader_tcp_v1_2.fields.supported_request_mode, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Token: Login Token

memx_memxequities_commonheader_tcp_v1_2.token = {}

-- Display: Token
memx_memxequities_commonheader_tcp_v1_2.token.display = function(value)
  return "Token: "..value
end

-- Dissect runtime sized field: Token
memx_memxequities_commonheader_tcp_v1_2.token.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = memx_memxequities_commonheader_tcp_v1_2.token.display(value, packet, parent, size)

  tree.add(parent, omi_memx_memxequities_commonheader_tcp_v1_2.fields.token, range, value, display)

  return offset + size, value
end

-----------------------------------------------------------------------
-- Token Type: Login Token type

memx_memxequities_commonheader_tcp_v1_2.token_type = {}

-- Size: Token Type
memx_memxequities_commonheader_tcp_v1_2.token_type.size = 1

-- Parse: Token Type
memx_memxequities_commonheader_tcp_v1_2.token_type.parse = TvbRange.string

-- Display: Token Type
memx_memxequities_commonheader_tcp_v1_2.token_type.display = function(value)
  return "Token Type: "..value
end

-- Dissect: Token Type
memx_memxequities_commonheader_tcp_v1_2.token_type.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_commonheader_tcp_v1_2.token_type.size
  local range = buffer(offset, length)
  local value = memx_memxequities_commonheader_tcp_v1_2.token_type.parse(range)
  local display = memx_memxequities_commonheader_tcp_v1_2.token_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_commonheader_tcp_v1_2.fields.token_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Sequence Count: The count of messages that were sent on this stream

memx_memxequities_commonheader_tcp_v1_2.total_sequence_count = {}

-- Size: Total Sequence Count
memx_memxequities_commonheader_tcp_v1_2.total_sequence_count.size = 8

-- Parse: Total Sequence Count
memx_memxequities_commonheader_tcp_v1_2.total_sequence_count.parse = TvbRange.uint64

-- Display: Total Sequence Count
memx_memxequities_commonheader_tcp_v1_2.total_sequence_count.display = function(value)
  return "Total Sequence Count: "..value
end

-- Dissect: Total Sequence Count
memx_memxequities_commonheader_tcp_v1_2.total_sequence_count.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_commonheader_tcp_v1_2.total_sequence_count.size
  local range = buffer(offset, length)
  local value = memx_memxequities_commonheader_tcp_v1_2.total_sequence_count.parse(range)
  local display = memx_memxequities_commonheader_tcp_v1_2.total_sequence_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_commonheader_tcp_v1_2.fields.total_sequence_count, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Memx MemxEquities CommonHeader Tcp 1.2
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Sequenced Message: Memx Tcp sequenced message

memx_memxequities_commonheader_tcp_v1_2.sequenced_message = {}

-- Read runtime size of: Sequenced Message
memx_memxequities_commonheader_tcp_v1_2.sequenced_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset - 2, 2):uint()

  return message_length
end

-- Display: Sequenced Message
memx_memxequities_commonheader_tcp_v1_2.sequenced_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Message
memx_memxequities_commonheader_tcp_v1_2.sequenced_message.fields = function(buffer, offset, packet, parent, size_of_sequenced_message)
  local index = offset

  -- Runtime Size Of: Server Sbe Message
  local size_of_server_sbe_message = offset + size_of_sequenced_message - index

  -- Server Sbe Message: 0 Byte
  index, server_sbe_message = memx_memxequities_commonheader_tcp_v1_2.server_sbe_message.dissect(buffer, index, packet, parent, size_of_server_sbe_message)

  return index
end

-- Dissect: Sequenced Message
memx_memxequities_commonheader_tcp_v1_2.sequenced_message.dissect = function(buffer, offset, packet, parent, size_of_sequenced_message)
  local size_of_sequenced_message = memx_memxequities_commonheader_tcp_v1_2.sequenced_message.size(buffer, offset)
  local index = offset + size_of_sequenced_message

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_memx_memxequities_commonheader_tcp_v1_2.fields.sequenced_message, buffer(offset, 0))
    local current = memx_memxequities_commonheader_tcp_v1_2.sequenced_message.fields(buffer, offset, packet, parent, size_of_sequenced_message)
    tree.set_len(parent, size_of_sequenced_message)
    local display = memx_memxequities_commonheader_tcp_v1_2.sequenced_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    memx_memxequities_commonheader_tcp_v1_2.sequenced_message.fields(buffer, offset, packet, parent, size_of_sequenced_message)

    return index
  end
end

-----------------------------------------------------------------------
-- Stream Complete Message: Memx Tcp Stream Complete Message

memx_memxequities_commonheader_tcp_v1_2.stream_complete_message = {}

-- Size: Stream Complete Message
memx_memxequities_commonheader_tcp_v1_2.stream_complete_message.size =
  memx_memxequities_commonheader_tcp_v1_2.total_sequence_count.size

-- Display: Stream Complete Message
memx_memxequities_commonheader_tcp_v1_2.stream_complete_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stream Complete Message
memx_memxequities_commonheader_tcp_v1_2.stream_complete_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Total Sequence Count: 8 Byte Unsigned Fixed Width Integer
  index, total_sequence_count = memx_memxequities_commonheader_tcp_v1_2.total_sequence_count.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Stream Complete Message
memx_memxequities_commonheader_tcp_v1_2.stream_complete_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxequities_commonheader_tcp_v1_2.fields.stream_complete_message, buffer(offset, 0))
    local index = memx_memxequities_commonheader_tcp_v1_2.stream_complete_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxequities_commonheader_tcp_v1_2.stream_complete_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxequities_commonheader_tcp_v1_2.stream_complete_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Stream Rejected Message: Memx Tcp Stream Rejected Message

memx_memxequities_commonheader_tcp_v1_2.stream_rejected_message = {}

-- Size: Stream Rejected Message
memx_memxequities_commonheader_tcp_v1_2.stream_rejected_message.size =
  memx_memxequities_commonheader_tcp_v1_2.stream_reject_code.size

-- Display: Stream Rejected Message
memx_memxequities_commonheader_tcp_v1_2.stream_rejected_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stream Rejected Message
memx_memxequities_commonheader_tcp_v1_2.stream_rejected_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stream Reject Code: 1 Byte Ascii String Enum with 3 values
  index, stream_reject_code = memx_memxequities_commonheader_tcp_v1_2.stream_reject_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Stream Rejected Message
memx_memxequities_commonheader_tcp_v1_2.stream_rejected_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxequities_commonheader_tcp_v1_2.fields.stream_rejected_message, buffer(offset, 0))
    local index = memx_memxequities_commonheader_tcp_v1_2.stream_rejected_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxequities_commonheader_tcp_v1_2.stream_rejected_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxequities_commonheader_tcp_v1_2.stream_rejected_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Stream Begin Message: Memx Tcp Stream Begin Message

memx_memxequities_commonheader_tcp_v1_2.stream_begin_message = {}

-- Size: Stream Begin Message
memx_memxequities_commonheader_tcp_v1_2.stream_begin_message.size =
  memx_memxequities_commonheader_tcp_v1_2.next_sequence_number.size + 
  memx_memxequities_commonheader_tcp_v1_2.max_sequence_number.size

-- Display: Stream Begin Message
memx_memxequities_commonheader_tcp_v1_2.stream_begin_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stream Begin Message
memx_memxequities_commonheader_tcp_v1_2.stream_begin_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Next Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, next_sequence_number = memx_memxequities_commonheader_tcp_v1_2.next_sequence_number.dissect(buffer, index, packet, parent)

  -- Max Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, max_sequence_number = memx_memxequities_commonheader_tcp_v1_2.max_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Stream Begin Message
memx_memxequities_commonheader_tcp_v1_2.stream_begin_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxequities_commonheader_tcp_v1_2.fields.stream_begin_message, buffer(offset, 0))
    local index = memx_memxequities_commonheader_tcp_v1_2.stream_begin_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxequities_commonheader_tcp_v1_2.stream_begin_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxequities_commonheader_tcp_v1_2.stream_begin_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Replay Complete Message: Memx Tcp Replay Complete Message

memx_memxequities_commonheader_tcp_v1_2.replay_complete_message = {}

-- Size: Replay Complete Message
memx_memxequities_commonheader_tcp_v1_2.replay_complete_message.size =
  memx_memxequities_commonheader_tcp_v1_2.message_count.size

-- Display: Replay Complete Message
memx_memxequities_commonheader_tcp_v1_2.replay_complete_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Replay Complete Message
memx_memxequities_commonheader_tcp_v1_2.replay_complete_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Count: 4 Byte Unsigned Fixed Width Integer
  index, message_count = memx_memxequities_commonheader_tcp_v1_2.message_count.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Replay Complete Message
memx_memxequities_commonheader_tcp_v1_2.replay_complete_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxequities_commonheader_tcp_v1_2.fields.replay_complete_message, buffer(offset, 0))
    local index = memx_memxequities_commonheader_tcp_v1_2.replay_complete_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxequities_commonheader_tcp_v1_2.replay_complete_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxequities_commonheader_tcp_v1_2.replay_complete_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Replay Rejected Message: Memx Tcp Replay Rejected Message

memx_memxequities_commonheader_tcp_v1_2.replay_rejected_message = {}

-- Size: Replay Rejected Message
memx_memxequities_commonheader_tcp_v1_2.replay_rejected_message.size =
  memx_memxequities_commonheader_tcp_v1_2.replay_reject_code.size

-- Display: Replay Rejected Message
memx_memxequities_commonheader_tcp_v1_2.replay_rejected_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Replay Rejected Message
memx_memxequities_commonheader_tcp_v1_2.replay_rejected_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Replay Reject Code: 1 Byte Ascii String Enum with 4 values
  index, replay_reject_code = memx_memxequities_commonheader_tcp_v1_2.replay_reject_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Replay Rejected Message
memx_memxequities_commonheader_tcp_v1_2.replay_rejected_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxequities_commonheader_tcp_v1_2.fields.replay_rejected_message, buffer(offset, 0))
    local index = memx_memxequities_commonheader_tcp_v1_2.replay_rejected_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxequities_commonheader_tcp_v1_2.replay_rejected_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxequities_commonheader_tcp_v1_2.replay_rejected_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Replay Begin Message: Memx Tcp Replay Begin Message

memx_memxequities_commonheader_tcp_v1_2.replay_begin_message = {}

-- Size: Replay Begin Message
memx_memxequities_commonheader_tcp_v1_2.replay_begin_message.size =
  memx_memxequities_commonheader_tcp_v1_2.next_sequence_number.size + 
  memx_memxequities_commonheader_tcp_v1_2.pending_message_count.size

-- Display: Replay Begin Message
memx_memxequities_commonheader_tcp_v1_2.replay_begin_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Replay Begin Message
memx_memxequities_commonheader_tcp_v1_2.replay_begin_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Next Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, next_sequence_number = memx_memxequities_commonheader_tcp_v1_2.next_sequence_number.dissect(buffer, index, packet, parent)

  -- Pending Message Count: 4 Byte Unsigned Fixed Width Integer
  index, pending_message_count = memx_memxequities_commonheader_tcp_v1_2.pending_message_count.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Replay Begin Message
memx_memxequities_commonheader_tcp_v1_2.replay_begin_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxequities_commonheader_tcp_v1_2.fields.replay_begin_message, buffer(offset, 0))
    local index = memx_memxequities_commonheader_tcp_v1_2.replay_begin_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxequities_commonheader_tcp_v1_2.replay_begin_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxequities_commonheader_tcp_v1_2.replay_begin_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- End Of Session Message: No additional messages will be received on the previously active session
-- once this message has been received

memx_memxequities_commonheader_tcp_v1_2.end_of_session_message = {}

-- Display: End Of Session Message
memx_memxequities_commonheader_tcp_v1_2.end_of_session_message.display = function(packet, parent, length)
  return "End Of Session Message"
end


-- Dissect: End Of Session Message
memx_memxequities_commonheader_tcp_v1_2.end_of_session_message.dissect = function(buffer, offset, packet, parent)
  local display = memx_memxequities_commonheader_tcp_v1_2.end_of_session_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Start Of Session Message: Memx Tcp Start of Session Message

memx_memxequities_commonheader_tcp_v1_2.start_of_session_message = {}

-- Size: Start Of Session Message
memx_memxequities_commonheader_tcp_v1_2.start_of_session_message.size =
  memx_memxequities_commonheader_tcp_v1_2.session_id.size

-- Display: Start Of Session Message
memx_memxequities_commonheader_tcp_v1_2.start_of_session_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Start Of Session Message
memx_memxequities_commonheader_tcp_v1_2.start_of_session_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Id: 8 Byte Unsigned Fixed Width Integer
  index, session_id = memx_memxequities_commonheader_tcp_v1_2.session_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Start Of Session Message
memx_memxequities_commonheader_tcp_v1_2.start_of_session_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxequities_commonheader_tcp_v1_2.fields.start_of_session_message, buffer(offset, 0))
    local index = memx_memxequities_commonheader_tcp_v1_2.start_of_session_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxequities_commonheader_tcp_v1_2.start_of_session_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxequities_commonheader_tcp_v1_2.start_of_session_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Login Rejected Message: Memx Tcp Login Rejected Message

memx_memxequities_commonheader_tcp_v1_2.login_rejected_message = {}

-- Size: Login Rejected Message
memx_memxequities_commonheader_tcp_v1_2.login_rejected_message.size =
  memx_memxequities_commonheader_tcp_v1_2.login_reject_code.size

-- Display: Login Rejected Message
memx_memxequities_commonheader_tcp_v1_2.login_rejected_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Rejected Message
memx_memxequities_commonheader_tcp_v1_2.login_rejected_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Login Reject Code: 1 Byte Ascii String Enum with 4 values
  index, login_reject_code = memx_memxequities_commonheader_tcp_v1_2.login_reject_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Rejected Message
memx_memxequities_commonheader_tcp_v1_2.login_rejected_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxequities_commonheader_tcp_v1_2.fields.login_rejected_message, buffer(offset, 0))
    local index = memx_memxequities_commonheader_tcp_v1_2.login_rejected_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxequities_commonheader_tcp_v1_2.login_rejected_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxequities_commonheader_tcp_v1_2.login_rejected_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Login Accepted Message: Memx Tcp Login Accepted Message

memx_memxequities_commonheader_tcp_v1_2.login_accepted_message = {}

-- Size: Login Accepted Message
memx_memxequities_commonheader_tcp_v1_2.login_accepted_message.size =
  memx_memxequities_commonheader_tcp_v1_2.supported_request_mode.size

-- Display: Login Accepted Message
memx_memxequities_commonheader_tcp_v1_2.login_accepted_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Accepted Message
memx_memxequities_commonheader_tcp_v1_2.login_accepted_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Supported Request Mode: 1 Byte Ascii String Enum with 3 values
  index, supported_request_mode = memx_memxequities_commonheader_tcp_v1_2.supported_request_mode.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Accepted Message
memx_memxequities_commonheader_tcp_v1_2.login_accepted_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxequities_commonheader_tcp_v1_2.fields.login_accepted_message, buffer(offset, 0))
    local index = memx_memxequities_commonheader_tcp_v1_2.login_accepted_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxequities_commonheader_tcp_v1_2.login_accepted_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxequities_commonheader_tcp_v1_2.login_accepted_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Heartbeat Message: Heartbeats are sent from the client to the server, and the server to the
-- client periodically

memx_memxequities_commonheader_tcp_v1_2.heartbeat_message = {}

-- Display: Heartbeat Message
memx_memxequities_commonheader_tcp_v1_2.heartbeat_message.display = function(packet, parent, length)
  return "Heartbeat Message"
end


-- Dissect: Heartbeat Message
memx_memxequities_commonheader_tcp_v1_2.heartbeat_message.dissect = function(buffer, offset, packet, parent)
  local display = memx_memxequities_commonheader_tcp_v1_2.heartbeat_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Server Data: Session message body sent by Memx to the firm, dispatched on the message type

memx_memxequities_commonheader_tcp_v1_2.server_data = {}

-- Dispatch: Server Data
memx_memxequities_commonheader_tcp_v1_2.server_data.dispatch = {
  [0] = memx_memxequities_commonheader_tcp_v1_2.heartbeat_message.dissect,
  [1] = memx_memxequities_commonheader_tcp_v1_2.login_accepted_message.dissect,
  [2] = memx_memxequities_commonheader_tcp_v1_2.login_rejected_message.dissect,
  [3] = memx_memxequities_commonheader_tcp_v1_2.start_of_session_message.dissect,
  [4] = memx_memxequities_commonheader_tcp_v1_2.end_of_session_message.dissect,
  [5] = memx_memxequities_commonheader_tcp_v1_2.replay_begin_message.dissect,
  [6] = memx_memxequities_commonheader_tcp_v1_2.replay_rejected_message.dissect,
  [7] = memx_memxequities_commonheader_tcp_v1_2.replay_complete_message.dissect,
  [8] = memx_memxequities_commonheader_tcp_v1_2.stream_begin_message.dissect,
  [9] = memx_memxequities_commonheader_tcp_v1_2.stream_rejected_message.dissect,
  [10] = memx_memxequities_commonheader_tcp_v1_2.stream_complete_message.dissect,
  [11] = memx_memxequities_commonheader_tcp_v1_2.sequenced_message.dissect,
}

-- Dissect: Server Data
memx_memxequities_commonheader_tcp_v1_2.server_data.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = memx_memxequities_commonheader_tcp_v1_2.server_data.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Common Header: Tcp Common Header

memx_memxequities_commonheader_tcp_v1_2.common_header = {}

-- Size: Common Header
memx_memxequities_commonheader_tcp_v1_2.common_header.size =
  memx_memxequities_commonheader_tcp_v1_2.message_type.size + 
  memx_memxequities_commonheader_tcp_v1_2.message_length.size

-- Display: Common Header
memx_memxequities_commonheader_tcp_v1_2.common_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Common Header
memx_memxequities_commonheader_tcp_v1_2.common_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Type: 1 Byte Unsigned Fixed Width Integer Enum with 17 values
  index, message_type = memx_memxequities_commonheader_tcp_v1_2.message_type.dissect(buffer, index, packet, parent)

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = memx_memxequities_commonheader_tcp_v1_2.message_length.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Common Header
memx_memxequities_commonheader_tcp_v1_2.common_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxequities_commonheader_tcp_v1_2.fields.common_header, buffer(offset, 0))
    local index = memx_memxequities_commonheader_tcp_v1_2.common_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxequities_commonheader_tcp_v1_2.common_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxequities_commonheader_tcp_v1_2.common_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Server Packet: Memx Tcp packet sent by Memx to the firm

memx_memxequities_commonheader_tcp_v1_2.server_packet = {}

-- Verify required size of Tcp packet
memx_memxequities_commonheader_tcp_v1_2.server_packet.requiredsize = function(buffer)
  return buffer:len() >= memx_memxequities_commonheader_tcp_v1_2.common_header.size
end

-- Dissect Server Packet
memx_memxequities_commonheader_tcp_v1_2.server_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Common Header: Struct of 2 fields
  index, common_header = memx_memxequities_commonheader_tcp_v1_2.common_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 3, 1):uint()

  -- Server Data: Runtime Type with 12 branches
  index = memx_memxequities_commonheader_tcp_v1_2.server_data.dissect(buffer, index, packet, parent, message_type)

  return index
end

-----------------------------------------------------------------------
-- Unsequenced Message: Memx Tcp unsequenced message

memx_memxequities_commonheader_tcp_v1_2.unsequenced_message = {}

-- Read runtime size of: Unsequenced Message
memx_memxequities_commonheader_tcp_v1_2.unsequenced_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset - 2, 2):uint()

  return message_length
end

-- Display: Unsequenced Message
memx_memxequities_commonheader_tcp_v1_2.unsequenced_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unsequenced Message
memx_memxequities_commonheader_tcp_v1_2.unsequenced_message.fields = function(buffer, offset, packet, parent, size_of_unsequenced_message)
  local index = offset

  -- Runtime Size Of: Client Sbe Message
  local size_of_client_sbe_message = offset + size_of_unsequenced_message - index

  -- Client Sbe Message: 0 Byte
  index, client_sbe_message = memx_memxequities_commonheader_tcp_v1_2.client_sbe_message.dissect(buffer, index, packet, parent, size_of_client_sbe_message)

  return index
end

-- Dissect: Unsequenced Message
memx_memxequities_commonheader_tcp_v1_2.unsequenced_message.dissect = function(buffer, offset, packet, parent, size_of_unsequenced_message)
  local size_of_unsequenced_message = memx_memxequities_commonheader_tcp_v1_2.unsequenced_message.size(buffer, offset)
  local index = offset + size_of_unsequenced_message

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_memx_memxequities_commonheader_tcp_v1_2.fields.unsequenced_message, buffer(offset, 0))
    local current = memx_memxequities_commonheader_tcp_v1_2.unsequenced_message.fields(buffer, offset, packet, parent, size_of_unsequenced_message)
    tree.set_len(parent, size_of_unsequenced_message)
    local display = memx_memxequities_commonheader_tcp_v1_2.unsequenced_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    memx_memxequities_commonheader_tcp_v1_2.unsequenced_message.fields(buffer, offset, packet, parent, size_of_unsequenced_message)

    return index
  end
end

-----------------------------------------------------------------------
-- Stream Request Message: Memx Tcp Stream Request message

memx_memxequities_commonheader_tcp_v1_2.stream_request_message = {}

-- Size: Stream Request Message
memx_memxequities_commonheader_tcp_v1_2.stream_request_message.size =
  memx_memxequities_commonheader_tcp_v1_2.session_id.size + 
  memx_memxequities_commonheader_tcp_v1_2.next_sequence_number.size

-- Display: Stream Request Message
memx_memxequities_commonheader_tcp_v1_2.stream_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stream Request Message
memx_memxequities_commonheader_tcp_v1_2.stream_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Id: 8 Byte Unsigned Fixed Width Integer
  index, session_id = memx_memxequities_commonheader_tcp_v1_2.session_id.dissect(buffer, index, packet, parent)

  -- Next Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, next_sequence_number = memx_memxequities_commonheader_tcp_v1_2.next_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Stream Request Message
memx_memxequities_commonheader_tcp_v1_2.stream_request_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxequities_commonheader_tcp_v1_2.fields.stream_request_message, buffer(offset, 0))
    local index = memx_memxequities_commonheader_tcp_v1_2.stream_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxequities_commonheader_tcp_v1_2.stream_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxequities_commonheader_tcp_v1_2.stream_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Replay All Request Message: Memx Tcp Replay All Request message

memx_memxequities_commonheader_tcp_v1_2.replay_all_request_message = {}

-- Size: Replay All Request Message
memx_memxequities_commonheader_tcp_v1_2.replay_all_request_message.size =
  memx_memxequities_commonheader_tcp_v1_2.session_id.size

-- Display: Replay All Request Message
memx_memxequities_commonheader_tcp_v1_2.replay_all_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Replay All Request Message
memx_memxequities_commonheader_tcp_v1_2.replay_all_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Id: 8 Byte Unsigned Fixed Width Integer
  index, session_id = memx_memxequities_commonheader_tcp_v1_2.session_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Replay All Request Message
memx_memxequities_commonheader_tcp_v1_2.replay_all_request_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxequities_commonheader_tcp_v1_2.fields.replay_all_request_message, buffer(offset, 0))
    local index = memx_memxequities_commonheader_tcp_v1_2.replay_all_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxequities_commonheader_tcp_v1_2.replay_all_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxequities_commonheader_tcp_v1_2.replay_all_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Replay Request Message: Memx Tcp Replay Request message

memx_memxequities_commonheader_tcp_v1_2.replay_request_message = {}

-- Size: Replay Request Message
memx_memxequities_commonheader_tcp_v1_2.replay_request_message.size =
  memx_memxequities_commonheader_tcp_v1_2.session_id.size + 
  memx_memxequities_commonheader_tcp_v1_2.next_sequence_number.size + 
  memx_memxequities_commonheader_tcp_v1_2.count.size

-- Display: Replay Request Message
memx_memxequities_commonheader_tcp_v1_2.replay_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Replay Request Message
memx_memxequities_commonheader_tcp_v1_2.replay_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Id: 8 Byte Unsigned Fixed Width Integer
  index, session_id = memx_memxequities_commonheader_tcp_v1_2.session_id.dissect(buffer, index, packet, parent)

  -- Next Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, next_sequence_number = memx_memxequities_commonheader_tcp_v1_2.next_sequence_number.dissect(buffer, index, packet, parent)

  -- Count: 4 Byte Unsigned Fixed Width Integer
  index, count = memx_memxequities_commonheader_tcp_v1_2.count.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Replay Request Message
memx_memxequities_commonheader_tcp_v1_2.replay_request_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxequities_commonheader_tcp_v1_2.fields.replay_request_message, buffer(offset, 0))
    local index = memx_memxequities_commonheader_tcp_v1_2.replay_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxequities_commonheader_tcp_v1_2.replay_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxequities_commonheader_tcp_v1_2.replay_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Login Request Message: Memx Tcp Login message

memx_memxequities_commonheader_tcp_v1_2.login_request_message = {}

-- Calculate size of: Login Request Message
memx_memxequities_commonheader_tcp_v1_2.login_request_message.size = function(buffer, offset)
  local index = 0

  index = index + memx_memxequities_commonheader_tcp_v1_2.token_type.size

  -- Parse runtime size of: Token
  local message_length = buffer(offset + index - 3, 2):uint()
  index = index + message_length - 1

  return index
end

-- Display: Login Request Message
memx_memxequities_commonheader_tcp_v1_2.login_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request Message
memx_memxequities_commonheader_tcp_v1_2.login_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Token Type: 1 Byte Ascii String
  index, token_type = memx_memxequities_commonheader_tcp_v1_2.token_type.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Length
  local message_length = buffer(offset - 2, 2):uint()

  -- Runtime Size Of: Token
  local size_of_token = message_length - 1

  -- Token: 0 Byte Ascii String
  index, token = memx_memxequities_commonheader_tcp_v1_2.token.dissect(buffer, index, packet, parent, size_of_token)

  return index
end

-- Dissect: Login Request Message
memx_memxequities_commonheader_tcp_v1_2.login_request_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxequities_commonheader_tcp_v1_2.fields.login_request_message, buffer(offset, 0))
    local index = memx_memxequities_commonheader_tcp_v1_2.login_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxequities_commonheader_tcp_v1_2.login_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxequities_commonheader_tcp_v1_2.login_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Client Data: Session message body sent by the firm to Memx, dispatched on the message type

memx_memxequities_commonheader_tcp_v1_2.client_data = {}

-- Dispatch: Client Data
memx_memxequities_commonheader_tcp_v1_2.client_data.dispatch = {
  [0] = memx_memxequities_commonheader_tcp_v1_2.heartbeat_message.dissect,
  [100] = memx_memxequities_commonheader_tcp_v1_2.login_request_message.dissect,
  [101] = memx_memxequities_commonheader_tcp_v1_2.replay_request_message.dissect,
  [102] = memx_memxequities_commonheader_tcp_v1_2.replay_all_request_message.dissect,
  [103] = memx_memxequities_commonheader_tcp_v1_2.stream_request_message.dissect,
  [104] = memx_memxequities_commonheader_tcp_v1_2.unsequenced_message.dissect,
}

-- Dissect: Client Data
memx_memxequities_commonheader_tcp_v1_2.client_data.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = memx_memxequities_commonheader_tcp_v1_2.client_data.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Client Packet: Memx Tcp packet sent by the firm to Memx

memx_memxequities_commonheader_tcp_v1_2.client_packet = {}

-- Verify required size of Tcp packet
memx_memxequities_commonheader_tcp_v1_2.client_packet.requiredsize = function(buffer)
  return buffer:len() >= memx_memxequities_commonheader_tcp_v1_2.common_header.size
end

-- Dissect Client Packet
memx_memxequities_commonheader_tcp_v1_2.client_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Common Header: Struct of 2 fields
  index, common_header = memx_memxequities_commonheader_tcp_v1_2.common_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 3, 1):uint()

  -- Client Data: Runtime Type with 6 branches
  index = memx_memxequities_commonheader_tcp_v1_2.client_data.dissect(buffer, index, packet, parent, message_type)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_memx_memxequities_commonheader_tcp_v1_2.init()
end

-- Connection roles for Memx MemxEquities CommonHeader Tcp 1.2: Client is the initiator, Server is the acceptor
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
memx_memxequities_commonheader_tcp_v1_2.role = function(packet, buffer)
  if omi_memx_memxequities_commonheader_tcp_v1_2.prefs.assume_role == 1 then
    return "initiator"
  end

  if omi_memx_memxequities_commonheader_tcp_v1_2.prefs.assume_role == 2 then
    return "acceptor"
  end

  local acceptor_port = omi_memx_memxequities_commonheader_tcp_v1_2.prefs.acceptor_port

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
    if buffer ~= nil and not memx_memxequities_commonheader_tcp_v1_2.client_packet.fingerprint(buffer) and memx_memxequities_commonheader_tcp_v1_2.server_packet.fingerprint(buffer) then
      swapped[key] = true
    end
  end

  local sender_initiated = initiators[key] == sender

  if omi_memx_memxequities_commonheader_tcp_v1_2.prefs.swap_sides then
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
memx_memxequities_commonheader_tcp_v1_2.swap = function(packet)
  local key = conversation(packet)
  swapped[key] = not swapped[key]
end


-- Dissector for Memx MemxEquities CommonHeader Tcp 1.2
function omi_memx_memxequities_commonheader_tcp_v1_2.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_memx_memxequities_commonheader_tcp_v1_2.name

  local role = memx_memxequities_commonheader_tcp_v1_2.role(packet, buffer)

  if role == "initiator" then
    local length = buffer:len()
    local index = 0

    -- Dissect each message the segment carries
    while index < length do
      local remaining = length - index

      -- The message length lives in the header: wait for the header before reading it
      if remaining < memx_memxequities_commonheader_tcp_v1_2.common_header.size then
        packet.desegment_offset = index
        packet.desegment_len = DESEGMENT_ONE_MORE_SEGMENT
        return length
      end

      local size = buffer(index + 1, 2):uint() + 3

      -- A message split across segments: ask TCP for exactly the bytes still missing
      if remaining < size then
        packet.desegment_offset = index
        packet.desegment_len = size - remaining
        return length
      end

      local protocol = tree.add(parent, omi_memx_memxequities_commonheader_tcp_v1_2, buffer(index, size), omi_memx_memxequities_commonheader_tcp_v1_2.description, "("..size.." Bytes)")
      memx_memxequities_commonheader_tcp_v1_2.client_packet.dissect(buffer(index, size):tvb(), packet, protocol)
      tree.set_len(protocol, size)
      index = index + size
    end

    return index
  end

  local length = buffer:len()
  local index = 0

  -- Dissect each message the segment carries
  while index < length do
    local remaining = length - index

    -- The message length lives in the header: wait for the header before reading it
    if remaining < memx_memxequities_commonheader_tcp_v1_2.common_header.size then
      packet.desegment_offset = index
      packet.desegment_len = DESEGMENT_ONE_MORE_SEGMENT
      return length
    end

    local size = buffer(index + 1, 2):uint() + 3

    -- A message split across segments: ask TCP for exactly the bytes still missing
    if remaining < size then
      packet.desegment_offset = index
      packet.desegment_len = size - remaining
      return length
    end

    local protocol = tree.add(parent, omi_memx_memxequities_commonheader_tcp_v1_2, buffer(index, size), omi_memx_memxequities_commonheader_tcp_v1_2.description, "("..size.." Bytes)")
    memx_memxequities_commonheader_tcp_v1_2.server_packet.dissect(buffer(index, size):tvb(), packet, protocol)
    tree.set_len(protocol, size)
    index = index + size
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Client Packet: would its message dispatch accept this frame?
memx_memxequities_commonheader_tcp_v1_2.client_packet.fingerprint = function(buffer)
  if buffer:len() < 1 then
    return false
  end

  local message_type = buffer(0, 1):uint()

  -- Heartbeat Message
  if message_type == 0 then
    return true
  end

  -- Login Request Message
  if message_type == 100 then
    return true
  end

  -- Replay Request Message
  if message_type == 101 then
    return true
  end

  -- Replay All Request Message
  if message_type == 102 then
    return true
  end

  -- Stream Request Message
  if message_type == 103 then
    return true
  end

  -- Unsequenced Message
  if message_type == 104 then
    return true
  end

  return false
end

-- Fingerprint of Server Packet: would its message dispatch accept this frame?
memx_memxequities_commonheader_tcp_v1_2.server_packet.fingerprint = function(buffer)
  if buffer:len() < 1 then
    return false
  end

  local message_type = buffer(0, 1):uint()

  -- Heartbeat Message
  if message_type == 0 then
    return true
  end

  -- Login Accepted Message
  if message_type == 1 then
    return true
  end

  -- Login Rejected Message
  if message_type == 2 then
    return true
  end

  -- Start Of Session Message
  if message_type == 3 then
    return true
  end

  -- End Of Session Message
  if message_type == 4 then
    return true
  end

  -- Replay Begin Message
  if message_type == 5 then
    return true
  end

  -- Replay Rejected Message
  if message_type == 6 then
    return true
  end

  -- Replay Complete Message
  if message_type == 7 then
    return true
  end

  -- Stream Begin Message
  if message_type == 8 then
    return true
  end

  -- Stream Rejected Message
  if message_type == 9 then
    return true
  end

  -- Stream Complete Message
  if message_type == 10 then
    return true
  end

  -- Sequenced Message
  if message_type == 11 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Memx MemxEquities CommonHeader Tcp 1.2 (Tcp)
local function omi_memx_memxequities_commonheader_tcp_v1_2_tcp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not memx_memxequities_commonheader_tcp_v1_2.client_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp client packet message dispatch
  if not memx_memxequities_commonheader_tcp_v1_2.client_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_memx_memxequities_commonheader_tcp_v1_2
  omi_memx_memxequities_commonheader_tcp_v1_2.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Memx MemxEquities CommonHeader Tcp 1.2 (Tcp)
local function omi_memx_memxequities_commonheader_tcp_v1_2_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not memx_memxequities_commonheader_tcp_v1_2.server_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp server packet message dispatch
  if not memx_memxequities_commonheader_tcp_v1_2.server_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_memx_memxequities_commonheader_tcp_v1_2
  omi_memx_memxequities_commonheader_tcp_v1_2.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Memx MemxEquities CommonHeader Tcp 1.2 (Tcp): apply the heuristic of the sender's connection role
local function omi_memx_memxequities_commonheader_tcp_v1_2_tcp_heuristic(buffer, packet, parent)
  local role = memx_memxequities_commonheader_tcp_v1_2.role(packet)
  local initiator = omi_memx_memxequities_commonheader_tcp_v1_2_tcp_initiator_heuristic
  local acceptor = omi_memx_memxequities_commonheader_tcp_v1_2_tcp_acceptor_heuristic

  local first, second = initiator, acceptor

  if role == "acceptor" then
    first, second = acceptor, initiator
  end

  if first(buffer, packet, parent) then
    return true
  end

  -- The other side may have sent this conversation's first frame: swap, and swap back if it cannot claim either
  memx_memxequities_commonheader_tcp_v1_2.swap(packet)

  if second(buffer, packet, parent) then
    return true
  end

  memx_memxequities_commonheader_tcp_v1_2.swap(packet)

  return false
end

-- Register Heuristics for Memx MemxEquities CommonHeader Tcp 1.2
omi_memx_memxequities_commonheader_tcp_v1_2:register_heuristic("tcp", omi_memx_memxequities_commonheader_tcp_v1_2_tcp_heuristic)

-- Register Memx MemxEquities CommonHeader Tcp 1.2 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_memx_memxequities_commonheader_tcp_v1_2)
