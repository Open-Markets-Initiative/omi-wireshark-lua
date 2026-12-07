-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Athex Oasis ControlChannel Iocp 5.1 Protocol
local omi_athex_oasis_controlchannel_iocp_v5_1 = Proto("Omi.Athex.Oasis.ControlChannel.Iocp.v5.1", "Athex Oasis ControlChannel Iocp 5.1")

-- Protocol table
local athex_oasis_controlchannel_iocp_v5_1 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Athex Oasis ControlChannel Iocp 5.1 Fields
omi_athex_oasis_controlchannel_iocp_v5_1.fields.channel = ProtoField.new("Channel", "athex.oasis.controlchannel.iocp.v5.1.channel", ftypes.STRING, nil, nil, nil, "The channel to close or to check")
omi_athex_oasis_controlchannel_iocp_v5_1.fields.client_message_type = ProtoField.new("Client Message Type", "athex.oasis.controlchannel.iocp.v5.1.clientmessagetype", ftypes.STRING, nil, nil, nil, "Header 1 and Header 2 of a message sent by the client, which together name it")
omi_athex_oasis_controlchannel_iocp_v5_1.fields.dtype = ProtoField.new("Dtype", "athex.oasis.controlchannel.iocp.v5.1.dtype", ftypes.STRING, nil, nil, nil, "Data feed type to start or stop: all real time data feed for a time-sensitive account, Other feeds for a relaxed one")
omi_athex_oasis_controlchannel_iocp_v5_1.fields.errorid = ProtoField.new("Errorid", "athex.oasis.controlchannel.iocp.v5.1.errorid", ftypes.INT16, nil, nil, nil, "The error ID")
omi_athex_oasis_controlchannel_iocp_v5_1.fields.errortype = ProtoField.new("Errortype", "athex.oasis.controlchannel.iocp.v5.1.errortype", ftypes.STRING, nil, nil, nil, "The error type")
omi_athex_oasis_controlchannel_iocp_v5_1.fields.itype = ProtoField.new("Itype", "athex.oasis.controlchannel.iocp.v5.1.itype", ftypes.STRING, nil, nil, nil, "Instrument type to retransmit: all real time data feed for a time-sensitive account, Other feeds for a relaxed one")
omi_athex_oasis_controlchannel_iocp_v5_1.fields.lstpacksent = ProtoField.new("Lstpacksent", "athex.oasis.controlchannel.iocp.v5.1.lstpacksent", ftypes.INT32, nil, nil, nil, "Transmission's initial point: below -1 the next message after the last one the client received, -1 the last message in the client's list, 0 or more the given serial number")
omi_athex_oasis_controlchannel_iocp_v5_1.fields.notifid = ProtoField.new("Notifid", "athex.oasis.controlchannel.iocp.v5.1.notifid", ftypes.INT16, nil, nil, nil, "The notification ID")
omi_athex_oasis_controlchannel_iocp_v5_1.fields.notiftype = ProtoField.new("Notiftype", "athex.oasis.controlchannel.iocp.v5.1.notiftype", ftypes.STRING, nil, nil, nil, "The notification type")
omi_athex_oasis_controlchannel_iocp_v5_1.fields.randnum = ProtoField.new("Randnum", "athex.oasis.controlchannel.iocp.v5.1.randnum", ftypes.INT32, nil, nil, nil, "The signed random number to challenge with")
omi_athex_oasis_controlchannel_iocp_v5_1.fields.randomnum = ProtoField.new("Randomnum", "athex.oasis.controlchannel.iocp.v5.1.randomnum", ftypes.UINT32, nil, nil, nil, "The random number sent by the Iocp in the authentication challenge 'AC' message")
omi_athex_oasis_controlchannel_iocp_v5_1.fields.rcateg = ProtoField.new("Rcateg", "athex.oasis.controlchannel.iocp.v5.1.rcateg", ftypes.STRING, nil, nil, nil, "Retransmission category")
omi_athex_oasis_controlchannel_iocp_v5_1.fields.result = ProtoField.new("Result", "athex.oasis.controlchannel.iocp.v5.1.result", ftypes.INT16, nil, nil, nil, "The result of the server's reply: 0 for success, otherwise an error code of Appendix II")
omi_athex_oasis_controlchannel_iocp_v5_1.fields.retrid = ProtoField.new("Retrid", "athex.oasis.controlchannel.iocp.v5.1.retrid", ftypes.INT32, nil, nil, nil, "The retransmission ID if notifID is 6, otherwise -1")
omi_athex_oasis_controlchannel_iocp_v5_1.fields.rid = ProtoField.new("Rid", "athex.oasis.controlchannel.iocp.v5.1.rid", ftypes.INT32, nil, nil, nil, "Retransmission ID")
omi_athex_oasis_controlchannel_iocp_v5_1.fields.rrangeb = ProtoField.new("Rrangeb", "athex.oasis.controlchannel.iocp.v5.1.rrangeb", ftypes.INT32, nil, nil, nil, "The beginning of the retransmission range: 0 or less starts from the beginning")
omi_athex_oasis_controlchannel_iocp_v5_1.fields.rrangee = ProtoField.new("Rrangee", "athex.oasis.controlchannel.iocp.v5.1.rrangee", ftypes.INT32, nil, nil, nil, "The ending of the retransmission range: 0 or less retransmits to the end of the client's list")
omi_athex_oasis_controlchannel_iocp_v5_1.fields.server_message_type = ProtoField.new("Server Message Type", "athex.oasis.controlchannel.iocp.v5.1.servermessagetype", ftypes.STRING, nil, nil, nil, "Header 1 and Header 2 of a message sent by the server, which together name it")
omi_athex_oasis_controlchannel_iocp_v5_1.fields.snum = ProtoField.new("Snum", "athex.oasis.controlchannel.iocp.v5.1.snum", ftypes.INT32, nil, nil, nil, "Packet's Serial number, for future use")
omi_athex_oasis_controlchannel_iocp_v5_1.fields.state = ProtoField.new("State", "athex.oasis.controlchannel.iocp.v5.1.state", ftypes.STRING, nil, nil, nil, "Transmission or retransmission state")
omi_athex_oasis_controlchannel_iocp_v5_1.fields.usernamehash = ProtoField.new("Usernamehash", "athex.oasis.controlchannel.iocp.v5.1.usernamehash", ftypes.BYTES, nil, nil, nil, "User name + IP address SHA1 hash")
omi_athex_oasis_controlchannel_iocp_v5_1.fields.userpasswordhash = ProtoField.new("Userpasswordhash", "athex.oasis.controlchannel.iocp.v5.1.userpasswordhash", ftypes.BYTES, nil, nil, nil, "User password + random number + user name + IP address SHA1 hash")

-- Athex Oasis ControlChannel Iocp 5.1 Framing
omi_athex_oasis_controlchannel_iocp_v5_1.fields.client_message_header = ProtoField.new("Client Message Header", "athex.oasis.controlchannel.iocp.v5.1.clientmessageheader", ftypes.STRING, nil, nil, nil, "Two characters opening every control message sent by the client, naming the message")
omi_athex_oasis_controlchannel_iocp_v5_1.fields.client_packet = ProtoField.new("Client Packet", "athex.oasis.controlchannel.iocp.v5.1.clientpacket", ftypes.STRING, nil, nil, nil, "Iocp control message sent by the client over the control channel")
omi_athex_oasis_controlchannel_iocp_v5_1.fields.server_message_header = ProtoField.new("Server Message Header", "athex.oasis.controlchannel.iocp.v5.1.servermessageheader", ftypes.STRING, nil, nil, nil, "Two characters opening every control message sent by the server, naming the message")
omi_athex_oasis_controlchannel_iocp_v5_1.fields.server_packet = ProtoField.new("Server Packet", "athex.oasis.controlchannel.iocp.v5.1.serverpacket", ftypes.STRING, nil, nil, nil, "Iocp control message sent by the server over the control channel")

