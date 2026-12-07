-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Miax PearlEquities HeaderOnly ESesM 1.0.a Protocol
local omi_miax_pearlequities_headeronly_esesm_v1_0_a = Proto("Omi.Miax.PearlEquities.HeaderOnly.ESesM.v1.0.a", "Miax PearlEquities HeaderOnly ESesM 1.0.a")

-- Protocol table
local miax_pearlequities_headeronly_esesm_v1_0_a = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Miax PearlEquities HeaderOnly ESesM 1.0.a Fields
omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.application_protocol = ProtoField.new("Application Protocol", "miax.pearlequities.headeronly.esesm.v1.0.a.applicationprotocol", ftypes.STRING, nil, nil, nil, "Miax Application Protocol")
omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.computer_id = ProtoField.new("Computer Id", "miax.pearlequities.headeronly.esesm.v1.0.a.computerid", ftypes.STRING, nil, nil, nil, "ID issued by MIAX during initial setup")
omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.end_sequence_number = ProtoField.new("End Sequence Number", "miax.pearlequities.headeronly.esesm.v1.0.a.endsequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence number of the last packet to be retransmitted")
omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.esesm_packet_length = ProtoField.new("Esesm Packet Length", "miax.pearlequities.headeronly.esesm.v1.0.a.esesmpacketlength", ftypes.UINT16, nil, nil, nil, "The length of rest of the packet")
omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.esesm_packet_type = ProtoField.new("Esesm Packet Type", "miax.pearlequities.headeronly.esesm.v1.0.a.esesmpackettype", ftypes.STRING, nil, nil, nil, "ESesM protocol packet type")
omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.esesm_version = ProtoField.new("Esesm Version", "miax.pearlequities.headeronly.esesm.v1.0.a.esesmversion", ftypes.STRING, nil, nil, nil, "Protocol version")
omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.goodbye_reason = ProtoField.new("Goodbye Reason", "miax.pearlequities.headeronly.esesm.v1.0.a.goodbyereason", ftypes.STRING, nil, nil, nil, "GoodBye Packet Reason")
omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.highest_sequence_number = ProtoField.new("Highest Sequence Number", "miax.pearlequities.headeronly.esesm.v1.0.a.highestsequencenumber", ftypes.UINT64, nil, nil, nil, "The highest sequence number the server currently has for the client from the Matching Engine")
omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.login_matching_engine = ProtoField.new("Login Matching Engine", "miax.pearlequities.headeronly.esesm.v1.0.a.loginmatchingengine", ftypes.STRING, nil, nil, nil, "The login status, trading session and highest sequence number of one matching engine, repeated once for each the login response counts")
omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.login_status = ProtoField.new("Login Status", "miax.pearlequities.headeronly.esesm.v1.0.a.loginstatus", ftypes.STRING)
omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.logout_reason = ProtoField.new("Logout Reason", "miax.pearlequities.headeronly.esesm.v1.0.a.logoutreason", ftypes.STRING, nil, nil, nil, "Logout Request Reason")
omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.logout_text = ProtoField.new("Logout Text", "miax.pearlequities.headeronly.esesm.v1.0.a.logouttext", ftypes.STRING, nil, nil, nil, "Free form human readable text")
omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.matching_engine_id = ProtoField.new("Matching Engine Id", "miax.pearlequities.headeronly.esesm.v1.0.a.matchingengineid", ftypes.UINT8, nil, nil, nil, "Matching Engine that originated the packet")
omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.number_of_matching_engines = ProtoField.new("Number Of Matching Engines", "miax.pearlequities.headeronly.esesm.v1.0.a.numberofmatchingengines", ftypes.UINT8, nil, nil, nil, "Count of all Matching Engines for the exchange")
omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.requested_matching_engine = ProtoField.new("Requested Matching Engine", "miax.pearlequities.headeronly.esesm.v1.0.a.requestedmatchingengine", ftypes.STRING, nil, nil, nil, "The trading session and sequence number the client asks of one matching engine, repeated once for each the login request counts")
omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.requested_sequence_number = ProtoField.new("Requested Sequence Number", "miax.pearlequities.headeronly.esesm.v1.0.a.requestedsequencenumber", ftypes.UINT64, nil, nil, nil, "Specifies client requested sequence number for the Matching Engine")
omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.requested_trading_session_id = ProtoField.new("Requested Trading Session Id", "miax.pearlequities.headeronly.esesm.v1.0.a.requestedtradingsessionid", ftypes.UINT8, nil, nil, nil, "Specifies the Matching Engine trading session the client would like to log into, or zero to log into the currently active trading session")
omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.sequence_number = ProtoField.new("Sequence Number", "miax.pearlequities.headeronly.esesm.v1.0.a.sequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence number of this sequenced data packet")
omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.sequenced_data_packet = ProtoField.new("Sequenced Data Packet", "miax.pearlequities.headeronly.esesm.v1.0.a.sequenceddatapacket", ftypes.STRING, nil, nil, nil, "The ESesM server uses Sequenced data packets to send all messages that must be recoverable by the client in case of a connection loss")
omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.sequenced_message = ProtoField.new("Sequenced Message", "miax.pearlequities.headeronly.esesm.v1.0.a.sequencedmessage", ftypes.BYTES, nil, nil, nil, "Raw sequenced message bytes")
omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.sequenced_message_type = ProtoField.new("Sequenced Message Type", "miax.pearlequities.headeronly.esesm.v1.0.a.sequencedmessagetype", ftypes.STRING, nil, nil, nil, "ESesM sequenced message type")
omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.start_sequence_number = ProtoField.new("Start Sequence Number", "miax.pearlequities.headeronly.esesm.v1.0.a.startsequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence number of the first packet to be retransmitted")
omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.test_text = ProtoField.new("Test Text", "miax.pearlequities.headeronly.esesm.v1.0.a.testtext", ftypes.STRING, nil, nil, nil, "Free form human readable text")
omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.trading_session_id = ProtoField.new("Trading Session Id", "miax.pearlequities.headeronly.esesm.v1.0.a.tradingsessionid", ftypes.UINT8, nil, nil, nil, "The current trading session ID of the corresponding Matching Engine")
omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.unsequenced_data_packet = ProtoField.new("Unsequenced Data Packet", "miax.pearlequities.headeronly.esesm.v1.0.a.unsequenceddatapacket", ftypes.STRING, nil, nil, nil, "Each unsequenced data packet carries one unsequenced message from the higher-lever protocol")
omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.unsequenced_message = ProtoField.new("Unsequenced Message", "miax.pearlequities.headeronly.esesm.v1.0.a.unsequencedmessage", ftypes.BYTES, nil, nil, nil, "Raw unsequenced message bytes")
omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.unsequenced_message_type = ProtoField.new("Unsequenced Message Type", "miax.pearlequities.headeronly.esesm.v1.0.a.unsequencedmessagetype", ftypes.STRING, nil, nil, nil, "ESesM unsequenced message type")
omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.username = ProtoField.new("Username", "miax.pearlequities.headeronly.esesm.v1.0.a.username", ftypes.STRING, nil, nil, nil, "issued by MIAX during initial setup")

-- Miax PearlEquities HeaderOnly ESesM 1.0.a Framing
omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.esesm_packet_header = ProtoField.new("Esesm Packet Header", "miax.pearlequities.headeronly.esesm.v1.0.a.esesmpacketheader", ftypes.STRING)
omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.esesm_tcp_packet = ProtoField.new("Esesm Tcp Packet", "miax.pearlequities.headeronly.esesm.v1.0.a.esesmtcppacket", ftypes.STRING)
omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.packet = ProtoField.new("Packet", "miax.pearlequities.headeronly.esesm.v1.0.a.packet", ftypes.STRING, nil, nil, nil, "ESesM Packet")