-- Athex Oasis ControlChannel 5.1 Session Messages
omi_athex_oasis_controlchannel_iocp_v5_1.fields.client_channel_status_message = ProtoField.new("Client Channel Status Message", "athex.oasis.controlchannel.iocp.v5.1.clientchannelstatusmessage", ftypes.STRING, nil, nil, nil, "Sent by a client to query the status of its control or data connection, also usable as a session keep alive")
omi_athex_oasis_controlchannel_iocp_v5_1.fields.client_close_connection_message = ProtoField.new("Client Close Connection Message", "athex.oasis.controlchannel.iocp.v5.1.clientcloseconnectionmessage", ftypes.STRING, nil, nil, nil, "Sent by a client to terminate its control and/or data connection")
omi_athex_oasis_controlchannel_iocp_v5_1.fields.client_login_message = ProtoField.new("Client Login Message", "athex.oasis.controlchannel.iocp.v5.1.clientloginmessage", ftypes.STRING, nil, nil, nil, "Sent by a client to authenticate itself immediately after establishing its control channel and receiving the 'AC' message")
omi_athex_oasis_controlchannel_iocp_v5_1.fields.client_retransmission_message = ProtoField.new("Client Retransmission Message", "athex.oasis.controlchannel.iocp.v5.1.clientretransmissionmessage", ftypes.STRING, nil, nil, nil, "Sent by a client to begin, or to stop and purge, a retransmission")
omi_athex_oasis_controlchannel_iocp_v5_1.fields.client_transmission_message = ProtoField.new("Client Transmission Message", "athex.oasis.controlchannel.iocp.v5.1.clienttransmissionmessage", ftypes.STRING, nil, nil, nil, "Sent by a client to begin or stop the dissemination of time-sensitive or relaxed data feed")
omi_athex_oasis_controlchannel_iocp_v5_1.fields.server_authentication_challenge_message = ProtoField.new("Server Authentication Challenge Message", "athex.oasis.controlchannel.iocp.v5.1.serverauthenticationchallengemessage", ftypes.STRING, nil, nil, nil, "First message of the authentication phase, carrying the random number the client computes its password hash with")
omi_athex_oasis_controlchannel_iocp_v5_1.fields.server_channel_status_message = ProtoField.new("Server Channel Status Message", "athex.oasis.controlchannel.iocp.v5.1.serverchannelstatusmessage", ftypes.STRING, nil, nil, nil, "Sent by the Iocp in reply to a client's 'CS' request")
omi_athex_oasis_controlchannel_iocp_v5_1.fields.server_close_connection_message = ProtoField.new("Server Close Connection Message", "athex.oasis.controlchannel.iocp.v5.1.servercloseconnectionmessage", ftypes.STRING, nil, nil, nil, "Sent by the Iocp in reply to a client's 'CC' request")
omi_athex_oasis_controlchannel_iocp_v5_1.fields.server_general_error_message = ProtoField.new("Server General Error Message", "athex.oasis.controlchannel.iocp.v5.1.servergeneralerrormessage", ftypes.STRING, nil, nil, nil, "Sent by the Iocp when a systemic or transaction error occurs")
omi_athex_oasis_controlchannel_iocp_v5_1.fields.server_general_notification_message = ProtoField.new("Server General Notification Message", "athex.oasis.controlchannel.iocp.v5.1.servergeneralnotificationmessage", ftypes.STRING, nil, nil, nil, "Sent by the Iocp when a systemic or transaction notification occurs")
omi_athex_oasis_controlchannel_iocp_v5_1.fields.server_login_message = ProtoField.new("Server Login Message", "athex.oasis.controlchannel.iocp.v5.1.serverloginmessage", ftypes.STRING, nil, nil, nil, "Sent by the Iocp in reply to a client's 'CL' request")
omi_athex_oasis_controlchannel_iocp_v5_1.fields.server_retransmission_message = ProtoField.new("Server Retransmission Message", "athex.oasis.controlchannel.iocp.v5.1.serverretransmissionmessage", ftypes.STRING, nil, nil, nil, "Sent by the Iocp in reply to a client's 'CR' request")
omi_athex_oasis_controlchannel_iocp_v5_1.fields.server_transmission_message = ProtoField.new("Server Transmission Message", "athex.oasis.controlchannel.iocp.v5.1.servertransmissionmessage", ftypes.STRING, nil, nil, nil, "Sent by the Iocp in reply to a client's 'CT' request")

-----------------------------------------------------------------------
-- Athex Oasis ControlChannel Iocp 5.1 Formatting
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

-- Athex Oasis ControlChannel Iocp 5.1 Element Dissection Options
show.session_messages = true
show.headers = true
show.structs = true

-- Register Athex Oasis ControlChannel Iocp 5.1 Show Options
omi_athex_oasis_controlchannel_iocp_v5_1.prefs.acceptor_port = Pref.uint("Acceptor Port", 0, "Port the acceptor listens on; 0 resolves each frame's role from its conversation")
omi_athex_oasis_controlchannel_iocp_v5_1.prefs.assume_role = Pref.enum("Assume Role", 0, "Connection role assumed for every frame, for captures that start mid conversation", role_enum, false)
omi_athex_oasis_controlchannel_iocp_v5_1.prefs.swap_sides = Pref.bool("Swap Sides", false, "The first frame seen of each conversation was the acceptor's, not the initiator's; for captures that start mid conversation")
omi_athex_oasis_controlchannel_iocp_v5_1.prefs.show_session_messages = Pref.bool("Show Session Messages", show.session_messages, "Parse and add Session Messages to protocol tree")
omi_athex_oasis_controlchannel_iocp_v5_1.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_athex_oasis_controlchannel_iocp_v5_1.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")

-- Handle changed preferences
function omi_athex_oasis_controlchannel_iocp_v5_1.prefs_changed()

  -- Check if preferences have changed
  if show.headers ~= omi_athex_oasis_controlchannel_iocp_v5_1.prefs.show_headers then
    show.headers = omi_athex_oasis_controlchannel_iocp_v5_1.prefs.show_headers
  end
  if show.session_messages ~= omi_athex_oasis_controlchannel_iocp_v5_1.prefs.show_session_messages then
    show.session_messages = omi_athex_oasis_controlchannel_iocp_v5_1.prefs.show_session_messages
  end
  if show.structs ~= omi_athex_oasis_controlchannel_iocp_v5_1.prefs.show_structs then
    show.structs = omi_athex_oasis_controlchannel_iocp_v5_1.prefs.show_structs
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
-- Athex Oasis ControlChannel Iocp 5.1 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Channel: The channel to close or to check

athex_oasis_controlchannel_iocp_v5_1.channel = {}

-- Size: Channel
athex_oasis_controlchannel_iocp_v5_1.channel.size = 1

-- Parse: Channel
athex_oasis_controlchannel_iocp_v5_1.channel.parse = TvbRange.string

-- Display: Channel
athex_oasis_controlchannel_iocp_v5_1.channel.labels = {
  ["C"] = "Channel: Control (C)",
  ["D"] = "Channel: Data (D)",
}

athex_oasis_controlchannel_iocp_v5_1.channel.display = function(value)
  return athex_oasis_controlchannel_iocp_v5_1.channel.labels[value] or "Channel: Unknown("..value..")"
end

-- Dissect: Channel
athex_oasis_controlchannel_iocp_v5_1.channel.dissect = function(buffer, offset, packet, parent)
  local length = athex_oasis_controlchannel_iocp_v5_1.channel.size
  local range = buffer(offset, length)
  local value = athex_oasis_controlchannel_iocp_v5_1.channel.parse(range)
  local display = athex_oasis_controlchannel_iocp_v5_1.channel.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_athex_oasis_controlchannel_iocp_v5_1.fields.channel, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Client Message Type: Header 1 and Header 2 of a message sent by the client, which together name
-- it

athex_oasis_controlchannel_iocp_v5_1.client_message_type = {}

-- Size: Client Message Type
athex_oasis_controlchannel_iocp_v5_1.client_message_type.size = 2

-- Parse: Client Message Type
athex_oasis_controlchannel_iocp_v5_1.client_message_type.parse = TvbRange.string

-- Display: Client Message Type
athex_oasis_controlchannel_iocp_v5_1.client_message_type.labels = {
  ["CL"] = "Client Message Type: Client Login (CL)",
  ["CC"] = "Client Message Type: Client Close Connection (CC)",
  ["CS"] = "Client Message Type: Client Channel Status (CS)",
  ["CT"] = "Client Message Type: Client Transmission (CT)",
  ["CR"] = "Client Message Type: Client Retransmission (CR)",
}

athex_oasis_controlchannel_iocp_v5_1.client_message_type.display = function(value)
  return athex_oasis_controlchannel_iocp_v5_1.client_message_type.labels[value] or "Client Message Type: Unknown("..value..")"
end

-- Dissect: Client Message Type
athex_oasis_controlchannel_iocp_v5_1.client_message_type.dissect = function(buffer, offset, packet, parent)
  local length = athex_oasis_controlchannel_iocp_v5_1.client_message_type.size
  local range = buffer(offset, length)
  local value = athex_oasis_controlchannel_iocp_v5_1.client_message_type.parse(range)
  local display = athex_oasis_controlchannel_iocp_v5_1.client_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_athex_oasis_controlchannel_iocp_v5_1.fields.client_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Dtype: Data feed type to start or stop: all real time data feed for a time-sensitive account,
-- Other feeds for a relaxed one

athex_oasis_controlchannel_iocp_v5_1.dtype = {}

-- Size: Dtype
athex_oasis_controlchannel_iocp_v5_1.dtype.size = 1

-- Parse: Dtype
athex_oasis_controlchannel_iocp_v5_1.dtype.parse = TvbRange.string

-- Display: Dtype
athex_oasis_controlchannel_iocp_v5_1.dtype.labels = {
  ["A"] = "Dtype: All Real Time Data Feed (A)",
  ["O"] = "Dtype: Other Feeds (O)",
}

athex_oasis_controlchannel_iocp_v5_1.dtype.display = function(value)
  return athex_oasis_controlchannel_iocp_v5_1.dtype.labels[value] or "Dtype: Unknown("..value..")"
end

-- Dissect: Dtype
athex_oasis_controlchannel_iocp_v5_1.dtype.dissect = function(buffer, offset, packet, parent)
  local length = athex_oasis_controlchannel_iocp_v5_1.dtype.size
  local range = buffer(offset, length)
  local value = athex_oasis_controlchannel_iocp_v5_1.dtype.parse(range)
  local display = athex_oasis_controlchannel_iocp_v5_1.dtype.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_athex_oasis_controlchannel_iocp_v5_1.fields.dtype, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Errorid: The error ID

athex_oasis_controlchannel_iocp_v5_1.errorid = {}

-- Size: Errorid
athex_oasis_controlchannel_iocp_v5_1.errorid.size = 2

-- Parse: Errorid
athex_oasis_controlchannel_iocp_v5_1.errorid.parse = TvbRange.le_int

-- Display: Errorid
athex_oasis_controlchannel_iocp_v5_1.errorid.labels = {
  [1] = "Errorid: Data Channel Lost (1)",
  [2] = "Errorid: Server Closed Data Channel (2)",
  [3] = "Errorid: Server Logged Off Client (3)",
  [4] = "Errorid: Retransmission Contains No Data (4)",
  [5] = "Errorid: Data Channel Exists (5)",
}