-- Miax PearlEquities HeaderOnly 1.0.a Session Messages
omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.client_heartbeat = ProtoField.new("Client Heartbeat", "miax.pearlequities.headeronly.esesm.v1.0.a.clientheartbeat", ftypes.BYTES, nil, nil, nil, "The ESesM client sends a Client Heartbeat packet anytime more than 1 second passes where no data has been sent to the server")
omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.goodbye_packet = ProtoField.new("Goodbye Packet", "miax.pearlequities.headeronly.esesm.v1.0.a.goodbyepacket", ftypes.STRING, nil, nil, nil, "The server may send a GoodBye packet to inform the client a reason for termination of the connection just before it terminates the connection")
omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.login_request = ProtoField.new("Login Request", "miax.pearlequities.headeronly.esesm.v1.0.a.loginrequest", ftypes.STRING, nil, nil, nil, "The ESesM client must send a Login request packet immediately upon establishing a new TCP/IP socket connection to the server")
omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.login_response = ProtoField.new("Login Response", "miax.pearlequities.headeronly.esesm.v1.0.a.loginresponse", ftypes.STRING, nil, nil, nil, "The ESesM server sends a Login response packet in response to a Login request packet from the client")
omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.logout_request = ProtoField.new("Logout Request", "miax.pearlequities.headeronly.esesm.v1.0.a.logoutrequest", ftypes.STRING, nil, nil, nil, "The client may send a Logout request packet to request the connection be terminated")
omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.retransmission_request = ProtoField.new("Retransmission Request", "miax.pearlequities.headeronly.esesm.v1.0.a.retransmissionrequest", ftypes.STRING, nil, nil, nil, "The ESesM client uses this packet to request a retransmission server to retransmit a range of packets")
omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.server_heartbeat = ProtoField.new("Server Heartbeat", "miax.pearlequities.headeronly.esesm.v1.0.a.serverheartbeat", ftypes.BYTES, nil, nil, nil, "The ESesM server sends a Server Heartbeat packet anytime more than 1 second passes where no data has been sent to the client")
omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.synchronization_complete = ProtoField.new("Synchronization Complete", "miax.pearlequities.headeronly.esesm.v1.0.a.synchronizationcomplete", ftypes.STRING, nil, nil, nil, "The ESesM server sends a Synchronization complete packet when it is done replaying all the old packets and is ready to start sending new packets from the Matching Engine")
omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.test_packet = ProtoField.new("Test Packet", "miax.pearlequities.headeronly.esesm.v1.0.a.testpacket", ftypes.STRING, nil, nil, nil, "Test packets are intended to provide human readable text that may aid in debugging problems")
omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.trading_session_update = ProtoField.new("Trading Session Update", "miax.pearlequities.headeronly.esesm.v1.0.a.tradingsessionupdate", ftypes.STRING, nil, nil, nil, "The ESesM server sends a Trading Session Update packet to inform the client that a new trading session is starting on the specified Matching Engine")

-- Miax PearlEquities HeaderOnly ESesM 1.0.a Generated Fields
omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.login_matching_engine_index = ProtoField.new("Login Matching Engine Index", "miax.pearlequities.headeronly.esesm.v1.0.a.loginmatchingengineindex", ftypes.UINT16)
omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.requested_matching_engine_index = ProtoField.new("Requested Matching Engine Index", "miax.pearlequities.headeronly.esesm.v1.0.a.requestedmatchingengineindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_miax_pearlequities_headeronly_esesm_v1_0_a.experts.undecoded = ProtoExpert.new("miax.pearlequities.headeronly.esesm.v1.0.a.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_miax_pearlequities_headeronly_esesm_v1_0_a.experts.trailing_bytes = ProtoExpert.new("miax.pearlequities.headeronly.esesm.v1.0.a.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_miax_pearlequities_headeronly_esesm_v1_0_a.experts.esesm_packet_length_too_small = ProtoExpert.new("miax.pearlequities.headeronly.esesm.v1.0.a.esesmpacketlengthtoosmall", "Esesm Packet Length too small to reach the end of its Esesm Packet Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Miax PearlEquities HeaderOnly ESesM 1.0.a Element Dissection Options
show.headers = true
show.structs = true
show.session_messages = true
show.indexes = true

-- Register Miax PearlEquities HeaderOnly ESesM 1.0.a Show Options
omi_miax_pearlequities_headeronly_esesm_v1_0_a.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_miax_pearlequities_headeronly_esesm_v1_0_a.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_miax_pearlequities_headeronly_esesm_v1_0_a.prefs.show_session_messages = Pref.bool("Show Session Messages", show.session_messages, "Parse and add Session Messages to protocol tree")
omi_miax_pearlequities_headeronly_esesm_v1_0_a.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

-- Handle changed preferences
function omi_miax_pearlequities_headeronly_esesm_v1_0_a.prefs_changed()

  -- Check if preferences have changed
  if show.headers ~= omi_miax_pearlequities_headeronly_esesm_v1_0_a.prefs.show_headers then
    show.headers = omi_miax_pearlequities_headeronly_esesm_v1_0_a.prefs.show_headers
  end
  if show.session_messages ~= omi_miax_pearlequities_headeronly_esesm_v1_0_a.prefs.show_session_messages then
    show.session_messages = omi_miax_pearlequities_headeronly_esesm_v1_0_a.prefs.show_session_messages
  end
  if show.structs ~= omi_miax_pearlequities_headeronly_esesm_v1_0_a.prefs.show_structs then
    show.structs = omi_miax_pearlequities_headeronly_esesm_v1_0_a.prefs.show_structs
  end
  if show.indexes ~= omi_miax_pearlequities_headeronly_esesm_v1_0_a.prefs.show_indexes then
    show.indexes = omi_miax_pearlequities_headeronly_esesm_v1_0_a.prefs.show_indexes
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
-- Miax PearlEquities HeaderOnly ESesM 1.0.a Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Application Protocol: Miax Application Protocol

miax_pearlequities_headeronly_esesm_v1_0_a.application_protocol = {}

-- Size: Application Protocol
miax_pearlequities_headeronly_esesm_v1_0_a.application_protocol.size = 8

-- Display: Application Protocol
miax_pearlequities_headeronly_esesm_v1_0_a.application_protocol.display = function(value)
  return "Application Protocol: "..value
end

-- Dissect: Application Protocol
miax_pearlequities_headeronly_esesm_v1_0_a.application_protocol.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_headeronly_esesm_v1_0_a.application_protocol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_pearlequities_headeronly_esesm_v1_0_a.application_protocol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.application_protocol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Computer Id: ID issued by MIAX during initial setup

miax_pearlequities_headeronly_esesm_v1_0_a.computer_id = {}

-- Size: Computer Id
miax_pearlequities_headeronly_esesm_v1_0_a.computer_id.size = 8

-- Display: Computer Id
miax_pearlequities_headeronly_esesm_v1_0_a.computer_id.display = function(value)
  return "Computer Id: "..value
end

-- Dissect: Computer Id
miax_pearlequities_headeronly_esesm_v1_0_a.computer_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_headeronly_esesm_v1_0_a.computer_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_pearlequities_headeronly_esesm_v1_0_a.computer_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.computer_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- End Sequence Number: Sequence number of the last packet to be retransmitted

miax_pearlequities_headeronly_esesm_v1_0_a.end_sequence_number = {}

-- Size: End Sequence Number
miax_pearlequities_headeronly_esesm_v1_0_a.end_sequence_number.size = 8

-- Parse: End Sequence Number
miax_pearlequities_headeronly_esesm_v1_0_a.end_sequence_number.parse = TvbRange.le_uint64

-- Display: End Sequence Number
miax_pearlequities_headeronly_esesm_v1_0_a.end_sequence_number.display = function(value)
  return "End Sequence Number: "..value
end

-- Dissect: End Sequence Number
miax_pearlequities_headeronly_esesm_v1_0_a.end_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_headeronly_esesm_v1_0_a.end_sequence_number.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_headeronly_esesm_v1_0_a.end_sequence_number.parse(range)
  local display = miax_pearlequities_headeronly_esesm_v1_0_a.end_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.end_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Esesm Packet Length: The length of rest of the packet

miax_pearlequities_headeronly_esesm_v1_0_a.esesm_packet_length = {}

-- Size: Esesm Packet Length
miax_pearlequities_headeronly_esesm_v1_0_a.esesm_packet_length.size = 2

-- Parse: Esesm Packet Length
miax_pearlequities_headeronly_esesm_v1_0_a.esesm_packet_length.parse = TvbRange.le_uint

-- Display: Esesm Packet Length
miax_pearlequities_headeronly_esesm_v1_0_a.esesm_packet_length.display = function(value)
  return "Esesm Packet Length: "..value
end

-- Dissect: Esesm Packet Length
miax_pearlequities_headeronly_esesm_v1_0_a.esesm_packet_length.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_headeronly_esesm_v1_0_a.esesm_packet_length.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_headeronly_esesm_v1_0_a.esesm_packet_length.parse(range)
  local display = miax_pearlequities_headeronly_esesm_v1_0_a.esesm_packet_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.esesm_packet_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Esesm Packet Type: ESesM protocol packet type

miax_pearlequities_headeronly_esesm_v1_0_a.esesm_packet_type = {}

-- Size: Esesm Packet Type
miax_pearlequities_headeronly_esesm_v1_0_a.esesm_packet_type.size = 1

-- Parse: Esesm Packet Type
miax_pearlequities_headeronly_esesm_v1_0_a.esesm_packet_type.parse = TvbRange.string

-- Display: Esesm Packet Type
miax_pearlequities_headeronly_esesm_v1_0_a.esesm_packet_type.labels = {
  ["s"] = "Esesm Packet Type: Sequenced Data Packet (s)",
  ["U"] = "Esesm Packet Type: Unsequenced Data Packet (U)",
  ["l"] = "Esesm Packet Type: Login Request (l)",
  ["r"] = "Esesm Packet Type: Login Response (r)",
  ["c"] = "Esesm Packet Type: Synchronization Complete (c)",
  ["a"] = "Esesm Packet Type: Retransmission Request (a)",
  ["X"] = "Esesm Packet Type: Logout Request (X)",
  ["G"] = "Esesm Packet Type: Goodbye Packet (G)",
  ["u"] = "Esesm Packet Type: Trading Session Update (u)",
  ["0"] = "Esesm Packet Type: Server Heartbeat (0)",
  ["1"] = "Esesm Packet Type: Client Heartbeat (1)",
  ["T"] = "Esesm Packet Type: Test Packet (T)",
}

miax_pearlequities_headeronly_esesm_v1_0_a.esesm_packet_type.display = function(value)
  return miax_pearlequities_headeronly_esesm_v1_0_a.esesm_packet_type.labels[value] or "Esesm Packet Type: Unknown("..value..")"
end

-- Dissect: Esesm Packet Type
miax_pearlequities_headeronly_esesm_v1_0_a.esesm_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_headeronly_esesm_v1_0_a.esesm_packet_type.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_headeronly_esesm_v1_0_a.esesm_packet_type.parse(range)
  local display = miax_pearlequities_headeronly_esesm_v1_0_a.esesm_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.esesm_packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Esesm Version: Protocol version

miax_pearlequities_headeronly_esesm_v1_0_a.esesm_version = {}

-- Size: Esesm Version
miax_pearlequities_headeronly_esesm_v1_0_a.esesm_version.size = 5

-- Display: Esesm Version
miax_pearlequities_headeronly_esesm_v1_0_a.esesm_version.display = function(value)
  return "Esesm Version: "..value
end

-- Dissect: Esesm Version
miax_pearlequities_headeronly_esesm_v1_0_a.esesm_version.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_headeronly_esesm_v1_0_a.esesm_version.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_pearlequities_headeronly_esesm_v1_0_a.esesm_version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.esesm_version, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Goodbye Reason: GoodBye Packet Reason

miax_pearlequities_headeronly_esesm_v1_0_a.goodbye_reason = {}

-- Size: Goodbye Reason
miax_pearlequities_headeronly_esesm_v1_0_a.goodbye_reason.size = 1

-- Parse: Goodbye Reason
miax_pearlequities_headeronly_esesm_v1_0_a.goodbye_reason.parse = TvbRange.string

-- Display: Goodbye Reason
miax_pearlequities_headeronly_esesm_v1_0_a.goodbye_reason.labels = {
  ["B"] = "Goodbye Reason: Bad Packet (B)",
  ["L"] = "Goodbye Reason: Timed Out (L)",
  ["A"] = "Goodbye Reason: Application Terminating Connection (A)",
}

miax_pearlequities_headeronly_esesm_v1_0_a.goodbye_reason.display = function(value)
  return miax_pearlequities_headeronly_esesm_v1_0_a.goodbye_reason.labels[value] or "Goodbye Reason: Unknown("..value..")"
end

-- Dissect: Goodbye Reason
miax_pearlequities_headeronly_esesm_v1_0_a.goodbye_reason.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_headeronly_esesm_v1_0_a.goodbye_reason.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_headeronly_esesm_v1_0_a.goodbye_reason.parse(range)
  local display = miax_pearlequities_headeronly_esesm_v1_0_a.goodbye_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.goodbye_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Highest Sequence Number: The highest sequence number the server currently has for the client from
-- the Matching Engine

miax_pearlequities_headeronly_esesm_v1_0_a.highest_sequence_number = {}

-- Size: Highest Sequence Number
miax_pearlequities_headeronly_esesm_v1_0_a.highest_sequence_number.size = 8

-- Parse: Highest Sequence Number
miax_pearlequities_headeronly_esesm_v1_0_a.highest_sequence_number.parse = TvbRange.le_uint64

-- Display: Highest Sequence Number
miax_pearlequities_headeronly_esesm_v1_0_a.highest_sequence_number.display = function(value)
  return "Highest Sequence Number: "..value
end

-- Dissect: Highest Sequence Number
miax_pearlequities_headeronly_esesm_v1_0_a.highest_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_headeronly_esesm_v1_0_a.highest_sequence_number.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_headeronly_esesm_v1_0_a.highest_sequence_number.parse(range)
  local display = miax_pearlequities_headeronly_esesm_v1_0_a.highest_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.highest_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Login Status

miax_pearlequities_headeronly_esesm_v1_0_a.login_status = {}

-- Size: Login Status
miax_pearlequities_headeronly_esesm_v1_0_a.login_status.size = 1

-- Parse: Login Status
miax_pearlequities_headeronly_esesm_v1_0_a.login_status.parse = TvbRange.string

-- Display: Login Status
miax_pearlequities_headeronly_esesm_v1_0_a.login_status.display = function(value)
  if value == " " then
    return "Login Status: Successful (<whitespace>)"
  end
  if value == "S" then
    return "Login Status: Invalid Trading Session Requested (S)"
  end
  if value == "N" then
    return "Login Status: Invalid Start Sequence Number Requested (N)"
  end
  if value == "U" then
    return "Login Status: No Active Trading Session Exists (U)"
  end
  if value == "X" then
    return "Login Status: Rejected (X)"
  end
  if value == "I" then
    return "Login Status: Incompatible Session Protocol Version (I)"
  end
  if value == "A" then
    return "Login Status: Incompatible Application Protocol Version (A)"
  end
  if value == "C" then
    return "Login Status: Invalid Number Of Matching Engines Specified In Login Request (C)"
  end
  if value == "L" then
    return "Login Status: Request Rejected Because Client Already Logged In (L)"
  end

  return "Login Status: Unknown("..value..")"
end

-- Dissect: Login Status
miax_pearlequities_headeronly_esesm_v1_0_a.login_status.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_headeronly_esesm_v1_0_a.login_status.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_headeronly_esesm_v1_0_a.login_status.parse(range)
  local display = miax_pearlequities_headeronly_esesm_v1_0_a.login_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.login_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Logout Reason: Logout Request Reason

miax_pearlequities_headeronly_esesm_v1_0_a.logout_reason = {}

-- Size: Logout Reason
miax_pearlequities_headeronly_esesm_v1_0_a.logout_reason.size = 1

-- Parse: Logout Reason
miax_pearlequities_headeronly_esesm_v1_0_a.logout_reason.parse = TvbRange.string

-- Display: Logout Reason
miax_pearlequities_headeronly_esesm_v1_0_a.logout_reason.display = function(value)
  if value == " " then
    return "Logout Reason: Graceful Logout (<whitespace>)"
  end
  if value == "B" then
    return "Logout Reason: Bad Packet (B)"
  end
  if value == "L" then
    return "Logout Reason: Timed Out (L)"
  end
  if value == "A" then
    return "Logout Reason: Application Terminating Connection (A)"
  end

  return "Logout Reason: Unknown("..value..")"
end

-- Dissect: Logout Reason
miax_pearlequities_headeronly_esesm_v1_0_a.logout_reason.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_headeronly_esesm_v1_0_a.logout_reason.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_headeronly_esesm_v1_0_a.logout_reason.parse(range)
  local display = miax_pearlequities_headeronly_esesm_v1_0_a.logout_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.logout_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Logout Text: Free form human readable text

miax_pearlequities_headeronly_esesm_v1_0_a.logout_text = {}

-- Display: Logout Text
miax_pearlequities_headeronly_esesm_v1_0_a.logout_text.display = function(value)
  return "Logout Text: "..value
end

-- Dissect runtime sized field: Logout Text
miax_pearlequities_headeronly_esesm_v1_0_a.logout_text.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = miax_pearlequities_headeronly_esesm_v1_0_a.logout_text.display(value, packet, parent, size)

  tree.add(parent, omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.logout_text, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Matching Engine Id: Matching Engine that originated the packet

miax_pearlequities_headeronly_esesm_v1_0_a.matching_engine_id = {}

-- Size: Matching Engine Id
miax_pearlequities_headeronly_esesm_v1_0_a.matching_engine_id.size = 1

-- Parse: Matching Engine Id
miax_pearlequities_headeronly_esesm_v1_0_a.matching_engine_id.parse = TvbRange.uint

-- Display: Matching Engine Id
miax_pearlequities_headeronly_esesm_v1_0_a.matching_engine_id.display = function(value)
  return "Matching Engine Id: "..value
end

-- Dissect: Matching Engine Id
miax_pearlequities_headeronly_esesm_v1_0_a.matching_engine_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_headeronly_esesm_v1_0_a.matching_engine_id.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_headeronly_esesm_v1_0_a.matching_engine_id.parse(range)
  local display = miax_pearlequities_headeronly_esesm_v1_0_a.matching_engine_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.matching_engine_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Matching Engines: Count of all Matching Engines for the exchange

miax_pearlequities_headeronly_esesm_v1_0_a.number_of_matching_engines = {}

-- Size: Number Of Matching Engines
miax_pearlequities_headeronly_esesm_v1_0_a.number_of_matching_engines.size = 1

-- Parse: Number Of Matching Engines
miax_pearlequities_headeronly_esesm_v1_0_a.number_of_matching_engines.parse = TvbRange.uint

-- Display: Number Of Matching Engines
miax_pearlequities_headeronly_esesm_v1_0_a.number_of_matching_engines.display = function(value)
  return "Number Of Matching Engines: "..value
end

-- Dissect: Number Of Matching Engines
miax_pearlequities_headeronly_esesm_v1_0_a.number_of_matching_engines.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_headeronly_esesm_v1_0_a.number_of_matching_engines.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_headeronly_esesm_v1_0_a.number_of_matching_engines.parse(range)
  local display = miax_pearlequities_headeronly_esesm_v1_0_a.number_of_matching_engines.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.number_of_matching_engines, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Sequence Number: Specifies client requested sequence number for the Matching Engine

miax_pearlequities_headeronly_esesm_v1_0_a.requested_sequence_number = {}

-- Size: Requested Sequence Number
miax_pearlequities_headeronly_esesm_v1_0_a.requested_sequence_number.size = 8

-- Parse: Requested Sequence Number
miax_pearlequities_headeronly_esesm_v1_0_a.requested_sequence_number.parse = TvbRange.le_uint64

-- Display: Requested Sequence Number
miax_pearlequities_headeronly_esesm_v1_0_a.requested_sequence_number.display = function(value)
  return "Requested Sequence Number: "..value
end

-- Dissect: Requested Sequence Number
miax_pearlequities_headeronly_esesm_v1_0_a.requested_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_headeronly_esesm_v1_0_a.requested_sequence_number.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_headeronly_esesm_v1_0_a.requested_sequence_number.parse(range)
  local display = miax_pearlequities_headeronly_esesm_v1_0_a.requested_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.requested_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Trading Session Id: Specifies the Matching Engine trading session the client would like
-- to log into, or zero to log into the currently active trading session

miax_pearlequities_headeronly_esesm_v1_0_a.requested_trading_session_id = {}

-- Size: Requested Trading Session Id
miax_pearlequities_headeronly_esesm_v1_0_a.requested_trading_session_id.size = 1

-- Parse: Requested Trading Session Id
miax_pearlequities_headeronly_esesm_v1_0_a.requested_trading_session_id.parse = TvbRange.uint

-- Display: Requested Trading Session Id
miax_pearlequities_headeronly_esesm_v1_0_a.requested_trading_session_id.display = function(value)
  return "Requested Trading Session Id: "..value
end

-- Dissect: Requested Trading Session Id
miax_pearlequities_headeronly_esesm_v1_0_a.requested_trading_session_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_headeronly_esesm_v1_0_a.requested_trading_session_id.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_headeronly_esesm_v1_0_a.requested_trading_session_id.parse(range)
  local display = miax_pearlequities_headeronly_esesm_v1_0_a.requested_trading_session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.requested_trading_session_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Sequence number of this sequenced data packet

miax_pearlequities_headeronly_esesm_v1_0_a.sequence_number = {}

-- Size: Sequence Number
miax_pearlequities_headeronly_esesm_v1_0_a.sequence_number.size = 8

-- Parse: Sequence Number
miax_pearlequities_headeronly_esesm_v1_0_a.sequence_number.parse = TvbRange.le_uint64

-- Display: Sequence Number
miax_pearlequities_headeronly_esesm_v1_0_a.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
miax_pearlequities_headeronly_esesm_v1_0_a.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_headeronly_esesm_v1_0_a.sequence_number.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_headeronly_esesm_v1_0_a.sequence_number.parse(range)
  local display = miax_pearlequities_headeronly_esesm_v1_0_a.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequenced Message: Raw sequenced message bytes

miax_pearlequities_headeronly_esesm_v1_0_a.sequenced_message = {}

-- Size: Sequenced Message
miax_pearlequities_headeronly_esesm_v1_0_a.sequenced_message.size = 0

-- Parse: Sequenced Message
miax_pearlequities_headeronly_esesm_v1_0_a.sequenced_message.parse = TvbRange.bytes

-- Display: Sequenced Message
miax_pearlequities_headeronly_esesm_v1_0_a.sequenced_message.display = function(value)
  return "Sequenced Message: "..value
end

-- Dissect: Sequenced Message
miax_pearlequities_headeronly_esesm_v1_0_a.sequenced_message.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_headeronly_esesm_v1_0_a.sequenced_message.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_headeronly_esesm_v1_0_a.sequenced_message.parse(range):tohex(false, " ")
  local display = miax_pearlequities_headeronly_esesm_v1_0_a.sequenced_message.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.sequenced_message, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequenced Message Type: ESesM sequenced message type

miax_pearlequities_headeronly_esesm_v1_0_a.sequenced_message_type = {}

-- Size: Sequenced Message Type
miax_pearlequities_headeronly_esesm_v1_0_a.sequenced_message_type.size = 2

-- Parse: Sequenced Message Type
miax_pearlequities_headeronly_esesm_v1_0_a.sequenced_message_type.parse = TvbRange.string

-- Display: Sequenced Message Type
miax_pearlequities_headeronly_esesm_v1_0_a.sequenced_message_type.display = function(value)
  return "Sequenced Message Type: "..value
end

-- Dissect: Sequenced Message Type
miax_pearlequities_headeronly_esesm_v1_0_a.sequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_headeronly_esesm_v1_0_a.sequenced_message_type.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_headeronly_esesm_v1_0_a.sequenced_message_type.parse(range)
  local display = miax_pearlequities_headeronly_esesm_v1_0_a.sequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.sequenced_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Start Sequence Number: Sequence number of the first packet to be retransmitted

miax_pearlequities_headeronly_esesm_v1_0_a.start_sequence_number = {}

-- Size: Start Sequence Number
miax_pearlequities_headeronly_esesm_v1_0_a.start_sequence_number.size = 8

-- Parse: Start Sequence Number
miax_pearlequities_headeronly_esesm_v1_0_a.start_sequence_number.parse = TvbRange.le_uint64

-- Display: Start Sequence Number
miax_pearlequities_headeronly_esesm_v1_0_a.start_sequence_number.display = function(value)
  return "Start Sequence Number: "..value
end

-- Dissect: Start Sequence Number
miax_pearlequities_headeronly_esesm_v1_0_a.start_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_headeronly_esesm_v1_0_a.start_sequence_number.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_headeronly_esesm_v1_0_a.start_sequence_number.parse(range)
  local display = miax_pearlequities_headeronly_esesm_v1_0_a.start_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.start_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Test Text: Free form human readable text

miax_pearlequities_headeronly_esesm_v1_0_a.test_text = {}

-- Display: Test Text
miax_pearlequities_headeronly_esesm_v1_0_a.test_text.display = function(value)
  return "Test Text: "..value
end

-- Dissect runtime sized field: Test Text
miax_pearlequities_headeronly_esesm_v1_0_a.test_text.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = miax_pearlequities_headeronly_esesm_v1_0_a.test_text.display(value, packet, parent, size)

  tree.add(parent, omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.test_text, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Trading Session Id: The current trading session ID of the corresponding Matching Engine

miax_pearlequities_headeronly_esesm_v1_0_a.trading_session_id = {}

-- Size: Trading Session Id
miax_pearlequities_headeronly_esesm_v1_0_a.trading_session_id.size = 1

-- Parse: Trading Session Id
miax_pearlequities_headeronly_esesm_v1_0_a.trading_session_id.parse = TvbRange.uint

-- Display: Trading Session Id
miax_pearlequities_headeronly_esesm_v1_0_a.trading_session_id.display = function(value)
  return "Trading Session Id: "..value
end

-- Dissect: Trading Session Id
miax_pearlequities_headeronly_esesm_v1_0_a.trading_session_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_headeronly_esesm_v1_0_a.trading_session_id.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_headeronly_esesm_v1_0_a.trading_session_id.parse(range)
  local display = miax_pearlequities_headeronly_esesm_v1_0_a.trading_session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.trading_session_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unsequenced Message: Raw unsequenced message bytes

miax_pearlequities_headeronly_esesm_v1_0_a.unsequenced_message = {}

-- Size: Unsequenced Message
miax_pearlequities_headeronly_esesm_v1_0_a.unsequenced_message.size = 0

-- Parse: Unsequenced Message
miax_pearlequities_headeronly_esesm_v1_0_a.unsequenced_message.parse = TvbRange.bytes

-- Display: Unsequenced Message
miax_pearlequities_headeronly_esesm_v1_0_a.unsequenced_message.display = function(value)
  return "Unsequenced Message: "..value
end

-- Dissect: Unsequenced Message
miax_pearlequities_headeronly_esesm_v1_0_a.unsequenced_message.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_headeronly_esesm_v1_0_a.unsequenced_message.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_headeronly_esesm_v1_0_a.unsequenced_message.parse(range):tohex(false, " ")
  local display = miax_pearlequities_headeronly_esesm_v1_0_a.unsequenced_message.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.unsequenced_message, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Unsequenced Message Type: ESesM unsequenced message type

miax_pearlequities_headeronly_esesm_v1_0_a.unsequenced_message_type = {}

-- Size: Unsequenced Message Type
miax_pearlequities_headeronly_esesm_v1_0_a.unsequenced_message_type.size = 2

-- Parse: Unsequenced Message Type
miax_pearlequities_headeronly_esesm_v1_0_a.unsequenced_message_type.parse = TvbRange.string

-- Display: Unsequenced Message Type
miax_pearlequities_headeronly_esesm_v1_0_a.unsequenced_message_type.display = function(value)
  return "Unsequenced Message Type: "..value
end

-- Dissect: Unsequenced Message Type
miax_pearlequities_headeronly_esesm_v1_0_a.unsequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_headeronly_esesm_v1_0_a.unsequenced_message_type.size
  local range = buffer(offset, length)
  local value = miax_pearlequities_headeronly_esesm_v1_0_a.unsequenced_message_type.parse(range)
  local display = miax_pearlequities_headeronly_esesm_v1_0_a.unsequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.unsequenced_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Username: issued by MIAX during initial setup

miax_pearlequities_headeronly_esesm_v1_0_a.username = {}

-- Size: Username
miax_pearlequities_headeronly_esesm_v1_0_a.username.size = 5

-- Display: Username
miax_pearlequities_headeronly_esesm_v1_0_a.username.display = function(value)
  return "Username: "..value
end

-- Dissect: Username
miax_pearlequities_headeronly_esesm_v1_0_a.username.dissect = function(buffer, offset, packet, parent)
  local length = miax_pearlequities_headeronly_esesm_v1_0_a.username.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_pearlequities_headeronly_esesm_v1_0_a.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.username, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Miax PearlEquities HeaderOnly ESesM 1.0.a
-----------------------------------------------------------------------

-- ***********************************************************************
-- Test Packet: Test packets are intended to provide human readable text that may aid in debugging
-- problems

miax_pearlequities_headeronly_esesm_v1_0_a.test_packet = {}

-- Calculate size of: Test Packet
miax_pearlequities_headeronly_esesm_v1_0_a.test_packet.size = function(buffer, offset)
  local index = 0

  -- Parse runtime size of: Test Text
  local esesm_packet_length = buffer(offset + index - 3, 2):le_uint()
  index = index + esesm_packet_length - 1

  return index
end

-- Display: Test Packet
miax_pearlequities_headeronly_esesm_v1_0_a.test_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Test Packet
miax_pearlequities_headeronly_esesm_v1_0_a.test_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Esesm Packet Length
  local esesm_packet_length = buffer(offset - 3, 2):le_uint()

  -- Runtime Size Of: Test Text
  local size_of_test_text = esesm_packet_length - 1

  -- Test Text: 0 Byte Ascii String
  index, test_text = miax_pearlequities_headeronly_esesm_v1_0_a.test_text.dissect(buffer, index, packet, parent, size_of_test_text)

  return index
end

-- Dissect: Test Packet
miax_pearlequities_headeronly_esesm_v1_0_a.test_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.test_packet, buffer(offset, 0))
    local index = miax_pearlequities_headeronly_esesm_v1_0_a.test_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearlequities_headeronly_esesm_v1_0_a.test_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearlequities_headeronly_esesm_v1_0_a.test_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Heartbeat: The ESesM client sends a Client Heartbeat packet anytime more than 1 second
-- passes where no data has been sent to the server

miax_pearlequities_headeronly_esesm_v1_0_a.client_heartbeat = {}

-- Display: Client Heartbeat
miax_pearlequities_headeronly_esesm_v1_0_a.client_heartbeat.display = function(packet, parent, length)
  return "Client Heartbeat"
end


-- Dissect: Client Heartbeat
miax_pearlequities_headeronly_esesm_v1_0_a.client_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = miax_pearlequities_headeronly_esesm_v1_0_a.client_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Server Heartbeat: The ESesM server sends a Server Heartbeat packet anytime more than 1 second
-- passes where no data has been sent to the client

miax_pearlequities_headeronly_esesm_v1_0_a.server_heartbeat = {}

-- Display: Server Heartbeat
miax_pearlequities_headeronly_esesm_v1_0_a.server_heartbeat.display = function(packet, parent, length)
  return "Server Heartbeat"
end


-- Dissect: Server Heartbeat
miax_pearlequities_headeronly_esesm_v1_0_a.server_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = miax_pearlequities_headeronly_esesm_v1_0_a.server_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Trading Session Update: The ESesM server sends a Trading Session Update packet to inform the
-- client that a new trading session is starting on the specified Matching Engine

miax_pearlequities_headeronly_esesm_v1_0_a.trading_session_update = {}

-- Size: Trading Session Update
miax_pearlequities_headeronly_esesm_v1_0_a.trading_session_update.size =
  miax_pearlequities_headeronly_esesm_v1_0_a.matching_engine_id.size + 
  miax_pearlequities_headeronly_esesm_v1_0_a.trading_session_id.size

-- Display: Trading Session Update
miax_pearlequities_headeronly_esesm_v1_0_a.trading_session_update.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading Session Update
miax_pearlequities_headeronly_esesm_v1_0_a.trading_session_update.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Matching Engine Id: 1 Byte Unsigned Fixed Width Integer
  index, matching_engine_id = miax_pearlequities_headeronly_esesm_v1_0_a.matching_engine_id.dissect(buffer, index, packet, parent)

  -- Trading Session Id: 1 Byte Unsigned Fixed Width Integer
  index, trading_session_id = miax_pearlequities_headeronly_esesm_v1_0_a.trading_session_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trading Session Update
miax_pearlequities_headeronly_esesm_v1_0_a.trading_session_update.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.trading_session_update, buffer(offset, 0))
    local index = miax_pearlequities_headeronly_esesm_v1_0_a.trading_session_update.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearlequities_headeronly_esesm_v1_0_a.trading_session_update.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearlequities_headeronly_esesm_v1_0_a.trading_session_update.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Goodbye Packet: The server may send a GoodBye packet to inform the client a reason for
-- termination of the connection just before it terminates the connection

miax_pearlequities_headeronly_esesm_v1_0_a.goodbye_packet = {}

-- Calculate size of: Goodbye Packet
miax_pearlequities_headeronly_esesm_v1_0_a.goodbye_packet.size = function(buffer, offset)
  local index = 0

  index = index + miax_pearlequities_headeronly_esesm_v1_0_a.goodbye_reason.size

  -- Parse runtime size of: Logout Text
  local esesm_packet_length = buffer(offset + index - 4, 2):le_uint()
  index = index + esesm_packet_length - 2

  return index
end

-- Display: Goodbye Packet
miax_pearlequities_headeronly_esesm_v1_0_a.goodbye_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Goodbye Packet
miax_pearlequities_headeronly_esesm_v1_0_a.goodbye_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Goodbye Reason: 1 Byte Ascii String Enum with 3 values
  index, goodbye_reason = miax_pearlequities_headeronly_esesm_v1_0_a.goodbye_reason.dissect(buffer, index, packet, parent)

  -- Dependency element: Esesm Packet Length
  local esesm_packet_length = buffer(offset - 3, 2):le_uint()

  -- Runtime Size Of: Logout Text
  local size_of_logout_text = esesm_packet_length - 2

  -- Logout Text: 0 Byte Ascii String
  index, logout_text = miax_pearlequities_headeronly_esesm_v1_0_a.logout_text.dissect(buffer, index, packet, parent, size_of_logout_text)

  return index
end

-- Dissect: Goodbye Packet
miax_pearlequities_headeronly_esesm_v1_0_a.goodbye_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.goodbye_packet, buffer(offset, 0))
    local index = miax_pearlequities_headeronly_esesm_v1_0_a.goodbye_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearlequities_headeronly_esesm_v1_0_a.goodbye_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearlequities_headeronly_esesm_v1_0_a.goodbye_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Logout Request: The client may send a Logout request packet to request the connection be
-- terminated

miax_pearlequities_headeronly_esesm_v1_0_a.logout_request = {}

-- Calculate size of: Logout Request
miax_pearlequities_headeronly_esesm_v1_0_a.logout_request.size = function(buffer, offset)
  local index = 0

  index = index + miax_pearlequities_headeronly_esesm_v1_0_a.logout_reason.size

  -- Parse runtime size of: Logout Text
  local esesm_packet_length = buffer(offset + index - 4, 2):le_uint()
  index = index + esesm_packet_length - 2

  return index
end

-- Display: Logout Request
miax_pearlequities_headeronly_esesm_v1_0_a.logout_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logout Request
miax_pearlequities_headeronly_esesm_v1_0_a.logout_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Logout Reason: 1 Byte Ascii String Enum with 4 values
  index, logout_reason = miax_pearlequities_headeronly_esesm_v1_0_a.logout_reason.dissect(buffer, index, packet, parent)

  -- Dependency element: Esesm Packet Length
  local esesm_packet_length = buffer(offset - 3, 2):le_uint()

  -- Runtime Size Of: Logout Text
  local size_of_logout_text = esesm_packet_length - 2

  -- Logout Text: 0 Byte Ascii String
  index, logout_text = miax_pearlequities_headeronly_esesm_v1_0_a.logout_text.dissect(buffer, index, packet, parent, size_of_logout_text)

  return index
end

-- Dissect: Logout Request
miax_pearlequities_headeronly_esesm_v1_0_a.logout_request.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.logout_request, buffer(offset, 0))
    local index = miax_pearlequities_headeronly_esesm_v1_0_a.logout_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearlequities_headeronly_esesm_v1_0_a.logout_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearlequities_headeronly_esesm_v1_0_a.logout_request.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Retransmission Request: The ESesM client uses this packet to request a retransmission server to