athex_oasis_controlchannel_iocp_v5_1.errorid.display = function(value)
  return athex_oasis_controlchannel_iocp_v5_1.errorid.labels[value] or "Errorid: Unknown("..value..")"
end

-- Dissect: Errorid
athex_oasis_controlchannel_iocp_v5_1.errorid.dissect = function(buffer, offset, packet, parent)
  local length = athex_oasis_controlchannel_iocp_v5_1.errorid.size
  local range = buffer(offset, length)
  local value = athex_oasis_controlchannel_iocp_v5_1.errorid.parse(range)
  local display = athex_oasis_controlchannel_iocp_v5_1.errorid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_athex_oasis_controlchannel_iocp_v5_1.fields.errorid, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Errortype: The error type

athex_oasis_controlchannel_iocp_v5_1.errortype = {}

-- Size: Errortype
athex_oasis_controlchannel_iocp_v5_1.errortype.size = 1

-- Parse: Errortype
athex_oasis_controlchannel_iocp_v5_1.errortype.parse = TvbRange.string

-- Display: Errortype
athex_oasis_controlchannel_iocp_v5_1.errortype.labels = {
  ["S"] = "Errortype: Systemic (S)",
  ["T"] = "Errortype: Transaction (T)",
}

athex_oasis_controlchannel_iocp_v5_1.errortype.display = function(value)
  return athex_oasis_controlchannel_iocp_v5_1.errortype.labels[value] or "Errortype: Unknown("..value..")"
end

-- Dissect: Errortype
athex_oasis_controlchannel_iocp_v5_1.errortype.dissect = function(buffer, offset, packet, parent)
  local length = athex_oasis_controlchannel_iocp_v5_1.errortype.size
  local range = buffer(offset, length)
  local value = athex_oasis_controlchannel_iocp_v5_1.errortype.parse(range)
  local display = athex_oasis_controlchannel_iocp_v5_1.errortype.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_athex_oasis_controlchannel_iocp_v5_1.fields.errortype, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Itype: Instrument type to retransmit: all real time data feed for a time-sensitive account, Other
-- feeds for a relaxed one

athex_oasis_controlchannel_iocp_v5_1.itype = {}

-- Size: Itype
athex_oasis_controlchannel_iocp_v5_1.itype.size = 1

-- Parse: Itype
athex_oasis_controlchannel_iocp_v5_1.itype.parse = TvbRange.string

-- Display: Itype
athex_oasis_controlchannel_iocp_v5_1.itype.labels = {
  ["A"] = "Itype: All Real Time Data Feed (A)",
  ["O"] = "Itype: Other Feeds (O)",
}

athex_oasis_controlchannel_iocp_v5_1.itype.display = function(value)
  return athex_oasis_controlchannel_iocp_v5_1.itype.labels[value] or "Itype: Unknown("..value..")"
end

-- Dissect: Itype
athex_oasis_controlchannel_iocp_v5_1.itype.dissect = function(buffer, offset, packet, parent)
  local length = athex_oasis_controlchannel_iocp_v5_1.itype.size
  local range = buffer(offset, length)
  local value = athex_oasis_controlchannel_iocp_v5_1.itype.parse(range)
  local display = athex_oasis_controlchannel_iocp_v5_1.itype.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_athex_oasis_controlchannel_iocp_v5_1.fields.itype, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lstpacksent: Transmission's initial point: below -1 the next message after the last one the
-- client received, -1 the last message in the client's list, 0 or more the given serial number

athex_oasis_controlchannel_iocp_v5_1.lstpacksent = {}

-- Size: Lstpacksent
athex_oasis_controlchannel_iocp_v5_1.lstpacksent.size = 4

-- Parse: Lstpacksent
athex_oasis_controlchannel_iocp_v5_1.lstpacksent.parse = TvbRange.le_int

-- Display: Lstpacksent
athex_oasis_controlchannel_iocp_v5_1.lstpacksent.display = function(value)
  return "Lstpacksent: "..value
end

-- Dissect: Lstpacksent
athex_oasis_controlchannel_iocp_v5_1.lstpacksent.dissect = function(buffer, offset, packet, parent)
  local length = athex_oasis_controlchannel_iocp_v5_1.lstpacksent.size
  local range = buffer(offset, length)
  local value = athex_oasis_controlchannel_iocp_v5_1.lstpacksent.parse(range)
  local display = athex_oasis_controlchannel_iocp_v5_1.lstpacksent.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_athex_oasis_controlchannel_iocp_v5_1.fields.lstpacksent, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Notifid: The notification ID

athex_oasis_controlchannel_iocp_v5_1.notifid = {}

-- Size: Notifid
athex_oasis_controlchannel_iocp_v5_1.notifid.size = 2

-- Parse: Notifid
athex_oasis_controlchannel_iocp_v5_1.notifid.parse = TvbRange.le_int

-- Display: Notifid
athex_oasis_controlchannel_iocp_v5_1.notifid.labels = {
  [6] = "Notifid: Retransmission Ended (6)",
}

athex_oasis_controlchannel_iocp_v5_1.notifid.display = function(value)
  return athex_oasis_controlchannel_iocp_v5_1.notifid.labels[value] or "Notifid: Unknown("..value..")"
end

-- Dissect: Notifid
athex_oasis_controlchannel_iocp_v5_1.notifid.dissect = function(buffer, offset, packet, parent)
  local length = athex_oasis_controlchannel_iocp_v5_1.notifid.size
  local range = buffer(offset, length)
  local value = athex_oasis_controlchannel_iocp_v5_1.notifid.parse(range)
  local display = athex_oasis_controlchannel_iocp_v5_1.notifid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_athex_oasis_controlchannel_iocp_v5_1.fields.notifid, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Notiftype: The notification type

athex_oasis_controlchannel_iocp_v5_1.notiftype = {}

-- Size: Notiftype
athex_oasis_controlchannel_iocp_v5_1.notiftype.size = 1

-- Parse: Notiftype
athex_oasis_controlchannel_iocp_v5_1.notiftype.parse = TvbRange.string

-- Display: Notiftype
athex_oasis_controlchannel_iocp_v5_1.notiftype.labels = {
  ["S"] = "Notiftype: Systemic (S)",
  ["T"] = "Notiftype: Transaction (T)",
}

athex_oasis_controlchannel_iocp_v5_1.notiftype.display = function(value)
  return athex_oasis_controlchannel_iocp_v5_1.notiftype.labels[value] or "Notiftype: Unknown("..value..")"
end

-- Dissect: Notiftype
athex_oasis_controlchannel_iocp_v5_1.notiftype.dissect = function(buffer, offset, packet, parent)
  local length = athex_oasis_controlchannel_iocp_v5_1.notiftype.size
  local range = buffer(offset, length)
  local value = athex_oasis_controlchannel_iocp_v5_1.notiftype.parse(range)
  local display = athex_oasis_controlchannel_iocp_v5_1.notiftype.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_athex_oasis_controlchannel_iocp_v5_1.fields.notiftype, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Randnum: The signed random number to challenge with

athex_oasis_controlchannel_iocp_v5_1.randnum = {}

-- Size: Randnum
athex_oasis_controlchannel_iocp_v5_1.randnum.size = 4

-- Parse: Randnum
athex_oasis_controlchannel_iocp_v5_1.randnum.parse = TvbRange.le_int

-- Display: Randnum
athex_oasis_controlchannel_iocp_v5_1.randnum.display = function(value)
  return "Randnum: "..value
end

-- Dissect: Randnum
athex_oasis_controlchannel_iocp_v5_1.randnum.dissect = function(buffer, offset, packet, parent)
  local length = athex_oasis_controlchannel_iocp_v5_1.randnum.size
  local range = buffer(offset, length)
  local value = athex_oasis_controlchannel_iocp_v5_1.randnum.parse(range)
  local display = athex_oasis_controlchannel_iocp_v5_1.randnum.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_athex_oasis_controlchannel_iocp_v5_1.fields.randnum, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Randomnum: The random number sent by the Iocp in the authentication challenge 'AC' message

athex_oasis_controlchannel_iocp_v5_1.randomnum = {}

-- Size: Randomnum
athex_oasis_controlchannel_iocp_v5_1.randomnum.size = 4

-- Parse: Randomnum
athex_oasis_controlchannel_iocp_v5_1.randomnum.parse = TvbRange.le_uint

-- Display: Randomnum
athex_oasis_controlchannel_iocp_v5_1.randomnum.display = function(value)
  return "Randomnum: "..value
end

-- Dissect: Randomnum
athex_oasis_controlchannel_iocp_v5_1.randomnum.dissect = function(buffer, offset, packet, parent)
  local length = athex_oasis_controlchannel_iocp_v5_1.randomnum.size
  local range = buffer(offset, length)
  local value = athex_oasis_controlchannel_iocp_v5_1.randomnum.parse(range)
  local display = athex_oasis_controlchannel_iocp_v5_1.randomnum.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_athex_oasis_controlchannel_iocp_v5_1.fields.randomnum, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Rcateg: Retransmission category

athex_oasis_controlchannel_iocp_v5_1.rcateg = {}

-- Size: Rcateg
athex_oasis_controlchannel_iocp_v5_1.rcateg.size = 1

-- Parse: Rcateg
athex_oasis_controlchannel_iocp_v5_1.rcateg.parse = TvbRange.string

-- Display: Rcateg
athex_oasis_controlchannel_iocp_v5_1.rcateg.labels = {
  ["G"] = "Rcateg: All Instrument Summaries (G)",
  ["A"] = "Rcateg: All Data Feed (A)",
}