-- retransmit a range of packets

miax_pearlequities_headeronly_esesm_v1_0_a.retransmission_request = {}

-- Size: Retransmission Request
miax_pearlequities_headeronly_esesm_v1_0_a.retransmission_request.size =
  miax_pearlequities_headeronly_esesm_v1_0_a.start_sequence_number.size + 
  miax_pearlequities_headeronly_esesm_v1_0_a.end_sequence_number.size

-- Display: Retransmission Request
miax_pearlequities_headeronly_esesm_v1_0_a.retransmission_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Retransmission Request
miax_pearlequities_headeronly_esesm_v1_0_a.retransmission_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Start Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, start_sequence_number = miax_pearlequities_headeronly_esesm_v1_0_a.start_sequence_number.dissect(buffer, index, packet, parent)

  -- End Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, end_sequence_number = miax_pearlequities_headeronly_esesm_v1_0_a.end_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Retransmission Request
miax_pearlequities_headeronly_esesm_v1_0_a.retransmission_request.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.retransmission_request, buffer(offset, 0))
    local index = miax_pearlequities_headeronly_esesm_v1_0_a.retransmission_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearlequities_headeronly_esesm_v1_0_a.retransmission_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearlequities_headeronly_esesm_v1_0_a.retransmission_request.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Synchronization Complete: The ESesM server sends a Synchronization complete packet when it is