athex_oasis_controlchannel_iocp_v5_1.rcateg.display = function(value)
  return athex_oasis_controlchannel_iocp_v5_1.rcateg.labels[value] or "Rcateg: Unknown("..value..")"
end

-- Dissect: Rcateg
athex_oasis_controlchannel_iocp_v5_1.rcateg.dissect = function(buffer, offset, packet, parent)
  local length = athex_oasis_controlchannel_iocp_v5_1.rcateg.size
  local range = buffer(offset, length)
  local value = athex_oasis_controlchannel_iocp_v5_1.rcateg.parse(range)
  local display = athex_oasis_controlchannel_iocp_v5_1.rcateg.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_athex_oasis_controlchannel_iocp_v5_1.fields.rcateg, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Result: The result of the server's reply: 0 for success, otherwise an error code of Appendix II

athex_oasis_controlchannel_iocp_v5_1.result = {}

-- Size: Result
athex_oasis_controlchannel_iocp_v5_1.result.size = 2

-- Parse: Result
athex_oasis_controlchannel_iocp_v5_1.result.parse = TvbRange.le_int

-- Display: Result
athex_oasis_controlchannel_iocp_v5_1.result.labels = {
  [-4] = "Result: Invalid State (-4)",
  [-3] = "Result: No Data Connection (-3)",
  [0] = "Result: Success (0)",
  [101] = "Result: Invalid User Name (101)",
  [102] = "Result: Invalid User Password (102)",
  [103] = "Result: Invalid Random Number (103)",
  [104] = "Result: Already Logged In (104)",
  [201] = "Result: Invalid Channel Type (201)",
  [301] = "Result: Transmission Never Started (301)",
  [302] = "Result: Transmission Never Stopped (302)",
  [303] = "Result: Invalid Last Packet Sent (303)",
  [304] = "Result: Invalid Transmission Data Feed Type (304)",
  [305] = "Result: Data Feed Type Not Allowed (305)",
  [401] = "Result: Invalid Retransmission Range (401)",
  [402] = "Result: Invalid Retransmission Id (402)",
  [403] = "Result: Invalid Retransmission Category (403)",
  [404] = "Result: Invalid Retransmission Instrument Type (404)",
  [405] = "Result: Retransmission Not Allowed (405)",
  [407] = "Result: No More Retransmissions (407)",
  [501] = "Result: Data Channel Down (501)",
  [502] = "Result: Control Channel Authenticated (502)",
  [503] = "Result: Invalid Channel Type To Check (503)",
}

athex_oasis_controlchannel_iocp_v5_1.result.display = function(value)
  return athex_oasis_controlchannel_iocp_v5_1.result.labels[value] or "Result: Unknown("..value..")"
end

-- Dissect: Result
athex_oasis_controlchannel_iocp_v5_1.result.dissect = function(buffer, offset, packet, parent)
  local length = athex_oasis_controlchannel_iocp_v5_1.result.size
  local range = buffer(offset, length)
  local value = athex_oasis_controlchannel_iocp_v5_1.result.parse(range)
  local display = athex_oasis_controlchannel_iocp_v5_1.result.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_athex_oasis_controlchannel_iocp_v5_1.fields.result, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Retrid: The retransmission ID if notifID is 6, otherwise -1

athex_oasis_controlchannel_iocp_v5_1.retrid = {}

-- Size: Retrid
athex_oasis_controlchannel_iocp_v5_1.retrid.size = 4

-- Parse: Retrid
athex_oasis_controlchannel_iocp_v5_1.retrid.parse = TvbRange.le_int

-- Display: Retrid
athex_oasis_controlchannel_iocp_v5_1.retrid.display = function(value)
  return "Retrid: "..value
end

-- Dissect: Retrid
athex_oasis_controlchannel_iocp_v5_1.retrid.dissect = function(buffer, offset, packet, parent)
  local length = athex_oasis_controlchannel_iocp_v5_1.retrid.size
  local range = buffer(offset, length)
  local value = athex_oasis_controlchannel_iocp_v5_1.retrid.parse(range)
  local display = athex_oasis_controlchannel_iocp_v5_1.retrid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_athex_oasis_controlchannel_iocp_v5_1.fields.retrid, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Rid: Retransmission ID

athex_oasis_controlchannel_iocp_v5_1.rid = {}

-- Size: Rid
athex_oasis_controlchannel_iocp_v5_1.rid.size = 4

-- Parse: Rid
athex_oasis_controlchannel_iocp_v5_1.rid.parse = TvbRange.le_int

-- Display: Rid
athex_oasis_controlchannel_iocp_v5_1.rid.display = function(value)
  return "Rid: "..value
end

-- Dissect: Rid
athex_oasis_controlchannel_iocp_v5_1.rid.dissect = function(buffer, offset, packet, parent)
  local length = athex_oasis_controlchannel_iocp_v5_1.rid.size
  local range = buffer(offset, length)
  local value = athex_oasis_controlchannel_iocp_v5_1.rid.parse(range)
  local display = athex_oasis_controlchannel_iocp_v5_1.rid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_athex_oasis_controlchannel_iocp_v5_1.fields.rid, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Rrangeb: The beginning of the retransmission range: 0 or less starts from the beginning

athex_oasis_controlchannel_iocp_v5_1.rrangeb = {}

-- Size: Rrangeb
athex_oasis_controlchannel_iocp_v5_1.rrangeb.size = 4

-- Parse: Rrangeb
athex_oasis_controlchannel_iocp_v5_1.rrangeb.parse = TvbRange.le_int

-- Display: Rrangeb
athex_oasis_controlchannel_iocp_v5_1.rrangeb.display = function(value)
  return "Rrangeb: "..value
end

-- Dissect: Rrangeb
athex_oasis_controlchannel_iocp_v5_1.rrangeb.dissect = function(buffer, offset, packet, parent)
  local length = athex_oasis_controlchannel_iocp_v5_1.rrangeb.size
  local range = buffer(offset, length)
  local value = athex_oasis_controlchannel_iocp_v5_1.rrangeb.parse(range)
  local display = athex_oasis_controlchannel_iocp_v5_1.rrangeb.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_athex_oasis_controlchannel_iocp_v5_1.fields.rrangeb, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Rrangee: The ending of the retransmission range: 0 or less retransmits to the end of the client's
-- list

athex_oasis_controlchannel_iocp_v5_1.rrangee = {}

-- Size: Rrangee
athex_oasis_controlchannel_iocp_v5_1.rrangee.size = 4

-- Parse: Rrangee
athex_oasis_controlchannel_iocp_v5_1.rrangee.parse = TvbRange.le_int

-- Display: Rrangee
athex_oasis_controlchannel_iocp_v5_1.rrangee.display = function(value)
  return "Rrangee: "..value
end

-- Dissect: Rrangee
athex_oasis_controlchannel_iocp_v5_1.rrangee.dissect = function(buffer, offset, packet, parent)
  local length = athex_oasis_controlchannel_iocp_v5_1.rrangee.size
  local range = buffer(offset, length)
  local value = athex_oasis_controlchannel_iocp_v5_1.rrangee.parse(range)
  local display = athex_oasis_controlchannel_iocp_v5_1.rrangee.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_athex_oasis_controlchannel_iocp_v5_1.fields.rrangee, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Server Message Type: Header 1 and Header 2 of a message sent by the server, which together name
-- it

athex_oasis_controlchannel_iocp_v5_1.server_message_type = {}

-- Size: Server Message Type
athex_oasis_controlchannel_iocp_v5_1.server_message_type.size = 2

-- Parse: Server Message Type
athex_oasis_controlchannel_iocp_v5_1.server_message_type.parse = TvbRange.string

-- Display: Server Message Type
athex_oasis_controlchannel_iocp_v5_1.server_message_type.labels = {
  ["SL"] = "Server Message Type: Server Login (SL)",
  ["SC"] = "Server Message Type: Server Close Connection (SC)",
  ["SS"] = "Server Message Type: Server Channel Status (SS)",
  ["ST"] = "Server Message Type: Server Transmission (ST)",
  ["SR"] = "Server Message Type: Server Retransmission (SR)",
  ["AC"] = "Server Message Type: Server Authentication Challenge (AC)",
  ["GE"] = "Server Message Type: Server General Error (GE)",
  ["GN"] = "Server Message Type: Server General Notification (GN)",
}

athex_oasis_controlchannel_iocp_v5_1.server_message_type.display = function(value)
  return athex_oasis_controlchannel_iocp_v5_1.server_message_type.labels[value] or "Server Message Type: Unknown("..value..")"
end

-- Dissect: Server Message Type
athex_oasis_controlchannel_iocp_v5_1.server_message_type.dissect = function(buffer, offset, packet, parent)
  local length = athex_oasis_controlchannel_iocp_v5_1.server_message_type.size
  local range = buffer(offset, length)
  local value = athex_oasis_controlchannel_iocp_v5_1.server_message_type.parse(range)
  local display = athex_oasis_controlchannel_iocp_v5_1.server_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_athex_oasis_controlchannel_iocp_v5_1.fields.server_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Snum: Packet's Serial number, for future use

athex_oasis_controlchannel_iocp_v5_1.snum = {}

-- Size: Snum
athex_oasis_controlchannel_iocp_v5_1.snum.size = 4

-- Parse: Snum
athex_oasis_controlchannel_iocp_v5_1.snum.parse = TvbRange.le_int

-- Display: Snum
athex_oasis_controlchannel_iocp_v5_1.snum.display = function(value)
  return "Snum: "..value
end

-- Dissect: Snum
athex_oasis_controlchannel_iocp_v5_1.snum.dissect = function(buffer, offset, packet, parent)
  local length = athex_oasis_controlchannel_iocp_v5_1.snum.size
  local range = buffer(offset, length)
  local value = athex_oasis_controlchannel_iocp_v5_1.snum.parse(range)
  local display = athex_oasis_controlchannel_iocp_v5_1.snum.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_athex_oasis_controlchannel_iocp_v5_1.fields.snum, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- State: Transmission or retransmission state

athex_oasis_controlchannel_iocp_v5_1.state = {}

-- Size: State
athex_oasis_controlchannel_iocp_v5_1.state.size = 1

-- Parse: State
athex_oasis_controlchannel_iocp_v5_1.state.parse = TvbRange.string

-- Display: State
athex_oasis_controlchannel_iocp_v5_1.state.labels = {
  ["B"] = "State: Begin (B)",
  ["S"] = "State: Stop (S)",
}

athex_oasis_controlchannel_iocp_v5_1.state.display = function(value)
  return athex_oasis_controlchannel_iocp_v5_1.state.labels[value] or "State: Unknown("..value..")"
end

-- Dissect: State
athex_oasis_controlchannel_iocp_v5_1.state.dissect = function(buffer, offset, packet, parent)
  local length = athex_oasis_controlchannel_iocp_v5_1.state.size
  local range = buffer(offset, length)
  local value = athex_oasis_controlchannel_iocp_v5_1.state.parse(range)
  local display = athex_oasis_controlchannel_iocp_v5_1.state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_athex_oasis_controlchannel_iocp_v5_1.fields.state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Usernamehash: User name + IP address SHA1 hash

athex_oasis_controlchannel_iocp_v5_1.usernamehash = {}

-- Size: Usernamehash
athex_oasis_controlchannel_iocp_v5_1.usernamehash.size = 21

-- Parse: Usernamehash
athex_oasis_controlchannel_iocp_v5_1.usernamehash.parse = TvbRange.bytes

-- Display: Usernamehash
athex_oasis_controlchannel_iocp_v5_1.usernamehash.display = function(value)
  return "Usernamehash: "..value
end

-- Dissect: Usernamehash
athex_oasis_controlchannel_iocp_v5_1.usernamehash.dissect = function(buffer, offset, packet, parent)
  local length = athex_oasis_controlchannel_iocp_v5_1.usernamehash.size
  local range = buffer(offset, length)
  local value = athex_oasis_controlchannel_iocp_v5_1.usernamehash.parse(range):tohex(false, " ")
  local display = athex_oasis_controlchannel_iocp_v5_1.usernamehash.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_athex_oasis_controlchannel_iocp_v5_1.fields.usernamehash, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Userpasswordhash: User password + random number + user name + IP address SHA1 hash

athex_oasis_controlchannel_iocp_v5_1.userpasswordhash = {}

-- Size: Userpasswordhash
athex_oasis_controlchannel_iocp_v5_1.userpasswordhash.size = 21

-- Parse: Userpasswordhash
athex_oasis_controlchannel_iocp_v5_1.userpasswordhash.parse = TvbRange.bytes

-- Display: Userpasswordhash
athex_oasis_controlchannel_iocp_v5_1.userpasswordhash.display = function(value)
  return "Userpasswordhash: "..value
end

-- Dissect: Userpasswordhash
athex_oasis_controlchannel_iocp_v5_1.userpasswordhash.dissect = function(buffer, offset, packet, parent)
  local length = athex_oasis_controlchannel_iocp_v5_1.userpasswordhash.size
  local range = buffer(offset, length)
  local value = athex_oasis_controlchannel_iocp_v5_1.userpasswordhash.parse(range):tohex(false, " ")
  local display = athex_oasis_controlchannel_iocp_v5_1.userpasswordhash.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_athex_oasis_controlchannel_iocp_v5_1.fields.userpasswordhash, range, range:raw(), display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Athex Oasis ControlChannel Iocp 5.1
-----------------------------------------------------------------------

-- ***********************************************************************
-- Server General Notification Message: Sent by the Iocp when a systemic or transaction notification
-- occurs

athex_oasis_controlchannel_iocp_v5_1.server_general_notification_message = {}

-- Size: Server General Notification Message
athex_oasis_controlchannel_iocp_v5_1.server_general_notification_message.size =
  athex_oasis_controlchannel_iocp_v5_1.snum.size + 
  athex_oasis_controlchannel_iocp_v5_1.notiftype.size + 
  athex_oasis_controlchannel_iocp_v5_1.notifid.size + 
  athex_oasis_controlchannel_iocp_v5_1.retrid.size

-- Display: Server General Notification Message
athex_oasis_controlchannel_iocp_v5_1.server_general_notification_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server General Notification Message
athex_oasis_controlchannel_iocp_v5_1.server_general_notification_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Snum: long
  index, snum = athex_oasis_controlchannel_iocp_v5_1.snum.dissect(buffer, index, packet, parent)

  -- Notiftype: BYTE
  index, notiftype = athex_oasis_controlchannel_iocp_v5_1.notiftype.dissect(buffer, index, packet, parent)

  -- Notifid: short
  index, notifid = athex_oasis_controlchannel_iocp_v5_1.notifid.dissect(buffer, index, packet, parent)

  -- Retrid: long
  index, retrid = athex_oasis_controlchannel_iocp_v5_1.retrid.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Server General Notification Message
athex_oasis_controlchannel_iocp_v5_1.server_general_notification_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_athex_oasis_controlchannel_iocp_v5_1.fields.server_general_notification_message, buffer(offset, 0))
    local index = athex_oasis_controlchannel_iocp_v5_1.server_general_notification_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = athex_oasis_controlchannel_iocp_v5_1.server_general_notification_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return athex_oasis_controlchannel_iocp_v5_1.server_general_notification_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server General Error Message: Sent by the Iocp when a systemic or transaction error occurs

athex_oasis_controlchannel_iocp_v5_1.server_general_error_message = {}

-- Size: Server General Error Message
athex_oasis_controlchannel_iocp_v5_1.server_general_error_message.size =
  athex_oasis_controlchannel_iocp_v5_1.snum.size + 
  athex_oasis_controlchannel_iocp_v5_1.errortype.size + 
  athex_oasis_controlchannel_iocp_v5_1.errorid.size

-- Display: Server General Error Message
athex_oasis_controlchannel_iocp_v5_1.server_general_error_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server General Error Message
athex_oasis_controlchannel_iocp_v5_1.server_general_error_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Snum: long
  index, snum = athex_oasis_controlchannel_iocp_v5_1.snum.dissect(buffer, index, packet, parent)

  -- Errortype: BYTE
  index, errortype = athex_oasis_controlchannel_iocp_v5_1.errortype.dissect(buffer, index, packet, parent)

  -- Errorid: short
  index, errorid = athex_oasis_controlchannel_iocp_v5_1.errorid.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Server General Error Message
athex_oasis_controlchannel_iocp_v5_1.server_general_error_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_athex_oasis_controlchannel_iocp_v5_1.fields.server_general_error_message, buffer(offset, 0))
    local index = athex_oasis_controlchannel_iocp_v5_1.server_general_error_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = athex_oasis_controlchannel_iocp_v5_1.server_general_error_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return athex_oasis_controlchannel_iocp_v5_1.server_general_error_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Authentication Challenge Message: First message of the authentication phase, carrying the
-- random number the client computes its password hash with

athex_oasis_controlchannel_iocp_v5_1.server_authentication_challenge_message = {}

-- Size: Server Authentication Challenge Message
athex_oasis_controlchannel_iocp_v5_1.server_authentication_challenge_message.size =
  athex_oasis_controlchannel_iocp_v5_1.snum.size + 
  athex_oasis_controlchannel_iocp_v5_1.randnum.size

-- Display: Server Authentication Challenge Message
athex_oasis_controlchannel_iocp_v5_1.server_authentication_challenge_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Authentication Challenge Message
athex_oasis_controlchannel_iocp_v5_1.server_authentication_challenge_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Snum: long
  index, snum = athex_oasis_controlchannel_iocp_v5_1.snum.dissect(buffer, index, packet, parent)

  -- Randnum: long
  index, randnum = athex_oasis_controlchannel_iocp_v5_1.randnum.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Server Authentication Challenge Message
athex_oasis_controlchannel_iocp_v5_1.server_authentication_challenge_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_athex_oasis_controlchannel_iocp_v5_1.fields.server_authentication_challenge_message, buffer(offset, 0))
    local index = athex_oasis_controlchannel_iocp_v5_1.server_authentication_challenge_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = athex_oasis_controlchannel_iocp_v5_1.server_authentication_challenge_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return athex_oasis_controlchannel_iocp_v5_1.server_authentication_challenge_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Retransmission Message: Sent by the Iocp in reply to a client's 'CR' request

athex_oasis_controlchannel_iocp_v5_1.server_retransmission_message = {}

-- Size: Server Retransmission Message
athex_oasis_controlchannel_iocp_v5_1.server_retransmission_message.size =
  athex_oasis_controlchannel_iocp_v5_1.result.size + 
  athex_oasis_controlchannel_iocp_v5_1.snum.size + 
  athex_oasis_controlchannel_iocp_v5_1.state.size + 
  athex_oasis_controlchannel_iocp_v5_1.rid.size + 
  athex_oasis_controlchannel_iocp_v5_1.rrangeb.size + 
  athex_oasis_controlchannel_iocp_v5_1.rrangee.size