-- done replaying all the old packets and is ready to start sending new packets from the Matching
-- Engine

miax_pearlequities_headeronly_esesm_v1_0_a.synchronization_complete = {}

-- Size: Synchronization Complete
miax_pearlequities_headeronly_esesm_v1_0_a.synchronization_complete.size =
  miax_pearlequities_headeronly_esesm_v1_0_a.matching_engine_id.size

-- Display: Synchronization Complete
miax_pearlequities_headeronly_esesm_v1_0_a.synchronization_complete.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Synchronization Complete
miax_pearlequities_headeronly_esesm_v1_0_a.synchronization_complete.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Matching Engine Id: 1 Byte Unsigned Fixed Width Integer
  index, matching_engine_id = miax_pearlequities_headeronly_esesm_v1_0_a.matching_engine_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Synchronization Complete
miax_pearlequities_headeronly_esesm_v1_0_a.synchronization_complete.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.synchronization_complete, buffer(offset, 0))
    local index = miax_pearlequities_headeronly_esesm_v1_0_a.synchronization_complete.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearlequities_headeronly_esesm_v1_0_a.synchronization_complete.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearlequities_headeronly_esesm_v1_0_a.synchronization_complete.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Matching Engine: The login status, trading session and highest sequence number of one
-- matching engine, repeated once for each the login response counts