-- Display: Server Retransmission Message
athex_oasis_controlchannel_iocp_v5_1.server_retransmission_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Retransmission Message
athex_oasis_controlchannel_iocp_v5_1.server_retransmission_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Result: short
  index, result = athex_oasis_controlchannel_iocp_v5_1.result.dissect(buffer, index, packet, parent)

  -- Snum: long
  index, snum = athex_oasis_controlchannel_iocp_v5_1.snum.dissect(buffer, index, packet, parent)

  -- State: BYTE
  index, state = athex_oasis_controlchannel_iocp_v5_1.state.dissect(buffer, index, packet, parent)

  -- Rid: long
  index, rid = athex_oasis_controlchannel_iocp_v5_1.rid.dissect(buffer, index, packet, parent)

  -- Rrangeb: long
  index, rrangeb = athex_oasis_controlchannel_iocp_v5_1.rrangeb.dissect(buffer, index, packet, parent)

  -- Rrangee: long
  index, rrangee = athex_oasis_controlchannel_iocp_v5_1.rrangee.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Server Retransmission Message
athex_oasis_controlchannel_iocp_v5_1.server_retransmission_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_athex_oasis_controlchannel_iocp_v5_1.fields.server_retransmission_message, buffer(offset, 0))
    local index = athex_oasis_controlchannel_iocp_v5_1.server_retransmission_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = athex_oasis_controlchannel_iocp_v5_1.server_retransmission_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return athex_oasis_controlchannel_iocp_v5_1.server_retransmission_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Transmission Message: Sent by the Iocp in reply to a client's 'CT' request

athex_oasis_controlchannel_iocp_v5_1.server_transmission_message = {}

-- Size: Server Transmission Message
athex_oasis_controlchannel_iocp_v5_1.server_transmission_message.size =
  athex_oasis_controlchannel_iocp_v5_1.result.size + 
  athex_oasis_controlchannel_iocp_v5_1.snum.size + 
  athex_oasis_controlchannel_iocp_v5_1.state.size + 
  athex_oasis_controlchannel_iocp_v5_1.lstpacksent.size

-- Display: Server Transmission Message
athex_oasis_controlchannel_iocp_v5_1.server_transmission_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Transmission Message
athex_oasis_controlchannel_iocp_v5_1.server_transmission_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Result: short
  index, result = athex_oasis_controlchannel_iocp_v5_1.result.dissect(buffer, index, packet, parent)

  -- Snum: long
  index, snum = athex_oasis_controlchannel_iocp_v5_1.snum.dissect(buffer, index, packet, parent)

  -- State: BYTE
  index, state = athex_oasis_controlchannel_iocp_v5_1.state.dissect(buffer, index, packet, parent)

  -- Lstpacksent: long
  index, lstpacksent = athex_oasis_controlchannel_iocp_v5_1.lstpacksent.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Server Transmission Message
athex_oasis_controlchannel_iocp_v5_1.server_transmission_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_athex_oasis_controlchannel_iocp_v5_1.fields.server_transmission_message, buffer(offset, 0))
    local index = athex_oasis_controlchannel_iocp_v5_1.server_transmission_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = athex_oasis_controlchannel_iocp_v5_1.server_transmission_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return athex_oasis_controlchannel_iocp_v5_1.server_transmission_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Channel Status Message: Sent by the Iocp in reply to a client's 'CS' request

athex_oasis_controlchannel_iocp_v5_1.server_channel_status_message = {}

-- Size: Server Channel Status Message
athex_oasis_controlchannel_iocp_v5_1.server_channel_status_message.size =
  athex_oasis_controlchannel_iocp_v5_1.result.size + 
  athex_oasis_controlchannel_iocp_v5_1.snum.size + 
  athex_oasis_controlchannel_iocp_v5_1.channel.size

-- Display: Server Channel Status Message
athex_oasis_controlchannel_iocp_v5_1.server_channel_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Channel Status Message
athex_oasis_controlchannel_iocp_v5_1.server_channel_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Result: short
  index, result = athex_oasis_controlchannel_iocp_v5_1.result.dissect(buffer, index, packet, parent)

  -- Snum: long
  index, snum = athex_oasis_controlchannel_iocp_v5_1.snum.dissect(buffer, index, packet, parent)

  -- Channel: BYTE
  index, channel = athex_oasis_controlchannel_iocp_v5_1.channel.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Server Channel Status Message
athex_oasis_controlchannel_iocp_v5_1.server_channel_status_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_athex_oasis_controlchannel_iocp_v5_1.fields.server_channel_status_message, buffer(offset, 0))
    local index = athex_oasis_controlchannel_iocp_v5_1.server_channel_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = athex_oasis_controlchannel_iocp_v5_1.server_channel_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return athex_oasis_controlchannel_iocp_v5_1.server_channel_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Close Connection Message: Sent by the Iocp in reply to a client's 'CC' request

athex_oasis_controlchannel_iocp_v5_1.server_close_connection_message = {}

-- Size: Server Close Connection Message
athex_oasis_controlchannel_iocp_v5_1.server_close_connection_message.size =
  athex_oasis_controlchannel_iocp_v5_1.result.size + 
  athex_oasis_controlchannel_iocp_v5_1.snum.size + 
  athex_oasis_controlchannel_iocp_v5_1.channel.size

-- Display: Server Close Connection Message
athex_oasis_controlchannel_iocp_v5_1.server_close_connection_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Close Connection Message
athex_oasis_controlchannel_iocp_v5_1.server_close_connection_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Result: short
  index, result = athex_oasis_controlchannel_iocp_v5_1.result.dissect(buffer, index, packet, parent)

  -- Snum: long
  index, snum = athex_oasis_controlchannel_iocp_v5_1.snum.dissect(buffer, index, packet, parent)

  -- Channel: BYTE
  index, channel = athex_oasis_controlchannel_iocp_v5_1.channel.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Server Close Connection Message
athex_oasis_controlchannel_iocp_v5_1.server_close_connection_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_athex_oasis_controlchannel_iocp_v5_1.fields.server_close_connection_message, buffer(offset, 0))
    local index = athex_oasis_controlchannel_iocp_v5_1.server_close_connection_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = athex_oasis_controlchannel_iocp_v5_1.server_close_connection_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return athex_oasis_controlchannel_iocp_v5_1.server_close_connection_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Login Message: Sent by the Iocp in reply to a client's 'CL' request

athex_oasis_controlchannel_iocp_v5_1.server_login_message = {}

-- Size: Server Login Message
athex_oasis_controlchannel_iocp_v5_1.server_login_message.size =
  athex_oasis_controlchannel_iocp_v5_1.result.size + 
  athex_oasis_controlchannel_iocp_v5_1.snum.size

-- Display: Server Login Message
athex_oasis_controlchannel_iocp_v5_1.server_login_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Login Message
athex_oasis_controlchannel_iocp_v5_1.server_login_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Result: short
  index, result = athex_oasis_controlchannel_iocp_v5_1.result.dissect(buffer, index, packet, parent)

  -- Snum: long
  index, snum = athex_oasis_controlchannel_iocp_v5_1.snum.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Server Login Message
athex_oasis_controlchannel_iocp_v5_1.server_login_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_athex_oasis_controlchannel_iocp_v5_1.fields.server_login_message, buffer(offset, 0))
    local index = athex_oasis_controlchannel_iocp_v5_1.server_login_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = athex_oasis_controlchannel_iocp_v5_1.server_login_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return athex_oasis_controlchannel_iocp_v5_1.server_login_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Payload: Branch

athex_oasis_controlchannel_iocp_v5_1.server_payload = {}

-- Dispatch: Server Payload
athex_oasis_controlchannel_iocp_v5_1.server_payload.dispatch = {
  ["SL"] = athex_oasis_controlchannel_iocp_v5_1.server_login_message.dissect,
  ["SC"] = athex_oasis_controlchannel_iocp_v5_1.server_close_connection_message.dissect,
  ["SS"] = athex_oasis_controlchannel_iocp_v5_1.server_channel_status_message.dissect,
  ["ST"] = athex_oasis_controlchannel_iocp_v5_1.server_transmission_message.dissect,
  ["SR"] = athex_oasis_controlchannel_iocp_v5_1.server_retransmission_message.dissect,
  ["AC"] = athex_oasis_controlchannel_iocp_v5_1.server_authentication_challenge_message.dissect,
  ["GE"] = athex_oasis_controlchannel_iocp_v5_1.server_general_error_message.dissect,
  ["GN"] = athex_oasis_controlchannel_iocp_v5_1.server_general_notification_message.dissect,
}

-- Dissect: Server Payload
athex_oasis_controlchannel_iocp_v5_1.server_payload.dissect = function(buffer, offset, packet, parent, server_message_type)
  local dissect = athex_oasis_controlchannel_iocp_v5_1.server_payload.dispatch[server_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Server Message Header: Two characters opening every control message sent by the server, naming
-- the message

athex_oasis_controlchannel_iocp_v5_1.server_message_header = {}

-- Size: Server Message Header
athex_oasis_controlchannel_iocp_v5_1.server_message_header.size =
  athex_oasis_controlchannel_iocp_v5_1.server_message_type.size

-- Display: Server Message Header
athex_oasis_controlchannel_iocp_v5_1.server_message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Message Header
athex_oasis_controlchannel_iocp_v5_1.server_message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Server Message Type: BYTE, BYTE
  index, server_message_type = athex_oasis_controlchannel_iocp_v5_1.server_message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Server Message Header
athex_oasis_controlchannel_iocp_v5_1.server_message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_athex_oasis_controlchannel_iocp_v5_1.fields.server_message_header, buffer(offset, 0))
    local index = athex_oasis_controlchannel_iocp_v5_1.server_message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = athex_oasis_controlchannel_iocp_v5_1.server_message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return athex_oasis_controlchannel_iocp_v5_1.server_message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Packet: Iocp control message sent by the server over the control channel