miax_pearlequities_headeronly_esesm_v1_0_a.login_matching_engine = {}

-- Size: Login Matching Engine
miax_pearlequities_headeronly_esesm_v1_0_a.login_matching_engine.size =
  miax_pearlequities_headeronly_esesm_v1_0_a.login_status.size + 
  miax_pearlequities_headeronly_esesm_v1_0_a.trading_session_id.size + 
  miax_pearlequities_headeronly_esesm_v1_0_a.highest_sequence_number.size

-- Display: Login Matching Engine
miax_pearlequities_headeronly_esesm_v1_0_a.login_matching_engine.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Matching Engine
miax_pearlequities_headeronly_esesm_v1_0_a.login_matching_engine.fields = function(buffer, offset, packet, parent, login_matching_engine_index)
  local index = offset

  -- Implicit Login Matching Engine Index
  if login_matching_engine_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.login_matching_engine_index, login_matching_engine_index)
    tree.set_generated(iteration)
  end

  -- Login Status: 1 Byte Ascii String Enum with 9 values
  index, login_status = miax_pearlequities_headeronly_esesm_v1_0_a.login_status.dissect(buffer, index, packet, parent)

  -- Trading Session Id: 1 Byte Unsigned Fixed Width Integer
  index, trading_session_id = miax_pearlequities_headeronly_esesm_v1_0_a.trading_session_id.dissect(buffer, index, packet, parent)

  -- Highest Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, highest_sequence_number = miax_pearlequities_headeronly_esesm_v1_0_a.highest_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Matching Engine
miax_pearlequities_headeronly_esesm_v1_0_a.login_matching_engine.dissect = function(buffer, offset, packet, parent, login_matching_engine_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.login_matching_engine, buffer(offset, 0))
    local index = miax_pearlequities_headeronly_esesm_v1_0_a.login_matching_engine.fields(buffer, offset, packet, parent, login_matching_engine_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearlequities_headeronly_esesm_v1_0_a.login_matching_engine.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearlequities_headeronly_esesm_v1_0_a.login_matching_engine.fields(buffer, offset, packet, parent, login_matching_engine_index)
  end
end

-- ***********************************************************************
-- Login Response: The ESesM server sends a Login response packet in response to a Login request
-- packet from the client

miax_pearlequities_headeronly_esesm_v1_0_a.login_response = {}

-- Calculate size of: Login Response
miax_pearlequities_headeronly_esesm_v1_0_a.login_response.size = function(buffer, offset)
  local index = 0

  index = index + miax_pearlequities_headeronly_esesm_v1_0_a.number_of_matching_engines.size

  -- Calculate field size from count
  local login_matching_engine_count = buffer(offset + index - 1, 1):uint()
  index = index + login_matching_engine_count * 10

  return index
end

-- Display: Login Response
miax_pearlequities_headeronly_esesm_v1_0_a.login_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Response
miax_pearlequities_headeronly_esesm_v1_0_a.login_response.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Number Of Matching Engines: 1 Byte Unsigned Fixed Width Integer
  index, number_of_matching_engines = miax_pearlequities_headeronly_esesm_v1_0_a.number_of_matching_engines.dissect(buffer, index, packet, parent)

  -- Repeating: Login Matching Engine
  for login_matching_engine_index = 1, number_of_matching_engines do
    index, login_matching_engine = miax_pearlequities_headeronly_esesm_v1_0_a.login_matching_engine.dissect(buffer, index, packet, parent, login_matching_engine_index)
  end

  return index
end

-- Dissect: Login Response
miax_pearlequities_headeronly_esesm_v1_0_a.login_response.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.login_response, buffer(offset, 0))
    local index = miax_pearlequities_headeronly_esesm_v1_0_a.login_response.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearlequities_headeronly_esesm_v1_0_a.login_response.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearlequities_headeronly_esesm_v1_0_a.login_response.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Requested Matching Engine: The trading session and sequence number the client asks of one
-- matching engine, repeated once for each the login request counts

miax_pearlequities_headeronly_esesm_v1_0_a.requested_matching_engine = {}

-- Size: Requested Matching Engine
miax_pearlequities_headeronly_esesm_v1_0_a.requested_matching_engine.size =
  miax_pearlequities_headeronly_esesm_v1_0_a.requested_trading_session_id.size + 
  miax_pearlequities_headeronly_esesm_v1_0_a.requested_sequence_number.size

-- Display: Requested Matching Engine
miax_pearlequities_headeronly_esesm_v1_0_a.requested_matching_engine.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Requested Matching Engine
miax_pearlequities_headeronly_esesm_v1_0_a.requested_matching_engine.fields = function(buffer, offset, packet, parent, requested_matching_engine_index)
  local index = offset

  -- Implicit Requested Matching Engine Index
  if requested_matching_engine_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.requested_matching_engine_index, requested_matching_engine_index)
    tree.set_generated(iteration)
  end

  -- Requested Trading Session Id: 1 Byte Unsigned Fixed Width Integer
  index, requested_trading_session_id = miax_pearlequities_headeronly_esesm_v1_0_a.requested_trading_session_id.dissect(buffer, index, packet, parent)

  -- Requested Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, requested_sequence_number = miax_pearlequities_headeronly_esesm_v1_0_a.requested_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Requested Matching Engine
miax_pearlequities_headeronly_esesm_v1_0_a.requested_matching_engine.dissect = function(buffer, offset, packet, parent, requested_matching_engine_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.requested_matching_engine, buffer(offset, 0))
    local index = miax_pearlequities_headeronly_esesm_v1_0_a.requested_matching_engine.fields(buffer, offset, packet, parent, requested_matching_engine_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearlequities_headeronly_esesm_v1_0_a.requested_matching_engine.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearlequities_headeronly_esesm_v1_0_a.requested_matching_engine.fields(buffer, offset, packet, parent, requested_matching_engine_index)
  end
end

-- ***********************************************************************
-- Login Request: The ESesM client must send a Login request packet immediately upon establishing a
-- new TCP/IP socket connection to the server

miax_pearlequities_headeronly_esesm_v1_0_a.login_request = {}

-- Calculate size of: Login Request
miax_pearlequities_headeronly_esesm_v1_0_a.login_request.size = function(buffer, offset)
  local index = 0

  index = index + miax_pearlequities_headeronly_esesm_v1_0_a.esesm_version.size

  index = index + miax_pearlequities_headeronly_esesm_v1_0_a.username.size

  index = index + miax_pearlequities_headeronly_esesm_v1_0_a.computer_id.size

  index = index + miax_pearlequities_headeronly_esesm_v1_0_a.application_protocol.size

  index = index + miax_pearlequities_headeronly_esesm_v1_0_a.number_of_matching_engines.size

  -- Calculate field size from count
  local requested_matching_engine_count = buffer(offset + index - 1, 1):uint()
  index = index + requested_matching_engine_count * 9

  return index
end

-- Display: Login Request
miax_pearlequities_headeronly_esesm_v1_0_a.login_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request
miax_pearlequities_headeronly_esesm_v1_0_a.login_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Esesm Version: 5 Byte Ascii String
  index, esesm_version = miax_pearlequities_headeronly_esesm_v1_0_a.esesm_version.dissect(buffer, index, packet, parent)

  -- Username: 5 Byte Ascii String
  index, username = miax_pearlequities_headeronly_esesm_v1_0_a.username.dissect(buffer, index, packet, parent)

  -- Computer Id: 8 Byte Ascii String
  index, computer_id = miax_pearlequities_headeronly_esesm_v1_0_a.computer_id.dissect(buffer, index, packet, parent)

  -- Application Protocol: 8 Byte Ascii String
  index, application_protocol = miax_pearlequities_headeronly_esesm_v1_0_a.application_protocol.dissect(buffer, index, packet, parent)

  -- Number Of Matching Engines: 1 Byte Unsigned Fixed Width Integer
  index, number_of_matching_engines = miax_pearlequities_headeronly_esesm_v1_0_a.number_of_matching_engines.dissect(buffer, index, packet, parent)

  -- Repeating: Requested Matching Engine
  for requested_matching_engine_index = 1, number_of_matching_engines do
    index, requested_matching_engine = miax_pearlequities_headeronly_esesm_v1_0_a.requested_matching_engine.dissect(buffer, index, packet, parent, requested_matching_engine_index)
  end

  return index
end

-- Dissect: Login Request
miax_pearlequities_headeronly_esesm_v1_0_a.login_request.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.login_request, buffer(offset, 0))
    local index = miax_pearlequities_headeronly_esesm_v1_0_a.login_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearlequities_headeronly_esesm_v1_0_a.login_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearlequities_headeronly_esesm_v1_0_a.login_request.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Unsequenced Data Packet: Each unsequenced data packet carries one unsequenced message from the
-- higher-lever protocol

miax_pearlequities_headeronly_esesm_v1_0_a.unsequenced_data_packet = {}

-- Read runtime size of: Unsequenced Data Packet
miax_pearlequities_headeronly_esesm_v1_0_a.unsequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Esesm Packet Length
  local esesm_packet_length = buffer(offset - 3, 2):le_uint()

  return esesm_packet_length - 1
end

-- Display: Unsequenced Data Packet
miax_pearlequities_headeronly_esesm_v1_0_a.unsequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unsequenced Data Packet
miax_pearlequities_headeronly_esesm_v1_0_a.unsequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local index = offset

  -- Unsequenced Message Type: 2 Byte Ascii String
  index, unsequenced_message_type = miax_pearlequities_headeronly_esesm_v1_0_a.unsequenced_message_type.dissect(buffer, index, packet, parent)

  -- Unsequenced Message: 0 Byte
  index, unsequenced_message = miax_pearlequities_headeronly_esesm_v1_0_a.unsequenced_message.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Unsequenced Data Packet
miax_pearlequities_headeronly_esesm_v1_0_a.unsequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local size_of_unsequenced_data_packet = miax_pearlequities_headeronly_esesm_v1_0_a.unsequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_unsequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.unsequenced_data_packet, buffer(offset, 0))
    local current = miax_pearlequities_headeronly_esesm_v1_0_a.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
    tree.set_len(parent, size_of_unsequenced_data_packet)
    local display = miax_pearlequities_headeronly_esesm_v1_0_a.unsequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    miax_pearlequities_headeronly_esesm_v1_0_a.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)

    return index
  end
end

-- ***********************************************************************
-- Sequenced Data Packet: The ESesM server uses Sequenced data packets to send all messages that
-- must be recoverable by the client in case of a connection loss

miax_pearlequities_headeronly_esesm_v1_0_a.sequenced_data_packet = {}

-- Read runtime size of: Sequenced Data Packet
miax_pearlequities_headeronly_esesm_v1_0_a.sequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Esesm Packet Length
  local esesm_packet_length = buffer(offset - 3, 2):le_uint()

  return esesm_packet_length - 1
end

-- Display: Sequenced Data Packet
miax_pearlequities_headeronly_esesm_v1_0_a.sequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Data Packet
miax_pearlequities_headeronly_esesm_v1_0_a.sequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local index = offset

  -- Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, sequence_number = miax_pearlequities_headeronly_esesm_v1_0_a.sequence_number.dissect(buffer, index, packet, parent)

  -- Matching Engine Id: 1 Byte Unsigned Fixed Width Integer
  index, matching_engine_id = miax_pearlequities_headeronly_esesm_v1_0_a.matching_engine_id.dissect(buffer, index, packet, parent)

  -- Sequenced Message Type: 2 Byte Ascii String
  index, sequenced_message_type = miax_pearlequities_headeronly_esesm_v1_0_a.sequenced_message_type.dissect(buffer, index, packet, parent)

  -- Sequenced Message: 0 Byte
  index, sequenced_message = miax_pearlequities_headeronly_esesm_v1_0_a.sequenced_message.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sequenced Data Packet
miax_pearlequities_headeronly_esesm_v1_0_a.sequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local size_of_sequenced_data_packet = miax_pearlequities_headeronly_esesm_v1_0_a.sequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_sequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.sequenced_data_packet, buffer(offset, 0))
    local current = miax_pearlequities_headeronly_esesm_v1_0_a.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)
    tree.set_len(parent, size_of_sequenced_data_packet)
    local display = miax_pearlequities_headeronly_esesm_v1_0_a.sequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    miax_pearlequities_headeronly_esesm_v1_0_a.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)

    return index
  end
end

-- ***********************************************************************
-- Esesm Payload: Branch

miax_pearlequities_headeronly_esesm_v1_0_a.esesm_payload = {}