athex_oasis_controlchannel_iocp_v5_1.server_packet = {}

-- Verify required size of Tcp packet
athex_oasis_controlchannel_iocp_v5_1.server_packet.requiredsize = function(buffer)
  return buffer:len() >= athex_oasis_controlchannel_iocp_v5_1.server_message_header.size
end

-- Dissect Server Packet
athex_oasis_controlchannel_iocp_v5_1.server_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Server Message Header: Struct of 1 fields
  index, server_message_header = athex_oasis_controlchannel_iocp_v5_1.server_message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Server Message Type
  local server_message_type = buffer(index - 2, 2):string()

  -- Server Payload: Runtime Type with 8 branches
  index = athex_oasis_controlchannel_iocp_v5_1.server_payload.dissect(buffer, index, packet, parent, server_message_type)

  return index
end

-- ***********************************************************************
-- Client Retransmission Message: Sent by a client to begin, or to stop and purge, a retransmission

athex_oasis_controlchannel_iocp_v5_1.client_retransmission_message = {}

-- Size: Client Retransmission Message
athex_oasis_controlchannel_iocp_v5_1.client_retransmission_message.size =
  athex_oasis_controlchannel_iocp_v5_1.snum.size + 
  athex_oasis_controlchannel_iocp_v5_1.state.size + 
  athex_oasis_controlchannel_iocp_v5_1.rid.size + 
  athex_oasis_controlchannel_iocp_v5_1.itype.size + 
  athex_oasis_controlchannel_iocp_v5_1.rcateg.size + 
  athex_oasis_controlchannel_iocp_v5_1.rrangeb.size + 
  athex_oasis_controlchannel_iocp_v5_1.rrangee.size

-- Display: Client Retransmission Message
athex_oasis_controlchannel_iocp_v5_1.client_retransmission_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Retransmission Message
athex_oasis_controlchannel_iocp_v5_1.client_retransmission_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Snum: long
  index, snum = athex_oasis_controlchannel_iocp_v5_1.snum.dissect(buffer, index, packet, parent)

  -- State: BYTE
  index, state = athex_oasis_controlchannel_iocp_v5_1.state.dissect(buffer, index, packet, parent)

  -- Rid: long
  index, rid = athex_oasis_controlchannel_iocp_v5_1.rid.dissect(buffer, index, packet, parent)

  -- Itype: BYTE
  index, itype = athex_oasis_controlchannel_iocp_v5_1.itype.dissect(buffer, index, packet, parent)

  -- Rcateg: BYTE
  index, rcateg = athex_oasis_controlchannel_iocp_v5_1.rcateg.dissect(buffer, index, packet, parent)

  -- Rrangeb: long
  index, rrangeb = athex_oasis_controlchannel_iocp_v5_1.rrangeb.dissect(buffer, index, packet, parent)

  -- Rrangee: long
  index, rrangee = athex_oasis_controlchannel_iocp_v5_1.rrangee.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Client Retransmission Message
athex_oasis_controlchannel_iocp_v5_1.client_retransmission_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_athex_oasis_controlchannel_iocp_v5_1.fields.client_retransmission_message, buffer(offset, 0))
    local index = athex_oasis_controlchannel_iocp_v5_1.client_retransmission_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = athex_oasis_controlchannel_iocp_v5_1.client_retransmission_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return athex_oasis_controlchannel_iocp_v5_1.client_retransmission_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Transmission Message: Sent by a client to begin or stop the dissemination of
-- time-sensitive or relaxed data feed

athex_oasis_controlchannel_iocp_v5_1.client_transmission_message = {}

-- Size: Client Transmission Message
athex_oasis_controlchannel_iocp_v5_1.client_transmission_message.size =
  athex_oasis_controlchannel_iocp_v5_1.snum.size + 
  athex_oasis_controlchannel_iocp_v5_1.state.size + 
  athex_oasis_controlchannel_iocp_v5_1.dtype.size + 
  athex_oasis_controlchannel_iocp_v5_1.lstpacksent.size

-- Display: Client Transmission Message
athex_oasis_controlchannel_iocp_v5_1.client_transmission_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Transmission Message
athex_oasis_controlchannel_iocp_v5_1.client_transmission_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Snum: long
  index, snum = athex_oasis_controlchannel_iocp_v5_1.snum.dissect(buffer, index, packet, parent)

  -- State: BYTE
  index, state = athex_oasis_controlchannel_iocp_v5_1.state.dissect(buffer, index, packet, parent)

  -- Dtype: BYTE
  index, dtype = athex_oasis_controlchannel_iocp_v5_1.dtype.dissect(buffer, index, packet, parent)

  -- Lstpacksent: long
  index, lstpacksent = athex_oasis_controlchannel_iocp_v5_1.lstpacksent.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Client Transmission Message
athex_oasis_controlchannel_iocp_v5_1.client_transmission_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_athex_oasis_controlchannel_iocp_v5_1.fields.client_transmission_message, buffer(offset, 0))
    local index = athex_oasis_controlchannel_iocp_v5_1.client_transmission_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = athex_oasis_controlchannel_iocp_v5_1.client_transmission_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return athex_oasis_controlchannel_iocp_v5_1.client_transmission_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Channel Status Message: Sent by a client to query the status of its control or data
-- connection, also usable as a session keep alive

athex_oasis_controlchannel_iocp_v5_1.client_channel_status_message = {}

-- Size: Client Channel Status Message
athex_oasis_controlchannel_iocp_v5_1.client_channel_status_message.size =
  athex_oasis_controlchannel_iocp_v5_1.snum.size + 
  athex_oasis_controlchannel_iocp_v5_1.channel.size

-- Display: Client Channel Status Message
athex_oasis_controlchannel_iocp_v5_1.client_channel_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Channel Status Message
athex_oasis_controlchannel_iocp_v5_1.client_channel_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Snum: long
  index, snum = athex_oasis_controlchannel_iocp_v5_1.snum.dissect(buffer, index, packet, parent)

  -- Channel: BYTE
  index, channel = athex_oasis_controlchannel_iocp_v5_1.channel.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Client Channel Status Message
athex_oasis_controlchannel_iocp_v5_1.client_channel_status_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_athex_oasis_controlchannel_iocp_v5_1.fields.client_channel_status_message, buffer(offset, 0))
    local index = athex_oasis_controlchannel_iocp_v5_1.client_channel_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = athex_oasis_controlchannel_iocp_v5_1.client_channel_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return athex_oasis_controlchannel_iocp_v5_1.client_channel_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Close Connection Message: Sent by a client to terminate its control and/or data connection

athex_oasis_controlchannel_iocp_v5_1.client_close_connection_message = {}

-- Size: Client Close Connection Message
athex_oasis_controlchannel_iocp_v5_1.client_close_connection_message.size =
  athex_oasis_controlchannel_iocp_v5_1.snum.size + 
  athex_oasis_controlchannel_iocp_v5_1.channel.size

-- Display: Client Close Connection Message
athex_oasis_controlchannel_iocp_v5_1.client_close_connection_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Close Connection Message
athex_oasis_controlchannel_iocp_v5_1.client_close_connection_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Snum: long
  index, snum = athex_oasis_controlchannel_iocp_v5_1.snum.dissect(buffer, index, packet, parent)

  -- Channel: BYTE
  index, channel = athex_oasis_controlchannel_iocp_v5_1.channel.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Client Close Connection Message
athex_oasis_controlchannel_iocp_v5_1.client_close_connection_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_athex_oasis_controlchannel_iocp_v5_1.fields.client_close_connection_message, buffer(offset, 0))
    local index = athex_oasis_controlchannel_iocp_v5_1.client_close_connection_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = athex_oasis_controlchannel_iocp_v5_1.client_close_connection_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return athex_oasis_controlchannel_iocp_v5_1.client_close_connection_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Login Message: Sent by a client to authenticate itself immediately after establishing its
-- control channel and receiving the 'AC' message

athex_oasis_controlchannel_iocp_v5_1.client_login_message = {}

-- Size: Client Login Message
athex_oasis_controlchannel_iocp_v5_1.client_login_message.size =
  athex_oasis_controlchannel_iocp_v5_1.snum.size + 
  athex_oasis_controlchannel_iocp_v5_1.usernamehash.size + 
  athex_oasis_controlchannel_iocp_v5_1.userpasswordhash.size + 
  athex_oasis_controlchannel_iocp_v5_1.randomnum.size

-- Display: Client Login Message
athex_oasis_controlchannel_iocp_v5_1.client_login_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Login Message
athex_oasis_controlchannel_iocp_v5_1.client_login_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Snum: long
  index, snum = athex_oasis_controlchannel_iocp_v5_1.snum.dissect(buffer, index, packet, parent)

  -- Usernamehash: char*21
  index, usernamehash = athex_oasis_controlchannel_iocp_v5_1.usernamehash.dissect(buffer, index, packet, parent)

  -- Userpasswordhash: char*21
  index, userpasswordhash = athex_oasis_controlchannel_iocp_v5_1.userpasswordhash.dissect(buffer, index, packet, parent)

  -- Randomnum: DWORD
  index, randomnum = athex_oasis_controlchannel_iocp_v5_1.randomnum.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Client Login Message
athex_oasis_controlchannel_iocp_v5_1.client_login_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_athex_oasis_controlchannel_iocp_v5_1.fields.client_login_message, buffer(offset, 0))
    local index = athex_oasis_controlchannel_iocp_v5_1.client_login_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = athex_oasis_controlchannel_iocp_v5_1.client_login_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return athex_oasis_controlchannel_iocp_v5_1.client_login_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Payload: Branch

athex_oasis_controlchannel_iocp_v5_1.client_payload = {}

-- Dispatch: Client Payload
athex_oasis_controlchannel_iocp_v5_1.client_payload.dispatch = {
  ["CL"] = athex_oasis_controlchannel_iocp_v5_1.client_login_message.dissect,
  ["CC"] = athex_oasis_controlchannel_iocp_v5_1.client_close_connection_message.dissect,
  ["CS"] = athex_oasis_controlchannel_iocp_v5_1.client_channel_status_message.dissect,
  ["CT"] = athex_oasis_controlchannel_iocp_v5_1.client_transmission_message.dissect,
  ["CR"] = athex_oasis_controlchannel_iocp_v5_1.client_retransmission_message.dissect,
}

-- Dissect: Client Payload
athex_oasis_controlchannel_iocp_v5_1.client_payload.dissect = function(buffer, offset, packet, parent, client_message_type)
  local dissect = athex_oasis_controlchannel_iocp_v5_1.client_payload.dispatch[client_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Client Message Header: Two characters opening every control message sent by the client, naming
-- the message

athex_oasis_controlchannel_iocp_v5_1.client_message_header = {}

-- Size: Client Message Header
athex_oasis_controlchannel_iocp_v5_1.client_message_header.size =
  athex_oasis_controlchannel_iocp_v5_1.client_message_type.size

-- Display: Client Message Header
athex_oasis_controlchannel_iocp_v5_1.client_message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Message Header
athex_oasis_controlchannel_iocp_v5_1.client_message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Message Type: BYTE, BYTE
  index, client_message_type = athex_oasis_controlchannel_iocp_v5_1.client_message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Client Message Header
athex_oasis_controlchannel_iocp_v5_1.client_message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_athex_oasis_controlchannel_iocp_v5_1.fields.client_message_header, buffer(offset, 0))
    local index = athex_oasis_controlchannel_iocp_v5_1.client_message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = athex_oasis_controlchannel_iocp_v5_1.client_message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return athex_oasis_controlchannel_iocp_v5_1.client_message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Packet: Iocp control message sent by the client over the control channel

athex_oasis_controlchannel_iocp_v5_1.client_packet = {}

-- Verify required size of Tcp packet
athex_oasis_controlchannel_iocp_v5_1.client_packet.requiredsize = function(buffer)
  return buffer:len() >= athex_oasis_controlchannel_iocp_v5_1.client_message_header.size
end

-- Dissect Client Packet
athex_oasis_controlchannel_iocp_v5_1.client_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Client Message Header: Struct of 1 fields
  index, client_message_header = athex_oasis_controlchannel_iocp_v5_1.client_message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Client Message Type
  local client_message_type = buffer(index - 2, 2):string()

  -- Client Payload: Runtime Type with 5 branches
  index = athex_oasis_controlchannel_iocp_v5_1.client_payload.dissect(buffer, index, packet, parent, client_message_type)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_athex_oasis_controlchannel_iocp_v5_1.init()
end

-- Connection roles for Athex Oasis ControlChannel Iocp 5.1: Client is the initiator, Server is the acceptor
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
athex_oasis_controlchannel_iocp_v5_1.role = function(packet, buffer)
  if omi_athex_oasis_controlchannel_iocp_v5_1.prefs.assume_role == 1 then
    return "initiator"
  end

  if omi_athex_oasis_controlchannel_iocp_v5_1.prefs.assume_role == 2 then
    return "acceptor"
  end

  local acceptor_port = omi_athex_oasis_controlchannel_iocp_v5_1.prefs.acceptor_port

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
    if buffer ~= nil and not athex_oasis_controlchannel_iocp_v5_1.client_packet.fingerprint(buffer) and athex_oasis_controlchannel_iocp_v5_1.server_packet.fingerprint(buffer) then
      swapped[key] = true
    end
  end

  local sender_initiated = initiators[key] == sender

  if omi_athex_oasis_controlchannel_iocp_v5_1.prefs.swap_sides then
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
athex_oasis_controlchannel_iocp_v5_1.swap = function(packet)
  local key = conversation(packet)
  swapped[key] = not swapped[key]
end


-- Dissector for Athex Oasis ControlChannel Iocp 5.1
function omi_athex_oasis_controlchannel_iocp_v5_1.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_athex_oasis_controlchannel_iocp_v5_1.name

  local role = athex_oasis_controlchannel_iocp_v5_1.role(packet, buffer)

  if role == "initiator" then
    local length = buffer:len()
    local offset = 0

    -- Dissect each message the segment carries
    while offset < length do
      local protocol = tree.add(parent, omi_athex_oasis_controlchannel_iocp_v5_1, buffer(offset), omi_athex_oasis_controlchannel_iocp_v5_1.description, "("..(length - offset).." Bytes)")
      local consumed = athex_oasis_controlchannel_iocp_v5_1.client_packet.dissect(buffer(offset):tvb(), packet, protocol)

      if consumed == nil or consumed <= 0 then
        return offset
      end

      tree.set_len(protocol, consumed)
      offset = offset + consumed
    end

    return offset
  end

  local length = buffer:len()
  local offset = 0

  -- Dissect each message the segment carries
  while offset < length do
    local protocol = tree.add(parent, omi_athex_oasis_controlchannel_iocp_v5_1, buffer(offset), omi_athex_oasis_controlchannel_iocp_v5_1.description, "("..(length - offset).." Bytes)")
    local consumed = athex_oasis_controlchannel_iocp_v5_1.server_packet.dissect(buffer(offset):tvb(), packet, protocol)

    if consumed == nil or consumed <= 0 then
      return offset
    end

    tree.set_len(protocol, consumed)
    offset = offset + consumed
  end

  return offset
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Client Packet: would its message dispatch accept this frame?
athex_oasis_controlchannel_iocp_v5_1.client_packet.fingerprint = function(buffer)
  if buffer:len() < 2 then
    return false
  end

  local client_message_type = buffer(0, 2):string()

  -- Client Login Message
  if client_message_type == "CL" then
    return true
  end

  -- Client Close Connection Message
  if client_message_type == "CC" then
    return true
  end

  -- Client Channel Status Message
  if client_message_type == "CS" then
    return true
  end

  -- Client Transmission Message
  if client_message_type == "CT" then
    return true
  end

  -- Client Retransmission Message
  if client_message_type == "CR" then
    return true
  end

  return false
end

-- Fingerprint of Server Packet: would its message dispatch accept this frame?
athex_oasis_controlchannel_iocp_v5_1.server_packet.fingerprint = function(buffer)
  if buffer:len() < 2 then
    return false
  end

  local server_message_type = buffer(0, 2):string()

  -- Server Login Message
  if server_message_type == "SL" then
    return true
  end

  -- Server Close Connection Message
  if server_message_type == "SC" then
    return true
  end

  -- Server Channel Status Message
  if server_message_type == "SS" then
    return true
  end

  -- Server Transmission Message
  if server_message_type == "ST" then
    return true
  end

  -- Server Retransmission Message
  if server_message_type == "SR" then
    return true
  end

  -- Server Authentication Challenge Message
  if server_message_type == "AC" then
    return true
  end

  -- Server General Error Message
  if server_message_type == "GE" then
    return true
  end

  -- Server General Notification Message
  if server_message_type == "GN" then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Athex Oasis ControlChannel Iocp 5.1 (Tcp)
local function omi_athex_oasis_controlchannel_iocp_v5_1_tcp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not athex_oasis_controlchannel_iocp_v5_1.client_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp client packet message dispatch
  if not athex_oasis_controlchannel_iocp_v5_1.client_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_athex_oasis_controlchannel_iocp_v5_1
  omi_athex_oasis_controlchannel_iocp_v5_1.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Athex Oasis ControlChannel Iocp 5.1 (Tcp)
local function omi_athex_oasis_controlchannel_iocp_v5_1_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not athex_oasis_controlchannel_iocp_v5_1.server_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp server packet message dispatch
  if not athex_oasis_controlchannel_iocp_v5_1.server_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_athex_oasis_controlchannel_iocp_v5_1
  omi_athex_oasis_controlchannel_iocp_v5_1.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Athex Oasis ControlChannel Iocp 5.1 (Tcp): apply the heuristic of the sender's connection role
local function omi_athex_oasis_controlchannel_iocp_v5_1_tcp_heuristic(buffer, packet, parent)
  local role = athex_oasis_controlchannel_iocp_v5_1.role(packet)
  local initiator = omi_athex_oasis_controlchannel_iocp_v5_1_tcp_initiator_heuristic
  local acceptor = omi_athex_oasis_controlchannel_iocp_v5_1_tcp_acceptor_heuristic

  local first, second = initiator, acceptor

  if role == "acceptor" then
    first, second = acceptor, initiator
  end

  if first(buffer, packet, parent) then
    return true
  end

  -- The other side may have sent this conversation's first frame: swap, and swap back if it cannot claim either
  athex_oasis_controlchannel_iocp_v5_1.swap(packet)

  if second(buffer, packet, parent) then
    return true
  end

  athex_oasis_controlchannel_iocp_v5_1.swap(packet)

  return false
end

-- Register Heuristics for Athex Oasis ControlChannel Iocp 5.1
omi_athex_oasis_controlchannel_iocp_v5_1:register_heuristic("tcp", omi_athex_oasis_controlchannel_iocp_v5_1_tcp_heuristic)

-- Register Athex Oasis ControlChannel Iocp 5.1 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_athex_oasis_controlchannel_iocp_v5_1)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Athens Exchange Group
--   Version: 5.1
--   Date: Sunday, July 1, 2018
--   Specification: OASIS IDS Interface Technical Specification-IOCP v5.1.pdf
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