-- Dispatch: Esesm Payload
miax_pearlequities_headeronly_esesm_v1_0_a.esesm_payload.dispatch = {
  ["s"] = miax_pearlequities_headeronly_esesm_v1_0_a.sequenced_data_packet.dissect,
  ["U"] = miax_pearlequities_headeronly_esesm_v1_0_a.unsequenced_data_packet.dissect,
  ["l"] = miax_pearlequities_headeronly_esesm_v1_0_a.login_request.dissect,
  ["r"] = miax_pearlequities_headeronly_esesm_v1_0_a.login_response.dissect,
  ["c"] = miax_pearlequities_headeronly_esesm_v1_0_a.synchronization_complete.dissect,
  ["a"] = miax_pearlequities_headeronly_esesm_v1_0_a.retransmission_request.dissect,
  ["X"] = miax_pearlequities_headeronly_esesm_v1_0_a.logout_request.dissect,
  ["G"] = miax_pearlequities_headeronly_esesm_v1_0_a.goodbye_packet.dissect,
  ["u"] = miax_pearlequities_headeronly_esesm_v1_0_a.trading_session_update.dissect,
  ["0"] = miax_pearlequities_headeronly_esesm_v1_0_a.server_heartbeat.dissect,
  ["1"] = miax_pearlequities_headeronly_esesm_v1_0_a.client_heartbeat.dissect,
  ["T"] = miax_pearlequities_headeronly_esesm_v1_0_a.test_packet.dissect,
}

-- Dissect: Esesm Payload
miax_pearlequities_headeronly_esesm_v1_0_a.esesm_payload.dissect = function(buffer, offset, packet, parent, esesm_packet_type)
  local dissect = miax_pearlequities_headeronly_esesm_v1_0_a.esesm_payload.dispatch[esesm_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Esesm Packet Header

miax_pearlequities_headeronly_esesm_v1_0_a.esesm_packet_header = {}

-- Size: Esesm Packet Header
miax_pearlequities_headeronly_esesm_v1_0_a.esesm_packet_header.size =
  miax_pearlequities_headeronly_esesm_v1_0_a.esesm_packet_length.size + 
  miax_pearlequities_headeronly_esesm_v1_0_a.esesm_packet_type.size

-- Display: Esesm Packet Header
miax_pearlequities_headeronly_esesm_v1_0_a.esesm_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Esesm Packet Header
miax_pearlequities_headeronly_esesm_v1_0_a.esesm_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Esesm Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, esesm_packet_length = miax_pearlequities_headeronly_esesm_v1_0_a.esesm_packet_length.dissect(buffer, index, packet, parent)

  -- Esesm Packet Type: 1 Byte Ascii String Enum with 12 values
  index, esesm_packet_type = miax_pearlequities_headeronly_esesm_v1_0_a.esesm_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Esesm Packet Header
miax_pearlequities_headeronly_esesm_v1_0_a.esesm_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.esesm_packet_header, buffer(offset, 0))
    local index = miax_pearlequities_headeronly_esesm_v1_0_a.esesm_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_pearlequities_headeronly_esesm_v1_0_a.esesm_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_pearlequities_headeronly_esesm_v1_0_a.esesm_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Esesm Tcp Packet

miax_pearlequities_headeronly_esesm_v1_0_a.esesm_tcp_packet = {}

-- Display: Esesm Tcp Packet
miax_pearlequities_headeronly_esesm_v1_0_a.esesm_tcp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Esesm Tcp Packet
miax_pearlequities_headeronly_esesm_v1_0_a.esesm_tcp_packet.fields = function(buffer, offset, packet, parent, size_of_esesm_tcp_packet)
  local index = offset

  -- Esesm Packet Header: Struct of 2 fields
  index, esesm_packet_header = miax_pearlequities_headeronly_esesm_v1_0_a.esesm_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Esesm Packet Type
  local esesm_packet_type = buffer(index - 1, 1):string()

  -- Esesm Payload: Runtime Type with 12 branches
  index = miax_pearlequities_headeronly_esesm_v1_0_a.esesm_payload.dissect(buffer, index, packet, parent, esesm_packet_type)

  return index
end

-- Dissect: Esesm Tcp Packet
miax_pearlequities_headeronly_esesm_v1_0_a.esesm_tcp_packet.dissect = function(buffer, offset, packet, parent, size_of_esesm_tcp_packet)
  local index = offset + size_of_esesm_tcp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_miax_pearlequities_headeronly_esesm_v1_0_a.fields.esesm_tcp_packet, buffer(offset, 0))
    local decoded, failure = pcall(miax_pearlequities_headeronly_esesm_v1_0_a.esesm_tcp_packet.fields, bounded, offset, packet, parent, size_of_esesm_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_miax_pearlequities_headeronly_esesm_v1_0_a.experts.undecoded, "Esesm Tcp Packet does not decode within its "..size_of_esesm_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_miax_pearlequities_headeronly_esesm_v1_0_a.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Esesm Tcp Packet reads "..(failure - offset).." of its "..size_of_esesm_tcp_packet.." bytes")
    end
    tree.set_len(parent, size_of_esesm_tcp_packet)
    local display = miax_pearlequities_headeronly_esesm_v1_0_a.esesm_tcp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(miax_pearlequities_headeronly_esesm_v1_0_a.esesm_tcp_packet.fields, bounded, offset, packet, parent, size_of_esesm_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_miax_pearlequities_headeronly_esesm_v1_0_a.experts.undecoded, "Esesm Tcp Packet does not decode within its "..size_of_esesm_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_miax_pearlequities_headeronly_esesm_v1_0_a.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Esesm Tcp Packet reads "..(failure - offset).." of its "..size_of_esesm_tcp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Esesm Tcp Packet
local esesm_tcp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < miax_pearlequities_headeronly_esesm_v1_0_a.esesm_packet_header.size then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- Parse runtime size
  local current = buffer(index, 2):le_uint() + 2

  -- Check if enough bytes remain
  if remaining < current then
    return -(current - remaining)
  end

  return remaining, current
end

-- ***********************************************************************
-- Packet: ESesM Packet

miax_pearlequities_headeronly_esesm_v1_0_a.packet = {}

-- Verify required size of Tcp packet
miax_pearlequities_headeronly_esesm_v1_0_a.packet.requiredsize = function(buffer)
  return buffer:len() >= miax_pearlequities_headeronly_esesm_v1_0_a.esesm_packet_header.size
end

-- Dissect Packet
miax_pearlequities_headeronly_esesm_v1_0_a.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Esesm Tcp Packet
  local end_of_payload = buffer:len()

  -- Esesm Tcp Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_esesm_tcp_packet = esesm_tcp_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_esesm_tcp_packet < 3 then
      parent:add_proto_expert_info(omi_miax_pearlequities_headeronly_esesm_v1_0_a.experts.esesm_packet_length_too_small, "Esesm Tcp Packet of "..size_of_esesm_tcp_packet.." bytes ends inside its Esesm Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_esesm_tcp_packet):tvb()
      index = miax_pearlequities_headeronly_esesm_v1_0_a.esesm_tcp_packet.dissect(frame, index, packet, parent, size_of_esesm_tcp_packet)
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
function omi_miax_pearlequities_headeronly_esesm_v1_0_a.init()
end

-- Dissector for Miax PearlEquities HeaderOnly ESesM 1.0.a
function omi_miax_pearlequities_headeronly_esesm_v1_0_a.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_miax_pearlequities_headeronly_esesm_v1_0_a.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_miax_pearlequities_headeronly_esesm_v1_0_a, buffer(), omi_miax_pearlequities_headeronly_esesm_v1_0_a.description, "("..buffer:len().." Bytes)")
  return miax_pearlequities_headeronly_esesm_v1_0_a.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Miax PearlEquities HeaderOnly ESesM 1.0.a (Tcp)
local function omi_miax_pearlequities_headeronly_esesm_v1_0_a_tcp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not miax_pearlequities_headeronly_esesm_v1_0_a.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_miax_pearlequities_headeronly_esesm_v1_0_a
  omi_miax_pearlequities_headeronly_esesm_v1_0_a.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Miax PearlEquities HeaderOnly ESesM 1.0.a
omi_miax_pearlequities_headeronly_esesm_v1_0_a:register_heuristic("tcp", omi_miax_pearlequities_headeronly_esesm_v1_0_a_tcp_heuristic)

-- Register Miax PearlEquities HeaderOnly ESesM 1.0.a for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_miax_pearlequities_headeronly_esesm_v1_0_a)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Miami International Holdings
--   Version: 1.0.a
--   Date: Friday, June 26, 2020
--   Specification: tcp_session_mgmt_esesm.pdf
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
